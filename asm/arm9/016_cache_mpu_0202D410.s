@ FILE 016_cache_mpu_0202D410.s  addr=0x0202D410-0x02031E7C  category=cache_mpu
@ Mostly: CP15 cache, protection unit and TCM control. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_0202D410  [arm]  addr=0x0202D410 size=0x17C  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0202D58C, sub_0202D1D0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202D410:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202D410 f04f2de9
    sub      sp, sp, #0x2c            @ 0202D414 2cd04de2
    ldr      r4, [sp, #0x54]          @ 0202D418 54409de5
    ldrb     r6, [r0, #0xc]           @ 0202D41C 0c60d0e5
    str      r4, [sp, #0x54]          @ 0202D420 54408de5
    ldr      r4, [r4]                 @ 0202D424 004094e5
    ldr      r5, [r1]                 @ 0202D428 005091e5
    lsl      r7, r6, #6               @ 0202D42C 0673a0e1
    ldrb     r4, [r4, #1]             @ 0202D430 0140d4e5
    asr      r6, r7, #2               @ 0202D434 4761a0e1
    add      r6, r7, r6, lsr #29      @ 0202D438 a66e87e0
    cmp      r4, #0                   @ 0202D43C 000054e3
    ldr      r5, [r5, #8]             @ 0202D440 085095e5
    mov      sl, r2                   @ 0202D444 02a0a0e1
    mov      sb, r3                   @ 0202D448 0390a0e1
    asr      r8, r6, #3               @ 0202D44C c681a0e1
    addeq    sp, sp, #0x2c            @ 0202D450 2cd08d02
    ldmib    r0, {fp, ip}             @ 0202D454 001890e9
    ldr      lr, [r0]                 @ 0202D458 00e090e5
    ldrb     r2, [r5, #1]             @ 0202D45C 0120d5e5
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D460 f08fbd08
    adds     r7, sl, r4               @ 0202D464 04709ae0
    addmi    sp, sp, #0x2c            @ 0202D468 2cd08d42
    popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D46C f08fbd48
    adds     r3, sb, r2               @ 0202D470 023099e0
    addmi    sp, sp, #0x2c            @ 0202D474 2cd08d42
    popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D478 f08fbd48
    cmp      sl, #0                   @ 0202D47C 00005ae3
    movle    r5, #0                   @ 0202D480 0050a0d3
    lsrgt    r5, sl, #3               @ 0202D484 aa51a0c1
    cmp      sb, #0                   @ 0202D488 000059e3
    movle    r6, #0                   @ 0202D48C 0060a0d3
    add      r7, r7, #7               @ 0202D490 077087e2
    lsrgt    r6, sb, #3               @ 0202D494 a961a0c1
    cmp      fp, r7, lsr #3           @ 0202D498 a7015be1
    lsr      r7, r7, #3               @ 0202D49C a771a0e1
    add      r3, r3, #7               @ 0202D4A0 073083e2
    movls    r7, fp                   @ 0202D4A4 0b70a091
    lsr      fp, r3, #3               @ 0202D4A8 a3b1a0e1
    cmp      ip, r3, lsr #3           @ 0202D4AC a3015ce1
    movls    fp, ip                   @ 0202D4B0 0cb0a091
    subs     r3, r7, r5               @ 0202D4B4 053057e0
    sub      fp, fp, r6               @ 0202D4B8 06b04be0
    addmi    sp, sp, #0x2c            @ 0202D4BC 2cd08d42
    popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D4C0 f08fbd48
    cmp      fp, #0                   @ 0202D4C4 00005be3
    addlt    sp, sp, #0x2c            @ 0202D4C8 2cd08db2
    poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D4CC f08fbdb8
    ldr      r7, [r0, #0x10]          @ 0202D4D0 107090e5
    cmp      sl, #0                   @ 0202D4D4 00005ae3
    mla      r6, r7, r6, r5           @ 0202D4D8 975626e0
    sub      r5, r7, r3               @ 0202D4DC 035047e0
    mul      r5, r8, r5               @ 0202D4E0 980505e0
    str      r5, [sp]                 @ 0202D4E4 00508de5
    ldr      r5, [sp, #0x54]          @ 0202D4E8 54509de5
    mla      r7, r8, r6, lr           @ 0202D4EC 98e627e0
    ldr      ip, [r5, #4]             @ 0202D4F0 04c095e5
    ldr      r6, [sp, #0x50]          @ 0202D4F4 50609de5
    str      ip, [sp, #8]             @ 0202D4F8 08c08de5
    sub      r5, r6, #1               @ 0202D4FC 015046e2
    str      r4, [sp, #0x14]          @ 0202D500 14408de5
    str      r5, [sp, #0x28]          @ 0202D504 28508de5
    str      r2, [sp, #0x18]          @ 0202D508 18208de5
    ldr      r2, [r1]                 @ 0202D50C 002091e5
    andge    sl, sl, #7               @ 0202D510 07a00aa2
    ldr      r2, [r2, #8]             @ 0202D514 082092e5
    cmp      sb, #0                   @ 0202D518 000059e3
    ldrb     r2, [r2, #6]             @ 0202D51C 0620d2e5
    andge    sb, sb, #7               @ 0202D520 079009a2
    sub      fp, sb, fp, lsl #3       @ 0202D524 8bb149e0
    str      r2, [sp, #0x20]          @ 0202D528 20208de5
    ldrb     r0, [r0, #0xc]           @ 0202D52C 0c00d0e5
    cmp      sb, fp                   @ 0202D530 0b0059e1
    sub      r6, sl, r3, lsl #3       @ 0202D534 83614ae0
    str      r0, [sp, #0x24]          @ 0202D538 24008de5
    ldr      r0, [r1]                 @ 0202D53C 000091e5
    ldr      r0, [r0, #8]             @ 0202D540 080090e5
    ldrb     r0, [r0]                 @ 0202D544 0000d0e5
    smulbb   r0, r2, r0               @ 0202D548 820060e1
    str      r0, [sp, #0x1c]          @ 0202D54C 1c008de5
    addle    sp, sp, #0x2c            @ 0202D550 2cd08dd2
    pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D554 f08fbdd8
    add      r4, sp, #4               @ 0202D558 04408de2
loc_0202D55C:
    mov      r5, sl                   @ 0202D55C 0a50a0e1
    str      sb, [sp, #0x10]          @ 0202D560 10908de5
    cmp      sl, r6                   @ 0202D564 06005ae1
    ble      sub_0202D58C             @ 0202D568 070000da
loc_0202D56C:
    mov      r0, r4                   @ 0202D56C 0400a0e1
    str      r7, [sp, #4]             @ 0202D570 04708de5
    str      r5, [sp, #0xc]           @ 0202D574 0c508de5
    bl       sub_0202D1D0             @ 0202D578 14ffffeb
    sub      r5, r5, #8               @ 0202D57C 085045e2
    cmp      r5, r6                   @ 0202D580 060055e1
    add      r7, r7, r8               @ 0202D584 087087e0
    bgt      loc_0202D56C             @ 0202D588 f7ffffca

@ ======================================================================
@ sub_0202D58C  [arm]  addr=0x0202D58C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202D58C:
    .arm
    ldr      r0, [sp]                 @ 0202D58C 00009de5
    sub      sb, sb, #8               @ 0202D590 089049e2
    cmp      sb, fp                   @ 0202D594 0b0059e1
    add      r7, r7, r0               @ 0202D598 007087e0
    bgt      loc_0202D55C             @ 0202D59C eeffffca
    add      sp, sp, #0x2c            @ 0202D5A0 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D5A4 f08fbde8

@ ======================================================================
@ sub_0202D5A8  [arm]  addr=0x0202D5A8 size=0x1EC  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0202D794, sub_0202CF84, sub_0202D1D0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202D5A8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202D5A8 f04f2de9
    sub      sp, sp, #0x4c            @ 0202D5AC 4cd04de2
    ldr      r6, [sp, #0x74]          @ 0202D5B0 74609de5
    ldrb     r5, [r0, #0xc]           @ 0202D5B4 0c50d0e5
    ldr      r4, [r6]                 @ 0202D5B8 004096e5
    ldr      r7, [r1]                 @ 0202D5BC 007091e5
    lsl      r8, r5, #6               @ 0202D5C0 0583a0e1
    ldrb     r4, [r4, #1]             @ 0202D5C4 0140d4e5
    asr      r5, r8, #2               @ 0202D5C8 4851a0e1
    add      r5, r8, r5, lsr #29      @ 0202D5CC a55e88e0
    ldr      r7, [r7, #8]             @ 0202D5D0 087097e5
    str      r2, [sp, #8]             @ 0202D5D4 08208de5
    str      r3, [sp, #0xc]           @ 0202D5D8 0c308de5
    cmp      r4, #0                   @ 0202D5DC 000054e3
    asr      sb, r5, #3               @ 0202D5E0 c591a0e1
    addeq    sp, sp, #0x4c            @ 0202D5E4 4cd08d02
    ldmib    r0, {r3, r5}             @ 0202D5E8 280090e9
    ldrb     r2, [r7, #1]             @ 0202D5EC 0120d7e5
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D5F0 f08fbd08
    ldr      r7, [sp, #8]             @ 0202D5F4 08709de5
    adds     r7, r7, r4               @ 0202D5F8 047097e0
    addmi    sp, sp, #0x4c            @ 0202D5FC 4cd08d42
    popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D600 f08fbd48
    ldr      r8, [sp, #0xc]           @ 0202D604 0c809de5
    adds     r8, r8, r2               @ 0202D608 028098e0
    addmi    sp, sp, #0x4c            @ 0202D60C 4cd08d42
    popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D610 f08fbd48
    ldr      sl, [sp, #8]             @ 0202D614 08a09de5
    add      r7, r7, #7               @ 0202D618 077087e2
    cmp      sl, #0                   @ 0202D61C 00005ae3
    movle    sl, #0                   @ 0202D620 00a0a0d3
    strle    sl, [sp, #0x10]          @ 0202D624 10a08dd5
    lsrgt    sl, sl, #3               @ 0202D628 aaa1a0c1
    strgt    sl, [sp, #0x10]          @ 0202D62C 10a08dc5
    ldr      sl, [sp, #0xc]           @ 0202D630 0ca09de5
    cmp      sl, #0                   @ 0202D634 00005ae3
    movle    sl, #0                   @ 0202D638 00a0a0d3
    lsrgt    sl, sl, #3               @ 0202D63C aaa1a0c1
    cmp      r3, r7, lsr #3           @ 0202D640 a70153e1
    lsr      r7, r7, #3               @ 0202D644 a771a0e1
    movls    r7, r3                   @ 0202D648 0370a091
    add      r3, r8, #7               @ 0202D64C 073088e2
    cmp      r5, r3, lsr #3           @ 0202D650 a30155e1
    lsr      r8, r3, #3               @ 0202D654 a381a0e1
    ldr      r3, [sp, #0x10]          @ 0202D658 10309de5
    movls    r8, r5                   @ 0202D65C 0580a091
    subs     r5, r7, r3               @ 0202D660 035057e0
    sub      r7, r8, sl               @ 0202D664 0a7048e0
    addmi    sp, sp, #0x4c            @ 0202D668 4cd08d42
    popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D66C f08fbd48
    cmp      r7, #0                   @ 0202D670 000057e3
    addlt    sp, sp, #0x4c            @ 0202D674 4cd08db2
    poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D678 f08fbdb8
    ldr      r3, [sp, #8]             @ 0202D67C 08309de5
    ldr      fp, [r0]                 @ 0202D680 00b090e5
    cmp      r3, #0                   @ 0202D684 000053e3
    andge    r3, r3, #7               @ 0202D688 073003a2
    strge    r3, [sp, #8]             @ 0202D68C 08308da5
    ldr      r3, [sp, #0xc]           @ 0202D690 0c309de5
    ldr      r8, [sp, #8]             @ 0202D694 08809de5
    ldr      r6, [r6, #4]             @ 0202D698 046096e5
    cmp      r3, #0                   @ 0202D69C 000053e3
    andge    r3, r3, #7               @ 0202D6A0 073003a2
    strge    r3, [sp, #0xc]           @ 0202D6A4 0c308da5
    ldr      r3, [sp, #0x70]          @ 0202D6A8 70309de5
    sub      r5, r8, r5, lsl #3       @ 0202D6AC 855148e0
    ldr      r8, [sp, #0xc]           @ 0202D6B0 0c809de5
    sub      r3, r3, #1               @ 0202D6B4 013043e2
    str      r3, [sp, #0x48]          @ 0202D6B8 48308de5
    sub      r7, r8, r7, lsl #3       @ 0202D6BC 877148e0
    str      r2, [sp, #0x38]          @ 0202D6C0 38208de5
    str      r6, [sp, #0x28]          @ 0202D6C4 28608de5
    str      r4, [sp, #0x34]          @ 0202D6C8 34408de5
    ldr      r4, [r1]                 @ 0202D6CC 004091e5
    mov      r3, r8                   @ 0202D6D0 0830a0e1
    mov      r2, r7                   @ 0202D6D4 0720a0e1
    cmp      r3, r2                   @ 0202D6D8 020053e1
    ldr      r2, [r4, #8]             @ 0202D6DC 082094e5
    str      r7, [sp, #0x1c]          @ 0202D6E0 1c708de5
    ldrb     r3, [r2, #6]             @ 0202D6E4 0630d2e5
    str      r3, [sp, #0x40]          @ 0202D6E8 40308de5
    ldrb     r2, [r0, #0xc]           @ 0202D6EC 0c20d0e5
    str      r2, [sp, #0x44]          @ 0202D6F0 44208de5
    ldr      r1, [r1]                 @ 0202D6F4 001091e5
    ldr      r1, [r1, #8]             @ 0202D6F8 081091e5
    ldrb     r1, [r1]                 @ 0202D6FC 0010d1e5
    smulbb   r1, r3, r1               @ 0202D700 830161e1
    str      r1, [sp, #0x3c]          @ 0202D704 3c108de5
    ldr      r3, [r0, #0x10]          @ 0202D708 103090e5
    ldr      r1, [r0, #4]             @ 0202D70C 041090e5
    ldr      r0, [r0, #8]             @ 0202D710 080090e5
    str      r1, [sp, #0x14]          @ 0202D714 14108de5
    lsl      r2, r3, #0x18            @ 0202D718 032ca0e1
    lsl      r1, r3, #0x10            @ 0202D71C 0318a0e1
    str      r3, [sp, #0x20]          @ 0202D720 20308de5
    str      r0, [sp, #0x18]          @ 0202D724 18008de5
    lsr      r8, r2, #0x18            @ 0202D728 228ca0e1
    lsr      r7, r1, #0x18            @ 0202D72C 217ca0e1
    addle    sp, sp, #0x4c            @ 0202D730 4cd08dd2
    pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D734 f08fbdd8
loc_0202D738:
    ldr      r0, [sp, #0xc]           @ 0202D738 0c009de5
    ldr      r6, [sp, #0x10]          @ 0202D73C 10609de5
    str      r0, [sp, #0x30]          @ 0202D740 30008de5
    ldr      r0, [sp, #8]             @ 0202D744 08009de5
    cmp      r0, r5                   @ 0202D748 050050e1
    mov      r4, r0                   @ 0202D74C 0040a0e1
    ble      sub_0202D794             @ 0202D750 0f0000da
loc_0202D754:
    ldr      r2, [sp, #0x14]          @ 0202D754 14209de5
    str      r8, [sp]                 @ 0202D758 00808de5
    ldr      r3, [sp, #0x18]          @ 0202D75C 18309de5
    mov      r0, r6                   @ 0202D760 0600a0e1
    mov      r1, sl                   @ 0202D764 0a10a0e1
    str      r7, [sp, #4]             @ 0202D768 04708de5
    bl       sub_0202CF84             @ 0202D76C 04feffeb
    mla      r1, r0, sb, fp           @ 0202D770 90b921e0
    add      r0, sp, #0x24            @ 0202D774 24008de2
    str      r4, [sp, #0x2c]          @ 0202D778 2c408de5
    str      r1, [sp, #0x24]          @ 0202D77C 24108de5
    bl       sub_0202D1D0             @ 0202D780 92feffeb
    sub      r4, r4, #8               @ 0202D784 084044e2
    add      r6, r6, #1               @ 0202D788 016086e2
    cmp      r4, r5                   @ 0202D78C 050054e1
    bgt      loc_0202D754             @ 0202D790 efffffca

@ ======================================================================
@ sub_0202D794  [arm]  addr=0x0202D794 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202D794:
    .arm
    ldr      r0, [sp, #0xc]           @ 0202D794 0c009de5
    add      sl, sl, #1               @ 0202D798 01a08ae2
    sub      r1, r0, #8               @ 0202D79C 081040e2
    ldr      r0, [sp, #0x1c]          @ 0202D7A0 1c009de5
    str      r1, [sp, #0xc]           @ 0202D7A4 0c108de5
    cmp      r1, r0                   @ 0202D7A8 000051e1
    bgt      loc_0202D738             @ 0202D7AC e1ffffca
    add      sp, sp, #0x4c            @ 0202D7B0 4cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D7B4 f08fbde8

@ ======================================================================
@ sub_0202D7B8  [arm]  addr=0x0202D7B8 size=0x50  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02007EF0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202D7B8:
    .arm
    push     {r3, lr}                 @ 0202D7B8 08402de9
    mov      r3, r0                   @ 0202D7BC 0030a0e1
    ldrb     r2, [r3, #0xc]           @ 0202D7C0 0c20d3e5
    ldr      ip, [r3, #4]             @ 0202D7C4 04c093e5
    cmp      r2, #4                   @ 0202D7C8 040052e3
    orreq    r0, r1, r1, lsl #4       @ 0202D7CC 01028101
    orreq    r0, r0, r0, lsl #8       @ 0202D7D0 00048001
    orrne    r0, r1, r1, lsl #8       @ 0202D7D4 01048111
    orr      r1, r0, r0, lsl #16      @ 0202D7D8 001880e1
    ldr      r0, [r3, #8]             @ 0202D7DC 080093e5
    lsl      r2, r2, #6               @ 0202D7E0 0223a0e1
    mul      lr, ip, r0               @ 0202D7E4 9c000ee0
    asr      r0, r2, #2               @ 0202D7E8 4201a0e1
    add      r0, r2, r0, lsr #29      @ 0202D7EC a00e82e0
    asr      r2, r0, #3               @ 0202D7F0 c021a0e1
    mov      r0, r1                   @ 0202D7F4 0100a0e1
    mul      r2, lr, r2               @ 0202D7F8 9e0202e0
    ldr      r1, [r3]                 @ 0202D7FC 001093e5
    bl       sub_02007EF0             @ 0202D800 ba69ffeb
    pop      {r3, pc}                 @ 0202D804 0880bde8

@ ======================================================================
@ sub_0202D808  [arm]  addr=0x0202D808 size=0x58  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202D808:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0202D808 f8432de9
    mov      r7, r0                   @ 0202D80C 0070a0e1
    ldrb     r2, [r7, #0xc]           @ 0202D810 0c20d7e5
    mov      r6, r1                   @ 0202D814 0160a0e1
    ldr      sb, [r7]                 @ 0202D818 009097e5
    cmp      r2, #4                   @ 0202D81C 040052e3
    orreq    r0, r6, r6, lsl #4       @ 0202D820 06028601
    orreq    r0, r0, r0, lsl #8       @ 0202D824 00048001
    orrne    r0, r6, r6, lsl #8       @ 0202D828 06048611
    lsl      r1, r2, #6               @ 0202D82C 0213a0e1
    orr      r6, r0, r0, lsl #16      @ 0202D830 006880e1
    asr      r0, r1, #2               @ 0202D834 4101a0e1
    add      r0, r1, r0, lsr #29      @ 0202D838 a00e81e0
    asr      r3, r0, #3               @ 0202D83C c031a0e1
    ldr      r2, [r7, #0x10]          @ 0202D840 102097e5
    ldr      r1, [r7, #4]             @ 0202D844 041097e5
    ldr      r0, [r7, #8]             @ 0202D848 080097e5
    mul      r5, r3, r2               @ 0202D84C 930205e0
    mul      r4, r3, r1               @ 0202D850 930104e0
    mov      r8, #0                   @ 0202D854 0080a0e3
    cmp      r0, #0                   @ 0202D858 000050e3
    pople    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0202D85C f883bdd8

@ ======================================================================
@ sub_0202D860  [arm]  addr=0x0202D860 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EF0, sub_0202D860
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202D860:
    .arm
    mov      r0, r6                   @ 0202D860 0600a0e1
    mov      r1, sb                   @ 0202D864 0910a0e1
    mov      r2, r4                   @ 0202D868 0420a0e1
    bl       sub_02007EF0             @ 0202D86C 9f69ffeb
    ldr      r0, [r7, #8]             @ 0202D870 080097e5
    add      r8, r8, #1               @ 0202D874 018088e2
    cmp      r8, r0                   @ 0202D878 000058e1
    add      sb, sb, r5               @ 0202D87C 059089e0
    blt      sub_0202D860             @ 0202D880 f6ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0202D884 f883bde8

@ ======================================================================
@ sub_0202D888  [arm]  addr=0x0202D888 size=0xDC  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202D888:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202D888 f84f2de9
    sub      sp, sp, #0x30            @ 0202D88C 30d04de2
    ldr      r4, [sp, #0x58]          @ 0202D890 58409de5
    mov      sb, r2                   @ 0202D894 0290a0e1
    ldrb     fp, [r0, #0xc]           @ 0202D898 0cb0d0e5
    mov      sl, r1                   @ 0202D89C 01a0a0e1
    add      r1, sb, r4               @ 0202D8A0 041089e0
    str      r1, [sp, #0x28]          @ 0202D8A4 28108de5
    ldr      r2, [sp, #0x5c]          @ 0202D8A8 5c209de5
    mov      r1, r3                   @ 0202D8AC 0310a0e1
    add      r1, r1, r2               @ 0202D8B0 021081e0
    cmp      fp, #4                   @ 0202D8B4 04005be3
    str      r1, [sp, #0x24]          @ 0202D8B8 24108de5
    orreq    r1, sl, sl, lsl #4       @ 0202D8BC 0a128a01
    orreq    r1, r1, r1, lsl #8       @ 0202D8C0 01148101
    orrne    r1, sl, sl, lsl #8       @ 0202D8C4 0a148a11
    str      r3, [sp, #0xc]           @ 0202D8C8 0c308de5
    orr      sl, r1, r1, lsl #16      @ 0202D8CC 01a881e1
    ldr      r1, [sp, #0xc]           @ 0202D8D0 0c109de5
    lsl      r6, fp, #6               @ 0202D8D4 0b63a0e1
    bic      r1, r1, #7               @ 0202D8D8 0710c1e3
    asr      r4, r6, #2               @ 0202D8DC 4641a0e1
    asr      r2, r1, #2               @ 0202D8E0 4121a0e1
    str      r1, [sp, #0x2c]          @ 0202D8E4 2c108de5
    add      r1, r1, r2, lsr #29      @ 0202D8E8 a21e81e0
    ldr      r2, [r0, #0x10]          @ 0202D8EC 102090e5
    asr      r3, r1, #3               @ 0202D8F0 c131a0e1
    mul      r1, r3, r2               @ 0202D8F4 930201e0
    bic      r3, sb, #7               @ 0202D8F8 0730c9e3
    asr      r5, r3, #2               @ 0202D8FC 4351a0e1
    add      r4, r6, r4, lsr #29      @ 0202D900 a44e86e0
    str      r3, [sp, #0x18]          @ 0202D904 18308de5
    add      r5, r3, r5, lsr #29      @ 0202D908 a55e83e0
    asr      r3, r4, #3               @ 0202D90C c431a0e1
    str      r3, [sp, #0x14]          @ 0202D910 14308de5
    add      r4, r1, r5, asr #3       @ 0202D914 c54181e0
    ldr      r3, [sp, #0x24]          @ 0202D918 24309de5
    ldr      r5, [r0]                 @ 0202D91C 005090e5
    ldr      r1, [sp, #0x14]          @ 0202D920 14109de5
    ldr      r0, [sp, #0x28]          @ 0202D924 28009de5
    mla      r4, r1, r4, r5           @ 0202D928 915424e0
    add      r3, r3, #7               @ 0202D92C 073083e2
    bic      r1, r3, #7               @ 0202D930 0710c3e3
    str      r1, [sp, #0x20]          @ 0202D934 20108de5
    ldr      r1, [sp, #0x14]          @ 0202D938 14109de5
    add      r0, r0, #7               @ 0202D93C 070080e2
    mul      r1, r2, r1               @ 0202D940 920101e0
    str      r1, [sp, #0x10]          @ 0202D944 10108de5
    ldr      r2, [sp, #0x2c]          @ 0202D948 2c209de5
    ldr      r1, [sp, #0x20]          @ 0202D94C 20109de5
    str      r4, [sp, #0x1c]          @ 0202D950 1c408de5
    cmp      r2, r1                   @ 0202D954 010052e1
    bic      r6, r0, #7               @ 0202D958 0760c0e3
    addge    sp, sp, #0x30            @ 0202D95C 30d08da2
    popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202D960 f88fbda8

@ ======================================================================
@ sub_0202D964  [arm]  addr=0x0202D964 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202D964:
    .arm
    ldr      r1, [sp, #0x2c]          @ 0202D964 2c109de5
    ldr      r0, [sp, #0xc]           @ 0202D968 0c009de5
    cmp      r1, r0                   @ 0202D96C 000051e1
    movge    r8, #0                   @ 0202D970 0080a0a3
    bge      loc_0202D984             @ 0202D974 020000aa
    mov      r1, r0                   @ 0202D978 0010a0e1
    ldr      r0, [sp, #0x2c]          @ 0202D97C 2c009de5
    sub      r8, r1, r0               @ 0202D980 008041e0
loc_0202D984:
    ldr      r1, [sp, #0x24]          @ 0202D984 24109de5
    ldr      r0, [sp, #0x2c]          @ 0202D988 2c009de5
    ldr      r7, [sp, #0x1c]          @ 0202D98C 1c709de5
    sub      r0, r1, r0               @ 0202D990 000041e0
    cmp      r0, #8                   @ 0202D994 080050e3
    movgt    r0, #8                   @ 0202D998 0800a0c3
    sub      r5, r0, r8               @ 0202D99C 085040e0
    ldr      r0, [sp, #0x18]          @ 0202D9A0 18009de5
    cmp      r0, r6                   @ 0202D9A4 060050e1
    mov      r4, r0                   @ 0202D9A8 0040a0e1
    bge      loc_0202D9F4             @ 0202D9AC 100000aa

@ ======================================================================
@ sub_0202D9B0  [arm]  addr=0x0202D9B0 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202D098, sub_0202D9B0, sub_0202D964
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202D9B0:
    .arm
    ldr      r0, [sp, #0x28]          @ 0202D9B0 28009de5
    cmp      r4, sb                   @ 0202D9B4 090054e1
    sublt    r1, sb, r4               @ 0202D9B8 041049b0
    sub      r0, r0, r4               @ 0202D9BC 040040e0
    movge    r1, #0                   @ 0202D9C0 0010a0a3
    cmp      r0, #8                   @ 0202D9C4 080050e3
    movgt    r0, #8                   @ 0202D9C8 0800a0c3
    sub      r3, r0, r1               @ 0202D9CC 013040e0
    mov      r0, r7                   @ 0202D9D0 0700a0e1
    mov      r2, r8                   @ 0202D9D4 0820a0e1
    stm      sp, {r5, sl, fp}         @ 0202D9D8 200c8de8
    bl       sub_0202D098             @ 0202D9DC adfdffeb
    ldr      r0, [sp, #0x14]          @ 0202D9E0 14009de5
    add      r4, r4, #8               @ 0202D9E4 084084e2
    add      r7, r7, r0               @ 0202D9E8 007087e0
    cmp      r4, r6                   @ 0202D9EC 060054e1
    blt      sub_0202D9B0             @ 0202D9F0 eeffffba
loc_0202D9F4:
    ldr      r1, [sp, #0x1c]          @ 0202D9F4 1c109de5
    ldr      r0, [sp, #0x10]          @ 0202D9F8 10009de5
    add      r0, r1, r0               @ 0202D9FC 000081e0
    str      r0, [sp, #0x1c]          @ 0202DA00 1c008de5
    ldr      r0, [sp, #0x2c]          @ 0202DA04 2c009de5
    add      r1, r0, #8               @ 0202DA08 081080e2
    ldr      r0, [sp, #0x20]          @ 0202DA0C 20009de5
    str      r1, [sp, #0x2c]          @ 0202DA10 2c108de5
    cmp      r1, r0                   @ 0202DA14 000051e1
    blt      sub_0202D964             @ 0202DA18 d1ffffba
    add      sp, sp, #0x30            @ 0202DA1C 30d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202DA20 f88fbde8

@ ======================================================================
@ sub_0202DA24  [arm]  addr=0x0202DA24 size=0x1F4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202DA24:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202DA24 f84f2de9
    sub      sp, sp, #0x48            @ 0202DA28 48d04de2
    ldrb     r4, [r0, #0xc]           @ 0202DA2C 0c40d0e5
    mov      sl, r2                   @ 0202DA30 02a0a0e1
    mov      fp, r1                   @ 0202DA34 01b0a0e1
    str      r4, [sp, #0x10]          @ 0202DA38 10408de5
    ldr      r1, [sp, #0x10]          @ 0202DA3C 10109de5
    ldr      r4, [sp, #0x70]          @ 0202DA40 70409de5
    cmp      r1, #4                   @ 0202DA44 040051e3
    add      r1, sl, r4               @ 0202DA48 04108ae0
    str      r1, [sp, #0x3c]          @ 0202DA4C 3c108de5
    ldr      r2, [sp, #0x74]          @ 0202DA50 74209de5
    mov      r1, r3                   @ 0202DA54 0310a0e1
    add      r1, r1, r2               @ 0202DA58 021081e0
    bic      r2, sl, #7               @ 0202DA5C 0720cae3
    str      r1, [sp, #0x38]          @ 0202DA60 38108de5
    str      r3, [sp, #0xc]           @ 0202DA64 0c308de5
    str      r2, [sp, #0x28]          @ 0202DA68 28208de5
    ldr      r2, [sp, #0xc]           @ 0202DA6C 0c209de5
    orreq    r1, fp, fp, lsl #4       @ 0202DA70 0b128b01
    bic      r2, r2, #7               @ 0202DA74 0720c2e3
    str      r2, [sp, #0x40]          @ 0202DA78 40208de5
    ldr      r2, [sp, #0x10]          @ 0202DA7C 10209de5
    orreq    r1, r1, r1, lsl #8       @ 0202DA80 01148101
    lsl      r5, r2, #6               @ 0202DA84 0253a0e1
    ldr      r2, [sp, #0x38]          @ 0202DA88 38209de5
    asr      r3, r5, #2               @ 0202DA8C 4531a0e1
    add      r6, r2, #7               @ 0202DA90 076082e2
    ldr      r2, [sp, #0x28]          @ 0202DA94 28209de5
    add      r3, r5, r3, lsr #29      @ 0202DA98 a33e85e0
    asr      r4, r2, #2               @ 0202DA9C 4241a0e1
    ldr      r2, [sp, #0x40]          @ 0202DAA0 40209de5
    orrne    r1, fp, fp, lsl #8       @ 0202DAA4 0b148b11
    asr      r5, r2, #2               @ 0202DAA8 4251a0e1
    bic      r2, r6, #7               @ 0202DAAC 0720c6e3
    str      r2, [sp, #0x34]          @ 0202DAB0 34208de5
    asr      r2, r3, #3               @ 0202DAB4 c321a0e1
    str      r2, [sp, #0x14]          @ 0202DAB8 14208de5
    ldr      r2, [sp, #0x28]          @ 0202DABC 28209de5
    orr      fp, r1, r1, lsl #16      @ 0202DAC0 01b881e1
    add      r2, r2, r4, lsr #29      @ 0202DAC4 a42e82e0
    .thumb
loc_0202DAC8:
    movs     r1, #0xc2                @ 0202DAC8 c221
    b        loc_0202DE0E             @ 0202DACA a0e1
    .word    0xE58D202C          @ 0202DACC
    .word    0xE59D2040          @ 0202DAD0
    .word    0xE5901010          @ 0202DAD4
    .word    0xE0822EA5          @ 0202DAD8
    .word    0xE1A081C2          @ 0202DADC
    .word    0xE59D3040          @ 0202DAE0
    .word    0xE59D2034          @ 0202DAE4
    .word    0xE58D1044          @ 0202DAE8
    .word    0xE1530002          @ 0202DAEC
    .word    0xE59D203C          @ 0202DAF0
    .word    0xE2822007          @ 0202DAF4
    .word    0xE3C27007          @ 0202DAF8
    .word    0xE5902004          @ 0202DAFC
    .word    0xE58D2018          @ 0202DB00
    .word    0xE5902008          @ 0202DB04
    .word    0xE5900000          @ 0202DB08
    .word    0xE58D201C          @ 0202DB0C
    .word    0xE58D0030          @ 0202DB10
    .word    0xE1A00C01          @ 0202DB14
    .word    0xE1A00C20          @ 0202DB18
    .word    0xE58D0020          @ 0202DB1C
loc_0202DB20:
    lsrs     r1, r0, #0x20            @ 0202DB20 0108
    b        loc_0202DE66             @ 0202DB22 a0e1
    .word    0xE1A00C20          @ 0202DB24
    .word    0xE58D0024          @ 0202DB28
    .word    0xA28DD048          @ 0202DB2C
    .word    0xA8BD8FF8          @ 0202DB30
    .word    0xE59D1040          @ 0202DB34
    .word    0xE59D000C          @ 0202DB38
    .word    0xE1510000          @ 0202DB3C
    .word    0xA3A09000          @ 0202DB40
    .word    0xAA000002          @ 0202DB44
    .word    0xE1A01000          @ 0202DB48
    .word    0xE59D0040          @ 0202DB4C
    .word    0xE0419000          @ 0202DB50
    .word    0xE59D1038          @ 0202DB54
    .word    0xE59D0040          @ 0202DB58
    .word    0xE59D602C          @ 0202DB5C
    .word    0xE0410000          @ 0202DB60
    .word    0xE3500008          @ 0202DB64
    .word    0xC3A00008          @ 0202DB68
    .word    0xE0405009          @ 0202DB6C
    .word    0xE59D0028          @ 0202DB70
    .word    0xE1500007          @ 0202DB74
    .word    0xE1A04000          @ 0202DB78
    .word    0xAA00001C          @ 0202DB7C
    .word    0xE59D0020          @ 0202DB80
    .word    0xE59D2018          @ 0202DB84
    .word    0xE58D0000          @ 0202DB88
    .word    0xE59D0024          @ 0202DB8C
    .word    0xE59D301C          @ 0202DB90
    .word    0xE58D0004          @ 0202DB94
    .word    0xE1A00006          @ 0202DB98
    .word    0xE1A01008          @ 0202DB9C
    .word    0xEBFFFCF7          @ 0202DBA0
    .word    0xE59D203C          @ 0202DBA4
    .word    0xE154000A          @ 0202DBA8
    .word    0xB04A1004          @ 0202DBAC
    .word    0xE0422004          @ 0202DBB0
    .word    0xA3A01000          @ 0202DBB4
    .word    0xE3520008          @ 0202DBB8
    .word    0xC3A02008          @ 0202DBBC
    .word    0xE88D0820          @ 0202DBC0
    .word    0xE0423001          @ 0202DBC4
    .word    0xE59D2010          @ 0202DBC8
    .word    0xE59DC014          @ 0202DBCC
    .word    0xE58D2008          @ 0202DBD0
    .word    0xE59D2030          @ 0202DBD4
    .word    0xE020209C          @ 0202DBD8
    .word    0xE1A02009          @ 0202DBDC
    .word    0xEBFFFD2C          @ 0202DBE0
    .word    0xE2844008          @ 0202DBE4
    .word    0xE2866001          @ 0202DBE8
    .word    0xE1540007          @ 0202DBEC
    .word    0xBAFFFFE2          @ 0202DBF0
    .word    0xE59D0040          @ 0202DBF4
    .word    0xE2888001          @ 0202DBF8
    .word    0xE2801008          @ 0202DBFC
    .word    0xE59D0034          @ 0202DC00
    .word    0xE58D1040          @ 0202DC04
    .word    0xE1510000          @ 0202DC08
    .word    0xBAFFFFC8          @ 0202DC0C
    .word    0xE28DD048          @ 0202DC10
    .word    0xE8BD8FF8          @ 0202DC14

@ ======================================================================
@ sub_0202DC18  [arm]  addr=0x0202DC18 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202DC18:
    .arm
    str      r2, [r0, #4]             @ 0202DC18 042080e5
    ldr      r2, [sp]                 @ 0202DC1C 00209de5
    str      r3, [r0, #8]             @ 0202DC20 083080e5
    strb     r2, [r0, #0xc]           @ 0202DC24 0c20c0e5
    ldr      r2, [sp, #4]             @ 0202DC28 04209de5
    str      r1, [r0]                 @ 0202DC2C 001080e5
    ldr      r1, [sp, #8]             @ 0202DC30 08109de5
    str      r2, [r0, #0x14]          @ 0202DC34 142080e5
    str      r1, [r0, #0x10]          @ 0202DC38 101080e5
    bx       lr                       @ 0202DC3C 1eff2fe1

@ ======================================================================
@ sub_0202DC40  [arm]  addr=0x0202DC40 size=0x124  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0202CD3C, strlen_0202CD84
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202DC40:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0202DC40 f0412de9
    sub      sp, sp, #0x10            @ 0202DC44 10d04de2
    mov      r7, r1                   @ 0202DC48 0170a0e1
    ldrh     r1, [sp, #0x2c]          @ 0202DC4C bc12dde1
    mov      r8, r0                   @ 0202DC50 0080a0e1
    mov      r0, r7                   @ 0202DC54 0700a0e1
    mov      r6, r2                   @ 0202DC58 0260a0e1
    mov      r5, r3                   @ 0202DC5C 0350a0e1
    bl       sub_0202CD3C             @ 0202DC60 35fcffeb
    ldr      r1, [pc, #0xf4]          @ 0202DC64 f4109fe5
    mov      r4, r0                   @ 0202DC68 0040a0e1
    cmp      r4, r1                   @ 0202DC6C 010054e1
    ldreq    r0, [r7]                 @ 0202DC70 00009705
    ldrheq   r4, [r0, #2]             @ 0202DC74 b240d001
    mov      r0, r7                   @ 0202DC78 0700a0e1
    mov      r1, r4                   @ 0202DC7C 0410a0e1
    bl       strlen_0202CD84          @ 0202DC80 3ffcffeb
    str      r0, [sp, #8]             @ 0202DC84 08008de5
    ldr      r1, [r7]                 @ 0202DC88 001097e5
    ldr      r2, [r1, #8]             @ 0202DC8C 082091e5
    ldrh     r1, [r2, #2]             @ 0202DC90 b210d2e1
    add      r2, r2, #8               @ 0202DC94 082082e2
    mla      r1, r4, r1, r2           @ 0202DC98 942121e0
    str      r1, [sp, #0xc]           @ 0202DC9C 0c108de5
    ldr      r1, [r7]                 @ 0202DCA0 001097e5
    ldr      r3, [r1, #8]             @ 0202DCA4 083091e5
    ldrb     r1, [r3, #7]             @ 0202DCA8 0710d3e5
    cmp      r1, #7                   @ 0202DCAC 070051e3
    addls    pc, pc, r1, lsl #2       @ 0202DCB0 01f18f90
    b        loc_0202DD24             @ 0202DCB4 1a0000ea
    .word    0xEA000006          @ 0202DCB8
    .word    0xEA000008          @ 0202DCBC
    .word    0xEA000007          @ 0202DCC0
    .word    0xEA00000B          @ 0202DCC4
    .word    0xEA00000A          @ 0202DCC8
    .thumb
loc_0202DCCC:
    movs     r0, r2                   @ 0202DCCC 1000
    and.w    r0, r0, pc               @ 0202DCCE 00ea0f00
    and.w    pc, r0, pc, ror #31      @ 0202DCD2 00eaffff
    .hword   0xEAFF              @ 0202DCD6
    .word    0xE1D000D0          @ 0202DCD8
    .word    0xE0866000          @ 0202DCDC
    .word    0xEA00000F          @ 0202DCE0
    .word    0xE5D31000          @ 0202DCE4
    .word    0xE1D000D0          @ 0202DCE8
    .word    0xE0466001          @ 0202DCEC
    .word    0xE0855000          @ 0202DCF0
    .word    0xEA00000A          @ 0202DCF4
    .word    0xE1D020D0          @ 0202DCF8
    .word    0xE5D01001          @ 0202DCFC
    .word    0xE5D30001          @ 0202DD00
    .word    0xE0821001          @ 0202DD04
    .word    0xE0466001          @ 0202DD08
    .word    0xE0455000          @ 0202DD0C
    .word    0xEA000003          @ 0202DD10
    .word    0xE1D010D0          @ 0202DD14
    .word    0xE5D30001          @ 0202DD18
    .word    0xE0810000          @ 0202DD1C
    .word    0xE0455000          @ 0202DD20
    .arm
loc_0202DD24:
    ldr      r1, [sp, #0x28]          @ 0202DD24 28109de5
    add      r0, sp, #8               @ 0202DD28 08008de2
    str      r1, [sp]                 @ 0202DD2C 00108de5
    str      r0, [sp, #4]             @ 0202DD30 04008de5
    ldr      r1, [r8, #0x14]          @ 0202DD34 141098e5
    mov      r0, r8                   @ 0202DD38 0800a0e1
    ldr      r4, [r1]                 @ 0202DD3C 004091e5
    mov      r1, r7                   @ 0202DD40 0710a0e1
    mov      r2, r6                   @ 0202DD44 0620a0e1
    mov      r3, r5                   @ 0202DD48 0530a0e1
    blx      r4                       @ 0202DD4C 34ff2fe1
    ldr      r0, [sp, #8]             @ 0202DD50 08009de5
    ldrsb    r0, [r0, #2]             @ 0202DD54 d200d0e1
    add      sp, sp, #0x10            @ 0202DD58 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0202DD5C f081bde8
    .word    0x0000FFFF          @ 0202DD60

@ ======================================================================
@ sub_0202DD64  [arm]  addr=0x0202DD64 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202DC18
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202DD64:
    .arm
    stmdb    sp!, {lr}                @ 0202DD64 00402de9
    sub      sp, sp, #0xc             @ 0202DD68 0cd04de2
    ldr      lr, [sp, #0x10]          @ 0202DD6C 10e09de5
    ldr      ip, [pc, #0x14]          @ 0202DD70 14c09fe5 | ptr 0x0211C088
    str      lr, [sp]                 @ 0202DD74 00e08de5
    str      ip, [sp, #4]             @ 0202DD78 04c08de5
    str      r2, [sp, #8]             @ 0202DD7C 08208de5
    bl       sub_0202DC18             @ 0202DD80 a4ffffeb
    add      sp, sp, #0xc             @ 0202DD84 0cd08de2
    ldm      sp!, {pc}                @ 0202DD88 0080bde8
    .word    0x0211C088          @ 0202DD8C

@ ======================================================================
@ sub_0202DD90  [arm]  addr=0x0202DD90 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202DC18
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202DD90:
    .arm
    push     {r3, r4, r5, lr}         @ 0202DD90 38402de9
    sub      sp, sp, #0x10            @ 0202DD94 10d04de2
    cmp      r2, #8                   @ 0202DD98 080052e3
    movlt    r4, r2                   @ 0202DD9C 0240a0b1
    movge    ip, #3                   @ 0202DDA0 03c0a0a3
    clzlt    r4, r4                   @ 0202DDA4 144f6fb1
    rsblt    ip, r4, #0x1f            @ 0202DDA8 1fc064b2
    cmp      r3, #8                   @ 0202DDAC 080053e3
    movlt    r4, r3                   @ 0202DDB0 0340a0b1
    movge    r5, #3                   @ 0202DDB4 0350a0a3
    clzlt    r4, r4                   @ 0202DDB8 144f6fb1
    rsblt    r5, r4, #0x1f            @ 0202DDBC 1f5064b2
    ldr      r4, [pc, #0x48]          @ 0202DDC0 48409fe5 | ptr 0x0211C0A0
    ldr      lr, [sp, #0xc]           @ 0202DDC4 0ce09de5
    add      r5, r4, r5, lsl #3       @ 0202DDC8 855184e0
    add      r4, r5, ip, lsl #1       @ 0202DDCC 8c4085e0
    ldrb     ip, [r5, ip, lsl #1]     @ 0202DDD0 8cc0d5e7
    bic      r5, lr, #0xff            @ 0202DDD4 ff50cee3
    ldrb     r4, [r4, #1]             @ 0202DDD8 0140d4e5
    ldr      lr, [sp, #0x20]          @ 0202DDDC 20e09de5
    orr      r5, r5, ip               @ 0202DDE0 0c5085e1
    str      lr, [sp]                 @ 0202DDE4 00e08de5
    ldr      ip, [pc, #0x24]          @ 0202DDE8 24c09fe5 | ptr 0x0211C094
    bic      lr, r5, #0xff00          @ 0202DDEC ffecc5e3
    lsl      r4, r4, #0x18            @ 0202DDF0 044ca0e1
    orr      r4, lr, r4, lsr #16      @ 0202DDF4 24488ee1
    str      ip, [sp, #4]             @ 0202DDF8 04c08de5
    str      r4, [sp, #0xc]           @ 0202DDFC 0c408de5
    str      r4, [sp, #8]             @ 0202DE00 08408de5
    bl       sub_0202DC18             @ 0202DE04 83ffffeb
    add      sp, sp, #0x10            @ 0202DE08 10d08de2
    pop      {r3, r4, r5, pc}         @ 0202DE0C 3880bde8
    .byte    0xA0                @ 0202DE10
    .byte    0xC0                @ 0202DE11
    .hword   0x0211              @ 0202DE12
    .word    0x0211C094          @ 0202DE14

@ ======================================================================
@ sub_0202DE18  [arm]  addr=0x0202DE18 size=0xB0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0202DEC8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202DE18:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0202DE18 f0412de9
    sub      sp, sp, #8               @ 0202DE1C 08d04de2
    ldr      r5, [sp, #0x24]          @ 0202DE20 24509de5
    ldr      lr, [sp, #0x20]          @ 0202DE24 20e09de5
    cmp      r5, #0x20                @ 0202DE28 200055e3
    ldr      ip, [sp, #0x28]          @ 0202DE2C 28c09de5
    bgt      loc_0202DE54             @ 0202DE30 070000ca
    mla      r4, r5, lr, r3           @ 0202DE34 953e24e0
    ldr      lr, [sp, #0x2c]          @ 0202DE38 2ce09de5
    mov      r3, r5                   @ 0202DE3C 0530a0e1
    add      r0, r0, r4, lsl #1       @ 0202DE40 840080e0
    stm      sp, {ip, lr}             @ 0202DE44 00508de8
    bl       sub_0202DEC8             @ 0202DE48 1e0000eb
    add      sp, sp, #8               @ 0202DE4C 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0202DE50 f081bde8
loc_0202DE54:
    add      r6, lr, r2               @ 0202DE54 02608ee0
    ldr      r4, [sp, #0x2c]          @ 0202DE58 2c409de5
    cmp      lr, r6                   @ 0202DE5C 06005ee1
    add      r5, r3, r1               @ 0202DE60 015083e0
    addge    sp, sp, #8               @ 0202DE64 08d08da2
    .thumb
    subs     r4, r0, #0               @ 0202DE68 041e
    b        loc_0202E1AE             @ 0202DE6A a0e1
    .word    0xA8BD81F0          @ 0202DE6C
    .word    0xE35E0020          @ 0202DE70
    .word    0xB1A0200E          @ 0202DE74
    .word    0xA28E2020          @ 0202DE78
    .word    0xE1A07003          @ 0202DE7C
    .word    0xE1530005          @ 0202DE80
    .word    0xE0808302          @ 0202DE84
    .word    0xAA000009          @ 0202DE88
    .word    0xE3570020          @ 0202DE8C
    .word    0xB1A02007          @ 0202DE90
    .word    0xA2872E3E          @ 0202DE94
    .word    0xE18C4821          @ 0202DE98
    .word    0xE1A02082          @ 0202DE9C
    .word    0xE2877001          @ 0202DEA0
    .word    0xE18840B2          @ 0202DEA4
    .word    0xE1570005          @ 0202DEA8
    .word    0xE28CC001          @ 0202DEAC
    .word    0xBAFFFFF5          @ 0202DEB0
    .word    0xE28EE001          @ 0202DEB4
    .word    0xE15E0006          @ 0202DEB8
    .word    0xBAFFFFEB          @ 0202DEBC
    .word    0xE28DD008          @ 0202DEC0
    .word    0xE8BD81F0          @ 0202DEC4

@ ======================================================================
@ sub_0202DEC8  [arm]  addr=0x0202DEC8 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202DEC8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0202DEC8 f0412de9
    ldr      r4, [sp, #0x1c]          @ 0202DECC 1c409de5
    ldr      r8, [sp, #0x18]          @ 0202DED0 18809de5
    mov      r6, #0                   @ 0202DED4 0060a0e3
    cmp      r2, #0                   @ 0202DED8 000052e3
    lsl      ip, r4, #0x1c            @ 0202DEDC 04cea0e1
    pople    {r4, r5, r6, r7, r8, pc} @ 0202DEE0 f081bdd8
    mov      r4, r6                   @ 0202DEE4 0640a0e1

@ ======================================================================
@ sub_0202DEE8  [arm]  addr=0x0202DEE8 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202DF10
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202DEE8:
    .arm
    mov      r7, r0                   @ 0202DEE8 0070a0e1
    mov      r5, r4                   @ 0202DEEC 0450a0e1
    cmp      r1, #0                   @ 0202DEF0 000051e3
    ble      sub_0202DF10             @ 0202DEF4 050000da

@ ======================================================================
@ sub_0202DEF8  [arm]  addr=0x0202DEF8 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202DEF8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202DEF8:
    .arm
    orr      lr, r8, ip, lsr #16      @ 0202DEF8 2ce888e1
    add      r5, r5, #1               @ 0202DEFC 015085e2
    cmp      r5, r1                   @ 0202DF00 010055e1
    add      r8, r8, #1               @ 0202DF04 018088e2
    strh     lr, [r7], #2             @ 0202DF08 b2e0c7e0
    blt      sub_0202DEF8             @ 0202DF0C f9ffffba

@ ======================================================================
@ sub_0202DF10  [arm]  addr=0x0202DF10 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202DEE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202DF10:
    .arm
    add      r6, r6, #1               @ 0202DF10 016086e2
    cmp      r6, r2                   @ 0202DF14 020056e1
    add      r0, r0, r3, lsl #1       @ 0202DF18 830080e0
    blt      sub_0202DEE8             @ 0202DF1C f1ffffba
    pop      {r4, r5, r6, r7, r8, pc} @ 0202DF20 f081bde8

@ ======================================================================
@ sub_0202DF24  [arm]  addr=0x0202DF24 size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202DF24:
    .arm
    push     {r3, r4, r5, lr}         @ 0202DF24 38402de9
    lsr      r3, r0, #3               @ 0202DF28 a031a0e1
    lsr      r5, r1, #3               @ 0202DF2C a151a0e1
    mov      r2, #0                   @ 0202DF30 0020a0e3
    mla      lr, r3, r5, r2           @ 0202DF34 93252ee0
    and      r4, r0, #2               @ 0202DF38 024000e2
    and      r2, r0, #1               @ 0202DF3C 012000e2
    add      r2, r2, r4, lsr #1       @ 0202DF40 a42082e0
    and      r0, r0, #4               @ 0202DF44 040000e2
    lsl      ip, r2, #1               @ 0202DF48 82c0a0e1
    add      ip, ip, r0, lsr #2       @ 0202DF4C 20c18ce0
    mla      ip, r5, ip, lr           @ 0202DF50 95ec2ce0
    and      r4, r1, #2               @ 0202DF54 024001e2
    and      lr, r1, #1               @ 0202DF58 01e001e2
    add      r4, lr, r4, lsr #1       @ 0202DF5C a4408ee0
    and      lr, r1, #4               @ 0202DF60 04e001e2
    lsl      r1, r4, #1               @ 0202DF64 8410a0e1
    add      r1, r1, lr, lsr #2       @ 0202DF68 2e1181e0
    mla      ip, r3, r1, ip           @ 0202DF6C 93c12ce0
    add      r1, r2, r0, lsr #2       @ 0202DF70 201182e0
    add      r0, r4, lr, lsr #2       @ 0202DF74 2e0184e0
    mla      r0, r1, r0, ip           @ 0202DF78 91c020e0
    pop      {r3, r4, r5, pc}         @ 0202DF7C 3880bde8

@ ======================================================================
@ sub_0202DF80  [arm]  addr=0x0202DF80 size=0x4E  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202DF80:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202DF80 f84f2de9
    sub      sp, sp, #0x38            @ 0202DF84 38d04de2
    mov      r7, r0                   @ 0202DF88 0070a0e1
    mov      r0, r1                   @ 0202DF8C 0100a0e1
    cmp      r0, #8                   @ 0202DF90 080050e3
    ldr      r0, [sp, #0x60]          @ 0202DF94 60009de5
    str      r1, [sp, #0x10]          @ 0202DF98 10108de5
    str      r0, [sp, #0x60]          @ 0202DF9C 60008de5
    str      r2, [sp, #0x14]          @ 0202DFA0 14208de5
    ldrlt    r0, [sp, #0x10]          @ 0202DFA4 10009db5
    .thumb
    adds     r0, #0x34                @ 0202DFA8 3430
    b        loc_0202DAC8             @ 0202DFAA 8de5
    .word    0xE59D6064          @ 0202DFAC
    .word    0xE59D5068          @ 0202DFB0
    .word    0xE59D406C          @ 0202DFB4
    .word    0xA3A02003          @ 0202DFB8
    .word    0xB16F0F10          @ 0202DFBC
    .word    0xB260201F          @ 0202DFC0
    .word    0xE59D0014          @ 0202DFC4
    .word    0xE3500008          @ 0202DFC8
    .hword   0x0014              @ 0202DFCC

@ ======================================================================
@ sub_0202DFCE  [thumb]  addr=0x0202DFCE size=0x2AA  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202DFCE:
    .thumb
    push     {r0, r2, r3, r4, r7, lr} @ 0202DFCE 9db5
    asrs     r3, r0, #0x20            @ 0202DFD0 0310
    adr      r3, #0x280               @ 0202DFD2 a0a3
    lsrs     r0, r2, #0x1c            @ 0202DFD4 100f
    cbz      r7, #0x202dff4           @ 0202DFD6 6fb1
    asrs     r7, r3, #0x20            @ 0202DFD8 1f10
    sxtb     r0, r4                   @ 0202DFDA 60b2
    lsls     r0, r1, #0xa             @ 0202DFDC 8802
    b        loc_0202DB20             @ 0202DFDE 9fe5
    .word    0xE3E03000          @ 0202DFE0
    .word    0xE0801181          @ 0202DFE4
    .word    0xE0810082          @ 0202DFE8
    .word    0xE7D1B082          @ 0202DFEC
    .word    0xE5D01001          @ 0202DFF0
    .word    0xE59D2014          @ 0202DFF4
    .word    0xE3560000          @ 0202DFF8
    .word    0xE58D1030          @ 0202DFFC
    .word    0xE59D1010          @ 0202E000
    .word    0xE0011B13          @ 0202E004
    .word    0xE58D102C          @ 0202E008
    .word    0xE59D1030          @ 0202E00C
    .word    0xE0021113          @ 0202E010
    .word    0xE58D1028          @ 0202E014
    .word    0x03A01001          @ 0202E018
    .word    0x058D1018          @ 0202E01C
    .word    0x13A01002          @ 0202E020
    .word    0x158D1018          @ 0202E024
    .word    0xE3A01000          @ 0202E028
    .word    0xE58D1024          @ 0202E02C
    .word    0xEBFFFC11          @ 0202E030
    .word    0xE59D1010          @ 0202E034
    .word    0xE59D2014          @ 0202E038
    .word    0xE1A09B51          @ 0202E03C
    .word    0xE59D1030          @ 0202E040
    .word    0xE1A01152          @ 0202E044
    .word    0xE58D1020          @ 0202E048
    .word    0xE59D1018          @ 0202E04C
    .word    0xE1A02B11          @ 0202E050
    .word    0xE59D1030          @ 0202E054
    .word    0xE1A08112          @ 0202E058
    .word    0xE3A01000          @ 0202E05C
    .word    0xE58D101C          @ 0202E060
    .word    0xEA000025          @ 0202E064
    .word    0xE59D201C          @ 0202E068
    .word    0xE59D1030          @ 0202E06C
    .word    0xE3A0A000          @ 0202E070
    .word    0xE1A02112          @ 0202E074
    .word    0xE59D1060          @ 0202E078
    .word    0xE0811182          @ 0202E07C
    .word    0xE3A02B01          @ 0202E080
    .word    0xE20130FF          @ 0202E084
    .word    0xE2622000          @ 0202E088
    .word    0xEA000016          @ 0202E08C
    .word    0xE1A0CB1A          @ 0202E090
    .word    0xE59D1034          @ 0202E094
    .word    0xE28AA001          @ 0202E098
    .word    0xE081118C          @ 0202E09C
    .word    0xE1A0EB81          @ 0202E0A0
    .word    0xE597C000          @ 0202E0A4
    .word    0xE59F11C0          @ 0202E0A8
    .word    0xE00C1001          @ 0202E0AC
    .word    0xE1811003          @ 0202E0B0
    .word    0xE181C3AE          @ 0202E0B4
    .word    0xE59F11B4          @ 0202E0B8
    .word    0xE00C1001          @ 0202E0BC
    .word    0xE1811000          @ 0202E0C0
    .word    0xE5871000          @ 0202E0C4
    .word    0xE1D710B4          @ 0202E0C8
    .word    0xE0011002          @ 0202E0CC
    .word    0xE1811005          @ 0202E0D0
    .word    0xE1C710B4          @ 0202E0D4
    .word    0xE5971000          @ 0202E0D8
    .word    0xE0855458          @ 0202E0DC
    .word    0xE3C11A02          @ 0202E0E0
    .word    0xE1811686          @ 0202E0E4
    .word    0xE4871008          @ 0202E0E8
    .word    0xE15A0009          @ 0202E0EC
    .word    0xBAFFFFE6          @ 0202E0F0
    .word    0xE59D101C          @ 0202E0F4
    .word    0xE2811001          @ 0202E0F8
    .word    0xE58D101C          @ 0202E0FC
    .word    0xE59D201C          @ 0202E100
    .word    0xE59D1020          @ 0202E104
    .word    0xE1520001          @ 0202E108
    .word    0xBAFFFFD5          @ 0202E10C
    .word    0xE59D0024          @ 0202E110
    .word    0xE0200199          @ 0202E114
    .word    0xE58D0024          @ 0202E118
    .word    0xE59D102C          @ 0202E11C
    .word    0xE59D0010          @ 0202E120
    .word    0xE1510000          @ 0202E124
    .word    0x2A000016          @ 0202E128
    .word    0xE59D0060          @ 0202E12C
    .word    0xE59D1010          @ 0202E130
    .word    0xE88D0041          @ 0202E134
    .word    0xE59D002C          @ 0202E138
    .word    0xE59D202C          @ 0202E13C
    .word    0xE0418000          @ 0202E140
    .word    0xE59D1034          @ 0202E144
    .word    0xE58D5008          @ 0202E148
    .word    0xE0813182          @ 0202E14C
    .word    0xE59D2028          @ 0202E150
    .word    0xE1A00007          @ 0202E154
    .word    0xE1A01008          @ 0202E158
    .word    0xE58D400C          @ 0202E15C
    .word    0xEBFFFF86          @ 0202E160
    .word    0xE59D1018          @ 0202E164
    .word    0xE0877180          @ 0202E168
    .word    0xE0020891          @ 0202E16C
    .word    0xE59D1028          @ 0202E170
    .word    0xE0020291          @ 0202E174
    .word    0xE59D1024          @ 0202E178
    .word    0xE0855432          @ 0202E17C
    .word    0xE0810000          @ 0202E180
    .word    0xE58D0024          @ 0202E184
    .word    0xE59D1028          @ 0202E188
    .word    0xE59D0014          @ 0202E18C
    .word    0xE1510000          @ 0202E190
    .word    0x2A000016          @ 0202E194
    .word    0xE59D1060          @ 0202E198
    .word    0xE59D0028          @ 0202E19C
    .word    0xE59D3034          @ 0202E1A0
    .word    0xE0810180          @ 0202E1A4
    .word    0xE88D0041          @ 0202E1A8
    .hword   0x5008              @ 0202E1AC
loc_0202E1AE:
    b        loc_0202DCCC             @ 0202E1AE 8de5
    .word    0xE59D1014          @ 0202E1B0
    .word    0xE59D0028          @ 0202E1B4
    .word    0xE58D400C          @ 0202E1B8
    .word    0xE0418000          @ 0202E1BC
    .word    0xE59D102C          @ 0202E1C0
    .word    0xE1A00007          @ 0202E1C4
    .word    0xE1A02008          @ 0202E1C8
    .word    0xEBFFFF6B          @ 0202E1CC
    .word    0xE59D2018          @ 0202E1D0
    .word    0xE59D102C          @ 0202E1D4
    .word    0xE0877180          @ 0202E1D8
    .word    0xE0010192          @ 0202E1DC
    .word    0xE0010198          @ 0202E1E0
    .word    0xE0855431          @ 0202E1E4
    .word    0xE59D1024          @ 0202E1E8
    .word    0xE0810000          @ 0202E1EC
    .word    0xE58D0024          @ 0202E1F0
    .word    0xE59D102C          @ 0202E1F4
    .word    0xE59D0010          @ 0202E1F8
    .word    0xE1510000          @ 0202E1FC
    .word    0x359D1028          @ 0202E200
    .word    0x359D0014          @ 0202E204
    .word    0x31510000          @ 0202E208
    .word    0x2A000013          @ 0202E20C
    .word    0xE59D1060          @ 0202E210
    .word    0xE59D0028          @ 0202E214
    .word    0xE59D2010          @ 0202E218
    .word    0xE0810180          @ 0202E21C
    .word    0xE88D0041          @ 0202E220
    .word    0xE58D5008          @ 0202E224
    .word    0xE59D102C          @ 0202E228
    .word    0xE59D3014          @ 0202E22C
    .word    0xE0421001          @ 0202E230
    .word    0xE59D2028          @ 0202E234
    .word    0xE59D502C          @ 0202E238
    .word    0xE0432002          @ 0202E23C
    .word    0xE59D3034          @ 0202E240
    .word    0xE1A00007          @ 0202E244
    .word    0xE0833185          @ 0202E248
    .word    0xE58D400C          @ 0202E24C
    .word    0xEBFFFF4A          @ 0202E250
    .word    0xE59D1024          @ 0202E254
    .word    0xE0810000          @ 0202E258
    .word    0xE58D0024          @ 0202E25C
    .word    0xE59D0024          @ 0202E260
    .word    0xE28DD038          @ 0202E264
    .word    0xE8BD8FF8          @ 0202E268
    .word    0x0211C0A0          @ 0202E26C
    .word    0xFE00FF00          @ 0202E270
    .word    0x3FFF3FFF          @ 0202E274

@ ======================================================================
@ sub_0202E278  [arm]  addr=0x0202E278 size=0xB4  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0202DC40
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202E278:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202E278 f84f2de9
    sub      sp, sp, #0x10            @ 0202E27C 10d04de2
    mov      fp, r0                   @ 0202E280 00b0a0e1
    ldr      r4, [fp, #8]             @ 0202E284 08409be5
    ldr      r5, [fp, #4]             @ 0202E288 04509be5
    ldr      r6, [sp, #0x38]          @ 0202E28C 38609de5
    add      r0, sp, #0xc             @ 0202E290 0c008de2
    str      r6, [sp, #0xc]           @ 0202E294 0c608de5
    ldr      r6, [r5, #4]             @ 0202E298 046095e5
    mov      sl, r1                   @ 0202E29C 01a0a0e1
    mov      sb, r2                   @ 0202E2A0 0290a0e1
    str      r3, [sp, #8]             @ 0202E2A4 08308de5
    ldrsb    r8, [sp, #0x41]          @ 0202E2A8 d184dde1
    blx      r6                       @ 0202E2AC 36ff2fe1
    cmp      r0, #0                   @ 0202E2B0 000050e3
    beq      loc_0202E300             @ 0202E2B4 1100000a
    ldrsb    r7, [sp, #0x40]          @ 0202E2B8 d074dde1
loc_0202E2BC:
    cmp      r0, #0xa                 @ 0202E2BC 0a0050e3
    beq      loc_0202E300             @ 0202E2C0 0e00000a
    ldr      r1, [sp, #8]             @ 0202E2C4 08109de5
    mov      r2, sl                   @ 0202E2C8 0a20a0e1
    str      r1, [sp]                 @ 0202E2CC 00108de5
    str      r0, [sp, #4]             @ 0202E2D0 04008de5
    ldr      r0, [fp]                 @ 0202E2D4 00009be5
    mov      r1, r5                   @ 0202E2D8 0510a0e1
    mov      r3, sb                   @ 0202E2DC 0930a0e1
    bl       sub_0202DC40             @ 0202E2E0 56feffeb
    add      r0, r4, r0               @ 0202E2E4 000084e0
    mla      sl, r0, r7, sl           @ 0202E2E8 90a72ae0
    mla      sb, r0, r8, sb           @ 0202E2EC 909829e0
    add      r0, sp, #0xc             @ 0202E2F0 0c008de2
    blx      r6                       @ 0202E2F4 36ff2fe1
    cmp      r0, #0                   @ 0202E2F8 000050e3
    bne      loc_0202E2BC             @ 0202E2FC eeffff1a
loc_0202E300:
    ldr      r1, [sp, #0x3c]          @ 0202E300 3c109de5
    cmp      r1, #0                   @ 0202E304 000051e3
    addeq    sp, sp, #0x10            @ 0202E308 10d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202E30C f88fbd08
    cmp      r0, #0xa                 @ 0202E310 0a0050e3
    ldreq    r1, [sp, #0xc]           @ 0202E314 0c109d05
    ldr      r0, [sp, #0x3c]          @ 0202E318 3c009de5
    movne    r1, #0                   @ 0202E31C 0010a013
    str      r1, [r0]                 @ 0202E320 001080e5
    add      sp, sp, #0x10            @ 0202E324 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202E328 f88fbde8

@ ======================================================================
@ sub_0202E32C  [arm]  addr=0x0202E32C size=0x168  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0202CDD0, sub_0202E278
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202E32C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202E32C f04f2de9
    sub      sp, sp, #0x34            @ 0202E330 34d04de2
    mov      sl, r0                   @ 0202E334 00a0a0e1
    ldr      r0, [sl, #4]             @ 0202E338 04009ae5
    ldr      r4, [sp, #0x60]          @ 0202E33C 60409de5
    ldr      r0, [r0]                 @ 0202E340 000090e5
    ldrsb    r8, [sp, #0x65]          @ 0202E344 d586dde1
    ldrsb    r0, [r0, #1]             @ 0202E348 d100d0e1
    ldr      r5, [sl, #0xc]           @ 0202E34C 0c509ae5
    ldrsb    sb, [sp, #0x64]          @ 0202E350 d496dde1
    add      r5, r5, r0               @ 0202E354 005085e0
    rsb      r0, r8, #0               @ 0202E358 000068e2
    mul      r0, r5, r0               @ 0202E35C 950000e0
    str      r0, [sp, #0x20]          @ 0202E360 20008de5
    mul      r0, r5, sb               @ 0202E364 950900e0
    str      r0, [sp, #0x1c]          @ 0202E368 1c008de5
    ldr      r0, [sp, #0x58]          @ 0202E36C 58009de5
    str      r1, [sp, #0xc]           @ 0202E370 0c108de5
    str      r2, [sp, #0x10]          @ 0202E374 10208de5
    mov      fp, r3                   @ 0202E378 03b0a0e1
    str      r4, [sp, #0x30]          @ 0202E37C 30408de5
    cmp      r4, #0                   @ 0202E380 000054e3
    str      r0, [sp, #0x58]          @ 0202E384 58008de5
    addeq    sp, sp, #0x34            @ 0202E388 34d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202E38C f08fbd08
    ldr      r2, [sp, #0x5c]          @ 0202E390 5c209de5
    mov      r6, #0                   @ 0202E394 0060a0e3
    and      r0, r2, #0x800           @ 0202E398 020b02e2
    add      r1, fp, #1               @ 0202E39C 01108be2
    str      r0, [sp, #0x18]          @ 0202E3A0 18008de5
    add      r0, r1, r1, lsr #31      @ 0202E3A4 a10f81e0
    str      r0, [sp, #0x2c]          @ 0202E3A8 2c008de5
    and      r0, r2, #0x400           @ 0202E3AC 010b02e2
    str      r0, [sp, #0x14]          @ 0202E3B0 14008de5
    ldrb     r0, [sp, #0x64]          @ 0202E3B4 6400dde5
    mov      r7, r6                   @ 0202E3B8 0670a0e1
    str      r0, [sp, #0x24]          @ 0202E3BC 24008de5
    ldrb     r0, [sp, #0x65]          @ 0202E3C0 6500dde5
    str      r0, [sp, #0x28]          @ 0202E3C4 28008de5
loc_0202E3C8:
    ldr      r0, [sp, #0x18]          @ 0202E3C8 18009de5
    cmp      r0, #0                   @ 0202E3CC 000050e3
    ldr      r0, [sp, #0xc]           @ 0202E3D0 0c009de5
    add      r4, r0, r6               @ 0202E3D4 064080e0
    ldr      r0, [sp, #0x10]          @ 0202E3D8 10009de5
    add      r5, r0, r7               @ 0202E3DC 075080e0
    beq      loc_0202E404             @ 0202E3E0 0700000a
    ldr      r2, [sp, #0x30]          @ 0202E3E4 30209de5
    mov      r3, #0                   @ 0202E3E8 0030a0e3
    ldmib    sl, {r0, r1}             @ 0202E3EC 03009ae9
    bl       sub_0202CDD0             @ 0202E3F0 76faffeb
    sub      r0, fp, r0               @ 0202E3F4 00004be0
    mla      r4, r0, sb, r4           @ 0202E3F8 904924e0
    mla      r5, r0, r8, r5           @ 0202E3FC 905825e0
    b        loc_0202E43C             @ 0202E400 0d0000ea
loc_0202E404:
    ldr      r0, [sp, #0x14]          @ 0202E404 14009de5
    cmp      r0, #0                   @ 0202E408 000050e3
    beq      loc_0202E43C             @ 0202E40C 0a00000a
    ldr      r2, [sp, #0x30]          @ 0202E410 30209de5
    mov      r3, #0                   @ 0202E414 0030a0e3
    ldmib    sl, {r0, r1}             @ 0202E418 03009ae9
    bl       sub_0202CDD0             @ 0202E41C 6bfaffeb
    add      r0, r0, #1               @ 0202E420 010080e2
    add      r0, r0, r0, lsr #31      @ 0202E424 a00f80e0
    asr      r1, r0, #1               @ 0202E428 c010a0e1
    ldr      r0, [sp, #0x2c]          @ 0202E42C 2c009de5
    rsb      r0, r1, r0, asr #1       @ 0202E430 c00061e0
    mla      r4, r0, sb, r4           @ 0202E434 904924e0
    mla      r5, r0, r8, r5           @ 0202E438 905825e0
loc_0202E43C:
    ldr      r3, [sp, #0x30]          @ 0202E43C 30309de5
    mov      r1, r4                   @ 0202E440 0410a0e1
    str      r3, [sp]                 @ 0202E444 00308de5
    add      r3, sp, #0x30            @ 0202E448 30308de2
    str      r3, [sp, #4]             @ 0202E44C 04308de5
    ldr      r3, [sp, #0x24]          @ 0202E450 24309de5
    mov      r2, r5                   @ 0202E454 0520a0e1
    strb     r3, [sp, #8]             @ 0202E458 0830cde5
    ldr      r3, [sp, #0x28]          @ 0202E45C 28309de5
    mov      r0, sl                   @ 0202E460 0a00a0e1
    strb     r3, [sp, #9]             @ 0202E464 0930cde5
    ldr      r3, [sp, #0x58]          @ 0202E468 58309de5
    bl       sub_0202E278             @ 0202E46C 81ffffeb
    ldr      r0, [sp, #0x20]          @ 0202E470 20009de5
    add      r6, r6, r0               @ 0202E474 006086e0
    ldr      r0, [sp, #0x1c]          @ 0202E478 1c009de5
    add      r7, r7, r0               @ 0202E47C 007087e0
    ldr      r0, [sp, #0x30]          @ 0202E480 30009de5
    cmp      r0, #0                   @ 0202E484 000050e3
    bne      loc_0202E3C8             @ 0202E488 ceffff1a
    add      sp, sp, #0x34            @ 0202E48C 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202E490 f08fbde8

@ ======================================================================
@ sub_0202E494  [arm]  addr=0x0202E494 size=0x124  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0202CEF0, sub_0202E32C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202E494:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0202E494 f0412de9
    sub      sp, sp, #0x28            @ 0202E498 28d04de2
    ldr      r4, [sp, #0x44]          @ 0202E49C 44409de5
    mov      r8, r0                   @ 0202E4A0 0080a0e1
    str      r4, [sp]                 @ 0202E4A4 00408de5
    add      r0, sp, #0x18            @ 0202E4A8 18008de2
    mov      r7, r1                   @ 0202E4AC 0170a0e1
    mov      r6, r2                   @ 0202E4B0 0260a0e1
    mov      r5, r3                   @ 0202E4B4 0350a0e1
    ldmib    r8, {r1, r2, r3}         @ 0202E4B8 0e0098e9
    ldr      r4, [sp, #0x40]          @ 0202E4BC 40409de5
    bl       sub_0202CEF0             @ 0202E4C0 8afaffeb
    ldr      r2, [sp, #0x18]          @ 0202E4C4 18209de5
    ldr      r0, [sp, #0x1c]          @ 0202E4C8 1c009de5
    str      r2, [sp, #0x10]          @ 0202E4CC 10208de5
    str      r0, [sp, #0x14]          @ 0202E4D0 14008de5
    str      r2, [sp, #0x20]          @ 0202E4D4 20208de5
    str      r0, [sp, #0x24]          @ 0202E4D8 24008de5
    tst      r4, #0x10                @ 0202E4DC 100014e3
    beq      loc_0202E508             @ 0202E4E0 0800000a
    add      r0, r2, #1               @ 0202E4E4 010082e2
    rsb      r0, r0, #0               @ 0202E4E8 000060e2
    add      r0, r0, r0, lsr #31      @ 0202E4EC a00f80e0
    ldrsb    r1, [sp, #0x48]          @ 0202E4F0 d814dde1
    asr      r2, r0, #1               @ 0202E4F4 c020a0e1
    ldrsb    r0, [sp, #0x49]          @ 0202E4F8 d904dde1
    mla      r7, r2, r1, r7           @ 0202E4FC 927127e0
    mla      r6, r2, r0, r6           @ 0202E500 926026e0
    b        loc_0202E524             @ 0202E504 060000ea
loc_0202E508:
    tst      r4, #0x20                @ 0202E508 200014e3
    beq      loc_0202E524             @ 0202E50C 0400000a
    ldrsb    r1, [sp, #0x48]          @ 0202E510 d814dde1
    ldrsb    r0, [sp, #0x49]          @ 0202E514 d904dde1
    rsb      r2, r2, #0               @ 0202E518 002062e2
    mla      r7, r2, r1, r7           @ 0202E51C 927127e0
    mla      r6, r2, r0, r6           @ 0202E520 926026e0
loc_0202E524:
    tst      r4, #2                   @ 0202E524 020014e3
    beq      loc_0202E558             @ 0202E528 0a00000a
    ldr      r0, [sp, #0x24]          @ 0202E52C 24009de5
    ldrsb    r2, [sp, #0x49]          @ 0202E530 d924dde1
    add      r0, r0, #1               @ 0202E534 010080e2
    rsb      r0, r0, #0               @ 0202E538 000060e2
    add      r0, r0, r0, lsr #31      @ 0202E53C a00f80e0
    ldrsb    r1, [sp, #0x48]          @ 0202E540 d814dde1
    asr      r3, r0, #1               @ 0202E544 c030a0e1
    rsb      r0, r2, #0               @ 0202E548 000062e2
    mla      r7, r3, r0, r7           @ 0202E54C 937027e0
    mla      r6, r3, r1, r6           @ 0202E550 936126e0
    b        loc_0202E57C             @ 0202E554 080000ea
loc_0202E558:
    tst      r4, #4                   @ 0202E558 040014e3
    beq      loc_0202E57C             @ 0202E55C 0600000a
    ldrsb    r1, [sp, #0x49]          @ 0202E560 d914dde1
    ldr      r2, [sp, #0x24]          @ 0202E564 24209de5
    ldrsb    r0, [sp, #0x48]          @ 0202E568 d804dde1
    rsb      r2, r2, #0               @ 0202E56C 002062e2
    rsb      r1, r1, #0               @ 0202E570 001061e2
    mla      r7, r2, r1, r7           @ 0202E574 927127e0
    mla      r6, r2, r0, r6           @ 0202E578 926026e0
loc_0202E57C:
    str      r5, [sp]                 @ 0202E57C 00508de5
    ldr      r1, [sp, #0x44]          @ 0202E580 44109de5
    str      r4, [sp, #4]             @ 0202E584 04408de5
    ldrb     r0, [sp, #0x48]          @ 0202E588 4800dde5
    str      r1, [sp, #8]             @ 0202E58C 08108de5
    ldrb     r4, [sp, #0x49]          @ 0202E590 4940dde5
    strb     r0, [sp, #0xc]           @ 0202E594 0c00cde5
    ldr      r3, [sp, #0x20]          @ 0202E598 20309de5
    mov      r0, r8                   @ 0202E59C 0800a0e1
    mov      r1, r7                   @ 0202E5A0 0710a0e1
    mov      r2, r6                   @ 0202E5A4 0620a0e1
    strb     r4, [sp, #0xd]           @ 0202E5A8 0d40cde5
    bl       sub_0202E32C             @ 0202E5AC 5effffeb
    add      sp, sp, #0x28            @ 0202E5B0 28d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0202E5B4 f081bde8

@ ======================================================================
@ sub_0202E5B8  [arm]  addr=0x0202E5B8 size=0xE0  category=unknown
@   - Uses multiply instructions
@   - Calls: memcpy_0202CE7C, sub_0202E32C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202E5B8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0202E5B8 f8402de9
    sub      sp, sp, #0x10            @ 0202E5BC 10d04de2
    ldr      ip, [sp, #0x30]          @ 0202E5C0 30c09de5
    mov      r7, r0                   @ 0202E5C4 0070a0e1
    mov      r6, r1                   @ 0202E5C8 0160a0e1
    mov      r5, r2                   @ 0202E5CC 0250a0e1
    mov      r4, r3                   @ 0202E5D0 0340a0e1
    tst      ip, #0x100               @ 0202E5D4 010c1ce3
    beq      loc_0202E60C             @ 0202E5D8 0b00000a
    ldr      r0, [r7, #4]             @ 0202E5DC 040097e5
    ldr      r1, [r7, #0xc]           @ 0202E5E0 0c1097e5
    ldr      r2, [sp, #0x34]          @ 0202E5E4 34209de5
    bl       memcpy_0202CE7C          @ 0202E5E8 23faffeb
    ldrsb    r2, [sp, #0x39]          @ 0202E5EC d923dde1
    ldr      r3, [sp, #0x28]          @ 0202E5F0 28309de5
    ldrsb    r1, [sp, #0x38]          @ 0202E5F4 d813dde1
    sub      r3, r3, r0               @ 0202E5F8 003043e0
    rsb      r0, r2, #0               @ 0202E5FC 000062e2
    mla      r6, r3, r0, r6           @ 0202E600 936026e0
    mla      r5, r3, r1, r5           @ 0202E604 935125e0
    b        loc_0202E654             @ 0202E608 110000ea
loc_0202E60C:
    tst      ip, #0x80                @ 0202E60C 80001ce3
    beq      loc_0202E654             @ 0202E610 0f00000a
    ldr      r0, [r7, #4]             @ 0202E614 040097e5
    ldr      r1, [r7, #0xc]           @ 0202E618 0c1097e5
    ldr      r2, [sp, #0x34]          @ 0202E61C 34209de5
    bl       memcpy_0202CE7C          @ 0202E620 15faffeb
    ldr      r1, [sp, #0x28]          @ 0202E624 28109de5
    add      r0, r0, #1               @ 0202E628 010080e2
    ldrsb    r3, [sp, #0x39]          @ 0202E62C d933dde1
    add      ip, r1, #1               @ 0202E630 01c081e2
    add      r1, r0, r0, lsr #31      @ 0202E634 a01f80e0
    ldrsb    r2, [sp, #0x38]          @ 0202E638 d823dde1
    add      r0, ip, ip, lsr #31      @ 0202E63C ac0f8ce0
    asr      r1, r1, #1               @ 0202E640 c110a0e1
    rsb      r1, r1, r0, asr #1       @ 0202E644 c01061e0
    rsb      r0, r3, #0               @ 0202E648 000063e2
    mla      r6, r1, r0, r6           @ 0202E64C 916026e0
    mla      r5, r1, r2, r5           @ 0202E650 915225e0
loc_0202E654:
    ldr      r1, [sp, #0x2c]          @ 0202E654 2c109de5
    ldr      r0, [sp, #0x30]          @ 0202E658 30009de5
    str      r1, [sp]                 @ 0202E65C 00108de5
    ldr      r1, [sp, #0x34]          @ 0202E660 34109de5
    str      r0, [sp, #4]             @ 0202E664 04008de5
    ldrb     r0, [sp, #0x38]          @ 0202E668 3800dde5
    str      r1, [sp, #8]             @ 0202E66C 08108de5
    ldrb     ip, [sp, #0x39]          @ 0202E670 39c0dde5
    strb     r0, [sp, #0xc]           @ 0202E674 0c00cde5
    mov      r0, r7                   @ 0202E678 0700a0e1
    mov      r1, r6                   @ 0202E67C 0610a0e1
    mov      r2, r5                   @ 0202E680 0520a0e1
    mov      r3, r4                   @ 0202E684 0430a0e1
    strb     ip, [sp, #0xd]           @ 0202E688 0dc0cde5
    bl       sub_0202E32C             @ 0202E68C 26ffffeb
    add      sp, sp, #0x10            @ 0202E690 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0202E694 f880bde8

@ ======================================================================
@ cache_mpu_0202E698  [arm]  addr=0x0202E698 size=0x1CC  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020076A4, sub_0202E864, sub_02028E50
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_0202E698:
    .arm
    push     {r4, r5, r6, lr}         @ 0202E698 70402de9
    movs     r6, r0                   @ 0202E69C 0060b0e1
    mov      r5, r1                   @ 0202E6A0 0150a0e1
    mov      r4, #0                   @ 0202E6A4 0040a0e3
    beq      loc_0202E710             @ 0202E6A8 1800000a
    cmp      r6, #0                   @ 0202E6AC 000056e3
    beq      loc_0202E6C8             @ 0202E6B0 0400000a
    ldr      r1, [r6]                 @ 0202E6B4 001096e5
    ldr      r0, [pc, #0x194]         @ 0202E6B8 94019fe5
    cmp      r1, r0                   @ 0202E6BC 000051e1
    moveq    r0, #1                   @ 0202E6C0 0100a003
    beq      loc_0202E6CC             @ 0202E6C4 0000000a
loc_0202E6C8:
    mov      r0, #0                   @ 0202E6C8 0000a0e3
loc_0202E6CC:
    cmp      r0, #0                   @ 0202E6CC 000050e3
    movne    r0, #1                   @ 0202E6D0 0100a013
    moveq    r0, #0                   @ 0202E6D4 0000a003
    cmp      r0, #0                   @ 0202E6D8 000050e3
    beq      loc_0202E714             @ 0202E6DC 0c00000a
    cmp      r6, #0                   @ 0202E6E0 000056e3
    beq      loc_0202E6FC             @ 0202E6E4 0400000a
    ldrh     r1, [r6, #6]             @ 0202E6E8 b610d6e1
    ldr      r0, [pc, #0x164]         @ 0202E6EC 64019fe5
    cmp      r1, r0                   @ 0202E6F0 000051e1
    movhs    r0, #1                   @ 0202E6F4 0100a023
    bhs      loc_0202E700             @ 0202E6F8 0000002a
loc_0202E6FC:
    mov      r0, #0                   @ 0202E6FC 0000a0e3
loc_0202E700:
    cmp      r0, #0                   @ 0202E700 000050e3
    movne    r0, #1                   @ 0202E704 0100a013
    moveq    r0, #0                   @ 0202E708 0000a003
    b        loc_0202E714             @ 0202E70C 000000ea
loc_0202E710:
    mov      r0, r4                   @ 0202E710 0400a0e1
loc_0202E714:
    cmp      r0, #0                   @ 0202E714 000050e3
    bne      loc_0202E808             @ 0202E718 3a00001a
    cmp      r6, #0                   @ 0202E71C 000056e3
    beq      loc_0202E784             @ 0202E720 1700000a
    beq      loc_0202E73C             @ 0202E724 0400000a
    ldr      r1, [r6]                 @ 0202E728 001096e5
    ldr      r0, [pc, #0x120]         @ 0202E72C 20019fe5
    cmp      r1, r0                   @ 0202E730 000051e1
    moveq    r0, #1                   @ 0202E734 0100a003
    beq      loc_0202E740             @ 0202E738 0000000a
loc_0202E73C:
    mov      r0, #0                   @ 0202E73C 0000a0e3
loc_0202E740:
    cmp      r0, #0                   @ 0202E740 000050e3
    movne    r0, #1                   @ 0202E744 0100a013
    moveq    r0, #0                   @ 0202E748 0000a003
    cmp      r0, #0                   @ 0202E74C 000050e3
    beq      loc_0202E788             @ 0202E750 0c00000a
    cmp      r6, #0                   @ 0202E754 000056e3
    beq      loc_0202E770             @ 0202E758 0400000a
    ldrh     r1, [r6, #6]             @ 0202E75C b610d6e1
    ldr      r0, [pc, #0xf4]          @ 0202E760 f4009fe5
    cmp      r1, r0                   @ 0202E764 000051e1
    movhs    r0, #1                   @ 0202E768 0100a023
    bhs      loc_0202E774             @ 0202E76C 0000002a
loc_0202E770:
    mov      r0, #0                   @ 0202E770 0000a0e3
loc_0202E774:
    cmp      r0, #0                   @ 0202E774 000050e3
    movne    r0, #1                   @ 0202E778 0100a013
    moveq    r0, #0                   @ 0202E77C 0000a003
    b        loc_0202E788             @ 0202E780 000000ea
loc_0202E784:
    mov      r0, #0                   @ 0202E784 0000a0e3
loc_0202E788:
    cmp      r0, #0                   @ 0202E788 000050e3
    bne      loc_0202E808             @ 0202E78C 1d00001a
    cmp      r6, #0                   @ 0202E790 000056e3
    beq      loc_0202E7F4             @ 0202E794 1600000a
    beq      loc_0202E7B0             @ 0202E798 0400000a
    ldr      r1, [r6]                 @ 0202E79C 001096e5
    ldr      r0, [pc, #0xac]          @ 0202E7A0 ac009fe5
    cmp      r1, r0                   @ 0202E7A4 000051e1
    moveq    r0, #1                   @ 0202E7A8 0100a003
    beq      loc_0202E7B4             @ 0202E7AC 0000000a
loc_0202E7B0:
    mov      r0, #0                   @ 0202E7B0 0000a0e3
loc_0202E7B4:
    cmp      r0, #0                   @ 0202E7B4 000050e3
    movne    r0, #1                   @ 0202E7B8 0100a013
    moveq    r0, #0                   @ 0202E7BC 0000a003
    cmp      r0, #0                   @ 0202E7C0 000050e3
    beq      loc_0202E7F8             @ 0202E7C4 0b00000a
    cmp      r6, #0                   @ 0202E7C8 000056e3
    beq      loc_0202E7E0             @ 0202E7CC 0300000a
    ldrh     r0, [r6, #6]             @ 0202E7D0 b600d6e1
    cmp      r0, #0x100               @ 0202E7D4 010c50e3
    movhs    r0, #1                   @ 0202E7D8 0100a023
    bhs      loc_0202E7E4             @ 0202E7DC 0000002a
loc_0202E7E0:
    mov      r0, #0                   @ 0202E7E0 0000a0e3
loc_0202E7E4:
    cmp      r0, #0                   @ 0202E7E4 000050e3
    movne    r0, #1                   @ 0202E7E8 0100a013
    moveq    r0, #0                   @ 0202E7EC 0000a003
    b        loc_0202E7F8             @ 0202E7F0 000000ea
loc_0202E7F4:
    mov      r0, #0                   @ 0202E7F4 0000a0e3
loc_0202E7F8:
    cmp      r0, #0                   @ 0202E7F8 000050e3
    bne      loc_0202E804             @ 0202E7FC 0000001a
    bl       cache_mpu_020076A4       @ 0202E800 a763ffeb
loc_0202E804:
    mov      r4, #1                   @ 0202E804 0140a0e3
loc_0202E808:
    mov      r0, r6                   @ 0202E808 0600a0e1
    bl       sub_0202E864             @ 0202E80C 140000eb
    ldr      r1, [pc, #0x48]          @ 0202E810 48109fe5
    mov      r0, r6                   @ 0202E814 0600a0e1
    bl       sub_02028E50             @ 0202E818 8ce9ffeb
    cmp      r0, #0                   @ 0202E81C 000050e3
    moveq    r0, #0                   @ 0202E820 0000a003
    streq    r0, [r5]                 @ 0202E824 00008505
    popeq    {r4, r5, r6, pc}         @ 0202E828 7080bd08
    add      r0, r0, #8               @ 0202E82C 080080e2
    str      r0, [r5]                 @ 0202E830 000085e5
    cmp      r4, #0                   @ 0202E834 000054e3
    beq      loc_0202E84C             @ 0202E838 0300000a
    ldr      r0, [r5]                 @ 0202E83C 000095e5
    mov      r1, #0                   @ 0202E840 0010a0e3
    ldr      r0, [r0, #8]             @ 0202E844 080090e5
    strb     r1, [r0, #7]             @ 0202E848 0710c0e5
loc_0202E84C:
    mov      r0, #1                   @ 0202E84C 0100a0e3
    pop      {r4, r5, r6, pc}         @ 0202E850 7080bde8
    .word    0x4E465452          @ 0202E854
    .word    0x00000102          @ 0202E858
    .word    0x00000101          @ 0202E85C
    .word    0x46494E46          @ 0202E860

@ ======================================================================
@ sub_0202E864  [arm]  addr=0x0202E864 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202E864:
    .arm
    push     {r4, r5, r6, lr}         @ 0202E864 70402de9
    ldrh     r1, [r0, #0xc]           @ 0202E868 bc10d0e1
    ldrh     r3, [r0, #0xe]           @ 0202E86C be30d0e1
    mov      r2, #0                   @ 0202E870 0020a0e3
    add      r1, r0, r1               @ 0202E874 011080e0
    cmp      r3, #0                   @ 0202E878 000053e3
    pople    {r4, r5, r6, pc}         @ 0202E87C 7080bdd8
    ldr      r3, [pc, #0xa8]          @ 0202E880 a8309fe5
    ldr      ip, [pc, #0xa8]          @ 0202E884 a8c09fe5
    ldr      r4, [pc, #0xa8]          @ 0202E888 a8409fe5
    ldr      lr, [pc, #0xa8]          @ 0202E88C a8e09fe5

@ ======================================================================
@ sub_0202E890  [arm]  addr=0x0202E890 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202E890
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202E890:
    .arm
    ldr      r5, [r1]                 @ 0202E890 005091e5
    cmp      r5, r4                   @ 0202E894 040055e1
    bhi      loc_0202E8A8             @ 0202E898 0200008a
    bhs      loc_0202E904             @ 0202E89C 1800002a
    cmp      r5, lr                   @ 0202E8A0 0e0055e1
    b        loc_0202E914             @ 0202E8A4 1a0000ea
loc_0202E8A8:
    cmp      r5, ip                   @ 0202E8A8 0c0055e1
    bhi      loc_0202E8B8             @ 0202E8AC 0100008a
    beq      loc_0202E8F0             @ 0202E8B0 0e00000a
    b        loc_0202E914             @ 0202E8B4 160000ea
loc_0202E8B8:
    cmp      r5, r3                   @ 0202E8B8 030055e1
    bne      loc_0202E914             @ 0202E8BC 1400001a
    ldr      r5, [r1, #0x10]          @ 0202E8C0 105091e5
    add      r5, r5, r0               @ 0202E8C4 005085e0
    str      r5, [r1, #0x10]          @ 0202E8C8 105081e5
    ldr      r5, [r1, #0x14]          @ 0202E8CC 145091e5
    cmp      r5, #0                   @ 0202E8D0 000055e3
    addne    r5, r5, r0               @ 0202E8D4 00508510
    strne    r5, [r1, #0x14]          @ 0202E8D8 14508115
    ldr      r5, [r1, #0x18]          @ 0202E8DC 185091e5
    cmp      r5, #0                   @ 0202E8E0 000055e3
    addne    r5, r5, r0               @ 0202E8E4 00508510
    strne    r5, [r1, #0x18]          @ 0202E8E8 18508115
    b        loc_0202E914             @ 0202E8EC 080000ea
loc_0202E8F0:
    ldr      r5, [r1, #0xc]           @ 0202E8F0 0c5091e5
    cmp      r5, #0                   @ 0202E8F4 000055e3
    addne    r5, r5, r0               @ 0202E8F8 00508510
    strne    r5, [r1, #0xc]           @ 0202E8FC 0c508115
    b        loc_0202E914             @ 0202E900 030000ea
loc_0202E904:
    ldr      r5, [r1, #0x10]          @ 0202E904 105091e5
    cmp      r5, #0                   @ 0202E908 000055e3
    addne    r5, r5, r0               @ 0202E90C 00508510
    strne    r5, [r1, #0x10]          @ 0202E910 10508115
loc_0202E914:
    ldrh     r5, [r0, #0xe]           @ 0202E914 be50d0e1
    ldr      r6, [r1, #4]             @ 0202E918 046091e5
    add      r2, r2, #1               @ 0202E91C 012082e2
    cmp      r2, r5                   @ 0202E920 050052e1
    add      r1, r1, r6               @ 0202E924 061081e0
    blt      sub_0202E890             @ 0202E928 d8ffffba
    pop      {r4, r5, r6, pc}         @ 0202E92C 7080bde8
    .word    0x46494E46          @ 0202E930
    .word    0x43574448          @ 0202E934
    .word    0x434D4150          @ 0202E938
    .word    0x43474C50          @ 0202E93C

@ ======================================================================
@ sub_0202E940  [arm]  addr=0x0202E940 size=0xF0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202E940
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202E940:
    .arm
    push     {r4, r5, r6, lr}         @ 0202E940 70402de9
    ldrsb    r3, [r0, #4]             @ 0202E944 d430d0e1
    ldrb     r4, [r0, #5]             @ 0202E948 0540d0e5
    mov      r5, r1                   @ 0202E94C 0150a0e1
    cmp      r3, r5                   @ 0202E950 050053e1
    subge    r1, r3, r5               @ 0202E954 051043a0
    lsrge    r2, r4, r1               @ 0202E958 3421a0a1
    strbge   r1, [r0, #4]             @ 0202E95C 0410c0a5
    bge      loc_0202E990             @ 0202E960 0a0000aa
    ldr      r2, [r0]                 @ 0202E964 002090e5
    sub      r6, r5, r3               @ 0202E968 036045e0
    add      r1, r2, #1               @ 0202E96C 011082e2
    str      r1, [r0]                 @ 0202E970 001080e5
    ldrb     r3, [r2]                 @ 0202E974 0030d2e5
    mov      r1, r6                   @ 0202E978 0610a0e1
    mov      r2, #8                   @ 0202E97C 0820a0e3
    strb     r3, [r0, #5]             @ 0202E980 0530c0e5
    strb     r2, [r0, #4]             @ 0202E984 0420c0e5
    bl       sub_0202E940             @ 0202E988 ecffffeb
    orr      r2, r0, r4, lsl r6       @ 0202E98C 142680e1
loc_0202E990:
    rsb      r0, r5, #8               @ 0202E990 080065e2
    mov      r1, #0xff                @ 0202E994 ff10a0e3
    and      r0, r2, r1, asr r0       @ 0202E998 510002e0
    pop      {r4, r5, r6, pc}         @ 0202E99C 7080bde8
    .word    0xE5901000          @ 0202E9A0
    .word    0xE0D120B2          @ 0202E9A4
    .word    0xE5801000          @ 0202E9A8
    .word    0xE1A00002          @ 0202E9AC
    .word    0xE12FFF1E          @ 0202E9B0
    .word    0xE5902000          @ 0202E9B4
    .word    0xE5D23000          @ 0202E9B8
    .word    0xE3130080          @ 0202E9BC
    .word    0x02821001          @ 0202E9C0
    .word    0x05801000          @ 0202E9C4
    .word    0x0A000016          @ 0202E9C8
    .word    0xE20310E0          @ 0202E9CC
    .word    0xE35100C0          @ 0202E9D0
    .word    0xE5D21001          @ 0202E9D4
    .word    0x1A000007          @ 0202E9D8
    .word    0xE1A03D83          @ 0202E9DC
    .word    0xE201103F          @ 0202E9E0
    .word    0xE1811AA3          @ 0202E9E4
    .word    0xE2822002          @ 0202E9E8
    .word    0xE1A01801          @ 0202E9EC
    .word    0xE5802000          @ 0202E9F0
    .word    0xE1A03821          @ 0202E9F4
    .word    0xEA00000A          @ 0202E9F8
    .word    0xE5D2C002          @ 0202E9FC
    .word    0xE1A01D01          @ 0202EA00
    .word    0xE1A03D83          @ 0202EA04
    .word    0xE1A01A21          @ 0202EA08
    .word    0xE20CC03F          @ 0202EA0C
    .word    0xE18117A3          @ 0202EA10
    .word    0xE18C1001          @ 0202EA14
    .word    0xE2822003          @ 0202EA18
    .word    0xE1A01801          @ 0202EA1C
    .word    0xE5802000          @ 0202EA20
    .word    0xE1A03821          @ 0202EA24
    .word    0xE1A00003          @ 0202EA28
    .word    0xE12FFF1E          @ 0202EA2C

@ ======================================================================
@ sub_0202EA30  [arm]  addr=0x0202EA30 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202EA48, sub_0202EA50
@   - Called from 13 known site(s)
@ ======================================================================
sub_0202EA30:
    .arm
    ldr      r1, [r0]                 @ 0202EA30 001090e5
    ldrb     r3, [r1]                 @ 0202EA34 0030d1e5
    cmp      r3, #0x81                @ 0202EA38 810053e3
    blo      sub_0202EA48             @ 0202EA3C 0100003a
    cmp      r3, #0xa0                @ 0202EA40 a00053e3
    blo      sub_0202EA50             @ 0202EA44 0100003a

@ ======================================================================
@ sub_0202EA48  [arm]  addr=0x0202EA48 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202EA70
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202EA48:
    .arm
    cmp      r3, #0xe0                @ 0202EA48 e00053e3
    blo      sub_0202EA70             @ 0202EA4C 0700003a

@ ======================================================================
@ sub_0202EA50  [arm]  addr=0x0202EA50 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202EA50:
    .arm
    ldrb     r1, [r1, #1]             @ 0202EA50 0110d1e5
    ldr      r2, [r0]                 @ 0202EA54 002090e5
    orr      r1, r1, r3, lsl #8       @ 0202EA58 031481e1
    lsl      r1, r1, #0x10            @ 0202EA5C 0118a0e1
    add      r2, r2, #2               @ 0202EA60 022082e2
    str      r2, [r0]                 @ 0202EA64 002080e5
    lsr      r3, r1, #0x10            @ 0202EA68 2138a0e1
    b        loc_0202EA7C             @ 0202EA6C 020000ea

@ ======================================================================
@ sub_0202EA70  [arm]  addr=0x0202EA70 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202EA70:
    .arm
    ldr      r1, [r0]                 @ 0202EA70 001090e5
    add      r1, r1, #1               @ 0202EA74 011081e2
    str      r1, [r0]                 @ 0202EA78 001080e5
loc_0202EA7C:
    mov      r0, r3                   @ 0202EA7C 0300a0e1
    bx       lr                       @ 0202EA80 1eff2fe1
    .word    0xE5901000          @ 0202EA84
    .word    0xE4D12001          @ 0202EA88
    .word    0xE5801000          @ 0202EA8C
    .word    0xE1A00002          @ 0202EA90
    .word    0xE12FFF1E          @ 0202EA94
    .word    0xE3A00000          @ 0202EA98
    .word    0xE12FFF1E          @ 0202EA9C
    .word    0xE3E00000          @ 0202EAA0
    .word    0xE12FFF1E          @ 0202EAA4
    .word    0xE3A00000          @ 0202EAA8
    .word    0xE12FFF1E          @ 0202EAAC
    .word    0xE3E00000          @ 0202EAB0
    .word    0xE12FFF1E          @ 0202EAB4

@ ======================================================================
@ sub_0202EAB8  [arm]  addr=0x0202EAB8 size=0xE4  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202EAB8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0202EAB8 f0412de9
    ldr      r3, [r0]                 @ 0202EABC 003090e5
    mov      lr, #0                   @ 0202EAC0 00e0a0e3
    cmp      r3, #0                   @ 0202EAC4 000053e3
    beq      loc_0202EB94             @ 0202EAC8 3100000a
    mov      r8, lr                   @ 0202EACC 0e80a0e1
    mov      r4, lr                   @ 0202EAD0 0e40a0e1
loc_0202EAD4:
    ldr      r6, [r3]                 @ 0202EAD4 006093e5
    ldr      r5, [r2, #4]             @ 0202EAD8 045092e5
    ldr      ip, [r3, #0xc]           @ 0202EADC 0cc093e5
    cmp      r6, r5                   @ 0202EAE0 050056e1
    bne      loc_0202EB30             @ 0202EAE4 1100001a
    ldr      r5, [r3, #4]             @ 0202EAE8 045093e5
    orr      lr, lr, #1               @ 0202EAEC 01e08ee3
    add      r5, r6, r5               @ 0202EAF0 055086e0
    str      r5, [r2, #4]             @ 0202EAF4 045082e5
    ldr      r6, [r3, #8]             @ 0202EAF8 086093e5
    ldr      r5, [r3, #0xc]           @ 0202EAFC 0c5093e5
    cmp      r6, #0                   @ 0202EB00 000056e3
    strne    r5, [r6, #0xc]           @ 0202EB04 0c508615
    streq    r5, [r0]                 @ 0202EB08 00508005
    cmp      r5, #0                   @ 0202EB0C 000055e3
    strne    r6, [r5, #8]             @ 0202EB10 08608515
    ldr      r5, [r1]                 @ 0202EB14 005091e5
    cmp      r5, #0                   @ 0202EB18 000055e3
    strne    r3, [r5, #8]             @ 0202EB1C 08308515
    ldr      r5, [r1]                 @ 0202EB20 005091e5
    str      r5, [r3, #0xc]           @ 0202EB24 0c5083e5
    str      r8, [r3, #8]             @ 0202EB28 088083e5
    str      r3, [r1]                 @ 0202EB2C 003081e5
loc_0202EB30:
    ldr      r7, [r3]                 @ 0202EB30 007093e5
    ldr      r5, [r3, #4]             @ 0202EB34 045093e5
    ldr      r6, [r2]                 @ 0202EB38 006092e5
    add      r5, r7, r5               @ 0202EB3C 055087e0
    cmp      r6, r5                   @ 0202EB40 050056e1
    bne      loc_0202EB88             @ 0202EB44 0f00001a
    str      r7, [r2]                 @ 0202EB48 007082e5
    ldr      r6, [r3, #8]             @ 0202EB4C 086093e5
    ldr      r5, [r3, #0xc]           @ 0202EB50 0c5093e5
    cmp      r6, #0                   @ 0202EB54 000056e3
    strne    r5, [r6, #0xc]           @ 0202EB58 0c508615
    streq    r5, [r0]                 @ 0202EB5C 00508005
    cmp      r5, #0                   @ 0202EB60 000055e3
    strne    r6, [r5, #8]             @ 0202EB64 08608515
    ldr      r5, [r1]                 @ 0202EB68 005091e5
    orr      lr, lr, #1               @ 0202EB6C 01e08ee3
    cmp      r5, #0                   @ 0202EB70 000055e3
    strne    r3, [r5, #8]             @ 0202EB74 08308515
    ldr      r5, [r1]                 @ 0202EB78 005091e5
    str      r5, [r3, #0xc]           @ 0202EB7C 0c5083e5
    str      r4, [r3, #8]             @ 0202EB80 084083e5
    str      r3, [r1]                 @ 0202EB84 003081e5
loc_0202EB88:
    mov      r3, ip                   @ 0202EB88 0c30a0e1
    cmp      ip, #0                   @ 0202EB8C 00005ce3
    bne      loc_0202EAD4             @ 0202EB90 cfffff1a
loc_0202EB94:
    mov      r0, lr                   @ 0202EB94 0e00a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 0202EB98 f081bde8

@ ======================================================================
@ thunk_0202EB9C  [arm]  addr=0x0202EB9C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0202EB9C:
    .arm
    mov      r1, #0                   @ 0202EB9C 0010a0e3
    str      r1, [r0]                 @ 0202EBA0 001080e5
    bx       lr                       @ 0202EBA4 1eff2fe1

@ ======================================================================
@ sub_0202EBA8  [arm]  addr=0x0202EBA8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202EBA8:
    .arm
    push     {r4, lr}                 @ 0202EBA8 10402de9
    subs     lr, r1, #1               @ 0202EBAC 01e051e2
    mov      r2, #0                   @ 0202EBB0 0020a0e3
    beq      loc_0202EBE0             @ 0202EBB4 0900000a
    mov      r4, r0                   @ 0202EBB8 0040a0e1

@ ======================================================================
@ sub_0202EBBC  [arm]  addr=0x0202EBBC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202EBBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202EBBC:
    .arm
    add      r3, r2, #1               @ 0202EBBC 013082e2
    add      r2, r0, r2, lsl #4       @ 0202EBC0 022280e0
    add      ip, r0, r3, lsl #4       @ 0202EBC4 03c280e0
    str      ip, [r2, #0xc]           @ 0202EBC8 0cc082e5
    str      r4, [r2, #0x18]          @ 0202EBCC 184082e5
    mov      r2, r3                   @ 0202EBD0 0320a0e1
    cmp      r3, lr                   @ 0202EBD4 0e0053e1
    add      r4, r4, #0x10            @ 0202EBD8 104084e2
    blo      sub_0202EBBC             @ 0202EBDC f6ffff3a
loc_0202EBE0:
    mov      r2, #0                   @ 0202EBE0 0020a0e3
    str      r2, [r0, #8]             @ 0202EBE4 082080e5
    add      r1, r0, r1, lsl #4       @ 0202EBE8 011280e0
    str      r2, [r1, #-4]            @ 0202EBEC 042001e5
    pop      {r4, pc}                 @ 0202EBF0 1080bde8

@ ======================================================================
@ sub_0202EBF4  [arm]  addr=0x0202EBF4 size=0x5C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202EBF4:
    .arm
    push     {r3, lr}                 @ 0202EBF4 08402de9
    ldr      lr, [r1]                 @ 0202EBF8 00e091e5
    cmp      lr, #0                   @ 0202EBFC 00005ee3
    ldrne    ip, [lr, #0xc]           @ 0202EC00 0cc09e15
    strne    ip, [r1]                 @ 0202EC04 00c08115
    cmp      lr, #0                   @ 0202EC08 00005ee3
    beq      loc_0202EC48             @ 0202EC0C 0d00000a
    stm      lr, {r2, r3}             @ 0202EC10 0c008ee8
    mov      r1, #0                   @ 0202EC14 0010a0e3
    str      r1, [lr, #8]             @ 0202EC18 08108ee5
    str      r1, [lr, #0xc]           @ 0202EC1C 0c108ee5
    ldr      r1, [r0]                 @ 0202EC20 001090e5
    cmp      r1, #0                   @ 0202EC24 000051e3
    strne    lr, [r1, #8]             @ 0202EC28 08e08115
    ldr      r2, [r0]                 @ 0202EC2C 002090e5
    mov      r1, #0                   @ 0202EC30 0010a0e3
    str      r2, [lr, #0xc]           @ 0202EC34 0c208ee5
    str      r1, [lr, #8]             @ 0202EC38 08108ee5
    str      lr, [r0]                 @ 0202EC3C 00e080e5
    mov      r0, #1                   @ 0202EC40 0100a0e3
    pop      {r3, pc}                 @ 0202EC44 0880bde8
loc_0202EC48:
    mov      r0, #0                   @ 0202EC48 0000a0e3
    pop      {r3, pc}                 @ 0202EC4C 0880bde8

@ ======================================================================
@ sub_0202EC50  [arm]  addr=0x0202EC50 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202EC64
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202EC50:
    .arm
    push     {r3, lr}                 @ 0202EC50 08402de9
    mov      ip, #0                   @ 0202EC54 00c0a0e3
    str      ip, [sp]                 @ 0202EC58 00c08de5
    bl       sub_0202EC64             @ 0202EC5C 000000eb
    pop      {r3, pc}                 @ 0202EC60 0880bde8

@ ======================================================================
@ sub_0202EC64  [arm]  addr=0x0202EC64 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202ECB0
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202EC64:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202EC64 f84f2de9
    ldr      r7, [r0]                 @ 0202EC68 007090e5
    ldr      sb, [sp, #0x28]          @ 0202EC6C 28909de5
    cmp      r7, #0                   @ 0202EC70 000057e3
    mov      r6, #0                   @ 0202EC74 0060a0e3
    beq      loc_0202ECCC             @ 0202EC78 1300000a
    sub      ip, sb, #1               @ 0202EC7C 01c049e2
    mvn      r8, ip                   @ 0202EC80 0c80e0e1
    mov      fp, r6                   @ 0202EC84 06b0a0e1
loc_0202EC88:
    cmp      sb, #1                   @ 0202EC88 010059e3
    ldrls    lr, [r7]                 @ 0202EC8C 00e09795
    movls    r5, fp                   @ 0202EC90 0b50a091
    movls    r4, r3                   @ 0202EC94 0340a091
    bls      sub_0202ECB0             @ 0202EC98 0400009a
    ldr      r5, [r7]                 @ 0202EC9C 005097e5
    add      r4, r5, ip               @ 0202ECA0 0c4085e0
    and      lr, r8, r4               @ 0202ECA4 04e008e0
    sub      r5, lr, r5               @ 0202ECA8 05504ee0
    add      r4, r3, r5               @ 0202ECAC 054083e0

@ ======================================================================
@ sub_0202ECB0  [arm]  addr=0x0202ECB0 size=0xF4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202ECB0:
    .arm
    ldr      sl, [r7, #4]             @ 0202ECB0 04a097e5
    cmp      sl, r4                   @ 0202ECB4 04005ae1
    movhs    r6, r7                   @ 0202ECB8 0760a021
    bhs      loc_0202ECCC             @ 0202ECBC 0200002a
    ldr      r7, [r7, #0xc]           @ 0202ECC0 0c7097e5
    cmp      r7, #0                   @ 0202ECC4 000057e3
    bne      loc_0202EC88             @ 0202ECC8 eeffff1a
loc_0202ECCC:
    cmp      r6, #0                   @ 0202ECCC 000056e3
    beq      loc_0202ED98             @ 0202ECD0 3000000a
    cmp      r5, #0                   @ 0202ECD4 000055e3
    beq      loc_0202ED2C             @ 0202ECD8 1300000a
    ldr      r8, [r1]                 @ 0202ECDC 008091e5
    cmp      r8, #0                   @ 0202ECE0 000058e3
    ldrne    r3, [r8, #0xc]           @ 0202ECE4 0c309815
    strne    r3, [r1]                 @ 0202ECE8 00308115
    cmp      r8, #0                   @ 0202ECEC 000058e3
    beq      loc_0202ED98             @ 0202ECF0 2800000a
    ldr      r7, [r6]                 @ 0202ECF4 007096e5
    mov      r3, #0                   @ 0202ECF8 0030a0e3
    str      r7, [r8]                 @ 0202ECFC 007088e5
    str      r5, [r8, #4]             @ 0202ED00 045088e5
    str      r3, [r8, #8]             @ 0202ED04 083088e5
    str      r3, [r8, #0xc]           @ 0202ED08 0c3088e5
    ldr      r3, [r0]                 @ 0202ED0C 003090e5
    cmp      r3, #0                   @ 0202ED10 000053e3
    strne    r8, [r3, #8]             @ 0202ED14 08808315
    ldr      r5, [r0]                 @ 0202ED18 005090e5
    mov      r3, #0                   @ 0202ED1C 0030a0e3
    str      r5, [r8, #0xc]           @ 0202ED20 0c5088e5
    str      r3, [r8, #8]             @ 0202ED24 083088e5
    str      r8, [r0]                 @ 0202ED28 008080e5
loc_0202ED2C:
    ldr      r3, [r6, #4]             @ 0202ED2C 043096e5
    sub      r3, r3, r4               @ 0202ED30 043043e0
    str      r3, [r6, #4]             @ 0202ED34 043086e5
    ldr      r3, [r6]                 @ 0202ED38 003096e5
    add      r3, r3, r4               @ 0202ED3C 043083e0
    str      r3, [r6]                 @ 0202ED40 003086e5
    ldr      r3, [r6, #4]             @ 0202ED44 043096e5
    cmp      r3, #0                   @ 0202ED48 000053e3
    bne      loc_0202ED8C             @ 0202ED4C 0e00001a
    ldr      r4, [r6, #8]             @ 0202ED50 084096e5
    ldr      r3, [r6, #0xc]           @ 0202ED54 0c3096e5
    cmp      r4, #0                   @ 0202ED58 000054e3
    strne    r3, [r4, #0xc]           @ 0202ED5C 0c308415
    streq    r3, [r0]                 @ 0202ED60 00308005
    cmp      r3, #0                   @ 0202ED64 000053e3
    strne    r4, [r3, #8]             @ 0202ED68 08408315
    ldr      r0, [r1]                 @ 0202ED6C 000091e5
    cmp      r0, #0                   @ 0202ED70 000050e3
    strne    r6, [r0, #8]             @ 0202ED74 08608015
    ldr      r3, [r1]                 @ 0202ED78 003091e5
    mov      r0, #0                   @ 0202ED7C 0000a0e3
    str      r3, [r6, #0xc]           @ 0202ED80 0c3086e5
    str      r0, [r6, #8]             @ 0202ED84 080086e5
    str      r6, [r1]                 @ 0202ED88 006081e5
loc_0202ED8C:
    str      lr, [r2]                 @ 0202ED8C 00e082e5
    mov      r0, #1                   @ 0202ED90 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202ED94 f88fbde8
loc_0202ED98:
    mov      r0, #0                   @ 0202ED98 0000a0e3
    str      r0, [r2]                 @ 0202ED9C 000082e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202EDA0 f88fbde8

@ ======================================================================
@ sub_0202EDA4  [arm]  addr=0x0202EDA4 size=0x84  category=unknown
@   - Contains a loop
@   - Calls: sub_0202EAB8
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202EDA4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0202EDA4 f8402de9
    sub      sp, sp, #8               @ 0202EDA8 08d04de2
    mov      r7, r0                   @ 0202EDAC 0070a0e1
    ldr      r5, [r7]                 @ 0202EDB0 005097e5
    mov      r6, r1                   @ 0202EDB4 0160a0e1
    cmp      r5, #0                   @ 0202EDB8 000055e3
    addeq    sp, sp, #8               @ 0202EDBC 08d08d02
    popeq    {r3, r4, r5, r6, r7, pc} @ 0202EDC0 f880bd08
    add      r4, sp, #0               @ 0202EDC4 00408de2
loc_0202EDC8:
    ldr      r1, [r5]                 @ 0202EDC8 001095e5
    mov      r0, r7                   @ 0202EDCC 0700a0e1
    str      r1, [sp]                 @ 0202EDD0 00108de5
    ldr      r3, [r5]                 @ 0202EDD4 003095e5
    ldr      r2, [r5, #4]             @ 0202EDD8 042095e5
    mov      r1, r6                   @ 0202EDDC 0610a0e1
    add      r3, r3, r2               @ 0202EDE0 023083e0
    mov      r2, r4                   @ 0202EDE4 0420a0e1
    str      r3, [sp, #4]             @ 0202EDE8 04308de5
    bl       sub_0202EAB8             @ 0202EDEC 31ffffeb
    cmp      r0, #0                   @ 0202EDF0 000050e3
    ldreq    r5, [r5, #0xc]           @ 0202EDF4 0c509505
    beq      loc_0202EE18             @ 0202EDF8 0600000a
    ldr      r0, [sp]                 @ 0202EDFC 00009de5
    str      r0, [r5]                 @ 0202EE00 000085e5
    ldr      r1, [sp, #4]             @ 0202EE04 04109de5
    ldr      r0, [sp]                 @ 0202EE08 00009de5
    sub      r0, r1, r0               @ 0202EE0C 000041e0
    str      r0, [r5, #4]             @ 0202EE10 040085e5
    ldr      r5, [r7]                 @ 0202EE14 005097e5
loc_0202EE18:
    cmp      r5, #0                   @ 0202EE18 000055e3
    bne      loc_0202EDC8             @ 0202EE1C e9ffff1a
    add      sp, sp, #8               @ 0202EE20 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0202EE24 f880bde8

@ ======================================================================
@ sub_0202EE28  [arm]  addr=0x0202EE28 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202EAB8
@   - Called from 3 known site(s)
@ ======================================================================
sub_0202EE28:
    .arm
    push     {r3, r4, r5, lr}         @ 0202EE28 38402de9
    sub      sp, sp, #8               @ 0202EE2C 08d04de2
    add      r3, r2, r3               @ 0202EE30 033082e0
    str      r2, [sp]                 @ 0202EE34 00208de5
    add      r2, sp, #0               @ 0202EE38 00208de2
    mov      r5, r1                   @ 0202EE3C 0150a0e1
    str      r3, [sp, #4]             @ 0202EE40 04308de5
    mov      r4, r0                   @ 0202EE44 0040a0e1
    bl       sub_0202EAB8             @ 0202EE48 1affffeb
    ldr      r3, [r5]                 @ 0202EE4C 003095e5
    cmp      r3, #0                   @ 0202EE50 000053e3
    ldrne    r0, [r3, #0xc]           @ 0202EE54 0c009315
    strne    r0, [r5]                 @ 0202EE58 00008515
    cmp      r3, #0                   @ 0202EE5C 000053e3
    addeq    sp, sp, #8               @ 0202EE60 08d08d02
    mov      r0, #0                   @ 0202EE64 0000a0e3
    popeq    {r3, r4, r5, pc}         @ 0202EE68 3880bd08
    ldr      r1, [sp]                 @ 0202EE6C 00109de5
    str      r1, [r3]                 @ 0202EE70 001083e5
    ldr      r2, [sp, #4]             @ 0202EE74 04209de5
    ldr      r1, [sp]                 @ 0202EE78 00109de5
    sub      r1, r2, r1               @ 0202EE7C 011042e0
    str      r1, [r3, #4]             @ 0202EE80 041083e5
    str      r0, [r3, #8]             @ 0202EE84 080083e5
    str      r0, [r3, #0xc]           @ 0202EE88 0c0083e5
    ldr      r0, [r4]                 @ 0202EE8C 000094e5
    cmp      r0, #0                   @ 0202EE90 000050e3
    strne    r3, [r0, #8]             @ 0202EE94 08308015
    ldr      r1, [r4]                 @ 0202EE98 001094e5
    mov      r0, #0                   @ 0202EE9C 0000a0e3
    str      r1, [r3, #0xc]           @ 0202EEA0 0c1083e5
    str      r0, [r3, #8]             @ 0202EEA4 080083e5
    str      r3, [r4]                 @ 0202EEA8 003084e5
    mov      r0, #1                   @ 0202EEAC 0100a0e3
    add      sp, sp, #8               @ 0202EEB0 08d08de2
    pop      {r3, r4, r5, pc}         @ 0202EEB4 3880bde8

@ ======================================================================
@ thunk_0202EEB8  [arm]  addr=0x0202EEB8 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0202EEB8:
    .arm
    lsl      r0, r0, #4               @ 0202EEB8 0002a0e1
    bx       lr                       @ 0202EEBC 1eff2fe1

@ ======================================================================
@ sub_0202EEC0  [arm]  addr=0x0202EEC0 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202F01C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202EEC0:
    .arm
    push     {r3, lr}                 @ 0202EEC0 08402de9
    ldr      ip, [pc, #0x38]          @ 0202EEC4 38c09fe5
    str      r0, [ip, #0xc]           @ 0202EEC8 0c008ce5
    str      r1, [ip, #0x10]          @ 0202EECC 10108ce5
    str      r2, [ip, #0x14]          @ 0202EED0 14208ce5
    str      r3, [ip, #0x18]          @ 0202EED4 18308ce5
    bl       sub_0202F01C             @ 0202EED8 4f0000eb
    ldr      r0, [sp, #8]             @ 0202EEDC 08009de5
    cmp      r0, #0                   @ 0202EEE0 000050e3
    popeq    {r3, pc}                 @ 0202EEE4 0880bd08
    ldr      r3, [pc, #0x18]          @ 0202EEE8 18309fe5 | func pointer
    ldr      r1, [pc, #0x18]          @ 0202EEEC 18109fe5 | ptr 0x0214C178
    ldr      r2, [pc, #0x18]          @ 0202EEF0 18209fe5 | func pointer
    ldr      r0, [pc, #0x18]          @ 0202EEF4 18009fe5 | ptr 0x0214C17C
    str      r3, [r1]                 @ 0202EEF8 003081e5
    str      r2, [r0]                 @ 0202EEFC 002080e5
    pop      {r3, pc}                 @ 0202EF00 0880bde8
    .word    0x021641A8          @ 0202EF04
    .word    0x0202EF18          @ 0202EF08 | func pointer -> sub_0202EF18
    .word    0x0214C178          @ 0202EF0C
    .word    0x0202EFA8          @ 0202EF10 | func pointer -> sub_0202EFA8
    .word    0x0214C17C          @ 0202EF14

@ ======================================================================
@ sub_0202EF18  [arm]  addr=0x0202EF18 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202EC50
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202EF18:
    .arm
    push     {r3, r4, r5, lr}         @ 0202EF18 38402de9
    cmp      r0, #0                   @ 0202EF1C 000050e3
    moveq    r5, #0x10                @ 0202EF20 1050a003
    addne    r0, r0, #0xf             @ 0202EF24 0f008012
    bicne    r5, r0, #0xf             @ 0202EF28 0f50c013
    ldr      r0, [pc, #0x64]          @ 0202EF2C 64009fe5
    mov      r4, r1                   @ 0202EF30 0140a0e1
    cmp      r5, r0                   @ 0202EF34 000055e1
    movhs    r0, #0                   @ 0202EF38 0000a023
    pophs    {r3, r4, r5, pc}         @ 0202EF3C 3880bd28
    cmp      r4, #0                   @ 0202EF40 000054e3
    add      r2, sp, #0               @ 0202EF44 00208de2
    beq      loc_0202EF60             @ 0202EF48 0400000a
    ldr      r0, [pc, #0x48]          @ 0202EF4C 48009fe5
    ldr      r1, [pc, #0x48]          @ 0202EF50 48109fe5
    mov      r3, r5                   @ 0202EF54 0530a0e1
    bl       sub_0202EC50             @ 0202EF58 3cffffeb
    b        loc_0202EF70             @ 0202EF5C 030000ea
loc_0202EF60:
    ldr      r0, [pc, #0x3c]          @ 0202EF60 3c009fe5
    ldr      r1, [pc, #0x34]          @ 0202EF64 34109fe5
    mov      r3, r5                   @ 0202EF68 0530a0e1
    bl       sub_0202EC50             @ 0202EF6C 37ffffeb
loc_0202EF70:
    cmp      r0, #0                   @ 0202EF70 000050e3
    moveq    r0, #0                   @ 0202EF74 0000a003
    popeq    {r3, r4, r5, pc}         @ 0202EF78 3880bd08
    ldr      r0, [sp]                 @ 0202EF7C 00009de5
    lsr      r1, r5, #4               @ 0202EF80 2512a0e1
    lsl      r0, r0, #0xd             @ 0202EF84 8006a0e1
    lsr      r0, r0, #0x10            @ 0202EF88 2008a0e1
    orr      r0, r0, r1, lsl #16      @ 0202EF8C 010880e1
    orr      r0, r0, r4, lsl #31      @ 0202EF90 840f80e1
    pop      {r3, r4, r5, pc}         @ 0202EF94 3880bde8
    .word    0x0007FFF0          @ 0202EF98
    .word    0x021641AC          @ 0202EF9C
    .word    0x021641B0          @ 0202EFA0
    .word    0x021641A8          @ 0202EFA4

@ ======================================================================
@ sub_0202EFA8  [arm]  addr=0x0202EFA8 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202EE28
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202EFA8:
    .arm
    push     {r3, lr}                 @ 0202EFA8 08402de9
    ldr      r1, [pc, #0x58]          @ 0202EFAC 58109fe5
    lsl      r2, r0, #0x10            @ 0202EFB0 0028a0e1
    and      r1, r0, r1               @ 0202EFB4 011000e0
    lsr      r1, r1, #0x10            @ 0202EFB8 2118a0e1
    and      r0, r0, #0x80000000      @ 0202EFBC 020100e2
    lsr      r2, r2, #0xd             @ 0202EFC0 a226a0e1
    lsls     r3, r1, #4               @ 0202EFC4 0132b0e1
    lsr      r0, r0, #0x1f            @ 0202EFC8 a00fa0e1
    beq      loc_0202F004             @ 0202EFCC 0c00000a
    cmp      r0, #0                   @ 0202EFD0 000050e3
    beq      loc_0202EFE8             @ 0202EFD4 0300000a
    ldr      r0, [pc, #0x30]          @ 0202EFD8 30009fe5
    ldr      r1, [pc, #0x30]          @ 0202EFDC 30109fe5
    bl       sub_0202EE28             @ 0202EFE0 90ffffeb
    b        loc_0202EFF4             @ 0202EFE4 020000ea
loc_0202EFE8:
    ldr      r0, [pc, #0x28]          @ 0202EFE8 28009fe5
    ldr      r1, [pc, #0x20]          @ 0202EFEC 20109fe5
    bl       sub_0202EE28             @ 0202EFF0 8cffffeb
loc_0202EFF4:
    cmp      r0, #0                   @ 0202EFF4 000050e3
    movne    r0, #0                   @ 0202EFF8 0000a013
    moveq    r0, #1                   @ 0202EFFC 0100a003
    pop      {r3, pc}                 @ 0202F000 0880bde8
loc_0202F004:
    mov      r0, #2                   @ 0202F004 0200a0e3
    pop      {r3, pc}                 @ 0202F008 0880bde8
    .word    0x7FFF0000          @ 0202F00C
    .word    0x021641AC          @ 0202F010
    .word    0x021641B0          @ 0202F014
    .word    0x021641A8          @ 0202F018

@ ======================================================================
@ sub_0202F01C  [arm]  addr=0x0202F01C size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202F01C:
    .arm
    push     {r4, lr}                 @ 0202F01C 10402de9
    sub      sp, sp, #0x30            @ 0202F020 30d04de2
    ldr      lr, [pc, #0x1d8]         @ 0202F024 d8e19fe5 | ptr 0x0211C100
    add      r4, sp, #0               @ 0202F028 00408de2
    ldm      lr!, {r0, r1, r2, r3}    @ 0202F02C 0f00bee8
    mov      ip, r4                   @ 0202F030 04c0a0e1
    stm      r4!, {r0, r1, r2, r3}    @ 0202F034 0f00a4e8
    ldm      lr!, {r0, r1, r2, r3}    @ 0202F038 0f00bee8
    stm      r4!, {r0, r1, r2, r3}    @ 0202F03C 0f00a4e8
    ldm      lr, {r0, r1, r2, r3}     @ 0202F040 0f009ee8
    stm      r4, {r0, r1, r2, r3}     @ 0202F044 0f0084e8
    ldr      r0, [pc, #0x1b8]         @ 0202F048 b8019fe5
    mov      r3, #0                   @ 0202F04C 0030a0e3
    ldr      r2, [r0, #0x10]          @ 0202F050 102090e5
    ldr      r1, [r0, #0xc]           @ 0202F054 0c1090e5
    add      r0, r2, r2, lsr #1       @ 0202F058 a20082e0
    lsr      r4, r2, #1               @ 0202F05C a240a0e1
    sub      r1, r1, r0               @ 0202F060 001041e0

@ ======================================================================
@ sub_0202F064  [arm]  addr=0x0202F064 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202F064
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F064:
    .arm
    cmp      r3, #0                   @ 0202F064 000053e3
    cmpne    r3, #2                   @ 0202F068 02005313
    bne      loc_0202F0A4             @ 0202F06C 0c00001a
    ldr      lr, [ip]                 @ 0202F070 00e09ce5
    cmp      lr, #0                   @ 0202F074 00005ee3
    cmpne    r2, #0                   @ 0202F078 00005213
    beq      loc_0202F0A4             @ 0202F07C 0800000a
    ldr      r0, [ip, #8]             @ 0202F080 08009ce5
    cmp      lr, r2                   @ 0202F084 02005ee1
    movhi    lr, r2                   @ 0202F088 02e0a081
    add      r0, r0, lr               @ 0202F08C 0e0080e0
    str      r0, [ip, #8]             @ 0202F090 08008ce5
    ldr      r0, [ip]                 @ 0202F094 00009ce5
    sub      r2, r2, lr               @ 0202F098 0e2042e0
    sub      r0, r0, lr               @ 0202F09C 0e0040e0
    str      r0, [ip]                 @ 0202F0A0 00008ce5
loc_0202F0A4:
    add      r3, r3, #1               @ 0202F0A4 013083e2
    cmp      r3, #4                   @ 0202F0A8 040053e3
    add      ip, ip, #0xc             @ 0202F0AC 0cc08ce2
    blo      sub_0202F064             @ 0202F0B0 ebffff3a
    ldr      r0, [sp, #0xc]           @ 0202F0B4 0c009de5
    add      r2, sp, #0               @ 0202F0B8 00208de2
    sub      r0, r0, r4               @ 0202F0BC 040040e0
    str      r0, [sp, #0xc]           @ 0202F0C0 0c008de5
    mov      r3, #0                   @ 0202F0C4 0030a0e3

@ ======================================================================
@ sub_0202F0C8  [arm]  addr=0x0202F0C8 size=0x150  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202F0C8, thunk_0202EB9C, sub_0202EBA8, sub_0202EBF4, sub_0202EDA4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F0C8:
    .arm
    ldr      ip, [r2]                 @ 0202F0C8 00c092e5
    cmp      ip, #0                   @ 0202F0CC 00005ce3
    cmpne    r1, #0                   @ 0202F0D0 00005113
    beq      loc_0202F0FC             @ 0202F0D4 0800000a
    ldr      r0, [r2, #4]             @ 0202F0D8 040092e5
    cmp      ip, r1                   @ 0202F0DC 01005ce1
    movhi    ip, r1                   @ 0202F0E0 01c0a081
    add      r0, r0, ip               @ 0202F0E4 0c0080e0
    str      r0, [r2, #4]             @ 0202F0E8 040082e5
    ldr      r0, [r2]                 @ 0202F0EC 000092e5
    sub      r1, r1, ip               @ 0202F0F0 0c1041e0
    sub      r0, r0, ip               @ 0202F0F4 0c0040e0
    str      r0, [r2]                 @ 0202F0F8 000082e5
loc_0202F0FC:
    add      r3, r3, #1               @ 0202F0FC 013083e2
    cmp      r3, #4                   @ 0202F100 040053e3
    add      r2, r2, #0xc             @ 0202F104 0c2082e2
    blo      sub_0202F0C8             @ 0202F108 eeffff3a
    ldr      r0, [pc, #0xf8]          @ 0202F10C f8009fe5
    bl       thunk_0202EB9C           @ 0202F110 a1feffeb
    ldr      r0, [pc, #0xf4]          @ 0202F114 f4009fe5
    bl       thunk_0202EB9C           @ 0202F118 9ffeffeb
    ldr      r0, [pc, #0xe4]          @ 0202F11C e4009fe5
    ldr      r1, [r0, #0x18]          @ 0202F120 181090e5
    ldr      r0, [r0, #0x14]          @ 0202F124 140090e5
    lsr      r1, r1, #4               @ 0202F128 2112a0e1
    bl       sub_0202EBA8             @ 0202F12C 9dfeffeb
    ldr      r3, [sp, #8]             @ 0202F130 08309de5
    ldr      r1, [pc, #0xcc]          @ 0202F134 cc109fe5
    cmp      r3, #0                   @ 0202F138 000053e3
    str      r0, [r1, #8]             @ 0202F13C 080081e5
    beq      loc_0202F154             @ 0202F140 0300000a
    ldr      r0, [pc, #0xc4]          @ 0202F144 c4009fe5
    ldr      r1, [pc, #0xc4]          @ 0202F148 c4109fe5
    mov      r2, #0                   @ 0202F14C 0020a0e3
    bl       sub_0202EBF4             @ 0202F150 a7feffeb
loc_0202F154:
    ldr      r3, [sp, #4]             @ 0202F154 04309de5
    ldr      r2, [sp, #8]             @ 0202F158 08209de5
    cmp      r3, #0                   @ 0202F15C 000053e3
    beq      loc_0202F170             @ 0202F160 0200000a
    ldr      r0, [pc, #0xa0]          @ 0202F164 a0009fe5
    ldr      r1, [pc, #0xa4]          @ 0202F168 a4109fe5
    bl       sub_0202EBF4             @ 0202F16C a0feffeb
loc_0202F170:
    ldr      r3, [sp, #0x20]          @ 0202F170 20309de5
    cmp      r3, #0                   @ 0202F174 000053e3
    beq      loc_0202F18C             @ 0202F178 0300000a
    ldr      r0, [pc, #0x8c]          @ 0202F17C 8c009fe5
    ldr      r1, [pc, #0x8c]          @ 0202F180 8c109fe5
    mov      r2, #0x40000             @ 0202F184 0127a0e3
    bl       sub_0202EBF4             @ 0202F188 99feffeb
loc_0202F18C:
    ldr      r3, [sp, #0x1c]          @ 0202F18C 1c309de5
    ldr      r2, [sp, #0x20]          @ 0202F190 20209de5
    cmp      r3, #0                   @ 0202F194 000053e3
    beq      loc_0202F1AC             @ 0202F198 0300000a
    ldr      r0, [pc, #0x68]          @ 0202F19C 68009fe5
    ldr      r1, [pc, #0x6c]          @ 0202F1A0 6c109fe5
    add      r2, r2, #0x40000         @ 0202F1A4 012782e2
    bl       sub_0202EBF4             @ 0202F1A8 91feffeb
loc_0202F1AC:
    ldr      r3, [sp, #0x28]          @ 0202F1AC 28309de5
    cmp      r3, #0                   @ 0202F1B0 000053e3
    beq      loc_0202F1C8             @ 0202F1B4 0300000a
    ldr      r0, [pc, #0x4c]          @ 0202F1B8 4c009fe5
    ldr      r1, [pc, #0x50]          @ 0202F1BC 50109fe5
    mov      r2, #0x60000             @ 0202F1C0 0628a0e3
    bl       sub_0202EBF4             @ 0202F1C4 8afeffeb
loc_0202F1C8:
    ldr      r3, [sp, #0x10]          @ 0202F1C8 10309de5
    cmp      r3, #0                   @ 0202F1CC 000053e3
    beq      loc_0202F1E4             @ 0202F1D0 0300000a
    ldr      r0, [pc, #0x30]          @ 0202F1D4 30009fe5
    ldr      r1, [pc, #0x34]          @ 0202F1D8 34109fe5
    add      r2, r4, #0x20000         @ 0202F1DC 022884e2
    bl       sub_0202EBF4             @ 0202F1E0 83feffeb
loc_0202F1E4:
    ldr      r0, [pc, #0x20]          @ 0202F1E4 20009fe5
    ldr      r1, [pc, #0x24]          @ 0202F1E8 24109fe5
    bl       sub_0202EDA4             @ 0202F1EC ecfeffeb
    ldr      r0, [pc, #0x18]          @ 0202F1F0 18009fe5
    ldr      r1, [pc, #0x18]          @ 0202F1F4 18109fe5
    bl       sub_0202EDA4             @ 0202F1F8 e9feffeb
    add      sp, sp, #0x30            @ 0202F1FC 30d08de2
    pop      {r4, pc}                 @ 0202F200 1080bde8
    .word    0x0211C100          @ 0202F204
    .word    0x021641A8          @ 0202F208
    .word    0x021641A8          @ 0202F20C
    .word    0x021641AC          @ 0202F210
    .word    0x021641B0          @ 0202F214

@ ======================================================================
@ thunk_0202F218  [arm]  addr=0x0202F218 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0202F218:
    .arm
    lsl      r0, r0, #4               @ 0202F218 0002a0e1
    bx       lr                       @ 0202F21C 1eff2fe1

@ ======================================================================
@ sub_0202F220  [arm]  addr=0x0202F220 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202F384
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F220:
    .arm
    push     {r4, lr}                 @ 0202F220 10402de9
    ldr      ip, [pc, #0x34]          @ 0202F224 34c09fe5
    mov      r4, r3                   @ 0202F228 0340a0e1
    str      r0, [ip, #8]             @ 0202F22C 08008ce5
    str      r1, [ip, #0xc]           @ 0202F230 0c108ce5
    str      r2, [ip, #0x10]          @ 0202F234 10208ce5
    bl       sub_0202F384             @ 0202F238 510000eb
    cmp      r4, #0                   @ 0202F23C 000054e3
    popeq    {r4, pc}                 @ 0202F240 1080bd08
    ldr      r3, [pc, #0x18]          @ 0202F244 18309fe5 | func pointer
    ldr      r1, [pc, #0x18]          @ 0202F248 18109fe5 | ptr 0x0214C180
    ldr      r2, [pc, #0x18]          @ 0202F24C 18209fe5 | func pointer
    ldr      r0, [pc, #0x18]          @ 0202F250 18009fe5 | ptr 0x0214C184
    str      r3, [r1]                 @ 0202F254 003081e5
    str      r2, [r0]                 @ 0202F258 002080e5
    pop      {r4, pc}                 @ 0202F25C 1080bde8
    .word    0x021641C4          @ 0202F260
    .word    0x0202F274          @ 0202F264 | func pointer -> sub_0202F274
    .word    0x0214C180          @ 0202F268
    .word    0x0202F340          @ 0202F26C | func pointer -> sub_0202F340
    .word    0x0214C184          @ 0202F270

@ ======================================================================
@ sub_0202F274  [arm]  addr=0x0202F274 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202EC64, sub_0202F308, sub_0202EE28
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202F274:
    .arm
    push     {r4, lr}                 @ 0202F274 10402de9
    sub      sp, sp, #8               @ 0202F278 08d04de2
    cmp      r0, #0                   @ 0202F27C 000050e3
    moveq    r4, #8                   @ 0202F280 0840a003
    addne    r0, r0, #7               @ 0202F284 07008012
    bicne    r4, r0, #7               @ 0202F288 0740c013
    ldr      r0, [pc, #0xa0]          @ 0202F28C a0009fe5
    cmp      r4, r0                   @ 0202F290 000054e1
    addhs    sp, sp, #8               @ 0202F294 08d08d22
    movhs    r0, #0                   @ 0202F298 0000a023
    pophs    {r4, pc}                 @ 0202F29C 1080bd28
    cmp      r1, #0                   @ 0202F2A0 000051e3
    add      r2, sp, #4               @ 0202F2A4 04208de2
    beq      loc_0202F2F0             @ 0202F2A8 1000000a
    mov      ip, #8                   @ 0202F2AC 08c0a0e3
    ldr      r0, [pc, #0x80]          @ 0202F2B0 80009fe5
    ldr      r1, [pc, #0x80]          @ 0202F2B4 80109fe5
    mov      r3, r4                   @ 0202F2B8 0430a0e1
    str      ip, [sp]                 @ 0202F2BC 00c08de5
    bl       sub_0202EC64             @ 0202F2C0 67feffeb
    ldr      r2, [sp, #4]             @ 0202F2C4 04209de5
    add      r1, r2, r4               @ 0202F2C8 041082e0
    cmp      r1, #0x10000             @ 0202F2CC 010851e3
    bls      sub_0202F308             @ 0202F2D0 0c00009a
    ldr      r0, [pc, #0x5c]          @ 0202F2D4 5c009fe5
    ldr      r1, [pc, #0x5c]          @ 0202F2D8 5c109fe5
    mov      r3, r4                   @ 0202F2DC 0430a0e1
    bl       sub_0202EE28             @ 0202F2E0 d0feffeb
    add      sp, sp, #8               @ 0202F2E4 08d08de2
    mov      r0, #0                   @ 0202F2E8 0000a0e3
    pop      {r4, pc}                 @ 0202F2EC 1080bde8
loc_0202F2F0:
    ldr      r0, [pc, #0x40]          @ 0202F2F0 40009fe5
    mov      ip, #0x10                @ 0202F2F4 10c0a0e3
    ldr      r1, [pc, #0x3c]          @ 0202F2F8 3c109fe5
    mov      r3, r4                   @ 0202F2FC 0430a0e1
    str      ip, [sp]                 @ 0202F300 00c08de5
    bl       sub_0202EC64             @ 0202F304 56feffeb

@ ======================================================================
@ sub_0202F308  [arm]  addr=0x0202F308 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F308:
    .arm
    cmp      r0, #0                   @ 0202F308 000050e3
    addeq    sp, sp, #8               @ 0202F30C 08d08d02
    moveq    r0, #0                   @ 0202F310 0000a003
    popeq    {r4, pc}                 @ 0202F314 1080bd08
    ldr      r0, [sp, #4]             @ 0202F318 04009de5
    lsr      r1, r4, #3               @ 0202F31C a411a0e1
    lsl      r0, r0, #0xd             @ 0202F320 8006a0e1
    lsr      r0, r0, #0x10            @ 0202F324 2008a0e1
    orr      r0, r0, r1, lsl #16      @ 0202F328 010880e1
    add      sp, sp, #8               @ 0202F32C 08d08de2
    pop      {r4, pc}                 @ 0202F330 1080bde8
    .word    0x0007FFF8          @ 0202F334
    .word    0x021641C4          @ 0202F338
    .word    0x021641C8          @ 0202F33C

@ ======================================================================
@ sub_0202F340  [arm]  addr=0x0202F340 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202EE28
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202F340:
    .arm
    push     {r3, lr}                 @ 0202F340 08402de9
    mov      r1, #0x10000             @ 0202F344 0118a0e3
    rsb      r1, r1, #0               @ 0202F348 001061e2
    and      r1, r0, r1               @ 0202F34C 011000e0
    lsl      r2, r0, #0x10            @ 0202F350 0028a0e1
    lsr      r3, r1, #0x10            @ 0202F354 2138a0e1
    ldr      r0, [pc, #0x1c]          @ 0202F358 1c009fe5
    ldr      r1, [pc, #0x1c]          @ 0202F35C 1c109fe5
    lsr      r2, r2, #0xd             @ 0202F360 a226a0e1
    lsl      r3, r3, #3               @ 0202F364 8331a0e1
    bl       sub_0202EE28             @ 0202F368 aefeffeb
    cmp      r0, #0                   @ 0202F36C 000050e3
    moveq    r0, #1                   @ 0202F370 0100a003
    movne    r0, #0                   @ 0202F374 0000a013
    pop      {r3, pc}                 @ 0202F378 0880bde8
    .word    0x021641C4          @ 0202F37C
    .word    0x021641C8          @ 0202F380

@ ======================================================================
@ sub_0202F384  [arm]  addr=0x0202F384 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202EBA8, thunk_0202EB9C, sub_0202EBF4, sub_0202EDA4
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202F384:
    .arm
    push     {r3, lr}                 @ 0202F384 08402de9
    ldr      r0, [pc, #0x44]          @ 0202F388 44009fe5
    ldr      r1, [r0, #0x10]          @ 0202F38C 101090e5
    ldr      r0, [r0, #0xc]           @ 0202F390 0c0090e5
    lsr      r1, r1, #4               @ 0202F394 2112a0e1
    bl       sub_0202EBA8             @ 0202F398 02feffeb
    ldr      r1, [pc, #0x30]          @ 0202F39C 30109fe5
    str      r0, [r1, #4]             @ 0202F3A0 040081e5
    ldr      r0, [pc, #0x2c]          @ 0202F3A4 2c009fe5
    bl       thunk_0202EB9C           @ 0202F3A8 fbfdffeb
    ldr      r1, [pc, #0x20]          @ 0202F3AC 20109fe5
    ldr      r0, [pc, #0x20]          @ 0202F3B0 20009fe5
    ldr      r3, [r1, #8]             @ 0202F3B4 083091e5
    ldr      r1, [pc, #0x1c]          @ 0202F3B8 1c109fe5
    mov      r2, #0                   @ 0202F3BC 0020a0e3
    bl       sub_0202EBF4             @ 0202F3C0 0bfeffeb
    ldr      r0, [pc, #0xc]           @ 0202F3C4 0c009fe5
    ldr      r1, [pc, #0xc]           @ 0202F3C8 0c109fe5
    bl       sub_0202EDA4             @ 0202F3CC 74feffeb
    pop      {r3, pc}                 @ 0202F3D0 0880bde8
    .word    0x021641C4          @ 0202F3D4
    .word    0x021641C4          @ 0202F3D8
    .word    0x021641C8          @ 0202F3DC

@ ======================================================================
@ sub_0202F3E0  [arm]  addr=0x0202F3E0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202F424
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F3E0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202F3E0 f84f2de9
    ldr      r7, [sp, #0x28]          @ 0202F3E4 28709de5
    ldr      r6, [sp, #0x2c]          @ 0202F3E8 2c609de5
    movs     sb, r1                   @ 0202F3EC 0190b0e1
    mov      sl, r0                   @ 0202F3F0 00a0a0e1
    mov      fp, r2                   @ 0202F3F4 02b0a0e1
    mov      r8, r3                   @ 0202F3F8 0380a0e1
    moveq    r0, #0                   @ 0202F3FC 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202F400 f88fbd08
    cmp      sb, #1                   @ 0202F404 010059e3
    mov      r4, #0                   @ 0202F408 0040a0e3
    mov      r5, #1                   @ 0202F40C 0150a0e3
    bls      sub_0202F424             @ 0202F410 0300009a

@ ======================================================================
@ sub_0202F414  [arm]  addr=0x0202F414 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202F414
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F414:
    .arm
    lsl      r0, r5, #1               @ 0202F414 8500a0e1
    add      r5, r0, #1               @ 0202F418 015080e2
    cmp      r5, sb                   @ 0202F41C 090055e1
    blo      sub_0202F414             @ 0202F420 fbffff3a

@ ======================================================================
@ sub_0202F424  [arm]  addr=0x0202F424 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202F480, sub_02024174
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F424:
    .arm
    ldr      r2, [r6]                 @ 0202F424 002096e5
    add      r4, r4, #1               @ 0202F428 014084e2
    add      r0, r2, #1               @ 0202F42C 010082e2
    str      r0, [r6]                 @ 0202F430 000086e5
    ldrb     r1, [r7]                 @ 0202F434 0010d7e5
    ldrb     r0, [fp, r2]             @ 0202F438 0200dbe7
    ldrb     r1, [sl, r1]             @ 0202F43C 0110dae7
    add      r0, r1, r0               @ 0202F440 000081e0
    strb     r0, [r7]                 @ 0202F444 0000c7e5
    ldr      r0, [r6]                 @ 0202F448 000096e5
    cmp      r0, r8                   @ 0202F44C 080050e1
    movhs    r0, #0                   @ 0202F450 0000a023
    strhs    r0, [r6]                 @ 0202F454 00008625
    ldrbhs   r0, [r7]                 @ 0202F458 0000d725
    addhs    r0, r0, r8               @ 0202F45C 08008020
    strbhs   r0, [r7]                 @ 0202F460 0000c725
    ldrb     r0, [r7]                 @ 0202F464 0000d7e5
    cmp      r4, #0xb                 @ 0202F468 0b0054e3
    and      r0, r5, r0               @ 0202F46C 000005e0
    bls      sub_0202F480             @ 0202F470 0200009a
    mov      r1, sb                   @ 0202F474 0910a0e1
    bl       sub_02024174             @ 0202F478 3dd3ffeb
    mov      r0, r1                   @ 0202F47C 0100a0e1

@ ======================================================================
@ sub_0202F480  [arm]  addr=0x0202F480 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F480:
    .arm
    cmp      r0, sb                   @ 0202F480 090050e1
    bhi      sub_0202F424             @ 0202F484 e6ffff8a
    and      r0, r0, #0xff            @ 0202F488 ff0000e2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202F48C f88fbde8

@ ======================================================================
@ sub_0202F490  [arm]  addr=0x0202F490 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F490:
    .arm
    push     {r3, lr}                 @ 0202F490 08402de9
    mov      lr, #1                   @ 0202F494 01e0a0e3
    mov      ip, #3                   @ 0202F498 03c0a0e3
    mov      r3, #5                   @ 0202F49C 0530a0e3
    mov      r2, #7                   @ 0202F4A0 0720a0e3
    mov      r1, #0xb                 @ 0202F4A4 0b10a0e3
    strb     r2, [r0, #0x103]         @ 0202F4A8 0321c0e5
    strb     r1, [r0, #0x104]         @ 0202F4AC 0411c0e5
    strb     lr, [r0, #0x100]         @ 0202F4B0 00e1c0e5
    strb     ip, [r0, #0x101]         @ 0202F4B4 01c1c0e5
    strb     r3, [r0, #0x102]         @ 0202F4B8 0231c0e5
    mov      r1, #0                   @ 0202F4BC 0010a0e3
    mov      r2, #0xff                @ 0202F4C0 ff20a0e3

@ ======================================================================
@ sub_0202F4C4  [arm]  addr=0x0202F4C4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202F4C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F4C4:
    .arm
    strb     r2, [r0, r1]             @ 0202F4C4 0120c0e7
    add      r1, r1, #1               @ 0202F4C8 011081e2
    cmp      r1, #0x100               @ 0202F4CC 010c51e3
    sub      r2, r2, #1               @ 0202F4D0 012042e2
    blt      sub_0202F4C4             @ 0202F4D4 faffffba
    pop      {r3, pc}                 @ 0202F4D8 0880bde8

@ ======================================================================
@ sub_0202F4DC  [arm]  addr=0x0202F4DC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202F490
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F4DC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0202F4DC f8432de9
    sub      sp, sp, #0x10            @ 0202F4E0 10d04de2
    mov      r7, r2                   @ 0202F4E4 0270a0e1
    mov      sb, r0                   @ 0202F4E8 0090a0e1
    mov      r8, r1                   @ 0202F4EC 0180a0e1
    cmp      r7, #1                   @ 0202F4F0 010057e3
    bhs      loc_0202F504             @ 0202F4F4 0200002a
    bl       sub_0202F490             @ 0202F4F8 e4ffffeb
    add      sp, sp, #0x10            @ 0202F4FC 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0202F500 f883bde8
loc_0202F504:
    mov      r0, #0                   @ 0202F504 0000a0e3

@ ======================================================================
@ sub_0202F508  [arm]  addr=0x0202F508 size=0x90  category=unknown
@   - Contains a loop
@   - Calls: sub_0202F508, sub_0202F3E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F508:
    .arm
    strb     r0, [sb, r0]             @ 0202F508 0000c9e7
    add      r0, r0, #1               @ 0202F50C 010080e2
    cmp      r0, #0x100               @ 0202F510 010c50e3
    blt      sub_0202F508             @ 0202F514 fbffffba
    mov      r0, #0                   @ 0202F518 0000a0e3
    str      r0, [sp, #0xc]           @ 0202F51C 0c008de5
    strb     r0, [sp, #8]             @ 0202F520 0800cde5
    mov      r6, #0xff                @ 0202F524 ff60a0e3
    add      r5, sp, #8               @ 0202F528 08508de2
    add      r4, sp, #0xc             @ 0202F52C 0c408de2
loc_0202F530:
    str      r5, [sp]                 @ 0202F530 00508de5
    mov      r0, sb                   @ 0202F534 0900a0e1
    mov      r1, r6                   @ 0202F538 0610a0e1
    mov      r2, r8                   @ 0202F53C 0820a0e1
    mov      r3, r7                   @ 0202F540 0730a0e1
    str      r4, [sp, #4]             @ 0202F544 04408de5
    bl       sub_0202F3E0             @ 0202F548 a4ffffeb
    ldrb     r2, [sb, r6]             @ 0202F54C 0620d9e7
    ldrb     r1, [sb, r0]             @ 0202F550 0010d9e7
    strb     r1, [sb, r6]             @ 0202F554 0610c9e7
    strb     r2, [sb, r0]             @ 0202F558 0020c9e7
    subs     r6, r6, #1               @ 0202F55C 016056e2
    bpl      loc_0202F530             @ 0202F560 f2ffff5a
    ldrb     r3, [sb, #1]             @ 0202F564 0130d9e5
    ldrb     r2, [sb, #3]             @ 0202F568 0320d9e5
    ldrb     r1, [sb, #5]             @ 0202F56C 0510d9e5
    ldrb     r0, [sb, #7]             @ 0202F570 0700d9e5
    strb     r3, [sb, #0x100]         @ 0202F574 0031c9e5
    strb     r2, [sb, #0x101]         @ 0202F578 0121c9e5
    strb     r1, [sb, #0x102]         @ 0202F57C 0211c9e5
    strb     r0, [sb, #0x103]         @ 0202F580 0301c9e5
    ldrb     r0, [sp, #8]             @ 0202F584 0800dde5
    ldrb     r0, [sb, r0]             @ 0202F588 0000d9e7
    strb     r0, [sb, #0x104]         @ 0202F58C 0401c9e5
    add      sp, sp, #0x10            @ 0202F590 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0202F594 f883bde8

@ ======================================================================
@ sub_0202F598  [arm]  addr=0x0202F598 size=0xCC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F598:
    .arm
    push     {r4, lr}                 @ 0202F598 10402de9
    ldrb     ip, [r0, #0x100]         @ 0202F59C 00c1d0e5
    ldrb     r4, [r0, #0x101]         @ 0202F5A0 0141d0e5
    ldrb     r3, [r0, #0x104]         @ 0202F5A4 0431d0e5
    add      r2, ip, #1               @ 0202F5A8 01208ce2
    strb     r2, [r0, #0x100]         @ 0202F5AC 0021c0e5
    ldrb     r2, [r0, ip]             @ 0202F5B0 0c20d0e7
    add      r2, r4, r2               @ 0202F5B4 022084e0
    strb     r2, [r0, #0x101]         @ 0202F5B8 0121c0e5
    and      r2, r2, #0xff            @ 0202F5BC ff2002e2
    ldrb     r4, [r0, r3]             @ 0202F5C0 0340d0e7
    ldrb     r2, [r0, r2]             @ 0202F5C4 0220d0e7
    strb     r2, [r0, r3]             @ 0202F5C8 0320c0e7
    ldrb     r3, [r0, #0x103]         @ 0202F5CC 0331d0e5
    ldrb     r2, [r0, #0x101]         @ 0202F5D0 0121d0e5
    ldrb     r3, [r0, r3]             @ 0202F5D4 0330d0e7
    strb     r3, [r0, r2]             @ 0202F5D8 0230c0e7
    ldrb     r3, [r0, #0x100]         @ 0202F5DC 0031d0e5
    ldrb     r2, [r0, #0x103]         @ 0202F5E0 0321d0e5
    ldrb     r3, [r0, r3]             @ 0202F5E4 0330d0e7
    strb     r3, [r0, r2]             @ 0202F5E8 0230c0e7
    ldrb     r2, [r0, #0x100]         @ 0202F5EC 0021d0e5
    strb     r4, [r0, r2]             @ 0202F5F0 0240c0e7
    ldrb     ip, [r0, #0x102]         @ 0202F5F4 02c1d0e5
    ldrb     r4, [r0, r4]             @ 0202F5F8 0440d0e7
    ldrb     r3, [r0, #0x103]         @ 0202F5FC 0331d0e5
    ldrb     r2, [r0, #0x104]         @ 0202F600 0421d0e5
    add      r4, ip, r4               @ 0202F604 04408ce0
    strb     r4, [r0, #0x102]         @ 0202F608 0241c0e5
    ldrb     ip, [r0, #0x101]         @ 0202F60C 01c1d0e5
    ldrb     lr, [r0, #0x100]         @ 0202F610 00e1d0e5
    and      r4, r4, #0xff            @ 0202F614 ff4004e2
    ldrb     r3, [r0, r3]             @ 0202F618 0330d0e7
    ldrb     r2, [r0, r2]             @ 0202F61C 0220d0e7
    ldrb     ip, [r0, ip]             @ 0202F620 0cc0d0e7
    ldrb     r4, [r0, r4]             @ 0202F624 0440d0e7
    add      r2, r3, r2               @ 0202F628 022083e0
    ldrb     r3, [r0, lr]             @ 0202F62C 0e30d0e7
    add      r2, ip, r2               @ 0202F630 02208ce0
    and      r2, r2, #0xff            @ 0202F634 ff2002e2
    add      r3, r4, r3               @ 0202F638 033084e0
    ldrb     r2, [r0, r2]             @ 0202F63C 0220d0e7
    and      r3, r3, #0xff            @ 0202F640 ff3003e2
    ldrb     r3, [r0, r3]             @ 0202F644 0330d0e7
    ldrb     r2, [r0, r2]             @ 0202F648 0220d0e7
    eor      r3, r1, r3               @ 0202F64C 033021e0
    eor      r2, r3, r2               @ 0202F650 022023e0
    strb     r2, [r0, #0x103]         @ 0202F654 0321c0e5
    strb     r1, [r0, #0x104]         @ 0202F658 0411c0e5
    and      r0, r2, #0xff            @ 0202F65C ff0002e2
    pop      {r4, pc}                 @ 0202F660 1080bde8

@ ======================================================================
@ sub_0202F664  [arm]  addr=0x0202F664 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F664:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0202F664 f8402de9
    mov      r5, r2                   @ 0202F668 0250a0e1
    mov      r7, r0                   @ 0202F66C 0070a0e1
    mov      r6, r1                   @ 0202F670 0160a0e1
    mov      r4, #0                   @ 0202F674 0040a0e3
    cmp      r5, #0                   @ 0202F678 000055e3
    pople    {r3, r4, r5, r6, r7, pc} @ 0202F67C f880bdd8

@ ======================================================================
@ sub_0202F680  [arm]  addr=0x0202F680 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202F598, sub_0202F680
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F680:
    .arm
    ldrb     r1, [r6, r4]             @ 0202F680 0410d6e7
    mov      r0, r7                   @ 0202F684 0700a0e1
    bl       sub_0202F598             @ 0202F688 c2ffffeb
    strb     r0, [r6, r4]             @ 0202F68C 0400c6e7
    add      r4, r4, #1               @ 0202F690 014084e2
    cmp      r4, r5                   @ 0202F694 050054e1
    blt      sub_0202F680             @ 0202F698 f8ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 0202F69C f880bde8

@ ======================================================================
@ sub_0202F6A0  [arm]  addr=0x0202F6A0 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202F6A0:
    .arm
    ldr      r2, [r0, #4]             @ 0202F6A0 042090e5
    cmp      r2, #0                   @ 0202F6A4 000052e3
    strne    r1, [r2, #0x24]          @ 0202F6A8 24108215
    str      r1, [r0, #4]             @ 0202F6AC 041080e5
    mov      r2, #0                   @ 0202F6B0 0020a0e3
    str      r2, [r1, #0x24]          @ 0202F6B4 242081e5
    ldr      r2, [r0]                 @ 0202F6B8 002090e5
    cmp      r2, #0                   @ 0202F6BC 000052e3
    streq    r1, [r0]                 @ 0202F6C0 00108005
    ldr      r1, [r0, #8]             @ 0202F6C4 081090e5
    add      r1, r1, #1               @ 0202F6C8 011081e2
    str      r1, [r0, #8]             @ 0202F6CC 081080e5
    bx       lr                       @ 0202F6D0 1eff2fe1

@ ======================================================================
@ sub_0202F6D4  [arm]  addr=0x0202F6D4 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F6D4:
    .arm
    ldr      r2, [r0]                 @ 0202F6D4 002090e5
    str      r2, [r1, #0x24]          @ 0202F6D8 242081e5
    ldr      r2, [r0, #4]             @ 0202F6DC 042090e5
    str      r1, [r0]                 @ 0202F6E0 001080e5
    cmp      r2, #0                   @ 0202F6E4 000052e3
    streq    r1, [r0, #4]             @ 0202F6E8 04108005
    ldr      r1, [r0, #8]             @ 0202F6EC 081090e5
    add      r1, r1, #1               @ 0202F6F0 011081e2
    str      r1, [r0, #8]             @ 0202F6F4 081080e5
    bx       lr                       @ 0202F6F8 1eff2fe1

@ ======================================================================
@ sub_0202F6FC  [arm]  addr=0x0202F6FC size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202F6FC:
    .arm
    ldr      r2, [r0]                 @ 0202F6FC 002090e5
    cmp      r2, #0                   @ 0202F700 000052e3
    beq      loc_0202F728             @ 0202F704 0700000a
    ldr      r1, [r2, #0x24]          @ 0202F708 241092e5
    str      r1, [r0]                 @ 0202F70C 001080e5
    cmp      r1, #0                   @ 0202F710 000051e3
    moveq    r1, #0                   @ 0202F714 0010a003
    streq    r1, [r0, #4]             @ 0202F718 04108005
    ldr      r1, [r0, #8]             @ 0202F71C 081090e5
    sub      r1, r1, #1               @ 0202F720 011041e2
    str      r1, [r0, #8]             @ 0202F724 081080e5
loc_0202F728:
    mov      r0, r2                   @ 0202F728 0200a0e1
    bx       lr                       @ 0202F72C 1eff2fe1

@ ======================================================================
@ memcpy_0202F730  [arm]  addr=0x0202F730 size=0x6C  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 3 known site(s)
@ ======================================================================
memcpy_0202F730:
    .arm
    ldr      r2, [r0]                 @ 0202F730 002090e5
    mov      r3, #0                   @ 0202F734 0030a0e3
    cmp      r2, #0                   @ 0202F738 000052e3
    beq      loc_0202F794             @ 0202F73C 1400000a
loc_0202F740:
    cmp      r2, r1                   @ 0202F740 010052e1
    bne      loc_0202F784             @ 0202F744 0e00001a
    cmp      r3, #0                   @ 0202F748 000053e3
    ldrne    r1, [r2, #0x24]          @ 0202F74C 24109215
    strne    r1, [r3, #0x24]          @ 0202F750 24108315
    ldr      r1, [r0]                 @ 0202F754 001090e5
    cmp      r1, r2                   @ 0202F758 020051e1
    ldreq    r1, [r2, #0x24]          @ 0202F75C 24109205
    streq    r1, [r0]                 @ 0202F760 00108005
    ldr      r1, [r0, #4]             @ 0202F764 041090e5
    cmp      r1, r2                   @ 0202F768 020051e1
    ldr      r1, [r0, #8]             @ 0202F76C 081090e5
    streq    r3, [r0, #4]             @ 0202F770 04308005
    sub      r1, r1, #1               @ 0202F774 011041e2
    str      r1, [r0, #8]             @ 0202F778 081080e5
    mov      r0, #1                   @ 0202F77C 0100a0e3
    bx       lr                       @ 0202F780 1eff2fe1
loc_0202F784:
    mov      r3, r2                   @ 0202F784 0230a0e1
    ldr      r2, [r2, #0x24]          @ 0202F788 242092e5
    cmp      r2, #0                   @ 0202F78C 000052e3
    bne      loc_0202F740             @ 0202F790 eaffff1a
loc_0202F794:
    mov      r0, #0                   @ 0202F794 0000a0e3
    bx       lr                       @ 0202F798 1eff2fe1

@ ======================================================================
@ sub_0202F79C  [arm]  addr=0x0202F79C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202F79C:
    .arm
    mov      r1, #0                   @ 0202F79C 0010a0e3
    str      r1, [r0, #4]             @ 0202F7A0 041080e5
    str      r1, [r0]                 @ 0202F7A4 001080e5
    str      r1, [r0, #8]             @ 0202F7A8 081080e5
    bx       lr                       @ 0202F7AC 1eff2fe1

@ ======================================================================
@ timer_0202F7B0  [arm]  addr=0x0202F7B0 size=0x158  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_020358B4, sub_0202F928
@   - Called from 3 known site(s)
@ ======================================================================
timer_0202F7B0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 0202F7B0 f8472de9
    sub      sp, sp, #0x114           @ 0202F7B4 45df4de2
    mov      r2, #2                   @ 0202F7B8 0220a0e3
    mov      r8, #0                   @ 0202F7BC 0080a0e3
    mov      r5, r1                   @ 0202F7C0 0150a0e1
    strb     r2, [sp, #0xd]           @ 0202F7C4 0d20cde5
    mov      r6, r0                   @ 0202F7C8 0060a0e1
    mov      r7, r8                   @ 0202F7CC 0870a0e1
    add      sb, sp, #0x14            @ 0202F7D0 14908de2
    mov      r4, r8                   @ 0202F7D4 0840a0e1
    bl       timer_020358B4           @ 0202F7D8 351800eb
    ldrb     r1, [r5, #0x14]          @ 0202F7DC 1410d5e5
    str      r0, [r5, #0x1c]          @ 0202F7E0 1c0085e5
    tst      r1, #0x20                @ 0202F7E4 200011e3
    bne      loc_0202FA24             @ 0202F7E8 8d00001a
    ldr      r0, [r6]                 @ 0202F7EC 000096e5
    cmp      r0, #1                   @ 0202F7F0 010050e3
    bne      loc_0202F968             @ 0202F7F4 5b00001a
    tst      r1, #0x80                @ 0202F7F8 800011e3
    beq      loc_0202F844             @ 0202F7FC 1000000a
    mov      r2, #0xfe                @ 0202F800 fe20a0e3
    mov      r1, #0xfd                @ 0202F804 fd10a0e3
    mov      r0, #9                   @ 0202F808 0900a0e3
    strb     r2, [sp, #0x14]          @ 0202F80C 1420cde5
    strb     r1, [sp, #0x15]          @ 0202F810 1510cde5
    strb     r0, [sp, #0x16]          @ 0202F814 1600cde5
    ldrb     r1, [r5, #0x1c]          @ 0202F818 1c10d5e5
    ldrb     r0, [r5, #0x1d]          @ 0202F81C 1d00d5e5
    add      r3, sp, #0x17            @ 0202F820 17308de2
    mov      r2, #7                   @ 0202F824 0720a0e3
    strb     r1, [r3]                 @ 0202F828 0010c3e5
    strb     r0, [r3, #1]             @ 0202F82C 0100c3e5
    ldrb     r1, [r5, #0x1e]          @ 0202F830 1e10d5e5
    ldrb     r0, [r5, #0x1f]          @ 0202F834 1f00d5e5
    strb     r1, [r3, #2]             @ 0202F838 0210c3e5
    strb     r0, [r3, #3]             @ 0202F83C 0300c3e5
    b        loc_0202F9C8             @ 0202F840 600000ea
loc_0202F844:
    ldr      sl, [r5, #0x20]          @ 0202F844 20a095e5
    mov      r1, #0xfe                @ 0202F848 fe10a0e3
    mov      r0, #0xfd                @ 0202F84C fd00a0e3
    strb     r1, [sp, #0x14]          @ 0202F850 1410cde5
    strb     r0, [sp, #0x15]          @ 0202F854 1500cde5
    strb     r4, [sp, #0x16]          @ 0202F858 1640cde5
    lsr      r2, sl, #0x18            @ 0202F85C 2a2ca0e1
    lsr      r1, sl, #8               @ 0202F860 2a14a0e1
    lsl      r3, sl, #8               @ 0202F864 0a34a0e1
    lsl      ip, sl, #0x18            @ 0202F868 0acca0e1
    ldrb     sl, [r5, #0x1c]          @ 0202F86C 1ca0d5e5
    ldrb     lr, [r5, #0x1d]          @ 0202F870 1de0d5e5
    add      r0, sp, #0x17            @ 0202F874 17008de2
    and      r2, r2, #0xff            @ 0202F878 ff2002e2
    and      r1, r1, #0xff00          @ 0202F87C ff1c01e2
    strb     sl, [r0]                 @ 0202F880 00a0c0e5
    strb     lr, [r0, #1]             @ 0202F884 01e0c0e5
    orr      sl, r2, r1               @ 0202F888 01a082e1
    and      r3, r3, #0xff0000        @ 0202F88C ff3803e2
    ldrb     r2, [r5, #0x1e]          @ 0202F890 1e20d5e5
    ldrb     r1, [r5, #0x1f]          @ 0202F894 1f10d5e5
    and      ip, ip, #0xff000000      @ 0202F898 ffc40ce2
    orr      r3, r3, sl               @ 0202F89C 0a3083e1
    orrs     r3, ip, r3               @ 0202F8A0 03309ce1
    str      r3, [sp, #8]             @ 0202F8A4 08308de5
    strb     r2, [r0, #2]             @ 0202F8A8 0220c0e5
    strb     r1, [r0, #3]             @ 0202F8AC 0310c0e5
    add      r0, r4, #7               @ 0202F8B0 070084e2
    beq      loc_0202F8E4             @ 0202F8B4 0a00000a
    add      r4, sp, #8               @ 0202F8B8 08408de2
    ldrb     r3, [r4]                 @ 0202F8BC 0030d4e5
    ldrb     r1, [r4, #1]             @ 0202F8C0 0110d4e5
    ldrb     r2, [r4, #2]             @ 0202F8C4 0220d4e5
    strb     r3, [sb, r0]             @ 0202F8C8 0030c9e7
    add      r3, sb, r0               @ 0202F8CC 003089e0
    strb     r1, [r3, #1]             @ 0202F8D0 0110c3e5
    ldrb     r1, [r4, #3]             @ 0202F8D4 0310d4e5
    strb     r2, [r3, #2]             @ 0202F8D8 0220c3e5
    add      r0, r0, #4               @ 0202F8DC 040080e2
    strb     r1, [r3, #3]             @ 0202F8E0 0310c3e5
loc_0202F8E4:
    ldrb     r1, [r5, #0x14]          @ 0202F8E4 1410d5e5
    tst      r1, #4                   @ 0202F8E8 040011e3
    beq      loc_0202F93C             @ 0202F8EC 1200000a
    ldr      r1, [r6, #0x40]          @ 0202F8F0 401096e5
    mov      r2, #0                   @ 0202F8F4 0020a0e3
    strb     r1, [sb, r0]             @ 0202F8F8 0010c9e7
    cmp      r1, #0                   @ 0202F8FC 000051e3
    add      r0, r0, #1               @ 0202F900 010080e2
    ble      sub_0202F928             @ 0202F904 070000da

@ ======================================================================
@ sub_0202F908  [arm]  addr=0x0202F908 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202F908
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F908:
    .arm
    add      r1, r6, r2               @ 0202F908 021086e0
    ldrb     r1, [r1, #0x2c]          @ 0202F90C 2c10d1e5
    add      r2, r2, #1               @ 0202F910 012082e2
    strb     r1, [sb, r0]             @ 0202F914 0010c9e7
    ldr      r1, [r6, #0x40]          @ 0202F918 401096e5
    add      r0, r0, #1               @ 0202F91C 010080e2
    cmp      r2, r1                   @ 0202F920 010052e1
    blt      sub_0202F908             @ 0202F924 f7ffffba

@ ======================================================================
@ sub_0202F928  [arm]  addr=0x0202F928 size=0x128  category=unknown
@   - References strings: "\basic\\info\" | "\status\"
@   - Contains a loop
@   - Calls: sub_02035434, sub_0202F6A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202F928:
    .arm
    strb     r8, [sb, r0]             @ 0202F928 0080c9e7
    add      r1, r0, #1               @ 0202F92C 011080e2
    strb     r8, [sb, r1]             @ 0202F930 0180c9e7
    add      r2, r0, #2               @ 0202F934 022080e2
    b        loc_0202F9C8             @ 0202F938 220000ea
loc_0202F93C:
    mov      r2, #0xff                @ 0202F93C ff20a0e3
    strb     r2, [sb, r0]             @ 0202F940 0020c9e7
    add      r1, r0, #1               @ 0202F944 011080e2
    strb     r2, [sb, r1]             @ 0202F948 0120c9e7
    add      r1, r0, #2               @ 0202F94C 021080e2
    strb     r2, [sb, r1]             @ 0202F950 0120c9e7
    add      r1, r0, #3               @ 0202F954 031080e2
    mov      r2, #1                   @ 0202F958 0120a0e3
    strb     r2, [sb, r1]             @ 0202F95C 0120c9e7
    add      r2, r0, #4               @ 0202F960 042080e2
    b        loc_0202F9C8             @ 0202F964 170000ea
loc_0202F968:
    tst      r1, #4                   @ 0202F968 040011e3
    add      r4, sp, #0x14            @ 0202F96C 14408de2
    beq      loc_0202F9A4             @ 0202F970 0b00000a
    ldr      r3, [pc, #0xcc]          @ 0202F974 cc309fe5 | string "\basic\\info\"
    mov      r2, #6                   @ 0202F978 0620a0e3
loc_0202F97C:
    ldrb     r0, [r3, #1]             @ 0202F97C 0100d3e5
    ldrb     r1, [r3], #2             @ 0202F980 0210d3e4
    subs     r2, r2, #1               @ 0202F984 012052e2
    strb     r0, [r4, #1]             @ 0202F988 0100c4e5
    strb     r1, [r4], #2             @ 0202F98C 0210c4e4
    bne      loc_0202F97C             @ 0202F990 f9ffff1a
    ldrb     r0, [r3]                 @ 0202F994 0000d3e5
    mov      r2, #0xd                 @ 0202F998 0d20a0e3
    strb     r0, [r4]                 @ 0202F99C 0000c4e5
    b        loc_0202F9C8             @ 0202F9A0 080000ea
loc_0202F9A4:
    ldr      r3, [pc, #0xa0]          @ 0202F9A4 a0309fe5 | string "\status\"
    mov      r2, #4                   @ 0202F9A8 0420a0e3
loc_0202F9AC:
    ldrb     r0, [r3, #1]             @ 0202F9AC 0100d3e5
    ldrb     r1, [r3], #2             @ 0202F9B0 0210d3e4
    subs     r2, r2, #1               @ 0202F9B4 012052e2
    strb     r0, [r4, #1]             @ 0202F9B8 0100c4e5
    strb     r1, [r4], #2             @ 0202F9BC 0210c4e4
    bne      loc_0202F9AC             @ 0202F9C0 f9ffff1a
    mov      r2, #8                   @ 0202F9C4 0820a0e3
loc_0202F9C8:
    ldr      r1, [r5]                 @ 0202F9C8 001095e5
    ldr      r0, [r6, #0x28]          @ 0202F9CC 280096e5
    cmp      r1, r0                   @ 0202F9D0 000051e1
    bne      loc_0202F9F4             @ 0202F9D4 0600001a
    ldrb     r0, [r5, #0x15]          @ 0202F9D8 1500d5e5
    tst      r0, #2                   @ 0202F9DC 020010e3
    ldrne    r0, [r5, #8]             @ 0202F9E0 08009515
    strne    r0, [sp, #0x10]          @ 0202F9E4 10008d15
    ldrhne   r0, [r5, #0xc]           @ 0202F9E8 bc00d511
    strhne   r0, [sp, #0xe]           @ 0202F9EC be00cd11
    bne      loc_0202FA00             @ 0202F9F0 0200001a
loc_0202F9F4:
    str      r1, [sp, #0x10]          @ 0202F9F4 10108de5
    ldrh     r0, [r5, #4]             @ 0202F9F8 b400d5e1
    strh     r0, [sp, #0xe]           @ 0202F9FC be00cde1
loc_0202FA00:
    add      r1, sp, #0xc             @ 0202FA00 0c108de2
    str      r1, [sp]                 @ 0202FA04 00108de5
    mov      r0, #8                   @ 0202FA08 0800a0e3
    str      r0, [sp, #4]             @ 0202FA0C 04008de5
    ldr      r0, [r6, #0x20]          @ 0202FA10 200096e5
    add      r1, sp, #0x14            @ 0202FA14 14108de2
    mov      r3, #0                   @ 0202FA18 0030a0e3
    bl       sub_02035434             @ 0202FA1C 841600eb
    mov      r4, #1                   @ 0202FA20 0140a0e3
loc_0202FA24:
    cmp      r4, #0                   @ 0202FA24 000054e3
    addeq    sp, sp, #0x114           @ 0202FA28 45df8d02
    streq    r7, [r5, #0x1c]          @ 0202FA2C 1c708505
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0202FA30 f887bd08
    mov      r1, r5                   @ 0202FA34 0510a0e1
    add      r0, r6, #8               @ 0202FA38 080086e2
    bl       sub_0202F6A0             @ 0202FA3C 17ffffeb
    add      sp, sp, #0x114           @ 0202FA40 45df8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0202FA44 f887bde8
    .word    0x0214C188          @ 0202FA48 | ptr to string "\basic\\info\"
    .word    0x0214C198          @ 0202FA4C | ptr to string "\status\"

@ ======================================================================
@ sub_0202FA50  [arm]  addr=0x0202FA50 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020358AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202FA50:
    .arm
    push     {r4, r5, r6, lr}         @ 0202FA50 70402de9
    mov      r6, r0                   @ 0202FA54 0060a0e1
    mov      r5, r1                   @ 0202FA58 0150a0e1
    mov      r4, r2                   @ 0202FA5C 0240a0e1
    cmp      r3, #0                   @ 0202FA60 000053e3
    bne      loc_0202FA78             @ 0202FA64 0300001a
    ldr      r0, [pc, #0x50]          @ 0202FA68 50009fe5
    ldr      r0, [r0]                 @ 0202FA6C 000090e5
    cmp      r0, #1                   @ 0202FA70 010050e3
    popne    {r4, r5, r6, pc}         @ 0202FA74 7080bd18
loc_0202FA78:
    bl       thunk_020358AC           @ 0202FA78 8b1700eb
    mov      r0, #2                   @ 0202FA7C 0200a0e3
    ldr      ip, [sp, #0x10]          @ 0202FA80 10c09de5
    .thumb
loc_0202FA84:
    movs     r0, r6                   @ 0202FA84 3000
    .hword   0xE886              @ 0202FA86
    .word    0xE3A02000          @ 0202FA88
    .word    0xE59D3014          @ 0202FA8C
    .word    0xE1A01000          @ 0202FA90
    .word    0xE5862040          @ 0202FA94
    .word    0xE586C044          @ 0202FA98
    .word    0xE5863048          @ 0202FA9C
    .word    0xE5862028          @ 0202FAA0
    .word    0xEB001616          @ 0202FAA4
    .word    0xE5860020          @ 0202FAA8
    .word    0xE2860014          @ 0202FAAC
    .word    0xEBFFFF39          @ 0202FAB0
    .word    0xE2860008          @ 0202FAB4
    .word    0xEBFFFF37          @ 0202FAB8
    .word    0xE8BD8070          @ 0202FABC
    .word    0x021642EC          @ 0202FAC0
    .word    0xE5801028          @ 0202FAC4
    .word    0xE12FFF1E          @ 0202FAC8

@ ======================================================================
@ sub_0202FACC  [arm]  addr=0x0202FACC size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202F79C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202FACC:
    .arm
    push     {r4, lr}                 @ 0202FACC 10402de9
    mov      r4, r0                   @ 0202FAD0 0040a0e1
    add      r0, r4, #0x14            @ 0202FAD4 140084e2
    bl       sub_0202F79C             @ 0202FAD8 2fffffeb
    add      r0, r4, #8               @ 0202FADC 080084e2
    bl       sub_0202F79C             @ 0202FAE0 2dffffeb
    pop      {r4, pc}                 @ 0202FAE4 1080bde8

@ ======================================================================
@ sub_0202FAE8  [arm]  addr=0x0202FAE8 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035318, sub_0202F79C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202FAE8:
    .arm
    push     {r4, lr}                 @ 0202FAE8 10402de9
    mov      r4, r0                   @ 0202FAEC 0040a0e1
    ldr      r0, [r4, #0x20]          @ 0202FAF0 200094e5
    bl       sub_02035318             @ 0202FAF4 071600eb
    mvn      r1, #0                   @ 0202FAF8 0010e0e3
    add      r0, r4, #0x14            @ 0202FAFC 140084e2
    str      r1, [r4, #0x20]          @ 0202FB00 201084e5
    bl       sub_0202F79C             @ 0202FB04 24ffffeb
    add      r0, r4, #8               @ 0202FB08 080084e2
    bl       sub_0202F79C             @ 0202FB0C 22ffffeb
    pop      {r4, pc}                 @ 0202FB10 1080bde8

@ ======================================================================
@ timer_0202FB14  [arm]  addr=0x0202FB14 size=0xB0  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_0202F7B0, sub_0202F6D4, sub_0202F6A0
@   - Called from 0 known site(s)
@ ======================================================================
timer_0202FB14:
    .arm
    push     {r3, lr}                 @ 0202FB14 08402de9
    ldrb     lr, [r1, #0x14]          @ 0202FB18 14e0d1e5
    mov      ip, #0                   @ 0202FB1C 00c0a0e3
    strb     ip, [r1, #0x28]          @ 0202FB20 28c0c1e5
    and      lr, lr, #0x43            @ 0202FB24 43e00ee2
    strb     lr, [r1, #0x14]          @ 0202FB28 14e0c1e5
    str      ip, [r1, #0x20]          @ 0202FB2C 20c081e5
    cmp      r3, #2                   @ 0202FB30 020053e3
    popeq    {r3, pc}                 @ 0202FB34 0880bd08
    cmp      r3, #0                   @ 0202FB38 000053e3
    andeq    ip, lr, #0xff            @ 0202FB3C ffc00e02
    orreq    ip, ip, #4               @ 0202FB40 04c08c03
    strbeq   ip, [r1, #0x14]          @ 0202FB44 14c0c105
    beq      loc_0202FB74             @ 0202FB48 0900000a
    cmp      r3, #1                   @ 0202FB4C 010053e3
    andeq    ip, lr, #0xff            @ 0202FB50 ffc00e02
    orreq    ip, ip, #8               @ 0202FB54 08c08c03
    strbeq   ip, [r1, #0x14]          @ 0202FB58 14c0c105
    beq      loc_0202FB74             @ 0202FB5C 0400000a
    cmp      r3, #2                   @ 0202FB60 020053e3
    popne    {r3, pc}                 @ 0202FB64 0880bd18
    and      ip, lr, #0xff            @ 0202FB68 ffc00ee2
    orr      ip, ip, #0x20            @ 0202FB6C 20c08ce3
    strb     ip, [r1, #0x14]          @ 0202FB70 14c0c1e5
loc_0202FB74:
    ldr      ip, [sp, #8]             @ 0202FB74 08c09de5
    cmp      ip, #0                   @ 0202FB78 00005ce3
    beq      loc_0202FB90             @ 0202FB7C 0300000a
    cmp      r3, #1                   @ 0202FB80 010053e3
    ldrbls   r3, [r1, #0x14]          @ 0202FB84 1430d195
    orrls    r3, r3, #0x80            @ 0202FB88 80308393
    strbls   r3, [r1, #0x14]          @ 0202FB8C 1430c195
loc_0202FB90:
    ldr      ip, [r0, #0x10]          @ 0202FB90 10c090e5
    ldr      r3, [r0, #4]             @ 0202FB94 043090e5
    cmp      ip, r3                   @ 0202FB98 03005ce1
    bge      loc_0202FBA8             @ 0202FB9C 010000aa
    bl       timer_0202F7B0           @ 0202FBA0 02ffffeb
    pop      {r3, pc}                 @ 0202FBA4 0880bde8
loc_0202FBA8:
    cmp      r2, #0                   @ 0202FBA8 000052e3
    add      r0, r0, #0x14            @ 0202FBAC 140080e2
    beq      loc_0202FBBC             @ 0202FBB0 0100000a
    bl       sub_0202F6D4             @ 0202FBB4 c6feffeb
    pop      {r3, pc}                 @ 0202FBB8 0880bde8
loc_0202FBBC:
    bl       sub_0202F6A0             @ 0202FBBC b7feffeb
    pop      {r3, pc}                 @ 0202FBC0 0880bde8

@ ======================================================================
@ sub_0202FBC4  [arm]  addr=0x0202FBC4 size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: timer_0202FD30, sub_020201C0, memcpy_0202F730, timer_0202F7B0, sub_0202FCC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202FBC4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202FBC4 f84f2de9
    mov      r8, r2                   @ 0202FBC8 0280a0e1
    ldrsb    r2, [r8]                 @ 0202FBCC d020d8e1
    mov      sl, r0                   @ 0202FBD0 00a0a0e1
    mov      sb, r1                   @ 0202FBD4 0190a0e1
    mov      r7, r3                   @ 0202FBD8 0370a0e1
    cmp      r2, #0                   @ 0202FBDC 000052e3
    beq      loc_0202FBEC             @ 0202FBE0 0100000a
    cmp      r2, #9                   @ 0202FBE4 090052e3
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202FBE8 f88fbd18
loc_0202FBEC:
    ldrb     r0, [sb, #0x14]          @ 0202FBEC 1400d9e5
    add      r8, r8, #5               @ 0202FBF0 058088e2
    sub      r7, r7, #5               @ 0202FBF4 057047e2
    tst      r0, #0x80                @ 0202FBF8 800010e3
    beq      loc_0202FC50             @ 0202FBFC 1300000a
    and      r0, r0, #0x7f            @ 0202FC00 7f0000e2
    strb     r0, [sb, #0x14]          @ 0202FC04 1400c9e5
    cmp      r7, #0                   @ 0202FC08 000057e3
    ble      timer_0202FD30           @ 0202FC0C 470000da
    mov      r0, r8                   @ 0202FC10 0800a0e1
    bl       sub_020201C0             @ 0202FC14 69c1ffeb
    str      r0, [sb, #0x20]          @ 0202FC18 200089e5
    mov      r1, sb                   @ 0202FC1C 0910a0e1
    add      r0, sl, #8               @ 0202FC20 08008ae2
    bl       memcpy_0202F730          @ 0202FC24 c1feffeb
    mov      r0, sl                   @ 0202FC28 0a00a0e1
    mov      r1, sb                   @ 0202FC2C 0910a0e1
    bl       timer_0202F7B0           @ 0202FC30 defeffeb
    ldr      r3, [sl, #0x48]          @ 0202FC34 48309ae5
    ldr      r4, [sl, #0x44]          @ 0202FC38 44409ae5
    mov      r2, sb                   @ 0202FC3C 0920a0e1
    mov      r0, sl                   @ 0202FC40 0a00a0e1
    mov      r1, #3                   @ 0202FC44 0310a0e3
    blx      r4                       @ 0202FC48 34ff2fe1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202FC4C f88fbde8
loc_0202FC50:
    tst      r0, #4                   @ 0202FC50 040010e3
    beq      loc_0202FCD0             @ 0202FC54 1d00000a
    ldr      r0, [sl, #0x40]          @ 0202FC58 40009ae5
    mov      r4, #0                   @ 0202FC5C 0040a0e3
    cmp      r0, #0                   @ 0202FC60 000050e3
    ble      sub_0202FCC4             @ 0202FC64 160000da
    ldr      fp, [pc, #0x104]         @ 0202FC68 04b19fe5 | ptr 0x0214FC10

@ ======================================================================
@ sub_0202FC6C  [arm]  addr=0x0202FC6C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02031B18, sub_0204DC60, sub_02030208, sub_0202FC6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202FC6C:
    .arm
    mov      r0, r8                   @ 0202FC6C 0800a0e1
    mov      r1, r7                   @ 0202FC70 0710a0e1
    bl       sub_02031B18             @ 0202FC74 a70700eb
    movs     r5, r0                   @ 0202FC78 0050b0e1
    bmi      sub_0202FCC4             @ 0202FC7C 1000004a
    add      r6, sl, r4               @ 0202FC80 04608ae0
    ldrb     r0, [r6, #0x2c]          @ 0202FC84 2c00d6e5
    ldr      r0, [fp, r0, lsl #2]     @ 0202FC88 00019be7
    bl       sub_0204DC60             @ 0202FC8C f37700eb
    cmp      r0, #0                   @ 0202FC90 000050e3
    bne      loc_0202FCAC             @ 0202FC94 0400001a
    ldrb     r1, [r6, #0x2c]          @ 0202FC98 2c10d6e5
    mov      r0, sb                   @ 0202FC9C 0900a0e1
    mov      r2, r8                   @ 0202FCA0 0820a0e1
    ldr      r1, [fp, r1, lsl #2]     @ 0202FCA4 01119be7
    bl       sub_02030208             @ 0202FCA8 560100eb
loc_0202FCAC:
    ldr      r0, [sl, #0x40]          @ 0202FCAC 40009ae5
    add      r4, r4, #1               @ 0202FCB0 014084e2
    cmp      r4, r0                   @ 0202FCB4 000054e1
    add      r8, r8, r5               @ 0202FCB8 058088e0
    sub      r7, r7, r5               @ 0202FCBC 057047e0
    blt      sub_0202FC6C             @ 0202FCC0 e9ffffba

@ ======================================================================
@ sub_0202FCC4  [arm]  addr=0x0202FCC4 size=0x6C  category=unknown
@   - References strings: "splitnum"
@   - Calls: strlen_0201EC70, sub_020307A4, sub_020305B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202FCC4:
    .arm
    ldrb     r0, [sb, #0x14]          @ 0202FCC4 1400d9e5
    orr      r0, r0, #0x41            @ 0202FCC8 410080e3
    b        loc_0202FD2C             @ 0202FCCC 160000ea
loc_0202FCD0:
    ldrsb    r0, [r8]                 @ 0202FCD0 d000d8e1
    cmp      r0, #0                   @ 0202FCD4 000050e3
    beq      loc_0202FD14             @ 0202FCD8 0d00000a
    ldr      r0, [pc, #0x94]          @ 0202FCDC 94009fe5 | string "splitnum"
    mov      r1, r8                   @ 0202FCE0 0810a0e1
    mov      r2, #8                   @ 0202FCE4 0820a0e3
    bl       strlen_0201EC70          @ 0202FCE8 e0bbffeb
    cmp      r0, #0                   @ 0202FCEC 000050e3
    bne      loc_0202FD14             @ 0202FCF0 0700001a
    mov      r0, sb                   @ 0202FCF4 0900a0e1
    mov      r1, r8                   @ 0202FCF8 0810a0e1
    mov      r2, r7                   @ 0202FCFC 0720a0e1
    bl       sub_020307A4             @ 0202FD00 a70200eb
    ldrb     r0, [sb, #0x28]          @ 0202FD04 2800d9e5
    cmp      r0, #0xff                @ 0202FD08 ff0050e3
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202FD0C f88fbd18
    b        loc_0202FD24             @ 0202FD10 030000ea
loc_0202FD14:
    mov      r0, sb                   @ 0202FD14 0900a0e1
    mov      r1, r8                   @ 0202FD18 0810a0e1
    mov      r2, r7                   @ 0202FD1C 0720a0e1
    bl       sub_020305B8             @ 0202FD20 240200eb
loc_0202FD24:
    ldrb     r0, [sb, #0x14]          @ 0202FD24 1400d9e5
    orr      r0, r0, #0x43            @ 0202FD28 430080e3
loc_0202FD2C:
    strb     r0, [sb, #0x14]          @ 0202FD2C 1400c9e5

@ ======================================================================
@ timer_0202FD30  [arm]  addr=0x0202FD30 size=0x4C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_020358B4, memcpy_0202F730
@   - Called from 1 known site(s)
@ ======================================================================
timer_0202FD30:
    .arm
    ldrb     r0, [sb, #0x14]          @ 0202FD30 1400d9e5
    and      r0, r0, #0xf3            @ 0202FD34 f30000e2
    strb     r0, [sb, #0x14]          @ 0202FD38 1400c9e5
    bl       timer_020358B4           @ 0202FD3C dc1600eb
    ldr      r2, [sb, #0x1c]          @ 0202FD40 1c2099e5
    mov      r1, sb                   @ 0202FD44 0910a0e1
    sub      r0, r0, r2               @ 0202FD48 020040e0
    str      r0, [sb, #0x1c]          @ 0202FD4C 1c0089e5
    add      r0, sl, #8               @ 0202FD50 08008ae2
    bl       memcpy_0202F730          @ 0202FD54 75feffeb
    ldr      r3, [sl, #0x48]          @ 0202FD58 48309ae5
    ldr      r4, [sl, #0x44]          @ 0202FD5C 44409ae5
    mov      r0, sl                   @ 0202FD60 0a00a0e1
    mov      r2, sb                   @ 0202FD64 0920a0e1
    mov      r1, #0                   @ 0202FD68 0010a0e3
    blx      r4                       @ 0202FD6C 34ff2fe1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202FD70 f88fbde8
    .word    0x0214FC10          @ 0202FD74
    .word    0x0214C1A4          @ 0202FD78 | ptr to string "splitnum"

@ ======================================================================
@ timer_0202FD7C  [arm]  addr=0x0202FD7C size=0x94  category=timer (inferred)
@   - References strings: "\final\"
@   - Calls: memcpy_0201ECDC, sub_02030528, timer_020358B4, memcpy_0202F730
@   - Called from 1 known site(s)
@ ======================================================================
timer_0202FD7C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0202FD7C f8402de9
    mov      r4, r1                   @ 0202FD80 0140a0e1
    mov      r7, r2                   @ 0202FD84 0270a0e1
    mov      r5, r0                   @ 0202FD88 0050a0e1
    ldr      r1, [pc, #0x78]          @ 0202FD8C 78109fe5 | string "\final\"
    mov      r0, r7                   @ 0202FD90 0700a0e1
    bl       memcpy_0201ECDC          @ 0202FD94 d0bbffeb
    cmp      r0, #0                   @ 0202FD98 000050e3
    mov      r6, #1                   @ 0202FD9C 0160a0e3
    moveq    r6, #0                   @ 0202FDA0 0060a003
    mov      r0, r4                   @ 0202FDA4 0400a0e1
    mov      r1, r7                   @ 0202FDA8 0710a0e1
    bl       sub_02030528             @ 0202FDAC dd0100eb
    cmp      r6, #0                   @ 0202FDB0 000056e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 0202FDB4 f880bd08
    ldrb     r0, [r4, #0x14]          @ 0202FDB8 1400d4e5
    tst      r0, #4                   @ 0202FDBC 040010e3
    orrne    r0, r0, #0x41            @ 0202FDC0 41008013
    orreq    r0, r0, #0x42            @ 0202FDC4 42008003
    and      r0, r0, #0xff            @ 0202FDC8 ff0000e2
    and      r0, r0, #0xf3            @ 0202FDCC f30000e2
    strb     r0, [r4, #0x14]          @ 0202FDD0 1400c4e5
    bl       timer_020358B4           @ 0202FDD4 b61600eb
    ldr      r2, [r4, #0x1c]          @ 0202FDD8 1c2094e5
    mov      r1, r4                   @ 0202FDDC 0410a0e1
    sub      r0, r0, r2               @ 0202FDE0 020040e0
    str      r0, [r4, #0x1c]          @ 0202FDE4 1c0084e5
    add      r0, r5, #8               @ 0202FDE8 080085e2
    bl       memcpy_0202F730          @ 0202FDEC 4ffeffeb
    ldr      r3, [r5, #0x48]          @ 0202FDF0 483095e5
    ldr      ip, [r5, #0x44]          @ 0202FDF4 44c095e5
    mov      r0, r5                   @ 0202FDF8 0500a0e1
    mov      r2, r4                   @ 0202FDFC 0420a0e1
    mov      r1, #0                   @ 0202FE00 0010a0e3
    blx      ip                       @ 0202FE04 3cff2fe1
    pop      {r3, r4, r5, r6, r7, pc} @ 0202FE08 f880bde8
    .word    0x0214C1B0          @ 0202FE0C | ptr to string "\final\"

@ ======================================================================
@ thunk_0202FE10  [arm]  addr=0x0202FE10 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0202FE10:
    .arm
    mov      r0, #1                   @ 0202FE10 0100a0e3
    bx       lr                       @ 0202FE14 1eff2fe1

@ ======================================================================
@ sub_0202FE18  [arm]  addr=0x0202FE18 size=0x18C  category=unknown
@   - Contains a loop
@   - Calls: sub_0203567C, sub_020353F0, thunk_0202FE10, sub_0202FBC4, timer_0202FD7C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202FE18:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 0202FE18 f0432de9
    sub      sp, sp, #0x14            @ 0202FE1C 14d04de2
    sub      sp, sp, #0x800           @ 0202FE20 02db4de2
    movs     r8, r1                   @ 0202FE24 0180b0e1
    mov      r1, #8                   @ 0202FE28 0810a0e3
    mov      sb, r0                   @ 0202FE2C 0090a0e1
    str      r1, [sp, #8]             @ 0202FE30 08108de5
    mov      r7, #0                   @ 0202FE34 0070a0e3
    ldreq    r7, [sb, #0x20]          @ 0202FE38 20709905
    mov      r0, r7                   @ 0202FE3C 0700a0e1
    bl       sub_0203567C             @ 0202FE40 0d1600eb
    cmp      r0, #0                   @ 0202FE44 000050e3
    addeq    sp, sp, #0x14            @ 0202FE48 14d08d02
    addeq    sp, sp, #0x800           @ 0202FE4C 02db8d02
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 0202FE50 f083bd08
loc_0202FE54:
    add      r0, sp, #0xc             @ 0202FE54 0c008de2
    add      r4, sp, #0x14            @ 0202FE58 14408de2
    mov      r6, #0                   @ 0202FE5C 0060a0e3
    str      r0, [sp]                 @ 0202FE60 00008de5
    add      r5, sp, #8               @ 0202FE64 08508de2
    ldr      r2, [pc, #0x130]         @ 0202FE68 30219fe5
    mov      r0, r7                   @ 0202FE6C 0700a0e1
    mov      r1, r4                   @ 0202FE70 0410a0e1
    mov      r3, r6                   @ 0202FE74 0630a0e1
    str      r5, [sp, #4]             @ 0202FE78 04508de5
    bl       sub_020353F0             @ 0202FE7C 5b1500eb
    mov      r5, r0                   @ 0202FE80 0050a0e1
    sub      r0, r6, #1               @ 0202FE84 010046e2
    cmp      r5, r0                   @ 0202FE88 000055e1
    addeq    sp, sp, #0x14            @ 0202FE8C 14d08d02
    addeq    sp, sp, #0x800           @ 0202FE90 02db8d02
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 0202FE94 f083bd08
    strb     r6, [r4, r5]             @ 0202FE98 0560c4e7
    ldr      r6, [sb, #8]             @ 0202FE9C 086099e5
    cmp      r6, #0                   @ 0202FEA0 000056e3
    beq      loc_0202FF84             @ 0202FEA4 3600000a
loc_0202FEA8:
    cmp      r8, #0                   @ 0202FEA8 000058e3
    beq      loc_0202FECC             @ 0202FEAC 0600000a
    ldrb     r0, [r6, #0x15]          @ 0202FEB0 1500d6e5
    tst      r0, #8                   @ 0202FEB4 080010e3
    beq      loc_0202FECC             @ 0202FEB8 0300000a
    ldr      r1, [r6, #0x10]          @ 0202FEBC 101096e5
    ldr      r0, [sp, #0x10]          @ 0202FEC0 10009de5
    cmp      r1, r0                   @ 0202FEC4 000051e1
    beq      loc_0202FF24             @ 0202FEC8 1500000a
loc_0202FECC:
    ldr      r3, [sp, #0x10]          @ 0202FECC 10309de5
    ldr      r2, [r6]                 @ 0202FED0 002096e5
    cmp      r2, r3                   @ 0202FED4 030052e1
    bne      loc_0202FEF4             @ 0202FED8 0500001a
    ldrh     r1, [r6, #4]             @ 0202FEDC b410d6e1
    ldrh     r0, [sp, #0xe]           @ 0202FEE0 be00dde1
    cmp      r1, r0                   @ 0202FEE4 000051e1
    beq      loc_0202FF24             @ 0202FEE8 0d00000a
    cmp      r8, #0                   @ 0202FEEC 000058e3
    bne      loc_0202FF24             @ 0202FEF0 0b00001a
loc_0202FEF4:
    ldr      r0, [sb, #0x28]          @ 0202FEF4 280099e5
    cmp      r2, r0                   @ 0202FEF8 000052e1
    bne      loc_0202FF78             @ 0202FEFC 1d00001a
    ldrb     r0, [r6, #0x15]          @ 0202FF00 1500d6e5
    tst      r0, #2                   @ 0202FF04 020010e3
    beq      loc_0202FF78             @ 0202FF08 1a00000a
    ldr      r0, [r6, #8]             @ 0202FF0C 080096e5
    cmp      r0, r3                   @ 0202FF10 030050e1
    ldrheq   r1, [r6, #0xc]           @ 0202FF14 bc10d601
    ldrheq   r0, [sp, #0xe]           @ 0202FF18 be00dd01
    cmpeq    r1, r0                   @ 0202FF1C 00005101
    bne      loc_0202FF78             @ 0202FF20 1400001a
loc_0202FF24:
    cmp      r8, #0                   @ 0202FF24 000058e3
    beq      loc_0202FF4C             @ 0202FF28 0700000a
    mov      r0, sb                   @ 0202FF2C 0900a0e1
    mov      r1, r6                   @ 0202FF30 0610a0e1
    mov      r2, r4                   @ 0202FF34 0420a0e1
    mov      r3, r5                   @ 0202FF38 0530a0e1
    bl       thunk_0202FE10           @ 0202FF3C b3ffffeb
    cmp      r0, #0                   @ 0202FF40 000050e3
    bne      loc_0202FF84             @ 0202FF44 0e00001a
    b        loc_0202FF78             @ 0202FF48 0a0000ea
loc_0202FF4C:
    ldr      r0, [sb]                 @ 0202FF4C 000099e5
    add      r2, sp, #0x14            @ 0202FF50 14208de2
    cmp      r0, #1                   @ 0202FF54 010050e3
    mov      r0, sb                   @ 0202FF58 0900a0e1
    mov      r1, r6                   @ 0202FF5C 0610a0e1
    mov      r3, r5                   @ 0202FF60 0530a0e1
    bne      loc_0202FF70             @ 0202FF64 0100001a
    bl       sub_0202FBC4             @ 0202FF68 15ffffeb
    b        loc_0202FF84             @ 0202FF6C 040000ea
loc_0202FF70:
    bl       timer_0202FD7C           @ 0202FF70 81ffffeb
    b        loc_0202FF84             @ 0202FF74 020000ea
loc_0202FF78:
    ldr      r6, [r6, #0x24]          @ 0202FF78 246096e5
    cmp      r6, #0                   @ 0202FF7C 000056e3
    bne      loc_0202FEA8             @ 0202FF80 c8ffff1a
loc_0202FF84:
    mov      r0, r7                   @ 0202FF84 0700a0e1
    bl       sub_0203567C             @ 0202FF88 bb1500eb
    cmp      r0, #0                   @ 0202FF8C 000050e3
    bne      loc_0202FE54             @ 0202FF90 afffff1a
    add      sp, sp, #0x14            @ 0202FF94 14d08de2
    add      sp, sp, #0x800           @ 0202FF98 02db8de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0202FF9C f083bde8
    .word    0x000007FF          @ 0202FFA0

@ ======================================================================
@ timer_0202FFA4  [arm]  addr=0x0202FFA4 size=0x90  category=timer (inferred)
@   - Contains a loop
@   - Calls: timer_020358B4, sub_0202F6FC
@   - Called from 1 known site(s)
@ ======================================================================
timer_0202FFA4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0202FFA4 f8402de9
    mov      r6, r0                   @ 0202FFA8 0060a0e1
    bl       timer_020358B4           @ 0202FFAC 401600eb
    ldr      r3, [r6, #8]             @ 0202FFB0 083096e5
    mov      r5, r0                   @ 0202FFB4 0050a0e1
    cmp      r3, #0                   @ 0202FFB8 000053e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 0202FFBC f880bd08
    ldr      r4, [pc, #0x68]          @ 0202FFC0 68409fe5
    mov      r7, #1                   @ 0202FFC4 0170a0e3
loc_0202FFC8:
    ldr      r0, [r3, #0x1c]          @ 0202FFC8 1c0093e5
    add      r0, r0, #0x1c4           @ 0202FFCC 710f80e2
    add      r0, r0, #0x800           @ 0202FFD0 020b80e2
    cmp      r5, r0                   @ 0202FFD4 000055e1
    popls    {r3, r4, r5, r6, r7, pc} @ 0202FFD8 f880bd98
    ldrb     r2, [r3, #0x15]          @ 0202FFDC 1520d3e5
    mov      r0, r6                   @ 0202FFE0 0600a0e1
    mov      r1, r7                   @ 0202FFE4 0710a0e1
    orr      r2, r2, #0x10            @ 0202FFE8 102082e3
    strb     r2, [r3, #0x15]          @ 0202FFEC 1520c3e5
    ldr      r2, [r6, #8]             @ 0202FFF0 082096e5
    str      r4, [r2, #0x1c]          @ 0202FFF4 1c4082e5
    ldr      r3, [r6, #8]             @ 0202FFF8 083096e5
    ldrb     r2, [r3, #0x15]          @ 0202FFFC 1520d3e5
    and      r2, r2, #0xd3            @ 02030000 d32002e2
    strb     r2, [r3, #0x15]          @ 02030004 1520c3e5
    ldr      r2, [r6, #8]             @ 02030008 082096e5
    ldr      r3, [r6, #0x48]          @ 0203000C 483096e5
    ldr      ip, [r6, #0x44]          @ 02030010 44c096e5
    blx      ip                       @ 02030014 3cff2fe1
    add      r0, r6, #8               @ 02030018 080086e2
    bl       sub_0202F6FC             @ 0203001C b6fdffeb
    ldr      r3, [r6, #8]             @ 02030020 083096e5
    cmp      r3, #0                   @ 02030024 000053e3
    bne      loc_0202FFC8             @ 02030028 e6ffff1a
    pop      {r3, r4, r5, r6, r7, pc} @ 0203002C f880bde8
    .word    0x000009C4          @ 02030030

@ ======================================================================
@ timer_02030034  [arm]  addr=0x02030034 size=0x40  category=timer (inferred)
@   - Contains a loop
@   - Calls: sub_0202F6FC, timer_0202F7B0
@   - Called from 1 known site(s)
@ ======================================================================
timer_02030034:
    .arm
    push     {r4, lr}                 @ 02030034 10402de9
    mov      r4, r0                   @ 02030038 0040a0e1
    b        loc_02030054             @ 0203003C 040000ea
loc_02030040:
    add      r0, r4, #0x14            @ 02030040 140084e2
    bl       sub_0202F6FC             @ 02030044 acfdffeb
    mov      r1, r0                   @ 02030048 0010a0e1
    mov      r0, r4                   @ 0203004C 0400a0e1
    bl       timer_0202F7B0           @ 02030050 d6fdffeb
loc_02030054:
    ldr      r1, [r4, #0x10]          @ 02030054 101094e5
    ldr      r0, [r4, #4]             @ 02030058 040094e5
    cmp      r1, r0                   @ 0203005C 000051e1
    popge    {r4, pc}                 @ 02030060 1080bda8
    ldr      r0, [r4, #0x1c]          @ 02030064 1c0094e5
    cmp      r0, #0                   @ 02030068 000050e3
    bgt      loc_02030040             @ 0203006C f3ffffca
    pop      {r4, pc}                 @ 02030070 1080bde8

@ ======================================================================
@ timer_02030074  [arm]  addr=0x02030074 size=0x38  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0202FE18, timer_0202FFA4, sub_020300AC, timer_02030034
@   - Called from 1 known site(s)
@ ======================================================================
timer_02030074:
    .arm
    push     {r4, lr}                 @ 02030074 10402de9
    mov      r4, r0                   @ 02030078 0040a0e1
    ldr      r1, [r4, #0x10]          @ 0203007C 101094e5
    cmp      r1, #0                   @ 02030080 000051e3
    popeq    {r4, pc}                 @ 02030084 1080bd08
    mov      r1, #0                   @ 02030088 0010a0e3
    bl       sub_0202FE18             @ 0203008C 61ffffeb
    mov      r0, r4                   @ 02030090 0400a0e1
    bl       timer_0202FFA4           @ 02030094 c2ffffeb
    ldr      r0, [r4, #0x1c]          @ 02030098 1c0094e5
    cmp      r0, #0                   @ 0203009C 000050e3
    ble      sub_020300AC             @ 020300A0 010000da
    mov      r0, r4                   @ 020300A4 0400a0e1
    bl       timer_02030034           @ 020300A8 e1ffffeb

@ ======================================================================
@ sub_020300AC  [arm]  addr=0x020300AC size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020300AC:
    .arm
    ldr      r0, [r4, #0x10]          @ 020300AC 100094e5
    cmp      r0, #0                   @ 020300B0 000050e3
    popne    {r4, pc}                 @ 020300B4 1080bd18
    ldr      r3, [r4, #0x48]          @ 020300B8 483094e5
    ldr      ip, [r4, #0x44]          @ 020300BC 44c094e5
    mov      r0, r4                   @ 020300C0 0400a0e1
    mov      r1, #2                   @ 020300C4 0210a0e3
    mov      r2, #0                   @ 020300C8 0020a0e3
    blx      ip                       @ 020300CC 3cff2fe1
    pop      {r4, pc}                 @ 020300D0 1080bde8

@ ======================================================================
@ sub_020300D4  [arm]  addr=0x020300D4 size=0x16  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020300D4:
    .arm
    ldr      r3, [r0, #0x40]          @ 020300D4 403090e5
    cmp      r3, #0x14                @ 020300D8 140053e3
    addlt    r2, r3, #1               @ 020300DC 012083b2
    strlt    r2, [r0, #0x40]          @ 020300E0 402080b5
    .thumb
    movs     r3, r0                   @ 020300E4 0300
    sub      sp, #0                   @ 020300E6 80b0
    asrs     r4, r5, #0x20            @ 020300E8 2c10

@ ======================================================================
@ sub_020300EA  [thumb]  addr=0x020300EA size=0x6  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020300EA:
    .thumb
    push     {r6, r7, lr}             @ 020300EA c0b5
    vrhadd.u16 d14, d14, d31            @ 020300EC 1eff2fe1

@ ======================================================================
@ thunk_020300F0  [thumb]  addr=0x020300F0 size=0x60  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020300F0:
    .thumb
    ands     r0, r7                   @ 020300F0 3840
    push.w   {ip, lr}                 @ 020300F2 2de90050
    b        loc_0203043A             @ 020300F6 a0e1
    .word    0xE2850008          @ 020300F8
    .word    0xE1A04001          @ 020300FC
    .word    0xEBFFFD8A          @ 02030100
    .word    0xE3500000          @ 02030104
    .word    0x18BD8038          @ 02030108
    .word    0xE1A01004          @ 0203010C
    .word    0xE2850014          @ 02030110
    .word    0xEBFFFD85          @ 02030114
    .word    0xE8BD8038          @ 02030118
    .word    0xE5900000          @ 0203011C
    .word    0xE59FC000          @ 02030120
    .word    0xE12FFF1C          @ 02030124
    .word    0x02030A34          @ 02030128 | func pointer -> sub_02030A34
    .word    0xE5900000          @ 0203012C
    .word    0xE5911000          @ 02030130
    .word    0xE59FC000          @ 02030134
    .word    0xE12FFF1C          @ 02030138
    .word    0x02022B84          @ 0203013C | func pointer -> thunk_02022B84
    .word    0xE5900000          @ 02030140
    .word    0xE59FC000          @ 02030144
    .word    0xE12FFF1C          @ 02030148
    .word    0x02035FE4          @ 0203014C | func pointer -> sub_02035FE4

@ ======================================================================
@ sub_02030150  [arm]  addr=0x02030150 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02034028
@   - Called from 3 known site(s)
@ ======================================================================
sub_02030150:
    .arm
    push     {r4, lr}                 @ 02030150 10402de9
    sub      sp, sp, #8               @ 02030154 08d04de2
    ldr      r4, [pc, #0x3c]          @ 02030158 3c409fe5
    ldr      r0, [r4, #4]             @ 0203015C 040094e5
    cmp      r0, #0                   @ 02030160 000050e3
    addne    sp, sp, #8               @ 02030164 08d08d12
    popne    {r4, pc}                 @ 02030168 1080bd18
    ldr      r0, [pc, #0x2c]          @ 0203016C 2c009fe5 | ptr 0x0203012C
    ldr      ip, [pc, #0x2c]          @ 02030170 2cc09fe5 | ptr 0x02030140
    str      r0, [sp]                 @ 02030174 00008de5
    ldr      r3, [pc, #0x28]          @ 02030178 28309fe5 | ptr 0x0203011C
    mov      r0, #8                   @ 0203017C 0800a0e3
    mov      r1, #0x64                @ 02030180 6410a0e3
    mov      r2, #2                   @ 02030184 0220a0e3
    str      ip, [sp, #4]             @ 02030188 04c08de5
    bl       sub_02034028             @ 0203018C a50f00eb
    str      r0, [r4, #4]             @ 02030190 040084e5
    add      sp, sp, #8               @ 02030194 08d08de2
    pop      {r4, pc}                 @ 02030198 1080bde8
    .word    0x021641D8          @ 0203019C
    .word    0x0203012C          @ 020301A0
    .word    0x02030140          @ 020301A4
    .word    0x0203011C          @ 020301A8

@ ======================================================================
@ sub_020301AC  [arm]  addr=0x020301AC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020340F0, sub_020340A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020301AC:
    .arm
    push     {r4, lr}                 @ 020301AC 10402de9
    ldr      r4, [pc, #0x28]          @ 020301B0 28409fe5
    ldr      r0, [r4, #4]             @ 020301B4 040094e5
    cmp      r0, #0                   @ 020301B8 000050e3
    popeq    {r4, pc}                 @ 020301BC 1080bd08
    bl       sub_020340F0             @ 020301C0 ca0f00eb
    cmp      r0, #0                   @ 020301C4 000050e3
    popne    {r4, pc}                 @ 020301C8 1080bd18
    ldr      r0, [r4, #4]             @ 020301CC 040094e5
    bl       sub_020340A4             @ 020301D0 b30f00eb
    mov      r0, #0                   @ 020301D4 0000a0e3
    str      r0, [r4, #4]             @ 020301D8 040084e5
    pop      {r4, pc}                 @ 020301DC 1080bde8
    .word    0x021641D8          @ 020301E0

@ ======================================================================
@ sub_020301E4  [arm]  addr=0x020301E4 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020340A4, sub_02035FE4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020301E4:
    .arm
    push     {r4, lr}                 @ 020301E4 10402de9
    ldr      r4, [r0]                 @ 020301E8 004090e5
    ldr      r0, [r4, #0x18]          @ 020301EC 180094e5
    bl       sub_020340A4             @ 020301F0 ab0f00eb
    mov      r1, #0                   @ 020301F4 0010a0e3
    mov      r0, r4                   @ 020301F8 0400a0e1
    str      r1, [r4, #0x18]          @ 020301FC 181084e5
    bl       sub_02035FE4             @ 02030200 771700eb
    pop      {r4, pc}                 @ 02030204 1080bde8

@ ======================================================================
@ sub_02030208  [arm]  addr=0x02030208 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02031A50, sub_0203413C, sub_02035E3C
@   - Called from 7 known site(s)
@ ======================================================================
sub_02030208:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02030208 f8402de9
    sub      sp, sp, #0x10            @ 0203020C 10d04de2
    mov      r4, #0                   @ 02030210 0040a0e3
    mov      r7, r0                   @ 02030214 0070a0e1
    mov      r5, r2                   @ 02030218 0250a0e1
    mov      r0, r4                   @ 0203021C 0400a0e1
    mov      r6, r1                   @ 02030220 0160a0e1
    bl       sub_02031A50             @ 02030224 090600eb
    str      r0, [sp, #8]             @ 02030228 08008de5
    mov      r0, r4                   @ 0203022C 0400a0e1
    mov      r1, r5                   @ 02030230 0510a0e1
    bl       sub_02031A50             @ 02030234 050600eb
    str      r0, [sp, #0xc]           @ 02030238 0c008de5
    ldr      r0, [r7, #0x18]          @ 0203023C 180097e5
    add      r1, sp, #8               @ 02030240 08108de2
    bl       sub_0203413C             @ 02030244 bc0f00eb
    mov      r0, #4                   @ 02030248 0400a0e3
    str      r6, [sp]                 @ 0203024C 00608de5
    ldr      r3, [pc, #0x14]          @ 02030250 14309fe5 | ptr 0x0214C1D0
    mov      r1, r0                   @ 02030254 0010a0e1
    mov      r2, #0x10                @ 02030258 1020a0e3
    str      r5, [sp, #4]             @ 0203025C 04508de5
    bl       sub_02035E3C             @ 02030260 f51600eb
    add      sp, sp, #0x10            @ 02030264 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02030268 f880bde8
    .word    0x0214C1D0          @ 0203026C

@ ======================================================================
@ sub_02030270  [arm]  addr=0x02030270 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02004F4C, sub_02030208
@   - Called from 2 known site(s)
@ ======================================================================
sub_02030270:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 02030270 78402de9
    sub      sp, sp, #0x14            @ 02030274 14d04de2
    mov      r5, r1                   @ 02030278 0150a0e1
    add      r4, sp, #0               @ 0203027C 00408de2
    mov      r6, r0                   @ 02030280 0060a0e1
    ldr      r1, [pc, #0x1c]          @ 02030284 1c109fe5 | ptr 0x0214C1F4
    mov      r0, r4                   @ 02030288 0400a0e1
    bl       sub_02004F4C             @ 0203028C 2e53ffeb
    mov      r0, r6                   @ 02030290 0600a0e1
    mov      r1, r5                   @ 02030294 0510a0e1
    mov      r2, r4                   @ 02030298 0420a0e1
    bl       sub_02030208             @ 0203029C d9ffffeb
    add      sp, sp, #0x14            @ 020302A0 14d08de2
    pop      {r3, r4, r5, r6, pc}     @ 020302A4 7880bde8
    .word    0x0214C1F4          @ 020302A8

@ ======================================================================
@ sub_020302AC  [arm]  addr=0x020302AC size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0203421C, strlen_0201E9F8
@   - Called from 4 known site(s)
@ ======================================================================
sub_020302AC:
    .arm
    push     {r3, r4, r5, lr}         @ 020302AC 38402de9
    sub      sp, sp, #8               @ 020302B0 08d04de2
    cmp      r0, #0                   @ 020302B4 000050e3
    mov      r5, r2                   @ 020302B8 0250a0e1
    addeq    sp, sp, #8               @ 020302BC 08d08d02
    moveq    r0, #0                   @ 020302C0 0000a003
    popeq    {r3, r4, r5, pc}         @ 020302C4 3880bd08
    str      r1, [sp]                 @ 020302C8 00108de5
    ldr      r0, [r0, #0x18]          @ 020302CC 180090e5
    add      r1, sp, #0               @ 020302D0 00108de2
    bl       sub_0203421C             @ 020302D4 d00f00eb
    cmp      r0, #0                   @ 020302D8 000050e3
    beq      loc_020302F4             @ 020302DC 0400000a
    ldr      r4, [r0, #4]             @ 020302E0 044090e5
    mov      r0, r4                   @ 020302E4 0400a0e1
    bl       strlen_0201E9F8          @ 020302E8 c2b9ffeb
    cmp      r0, #0                   @ 020302EC 000050e3
    bne      loc_02030300             @ 020302F0 0200001a
loc_020302F4:
    add      sp, sp, #8               @ 020302F4 08d08de2
    mov      r0, r5                   @ 020302F8 0500a0e1
    pop      {r3, r4, r5, pc}         @ 020302FC 3880bde8
loc_02030300:
    mov      r0, r4                   @ 02030300 0400a0e1
    add      sp, sp, #8               @ 02030304 08d08de2
    pop      {r3, r4, r5, pc}         @ 02030308 3880bde8

@ ======================================================================
@ sub_0203030C  [arm]  addr=0x0203030C size=0x98  category=unknown
@   - References strings: "ping"
@   - Calls: sub_0201EB5C, thunk_02030AE4, sub_020302AC, sub_020201C0
@   - Called from 7 known site(s)
@ ======================================================================
sub_0203030C:
    .arm
    push     {r4, r5, r6, lr}         @ 0203030C 70402de9
    movs     r6, r0                   @ 02030310 0060b0e1
    mov      r4, r2                   @ 02030314 0240a0e1
    mov      r5, r1                   @ 02030318 0150a0e1
    moveq    r0, r4                   @ 0203031C 0400a001
    popeq    {r4, r5, r6, pc}         @ 02030320 7080bd08
    ldr      r1, [pc, #0x70]          @ 02030324 70109fe5 | string "ping"
    mov      r0, r5                   @ 02030328 0500a0e1
    bl       sub_0201EB5C             @ 0203032C 0abaffeb
    cmp      r0, #0                   @ 02030330 000050e3
    mov      r0, r6                   @ 02030334 0600a0e1
    bne      loc_02030344             @ 02030338 0100001a
    bl       thunk_02030AE4           @ 0203033C e80100eb
    pop      {r4, r5, r6, pc}         @ 02030340 7080bde8
loc_02030344:
    mov      r1, r5                   @ 02030344 0510a0e1
    mov      r2, #0                   @ 02030348 0020a0e3
    bl       sub_020302AC             @ 0203034C d6ffffeb
    cmp      r0, #0                   @ 02030350 000050e3
    moveq    r0, r4                   @ 02030354 0400a001
    popeq    {r4, r5, r6, pc}         @ 02030358 7080bd08
    ldrsb    r1, [r0]                 @ 0203035C d010d0e1
    cmp      r1, #0x2d                @ 02030360 2d0051e3
    movne    r1, r0                   @ 02030364 0010a011
    addeq    r1, r0, #1               @ 02030368 01108002
    ldrb     r2, [r1]                 @ 0203036C 0020d1e5
    cmp      r2, #0x80                @ 02030370 800052e3
    movhs    r1, #0                   @ 02030374 0010a023
    ldrlo    r1, [pc, #0x20]          @ 02030378 20109f35 | ptr 0x0211BE08
    lsllo    r2, r2, #1               @ 0203037C 8220a031
    ldrhlo   r1, [r1, r2]             @ 02030380 b2109131
    andlo    r1, r1, #8               @ 02030384 08100132
    cmp      r1, #0                   @ 02030388 000051e3
    moveq    r0, r4                   @ 0203038C 0400a001
    popeq    {r4, r5, r6, pc}         @ 02030390 7080bd08
    bl       sub_020201C0             @ 02030394 89bfffeb
    pop      {r4, r5, r6, pc}         @ 02030398 7080bde8
    .word    0x0214C1F8          @ 0203039C | ptr to string "ping"
    .word    0x0211BE08          @ 020303A0

@ ======================================================================
@ sub_020303A4  [arm]  addr=0x020303A4 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020302AC, thunk_0201FCE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020303A4:
    .arm
    push     {r3, r4, r5, lr}         @ 020303A4 38402de9
    mov      r5, r2                   @ 020303A8 0250a0e1
    mov      r2, #0                   @ 020303AC 0020a0e3
    mov      r4, r3                   @ 020303B0 0340a0e1
    bl       sub_020302AC             @ 020303B4 bcffffeb
    cmp      r0, #0                   @ 020303B8 000050e3
    beq      loc_020303CC             @ 020303BC 0200000a
    bl       thunk_0201FCE8           @ 020303C0 48beffeb
    mov      r5, r0                   @ 020303C4 0050a0e1
    mov      r4, r1                   @ 020303C8 0140a0e1
loc_020303CC:
    mov      r0, r5                   @ 020303CC 0500a0e1
    mov      r1, r4                   @ 020303D0 0410a0e1
    pop      {r3, r4, r5, pc}         @ 020303D4 3880bde8

@ ======================================================================
@ thunk_020303D8  [arm]  addr=0x020303D8 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 4 known site(s)
@ ======================================================================
thunk_020303D8:
    .arm
    ldr      r0, [r0]                 @ 020303D8 000090e5
    bx       lr                       @ 020303DC 1eff2fe1

@ ======================================================================
@ sub_020303E0  [arm]  addr=0x020303E0 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020303E0:
    .arm
    ldrh     r0, [r0, #4]             @ 020303E0 b400d0e1
    asr      r1, r0, #8               @ 020303E4 4014a0e1
    lsl      r0, r0, #8               @ 020303E8 0004a0e1
    and      r1, r1, #0xff            @ 020303EC ff1001e2
    and      r0, r0, #0xff00          @ 020303F0 ff0c00e2
    orr      r0, r1, r0               @ 020303F4 000081e1
    lsl      r0, r0, #0x10            @ 020303F8 0008a0e1
    lsr      r0, r0, #0x10            @ 020303FC 2008a0e1
    bx       lr                       @ 02030400 1eff2fe1

@ ======================================================================
@ thunk_02030404  [arm]  addr=0x02030404 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02030404:
    .arm
    ldrh     r0, [r0, #4]             @ 02030404 b400d0e1
    bx       lr                       @ 02030408 1eff2fe1

@ ======================================================================
@ sub_0203040C  [arm]  addr=0x0203040C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0203040C:
    .arm
    ldrb     r0, [r0, #0x15]          @ 0203040C 1500d0e5
    and      r0, r0, #2               @ 02030410 020000e2
    cmp      r0, #2                   @ 02030414 020050e3
    moveq    r0, #1                   @ 02030418 0100a003
    movne    r0, #0                   @ 0203041C 0000a013
    bx       lr                       @ 02030420 1eff2fe1

@ ======================================================================
@ thunk_02030424  [arm]  addr=0x02030424 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02030424:
    .arm
    ldr      r0, [r0, #8]             @ 02030424 080090e5
    bx       lr                       @ 02030428 1eff2fe1

@ ======================================================================
@ sub_0203042C  [arm]  addr=0x0203042C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0203042C:
    .arm
    ldrh     r0, [r0, #0xc]           @ 0203042C bc00d0e1
    asr      r1, r0, #8               @ 02030430 4014a0e1
    lsl      r0, r0, #8               @ 02030434 0004a0e1
    and      r1, r1, #0xff            @ 02030438 ff1001e2
    and      r0, r0, #0xff00          @ 0203043C ff0c00e2
    orr      r0, r1, r0               @ 02030440 000081e1
    lsl      r0, r0, #0x10            @ 02030444 0008a0e1
    lsr      r0, r0, #0x10            @ 02030448 2008a0e1
    bx       lr                       @ 0203044C 1eff2fe1

@ ======================================================================
@ thunk_02030450  [arm]  addr=0x02030450 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02030450:
    .arm
    str      r1, [r0, #0x24]          @ 02030450 241080e5
    bx       lr                       @ 02030454 1eff2fe1

@ ======================================================================
@ thunk_02030458  [arm]  addr=0x02030458 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02030458:
    .arm
    ldr      r0, [r0, #0x24]          @ 02030458 240090e5
    bx       lr                       @ 0203045C 1eff2fe1

@ ======================================================================
@ sub_02030460  [arm]  addr=0x02030460 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02030460:
    .arm
    push     {r4, r5, r6, lr}         @ 02030460 70402de9
    sub      sp, sp, #8               @ 02030464 08d04de2
    ldr      r1, [pc, #0x4c]          @ 02030468 4c109fe5 | ptr 0x0214C1C0
    add      r4, sp, #0               @ 0203046C 00408de2
    ldr      r2, [r1]                 @ 02030470 002091e5
    ldr      r1, [r1, #4]             @ 02030474 041091e5
    mov      r6, r0                   @ 02030478 0060a0e1
    str      r2, [sp]                 @ 0203047C 00208de5
    str      r1, [sp, #4]             @ 02030480 04108de5
    mov      r5, #0                   @ 02030484 0050a0e3

@ ======================================================================
@ sub_02030488  [arm]  addr=0x02030488 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201EB5C, sub_02030488
@   - Called from 1 known site(s)
@ ======================================================================
sub_02030488:
    .arm
    ldr      r1, [r4, r5, lsl #2]     @ 02030488 051194e7
    mov      r0, r6                   @ 0203048C 0600a0e1
    bl       sub_0201EB5C             @ 02030490 b1b9ffeb
    cmp      r0, #0                   @ 02030494 000050e3
    addeq    sp, sp, #8               @ 02030498 08d08d02
    moveq    r0, #0                   @ 0203049C 0000a003
    popeq    {r4, r5, r6, pc}         @ 020304A0 7080bd08
    add      r5, r5, #1               @ 020304A4 015085e2
    cmp      r5, #2                   @ 020304A8 020055e3
    blo      sub_02030488             @ 020304AC f5ffff3a
    mov      r0, #1                   @ 020304B0 0100a0e3
    add      sp, sp, #8               @ 020304B4 08d08de2
    pop      {r4, r5, r6, pc}         @ 020304B8 7080bde8
    .word    0x0214C1C0          @ 020304BC

@ ======================================================================
@ memcpy_020304C0  [arm]  addr=0x020304C0 size=0x68  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_020304C0:
    .arm
    cmp      r0, #0                   @ 020304C0 000050e3
    ldrne    r2, [pc, #0x58]          @ 020304C4 58209f15
    strne    r0, [r2]                 @ 020304C8 00008215
    ldr      r2, [pc, #0x50]          @ 020304CC 50209fe5
    ldr      r0, [r2]                 @ 020304D0 000092e5
    mov      ip, r0                   @ 020304D4 00c0a0e1
    b        loc_020304E4             @ 020304D8 010000ea
loc_020304DC:
    add      ip, ip, #1               @ 020304DC 01c08ce2
    str      ip, [r2]                 @ 020304E0 00c082e5
loc_020304E4:
    ldrsb    r3, [ip]                 @ 020304E4 d030dce1
    cmp      r3, #0                   @ 020304E8 000053e3
    beq      loc_020304F8             @ 020304EC 0100000a
    cmp      r3, r1                   @ 020304F0 010053e1
    bne      loc_020304DC             @ 020304F4 f8ffff1a
loc_020304F8:
    cmp      ip, r0                   @ 020304F8 00005ce1
    moveq    r0, #0                   @ 020304FC 0000a003
    cmp      r3, #0                   @ 02030500 000053e3
    bxeq     lr                       @ 02030504 1eff2f01
    ldr      r1, [pc, #0x14]          @ 02030508 14109fe5
    mov      r2, #0                   @ 0203050C 0020a0e3
    ldr      r3, [r1]                 @ 02030510 003091e5
    strb     r2, [ip]                 @ 02030514 0020cce5
    add      r2, r3, #1               @ 02030518 012083e2
    str      r2, [r1]                 @ 0203051C 002081e5
    bx       lr                       @ 02030520 1eff2fe1
    .word    0x021641D8          @ 02030524

@ ======================================================================
@ sub_02030528  [arm]  addr=0x02030528 size=0x90  category=unknown
@   - Contains a loop
@   - Calls: memcpy_020304C0, sub_02030460, sub_0204DC60, sub_02030208
@   - Called from 1 known site(s)
@ ======================================================================
sub_02030528:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02030528 f84f2de9
    mov      sl, r0                   @ 0203052C 00a0a0e1
    add      r0, r1, #1               @ 02030530 010081e2
    mov      r1, #0x5c                @ 02030534 5c10a0e3
    bl       memcpy_020304C0          @ 02030538 e0ffffeb
    movs     r8, r0                   @ 0203053C 0080b0e1
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02030540 f88fbd08
    mov      r4, #0                   @ 02030544 0040a0e3
    mov      fp, #0x5c                @ 02030548 5cb0a0e3
    ldr      r5, [pc, #0x60]          @ 0203054C 60509fe5 | ptr 0x0214C200
    mov      r7, r4                   @ 02030550 0470a0e1
    mov      r6, fp                   @ 02030554 0b60a0e1
loc_02030558:
    mov      r0, r7                   @ 02030558 0700a0e1
    mov      r1, r6                   @ 0203055C 0610a0e1
    bl       memcpy_020304C0          @ 02030560 d6ffffeb
    movs     sb, r0                   @ 02030564 0090b0e1
    mov      r0, r8                   @ 02030568 0800a0e1
    moveq    sb, r5                   @ 0203056C 0590a001
    bl       sub_02030460             @ 02030570 baffffeb
    cmp      r0, #0                   @ 02030574 000050e3
    beq      loc_0203059C             @ 02030578 0700000a
    mov      r0, r8                   @ 0203057C 0800a0e1
    bl       sub_0204DC60             @ 02030580 b67500eb
    cmp      r0, #0                   @ 02030584 000050e3
    bne      loc_0203059C             @ 02030588 0300001a
    mov      r0, sl                   @ 0203058C 0a00a0e1
    mov      r1, r8                   @ 02030590 0810a0e1
    mov      r2, sb                   @ 02030594 0920a0e1
    bl       sub_02030208             @ 02030598 1affffeb
loc_0203059C:
    mov      r0, r4                   @ 0203059C 0400a0e1
    mov      r1, fp                   @ 020305A0 0b10a0e1
    bl       memcpy_020304C0          @ 020305A4 c5ffffeb
    movs     r8, r0                   @ 020305A8 0080b0e1
    bne      loc_02030558             @ 020305AC e9ffff1a
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020305B0 f88fbde8
    .word    0x0214C200          @ 020305B4

@ ======================================================================
@ sub_020305B8  [arm]  addr=0x020305B8 size=0xA4  category=unknown
@   - Contains a loop
@   - Calls: sub_02031B18, sub_0204DC60, sub_02030208
@   - Called from 1 known site(s)
@ ======================================================================
sub_020305B8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020305B8 f84f2de9
    sub      sp, sp, #0x90            @ 020305BC 90d04de2
    mov      sl, r1                   @ 020305C0 01a0a0e1
    ldrsb    r1, [sl]                 @ 020305C4 d010dae1
    mov      fp, r0                   @ 020305C8 00b0a0e1
    mov      sb, r2                   @ 020305CC 0290a0e1
    cmp      r1, #0                   @ 020305D0 000051e3
    beq      loc_0203064C             @ 020305D4 1c00000a
loc_020305D8:
    mov      r0, sl                   @ 020305D8 0a00a0e1
    mov      r1, sb                   @ 020305DC 0910a0e1
    bl       sub_02031B18             @ 020305E0 4c0500eb
    cmp      r0, #0                   @ 020305E4 000050e3
    addlt    sp, sp, #0x90            @ 020305E8 90d08db2
    poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020305EC f88fbdb8
    mov      r4, sl                   @ 020305F0 0a40a0e1
    sub      sb, sb, r0               @ 020305F4 009049e0
    add      sl, sl, r0               @ 020305F8 00a08ae0
    mov      r0, sl                   @ 020305FC 0a00a0e1
    mov      r1, sb                   @ 02030600 0910a0e1
    bl       sub_02031B18             @ 02030604 430500eb
    cmp      r0, #0                   @ 02030608 000050e3
    addlt    sp, sp, #0x90            @ 0203060C 90d08db2
    poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02030610 f88fbdb8
    mov      r5, sl                   @ 02030614 0a50a0e1
    add      sl, sl, r0               @ 02030618 00a08ae0
    sub      sb, sb, r0               @ 0203061C 009049e0
    mov      r0, r4                   @ 02030620 0400a0e1
    bl       sub_0204DC60             @ 02030624 8d7500eb
    cmp      r0, #0                   @ 02030628 000050e3
    bne      loc_02030640             @ 0203062C 0300001a
    mov      r0, fp                   @ 02030630 0b00a0e1
    mov      r1, r4                   @ 02030634 0410a0e1
    mov      r2, r5                   @ 02030638 0520a0e1
    bl       sub_02030208             @ 0203063C f1feffeb
loc_02030640:
    ldrsb    r0, [sl]                 @ 02030640 d000dae1
    cmp      r0, #0                   @ 02030644 000050e3
    bne      loc_020305D8             @ 02030648 e2ffff1a
loc_0203064C:
    mov      r0, #0                   @ 0203064C 0000a0e3
    add      sl, sl, #1               @ 02030650 01a08ae2
    sub      sb, sb, #1               @ 02030654 019049e2
    str      r0, [sp]                 @ 02030658 00008de5

@ ======================================================================
@ sub_0203065C  [arm]  addr=0x0203065C size=0xA8  category=unknown
@   - Contains a loop
@   - Calls: sub_02031B18, sub_02030784
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203065C:
    .arm
    cmp      sb, #2                   @ 0203065C 020059e3
    addlt    sp, sp, #0x90            @ 02030660 90d08db2
    poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02030664 f88fbdb8
    ldrb     r0, [sl, #1]             @ 02030668 0100dae5
    ldrb     r1, [sl]                 @ 0203066C 0010dae5
    add      r2, sp, #0xc             @ 02030670 0c208de2
    strb     r0, [r2, #1]             @ 02030674 0100c2e5
    strb     r1, [r2]                 @ 02030678 0010c2e5
    ldrh     r1, [sp, #0xc]           @ 0203067C bc10dde1
    ldrsb    r0, [sl, #2]!            @ 02030680 d200fae1
    str      sl, [sp, #4]             @ 02030684 04a08de5
    asr      r2, r1, #8               @ 02030688 4124a0e1
    lsl      r1, r1, #8               @ 0203068C 0114a0e1
    and      r2, r2, #0xff            @ 02030690 ff2002e2
    and      r1, r1, #0xff00          @ 02030694 ff1c01e2
    orr      r1, r2, r1               @ 02030698 011082e1
    strh     r1, [sp, #0xc]           @ 0203069C bc10cde1
    cmp      r0, #0                   @ 020306A0 000050e3
    sub      sb, sb, #2               @ 020306A4 029049e2
    mov      r5, #0                   @ 020306A8 0050a0e3
    beq      loc_020306E8             @ 020306AC 0d00000a
loc_020306B0:
    mov      r0, sl                   @ 020306B0 0a00a0e1
    mov      r1, sb                   @ 020306B4 0910a0e1
    bl       sub_02031B18             @ 020306B8 160500eb
    cmp      r0, #0                   @ 020306BC 000050e3
    addlt    sp, sp, #0x90            @ 020306C0 90d08db2
    poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020306C4 f88fbdb8
    cmp      r0, #0x64                @ 020306C8 640050e3
    addgt    sp, sp, #0x90            @ 020306CC 90d08dc2
    popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020306D0 f88fbdc8
    ldrsb    r1, [sl, r0]!            @ 020306D4 d010bae1
    add      r5, r5, #1               @ 020306D8 015085e2
    sub      sb, sb, r0               @ 020306DC 009049e0
    cmp      r1, #0                   @ 020306E0 000051e3
    bne      loc_020306B0             @ 020306E4 f1ffff1a
loc_020306E8:
    ldrh     r0, [sp, #0xc]           @ 020306E8 bc00dde1
    add      sl, sl, #1               @ 020306EC 01a08ae2
    sub      sb, sb, #1               @ 020306F0 019049e2
    str      r0, [sp, #8]             @ 020306F4 08008de5
    cmp      r0, #0                   @ 020306F8 000050e3
    mov      r6, #0                   @ 020306FC 0060a0e3
    ble      sub_02030784             @ 02030700 1f0000da

@ ======================================================================
@ format_02030704  [arm]  addr=0x02030704 size=0x70  category=format
@   - References strings: "%s%d"
@   - Calls: format_02030774, sub_02031B18, sub_02004F4C, sub_02030208
@   - Called from 1 known site(s)
@ ======================================================================
format_02030704:
    .arm
    ldr      r8, [sp, #4]             @ 02030704 04809de5
    mov      r7, #0                   @ 02030708 0070a0e3
    cmp      r5, #0                   @ 0203070C 000055e3
    ble      format_02030774          @ 02030710 170000da
    mov      r0, sl                   @ 02030714 0a00a0e1
    mov      r1, sb                   @ 02030718 0910a0e1
    bl       sub_02031B18             @ 0203071C fd0400eb
    movs     r4, r0                   @ 02030720 0040b0e1
    addmi    sp, sp, #0x90            @ 02030724 90d08d42
    popmi    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02030728 f88fbd48
    ldr      r1, [pc, #0x6c]          @ 0203072C 6c109fe5 | string "%s%d"
    add      r0, sp, #0xe             @ 02030730 0e008de2
    mov      r2, r8                   @ 02030734 0820a0e1
    mov      r3, r6                   @ 02030738 0630a0e1
    bl       sub_02004F4C             @ 0203073C 0252ffeb
    mov      r0, fp                   @ 02030740 0b00a0e1
    add      r1, sp, #0xe             @ 02030744 0e108de2
    mov      r2, sl                   @ 02030748 0a20a0e1
    bl       sub_02030208             @ 0203074C adfeffeb
    mov      r0, r8                   @ 02030750 0800a0e1
    .thumb
loc_02030754:
    adr      r0, #0x10                @ 02030754 04a0
    b        loc_0203086E             @ 02030756 8ae0
    .word    0xE0499004          @ 02030758
    .word    0xEBFFB8A5          @ 0203075C
    .word    0xE2800001          @ 02030760
    .word    0xE2877001          @ 02030764
    .word    0xE0888000          @ 02030768
    .word    0xE1570005          @ 0203076C
    .word    0xBAFFFFE7          @ 02030770

@ ======================================================================
@ format_02030774  [arm]  addr=0x02030774 size=0x10  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02030704
@   - Called from 1 known site(s)
@ ======================================================================
format_02030774:
    .arm
    ldr      r0, [sp, #8]             @ 02030774 08009de5
    add      r6, r6, #1               @ 02030778 016086e2
    cmp      r6, r0                   @ 0203077C 000056e1
    blt      format_02030704          @ 02030780 dfffffba

@ ======================================================================
@ sub_02030784  [arm]  addr=0x02030784 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0203065C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02030784:
    .arm
    ldr      r0, [sp]                 @ 02030784 00009de5
    add      r0, r0, #1               @ 02030788 010080e2
    str      r0, [sp]                 @ 0203078C 00008de5
    cmp      r0, #2                   @ 02030790 020050e3
    blt      sub_0203065C             @ 02030794 b0ffffba
    add      sp, sp, #0x90            @ 02030798 90d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203079C f88fbde8
    .word    0x0214C204          @ 020307A0 | ptr to string "%s%d"

@ ======================================================================
@ sub_020307A4  [arm]  addr=0x020307A4 size=0x290  category=unknown
@   - References strings: "splitnum"
@   - Calls: sub_02031B18, strlen_0201E9F8, thunk_02022B78
@   - Called from 1 known site(s)
@ ======================================================================
sub_020307A4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020307A4 f84f2de9
    sub      sp, sp, #0x88            @ 020307A8 88d04de2
    mov      sb, r1                   @ 020307AC 0190a0e1
    ldrsb    r1, [sb]                 @ 020307B0 d010d9e1
    mov      sl, r0                   @ 020307B4 00a0a0e1
    mov      r8, r2                   @ 020307B8 0280a0e1
    cmp      r1, #0                   @ 020307BC 000051e3
    mov      r4, #0                   @ 020307C0 0040a0e3
    addeq    sp, sp, #0x88            @ 020307C4 88d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020307C8 f88fbd08
    mov      r0, sb                   @ 020307CC 0900a0e1
    mov      r1, r8                   @ 020307D0 0810a0e1
    bl       sub_02031B18             @ 020307D4 cf0400eb
    cmp      r0, #0                   @ 020307D8 000050e3
    addlt    sp, sp, #0x88            @ 020307DC 88d08db2
    poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020307E0 f88fbdb8
    ldr      r5, [pc, #0x238]         @ 020307E4 38529fe5 | string "splitnum"
    mov      r6, sb                   @ 020307E8 0960a0e1
    add      sb, sb, r0               @ 020307EC 009089e0
    sub      r8, r8, r0               @ 020307F0 008048e0
    mov      r0, r5                   @ 020307F4 0500a0e1
    bl       strlen_0201E9F8          @ 020307F8 7eb8ffeb
    mov      r2, r0                   @ 020307FC 0020a0e1
    mov      r0, r5                   @ 02030800 0500a0e1
    mov      r1, r6                   @ 02030804 0610a0e1
    bl       thunk_02022B78           @ 02030808 dac8ffeb
    cmp      r0, #0                   @ 0203080C 000050e3
    addne    sp, sp, #0x88            @ 02030810 88d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02030814 f88fbd18
    cmp      r8, #1                   @ 02030818 010058e3
    addlt    sp, sp, #0x88            @ 0203081C 88d08db2
    poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02030820 f88fbdb8
    ldrb     r1, [sb], #1             @ 02030824 0110d9e4
    sub      r8, r8, #1               @ 02030828 018048e2
    and      r0, r1, #0x80            @ 0203082C 800001e2
    cmp      r0, #0x80                @ 02030830 800050e3
    eoreq    r1, r1, #0x80            @ 02030834 80102102
    moveq    r4, #1                   @ 02030838 0140a003
    cmp      r1, #7                   @ 0203083C 070051e3
    .thumb
loc_02030840:
    beq      loc_02030754             @ 02030840 88d0
    strh     r5, [r1, #0x14]          @ 02030842 8d82
    ldrh     r0, [r7, #0x3e]          @ 02030844 f88f
    ldrh     r5, [r7, #4]             @ 02030846 bd88
    movs     r1, r0                   @ 02030848 0100
    b        loc_02030EF6             @ 0203084A 54e3
    .word    0x03A000FF          @ 0203084C
    .word    0x01A00110          @ 02030850
    .word    0x01A00C00          @ 02030854
    .word    0x01A00C40          @ 02030858
    .word    0x13A00001          @ 0203085C
    .word    0x11A00110          @ 02030860
    .word    0xE3580001          @ 02030864
    .word    0xA3580000          @ 02030868
    .hword   0x1028              @ 0203086C
loc_0203086E:
    b        loc_02030426             @ 0203086E dae5
    .word    0xE20000FF          @ 02030870
    .word    0xD28DD088          @ 02030874
    .word    0xE1810000          @ 02030878
    .word    0xE5CA0028          @ 0203087C
    .word    0xD8BD8FF8          @ 02030880
    .word    0xE0D900D1          @ 02030884
    .word    0xE2488001          @ 02030888
    .word    0xE58D0004          @ 0203088C
    .word    0xE3500000          @ 02030890
    .word    0xBA000001          @ 02030894
    .word    0xE3500002          @ 02030898
    .word    0xDA000008          @ 0203089C
    .word    0xE59D4004          @ 020308A0
    .word    0xE59F317C          @ 020308A4
    .word    0xE3A00004          @ 020308A8
    .word    0xE3A01000          @ 020308AC
    .word    0xE3A02002          @ 020308B0
    .word    0xE58D4000          @ 020308B4
    .word    0xEB00155F          @ 020308B8
    .word    0xE28DD088          @ 020308BC
    .word    0xE8BD8FF8          @ 020308C0
    .word    0xE1D900D0          @ 020308C4
    .word    0xE3500000          @ 020308C8
    .word    0x0A000043          @ 020308CC
    .word    0xE59FB154          @ 020308D0
    .word    0xE28D4008          @ 020308D4
    .word    0xE1A00009          @ 020308D8
    .word    0xE1A01008          @ 020308DC
    .word    0xEB00048C          @ 020308E0
    .word    0xE3500000          @ 020308E4
    .word    0xB28DD088          @ 020308E8
    .word    0xB8BD8FF8          @ 020308EC
    .word    0xE59D1004          @ 020308F0
    .word    0xE1A06009          @ 020308F4
    .word    0xE3510000          @ 020308F8
    .word    0xE0899000          @ 020308FC
    .word    0xE0488000          @ 02030900
    .word    0x1A000011          @ 02030904
    .word    0xE1A00009          @ 02030908
    .word    0xE1A01008          @ 0203090C
    .word    0xEB000480          @ 02030910
    .word    0xE3500000          @ 02030914
    .word    0xB28DD088          @ 02030918
    .word    0xB8BD8FF8          @ 0203091C
    .word    0xE1A05009          @ 02030920
    .word    0xE0899000          @ 02030924
    .word    0xE0488000          @ 02030928
    .word    0xE1A00006          @ 0203092C
    .word    0xEB0074CA          @ 02030930
    .word    0xE3500000          @ 02030934
    .word    0x1A000025          @ 02030938
    .word    0xE1A0000A          @ 0203093C
    .word    0xE1A01006          @ 02030940
    .word    0xE1A02005          @ 02030944
    .word    0xEBFFFE2E          @ 02030948
    .word    0xEA000020          @ 0203094C
    .word    0xE3580001          @ 02030950
    .word    0xB28DD088          @ 02030954
    .word    0xB8BD8FF8          @ 02030958
    .word    0xE1D950D0          @ 0203095C
    .word    0xE1F900D1          @ 02030960
    .word    0xE2488001          @ 02030964
    .word    0xE3500000          @ 02030968
    .word    0x0A000015          @ 0203096C
    .word    0xE1A00009          @ 02030970
    .word    0xE1A01008          @ 02030974
    .word    0xEB000466          @ 02030978
    .word    0xE3500000          @ 0203097C
    .word    0xB28DD088          @ 02030980
    .word    0xB8BD8FF8          @ 02030984
    .word    0xE1A07009          @ 02030988
    .word    0xE1A0100B          @ 0203098C
    .word    0xE1A02006          @ 02030990
    .word    0xE1A03005          @ 02030994
    .word    0xE0899000          @ 02030998
    .word    0xE0488000          @ 0203099C
    .word    0xE1A00004          @ 020309A0
    .word    0xEBFF5168          @ 020309A4
    .word    0xE1A02007          @ 020309A8
    .word    0xE1A0000A          @ 020309AC
    .word    0xE1A01004          @ 020309B0
    .word    0xEBFFFE13          @ 020309B4
    .word    0xE2855001          @ 020309B8
    .word    0xE1D900D0          @ 020309BC
    .word    0xE3500000          @ 020309C0
    .word    0x1AFFFFE9          @ 020309C4
    .word    0xE3580000          @ 020309C8
    .word    0xC2899001          @ 020309CC
    .word    0xC2488001          @ 020309D0
    .word    0xE1D900D0          @ 020309D4
    .word    0xE3500000          @ 020309D8
    .word    0x1AFFFFBD          @ 020309DC
    .word    0xE3580000          @ 020309E0
    .word    0xDA00000A          @ 020309E4
    .word    0xE3500000          @ 020309E8
    .word    0x0A000006          @ 020309EC
    .word    0xE59F3038          @ 020309F0
    .word    0xE3A00004          @ 020309F4
    .word    0xE3A01000          @ 020309F8
    .word    0xE3A02002          @ 020309FC
    .word    0xEB00150D          @ 02030A00
    .word    0xE28DD088          @ 02030A04
    .word    0xE8BD8FF8          @ 02030A08
    .word    0xE2899001          @ 02030A0C
    .word    0xE2488001          @ 02030A10
    .word    0xE3580000          @ 02030A14
    .word    0xCAFFFF99          @ 02030A18
    .word    0xE28DD088          @ 02030A1C
    .word    0xE8BD8FF8          @ 02030A20
    .word    0x0214C20C          @ 02030A24 | ptr to string "splitnum"
    .word    0x0214C218          @ 02030A28
    .word    0x0214C204          @ 02030A2C | ptr to string "%s%d"
    .word    0x0214C24C          @ 02030A30

@ ======================================================================
@ sub_02030A34  [arm]  addr=0x02030A34 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02030A60
@   - Called from 0 known site(s)
@ ======================================================================
sub_02030A34:
    .arm
    push     {r3, lr}                 @ 02030A34 08402de9
    ldrsb    lr, [r0]                 @ 02030A38 d0e0d0e1
loc_02030A3C:
    mov      ip, #0                   @ 02030A3C 00c0a0e3
    cmp      lr, #0                   @ 02030A40 00005ee3
    beq      loc_02030A70             @ 02030A44 0900000a
    ldr      r3, [pc, #0x30]          @ 02030A48 30309fe5 | ptr 0x0211BD08
    ldr      r2, [pc, #0x30]          @ 02030A4C 30209fe5
loc_02030A50:
    cmp      lr, #0                   @ 02030A50 00005ee3
    blt      sub_02030A60             @ 02030A54 010000ba
    cmp      lr, #0x80                @ 02030A58 80005ee3
    ldrblt   lr, [r3, lr]             @ 02030A5C 0ee0d3b7

@ ======================================================================
@ sub_02030A60  [arm]  addr=0x02030A60 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02024174
@   - Called from 1 known site(s)
@ ======================================================================
sub_02030A60:
    .arm
    mla      ip, r2, ip, lr           @ 02030A60 92ec2ce0
    ldrsb    lr, [r0, #1]!            @ 02030A64 d1e0f0e1
    cmp      lr, #0                   @ 02030A68 00005ee3
    bne      loc_02030A50             @ 02030A6C f7ffff1a
loc_02030A70:
    mov      r0, ip                   @ 02030A70 0c00a0e1
    bl       sub_02024174             @ 02030A74 becdffeb
    mov      r0, r1                   @ 02030A78 0100a0e1
    pop      {r3, pc}                 @ 02030A7C 0880bde8
    .word    0x0211BD08          @ 02030A80
    .word    0x9CCF9319          @ 02030A84

@ ======================================================================
@ sub_02030A88  [arm]  addr=0x02030A88 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02031AC0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02030A88:
    .arm
    push     {r3, r4, r5, lr}         @ 02030A88 38402de9
    mov      r5, r0                   @ 02030A8C 0050a0e1
    mov      r4, #0                   @ 02030A90 0040a0e3
    ldr      r1, [r5]                 @ 02030A94 001095e5
    mov      r0, r4                   @ 02030A98 0400a0e1
    bl       sub_02031AC0             @ 02030A9C 070400eb
    ldr      r1, [r5, #4]             @ 02030AA0 041095e5
    mov      r0, r4                   @ 02030AA4 0400a0e1
    bl       sub_02031AC0             @ 02030AA8 040400eb
    pop      {r3, r4, r5, pc}         @ 02030AAC 3880bde8
    .word    0xE5900000          @ 02030AB0
    .word    0xE59FC000          @ 02030AB4
    .word    0xE12FFF1C          @ 02030AB8
    .word    0x02030A34          @ 02030ABC | func pointer -> sub_02030A34

@ ======================================================================
@ sub_02030AC0  [arm]  addr=0x02030AC0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02022B84
@   - Called from 0 known site(s)
@ ======================================================================
sub_02030AC0:
    .arm
    push     {r3, lr}                 @ 02030AC0 08402de9
    ldr      r0, [r0]                 @ 02030AC4 000090e5
    cmp      r0, #0                   @ 02030AC8 000050e3
    ldrne    r1, [r1]                 @ 02030ACC 00109115
    cmpne    r1, #0                   @ 02030AD0 00005113
    moveq    r0, #1                   @ 02030AD4 0100a003
    popeq    {r3, pc}                 @ 02030AD8 0880bd08
    bl       thunk_02022B84           @ 02030ADC 28c8ffeb
    pop      {r3, pc}                 @ 02030AE0 0880bde8

@ ======================================================================
@ thunk_02030AE4  [arm]  addr=0x02030AE4 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02030AE4:
    .arm
    ldr      r0, [r0, #0x1c]          @ 02030AE4 1c0090e5
    bx       lr                       @ 02030AE8 1eff2fe1

@ ======================================================================
@ sub_02030AEC  [arm]  addr=0x02030AEC size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FB4, sub_02034028, sub_02035FE4
@   - Called from 3 known site(s)
@ ======================================================================
sub_02030AEC:
    .arm
    push     {r4, r5, r6, lr}         @ 02030AEC 70402de9
    sub      sp, sp, #8               @ 02030AF0 08d04de2
    mov      r0, #0x2c                @ 02030AF4 2c00a0e3
    mov      r6, r1                   @ 02030AF8 0160a0e1
    mov      r5, r2                   @ 02030AFC 0250a0e1
    bl       sub_02035FB4             @ 02030B00 2b1500eb
    movs     r4, r0                   @ 02030B04 0040b0e1
    addeq    sp, sp, #8               @ 02030B08 08d08d02
    moveq    r0, #0                   @ 02030B0C 0000a003
    popeq    {r4, r5, r6, pc}         @ 02030B10 7080bd08
    ldr      r0, [pc, #0x70]          @ 02030B14 70009fe5 | func pointer
    ldr      r2, [pc, #0x70]          @ 02030B18 70209fe5 | func pointer
    str      r0, [sp]                 @ 02030B1C 00008de5
    mov      r0, #8                   @ 02030B20 0800a0e3
    ldr      r3, [pc, #0x68]          @ 02030B24 68309fe5 | ptr 0x02030AB0
    mov      r1, r0                   @ 02030B28 0010a0e1
    str      r2, [sp, #4]             @ 02030B2C 04208de5
    mov      r2, #4                   @ 02030B30 0420a0e3
    bl       sub_02034028             @ 02030B34 3b0d00eb
    str      r0, [r4, #0x18]          @ 02030B38 180084e5
    cmp      r0, #0                   @ 02030B3C 000050e3
    bne      loc_02030B58             @ 02030B40 0400001a
    mov      r0, r4                   @ 02030B44 0400a0e1
    bl       sub_02035FE4             @ 02030B48 251500eb
    add      sp, sp, #8               @ 02030B4C 08d08de2
    mov      r0, #0                   @ 02030B50 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02030B54 7080bde8
loc_02030B58:
    mov      r1, #0                   @ 02030B58 0010a0e3
    strb     r1, [r4, #0x14]          @ 02030B5C 1410c4e5
    strb     r1, [r4, #0x15]          @ 02030B60 1510c4e5
    str      r1, [r4, #0x24]          @ 02030B64 241084e5
    str      r1, [r4, #0x1c]          @ 02030B68 1c1084e5
    str      r1, [r4, #0x10]          @ 02030B6C 101084e5
    str      r6, [r4]                 @ 02030B70 006084e5
    strh     r5, [r4, #4]             @ 02030B74 b450c4e1
    str      r1, [r4, #8]             @ 02030B78 081084e5
    mov      r0, r4                   @ 02030B7C 0400a0e1
    strh     r1, [r4, #0xc]           @ 02030B80 bc10c4e1
    add      sp, sp, #8               @ 02030B84 08d08de2
    pop      {r4, r5, r6, pc}         @ 02030B88 7080bde8
    .word    0x02030AC0          @ 02030B8C | func pointer -> sub_02030AC0
    .word    0x02030A88          @ 02030B90 | func pointer -> sub_02030A88
    .word    0x02030AB0          @ 02030B94

@ ======================================================================
@ thunk_02030B98  [arm]  addr=0x02030B98 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02030B98:
    .arm
    strb     r1, [r0, #0x15]          @ 02030B98 1510c0e5
    bx       lr                       @ 02030B9C 1eff2fe1

@ ======================================================================
@ thunk_02030BA0  [arm]  addr=0x02030BA0 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02030BA0:
    .arm
    str      r1, [r0, #8]             @ 02030BA0 081080e5
    strh     r2, [r0, #0xc]           @ 02030BA4 bc20c0e1
    bx       lr                       @ 02030BA8 1eff2fe1

@ ======================================================================
@ thunk_02030BAC  [arm]  addr=0x02030BAC size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02030BAC:
    .arm
    str      r1, [r0, #0x10]          @ 02030BAC 101080e5
    bx       lr                       @ 02030BB0 1eff2fe1

@ ======================================================================
@ thunk_02030BB4  [arm]  addr=0x02030BB4 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02030BB4:
    .arm
    strb     r1, [r0, #0x14]          @ 02030BB4 1410c0e5
    bx       lr                       @ 02030BB8 1eff2fe1

@ ======================================================================
@ thunk_02030BBC  [arm]  addr=0x02030BBC size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02030BBC:
    .arm
    ldrb     r0, [r0, #0x14]          @ 02030BBC 1400d0e5
    bx       lr                       @ 02030BC0 1eff2fe1

@ ======================================================================
@ sub_02030BC4  [arm]  addr=0x02030BC4 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02030BC4:
    .arm
    ldr      r1, [pc, #0x10]          @ 02030BC4 10109fe5
    ldr      r1, [r1, #8]             @ 02030BC8 081091e5
    cmp      r0, r1                   @ 02030BCC 010050e1
    moveq    r0, #1                   @ 02030BD0 0100a003
    movne    r0, #0                   @ 02030BD4 0000a013
    bx       lr                       @ 02030BD8 1eff2fe1
    .word    0x021641D8          @ 02030BDC

@ ======================================================================
@ sub_02030BE0  [arm]  addr=0x02030BE0 size=0x1D0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02030BE0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02030BE0 f8402de9
    mov      r6, r0                   @ 02030BE4 0060a0e1
    mov      r5, r2                   @ 02030BE8 0250a0e1
    mov      r4, r3                   @ 02030BEC 0340a0e1
    cmp      r1, #7                   @ 02030BF0 070051e3
    mov      r7, #0                   @ 02030BF4 0070a0e3
    addls    pc, pc, r1, lsl #2       @ 02030BF8 01f18f90
    b        loc_02030D84             @ 02030BFC 600000ea
    .word    0xEA000006          @ 02030C00
    .word    0xEA00002D          @ 02030C04
    .word    0xEA000037          @ 02030C08
    .word    0xEA000042          @ 02030C0C
    .word    0xEA00005B          @ 02030C10
    .word    0xEA000051          @ 02030C14
    .word    0xEA000056          @ 02030C18
    .word    0xEA000058          @ 02030C1C
    .word    0xE594383C          @ 02030C20
    .word    0xE594C838          @ 02030C24
    .word    0xE1A00004          @ 02030C28
    .word    0xE1A01007          @ 02030C2C
    .word    0xE12FFF3C          @ 02030C30
    .word    0xE5D50014          @ 02030C34
    .word    0xE3100003          @ 02030C38
    .word    0x0A000001          @ 02030C3C
    .word    0xE3100040          @ 02030C40
    .word    0x1A00004E          @ 02030C44
    .word    0xE310002C          @ 02030C48
    .word    0x0594082C          @ 02030C4C
    .word    0x03500000          @ 02030C50
    .word    0x1A00004A          @ 02030C54
    .word    0xE5D50015          @ 02030C58
    .word    0xE3100001          @ 02030C5C
    .word    0x0A000006          @ 02030C60
    .word    0xE594004C          @ 02030C64
    .word    0xE3500000          @ 02030C68
    .word    0x15940040          @ 02030C6C
    .word    0x13500000          @ 02030C70
    .word    0x03A03001          @ 02030C74
    .word    0x13A03000          @ 02030C78
    .word    0xEA000000          @ 02030C7C
    .word    0xE3A03002          @ 02030C80
    .word    0xE2860C07          @ 02030C84
    .word    0xE1D00DB0          @ 02030C88
    .word    0xE3A02000          @ 02030C8C
    .word    0xE3100080          @ 02030C90
    .word    0x0A000005          @ 02030C94
    .word    0xE3A06001          @ 02030C98
    .word    0xE1A00004          @ 02030C9C
    .word    0xE1A01005          @ 02030CA0
    .word    0xE58D6000          @ 02030CA4
    .word    0xEBFFFB99          @ 02030CA8
    .word    0xEA000034          @ 02030CAC
    .word    0xE1A00004          @ 02030CB0
    .word    0xE1A01005          @ 02030CB4
    .word    0xE58D2000          @ 02030CB8
    .word    0xEAFFFFF9          @ 02030CBC
    .word    0xE5D50014          @ 02030CC0
    .word    0xE594383C          @ 02030CC4
    .word    0xE5946838          @ 02030CC8
    .word    0xE3100043          @ 02030CCC
    .word    0xE1A00004          @ 02030CD0
    .word    0x1A000002          @ 02030CD4
    .word    0xE3A01002          @ 02030CD8
    .word    0xE12FFF36          @ 02030CDC
    .word    0xEA000027          @ 02030CE0
    .word    0xE3A01001          @ 02030CE4
    .word    0xEAFFFFFB          @ 02030CE8
    .word    0xE5D50014          @ 02030CEC
    .word    0xE310002C          @ 02030CF0
    .word    0x0A000002          @ 02030CF4
    .word    0xE1A00004          @ 02030CF8
    .word    0xE1A01005          @ 02030CFC
    .word    0xEBFFFCFA          @ 02030D00
    .word    0xE594383C          @ 02030D04
    .word    0xE5946838          @ 02030D08
    .word    0xE1A00004          @ 02030D0C
    .word    0xE1A02005          @ 02030D10
    .word    0xE3A01003          @ 02030D14
    .word    0xEAFFFFEF          @ 02030D18
    .word    0xE5941828          @ 02030D1C
    .word    0xE3510000          @ 02030D20
    .word    0x0A000000          @ 02030D24
    .word    0xEB0005C6          @ 02030D28
    .word    0xE5960004          @ 02030D2C
    .word    0xEB000BAE          @ 02030D30
    .word    0xE3500000          @ 02030D34
    .word    0x0A000002          @ 02030D38
    .word    0xE5940010          @ 02030D3C
    .word    0xE3500000          @ 02030D40
    .word    0x1A00000E          @ 02030D44
    .word    0xE594383C          @ 02030D48
    .word    0xE5946838          @ 02030D4C
    .word    0xE1A00004          @ 02030D50
    .word    0xE3A01004          @ 02030D54
    .word    0xE3A02000          @ 02030D58
    .word    0xEAFFFFDE          @ 02030D5C
    .word    0xE594383C          @ 02030D60
    .word    0xE5946838          @ 02030D64
    .word    0xE1A00004          @ 02030D68
    .word    0xE3A01005          @ 02030D6C
    .word    0xE1A02007          @ 02030D70
    .word    0xEAFFFFD8          @ 02030D74
    .word    0xE59416F0          @ 02030D78
    .word    0xE1A00004          @ 02030D7C
    .word    0xEBFFFB4F          @ 02030D80
loc_02030D84:
    cmp      r5, #0                   @ 02030D84 000055e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02030D88 f880bd08
    ldr      r1, [r5]                 @ 02030D8C 001095e5
    ldr      r0, [r4, #0x830]         @ 02030D90 300894e5
    cmp      r1, r0                   @ 02030D94 000051e1
    addeq    r0, r4, #0x800           @ 02030D98 020b8402
    ldrheq   r1, [r5, #4]             @ 02030D9C b410d501
    ldrheq   r0, [r0, #0x34]          @ 02030DA0 b403d001
    cmpeq    r1, r0                   @ 02030DA4 00005101
    streq    r7, [r4, #0x830]         @ 02030DA8 30788405
    pop      {r3, r4, r5, r6, r7, pc} @ 02030DAC f880bde8

@ ======================================================================
@ sub_02030DB0  [arm]  addr=0x02030DB0 size=0xB0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02030DB0:
    .arm
    push     {r3, r4, r5, lr}         @ 02030DB0 38402de9
    mov      r5, r2                   @ 02030DB4 0250a0e1
    mov      r4, r3                   @ 02030DB8 0340a0e1
    cmp      r1, #3                   @ 02030DBC 030051e3
    addls    pc, pc, r1, lsl #2       @ 02030DC0 01f18f90
    b        loc_02030E30             @ 02030DC4 190000ea
    .word    0xEA000008          @ 02030DC8
    .word    0xEA000001          @ 02030DCC
    .word    0xEA00000B          @ 02030DD0
    .word    0xEA00000F          @ 02030DD4
    .word    0xE594383C          @ 02030DD8
    .word    0xE594C838          @ 02030DDC
    .word    0xE1A00004          @ 02030DE0
    .word    0xE3A01002          @ 02030DE4
    .word    0xE12FFF3C          @ 02030DE8
    .word    0xEA00000F          @ 02030DEC
    .word    0xE594383C          @ 02030DF0
    .word    0xE594C838          @ 02030DF4
    .word    0xE1A00004          @ 02030DF8
    .word    0xE3A01001          @ 02030DFC
    .word    0xEAFFFFF8          @ 02030E00
    .word    0xE594383C          @ 02030E04
    .word    0xE594C838          @ 02030E08
    .word    0xE1A00004          @ 02030E0C
    .word    0xE3A01004          @ 02030E10
    .word    0xEAFFFFF3          @ 02030E14
    .word    0xE594383C          @ 02030E18
    .word    0xE5945838          @ 02030E1C
    .word    0xE1A00004          @ 02030E20
    .word    0xE3A01006          @ 02030E24
    .word    0xE12FFF35          @ 02030E28
    .word    0xE8BD8038          @ 02030E2C
loc_02030E30:
    cmp      r5, #0                   @ 02030E30 000055e3
    popeq    {r3, r4, r5, pc}         @ 02030E34 3880bd08
    ldr      r1, [r5]                 @ 02030E38 001095e5
    ldr      r0, [r4, #0x830]         @ 02030E3C 300894e5
    cmp      r1, r0                   @ 02030E40 000051e1
    addeq    r0, r4, #0x800           @ 02030E44 020b8402
    ldrheq   r1, [r5, #4]             @ 02030E48 b410d501
    ldrheq   r0, [r0, #0x34]          @ 02030E4C b403d001
    cmpeq    r1, r0                   @ 02030E50 00005101
    moveq    r0, #0                   @ 02030E54 0000a003
    streq    r0, [r4, #0x830]         @ 02030E58 30088405
    pop      {r3, r4, r5, pc}         @ 02030E5C 3880bde8

@ ======================================================================
@ sub_02030E60  [arm]  addr=0x02030E60 size=0xD0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FB4, sub_02031B48, sub_0202FA50
@   - Called from 4 known site(s)
@ ======================================================================
sub_02030E60:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02030E60 f0412de9
    sub      sp, sp, #0x10            @ 02030E64 10d04de2
    ldr      r4, [sp, #0x30]          @ 02030E68 30409de5
    mov      r8, r0                   @ 02030E6C 0080a0e1
    mov      r7, r1                   @ 02030E70 0170a0e1
    mov      r6, r2                   @ 02030E74 0260a0e1
    mov      r5, r3                   @ 02030E78 0350a0e1
    cmp      r4, #0                   @ 02030E7C 000054e3
    bne      loc_02030E9C             @ 02030E80 0500001a
    ldr      r0, [pc, #0x98]          @ 02030E84 98009fe5
    ldr      r0, [r0]                 @ 02030E88 000090e5
    cmp      r0, #1                   @ 02030E8C 010050e3
    addne    sp, sp, #0x10            @ 02030E90 10d08d12
    movne    r0, #0                   @ 02030E94 0000a013
    popne    {r4, r5, r6, r7, r8, pc} @ 02030E98 f081bd18
loc_02030E9C:
    mov      r0, #0x840               @ 02030E9C 210da0e3
    bl       sub_02035FB4             @ 02030EA0 431400eb
    movs     r4, r0                   @ 02030EA4 0040b0e1
    addeq    sp, sp, #0x10            @ 02030EA8 10d08d02
    moveq    r0, #0                   @ 02030EAC 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 02030EB0 f081bd08
    ldr      r1, [sp, #0x34]          @ 02030EB4 34109de5
    ldr      r0, [sp, #0x38]          @ 02030EB8 38009de5
    str      r1, [r4, #0x838]         @ 02030EBC 381884e5
    str      r0, [r4, #0x83c]         @ 02030EC0 3c0884e5
    mov      r0, #0                   @ 02030EC4 0000a0e3
    str      r0, [r4, #0x82c]         @ 02030EC8 2c0884e5
    ldr      r1, [sp, #0x30]          @ 02030ECC 30109de5
    str      r5, [sp]                 @ 02030ED0 00508de5
    ldr      r0, [pc, #0x4c]          @ 02030ED4 4c009fe5 | func pointer
    str      r1, [sp, #4]             @ 02030ED8 04108de5
    str      r0, [sp, #8]             @ 02030EDC 08008de5
    mov      r1, r8                   @ 02030EE0 0810a0e1
    mov      r2, r7                   @ 02030EE4 0720a0e1
    mov      r3, r6                   @ 02030EE8 0630a0e1
    add      r0, r4, #0x4c            @ 02030EEC 4c0084e2
    str      r4, [sp, #0xc]           @ 02030EF0 0c408de5
    bl       sub_02031B48             @ 02030EF4 130300eb
    ldr      r0, [pc, #0x2c]          @ 02030EF8 2c009fe5 | func pointer
    ldr      r1, [sp, #0x28]          @ 02030EFC 28109de5
    str      r0, [sp]                 @ 02030F00 00008de5
    ldr      r2, [sp, #0x2c]          @ 02030F04 2c209de5
    ldr      r3, [sp, #0x30]          @ 02030F08 30309de5
    mov      r0, r4                   @ 02030F0C 0400a0e1
    str      r4, [sp, #4]             @ 02030F10 04408de5
    bl       sub_0202FA50             @ 02030F14 cdfaffeb
    mov      r0, r4                   @ 02030F18 0400a0e1
    add      sp, sp, #0x10            @ 02030F1C 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02030F20 f081bde8
    .word    0x021642EC          @ 02030F24
    .word    0x02030BE0          @ 02030F28 | func pointer -> sub_02030BE0
    .word    0x02030DB0          @ 02030F2C | func pointer -> sub_02030DB0

@ ======================================================================
@ sub_02030F30  [arm]  addr=0x02030F30 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020324A8, sub_0202FAE8, sub_02035FE4
@   - Called from 3 known site(s)
@ ======================================================================
sub_02030F30:
    .arm
    push     {r4, lr}                 @ 02030F30 10402de9
    mov      r4, r0                   @ 02030F34 0040a0e1
    add      r0, r4, #0x4c            @ 02030F38 4c0084e2
    bl       sub_020324A8             @ 02030F3C 590500eb
    mov      r0, r4                   @ 02030F40 0400a0e1
    bl       sub_0202FAE8             @ 02030F44 e7faffeb
    mov      r0, r4                   @ 02030F48 0400a0e1
    bl       sub_02035FE4             @ 02030F4C 241400eb
    pop      {r4, pc}                 @ 02030F50 1080bde8

@ ======================================================================
@ sub_02030F54  [arm]  addr=0x02030F54 size=0x60  category=unknown
@   - Contains a loop
@   - Calls: timer_02031000
@   - Called from 1 known site(s)
@ ======================================================================
sub_02030F54:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02030F54 f84f2de9
    sub      sp, sp, #0x108           @ 02030F58 42df4de2
    ldr      r8, [sp, #0x130]         @ 02030F5C 30819de5
    mov      sl, r0                   @ 02030F60 00a0a0e1
    str      r1, [sp, #4]             @ 02030F64 04108de5
    add      r4, sp, #8               @ 02030F68 08408de2
    mov      sb, r3                   @ 02030F6C 0390a0e1
    mov      r1, #0x40                @ 02030F70 4010a0e3
    mov      r0, #0                   @ 02030F74 0000a0e3
loc_02030F78:
    strb     r0, [r4]                 @ 02030F78 0000c4e5
    strb     r0, [r4, #1]             @ 02030F7C 0100c4e5
    strb     r0, [r4, #2]             @ 02030F80 0200c4e5
    strb     r0, [r4, #3]             @ 02030F84 0300c4e5
    add      r4, r4, #4               @ 02030F88 044084e2
    subs     r1, r1, #1               @ 02030F8C 011051e2
    bne      loc_02030F78             @ 02030F90 f8ffff1a
    mov      r5, #0                   @ 02030F94 0050a0e3
    mov      r6, r5                   @ 02030F98 0560a0e1
    str      r2, [sl, #0x828]         @ 02030F9C 28288ae5
    str      r5, [sl, #0x40]          @ 02030FA0 40508ae5
    cmp      r8, #0                   @ 02030FA4 000058e3
    ble      timer_02031000           @ 02030FA8 140000da
    ldr      r4, [pc, #0xc0]          @ 02030FAC c0409fe5 | ptr 0x0214FC10
    add      fp, sp, #8               @ 02030FB0 08b08de2

@ ======================================================================
@ sub_02030FB4  [arm]  addr=0x02030FB4 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: strlen_0201E9F8, sub_02004F4C, sub_020300D4, sub_02030FB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02030FB4:
    .arm
    ldrb     r0, [sb, r6]             @ 02030FB4 0600d9e7
    ldr      r7, [r4, r0, lsl #2]     @ 02030FB8 007194e7
    mov      r0, r7                   @ 02030FBC 0700a0e1
    bl       strlen_0201E9F8          @ 02030FC0 8cb6ffeb
    add      r0, r5, r0               @ 02030FC4 000085e0
    add      r0, r0, #1               @ 02030FC8 010080e2
    cmp      r0, #0x100               @ 02030FCC 010c50e3
    bge      timer_02031000           @ 02030FD0 0a0000aa
    ldr      r1, [pc, #0x9c]          @ 02030FD4 9c109fe5 | ptr 0x0214C27C
    mov      r2, r7                   @ 02030FD8 0720a0e1
    add      r0, fp, r5               @ 02030FDC 05008be0
    bl       sub_02004F4C             @ 02030FE0 d94fffeb
    add      r5, r5, r0               @ 02030FE4 005085e0
    ldrb     r1, [sb, r6]             @ 02030FE8 0610d9e7
    mov      r0, sl                   @ 02030FEC 0a00a0e1
    bl       sub_020300D4             @ 02030FF0 37fcffeb
    add      r6, r6, #1               @ 02030FF4 016086e2
    cmp      r6, r8                   @ 02030FF8 080056e1
    blt      sub_02030FB4             @ 02030FFC ecffffba

@ ======================================================================
@ timer_02031000  [arm]  addr=0x02031000 size=0x7C  category=timer (inferred)
@   - Contains a loop
@   - Calls: sub_02032160, thunk_020358DC, timer_02031178
@   - Called from 1 known site(s)
@ ======================================================================
timer_02031000:
    .arm
    ldr      r4, [sp, #0x13c]         @ 02031000 3c419de5
    ldr      r2, [sp, #0x134]         @ 02031004 34219de5
    ldr      r3, [sp, #0x138]         @ 02031008 38319de5
    add      r1, sp, #8               @ 0203100C 08108de2
    add      r0, sl, #0x4c            @ 02031010 4c008ae2
    str      r4, [sp]                 @ 02031014 00408de5
    bl       sub_02032160             @ 02031018 500400eb
    cmp      r0, #0                   @ 0203101C 000050e3
    ldreq    r1, [sp, #4]             @ 02031020 04109d05
    cmpeq    r1, #0                   @ 02031024 00005103
    addne    sp, sp, #0x108           @ 02031028 42df8d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203102C f88fbd18
    mov      r4, #0xa                 @ 02031030 0a40a0e3
    b        loc_02031048             @ 02031034 030000ea
loc_02031038:
    mov      r0, r4                   @ 02031038 0400a0e1
    bl       thunk_020358DC           @ 0203103C 261200eb
    mov      r0, sl                   @ 02031040 0a00a0e1
    bl       timer_02031178           @ 02031044 4b0000eb
loc_02031048:
    ldr      r1, [sl, #0x4c]          @ 02031048 4c109ae5
    cmp      r1, #3                   @ 0203104C 030051e3
    beq      loc_02031038             @ 02031050 f8ffff0a
    ldr      r1, [sl, #0x10]          @ 02031054 10109ae5
    cmp      r1, #0                   @ 02031058 000051e3
    addle    sp, sp, #0x108           @ 0203105C 42df8dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02031060 f88fbdd8
    cmp      r0, #0                   @ 02031064 000050e3
    beq      loc_02031038             @ 02031068 f2ffff0a
    add      sp, sp, #0x108           @ 0203106C 42df8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02031070 f88fbde8
    .word    0x0214FC10          @ 02031074
    .word    0x0214C27C          @ 02031078

@ ======================================================================
@ sub_0203107C  [arm]  addr=0x0203107C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02030F54
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203107C:
    .arm
    push     {r3, lr}                 @ 0203107C 08402de9
    sub      sp, sp, #0x10            @ 02031080 10d04de2
    ldr      lr, [sp, #0x18]          @ 02031084 18e09de5
    ldr      ip, [sp, #0x1c]          @ 02031088 1cc09de5
    str      lr, [sp]                 @ 0203108C 00e08de5
    str      ip, [sp, #4]             @ 02031090 04c08de5
    mov      lr, #0x80                @ 02031094 80e0a0e3
    ldr      ip, [sp, #0x20]          @ 02031098 20c09de5
    str      lr, [sp, #8]             @ 0203109C 08e08de5
    str      ip, [sp, #0xc]           @ 020310A0 0cc08de5
    bl       sub_02030F54             @ 020310A4 aaffffeb
    add      sp, sp, #0x10            @ 020310A8 10d08de2
    pop      {r3, pc}                 @ 020310AC 0880bde8

@ ======================================================================
@ sub_020310B0  [arm]  addr=0x020310B0 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020354B4, sub_02033788
@   - Called from 1 known site(s)
@ ======================================================================
sub_020310B0:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020310B0 78402de9
    sub      sp, sp, #4               @ 020310B4 04d04de2
    mov      r5, r0                   @ 020310B8 0050a0e1
    mov      r6, r2                   @ 020310BC 0260a0e1
    mov      r0, r1                   @ 020310C0 0100a0e1
    mov      r4, r3                   @ 020310C4 0340a0e1
    bl       sub_020354B4             @ 020310C8 f91000eb
    asr      r3, r6, #8               @ 020310CC 4634a0e1
    lsl      r2, r6, #8               @ 020310D0 0624a0e1
    ldr      ip, [sp, #0x18]          @ 020310D4 18c09de5
    mov      r1, r0                   @ 020310D8 0010a0e1
    str      ip, [sp]                 @ 020310DC 00c08de5
    and      r3, r3, #0xff            @ 020310E0 ff3003e2
    and      r0, r2, #0xff00          @ 020310E4 ff0c02e2
    orr      r0, r3, r0               @ 020310E8 000083e1
    lsl      r2, r0, #0x10            @ 020310EC 0028a0e1
    mov      r3, r4                   @ 020310F0 0430a0e1
    add      r0, r5, #0x4c            @ 020310F4 4c0085e2
    lsr      r2, r2, #0x10            @ 020310F8 2228a0e1
    bl       sub_02033788             @ 020310FC a10900eb
    add      sp, sp, #4               @ 02031100 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 02031104 7880bde8

@ ======================================================================
@ sub_02031108  [arm]  addr=0x02031108 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020354B4, sub_020338B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031108:
    .arm
    push     {r4, r5, r6, lr}         @ 02031108 70402de9
    mov      r5, r0                   @ 0203110C 0050a0e1
    mov      r6, r2                   @ 02031110 0260a0e1
    mov      r0, r1                   @ 02031114 0100a0e1
    mov      r4, r3                   @ 02031118 0340a0e1
    bl       sub_020354B4             @ 0203111C e41000eb
    asr      r3, r6, #8               @ 02031120 4634a0e1
    lsl      r2, r6, #8               @ 02031124 0624a0e1
    mov      r1, r0                   @ 02031128 0010a0e1
    and      r3, r3, #0xff            @ 0203112C ff3003e2
    and      r0, r2, #0xff00          @ 02031130 ff0c02e2
    orr      r0, r3, r0               @ 02031134 000083e1
    lsl      r2, r0, #0x10            @ 02031138 0028a0e1
    mov      r3, r4                   @ 0203113C 0430a0e1
    add      r0, r5, #0x4c            @ 02031140 4c0085e2
    lsr      r2, r2, #0x10            @ 02031144 2228a0e1
    bl       sub_020338B4             @ 02031148 d90900eb
    pop      {r4, r5, r6, pc}         @ 0203114C 7080bde8

@ ======================================================================
@ sub_02031150  [arm]  addr=0x02031150 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02031814, sub_02031908
@   - Called from 2 known site(s)
@ ======================================================================
sub_02031150:
    .arm
    push     {r4, lr}                 @ 02031150 10402de9
    mov      r4, r0                   @ 02031154 0040a0e1
    add      r0, r4, #0x4c            @ 02031158 4c0084e2
    bl       sub_02031814             @ 0203115C ac0100eb
    mov      r1, r0                   @ 02031160 0010a0e1
    cmn      r1, #1                   @ 02031164 010071e3
    popeq    {r4, pc}                 @ 02031168 1080bd08
    add      r0, r4, #0x4c            @ 0203116C 4c0084e2
    bl       sub_02031908             @ 02031170 e40100eb
    pop      {r4, pc}                 @ 02031174 1080bde8

@ ======================================================================
@ timer_02031178  [arm]  addr=0x02031178 size=0x18  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02030074, sub_02033A90
@   - Called from 2 known site(s)
@ ======================================================================
timer_02031178:
    .arm
    push     {r4, lr}                 @ 02031178 10402de9
    mov      r4, r0                   @ 0203117C 0040a0e1
    bl       timer_02030074           @ 02031180 bbfbffeb
    add      r0, r4, #0x4c            @ 02031184 4c0084e2
    bl       sub_02033A90             @ 02031188 400a00eb
    pop      {r4, pc}                 @ 0203118C 1080bde8

@ ======================================================================
@ sub_02031190  [arm]  addr=0x02031190 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02032448, sub_0202FACC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031190:
    .arm
    push     {r4, lr}                 @ 02031190 10402de9
    mov      r4, r0                   @ 02031194 0040a0e1
    add      r0, r4, #0x4c            @ 02031198 4c0084e2
    bl       sub_02032448             @ 0203119C a90400eb
    mov      r0, r4                   @ 020311A0 0400a0e1
    bl       sub_0202FACC             @ 020311A4 48faffeb
    pop      {r4, pc}                 @ 020311A8 1080bde8

@ ======================================================================
@ sub_020311AC  [arm]  addr=0x020311AC size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02031190, sub_020319D0
@   - Called from 3 known site(s)
@ ======================================================================
sub_020311AC:
    .arm
    push     {r4, lr}                 @ 020311AC 10402de9
    mov      r4, r0                   @ 020311B0 0040a0e1
    bl       sub_02031190             @ 020311B4 f5ffffeb
    add      r0, r4, #0x4c            @ 020311B8 4c0084e2
    bl       sub_020319D0             @ 020311BC 030200eb
    pop      {r4, pc}                 @ 020311C0 1080bde8

@ ======================================================================
@ sub_020311C4  [arm]  addr=0x020311C4 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020311C4:
    .arm
    ldr      r1, [r0, #0x10]          @ 020311C4 101090e5
    cmp      r1, #0                   @ 020311C8 000051e3
    movgt    r0, #2                   @ 020311CC 0200a0c3
    bxgt     lr                       @ 020311D0 1eff2fc1
    ldr      r0, [r0, #0x4c]          @ 020311D4 4c0090e5
    cmp      r0, #3                   @ 020311D8 030050e3
    cmpne    r0, #0                   @ 020311DC 00005013
    moveq    r0, #1                   @ 020311E0 0100a003
    bxeq     lr                       @ 020311E4 1eff2f01
    cmp      r0, #1                   @ 020311E8 010050e3
    moveq    r0, #0                   @ 020311EC 0000a003
    movne    r0, #3                   @ 020311F0 0300a013
    bx       lr                       @ 020311F4 1eff2fe1

@ ======================================================================
@ thunk_020311F8  [arm]  addr=0x020311F8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 8 known site(s)
@ ======================================================================
thunk_020311F8:
    .arm
    ldr      ip, [pc, #4]             @ 020311F8 04c09fe5 | func pointer
    add      r0, r0, #0x4c            @ 020311FC 4c0080e2
    bx       ip                       @ 02031200 1cff2fe1
    .word    0x02031964          @ 02031204 | func pointer -> sub_02031964

@ ======================================================================
@ thunk_02031208  [arm]  addr=0x02031208 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 9 known site(s)
@ ======================================================================
thunk_02031208:
    .arm
    ldr      ip, [pc, #4]             @ 02031208 04c09fe5 | ptr 0x02031954
    add      r0, r0, #0x4c            @ 0203120C 4c0080e2
    bx       ip                       @ 02031210 1cff2fe1
    .word    0x02031954          @ 02031214

@ ======================================================================
@ sub_02031218  [arm]  addr=0x02031218 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031218:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02031218 f8402de9
    sub      sp, sp, #0x200           @ 0203121C 02dc4de2
    add      r5, sp, #0xfc            @ 02031220 fc508de2
    mov      r7, r0                   @ 02031224 0070a0e1
    mov      r6, r1                   @ 02031228 0160a0e1
    mov      r0, r5                   @ 0203122C 0500a0e1
    mov      r1, r2                   @ 02031230 0210a0e1
    str      r3, [sp, #0x1fc]         @ 02031234 fc318de5

@ ======================================================================
@ sub_02031238  [thumb]  addr=0x02031238 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02031238:
    .thumb
    push     {r0, r2, r4, r5, r6, r7, lr} @ 02031238 f5b5
    .hword   0xEBFF              @ 0203123A
    .word    0xE24D4008          @ 0203123C
    .word    0xE1A0E004          @ 02031240
    .word    0xE3A0C010          @ 02031244
    .word    0xE8B5000F          @ 02031248
    .word    0xE8AE000F          @ 0203124C
    .word    0xE25CC001          @ 02031250
    .word    0x1AFFFFFB          @ 02031254
    .word    0xE5950000          @ 02031258
    .word    0xE1A01006          @ 0203125C
    .word    0xE58E0000          @ 02031260
    .word    0xE287004C          @ 02031264
    .word    0xE894000C          @ 02031268
    .word    0xEB00010E          @ 0203126C
    .word    0xE28DDC02          @ 02031270
    .word    0xE8BD80F8          @ 02031274

@ ======================================================================
@ thunk_02031278  [arm]  addr=0x02031278 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02031278:
    .arm
    ldr      r0, [r0, #0x6f0]         @ 02031278 f00690e5
    bx       lr                       @ 0203127C 1eff2fe1

@ ======================================================================
@ sub_02031280  [arm]  addr=0x02031280 size=0x144  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02031280:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02031280 f8432de9
    ldr      r6, [pc, #0x194]         @ 02031284 94619fe5
    mov      r4, r1                   @ 02031288 0140a0e1
    ldr      r2, [r6, #4]             @ 0203128C 042096e5
    ldr      r1, [r2, #0x69c]         @ 02031290 9c1692e5
    add      r5, r2, #0x19c           @ 02031294 675f82e2
    cmp      r1, #3                   @ 02031298 030051e3
    addls    pc, pc, r1, lsl #2       @ 0203129C 01f18f90
    b        loc_02031400             @ 020312A0 560000ea
    .word    0xEA000002          @ 020312A4
    .word    0xEA00000C          @ 020312A8
    .word    0xEA000039          @ 020312AC
    .word    0xEA000045          @ 020312B0
    .word    0xE3A07000          @ 020312B4
    .word    0xE1A02007          @ 020312B8
    .word    0xE2851B01          @ 020312BC
    .word    0xEBFFFC11          @ 020312C0
    .word    0xE1A06000          @ 020312C4
    .word    0xE1A00004          @ 020312C8
    .word    0xE1A02007          @ 020312CC
    .word    0xE2851B01          @ 020312D0
    .word    0xEBFFFC0C          @ 020312D4
    .word    0xE0460000          @ 020312D8
    .word    0xEA000049          @ 020312DC
    .word    0xE3A08000          @ 020312E0
    .word    0xE1A02008          @ 020312E4
    .word    0xE1A03008          @ 020312E8
    .word    0xE2851B01          @ 020312EC
    .word    0xEBFFFC2B          @ 020312F0
    .word    0xE1A07000          @ 020312F4
    .word    0xE1A09001          @ 020312F8
    .word    0xE1A00004          @ 020312FC
    .word    0xE1A02008          @ 02031300
    .word    0xE1A03008          @ 02031304
    .word    0xE2851B01          @ 02031308
    .word    0xEBFFFC24          @ 0203130C
    .word    0xE1A02000          @ 02031310
    .word    0xE1A03001          @ 02031314
    .word    0xE1A00007          @ 02031318
    .word    0xE1A01009          @ 0203131C
    .word    0xEBFFC6E6          @ 02031320
    .word    0xE5962004          @ 02031324
    .word    0xE1A04000          @ 02031328
    .word    0xE59206A0          @ 0203132C
    .word    0xE1A06001          @ 02031330
    .word    0xE3500000          @ 02031334
    .word    0x1A000006          @ 02031338
    .word    0xE1A00008          @ 0203133C
    .word    0xE1A01008          @ 02031340
    .word    0xE1A02004          @ 02031344
    .word    0xE1A03006          @ 02031348
    .word    0xEBFFC6DB          @ 0203134C
    .word    0xE1A04000          @ 02031350
    .word    0xE1A06001          @ 02031354
    .word    0xE1A00004          @ 02031358
    .word    0xE1A01006          @ 0203135C
    .word    0xEBFFC89C          @ 02031360
    .word    0xE3A05000          @ 02031364
    .word    0xE1A01005          @ 02031368
    .word    0xEBFFC9CC          @ 0203136C
    .word    0x83A00001          @ 02031370
    .word    0x88BD83F8          @ 02031374
    .word    0xE1A00004          @ 02031378
    .word    0xE1A01006          @ 0203137C
    .word    0xEBFFC894          @ 02031380
    .word    0xE1A01005          @ 02031384
    .word    0xEBFFC9F6          @ 02031388
    .word    0x33A05001          @ 0203138C
    .word    0xE2650000          @ 02031390
    .word    0xE8BD83F8          @ 02031394
    .word    0xE59F7084          @ 02031398
    .word    0xE2851B01          @ 0203139C
    .word    0xE1A02007          @ 020313A0
    .word    0xEBFFFBC0          @ 020313A4
    .word    0xE1A06000          @ 020313A8
    .word    0xE1A00004          @ 020313AC
    .word    0xE1A02007          @ 020313B0
    .word    0xE2851B01          @ 020313B4
    .word    0xEBFFFBBB          @ 020313B8
    .word    0xE1A01000          @ 020313BC
    .word    0xE1A00006          @ 020313C0

@ ======================================================================
@ sub_020313C4  [thumb]  addr=0x020313C4 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020313C4:
    .thumb
    push     {r2, r5, r6, r7, lr}     @ 020313C4 e4b5
    .hword   0xEBFF              @ 020313C6
    .word    0xEA00000E          @ 020313C8
    .word    0xE59F7050          @ 020313CC
    .word    0xE2851B01          @ 020313D0
    .word    0xE1A02007          @ 020313D4
    .word    0xEBFFFBB3          @ 020313D8
    .word    0xE1A06000          @ 020313DC
    .word    0xE1A00004          @ 020313E0
    .word    0xE1A02007          @ 020313E4
    .word    0xE2851B01          @ 020313E8
    .word    0xEBFFFBAE          @ 020313EC
    .word    0xE1A01000          @ 020313F0
    .word    0xE1A00006          @ 020313F4
    .word    0xEBFFC5E1          @ 020313F8
    .word    0xEA000001          @ 020313FC
    .arm
loc_02031400:
    mov      r0, #0                   @ 02031400 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02031404 f883bde8
    .word    0xE59F1010          @ 02031408
    .word    0xE5911004          @ 0203140C
    .word    0xE59116A0          @ 02031410
    .word    0xE3510000          @ 02031414
    .word    0x02600000          @ 02031418
    .word    0xE8BD83F8          @ 0203141C
    .word    0x021641E4          @ 02031420
    .word    0x0214C294          @ 02031424

@ ======================================================================
@ sub_02031428  [arm]  addr=0x02031428 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0203030C, sub_02031280
@   - Called from 0 known site(s)
@ ======================================================================
sub_02031428:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02031428 f8432de9
    ldr      r5, [pc, #0x60]          @ 0203142C 60509fe5
    ldr      r8, [r0]                 @ 02031430 008090e5
    ldr      r0, [r5, #4]             @ 02031434 040095e5
    mov      r7, #0                   @ 02031438 0070a0e3
    add      r4, r0, #0x98            @ 0203143C 984080e2
    ldr      sb, [r1]                 @ 02031440 009091e5
    mov      r0, r8                   @ 02031444 0800a0e1
    mov      r2, r7                   @ 02031448 0720a0e1
    add      r1, r4, #0x400           @ 0203144C 011b84e2
    bl       sub_0203030C             @ 02031450 adfbffeb
    mov      r6, r0                   @ 02031454 0060a0e1
    mov      r0, sb                   @ 02031458 0900a0e1
    mov      r2, r7                   @ 0203145C 0720a0e1
    add      r1, r4, #0x400           @ 02031460 011b84e2
    bl       sub_0203030C             @ 02031464 a8fbffeb
    subs     r0, r6, r0               @ 02031468 000056e0
    bne      loc_02031480             @ 0203146C 0300001a
    mov      r0, r8                   @ 02031470 0800a0e1
    mov      r1, sb                   @ 02031474 0910a0e1
    bl       sub_02031280             @ 02031478 80ffffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0203147C f883bde8
loc_02031480:
    ldr      r1, [r5, #4]             @ 02031480 041095e5
    ldr      r1, [r1, #0x6a0]         @ 02031484 a01691e5
    cmp      r1, #0                   @ 02031488 000051e3
    rsbeq    r0, r0, #0               @ 0203148C 00006002
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02031490 f883bde8
    .word    0x021641E4          @ 02031494

@ ======================================================================
@ sub_02031498  [arm]  addr=0x02031498 size=0xA0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020303A4, sub_02022EC0, sub_020235D8, sub_02023AA4, sub_02023B68, sub_02031538, sub_02031280
@   - Called from 0 known site(s)
@ ======================================================================
sub_02031498:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02031498 f8432de9
    ldr      r2, [pc, #0x104]         @ 0203149C 04219fe5
    ldr      r7, [r0]                 @ 020314A0 007090e5
    ldr      r2, [r2, #4]             @ 020314A4 042092e5
    mov      r6, #0                   @ 020314A8 0060a0e3
    add      r4, r2, #0x98            @ 020314AC 984082e2
    ldr      r8, [r1]                 @ 020314B0 008091e5
    mov      r0, r7                   @ 020314B4 0700a0e1
    mov      r2, r6                   @ 020314B8 0620a0e1
    mov      r3, r6                   @ 020314BC 0630a0e1
    add      r1, r4, #0x400           @ 020314C0 011b84e2
    bl       sub_020303A4             @ 020314C4 b6fbffeb
    mov      r5, r0                   @ 020314C8 0050a0e1
    mov      sb, r1                   @ 020314CC 0190a0e1
    mov      r0, r8                   @ 020314D0 0800a0e1
    mov      r2, r6                   @ 020314D4 0620a0e1
    add      r1, r4, #0x400           @ 020314D8 011b84e2
    mov      r3, r6                   @ 020314DC 0630a0e1
    bl       sub_020303A4             @ 020314E0 affbffeb
    mov      r2, r0                   @ 020314E4 0020a0e1
    mov      r3, r1                   @ 020314E8 0130a0e1
    mov      r0, r5                   @ 020314EC 0500a0e1
    mov      r1, sb                   @ 020314F0 0910a0e1
    bl       sub_02022EC0             @ 020314F4 71c6ffeb
    mov      r4, r0                   @ 020314F8 0040a0e1
    mov      r5, r1                   @ 020314FC 0150a0e1
    bl       sub_020235D8             @ 02031500 34c8ffeb
    mov      r1, r6                   @ 02031504 0610a0e1
    bl       sub_02023AA4             @ 02031508 65c9ffeb
    bhi      sub_02031538             @ 0203150C 0900008a
    mov      r0, r4                   @ 02031510 0400a0e1
    mov      r1, r5                   @ 02031514 0510a0e1
    bl       sub_020235D8             @ 02031518 2ec8ffeb
    mov      r1, r6                   @ 0203151C 0610a0e1
    bl       sub_02023B68             @ 02031520 90c9ffeb
    blo      sub_02031538             @ 02031524 0300003a
    mov      r0, r7                   @ 02031528 0700a0e1
    mov      r1, r8                   @ 0203152C 0810a0e1
    bl       sub_02031280             @ 02031530 52ffffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02031534 f883bde8

@ ======================================================================
@ sub_02031538  [arm]  addr=0x02031538 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022EC0, sub_020235D8, sub_02023AA4, sub_02023B68
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031538:
    .arm
    ldr      r0, [pc, #0x68]          @ 02031538 68009fe5
    ldr      r0, [r0, #4]             @ 0203153C 040090e5
    ldr      r0, [r0, #0x6a0]         @ 02031540 a00690e5
    cmp      r0, #0                   @ 02031544 000050e3
    bne      loc_02031568             @ 02031548 0600001a
    mov      r0, #0                   @ 0203154C 0000a0e3
    mov      r1, r0                   @ 02031550 0010a0e1
    mov      r2, r4                   @ 02031554 0420a0e1
    mov      r3, r5                   @ 02031558 0530a0e1
    bl       sub_02022EC0             @ 0203155C 57c6ffeb
    mov      r4, r0                   @ 02031560 0040a0e1
    mov      r5, r1                   @ 02031564 0150a0e1
loc_02031568:
    mov      r0, r4                   @ 02031568 0400a0e1
    mov      r1, r5                   @ 0203156C 0510a0e1
    bl       sub_020235D8             @ 02031570 18c8ffeb
    mov      r6, #0                   @ 02031574 0060a0e3
    mov      r1, r6                   @ 02031578 0610a0e1
    bl       sub_02023AA4             @ 0203157C 48c9ffeb
    movhi    r0, #1                   @ 02031580 0100a083
    pophi    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02031584 f883bd88
    mov      r0, r4                   @ 02031588 0400a0e1
    mov      r1, r5                   @ 0203158C 0510a0e1
    bl       sub_020235D8             @ 02031590 10c8ffeb
    mov      r1, r6                   @ 02031594 0610a0e1
    bl       sub_02023B68             @ 02031598 72c9ffeb
    movlo    r6, #1                   @ 0203159C 0160a033
    rsb      r0, r6, #0               @ 020315A0 000066e2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020315A4 f883bde8
    .word    0x021641E4          @ 020315A8

@ ======================================================================
@ sub_020315AC  [arm]  addr=0x020315AC size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020302AC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020315AC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020315AC f8432de9
    ldr      r5, [pc, #0x6c]          @ 020315B0 6c509fe5
    ldr      r8, [r0]                 @ 020315B4 008090e5
    ldr      r0, [r5, #4]             @ 020315B8 040095e5
    ldr      r7, [pc, #0x64]          @ 020315BC 64709fe5 | ptr 0x0214C294
    add      r4, r0, #0x98            @ 020315C0 984080e2
    ldr      sb, [r1]                 @ 020315C4 009091e5
    mov      r0, r8                   @ 020315C8 0800a0e1
    mov      r2, r7                   @ 020315CC 0720a0e1
    add      r1, r4, #0x400           @ 020315D0 011b84e2
    bl       sub_020302AC             @ 020315D4 34fbffeb
    mov      r6, r0                   @ 020315D8 0060a0e1
    mov      r0, sb                   @ 020315DC 0900a0e1
    mov      r2, r7                   @ 020315E0 0720a0e1
    add      r1, r4, #0x400           @ 020315E4 011b84e2
    bl       sub_020302AC             @ 020315E8 2ffbffeb
    mov      r1, r0                   @ 020315EC 0010a0e1
    mov      r0, r6                   @ 020315F0 0600a0e1

@ ======================================================================
@ sub_020315F4  [thumb]  addr=0x020315F4 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020315F4:
    .thumb
    push     {r3, r4, r6, lr}         @ 020315F4 58b5
    .hword   0xEBFF              @ 020315F6
    .word    0xE3500000          @ 020315F8
    .word    0x1A000003          @ 020315FC
    .word    0xE1A00008          @ 02031600
    .word    0xE1A01009          @ 02031604
    .word    0xEBFFFF1C          @ 02031608
    .word    0xE8BD83F8          @ 0203160C
    .word    0xE5951004          @ 02031610
    .word    0xE59116A0          @ 02031614
    .word    0xE3510000          @ 02031618
    .word    0x02600000          @ 0203161C
    .word    0xE8BD83F8          @ 02031620
    .word    0x021641E4          @ 02031624
    .word    0x0214C294          @ 02031628

@ ======================================================================
@ sub_0203162C  [arm]  addr=0x0203162C size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020302AC, thunk_02022B84, sub_02031280
@   - Called from 0 known site(s)
@ ======================================================================
sub_0203162C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0203162C f8432de9
    ldr      r5, [pc, #0x6c]          @ 02031630 6c509fe5
    ldr      r8, [r0]                 @ 02031634 008090e5
    ldr      r0, [r5, #4]             @ 02031638 040095e5
    ldr      r7, [pc, #0x64]          @ 0203163C 64709fe5 | ptr 0x0214C294
    add      r4, r0, #0x98            @ 02031640 984080e2
    ldr      sb, [r1]                 @ 02031644 009091e5
    mov      r0, r8                   @ 02031648 0800a0e1
    mov      r2, r7                   @ 0203164C 0720a0e1
    add      r1, r4, #0x400           @ 02031650 011b84e2
    bl       sub_020302AC             @ 02031654 14fbffeb
    mov      r6, r0                   @ 02031658 0060a0e1
    mov      r0, sb                   @ 0203165C 0900a0e1
    mov      r2, r7                   @ 02031660 0720a0e1
    add      r1, r4, #0x400           @ 02031664 011b84e2
    bl       sub_020302AC             @ 02031668 0ffbffeb
    mov      r1, r0                   @ 0203166C 0010a0e1
    mov      r0, r6                   @ 02031670 0600a0e1
    bl       thunk_02022B84           @ 02031674 42c5ffeb
    cmp      r0, #0                   @ 02031678 000050e3
    bne      loc_02031690             @ 0203167C 0300001a
    mov      r0, r8                   @ 02031680 0800a0e1
    mov      r1, sb                   @ 02031684 0910a0e1
    bl       sub_02031280             @ 02031688 fcfeffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0203168C f883bde8
loc_02031690:
    ldr      r1, [r5, #4]             @ 02031690 041095e5
    ldr      r1, [r1, #0x6a0]         @ 02031694 a01691e5
    cmp      r1, #0                   @ 02031698 000051e3
    rsbeq    r0, r0, #0               @ 0203169C 00006002
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020316A0 f883bde8
    .word    0x021641E4          @ 020316A4
    .word    0x0214C294          @ 020316A8
    .word    0xE92D000F          @ 020316AC

@ ======================================================================
@ sub_020316B0  [arm]  addr=0x020316B0 size=0x90  category=unknown
@   - Contains a loop
@   - Calls: strlen_0201E9F8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020316B0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020316B0 f8402de9
    ldr      r2, [sp, #0x120]         @ 020316B4 20219de5
    mov      r6, r0                   @ 020316B8 0060a0e1
    mov      r5, r1                   @ 020316BC 0150a0e1
    cmp      r2, #3                   @ 020316C0 030052e3
    addls    pc, pc, r2, lsl #2       @ 020316C4 02f18f90
    b        loc_020316F8             @ 020316C8 0a0000ea
    .word    0xEA000002          @ 020316CC
    .word    0xEA000003          @ 020316D0
    .word    0xEA000004          @ 020316D4
    .word    0xEA000005          @ 020316D8
    .word    0xE59F40E0          @ 020316DC
    .word    0xEA000005          @ 020316E0
    .word    0xE59F40DC          @ 020316E4
    .word    0xEA000003          @ 020316E8
    .word    0xE59F40D8          @ 020316EC
    .word    0xEA000001          @ 020316F0
    .word    0xEAFFFFFF          @ 020316F4
loc_020316F8:
    ldr      r4, [pc, #0xd0]          @ 020316F8 d0409fe5 | func pointer
    add      r0, r6, #0x19c           @ 020316FC 670f86e2
    add      r0, r0, #0x400           @ 02031700 010b80e2
    bl       strlen_0201E9F8          @ 02031704 bbb4ffeb
    cmp      r0, #0                   @ 02031708 000050e3
    bne      loc_02031734             @ 0203170C 0800001a
    add      r0, r6, #0x19c           @ 02031710 670f86e2
    add      lr, sp, #0x20            @ 02031714 20e08de2
    add      ip, r0, #0x400           @ 02031718 01cb80e2
    mov      r7, #0x10                @ 0203171C 1070a0e3
loc_02031720:
    ldm      lr!, {r0, r1, r2, r3}    @ 02031720 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 02031724 0f00ace8
    subs     r7, r7, #1               @ 02031728 017057e2
    bne      loc_02031720             @ 0203172C fbffff1a
    b        loc_02031770             @ 02031730 0e0000ea
loc_02031734:
    add      r1, r6, #0x98            @ 02031734 981086e2
    add      r0, sp, #0x20            @ 02031738 20008de2
    add      r1, r1, #0x400           @ 0203173C 011b81e2

@ ======================================================================
@ sub_02031740  [thumb]  addr=0x02031740 size=0x98  category=unknown
@   - Contains a loop
@   - Calls: sub_02033DB8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02031740:
    .thumb
    push     {r0, r2, lr}             @ 02031740 05b5
    .hword   0xEBFF              @ 02031742
    .word    0xE3500000          @ 02031744
    .word    0x0A00000A          @ 02031748
    .word    0xE2860098          @ 0203174C
    .word    0xE2861F67          @ 02031750
    .word    0xE280EB01          @ 02031754
    .word    0xE281CB01          @ 02031758
    .word    0xE3A07010          @ 0203175C
    .word    0xE8BE000F          @ 02031760
    .word    0xE8AC000F          @ 02031764
    .word    0xE2577001          @ 02031768
    .word    0x1AFFFFFB          @ 0203176C
    .arm
loc_02031770:
    ldr      r0, [lr]                 @ 02031770 00009ee5
    str      r0, [ip]                 @ 02031774 00008ce5
    add      r0, r6, #0x98            @ 02031778 980086e2
    add      r7, sp, #0x20            @ 0203177C 20708de2
    add      lr, r0, #0x400           @ 02031780 01eb80e2
    mov      ip, #0x10                @ 02031784 10c0a0e3
loc_02031788:
    ldm      r7!, {r0, r1, r2, r3}    @ 02031788 0f00b7e8
    stm      lr!, {r0, r1, r2, r3}    @ 0203178C 0f00aee8
    subs     ip, ip, #1               @ 02031790 01c05ce2
    bne      loc_02031788             @ 02031794 fbffff1a
    ldr      r1, [r7]                 @ 02031798 001097e5
    ldr      r0, [pc, #0x30]          @ 0203179C 30009fe5
    str      r1, [lr]                 @ 020317A0 00108ee5
    str      r5, [r6, #0x6a0]         @ 020317A4 a05686e5
    str      r6, [r0, #4]             @ 020317A8 046080e5
    ldr      r0, [r6, #4]             @ 020317AC 040096e5
    mov      r1, r4                   @ 020317B0 0410a0e1
    bl       sub_02033DB8             @ 020317B4 7f0900eb
    pop      {r3, r4, r5, r6, r7, lr} @ 020317B8 f840bde8
    add      sp, sp, #0x10            @ 020317BC 10d08de2
    bx       lr                       @ 020317C0 1eff2fe1
    .word    0x02031428          @ 020317C4 | func pointer -> sub_02031428
    .word    0x02031498          @ 020317C8 | func pointer -> sub_02031498
    .word    0x020315AC          @ 020317CC | func pointer -> sub_020315AC
    .word    0x0203162C          @ 020317D0 | func pointer -> sub_0203162C
    .word    0x021641E4          @ 020317D4

@ ======================================================================
@ sub_020317D8  [arm]  addr=0x020317D8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020317D8:
    .arm
    push     {r0, r1, r2, r3}         @ 020317D8 0f002de9

@ ======================================================================
@ sub_020317DC  [arm]  addr=0x020317DC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033C24
@   - Called from 0 known site(s)
@ ======================================================================
sub_020317DC:
    .arm
    push     {r4, lr}                 @ 020317DC 10402de9
    mov      r4, r0                   @ 020317E0 0040a0e1
    ldr      r0, [r4, #4]             @ 020317E4 040094e5
    add      r1, sp, #0xc             @ 020317E8 0c108de2
    bl       sub_02033C24             @ 020317EC 0c0900eb
    ldr      r2, [sp, #0xc]           @ 020317F0 0c209de5
    ldr      r3, [r4, #0x494]         @ 020317F4 943494e5
    ldr      ip, [r4, #0x488]         @ 020317F8 88c494e5
    mov      r0, r4                   @ 020317FC 0400a0e1
    mov      r1, #0                   @ 02031800 0010a0e3
    blx      ip                       @ 02031804 3cff2fe1
    pop      {r4, lr}                 @ 02031808 1040bde8
    add      sp, sp, #0x10            @ 0203180C 10d08de2
    bx       lr                       @ 02031810 1eff2fe1

@ ======================================================================
@ sub_02031814  [arm]  addr=0x02031814 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02033BF0, sub_02031860
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031814:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02031814 f8402de9
    mov      r7, r0                   @ 02031818 0070a0e1
    ldr      r0, [r7, #4]             @ 0203181C 040097e5
    mov      r6, r1                   @ 02031820 0160a0e1
    bl       thunk_02033BF0           @ 02031824 f10800eb
    mov      r4, r0                   @ 02031828 0040a0e1
    cmp      r4, #0                   @ 0203182C 000054e3
    mov      r5, #0                   @ 02031830 0050a0e3
    ble      sub_02031860             @ 02031834 090000da

@ ======================================================================
@ sub_02031838  [arm]  addr=0x02031838 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033BF8, sub_02031838
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031838:
    .arm
    ldr      r0, [r7, #4]             @ 02031838 040097e5
    mov      r1, r5                   @ 0203183C 0510a0e1
    bl       sub_02033BF8             @ 02031840 ec0800eb
    ldr      r0, [r0]                 @ 02031844 000090e5
    cmp      r6, r0                   @ 02031848 000056e1
    moveq    r0, r5                   @ 0203184C 0500a001
    popeq    {r3, r4, r5, r6, r7, pc} @ 02031850 f880bd08
    add      r5, r5, #1               @ 02031854 015085e2
    cmp      r5, r4                   @ 02031858 040055e1
    blt      sub_02031838             @ 0203185C f5ffffba

@ ======================================================================
@ sub_02031860  [arm]  addr=0x02031860 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031860:
    .arm
    mvn      r0, #0                   @ 02031860 0000e0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02031864 f880bde8

@ ======================================================================
@ sub_02031868  [arm]  addr=0x02031868 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02033BF0, sub_020318D0
@   - Called from 4 known site(s)
@ ======================================================================
sub_02031868:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02031868 f8432de9
    mov      sb, r0                   @ 0203186C 0090a0e1
    ldr      r0, [sb, #4]             @ 02031870 040099e5
    mov      r8, r1                   @ 02031874 0180a0e1
    mov      r7, r2                   @ 02031878 0270a0e1
    bl       thunk_02033BF0           @ 0203187C db0800eb
    mov      r4, r0                   @ 02031880 0040a0e1
    cmp      r4, #0                   @ 02031884 000054e3
    mov      r6, #0                   @ 02031888 0060a0e3
    ble      sub_020318D0             @ 0203188C 0f0000da

@ ======================================================================
@ sub_02031890  [arm]  addr=0x02031890 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033BF8, thunk_020303D8, thunk_02030404, sub_02031890
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031890:
    .arm
    ldr      r0, [sb, #4]             @ 02031890 040099e5
    mov      r1, r6                   @ 02031894 0610a0e1
    bl       sub_02033BF8             @ 02031898 d60800eb
    ldr      r5, [r0]                 @ 0203189C 005090e5
    mov      r0, r5                   @ 020318A0 0500a0e1
    bl       thunk_020303D8           @ 020318A4 cbfaffeb
    cmp      r8, r0                   @ 020318A8 000058e1
    bne      loc_020318C4             @ 020318AC 0400001a
    mov      r0, r5                   @ 020318B0 0500a0e1
    bl       thunk_02030404           @ 020318B4 d2faffeb
    cmp      r7, r0                   @ 020318B8 000057e1
    moveq    r0, r6                   @ 020318BC 0600a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020318C0 f883bd08
loc_020318C4:
    add      r6, r6, #1               @ 020318C4 016086e2
    cmp      r6, r4                   @ 020318C8 040056e1
    blt      sub_02031890             @ 020318CC efffffba

@ ======================================================================
@ sub_020318D0  [arm]  addr=0x020318D0 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020318D0:
    .arm
    mvn      r0, #0                   @ 020318D0 0000e0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020318D4 f883bde8

@ ======================================================================
@ sub_020318D8  [arm]  addr=0x020318D8 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02030450
@   - Called from 2 known site(s)
@ ======================================================================
sub_020318D8:
    .arm
    push     {r3, r4, r5, lr}         @ 020318D8 38402de9
    mov      r5, r0                   @ 020318DC 0050a0e1
    mov      r4, r1                   @ 020318E0 0140a0e1
    ldr      r1, [r5, #0x7d8]         @ 020318E4 d81795e5
    mov      r0, r4                   @ 020318E8 0400a0e1
    cmp      r1, #0                   @ 020318EC 000051e3
    bne      loc_020318FC             @ 020318F0 0100001a
    mov      r1, #0                   @ 020318F4 0010a0e3
    b        loc_020318FC             @ 020318F8 ffffffea
loc_020318FC:
    bl       thunk_02030450           @ 020318FC d3faffeb
    str      r4, [r5, #0x7d8]         @ 02031900 d84785e5
    pop      {r3, r4, r5, pc}         @ 02031904 3880bde8

@ ======================================================================
@ sub_02031908  [arm]  addr=0x02031908 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033BF8, sub_02033D6C, sub_020318D8
@   - Called from 2 known site(s)
@ ======================================================================
sub_02031908:
    .arm
    push     {r4, r5, r6, lr}         @ 02031908 70402de9
    mov      r6, r0                   @ 0203190C 0060a0e1
    ldr      r0, [r6, #4]             @ 02031910 040096e5
    mov      r5, r1                   @ 02031914 0150a0e1
    bl       sub_02033BF8             @ 02031918 b60800eb
    ldr      r4, [r0]                 @ 0203191C 004090e5
    ldr      r3, [r6, #0x494]         @ 02031920 943496e5
    ldr      ip, [r6, #0x488]         @ 02031924 88c496e5
    mov      r0, r6                   @ 02031928 0600a0e1
    mov      r2, r4                   @ 0203192C 0420a0e1
    mov      r1, #2                   @ 02031930 0210a0e3
    blx      ip                       @ 02031934 3cff2fe1
    ldr      r0, [r6, #4]             @ 02031938 040096e5
    mov      r1, r5                   @ 0203193C 0510a0e1
    bl       sub_02033D6C             @ 02031940 090900eb
    mov      r0, r6                   @ 02031944 0600a0e1
    mov      r1, r4                   @ 02031948 0410a0e1
    bl       sub_020318D8             @ 0203194C e1ffffeb
    pop      {r4, r5, r6, pc}         @ 02031950 7080bde8
    .word    0xE5900004          @ 02031954
    .word    0xE59FC000          @ 02031958
    .word    0xE12FFF1C          @ 0203195C
    .word    0x02033BF0          @ 02031960 | func pointer -> thunk_02033BF0

@ ======================================================================
@ sub_02031964  [arm]  addr=0x02031964 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033BF8
@   - Called from 2 known site(s)
@ ======================================================================
sub_02031964:
    .arm
    push     {r3, lr}                 @ 02031964 08402de9
    ldr      r0, [r0, #4]             @ 02031968 040090e5
    bl       sub_02033BF8             @ 0203196C a10800eb
    ldr      r0, [r0]                 @ 02031970 000090e5
    pop      {r3, pc}                 @ 02031974 0880bde8

@ ======================================================================
@ sub_02031978  [arm]  addr=0x02031978 size=0x58  category=unknown
@   - Contains a loop
@   - Calls: thunk_02030458, sub_020301E4
@   - Called from 2 known site(s)
@ ======================================================================
sub_02031978:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 02031978 78402de9
    sub      sp, sp, #4               @ 0203197C 04d04de2
    mov      r6, r0                   @ 02031980 0060a0e1
    ldr      r5, [r6, #0x7d8]         @ 02031984 d85796e5
    cmp      r5, #0                   @ 02031988 000055e3
    addeq    sp, sp, #4               @ 0203198C 04d08d02
    popeq    {r3, r4, r5, r6, pc}     @ 02031990 7880bd08
    str      r5, [sp]                 @ 02031994 00508de5
    beq      loc_020319C0             @ 02031998 0800000a
    add      r4, sp, #0               @ 0203199C 00408de2
loc_020319A0:
    mov      r0, r5                   @ 020319A0 0500a0e1
    bl       thunk_02030458           @ 020319A4 abfaffeb
    mov      r5, r0                   @ 020319A8 0050a0e1
    mov      r0, r4                   @ 020319AC 0400a0e1
    bl       sub_020301E4             @ 020319B0 0bfaffeb
    str      r5, [sp]                 @ 020319B4 00508de5
    cmp      r5, #0                   @ 020319B8 000055e3
    bne      loc_020319A0             @ 020319BC f7ffff1a
loc_020319C0:
    mov      r0, #0                   @ 020319C0 0000a0e3
    str      r0, [r6, #0x7d8]         @ 020319C4 d80786e5
    add      sp, sp, #4               @ 020319C8 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 020319CC 7880bde8

@ ======================================================================
@ sub_020319D0  [arm]  addr=0x020319D0 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02033BF0, sub_02031A14
@   - Called from 2 known site(s)
@ ======================================================================
sub_020319D0:
    .arm
    push     {r4, r5, r6, lr}         @ 020319D0 70402de9
    mov      r6, r0                   @ 020319D4 0060a0e1
    ldr      r0, [r6, #4]             @ 020319D8 040096e5
    bl       thunk_02033BF0           @ 020319DC 830800eb
    mov      r5, r0                   @ 020319E0 0050a0e1
    cmp      r5, #0                   @ 020319E4 000055e3
    mov      r4, #0                   @ 020319E8 0040a0e3
    ble      sub_02031A14             @ 020319EC 080000da

@ ======================================================================
@ sub_020319F0  [arm]  addr=0x020319F0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033BF8, sub_020318D8, sub_020319F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020319F0:
    .arm
    ldr      r0, [r6, #4]             @ 020319F0 040096e5
    mov      r1, r4                   @ 020319F4 0410a0e1
    bl       sub_02033BF8             @ 020319F8 7e0800eb
    ldr      r1, [r0]                 @ 020319FC 001090e5
    mov      r0, r6                   @ 02031A00 0600a0e1
    bl       sub_020318D8             @ 02031A04 b3ffffeb
    add      r4, r4, #1               @ 02031A08 014084e2
    cmp      r4, r5                   @ 02031A0C 050054e1
    blt      sub_020319F0             @ 02031A10 f6ffffba

@ ======================================================================
@ sub_02031A14  [arm]  addr=0x02031A14 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033F1C, sub_02031978
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031A14:
    .arm
    ldr      r0, [r6, #4]             @ 02031A14 040096e5
    bl       sub_02033F1C             @ 02031A18 3f0900eb
    mov      r0, r6                   @ 02031A1C 0600a0e1
    bl       sub_02031978             @ 02031A20 d4ffffeb
    pop      {r4, r5, r6, pc}         @ 02031A24 7080bde8

@ ======================================================================
@ sub_02031A28  [arm]  addr=0x02031A28 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033B54
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031A28:
    .arm
    push     {r3, r4, r5, lr}         @ 02031A28 38402de9
    mov      r4, #0                   @ 02031A2C 0040a0e3
    mov      r5, r0                   @ 02031A30 0050a0e1
    mov      r2, r4                   @ 02031A34 0420a0e1
    mov      r0, #4                   @ 02031A38 0400a0e3
    mov      r1, #0x64                @ 02031A3C 6410a0e3
    bl       sub_02033B54             @ 02031A40 430800eb
    str      r0, [r5, #4]             @ 02031A44 040085e5
    str      r4, [r5, #0x7d8]         @ 02031A48 d84785e5
    pop      {r3, r4, r5, pc}         @ 02031A4C 3880bde8

@ ======================================================================
@ sub_02031A50  [arm]  addr=0x02031A50 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02030150, sub_0203421C, sub_02035838, sub_0203413C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02031A50:
    .arm
    push     {r4, r5, r6, lr}         @ 02031A50 70402de9
    sub      sp, sp, #8               @ 02031A54 08d04de2
    mov      r5, r1                   @ 02031A58 0150a0e1
    mov      r6, r0                   @ 02031A5C 0060a0e1
    str      r5, [sp]                 @ 02031A60 00508de5
    bl       sub_02030150             @ 02031A64 b9f9ffeb
    add      r4, sp, #0               @ 02031A68 00408de2
    mov      r1, r4                   @ 02031A6C 0410a0e1
    bl       sub_0203421C             @ 02031A70 e90900eb
    cmp      r0, #0                   @ 02031A74 000050e3
    ldrne    r1, [r0, #4]             @ 02031A78 04109015
    addne    sp, sp, #8               @ 02031A7C 08d08d12
    addne    r1, r1, #1               @ 02031A80 01108112
    strne    r1, [r0, #4]             @ 02031A84 04108015
    ldrne    r0, [r0]                 @ 02031A88 00009015
    popne    {r4, r5, r6, pc}         @ 02031A8C 7080bd18
    mov      r0, r5                   @ 02031A90 0500a0e1
    bl       sub_02035838             @ 02031A94 670f00eb
    str      r0, [sp]                 @ 02031A98 00008de5
    mov      r1, #1                   @ 02031A9C 0110a0e3
    mov      r0, r6                   @ 02031AA0 0600a0e1
    str      r1, [sp, #4]             @ 02031AA4 04108de5
    bl       sub_02030150             @ 02031AA8 a8f9ffeb
    mov      r1, r4                   @ 02031AAC 0410a0e1
    bl       sub_0203413C             @ 02031AB0 a10900eb
    ldr      r0, [sp]                 @ 02031AB4 00009de5
    add      sp, sp, #8               @ 02031AB8 08d08de2
    pop      {r4, r5, r6, pc}         @ 02031ABC 7080bde8

@ ======================================================================
@ sub_02031AC0  [arm]  addr=0x02031AC0 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02030150, sub_0203421C, sub_020341AC
@   - Called from 3 known site(s)
@ ======================================================================
sub_02031AC0:
    .arm
    push     {r3, r4, r5, lr}         @ 02031AC0 38402de9
    sub      sp, sp, #8               @ 02031AC4 08d04de2
    mov      r5, r0                   @ 02031AC8 0050a0e1
    str      r1, [sp]                 @ 02031ACC 00108de5
    bl       sub_02030150             @ 02031AD0 9ef9ffeb
    add      r4, sp, #0               @ 02031AD4 00408de2
    mov      r1, r4                   @ 02031AD8 0410a0e1
    bl       sub_0203421C             @ 02031ADC ce0900eb
    cmp      r0, #0                   @ 02031AE0 000050e3
    addeq    sp, sp, #8               @ 02031AE4 08d08d02
    popeq    {r3, r4, r5, pc}         @ 02031AE8 3880bd08
    ldr      r1, [r0, #4]             @ 02031AEC 041090e5
    subs     r1, r1, #1               @ 02031AF0 011051e2
    str      r1, [r0, #4]             @ 02031AF4 041080e5
    addne    sp, sp, #8               @ 02031AF8 08d08d12
    popne    {r3, r4, r5, pc}         @ 02031AFC 3880bd18
    mov      r0, r5                   @ 02031B00 0500a0e1
    bl       sub_02030150             @ 02031B04 91f9ffeb
    mov      r1, r4                   @ 02031B08 0410a0e1
    bl       sub_020341AC             @ 02031B0C a60900eb
    add      sp, sp, #8               @ 02031B10 08d08de2
    pop      {r3, r4, r5, pc}         @ 02031B14 3880bde8

@ ======================================================================
@ sub_02031B18  [arm]  addr=0x02031B18 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02031B40
@   - Called from 10 known site(s)
@ ======================================================================
sub_02031B18:
    .arm
    cmp      r1, #0                   @ 02031B18 000051e3
    mov      r3, #0                   @ 02031B1C 0030a0e3
    ble      thunk_02031B40           @ 02031B20 060000da

@ ======================================================================
@ sub_02031B24  [arm]  addr=0x02031B24 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02031B24
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031B24:
    .arm
    ldrsb    r2, [r0, r3]             @ 02031B24 d32090e1
    cmp      r2, #0                   @ 02031B28 000052e3
    addeq    r0, r3, #1               @ 02031B2C 01008302
    bxeq     lr                       @ 02031B30 1eff2f01
    add      r3, r3, #1               @ 02031B34 013083e2
    cmp      r3, r1                   @ 02031B38 010053e1
    blt      sub_02031B24             @ 02031B3C f8ffffba

@ ======================================================================
@ thunk_02031B40  [arm]  addr=0x02031B40 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02031B40:
    .arm
    mvn      r0, #0                   @ 02031B40 0000e0e3
    bx       lr                       @ 02031B44 1eff2fe1

@ ======================================================================
@ sub_02031B48  [arm]  addr=0x02031B48 size=0xF4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02031A28, sub_02030150, sub_0201EA14, thunk_02032B84, timer_020358B4, thunk_0201E944, thunk_020358AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031B48:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02031B48 f8402de9
    ldr      ip, [sp, #0x1c]          @ 02031B4C 1cc09de5
    mov      r7, r0                   @ 02031B50 0070a0e1
    mov      r6, r1                   @ 02031B54 0160a0e1
    mov      r5, r2                   @ 02031B58 0250a0e1
    mov      r4, r3                   @ 02031B5C 0340a0e1
    cmp      ip, #0                   @ 02031B60 00005ce3
    bne      loc_02031B78             @ 02031B64 0300001a
    ldr      r0, [pc, #0xc4]          @ 02031B68 c4009fe5
    ldr      r0, [r0]                 @ 02031B6C 000090e5
    cmp      r0, #1                   @ 02031B70 010050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 02031B74 f880bd18
loc_02031B78:
    mov      r1, #1                   @ 02031B78 0110a0e3
    mov      r0, r7                   @ 02031B7C 0700a0e1
    str      r1, [r7]                 @ 02031B80 001087e5
    bl       sub_02031A28             @ 02031B84 a7ffffeb
    mov      r0, r7                   @ 02031B88 0700a0e1
    bl       sub_02030150             @ 02031B8C 6ff9ffeb
    mov      r1, r6                   @ 02031B90 0610a0e1
    add      r0, r7, #0xc             @ 02031B94 0c0087e2
    bl       sub_0201EA14             @ 02031B98 9db3ffeb
    mov      r1, r5                   @ 02031B9C 0510a0e1
    add      r0, r7, #0x30            @ 02031BA0 300087e2
    bl       sub_0201EA14             @ 02031BA4 9ab3ffeb
    mov      r1, r4                   @ 02031BA8 0410a0e1
    add      r0, r7, #0x54            @ 02031BAC 540087e2
    bl       sub_0201EA14             @ 02031BB0 97b3ffeb
    mov      r4, #0                   @ 02031BB4 0040a0e3
    sub      r1, r4, #1               @ 02031BB8 011044e2
    ldr      r0, [sp, #0x20]          @ 02031BBC 20009de5
    str      r4, [r7, #0x48c]         @ 02031BC0 8c4487e5
    str      r0, [r7, #0x488]         @ 02031BC4 880487e5
    ldr      r0, [sp, #0x24]          @ 02031BC8 24009de5
    str      r4, [r7, #0x6a4]         @ 02031BCC a44687e5
    str      r0, [r7, #0x494]         @ 02031BD0 940487e5
    ldr      r0, [sp, #0x18]          @ 02031BD4 18009de5
    str      r1, [r7, #0x6b4]         @ 02031BD8 b41687e5
    str      r1, [r7, #0x484]         @ 02031BDC 841487e5
    ldr      r1, [pc, #0x50]          @ 02031BE0 50109fe5 | ptr 0x0214C294
    str      r0, [r7, #0x6bc]         @ 02031BE4 bc0687e5
    str      r4, [r7, #0x7c]          @ 02031BE8 7c4087e5
    str      r4, [r7, #0x80]          @ 02031BEC 804087e5
    str      r4, [r7, #8]             @ 02031BF0 084087e5
    str      r4, [r7, #0x480]         @ 02031BF4 804487e5
    str      r4, [r7, #0x6a8]         @ 02031BF8 a84687e5
    ldrb     r2, [r1]                 @ 02031BFC 0020d1e5
    mov      r0, r7                   @ 02031C00 0700a0e1
    strb     r2, [r7, #0x498]         @ 02031C04 9824c7e5
    ldrb     r2, [r1]                 @ 02031C08 0020d1e5
    strb     r2, [r7, #0x59c]         @ 02031C0C 9c25c7e5
    bl       thunk_02032B84           @ 02031C10 db0300eb
    add      r0, r7, #0x700           @ 02031C14 070c87e2
    str      r4, [r7, #0x7d4]         @ 02031C18 d44787e5
    mov      r1, #0x80                @ 02031C1C 8010a0e3
    strh     r1, [r0, #0xd0]          @ 02031C20 b01dc0e1
    bl       timer_020358B4           @ 02031C24 220f00eb
    bl       thunk_0201E944           @ 02031C28 45b3ffeb
    bl       thunk_020358AC           @ 02031C2C 1e0f00eb
    pop      {r3, r4, r5, r6, r7, pc} @ 02031C30 f880bde8
    .word    0x021642EC          @ 02031C34
    .word    0x0214C294          @ 02031C38

@ ======================================================================
@ sub_02031C3C  [arm]  addr=0x02031C3C size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02031CC4, strlen_0201E9F8, strlen_0201EC70, thunk_02032B84
@   - Called from 3 known site(s)
@ ======================================================================
sub_02031C3C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02031C3C f8402de9
    mov      r4, r0                   @ 02031C40 0040a0e1
    ldr      r6, [r4, #0x80]          @ 02031C44 806094e5
    cmp      r6, #0                   @ 02031C48 000056e3
    ble      sub_02031CC4             @ 02031C4C 1c0000da
    ldr      r5, [pc, #0x94]          @ 02031C50 94509fe5 | ptr 0x0214C280
    ldr      r7, [r5]                 @ 02031C54 007095e5
    mov      r0, r7                   @ 02031C58 0700a0e1
    bl       strlen_0201E9F8          @ 02031C5C 65b3ffeb
    cmp      r6, r0                   @ 02031C60 000056e1
    bls      sub_02031CC4             @ 02031C64 1600009a
    ldr      r6, [r5]                 @ 02031C68 006095e5
    ldr      r5, [r4, #0x7c]          @ 02031C6C 7c5094e5
    mov      r0, r6                   @ 02031C70 0600a0e1
    bl       strlen_0201E9F8          @ 02031C74 5fb3ffeb
    mov      r2, r0                   @ 02031C78 0020a0e1
    mov      r0, r5                   @ 02031C7C 0500a0e1
    mov      r1, r6                   @ 02031C80 0610a0e1
    bl       strlen_0201EC70          @ 02031C84 f9b3ffeb
    cmp      r0, #0                   @ 02031C88 000050e3
    bne      sub_02031CC4             @ 02031C8C 0c00001a
    mov      r0, r7                   @ 02031C90 0700a0e1
    bl       strlen_0201E9F8          @ 02031C94 57b3ffeb
    mov      r1, r0                   @ 02031C98 0010a0e1
    mov      r0, r4                   @ 02031C9C 0400a0e1
    add      r1, r5, r1               @ 02031CA0 011085e0
    bl       thunk_02032B84           @ 02031CA4 b60300eb
    ldr      r0, [pc, #0x40]          @ 02031CA8 40009fe5
    ldr      r3, [r4, #0x494]         @ 02031CAC 943494e5
    ldr      r2, [r0]                 @ 02031CB0 002090e5
    ldr      r5, [r4, #0x488]         @ 02031CB4 885494e5
    mov      r0, r4                   @ 02031CB8 0400a0e1
    mov      r1, #5                   @ 02031CBC 0510a0e3
    blx      r5                       @ 02031CC0 35ff2fe1

@ ======================================================================
@ sub_02031CC4  [arm]  addr=0x02031CC4 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02032448
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031CC4:
    .arm
    ldr      r0, [pc, #0x24]          @ 02031CC4 24009fe5
    ldr      r3, [r4, #0x494]         @ 02031CC8 943494e5
    ldr      r2, [r0]                 @ 02031CCC 002090e5
    ldr      r5, [r4, #0x488]         @ 02031CD0 885494e5
    mov      r0, r4                   @ 02031CD4 0400a0e1
    mov      r1, #4                   @ 02031CD8 0410a0e3
    blx      r5                       @ 02031CDC 35ff2fe1
    mov      r0, r4                   @ 02031CE0 0400a0e1
    bl       sub_02032448             @ 02031CE4 d70100eb
    pop      {r3, r4, r5, r6, r7, pc} @ 02031CE8 f880bde8
    .word    0x0214C280          @ 02031CEC
    .word    0x021641E0          @ 02031CF0

@ ======================================================================
@ sub_02031CF4  [arm]  addr=0x02031CF4 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02031D20
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031CF4:
    .arm
    push     {r3, lr}                 @ 02031CF4 08402de9
    ldrsb    lr, [r0]                 @ 02031CF8 d0e0d0e1
    mov      ip, #0                   @ 02031CFC 00c0a0e3
    cmp      lr, #0                   @ 02031D00 00005ee3
    beq      loc_02031D30             @ 02031D04 0900000a
    ldr      r3, [pc, #0x30]          @ 02031D08 30309fe5 | ptr 0x0211BD08
    ldr      r2, [pc, #0x30]          @ 02031D0C 30209fe5
loc_02031D10:
    cmp      lr, #0                   @ 02031D10 00005ee3
    blt      sub_02031D20             @ 02031D14 010000ba
    cmp      lr, #0x80                @ 02031D18 80005ee3
    ldrblt   lr, [r3, lr]             @ 02031D1C 0ee0d3b7

@ ======================================================================
@ sub_02031D20  [arm]  addr=0x02031D20 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02024174
@   - Called from 1 known site(s)
@ ======================================================================
sub_02031D20:
    .arm
    mla      ip, r2, ip, lr           @ 02031D20 92ec2ce0
    ldrsb    lr, [r0, #1]!            @ 02031D24 d1e0f0e1
    cmp      lr, #0                   @ 02031D28 00005ee3
    bne      loc_02031D10             @ 02031D2C f7ffff1a
loc_02031D30:
    mov      r0, ip                   @ 02031D30 0c00a0e1
    bl       sub_02024174             @ 02031D34 0ec9ffeb
    mov      r0, r1                   @ 02031D38 0100a0e1
    pop      {r3, pc}                 @ 02031D3C 0880bde8
    .word    0x0211BD08          @ 02031D40
    .word    0x9CCF9319          @ 02031D44

@ ======================================================================
@ wifi_net_02031D48  [arm]  addr=0x02031D48 size=0x134  category=wifi_net
@   - References strings: "%s.ms%d.gs.nintendowifi.net"
@   - Calls: sub_02031CF4, sub_0201EA14, sub_02004F4C, sub_020354B4, sub_02073814, sub_02035304, sub_02035398, sub_02035318
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_02031D48:
    .arm
    push     {r4, r5, r6, lr}         @ 02031D48 70402de9
    sub      sp, sp, #0x88            @ 02031D4C 88d04de2
    mov      r4, r0                   @ 02031D50 0040a0e1
    add      r0, r4, #0xc             @ 02031D54 0c0084e2
    mov      r1, #0x14                @ 02031D58 1410a0e3
    bl       sub_02031CF4             @ 02031D5C e4ffffeb
    ldr      r1, [pc, #0x108]         @ 02031D60 08119fe5
    mov      r3, r0                   @ 02031D64 0030a0e1
    ldr      r1, [r1]                 @ 02031D68 001091e5
    add      r0, sp, #8               @ 02031D6C 08008de2
    cmp      r1, #0                   @ 02031D70 000051e3
    beq      loc_02031D80             @ 02031D74 0100000a
    bl       sub_0201EA14             @ 02031D78 25b3ffeb
    b        loc_02031D8C             @ 02031D7C 020000ea
loc_02031D80:
    ldr      r1, [pc, #0xec]          @ 02031D80 ec109fe5 | string "%s.ms%d.gs.nintendowifi.net"
    add      r2, r4, #0xc             @ 02031D84 0c2084e2
    bl       sub_02004F4C             @ 02031D88 6f4cffeb
loc_02031D8C:
    add      r5, sp, #8               @ 02031D8C 08508de2
    ldr      r1, [pc, #0xe0]          @ 02031D90 e0109fe5
    mov      r6, #2                   @ 02031D94 0260a0e3
    mov      r0, r5                   @ 02031D98 0500a0e1
    strb     r6, [sp, #1]             @ 02031D9C 0160cde5
    strh     r1, [sp, #2]             @ 02031DA0 b210cde1
    bl       sub_020354B4             @ 02031DA4 c20d00eb
    sub      r1, r6, #3               @ 02031DA8 031046e2
    str      r0, [sp, #4]             @ 02031DAC 04008de5
    cmp      r0, r1                   @ 02031DB0 010050e1
    bne      loc_02031DFC             @ 02031DB4 1000001a
    mov      r0, r5                   @ 02031DB8 0500a0e1
    bl       sub_02073814             @ 02031DBC 940601eb
    cmp      r0, #0                   @ 02031DC0 000050e3
    addeq    sp, sp, #0x88            @ 02031DC4 88d08d02
    moveq    r0, r6                   @ 02031DC8 0600a001
    popeq    {r4, r5, r6, pc}         @ 02031DCC 7080bd08
    ldr      r0, [r0, #0xc]           @ 02031DD0 0c0090e5
    add      r3, sp, #4               @ 02031DD4 04308de2
    ldr      r2, [r0]                 @ 02031DD8 002090e5
    ldrb     r1, [r2]                 @ 02031DDC 0010d2e5
    ldrb     r0, [r2, #1]             @ 02031DE0 0100d2e5
    strb     r1, [r3]                 @ 02031DE4 0010c3e5
    strb     r0, [r3, #1]             @ 02031DE8 0100c3e5
    ldrb     r1, [r2, #2]             @ 02031DEC 0210d2e5
    ldrb     r0, [r2, #3]             @ 02031DF0 0300d2e5
    strb     r1, [r3, #2]             @ 02031DF4 0210c3e5
    strb     r0, [r3, #3]             @ 02031DF8 0300c3e5
loc_02031DFC:
    ldr      r0, [r4, #0x6b4]         @ 02031DFC b40694e5
    mvn      r5, #0                   @ 02031E00 0050e0e3
    cmp      r0, r5                   @ 02031E04 050050e1
    bne      loc_02031E34             @ 02031E08 0900001a
    mov      r6, #1                   @ 02031E0C 0160a0e3
    mov      r1, r6                   @ 02031E10 0610a0e1
    mov      r0, #2                   @ 02031E14 0200a0e3
    mov      r2, #0                   @ 02031E18 0020a0e3
    bl       sub_02035304             @ 02031E1C 380d00eb
    cmp      r0, r5                   @ 02031E20 050050e1
    str      r0, [r4, #0x6b4]         @ 02031E24 b40684e5
    addeq    sp, sp, #0x88            @ 02031E28 88d08d02
    moveq    r0, r6                   @ 02031E2C 0600a001
    popeq    {r4, r5, r6, pc}         @ 02031E30 7080bd08
loc_02031E34:
    mov      r5, #8                   @ 02031E34 0850a0e3
    add      r1, sp, #0               @ 02031E38 00108de2
    mov      r2, r5                   @ 02031E3C 0520a0e1
    bl       sub_02035398             @ 02031E40 540d00eb
    cmp      r0, #0                   @ 02031E44 000050e3
    addeq    sp, sp, #0x88            @ 02031E48 88d08d02
    moveq    r0, #0                   @ 02031E4C 0000a003
    popeq    {r4, r5, r6, pc}         @ 02031E50 7080bd08
    ldr      r0, [r4, #0x6b4]         @ 02031E54 b40694e5
    bl       sub_02035318             @ 02031E58 2e0d00eb
    sub      r0, r5, #9               @ 02031E5C 090045e2
    str      r0, [r4, #0x6b4]         @ 02031E60 b40684e5
    mov      r0, #3                   @ 02031E64 0300a0e3
    add      sp, sp, #0x88            @ 02031E68 88d08de2
    pop      {r4, r5, r6, pc}         @ 02031E6C 7080bde8
    .word    0x021641E4          @ 02031E70
    .word    0x0214C298          @ 02031E74 | ptr to string "%s.ms%d.gs.nintendowifi.net"
    .word    0x0000EE70          @ 02031E78

