@ FILE 029_format_0204B49C.s  addr=0x0204B49C-0x0204CB78  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ format_0204B49C  [arm]  addr=0x0204B49C size=0x5C  category=format (inferred)
@   - Contains a loop
@   - Calls: thunk_02033BF0, format_0204B144, sub_02033BF8
@   - Called from 1 known site(s)
@ ======================================================================
format_0204B49C:
    .arm
    push     {r3, r4, r5, lr}         @ 0204B49C 38402de9
    ldr      r4, [pc, #0x4c]          @ 0204B4A0 4c409fe5
    ldr      r0, [r4]                 @ 0204B4A4 000094e5
    cmp      r0, #0                   @ 0204B4A8 000050e3
    beq      loc_0204B4BC             @ 0204B4AC 0200000a
    bl       thunk_02033BF0           @ 0204B4B0 cea1ffeb
    cmp      r0, #0                   @ 0204B4B4 000050e3
    bne      loc_0204B4C8             @ 0204B4B8 0200001a
loc_0204B4BC:
    mov      r0, #0                   @ 0204B4BC 0000a0e3
    bl       format_0204B144          @ 0204B4C0 1fffffeb
    pop      {r3, r4, r5, pc}         @ 0204B4C4 3880bde8
loc_0204B4C8:
    ldr      r0, [r4]                 @ 0204B4C8 000094e5
    bl       thunk_02033BF0           @ 0204B4CC c7a1ffeb
    subs     r5, r0, #1               @ 0204B4D0 015050e2
    popmi    {r3, r4, r5, pc}         @ 0204B4D4 3880bd48
loc_0204B4D8:
    ldr      r0, [r4]                 @ 0204B4D8 000094e5
    mov      r1, r5                   @ 0204B4DC 0510a0e1
    bl       sub_02033BF8             @ 0204B4E0 c4a1ffeb
    bl       format_0204B144          @ 0204B4E4 16ffffeb
    subs     r5, r5, #1               @ 0204B4E8 015055e2
    bpl      loc_0204B4D8             @ 0204B4EC f9ffff5a
    pop      {r3, r4, r5, pc}         @ 0204B4F0 3880bde8
    .word    0x02164AD8          @ 0204B4F4

@ ======================================================================
@ format_0204B4F8  [arm]  addr=0x0204B4F8 size=0xF0  category=format (inferred)
@   - References strings: "Sending connect ack...\n"
@   - Calls: sub_02035E3C, sub_0204A5FC
@   - Called from 1 known site(s)
@ ======================================================================
format_0204B4F8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0204B4F8 f8432de9
    sub      sp, sp, #0x50            @ 0204B4FC 50d04de2
    ldr      r2, [pc, #0xd8]          @ 0204B500 d8209fe5 | ptr 0x0214E324
    mov      r3, #3                   @ 0204B504 0330a0e3
    ldrb     sb, [r2]                 @ 0204B508 0090d2e5
    ldrb     r8, [r2, #1]             @ 0204B50C 0180d2e5
    add      r4, sp, #4               @ 0204B510 04408de2
    ldrb     r7, [r2, #2]             @ 0204B514 0270d2e5
    ldrb     lr, [r2, #3]             @ 0204B518 03e0d2e5
    ldrb     r5, [r2, #4]             @ 0204B51C 0450d2e5
    ldrb     ip, [r2, #5]             @ 0204B520 05c0d2e5
    mov      r2, #6                   @ 0204B524 0620a0e3
    strb     r5, [r4, #4]             @ 0204B528 0450c4e5
    strb     r3, [sp, #0xa]           @ 0204B52C 0a30cde5
    mov      r6, r0                   @ 0204B530 0060a0e1
    strb     sb, [r4]                 @ 0204B534 0090c4e5
    strb     r8, [r4, #1]             @ 0204B538 0180c4e5
    strb     r7, [r4, #2]             @ 0204B53C 0270c4e5
    strb     lr, [r4, #3]             @ 0204B540 03e0c4e5
    strb     r2, [sp, #0xb]           @ 0204B544 0b20cde5
    strb     ip, [r4, #5]             @ 0204B548 05c0c4e5
    ldr      ip, [r6, #8]             @ 0204B54C 08c096e5
    mov      r5, r1                   @ 0204B550 0150a0e1
    lsr      r1, ip, #0x18            @ 0204B554 2c1ca0e1
    lsr      r0, ip, #8               @ 0204B558 2c04a0e1
    lsl      r2, ip, #8               @ 0204B55C 0c24a0e1
    and      r1, r1, #0xff            @ 0204B560 ff1001e2
    and      r0, r0, #0xff00          @ 0204B564 ff0c00e2
    lsl      ip, ip, #0x18            @ 0204B568 0ccca0e1
    orr      r0, r1, r0               @ 0204B56C 000081e1
    and      r2, r2, #0xff0000        @ 0204B570 ff2802e2
    orr      r0, r2, r0               @ 0204B574 000082e1
    and      r1, ip, #0xff000000      @ 0204B578 ff140ce2
    orr      r0, r1, r0               @ 0204B57C 000081e1
    str      r0, [sp, #0xc]           @ 0204B580 0c008de5
    ldr      r1, [r6, #0xc]           @ 0204B584 0c1096e5
    ldr      r3, [pc, #0x54]          @ 0204B588 54309fe5 | string "Sending connect ack...\n"
    strb     r1, [sp, #0x11]          @ 0204B58C 1110cde5
    mov      r0, #7                   @ 0204B590 0700a0e3
    mov      r1, #0                   @ 0204B594 0010a0e3
    mov      r2, #8                   @ 0204B598 0820a0e3
    bl       sub_02035E3C             @ 0204B59C 26aaffeb
    ldrh     r2, [r5, #2]             @ 0204B5A0 b220d5e1
    mov      r0, #0x15                @ 0204B5A4 1500a0e3
    mov      r3, r4                   @ 0204B5A8 0430a0e1
    str      r0, [sp]                 @ 0204B5AC 00008de5
    asr      r1, r2, #8               @ 0204B5B0 4214a0e1
    lsl      r0, r2, #8               @ 0204B5B4 0204a0e1
    and      r1, r1, #0xff            @ 0204B5B8 ff1001e2
    and      r0, r0, #0xff00          @ 0204B5BC ff0c00e2
    orr      r0, r1, r0               @ 0204B5C0 000081e1
    lsl      r2, r0, #0x10            @ 0204B5C4 0028a0e1
    ldr      r0, [r6]                 @ 0204B5C8 000096e5
    ldr      r1, [r5, #4]             @ 0204B5CC 041095e5
    lsr      r2, r2, #0x10            @ 0204B5D0 2228a0e1
    bl       sub_0204A5FC             @ 0204B5D4 08fcffeb
    add      sp, sp, #0x50            @ 0204B5D8 50d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204B5DC f883bde8
    .word    0x0214E324          @ 0204B5E0
    .word    0x0214E4E8          @ 0204B5E4 | ptr to string "Sending connect ack...\n"

@ ======================================================================
@ format_0204B5E8  [arm]  addr=0x0204B5E8 size=0x118  category=format
@   - References strings: "Got connect packet (finish code: %d), gu"
@   - Calls: sub_02073C60, sub_02035E3C, format_0204B4F8, format_0204A87C, format_0204AC60
@   - Called from 1 known site(s)
@ ======================================================================
format_0204B5E8:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0204B5E8 f0402de9
    sub      sp, sp, #0xc             @ 0204B5EC 0cd04de2
    mov      r5, r1                   @ 0204B5F0 0150a0e1
    ldrh     r7, [r5, #0x10]          @ 0204B5F4 b071d5e1
    mov      r6, r0                   @ 0204B5F8 0060a0e1
    ldr      r0, [r5, #0xc]           @ 0204B5FC 0c0095e5
    mov      r4, r2                   @ 0204B600 0240a0e1
    bl       sub_02073C60             @ 0204B604 95a100eb
    asr      r2, r7, #8               @ 0204B608 4724a0e1
    lsl      r1, r7, #8               @ 0204B60C 0714a0e1
    ldrb     r3, [r5, #0x13]          @ 0204B610 1330d5e5
    and      r2, r2, #0xff            @ 0204B614 ff2002e2
    and      r1, r1, #0xff00          @ 0204B618 ff1c01e2
    orr      r1, r2, r1               @ 0204B61C 011082e1
    str      r3, [sp]                 @ 0204B620 00308de5
    lsl      r1, r1, #0x10            @ 0204B624 0118a0e1
    str      r0, [sp, #4]             @ 0204B628 04008de5
    lsr      r0, r1, #0x10            @ 0204B62C 2108a0e1
    ldr      r3, [pc, #0xc4]          @ 0204B630 c4309fe5 | string "Got connect packet (finish code: %d), guess: %s:"
    str      r0, [sp, #8]             @ 0204B634 08008de5
    mov      r0, #7                   @ 0204B638 0700a0e3
    mov      r1, #0                   @ 0204B63C 0010a0e3
    mov      r2, #8                   @ 0204B640 0820a0e3
    bl       sub_02035E3C             @ 0204B644 fca9ffeb
    ldrb     r0, [r5, #0x13]          @ 0204B648 1300d5e5
    cmp      r0, #0                   @ 0204B64C 000050e3
    bne      loc_0204B660             @ 0204B650 0200001a
    mov      r0, r6                   @ 0204B654 0600a0e1
    mov      r1, r4                   @ 0204B658 0410a0e1
    bl       format_0204B4F8          @ 0204B65C a5ffffeb
loc_0204B660:
    ldr      r0, [r6, #0x10]          @ 0204B660 100096e5
    cmp      r0, #2                   @ 0204B664 020050e3
    addge    sp, sp, #0xc             @ 0204B668 0cd08da2
    popge    {r4, r5, r6, r7, pc}     @ 0204B66C f080bda8
    ldrb     r0, [r5, #0x13]          @ 0204B670 1300d5e5
    cmp      r0, #0                   @ 0204B674 000050e3
    beq      loc_0204B6AC             @ 0204B678 0b00000a
    mov      r1, #4                   @ 0204B67C 0410a0e3
    cmp      r0, #1                   @ 0204B680 010050e3
    moveq    r1, #1                   @ 0204B684 0110a003
    beq      loc_0204B694             @ 0204B688 0100000a
    cmp      r0, #2                   @ 0204B68C 020050e3
    moveq    r1, #2                   @ 0204B690 0210a003
loc_0204B694:
    mov      r0, r6                   @ 0204B694 0600a0e1
    mvn      r2, #0                   @ 0204B698 0020e0e3
    mov      r3, #0                   @ 0204B69C 0030a0e3
    bl       format_0204A87C          @ 0204B6A0 75fcffeb
    add      sp, sp, #0xc             @ 0204B6A4 0cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 0204B6A8 f080bde8
loc_0204B6AC:
    ldr      r0, [r5, #0xc]           @ 0204B6AC 0c0095e5
    ldr      r1, [r6, #0x40]          @ 0204B6B0 401096e5
    str      r0, [r6, #0x30]          @ 0204B6B4 300086e5
    ldrh     r2, [r5, #0x10]          @ 0204B6B8 b021d5e1
    mov      r3, #0                   @ 0204B6BC 0030a0e3
    mov      r0, #2                   @ 0204B6C0 0200a0e3
    asr      r4, r2, #8               @ 0204B6C4 4244a0e1
    lsl      r2, r2, #8               @ 0204B6C8 0224a0e1
    and      r4, r4, #0xff            @ 0204B6CC ff4004e2
    and      r2, r2, #0xff00          @ 0204B6D0 ff2c02e2
    orr      r4, r4, r2               @ 0204B6D4 024084e1
    ldr      r2, [r6, #0x38]          @ 0204B6D8 382096e5
    strh     r4, [r6, #0x34]          @ 0204B6DC b443c6e1
    str      r3, [r6, #0x24]          @ 0204B6E0 243086e5
    str      r0, [r6, #0x10]          @ 0204B6E4 100086e5
    blx      r2                       @ 0204B6E8 32ff2fe1
    mov      r0, r6                   @ 0204B6EC 0600a0e1
    bl       format_0204AC60          @ 0204B6F0 5afdffeb
    add      sp, sp, #0xc             @ 0204B6F4 0cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 0204B6F8 f080bde8
    .word    0x0214E500          @ 0204B6FC | ptr to string "Got connect packet (finish code: %d), guess: %s:"

@ ======================================================================
@ format_0204B700  [arm]  addr=0x0204B700 size=0x148  category=format
@   - References strings: "Got ping from: %s:%d (gotmydata: %d, fin" | "CONNECT FINISHED\n"
@   - Calls: sub_02073C60, sub_02035E3C, format_0204AC60, timer_020358B4
@   - Called from 1 known site(s)
@ ======================================================================
format_0204B700:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0204B700 f8432de9
    sub      sp, sp, #0x10            @ 0204B704 10d04de2
    mov      sb, r0                   @ 0204B708 0090a0e1
    ldr      r0, [sb, #0x10]          @ 0204B70C 100099e5
    mov      r8, r1                   @ 0204B710 0180a0e1
    cmp      r0, #2                   @ 0204B714 020050e3
    mov      r7, r2                   @ 0204B718 0270a0e1
    addlt    sp, sp, #0x10            @ 0204B71C 10d08db2
    poplt    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204B720 f883bdb8
    ldrh     r4, [r7, #2]             @ 0204B724 b240d7e1
    ldr      r0, [r7, #4]             @ 0204B728 040097e5
    bl       sub_02073C60             @ 0204B72C 4ba100eb
    asr      r2, r4, #8               @ 0204B730 4424a0e1
    lsl      r1, r4, #8               @ 0204B734 0414a0e1
    and      r2, r2, #0xff            @ 0204B738 ff2002e2
    and      r1, r1, #0xff00          @ 0204B73C ff1c01e2
    orr      r1, r2, r1               @ 0204B740 011082e1
    lsl      r1, r1, #0x10            @ 0204B744 0118a0e1
    str      r0, [sp]                 @ 0204B748 00008de5
    lsr      r0, r1, #0x10            @ 0204B74C 2108a0e1
    str      r0, [sp, #4]             @ 0204B750 04008de5
    ldrb     r0, [r8, #0x12]          @ 0204B754 1200d8e5
    mov      r6, #7                   @ 0204B758 0760a0e3
    mov      r5, #0                   @ 0204B75C 0050a0e3
    str      r0, [sp, #8]             @ 0204B760 08008de5
    ldrb     r2, [r8, #0x13]          @ 0204B764 1320d8e5
    mov      r4, #8                   @ 0204B768 0840a0e3
    ldr      r3, [pc, #0xcc]          @ 0204B76C cc309fe5 | string "Got ping from: %s:%d (gotmydata: %d, finished: %"
    mov      r0, r6                   @ 0204B770 0600a0e1
    mov      r1, r5                   @ 0204B774 0510a0e1
    str      r2, [sp, #0xc]           @ 0204B778 0c208de5
    mov      r2, r4                   @ 0204B77C 0420a0e1
    bl       sub_02035E3C             @ 0204B780 ada9ffeb
    ldr      r1, [r7, #4]             @ 0204B784 041097e5
    mov      r0, #1                   @ 0204B788 0100a0e3
    str      r1, [sb, #0x30]          @ 0204B78C 301089e5
    ldrh     r1, [r7, #2]             @ 0204B790 b210d7e1
    asr      r2, r1, #8               @ 0204B794 4124a0e1
    lsl      r1, r1, #8               @ 0204B798 0114a0e1
    and      r2, r2, #0xff            @ 0204B79C ff2002e2
    and      r1, r1, #0xff00          @ 0204B7A0 ff1c01e2
    orr      r1, r2, r1               @ 0204B7A4 011082e1
    strh     r1, [sb, #0x34]          @ 0204B7A8 b413c9e1
    strb     r0, [sb, #0x36]          @ 0204B7AC 3600c9e5
    ldrb     r0, [r8, #0x12]          @ 0204B7B0 1200d8e5
    cmp      r0, #0                   @ 0204B7B4 000050e3
    bne      loc_0204B7CC             @ 0204B7B8 0300001a
    mov      r0, sb                   @ 0204B7BC 0900a0e1
    bl       format_0204AC60          @ 0204B7C0 26fdffeb
    add      sp, sp, #0x10            @ 0204B7C4 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204B7C8 f883bde8
loc_0204B7CC:
    ldr      r0, [sb, #0x10]          @ 0204B7CC 100099e5
    cmp      r0, #2                   @ 0204B7D0 020050e3
    bne      loc_0204B820             @ 0204B7D4 1100001a
    ldr      r3, [pc, #0x64]          @ 0204B7D8 64309fe5 | string "CONNECT FINISHED\n"
    mov      r0, r6                   @ 0204B7DC 0600a0e1
    mov      r1, r5                   @ 0204B7E0 0510a0e1
    mov      r2, r4                   @ 0204B7E4 0420a0e1
    bl       sub_02035E3C             @ 0204B7E8 93a9ffeb
    ldrb     r0, [sb, #0x37]          @ 0204B7EC 3700d9e5
    cmp      r0, #0                   @ 0204B7F0 000050e3
    bne      loc_0204B800             @ 0204B7F4 0100001a
    mov      r0, sb                   @ 0204B7F8 0900a0e1
    bl       format_0204AC60          @ 0204B7FC 17fdffeb
loc_0204B800:
    mov      r0, #3                   @ 0204B800 0300a0e3
    str      r0, [sb, #0x10]          @ 0204B804 100089e5
    bl       timer_020358B4           @ 0204B808 29a8ffeb
    add      r0, r0, #0x388           @ 0204B80C e20f80e2
    add      r0, r0, #0x1000          @ 0204B810 010a80e2
    add      sp, sp, #0x10            @ 0204B814 10d08de2
    str      r0, [sb, #0x2c]          @ 0204B818 2c0089e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204B81C f883bde8
loc_0204B820:
    ldrb     r0, [r8, #0x13]          @ 0204B820 1300d8e5
    cmp      r0, #0                   @ 0204B824 000050e3
    addne    sp, sp, #0x10            @ 0204B828 10d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204B82C f883bd18
    mov      r0, sb                   @ 0204B830 0900a0e1
    bl       format_0204AC60          @ 0204B834 09fdffeb
    add      sp, sp, #0x10            @ 0204B838 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204B83C f883bde8
    .word    0x0214E534          @ 0204B840 | ptr to string "Got ping from: %s:%d (gotmydata: %d, finished: %"
    .word    0x0214E568          @ 0204B844 | ptr to string "CONNECT FINISHED\n"

@ ======================================================================
@ format_0204B848  [arm]  addr=0x0204B848 size=0x1AC  category=format
@   - References strings: "Got init ack for port %d\n" | "Got ERT\n" | "Got REPORT ACK\n"
@   - Calls: sub_02035E3C, timer_020358B4, sub_0204A5FC, format_0204B110
@   - Called from 1 known site(s)
@ ======================================================================
format_0204B848:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0204B848 78402de9
    sub      sp, sp, #4               @ 0204B84C 04d04de2
    mov      r5, r1                   @ 0204B850 0150a0e1
    ldrb     r1, [r5, #7]             @ 0204B854 0710d5e5
    mov      r6, r0                   @ 0204B858 0060a0e1
    mov      r4, r2                   @ 0204B85C 0240a0e1
    cmp      r1, #1                   @ 0204B860 010051e3
    beq      loc_0204B880             @ 0204B864 0500000a
    cmp      r1, #2                   @ 0204B868 020051e3
    beq      loc_0204B938             @ 0204B86C 3100000a
    cmp      r1, #0xe                 @ 0204B870 0e0051e3
    beq      loc_0204B994             @ 0204B874 4600000a
    add      sp, sp, #4               @ 0204B878 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0204B87C 7880bde8
loc_0204B880:
    ldrb     r0, [r5, #0xc]           @ 0204B880 0c00d5e5
    cmp      r0, #3                   @ 0204B884 030050e3
    addhi    sp, sp, #4               @ 0204B888 04d08d82
    pophi    {r3, r4, r5, r6, pc}     @ 0204B88C 7880bd88
    ldr      r3, [pc, #0x150]         @ 0204B890 50319fe5 | string "Got init ack for port %d\n"
    str      r0, [sp]                 @ 0204B894 00008de5
    mov      r0, #7                   @ 0204B898 0700a0e3
    mov      r1, #0                   @ 0204B89C 0010a0e3
    mov      r2, #8                   @ 0204B8A0 0820a0e3
    bl       sub_02035E3C             @ 0204B8A4 64a9ffeb
    ldrb     r0, [r5, #0xc]           @ 0204B8A8 0c00d5e5
    mov      r2, #1                   @ 0204B8AC 0120a0e3
    add      r0, r6, r0, lsl #2       @ 0204B8B0 000186e0
    str      r2, [r0, #0x14]          @ 0204B8B4 142080e5
    ldr      r0, [r6, #0x10]          @ 0204B8B8 100096e5
    cmp      r0, #0                   @ 0204B8BC 000050e3
    addne    sp, sp, #4               @ 0204B8C0 04d08d12
    popne    {r3, r4, r5, r6, pc}     @ 0204B8C4 7880bd18
    ldr      r0, [r6, #0x18]          @ 0204B8C8 180096e5
    cmp      r0, #0                   @ 0204B8CC 000050e3
    ldrne    r0, [r6, #0x1c]          @ 0204B8D0 1c009615
    cmpne    r0, #0                   @ 0204B8D4 00005013
    ldrne    r0, [r6, #0x20]          @ 0204B8D8 20009615
    cmpne    r0, #0                   @ 0204B8DC 00005013
    addeq    sp, sp, #4               @ 0204B8E0 04d08d02
    popeq    {r3, r4, r5, r6, pc}     @ 0204B8E4 7880bd08
    ldr      r1, [r6, #4]             @ 0204B8E8 041096e5
    sub      r0, r2, #2               @ 0204B8EC 020042e2
    cmp      r1, r0                   @ 0204B8F0 000051e1
    beq      loc_0204B908             @ 0204B8F4 0300000a
    ldr      r0, [r6, #0x14]          @ 0204B8F8 140096e5
    cmp      r0, #0                   @ 0204B8FC 000050e3
    addeq    sp, sp, #4               @ 0204B900 04d08d02
    popeq    {r3, r4, r5, r6, pc}     @ 0204B904 7880bd08
loc_0204B908:
    mov      r0, #1                   @ 0204B908 0100a0e3
    str      r0, [r6, #0x10]          @ 0204B90C 100086e5
    bl       timer_020358B4           @ 0204B910 e7a7ffeb
    add      r0, r0, #0x710           @ 0204B914 710e80e2
    add      r3, r0, #0x2000          @ 0204B918 023a80e2
    ldr      r0, [r6, #0x10]          @ 0204B91C 100096e5
    ldr      r1, [r6, #0x40]          @ 0204B920 401096e5
    ldr      r2, [r6, #0x38]          @ 0204B924 382096e5
    str      r3, [r6, #0x2c]          @ 0204B928 2c3086e5
    blx      r2                       @ 0204B92C 32ff2fe1
    add      sp, sp, #4               @ 0204B930 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0204B934 7880bde8
loc_0204B938:
    ldr      r3, [pc, #0xac]          @ 0204B938 ac309fe5 | string "Got ERT\n"
    mov      r0, #7                   @ 0204B93C 0700a0e3
    mov      r1, #0                   @ 0204B940 0010a0e3
    mov      r2, #8                   @ 0204B944 0820a0e3
    bl       sub_02035E3C             @ 0204B948 3ba9ffeb
    mov      r0, #3                   @ 0204B94C 0300a0e3
    strb     r0, [r5, #7]             @ 0204B950 0700c5e5
    ldrh     r2, [r4, #2]             @ 0204B954 b220d4e1
    mov      r0, #0x15                @ 0204B958 1500a0e3
    mov      r3, r5                   @ 0204B95C 0530a0e1
    str      r0, [sp]                 @ 0204B960 00008de5
    asr      r1, r2, #8               @ 0204B964 4214a0e1
    lsl      r0, r2, #8               @ 0204B968 0204a0e1
    and      r1, r1, #0xff            @ 0204B96C ff1001e2
    and      r0, r0, #0xff00          @ 0204B970 ff0c00e2
    orr      r0, r1, r0               @ 0204B974 000081e1
    lsl      r2, r0, #0x10            @ 0204B978 0028a0e1
    ldr      r0, [r6]                 @ 0204B97C 000096e5
    ldr      r1, [r4, #4]             @ 0204B980 041094e5
    lsr      r2, r2, #0x10            @ 0204B984 2228a0e1
    bl       sub_0204A5FC             @ 0204B988 1bfbffeb
    add      sp, sp, #4               @ 0204B98C 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0204B990 7880bde8
loc_0204B994:
    ldr      r3, [pc, #0x54]          @ 0204B994 54309fe5 | string "Got REPORT ACK\n"
    mov      r0, #7                   @ 0204B998 0700a0e3
    mov      r1, #0                   @ 0204B99C 0010a0e3
    mov      r2, #8                   @ 0204B9A0 0820a0e3
    bl       sub_02035E3C             @ 0204B9A4 24a9ffeb
    mov      r5, #6                   @ 0204B9A8 0650a0e3
    ldr      r0, [r6, #0x44]          @ 0204B9AC 440096e5
    ldr      r1, [r6, #0x48]          @ 0204B9B0 481096e5
    ldr      r3, [r6, #0x40]          @ 0204B9B4 403096e5
    ldr      r4, [r6, #0x3c]          @ 0204B9B8 3c4096e5
    add      r2, r6, #0x4c            @ 0204B9BC 4c2086e2
    str      r5, [r6, #0x10]          @ 0204B9C0 105086e5
    blx      r4                       @ 0204B9C4 34ff2fe1
    ldr      r1, [r6, #4]             @ 0204B9C8 041096e5
    sub      r0, r5, #7               @ 0204B9CC 070045e2
    cmp      r1, r0                   @ 0204B9D0 000051e1
    streq    r0, [r6]                 @ 0204B9D4 00008605
    ldr      r0, [r6, #8]             @ 0204B9D8 080096e5
    bl       format_0204B110          @ 0204B9DC cbfdffeb
    add      sp, sp, #4               @ 0204B9E0 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0204B9E4 7880bde8
    .word    0x0214E57C          @ 0204B9E8 | ptr to string "Got init ack for port %d\n"
    .word    0x0214E598          @ 0204B9EC | ptr to string "Got ERT\n"
    .word    0x0214E5A4          @ 0204B9F0 | ptr to string "Got REPORT ACK\n"

@ ======================================================================
@ format_0204B9F4  [arm]  addr=0x0204B9F4 size=0x1A8  category=format
@   - References strings: "Process data, packet type: %d, %d bytes "
@   - Contains a loop
@   - Calls: sub_0204A5D8, sub_02073C60, sub_02035E3C, sub_0204A458, format_0204B5E8, format_0204B700, format_0204B848
@   - Called from 2 known site(s)
@ ======================================================================
format_0204B9F4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 0204B9F4 f8412de9
    sub      sp, sp, #0x5c            @ 0204B9F8 5cd04de2
    mov      r7, r0                   @ 0204B9FC 0070a0e1
    mov      r6, r1                   @ 0204BA00 0160a0e1
    mov      r5, r2                   @ 0204BA04 0250a0e1
    bl       sub_0204A5D8             @ 0204BA08 f2faffeb
    cmp      r0, #0                   @ 0204BA0C 000050e3
    addeq    sp, sp, #0x5c            @ 0204BA10 5cd08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 0204BA14 f881bd08
    ldrh     r8, [r5, #2]             @ 0204BA18 b280d5e1
    ldrb     r4, [r7, #7]             @ 0204BA1C 0740d7e5
    ldr      r0, [r5, #4]             @ 0204BA20 040095e5
    bl       sub_02073C60             @ 0204BA24 8da000eb
    stm      sp, {r4, r6}             @ 0204BA28 50008de8
    asr      r2, r8, #8               @ 0204BA2C 4824a0e1
    lsl      r1, r8, #8               @ 0204BA30 0814a0e1
    str      r0, [sp, #8]             @ 0204BA34 08008de5
    and      r0, r1, #0xff00          @ 0204BA38 ff0c01e2
    and      r2, r2, #0xff            @ 0204BA3C ff2002e2
    orr      r0, r2, r0               @ 0204BA40 000082e1
    lsl      r0, r0, #0x10            @ 0204BA44 0008a0e1
    lsr      ip, r0, #0x10            @ 0204BA48 20c8a0e1
    ldr      r3, [pc, #0x144]         @ 0204BA4C 44319fe5 | string "Process data, packet type: %d, %d bytes (%s:%d)\n"
    mov      r0, #7                   @ 0204BA50 0700a0e3
    mov      r1, #0                   @ 0204BA54 0010a0e3
    mov      r2, #8                   @ 0204BA58 0820a0e3
    str      ip, [sp, #0xc]           @ 0204BA5C 0cc08de5
    bl       sub_02035E3C             @ 0204BA60 f5a8ffeb
    cmp      r4, #5                   @ 0204BA64 050054e3
    beq      loc_0204BA74             @ 0204BA68 0100000a
    cmp      r4, #7                   @ 0204BA6C 070054e3
    bne      loc_0204BB0C             @ 0204BA70 2500001a
loc_0204BA74:
    cmp      r6, #0x14                @ 0204BA74 140056e3
    addlt    sp, sp, #0x5c            @ 0204BA78 5cd08db2
    poplt    {r3, r4, r5, r6, r7, r8, pc} @ 0204BA7C f881bdb8
    add      r3, sp, #0x10            @ 0204BA80 10308de2
    mov      r2, #0xa                 @ 0204BA84 0a20a0e3
loc_0204BA88:
    ldrb     r1, [r7]                 @ 0204BA88 0010d7e5
    ldrb     r0, [r7, #1]             @ 0204BA8C 0100d7e5
    add      r7, r7, #2               @ 0204BA90 027087e2
    subs     r2, r2, #1               @ 0204BA94 012052e2
    strb     r0, [r3, #1]             @ 0204BA98 0100c3e5
    strb     r1, [r3], #2             @ 0204BA9C 0210c3e4
    bne      loc_0204BA88             @ 0204BAA0 f8ffff1a
    ldr      r3, [sp, #0x18]          @ 0204BAA4 18309de5
    lsr      r1, r3, #0x18            @ 0204BAA8 231ca0e1
    lsr      r0, r3, #8               @ 0204BAAC 2304a0e1
    lsl      r2, r3, #8               @ 0204BAB0 0324a0e1
    and      r1, r1, #0xff            @ 0204BAB4 ff1001e2
    and      r0, r0, #0xff00          @ 0204BAB8 ff0c00e2
    lsl      r3, r3, #0x18            @ 0204BABC 033ca0e1
    orr      r0, r1, r0               @ 0204BAC0 000081e1
    and      r2, r2, #0xff0000        @ 0204BAC4 ff2802e2
    and      r1, r3, #0xff000000      @ 0204BAC8 ff1403e2
    orr      r0, r2, r0               @ 0204BACC 000082e1
    orr      r0, r1, r0               @ 0204BAD0 000081e1
    bl       sub_0204A458             @ 0204BAD4 5ffaffeb
    cmp      r0, #0                   @ 0204BAD8 000050e3
    addeq    sp, sp, #0x5c            @ 0204BADC 5cd08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 0204BAE0 f881bd08
    cmp      r4, #5                   @ 0204BAE4 050054e3
    add      r1, sp, #0x10            @ 0204BAE8 10108de2
    mov      r2, r5                   @ 0204BAEC 0520a0e1
    bne      loc_0204BB00             @ 0204BAF0 0200001a
    bl       format_0204B5E8          @ 0204BAF4 bbfeffeb
    add      sp, sp, #0x5c            @ 0204BAF8 5cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0204BAFC f881bde8
loc_0204BB00:
    bl       format_0204B700          @ 0204BB00 fefeffeb
    add      sp, sp, #0x5c            @ 0204BB04 5cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0204BB08 f881bde8
loc_0204BB0C:
    cmp      r6, #0x15                @ 0204BB0C 150056e3
    addlt    sp, sp, #0x5c            @ 0204BB10 5cd08db2
    poplt    {r3, r4, r5, r6, r7, r8, pc} @ 0204BB14 f881bdb8
    add      r3, sp, #0x10            @ 0204BB18 10308de2
    mov      r2, #0xa                 @ 0204BB1C 0a20a0e3
loc_0204BB20:
    ldrb     r1, [r7]                 @ 0204BB20 0010d7e5
    ldrb     r0, [r7, #1]             @ 0204BB24 0100d7e5
    add      r7, r7, #2               @ 0204BB28 027087e2
    subs     r2, r2, #1               @ 0204BB2C 012052e2
    strb     r0, [r3, #1]             @ 0204BB30 0100c3e5
    strb     r1, [r3], #2             @ 0204BB34 0210c3e4
    bne      loc_0204BB20             @ 0204BB38 f8ffff1a
    ldrb     r0, [r7]                 @ 0204BB3C 0000d7e5
    strb     r0, [r3]                 @ 0204BB40 0000c3e5
    ldr      r3, [sp, #0x18]          @ 0204BB44 18309de5
    lsr      r1, r3, #0x18            @ 0204BB48 231ca0e1
    lsr      r0, r3, #8               @ 0204BB4C 2304a0e1
    lsl      r2, r3, #8               @ 0204BB50 0324a0e1
    and      r1, r1, #0xff            @ 0204BB54 ff1001e2
    and      r0, r0, #0xff00          @ 0204BB58 ff0c00e2
    lsl      r3, r3, #0x18            @ 0204BB5C 033ca0e1
    orr      r0, r1, r0               @ 0204BB60 000081e1
    and      r2, r2, #0xff0000        @ 0204BB64 ff2802e2
    and      r1, r3, #0xff000000      @ 0204BB68 ff1403e2
    orr      r0, r2, r0               @ 0204BB6C 000082e1
    orr      r0, r1, r0               @ 0204BB70 000081e1
    bl       sub_0204A458             @ 0204BB74 37faffeb
    cmp      r0, #0                   @ 0204BB78 000050e3
    addeq    sp, sp, #0x5c            @ 0204BB7C 5cd08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 0204BB80 f881bd08
    add      r1, sp, #0x10            @ 0204BB84 10108de2
    mov      r2, r5                   @ 0204BB88 0520a0e1
    bl       format_0204B848          @ 0204BB8C 2dffffeb
    add      sp, sp, #0x5c            @ 0204BB90 5cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0204BB94 f881bde8
    .word    0x0214E5B4          @ 0204BB98 | ptr to string "Process data, packet type: %d, %d bytes (%s:%d)\n"

@ ======================================================================
@ sub_0204BB9C  [arm]  addr=0x0204BB9C size=0x100  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035E3C, sub_02035FB4, timer_020358B4, thunk_0201E944, sub_0201EA14
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204BB9C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0204BB9C f8432de9
    sub      sp, sp, #0x48            @ 0204BBA0 48d04de2
    mov      r7, r3                   @ 0204BBA4 0370a0e1
    mov      sb, r0                   @ 0204BBA8 0090a0e1
    mov      r5, r2                   @ 0204BBAC 0250a0e1
    mov      r4, #4                   @ 0204BBB0 0440a0e3
    mov      r8, r1                   @ 0204BBB4 0180a0e1
    ldr      r3, [pc, #0x224]         @ 0204BBB8 24329fe5 | ptr 0x0214F380
    mov      r1, r4                   @ 0204BBBC 0410a0e1
    mov      r0, #3                   @ 0204BBC0 0300a0e3
    mov      r2, #0x40                @ 0204BBC4 4020a0e3
    bl       sub_02035E3C             @ 0204BBC8 9ba8ffeb
    cmp      sb, #0                   @ 0204BBCC 000059e3
    ldreq    r6, [pc, #0x210]         @ 0204BBD0 10629f05 | ptr 0x0214E5EC
    beq      loc_0204BBE8             @ 0204BBD4 0300000a
    add      r0, r4, #0xd90           @ 0204BBD8 d90e84e2
    bl       sub_02035FB4             @ 0204BBDC f4a8ffeb
    mov      r6, r0                   @ 0204BBE0 0060a0e1
    str      r6, [sb]                 @ 0204BBE4 006089e5
loc_0204BBE8:
    bl       timer_020358B4           @ 0204BBE8 31a7ffeb
    bl       thunk_0201E944           @ 0204BBEC 544bffeb
    mov      r1, r7                   @ 0204BBF0 0710a0e1
    add      r0, r6, #4               @ 0204BBF4 040086e2
    bl       sub_0201EA14             @ 0204BBF8 854bffeb
    ldr      r1, [sp, #0x68]          @ 0204BBFC 68109de5
    add      r0, r6, #0x44            @ 0204BC00 440086e2
    bl       sub_0201EA14             @ 0204BC04 824bffeb
    str      r5, [r6, #0xc0]          @ 0204BC08 c05086e5
    mov      r5, #0                   @ 0204BC0C 0050a0e3
    str      r5, [r6, #0xac]          @ 0204BC10 ac5086e5
    str      r5, [r6, #0xb0]          @ 0204BC14 b05086e5
    str      r8, [r6]                 @ 0204BC18 008086e5
    mov      r1, #1                   @ 0204BC1C 0110a0e3
    str      r1, [r6, #0xb8]          @ 0204BC20 b81086e5
    ldr      r0, [sp, #0x8c]          @ 0204BC24 8c009de5
    ldr      r1, [sp, #0x74]          @ 0204BC28 74109de5
    str      r0, [r6, #0x10c]         @ 0204BC2C 0c0186e5
    str      r1, [r6, #0x88]          @ 0204BC30 881086e5
    ldr      r0, [sp, #0x78]          @ 0204BC34 78009de5
    ldr      r1, [sp, #0x7c]          @ 0204BC38 7c109de5
    str      r0, [r6, #0x8c]          @ 0204BC3C 8c0086e5
    str      r1, [r6, #0x90]          @ 0204BC40 901086e5
    ldr      r0, [sp, #0x80]          @ 0204BC44 80009de5
    ldr      r1, [sp, #0x84]          @ 0204BC48 84109de5
    str      r0, [r6, #0x94]          @ 0204BC4C 940086e5
    ldr      r0, [sp, #0x88]          @ 0204BC50 88009de5
    str      r1, [r6, #0x98]          @ 0204BC54 981086e5
    str      r0, [r6, #0x9c]          @ 0204BC58 9c0086e5
    str      r5, [r6, #0xa0]          @ 0204BC5C a05086e5
    str      r5, [r6, #0xa4]          @ 0204BC60 a45086e5
    ldr      r0, [sp, #0x6c]          @ 0204BC64 6c009de5
    str      r5, [r6, #0xd4]          @ 0204BC68 d45086e5
    str      r0, [r6, #0xbc]          @ 0204BC6C bc0086e5
    ldr      r0, [sp, #0x70]          @ 0204BC70 70009de5
    str      r5, [r6, #0xc4]          @ 0204BC74 c45086e5
    str      r0, [r6, #0xc8]          @ 0204BC78 c80086e5
    str      r5, [r6, #0x104]         @ 0204BC7C 045186e5
    add      r0, r6, #0x100           @ 0204BC80 010c86e2
    strh     r5, [r0, #8]             @ 0204BC84 b850c0e1
    str      r5, [r6, #0xa8]          @ 0204BC88 a85086e5
    str      r5, [r6, #0xb4]          @ 0204BC8C b45086e5
    ldr      r4, [pc, #0x154]         @ 0204BC90 54419fe5
    strb     r5, [r6, #0x110]         @ 0204BC94 1051c6e5
    mov      r8, #0xff                @ 0204BC98 ff80a0e3

@ ======================================================================
@ sub_0204BC9C  [arm]  addr=0x0204BC9C size=0x38  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0201E910, sub_0204BC9C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204BC9C:
    .arm
    bl       sub_0201E910             @ 0204BC9C 1b4bffeb
    smull    r1, r2, r4, r0           @ 0204BCA0 9410c2e0
    add      r3, r6, r5               @ 0204BCA4 053086e0
    add      r5, r5, #1               @ 0204BCA8 015085e2
    add      r2, r0, r2               @ 0204BCAC 022080e0
    lsr      r1, r0, #0x1f            @ 0204BCB0 a01fa0e1
    add      r2, r1, r2, asr #7       @ 0204BCB4 c22381e0
    smull    r1, r2, r8, r2           @ 0204BCB8 9812c2e0
    sub      r2, r0, r1               @ 0204BCBC 012040e0
    strb     r2, [r3, #0x84]          @ 0204BCC0 8420c3e5
    cmp      r5, #4                   @ 0204BCC4 040055e3
    blt      sub_0204BC9C             @ 0204BCC8 f3ffffba
    mov      r2, #0                   @ 0204BCCC 0020a0e3
    mvn      r1, #0                   @ 0204BCD0 0010e0e3

@ ======================================================================
@ wifi_net_0204BCD4  [arm]  addr=0x0204BCD4 size=0x134  category=wifi_net
@   - References strings: "%s.master.gs.nintendowifi.net"
@   - Calls: wifi_net_0204BCD4, sub_0201C62C, sub_0204C370, sub_02004F4C, sub_0204C3E0, sub_02073C60, sub_02035E3C
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0204BCD4:
    .arm
    add      r0, r6, r2, lsl #2       @ 0204BCD4 020186e0
    add      r2, r2, #1               @ 0204BCD8 012082e2
    str      r1, [r0, #0xd8]          @ 0204BCDC d81080e5
    cmp      r2, #0xa                 @ 0204BCE0 0a0052e3
    blt      wifi_net_0204BCD4        @ 0204BCE4 faffffba
    mov      r1, #0                   @ 0204BCE8 0010a0e3
    add      r0, r6, #0x114           @ 0204BCEC 450f86e2
    mov      r2, #0xc80               @ 0204BCF0 322da0e3
    str      r1, [r6, #0x100]         @ 0204BCF4 001186e5
    bl       sub_0201C62C             @ 0204BCF8 4b42ffeb
    bl       sub_0204C370             @ 0204BCFC 9b0100eb
    ldr      r0, [sp, #0x6c]          @ 0204BD00 6c009de5
    cmp      r0, #0                   @ 0204BD04 000050e3
    beq      loc_0204BDAC             @ 0204BD08 2700000a
    ldr      r0, [pc, #0xdc]          @ 0204BD0C dc009fe5
    ldrsb    r5, [r0]                 @ 0204BD10 d050d0e1
    cmp      r5, #0                   @ 0204BD14 000055e3
    bne      loc_0204BD2C             @ 0204BD18 0300001a
    ldr      r1, [pc, #0xd0]          @ 0204BD1C d0109fe5 | string "%s.master.gs.nintendowifi.net"
    add      r0, sp, #8               @ 0204BD20 08008de2
    mov      r2, r7                   @ 0204BD24 0720a0e1
    bl       sub_02004F4C             @ 0204BD28 87e4feeb
loc_0204BD2C:
    ldr      r0, [pc, #0xbc]          @ 0204BD2C bc009fe5
    ldr      r1, [pc, #0xc0]          @ 0204BD30 c0109fe5
    cmp      r5, #0                   @ 0204BD34 000055e3
    addeq    r0, sp, #8               @ 0204BD38 08008d02
    add      r2, r6, #0xcc            @ 0204BD3C cc2086e2
    mov      r3, #0                   @ 0204BD40 0030a0e3
    bl       sub_0204C3E0             @ 0204BD44 a50100eb
    mov      r4, r0                   @ 0204BD48 0040a0e1
    cmp      r4, #1                   @ 0204BD4C 010054e3
    bne      loc_0204BD84             @ 0204BD50 0b00001a
    cmp      r5, #0                   @ 0204BD54 000055e3
    ldrne    r5, [pc, #0x90]          @ 0204BD58 90509f15
    ldr      r0, [r6, #0xd0]          @ 0204BD5C d00096e5
    addeq    r5, sp, #8               @ 0204BD60 08508d02
    bl       sub_02073C60             @ 0204BD64 bd9f00eb
    str      r5, [sp]                 @ 0204BD68 00508de5
    str      r0, [sp, #4]             @ 0204BD6C 04008de5
    ldr      r3, [pc, #0x84]          @ 0204BD70 84309fe5 | ptr 0x0214F3B4
    mov      r0, #3                   @ 0204BD74 0300a0e3
    mov      r1, #0                   @ 0204BD78 0010a0e3
    mov      r2, #0x10                @ 0204BD7C 1020a0e3
    b        loc_0204BDA4             @ 0204BD80 070000ea
loc_0204BD84:
    cmp      r5, #0                   @ 0204BD84 000055e3
    ldrne    r5, [pc, #0x60]          @ 0204BD88 60509f15
    ldr      r3, [pc, #0x6c]          @ 0204BD8C 6c309fe5 | ptr 0x0214F3C8
    addeq    r5, sp, #8               @ 0204BD90 08508d02
    mov      r0, #3                   @ 0204BD94 0300a0e3
    mov      r1, #0                   @ 0204BD98 0010a0e3
    mov      r2, #1                   @ 0204BD9C 0120a0e3
    str      r5, [sp]                 @ 0204BDA0 00508de5
loc_0204BDA4:
    bl       sub_02035E3C             @ 0204BDA4 24a8ffeb
    b        loc_0204BDB0             @ 0204BDA8 000000ea
loc_0204BDAC:
    mov      r4, #1                   @ 0204BDAC 0140a0e3
loc_0204BDB0:
    cmp      r4, #0                   @ 0204BDB0 000054e3
    addne    sp, sp, #0x48            @ 0204BDB4 48d08d12
    movne    r0, #0                   @ 0204BDB8 0000a013
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204BDBC f883bd18
    mov      r4, #3                   @ 0204BDC0 0340a0e3
    ldr      r3, [pc, #0x38]          @ 0204BDC4 38309fe5 | ptr 0x0214F3E8
    mov      r0, r4                   @ 0204BDC8 0400a0e1
    mov      r1, #4                   @ 0204BDCC 0410a0e3
    mov      r2, #1                   @ 0204BDD0 0120a0e3
    bl       sub_02035E3C             @ 0204BDD4 18a8ffeb
    mov      r0, r4                   @ 0204BDD8 0400a0e1
    add      sp, sp, #0x48            @ 0204BDDC 48d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204BDE0 f883bde8
    .word    0x0214F380          @ 0204BDE4
    .word    0x0214E5EC          @ 0204BDE8
    .word    0x80808081          @ 0204BDEC
    .word    0x02164DF4          @ 0204BDF0
    .word    0x0214F394          @ 0204BDF4 | ptr to string "%s.master.gs.nintendowifi.net"
    .word    0x00006CFC          @ 0204BDF8
    .word    0x0214F3B4          @ 0204BDFC
    .word    0x0214F3C8          @ 0204BE00
    .word    0x0214F3E8          @ 0204BE04

@ ======================================================================
@ sub_0204BE08  [arm]  addr=0x0204BE08 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035E3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204BE08:
    .arm
    push     {r3, r4, r5, lr}         @ 0204BE08 38402de9
    ldr      r3, [pc, #0x28]          @ 0204BE0C 28309fe5 | ptr 0x0214F418
    mov      r5, r0                   @ 0204BE10 0050a0e1
    mov      r4, r1                   @ 0204BE14 0140a0e1
    mov      r0, #3                   @ 0204BE18 0300a0e3
    mov      r1, #4                   @ 0204BE1C 0410a0e3
    mov      r2, #0x40                @ 0204BE20 4020a0e3
    bl       sub_02035E3C             @ 0204BE24 04a8ffeb
    cmp      r5, #0                   @ 0204BE28 000055e3
    ldreq    r0, [pc, #0xc]           @ 0204BE2C 0c009f05 | ptr 0x0214E5E8
    ldreq    r5, [r0]                 @ 0204BE30 00509005
    str      r4, [r5, #0xa0]          @ 0204BE34 a04085e5
    pop      {r3, r4, r5, pc}         @ 0204BE38 3880bde8
    .word    0x0214F418          @ 0204BE3C
    .word    0x0214E5E8          @ 0204BE40

@ ======================================================================
@ sub_0204BE44  [arm]  addr=0x0204BE44 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035E3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204BE44:
    .arm
    push     {r3, r4, r5, lr}         @ 0204BE44 38402de9
    ldr      r3, [pc, #0x28]          @ 0204BE48 28309fe5 | ptr 0x0214F43C
    mov      r5, r0                   @ 0204BE4C 0050a0e1
    mov      r4, r1                   @ 0204BE50 0140a0e1
    mov      r0, #3                   @ 0204BE54 0300a0e3
    mov      r1, #4                   @ 0204BE58 0410a0e3
    mov      r2, #0x40                @ 0204BE5C 4020a0e3
    bl       sub_02035E3C             @ 0204BE60 f5a7ffeb
    cmp      r5, #0                   @ 0204BE64 000055e3
    ldreq    r0, [pc, #0xc]           @ 0204BE68 0c009f05 | ptr 0x0214E5E8
    ldreq    r5, [r0]                 @ 0204BE6C 00509005
    str      r4, [r5, #0xa4]          @ 0204BE70 a44085e5
    pop      {r3, r4, r5, pc}         @ 0204BE74 3880bde8
    .word    0x0214F43C          @ 0204BE78
    .word    0x0214E5E8          @ 0204BE7C

@ ======================================================================
@ sub_0204BE80  [arm]  addr=0x0204BE80 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035E3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204BE80:
    .arm
    push     {r3, r4, r5, lr}         @ 0204BE80 38402de9
    ldr      r3, [pc, #0x28]          @ 0204BE84 28309fe5 | ptr 0x0214F464
    mov      r5, r0                   @ 0204BE88 0050a0e1
    mov      r4, r1                   @ 0204BE8C 0140a0e1
    mov      r0, #3                   @ 0204BE90 0300a0e3
    mov      r1, #4                   @ 0204BE94 0410a0e3
    mov      r2, #0x40                @ 0204BE98 4020a0e3
    bl       sub_02035E3C             @ 0204BE9C e6a7ffeb
    cmp      r5, #0                   @ 0204BEA0 000055e3
    ldreq    r0, [pc, #0xc]           @ 0204BEA4 0c009f05 | ptr 0x0214E5E8
    ldreq    r5, [r0]                 @ 0204BEA8 00509005
    str      r4, [r5, #0xa8]          @ 0204BEAC a84085e5
    pop      {r3, r4, r5, pc}         @ 0204BEB0 3880bde8
    .word    0x0214F464          @ 0204BEB4
    .word    0x0214E5E8          @ 0204BEB8

@ ======================================================================
@ filesys_0204BEBC  [arm]  addr=0x0204BEBC size=0x3C  category=filesys (inferred)
@   - General logic (not yet identified)
@   - Calls: filesys_0204C004, filesys_0204BEF8, timer_0204D364
@   - Called from 2 known site(s)
@ ======================================================================
filesys_0204BEBC:
    .arm
    push     {r4, lr}                 @ 0204BEBC 10402de9
    movs     r4, r0                   @ 0204BEC0 0040b0e1
    ldreq    r0, [pc, #0x28]          @ 0204BEC4 28009f05 | ptr 0x0214E5E8
    ldreq    r4, [r0]                 @ 0204BEC8 00409005
    ldr      r0, [r4, #0xbc]          @ 0204BECC bc0094e5
    cmp      r0, #0                   @ 0204BED0 000050e3
    beq      loc_0204BEE0             @ 0204BED4 0100000a
    mov      r0, r4                   @ 0204BED8 0400a0e1
    bl       filesys_0204C004         @ 0204BEDC 480000eb
loc_0204BEE0:
    mov      r0, r4                   @ 0204BEE0 0400a0e1
    bl       filesys_0204BEF8         @ 0204BEE4 030000eb
    mov      r0, r4                   @ 0204BEE8 0400a0e1
    bl       timer_0204D364           @ 0204BEEC 1c0500eb
    pop      {r4, pc}                 @ 0204BEF0 1080bde8
    .word    0x0214E5E8          @ 0204BEF4

@ ======================================================================
@ filesys_0204BEF8  [arm]  addr=0x0204BEF8 size=0x10C  category=filesys (inferred)
@   - Contains a loop
@   - Calls: sub_0203567C, sub_020353F0, sub_02035E3C, sub_02035F14, sub_0204D3A8
@   - Called from 1 known site(s)
@ ======================================================================
filesys_0204BEF8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0204BEF8 f04f2de9
    sub      sp, sp, #0x14            @ 0204BEFC 14d04de2
    mov      r1, #8                   @ 0204BF00 0810a0e3
    mov      sl, r0                   @ 0204BF04 00a0a0e1
    str      r1, [sp, #8]             @ 0204BF08 08108de5
    ldr      r0, [sl, #0xc4]          @ 0204BF0C c4009ae5
    cmp      r0, #0                   @ 0204BF10 000050e3
    addeq    sp, sp, #0x14            @ 0204BF14 14d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204BF18 f08fbd08
    ldr      r0, [sl]                 @ 0204BF1C 00009ae5
    bl       sub_0203567C             @ 0204BF20 d5a5ffeb
    cmp      r0, #0                   @ 0204BF24 000050e3
    addeq    sp, sp, #0x14            @ 0204BF28 14d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204BF2C f08fbd08
    ldr      r8, [pc, #0xbc]          @ 0204BF30 bc809fe5
    mov      r5, #3                   @ 0204BF34 0350a0e3
    add      sb, sp, #0xc             @ 0204BF38 0c908de2
    add      fp, sp, #8               @ 0204BF3C 08b08de2
    mov      r7, #0                   @ 0204BF40 0070a0e3
    mvn      r4, #0                   @ 0204BF44 0040e0e3
loc_0204BF48:
    stm      sp, {sb, fp}             @ 0204BF48 000a8de8
    ldr      r0, [sl]                 @ 0204BF4C 00009ae5
    mov      r1, r8                   @ 0204BF50 0810a0e1
    mov      r2, #0xff                @ 0204BF54 ff20a0e3
    mov      r3, r7                   @ 0204BF58 0730a0e1
    bl       sub_020353F0             @ 0204BF5C 23a5ffeb
    mov      r6, r0                   @ 0204BF60 0060a0e1
    cmp      r6, r4                   @ 0204BF64 040056e1
    mov      r2, #0x10                @ 0204BF68 1020a0e3
    beq      loc_0204BFB8             @ 0204BF6C 1100000a
    ldr      r3, [pc, #0x80]          @ 0204BF70 80309fe5 | ptr 0x0214F48C
    strb     r7, [r8, r6]             @ 0204BF74 0670c8e7
    mov      r0, r5                   @ 0204BF78 0500a0e1
    mov      r1, r7                   @ 0204BF7C 0710a0e1
    str      r6, [sp]                 @ 0204BF80 00608de5
    bl       sub_02035E3C             @ 0204BF84 aca7ffeb
    mov      r0, r5                   @ 0204BF88 0500a0e1
    mov      r1, r7                   @ 0204BF8C 0710a0e1
    mov      r2, #0x20                @ 0204BF90 2020a0e3
    mov      r3, r8                   @ 0204BF94 0830a0e1
    str      r6, [sp]                 @ 0204BF98 00608de5
    bl       sub_02035F14             @ 0204BF9C dca7ffeb
    mov      r2, r6                   @ 0204BFA0 0620a0e1
    mov      r0, sl                   @ 0204BFA4 0a00a0e1
    mov      r1, r8                   @ 0204BFA8 0810a0e1
    mov      r3, sb                   @ 0204BFAC 0930a0e1
    bl       sub_0204D3A8             @ 0204BFB0 fc0400eb
    b        loc_0204BFDC             @ 0204BFB4 080000ea
loc_0204BFB8:
    cmp      r6, #0                   @ 0204BFB8 000056e3
    str      r6, [sp]                 @ 0204BFBC 00608de5
    mov      r0, #3                   @ 0204BFC0 0300a0e3
    mov      r1, r7                   @ 0204BFC4 0710a0e1
    bne      loc_0204BFD4             @ 0204BFC8 0100001a
    ldr      r3, [pc, #0x28]          @ 0204BFCC 28309fe5 | ptr 0x0214F4B0
    b        loc_0204BFD8             @ 0204BFD0 000000ea
loc_0204BFD4:
    ldr      r3, [pc, #0x24]          @ 0204BFD4 24309fe5 | ptr 0x0214F4F0
loc_0204BFD8:
    bl       sub_02035E3C             @ 0204BFD8 97a7ffeb
loc_0204BFDC:
    ldr      r0, [sl]                 @ 0204BFDC 00009ae5
    bl       sub_0203567C             @ 0204BFE0 a5a5ffeb
    cmp      r0, #0                   @ 0204BFE4 000050e3
    bne      loc_0204BF48             @ 0204BFE8 d6ffff1a
    add      sp, sp, #0x14            @ 0204BFEC 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204BFF0 f08fbde8
    .word    0x02164E34          @ 0204BFF4
    .word    0x0214F48C          @ 0204BFF8
    .word    0x0214F4B0          @ 0204BFFC
    .word    0x0214F4F0          @ 0204C000

@ ======================================================================
@ filesys_0204C004  [arm]  addr=0x0204C004 size=0x8C  category=filesys
@   - References strings: "No challenge value was received from the"
@   - Calls: timer_020358B4, sub_02035E3C, sub_0204C0AC, format_0204C090
@   - Called from 1 known site(s)
@ ======================================================================
filesys_0204C004:
    .arm
    push     {r3, r4, r5, lr}         @ 0204C004 38402de9
    mov      r4, r0                   @ 0204C008 0040a0e1
    bl       timer_020358B4           @ 0204C00C 28a6ffeb
    ldr      r1, [r4]                 @ 0204C010 001094e5
    cmn      r1, #1                   @ 0204C014 010071e3
    bne      loc_0204C034             @ 0204C018 0500001a
    ldr      r3, [pc, #0x108]         @ 0204C01C 08319fe5 | ptr 0x0214F52C
    mov      r0, #3                   @ 0204C020 0300a0e3
    mov      r1, #0                   @ 0204C024 0010a0e3
    mov      r2, #2                   @ 0204C028 0220a0e3
    bl       sub_02035E3C             @ 0204C02C 82a7ffeb
    pop      {r3, r4, r5, pc}         @ 0204C030 3880bde8
loc_0204C034:
    ldr      r3, [r4, #0xb8]          @ 0204C034 b83094e5
    cmp      r3, #0                   @ 0204C038 000053e3
    ble      sub_0204C0AC             @ 0204C03C 1a0000da
    ldr      r2, [r4, #0xac]          @ 0204C040 ac2094e5
    ldr      r1, [pc, #0xe4]          @ 0204C044 e4109fe5
    sub      r2, r0, r2               @ 0204C048 022040e0
    cmp      r2, r1                   @ 0204C04C 010052e1
    bls      sub_0204C0AC             @ 0204C050 1500009a
    cmp      r3, #4                   @ 0204C054 040053e3
    blt      format_0204C090          @ 0204C058 0c0000ba
    mov      r5, #0                   @ 0204C05C 0050a0e3
    ldr      r3, [pc, #0xcc]          @ 0204C060 cc309fe5 | ptr 0x0214F540
    mov      r1, r5                   @ 0204C064 0510a0e1
    mov      r0, #3                   @ 0204C068 0300a0e3
    mov      r2, #1                   @ 0204C06C 0120a0e3
    bl       sub_02035E3C             @ 0204C070 71a7ffeb
    ldr      r2, [r4, #0x10c]         @ 0204C074 0c2194e5
    ldr      r3, [r4, #0x9c]          @ 0204C078 9c3094e5
    ldr      r1, [pc, #0xb4]          @ 0204C07C b4109fe5 | string "No challenge value was received from the master "
    mov      r0, #5                   @ 0204C080 0500a0e3
    str      r5, [r4, #0xb8]          @ 0204C084 b85084e5
    blx      r3                       @ 0204C088 33ff2fe1
    pop      {r3, r4, r5, pc}         @ 0204C08C 3880bde8

@ ======================================================================
@ format_0204C090  [arm]  addr=0x0204C090 size=0x1C  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_0204D9A4
@   - Called from 1 known site(s)
@ ======================================================================
format_0204C090:
    .arm
    mov      r0, r4                   @ 0204C090 0400a0e1
    mov      r1, #3                   @ 0204C094 0310a0e3
    bl       format_0204D9A4          @ 0204C098 410600eb
    ldr      r0, [r4, #0xb8]          @ 0204C09C b80094e5
    add      r0, r0, #1               @ 0204C0A0 010080e2
    str      r0, [r4, #0xb8]          @ 0204C0A4 b80084e5
    b        loc_0204C108             @ 0204C0A8 160000ea

@ ======================================================================
@ sub_0204C0AC  [arm]  addr=0x0204C0AC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204C0D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C0AC:
    .arm
    ldr      r1, [r4, #0xb4]          @ 0204C0AC b41094e5
    cmp      r1, #0                   @ 0204C0B0 000051e3
    beq      sub_0204C0D8             @ 0204C0B4 0700000a
    ldr      r2, [r4, #0xac]          @ 0204C0B8 ac2094e5
    ldr      r1, [pc, #0x6c]          @ 0204C0BC 6c109fe5
    sub      r2, r0, r2               @ 0204C0C0 022040e0
    cmp      r2, r1                   @ 0204C0C4 010052e1
    bls      sub_0204C0D8             @ 0204C0C8 0200009a
    mov      r0, r4                   @ 0204C0CC 0400a0e1
    mov      r1, #1                   @ 0204C0D0 0110a0e3
    b        loc_0204C104             @ 0204C0D4 0a0000ea

@ ======================================================================
@ sub_0204C0D8  [arm]  addr=0x0204C0D8 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: format_0204D9A4, timer_020358B4, timer_0204D908
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C0D8:
    .arm
    ldr      r3, [r4, #0xac]          @ 0204C0D8 ac3094e5
    ldr      r1, [pc, #0x58]          @ 0204C0DC 58109fe5
    sub      r2, r0, r3               @ 0204C0E0 032040e0
    cmp      r2, r1                   @ 0204C0E4 010052e1
    bhi      loc_0204C0FC             @ 0204C0E8 0300008a
    cmp      r3, #0                   @ 0204C0EC 000053e3
    beq      loc_0204C0FC             @ 0204C0F0 0100000a
    cmp      r0, r3                   @ 0204C0F4 030050e1
    bhs      loc_0204C108             @ 0204C0F8 0200002a
loc_0204C0FC:
    mov      r0, r4                   @ 0204C0FC 0400a0e1
    mov      r1, #0                   @ 0204C100 0010a0e3
loc_0204C104:
    bl       format_0204D9A4          @ 0204C104 260600eb
loc_0204C108:
    bl       timer_020358B4           @ 0204C108 e9a5ffeb
    ldr      r2, [r4, #0xb0]          @ 0204C10C b02094e5
    ldr      r1, [pc, #0x28]          @ 0204C110 28109fe5
    sub      r0, r0, r2               @ 0204C114 020040e0
    cmp      r0, r1                   @ 0204C118 010050e1
    popls    {r3, r4, r5, pc}         @ 0204C11C 3880bd98
    mov      r0, r4                   @ 0204C120 0400a0e1
    bl       timer_0204D908           @ 0204C124 f70500eb
    pop      {r3, r4, r5, pc}         @ 0204C128 3880bde8
    .word    0x0214F52C          @ 0204C12C
    .word    0x00002710          @ 0204C130
    .word    0x0214F540          @ 0204C134
    .word    0x0214F580          @ 0204C138 | ptr to string "No challenge value was received from the master "
    .word    0x0000EA60          @ 0204C13C
    .word    0x00004E20          @ 0204C140

@ ======================================================================
@ sub_0204C144  [arm]  addr=0x0204C144 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035E3C, timer_020358B4, format_0204D9A4
@   - Called from 10 known site(s)
@ ======================================================================
sub_0204C144:
    .arm
    push     {r4, lr}                 @ 0204C144 10402de9
    ldr      r3, [pc, #0x90]          @ 0204C148 90309fe5 | ptr 0x0214F5B8
    mov      r4, r0                   @ 0204C14C 0040a0e1
    mov      r0, #3                   @ 0204C150 0300a0e3
    mov      r1, #4                   @ 0204C154 0410a0e3
    mov      r2, #0x40                @ 0204C158 4020a0e3
    bl       sub_02035E3C             @ 0204C15C 36a7ffeb
    cmp      r4, #0                   @ 0204C160 000054e3
    ldreq    r0, [pc, #0x78]          @ 0204C164 78009f05 | ptr 0x0214E5E8
    ldreq    r4, [r0]                 @ 0204C168 00409005
    ldr      r0, [r4, #0xbc]          @ 0204C16C bc0094e5
    cmp      r0, #0                   @ 0204C170 000050e3
    bne      loc_0204C190             @ 0204C174 0500001a
    mov      r1, #4                   @ 0204C178 0410a0e3
    ldr      r3, [pc, #0x64]          @ 0204C17C 64309fe5 | ptr 0x0214F5D4
    mov      r2, r1                   @ 0204C180 0120a0e1
    mov      r0, #3                   @ 0204C184 0300a0e3
    bl       sub_02035E3C             @ 0204C188 2ba7ffeb
    pop      {r4, pc}                 @ 0204C18C 1080bde8
loc_0204C190:
    bl       timer_020358B4           @ 0204C190 c7a5ffeb
    ldr      r2, [r4, #0xac]          @ 0204C194 ac2094e5
    ldr      r1, [pc, #0x4c]          @ 0204C198 4c109fe5
    sub      r0, r0, r2               @ 0204C19C 020040e0
    cmp      r0, r1                   @ 0204C1A0 010050e1
    bhs      loc_0204C1C8             @ 0204C1A4 0700002a
    ldr      r3, [pc, #0x40]          @ 0204C1A8 40309fe5 | ptr 0x0214F60C
    mov      r0, #3                   @ 0204C1AC 0300a0e3
    mov      r1, #4                   @ 0204C1B0 0410a0e3
    mov      r2, #8                   @ 0204C1B4 0820a0e3
    bl       sub_02035E3C             @ 0204C1B8 1fa7ffeb
    mov      r0, #1                   @ 0204C1BC 0100a0e3
    str      r0, [r4, #0xb4]          @ 0204C1C0 b40084e5
    pop      {r4, pc}                 @ 0204C1C4 1080bde8
loc_0204C1C8:
    mov      r0, r4                   @ 0204C1C8 0400a0e1
    mov      r1, #1                   @ 0204C1CC 0110a0e3
    bl       format_0204D9A4          @ 0204C1D0 f30500eb
    mov      r0, #0                   @ 0204C1D4 0000a0e3
    str      r0, [r4, #0xb4]          @ 0204C1D8 b40084e5
    pop      {r4, pc}                 @ 0204C1DC 1080bde8
    .word    0x0214F5B8          @ 0204C1E0
    .word    0x0214E5E8          @ 0204C1E4
    .word    0x0214F5D4          @ 0204C1E8
    .word    0x00002710          @ 0204C1EC
    .word    0x0214F60C          @ 0204C1F0

@ ======================================================================
@ sub_0204C1F4  [arm]  addr=0x0204C1F4 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035E3C, format_0204D9A4, sub_02035318, thunk_020358B0, sub_02035FE4
@   - Called from 3 known site(s)
@ ======================================================================
sub_0204C1F4:
    .arm
    push     {r4, lr}                 @ 0204C1F4 10402de9
    ldr      r3, [pc, #0x84]          @ 0204C1F8 84309fe5 | ptr 0x0214F63C
    mov      r4, r0                   @ 0204C1FC 0040a0e1
    mov      r0, #3                   @ 0204C200 0300a0e3
    mov      r1, #0                   @ 0204C204 0010a0e3
    mov      r2, #0x40                @ 0204C208 4020a0e3
    bl       sub_02035E3C             @ 0204C20C 0aa7ffeb
    cmp      r4, #0                   @ 0204C210 000054e3
    ldreq    r0, [pc, #0x6c]          @ 0204C214 6c009f05 | ptr 0x0214E5E8
    ldreq    r4, [r0]                 @ 0204C218 00409005
    ldr      r0, [r4, #0xbc]          @ 0204C21C bc0094e5
    cmp      r0, #0                   @ 0204C220 000050e3
    beq      loc_0204C234             @ 0204C224 0200000a
    mov      r0, r4                   @ 0204C228 0400a0e1
    mov      r1, #2                   @ 0204C22C 0210a0e3
    bl       format_0204D9A4          @ 0204C230 db0500eb
loc_0204C234:
    ldr      r0, [r4]                 @ 0204C234 000094e5
    cmn      r0, #1                   @ 0204C238 010070e3
    ldrne    r1, [r4, #0xc4]          @ 0204C23C c4109415
    cmpne    r1, #0                   @ 0204C240 00005113
    beq      loc_0204C24C             @ 0204C244 0000000a
    bl       sub_02035318             @ 0204C248 32a4ffeb
loc_0204C24C:
    mvn      r0, #0                   @ 0204C24C 0000e0e3
    str      r0, [r4]                 @ 0204C250 000084e5
    mov      r0, #0                   @ 0204C254 0000a0e3
    str      r0, [r4, #0xac]          @ 0204C258 ac0084e5
    ldr      r0, [r4, #0xc4]          @ 0204C25C c40094e5
    cmp      r0, #0                   @ 0204C260 000050e3
    beq      loc_0204C26C             @ 0204C264 0000000a
    bl       thunk_020358B0           @ 0204C268 90a5ffeb
loc_0204C26C:
    ldr      r0, [pc, #0x18]          @ 0204C26C 18009fe5 | ptr 0x0214E5EC
    cmp      r4, r0                   @ 0204C270 000054e1
    popeq    {r4, pc}                 @ 0204C274 1080bd08
    mov      r0, r4                   @ 0204C278 0400a0e1
    bl       sub_02035FE4             @ 0204C27C 58a7ffeb
    pop      {r4, pc}                 @ 0204C280 1080bde8
    .word    0x0214F63C          @ 0204C284
    .word    0x0214E5E8          @ 0204C288
    .word    0x0214E5EC          @ 0204C28C

@ ======================================================================
@ sub_0204C290  [arm]  addr=0x0204C290 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0204C2B0, sub_0204C2B8
@   - Called from 2 known site(s)
@ ======================================================================
sub_0204C290:
    .arm
    ldr      r3, [r0, #0x100]         @ 0204C290 003190e5
    cmp      r3, #0xfe                @ 0204C294 fe0053e3
    movge    r0, #0                   @ 0204C298 0000a0a3
    bxge     lr                       @ 0204C29C 1eff2fa1
    cmp      r1, #1                   @ 0204C2A0 010051e3
    blt      thunk_0204C2B0           @ 0204C2A4 010000ba
    cmp      r1, #0xfe                @ 0204C2A8 fe0051e3
    ble      sub_0204C2B8             @ 0204C2AC 010000da

@ ======================================================================
@ thunk_0204C2B0  [arm]  addr=0x0204C2B0 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0204C2B0:
    .arm
    mov      r0, #0                   @ 0204C2B0 0000a0e3
    bx       lr                       @ 0204C2B4 1eff2fe1

@ ======================================================================
@ sub_0204C2B8  [arm]  addr=0x0204C2B8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C2B8:
    .arm
    add      r2, r3, #1               @ 0204C2B8 012083e2
    str      r2, [r0, #0x100]         @ 0204C2BC 002180e5
    strb     r1, [r0, r3]             @ 0204C2C0 0310c0e7
    mov      r0, #1                   @ 0204C2C4 0100a0e3
    bx       lr                       @ 0204C2C8 1eff2fe1

@ ======================================================================
@ sub_0204C2CC  [arm]  addr=0x0204C2CC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02004F4C, sub_0204C304
@   - Called from 5 known site(s)
@ ======================================================================
sub_0204C2CC:
    .arm
    push     {r4, r5, lr}             @ 0204C2CC 30402de9
    sub      sp, sp, #0x14            @ 0204C2D0 14d04de2
    mov      r2, r1                   @ 0204C2D4 0120a0e1
    add      r4, sp, #0               @ 0204C2D8 00408de2
    mov      r5, r0                   @ 0204C2DC 0050a0e1
    ldr      r1, [pc, #0x18]          @ 0204C2E0 18109fe5 | ptr 0x0214F650
    mov      r0, r4                   @ 0204C2E4 0400a0e1
    bl       sub_02004F4C             @ 0204C2E8 17e3feeb
    mov      r0, r5                   @ 0204C2EC 0500a0e1
    mov      r1, r4                   @ 0204C2F0 0410a0e1
    bl       sub_0204C304             @ 0204C2F4 020000eb
    add      sp, sp, #0x14            @ 0204C2F8 14d08de2
    pop      {r4, r5, pc}             @ 0204C2FC 3080bde8
    .word    0x0214F650          @ 0204C300

@ ======================================================================
@ sub_0204C304  [arm]  addr=0x0204C304 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: strlen_0201E9F8, memcpy_0201C5C0
@   - Called from 7 known site(s)
@ ======================================================================
sub_0204C304:
    .arm
    push     {r4, r5, r6, lr}         @ 0204C304 70402de9
    mov      r6, r1                   @ 0204C308 0160a0e1
    mov      r4, r0                   @ 0204C30C 0040a0e1
    mov      r0, r6                   @ 0204C310 0600a0e1
    bl       strlen_0201E9F8          @ 0204C314 b749ffeb
    ldr      r3, [r4, #0x578]         @ 0204C318 783594e5
    ldr      r1, [pc, #0x48]          @ 0204C31C 48109fe5
    add      r5, r0, #1               @ 0204C320 015080e2
    sub      r0, r1, r3               @ 0204C324 030041e0
    cmp      r5, r0                   @ 0204C328 000055e1
    movgt    r5, r0                   @ 0204C32C 0050a0c1
    cmp      r5, #0                   @ 0204C330 000055e3
    movle    r0, #0                   @ 0204C334 0000a0d3
    pople    {r4, r5, r6, pc}         @ 0204C338 7080bdd8
    mov      r1, r6                   @ 0204C33C 0610a0e1
    mov      r2, r5                   @ 0204C340 0520a0e1
    add      r0, r4, r3               @ 0204C344 030084e0
    bl       memcpy_0201C5C0          @ 0204C348 9c40ffeb
    ldr      r0, [r4, #0x578]         @ 0204C34C 780594e5
    mov      r1, #0                   @ 0204C350 0010a0e3
    add      r0, r0, r5               @ 0204C354 050080e0
    str      r0, [r4, #0x578]         @ 0204C358 780584e5
    sub      r0, r0, #1               @ 0204C35C 010040e2
    strb     r1, [r4, r0]             @ 0204C360 0010c4e7
    mov      r0, #1                   @ 0204C364 0100a0e3
    pop      {r4, r5, r6, pc}         @ 0204C368 7080bde8
    .word    0x00000578          @ 0204C36C

@ ======================================================================
@ sub_0204C370  [arm]  addr=0x0204C370 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020356E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C370:
    .arm
    push     {r3, r4, r5, lr}         @ 0204C370 38402de9
    bl       sub_020356E4             @ 0204C374 daa4ffeb
    cmp      r0, #0                   @ 0204C378 000050e3
    popeq    {r3, r4, r5, pc}         @ 0204C37C 3880bd08
    ldr      r1, [pc, #0x50]          @ 0204C380 50109fe5
    mov      r5, #0                   @ 0204C384 0050a0e3
    ldr      ip, [pc, #0x4c]          @ 0204C388 4cc09fe5
    str      r5, [r1]                 @ 0204C38C 005081e5

@ ======================================================================
@ sub_0204C390  [arm]  addr=0x0204C390 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204C390
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C390:
    .arm
    ldr      r2, [r0, #0xc]           @ 0204C390 0c2090e5
    ldr      r4, [r2, r5, lsl #2]     @ 0204C394 054192e7
    cmp      r4, #0                   @ 0204C398 000054e3
    popeq    {r3, r4, r5, pc}         @ 0204C39C 3880bd08
    ldrb     r3, [r4]                 @ 0204C3A0 0030d4e5
    ldrb     r2, [r4, #1]             @ 0204C3A4 0120d4e5
    add      lr, ip, r5, lsl #2       @ 0204C3A8 05e18ce0
    strb     r3, [ip, r5, lsl #2]     @ 0204C3AC 0531cce7
    strb     r2, [lr, #1]             @ 0204C3B0 0120cee5
    ldrb     r3, [r4, #2]             @ 0204C3B4 0230d4e5
    ldrb     r2, [r4, #3]             @ 0204C3B8 0320d4e5
    add      r5, r5, #1               @ 0204C3BC 015085e2
    cmp      r5, #5                   @ 0204C3C0 050055e3
    strb     r3, [lr, #2]             @ 0204C3C4 0230cee5
    strb     r2, [lr, #3]             @ 0204C3C8 0320cee5
    str      r5, [r1]                 @ 0204C3CC 005081e5
    blt      sub_0204C390             @ 0204C3D0 eeffffba
    pop      {r3, r4, r5, pc}         @ 0204C3D4 3880bde8
    .word    0x02164DDC          @ 0204C3D8
    .word    0x02164DE0          @ 0204C3DC

@ ======================================================================
@ sub_0204C3E0  [arm]  addr=0x0204C3E0 size=0xA4  category=unknown
@   - References strings: "255.255.255.255"
@   - Calls: sub_020354B4, sub_0201EB5C, sub_02073814
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C3E0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0204C3E0 f8402de9
    lsl      r1, r1, #0x10            @ 0204C3E4 0118a0e1
    lsr      r1, r1, #0x10            @ 0204C3E8 2118a0e1
    asr      r4, r1, #8               @ 0204C3EC 4144a0e1
    lsl      r1, r1, #8               @ 0204C3F0 0114a0e1
    mov      r6, r2                   @ 0204C3F4 0260a0e1
    mov      r2, #2                   @ 0204C3F8 0220a0e3
    and      r4, r4, #0xff            @ 0204C3FC ff4004e2
    and      r1, r1, #0xff00          @ 0204C400 ff1c01e2
    orr      r1, r4, r1               @ 0204C404 011084e1
    mov      r4, #0                   @ 0204C408 0040a0e3
    movs     r7, r0                   @ 0204C40C 0070b0e1
    mov      r5, r3                   @ 0204C410 0350a0e1
    strb     r2, [r6, #1]             @ 0204C414 0120c6e5
    strh     r1, [r6, #2]             @ 0204C418 b210c6e1
    streq    r4, [r6, #4]             @ 0204C41C 04408605
    beq      loc_0204C42C             @ 0204C420 0100000a
    bl       sub_020354B4             @ 0204C424 22a4ffeb
    str      r0, [r6, #4]             @ 0204C428 040086e5
loc_0204C42C:
    ldr      r0, [r6, #4]             @ 0204C42C 040096e5
    cmn      r0, #1                   @ 0204C430 010070e3
    bne      loc_0204C470             @ 0204C434 0d00001a
    ldr      r1, [pc, #0x40]          @ 0204C438 40109fe5 | string "255.255.255.255"
    mov      r0, r7                   @ 0204C43C 0700a0e1
    bl       sub_0201EB5C             @ 0204C440 c549ffeb
    cmp      r0, #0                   @ 0204C444 000050e3
    beq      loc_0204C470             @ 0204C448 0800000a
    mov      r0, r7                   @ 0204C44C 0700a0e1
    bl       sub_02073814             @ 0204C450 ef9c00eb
    movs     r4, r0                   @ 0204C454 0040b0e1
    moveq    r0, #0                   @ 0204C458 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0204C45C f880bd08
    ldr      r0, [r4, #0xc]           @ 0204C460 0c0094e5
    ldr      r0, [r0]                 @ 0204C464 000090e5
    ldr      r0, [r0]                 @ 0204C468 000090e5
    str      r0, [r6, #4]             @ 0204C46C 040086e5
loc_0204C470:
    cmp      r5, #0                   @ 0204C470 000055e3
    strne    r4, [r5]                 @ 0204C474 00408515
    mov      r0, #1                   @ 0204C478 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0204C47C f880bde8
    .word    0x0214F654          @ 0204C480 | ptr to string "255.255.255.255"

@ ======================================================================
@ sub_0204C484  [arm]  addr=0x0204C484 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C484:
    .arm
    ldrb     r3, [r0]                 @ 0204C484 0030d0e5
    ldrb     r2, [r1]                 @ 0204C488 0020d1e5
    strb     r2, [r0]                 @ 0204C48C 0020c0e5
    strb     r3, [r1]                 @ 0204C490 0030c1e5
    bx       lr                       @ 0204C494 1eff2fe1

@ ======================================================================
@ sub_0204C498  [arm]  addr=0x0204C498 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C498:
    .arm
    cmp      r0, #0x1a                @ 0204C498 1a0050e3
    addlo    r0, r0, #0x41            @ 0204C49C 41008032
    andlo    r0, r0, #0xff            @ 0204C4A0 ff000032
    bxlo     lr                       @ 0204C4A4 1eff2f31
    cmp      r0, #0x34                @ 0204C4A8 340050e3
    addlo    r0, r0, #0x47            @ 0204C4AC 47008032
    andlo    r0, r0, #0xff            @ 0204C4B0 ff000032
    bxlo     lr                       @ 0204C4B4 1eff2f31
    cmp      r0, #0x3e                @ 0204C4B8 3e0050e3
    sublo    r0, r0, #4               @ 0204C4BC 04004032
    andlo    r0, r0, #0xff            @ 0204C4C0 ff000032
    bxlo     lr                       @ 0204C4C4 1eff2f31
    moveq    r0, #0x2b                @ 0204C4C8 2b00a003
    bxeq     lr                       @ 0204C4CC 1eff2f01
    cmp      r0, #0x3f                @ 0204C4D0 3f0050e3
    moveq    r0, #0x2f                @ 0204C4D4 2f00a003
    movne    r0, #0                   @ 0204C4D8 0000a013
    bx       lr                       @ 0204C4DC 1eff2fe1

@ ======================================================================
@ sub_0204C4E0  [arm]  addr=0x0204C4E0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204C594
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204C4E0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0204C4E0 f84f2de9
    sub      sp, sp, #8               @ 0204C4E4 08d04de2
    mov      fp, #0                   @ 0204C4E8 00b0a0e3
    mov      sb, r1                   @ 0204C4EC 0190a0e1
    mov      sl, r0                   @ 0204C4F0 00a0a0e1
    mov      r8, r2                   @ 0204C4F4 0280a0e1
    cmp      sb, #0                   @ 0204C4F8 000059e3
    mov      r5, fp                   @ 0204C4FC 0b50a0e1
    mov      r6, fp                   @ 0204C500 0b60a0e1
    ble      sub_0204C594             @ 0204C504 220000da

@ ======================================================================
@ sub_0204C508  [arm]  addr=0x0204C508 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C508:
    .arm
    mov      r2, #0                   @ 0204C508 0020a0e3
    add      r0, sp, #4               @ 0204C50C 04008de2

@ ======================================================================
@ sub_0204C510  [arm]  addr=0x0204C510 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204C510
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C510:
    .arm
    cmp      r6, sb                   @ 0204C510 090056e1
    ldrblt   r1, [sl], #1             @ 0204C514 0110dab4
    add      r6, r6, #1               @ 0204C518 016086e2
    strblt   r1, [r0, r2]             @ 0204C51C 0210c0b7
    strbge   r5, [r0, r2]             @ 0204C520 0250c0a7
    add      r2, r2, #1               @ 0204C524 012082e2
    cmp      r2, #2                   @ 0204C528 020052e3
    ble      sub_0204C510             @ 0204C52C f7ffffda
    ldrb     r0, [sp, #4]             @ 0204C530 0400dde5
    ldrb     r7, [sp, #5]             @ 0204C534 0570dde5
    ldrb     r2, [sp, #6]             @ 0204C538 0620dde5
    lsl      r3, r0, #0x1e            @ 0204C53C 003fa0e1
    asr      r1, r7, #4               @ 0204C540 4712a0e1
    add      r4, r1, r3, lsr #26      @ 0204C544 234d81e0
    and      r1, r2, #0x3f            @ 0204C548 3f1002e2
    lsl      r3, r7, #0x1c            @ 0204C54C 073ea0e1
    asr      r2, r2, #6               @ 0204C550 4223a0e1
    asr      r0, r0, #2               @ 0204C554 4001a0e1
    add      r2, r2, r3, lsr #26      @ 0204C558 232d82e0
    strb     r4, [sp, #1]             @ 0204C55C 0140cde5
    strb     r0, [sp]                 @ 0204C560 0000cde5
    strb     r2, [sp, #2]             @ 0204C564 0220cde5
    strb     r1, [sp, #3]             @ 0204C568 0310cde5
    mov      r7, #0                   @ 0204C56C 0070a0e3
    add      r4, sp, #0               @ 0204C570 00408de2

@ ======================================================================
@ sub_0204C574  [arm]  addr=0x0204C574 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204C498, sub_0204C574, sub_0204C508
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C574:
    .arm
    ldrb     r0, [r4, r7]             @ 0204C574 0700d4e7
    bl       sub_0204C498             @ 0204C578 c6ffffeb
    add      r7, r7, #1               @ 0204C57C 017087e2
    cmp      r7, #3                   @ 0204C580 030057e3
    strb     r0, [r8], #1             @ 0204C584 0100c8e4
    ble      sub_0204C574             @ 0204C588 f9ffffda
    cmp      r6, sb                   @ 0204C58C 090056e1
    blt      sub_0204C508             @ 0204C590 dcffffba

@ ======================================================================
@ sub_0204C594  [arm]  addr=0x0204C594 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C594:
    .arm
    strb     fp, [r8]                 @ 0204C594 00b0c8e5
    add      sp, sp, #8               @ 0204C598 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204C59C f88fbde8

@ ======================================================================
@ sub_0204C5A0  [arm]  addr=0x0204C5A0 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C5A0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0204C5A0 f84f2de9
    sub      sp, sp, #0x100           @ 0204C5A4 01dc4de2
    mov      sb, r1                   @ 0204C5A8 0190a0e1
    mov      r8, r2                   @ 0204C5AC 0280a0e1
    mov      sl, r0                   @ 0204C5B0 00a0a0e1
    mov      r7, r3                   @ 0204C5B4 0370a0e1
    mov      r2, #0                   @ 0204C5B8 0020a0e3
    add      r1, sp, #0               @ 0204C5BC 00108de2

@ ======================================================================
@ sub_0204C5C0  [arm]  addr=0x0204C5C0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204C5C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C5C0:
    .arm
    add      r0, r2, #1               @ 0204C5C0 010082e2
    lsl      r0, r0, #0x10            @ 0204C5C4 0008a0e1
    strb     r2, [r1, r2]             @ 0204C5C8 0220c1e7
    asr      r2, r0, #0x10            @ 0204C5CC 4028a0e1
    cmp      r2, #0x100               @ 0204C5D0 010c52e3
    blt      sub_0204C5C0             @ 0204C5D4 f9ffffba
    mov      r4, #0                   @ 0204C5D8 0040a0e3
    mov      r5, r4                   @ 0204C5DC 0450a0e1
    mov      r6, r4                   @ 0204C5E0 0460a0e1
    add      fp, sp, #0               @ 0204C5E4 00b08de2

@ ======================================================================
@ sub_0204C5E8  [arm]  addr=0x0204C5E8 size=0xF4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02023F68, sub_0204C484, sub_0204C5E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C5E8:
    .arm
    ldrb     r3, [fp, r6]             @ 0204C5E8 0630dbe7
    ldrb     r2, [sl, r4]             @ 0204C5EC 0420dae7
    mov      r1, sb                   @ 0204C5F0 0910a0e1
    add      r0, r4, #1               @ 0204C5F4 010084e2
    add      r2, r3, r2               @ 0204C5F8 022083e0
    add      r2, r5, r2               @ 0204C5FC 022085e0
    lsr      r3, r2, #0x1f            @ 0204C600 a23fa0e1
    rsb      r2, r3, r2, lsl #24      @ 0204C604 022c63e0
    add      r2, r3, r2, ror #24      @ 0204C608 622c83e0
    and      r5, r2, #0xff            @ 0204C60C ff5002e2
    bl       sub_02023F68             @ 0204C610 545effeb
    and      r4, r1, #0xff            @ 0204C614 ff4001e2
    add      r0, fp, r6               @ 0204C618 06008be0
    add      r1, fp, r5               @ 0204C61C 05108be0
    bl       sub_0204C484             @ 0204C620 97ffffeb
    add      r0, r6, #1               @ 0204C624 010086e2
    lsl      r0, r0, #0x10            @ 0204C628 0008a0e1
    asr      r6, r0, #0x10            @ 0204C62C 4068a0e1
    cmp      r6, #0x100               @ 0204C630 010c56e3
    blt      sub_0204C5E8             @ 0204C634 ebffffba
    mov      r6, #0                   @ 0204C638 0060a0e3
    cmp      r7, #0                   @ 0204C63C 000057e3
    mov      sb, r6                   @ 0204C640 0690a0e1
    mov      r5, r6                   @ 0204C644 0650a0e1
    addle    sp, sp, #0x100           @ 0204C648 01dc8dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204C64C f88fbdd8
    add      r4, sp, #0               @ 0204C650 00408de2
    ldrb     r0, [r8, r5]             @ 0204C654 0500d8e7
    add      r0, r6, r0               @ 0204C658 000086e0
    add      r0, r0, #1               @ 0204C65C 010080e2
    lsr      r1, r0, #0x1f            @ 0204C660 a01fa0e1
    rsb      r0, r1, r0, lsl #24      @ 0204C664 000c61e0
    add      r0, r1, r0, ror #24      @ 0204C668 600c81e0
    and      r6, r0, #0xff            @ 0204C66C ff6000e2
    ldrb     r1, [r4, r6]             @ 0204C670 0610d4e7
    add      r0, r4, r6               @ 0204C674 060084e0
    add      r1, r1, sb               @ 0204C678 091081e0
    lsr      r2, r1, #0x1f            @ 0204C67C a12fa0e1
    rsb      r1, r2, r1, lsl #24      @ 0204C680 011c62e0
    add      r1, r2, r1, ror #24      @ 0204C684 611c82e0
    and      sb, r1, #0xff            @ 0204C688 ff9001e2
    add      r1, r4, sb               @ 0204C68C 091084e0
    bl       sub_0204C484             @ 0204C690 7bffffeb
    ldrb     r3, [r4, r6]             @ 0204C694 0630d4e7
    ldrb     r1, [r4, sb]             @ 0204C698 0910d4e7
    add      r0, r5, #1               @ 0204C69C 010085e2
    lsl      r2, r0, #0x10            @ 0204C6A0 0028a0e1
    add      r0, r3, r1               @ 0204C6A4 010083e0
    lsr      r1, r0, #0x1f            @ 0204C6A8 a01fa0e1
    .thumb
loc_0204C6AC:
    lsrs     r0, r0, #0x10            @ 0204C6AC 000c
    b        loc_0204C774             @ 0204C6AE 61e0
    .word    0xE0810C60          @ 0204C6B0
    .word    0xE20000FF          @ 0204C6B4
    .word    0xE7D81005          @ 0204C6B8
    .word    0xE7D40000          @ 0204C6BC
    .word    0xE1570842          @ 0204C6C0
    .word    0xE0210000          @ 0204C6C4
    .word    0xE7C80005          @ 0204C6C8
    .word    0xE1A05842          @ 0204C6CC
    .word    0xCAFFFFDF          @ 0204C6D0
    .word    0xE28DDC01          @ 0204C6D4
    .word    0xE8BD8FF8          @ 0204C6D8

@ ======================================================================
@ sub_0204C6DC  [arm]  addr=0x0204C6DC size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0204C6DC:
    .arm
    strb     r1, [r0]                 @ 0204C6DC 0010c0e5
    ldrb     ip, [r2]                 @ 0204C6E0 00c0d2e5
    ldrb     r3, [r2, #1]             @ 0204C6E4 0130d2e5
    mov      r1, #5                   @ 0204C6E8 0510a0e3
    strb     ip, [r0, #1]             @ 0204C6EC 01c0c0e5
    strb     r3, [r0, #2]             @ 0204C6F0 0230c0e5
    ldrb     r3, [r2, #2]             @ 0204C6F4 0230d2e5
    ldrb     r2, [r2, #3]             @ 0204C6F8 0320d2e5
    strb     r3, [r0, #3]             @ 0204C6FC 0330c0e5
    strb     r2, [r0, #4]             @ 0204C700 0420c0e5
    str      r1, [r0, #0x578]         @ 0204C704 781580e5
    bx       lr                       @ 0204C708 1eff2fe1

@ ======================================================================
@ sub_0204C70C  [arm]  addr=0x0204C70C size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201EA14, strlen_0201E9F8, sub_0204C5A0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204C70C:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0204C70C f0402de9
    sub      sp, sp, #0x44            @ 0204C710 44d04de2
    mov      r6, r3                   @ 0204C714 0360a0e1
    cmp      r6, #1                   @ 0204C718 010056e3
    mov      r7, r0                   @ 0204C71C 0070a0e1
    mov      r4, r1                   @ 0204C720 0140a0e1
    addlt    sp, sp, #0x44            @ 0204C724 44d08db2
    poplt    {r4, r5, r6, r7, pc}     @ 0204C728 f080bdb8
    cmp      r6, #0x41                @ 0204C72C 410056e3
    suble    r0, r6, #1               @ 0204C730 010046d2
    ldrsble  r0, [r2, r0]             @ 0204C734 d00092d1
    cmple    r0, #0                   @ 0204C738 000050d3
    addne    sp, sp, #0x44            @ 0204C73C 44d08d12
    popne    {r4, r5, r6, r7, pc}     @ 0204C740 f080bd18
    add      r5, sp, #0               @ 0204C744 00508de2
    mov      r1, r2                   @ 0204C748 0210a0e1
    mov      r0, r5                   @ 0204C74C 0500a0e1
    bl       sub_0201EA14             @ 0204C750 af48ffeb
    add      r0, r7, #0x44            @ 0204C754 440087e2
    bl       strlen_0201E9F8          @ 0204C758 a648ffeb
    mov      r1, r0                   @ 0204C75C 0010a0e1
    add      r0, r7, #0x44            @ 0204C760 440087e2
    mov      r2, r5                   @ 0204C764 0520a0e1
    sub      r3, r6, #1               @ 0204C768 013046e2
    bl       sub_0204C5A0             @ 0204C76C 8bffffeb
    ldr      r2, [r4, #0x578]         @ 0204C770 782594e5
    .thumb
loc_0204C774:
    movs     r5, r0                   @ 0204C774 0500
    b        loc_0204CABA             @ 0204C776 a0e1
    .word    0xE2461001          @ 0204C778
    .word    0xE0842002          @ 0204C77C
    .word    0xEBFFFF56          @ 0204C780
    .word    0xE5940578          @ 0204C784
    .word    0xE0840000          @ 0204C788
    .word    0xEBFF4899          @ 0204C78C
    .word    0xE5941578          @ 0204C790
    .word    0xE2800001          @ 0204C794
    .word    0xE0810000          @ 0204C798
    .word    0xE5840578          @ 0204C79C
    .word    0xE28DD044          @ 0204C7A0
    .word    0xE8BD80F0          @ 0204C7A4

@ ======================================================================
@ sub_0204C7A8  [arm]  addr=0x0204C7A8 size=0xD8  category=unknown
@   - References strings: "%08X%04X"
@   - Calls: sub_0201AF44, sub_02073C60, sub_02035E3C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204C7A8:
    .arm
    push     {r4, r5, lr}             @ 0204C7A8 30402de9
    sub      sp, sp, #0x14            @ 0204C7AC 14d04de2
    mov      r4, r0                   @ 0204C7B0 0040a0e1
    mov      r0, r1                   @ 0204C7B4 0100a0e1
    ldr      r1, [pc, #0xb8]          @ 0204C7B8 b8109fe5 | string "%08X%04X"
    add      r2, sp, #0x10            @ 0204C7BC 10208de2
    add      r3, sp, #0xc             @ 0204C7C0 0c308de2
    bl       sub_0201AF44             @ 0204C7C4 de39ffeb
    ldr      r1, [sp, #0x10]          @ 0204C7C8 10109de5
    ldr      lr, [sp, #0xc]           @ 0204C7CC 0ce09de5
    lsr      r2, r1, #0x18            @ 0204C7D0 212ca0e1
    lsr      r0, r1, #8               @ 0204C7D4 2104a0e1
    lsl      r3, r1, #8               @ 0204C7D8 0134a0e1
    lsl      ip, r1, #0x18            @ 0204C7DC 01cca0e1
    lsl      r1, lr, #0x10            @ 0204C7E0 0e18a0e1
    and      r2, r2, #0xff            @ 0204C7E4 ff2002e2
    and      r0, r0, #0xff00          @ 0204C7E8 ff0c00e2
    orr      r0, r2, r0               @ 0204C7EC 000082e1
    and      r3, r3, #0xff0000        @ 0204C7F0 ff3803e2
    and      r2, ip, #0xff000000      @ 0204C7F4 ff240ce2
    orr      r0, r3, r0               @ 0204C7F8 000083e1
    orrs     r0, r2, r0               @ 0204C7FC 000092e1
    lsr      r5, r1, #0x10            @ 0204C800 2158a0e1
    str      r0, [sp, #0x10]          @ 0204C804 10008de5
    cmpne    r5, #0                   @ 0204C808 00005513
    addeq    sp, sp, #0x14            @ 0204C80C 14d08d02
    popeq    {r4, r5, pc}             @ 0204C810 3080bd08
    bl       sub_02073C60             @ 0204C814 119d00eb
    stm      sp, {r0, r5}             @ 0204C818 21008de8
    ldr      r3, [pc, #0x58]          @ 0204C81C 58309fe5 | ptr 0x0214F670
    mov      r0, #3                   @ 0204C820 0300a0e3
    mov      r1, #0                   @ 0204C824 0010a0e3
    mov      r2, #8                   @ 0204C828 0820a0e3
    bl       sub_02035E3C             @ 0204C82C 82a5ffeb
    ldr      r1, [sp, #0x10]          @ 0204C830 10109de5
    ldr      r0, [r4, #0x104]         @ 0204C834 040194e5
    cmp      r0, r1                   @ 0204C838 010050e1
    addeq    r0, r4, #0x100           @ 0204C83C 010c8402
    ldrheq   r0, [r0, #8]             @ 0204C840 b800d001
    cmpeq    r0, r5                   @ 0204C844 05005001
    addeq    sp, sp, #0x14            @ 0204C848 14d08d02
    popeq    {r4, r5, pc}             @ 0204C84C 3080bd08
    add      r0, r4, #0x100           @ 0204C850 010c84e2
    str      r1, [r4, #0x104]         @ 0204C854 041184e5
    strh     r5, [r0, #8]             @ 0204C858 b850c0e1
    ldr      r0, [sp, #0x10]          @ 0204C85C 10009de5
    ldr      r2, [r4, #0x10c]         @ 0204C860 0c2194e5
    ldr      r3, [r4, #0xa8]          @ 0204C864 a83094e5
    mov      r1, r5                   @ 0204C868 0510a0e1
    blx      r3                       @ 0204C86C 33ff2fe1
    add      sp, sp, #0x14            @ 0204C870 14d08de2
    pop      {r4, r5, pc}             @ 0204C874 3080bde8
    .word    0x0214F664          @ 0204C878 | ptr to string "%08X%04X"
    .word    0x0214F670          @ 0204C87C

@ ======================================================================
@ sub_0204C880  [arm]  addr=0x0204C880 size=0xF0  category=unknown
@   - References strings: "unknown"
@   - Calls: sub_0204C9D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C880:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0204C880 f04f2de9
    sub      sp, sp, #0x10c           @ 0204C884 43df4de2
    movs     fp, r3                   @ 0204C888 03b0b0e1
    mov      r3, #0                   @ 0204C88C 0030a0e3
    ldr      r7, [sp, #0x130]         @ 0204C890 30719de5
    str      r3, [sp, #0x108]         @ 0204C894 08318de5
    mov      sl, r0                   @ 0204C898 00a0a0e1
    mov      sb, r1                   @ 0204C89C 0190a0e1
    mov      r8, r2                   @ 0204C8A0 0280a0e1
    addeq    sp, sp, #0x10c           @ 0204C8A4 43df8d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204C8A8 f08fbd08
    sub      r0, r8, #1               @ 0204C8AC 010048e2
    cmp      r0, #1                   @ 0204C8B0 010050e3
    bhi      loc_0204C930             @ 0204C8B4 1d00008a
    ldr      r1, [sb, #0x578]         @ 0204C8B8 781599e5
    ldr      r0, [pc, #0x200]         @ 0204C8BC 00029fe5
    sub      r0, r0, r1               @ 0204C8C0 010040e0
    cmp      r0, #2                   @ 0204C8C4 020050e3
    addlo    sp, sp, #0x10c           @ 0204C8C8 43df8d32
    poplo    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204C8CC f08fbd38
    ldr      r1, [sl, #0x10c]         @ 0204C8D0 0c119ae5
    ldr      r2, [sl, #0x98]          @ 0204C8D4 98209ae5
    mov      r0, r8                   @ 0204C8D8 0800a0e1
    blx      r2                       @ 0204C8DC 32ff2fe1
    str      r0, [sp]                 @ 0204C8E0 00008de5
    lsl      r0, r0, #0x10            @ 0204C8E4 0008a0e1
    lsr      r0, r0, #0x10            @ 0204C8E8 2008a0e1
    asr      r1, r0, #8               @ 0204C8EC 4014a0e1
    lsl      r0, r0, #8               @ 0204C8F0 0004a0e1
    ldr      r2, [sb, #0x578]         @ 0204C8F4 782599e5
    and      r1, r1, #0xff            @ 0204C8F8 ff1001e2
    and      r0, r0, #0xff00          @ 0204C8FC ff0c00e2
    orr      r1, r1, r0               @ 0204C900 001081e1
    add      r0, sp, #4               @ 0204C904 04008de2
    strh     r1, [sp, #4]             @ 0204C908 b410cde1
    ldrb     r1, [r0]                 @ 0204C90C 0010d0e5
    ldrb     r0, [r0, #1]             @ 0204C910 0100d0e5
    add      r3, sb, r2               @ 0204C914 023089e0
    strb     r1, [sb, r2]             @ 0204C918 0210c9e7
    strb     r0, [r3, #1]             @ 0204C91C 0100c3e5
    ldr      r0, [sb, #0x578]         @ 0204C920 780599e5
    add      r0, r0, #2               @ 0204C924 020080e2
    str      r0, [sb, #0x578]         @ 0204C928 780589e5
    b        loc_0204C938             @ 0204C92C 010000ea
loc_0204C930:
    mov      r0, #1                   @ 0204C930 0100a0e3
    str      r0, [sp]                 @ 0204C934 00008de5
loc_0204C938:
    cmp      fp, #0xff                @ 0204C938 ff005be3
    bne      loc_0204CA0C             @ 0204C93C 3200001a
    add      r5, sp, #8               @ 0204C940 08508de2
    ldr      r2, [sl, #0x10c]         @ 0204C944 0c219ae5
    ldr      r3, [sl, #0x94]          @ 0204C948 94309ae5
    mov      r0, r8                   @ 0204C94C 0800a0e1
    mov      r1, r5                   @ 0204C950 0510a0e1
    blx      r3                       @ 0204C954 33ff2fe1
    ldr      r0, [sp, #0x108]         @ 0204C958 08019de5
    mov      r6, #0                   @ 0204C95C 0060a0e3
    cmp      r0, #0                   @ 0204C960 000050e3
    ble      sub_0204C9D0             @ 0204C964 190000da
    ldr      fp, [pc, #0x158]         @ 0204C968 58b19fe5 | string "unknown"
    ldr      r4, [pc, #0x158]         @ 0204C96C 58419fe5 | ptr 0x0214FC10

@ ======================================================================
@ sub_0204C970  [arm]  addr=0x0204C970 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204C304, sub_0204C970
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C970:
    .arm
    ldrb     r0, [r5, r6]             @ 0204C970 0600d5e7
    ldr      r1, [r4, r0, lsl #2]     @ 0204C974 001194e7
    mov      r0, sb                   @ 0204C978 0900a0e1
    cmp      r1, #0                   @ 0204C97C 000051e3
    moveq    r1, fp                   @ 0204C980 0b10a001
    bl       sub_0204C304             @ 0204C984 5efeffeb
    cmp      r8, #0                   @ 0204C988 000058e3
    bne      loc_0204C9C0             @ 0204C98C 0b00001a
    ldrb     r0, [r5, r6]             @ 0204C990 0600d5e7
    ldr      r2, [sl, #0x10c]         @ 0204C994 0c219ae5
    ldr      r3, [sl, #0x88]          @ 0204C998 88309ae5
    mov      r1, sb                   @ 0204C99C 0910a0e1
    ldr      r7, [sb, #0x578]         @ 0204C9A0 787599e5
    blx      r3                       @ 0204C9A4 33ff2fe1
    ldr      r0, [sb, #0x578]         @ 0204C9A8 780599e5
    cmp      r7, r0                   @ 0204C9AC 000057e1
    bne      loc_0204C9C0             @ 0204C9B0 0200001a
    ldr      r1, [pc, #0x114]         @ 0204C9B4 14119fe5 | ptr 0x0214F69C
    mov      r0, sb                   @ 0204C9B8 0900a0e1
    bl       sub_0204C304             @ 0204C9BC 50feffeb
loc_0204C9C0:
    ldr      r0, [sp, #0x108]         @ 0204C9C0 08019de5
    add      r6, r6, #1               @ 0204C9C4 016086e2
    cmp      r6, r0                   @ 0204C9C8 000056e1
    blt      sub_0204C970             @ 0204C9CC e7ffffba

@ ======================================================================
@ sub_0204C9D0  [arm]  addr=0x0204C9D0 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204C9D0:
    .arm
    ldr      r2, [sb, #0x578]         @ 0204C9D0 782599e5
    ldr      r0, [pc, #0xe8]          @ 0204C9D4 e8009fe5
    mov      r1, #0                   @ 0204C9D8 0010a0e3
    sub      r0, r0, r2               @ 0204C9DC 020040e0
    cmp      r0, #1                   @ 0204C9E0 010050e3
    addlt    sp, sp, #0x10c           @ 0204C9E4 43df8db2
    poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204C9E8 f08fbdb8
    add      r0, r2, #1               @ 0204C9EC 010082e2
    str      r0, [sb, #0x578]         @ 0204C9F0 780589e5
    strb     r1, [sb, r2]             @ 0204C9F4 0210c9e7
    ldr      fp, [sp, #0x108]         @ 0204C9F8 08b19de5
    cmp      r8, #0                   @ 0204C9FC 000058e3
    add      r7, sp, #8               @ 0204CA00 08708de2
    addeq    sp, sp, #0x10c           @ 0204CA04 43df8d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204CA08 f08fbd08
loc_0204CA0C:
    ldr      r0, [sp]                 @ 0204CA0C 00009de5
    mov      r4, #0                   @ 0204CA10 0040a0e3
    cmp      r0, #0                   @ 0204CA14 000050e3
    addle    sp, sp, #0x10c           @ 0204CA18 43df8dd2
    pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204CA1C f08fbdd8

@ ======================================================================
@ bios_0204CA20  [arm]  addr=0x0204CA20 size=0xC  category=bios (inferred)
@   - General logic (not yet identified)
@   - Calls: bios_0204CAAC
@   - Called from 1 known site(s)
@ ======================================================================
bios_0204CA20:
    .arm
    mov      r5, #0                   @ 0204CA20 0050a0e3
    cmp      fp, #0                   @ 0204CA24 00005be3
    ble      bios_0204CAAC            @ 0204CA28 1f0000da

@ ======================================================================
@ bios_0204CA2C  [arm]  addr=0x0204CA2C size=0x80  category=bios (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0204C304, bios_0204CA2C
@   - Called from 1 known site(s)
@ ======================================================================
bios_0204CA2C:
    .arm
    cmp      r8, #0                   @ 0204CA2C 000058e3
    ldr      r6, [sb, #0x578]         @ 0204CA30 786599e5
    bne      loc_0204CA50             @ 0204CA34 0500001a
    ldrb     r0, [r7, r5]             @ 0204CA38 0500d7e7
    ldr      r2, [sl, #0x10c]         @ 0204CA3C 0c219ae5
    ldr      r3, [sl, #0x88]          @ 0204CA40 88309ae5
    mov      r1, sb                   @ 0204CA44 0910a0e1
    blx      r3                       @ 0204CA48 33ff2fe1
    b        loc_0204CA88             @ 0204CA4C 0d0000ea
loc_0204CA50:
    cmp      r8, #1                   @ 0204CA50 010058e3
    bne      loc_0204CA68             @ 0204CA54 0300001a
    ldrb     r0, [r7, r5]             @ 0204CA58 0500d7e7
    ldr      r3, [sl, #0x10c]         @ 0204CA5C 0c319ae5
    ldr      ip, [sl, #0x8c]          @ 0204CA60 8cc09ae5
    b        loc_0204CA7C             @ 0204CA64 040000ea
loc_0204CA68:
    cmp      r8, #2                   @ 0204CA68 020058e3
    bne      loc_0204CA88             @ 0204CA6C 0500001a
    ldrb     r0, [r7, r5]             @ 0204CA70 0500d7e7
    ldr      r3, [sl, #0x10c]         @ 0204CA74 0c319ae5
    ldr      ip, [sl, #0x90]          @ 0204CA78 90c09ae5
loc_0204CA7C:
    mov      r1, r4                   @ 0204CA7C 0410a0e1
    mov      r2, sb                   @ 0204CA80 0920a0e1
    blx      ip                       @ 0204CA84 3cff2fe1
loc_0204CA88:
    ldr      r0, [sb, #0x578]         @ 0204CA88 780599e5
    cmp      r6, r0                   @ 0204CA8C 000056e1
    bne      loc_0204CAA0             @ 0204CA90 0200001a
    ldr      r1, [pc, #0x34]          @ 0204CA94 34109fe5 | ptr 0x0214F69C
    mov      r0, sb                   @ 0204CA98 0900a0e1
    bl       sub_0204C304             @ 0204CA9C 18feffeb
loc_0204CAA0:
    add      r5, r5, #1               @ 0204CAA0 015085e2
    cmp      r5, fp                   @ 0204CAA4 0b0055e1
    blt      bios_0204CA2C            @ 0204CAA8 dfffffba

@ ======================================================================
@ bios_0204CAAC  [arm]  addr=0x0204CAAC size=0x28  category=bios
@   - BIOS calls: swi_43
@   - Calls: bios_0204CA20
@   - Called from 1 known site(s)
@ ======================================================================
bios_0204CAAC:
    .arm
    ldr      r0, [sp]                 @ 0204CAAC 00009de5
    add      r4, r4, #1               @ 0204CAB0 014084e2
    cmp      r4, r0                   @ 0204CAB4 000054e1
    blt      bios_0204CA20            @ 0204CAB8 d8ffffba
    .thumb
    svc      #0x43                    @ 0204CABC 43df | BIOS swi_43
    b        loc_0204CFDC             @ 0204CABE 8de2
    .word    0xE8BD8FF0          @ 0204CAC0
    .word    0x00000578          @ 0204CAC4
    .word    0x0214F694          @ 0204CAC8 | ptr to string "unknown"
    .word    0x0214FC10          @ 0204CACC
    .word    0x0214F69C          @ 0204CAD0

@ ======================================================================
@ sub_0204CAD4  [arm]  addr=0x0204CAD4 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204C880
@   - Called from 2 known site(s)
@ ======================================================================
sub_0204CAD4:
    .arm
    push     {r3, r4, r5, lr}         @ 0204CAD4 38402de9
    str      r3, [sp]                 @ 0204CAD8 00308de5
    mov      r3, r2                   @ 0204CADC 0230a0e1
    mov      r2, #0                   @ 0204CAE0 0020a0e3
    mov      r5, r0                   @ 0204CAE4 0050a0e1
    mov      r4, r1                   @ 0204CAE8 0140a0e1
    bl       sub_0204C880             @ 0204CAEC 63ffffeb
    ldr      ip, [sp, #0x14]          @ 0204CAF0 14c09de5
    ldr      r3, [sp, #0x10]          @ 0204CAF4 10309de5
    mov      r0, r5                   @ 0204CAF8 0500a0e1
    mov      r1, r4                   @ 0204CAFC 0410a0e1
    mov      r2, #1                   @ 0204CB00 0120a0e3
    str      ip, [sp]                 @ 0204CB04 00c08de5
    bl       sub_0204C880             @ 0204CB08 5cffffeb
    ldr      r0, [sp, #0x1c]          @ 0204CB0C 1c009de5
    ldr      r3, [sp, #0x18]          @ 0204CB10 18309de5
    str      r0, [sp]                 @ 0204CB14 00008de5
    mov      r0, r5                   @ 0204CB18 0500a0e1
    mov      r1, r4                   @ 0204CB1C 0410a0e1
    mov      r2, #2                   @ 0204CB20 0220a0e3
    bl       sub_0204C880             @ 0204CB24 55ffffeb
    pop      {r3, r4, r5, pc}         @ 0204CB28 3880bde8

@ ======================================================================
@ sub_0204CB2C  [arm]  addr=0x0204CB2C size=0x48  category=unknown
@   - References strings: "splitnum"
@   - Calls: sub_0204C304
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204CB2C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0204CB2C f84f2de9
    mov      r8, r2                   @ 0204CB30 0280a0e1
    ldr      r2, [r8]                 @ 0204CB34 002098e5
    mov      sl, r0                   @ 0204CB38 00a0a0e1
    mov      sb, r1                   @ 0204CB3C 0190a0e1
    mov      r5, #0                   @ 0204CB40 0050a0e3
    cmp      r2, #3                   @ 0204CB44 030052e3
    movge    r0, r5                   @ 0204CB48 0500a0a1
    popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204CB4C f88fbda8
    ldr      r1, [sb, #0x578]         @ 0204CB50 781599e5
    ldr      r0, [pc, #0x240]         @ 0204CB54 40029fe5
    sub      r0, r0, r1               @ 0204CB58 010040e0
    cmp      r0, #0x20                @ 0204CB5C 200050e3
    movlt    r0, r5                   @ 0204CB60 0500a0b1
    poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204CB64 f88fbdb8
    ldr      r1, [pc, #0x230]         @ 0204CB68 30129fe5 | string "splitnum"
    mov      r0, sb                   @ 0204CB6C 0900a0e1
    bl       sub_0204C304             @ 0204CB70 e3fdffeb

@ ======================================================================
@ thunk_0204CB74  [thumb]  addr=0x0204CB74 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_0204CB74:
    .thumb
    push     {r3, r4, r5, r6, lr}     @ 0204CB74 78b5
    b        loc_0204C6AC             @ 0204CB76 99e5

