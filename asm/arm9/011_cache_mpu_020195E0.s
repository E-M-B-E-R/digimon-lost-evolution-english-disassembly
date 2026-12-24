@ FILE 011_cache_mpu_020195E0.s  addr=0x020195E0-0x0202161C  category=cache_mpu
@ Mostly: CP15 cache, protection unit and TCM control. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ cache_mpu_020195E0  [arm]  addr=0x020195E0 size=0x28  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020076A4
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_020195E0:
    .arm
    push     {r3, lr}                 @ 020195E0 08402de9
    and      r0, r1, #0x3f            @ 020195E4 3f0001e2
    cmp      r0, #1                   @ 020195E8 010050e3
    ldreq    r0, [pc, #0x10]          @ 020195EC 10009f05
    moveq    r1, #1                   @ 020195F0 0110a003
    strheq   r1, [r0]                 @ 020195F4 b010c001
    popeq    {r3, pc}                 @ 020195F8 0880bd08
    bl       cache_mpu_020076A4       @ 020195FC 28b8ffeb
    pop      {r3, pc}                 @ 02019600 0880bde8
    .word    0x0215FA40          @ 02019604

@ ======================================================================
@ cache_mpu_02019608  [arm]  addr=0x02019608 size=0x5C  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02019664, cache_mpu_020076A4
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_02019608:
    .arm
    push     {r3, lr}                 @ 02019608 08402de9
    and      r0, r1, #0x3f            @ 0201960C 3f0001e2
    cmp      r0, #0x11                @ 02019610 110050e3
    bne      loc_02019658             @ 02019614 0f00001a
    ldr      r0, [pc, #0x40]          @ 02019618 40009fe5
    ldr      r1, [r0, #0xc]           @ 0201961C 0c1090e5
    cmp      r1, #0                   @ 02019620 000051e3
    popne    {r3, pc}                 @ 02019624 0880bd18
    ldr      r1, [r0, #0x18]          @ 02019628 181090e5
    mov      r0, #0                   @ 0201962C 0000a0e3
    cmp      r1, #0                   @ 02019630 000051e3
    beq      loc_0201963C             @ 02019634 0000000a
    blx      r1                       @ 02019638 31ff2fe1
loc_0201963C:
    cmp      r0, #0                   @ 0201963C 000050e3
    beq      loc_02019648             @ 02019640 0000000a
    bl       cache_mpu_02019664       @ 02019644 060000eb
loc_02019648:
    ldr      r0, [pc, #0x10]          @ 02019648 10009fe5
    mov      r1, #1                   @ 0201964C 0110a0e3
    str      r1, [r0, #0xc]           @ 02019650 0c1080e5
    pop      {r3, pc}                 @ 02019654 0880bde8
loc_02019658:
    bl       cache_mpu_020076A4       @ 02019658 11b8ffeb
    pop      {r3, pc}                 @ 0201965C 0880bde8
    .word    0x0215FA44          @ 02019660

@ ======================================================================
@ cache_mpu_02019664  [arm]  addr=0x02019664 size=0x28  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0201926C, cache_mpu_020076A4
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02019664:
    .arm
    push     {r3, lr}                 @ 02019664 08402de9
    mov      r0, #2                   @ 02019668 0200a0e3
    bl       sub_0201926C             @ 0201966C fefeffeb
    bl       cache_mpu_020076A4       @ 02019670 0bb8ffeb
    pop      {r3, pc}                 @ 02019674 0880bde8
    .word    0xE59F0008          @ 02019678
    .word    0xE3A01000          @ 0201967C
    .word    0xE5801004          @ 02019680
    .word    0xE12FFF1E          @ 02019684
    .word    0x0215FA44          @ 02019688

@ ======================================================================
@ sub_0201968C  [arm]  addr=0x0201968C size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020072F4, sub_02019718, sub_020053CC, sub_02005764, sub_02007308
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201968C:
    .arm
    push     {r3, r4, r5, lr}         @ 0201968C 38402de9
    sub      sp, sp, #8               @ 02019690 08d04de2
    mov      r5, r0                   @ 02019694 0050a0e1
    bl       sub_020072F4             @ 02019698 15b7ffeb
    ldr      r1, [pc, #0x64]          @ 0201969C 64109fe5
    mov      r4, r0                   @ 020196A0 0040a0e1
    ldr      r0, [r1]                 @ 020196A4 000091e5
    cmp      r0, #0                   @ 020196A8 000050e3
    bne      loc_020196F8             @ 020196AC 1100001a
    add      r0, r5, #0xc4            @ 020196B0 c40085e2
    str      r5, [r1]                 @ 020196B4 005081e5
    bl       sub_02019718             @ 020196B8 160000eb
    ldr      r0, [pc, #0x48]          @ 020196BC 48009fe5
    bl       sub_02019718             @ 020196C0 140000eb
    mov      r0, #0                   @ 020196C4 0000a0e3
    str      r0, [r5, #0xc0]          @ 020196C8 c00085e5
    mov      r2, #0x400               @ 020196CC 012ba0e3
    ldr      r1, [pc, #0x38]          @ 020196D0 38109fe5 | func pointer
    ldr      r3, [pc, #0x38]          @ 020196D4 38309fe5
    mov      r0, r5                   @ 020196D8 0500a0e1
    str      r2, [sp]                 @ 020196DC 00208de5
    mov      r2, #0x14                @ 020196E0 1420a0e3
    str      r2, [sp, #4]             @ 020196E4 04208de5
    mov      r2, r5                   @ 020196E8 0520a0e1
    bl       sub_020053CC             @ 020196EC 36afffeb
    mov      r0, r5                   @ 020196F0 0500a0e1
    bl       sub_02005764             @ 020196F4 1ab0ffeb
loc_020196F8:
    mov      r0, r4                   @ 020196F8 0400a0e1
    bl       sub_02007308             @ 020196FC 01b7ffeb
    add      sp, sp, #8               @ 02019700 08d08de2
    pop      {r3, r4, r5, pc}         @ 02019704 3880bde8
    .word    0x0215FC08          @ 02019708
    .word    0x0215FC0C          @ 0201970C
    .word    0x0201972C          @ 02019710 | func pointer -> sub_0201972C
    .word    0x02160030          @ 02019714

@ ======================================================================
@ sub_02019718  [arm]  addr=0x02019718 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02019718:
    .arm
    ldr      ip, [pc, #8]             @ 02019718 08c09fe5 | func pointer
    mov      r1, #0                   @ 0201971C 0010a0e3
    mov      r2, #0x24                @ 02019720 2420a0e3
    bx       ip                       @ 02019724 1cff2fe1
    .word    0x02007F88          @ 02019728 | func pointer -> sub_02007F88

@ ======================================================================
@ sub_0201972C  [arm]  addr=0x0201972C size=0xF0  category=unknown
@   - Contains a loop
@   - Calls: sub_02007F88, sub_020072F4, sub_020056AC, sub_02007308, sub_020054BC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201972C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201972C f04f2de9
    sub      sp, sp, #0x24            @ 02019730 24d04de2
    mov      r4, #0                   @ 02019734 0040a0e3
    mov      r7, r0                   @ 02019738 0070a0e1
    add      r5, sp, #0               @ 0201973C 00508de2
    mov      sb, r4                   @ 02019740 0490a0e1
    mov      r8, r4                   @ 02019744 0480a0e1
    mov      fp, r4                   @ 02019748 04b0a0e1
loc_0201974C:
    mov      r0, r5                   @ 0201974C 0500a0e1
    mov      r1, fp                   @ 02019750 0b10a0e1
    mov      r2, #0x24                @ 02019754 2420a0e3
    bl       sub_02007F88             @ 02019758 0abaffeb
    bl       sub_020072F4             @ 0201975C e4b6ffeb
    ldr      r1, [r7, #0xc0]          @ 02019760 c01097e5
    mov      r6, r0                   @ 02019764 0060a0e1
    cmp      r1, #0                   @ 02019768 000051e3
    bne      loc_02019784             @ 0201976C 0400001a
loc_02019770:
    mov      r0, r4                   @ 02019770 0400a0e1
    bl       sub_020056AC             @ 02019774 ccafffeb
    ldr      r0, [r7, #0xc0]          @ 02019778 c00097e5
    cmp      r0, #0                   @ 0201977C 000050e3
    beq      loc_02019770             @ 02019780 faffff0a
loc_02019784:
    ldr      lr, [r7, #0xc0]          @ 02019784 c0e097e5
    add      ip, sp, #0               @ 02019788 00c08de2
    ldm      lr!, {r0, r1, r2, r3}    @ 0201978C 0f00bee8
    mov      sl, ip                   @ 02019790 0ca0a0e1
    stm      ip!, {r0, r1, r2, r3}    @ 02019794 0f00ace8
    ldm      lr!, {r0, r1, r2, r3}    @ 02019798 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0201979C 0f00ace8
    ldr      r1, [lr]                 @ 020197A0 00109ee5
    mov      r0, r6                   @ 020197A4 0600a0e1
    str      r1, [ip]                 @ 020197A8 00108ce5
    bl       sub_02007308             @ 020197AC d5b6ffeb
    ldr      r1, [sp]                 @ 020197B0 00109de5
    cmp      r1, #0                   @ 020197B4 000051e3
    beq      loc_020197C8             @ 020197B8 0200000a
    mov      r0, sl                   @ 020197BC 0a00a0e1
    blx      r1                       @ 020197C0 31ff2fe1
    str      r0, [sp, #8]             @ 020197C4 08008de5
loc_020197C8:
    bl       sub_020072F4             @ 020197C8 c9b6ffeb
    ldr      r2, [sp, #4]             @ 020197CC 04209de5
    ldr      r1, [pc, #0x40]          @ 020197D0 40109fe5
    mov      r6, r0                   @ 020197D4 0060a0e1
    strb     sb, [r1, #0x26]          @ 020197D8 2690c1e5
    cmp      r2, #0                   @ 020197DC 000052e3
    beq      loc_020197EC             @ 020197E0 0100000a
    mov      r0, r5                   @ 020197E4 0500a0e1
    blx      r2                       @ 020197E8 32ff2fe1
loc_020197EC:
    ldr      r0, [pc, #0x24]          @ 020197EC 24009fe5
    ldr      r0, [r0]                 @ 020197F0 000090e5
    cmp      r0, #0                   @ 020197F4 000050e3
    beq      loc_0201980C             @ 020197F8 0300000a
    mov      r0, r6                   @ 020197FC 0600a0e1
    str      r8, [r7, #0xc0]          @ 02019800 c08087e5
    bl       sub_02007308             @ 02019804 bfb6ffeb
    b        loc_0201974C             @ 02019808 cfffffea
loc_0201980C:
    bl       sub_020054BC             @ 0201980C 2aafffeb
    add      sp, sp, #0x24            @ 02019810 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02019814 f08fbde8
    .word    0x0215FC08          @ 02019818

@ ======================================================================
@ sub_0201981C  [arm]  addr=0x0201981C size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0201981C:
    .arm
    ldr      r1, [pc, #0x30]          @ 0201981C 30109fe5
    ldr      r2, [pc, #0x30]          @ 02019820 30209fe5
    and      r1, r1, r0, lsr #1       @ 02019824 a01001e0
    sub      r0, r0, r1               @ 02019828 010040e0
    and      r1, r0, r2               @ 0201982C 021000e0
    and      r0, r2, r0, lsr #2       @ 02019830 200102e0
    add      r1, r1, r0               @ 02019834 001081e0
    ldr      r0, [pc, #0x1c]          @ 02019838 1c009fe5
    add      r1, r1, r1, lsr #4       @ 0201983C 211281e0
    and      r0, r1, r0               @ 02019840 000001e0
    add      r0, r0, r0, lsr #8       @ 02019844 200480e0
    add      r0, r0, r0, lsr #16      @ 02019848 200880e0
    and      r0, r0, #0xff            @ 0201984C ff0000e2
    bx       lr                       @ 02019850 1eff2fe1
    .word    0x55555555          @ 02019854
    .word    0x33333333          @ 02019858
    .word    0x0F0F0F0F          @ 0201985C

@ ======================================================================
@ sub_02019860  [arm]  addr=0x02019860 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02019860:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02019860 f84f2de9
    ldm      r0, {r2, r3, ip}         @ 02019864 0c1090e8
    add      r4, r0, #0x18            @ 02019868 184080e2
    ldr      lr, [r0, #0xc]           @ 0201986C 0ce090e5
    ldr      r5, [pc, #0x398]         @ 02019870 98539fe5 | ptr 0x02146294
    mov      r7, r4                   @ 02019874 0470a0e1
    mov      r8, #0                   @ 02019878 0080a0e3

@ ======================================================================
@ sub_0201987C  [arm]  addr=0x0201987C size=0xDC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201987C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201987C:
    .arm
    mvn      r1, r3                   @ 0201987C 0310e0e1
    and      r6, r3, ip               @ 02019880 0c6003e0
    and      r1, r1, lr               @ 02019884 0e1001e0
    orr      r1, r6, r1               @ 02019888 011086e1
    ldr      r6, [r7]                 @ 0201988C 006097e5
    add      r1, r2, r1               @ 02019890 011082e0
    ldr      r2, [r5]                 @ 02019894 002095e5
    add      r1, r6, r1               @ 02019898 011086e0
    add      r2, r2, r1               @ 0201989C 012082e0
    lsr      r1, r2, #0x19            @ 020198A0 a21ca0e1
    orr      r1, r1, r2, lsl #7       @ 020198A4 821381e1
    add      r2, r3, r1               @ 020198A8 012083e0
    mvn      r1, r2                   @ 020198AC 0210e0e1
    and      r6, r2, r3               @ 020198B0 036002e0
    and      r1, r1, ip               @ 020198B4 0c1001e0
    orr      r1, r6, r1               @ 020198B8 011086e1
    ldr      r6, [r7, #4]             @ 020198BC 046097e5
    add      r1, lr, r1               @ 020198C0 01108ee0
    ldr      sb, [r5, #4]             @ 020198C4 049095e5
    add      r1, r6, r1               @ 020198C8 011086e0
    add      r6, sb, r1               @ 020198CC 016089e0
    lsr      r1, r6, #0x14            @ 020198D0 261aa0e1
    orr      r1, r1, r6, lsl #12      @ 020198D4 061681e1
    add      lr, r2, r1               @ 020198D8 01e082e0
    mvn      r1, lr                   @ 020198DC 0e10e0e1
    and      r6, lr, r2               @ 020198E0 02600ee0
    and      r1, r1, r3               @ 020198E4 031001e0
    orr      r1, r6, r1               @ 020198E8 011086e1
    ldr      sb, [r7, #8]             @ 020198EC 089097e5
    add      r6, ip, r1               @ 020198F0 01608ce0
    ldr      r1, [r7, #0xc]           @ 020198F4 0c1097e5
    add      sb, sb, r6               @ 020198F8 069089e0
    ldr      sl, [r5, #8]             @ 020198FC 08a095e5
    ldr      r6, [r5, #0xc]           @ 02019900 0c6095e5
    add      sl, sl, sb               @ 02019904 09a08ae0
    lsr      sb, sl, #0xf             @ 02019908 aa97a0e1
    orr      sb, sb, sl, lsl #17      @ 0201990C 8a9889e1
    add      ip, lr, sb               @ 02019910 09c08ee0
    add      r5, r5, #0x10            @ 02019914 105085e2
    add      r7, r7, #0x10            @ 02019918 107087e2
    and      sl, ip, lr               @ 0201991C 0ea00ce0
    mvn      sb, ip                   @ 02019920 0c90e0e1
    and      sb, sb, r2               @ 02019924 029009e0
    orr      sb, sl, sb               @ 02019928 09908ae1
    add      r3, r3, sb               @ 0201992C 093083e0
    add      r1, r1, r3               @ 02019930 031081e0
    add      r3, r6, r1               @ 02019934 013086e0
    lsr      r1, r3, #0xa             @ 02019938 2315a0e1
    orr      r1, r1, r3, lsl #22      @ 0201993C 031b81e1
    add      r3, ip, r1               @ 02019940 01308ce0
    add      r8, r8, #1               @ 02019944 018088e2
    cmp      r8, #4                   @ 02019948 040058e3
    blt      sub_0201987C             @ 0201994C caffffba
    ldr      r1, [pc, #0x2bc]         @ 02019950 bc129fe5 | ptr 0x021461D4
    mov      r6, #0                   @ 02019954 0060a0e3

@ ======================================================================
@ sub_02019958  [arm]  addr=0x02019958 size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02019958
@   - Called from 1 known site(s)
@ ======================================================================
sub_02019958:
    .arm
    mvn      r7, lr                   @ 02019958 0e70e0e1
    ldr      sb, [r1]                 @ 0201995C 009091e5
    and      r8, r3, lr               @ 02019960 0e8003e0
    and      r7, ip, r7               @ 02019964 07700ce0
    orr      r7, r8, r7               @ 02019968 077088e1
    ldr      r8, [r4, sb, lsl #2]     @ 0201996C 098194e7
    add      r2, r2, r7               @ 02019970 072082e0
    ldr      r7, [r5]                 @ 02019974 007095e5
    add      r2, r8, r2               @ 02019978 022088e0
    add      r7, r7, r2               @ 0201997C 027087e0
    lsr      r2, r7, #0x1b            @ 02019980 a72da0e1
    orr      r2, r2, r7, lsl #5       @ 02019984 872282e1
    add      r2, r3, r2               @ 02019988 022083e0
    mvn      r8, ip                   @ 0201998C 0c80e0e1
    ldr      r7, [r1, #4]             @ 02019990 047091e5
    and      sb, r2, ip               @ 02019994 0c9002e0
    and      r8, r3, r8               @ 02019998 088003e0
    orr      sl, sb, r8               @ 0201999C 08a089e1
    mvn      r8, r3                   @ 020199A0 0380e0e1
    ldr      sb, [r1, #8]             @ 020199A4 089091e5
    ldr      fp, [r4, r7, lsl #2]     @ 020199A8 07b194e7
    add      r7, lr, sl               @ 020199AC 0a708ee0
    add      r7, fp, r7               @ 020199B0 07708be0
    ldr      sl, [r5, #4]             @ 020199B4 04a095e5
    ldr      sb, [r4, sb, lsl #2]     @ 020199B8 099194e7
    add      sl, sl, r7               @ 020199BC 07a08ae0
    ldr      r7, [r1, #0xc]           @ 020199C0 0c7091e5
    and      r8, r2, r8               @ 020199C4 088002e0
    ldr      r7, [r4, r7, lsl #2]     @ 020199C8 077194e7
    lsr      fp, sl, #0x17            @ 020199CC aabba0e1
    orr      sl, fp, sl, lsl #9       @ 020199D0 8aa48be1
    add      lr, r2, sl               @ 020199D4 0ae082e0
    ldr      sl, [r5, #8]             @ 020199D8 08a095e5
    and      fp, lr, r3               @ 020199DC 03b00ee0
    orr      r8, fp, r8               @ 020199E0 08808be1
    add      r8, ip, r8               @ 020199E4 08808ce0
    add      r8, sb, r8               @ 020199E8 088089e0
    add      sb, sl, r8               @ 020199EC 08908ae0
    lsr      r8, sb, #0x12            @ 020199F0 2989a0e1
    orr      r8, r8, sb, lsl #14      @ 020199F4 098788e1
    add      ip, lr, r8               @ 020199F8 08c08ee0
    mvn      r8, r2                   @ 020199FC 0280e0e1
    and      sb, lr, r8               @ 02019A00 08900ee0
    ldr      r8, [r5, #0xc]           @ 02019A04 0c8095e5
    add      r5, r5, #0x10            @ 02019A08 105085e2
    add      r1, r1, #0x10            @ 02019A0C 101081e2
    and      sl, ip, r2               @ 02019A10 02a00ce0
    orr      sb, sl, sb               @ 02019A14 09908ae1
    add      r3, r3, sb               @ 02019A18 093083e0
    add      r3, r7, r3               @ 02019A1C 033087e0
    add      r7, r8, r3               @ 02019A20 037088e0
    lsr      r3, r7, #0xc             @ 02019A24 2736a0e1
    orr      r3, r3, r7, lsl #20      @ 02019A28 073a83e1
    add      r3, ip, r3               @ 02019A2C 03308ce0
    add      r6, r6, #1               @ 02019A30 016086e2
    cmp      r6, #4                   @ 02019A34 040056e3
    blt      sub_02019958             @ 02019A38 c6ffffba
    mov      r6, #0                   @ 02019A3C 0060a0e3

@ ======================================================================
@ sub_02019A40  [arm]  addr=0x02019A40 size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02019A40
@   - Called from 1 known site(s)
@ ======================================================================
sub_02019A40:
    .arm
    ldr      r8, [r1]                 @ 02019A40 008091e5
    eor      r7, r3, ip               @ 02019A44 0c7023e0
    eor      r7, lr, r7               @ 02019A48 07702ee0
    ldr      r8, [r4, r8, lsl #2]     @ 02019A4C 088194e7
    add      r2, r2, r7               @ 02019A50 072082e0
    ldr      r7, [r5]                 @ 02019A54 007095e5
    add      r2, r8, r2               @ 02019A58 022088e0
    add      r7, r7, r2               @ 02019A5C 027087e0
    lsr      r2, r7, #0x1c            @ 02019A60 272ea0e1
    orr      r2, r2, r7, lsl #4       @ 02019A64 072282e1
    add      r2, r3, r2               @ 02019A68 022083e0
    ldr      r8, [r1, #4]             @ 02019A6C 048091e5
    eor      r7, r2, r3               @ 02019A70 037022e0
    eor      r7, ip, r7               @ 02019A74 07702ce0
    ldr      r8, [r4, r8, lsl #2]     @ 02019A78 088194e7
    add      r7, lr, r7               @ 02019A7C 07708ee0
    ldr      sb, [r1, #8]             @ 02019A80 089091e5
    ldr      sl, [r5, #4]             @ 02019A84 04a095e5
    add      r7, r8, r7               @ 02019A88 077088e0
    add      r8, sl, r7               @ 02019A8C 07808ae0
    lsr      r7, r8, #0x15            @ 02019A90 a87aa0e1
    orr      r7, r7, r8, lsl #11      @ 02019A94 887587e1
    add      lr, r2, r7               @ 02019A98 07e082e0
    eor      r8, lr, r2               @ 02019A9C 02802ee0
    ldr      r7, [r1, #0xc]           @ 02019AA0 0c7091e5
    ldr      sb, [r4, sb, lsl #2]     @ 02019AA4 099194e7
    eor      r8, r3, r8               @ 02019AA8 088023e0
    add      r8, ip, r8               @ 02019AAC 08808ce0
    add      sb, sb, r8               @ 02019AB0 089089e0
    ldr      sl, [r5, #8]             @ 02019AB4 08a095e5
    ldr      r8, [r4, r7, lsl #2]     @ 02019AB8 078194e7
    add      sb, sl, sb               @ 02019ABC 09908ae0
    lsr      r7, sb, #0x10            @ 02019AC0 2978a0e1
    orr      r7, r7, sb, lsl #16      @ 02019AC4 097887e1
    add      ip, lr, r7               @ 02019AC8 07c08ee0
    eor      r7, ip, lr               @ 02019ACC 0e702ce0
    eor      r7, r2, r7               @ 02019AD0 077022e0
    add      r3, r3, r7               @ 02019AD4 073083e0
    add      r3, r8, r3               @ 02019AD8 033088e0
    ldr      r7, [r5, #0xc]           @ 02019ADC 0c7095e5
    add      r5, r5, #0x10            @ 02019AE0 105085e2
    add      r7, r7, r3               @ 02019AE4 037087e0
    add      r1, r1, #0x10            @ 02019AE8 101081e2
    lsr      r3, r7, #9               @ 02019AEC a734a0e1
    orr      r3, r3, r7, lsl #23      @ 02019AF0 873b83e1
    add      r3, ip, r3               @ 02019AF4 03308ce0
    add      r6, r6, #1               @ 02019AF8 016086e2
    cmp      r6, #4                   @ 02019AFC 040056e3
    blt      sub_02019A40             @ 02019B00 ceffffba
    mov      r8, #0                   @ 02019B04 0080a0e3

@ ======================================================================
@ sub_02019B08  [arm]  addr=0x02019B08 size=0x110  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02019B08
@   - Called from 1 known site(s)
@ ======================================================================
sub_02019B08:
    .arm
    mvn      r6, lr                   @ 02019B08 0e60e0e1
    ldr      r7, [r1]                 @ 02019B0C 007091e5
    orr      r6, r3, r6               @ 02019B10 066083e1
    eor      r6, ip, r6               @ 02019B14 06602ce0
    ldr      r7, [r4, r7, lsl #2]     @ 02019B18 077194e7
    add      r2, r2, r6               @ 02019B1C 062082e0
    ldr      r6, [r5]                 @ 02019B20 006095e5
    add      r2, r7, r2               @ 02019B24 022087e0
    add      r6, r6, r2               @ 02019B28 026086e0
    lsr      r2, r6, #0x1a            @ 02019B2C 262da0e1
    orr      r2, r2, r6, lsl #6       @ 02019B30 062382e1
    add      r2, r3, r2               @ 02019B34 022083e0
    mvn      r6, ip                   @ 02019B38 0c60e0e1
    ldr      sb, [r1, #4]             @ 02019B3C 049091e5
    orr      r6, r2, r6               @ 02019B40 066082e1
    eor      r7, r3, r6               @ 02019B44 067023e0
    ldr      r6, [r1, #8]             @ 02019B48 086091e5
    ldr      sb, [r4, sb, lsl #2]     @ 02019B4C 099194e7
    add      r7, lr, r7               @ 02019B50 07708ee0
    ldr      sl, [r5, #4]             @ 02019B54 04a095e5
    add      r7, sb, r7               @ 02019B58 077089e0
    add      sb, sl, r7               @ 02019B5C 07908ae0
    lsr      r7, sb, #0x16            @ 02019B60 297ba0e1
    orr      sb, r7, sb, lsl #10      @ 02019B64 099587e1
    ldr      r7, [r1, #0xc]           @ 02019B68 0c7091e5
    add      lr, r2, sb               @ 02019B6C 09e082e0
    mvn      sb, r3                   @ 02019B70 0390e0e1
    ldr      r6, [r4, r6, lsl #2]     @ 02019B74 066194e7
    orr      sb, lr, sb               @ 02019B78 09908ee1
    eor      sb, r2, sb               @ 02019B7C 099022e0
    add      sb, ip, sb               @ 02019B80 09908ce0
    add      sb, r6, sb               @ 02019B84 099086e0
    ldr      sl, [r5, #8]             @ 02019B88 08a095e5
    ldr      r6, [r4, r7, lsl #2]     @ 02019B8C 076194e7
    add      sb, sl, sb               @ 02019B90 09908ae0
    lsr      r7, sb, #0x11            @ 02019B94 a978a0e1
    orr      sb, r7, sb, lsl #15      @ 02019B98 899787e1
    ldr      r7, [r5, #0xc]           @ 02019B9C 0c7095e5
    add      ip, lr, sb               @ 02019BA0 09c08ee0
    add      r5, r5, #0x10            @ 02019BA4 105085e2
    add      r1, r1, #0x10            @ 02019BA8 101081e2
    mvn      sb, r2                   @ 02019BAC 0290e0e1
    orr      sb, ip, sb               @ 02019BB0 09908ce1
    eor      sb, lr, sb               @ 02019BB4 09902ee0
    add      r3, r3, sb               @ 02019BB8 093083e0
    add      r3, r6, r3               @ 02019BBC 033086e0
    add      r6, r7, r3               @ 02019BC0 036087e0
    lsr      r3, r6, #0xb             @ 02019BC4 a635a0e1
    orr      r3, r3, r6, lsl #21      @ 02019BC8 863a83e1
    add      r3, ip, r3               @ 02019BCC 03308ce0
    add      r8, r8, #1               @ 02019BD0 018088e2
    cmp      r8, #4                   @ 02019BD4 040058e3
    blt      sub_02019B08             @ 02019BD8 caffffba
    ldr      r6, [r0]                 @ 02019BDC 006090e5
    ldr      r5, [r0, #4]             @ 02019BE0 045090e5
    ldr      r4, [r0, #8]             @ 02019BE4 084090e5
    ldr      r1, [r0, #0xc]           @ 02019BE8 0c1090e5
    add      r6, r6, r2               @ 02019BEC 026086e0
    add      r3, r5, r3               @ 02019BF0 033085e0
    add      r2, r4, ip               @ 02019BF4 0c2084e0
    add      r1, r1, lr               @ 02019BF8 0e1081e0
    str      r6, [r0]                 @ 02019BFC 006080e5
    str      r3, [r0, #4]             @ 02019C00 043080e5
    str      r2, [r0, #8]             @ 02019C04 082080e5
    str      r1, [r0, #0xc]           @ 02019C08 0c1080e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02019C0C f88fbde8
    .word    0x02146294          @ 02019C10
    .word    0x021461D4          @ 02019C14

@ ======================================================================
@ sub_02019C18  [arm]  addr=0x02019C18 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02019C18:
    .arm
    push     {r3, lr}                 @ 02019C18 08402de9
    ldr      lr, [pc, #0x28]          @ 02019C1C 28e09fe5
    mov      r2, #0                   @ 02019C20 0020a0e3
    ldr      ip, [pc, #0x24]          @ 02019C24 24c09fe5
    ldr      r3, [pc, #0x24]          @ 02019C28 24309fe5
    ldr      r1, [pc, #0x24]          @ 02019C2C 24109fe5
    str      lr, [r0]                 @ 02019C30 00e080e5
    str      ip, [r0, #4]             @ 02019C34 04c080e5
    str      r3, [r0, #8]             @ 02019C38 083080e5
    str      r1, [r0, #0xc]           @ 02019C3C 0c1080e5
    str      r2, [r0, #0x10]          @ 02019C40 102080e5
    str      r2, [r0, #0x14]          @ 02019C44 142080e5
    pop      {r3, pc}                 @ 02019C48 0880bde8
    .word    0x67452301          @ 02019C4C
    .word    0xEFCDAB89          @ 02019C50
    .word    0x98BADCFE          @ 02019C54
    .word    0x10325476          @ 02019C58

@ ======================================================================
@ sub_02019C5C  [arm]  addr=0x02019C5C size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02019CB0, sub_02008100
@   - Called from 3 known site(s)
@ ======================================================================
sub_02019C5C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02019C5C f0412de9
    mov      r7, r0                   @ 02019C60 0070a0e1
    ldr      r4, [r7, #0x10]          @ 02019C64 104097e5
    ldr      r0, [r7, #0x14]          @ 02019C68 140097e5
    mov      r5, r2                   @ 02019C6C 0250a0e1
    adds     ip, r4, r5               @ 02019C70 05c094e0
    and      r3, r4, #0x3f            @ 02019C74 3f3004e2
    adc      lr, r0, #0               @ 02019C78 00e0a0e2
    rsb      r4, r3, #0x40            @ 02019C7C 404063e2
    mov      r6, r1                   @ 02019C80 0160a0e1
    str      ip, [r7, #0x10]          @ 02019C84 10c087e5
    str      lr, [r7, #0x14]          @ 02019C88 14e087e5
    cmp      r4, r5                   @ 02019C8C 050054e1
    bls      sub_02019CB0             @ 02019C90 0600009a
    cmp      r5, #0                   @ 02019C94 000055e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 02019C98 f081bd08
    add      r1, r7, #0x18            @ 02019C9C 181087e2
    mov      r0, r6                   @ 02019CA0 0600a0e1
    add      r1, r1, r3               @ 02019CA4 031081e0
    bl       sub_02008100             @ 02019CA8 14b9ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02019CAC f081bde8

@ ======================================================================
@ sub_02019CB0  [arm]  addr=0x02019CB0 size=0x5C  category=unknown
@   - Contains a loop
@   - Calls: sub_02008100, sub_02019860, sub_02019D0C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02019CB0:
    .arm
    add      r1, r7, #0x18            @ 02019CB0 181087e2
    mov      r0, r6                   @ 02019CB4 0600a0e1
    mov      r2, r4                   @ 02019CB8 0420a0e1
    add      r1, r1, r3               @ 02019CBC 031081e0
    bl       sub_02008100             @ 02019CC0 0eb9ffeb
    mov      r0, r7                   @ 02019CC4 0700a0e1
    bl       sub_02019860             @ 02019CC8 e4feffeb
    sub      r5, r5, r4               @ 02019CCC 045045e0
    lsr      r8, r5, #6               @ 02019CD0 2583a0e1
    cmp      r8, #0                   @ 02019CD4 000058e3
    add      r6, r6, r4               @ 02019CD8 046086e0
    ble      sub_02019D0C             @ 02019CDC 0a0000da
    mov      r4, #0x40                @ 02019CE0 4040a0e3
loc_02019CE4:
    mov      r0, r6                   @ 02019CE4 0600a0e1
    mov      r2, r4                   @ 02019CE8 0420a0e1
    add      r1, r7, #0x18            @ 02019CEC 181087e2
    bl       sub_02008100             @ 02019CF0 02b9ffeb
    mov      r0, r7                   @ 02019CF4 0700a0e1
    add      r6, r6, #0x40            @ 02019CF8 406086e2
    bl       sub_02019860             @ 02019CFC d7feffeb
    sub      r8, r8, #1               @ 02019D00 018048e2
    cmp      r8, #0                   @ 02019D04 000058e3
    bgt      loc_02019CE4             @ 02019D08 f5ffffca

@ ======================================================================
@ sub_02019D0C  [arm]  addr=0x02019D0C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008100
@   - Called from 1 known site(s)
@ ======================================================================
sub_02019D0C:
    .arm
    ands     r2, r5, #0x3f            @ 02019D0C 3f2015e2
    popeq    {r4, r5, r6, r7, r8, pc} @ 02019D10 f081bd08
    mov      r0, r6                   @ 02019D14 0600a0e1
    add      r1, r7, #0x18            @ 02019D18 181087e2
    bl       sub_02008100             @ 02019D1C f7b8ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02019D20 f081bde8

@ ======================================================================
@ sub_02019D24  [arm]  addr=0x02019D24 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02019C5C, sub_02007F88, sub_02019860, sub_02019DA0
@   - Called from 2 known site(s)
@ ======================================================================
sub_02019D24:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02019D24 f0412de9
    mov      r5, r0                   @ 02019D28 0050a0e1
    ldr      r2, [r5, #0x14]          @ 02019D2C 142095e5
    mov      r4, r1                   @ 02019D30 0140a0e1
    ldr      ip, [r5, #0x10]          @ 02019D34 10c095e5
    lsl      r7, r2, #3               @ 02019D38 8271a0e1
    ldr      r1, [pc, #0x90]          @ 02019D3C 90109fe5 | ptr 0x021461D0
    mov      r2, #1                   @ 02019D40 0120a0e3
    orr      r7, r7, ip, lsr #29      @ 02019D44 ac7e87e1
    lsl      r6, ip, #3               @ 02019D48 8c61a0e1
    bl       sub_02019C5C             @ 02019D4C c2ffffeb
    ldr      r0, [r5, #0x10]          @ 02019D50 100095e5
    mov      r1, #0                   @ 02019D54 0010a0e3
    and      r8, r0, #0x3f            @ 02019D58 3f8000e2
    rsb      r2, r8, #0x40            @ 02019D5C 402068e2
    cmp      r2, #8                   @ 02019D60 080052e3
    bhs      loc_02019D84             @ 02019D64 0600002a
    add      r0, r5, #0x18            @ 02019D68 180085e2
    add      r0, r0, r8               @ 02019D6C 080080e0
    mov      r8, r1                   @ 02019D70 0180a0e1
    bl       sub_02007F88             @ 02019D74 83b8ffeb
    mov      r0, r5                   @ 02019D78 0500a0e1
    bl       sub_02019860             @ 02019D7C b7feffeb
    mov      r2, #0x40                @ 02019D80 4020a0e3
loc_02019D84:
    cmp      r2, #8                   @ 02019D84 080052e3
    bls      sub_02019DA0             @ 02019D88 0400009a
    add      r0, r5, #0x18            @ 02019D8C 180085e2
    add      r0, r0, r8               @ 02019D90 080080e0
    sub      r2, r2, #8               @ 02019D94 082042e2
    mov      r1, #0                   @ 02019D98 0010a0e3
    bl       sub_02007F88             @ 02019D9C 79b8ffeb

@ ======================================================================
@ sub_02019DA0  [arm]  addr=0x02019DA0 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02019860, sub_02008100, sub_02007F88
@   - Called from 1 known site(s)
@ ======================================================================
sub_02019DA0:
    .arm
    mov      r0, r5                   @ 02019DA0 0500a0e1
    str      r6, [r5, #0x50]          @ 02019DA4 506085e5
    str      r7, [r5, #0x54]          @ 02019DA8 547085e5
    bl       sub_02019860             @ 02019DAC abfeffeb
    mov      r0, r5                   @ 02019DB0 0500a0e1
    mov      r1, r4                   @ 02019DB4 0410a0e1
    mov      r2, #0x10                @ 02019DB8 1020a0e3
    bl       sub_02008100             @ 02019DBC cfb8ffeb
    mov      r0, r5                   @ 02019DC0 0500a0e1
    mov      r1, #0                   @ 02019DC4 0010a0e3
    mov      r2, #0x58                @ 02019DC8 5820a0e3
    bl       sub_02007F88             @ 02019DCC 6db8ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02019DD0 f081bde8
    .word    0x021461D0          @ 02019DD4

@ ======================================================================
@ sub_02019DD8  [arm]  addr=0x02019DD8 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A880
@   - Called from 0 known site(s)
@ ======================================================================
sub_02019DD8:
    .arm
    push     {r4, r5, r6, lr}         @ 02019DD8 70402de9
    mov      r6, r0                   @ 02019DDC 0060a0e1
    ldr      r4, [r6, #0x2c]          @ 02019DE0 2c4096e5
    mov      r1, #0                   @ 02019DE4 0010a0e3
    ldr      r5, [r6, #0x4c]          @ 02019DE8 4c5096e5
    str      r1, [r6, #0x2c]          @ 02019DEC 2c1086e5
    str      r1, [r6, #0x4c]          @ 02019DF0 4c1086e5
    bl       sub_0201A880             @ 02019DF4 a10200eb
    str      r4, [r6, #0x2c]          @ 02019DF8 2c4086e5
    str      r5, [r6, #0x4c]          @ 02019DFC 4c5086e5
    pop      {r4, r5, r6, pc}         @ 02019E00 7080bde8

@ ======================================================================
@ sub_02019E04  [arm]  addr=0x02019E04 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F88, sub_02019E84
@   - Called from 1 known site(s)
@ ======================================================================
sub_02019E04:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02019E04 f0472de9
    movs     r7, r2                   @ 02019E08 0270b0e1
    mov      sb, r0                   @ 02019E0C 0090a0e1
    mov      r8, r1                   @ 02019E10 0180a0e1
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02019E14 f087bd08
    ldr      sl, [pc, #0x70]          @ 02019E18 70a09fe5 | ptr 0x02146394
    add      r5, sb, #0x14            @ 02019E1C 145089e2
    mov      r4, #0                   @ 02019E20 0040a0e3
loc_02019E24:
    ldr      r0, [sb, #0x54]          @ 02019E24 540099e5
    mov      r1, r8                   @ 02019E28 0810a0e1
    rsb      r6, r0, #0x40            @ 02019E2C 406060e2
    cmp      r6, r7                   @ 02019E30 070056e1
    movhi    r6, r7                   @ 02019E34 0760a081
    mov      r2, r6                   @ 02019E38 0620a0e1
    add      r0, r5, r0               @ 02019E3C 000085e0
    bl       sub_02007F88             @ 02019E40 50b8ffeb
    ldr      r0, [sb, #0x54]          @ 02019E44 540099e5
    sub      r7, r7, r6               @ 02019E48 067047e0
    add      r0, r0, r6               @ 02019E4C 060080e0
    str      r0, [sb, #0x54]          @ 02019E50 540089e5
    cmp      r0, #0x40                @ 02019E54 400050e3
    blo      sub_02019E84             @ 02019E58 0900003a
    ldr      r1, [sl]                 @ 02019E5C 00109ae5
    mov      r0, sb                   @ 02019E60 0900a0e1
    blx      r1                       @ 02019E64 31ff2fe1
    ldr      r0, [sb, #0x58]          @ 02019E68 580099e5
    str      r4, [sb, #0x54]          @ 02019E6C 544089e5
    adds     r0, r0, #1               @ 02019E70 010090e2
    str      r0, [sb, #0x58]          @ 02019E74 580089e5
    ldreq    r0, [sb, #0x5c]          @ 02019E78 5c009905
    addeq    r0, r0, #1               @ 02019E7C 01008002
    streq    r0, [sb, #0x5c]          @ 02019E80 5c008905

@ ======================================================================
@ sub_02019E84  [arm]  addr=0x02019E84 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02019E84:
    .arm
    cmp      r7, #0                   @ 02019E84 000057e3
    bne      loc_02019E24             @ 02019E88 e5ffff1a
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02019E8C f087bde8
    .word    0x02146394          @ 02019E90

@ ======================================================================
@ sub_02019E94  [arm]  addr=0x02019E94 size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02019E94:
    .arm
    ldr      r1, [pc, #0x24]          @ 02019E94 24109fe5
    cmp      r0, #0                   @ 02019E98 000050e3
    ldr      r2, [r1]                 @ 02019E9C 002091e5
    str      r0, [r1]                 @ 02019EA0 000081e5
    ldrne    r1, [pc, #0x18]          @ 02019EA4 18109f15 | func pointer
    ldrne    r0, [pc, #0x18]          @ 02019EA8 18009f15 | ptr 0x02146394
    ldreq    r1, [pc, #0x18]          @ 02019EAC 18109f05 | func pointer
    ldreq    r0, [pc, #0x10]          @ 02019EB0 10009f05 | ptr 0x02146394
    str      r1, [r0]                 @ 02019EB4 001080e5
    mov      r0, r2                   @ 02019EB8 0200a0e1
    bx       lr                       @ 02019EBC 1eff2fe1
    .word    0x02160030          @ 02019EC0
    .word    0x02019DD8          @ 02019EC4 | func pointer -> sub_02019DD8
    .word    0x02146394          @ 02019EC8
    .word    0x0201A880          @ 02019ECC | func pointer -> sub_0201A880

@ ======================================================================
@ sub_02019ED0  [arm]  addr=0x02019ED0 size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02019ED0:
    .arm
    push     {r4, lr}                 @ 02019ED0 10402de9
    ldr      lr, [pc, #0x34]          @ 02019ED4 34e09fe5
    mov      r4, #0                   @ 02019ED8 0040a0e3
    ldr      ip, [pc, #0x30]          @ 02019EDC 30c09fe5
    ldr      r3, [pc, #0x30]          @ 02019EE0 30309fe5
    ldr      r2, [pc, #0x30]          @ 02019EE4 30209fe5
    ldr      r1, [pc, #0x30]          @ 02019EE8 30109fe5
    str      r4, [r0, #0x58]          @ 02019EEC 584080e5
    str      r4, [r0, #0x5c]          @ 02019EF0 5c4080e5
    str      r4, [r0, #0x54]          @ 02019EF4 544080e5
    str      lr, [r0]                 @ 02019EF8 00e080e5
    str      ip, [r0, #4]             @ 02019EFC 04c080e5
    str      r3, [r0, #8]             @ 02019F00 083080e5
    str      r2, [r0, #0xc]           @ 02019F04 0c2080e5
    str      r1, [r0, #0x10]          @ 02019F08 101080e5
    pop      {r4, pc}                 @ 02019F0C 1080bde8
    .word    0x67452301          @ 02019F10
    .word    0xEFCDAB89          @ 02019F14
    .word    0x98BADCFE          @ 02019F18
    .word    0x10325476          @ 02019F1C
    .word    0xC3D2E1F0          @ 02019F20

@ ======================================================================
@ sub_02019F24  [arm]  addr=0x02019F24 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008100, sub_02019FA8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02019F24:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02019F24 f0472de9
    movs     r7, r2                   @ 02019F28 0270b0e1
    mov      sb, r0                   @ 02019F2C 0090a0e1
    mov      r8, r1                   @ 02019F30 0180a0e1
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02019F34 f087bd08
    ldr      sl, [pc, #0x74]          @ 02019F38 74a09fe5 | ptr 0x02146394
    add      r5, sb, #0x14            @ 02019F3C 145089e2
    mov      r4, #0                   @ 02019F40 0040a0e3
loc_02019F44:
    ldr      r1, [sb, #0x54]          @ 02019F44 541099e5
    mov      r0, r8                   @ 02019F48 0800a0e1
    rsb      r6, r1, #0x40            @ 02019F4C 406061e2
    cmp      r6, r7                   @ 02019F50 070056e1
    movhi    r6, r7                   @ 02019F54 0760a081
    mov      r2, r6                   @ 02019F58 0620a0e1
    add      r1, r5, r1               @ 02019F5C 011085e0
    bl       sub_02008100             @ 02019F60 66b8ffeb
    ldr      r0, [sb, #0x54]          @ 02019F64 540099e5
    add      r8, r8, r6               @ 02019F68 068088e0
    add      r0, r0, r6               @ 02019F6C 060080e0
    str      r0, [sb, #0x54]          @ 02019F70 540089e5
    cmp      r0, #0x40                @ 02019F74 400050e3
    sub      r7, r7, r6               @ 02019F78 067047e0
    blo      sub_02019FA8             @ 02019F7C 0900003a
    ldr      r1, [sl]                 @ 02019F80 00109ae5
    mov      r0, sb                   @ 02019F84 0900a0e1
    blx      r1                       @ 02019F88 31ff2fe1
    ldr      r0, [sb, #0x58]          @ 02019F8C 580099e5
    str      r4, [sb, #0x54]          @ 02019F90 544089e5
    adds     r0, r0, #1               @ 02019F94 010090e2
    str      r0, [sb, #0x58]          @ 02019F98 580089e5
    ldreq    r0, [sb, #0x5c]          @ 02019F9C 5c009905
    addeq    r0, r0, #1               @ 02019FA0 01008002
    streq    r0, [sb, #0x5c]          @ 02019FA4 5c008905

@ ======================================================================
@ sub_02019FA8  [arm]  addr=0x02019FA8 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02019FA8:
    .arm
    cmp      r7, #0                   @ 02019FA8 000057e3
    bne      loc_02019F44             @ 02019FAC e4ffff1a
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02019FB0 f087bde8
    .word    0x02146394          @ 02019FB4

@ ======================================================================
@ sub_02019FB8  [arm]  addr=0x02019FB8 size=0x1F8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02019F24, sub_02019E04, sub_02008100
@   - Called from 0 known site(s)
@ ======================================================================
sub_02019FB8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02019FB8 f8402de9
    sub      sp, sp, #8               @ 02019FBC 08d04de2
    mov      r4, r0                   @ 02019FC0 0040a0e1
    ldr      r3, [r4, #0x54]          @ 02019FC4 543094e5
    ldr      r2, [r4, #0x58]          @ 02019FC8 582094e5
    lsl      r3, r3, #3               @ 02019FCC 8331a0e1
    add      r7, r3, r2, lsl #9       @ 02019FD0 827483e0
    lsr      r5, r7, #0x18            @ 02019FD4 275ca0e1
    lsr      r3, r7, #8               @ 02019FD8 2734a0e1
    lsl      r6, r7, #8               @ 02019FDC 0764a0e1
    lsl      r7, r7, #0x18            @ 02019FE0 077ca0e1
    and      r5, r5, #0xff            @ 02019FE4 ff5005e2
    and      r3, r3, #0xff00          @ 02019FE8 ff3c03e2
    and      r6, r6, #0xff0000        @ 02019FEC ff6806e2
    orr      r3, r5, r3               @ 02019FF0 033085e1
    and      r5, r7, #0xff000000      @ 02019FF4 ff5407e2
    orr      r3, r6, r3               @ 02019FF8 033086e1
    orr      r3, r5, r3               @ 02019FFC 033085e1
    str      r3, [sp, #4]             @ 0201A000 04308de5
    ldr      r3, [r4, #0x5c]          @ 0201A004 5c3094e5
    lsr      r2, r2, #0x17            @ 0201A008 a22ba0e1
    add      r6, r2, r3, lsl #9       @ 0201A00C 836482e0
    lsr      r3, r6, #0x18            @ 0201A010 263ca0e1
    lsr      r2, r6, #8               @ 0201A014 2624a0e1
    lsl      r5, r6, #8               @ 0201A018 0654a0e1
    lsl      r7, r6, #0x18            @ 0201A01C 067ca0e1
    mov      r6, r1                   @ 0201A020 0160a0e1
    and      r3, r3, #0xff            @ 0201A024 ff3003e2
    and      r1, r2, #0xff00          @ 0201A028 ff1c02e2
    and      r2, r5, #0xff0000        @ 0201A02C ff2805e2
    orr      r1, r3, r1               @ 0201A030 011083e1
    and      r3, r7, #0xff000000      @ 0201A034 ff3407e2
    orr      r1, r2, r1               @ 0201A038 011082e1
    orr      r2, r3, r1               @ 0201A03C 012083e1
    ldr      r1, [pc, #0x160]         @ 0201A040 60119fe5 | ptr 0x0211BCE0
    str      r2, [sp]                 @ 0201A044 00208de5
    mov      r2, #1                   @ 0201A048 0120a0e3
    bl       sub_02019F24             @ 0201A04C b4ffffeb
    ldr      r0, [r4, #0x54]          @ 0201A050 540094e5
    rsb      r2, r0, #0x40            @ 0201A054 402060e2
    cmp      r2, #8                   @ 0201A058 080052e3
    bhs      loc_0201A06C             @ 0201A05C 0200002a
    ldr      r1, [pc, #0x144]         @ 0201A060 44119fe5 | ptr 0x0211BCE1
    mov      r0, r4                   @ 0201A064 0400a0e1
    bl       sub_02019F24             @ 0201A068 adffffeb
loc_0201A06C:
    ldr      r1, [r4, #0x54]          @ 0201A06C 541094e5
    mov      r0, r4                   @ 0201A070 0400a0e1
    rsb      r2, r1, #0x38            @ 0201A074 382061e2
    mov      r1, #0                   @ 0201A078 0010a0e3
    bl       sub_02019E04             @ 0201A07C 60ffffeb
    add      r1, sp, #0               @ 0201A080 00108de2
    mov      r0, r4                   @ 0201A084 0400a0e1
    mov      r2, #8                   @ 0201A088 0820a0e3
    bl       sub_02019F24             @ 0201A08C a4ffffeb
    ldm      r4, {r5, ip}             @ 0201A090 201094e8
    lsr      r1, r5, #0x18            @ 0201A094 251ca0e1
    and      r7, r1, #0xff            @ 0201A098 ff7001e2
    mov      r1, r6                   @ 0201A09C 0610a0e1
    lsl      r6, r5, #0x18            @ 0201A0A0 056ca0e1
    and      lr, r6, #0xff000000      @ 0201A0A4 ffe406e2
    lsl      r6, r5, #8               @ 0201A0A8 0564a0e1
    lsr      r5, r5, #8               @ 0201A0AC 2554a0e1
    and      r5, r5, #0xff00          @ 0201A0B0 ff5c05e2
    and      r6, r6, #0xff0000        @ 0201A0B4 ff6806e2
    orr      r5, r7, r5               @ 0201A0B8 055087e1
    orr      r5, r6, r5               @ 0201A0BC 055086e1
    orr      r5, lr, r5               @ 0201A0C0 05508ee1
    lsr      r6, ip, #0x18            @ 0201A0C4 2c6ca0e1
    str      r5, [r4]                 @ 0201A0C8 005084e5
    lsr      r5, ip, #8               @ 0201A0CC 2c54a0e1
    ldr      r3, [r4, #8]             @ 0201A0D0 083094e5
    and      r6, r6, #0xff            @ 0201A0D4 ff6006e2
    and      r5, r5, #0xff00          @ 0201A0D8 ff5c05e2
    orr      r6, r6, r5               @ 0201A0DC 056086e1
    lsr      r5, r3, #0x18            @ 0201A0E0 235ca0e1
    and      lr, r5, #0xff            @ 0201A0E4 ffe005e2
    lsl      r5, ip, #0x18            @ 0201A0E8 0c5ca0e1
    and      r7, r5, #0xff000000      @ 0201A0EC ff7405e2
    lsl      r5, ip, #8               @ 0201A0F0 0c54a0e1
    and      r5, r5, #0xff0000        @ 0201A0F4 ff5805e2
    orr      r5, r5, r6               @ 0201A0F8 065085e1
    orr      r6, r7, r5               @ 0201A0FC 056087e1
    lsr      r5, r3, #8               @ 0201A100 2354a0e1
    and      r5, r5, #0xff00          @ 0201A104 ff5c05e2
    ldr      r2, [r4, #0xc]           @ 0201A108 0c2094e5
    str      r6, [r4, #4]             @ 0201A10C 046084e5
    lsr      r6, r2, #0x18            @ 0201A110 226ca0e1
    orr      lr, lr, r5               @ 0201A114 05e08ee1
    lsr      r5, r2, #8               @ 0201A118 2254a0e1
    ldr      r0, [r4, #0x10]          @ 0201A11C 100094e5
    and      r6, r6, #0xff            @ 0201A120 ff6006e2
    and      r5, r5, #0xff00          @ 0201A124 ff5c05e2
    orr      ip, r6, r5               @ 0201A128 05c086e1
    lsr      r5, r0, #0x18            @ 0201A12C 205ca0e1
    and      r6, r5, #0xff            @ 0201A130 ff6005e2
    lsl      r5, r3, #0x18            @ 0201A134 035ca0e1
    lsl      r3, r3, #8               @ 0201A138 0334a0e1
    and      r3, r3, #0xff0000        @ 0201A13C ff3803e2
    and      r5, r5, #0xff000000      @ 0201A140 ff5405e2
    orr      r3, r3, lr               @ 0201A144 0e3083e1
    orr      r3, r5, r3               @ 0201A148 033085e1
    str      r3, [r4, #8]             @ 0201A14C 083084e5
    lsl      r3, r2, #8               @ 0201A150 0234a0e1
    lsl      r2, r2, #0x18            @ 0201A154 022ca0e1
    and      lr, r2, #0xff000000      @ 0201A158 ffe402e2
    and      r2, r3, #0xff0000        @ 0201A15C ff2803e2
    orr      r2, r2, ip               @ 0201A160 0c2082e1
    orr      r3, lr, r2               @ 0201A164 02308ee1
    lsr      r5, r0, #8               @ 0201A168 2054a0e1
    lsl      ip, r0, #8               @ 0201A16C 00c4a0e1
    and      r2, r5, #0xff00          @ 0201A170 ff2c05e2
    lsl      lr, r0, #0x18            @ 0201A174 00eca0e1
    orr      r0, r6, r2               @ 0201A178 020086e1
    and      r5, ip, #0xff0000        @ 0201A17C ff580ce2
    and      r2, lr, #0xff000000      @ 0201A180 ff240ee2
    orr      r0, r5, r0               @ 0201A184 000085e1
    orr      r5, r2, r0               @ 0201A188 005082e1
    mov      r0, r4                   @ 0201A18C 0400a0e1
    mov      r2, #0x14                @ 0201A190 1420a0e3
    str      r3, [r4, #0xc]           @ 0201A194 0c3084e5
    str      r5, [r4, #0x10]          @ 0201A198 105084e5
    bl       sub_02008100             @ 0201A19C d7b7ffeb
    add      sp, sp, #8               @ 0201A1A0 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0201A1A4 f880bde8
    .word    0x0211BCE0          @ 0201A1A8
    .word    0x0211BCE1          @ 0201A1AC

@ ======================================================================
@ sub_0201A1B0  [arm]  addr=0x0201A1B0 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A244
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A1B0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0201A1B0 f0412de9
    sub      sp, sp, #0x98            @ 0201A1B4 98d04de2
    ldr      lr, [pc, #0x74]          @ 0201A1B8 74e09fe5 | ptr 0x0211BCEC
    add      ip, sp, #8               @ 0201A1BC 08c08de2
    mov      r8, r0                   @ 0201A1C0 0080a0e1
    mov      r7, r1                   @ 0201A1C4 0170a0e1
    mov      r6, r2                   @ 0201A1C8 0260a0e1
    mov      r5, r3                   @ 0201A1CC 0350a0e1
    mov      r4, ip                   @ 0201A1D0 0c40a0e1
    ldm      lr!, {r0, r1, r2, r3}    @ 0201A1D4 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0201A1D8 0f00ace8
    ldm      lr, {r0, r1, r2}         @ 0201A1DC 07009ee8
    stm      ip, {r0, r1, r2}         @ 0201A1E0 07008ce8
    add      lr, sp, #0x38            @ 0201A1E4 38e08de2
    add      ip, sp, #0x24            @ 0201A1E8 24c08de2
    str      lr, [sp, #0x10]          @ 0201A1EC 10e08de5
    ldr      lr, [pc, #0x40]          @ 0201A1F0 40e09fe5 | func pointer
    str      ip, [sp, #0x14]          @ 0201A1F4 14c08de5
    ldr      ip, [pc, #0x3c]          @ 0201A1F8 3cc09fe5 | func pointer
    str      lr, [sp, #0x18]          @ 0201A1FC 18e08de5
    ldr      lr, [pc, #0x38]          @ 0201A200 38e09fe5 | func pointer
    str      ip, [sp, #0x1c]          @ 0201A204 1cc08de5
    ldr      ip, [sp, #0xb0]          @ 0201A208 b0c09de5
    str      lr, [sp, #0x20]          @ 0201A20C 20e08de5
    str      ip, [sp]                 @ 0201A210 00c08de5
    mov      r3, r5                   @ 0201A214 0530a0e1
    mov      r0, r8                   @ 0201A218 0800a0e1
    mov      r1, r7                   @ 0201A21C 0710a0e1
    mov      r2, r6                   @ 0201A220 0620a0e1
    str      r4, [sp, #4]             @ 0201A224 04408de5
    bl       sub_0201A244             @ 0201A228 050000eb
    add      sp, sp, #0x98            @ 0201A22C 98d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0201A230 f081bde8
    .word    0x0211BCEC          @ 0201A234
    .word    0x02019ED0          @ 0201A238 | func pointer -> sub_02019ED0
    .word    0x02019F24          @ 0201A23C | func pointer -> sub_02019F24
    .word    0x02019FB8          @ 0201A240 | func pointer -> sub_02019FB8

@ ======================================================================
@ sub_0201A244  [arm]  addr=0x0201A244 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A2C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A244:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0201A244 f8432de9
    sub      sp, sp, #0xc0            @ 0201A248 c0d04de2
    ldr      r5, [sp, #0xe0]          @ 0201A24C e0509de5
    ldr      r4, [sp, #0xe4]          @ 0201A250 e4409de5
    mov      r8, r1                   @ 0201A254 0180a0e1
    movs     sb, r0                   @ 0201A258 0090b0e1
    mov      r7, r2                   @ 0201A25C 0270a0e1
    cmpne    r8, #0                   @ 0201A260 00005813
    mov      r6, r3                   @ 0201A264 0360a0e1
    cmpne    r7, #0                   @ 0201A268 00005713
    cmpne    r6, #0                   @ 0201A26C 00005613
    cmpne    r5, #0                   @ 0201A270 00005513
    cmpne    r4, #0                   @ 0201A274 00005413
    addeq    sp, sp, #0xc0            @ 0201A278 c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0201A27C f883bd08
    ldr      r0, [r4, #4]             @ 0201A280 040094e5
    cmp      r5, r0                   @ 0201A284 000055e1
    bls      sub_0201A2C4             @ 0201A288 0d00009a
    ldr      r0, [r4, #8]             @ 0201A28C 080094e5
    ldr      r1, [r4, #0x10]          @ 0201A290 101094e5
    blx      r1                       @ 0201A294 31ff2fe1
    ldr      r0, [r4, #8]             @ 0201A298 080094e5
    ldr      r3, [r4, #0x14]          @ 0201A29C 143094e5
    mov      r1, r6                   @ 0201A2A0 0610a0e1
    mov      r2, r5                   @ 0201A2A4 0520a0e1
    blx      r3                       @ 0201A2A8 33ff2fe1
    add      r6, sp, #0x80            @ 0201A2AC 80608de2
    ldr      r0, [r4, #8]             @ 0201A2B0 080094e5
    ldr      r2, [r4, #0x18]          @ 0201A2B4 182094e5
    mov      r1, r6                   @ 0201A2B8 0610a0e1
    blx      r2                       @ 0201A2BC 32ff2fe1
    ldr      r5, [r4]                 @ 0201A2C0 005094e5

@ ======================================================================
@ sub_0201A2C4  [arm]  addr=0x0201A2C4 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A2EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A2C4:
    .arm
    cmp      r5, #0                   @ 0201A2C4 000055e3
    mov      r0, #0                   @ 0201A2C8 0000a0e3
    bls      sub_0201A2EC             @ 0201A2CC 0600009a
    add      r1, sp, #0x40            @ 0201A2D0 40108de2

@ ======================================================================
@ sub_0201A2D4  [arm]  addr=0x0201A2D4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A2D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A2D4:
    .arm
    ldrb     r2, [r6, r0]             @ 0201A2D4 0020d6e7
    eor      r2, r2, #0x36            @ 0201A2D8 362022e2
    strb     r2, [r1, r0]             @ 0201A2DC 0020c1e7
    add      r0, r0, #1               @ 0201A2E0 010080e2
    cmp      r0, r5                   @ 0201A2E4 050050e1
    blo      sub_0201A2D4             @ 0201A2E8 f9ffff3a

@ ======================================================================
@ sub_0201A2EC  [arm]  addr=0x0201A2EC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A2EC:
    .arm
    ldr      r1, [r4, #4]             @ 0201A2EC 041094e5
    cmp      r0, r1                   @ 0201A2F0 010050e1
    bhs      loc_0201A314             @ 0201A2F4 0600002a
    mov      r3, #0x36                @ 0201A2F8 3630a0e3
    add      r2, sp, #0x40            @ 0201A2FC 40208de2

@ ======================================================================
@ sub_0201A300  [arm]  addr=0x0201A300 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A300, sub_0201A380
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A300:
    .arm
    strb     r3, [r2, r0]             @ 0201A300 0030c2e7
    ldr      r1, [r4, #4]             @ 0201A304 041094e5
    add      r0, r0, #1               @ 0201A308 010080e2
    cmp      r0, r1                   @ 0201A30C 010050e1
    blo      sub_0201A300             @ 0201A310 faffff3a
loc_0201A314:
    ldr      r0, [r4, #8]             @ 0201A314 080094e5
    ldr      r1, [r4, #0x10]          @ 0201A318 101094e5
    blx      r1                       @ 0201A31C 31ff2fe1
    ldr      r0, [r4, #8]             @ 0201A320 080094e5
    ldr      r2, [r4, #4]             @ 0201A324 042094e5
    ldr      r3, [r4, #0x14]          @ 0201A328 143094e5
    add      r1, sp, #0x40            @ 0201A32C 40108de2
    blx      r3                       @ 0201A330 33ff2fe1
    ldr      r0, [r4, #8]             @ 0201A334 080094e5
    ldr      r3, [r4, #0x14]          @ 0201A338 143094e5
    mov      r1, r8                   @ 0201A33C 0810a0e1
    mov      r2, r7                   @ 0201A340 0720a0e1
    blx      r3                       @ 0201A344 33ff2fe1
    ldr      r0, [r4, #8]             @ 0201A348 080094e5
    ldr      r1, [r4, #0xc]           @ 0201A34C 0c1094e5
    ldr      r2, [r4, #0x18]          @ 0201A350 182094e5
    blx      r2                       @ 0201A354 32ff2fe1
    cmp      r5, #0                   @ 0201A358 000055e3
    mov      r3, #0                   @ 0201A35C 0030a0e3
    bls      sub_0201A380             @ 0201A360 0600009a
    add      r0, sp, #0               @ 0201A364 00008de2

@ ======================================================================
@ sub_0201A368  [arm]  addr=0x0201A368 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A368
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A368:
    .arm
    ldrb     r1, [r6, r3]             @ 0201A368 0310d6e7
    eor      r1, r1, #0x5c            @ 0201A36C 5c1021e2
    strb     r1, [r0, r3]             @ 0201A370 0310c0e7
    add      r3, r3, #1               @ 0201A374 013083e2
    cmp      r3, r5                   @ 0201A378 050053e1
    blo      sub_0201A368             @ 0201A37C f9ffff3a

@ ======================================================================
@ sub_0201A380  [arm]  addr=0x0201A380 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A380:
    .arm
    ldr      r0, [r4, #4]             @ 0201A380 040094e5
    cmp      r3, r0                   @ 0201A384 000053e1
    bhs      loc_0201A3A8             @ 0201A388 0600002a
    mov      r2, #0x5c                @ 0201A38C 5c20a0e3
    add      r1, sp, #0               @ 0201A390 00108de2

@ ======================================================================
@ sub_0201A394  [arm]  addr=0x0201A394 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A394
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A394:
    .arm
    strb     r2, [r1, r3]             @ 0201A394 0320c1e7
    ldr      r0, [r4, #4]             @ 0201A398 040094e5
    add      r3, r3, #1               @ 0201A39C 013083e2
    cmp      r3, r0                   @ 0201A3A0 000053e1
    blo      sub_0201A394             @ 0201A3A4 faffff3a
loc_0201A3A8:
    ldr      r0, [r4, #8]             @ 0201A3A8 080094e5
    ldr      r1, [r4, #0x10]          @ 0201A3AC 101094e5
    blx      r1                       @ 0201A3B0 31ff2fe1
    ldr      r0, [r4, #8]             @ 0201A3B4 080094e5
    ldr      r2, [r4, #4]             @ 0201A3B8 042094e5
    ldr      r3, [r4, #0x14]          @ 0201A3BC 143094e5
    add      r1, sp, #0               @ 0201A3C0 00108de2
    blx      r3                       @ 0201A3C4 33ff2fe1
    ldr      r0, [r4, #8]             @ 0201A3C8 080094e5
    ldr      r1, [r4, #0xc]           @ 0201A3CC 0c1094e5
    ldr      r2, [r4]                 @ 0201A3D0 002094e5
    ldr      r3, [r4, #0x14]          @ 0201A3D4 143094e5
    blx      r3                       @ 0201A3D8 33ff2fe1
    ldr      r0, [r4, #8]             @ 0201A3DC 080094e5
    ldr      r2, [r4, #0x18]          @ 0201A3E0 182094e5
    mov      r1, sb                   @ 0201A3E4 0910a0e1
    blx      r2                       @ 0201A3E8 32ff2fe1
    add      sp, sp, #0xc0            @ 0201A3EC c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0201A3F0 f883bde8

@ ======================================================================
@ sub_0201A3F4  [arm]  addr=0x0201A3F4 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A3F4:
    .arm
    push     {r3, lr}                 @ 0201A3F4 08402de9
    mov      ip, #0                   @ 0201A3F8 00c0a0e3
    mov      r2, ip                   @ 0201A3FC 0c20a0e1

@ ======================================================================
@ sub_0201A400  [arm]  addr=0x0201A400 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A400:
    .arm
    mov      r3, ip                   @ 0201A400 0c30a0e1
    mov      lr, r2                   @ 0201A404 02e0a0e1

@ ======================================================================
@ sub_0201A408  [arm]  addr=0x0201A408 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A408, sub_0201A400
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A408:
    .arm
    tst      r3, #0x80                @ 0201A408 800013e3
    eorne    r3, r1, r3, lsl #1       @ 0201A40C 83302110
    add      lr, lr, #1               @ 0201A410 01e08ee2
    lsleq    r3, r3, #1               @ 0201A414 8330a001
    cmp      lr, #8                   @ 0201A418 08005ee3
    blo      sub_0201A408             @ 0201A41C f9ffff3a
    strb     r3, [r0, ip]             @ 0201A420 0c30c0e7
    add      ip, ip, #1               @ 0201A424 01c08ce2
    cmp      ip, #0x100               @ 0201A428 010c5ce3
    blo      sub_0201A400             @ 0201A42C f3ffff3a
    pop      {r3, pc}                 @ 0201A430 0880bde8

@ ======================================================================
@ sub_0201A434  [arm]  addr=0x0201A434 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A464
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A434:
    .arm
    push     {r4, lr}                 @ 0201A434 10402de9
    cmp      r3, #0                   @ 0201A438 000053e3
    ldrb     lr, [r1]                 @ 0201A43C 00e0d1e5
    mov      r4, #0                   @ 0201A440 0040a0e3
    bls      sub_0201A464             @ 0201A444 0600009a

@ ======================================================================
@ sub_0201A448  [arm]  addr=0x0201A448 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A448
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A448:
    .arm
    ldrb     ip, [r2], #1             @ 0201A448 01c0d2e4
    add      r4, r4, #1               @ 0201A44C 014084e2
    cmp      r4, r3                   @ 0201A450 030054e1
    eor      ip, lr, ip               @ 0201A454 0cc02ee0
    and      ip, ip, #0xff            @ 0201A458 ffc00ce2
    ldrb     lr, [r0, ip]             @ 0201A45C 0ce0d0e7
    blo      sub_0201A448             @ 0201A460 f8ffff3a

@ ======================================================================
@ sub_0201A464  [arm]  addr=0x0201A464 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A464:
    .arm
    strb     lr, [r1]                 @ 0201A464 00e0c1e5
    pop      {r4, pc}                 @ 0201A468 1080bde8

@ ======================================================================
@ sub_0201A46C  [arm]  addr=0x0201A46C size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0201A46C:
    .arm
    push     {r3, lr}                 @ 0201A46C 08402de9
    mov      lr, #0                   @ 0201A470 00e0a0e3
    mov      r3, lr                   @ 0201A474 0e30a0e1

@ ======================================================================
@ sub_0201A478  [arm]  addr=0x0201A478 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A478:
    .arm
    mov      ip, lr                   @ 0201A478 0ec0a0e1
    mov      r2, r3                   @ 0201A47C 0320a0e1

@ ======================================================================
@ sub_0201A480  [arm]  addr=0x0201A480 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A480, sub_0201A478
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A480:
    .arm
    tst      ip, #1                   @ 0201A480 01001ce3
    eorne    ip, r1, ip, lsr #1       @ 0201A484 acc02110
    add      r2, r2, #1               @ 0201A488 012082e2
    lsreq    ip, ip, #1               @ 0201A48C acc0a001
    cmp      r2, #8                   @ 0201A490 080052e3
    blo      sub_0201A480             @ 0201A494 f9ffff3a
    lsl      r2, lr, #1               @ 0201A498 8e20a0e1
    add      lr, lr, #1               @ 0201A49C 01e08ee2
    strh     ip, [r0, r2]             @ 0201A4A0 b2c080e1
    cmp      lr, #0x100               @ 0201A4A4 010c5ee3
    blo      sub_0201A478             @ 0201A4A8 f2ffff3a
    pop      {r3, pc}                 @ 0201A4AC 0880bde8

@ ======================================================================
@ sub_0201A4B0  [arm]  addr=0x0201A4B0 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A4E8
@   - Called from 2 known site(s)
@ ======================================================================
sub_0201A4B0:
    .arm
    push     {r4, lr}                 @ 0201A4B0 10402de9
    cmp      r3, #0                   @ 0201A4B4 000053e3
    ldrh     lr, [r1]                 @ 0201A4B8 b0e0d1e1
    mov      r4, #0                   @ 0201A4BC 0040a0e3
    bls      sub_0201A4E8             @ 0201A4C0 0800009a

@ ======================================================================
@ sub_0201A4C4  [arm]  addr=0x0201A4C4 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A4C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A4C4:
    .arm
    ldrb     ip, [r2], #1             @ 0201A4C4 01c0d2e4
    add      r4, r4, #1               @ 0201A4C8 014084e2
    cmp      r4, r3                   @ 0201A4CC 030054e1
    eor      ip, lr, ip               @ 0201A4D0 0cc02ee0
    lsl      ip, ip, #0x18            @ 0201A4D4 0ccca0e1
    lsr      ip, ip, #0x17            @ 0201A4D8 accba0e1
    ldrh     ip, [r0, ip]             @ 0201A4DC bcc090e1
    eor      lr, ip, lr, lsr #8       @ 0201A4E0 2ee42ce0
    blo      sub_0201A4C4             @ 0201A4E4 f6ffff3a

@ ======================================================================
@ sub_0201A4E8  [arm]  addr=0x0201A4E8 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A4E8:
    .arm
    strh     lr, [r1]                 @ 0201A4E8 b0e0c1e1
    pop      {r4, pc}                 @ 0201A4EC 1080bde8

@ ======================================================================
@ sub_0201A4F0  [arm]  addr=0x0201A4F0 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0201A4F0:
    .arm
    push     {r3, lr}                 @ 0201A4F0 08402de9
    mov      ip, #0                   @ 0201A4F4 00c0a0e3
    mov      r2, ip                   @ 0201A4F8 0c20a0e1

@ ======================================================================
@ sub_0201A4FC  [arm]  addr=0x0201A4FC size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A4FC:
    .arm
    mov      r3, ip                   @ 0201A4FC 0c30a0e1
    mov      lr, r2                   @ 0201A500 02e0a0e1

@ ======================================================================
@ sub_0201A504  [arm]  addr=0x0201A504 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A504, sub_0201A4FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A504:
    .arm
    tst      r3, #1                   @ 0201A504 010013e3
    eorne    r3, r1, r3, lsr #1       @ 0201A508 a3302110
    add      lr, lr, #1               @ 0201A50C 01e08ee2
    lsreq    r3, r3, #1               @ 0201A510 a330a001
    cmp      lr, #8                   @ 0201A514 08005ee3
    blo      sub_0201A504             @ 0201A518 f9ffff3a
    str      r3, [r0, ip, lsl #2]     @ 0201A51C 0c3180e7
    add      ip, ip, #1               @ 0201A520 01c08ce2
    cmp      ip, #0x100               @ 0201A524 010c5ce3
    blo      sub_0201A4FC             @ 0201A528 f3ffff3a
    pop      {r3, pc}                 @ 0201A52C 0880bde8

@ ======================================================================
@ sub_0201A530  [arm]  addr=0x0201A530 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A564
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A530:
    .arm
    push     {r4, lr}                 @ 0201A530 10402de9
    cmp      r3, #0                   @ 0201A534 000053e3
    ldr      lr, [r1]                 @ 0201A538 00e091e5
    mov      r4, #0                   @ 0201A53C 0040a0e3
    bls      sub_0201A564             @ 0201A540 0700009a

@ ======================================================================
@ sub_0201A544  [arm]  addr=0x0201A544 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A544
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A544:
    .arm
    ldrb     ip, [r2], #1             @ 0201A544 01c0d2e4
    add      r4, r4, #1               @ 0201A548 014084e2
    cmp      r4, r3                   @ 0201A54C 030054e1
    eor      ip, lr, ip               @ 0201A550 0cc02ee0
    and      ip, ip, #0xff            @ 0201A554 ffc00ce2
    ldr      ip, [r0, ip, lsl #2]     @ 0201A558 0cc190e7
    eor      lr, ip, lr, lsr #8       @ 0201A55C 2ee42ce0
    blo      sub_0201A544             @ 0201A560 f7ffff3a

@ ======================================================================
@ sub_0201A564  [arm]  addr=0x0201A564 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A564:
    .arm
    str      lr, [r1]                 @ 0201A564 00e081e5
    pop      {r4, pc}                 @ 0201A568 1080bde8

@ ======================================================================
@ sub_0201A56C  [arm]  addr=0x0201A56C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A434
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A56C:
    .arm
    push     {r3, lr}                 @ 0201A56C 08402de9
    mov      lr, r1                   @ 0201A570 01e0a0e1
    mov      ip, #0                   @ 0201A574 00c0a0e3
    mov      r3, r2                   @ 0201A578 0230a0e1
    add      r1, sp, #0               @ 0201A57C 00108de2
    mov      r2, lr                   @ 0201A580 0e20a0e1
    strb     ip, [sp]                 @ 0201A584 00c0cde5
    bl       sub_0201A434             @ 0201A588 a9ffffeb
    ldrb     r0, [sp]                 @ 0201A58C 0000dde5
    pop      {r3, pc}                 @ 0201A590 0880bde8

@ ======================================================================
@ sub_0201A594  [arm]  addr=0x0201A594 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A4B0
@   - Called from 4 known site(s)
@ ======================================================================
sub_0201A594:
    .arm
    push     {r3, lr}                 @ 0201A594 08402de9
    mov      lr, r1                   @ 0201A598 01e0a0e1
    mov      ip, #0                   @ 0201A59C 00c0a0e3
    mov      r3, r2                   @ 0201A5A0 0230a0e1
    add      r1, sp, #0               @ 0201A5A4 00108de2
    mov      r2, lr                   @ 0201A5A8 0e20a0e1
    strh     ip, [sp]                 @ 0201A5AC b0c0cde1
    bl       sub_0201A4B0             @ 0201A5B0 beffffeb
    ldrh     r0, [sp]                 @ 0201A5B4 b000dde1
    pop      {r3, pc}                 @ 0201A5B8 0880bde8

@ ======================================================================
@ sub_0201A5BC  [arm]  addr=0x0201A5BC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A530
@   - Called from 4 known site(s)
@ ======================================================================
sub_0201A5BC:
    .arm
    push     {r3, lr}                 @ 0201A5BC 08402de9
    mov      lr, r1                   @ 0201A5C0 01e0a0e1
    mvn      ip, #0                   @ 0201A5C4 00c0e0e3
    mov      r3, r2                   @ 0201A5C8 0230a0e1
    add      r1, sp, #0               @ 0201A5CC 00108de2
    mov      r2, lr                   @ 0201A5D0 0e20a0e1
    str      ip, [sp]                 @ 0201A5D4 00c08de5
    bl       sub_0201A530             @ 0201A5D8 d4ffffeb
    ldr      r0, [sp]                 @ 0201A5DC 00009de5
    mvn      r0, r0                   @ 0201A5E0 0000e0e1
    pop      {r3, pc}                 @ 0201A5E4 0880bde8

@ ======================================================================
@ sub_0201A5E8  [arm]  addr=0x0201A5E8 size=0x58  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0201A868
@   - Called from 4 known site(s)
@ ======================================================================
sub_0201A5E8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201A5E8 f04f2de9
    cmp      r1, #1                   @ 0201A5EC 010051e3
    ble      thunk_0201A868           @ 0201A5F0 9c0000da
    ldr      r4, [sp, #0x24]          @ 0201A5F4 24409de5
    mov      fp, r3                   @ 0201A5F8 03b0a0e1
    mov      r8, r2                   @ 0201A5FC 0280a0e1
    cmp      r4, #0                   @ 0201A600 000054e3
    bne      loc_0201A620             @ 0201A604 0500001a
    clz      r2, r1                   @ 0201A608 112f6fe1
    rsb      r2, r2, #0x20            @ 0201A60C 202062e2
    lsl      r2, r2, #3               @ 0201A610 8221a0e1
    sub      sp, sp, r2               @ 0201A614 02d04de0
    mov      r4, sp                   @ 0201A618 0d40a0e1
    str      r2, [sp, #-4]!           @ 0201A61C 04202de5
loc_0201A620:
    sub      r1, r1, #1               @ 0201A620 011041e2
    mla      r1, r1, r8, r0           @ 0201A624 910821e0
    mov      r5, r4                   @ 0201A628 0450a0e1
    str      r0, [r4], #4             @ 0201A62C 040084e4
    str      r1, [r4], #4             @ 0201A630 041084e4
    clz      r2, r8                   @ 0201A634 182f6fe1
    rsb      r2, r2, #0x20            @ 0201A638 202062e2
    str      r2, [sp, #-4]!           @ 0201A63C 04202de5

@ ======================================================================
@ sub_0201A640  [arm]  addr=0x0201A640 size=0xD8  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0201A640
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A640:
    .arm
    cmp      r4, r5                   @ 0201A640 050054e1
    beq      loc_0201A850             @ 0201A644 8100000a
    ldr      r7, [r4, #-4]            @ 0201A648 047014e5
    ldr      r6, [r4, #-8]!           @ 0201A64C 086034e5
    sub      r2, r7, r6               @ 0201A650 062047e0
    cmp      r2, r8                   @ 0201A654 080052e1
    bne      loc_0201A6B4             @ 0201A658 1500001a
    mov      r0, r6                   @ 0201A65C 0600a0e1
    mov      r1, r7                   @ 0201A660 0710a0e1
    blx      fp                       @ 0201A664 3bff2fe1
    cmp      r0, #0                   @ 0201A668 000050e3
    ble      sub_0201A640             @ 0201A66C f3ffffda
    mov      r0, r8                   @ 0201A670 0800a0e1
    tst      r0, #3                   @ 0201A674 030010e3
    beq      loc_0201A698             @ 0201A678 0600000a
loc_0201A67C:
    ldrb     r1, [r6]                 @ 0201A67C 0010d6e5
    subs     r0, r0, #1               @ 0201A680 010050e2
    swpb     r1, r1, [r7]             @ 0201A684 911047e1
    add      r7, r7, #1               @ 0201A688 017087e2
    strb     r1, [r6], #1             @ 0201A68C 0110c6e4
    bne      loc_0201A67C             @ 0201A690 f9ffff1a
    b        sub_0201A640             @ 0201A694 e9ffffea
loc_0201A698:
    ldr      r1, [r6]                 @ 0201A698 001096e5
    subs     r0, r0, #4               @ 0201A69C 040050e2
    swp      r1, r1, [r7]             @ 0201A6A0 911007e1
    add      r7, r7, #4               @ 0201A6A4 047087e2
    str      r1, [r6], #4             @ 0201A6A8 041086e4
    bne      loc_0201A698             @ 0201A6AC f9ffff1a
    b        sub_0201A640             @ 0201A6B0 e2ffffea
loc_0201A6B4:
    ldr      r3, [sp]                 @ 0201A6B4 00309de5
    sub      r2, r7, r6               @ 0201A6B8 062047e0
    lsr      r2, r2, r3               @ 0201A6BC 3223a0e1
    mla      r2, r2, r8, r6           @ 0201A6C0 926822e0
    mov      r3, r6                   @ 0201A6C4 0630a0e1
    mov      r0, r8                   @ 0201A6C8 0800a0e1
    mov      r2, r2                   @ 0201A6CC 0220a0e1
    tst      r0, #3                   @ 0201A6D0 030010e3
    beq      loc_0201A6F4             @ 0201A6D4 0600000a
loc_0201A6D8:
    ldrb     r1, [r2]                 @ 0201A6D8 0010d2e5
    subs     r0, r0, #1               @ 0201A6DC 010050e2
    swpb     r1, r1, [r3]             @ 0201A6E0 911043e1
    add      r3, r3, #1               @ 0201A6E4 013083e2
    strb     r1, [r2], #1             @ 0201A6E8 0110c2e4
    bne      loc_0201A6D8             @ 0201A6EC f9ffff1a
    b        loc_0201A70C             @ 0201A6F0 050000ea
loc_0201A6F4:
    ldr      r1, [r2]                 @ 0201A6F4 001092e5
    subs     r0, r0, #4               @ 0201A6F8 040050e2
    swp      r1, r1, [r3]             @ 0201A6FC 911003e1
    add      r3, r3, #4               @ 0201A700 043083e2
    str      r1, [r2], #4             @ 0201A704 041082e4
    bne      loc_0201A6F4             @ 0201A708 f9ffff1a
loc_0201A70C:
    mov      sb, r6                   @ 0201A70C 0690a0e1
    mov      sl, r7                   @ 0201A710 07a0a0e1
    add      sb, sb, r8               @ 0201A714 089089e0

@ ======================================================================
@ sub_0201A718  [arm]  addr=0x0201A718 size=0x114  category=unknown
@   - Contains a loop
@   - Calls: sub_0201A718, sub_0201A82C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A718:
    .arm
    cmp      sb, r7                   @ 0201A718 070059e1
    bge      loc_0201A738             @ 0201A71C 050000aa
    mov      r1, r6                   @ 0201A720 0610a0e1
    mov      r0, sb                   @ 0201A724 0900a0e1
    blx      fp                       @ 0201A728 3bff2fe1
    cmp      r0, #0                   @ 0201A72C 000050e3
    addlt    sb, sb, r8               @ 0201A730 089089b0
    blt      sub_0201A718             @ 0201A734 f7ffffba
loc_0201A738:
    mov      r1, r6                   @ 0201A738 0610a0e1
    mov      r0, sl                   @ 0201A73C 0a00a0e1
    blx      fp                       @ 0201A740 3bff2fe1
    cmp      r0, #0                   @ 0201A744 000050e3
    subgt    sl, sl, r8               @ 0201A748 08a04ac0
    bgt      loc_0201A738             @ 0201A74C f9ffffca
    cmp      sb, sl                   @ 0201A750 0a0059e1
    bge      loc_0201A7B0             @ 0201A754 150000aa
    mov      r2, sb                   @ 0201A758 0920a0e1
    mov      r3, sl                   @ 0201A75C 0a30a0e1
    mov      r0, r8                   @ 0201A760 0800a0e1
    tst      r0, #3                   @ 0201A764 030010e3
    beq      loc_0201A788             @ 0201A768 0600000a
loc_0201A76C:
    ldrb     r1, [r2]                 @ 0201A76C 0010d2e5
    subs     r0, r0, #1               @ 0201A770 010050e2
    swpb     r1, r1, [r3]             @ 0201A774 911043e1
    add      r3, r3, #1               @ 0201A778 013083e2
    strb     r1, [r2], #1             @ 0201A77C 0110c2e4
    bne      loc_0201A76C             @ 0201A780 f9ffff1a
    b        loc_0201A7A0             @ 0201A784 050000ea
loc_0201A788:
    ldr      r1, [r2]                 @ 0201A788 001092e5
    subs     r0, r0, #4               @ 0201A78C 040050e2
    swp      r1, r1, [r3]             @ 0201A790 911003e1
    add      r3, r3, #4               @ 0201A794 043083e2
    str      r1, [r2], #4             @ 0201A798 041082e4
    bne      loc_0201A788             @ 0201A79C f9ffff1a
loc_0201A7A0:
    add      sb, sb, r8               @ 0201A7A0 089089e0
    sub      sl, sl, r8               @ 0201A7A4 08a04ae0
    cmp      sb, sl                   @ 0201A7A8 0a0059e1
    ble      sub_0201A718             @ 0201A7AC d9ffffda
loc_0201A7B0:
    mov      r2, r6                   @ 0201A7B0 0620a0e1
    mov      r3, sl                   @ 0201A7B4 0a30a0e1
    mov      r0, r8                   @ 0201A7B8 0800a0e1
    tst      r0, #3                   @ 0201A7BC 030010e3
    beq      loc_0201A7E0             @ 0201A7C0 0600000a
loc_0201A7C4:
    ldrb     r1, [r2]                 @ 0201A7C4 0010d2e5
    subs     r0, r0, #1               @ 0201A7C8 010050e2
    swpb     r1, r1, [r3]             @ 0201A7CC 911043e1
    add      r3, r3, #1               @ 0201A7D0 013083e2
    strb     r1, [r2], #1             @ 0201A7D4 0110c2e4
    bne      loc_0201A7C4             @ 0201A7D8 f9ffff1a
    b        loc_0201A7F8             @ 0201A7DC 050000ea
loc_0201A7E0:
    ldr      r1, [r2]                 @ 0201A7E0 001092e5
    subs     r0, r0, #4               @ 0201A7E4 040050e2
    swp      r1, r1, [r3]             @ 0201A7E8 911003e1
    add      r3, r3, #4               @ 0201A7EC 043083e2
    str      r1, [r2], #4             @ 0201A7F0 041082e4
    bne      loc_0201A7E0             @ 0201A7F4 f9ffff1a
loc_0201A7F8:
    sub      r2, sl, r6               @ 0201A7F8 06204ae0
    sub      r3, r7, sl               @ 0201A7FC 0a3047e0
    cmp      r2, r3                   @ 0201A800 030052e1
    ble      sub_0201A82C             @ 0201A804 080000da
    sub      r2, sl, r8               @ 0201A808 08204ae0
    cmp      r6, r2                   @ 0201A80C 020056e1
    strlt    r6, [r4], #4             @ 0201A810 046084b4
    strlt    r2, [r4], #4             @ 0201A814 042084b4
    add      r2, sl, r8               @ 0201A818 08208ae0
    cmp      r2, r7                   @ 0201A81C 070052e1
    strlt    r2, [r4], #4             @ 0201A820 042084b4
    strlt    r7, [r4], #4             @ 0201A824 047084b4
    b        sub_0201A640             @ 0201A828 84ffffea

@ ======================================================================
@ sub_0201A82C  [arm]  addr=0x0201A82C size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A82C:
    .arm
    add      r2, sl, r8               @ 0201A82C 08208ae0
    cmp      r2, r7                   @ 0201A830 070052e1
    strlt    r2, [r4], #4             @ 0201A834 042084b4
    strlt    r7, [r4], #4             @ 0201A838 047084b4
    sub      r2, sl, r8               @ 0201A83C 08204ae0
    cmp      r6, r2                   @ 0201A840 020056e1
    strlt    r6, [r4], #4             @ 0201A844 046084b4
    strlt    r2, [r4], #4             @ 0201A848 042084b4
    b        sub_0201A640             @ 0201A84C 7bffffea
loc_0201A850:
    add      sp, sp, #4               @ 0201A850 04d08de2
    sub      r4, r4, #4               @ 0201A854 044044e2
    cmp      r4, sp                   @ 0201A858 0d0054e1
    ldreq    r0, [sp]                 @ 0201A85C 00009d05
    addeq    r0, r0, #4               @ 0201A860 04008002
    addeq    sp, sp, r0               @ 0201A864 00d08d00

@ ======================================================================
@ thunk_0201A868  [arm]  addr=0x0201A868 size=0x18  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0201A868:
    .arm
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201A868 f04fbde8
    bx       lr                       @ 0201A86C 1eff2fe1
    .word    0x5A827999          @ 0201A870
    .word    0x6ED9EBA1          @ 0201A874
    .word    0x8F1BBCDC          @ 0201A878
    .word    0xCA62C1D6          @ 0201A87C

@ ======================================================================
@ sub_0201A880  [arm]  addr=0x0201A880 size=0x31C  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201A880:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr} @ 0201A880 f05f2de9
    mov      fp, r0                   @ 0201A884 00b0a0e1
    sub      sp, sp, #0x40            @ 0201A888 40d04de2
    mov      ip, sp                   @ 0201A88C 0dc0a0e1
    mvn      r3, #0xff00              @ 0201A890 ff3ce0e3
    add      r8, fp, #0x14            @ 0201A894 14808be2
    mov      r1, ip                   @ 0201A898 0c10a0e1
    ldm      r8!, {r4, r5, r6, r7}    @ 0201A89C f000b8e8
    mov      sb, #0x10                @ 0201A8A0 1090a0e3
loc_0201A8A4:
    eor      r2, r4, r4, ror #16      @ 0201A8A4 642824e0
    and      r2, r3, r2, lsr #8       @ 0201A8A8 222403e0
    eor      r4, r2, r4, ror #8       @ 0201A8AC 644422e0
    eor      r2, r5, r5, ror #16      @ 0201A8B0 652825e0
    and      r2, r3, r2, lsr #8       @ 0201A8B4 222403e0
    eor      r5, r2, r5, ror #8       @ 0201A8B8 655422e0
    eor      r2, r6, r6, ror #16      @ 0201A8BC 662826e0
    and      r2, r3, r2, lsr #8       @ 0201A8C0 222403e0
    eor      r6, r2, r6, ror #8       @ 0201A8C4 666422e0
    eor      r2, r7, r7, ror #16      @ 0201A8C8 672827e0
    and      r2, r3, r2, lsr #8       @ 0201A8CC 222403e0
    eor      r7, r2, r7, ror #8       @ 0201A8D0 677422e0
    stm      r1!, {r4, r5, r6, r7}    @ 0201A8D4 f000a1e8
    subs     sb, sb, #4               @ 0201A8D8 049059e2
    ldmne    r8!, {r4, r5, r6, r7}    @ 0201A8DC f000b818
    bne      loc_0201A8A4             @ 0201A8E0 efffff1a
    ldm      fp, {r4, r5, r6, r7, r8} @ 0201A8E4 f0019be8
    ldr      ip, [pc, #-0x80]         @ 0201A8E8 80c01fe5
    mov      sb, #0                   @ 0201A8EC 0090a0e3
loc_0201A8F0:
    and      sl, r5, r6               @ 0201A8F0 06a005e0
    mvn      lr, r5                   @ 0201A8F4 05e0e0e1
    and      lr, lr, r7               @ 0201A8F8 07e00ee0
    orr      sl, sl, lr               @ 0201A8FC 0ea08ae1
    add      sl, sl, ip               @ 0201A900 0ca08ae0
    and      lr, sb, #0xf             @ 0201A904 0fe009e2
    ldr      lr, [sp, lr, lsl #2]     @ 0201A908 0ee19de7
    add      sl, sl, r8               @ 0201A90C 08a08ae0
    add      sl, sl, lr               @ 0201A910 0ea08ae0
    add      sl, sl, r4, ror #27      @ 0201A914 e4ad8ae0
    mov      r8, r7                   @ 0201A918 0780a0e1
    mov      r7, r6                   @ 0201A91C 0670a0e1
    ror      r6, r5, #2               @ 0201A920 6561a0e1
    mov      r5, r4                   @ 0201A924 0450a0e1
    mov      r4, sl                   @ 0201A928 0a40a0e1
    add      sb, sb, #1               @ 0201A92C 019089e2
    cmp      sb, #0x10                @ 0201A930 100059e3
    bne      loc_0201A8F0             @ 0201A934 edffff1a
loc_0201A938:
    and      sl, r5, r6               @ 0201A938 06a005e0
    mvn      lr, r5                   @ 0201A93C 05e0e0e1
    and      lr, lr, r7               @ 0201A940 07e00ee0
    orr      sl, sl, lr               @ 0201A944 0ea08ae1
    add      sl, sl, ip               @ 0201A948 0ca08ae0
    sub      r2, sb, #0x10            @ 0201A94C 102049e2
    and      r2, r2, #0xf             @ 0201A950 0f2002e2
    sub      lr, sb, #0xe             @ 0201A954 0ee049e2
    and      lr, lr, #0xf             @ 0201A958 0fe00ee2
    ldr      r3, [sp, r2, lsl #2]     @ 0201A95C 02319de7
    ldr      r1, [sp, lr, lsl #2]     @ 0201A960 0e119de7
    sub      lr, sb, #8               @ 0201A964 08e049e2
    eor      r3, r3, r1               @ 0201A968 013023e0
    and      lr, lr, #0xf             @ 0201A96C 0fe00ee2
    ldr      r1, [sp, lr, lsl #2]     @ 0201A970 0e119de7
    sub      r2, sb, #3               @ 0201A974 032049e2
    eor      r3, r3, r1               @ 0201A978 013023e0
    and      r2, r2, #0xf             @ 0201A97C 0f2002e2
    ldr      r1, [sp, r2, lsl #2]     @ 0201A980 02119de7
    and      r2, sb, #0xf             @ 0201A984 0f2009e2
    eor      r3, r3, r1               @ 0201A988 013023e0
    ror      r3, r3, #0x1f            @ 0201A98C e33fa0e1
    str      r3, [sp, r2, lsl #2]     @ 0201A990 02318de7
    and      lr, sb, #0xf             @ 0201A994 0fe009e2
    ldr      lr, [sp, lr, lsl #2]     @ 0201A998 0ee19de7
    add      sl, sl, r8               @ 0201A99C 08a08ae0
    add      sl, sl, lr               @ 0201A9A0 0ea08ae0
    add      sl, sl, r4, ror #27      @ 0201A9A4 e4ad8ae0
    mov      r8, r7                   @ 0201A9A8 0780a0e1
    mov      r7, r6                   @ 0201A9AC 0670a0e1
    ror      r6, r5, #2               @ 0201A9B0 6561a0e1
    mov      r5, r4                   @ 0201A9B4 0450a0e1
    mov      r4, sl                   @ 0201A9B8 0a40a0e1
    add      sb, sb, #1               @ 0201A9BC 019089e2
    cmp      sb, #0x14                @ 0201A9C0 140059e3
    bne      loc_0201A938             @ 0201A9C4 dbffff1a
    ldr      ip, [pc, #-0x15c]        @ 0201A9C8 5cc11fe5
loc_0201A9CC:
    eor      sl, r5, r6               @ 0201A9CC 06a025e0
    eor      sl, sl, r7               @ 0201A9D0 07a02ae0
    add      sl, sl, ip               @ 0201A9D4 0ca08ae0
    sub      r2, sb, #0x10            @ 0201A9D8 102049e2
    and      r2, r2, #0xf             @ 0201A9DC 0f2002e2
    sub      lr, sb, #0xe             @ 0201A9E0 0ee049e2
    and      lr, lr, #0xf             @ 0201A9E4 0fe00ee2
    ldr      r3, [sp, r2, lsl #2]     @ 0201A9E8 02319de7
    ldr      r1, [sp, lr, lsl #2]     @ 0201A9EC 0e119de7
    sub      lr, sb, #8               @ 0201A9F0 08e049e2
    eor      r3, r3, r1               @ 0201A9F4 013023e0
    and      lr, lr, #0xf             @ 0201A9F8 0fe00ee2
    ldr      r1, [sp, lr, lsl #2]     @ 0201A9FC 0e119de7
    sub      r2, sb, #3               @ 0201AA00 032049e2
    eor      r3, r3, r1               @ 0201AA04 013023e0
    and      r2, r2, #0xf             @ 0201AA08 0f2002e2
    ldr      r1, [sp, r2, lsl #2]     @ 0201AA0C 02119de7
    and      r2, sb, #0xf             @ 0201AA10 0f2009e2
    eor      r3, r3, r1               @ 0201AA14 013023e0
    ror      r3, r3, #0x1f            @ 0201AA18 e33fa0e1
    str      r3, [sp, r2, lsl #2]     @ 0201AA1C 02318de7
    and      lr, sb, #0xf             @ 0201AA20 0fe009e2
    ldr      lr, [sp, lr, lsl #2]     @ 0201AA24 0ee19de7
    add      sl, sl, r8               @ 0201AA28 08a08ae0
    add      sl, sl, lr               @ 0201AA2C 0ea08ae0
    add      sl, sl, r4, ror #27      @ 0201AA30 e4ad8ae0
    mov      r8, r7                   @ 0201AA34 0780a0e1
    mov      r7, r6                   @ 0201AA38 0670a0e1
    ror      r6, r5, #2               @ 0201AA3C 6561a0e1
    mov      r5, r4                   @ 0201AA40 0450a0e1
    mov      r4, sl                   @ 0201AA44 0a40a0e1
    add      sb, sb, #1               @ 0201AA48 019089e2
    cmp      sb, #0x28                @ 0201AA4C 280059e3
    bne      loc_0201A9CC             @ 0201AA50 ddffff1a
    ldr      ip, [pc, #-0x1e4]        @ 0201AA54 e4c11fe5
loc_0201AA58:
    and      sl, r5, r6               @ 0201AA58 06a005e0
    and      lr, r5, r7               @ 0201AA5C 07e005e0
    orr      sl, sl, lr               @ 0201AA60 0ea08ae1
    and      lr, r6, r7               @ 0201AA64 07e006e0
    orr      sl, sl, lr               @ 0201AA68 0ea08ae1
    add      sl, sl, ip               @ 0201AA6C 0ca08ae0
    sub      r2, sb, #0x10            @ 0201AA70 102049e2
    and      r2, r2, #0xf             @ 0201AA74 0f2002e2
    sub      lr, sb, #0xe             @ 0201AA78 0ee049e2
    and      lr, lr, #0xf             @ 0201AA7C 0fe00ee2
    ldr      r3, [sp, r2, lsl #2]     @ 0201AA80 02319de7
    ldr      r1, [sp, lr, lsl #2]     @ 0201AA84 0e119de7
    sub      lr, sb, #8               @ 0201AA88 08e049e2
    eor      r3, r3, r1               @ 0201AA8C 013023e0
    and      lr, lr, #0xf             @ 0201AA90 0fe00ee2
    ldr      r1, [sp, lr, lsl #2]     @ 0201AA94 0e119de7
    sub      r2, sb, #3               @ 0201AA98 032049e2
    eor      r3, r3, r1               @ 0201AA9C 013023e0
    and      r2, r2, #0xf             @ 0201AAA0 0f2002e2
    ldr      r1, [sp, r2, lsl #2]     @ 0201AAA4 02119de7
    and      r2, sb, #0xf             @ 0201AAA8 0f2009e2
    eor      r3, r3, r1               @ 0201AAAC 013023e0
    ror      r3, r3, #0x1f            @ 0201AAB0 e33fa0e1
    str      r3, [sp, r2, lsl #2]     @ 0201AAB4 02318de7
    and      lr, sb, #0xf             @ 0201AAB8 0fe009e2
    ldr      lr, [sp, lr, lsl #2]     @ 0201AABC 0ee19de7
    add      sl, sl, r8               @ 0201AAC0 08a08ae0
    add      sl, sl, lr               @ 0201AAC4 0ea08ae0
    add      sl, sl, r4, ror #27      @ 0201AAC8 e4ad8ae0
    mov      r8, r7                   @ 0201AACC 0780a0e1
    mov      r7, r6                   @ 0201AAD0 0670a0e1
    ror      r6, r5, #2               @ 0201AAD4 6561a0e1
    mov      r5, r4                   @ 0201AAD8 0450a0e1
    mov      r4, sl                   @ 0201AADC 0a40a0e1
    add      sb, sb, #1               @ 0201AAE0 019089e2
    cmp      sb, #0x3c                @ 0201AAE4 3c0059e3
    bne      loc_0201AA58             @ 0201AAE8 daffff1a
    ldr      ip, [pc, #-0x278]        @ 0201AAEC 78c21fe5
loc_0201AAF0:
    eor      sl, r5, r6               @ 0201AAF0 06a025e0
    eor      sl, sl, r7               @ 0201AAF4 07a02ae0
    add      sl, sl, ip               @ 0201AAF8 0ca08ae0
    sub      r2, sb, #0x10            @ 0201AAFC 102049e2
    and      r2, r2, #0xf             @ 0201AB00 0f2002e2
    sub      lr, sb, #0xe             @ 0201AB04 0ee049e2
    and      lr, lr, #0xf             @ 0201AB08 0fe00ee2
    ldr      r3, [sp, r2, lsl #2]     @ 0201AB0C 02319de7
    ldr      r1, [sp, lr, lsl #2]     @ 0201AB10 0e119de7
    sub      lr, sb, #8               @ 0201AB14 08e049e2
    eor      r3, r3, r1               @ 0201AB18 013023e0
    and      lr, lr, #0xf             @ 0201AB1C 0fe00ee2
    ldr      r1, [sp, lr, lsl #2]     @ 0201AB20 0e119de7
    sub      r2, sb, #3               @ 0201AB24 032049e2
    eor      r3, r3, r1               @ 0201AB28 013023e0
    and      r2, r2, #0xf             @ 0201AB2C 0f2002e2
    ldr      r1, [sp, r2, lsl #2]     @ 0201AB30 02119de7
    and      r2, sb, #0xf             @ 0201AB34 0f2009e2
    eor      r3, r3, r1               @ 0201AB38 013023e0
    ror      r3, r3, #0x1f            @ 0201AB3C e33fa0e1
    str      r3, [sp, r2, lsl #2]     @ 0201AB40 02318de7
    and      lr, sb, #0xf             @ 0201AB44 0fe009e2
    ldr      lr, [sp, lr, lsl #2]     @ 0201AB48 0ee19de7
    add      sl, sl, r8               @ 0201AB4C 08a08ae0
    add      sl, sl, lr               @ 0201AB50 0ea08ae0
    add      sl, sl, r4, ror #27      @ 0201AB54 e4ad8ae0
    mov      r8, r7                   @ 0201AB58 0780a0e1
    mov      r7, r6                   @ 0201AB5C 0670a0e1
    ror      r6, r5, #2               @ 0201AB60 6561a0e1
    mov      r5, r4                   @ 0201AB64 0450a0e1
    mov      r4, sl                   @ 0201AB68 0a40a0e1
    add      sb, sb, #1               @ 0201AB6C 019089e2
    cmp      sb, #0x50                @ 0201AB70 500059e3
    bne      loc_0201AAF0             @ 0201AB74 ddffff1a
    ldm      fp, {r1, r2, r3, sb, sl} @ 0201AB78 0e069be8
    add      r1, r1, r4               @ 0201AB7C 041081e0
    add      r2, r2, r5               @ 0201AB80 052082e0
    add      r3, r3, r6               @ 0201AB84 063083e0
    add      sb, sb, r7               @ 0201AB88 079089e0
    add      sl, sl, r8               @ 0201AB8C 08a08ae0
    stm      fp, {r1, r2, r3, sb, sl} @ 0201AB90 0e068be8
    add      sp, sp, #0x40            @ 0201AB94 40d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc} @ 0201AB98 f09fbde8

@ ======================================================================
@ sub_0201AB9C  [arm]  addr=0x0201AB9C size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201AB9C:
    .arm
    push     {r4, r5, r6, lr}         @ 0201AB9C 70402de9
    sub      sp, sp, #8               @ 0201ABA0 08d04de2
    movs     r6, r0                   @ 0201ABA4 0060b0e1
    addeq    sp, sp, #8               @ 0201ABA8 08d08d02
    moveq    r0, #0                   @ 0201ABAC 0000a003
    popeq    {r4, r5, r6, pc}         @ 0201ABB0 7080bd08
    ldrh     r0, [r6, #0x3c]          @ 0201ABB4 bc03d6e1
    cmp      r0, #0                   @ 0201ABB8 000050e3
    addeq    sp, sp, #8               @ 0201ABBC 08d08d02
    moveq    r0, #0                   @ 0201ABC0 0000a003
    popeq    {r4, r5, r6, pc}         @ 0201ABC4 7080bd08
    add      r5, sp, #0               @ 0201ABC8 00508de2
    mov      r4, #8                   @ 0201ABCC 0840a0e3
    mov      r1, r5                   @ 0201ABD0 0510a0e1
    mov      r2, r4                   @ 0201ABD4 0420a0e1
    add      r0, r6, #0x50            @ 0201ABD8 500086e2

@ ======================================================================
@ sub_0201ABDC  [thumb]  addr=0x0201ABDC size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201ABDC:
    .thumb
    push     {r0, r1, r2, r6, lr}     @ 0201ABDC 47b5
    .hword   0xEBFF              @ 0201ABDE
    .word    0xE1A00005          @ 0201ABE0
    .word    0xE1A01004          @ 0201ABE4
    .word    0xEBFFAD52          @ 0201ABE8
    .word    0xE5960044          @ 0201ABEC
    .word    0xE3500000          @ 0201ABF0
    .word    0x1A00000C          @ 0201ABF4
    .word    0xE1DD10B0          @ 0201ABF8
    .word    0xE2840D8D          @ 0201ABFC
    .word    0xE1510000          @ 0201AC00
    .word    0x0A000003          @ 0201AC04
    .word    0xE1DD10B0          @ 0201AC08
    .word    0xE59F0024          @ 0201AC0C
    .word    0xE1510000          @ 0201AC10
    .word    0x1A000004          @ 0201AC14
    .word    0xE1DD00B6          @ 0201AC18
    .word    0xE3500004          @ 0201AC1C
    .word    0x028DD008          @ 0201AC20
    .word    0x03A00001          @ 0201AC24
    .word    0x08BD8070          @ 0201AC28
    .word    0xE3A00000          @ 0201AC2C
    .word    0xE28DD008          @ 0201AC30
    .word    0xE8BD8070          @ 0201AC34
    .word    0x0000BD8A          @ 0201AC38

@ ======================================================================
@ memcpy_0201AC3C  [arm]  addr=0x0201AC3C size=0x34  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 13 known site(s)
@ ======================================================================
memcpy_0201AC3C:
    .arm
    ldrsb    r2, [r1]                 @ 0201AC3C d020d1e1
    mov      r3, r0                   @ 0201AC40 0030a0e1
    cmp      r2, #0                   @ 0201AC44 000052e3
    beq      loc_0201AC60             @ 0201AC48 0400000a
loc_0201AC4C:
    ldrsb    r2, [r1]                 @ 0201AC4C d020d1e1
    strb     r2, [r0], #1             @ 0201AC50 0120c0e4
    ldrsb    r2, [r1, #1]!            @ 0201AC54 d120f1e1
    cmp      r2, #0                   @ 0201AC58 000052e3
    bne      loc_0201AC4C             @ 0201AC5C faffff1a
loc_0201AC60:
    mov      r1, #0                   @ 0201AC60 0010a0e3
    strb     r1, [r0]                 @ 0201AC64 0010c0e5
    mov      r0, r3                   @ 0201AC68 0300a0e1
    bx       lr                       @ 0201AC6C 1eff2fe1

@ ======================================================================
@ sub_0201AC70  [arm]  addr=0x0201AC70 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0201AC70:
    .arm
    push     {r3, r4, r5, lr}         @ 0201AC70 38402de9
    and      lr, r0, #3               @ 0201AC74 03e000e2
    and      r4, r1, #3               @ 0201AC78 034001e2
    mov      r3, r1                   @ 0201AC7C 0130a0e1
    teq      lr, r4                   @ 0201AC80 04003ee1
    mov      r4, #0                   @ 0201AC84 0040a0e3
    bne      loc_0201AD0C             @ 0201AC88 1f00001a
    cmp      lr, #0                   @ 0201AC8C 00005ee3
    beq      loc_0201ACCC             @ 0201AC90 0d00000a
    sub      r5, r2, #1               @ 0201AC94 015042e2
    b        loc_0201ACB8             @ 0201AC98 060000ea

@ ======================================================================
@ sub_0201AC9C  [arm]  addr=0x0201AC9C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201AC9C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201AC9C:
    .arm
    ldrsb    ip, [r3]                 @ 0201AC9C d0c0d3e1
    strb     ip, [r0, r4]             @ 0201ACA0 04c0c0e7
    ldrsb    ip, [r3]                 @ 0201ACA4 d0c0d3e1
    cmp      ip, #0                   @ 0201ACA8 00005ce3
    beq      loc_0201AD3C             @ 0201ACAC 2200000a
    add      r3, r3, #1               @ 0201ACB0 013083e2
    add      r4, r4, #1               @ 0201ACB4 014084e2
loc_0201ACB8:
    add      ip, r4, lr               @ 0201ACB8 0ec084e0
    cmp      ip, #4                   @ 0201ACBC 04005ce3
    bhs      loc_0201ACCC             @ 0201ACC0 0100002a
    cmp      r4, r5                   @ 0201ACC4 050054e1
    blt      sub_0201AC9C             @ 0201ACC8 f3ffffba
loc_0201ACCC:
    sub      r5, r2, #4               @ 0201ACCC 045042e2
    cmp      r4, r5                   @ 0201ACD0 050054e1
    bge      loc_0201AD08             @ 0201ACD4 0b0000aa
    ldr      r3, [pc, #0x90]          @ 0201ACD8 90309fe5

@ ======================================================================
@ sub_0201ACDC  [arm]  addr=0x0201ACDC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201ACDC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201ACDC:
    .arm
    ldr      lr, [r1, r4]             @ 0201ACDC 04e091e7
    and      ip, lr, r3               @ 0201ACE0 03c00ee0
    add      ip, ip, r3               @ 0201ACE4 03c08ce0
    orr      ip, ip, lr               @ 0201ACE8 0ec08ce1
    orr      ip, ip, r3               @ 0201ACEC 03c08ce1
    mvns     ip, ip                   @ 0201ACF0 0cc0f0e1
    bne      loc_0201AD08             @ 0201ACF4 0300001a
    str      lr, [r0, r4]             @ 0201ACF8 04e080e7
    add      r4, r4, #4               @ 0201ACFC 044084e2
    cmp      r4, r5                   @ 0201AD00 050054e1
    blt      sub_0201ACDC             @ 0201AD04 f4ffffba
loc_0201AD08:
    add      r3, r1, r4               @ 0201AD08 043081e0
loc_0201AD0C:
    sub      ip, r2, #1               @ 0201AD0C 01c042e2
    cmp      r4, ip                   @ 0201AD10 0c0054e1
    bge      loc_0201AD3C             @ 0201AD14 080000aa

@ ======================================================================
@ sub_0201AD18  [arm]  addr=0x0201AD18 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201AD18, memcpy_0201AD98
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201AD18:
    .arm
    ldrsb    r1, [r3]                 @ 0201AD18 d010d3e1
    strb     r1, [r0, r4]             @ 0201AD1C 0410c0e7
    ldrsb    r1, [r3]                 @ 0201AD20 d010d3e1
    cmp      r1, #0                   @ 0201AD24 000051e3
    beq      loc_0201AD3C             @ 0201AD28 0300000a
    add      r4, r4, #1               @ 0201AD2C 014084e2
    cmp      r4, ip                   @ 0201AD30 0c0054e1
    add      r3, r3, #1               @ 0201AD34 013083e2
    blt      sub_0201AD18             @ 0201AD38 f6ffffba
loc_0201AD3C:
    sub      r1, r2, #1               @ 0201AD3C 011042e2
    cmp      r4, r1                   @ 0201AD40 010054e1
    cmpge    r2, #0                   @ 0201AD44 000052a3
    movgt    r1, #0                   @ 0201AD48 0010a0c3
    strbgt   r1, [r0, r4]             @ 0201AD4C 0410c0c7
    ldrsb    r0, [r3]                 @ 0201AD50 d000d3e1
    cmp      r0, #0                   @ 0201AD54 000050e3
    beq      loc_0201AD68             @ 0201AD58 0200000a
    mov      r0, r3                   @ 0201AD5C 0300a0e1
    bl       memcpy_0201AD98          @ 0201AD60 0c0000eb
    add      r4, r4, r0               @ 0201AD64 004084e0
loc_0201AD68:
    mov      r0, r4                   @ 0201AD68 0400a0e1
    pop      {r3, r4, r5, pc}         @ 0201AD6C 3880bde8
    .word    0x7F7F7F7F          @ 0201AD70
    .word    0xE1D020D0          @ 0201AD74
    .word    0xE1510002          @ 0201AD78
    .word    0x012FFF1E          @ 0201AD7C
    .word    0xE3520000          @ 0201AD80
    .word    0x03A00000          @ 0201AD84
    .word    0x012FFF1E          @ 0201AD88
    .word    0xE2800001          @ 0201AD8C
    .word    0xEAFFFFF7          @ 0201AD90
    .word    0xE12FFF1E          @ 0201AD94

@ ======================================================================
@ memcpy_0201AD98  [arm]  addr=0x0201AD98 size=0x84  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 9 known site(s)
@ ======================================================================
memcpy_0201AD98:
    .arm
    push     {r3, lr}                 @ 0201AD98 08402de9
    tst      r0, #3                   @ 0201AD9C 030010e3
    mov      ip, #0                   @ 0201ADA0 00c0a0e3
    beq      loc_0201ADC8             @ 0201ADA4 0700000a
loc_0201ADA8:
    ldrsb    r1, [r0, ip]             @ 0201ADA8 dc1090e1
    cmp      r1, #0                   @ 0201ADAC 000051e3
    moveq    r0, ip                   @ 0201ADB0 0c00a001
    popeq    {r3, pc}                 @ 0201ADB4 0880bd08
    add      ip, ip, #1               @ 0201ADB8 01c08ce2
    add      r1, r0, ip               @ 0201ADBC 0c1080e0
    tst      r1, #3                   @ 0201ADC0 030011e3
    bne      loc_0201ADA8             @ 0201ADC4 f7ffff1a
loc_0201ADC8:
    ldr      r1, [pc, #0x48]          @ 0201ADC8 48109fe5
    add      lr, r0, ip               @ 0201ADCC 0ce080e0
loc_0201ADD0:
    ldr      r3, [lr]                 @ 0201ADD0 00309ee5
    and      r2, r3, r1               @ 0201ADD4 012003e0
    add      r2, r2, r1               @ 0201ADD8 012082e0
    orr      r2, r2, r3               @ 0201ADDC 032082e1
    orr      r2, r2, r1               @ 0201ADE0 012082e1
    mvns     r2, r2                   @ 0201ADE4 0220f0e1
    addeq    lr, lr, #4               @ 0201ADE8 04e08e02
    addeq    ip, ip, #4               @ 0201ADEC 04c08c02
    beq      loc_0201ADD0             @ 0201ADF0 f6ffff0a
    ldrsb    r1, [r0, ip]             @ 0201ADF4 dc1090e1
    cmp      r1, #0                   @ 0201ADF8 000051e3
    beq      loc_0201AE10             @ 0201ADFC 0300000a
loc_0201AE00:
    add      ip, ip, #1               @ 0201AE00 01c08ce2
    ldrsb    r1, [r0, ip]             @ 0201AE04 dc1090e1
    cmp      r1, #0                   @ 0201AE08 000051e3
    bne      loc_0201AE00             @ 0201AE0C fbffff1a
loc_0201AE10:
    mov      r0, ip                   @ 0201AE10 0c00a0e1
    pop      {r3, pc}                 @ 0201AE14 0880bde8
    .word    0x7F7F7F7F          @ 0201AE18

@ ======================================================================
@ sub_0201AE1C  [arm]  addr=0x0201AE1C size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0201AE1C:
    .arm
    push     {r3, r4, r5, lr}         @ 0201AE1C 38402de9
    cmp      r2, #0                   @ 0201AE20 000052e3
    beq      loc_0201AEF8             @ 0201AE24 3300000a
    and      r5, r0, #3               @ 0201AE28 035000e2
    and      r3, r1, #3               @ 0201AE2C 033001e2
    teq      r5, r3                   @ 0201AE30 030035e1
    mov      r3, #0                   @ 0201AE34 0030a0e3
    bne      loc_0201AEC4             @ 0201AE38 2100001a
    cmp      r5, #0                   @ 0201AE3C 000055e3
    beq      loc_0201AE80             @ 0201AE40 0e00000a
    b        loc_0201AE6C             @ 0201AE44 080000ea

@ ======================================================================
@ sub_0201AE48  [arm]  addr=0x0201AE48 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201AE48
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201AE48:
    .arm
    ldrb     r4, [r0, r3]             @ 0201AE48 0340d0e7
    ldrb     ip, [r1, r3]             @ 0201AE4C 03c0d1e7
    cmp      r4, ip                   @ 0201AE50 0c0054e1
    bne      loc_0201AE60             @ 0201AE54 0100001a
    cmp      r4, #0                   @ 0201AE58 000054e3
    bne      loc_0201AE68             @ 0201AE5C 0100001a
loc_0201AE60:
    sub      r0, r4, ip               @ 0201AE60 0c0044e0
    pop      {r3, r4, r5, pc}         @ 0201AE64 3880bde8
loc_0201AE68:
    add      r3, r3, #1               @ 0201AE68 013083e2
loc_0201AE6C:
    add      r4, r3, r5               @ 0201AE6C 054083e0
    cmp      r4, #4                   @ 0201AE70 040054e3
    bhs      loc_0201AE80             @ 0201AE74 0100002a
    cmp      r3, r2                   @ 0201AE78 020053e1
    blt      sub_0201AE48             @ 0201AE7C f1ffffba
loc_0201AE80:
    sub      r5, r2, #4               @ 0201AE80 045042e2
    cmp      r3, r5                   @ 0201AE84 050053e1
    bgt      loc_0201AEC4             @ 0201AE88 0d0000ca
    ldr      ip, [pc, #0x6c]          @ 0201AE8C 6cc09fe5

@ ======================================================================
@ sub_0201AE90  [arm]  addr=0x0201AE90 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201AE90
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201AE90:
    .arm
    ldr      r4, [r0, r3]             @ 0201AE90 034090e7
    ldr      lr, [r1, r3]             @ 0201AE94 03e091e7
    cmp      r4, lr                   @ 0201AE98 0e0054e1
    bne      loc_0201AEC4             @ 0201AE9C 0800001a
    and      lr, r4, ip               @ 0201AEA0 0ce004e0
    add      lr, lr, ip               @ 0201AEA4 0ce08ee0
    orr      lr, lr, r4               @ 0201AEA8 04e08ee1
    orr      lr, lr, ip               @ 0201AEAC 0ce08ee1
    mvns     lr, lr                   @ 0201AEB0 0ee0f0e1
    bne      loc_0201AEC4             @ 0201AEB4 0200001a
    add      r3, r3, #4               @ 0201AEB8 043083e2
    cmp      r3, r5                   @ 0201AEBC 050053e1
    ble      sub_0201AE90             @ 0201AEC0 f2ffffda
loc_0201AEC4:
    cmp      r3, r2                   @ 0201AEC4 020053e1
    bge      loc_0201AEF8             @ 0201AEC8 0a0000aa

@ ======================================================================
@ sub_0201AECC  [arm]  addr=0x0201AECC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201AECC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201AECC:
    .arm
    ldrb     r4, [r0, r3]             @ 0201AECC 0340d0e7
    ldrb     r5, [r1, r3]             @ 0201AED0 0350d1e7
    cmp      r4, r5                   @ 0201AED4 050054e1
    bne      loc_0201AEE4             @ 0201AED8 0100001a
    cmp      r4, #0                   @ 0201AEDC 000054e3
    bne      loc_0201AEEC             @ 0201AEE0 0100001a
loc_0201AEE4:
    sub      r0, r4, r5               @ 0201AEE4 050044e0
    pop      {r3, r4, r5, pc}         @ 0201AEE8 3880bde8
loc_0201AEEC:
    add      r3, r3, #1               @ 0201AEEC 013083e2
    cmp      r3, r2                   @ 0201AEF0 020053e1
    blt      sub_0201AECC             @ 0201AEF4 f4ffffba
loc_0201AEF8:
    mov      r0, #0                   @ 0201AEF8 0000a0e3
    pop      {r3, r4, r5, pc}         @ 0201AEFC 3880bde8
    .word    0x7F7F7F7F          @ 0201AF00

@ ======================================================================
@ strlen_0201AF04  [arm]  addr=0x0201AF04 size=0x40  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
strlen_0201AF04:
    .arm
    b        loc_0201AF24             @ 0201AF04 060000ea
loc_0201AF08:
    ldrb     ip, [r0]                 @ 0201AF08 00c0d0e5
    ldrb     r3, [r1]                 @ 0201AF0C 0030d1e5
    cmp      ip, r3                   @ 0201AF10 03005ce1
    subne    r0, ip, r3               @ 0201AF14 03004c10
    bxne     lr                       @ 0201AF18 1eff2f11
    add      r0, r0, #1               @ 0201AF1C 010080e2
    add      r1, r1, #1               @ 0201AF20 011081e2
loc_0201AF24:
    cmp      r2, #0                   @ 0201AF24 000052e3
    sub      r2, r2, #1               @ 0201AF28 012042e2
    beq      loc_0201AF3C             @ 0201AF2C 0200000a
    ldrsb    r3, [r1]                 @ 0201AF30 d030d1e1
    cmp      r3, #0                   @ 0201AF34 000053e3
    bne      loc_0201AF08             @ 0201AF38 f2ffff1a
loc_0201AF3C:
    ldrb     r0, [r0]                 @ 0201AF3C 0000d0e5
    bx       lr                       @ 0201AF40 1eff2fe1

@ ======================================================================
@ sub_0201AF44  [arm]  addr=0x0201AF44 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0201AF44:
    .arm
    push     {r0, r1, r2, r3}         @ 0201AF44 0f002de9

@ ======================================================================
@ sub_0201AF48  [arm]  addr=0x0201AF48 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201AFE8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201AF48:
    .arm
    push     {r3, lr}                 @ 0201AF48 08402de9
    add      r2, sp, #0xc             @ 0201AF4C 0c208de2
    bic      r2, r2, #3               @ 0201AF50 0320c2e3
    ldr      r1, [sp, #0xc]           @ 0201AF54 0c109de5
    add      r2, r2, #4               @ 0201AF58 042082e2
    bl       sub_0201AFE8             @ 0201AF5C 210000eb
    pop      {r3, lr}                 @ 0201AF60 0840bde8
    add      sp, sp, #0x10            @ 0201AF64 10d08de2
    bx       lr                       @ 0201AF68 1eff2fe1

@ ======================================================================
@ sub_0201AF6C  [arm]  addr=0x0201AF6C size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0201AF6C:
    .arm
    sub      r3, r0, #9               @ 0201AF6C 093040e2
    cmp      r3, #0x17                @ 0201AF70 170053e3
    mov      r0, #0                   @ 0201AF74 0000a0e3
    bxhi     lr                       @ 0201AF78 1eff2f81
    ldr      r1, [pc, #0xc]           @ 0201AF7C 0c109fe5
    mov      r2, #1                   @ 0201AF80 0120a0e3
    tst      r1, r2, lsl r3           @ 0201AF84 120311e1
    movne    r0, r2                   @ 0201AF88 0200a011
    bx       lr                       @ 0201AF8C 1eff2fe1
    .word    0x0080001F          @ 0201AF90

@ ======================================================================
@ sub_0201AF94  [arm]  addr=0x0201AF94 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201AF94:
    .arm
    push     {r3, r4, r5, lr}         @ 0201AF94 38402de9
    cmp      r1, r2                   @ 0201AF98 020051e1
    pophs    {r3, r4, r5, pc}         @ 0201AF9C 3880bd28
    and      r3, r2, #0x1f            @ 0201AFA0 1f3002e2
    mov      ip, #1                   @ 0201AFA4 01c0a0e3
    lsl      r3, ip, r3               @ 0201AFA8 1c33a0e1
    sub      r5, r3, #1               @ 0201AFAC 015043e2
    mvn      ip, #0                   @ 0201AFB0 00c0e0e3

@ ======================================================================
@ sub_0201AFB4  [arm]  addr=0x0201AFB4 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201AFB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201AFB4:
    .arm
    and      r3, r1, #0x1f            @ 0201AFB4 1f3001e2
    lsr      lr, r1, #5               @ 0201AFB8 a1e2a0e1
    lsl      r4, ip, r3               @ 0201AFBC 1c43a0e1
    add      r1, lr, #1               @ 0201AFC0 01108ee2
    cmp      r2, r1, lsl #5           @ 0201AFC4 810252e1
    ldr      r3, [r0, lr, lsl #2]     @ 0201AFC8 0e3190e7
    andlo    r4, r4, r5               @ 0201AFCC 05400430
    lsl      r1, r1, #5               @ 0201AFD0 8112a0e1
    orr      r3, r3, r4               @ 0201AFD4 043083e1
    cmp      r1, r2                   @ 0201AFD8 020051e1
    str      r3, [r0, lr, lsl #2]     @ 0201AFDC 0e3180e7
    blo      sub_0201AFB4             @ 0201AFE0 f3ffff3a
    pop      {r3, r4, r5, pc}         @ 0201AFE4 3880bde8

@ ======================================================================
@ sub_0201AFE8  [arm]  addr=0x0201AFE8 size=0x10C  category=unknown
@   - Contains a loop
@   - Calls: sub_0201AF6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201AFE8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201AFE8 f04f2de9
    sub      sp, sp, #0x34            @ 0201AFEC 34d04de2
    mov      r8, r1                   @ 0201AFF0 0180a0e1
    ldrsb    r4, [r8]                 @ 0201AFF4 d040d8e1
    mov      sb, r0                   @ 0201AFF8 0090a0e1
    mov      r0, #0                   @ 0201AFFC 0000a0e3
    str      r0, [sp, #0xc]           @ 0201B000 0c008de5
    str      r2, [sp]                 @ 0201B004 00208de5
    str      sb, [sp, #0x10]          @ 0201B008 10908de5
    str      r0, [sp, #4]             @ 0201B00C 04008de5
    cmp      r4, #0                   @ 0201B010 000054e3
    beq      sub_0201B6F4             @ 0201B014 b601000a
loc_0201B018:
    mov      r0, r4                   @ 0201B018 0400a0e1
    bl       sub_0201AF6C             @ 0201B01C d2ffffeb
    cmp      r0, #0                   @ 0201B020 000050e3
    beq      loc_0201B06C             @ 0201B024 1000000a
    ldrsb    r0, [r8]                 @ 0201B028 d000d8e1
    bl       sub_0201AF6C             @ 0201B02C ceffffeb
    cmp      r0, #0                   @ 0201B030 000050e3
    beq      loc_0201B048             @ 0201B034 0300000a
loc_0201B038:
    ldrsb    r0, [r8, #1]!            @ 0201B038 d100f8e1
    bl       sub_0201AF6C             @ 0201B03C caffffeb
    cmp      r0, #0                   @ 0201B040 000050e3
    bne      loc_0201B038             @ 0201B044 fbffff1a
loc_0201B048:
    ldrsb    r0, [sb]                 @ 0201B048 d000d9e1
    bl       sub_0201AF6C             @ 0201B04C c6ffffeb
    cmp      r0, #0                   @ 0201B050 000050e3
    beq      loc_0201B6E8             @ 0201B054 a301000a
loc_0201B058:
    ldrsb    r0, [sb, #1]!            @ 0201B058 d100f9e1
    bl       sub_0201AF6C             @ 0201B05C c2ffffeb
    cmp      r0, #0                   @ 0201B060 000050e3
    bne      loc_0201B058             @ 0201B064 fbffff1a
    b        loc_0201B6E8             @ 0201B068 9e0100ea
loc_0201B06C:
    cmp      r4, #0x25                @ 0201B06C 250054e3
    beq      loc_0201B0AC             @ 0201B070 0d00000a
    ldrsb    r0, [sb]                 @ 0201B074 d000d9e1
    cmp      r4, r0                   @ 0201B078 000054e1
    bne      sub_0201B6F4             @ 0201B07C 9c01001a
    and      r0, r4, #0xff            @ 0201B080 ff0004e2
    eor      r0, r0, #0x20            @ 0201B084 200020e2
    sub      r0, r0, #0xa1            @ 0201B088 a10040e2
    cmp      r0, #0x3c                @ 0201B08C 3c0050e3
    bhs      loc_0201B0A0             @ 0201B090 0200002a
    ldrsb    r0, [sb, #1]!            @ 0201B094 d100f9e1
    cmp      r4, r0                   @ 0201B098 000054e1
    bne      sub_0201B6F4             @ 0201B09C 9401001a
loc_0201B0A0:
    add      sb, sb, #1               @ 0201B0A0 019089e2
    add      r8, r8, #1               @ 0201B0A4 018088e2
    b        loc_0201B6E8             @ 0201B0A8 8e0100ea
loc_0201B0AC:
    ldrsb    r0, [r8, #1]             @ 0201B0AC d100d8e1
    cmp      r0, #0x25                @ 0201B0B0 250050e3
    bne      loc_0201B0CC             @ 0201B0B4 0400001a
    ldrsb    r0, [sb]                 @ 0201B0B8 d000d9e1
    cmp      r4, r0                   @ 0201B0BC 000054e1
    bne      sub_0201B6F4             @ 0201B0C0 8b01001a
    add      r8, r8, #2               @ 0201B0C4 028088e2
    b        loc_0201B6E8             @ 0201B0C8 860100ea
loc_0201B0CC:
    ldrsb    r0, [r8, #1]!            @ 0201B0CC d100f8e1
    mov      sl, #0                   @ 0201B0D0 00a0a0e3
    mov      r5, sl                   @ 0201B0D4 0a50a0e1
    cmp      r0, #0x2a                @ 0201B0D8 2a0050e3
    mov      fp, sl                   @ 0201B0DC 0ab0a0e1
    mov      r6, sl                   @ 0201B0E0 0a60a0e1
    orreq    r5, sl, #0x2000          @ 0201B0E4 025a8a03
    ldrsbeq  r0, [r8, #1]!            @ 0201B0E8 d100f801
    mov      r1, #0xa                 @ 0201B0EC 0a10a0e3
    b        loc_0201B100             @ 0201B0F0 020000ea

@ ======================================================================
@ sub_0201B0F4  [arm]  addr=0x0201B0F4 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0201B110, sub_0201B0F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B0F4:
    .arm
    mla      r2, r6, r1, r0           @ 0201B0F4 960122e0
    ldrsb    r0, [r8, #1]!            @ 0201B0F8 d100f8e1
    sub      r6, r2, #0x30            @ 0201B0FC 306042e2
loc_0201B100:
    cmp      r0, #0x30                @ 0201B100 300050e3
    blt      sub_0201B110             @ 0201B104 010000ba
    cmp      r0, #0x39                @ 0201B108 390050e3
    ble      sub_0201B0F4             @ 0201B10C f8ffffda

@ ======================================================================
@ sub_0201B110  [arm]  addr=0x0201B110 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201B170
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B110:
    .arm
    cmp      r0, #0x68                @ 0201B110 680050e3
    beq      loc_0201B124             @ 0201B114 0200000a
    cmp      r0, #0x6c                @ 0201B118 6c0050e3
    beq      loc_0201B13C             @ 0201B11C 0600000a
    b        loc_0201B150             @ 0201B120 0a0000ea
loc_0201B124:
    ldrsb    r0, [r8, #1]!            @ 0201B124 d100f8e1
    cmp      r0, #0x68                @ 0201B128 680050e3
    orrne    r5, r5, #0x40            @ 0201B12C 40508513
    orreq    r5, r5, #0x100           @ 0201B130 015c8503
    ldrsbeq  r0, [r8, #1]!            @ 0201B134 d100f801
    b        loc_0201B150             @ 0201B138 040000ea
loc_0201B13C:
    ldrsb    r0, [r8, #1]!            @ 0201B13C d100f8e1
    cmp      r0, #0x6c                @ 0201B140 6c0050e3
    orrne    r5, r5, #0x20            @ 0201B144 20508513
    ldrsbeq  r0, [r8, #1]!            @ 0201B148 d100f801
    orreq    r5, r5, #0x80            @ 0201B14C 80508503
loc_0201B150:
    cmp      r0, #0x69                @ 0201B150 690050e3
    bgt      loc_0201B19C             @ 0201B154 100000ca
    cmp      r0, #0x64                @ 0201B158 640050e3
    blt      sub_0201B170             @ 0201B15C 030000ba
    beq      loc_0201B1E4             @ 0201B160 1f00000a
    cmp      r0, #0x69                @ 0201B164 690050e3
    beq      loc_0201B1EC             @ 0201B168 1f00000a
    b        sub_0201B6F4             @ 0201B16C 600100ea

@ ======================================================================
@ sub_0201B170  [arm]  addr=0x0201B170 size=0x16C  category=unknown
@   - Contains a loop
@   - Calls: sub_0201B6F4, sub_0201AF6C, sub_0201B330
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B170:
    .arm
    cmp      r0, #0x5b                @ 0201B170 5b0050e3
    bgt      loc_0201B190             @ 0201B174 050000ca
    cmp      r0, #0x58                @ 0201B178 580050e3
    blt      sub_0201B6F4             @ 0201B17C 5c0100ba
    beq      loc_0201B204             @ 0201B180 1f00000a
    cmp      r0, #0x5b                @ 0201B184 5b0050e3
    beq      loc_0201B4F0             @ 0201B188 d800000a
    b        sub_0201B6F4             @ 0201B18C 580100ea
loc_0201B190:
    cmp      r0, #0x63                @ 0201B190 630050e3
    beq      loc_0201B3DC             @ 0201B194 9000000a
    b        sub_0201B6F4             @ 0201B198 550100ea
loc_0201B19C:
    cmp      r0, #0x6e                @ 0201B19C 6e0050e3
    bgt      loc_0201B1AC             @ 0201B1A0 010000ca
    beq      loc_0201B210             @ 0201B1A4 1900000a
    b        sub_0201B6F4             @ 0201B1A8 510100ea
loc_0201B1AC:
    sub      r1, r0, #0x6f            @ 0201B1AC 6f1040e2
    cmp      r1, #9                   @ 0201B1B0 090051e3
    addls    pc, pc, r1, lsl #2       @ 0201B1B4 01f18f90
    b        sub_0201B6F4             @ 0201B1B8 4d0100ea
    .word    0xEA00000C          @ 0201B1BC
    .word    0xEA00000F          @ 0201B1C0
    .word    0xEA00014A          @ 0201B1C4
    .word    0xEA000149          @ 0201B1C8
    .word    0xEA000082          @ 0201B1CC
    .word    0xEA000147          @ 0201B1D0
    .word    0xEA000008          @ 0201B1D4
    .word    0xEA000145          @ 0201B1D8
    .word    0xEA000144          @ 0201B1DC
    .word    0xEA000007          @ 0201B1E0
loc_0201B1E4:
    mov      r4, #0xa                 @ 0201B1E4 0a40a0e3
    b        loc_0201B234             @ 0201B1E8 110000ea
loc_0201B1EC:
    mvn      r4, #0                   @ 0201B1EC 0040e0e3
    b        loc_0201B234             @ 0201B1F0 0f0000ea
    .word    0xE3A04008          @ 0201B1F4
    .word    0xEA00000D          @ 0201B1F8
    .word    0xE3855A01          @ 0201B1FC
    .word    0xEAFFFFF7          @ 0201B200
loc_0201B204:
    orr      r5, r5, #0x1000          @ 0201B204 015a85e3
    mov      r4, #0x10                @ 0201B208 1040a0e3
    b        loc_0201B234             @ 0201B20C 080000ea
loc_0201B210:
    tst      r5, #0x2000              @ 0201B210 020a15e3
    ldreq    r0, [sp, #4]             @ 0201B214 04009d05
    add      r8, r8, #1               @ 0201B218 018088e2
    subeq    r0, r0, #1               @ 0201B21C 01004002
    streq    r0, [sp, #4]             @ 0201B220 04008d05
    ldr      r0, [sp, #0x10]          @ 0201B224 10009de5
    sub      sl, sb, r0               @ 0201B228 00a049e0
    asr      fp, sl, #0x1f            @ 0201B22C cabfa0e1
    b        loc_0201B350             @ 0201B230 460000ea
loc_0201B234:
    ldrsb    r7, [sb]                 @ 0201B234 d070d9e1
    add      r8, r8, #1               @ 0201B238 018088e2
    mov      r0, r7                   @ 0201B23C 0700a0e1
    bl       sub_0201AF6C             @ 0201B240 49ffffeb
    cmp      r0, #0                   @ 0201B244 000050e3
    beq      loc_0201B260             @ 0201B248 0400000a
loc_0201B24C:
    ldrsb    r7, [sb, #1]!            @ 0201B24C d170f9e1
    mov      r0, r7                   @ 0201B250 0700a0e1
    bl       sub_0201AF6C             @ 0201B254 44ffffeb
    cmp      r0, #0                   @ 0201B258 000050e3
    bne      loc_0201B24C             @ 0201B25C faffff1a
loc_0201B260:
    cmp      r7, #0x2b                @ 0201B260 2b0057e3
    orreq    r5, r5, #2               @ 0201B264 02508503
    beq      loc_0201B278             @ 0201B268 0200000a
    cmp      r7, #0x2d                @ 0201B26C 2d0057e3
    bne      loc_0201B280             @ 0201B270 0200001a
    orr      r5, r5, #8               @ 0201B274 085085e3
loc_0201B278:
    ldrsb    r7, [sb, #1]!            @ 0201B278 d170f9e1
    b        loc_0201B260             @ 0201B27C f7ffffea
loc_0201B280:
    cmn      r4, #1                   @ 0201B280 010074e3
    bne      loc_0201B2A8             @ 0201B284 0700001a
    cmp      r7, #0x30                @ 0201B288 300057e3
    movne    r4, #0xa                 @ 0201B28C 0a40a013
    bne      loc_0201B2A8             @ 0201B290 0400001a
    ldrsb    r0, [sb, #1]             @ 0201B294 d100d9e1
    cmp      r0, #0x78                @ 0201B298 780050e3
    cmpne    r0, #0x58                @ 0201B29C 58005013
    moveq    r4, #0x10                @ 0201B2A0 1040a003
    movne    r4, #8                   @ 0201B2A4 0840a013
loc_0201B2A8:
    cmp      r4, #0x10                @ 0201B2A8 100054e3
    cmpeq    r7, #0x30                @ 0201B2AC 30005703
    bne      loc_0201B2C4             @ 0201B2B0 0300001a
    ldrsb    r0, [sb, #1]             @ 0201B2B4 d100d9e1
    cmp      r0, #0x78                @ 0201B2B8 780050e3
    cmpne    r0, #0x58                @ 0201B2BC 58005013
    ldrsbeq  r7, [sb, #2]!            @ 0201B2C0 d270f901
loc_0201B2C4:
    cmp      r6, #0                   @ 0201B2C4 000056e3
    mvneq    r6, #0x80000000          @ 0201B2C8 0261e003
    cmp      r6, #0                   @ 0201B2CC 000056e3
    mov      r2, #0                   @ 0201B2D0 0020a0e3
    ble      sub_0201B330             @ 0201B2D4 150000da
    asr      ip, r4, #0x1f            @ 0201B2D8 c4cfa0e1

@ ======================================================================
@ sub_0201B2DC  [arm]  addr=0x0201B2DC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201B304
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B2DC:
    .arm
    sub      r3, r7, #0x30            @ 0201B2DC 303047e2
    cmp      r3, #0xa                 @ 0201B2E0 0a0053e3
    blo      sub_0201B304             @ 0201B2E4 0600003a
    sub      r0, r3, #0x31            @ 0201B2E8 310043e2
    cmp      r0, #6                   @ 0201B2EC 060050e3
    sublo    r3, r3, #0x27            @ 0201B2F0 27304332
    blo      sub_0201B304             @ 0201B2F4 0200003a
    sub      r3, r3, #0x11            @ 0201B2F8 113043e2
    cmp      r3, #6                   @ 0201B2FC 060053e3
    addlo    r3, r3, #0xa             @ 0201B300 0a308332

@ ======================================================================
@ sub_0201B304  [arm]  addr=0x0201B304 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0201B2DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B304:
    .arm
    cmp      r3, r4                   @ 0201B304 040053e1
    bhs      sub_0201B330             @ 0201B308 0800002a
    ldrsb    r7, [sb, #1]!            @ 0201B30C d170f9e1
    add      r2, r2, #1               @ 0201B310 012082e2
    umull    r1, r0, sl, r4           @ 0201B314 9a1480e0
    mla      r0, sl, ip, r0           @ 0201B318 9a0c20e0
    adds     sl, r3, r1               @ 0201B31C 01a093e0
    mla      r0, fp, r4, r0           @ 0201B320 9b0420e0
    adc      fp, r0, #0               @ 0201B324 00b0a0e2
    cmp      r2, r6                   @ 0201B328 060052e1
    blt      sub_0201B2DC             @ 0201B32C eaffffba

@ ======================================================================
@ sub_0201B330  [arm]  addr=0x0201B330 size=0x308  category=unknown
@   - Contains a loop
@   - Calls: sub_0201AF6C, sub_02007EC4, sub_0201B638
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B330:
    .arm
    cmp      r2, #0                   @ 0201B330 000052e3
    beq      sub_0201B6F4             @ 0201B334 ee00000a
    tst      r5, #8                   @ 0201B338 080015e3
    beq      loc_0201B348             @ 0201B33C 0100000a
    rsbs     sl, sl, #0               @ 0201B340 00a07ae2
    rsc      fp, fp, #0               @ 0201B344 00b0ebe2
loc_0201B348:
    mov      r0, #1                   @ 0201B348 0100a0e3
    str      r0, [sp, #0xc]           @ 0201B34C 0c008de5
loc_0201B350:
    tst      r5, #0x2000              @ 0201B350 020a15e3
    bne      loc_0201B6E8             @ 0201B354 e300001a
    ldr      r0, [sp, #4]             @ 0201B358 04009de5
    tst      r5, #0x100               @ 0201B35C 010c15e3
    add      r0, r0, #1               @ 0201B360 010080e2
    str      r0, [sp, #4]             @ 0201B364 04008de5
    beq      loc_0201B384             @ 0201B368 0500000a
    ldr      r0, [sp]                 @ 0201B36C 00009de5
    add      r0, r0, #4               @ 0201B370 040080e2
    str      r0, [sp]                 @ 0201B374 00008de5
    ldr      r0, [r0, #-4]            @ 0201B378 040010e5
    strb     sl, [r0]                 @ 0201B37C 00a0c0e5
    b        loc_0201B6E8             @ 0201B380 d80000ea
loc_0201B384:
    tst      r5, #0x40                @ 0201B384 400015e3
    beq      loc_0201B3A4             @ 0201B388 0500000a
    ldr      r0, [sp]                 @ 0201B38C 00009de5
    add      r0, r0, #4               @ 0201B390 040080e2
    str      r0, [sp]                 @ 0201B394 00008de5
    ldr      r0, [r0, #-4]            @ 0201B398 040010e5
    strh     sl, [r0]                 @ 0201B39C b0a0c0e1
    b        loc_0201B6E8             @ 0201B3A0 d00000ea
loc_0201B3A4:
    tst      r5, #0x80                @ 0201B3A4 800015e3
    beq      loc_0201B3C4             @ 0201B3A8 0500000a
    ldr      r0, [sp]                 @ 0201B3AC 00009de5
    add      r0, r0, #4               @ 0201B3B0 040080e2
    str      r0, [sp]                 @ 0201B3B4 00008de5
    ldr      r0, [r0, #-4]            @ 0201B3B8 040010e5
    stm      r0, {sl, fp}             @ 0201B3BC 000c80e8
    b        loc_0201B6E8             @ 0201B3C0 c80000ea
loc_0201B3C4:
    ldr      r0, [sp]                 @ 0201B3C4 00009de5
    add      r0, r0, #4               @ 0201B3C8 040080e2
    str      r0, [sp]                 @ 0201B3CC 00008de5
    ldr      r0, [r0, #-4]            @ 0201B3D0 040010e5
    str      sl, [r0]                 @ 0201B3D4 00a080e5
    b        loc_0201B6E8             @ 0201B3D8 c20000ea
loc_0201B3DC:
    tst      r5, #0x2000              @ 0201B3DC 020a15e3
    ldreq    r1, [sp]                 @ 0201B3E0 00109d05
    mov      r7, #0                   @ 0201B3E4 0070a0e3
    addeq    r1, r1, #4               @ 0201B3E8 04108102
    mov      r4, r7                   @ 0201B3EC 0740a0e1
    ldreq    r7, [r1, #-4]            @ 0201B3F0 04701105
    add      r8, r8, #1               @ 0201B3F4 018088e2
    streq    r1, [sp]                 @ 0201B3F8 00108d05
    moveq    r4, r7                   @ 0201B3FC 0740a001
    cmp      r0, #0x73                @ 0201B400 730050e3
    bne      loc_0201B494             @ 0201B404 2200001a
    ldrsb    r5, [sb]                 @ 0201B408 d050d9e1
    cmp      r6, #0                   @ 0201B40C 000056e3
    mvneq    r6, #0x80000000          @ 0201B410 0261e003
    mov      r0, r5                   @ 0201B414 0500a0e1
    bl       sub_0201AF6C             @ 0201B418 d3feffeb
    cmp      r0, #0                   @ 0201B41C 000050e3
    beq      loc_0201B44C             @ 0201B420 0900000a
loc_0201B424:
    ldrsb    r5, [sb, #1]!            @ 0201B424 d150f9e1
    mov      r0, r5                   @ 0201B428 0500a0e1
    bl       sub_0201AF6C             @ 0201B42C cefeffeb
    cmp      r0, #0                   @ 0201B430 000050e3
    bne      loc_0201B424             @ 0201B434 faffff1a
    b        loc_0201B44C             @ 0201B438 030000ea
loc_0201B43C:
    cmp      r7, #0                   @ 0201B43C 000057e3
    strbne   r5, [r7], #1             @ 0201B440 0150c714
    ldrsb    r5, [sb, #1]!            @ 0201B444 d150f9e1
    sub      r6, r6, #1               @ 0201B448 016046e2
loc_0201B44C:
    cmp      r5, #0                   @ 0201B44C 000055e3
    beq      loc_0201B46C             @ 0201B450 0500000a
    mov      r0, r5                   @ 0201B454 0500a0e1
    bl       sub_0201AF6C             @ 0201B458 c3feffeb
    cmp      r0, #0                   @ 0201B45C 000050e3
    bne      loc_0201B46C             @ 0201B460 0100001a
    cmp      r6, #0                   @ 0201B464 000056e3
    bgt      loc_0201B43C             @ 0201B468 f3ffffca
loc_0201B46C:
    cmp      r7, r4                   @ 0201B46C 040057e1
    mov      r0, #0                   @ 0201B470 0000a0e3
    beq      loc_0201B6E8             @ 0201B474 9b00000a
    strb     r0, [r7]                 @ 0201B478 0000c7e5
    ldr      r0, [sp, #4]             @ 0201B47C 04009de5
    add      r0, r0, #1               @ 0201B480 010080e2
    str      r0, [sp, #4]             @ 0201B484 04008de5
    mov      r0, #1                   @ 0201B488 0100a0e3
    str      r0, [sp, #0xc]           @ 0201B48C 0c008de5
    b        loc_0201B6E8             @ 0201B490 940000ea
loc_0201B494:
    cmp      r6, #0                   @ 0201B494 000056e3
    moveq    r6, #1                   @ 0201B498 0160a003
    ldrsb    r0, [sb]                 @ 0201B49C d000d9e1
    b        loc_0201B4B4             @ 0201B4A0 030000ea
loc_0201B4A4:
    cmp      r7, #0                   @ 0201B4A4 000057e3
    strbne   r0, [r7], #1             @ 0201B4A8 0100c714
    ldrsb    r0, [sb, #1]!            @ 0201B4AC d100f9e1
    sub      r6, r6, #1               @ 0201B4B0 016046e2
loc_0201B4B4:
    cmp      r0, #0                   @ 0201B4B4 000050e3
    beq      loc_0201B4C4             @ 0201B4B8 0100000a
    cmp      r6, #0                   @ 0201B4BC 000056e3
    bgt      loc_0201B4A4             @ 0201B4C0 f7ffffca
loc_0201B4C4:
    cmp      r7, r4                   @ 0201B4C4 040057e1
    beq      loc_0201B6E8             @ 0201B4C8 8600000a
    ldr      r0, [sp, #4]             @ 0201B4CC 04009de5
    mov      r1, #0                   @ 0201B4D0 0010a0e3
    add      r0, r0, #1               @ 0201B4D4 010080e2
    str      r0, [sp, #4]             @ 0201B4D8 04008de5
    mov      r0, #1                   @ 0201B4DC 0100a0e3
    cmp      r6, #0                   @ 0201B4E0 000056e3
    str      r0, [sp, #0xc]           @ 0201B4E4 0c008de5
    strbgt   r1, [r7]                 @ 0201B4E8 0010c7c5
    b        loc_0201B6E8             @ 0201B4EC 7d0000ea
loc_0201B4F0:
    mov      sl, #0                   @ 0201B4F0 00a0a0e3
    mov      r3, #1                   @ 0201B4F4 0130a0e3
    add      r1, sp, #0x14            @ 0201B4F8 14108de2
    mov      r0, sl                   @ 0201B4FC 0a00a0e1
    mov      r2, #0x20                @ 0201B500 2020a0e3
    mov      r7, sl                   @ 0201B504 0a70a0e1
    mov      fp, sl                   @ 0201B508 0ab0a0e1
    str      r3, [sp, #8]             @ 0201B50C 08308de5
    bl       sub_02007EC4             @ 0201B510 6bb2ffeb
    ldrsb    r0, [r8, #1]!            @ 0201B514 d100f8e1
    cmp      r0, #0x5e                @ 0201B518 5e0050e3
    addeq    r8, r8, #1               @ 0201B51C 01808802
    ldrsb    r0, [r8]                 @ 0201B520 d000d8e1
    streq    sl, [sp, #8]             @ 0201B524 08a08d05
    cmp      r0, #0x5d                @ 0201B528 5d0050e3
    bne      loc_0201B554             @ 0201B52C 0800001a
    and      r2, r0, #0xff            @ 0201B530 ff2000e2
    lsr      r0, r2, #5               @ 0201B534 a202a0e1
    add      r1, sp, #0x14            @ 0201B538 14108de2
    ldr      r4, [r1, r0, lsl #2]     @ 0201B53C 004191e7
    and      r2, r2, #0x1f            @ 0201B540 1f2002e2
    mov      r3, #1                   @ 0201B544 0130a0e3
    orr      r2, r4, r3, lsl r2       @ 0201B548 132284e1
    str      r2, [r1, r0, lsl #2]     @ 0201B54C 002181e7
    add      r8, r8, #1               @ 0201B550 018088e2
loc_0201B554:
    add      r4, sp, #0x14            @ 0201B554 14408de2
loc_0201B558:
    ldrsb    r0, [r8]                 @ 0201B558 d000d8e1
    cmp      r0, #0                   @ 0201B55C 000050e3
    beq      loc_0201B56C             @ 0201B560 0100000a
    cmp      r0, #0x5d                @ 0201B564 5d0050e3
    bne      loc_0201B5AC             @ 0201B568 0f00001a
loc_0201B56C:
    cmp      fp, #0                   @ 0201B56C 00005be3
    beq      loc_0201B59C             @ 0201B570 0900000a
    add      r4, sp, #0x14            @ 0201B574 14408de2
    lsr      r3, r7, #5               @ 0201B578 a732a0e1
    ldr      r2, [r4, r3, lsl #2]     @ 0201B57C 032194e7
    and      r0, r7, #0x1f            @ 0201B580 1f0007e2
    mov      r1, #1                   @ 0201B584 0110a0e3
    orr      r0, r2, r1, lsl r0       @ 0201B588 110082e1
    str      r0, [r4, r3, lsl #2]     @ 0201B58C 030184e7
    ldr      r0, [sp, #0x18]          @ 0201B590 18009de5
    orr      r0, r0, #0x2000          @ 0201B594 020a80e3
    str      r0, [sp, #0x18]          @ 0201B598 18008de5
loc_0201B59C:
    ldrsb    r0, [r8]                 @ 0201B59C d000d8e1
    cmp      r0, #0x5d                @ 0201B5A0 5d0050e3
    addeq    r8, r8, #1               @ 0201B5A4 01808802
    b        loc_0201B658             @ 0201B5A8 2a0000ea
loc_0201B5AC:
    cmp      fp, #0                   @ 0201B5AC 00005be3
    bne      loc_0201B5EC             @ 0201B5B0 0d00001a
    cmp      r7, #0                   @ 0201B5B4 000057e3
    beq      loc_0201B5C8             @ 0201B5B8 0200000a
    cmp      r0, #0x2d                @ 0201B5BC 2d0050e3
    moveq    fp, #1                   @ 0201B5C0 01b0a003
    beq      loc_0201B650             @ 0201B5C4 2100000a
loc_0201B5C8:
    and      r1, r0, #0xff            @ 0201B5C8 ff1000e2
    lsr      r0, r1, #5               @ 0201B5CC a102a0e1
    ldr      r3, [r4, r0, lsl #2]     @ 0201B5D0 003194e7
    and      r2, r1, #0x1f            @ 0201B5D4 1f2001e2
    mov      r1, #1                   @ 0201B5D8 0110a0e3
    orr      r1, r3, r1, lsl r2       @ 0201B5DC 111283e1
    ldrb     r7, [r8]                 @ 0201B5E0 0070d8e5
    str      r1, [r4, r0, lsl #2]     @ 0201B5E4 001184e7
    b        loc_0201B650             @ 0201B5E8 180000ea
loc_0201B5EC:
    and      r2, r0, #0xff            @ 0201B5EC ff2000e2
    cmp      r7, r2                   @ 0201B5F0 020057e1
    bls      sub_0201B638             @ 0201B5F4 0f00009a
    lsr      r1, r7, #5               @ 0201B5F8 a712a0e1
    ldr      fp, [r4, r1, lsl #2]     @ 0201B5FC 01b194e7
    and      r7, r7, #0x1f            @ 0201B600 1f7007e2
    mov      r3, #1                   @ 0201B604 0130a0e3
    orr      r3, fp, r3, lsl r7       @ 0201B608 13378be1
    str      r3, [r4, r1, lsl #2]     @ 0201B60C 013184e7
    ldr      r1, [sp, #0x18]          @ 0201B610 18109de5
    lsr      r0, r2, #5               @ 0201B614 a202a0e1
    orr      r1, r1, #0x2000          @ 0201B618 021a81e3
    str      r1, [sp, #0x18]          @ 0201B61C 18108de5
    ldr      r3, [r4, r0, lsl #2]     @ 0201B620 003194e7
    and      r2, r2, #0x1f            @ 0201B624 1f2002e2
    mov      r1, #1                   @ 0201B628 0110a0e3
    orr      r1, r3, r1, lsl r2       @ 0201B62C 111283e1
    str      r1, [r4, r0, lsl #2]     @ 0201B630 001184e7
    b        loc_0201B648             @ 0201B634 030000ea

@ ======================================================================
@ sub_0201B638  [arm]  addr=0x0201B638 size=0xBC  category=unknown
@   - Contains a loop
@   - Calls: sub_0201AF94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B638:
    .arm
    mov      r1, r7                   @ 0201B638 0710a0e1
    add      r2, r2, #1               @ 0201B63C 012082e2
    mov      r0, r4                   @ 0201B640 0400a0e1
    bl       sub_0201AF94             @ 0201B644 52feffeb
loc_0201B648:
    mov      fp, #0                   @ 0201B648 00b0a0e3
    mov      r7, fp                   @ 0201B64C 0b70a0e1
loc_0201B650:
    add      r8, r8, #1               @ 0201B650 018088e2
    b        loc_0201B558             @ 0201B654 bfffffea
loc_0201B658:
    mov      r0, #1                   @ 0201B658 0100a0e3
    tst      r5, #0x2000              @ 0201B65C 020a15e3
    str      r0, [sp, #0xc]           @ 0201B660 0c008de5
    bne      loc_0201B684             @ 0201B664 0600001a
    ldr      r0, [sp]                 @ 0201B668 00009de5
    add      r0, r0, #4               @ 0201B66C 040080e2
    str      r0, [sp]                 @ 0201B670 00008de5
    ldr      sl, [r0, #-4]            @ 0201B674 04a010e5
    ldr      r0, [sp, #4]             @ 0201B678 04009de5
    add      r0, r0, #1               @ 0201B67C 010080e2
    str      r0, [sp, #4]             @ 0201B680 04008de5
loc_0201B684:
    cmp      r6, #0                   @ 0201B684 000056e3
    mvneq    r6, #0x80000000          @ 0201B688 0261e003
    ldrsb    r0, [sb]                 @ 0201B68C d000d9e1
    add      r3, sp, #0x14            @ 0201B690 14308de2
    b        loc_0201B6CC             @ 0201B694 0c0000ea
loc_0201B698:
    and      r4, r0, #0xff            @ 0201B698 ff4000e2
    lsr      r1, r4, #5               @ 0201B69C a412a0e1
    ldr      r2, [r3, r1, lsl #2]     @ 0201B6A0 012193e7
    and      r1, r4, #0x1f            @ 0201B6A4 1f1004e2
    lsr      r1, r2, r1               @ 0201B6A8 3211a0e1
    and      r2, r1, #1               @ 0201B6AC 012001e2
    ldr      r1, [sp, #8]             @ 0201B6B0 08109de5
    cmp      r1, r2                   @ 0201B6B4 020051e1
    bne      loc_0201B6DC             @ 0201B6B8 0700001a
    cmp      sl, #0                   @ 0201B6BC 00005ae3
    strbne   r0, [sl], #1             @ 0201B6C0 0100ca14
    ldrsb    r0, [sb, #1]!            @ 0201B6C4 d100f9e1
    sub      r6, r6, #1               @ 0201B6C8 016046e2
loc_0201B6CC:
    cmp      r0, #0                   @ 0201B6CC 000050e3
    beq      loc_0201B6DC             @ 0201B6D0 0100000a
    cmp      r6, #0                   @ 0201B6D4 000056e3
    bgt      loc_0201B698             @ 0201B6D8 eeffffca
loc_0201B6DC:
    mov      r0, #0                   @ 0201B6DC 0000a0e3
    cmp      sl, #0                   @ 0201B6E0 00005ae3
    strbne   r0, [sl]                 @ 0201B6E4 0000ca15
loc_0201B6E8:
    ldrsb    r4, [r8]                 @ 0201B6E8 d040d8e1
    cmp      r4, #0                   @ 0201B6EC 000054e3
    bne      loc_0201B018             @ 0201B6F0 48feff1a

@ ======================================================================
@ sub_0201B6F4  [arm]  addr=0x0201B6F4 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B6F4:
    .arm
    ldrsb    r0, [sb]                 @ 0201B6F4 d000d9e1
    cmp      r0, #0                   @ 0201B6F8 000050e3
    ldreq    r0, [sp, #0xc]           @ 0201B6FC 0c009d05
    cmpeq    r0, #0                   @ 0201B700 00005003
    mvneq    r0, #0                   @ 0201B704 0000e003
    streq    r0, [sp, #4]             @ 0201B708 04008d05
    ldr      r0, [sp, #4]             @ 0201B70C 04009de5
    add      sp, sp, #0x34            @ 0201B710 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201B714 f08fbde8

@ ======================================================================
@ sub_0201B718  [arm]  addr=0x0201B718 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0201B718:
    .arm
    ldr      r2, [r0]                 @ 0201B718 002090e5
    cmp      r2, #0                   @ 0201B71C 000052e3
    ldrne    r2, [r0, #4]             @ 0201B720 04209015
    strbne   r1, [r2]                 @ 0201B724 0010c215
    ldrne    r1, [r0]                 @ 0201B728 00109015
    subne    r1, r1, #1               @ 0201B72C 01104112
    strne    r1, [r0]                 @ 0201B730 00108015
    ldr      r1, [r0, #4]             @ 0201B734 041090e5
    add      r1, r1, #1               @ 0201B738 011081e2
    str      r1, [r0, #4]             @ 0201B73C 041080e5
    bx       lr                       @ 0201B740 1eff2fe1

@ ======================================================================
@ sub_0201B744  [arm]  addr=0x0201B744 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201B77C
@   - Called from 4 known site(s)
@ ======================================================================
sub_0201B744:
    .arm
    push     {r3, lr}                 @ 0201B744 08402de9
    cmp      r2, #0                   @ 0201B748 000052e3
    pople    {r3, pc}                 @ 0201B74C 0880bdd8
    ldr      lr, [r0]                 @ 0201B750 00e090e5
    mov      ip, #0                   @ 0201B754 00c0a0e3
    cmp      lr, r2                   @ 0201B758 02005ee1
    movhi    lr, r2                   @ 0201B75C 02e0a081
    cmp      lr, #0                   @ 0201B760 00005ee3
    bls      sub_0201B77C             @ 0201B764 0400009a

@ ======================================================================
@ sub_0201B768  [arm]  addr=0x0201B768 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201B768
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B768:
    .arm
    ldr      r3, [r0, #4]             @ 0201B768 043090e5
    strb     r1, [r3, ip]             @ 0201B76C 0c10c3e7
    add      ip, ip, #1               @ 0201B770 01c08ce2
    cmp      ip, lr                   @ 0201B774 0e005ce1
    blo      sub_0201B768             @ 0201B778 faffff3a

@ ======================================================================
@ sub_0201B77C  [arm]  addr=0x0201B77C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B77C:
    .arm
    ldr      r3, [r0]                 @ 0201B77C 003090e5
    ldr      r1, [r0, #4]             @ 0201B780 041090e5
    sub      r3, r3, lr               @ 0201B784 0e3043e0
    add      r1, r1, r2               @ 0201B788 021081e0
    str      r3, [r0]                 @ 0201B78C 003080e5
    str      r1, [r0, #4]             @ 0201B790 041080e5
    pop      {r3, pc}                 @ 0201B794 0880bde8

@ ======================================================================
@ sub_0201B798  [arm]  addr=0x0201B798 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201B7D4
@   - Called from 2 known site(s)
@ ======================================================================
sub_0201B798:
    .arm
    push     {r4, lr}                 @ 0201B798 10402de9
    cmp      r2, #0                   @ 0201B79C 000052e3
    pople    {r4, pc}                 @ 0201B7A0 1080bdd8
    ldr      r4, [r0]                 @ 0201B7A4 004090e5
    mov      lr, #0                   @ 0201B7A8 00e0a0e3
    cmp      r4, r2                   @ 0201B7AC 020054e1
    movhi    r4, r2                   @ 0201B7B0 0240a081
    cmp      r4, #0                   @ 0201B7B4 000054e3
    bls      sub_0201B7D4             @ 0201B7B8 0500009a

@ ======================================================================
@ sub_0201B7BC  [arm]  addr=0x0201B7BC size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201B7BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B7BC:
    .arm
    ldrsb    ip, [r1, lr]             @ 0201B7BC dec091e1
    ldr      r3, [r0, #4]             @ 0201B7C0 043090e5
    strb     ip, [r3, lr]             @ 0201B7C4 0ec0c3e7
    add      lr, lr, #1               @ 0201B7C8 01e08ee2
    cmp      lr, r4                   @ 0201B7CC 04005ee1
    blo      sub_0201B7BC             @ 0201B7D0 f9ffff3a

@ ======================================================================
@ sub_0201B7D4  [arm]  addr=0x0201B7D4 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B7D4:
    .arm
    ldr      r3, [r0]                 @ 0201B7D4 003090e5
    ldr      r1, [r0, #4]             @ 0201B7D8 041090e5
    sub      r3, r3, r4               @ 0201B7DC 043043e0
    add      r1, r1, r2               @ 0201B7E0 021081e0
    str      r3, [r0]                 @ 0201B7E4 003080e5
    str      r1, [r0, #4]             @ 0201B7E8 041080e5
    pop      {r4, pc}                 @ 0201B7EC 1080bde8

@ ======================================================================
@ sub_0201B7F0  [arm]  addr=0x0201B7F0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0201B7F0:
    .arm
    push     {r0, r1, r2, r3}         @ 0201B7F0 0f002de9

@ ======================================================================
@ sub_0201B7F4  [arm]  addr=0x0201B7F4 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201B818
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201B7F4:
    .arm
    push     {r3, lr}                 @ 0201B7F4 08402de9
    add      r3, sp, #0x10            @ 0201B7F8 10308de2
    bic      r3, r3, #3               @ 0201B7FC 0330c3e3
    ldr      r2, [sp, #0x10]          @ 0201B800 10209de5
    add      r3, r3, #4               @ 0201B804 043083e2
    bl       sub_0201B818             @ 0201B808 020000eb
    pop      {r3, lr}                 @ 0201B80C 0840bde8
    add      sp, sp, #0x10            @ 0201B810 10d08de2
    bx       lr                       @ 0201B814 1eff2fe1

@ ======================================================================
@ sub_0201B818  [arm]  addr=0x0201B818 size=0xF4  category=unknown
@   - Contains a loop
@   - Calls: sub_0201B718, sub_0201B90C
@   - Called from 3 known site(s)
@ ======================================================================
sub_0201B818:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201B818 f84f2de9
    sub      sp, sp, #0x30            @ 0201B81C 30d04de2
    mov      sl, r2                   @ 0201B820 02a0a0e1
    ldrsb    r2, [sl]                 @ 0201B824 d020dae1
    str      r1, [sp]                 @ 0201B828 00108de5
    mov      fp, r3                   @ 0201B82C 03b0a0e1
    str      r1, [sp, #0xc]           @ 0201B830 0c108de5
    str      r0, [sp, #0x14]          @ 0201B834 14008de5
    str      r0, [sp, #0x10]          @ 0201B838 10008de5
    cmp      r2, #0                   @ 0201B83C 000052e3
    beq      loc_0201BFB0             @ 0201B840 da01000a
loc_0201B844:
    ldrsb    r1, [sl]                 @ 0201B844 d010dae1
    and      r0, r1, #0xff            @ 0201B848 ff0001e2
    eor      r0, r0, #0x20            @ 0201B84C 200020e2
    sub      r0, r0, #0xa1            @ 0201B850 a10040e2
    cmp      r0, #0x3c                @ 0201B854 3c0050e3
    bhs      loc_0201B880             @ 0201B858 0800002a
    add      r0, sp, #0xc             @ 0201B85C 0c008de2
    bl       sub_0201B718             @ 0201B860 acffffeb
    ldrsb    r1, [sl, #1]!            @ 0201B864 d110fae1
    cmp      r1, #0                   @ 0201B868 000051e3
    beq      loc_0201BFA4             @ 0201B86C cc01000a
loc_0201B870:
    add      r0, sp, #0xc             @ 0201B870 0c008de2
    add      sl, sl, #1               @ 0201B874 01a08ae2
    bl       sub_0201B718             @ 0201B878 a6ffffeb
    b        loc_0201BFA4             @ 0201B87C c80100ea
loc_0201B880:
    cmp      r1, #0x25                @ 0201B880 250051e3
    beq      loc_0201B88C             @ 0201B884 0000000a
    b        loc_0201B870             @ 0201B888 f8ffffea
loc_0201B88C:
    mov      r5, #0                   @ 0201B88C 0050a0e3
    mov      r6, r5                   @ 0201B890 0560a0e1
    mov      r2, sl                   @ 0201B894 0a20a0e1
    sub      r7, r5, #1               @ 0201B898 017045e2
    mov      r0, #0xa                 @ 0201B89C 0a00a0e3
    mov      r3, #0x57                @ 0201B8A0 5730a0e3
loc_0201B8A4:
    ldrsb    r4, [sl, #1]!            @ 0201B8A4 d140fae1
    cmp      r4, #0x20                @ 0201B8A8 200054e3
    bgt      loc_0201B8B8             @ 0201B8AC 010000ca
    beq      loc_0201B8F4             @ 0201B8B0 0f00000a
    b        sub_0201B90C             @ 0201B8B4 140000ea
loc_0201B8B8:
    cmp      r4, #0x30                @ 0201B8B8 300054e3
    bgt      sub_0201B90C             @ 0201B8BC 120000ca
    cmp      r4, #0x2b                @ 0201B8C0 2b0054e3
    blt      sub_0201B90C             @ 0201B8C4 100000ba
    beq      loc_0201B8E0             @ 0201B8C8 0400000a
    cmp      r4, #0x2d                @ 0201B8CC 2d0054e3
    beq      loc_0201B8FC             @ 0201B8D0 0900000a
    cmp      r4, #0x30                @ 0201B8D4 300054e3
    beq      loc_0201B904             @ 0201B8D8 0900000a
    b        sub_0201B90C             @ 0201B8DC 0a0000ea
loc_0201B8E0:
    ldrsb    r1, [sl, #-1]            @ 0201B8E0 d1105ae1
    cmp      r1, #0x20                @ 0201B8E4 200051e3
    bne      sub_0201B90C             @ 0201B8E8 0700001a
    orr      r5, r5, #2               @ 0201B8EC 025085e3
    b        loc_0201B8A4             @ 0201B8F0 ebffffea
loc_0201B8F4:
    orr      r5, r5, #1               @ 0201B8F4 015085e3
    b        loc_0201B8A4             @ 0201B8F8 e9ffffea
loc_0201B8FC:
    orr      r5, r5, #8               @ 0201B8FC 085085e3
    b        loc_0201B8A4             @ 0201B900 e7ffffea
loc_0201B904:
    orr      r5, r5, #0x10            @ 0201B904 105085e3
    b        loc_0201B8A4             @ 0201B908 e5ffffea

@ ======================================================================
@ sub_0201B90C  [arm]  addr=0x0201B90C size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B90C:
    .arm
    cmp      r4, #0x2a                @ 0201B90C 2a0054e3
    bne      loc_0201B930             @ 0201B910 0600001a
    add      fp, fp, #4               @ 0201B914 04b08be2
    ldr      r6, [fp, #-4]            @ 0201B918 04601be5
    add      sl, sl, #1               @ 0201B91C 01a08ae2
    cmp      r6, #0                   @ 0201B920 000056e3
    rsblt    r6, r6, #0               @ 0201B924 006066b2
    orrlt    r5, r5, #8               @ 0201B928 085085b3
    b        sub_0201B958             @ 0201B92C 090000ea
loc_0201B930:
    mov      r1, #0xa                 @ 0201B930 0a10a0e3
    b        loc_0201B944             @ 0201B934 020000ea

@ ======================================================================
@ sub_0201B938  [arm]  addr=0x0201B938 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0201B958, sub_0201B938
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B938:
    .arm
    ldrsb    r4, [sl], #1             @ 0201B938 d140dae0
    mla      r4, r6, r1, r4           @ 0201B93C 964124e0
    sub      r6, r4, #0x30            @ 0201B940 306044e2
loc_0201B944:
    ldrsb    r4, [sl]                 @ 0201B944 d040dae1
    cmp      r4, #0x30                @ 0201B948 300054e3
    blt      sub_0201B958             @ 0201B94C 010000ba
    cmp      r4, #0x39                @ 0201B950 390054e3
    ble      sub_0201B938             @ 0201B954 f7ffffda

@ ======================================================================
@ sub_0201B958  [arm]  addr=0x0201B958 size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B958:
    .arm
    ldrsb    r1, [sl]                 @ 0201B958 d010dae1
    cmp      r1, #0x2e                @ 0201B95C 2e0051e3
    bne      sub_0201B9B4             @ 0201B960 1300001a
    ldrsb    r1, [sl, #1]!            @ 0201B964 d110fae1
    mov      r7, #0                   @ 0201B968 0070a0e3
    cmp      r1, #0x2a                @ 0201B96C 2a0051e3
    bne      loc_0201B98C             @ 0201B970 0500001a
    add      fp, fp, #4               @ 0201B974 04b08be2
    ldr      r7, [fp, #-4]            @ 0201B978 04701be5
    add      sl, sl, #1               @ 0201B97C 01a08ae2
    cmp      r7, #0                   @ 0201B980 000057e3
    mvnlt    r7, #0                   @ 0201B984 0070e0b3
    b        sub_0201B9B4             @ 0201B988 090000ea
loc_0201B98C:
    mov      r1, #0xa                 @ 0201B98C 0a10a0e3
    b        loc_0201B9A0             @ 0201B990 020000ea

@ ======================================================================
@ sub_0201B994  [arm]  addr=0x0201B994 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0201B9B4, sub_0201B994
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B994:
    .arm
    ldrsb    r4, [sl], #1             @ 0201B994 d140dae0
    mla      r4, r7, r1, r4           @ 0201B998 974124e0
    sub      r7, r4, #0x30            @ 0201B99C 307044e2
loc_0201B9A0:
    ldrsb    r4, [sl]                 @ 0201B9A0 d040dae1
    cmp      r4, #0x30                @ 0201B9A4 300054e3
    blt      sub_0201B9B4             @ 0201B9A8 010000ba
    cmp      r4, #0x39                @ 0201B9AC 390054e3
    ble      sub_0201B994             @ 0201B9B0 f7ffffda

@ ======================================================================
@ sub_0201B9B4  [arm]  addr=0x0201B9B4 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201BA20
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201B9B4:
    .arm
    ldrsb    r1, [sl]                 @ 0201B9B4 d010dae1
    cmp      r1, #0x68                @ 0201B9B8 680051e3
    beq      loc_0201B9CC             @ 0201B9BC 0200000a
    cmp      r1, #0x6c                @ 0201B9C0 6c0051e3
    beq      loc_0201B9E4             @ 0201B9C4 0600000a
    b        loc_0201B9F8             @ 0201B9C8 0a0000ea
loc_0201B9CC:
    ldrsb    r1, [sl, #1]!            @ 0201B9CC d110fae1
    cmp      r1, #0x68                @ 0201B9D0 680051e3
    orrne    r5, r5, #0x40            @ 0201B9D4 40508513
    addeq    sl, sl, #1               @ 0201B9D8 01a08a02
    orreq    r5, r5, #0x100           @ 0201B9DC 015c8503
    b        loc_0201B9F8             @ 0201B9E0 040000ea
loc_0201B9E4:
    ldrsb    r1, [sl, #1]!            @ 0201B9E4 d110fae1
    cmp      r1, #0x6c                @ 0201B9E8 6c0051e3
    orrne    r5, r5, #0x20            @ 0201B9EC 20508513
    addeq    sl, sl, #1               @ 0201B9F0 01a08a02
    orreq    r5, r5, #0x80            @ 0201B9F4 80508503
loc_0201B9F8:
    ldrsb    r1, [sl]                 @ 0201B9F8 d010dae1
    cmp      r1, #0x69                @ 0201B9FC 690051e3
    bgt      loc_0201BA3C             @ 0201BA00 0d0000ca
    cmp      r1, #0x63                @ 0201BA04 630051e3
    blt      sub_0201BA20             @ 0201BA08 040000ba
    beq      loc_0201BAA4             @ 0201BA0C 2400000a
    cmp      r1, #0x64                @ 0201BA10 640051e3
    cmpne    r1, #0x69                @ 0201BA14 69005113
    beq      loc_0201BBF8             @ 0201BA18 7600000a
    b        sub_0201BBDC             @ 0201BA1C 6e0000ea

@ ======================================================================
@ sub_0201BA20  [arm]  addr=0x0201BA20 size=0x1BC  category=unknown
@   - Contains a loop
@   - Calls: sub_0201BBDC, sub_0201B718, sub_0201B744, sub_0201B798
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201BA20:
    .arm
    cmp      r1, #0x25                @ 0201BA20 250051e3
    bgt      loc_0201BA30             @ 0201BA24 010000ca
    beq      loc_0201BBCC             @ 0201BA28 6700000a
    b        sub_0201BBDC             @ 0201BA2C 6a0000ea
loc_0201BA30:
    cmp      r1, #0x58                @ 0201BA30 580051e3
    beq      loc_0201BA90             @ 0201BA34 1500000a
    b        sub_0201BBDC             @ 0201BA38 670000ea
loc_0201BA3C:
    cmp      r1, #0x70                @ 0201BA3C 700051e3
    bgt      loc_0201BA54             @ 0201BA40 030000ca
    bge      loc_0201BA98             @ 0201BA44 130000aa
    cmp      r1, #0x6f                @ 0201BA48 6f0051e3
    beq      loc_0201BA7C             @ 0201BA4C 0a00000a
    b        sub_0201BBDC             @ 0201BA50 610000ea
loc_0201BA54:
    cmp      r1, #0x78                @ 0201BA54 780051e3
    bgt      sub_0201BBDC             @ 0201BA58 5f0000ca
    cmp      r1, #0x73                @ 0201BA5C 730051e3
    blt      sub_0201BBDC             @ 0201BA60 5d0000ba
    beq      loc_0201BB18             @ 0201BA64 2b00000a
    cmp      r1, #0x75                @ 0201BA68 750051e3
    beq      loc_0201BA88             @ 0201BA6C 0500000a
    cmp      r1, #0x78                @ 0201BA70 780051e3
    beq      loc_0201BBF0             @ 0201BA74 5d00000a
    b        sub_0201BBDC             @ 0201BA78 570000ea
loc_0201BA7C:
    orr      r5, r5, #0x1000          @ 0201BA7C 015a85e3
    mov      r0, #8                   @ 0201BA80 0800a0e3
    b        loc_0201BBF8             @ 0201BA84 5b0000ea
loc_0201BA88:
    orr      r5, r5, #0x1000          @ 0201BA88 015a85e3
    b        loc_0201BBF8             @ 0201BA8C 590000ea
loc_0201BA90:
    mov      r3, #0x37                @ 0201BA90 3730a0e3
    b        loc_0201BBF0             @ 0201BA94 550000ea
loc_0201BA98:
    orr      r5, r5, #4               @ 0201BA98 045085e3
    mov      r7, #8                   @ 0201BA9C 0870a0e3
    b        loc_0201BBF0             @ 0201BAA0 520000ea
loc_0201BAA4:
    cmp      r7, #0                   @ 0201BAA4 000057e3
    add      r4, sp, #0xc             @ 0201BAA8 0c408de2
    bge      sub_0201BBDC             @ 0201BAAC 4a0000aa
    add      fp, fp, #4               @ 0201BAB0 04b08be2
    tst      r5, #8                   @ 0201BAB4 080015e3
    ldr      r7, [fp, #-4]            @ 0201BAB8 04701be5
    beq      loc_0201BAE4             @ 0201BABC 0800000a
    lsl      r1, r7, #0x18            @ 0201BAC0 071ca0e1
    mov      r0, r4                   @ 0201BAC4 0400a0e1
    asr      r1, r1, #0x18            @ 0201BAC8 411ca0e1
    bl       sub_0201B718             @ 0201BACC 11ffffeb
    mov      r0, r4                   @ 0201BAD0 0400a0e1
    sub      r2, r6, #1               @ 0201BAD4 012046e2
    mov      r1, #0x20                @ 0201BAD8 2010a0e3
    bl       sub_0201B744             @ 0201BADC 18ffffeb
    b        loc_0201BB14             @ 0201BAE0 0b0000ea
loc_0201BAE4:
    tst      r5, #0x10                @ 0201BAE4 100015e3
    movne    r0, #0x30                @ 0201BAE8 3000a013
    moveq    r0, #0x20                @ 0201BAEC 2000a003
    lsl      r1, r0, #0x18            @ 0201BAF0 001ca0e1
    mov      r0, r4                   @ 0201BAF4 0400a0e1
    asr      r1, r1, #0x18            @ 0201BAF8 411ca0e1
    sub      r2, r6, #1               @ 0201BAFC 012046e2
    bl       sub_0201B744             @ 0201BB00 0fffffeb
    lsl      r1, r7, #0x18            @ 0201BB04 071ca0e1
    mov      r0, r4                   @ 0201BB08 0400a0e1
    asr      r1, r1, #0x18            @ 0201BB0C 411ca0e1
    bl       sub_0201B718             @ 0201BB10 00ffffeb
loc_0201BB14:
    b        loc_0201BFA0             @ 0201BB14 210100ea
loc_0201BB18:
    add      fp, fp, #4               @ 0201BB18 04b08be2
    cmp      r7, #0                   @ 0201BB1C 000057e3
    ldr      r8, [fp, #-4]            @ 0201BB20 04801be5
    add      sb, sp, #0xc             @ 0201BB24 0c908de2
    mov      r4, #0                   @ 0201BB28 0040a0e3
    bge      loc_0201BB54             @ 0201BB2C 080000aa
    ldrsb    r0, [r8]                 @ 0201BB30 d000d8e1
    cmp      r0, #0                   @ 0201BB34 000050e3
    beq      loc_0201BB68             @ 0201BB38 0a00000a
loc_0201BB3C:
    add      r4, r4, #1               @ 0201BB3C 014084e2
    ldrsb    r0, [r8, r4]             @ 0201BB40 d40098e1
    cmp      r0, #0                   @ 0201BB44 000050e3
    bne      loc_0201BB3C             @ 0201BB48 fbffff1a
    b        loc_0201BB68             @ 0201BB4C 050000ea
loc_0201BB50:
    add      r4, r4, #1               @ 0201BB50 014084e2
loc_0201BB54:
    cmp      r4, r7                   @ 0201BB54 070054e1
    bge      loc_0201BB68             @ 0201BB58 020000aa
    ldrsb    r0, [r8, r4]             @ 0201BB5C d40098e1
    cmp      r0, #0                   @ 0201BB60 000050e3
    bne      loc_0201BB50             @ 0201BB64 f9ffff1a
loc_0201BB68:
    tst      r5, #8                   @ 0201BB68 080015e3
    sub      r6, r6, r4               @ 0201BB6C 046046e0
    beq      loc_0201BB98             @ 0201BB70 0800000a
    mov      r0, sb                   @ 0201BB74 0900a0e1
    mov      r1, r8                   @ 0201BB78 0810a0e1
    mov      r2, r4                   @ 0201BB7C 0420a0e1
    bl       sub_0201B798             @ 0201BB80 04ffffeb
    mov      r0, sb                   @ 0201BB84 0900a0e1
    mov      r2, r6                   @ 0201BB88 0620a0e1
    mov      r1, #0x20                @ 0201BB8C 2010a0e3
    bl       sub_0201B744             @ 0201BB90 ebfeffeb
    b        loc_0201BBC8             @ 0201BB94 0b0000ea
loc_0201BB98:
    tst      r5, #0x10                @ 0201BB98 100015e3
    movne    r0, #0x30                @ 0201BB9C 3000a013
    moveq    r0, #0x20                @ 0201BBA0 2000a003
    lsl      r1, r0, #0x18            @ 0201BBA4 001ca0e1
    mov      r0, sb                   @ 0201BBA8 0900a0e1
    mov      r2, r6                   @ 0201BBAC 0620a0e1
    asr      r1, r1, #0x18            @ 0201BBB0 411ca0e1
    bl       sub_0201B744             @ 0201BBB4 e2feffeb
    mov      r0, sb                   @ 0201BBB8 0900a0e1
    mov      r1, r8                   @ 0201BBBC 0810a0e1
    mov      r2, r4                   @ 0201BBC0 0420a0e1
    bl       sub_0201B798             @ 0201BBC4 f3feffeb
loc_0201BBC8:
    b        loc_0201BFA0             @ 0201BBC8 f40000ea
loc_0201BBCC:
    add      r0, r2, #1               @ 0201BBCC 010082e2
    cmp      r0, sl                   @ 0201BBD0 0a0050e1
    bne      sub_0201BBDC             @ 0201BBD4 0000001a
    b        loc_0201B870             @ 0201BBD8 24ffffea

@ ======================================================================
@ sub_0201BBDC  [arm]  addr=0x0201BBDC size=0x308  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0201B798, thunk_02023F00, sub_0201BEE4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201BBDC:
    .arm
    mov      r1, r2                   @ 0201BBDC 0210a0e1
    add      r0, sp, #0xc             @ 0201BBE0 0c008de2
    sub      r2, sl, r2               @ 0201BBE4 02204ae0
    bl       sub_0201B798             @ 0201BBE8 eafeffeb
    b        loc_0201BFA4             @ 0201BBEC ec0000ea
loc_0201BBF0:
    orr      r5, r5, #0x1000          @ 0201BBF0 015a85e3
    mov      r0, #0x10                @ 0201BBF4 1000a0e3
loc_0201BBF8:
    tst      r5, #8                   @ 0201BBF8 080015e3
    bicne    r5, r5, #0x10            @ 0201BBFC 1050c513
    cmp      r7, #0                   @ 0201BC00 000057e3
    bicge    r5, r5, #0x10            @ 0201BC04 1050c5a3
    movlt    r7, #1                   @ 0201BC08 0170a0b3
    mov      r4, #0                   @ 0201BC0C 0040a0e3
    tst      r5, #0x1000              @ 0201BC10 010a15e3
    beq      loc_0201BCB8             @ 0201BC14 2700000a
    tst      r5, #0x100               @ 0201BC18 010c15e3
    addne    fp, fp, #4               @ 0201BC1C 04b08b12
    ldrne    r2, [fp, #-4]            @ 0201BC20 04201b15
    movne    r1, #0                   @ 0201BC24 0010a013
    andne    r8, r2, #0xff            @ 0201BC28 ff800212
    bne      loc_0201BC6C             @ 0201BC2C 0e00001a
    tst      r5, #0x40                @ 0201BC30 400015e3
    beq      loc_0201BC50             @ 0201BC34 0500000a
    add      fp, fp, #4               @ 0201BC38 04b08be2
    ldr      r2, [fp, #-4]            @ 0201BC3C 04201be5
    mov      r1, #0                   @ 0201BC40 0010a0e3
    lsl      r2, r2, #0x10            @ 0201BC44 0228a0e1
    lsr      r8, r2, #0x10            @ 0201BC48 2288a0e1
    b        loc_0201BC6C             @ 0201BC4C 060000ea
loc_0201BC50:
    tst      r5, #0x80                @ 0201BC50 800015e3
    addne    fp, fp, #8               @ 0201BC54 08b08b12
    ldrne    r1, [fp, #-4]            @ 0201BC58 04101b15
    ldrne    r8, [fp, #-8]            @ 0201BC5C 08801b15
    addeq    fp, fp, #4               @ 0201BC60 04b08b02
    ldreq    r8, [fp, #-4]            @ 0201BC64 04801b05
    moveq    r1, #0                   @ 0201BC68 0010a003
loc_0201BC6C:
    bic      r5, r5, #3               @ 0201BC6C 0350c5e3
    tst      r5, #4                   @ 0201BC70 040015e3
    beq      loc_0201BD80             @ 0201BC74 4100000a
    cmp      r0, #0x10                @ 0201BC78 100050e3
    bne      loc_0201BCA4             @ 0201BC7C 0800001a
    cmp      r1, #0                   @ 0201BC80 000051e3
    cmpeq    r8, #0                   @ 0201BC84 00005803
    beq      loc_0201BD80             @ 0201BC88 3c00000a
    add      r4, r3, #0x21            @ 0201BC8C 214083e2
    mov      r2, #0x30                @ 0201BC90 3020a0e3
    strb     r4, [sp, #8]             @ 0201BC94 0840cde5
    strb     r2, [sp, #9]             @ 0201BC98 0920cde5
    mov      r4, #2                   @ 0201BC9C 0240a0e3
    b        loc_0201BD80             @ 0201BCA0 360000ea
loc_0201BCA4:
    cmp      r0, #8                   @ 0201BCA4 080050e3
    moveq    r2, #0x30                @ 0201BCA8 3020a003
    strbeq   r2, [sp, #8]             @ 0201BCAC 0820cd05
    moveq    r4, #1                   @ 0201BCB0 0140a003
    b        loc_0201BD80             @ 0201BCB4 310000ea
loc_0201BCB8:
    tst      r5, #0x100               @ 0201BCB8 010c15e3
    beq      loc_0201BCD8             @ 0201BCBC 0500000a
    add      fp, fp, #4               @ 0201BCC0 04b08be2
    ldr      r1, [fp, #-4]            @ 0201BCC4 04101be5
    lsl      r1, r1, #0x18            @ 0201BCC8 011ca0e1
    asr      r8, r1, #0x18            @ 0201BCCC 418ca0e1
loc_0201BCD0:
    asr      r1, r8, #0x1f            @ 0201BCD0 c81fa0e1
    b        loc_0201BD10             @ 0201BCD4 0d0000ea
loc_0201BCD8:
    tst      r5, #0x40                @ 0201BCD8 400015e3
    beq      loc_0201BCF4             @ 0201BCDC 0400000a
    add      fp, fp, #4               @ 0201BCE0 04b08be2
    ldr      r1, [fp, #-4]            @ 0201BCE4 04101be5
    lsl      r1, r1, #0x10            @ 0201BCE8 0118a0e1
    asr      r8, r1, #0x10            @ 0201BCEC 4188a0e1
    b        loc_0201BCD0             @ 0201BCF0 f6ffffea
loc_0201BCF4:
    tst      r5, #0x80                @ 0201BCF4 800015e3
    addne    fp, fp, #8               @ 0201BCF8 08b08b12
    ldrne    r8, [fp, #-8]            @ 0201BCFC 08801b15
    ldrne    r1, [fp, #-4]            @ 0201BD00 04101b15
    addeq    fp, fp, #4               @ 0201BD04 04b08b02
    ldreq    r8, [fp, #-4]            @ 0201BD08 04801b05
    asreq    r1, r8, #0x1f            @ 0201BD0C c81fa001
loc_0201BD10:
    mov      r2, #0                   @ 0201BD10 0020a0e3
    and      sb, r2, #0               @ 0201BD14 009002e2
    cmp      sb, #0                   @ 0201BD18 000059e3
    and      sb, r1, #0x80000000      @ 0201BD1C 029101e2
    cmpeq    sb, #0                   @ 0201BD20 00005903
    beq      loc_0201BD48             @ 0201BD24 0700000a
    mvn      r8, r8                   @ 0201BD28 0880e0e1
    mov      r4, #0x2d                @ 0201BD2C 2d40a0e3
    strb     r4, [sp, #8]             @ 0201BD30 0840cde5
    mvn      r1, r1                   @ 0201BD34 0110e0e1
    adds     r8, r8, #1               @ 0201BD38 018098e2
    adc      r1, r1, r2               @ 0201BD3C 0210a1e0
    mov      r4, #1                   @ 0201BD40 0140a0e3
    b        loc_0201BD80             @ 0201BD44 0d0000ea
loc_0201BD48:
    cmp      r1, r2                   @ 0201BD48 020051e1
    cmpeq    r8, r2                   @ 0201BD4C 02005801
    bne      loc_0201BD5C             @ 0201BD50 0100001a
    cmp      r7, #0                   @ 0201BD54 000057e3
    beq      loc_0201BD80             @ 0201BD58 0800000a
loc_0201BD5C:
    tst      r5, #2                   @ 0201BD5C 020015e3
    movne    r2, #0x2b                @ 0201BD60 2b20a013
    strbne   r2, [sp, #8]             @ 0201BD64 0820cd15
    movne    r4, #1                   @ 0201BD68 0140a013
    bne      loc_0201BD80             @ 0201BD6C 0300001a
    tst      r5, #1                   @ 0201BD70 010015e3
    movne    r2, #0x20                @ 0201BD74 2020a013
    strbne   r2, [sp, #8]             @ 0201BD78 0820cd15
    movne    r4, #1                   @ 0201BD7C 0140a013
loc_0201BD80:
    cmp      r0, #8                   @ 0201BD80 080050e3
    mov      sb, #0                   @ 0201BD84 0090a0e3
    beq      loc_0201BDA0             @ 0201BD88 0400000a
    cmp      r0, #0xa                 @ 0201BD8C 0a0050e3
    beq      loc_0201BDE0             @ 0201BD90 1200000a
    cmp      r0, #0x10                @ 0201BD94 100050e3
    beq      loc_0201BE78             @ 0201BD98 3600000a
    b        loc_0201BEBC             @ 0201BD9C 460000ea
loc_0201BDA0:
    cmp      r1, sb                   @ 0201BDA0 090051e1
    cmpeq    r8, sb                   @ 0201BDA4 09005801
    beq      loc_0201BEBC             @ 0201BDA8 4300000a
    add      r0, sp, #0x18            @ 0201BDAC 18008de2
loc_0201BDB0:
    and      r2, r8, #7               @ 0201BDB0 072008e2
    lsr      r8, r8, #3               @ 0201BDB4 a881a0e1
    add      r2, r2, #0x30            @ 0201BDB8 302082e2
    strb     r2, [r0, sb]             @ 0201BDBC 0920c0e7
    lsr      r2, r1, #3               @ 0201BDC0 a121a0e1
    cmp      r2, #0                   @ 0201BDC4 000052e3
    orr      r8, r8, r1, lsl #29      @ 0201BDC8 818e88e1
    mov      r1, r2                   @ 0201BDCC 0210a0e1
    cmpeq    r8, #0                   @ 0201BDD0 00005803
    add      sb, sb, #1               @ 0201BDD4 019089e2
    bne      loc_0201BDB0             @ 0201BDD8 f4ffff1a
    b        loc_0201BEBC             @ 0201BDDC 360000ea
loc_0201BDE0:
    mov      r0, sb                   @ 0201BDE0 0900a0e1
    cmp      r0, sb                   @ 0201BDE4 090050e1
    cmpeq    r1, sb                   @ 0201BDE8 09005101
    bne      loc_0201BE2C             @ 0201BDEC 0e00001a
    cmp      r8, #0                   @ 0201BDF0 000058e3
    mov      r3, #0xa                 @ 0201BDF4 0a30a0e3
    beq      loc_0201BEBC             @ 0201BDF8 2f00000a
    ldr      r2, [pc, #0x1ec]         @ 0201BDFC ec219fe5
    add      ip, sp, #0x18            @ 0201BE00 18c08de2
loc_0201BE04:
    umull    r1, r0, r8, r2           @ 0201BE04 981280e0
    lsrs     r0, r0, #3               @ 0201BE08 a001b0e1
    mul      r1, r0, r3               @ 0201BE0C 900301e0
    sub      r1, r8, r1               @ 0201BE10 011048e0
    mov      r8, r0                   @ 0201BE14 0080a0e1
    add      r0, r1, #0x30            @ 0201BE18 300081e2
    strb     r0, [ip, sb]             @ 0201BE1C 0900cce7
    add      sb, sb, #1               @ 0201BE20 019089e2
    bne      loc_0201BE04             @ 0201BE24 f6ffff1a
    b        loc_0201BEBC             @ 0201BE28 230000ea
loc_0201BE2C:
    cmp      r1, sb                   @ 0201BE2C 090051e1
    cmpeq    r8, sb                   @ 0201BE30 09005801
    beq      loc_0201BEBC             @ 0201BE34 2000000a
loc_0201BE38:
    mov      r0, r8                   @ 0201BE38 0800a0e1
    mov      r2, #0xa                 @ 0201BE3C 0a20a0e3
    mov      r3, #0                   @ 0201BE40 0030a0e3
    bl       thunk_02023F00           @ 0201BE44 2d2000eb
    mov      r2, #0xa                 @ 0201BE48 0a20a0e3
    umull    r3, r2, r0, r2           @ 0201BE4C 903282e0
    subs     r2, r8, r3               @ 0201BE50 032058e0
    add      r3, r2, #0x30            @ 0201BE54 303082e2
    add      r2, sp, #0x18            @ 0201BE58 18208de2
    strb     r3, [r2, sb]             @ 0201BE5C 0930c2e7
    cmp      r1, #0                   @ 0201BE60 000051e3
    cmpeq    r0, #0                   @ 0201BE64 00005003
    mov      r8, r0                   @ 0201BE68 0080a0e1
    add      sb, sb, #1               @ 0201BE6C 019089e2
    bne      loc_0201BE38             @ 0201BE70 f0ffff1a
    b        loc_0201BEBC             @ 0201BE74 100000ea
loc_0201BE78:
    cmp      r1, sb                   @ 0201BE78 090051e1
    cmpeq    r8, sb                   @ 0201BE7C 09005801
    beq      loc_0201BEBC             @ 0201BE80 0d00000a
    add      r0, sp, #0x18            @ 0201BE84 18008de2
loc_0201BE88:
    and      ip, r8, #0xf             @ 0201BE88 0fc008e2
    lsr      r8, r8, #4               @ 0201BE8C 2882a0e1
    lsr      r2, r1, #4               @ 0201BE90 2122a0e1
    orr      r8, r8, r1, lsl #28      @ 0201BE94 018e88e1
    cmp      ip, #0xa                 @ 0201BE98 0a005ce3
    mov      r1, r2                   @ 0201BE9C 0210a0e1
    addlt    r2, ip, #0x30            @ 0201BEA0 30208cb2
    addge    r2, ip, r3               @ 0201BEA4 03208ca0
    strb     r2, [r0, sb]             @ 0201BEA8 0920c0e7
    cmp      r1, #0                   @ 0201BEAC 000051e3
    cmpeq    r8, #0                   @ 0201BEB0 00005803
    add      sb, sb, #1               @ 0201BEB4 019089e2
    bne      loc_0201BE88             @ 0201BEB8 f2ffff1a
loc_0201BEBC:
    cmp      r4, #0                   @ 0201BEBC 000054e3
    add      r0, sp, #0x18            @ 0201BEC0 18008de2
    add      r8, sp, #0xc             @ 0201BEC4 0c808de2
    ble      sub_0201BEE4             @ 0201BEC8 050000da
    ldrsb    r1, [sp, #8]             @ 0201BECC d810dde1
    cmp      r1, #0x30                @ 0201BED0 300051e3
    moveq    r1, #0x30                @ 0201BED4 3010a003
    strbeq   r1, [r0, sb]             @ 0201BED8 0910c007
    addeq    sb, sb, #1               @ 0201BEDC 01908902
    moveq    r4, #0                   @ 0201BEE0 0040a003

@ ======================================================================
@ sub_0201BEE4  [arm]  addr=0x0201BEE4 size=0x68  category=unknown
@   - Contains a loop
@   - Calls: sub_0201B744, sub_0201BF4C, sub_0201B718
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201BEE4:
    .arm
    tst      r5, #0x10                @ 0201BEE4 100015e3
    subne    r0, r6, sb               @ 0201BEE8 09004610
    sub      r7, r7, sb               @ 0201BEEC 097047e0
    subne    r0, r0, r4               @ 0201BEF0 04004010
    cmpne    r7, r0                   @ 0201BEF4 00005711
    movlt    r7, r0                   @ 0201BEF8 0070a0b1
    cmp      r7, #0                   @ 0201BEFC 000057e3
    subgt    r6, r6, r7               @ 0201BF00 076046c0
    add      r0, r4, sb               @ 0201BF04 090084e0
    sub      r6, r6, r0               @ 0201BF08 006046e0
    ands     r0, r5, #8               @ 0201BF0C 080015e2
    str      r0, [sp, #4]             @ 0201BF10 04008de5
    bne      loc_0201BF28             @ 0201BF14 0300001a
    add      r0, sp, #0xc             @ 0201BF18 0c008de2
    mov      r2, r6                   @ 0201BF1C 0620a0e1
    mov      r1, #0x20                @ 0201BF20 2010a0e3
    bl       sub_0201B744             @ 0201BF24 06feffeb
loc_0201BF28:
    cmp      r4, #0                   @ 0201BF28 000054e3
    ble      sub_0201BF4C             @ 0201BF2C 060000da
    add      r5, sp, #8               @ 0201BF30 08508de2
loc_0201BF34:
    sub      r4, r4, #1               @ 0201BF34 014044e2
    ldrsb    r1, [r5, r4]             @ 0201BF38 d41095e1
    mov      r0, r8                   @ 0201BF3C 0800a0e1
    bl       sub_0201B718             @ 0201BF40 f4fdffeb
    cmp      r4, #0                   @ 0201BF44 000054e3
    bgt      loc_0201BF34             @ 0201BF48 f9ffffca

@ ======================================================================
@ sub_0201BF4C  [arm]  addr=0x0201BF4C size=0x38  category=unknown
@   - Contains a loop
@   - Calls: sub_0201B744, sub_0201BF84, sub_0201B718
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201BF4C:
    .arm
    add      r5, sp, #0xc             @ 0201BF4C 0c508de2
    mov      r2, r7                   @ 0201BF50 0720a0e1
    mov      r0, r5                   @ 0201BF54 0500a0e1
    mov      r1, #0x30                @ 0201BF58 3010a0e3
    bl       sub_0201B744             @ 0201BF5C f8fdffeb
    cmp      sb, #0                   @ 0201BF60 000059e3
    ble      sub_0201BF84             @ 0201BF64 060000da
    add      r4, sp, #0x18            @ 0201BF68 18408de2
loc_0201BF6C:
    sub      sb, sb, #1               @ 0201BF6C 019049e2
    ldrsb    r1, [r4, sb]             @ 0201BF70 d91094e1
    mov      r0, r5                   @ 0201BF74 0500a0e1
    bl       sub_0201B718             @ 0201BF78 e6fdffeb
    cmp      sb, #0                   @ 0201BF7C 000059e3
    bgt      loc_0201BF6C             @ 0201BF80 f9ffffca

@ ======================================================================
@ sub_0201BF84  [arm]  addr=0x0201BF84 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201B744
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201BF84:
    .arm
    ldr      r0, [sp, #4]             @ 0201BF84 04009de5
    cmp      r0, #0                   @ 0201BF88 000050e3
    beq      loc_0201BFA0             @ 0201BF8C 0300000a
    add      r0, sp, #0xc             @ 0201BF90 0c008de2
    mov      r2, r6                   @ 0201BF94 0620a0e1
    mov      r1, #0x20                @ 0201BF98 2010a0e3
    bl       sub_0201B744             @ 0201BF9C e8fdffeb
loc_0201BFA0:
    add      sl, sl, #1               @ 0201BFA0 01a08ae2
loc_0201BFA4:
    ldrsb    r0, [sl]                 @ 0201BFA4 d000dae1
    cmp      r0, #0                   @ 0201BFA8 000050e3
    bne      loc_0201B844             @ 0201BFAC 24feff1a
loc_0201BFB0:
    ldr      r0, [sp, #0xc]           @ 0201BFB0 0c009de5
    mov      r2, #0                   @ 0201BFB4 0020a0e3
    cmp      r0, #0                   @ 0201BFB8 000050e3
    ldrne    r0, [sp, #0x10]          @ 0201BFBC 10009d15
    strbne   r2, [r0]                 @ 0201BFC0 0020c015
    bne      loc_0201BFDC             @ 0201BFC4 0400001a
    ldr      r0, [sp]                 @ 0201BFC8 00009de5
    cmp      r0, #0                   @ 0201BFCC 000050e3
    ldrne    r1, [sp, #0x14]          @ 0201BFD0 14109d15
    addne    r0, r1, r0               @ 0201BFD4 00008110
    strbne   r2, [r0, #-1]            @ 0201BFD8 01204015
loc_0201BFDC:
    ldr      r1, [sp, #0x10]          @ 0201BFDC 10109de5
    ldr      r0, [sp, #0x14]          @ 0201BFE0 14009de5
    sub      r0, r1, r0               @ 0201BFE4 000041e0
    add      sp, sp, #0x30            @ 0201BFE8 30d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201BFEC f88fbde8
    .word    0xCCCCCCCD          @ 0201BFF0

@ ======================================================================
@ sub_0201BFF4  [arm]  addr=0x0201BFF4 size=0x6C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201BFF4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201BFF4 f04f2de9
    sub      sp, sp, #0x14            @ 0201BFF8 14d04de2
    ldr      r4, [sp, #0x38]          @ 0201BFFC 38409de5
    mov      r6, r0                   @ 0201C000 0060a0e1
    movs     r5, r2                   @ 0201C004 0250b0e1
    str      r3, [sp]                 @ 0201C008 00308de5
    mov      r0, #0                   @ 0201C00C 0000a0e3
    mov      fp, r1                   @ 0201C010 01b0a0e1
    addeq    sp, sp, #0x14            @ 0201C014 14d08d02
    moveq    r0, #2                   @ 0201C018 0200a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201C01C f08fbd08
    mov      sb, r0                   @ 0201C020 0090a0e1
    mov      r7, r0                   @ 0201C024 0070a0e1
    movs     r1, r3                   @ 0201C028 0310b0e1
    beq      loc_0201C03C             @ 0201C02C 0200000a
    ldr      sl, [r1]                 @ 0201C030 00a091e5
    cmp      sl, #0                   @ 0201C034 00005ae3
    bge      loc_0201C040             @ 0201C038 000000aa
loc_0201C03C:
    mvn      sl, #0x80000000          @ 0201C03C 02a1e0e3
loc_0201C040:
    cmp      r6, #0                   @ 0201C040 000056e3
    cmpne    fp, #0                   @ 0201C044 00005b13
    beq      loc_0201C058             @ 0201C048 0200000a
    ldr      r8, [fp]                 @ 0201C04C 00809be5
    cmp      r8, #0                   @ 0201C050 000058e3
    bge      loc_0201C1F8             @ 0201C054 670000aa
loc_0201C058:
    mvn      r8, #0x80000000          @ 0201C058 0281e0e3
    b        loc_0201C1F8             @ 0201C05C 650000ea

@ ======================================================================
@ sub_0201C060  [arm]  addr=0x0201C060 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C14C, sub_0201C0B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C060:
    .arm
    ldrsb    r2, [r5, sb]             @ 0201C060 d92095e1
    mov      ip, #0                   @ 0201C064 00c0a0e3
    str      ip, [sp, #8]             @ 0201C068 08c08de5
    add      r3, r5, sb               @ 0201C06C 093085e0
    ands     r1, r2, #0xff            @ 0201C070 ff1012e2
    beq      loc_0201C208             @ 0201C074 6300000a
    cmp      r1, #0x7e                @ 0201C078 7e0051e3
    movls    ip, #1                   @ 0201C07C 01c0a093
    strhls   r1, [sp, #0xc]           @ 0201C080 bc10cd91
    strls    ip, [sp, #4]             @ 0201C084 04c08d95
    strls    ip, [sp, #8]             @ 0201C088 08c08d95
    bls      sub_0201C14C             @ 0201C08C 2e00009a
    cmp      r1, #0xa1                @ 0201C090 a10051e3
    blo      sub_0201C0B8             @ 0201C094 0700003a
    cmp      r1, #0xdf                @ 0201C098 df0051e3
    bhi      sub_0201C0B8             @ 0201C09C 0500008a
    add      r1, r1, #0x3ec0          @ 0201C0A0 fb1d81e2
    mov      ip, #1                   @ 0201C0A4 01c0a0e3
    add      r1, r1, #0xc000          @ 0201C0A8 031981e2
    strh     r1, [sp, #0xc]           @ 0201C0AC bc10cde1
    str      ip, [sp, #4]             @ 0201C0B0 04c08de5
    b        loc_0201C148             @ 0201C0B4 230000ea

@ ======================================================================
@ sub_0201C0B8  [arm]  addr=0x0201C0B8 size=0x94  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C0B8:
    .arm
    and      r2, r2, #0xff            @ 0201C0B8 ff2002e2
    eor      r2, r2, #0x20            @ 0201C0BC 202022e2
    sub      r2, r2, #0xa1            @ 0201C0C0 a12042e2
    cmp      r2, #0x3c                @ 0201C0C4 3c0052e3
    mov      r2, #0                   @ 0201C0C8 0020a0e3
    bhs      loc_0201C0EC             @ 0201C0CC 0600002a
    ldrsb    lr, [r3, #1]             @ 0201C0D0 d1e0d3e1
    cmp      lr, #0x7f                @ 0201C0D4 7f005ee3
    beq      loc_0201C0EC             @ 0201C0D8 0300000a
    sub      lr, lr, #0x40            @ 0201C0DC 40e04ee2
    and      lr, lr, #0xff            @ 0201C0E0 ffe00ee2
    cmp      lr, #0xbc                @ 0201C0E4 bc005ee3
    movls    r2, #1                   @ 0201C0E8 0120a093
loc_0201C0EC:
    cmp      r2, #0                   @ 0201C0EC 000052e3
    beq      sub_0201C14C             @ 0201C0F0 1500000a
    add      r2, sb, #2               @ 0201C0F4 022089e2
    cmp      r2, sl                   @ 0201C0F8 0a0052e1
    mov      r2, #2                   @ 0201C0FC 0220a0e3
    str      r2, [sp, #4]             @ 0201C100 04208de5
    bgt      sub_0201C14C             @ 0201C104 100000ca
    cmp      r1, #0xe0                @ 0201C108 e00051e3
    ldrb     r2, [r3, #1]             @ 0201C10C 0120d3e5
    movhs    r3, #0x40                @ 0201C110 4030a023
    movlo    r3, #0                   @ 0201C114 0030a033
    add      r3, r3, #0x81            @ 0201C118 813083e2
    sub      r3, r1, r3               @ 0201C11C 033041e0
    mov      r1, #0xc0                @ 0201C120 c010a0e3
    mla      r2, r3, r1, r2           @ 0201C124 932122e0
    ldr      r1, [pc, #0xf4]          @ 0201C128 f4109fe5 | ptr 0x02146398
    mov      ip, #1                   @ 0201C12C 01c0a0e3
    ldr      r1, [r1]                 @ 0201C130 001091e5
    add      r1, r1, r2, lsl #1       @ 0201C134 821081e0
    ldrh     r1, [r1, #-0x80]         @ 0201C138 b01851e1
    cmp      r1, #0                   @ 0201C13C 000051e3
    strh     r1, [sp, #0xc]           @ 0201C140 bc10cde1
    moveq    ip, #0                   @ 0201C144 00c0a003
loc_0201C148:
    str      ip, [sp, #8]             @ 0201C148 08c08de5

@ ======================================================================
@ sub_0201C14C  [arm]  addr=0x0201C14C size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C1EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C14C:
    .arm
    cmp      ip, #0                   @ 0201C14C 00005ce3
    bne      loc_0201C18C             @ 0201C150 0d00001a
    cmp      r4, #0                   @ 0201C154 000054e3
    moveq    r0, #3                   @ 0201C158 0300a003
    beq      loc_0201C184             @ 0201C15C 0800000a
    sub      r2, sl, sb               @ 0201C160 09204ae0
    mov      ip, #4                   @ 0201C164 04c0a0e3
    str      r2, [sp, #4]             @ 0201C168 04208de5
    add      r0, sp, #0xc             @ 0201C16C 0c008de2
    add      r1, sp, #8               @ 0201C170 08108de2
    add      r3, sp, #4               @ 0201C174 04308de2
    add      r2, r5, sb               @ 0201C178 092085e0
    str      ip, [sp, #8]             @ 0201C17C 08c08de5
    blx      r4                       @ 0201C180 34ff2fe1
loc_0201C184:
    cmp      r0, #0                   @ 0201C184 000050e3
    bne      loc_0201C208             @ 0201C188 1e00001a
loc_0201C18C:
    ldr      r1, [sp, #4]             @ 0201C18C 04109de5
    add      r1, sb, r1               @ 0201C190 011089e0
    cmp      r1, sl                   @ 0201C194 0a0051e1
    ldrle    r1, [sp, #8]             @ 0201C198 08109dd5
    addle    r2, r7, r1               @ 0201C19C 012087d0
    cmple    r2, r8                   @ 0201C1A0 080052d1
    bgt      loc_0201C208             @ 0201C1A4 170000ca
    cmp      r6, #0                   @ 0201C1A8 000056e3
    beq      sub_0201C1EC             @ 0201C1AC 0e00000a
    cmp      r1, #0                   @ 0201C1B0 000051e3
    mov      lr, #0                   @ 0201C1B4 00e0a0e3
    ble      sub_0201C1EC             @ 0201C1B8 0b0000da
    add      r2, sp, #0xc             @ 0201C1BC 0c208de2

@ ======================================================================
@ sub_0201C1C0  [arm]  addr=0x0201C1C0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C1C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C1C0:
    .arm
    lsl      r1, lr, #1               @ 0201C1C0 8e10a0e1
    ldrh     r1, [r2, r1]             @ 0201C1C4 b11092e1
    add      r3, r7, lr               @ 0201C1C8 0e3087e0
    add      ip, r6, r3, lsl #1       @ 0201C1CC 83c086e0
    strb     r1, [r6, r3, lsl #1]     @ 0201C1D0 8310c6e7
    asr      r1, r1, #8               @ 0201C1D4 4114a0e1
    strb     r1, [ip, #1]             @ 0201C1D8 0110cce5
    ldr      r1, [sp, #8]             @ 0201C1DC 08109de5
    add      lr, lr, #1               @ 0201C1E0 01e08ee2
    cmp      lr, r1                   @ 0201C1E4 01005ee1
    blt      sub_0201C1C0             @ 0201C1E8 f4ffffba

@ ======================================================================
@ sub_0201C1EC  [arm]  addr=0x0201C1EC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C060
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C1EC:
    .arm
    ldr      r2, [sp, #4]             @ 0201C1EC 04209de5
    add      r7, r7, r1               @ 0201C1F0 017087e0
    add      sb, sb, r2               @ 0201C1F4 029089e0
loc_0201C1F8:
    cmp      r7, r8                   @ 0201C1F8 080057e1
    bge      loc_0201C208             @ 0201C1FC 010000aa
    cmp      sb, sl                   @ 0201C200 0a0059e1
    blt      sub_0201C060             @ 0201C204 95ffffba
loc_0201C208:
    ldr      r1, [sp]                 @ 0201C208 00109de5
    cmp      r1, #0                   @ 0201C20C 000051e3
    strne    sb, [r1]                 @ 0201C210 00908115
    cmp      fp, #0                   @ 0201C214 00005be3
    strne    r7, [fp]                 @ 0201C218 00708b15
    add      sp, sp, #0x14            @ 0201C21C 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201C220 f08fbde8
    .word    0x02146398          @ 0201C224

@ ======================================================================
@ sub_0201C228  [arm]  addr=0x0201C228 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C228:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0201C228 f8402de9
    mov      r3, #0                   @ 0201C22C 0030a0e3
    cmp      r2, #0x10                @ 0201C230 100052e3
    movhi    r2, #0x10                @ 0201C234 1020a083
    strb     r3, [r0]                 @ 0201C238 0030c0e5
    strb     r3, [r0, #1]             @ 0201C23C 0130c0e5
    add      lr, r0, #4               @ 0201C240 04e080e2

@ ======================================================================
@ sub_0201C244  [arm]  addr=0x0201C244 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C244
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C244:
    .arm
    strb     r3, [lr, r3]             @ 0201C244 0330cee7
    add      r3, r3, #1               @ 0201C248 013083e2
    cmp      r3, #0x100               @ 0201C24C 010c53e3
    blt      sub_0201C244             @ 0201C250 fbffffba
    mov      r5, #0                   @ 0201C254 0050a0e3
    and      r3, r2, #0xff            @ 0201C258 ff3002e2
    mov      r4, r5                   @ 0201C25C 0540a0e1
    mov      r7, r5                   @ 0201C260 0570a0e1
    mov      r2, r5                   @ 0201C264 0520a0e1

@ ======================================================================
@ sub_0201C268  [arm]  addr=0x0201C268 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C268
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C268:
    .arm
    ldrb     r6, [lr, r7]             @ 0201C268 0760dee7
    ldrb     ip, [r1, r4]             @ 0201C26C 04c0d1e7
    add      r0, r4, #1               @ 0201C270 010084e2
    and      r4, r0, #0xff            @ 0201C274 ff4000e2
    add      r0, r6, ip               @ 0201C278 0c0086e0
    add      r0, r5, r0               @ 0201C27C 000085e0
    and      r5, r0, #0xff            @ 0201C280 ff5000e2
    ldrb     r0, [lr, r5]             @ 0201C284 0500dee7
    cmp      r4, r3                   @ 0201C288 030054e1
    moveq    r4, r2                   @ 0201C28C 0240a001
    strb     r0, [lr, r7]             @ 0201C290 0700cee7
    add      r7, r7, #1               @ 0201C294 017087e2
    strb     r6, [lr, r5]             @ 0201C298 0560cee7
    cmp      r7, #0x100               @ 0201C29C 010c57e3
    blt      sub_0201C268             @ 0201C2A0 f0ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 0201C2A4 f880bde8

@ ======================================================================
@ memcpy_0201C2A8  [arm]  addr=0x0201C2A8 size=0x78  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_0201C2A8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 0201C2A8 f0432de9
    ldrb     r7, [r0]                 @ 0201C2AC 0070d0e5
    ldrb     r6, [r0, #1]             @ 0201C2B0 0160d0e5
    add      r0, r0, #4               @ 0201C2B4 040080e2
    mov      lr, #0x1000000           @ 0201C2B8 01e4a0e3
    add      r7, lr, r7, lsl #24      @ 0201C2BC 077c8ee0
    lsl      r6, r6, #0x18            @ 0201C2C0 066ca0e1
    ldrb     sb, [r0, r7, lsr #24]    @ 0201C2C4 279cd0e7
    subs     r2, r2, #1               @ 0201C2C8 012052e2
    bmi      loc_0201C308             @ 0201C2CC 0d00004a
loc_0201C2D0:
    add      r6, r6, sb, lsl #24      @ 0201C2D0 096c86e0
    subs     r2, r2, #1               @ 0201C2D4 012052e2
    ldrb     r8, [r0, r6, lsr #24]    @ 0201C2D8 268cd0e7
    ldrb     r5, [r1], #1             @ 0201C2DC 0150d1e4
    strb     r8, [r0, r7, lsr #24]    @ 0201C2E0 278cc0e7
    strb     sb, [r0, r6, lsr #24]    @ 0201C2E4 269cc0e7
    add      r4, sb, r8               @ 0201C2E8 084089e0
    and      r4, r4, #0xff            @ 0201C2EC ff4004e2
    add      r7, r7, lr               @ 0201C2F0 0e7087e0
    ldrb     r4, [r0, r4]             @ 0201C2F4 0440d0e7
    ldrb     sb, [r0, r7, lsr #24]    @ 0201C2F8 279cd0e7
    eor      r5, r5, r4               @ 0201C2FC 045025e0
    strb     r5, [r3], #1             @ 0201C300 0150c3e4
    bge      loc_0201C2D0             @ 0201C304 f1ffffaa
loc_0201C308:
    sub      r7, r7, lr               @ 0201C308 0e7047e0
    lsr      r7, r7, #0x18            @ 0201C30C 277ca0e1
    lsr      r6, r6, #0x18            @ 0201C310 266ca0e1
    strb     r7, [r0, #-4]            @ 0201C314 047040e5
    strb     r6, [r0, #-3]            @ 0201C318 036040e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0201C31C f083bde8

@ ======================================================================
@ sub_0201C320  [arm]  addr=0x0201C320 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C320:
    .arm
    ldr      r0, [pc, #8]             @ 0201C320 08009fe5 | ptr 0x0214BDA0
    ldr      ip, [pc, #8]             @ 0201C324 08c09fe5 | func pointer
    ldr      r0, [r0]                 @ 0201C328 000090e5
    bx       ip                       @ 0201C32C 1cff2fe1
    .word    0x0214BDA0          @ 0201C330
    .word    0x02023C2C          @ 0201C334 | func pointer -> strlen_02023C2C

@ ======================================================================
@ thunk_0201C338  [arm]  addr=0x0201C338 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_0201C338:
    .arm
    cmp      r0, #0                   @ 0201C338 000050e3
    rsblt    r0, r0, #0               @ 0201C33C 000060b2
    bx       lr                       @ 0201C340 1eff2fe1

@ ======================================================================
@ sub_0201C344  [arm]  addr=0x0201C344 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C3B4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201C344:
    .arm
    push     {r3, r4, r5, lr}         @ 0201C344 38402de9
    cmp      r2, #0                   @ 0201C348 000052e3
    mov      lr, #0                   @ 0201C34C 00e0a0e3
    ble      sub_0201C3B4             @ 0201C350 170000da
    ldr      ip, [pc, #0x60]          @ 0201C354 60c09fe5 | ptr 0x0211BD08

@ ======================================================================
@ sub_0201C358  [arm]  addr=0x0201C358 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C36C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C358:
    .arm
    ldrb     r3, [r0], #1             @ 0201C358 0130d0e4
    cmp      r3, #0                   @ 0201C35C 000053e3
    blt      sub_0201C36C             @ 0201C360 010000ba
    cmp      r3, #0x80                @ 0201C364 800053e3
    ldrblt   r3, [ip, r3]             @ 0201C368 0330dcb7

@ ======================================================================
@ sub_0201C36C  [arm]  addr=0x0201C36C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C384
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C36C:
    .arm
    ldrb     r5, [r1], #1             @ 0201C36C 0150d1e4
    and      r4, r3, #0xff            @ 0201C370 ff4003e2
    cmp      r5, #0                   @ 0201C374 000055e3
    blt      sub_0201C384             @ 0201C378 010000ba
    cmp      r5, #0x80                @ 0201C37C 800055e3
    ldrblt   r5, [ip, r5]             @ 0201C380 0550dcb7

@ ======================================================================
@ sub_0201C384  [arm]  addr=0x0201C384 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C358
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C384:
    .arm
    and      r3, r5, #0xff            @ 0201C384 ff3005e2
    cmp      r4, r3                   @ 0201C388 030054e1
    mvnlo    r0, #0                   @ 0201C38C 0000e033
    poplo    {r3, r4, r5, pc}         @ 0201C390 3880bd38
    movhi    r0, #1                   @ 0201C394 0100a083
    pophi    {r3, r4, r5, pc}         @ 0201C398 3880bd88
    cmp      r4, #0                   @ 0201C39C 000054e3
    moveq    r0, #0                   @ 0201C3A0 0000a003
    popeq    {r3, r4, r5, pc}         @ 0201C3A4 3880bd08
    add      lr, lr, #1               @ 0201C3A8 01e08ee2
    cmp      lr, r2                   @ 0201C3AC 02005ee1
    blt      sub_0201C358             @ 0201C3B0 e8ffffba

@ ======================================================================
@ sub_0201C3B4  [arm]  addr=0x0201C3B4 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C3B4:
    .arm
    mov      r0, #0                   @ 0201C3B4 0000a0e3
    pop      {r3, r4, r5, pc}         @ 0201C3B8 3880bde8
    .word    0x0211BD08          @ 0201C3BC

@ ======================================================================
@ sub_0201C3C0  [arm]  addr=0x0201C3C0 size=0x94  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C3C0:
    .arm
    lsr      r3, r0, #1               @ 0201C3C0 a030a0e1
    ldr      r2, [pc, #0x7c]          @ 0201C3C4 7c209fe5
    orr      r3, r3, r1, lsl #31      @ 0201C3C8 813f83e1
    and      r3, r3, r2               @ 0201C3CC 023003e0
    subs     ip, r0, r3               @ 0201C3D0 03c050e0
    and      r2, r2, r1, lsr #1       @ 0201C3D4 a12002e0
    ldr      r0, [pc, #0x6c]          @ 0201C3D8 6c009fe5
    sbc      r3, r1, r2               @ 0201C3DC 0230c1e0
    lsr      r1, ip, #2               @ 0201C3E0 2c11a0e1
    orr      r1, r1, r3, lsl #30      @ 0201C3E4 031f81e1
    and      r2, ip, r0               @ 0201C3E8 00200ce0
    and      r1, r1, r0               @ 0201C3EC 001001e0
    adds     r2, r2, r1               @ 0201C3F0 012092e0
    and      r1, r3, r0               @ 0201C3F4 001003e0
    and      r0, r0, r3, lsr #2       @ 0201C3F8 230100e0
    adc      r1, r1, r0               @ 0201C3FC 0010a1e0
    lsr      r0, r2, #4               @ 0201C400 2202a0e1
    orr      r0, r0, r1, lsl #28      @ 0201C404 010e80e1
    adds     r2, r2, r0               @ 0201C408 002092e0
    ldr      r0, [pc, #0x3c]          @ 0201C40C 3c009fe5
    adc      r1, r1, r1, lsr #4       @ 0201C410 2112a1e0
    and      r3, r2, r0               @ 0201C414 003002e0
    and      r2, r1, r0               @ 0201C418 002001e0
    lsr      r0, r3, #8               @ 0201C41C 2304a0e1
    orr      r0, r0, r2, lsl #24      @ 0201C420 020c80e1
    adds     r1, r3, r0               @ 0201C424 001093e0
    adc      r2, r2, r2, lsr #8       @ 0201C428 2224a2e0
    lsr      r0, r1, #0x10            @ 0201C42C 2108a0e1
    orr      r0, r0, r2, lsl #16      @ 0201C430 020880e1
    adds     r1, r1, r0               @ 0201C434 001091e0
    adc      r0, r2, r2, lsr #16      @ 0201C438 2208a2e0
    adds     r0, r1, r0               @ 0201C43C 000091e0
    and      r0, r0, #0xff            @ 0201C440 ff0000e2
    bx       lr                       @ 0201C444 1eff2fe1
    .word    0x55555555          @ 0201C448
    .word    0x33333333          @ 0201C44C
    .word    0x0F0F0F0F          @ 0201C450

@ ======================================================================
@ sub_0201C454  [arm]  addr=0x0201C454 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C454:
    .arm
    push     {r0, r1, r2, r3}         @ 0201C454 0f002de9
    ldr      r0, [sp, #4]             @ 0201C458 04009de5
    tst      r0, #0x80000000          @ 0201C45C 020110e3
    movne    r0, #1                   @ 0201C460 0100a013
    moveq    r0, #0                   @ 0201C464 0000a003
    add      sp, sp, #0x10            @ 0201C468 10d08de2
    bx       lr                       @ 0201C46C 1eff2fe1

@ ======================================================================
@ sub_0201C470  [arm]  addr=0x0201C470 size=0xBC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0201C470:
    .arm
    push     {r0, r1, r2, r3}         @ 0201C470 0f002de9
    ldr      r2, [sp, #4]             @ 0201C474 04209de5
    ldr      r0, [pc, #0x58]          @ 0201C478 58009fe5
    ands     r1, r2, r0               @ 0201C47C 001012e0
    beq      loc_0201C4AC             @ 0201C480 0900000a
    cmp      r1, r0                   @ 0201C484 000051e1
    bne      loc_0201C4CC             @ 0201C488 0f00001a
    ldr      r0, [pc, #0x48]          @ 0201C48C 48009fe5
    tst      r2, r0                   @ 0201C490 000012e1
    ldreq    r0, [sp]                 @ 0201C494 00009d05
    add      sp, sp, #0x10            @ 0201C498 10d08de2
    cmpeq    r0, #0                   @ 0201C49C 00005003
    movne    r0, #1                   @ 0201C4A0 0100a013
    moveq    r0, #2                   @ 0201C4A4 0200a003
    bx       lr                       @ 0201C4A8 1eff2fe1
loc_0201C4AC:
    ldr      r0, [pc, #0x28]          @ 0201C4AC 28009fe5
    tst      r2, r0                   @ 0201C4B0 000012e1
    ldreq    r0, [sp]                 @ 0201C4B4 00009d05
    add      sp, sp, #0x10            @ 0201C4B8 10d08de2
    cmpeq    r0, #0                   @ 0201C4BC 00005003
    movne    r0, #5                   @ 0201C4C0 0500a013
    moveq    r0, #3                   @ 0201C4C4 0300a003
    bx       lr                       @ 0201C4C8 1eff2fe1
loc_0201C4CC:
    mov      r0, #4                   @ 0201C4CC 0400a0e3
    add      sp, sp, #0x10            @ 0201C4D0 10d08de2
    bx       lr                       @ 0201C4D4 1eff2fe1
    .word    0x7FF00000          @ 0201C4D8
    .word    0x000FFFFF          @ 0201C4DC
    .word    0xE3510000          @ 0201C4E0
    .word    0x03A00000          @ 0201C4E4
    .word    0x012FFF1E          @ 0201C4E8
    .word    0xE3520000          @ 0201C4EC
    .word    0x03E00000          @ 0201C4F0
    .word    0x012FFF1E          @ 0201C4F4
    .word    0xE3500000          @ 0201C4F8
    .word    0x15D12000          @ 0201C4FC
    .word    0x11C020B0          @ 0201C500
    .word    0xE5D10000          @ 0201C504
    .word    0xE3500000          @ 0201C508
    .word    0x03A00000          @ 0201C50C
    .word    0x13A00001          @ 0201C510
    .word    0xE12FFF1E          @ 0201C514
    .word    0xE3500000          @ 0201C518
    .word    0x03A00000          @ 0201C51C
    .word    0x15C01000          @ 0201C520
    .word    0x13A00001          @ 0201C524
    .word    0xE12FFF1E          @ 0201C528

@ ======================================================================
@ sub_0201C52C  [arm]  addr=0x0201C52C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C52C:
    .arm
    push     {r3, lr}                 @ 0201C52C 08402de9
    ldr      r2, [pc, #0xc]           @ 0201C530 0c209fe5 | ptr 0x0214BE00
    ldr      r2, [r2, #8]             @ 0201C534 082092e5
    ldr      r2, [r2, #4]             @ 0201C538 042092e5
    blx      r2                       @ 0201C53C 32ff2fe1
    pop      {r3, pc}                 @ 0201C540 0880bde8
    .word    0x0214BE00          @ 0201C544

@ ======================================================================
@ sub_0201C548  [arm]  addr=0x0201C548 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201C548:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0201C548 f8432de9
    movs     r4, r0                   @ 0201C54C 0040b0e1
    mov      sb, r1                   @ 0201C550 0190a0e1
    cmpne    sb, #0                   @ 0201C554 00005913
    mov      r8, r2                   @ 0201C558 0280a0e1
    mov      r7, #0                   @ 0201C55C 0070a0e3
    moveq    r0, #0                   @ 0201C560 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0201C564 f883bd08
    add      r6, sp, #0               @ 0201C568 00608de2

@ ======================================================================
@ sub_0201C56C  [arm]  addr=0x0201C56C size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C52C, memcpy_0201EADC, sub_0201C56C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C56C:
    .arm
    ldrh     r1, [sb]                 @ 0201C56C b010d9e1
    cmp      r1, #0                   @ 0201C570 000051e3
    moveq    r0, #0                   @ 0201C574 0000a003
    strbeq   r0, [r4, r7]             @ 0201C578 0700c407
    beq      loc_0201C5B8             @ 0201C57C 0d00000a
    mov      r0, r6                   @ 0201C580 0600a0e1
    add      sb, sb, #2               @ 0201C584 029089e2
    bl       sub_0201C52C             @ 0201C588 e7ffffeb
    mov      r5, r0                   @ 0201C58C 0050a0e1
    add      r0, r7, r5               @ 0201C590 050087e0
    cmp      r0, r8                   @ 0201C594 080050e1
    bhi      loc_0201C5B8             @ 0201C598 0600008a
    mov      r1, r6                   @ 0201C59C 0610a0e1
    mov      r2, r5                   @ 0201C5A0 0520a0e1
    add      r0, r4, r7               @ 0201C5A4 070084e0
    bl       memcpy_0201EADC          @ 0201C5A8 4b0900eb
    add      r7, r7, r5               @ 0201C5AC 057087e0
    cmp      r7, r8                   @ 0201C5B0 080057e1
    bls      sub_0201C56C             @ 0201C5B4 ecffff9a
loc_0201C5B8:
    mov      r0, r7                   @ 0201C5B8 0700a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0201C5BC f883bde8

@ ======================================================================
@ memcpy_0201C5C0  [arm]  addr=0x0201C5C0 size=0x20  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 18 known site(s)
@ ======================================================================
memcpy_0201C5C0:
    .arm
    mov      ip, r0                   @ 0201C5C0 00c0a0e1
    cmp      r2, #0                   @ 0201C5C4 000052e3
    bxeq     lr                       @ 0201C5C8 1eff2f01
loc_0201C5CC:
    ldrb     r3, [r1], #1             @ 0201C5CC 0130d1e4
    subs     r2, r2, #1               @ 0201C5D0 012052e2
    strb     r3, [ip], #1             @ 0201C5D4 0130cce4
    bne      loc_0201C5CC             @ 0201C5D8 fbffff1a
    bx       lr                       @ 0201C5DC 1eff2fe1

@ ======================================================================
@ sub_0201C5E0  [arm]  addr=0x0201C5E0 size=0x28  category=unknown
@   - Contains a loop
@   - Calls: memcpy_0201C608
@   - Called from 12 known site(s)
@ ======================================================================
sub_0201C5E0:
    .arm
    cmp      r1, r0                   @ 0201C5E0 000051e1
    blo      memcpy_0201C608          @ 0201C5E4 0700003a
    mov      ip, r0                   @ 0201C5E8 00c0a0e1
    cmp      r2, #0                   @ 0201C5EC 000052e3
    bxeq     lr                       @ 0201C5F0 1eff2f01
loc_0201C5F4:
    ldrb     r3, [r1], #1             @ 0201C5F4 0130d1e4
    subs     r2, r2, #1               @ 0201C5F8 012052e2
    strb     r3, [ip], #1             @ 0201C5FC 0130cce4
    bne      loc_0201C5F4             @ 0201C600 fbffff1a
    bx       lr                       @ 0201C604 1eff2fe1

@ ======================================================================
@ memcpy_0201C608  [arm]  addr=0x0201C608 size=0x24  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_0201C608:
    .arm
    cmp      r2, #0                   @ 0201C608 000052e3
    add      r3, r1, r2               @ 0201C60C 023081e0
    add      ip, r0, r2               @ 0201C610 02c080e0
    bxeq     lr                       @ 0201C614 1eff2f01
loc_0201C618:
    ldrb     r1, [r3, #-1]!           @ 0201C618 011073e5
    subs     r2, r2, #1               @ 0201C61C 012052e2
    strb     r1, [ip, #-1]!           @ 0201C620 01106ce5
    bne      loc_0201C618             @ 0201C624 fbffff1a
    bx       lr                       @ 0201C628 1eff2fe1

@ ======================================================================
@ sub_0201C62C  [arm]  addr=0x0201C62C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C6AC
@   - Called from 15 known site(s)
@ ======================================================================
sub_0201C62C:
    .arm
    push     {r4, lr}                 @ 0201C62C 10402de9
    mov      r4, r0                   @ 0201C630 0040a0e1
    bl       sub_0201C6AC             @ 0201C634 1c0000eb
    mov      r0, r4                   @ 0201C638 0400a0e1
    pop      {r4, pc}                 @ 0201C63C 1080bde8
    .word    0xE3520000          @ 0201C640
    .word    0xE20130FF          @ 0201C644
    .word    0x0A000005          @ 0201C648
    .word    0xE4D01001          @ 0201C64C
    .word    0xE1510003          @ 0201C650
    .word    0x02400001          @ 0201C654
    .word    0x012FFF1E          @ 0201C658
    .word    0xE2522001          @ 0201C65C
    .word    0x1AFFFFF9          @ 0201C660
    .word    0xE3A00000          @ 0201C664
    .word    0xE12FFF1E          @ 0201C668

@ ======================================================================
@ strlen_0201C66C  [arm]  addr=0x0201C66C size=0x40  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 25 known site(s)
@ ======================================================================
strlen_0201C66C:
    .arm
    cmp      r2, #0                   @ 0201C66C 000052e3
    beq      loc_0201C6A4             @ 0201C670 0b00000a
loc_0201C674:
    ldrb     ip, [r0], #1             @ 0201C674 01c0d0e4
    ldrb     r3, [r1], #1             @ 0201C678 0130d1e4
    cmp      ip, r3                   @ 0201C67C 03005ce1
    beq      loc_0201C69C             @ 0201C680 0500000a
    ldrb     r2, [r0, #-1]            @ 0201C684 012050e5
    ldrb     r0, [r1, #-1]            @ 0201C688 010051e5
    cmp      r2, r0                   @ 0201C68C 000052e1
    mvnlo    r0, #0                   @ 0201C690 0000e033
    movhs    r0, #1                   @ 0201C694 0100a023
    bx       lr                       @ 0201C698 1eff2fe1
loc_0201C69C:
    subs     r2, r2, #1               @ 0201C69C 012052e2
    bne      loc_0201C674             @ 0201C6A0 f3ffff1a
loc_0201C6A4:
    mov      r0, #0                   @ 0201C6A4 0000a0e3
    bx       lr                       @ 0201C6A8 1eff2fe1

@ ======================================================================
@ sub_0201C6AC  [arm]  addr=0x0201C6AC size=0x90  category=unknown
@   - Contains a loop
@   - Calls: memset_0201C73C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C6AC:
    .arm
    cmp      r2, #0x20                @ 0201C6AC 200052e3
    and      r3, r1, #0xff            @ 0201C6B0 ff3001e2
    blo      memset_0201C73C          @ 0201C6B4 2000003a
    rsb      r1, r0, #0               @ 0201C6B8 001060e2
    ands     ip, r1, #3               @ 0201C6BC 03c011e2
    beq      loc_0201C6D8             @ 0201C6C0 0400000a
    sub      r2, r2, ip               @ 0201C6C4 0c2042e0
    and      r1, r3, #0xff            @ 0201C6C8 ff1003e2
loc_0201C6CC:
    strb     r1, [r0], #1             @ 0201C6CC 0110c0e4
    subs     ip, ip, #1               @ 0201C6D0 01c05ce2
    bne      loc_0201C6CC             @ 0201C6D4 fcffff1a
loc_0201C6D8:
    cmp      r3, #0                   @ 0201C6D8 000053e3
    lslne    r1, r3, #0x10            @ 0201C6DC 0318a011
    orrne    r1, r1, r3, lsl #24      @ 0201C6E0 031c8111
    orrne    r1, r1, r3, lsl #8       @ 0201C6E4 03148111
    orrne    r3, r3, r1               @ 0201C6E8 01308311
    lsrs     r1, r2, #5               @ 0201C6EC a212b0e1
    beq      loc_0201C720             @ 0201C6F0 0a00000a
loc_0201C6F4:
    str      r3, [r0]                 @ 0201C6F4 003080e5
    str      r3, [r0, #4]             @ 0201C6F8 043080e5
    str      r3, [r0, #8]             @ 0201C6FC 083080e5
    str      r3, [r0, #0xc]           @ 0201C700 0c3080e5
    str      r3, [r0, #0x10]          @ 0201C704 103080e5
    str      r3, [r0, #0x14]          @ 0201C708 143080e5
    str      r3, [r0, #0x18]          @ 0201C70C 183080e5
    str      r3, [r0, #0x1c]          @ 0201C710 1c3080e5
    add      r0, r0, #0x20            @ 0201C714 200080e2
    subs     r1, r1, #1               @ 0201C718 011051e2
    bne      loc_0201C6F4             @ 0201C71C f4ffff1a
loc_0201C720:
    and      r1, r2, #0x1f            @ 0201C720 1f1002e2
    lsrs     r1, r1, #2               @ 0201C724 2111b0e1
    beq      loc_0201C738             @ 0201C728 0200000a
loc_0201C72C:
    str      r3, [r0], #4             @ 0201C72C 043080e4
    subs     r1, r1, #1               @ 0201C730 011051e2
    bne      loc_0201C72C             @ 0201C734 fcffff1a
loc_0201C738:
    and      r2, r2, #3               @ 0201C738 032002e2

@ ======================================================================
@ memset_0201C73C  [arm]  addr=0x0201C73C size=0x1C  category=memset
@   - Small leaf loop that only stores memory (memset/fill-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memset_0201C73C:
    .arm
    cmp      r2, #0                   @ 0201C73C 000052e3
    bxeq     lr                       @ 0201C740 1eff2f01
    and      r1, r3, #0xff            @ 0201C744 ff1003e2
loc_0201C748:
    strb     r1, [r0], #1             @ 0201C748 0110c0e4
    subs     r2, r2, #1               @ 0201C74C 012052e2
    bne      loc_0201C748             @ 0201C750 fcffff1a
    bx       lr                       @ 0201C754 1eff2fe1

@ ======================================================================
@ sub_0201C758  [arm]  addr=0x0201C758 size=0xEC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C844
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C758:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0201C758 f8402de9
    sub      sp, sp, #0x10            @ 0201C75C 10d04de2
    ldrb     lr, [r0, #1]             @ 0201C760 01e0d0e5
    mov      r5, #0                   @ 0201C764 0050a0e3
    mov      r6, #1                   @ 0201C768 0160a0e3
    mov      r4, r2                   @ 0201C76C 0240a0e1
    strb     r6, [sp]                 @ 0201C770 0060cde5
    strb     r5, [sp, #1]             @ 0201C774 0150cde5
    strb     r5, [sp, #2]             @ 0201C778 0250cde5
    strb     r5, [sp, #3]             @ 0201C77C 0350cde5
    strb     r5, [sp, #4]             @ 0201C780 0450cde5
    str      r5, [sp, #8]             @ 0201C784 08508de5
    str      r5, [sp, #0xc]           @ 0201C788 0c508de5
    cmp      lr, #0x25                @ 0201C78C 25005ee3
    add      ip, r0, #1               @ 0201C790 01c080e2
    bne      loc_0201C7B4             @ 0201C794 0600001a
    add      r0, sp, #0               @ 0201C798 00008de2
    strb     lr, [sp, #5]             @ 0201C79C 05e0cde5
    ldm      r0, {r0, r1, r2, r3}     @ 0201C7A0 0f0090e8
    stm      r4, {r0, r1, r2, r3}     @ 0201C7A4 0f0084e8
    add      sp, sp, #0x10            @ 0201C7A8 10d08de2
    add      r0, ip, #1               @ 0201C7AC 01008ce2
    pop      {r3, r4, r5, r6, r7, pc} @ 0201C7B0 f880bde8
loc_0201C7B4:
    mov      r0, #2                   @ 0201C7B4 0200a0e3
    mov      r3, r0                   @ 0201C7B8 0030a0e1
loc_0201C7BC:
    mov      r7, r6                   @ 0201C7BC 0670a0e1
    cmp      lr, #0x2b                @ 0201C7C0 2b005ee3
    bgt      loc_0201C7EC             @ 0201C7C4 080000ca
    bge      loc_0201C814             @ 0201C7C8 110000aa
    cmp      lr, #0x23                @ 0201C7CC 23005ee3
    bgt      sub_0201C844             @ 0201C7D0 1b0000ca
    cmp      lr, #0x20                @ 0201C7D4 20005ee3
    blt      sub_0201C844             @ 0201C7D8 190000ba
    beq      loc_0201C81C             @ 0201C7DC 0e00000a
    cmp      lr, #0x23                @ 0201C7E0 23005ee3
    beq      loc_0201C82C             @ 0201C7E4 1000000a
    b        sub_0201C844             @ 0201C7E8 150000ea
loc_0201C7EC:
    cmp      lr, #0x30                @ 0201C7EC 30005ee3
    bgt      sub_0201C844             @ 0201C7F0 130000ca
    cmp      lr, #0x2d                @ 0201C7F4 2d005ee3
    blt      sub_0201C844             @ 0201C7F8 110000ba
    beq      loc_0201C80C             @ 0201C7FC 0200000a
    cmp      lr, #0x30                @ 0201C800 30005ee3
    beq      loc_0201C834             @ 0201C804 0a00000a
    b        sub_0201C844             @ 0201C808 0d0000ea
loc_0201C80C:
    strb     r5, [sp]                 @ 0201C80C 0050cde5
    b        loc_0201C848             @ 0201C810 0c0000ea
loc_0201C814:
    strb     r6, [sp, #1]             @ 0201C814 0160cde5
    b        loc_0201C848             @ 0201C818 0a0000ea
loc_0201C81C:
    ldrb     r2, [sp, #1]             @ 0201C81C 0120dde5
    cmp      r2, #1                   @ 0201C820 010052e3
    strbne   r3, [sp, #1]             @ 0201C824 0130cd15
    b        loc_0201C848             @ 0201C828 060000ea
loc_0201C82C:
    strb     r6, [sp, #3]             @ 0201C82C 0360cde5
    b        loc_0201C848             @ 0201C830 040000ea
loc_0201C834:
    ldrb     r2, [sp]                 @ 0201C834 0020dde5
    cmp      r2, #0                   @ 0201C838 000052e3
    strbne   r0, [sp]                 @ 0201C83C 0000cd15
    b        loc_0201C848             @ 0201C840 000000ea

@ ======================================================================
@ sub_0201C844  [arm]  addr=0x0201C844 size=0xBC  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0201C900
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C844:
    .arm
    mov      r7, r5                   @ 0201C844 0570a0e1
loc_0201C848:
    cmp      r7, #0                   @ 0201C848 000057e3
    ldrbne   lr, [ip, #1]!            @ 0201C84C 01e0fc15
    bne      loc_0201C7BC             @ 0201C850 d9ffff1a
    cmp      lr, #0x2a                @ 0201C854 2a005ee3
    mov      r0, #0                   @ 0201C858 0000a0e3
    mov      r3, #0xff                @ 0201C85C ff30a0e3
    bne      loc_0201C890             @ 0201C860 0a00001a
    ldr      r2, [r1]                 @ 0201C864 002091e5
    ldrb     lr, [ip, #1]!            @ 0201C868 01e0fce5
    add      r2, r2, #4               @ 0201C86C 042082e2
    str      r2, [r1]                 @ 0201C870 002081e5
    ldr      r2, [r2, #-4]            @ 0201C874 042012e5
    cmp      r2, #0                   @ 0201C878 000052e3
    str      r2, [sp, #8]             @ 0201C87C 08208de5
    rsblt    r2, r2, #0               @ 0201C880 002062b2
    strblt   r0, [sp]                 @ 0201C884 0000cdb5
    strlt    r2, [sp, #8]             @ 0201C888 08208db5
    b        loc_0201C8CC             @ 0201C88C 0e0000ea
loc_0201C890:
    ldr      r6, [pc, #0x3c4]         @ 0201C890 c4639fe5 | ptr 0x0211BE08
    mov      r2, #0xa                 @ 0201C894 0a20a0e3
    b        loc_0201C8B0             @ 0201C898 040000ea
loc_0201C89C:
    ldr      r5, [sp, #8]             @ 0201C89C 08509de5
    sub      r7, lr, #0x30            @ 0201C8A0 30704ee2
    mla      r7, r5, r2, r7           @ 0201C8A4 957227e0
    ldrb     lr, [ip, #1]!            @ 0201C8A8 01e0fce5
    str      r7, [sp, #8]             @ 0201C8AC 08708de5
loc_0201C8B0:
    cmp      lr, #0x80                @ 0201C8B0 80005ee3
    movhs    r5, r0                   @ 0201C8B4 0050a021
    lsllo    r5, lr, #1               @ 0201C8B8 8e50a031
    ldrhlo   r5, [r6, r5]             @ 0201C8BC b5509631
    andlo    r5, r5, #8               @ 0201C8C0 08500532
    cmp      r5, #0                   @ 0201C8C4 000055e3
    bne      loc_0201C89C             @ 0201C8C8 f3ffff1a
loc_0201C8CC:
    ldr      r2, [sp, #8]             @ 0201C8CC 08209de5
    ldr      r0, [pc, #0x388]         @ 0201C8D0 88039fe5
    cmp      r2, r0                   @ 0201C8D4 000052e1
    mov      r2, #1                   @ 0201C8D8 0120a0e3
    mov      r0, #0                   @ 0201C8DC 0000a0e3
    ble      sub_0201C900             @ 0201C8E0 060000da
    add      r0, sp, #0               @ 0201C8E4 00008de2
    strb     r3, [sp, #5]             @ 0201C8E8 0530cde5
    ldm      r0, {r0, r1, r2, r3}     @ 0201C8EC 0f0090e8
    stm      r4, {r0, r1, r2, r3}     @ 0201C8F0 0f0084e8
    add      sp, sp, #0x10            @ 0201C8F4 10d08de2
    add      r0, ip, #1               @ 0201C8F8 01008ce2
    pop      {r3, r4, r5, r6, r7, pc} @ 0201C8FC f880bde8

@ ======================================================================
@ sub_0201C900  [arm]  addr=0x0201C900 size=0xA4  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0201C9A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C900:
    .arm
    cmp      lr, #0x2e                @ 0201C900 2e005ee3
    bne      loc_0201C978             @ 0201C904 1b00001a
    ldrb     lr, [ip, #1]!            @ 0201C908 01e0fce5
    strb     r2, [sp, #2]             @ 0201C90C 0220cde5
    cmp      lr, #0x2a                @ 0201C910 2a005ee3
    bne      loc_0201C93C             @ 0201C914 0800001a
    ldr      r5, [r1]                 @ 0201C918 005091e5
    ldrb     lr, [ip, #1]!            @ 0201C91C 01e0fce5
    add      r5, r5, #4               @ 0201C920 045085e2
    str      r5, [r1]                 @ 0201C924 005081e5
    ldr      r1, [r5, #-4]            @ 0201C928 041015e5
    cmp      r1, #0                   @ 0201C92C 000051e3
    str      r1, [sp, #0xc]           @ 0201C930 0c108de5
    strblt   r0, [sp, #2]             @ 0201C934 0200cdb5
    b        loc_0201C978             @ 0201C938 0e0000ea
loc_0201C93C:
    ldr      r6, [pc, #0x318]         @ 0201C93C 18639fe5 | ptr 0x0211BE08
    mov      r1, #0xa                 @ 0201C940 0a10a0e3
    b        loc_0201C95C             @ 0201C944 040000ea
loc_0201C948:
    ldr      r5, [sp, #0xc]           @ 0201C948 0c509de5
    sub      lr, lr, #0x30            @ 0201C94C 30e04ee2
    mla      r7, r5, r1, lr           @ 0201C950 95e127e0
    ldrb     lr, [ip, #1]!            @ 0201C954 01e0fce5
    str      r7, [sp, #0xc]           @ 0201C958 0c708de5
loc_0201C95C:
    cmp      lr, #0x80                @ 0201C95C 80005ee3
    movhs    r5, r0                   @ 0201C960 0050a021
    lsllo    r5, lr, #1               @ 0201C964 8e50a031
    ldrhlo   r5, [r6, r5]             @ 0201C968 b5509631
    andlo    r5, r5, #8               @ 0201C96C 08500532
    cmp      r5, #0                   @ 0201C970 000055e3
    bne      loc_0201C948             @ 0201C974 f3ffff1a
loc_0201C978:
    cmp      lr, #0x6c                @ 0201C978 6c005ee3
    mov      r0, #1                   @ 0201C97C 0100a0e3
    bgt      loc_0201C9B0             @ 0201C980 0a0000ca
    cmp      lr, #0x68                @ 0201C984 68005ee3
    blt      sub_0201C9A4             @ 0201C988 050000ba
    beq      loc_0201C9CC             @ 0201C98C 0e00000a
    cmp      lr, #0x6a                @ 0201C990 6a005ee3
    beq      loc_0201CA10             @ 0201C994 1d00000a
    cmp      lr, #0x6c                @ 0201C998 6c005ee3
    beq      loc_0201C9E4             @ 0201C99C 1000000a
    b        loc_0201CA28             @ 0201C9A0 200000ea

@ ======================================================================
@ sub_0201C9A4  [arm]  addr=0x0201C9A4 size=0x2C0  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201C9A4:
    .arm
    cmp      lr, #0x4c                @ 0201C9A4 4c005ee3
    beq      loc_0201CA04             @ 0201C9A8 1500000a
    b        loc_0201CA28             @ 0201C9AC 1d0000ea
loc_0201C9B0:
    cmp      lr, #0x74                @ 0201C9B0 74005ee3
    bgt      loc_0201C9C0             @ 0201C9B4 010000ca
    beq      loc_0201CA18             @ 0201C9B8 1600000a
    b        loc_0201CA28             @ 0201C9BC 190000ea
loc_0201C9C0:
    cmp      lr, #0x7a                @ 0201C9C0 7a005ee3
    beq      loc_0201CA20             @ 0201C9C4 1500000a
    b        loc_0201CA28             @ 0201C9C8 160000ea
loc_0201C9CC:
    ldrb     r1, [ip, #1]             @ 0201C9CC 0110dce5
    mov      r5, #2                   @ 0201C9D0 0250a0e3
    strb     r5, [sp, #4]             @ 0201C9D4 0450cde5
    cmp      r1, #0x68                @ 0201C9D8 680051e3
    strbeq   r0, [sp, #4]             @ 0201C9DC 0400cd05
    b        loc_0201C9FC             @ 0201C9E0 050000ea
loc_0201C9E4:
    ldrb     r1, [ip, #1]             @ 0201C9E4 0110dce5
    mov      r5, #3                   @ 0201C9E8 0350a0e3
    strb     r5, [sp, #4]             @ 0201C9EC 0450cde5
    cmp      r1, #0x6c                @ 0201C9F0 6c0051e3
    moveq    r1, #4                   @ 0201C9F4 0410a003
    strbeq   r1, [sp, #4]             @ 0201C9F8 0410cd05
loc_0201C9FC:
    ldrbeq   lr, [ip, #1]!            @ 0201C9FC 01e0fc05
    b        loc_0201CA2C             @ 0201CA00 090000ea
loc_0201CA04:
    mov      r1, #9                   @ 0201CA04 0910a0e3
loc_0201CA08:
    strb     r1, [sp, #4]             @ 0201CA08 0410cde5
    b        loc_0201CA2C             @ 0201CA0C 060000ea
loc_0201CA10:
    mov      r1, #6                   @ 0201CA10 0610a0e3
    b        loc_0201CA08             @ 0201CA14 fbffffea
loc_0201CA18:
    mov      r1, #8                   @ 0201CA18 0810a0e3
    b        loc_0201CA08             @ 0201CA1C f9ffffea
loc_0201CA20:
    mov      r1, #7                   @ 0201CA20 0710a0e3
    b        loc_0201CA08             @ 0201CA24 f7ffffea
loc_0201CA28:
    mov      r0, #0                   @ 0201CA28 0000a0e3
loc_0201CA2C:
    cmp      r0, #0                   @ 0201CA2C 000050e3
    ldrbne   lr, [ip, #1]!            @ 0201CA30 01e0fc15
    strb     lr, [sp, #5]             @ 0201CA34 05e0cde5
    cmp      lr, #0x61                @ 0201CA38 61005ee3
    bgt      loc_0201CA80             @ 0201CA3C 0f0000ca
    bge      loc_0201CB48             @ 0201CA40 400000aa
    cmp      lr, #0x47                @ 0201CA44 47005ee3
    bgt      loc_0201CA74             @ 0201CA48 090000ca
    subs     r0, lr, #0x41            @ 0201CA4C 41005ee2
    addpl    pc, pc, r0, lsl #2       @ 0201CA50 00f18f50
    b        loc_0201CC40             @ 0201CA54 790000ea
    .word    0xEA00003A          @ 0201CA58
    .word    0xEA000077          @ 0201CA5C
    .word    0xEA000076          @ 0201CA60
    .word    0xEA000075          @ 0201CA64
    .word    0xEA000047          @ 0201CA68
    .word    0xEA00002C          @ 0201CA6C
    .word    0xEA000042          @ 0201CA70
loc_0201CA74:
    cmp      lr, #0x58                @ 0201CA74 58005ee3
    beq      loc_0201CAF4             @ 0201CA78 1d00000a
    b        loc_0201CC40             @ 0201CA7C 6f0000ea
loc_0201CA80:
    cmp      lr, #0x63                @ 0201CA80 63005ee3
    bgt      loc_0201CA90             @ 0201CA84 010000ca
    beq      loc_0201CBE4             @ 0201CA88 5500000a
    b        loc_0201CC40             @ 0201CA8C 6b0000ea
loc_0201CA90:
    sub      r0, lr, #0x64            @ 0201CA90 64004ee2
    cmp      r0, #0x14                @ 0201CA94 140050e3
    addls    pc, pc, r0, lsl #2       @ 0201CA98 00f18f90
    b        loc_0201CC40             @ 0201CA9C 670000ea
    .word    0xEA000013          @ 0201CAA0
    .word    0xEA000038          @ 0201CAA4
    .word    0xEA00001D          @ 0201CAA8
    .word    0xEA000033          @ 0201CAAC
    .word    0xEA000062          @ 0201CAB0
    .word    0xEA00000E          @ 0201CAB4
    .word    0xEA000060          @ 0201CAB8
    .word    0xEA00005F          @ 0201CABC
    .word    0xEA00005E          @ 0201CAC0
    .word    0xEA00005D          @ 0201CAC4
    .word    0xEA000058          @ 0201CAC8
    .word    0xEA000008          @ 0201CACC
    .word    0xEA00003B          @ 0201CAD0
    .word    0xEA000059          @ 0201CAD4
    .word    0xEA000058          @ 0201CAD8
    .word    0xEA00004B          @ 0201CADC
    .word    0xEA000056          @ 0201CAE0
    .word    0xEA000002          @ 0201CAE4
    .word    0xEA000054          @ 0201CAE8
    .word    0xEA000053          @ 0201CAEC
    .word    0xEAFFFFFF          @ 0201CAF0
loc_0201CAF4:
    ldrb     r0, [sp, #4]             @ 0201CAF4 0400dde5
    cmp      r0, #9                   @ 0201CAF8 090050e3
    strbeq   r3, [sp, #5]             @ 0201CAFC 0530cd05
    beq      loc_0201CC44             @ 0201CB00 4f00000a
    ldrb     r0, [sp, #2]             @ 0201CB04 0200dde5
    cmp      r0, #0                   @ 0201CB08 000050e3
    streq    r2, [sp, #0xc]           @ 0201CB0C 0c208d05
    beq      loc_0201CC44             @ 0201CB10 4b00000a
    ldrb     r0, [sp]                 @ 0201CB14 0000dde5
    cmp      r0, #2                   @ 0201CB18 020050e3
    strbeq   r2, [sp]                 @ 0201CB1C 0020cd05
    b        loc_0201CC44             @ 0201CB20 470000ea
    .word    0xE5DD0004          @ 0201CB24
    .word    0xE3500002          @ 0201CB28
    .word    0x13500006          @ 0201CB2C
    .word    0x13500007          @ 0201CB30
    .word    0x13500008          @ 0201CB34
    .word    0x13500004          @ 0201CB38
    .word    0x05CD3005          @ 0201CB3C
    .word    0x0A00003F          @ 0201CB40
    .word    0xEA000019          @ 0201CB44
loc_0201CB48:
    ldrb     r0, [sp, #2]             @ 0201CB48 0200dde5
    cmp      r0, #0                   @ 0201CB4C 000050e3
    moveq    r0, #0xd                 @ 0201CB50 0d00a003
    streq    r0, [sp, #0xc]           @ 0201CB54 0c008d05
    ldrb     r0, [sp, #4]             @ 0201CB58 0400dde5
    cmp      r0, #2                   @ 0201CB5C 020050e3
    cmpne    r0, #6                   @ 0201CB60 06005013
    cmpne    r0, #7                   @ 0201CB64 07005013
    cmpne    r0, #8                   @ 0201CB68 08005013
    cmpne    r0, #4                   @ 0201CB6C 04005013
    beq      loc_0201CB7C             @ 0201CB70 0100000a
    cmp      r0, #1                   @ 0201CB74 010050e3
    bne      loc_0201CC44             @ 0201CB78 3100001a
loc_0201CB7C:
    b        loc_0201CC40             @ 0201CB7C 2f0000ea
    .word    0xE59D000C          @ 0201CB80
    .word    0xE3500000          @ 0201CB84
    .word    0x058D200C          @ 0201CB88
    .word    0xE5DD0004          @ 0201CB8C
    .word    0xE3500002          @ 0201CB90
    .word    0x13500001          @ 0201CB94
    .word    0x13500006          @ 0201CB98
    .word    0x13500007          @ 0201CB9C
    .word    0x13500008          @ 0201CBA0
    .word    0x13500004          @ 0201CBA4
    .word    0x05CD3005          @ 0201CBA8
    .word    0x0A000024          @ 0201CBAC
    .word    0xE5DD0002          @ 0201CBB0
    .word    0xE3500000          @ 0201CBB4
    .word    0x03A00006          @ 0201CBB8
    .word    0x058D000C          @ 0201CBBC
    .word    0xEA00001F          @ 0201CBC0
    .word    0xE3A03078          @ 0201CBC4
    .word    0xE3A01003          @ 0201CBC8
    .word    0xE3A00008          @ 0201CBCC
    .word    0xE5CD3005          @ 0201CBD0
    .word    0xE5CD2003          @ 0201CBD4
    .word    0xE5CD1004          @ 0201CBD8
    .word    0xE58D000C          @ 0201CBDC
    .word    0xEA000017          @ 0201CBE0
loc_0201CBE4:
    ldrb     r1, [sp, #4]             @ 0201CBE4 0410dde5
    cmp      r1, #3                   @ 0201CBE8 030051e3
    moveq    r0, #5                   @ 0201CBEC 0500a003
    strbeq   r0, [sp, #4]             @ 0201CBF0 0400cd05
    beq      loc_0201CC44             @ 0201CBF4 1200000a
    ldrb     r0, [sp, #2]             @ 0201CBF8 0200dde5
    cmp      r0, #0                   @ 0201CBFC 000050e3
    bne      loc_0201CC0C             @ 0201CC00 0100001a
    cmp      r1, #0                   @ 0201CC04 000051e3
    beq      loc_0201CC44             @ 0201CC08 0d00000a
loc_0201CC0C:
    b        loc_0201CC40             @ 0201CC0C 0b0000ea
    .word    0xE5DD0004          @ 0201CC10
    .word    0xE3500003          @ 0201CC14
    .word    0x03A00005          @ 0201CC18
    .word    0x05CD0004          @ 0201CC1C
    .word    0x0A000007          @ 0201CC20
    .word    0xE3500000          @ 0201CC24
    .word    0x15CD3005          @ 0201CC28
    .word    0xEA000004          @ 0201CC2C
    .word    0xE5DD0004          @ 0201CC30
    .word    0xE3500009          @ 0201CC34
    .word    0x05CD3005          @ 0201CC38
    .word    0xEA000000          @ 0201CC3C
loc_0201CC40:
    strb     r3, [sp, #5]             @ 0201CC40 0530cde5
loc_0201CC44:
    add      r0, sp, #0               @ 0201CC44 00008de2
    ldm      r0, {r0, r1, r2, r3}     @ 0201CC48 0f0090e8
    stm      r4, {r0, r1, r2, r3}     @ 0201CC4C 0f0084e8
    add      r0, ip, #1               @ 0201CC50 01008ce2
    add      sp, sp, #0x10            @ 0201CC54 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0201CC58 f880bde8
    .word    0x0211BE08          @ 0201CC5C
    .word    0x000001FD          @ 0201CC60

@ ======================================================================
@ sub_0201CC64  [arm]  addr=0x0201CC64 size=0x108  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201CD6C
@   - Called from 2 known site(s)
@ ======================================================================
sub_0201CC64:
    .arm
    push     {r0, r1, r2, r3}         @ 0201CC64 0f002de9
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201CC68 f84f2de9
    sub      sp, sp, #0x10            @ 0201CC6C 10d04de2
    movs     sl, r0                   @ 0201CC70 00a0b0e1
    mov      r0, #0                   @ 0201CC74 0000a0e3
    mov      r5, r1                   @ 0201CC78 0150a0e1
    str      r0, [sp, #0xc]           @ 0201CC7C 0c008de5
    ldr      r7, [sp, #0x4c]          @ 0201CC80 4c709de5
    mov      r6, r0                   @ 0201CC84 0060a0e1
    strb     r0, [r5, #-1]!           @ 0201CC88 010065e5
    ldrb     r0, [sp, #0x43]          @ 0201CC8C 4300dde5
    str      r1, [sp]                 @ 0201CC90 00108de5
    ldrb     r8, [sp, #0x45]          @ 0201CC94 4580dde5
    str      r0, [sp, #4]             @ 0201CC98 04008de5
    ldr      r0, [sp, #0x48]          @ 0201CC9C 48009de5
    ldrb     fp, [sp, #0x41]          @ 0201CCA0 41b0dde5
    str      r0, [sp, #8]             @ 0201CCA4 08008de5
    cmpeq    r7, #0                   @ 0201CCA8 00005703
    bne      loc_0201CCD8             @ 0201CCAC 0900001a
    ldr      r0, [sp, #4]             @ 0201CCB0 04009de5
    cmp      r0, #0                   @ 0201CCB4 000050e3
    beq      loc_0201CCC4             @ 0201CCB8 0100000a
    cmp      r8, #0x6f                @ 0201CCBC 6f0058e3
    beq      loc_0201CCD8             @ 0201CCC0 0400000a
loc_0201CCC4:
    add      sp, sp, #0x10            @ 0201CCC4 10d08de2
    mov      r0, r5                   @ 0201CCC8 0500a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201CCCC f84fbde8
    add      sp, sp, #0x10            @ 0201CCD0 10d08de2
    bx       lr                       @ 0201CCD4 1eff2fe1
loc_0201CCD8:
    cmp      r8, #0x69                @ 0201CCD8 690058e3
    bgt      loc_0201CD00             @ 0201CCDC 070000ca
    bge      loc_0201CD34             @ 0201CCE0 130000aa
    cmp      r8, #0x58                @ 0201CCE4 580058e3
    bgt      loc_0201CCF4             @ 0201CCE8 010000ca
    beq      loc_0201CD64             @ 0201CCEC 1c00000a
    b        sub_0201CD6C             @ 0201CCF0 1d0000ea
loc_0201CCF4:
    cmp      r8, #0x64                @ 0201CCF4 640058e3
    beq      loc_0201CD34             @ 0201CCF8 0d00000a
    b        sub_0201CD6C             @ 0201CCFC 1a0000ea
loc_0201CD00:
    cmp      r8, #0x6f                @ 0201CD00 6f0058e3
    bgt      loc_0201CD14             @ 0201CD04 020000ca
    moveq    r4, #8                   @ 0201CD08 0840a003
    moveq    fp, #0                   @ 0201CD0C 00b0a003
    b        sub_0201CD6C             @ 0201CD10 150000ea
loc_0201CD14:
    cmp      r8, #0x78                @ 0201CD14 780058e3
    bgt      sub_0201CD6C             @ 0201CD18 130000ca
    cmp      r8, #0x75                @ 0201CD1C 750058e3
    blt      sub_0201CD6C             @ 0201CD20 110000ba
    beq      loc_0201CD5C             @ 0201CD24 0c00000a
    cmp      r8, #0x78                @ 0201CD28 780058e3
    beq      loc_0201CD64             @ 0201CD2C 0c00000a
    b        sub_0201CD6C             @ 0201CD30 0d0000ea
loc_0201CD34:
    cmp      sl, #0                   @ 0201CD34 00005ae3
    mov      r4, #0xa                 @ 0201CD38 0a40a0e3
    bge      sub_0201CD6C             @ 0201CD3C 0a0000aa
    asr      r0, sl, #0x1f            @ 0201CD40 ca0fa0e1
    cmp      r0, #0x80000000          @ 0201CD44 020150e3
    mov      r0, #1                   @ 0201CD48 0100a0e3
    cmpeq    sl, #0                   @ 0201CD4C 00005a03
    rsbne    sl, sl, #0               @ 0201CD50 00a06a12
    str      r0, [sp, #0xc]           @ 0201CD54 0c008de5
    b        sub_0201CD6C             @ 0201CD58 030000ea
loc_0201CD5C:
    mov      r4, #0xa                 @ 0201CD5C 0a40a0e3
    b        loc_0201CD68             @ 0201CD60 000000ea
loc_0201CD64:
    mov      r4, #0x10                @ 0201CD64 1040a0e3
loc_0201CD68:
    mov      fp, #0                   @ 0201CD68 00b0a0e3

@ ======================================================================
@ sub_0201CD6C  [arm]  addr=0x0201CD6C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02024174, sub_0201CDA4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201CD6C:
    .arm
    mov      r0, sl                   @ 0201CD6C 0a00a0e1
    mov      r1, r4                   @ 0201CD70 0410a0e1
    bl       sub_02024174             @ 0201CD74 fe1c00eb
    mov      sb, r1                   @ 0201CD78 0190a0e1
    mov      r0, sl                   @ 0201CD7C 0a00a0e1
    mov      r1, r4                   @ 0201CD80 0410a0e1
    bl       sub_02024174             @ 0201CD84 fa1c00eb
    cmp      sb, #0xa                 @ 0201CD88 0a0059e3
    mov      sl, r0                   @ 0201CD8C 00a0a0e1
    addlt    sb, sb, #0x30            @ 0201CD90 309089b2
    blt      sub_0201CDA4             @ 0201CD94 020000ba
    cmp      r8, #0x78                @ 0201CD98 780058e3
    addeq    sb, sb, #0x57            @ 0201CD9C 57908902
    addne    sb, sb, #0x37            @ 0201CDA0 37908912

@ ======================================================================
@ sub_0201CDA4  [arm]  addr=0x0201CDA4 size=0x9C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201CDA4:
    .arm
    cmp      sl, #0                   @ 0201CDA4 00005ae3
    strb     sb, [r5, #-1]!           @ 0201CDA8 019065e5
    add      r6, r6, #1               @ 0201CDAC 016086e2
    bne      sub_0201CD6C             @ 0201CDB0 edffff1a
    cmp      r4, #8                   @ 0201CDB4 080054e3
    bne      loc_0201CDD8             @ 0201CDB8 0600001a
    ldr      r0, [sp, #4]             @ 0201CDBC 04009de5
    cmp      r0, #0                   @ 0201CDC0 000050e3
    ldrbne   r0, [r5]                 @ 0201CDC4 0000d515
    cmpne    r0, #0x30                @ 0201CDC8 30005013
    movne    r0, #0x30                @ 0201CDCC 3000a013
    strbne   r0, [r5, #-1]!           @ 0201CDD0 01006515
    addne    r6, r6, #1               @ 0201CDD4 01608612
loc_0201CDD8:
    ldrb     r0, [sp, #0x40]          @ 0201CDD8 4000dde5
    cmp      r0, #2                   @ 0201CDDC 020050e3
    bne      loc_0201CE0C             @ 0201CDE0 0900001a
    ldr      r0, [sp, #0xc]           @ 0201CDE4 0c009de5
    ldr      r7, [sp, #8]             @ 0201CDE8 08709de5
    cmp      r0, #0                   @ 0201CDEC 000050e3
    cmpeq    fp, #0                   @ 0201CDF0 00005b03
    subne    r7, r7, #1               @ 0201CDF4 01704712
    cmp      r4, #0x10                @ 0201CDF8 100054e3
    bne      loc_0201CE0C             @ 0201CDFC 0200001a
    ldr      r0, [sp, #4]             @ 0201CE00 04009de5
    cmp      r0, #0                   @ 0201CE04 000050e3
    subne    r7, r7, #2               @ 0201CE08 02704712
loc_0201CE0C:
    ldr      r0, [sp]                 @ 0201CE0C 00009de5
    sub      r1, r0, r5               @ 0201CE10 051040e0
    ldr      r0, [pc, #0x94]          @ 0201CE14 94009fe5
    add      r1, r7, r1               @ 0201CE18 011087e0
    cmp      r1, r0                   @ 0201CE1C 000051e1
    addgt    sp, sp, #0x10            @ 0201CE20 10d08dc2
    movgt    r0, #0                   @ 0201CE24 0000a0c3
    popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201CE28 f84fbdc8
    addgt    sp, sp, #0x10            @ 0201CE2C 10d08dc2
    bxgt     lr                       @ 0201CE30 1eff2fc1
    cmp      r6, r7                   @ 0201CE34 070056e1
    bge      loc_0201CE50             @ 0201CE38 040000aa
    mov      r0, #0x30                @ 0201CE3C 3000a0e3

@ ======================================================================
@ sub_0201CE40  [arm]  addr=0x0201CE40 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201CE40
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201CE40:
    .arm
    add      r6, r6, #1               @ 0201CE40 016086e2
    cmp      r6, r7                   @ 0201CE44 070056e1
    strb     r0, [r5, #-1]!           @ 0201CE48 010065e5
    blt      sub_0201CE40             @ 0201CE4C fbffffba
loc_0201CE50:
    cmp      r4, #0x10                @ 0201CE50 100054e3
    bne      loc_0201CE6C             @ 0201CE54 0400001a
    ldr      r0, [sp, #4]             @ 0201CE58 04009de5
    cmp      r0, #0                   @ 0201CE5C 000050e3
    movne    r0, #0x30                @ 0201CE60 3000a013
    strbne   r8, [r5, #-1]            @ 0201CE64 01804515
    strbne   r0, [r5, #-2]!           @ 0201CE68 02006515
loc_0201CE6C:
    ldr      r0, [sp, #0xc]           @ 0201CE6C 0c009de5
    cmp      r0, #0                   @ 0201CE70 000050e3
    movne    r0, #0x2d                @ 0201CE74 2d00a013
    strbne   r0, [r5, #-1]!           @ 0201CE78 01006515
    bne      loc_0201CE9C             @ 0201CE7C 0600001a
    cmp      fp, #1                   @ 0201CE80 01005be3
    moveq    r0, #0x2b                @ 0201CE84 2b00a003
    strbeq   r0, [r5, #-1]!           @ 0201CE88 01006505
    beq      loc_0201CE9C             @ 0201CE8C 0200000a
    cmp      fp, #2                   @ 0201CE90 02005be3
    moveq    r0, #0x20                @ 0201CE94 2000a003
    strbeq   r0, [r5, #-1]!           @ 0201CE98 01006505
loc_0201CE9C:
    mov      r0, r5                   @ 0201CE9C 0500a0e1
    add      sp, sp, #0x10            @ 0201CEA0 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201CEA4 f84fbde8
    add      sp, sp, #0x10            @ 0201CEA8 10d08de2
    bx       lr                       @ 0201CEAC 1eff2fe1
    .word    0x000001FD          @ 0201CEB0

@ ======================================================================
@ sub_0201CEB4  [arm]  addr=0x0201CEB4 size=0x140  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201CFF4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201CEB4:
    .arm
    push     {r0, r1, r2, r3}         @ 0201CEB4 0f002de9
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201CEB8 f84f2de9
    sub      sp, sp, #0x18            @ 0201CEBC 18d04de2
    mov      sb, r1                   @ 0201CEC0 0190a0e1
    mov      r1, #0                   @ 0201CEC4 0010a0e3
    mov      sl, r0                   @ 0201CEC8 00a0a0e1
    mov      r7, r2                   @ 0201CECC 0270a0e1
    mov      r0, r1                   @ 0201CED0 0100a0e1
    strb     r0, [r7, #-1]!           @ 0201CED4 010067e5
    ldr      r0, [sp, #0x58]          @ 0201CED8 58009de5
    cmp      sb, #0                   @ 0201CEDC 000059e3
    str      r0, [sp, #0x10]          @ 0201CEE0 10008de5
    ldrb     r0, [sp, #0x4f]          @ 0201CEE4 4f00dde5
    cmpeq    sl, #0                   @ 0201CEE8 00005a03
    str      r2, [sp]                 @ 0201CEEC 00208de5
    str      r0, [sp, #4]             @ 0201CEF0 04008de5
    ldr      r0, [sp, #0x54]          @ 0201CEF4 54009de5
    str      r1, [sp, #0x14]          @ 0201CEF8 14108de5
    str      r0, [sp, #8]             @ 0201CEFC 08008de5
    ldrb     r0, [sp, #0x4d]          @ 0201CF00 4d00dde5
    mov      r8, r1                   @ 0201CF04 0180a0e1
    ldrb     fp, [sp, #0x51]          @ 0201CF08 51b0dde5
    str      r0, [sp, #0xc]           @ 0201CF0C 0c008de5
    ldreq    r0, [sp, #0x10]          @ 0201CF10 10009d05
    cmpeq    r0, #0                   @ 0201CF14 00005003
    bne      loc_0201CF44             @ 0201CF18 0900001a
    ldr      r0, [sp, #4]             @ 0201CF1C 04009de5
    cmp      r0, #0                   @ 0201CF20 000050e3
    beq      loc_0201CF30             @ 0201CF24 0100000a
    cmp      fp, #0x6f                @ 0201CF28 6f005be3
    beq      loc_0201CF44             @ 0201CF2C 0400000a
loc_0201CF30:
    add      sp, sp, #0x18            @ 0201CF30 18d08de2
    mov      r0, r7                   @ 0201CF34 0700a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201CF38 f84fbde8
    add      sp, sp, #0x10            @ 0201CF3C 10d08de2
    bx       lr                       @ 0201CF40 1eff2fe1
loc_0201CF44:
    cmp      fp, #0x69                @ 0201CF44 69005be3
    bgt      loc_0201CF6C             @ 0201CF48 070000ca
    bge      loc_0201CFA4             @ 0201CF4C 140000aa
    cmp      fp, #0x58                @ 0201CF50 58005be3
    bgt      loc_0201CF60             @ 0201CF54 010000ca
    beq      loc_0201CFE8             @ 0201CF58 2200000a
    b        sub_0201CFF4             @ 0201CF5C 240000ea
loc_0201CF60:
    cmp      fp, #0x64                @ 0201CF60 64005be3
    beq      loc_0201CFA4             @ 0201CF64 0e00000a
    b        sub_0201CFF4             @ 0201CF68 210000ea
loc_0201CF6C:
    cmp      fp, #0x6f                @ 0201CF6C 6f005be3
    bgt      loc_0201CF84             @ 0201CF70 030000ca
    moveq    r5, #0                   @ 0201CF74 0050a003
    streq    r5, [sp, #0xc]           @ 0201CF78 0c508d05
    moveq    r6, #8                   @ 0201CF7C 0860a003
    b        sub_0201CFF4             @ 0201CF80 1b0000ea
loc_0201CF84:
    cmp      fp, #0x78                @ 0201CF84 78005be3
    bgt      sub_0201CFF4             @ 0201CF88 190000ca
    cmp      fp, #0x75                @ 0201CF8C 75005be3
    blt      sub_0201CFF4             @ 0201CF90 170000ba
    beq      loc_0201CFD8             @ 0201CF94 0f00000a
    cmp      fp, #0x78                @ 0201CF98 78005be3
    beq      loc_0201CFE8             @ 0201CF9C 1100000a
    b        sub_0201CFF4             @ 0201CFA0 130000ea
loc_0201CFA4:
    subs     r0, sl, #0               @ 0201CFA4 00005ae2
    sbcs     r0, sb, #0               @ 0201CFA8 0000d9e2
    mov      r6, #0xa                 @ 0201CFAC 0a60a0e3
    mov      r5, #0                   @ 0201CFB0 0050a0e3
    bge      sub_0201CFF4             @ 0201CFB4 0e0000aa
    cmp      sb, #0x80000000          @ 0201CFB8 020159e3
    cmpeq    sl, r5                   @ 0201CFBC 05005a01
    beq      loc_0201CFCC             @ 0201CFC0 0100000a
    rsbs     sl, sl, #0               @ 0201CFC4 00a07ae2
    rsc      sb, sb, #0               @ 0201CFC8 0090e9e2
loc_0201CFCC:
    mov      r0, #1                   @ 0201CFCC 0100a0e3
    str      r0, [sp, #0x14]          @ 0201CFD0 14008de5
    b        sub_0201CFF4             @ 0201CFD4 060000ea
loc_0201CFD8:
    mov      r5, #0                   @ 0201CFD8 0050a0e3
    str      r5, [sp, #0xc]           @ 0201CFDC 0c508de5
    mov      r6, #0xa                 @ 0201CFE0 0a60a0e3
    b        sub_0201CFF4             @ 0201CFE4 020000ea
loc_0201CFE8:
    mov      r5, #0                   @ 0201CFE8 0050a0e3
    str      r5, [sp, #0xc]           @ 0201CFEC 0c508de5
    mov      r6, #0x10                @ 0201CFF0 1060a0e3

@ ======================================================================
@ sub_0201CFF4  [arm]  addr=0x0201CFF4 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02023F0C, thunk_02023F00, sub_0201D040
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201CFF4:
    .arm
    mov      r0, sl                   @ 0201CFF4 0a00a0e1
    mov      r1, sb                   @ 0201CFF8 0910a0e1
    mov      r2, r6                   @ 0201CFFC 0620a0e1
    mov      r3, r5                   @ 0201D000 0530a0e1
    bl       sub_02023F0C             @ 0201D004 c01b00eb
    mov      r4, r0                   @ 0201D008 0040a0e1
    mov      r0, sl                   @ 0201D00C 0a00a0e1
    mov      r1, sb                   @ 0201D010 0910a0e1
    mov      r2, r6                   @ 0201D014 0620a0e1
    mov      r3, r5                   @ 0201D018 0530a0e1
    bl       thunk_02023F00           @ 0201D01C b71b00eb
    mov      sl, r0                   @ 0201D020 00a0a0e1
    cmp      r4, #0xa                 @ 0201D024 0a0054e3
    mov      sb, r1                   @ 0201D028 0190a0e1
    addlt    r0, r4, #0x30            @ 0201D02C 300084b2
    blt      sub_0201D040             @ 0201D030 020000ba
    add      r0, r4, #0x57            @ 0201D034 570084e2
    cmp      fp, #0x78                @ 0201D038 78005be3
    addne    r0, r4, #0x37            @ 0201D03C 37008412

@ ======================================================================
@ sub_0201D040  [arm]  addr=0x0201D040 size=0xC8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201D040:
    .arm
    strb     r0, [r7, #-1]!           @ 0201D040 010067e5
    cmp      sb, #0                   @ 0201D044 000059e3
    cmpeq    sl, #0                   @ 0201D048 00005a03
    add      r8, r8, #1               @ 0201D04C 018088e2
    bne      sub_0201CFF4             @ 0201D050 e7ffff1a
    cmp      r5, #0                   @ 0201D054 000055e3
    cmpeq    r6, #8                   @ 0201D058 08005603
    bne      loc_0201D07C             @ 0201D05C 0600001a
    ldr      r0, [sp, #4]             @ 0201D060 04009de5
    cmp      r0, #0                   @ 0201D064 000050e3
    ldrbne   r0, [r7]                 @ 0201D068 0000d715
    cmpne    r0, #0x30                @ 0201D06C 30005013
    movne    r0, #0x30                @ 0201D070 3000a013
    strbne   r0, [r7, #-1]!           @ 0201D074 01006715
    addne    r8, r8, #1               @ 0201D078 01808812
loc_0201D07C:
    ldrb     r0, [sp, #0x4c]          @ 0201D07C 4c00dde5
    cmp      r0, #2                   @ 0201D080 020050e3
    bne      loc_0201D0CC             @ 0201D084 1000001a
    ldr      r0, [sp, #8]             @ 0201D088 08009de5
    str      r0, [sp, #0x10]          @ 0201D08C 10008de5
    ldr      r0, [sp, #0x14]          @ 0201D090 14009de5
    cmp      r0, #0                   @ 0201D094 000050e3
    ldreq    r0, [sp, #0xc]           @ 0201D098 0c009d05
    cmpeq    r0, #0                   @ 0201D09C 00005003
    ldrne    r0, [sp, #0x10]          @ 0201D0A0 10009d15
    subne    r0, r0, #1               @ 0201D0A4 01004012
    strne    r0, [sp, #0x10]          @ 0201D0A8 10008d15
    cmp      r5, #0                   @ 0201D0AC 000055e3
    cmpeq    r6, #0x10                @ 0201D0B0 10005603
    bne      loc_0201D0CC             @ 0201D0B4 0400001a
    ldr      r0, [sp, #4]             @ 0201D0B8 04009de5
    cmp      r0, #0                   @ 0201D0BC 000050e3
    ldrne    r0, [sp, #0x10]          @ 0201D0C0 10009d15
    subne    r0, r0, #2               @ 0201D0C4 02004012
    strne    r0, [sp, #0x10]          @ 0201D0C8 10008d15
loc_0201D0CC:
    ldr      r0, [sp]                 @ 0201D0CC 00009de5
    ldr      r1, [pc, #0xac]          @ 0201D0D0 ac109fe5
    sub      r2, r0, r7               @ 0201D0D4 072040e0
    ldr      r0, [sp, #0x10]          @ 0201D0D8 10009de5
    add      r0, r0, r2               @ 0201D0DC 020080e0
    cmp      r0, r1                   @ 0201D0E0 010050e1
    addgt    sp, sp, #0x18            @ 0201D0E4 18d08dc2
    movgt    r0, #0                   @ 0201D0E8 0000a0c3
    popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D0EC f84fbdc8
    addgt    sp, sp, #0x10            @ 0201D0F0 10d08dc2
    bxgt     lr                       @ 0201D0F4 1eff2fc1
    ldr      r0, [sp, #0x10]          @ 0201D0F8 10009de5
    cmp      r8, r0                   @ 0201D0FC 000058e1
    bge      loc_0201D11C             @ 0201D100 050000aa
    mov      r1, #0x30                @ 0201D104 3010a0e3

@ ======================================================================
@ sub_0201D108  [arm]  addr=0x0201D108 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201D108
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201D108:
    .arm
    ldr      r0, [sp, #0x10]          @ 0201D108 10009de5
    add      r8, r8, #1               @ 0201D10C 018088e2
    cmp      r8, r0                   @ 0201D110 000058e1
    strb     r1, [r7, #-1]!           @ 0201D114 011067e5
    blt      sub_0201D108             @ 0201D118 faffffba
loc_0201D11C:
    cmp      r5, #0                   @ 0201D11C 000055e3
    cmpeq    r6, #0x10                @ 0201D120 10005603
    bne      loc_0201D13C             @ 0201D124 0400001a
    ldr      r0, [sp, #4]             @ 0201D128 04009de5
    cmp      r0, #0                   @ 0201D12C 000050e3
    movne    r0, #0x30                @ 0201D130 3000a013
    strbne   fp, [r7, #-1]            @ 0201D134 01b04715
    strbne   r0, [r7, #-2]!           @ 0201D138 02006715
loc_0201D13C:
    ldr      r0, [sp, #0x14]          @ 0201D13C 14009de5
    cmp      r0, #0                   @ 0201D140 000050e3
    movne    r0, #0x2d                @ 0201D144 2d00a013
    strbne   r0, [r7, #-1]!           @ 0201D148 01006715
    bne      loc_0201D170             @ 0201D14C 0700001a
    ldr      r0, [sp, #0xc]           @ 0201D150 0c009de5
    cmp      r0, #1                   @ 0201D154 010050e3
    moveq    r0, #0x2b                @ 0201D158 2b00a003
    strbeq   r0, [r7, #-1]!           @ 0201D15C 01006705
    beq      loc_0201D170             @ 0201D160 0200000a
    cmp      r0, #2                   @ 0201D164 020050e3
    moveq    r0, #0x20                @ 0201D168 2000a003
    strbeq   r0, [r7, #-1]!           @ 0201D16C 01006705
loc_0201D170:
    mov      r0, r7                   @ 0201D170 0700a0e1
    add      sp, sp, #0x18            @ 0201D174 18d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D178 f84fbde8
    add      sp, sp, #0x10            @ 0201D17C 10d08de2
    bx       lr                       @ 0201D180 1eff2fe1
    .word    0x000001FD          @ 0201D184

@ ======================================================================
@ sub_0201D188  [arm]  addr=0x0201D188 size=0x2D0  category=unknown
@   - References strings: "-INF" | "-inf" | "-NAN"
@   - Calls: sub_02020F4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201D188:
    .arm
    push     {r0, r1, r2, r3}         @ 0201D188 0f002de9
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D18C f04f2de9
    sub      sp, sp, #0x4c            @ 0201D190 4cd04de2
    ldr      r6, [sp, #0x88]          @ 0201D194 88609de5
    ldr      r0, [pc, #0x46c]         @ 0201D198 6c049fe5
    ldrb     r5, [sp, #0x81]          @ 0201D19C 8150dde5
    cmp      r6, r0                   @ 0201D1A0 000056e1
    ldr      r0, [sp, #0x70]          @ 0201D1A4 70009de5
    ldrb     fp, [sp, #0x7f]          @ 0201D1A8 7fb0dde5
    str      r0, [sp, #8]             @ 0201D1AC 08008de5
    ldr      r0, [sp, #0x74]          @ 0201D1B0 74009de5
    ldrb     r4, [sp, #0x7d]          @ 0201D1B4 7d40dde5
    str      r0, [sp, #0xc]           @ 0201D1B8 0c008de5
    mov      r7, #0                   @ 0201D1BC 0070a0e3
    mov      r8, r2                   @ 0201D1C0 0280a0e1
    addgt    sp, sp, #0x4c            @ 0201D1C4 4cd08dc2
    movgt    r0, r7                   @ 0201D1C8 0700a0c1
    popgt    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D1CC f04fbdc8
    addgt    sp, sp, #0x10            @ 0201D1D0 10d08dc2
    bxgt     lr                       @ 0201D1D4 1eff2fc1
    ldr      r1, [sp, #8]             @ 0201D1D8 08109de5
    mov      sb, #0x20                @ 0201D1DC 2090a0e3
    ldr      r2, [sp, #0xc]           @ 0201D1E0 0c209de5
    add      r0, sp, #0x10            @ 0201D1E4 10008de2
    add      r3, sp, #0x14            @ 0201D1E8 14308de2
    strb     r7, [sp, #0x10]          @ 0201D1EC 1070cde5
    strh     sb, [sp, #0x12]          @ 0201D1F0 b291cde1
    bl       sub_02020F4C             @ 0201D1F4 540f00eb
    ldrb     r0, [sp, #0x19]          @ 0201D1F8 1900dde5
    cmp      r0, #0x30                @ 0201D1FC 300050e3
    beq      loc_0201D218             @ 0201D200 0400000a
    cmp      r0, #0x49                @ 0201D204 490050e3
    beq      loc_0201D220             @ 0201D208 0400000a
    cmp      r0, #0x4e                @ 0201D20C 4e0050e3
    beq      loc_0201D324             @ 0201D210 4300000a
    b        loc_0201D428             @ 0201D214 830000ea
loc_0201D218:
    strh     r7, [sp, #0x16]          @ 0201D218 b671cde1
    b        loc_0201D428             @ 0201D21C 810000ea
loc_0201D220:
    ldrb     r0, [sp, #0x14]          @ 0201D220 1400dde5
    cmp      r0, #0                   @ 0201D224 000050e3
    beq      loc_0201D2B0             @ 0201D228 2000000a
    cmp      r5, #0x41                @ 0201D22C 410055e3
    sub      r0, r8, #5               @ 0201D230 050048e2
    bne      loc_0201D274             @ 0201D234 0e00001a
    ldr      r3, [pc, #0x3d0]         @ 0201D238 d0339fe5 | string "-INF"
    add      sp, sp, #0x4c            @ 0201D23C 4cd08de2
    ldrb     r2, [r3]                 @ 0201D240 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D244 0110d3e5
    strb     r2, [r0]                 @ 0201D248 0020c0e5
    strb     r1, [r0, #1]             @ 0201D24C 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D250 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D254 0310d3e5
    strb     r2, [r0, #2]             @ 0201D258 0220c0e5
    strb     r1, [r0, #3]             @ 0201D25C 0310c0e5
    ldrb     r1, [r3, #4]             @ 0201D260 0410d3e5
    strb     r1, [r0, #4]             @ 0201D264 0410c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D268 f04fbde8
    add      sp, sp, #0x10            @ 0201D26C 10d08de2
    bx       lr                       @ 0201D270 1eff2fe1
loc_0201D274:
    ldr      r3, [pc, #0x398]         @ 0201D274 98339fe5 | string "-inf"
    add      sp, sp, #0x4c            @ 0201D278 4cd08de2
    ldrb     r2, [r3]                 @ 0201D27C 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D280 0110d3e5
    strb     r2, [r0]                 @ 0201D284 0020c0e5
    strb     r1, [r0, #1]             @ 0201D288 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D28C 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D290 0310d3e5
    strb     r2, [r0, #2]             @ 0201D294 0220c0e5
    strb     r1, [r0, #3]             @ 0201D298 0310c0e5
    ldrb     r1, [r3, #4]             @ 0201D29C 0410d3e5
    strb     r1, [r0, #4]             @ 0201D2A0 0410c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D2A4 f04fbde8
    add      sp, sp, #0x10            @ 0201D2A8 10d08de2
    bx       lr                       @ 0201D2AC 1eff2fe1
loc_0201D2B0:
    cmp      r5, #0x41                @ 0201D2B0 410055e3
    sub      r0, r8, #4               @ 0201D2B4 040048e2
    bne      loc_0201D2F0             @ 0201D2B8 0c00001a
    ldr      r3, [pc, #0x354]         @ 0201D2BC 54339fe5 | ptr 0x0214BFD8
    add      sp, sp, #0x4c            @ 0201D2C0 4cd08de2
    ldrb     r2, [r3]                 @ 0201D2C4 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D2C8 0110d3e5
    strb     r2, [r0]                 @ 0201D2CC 0020c0e5
    strb     r1, [r0, #1]             @ 0201D2D0 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D2D4 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D2D8 0310d3e5
    strb     r2, [r0, #2]             @ 0201D2DC 0220c0e5
    strb     r1, [r0, #3]             @ 0201D2E0 0310c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D2E4 f04fbde8
    add      sp, sp, #0x10            @ 0201D2E8 10d08de2
    bx       lr                       @ 0201D2EC 1eff2fe1
loc_0201D2F0:
    ldr      r3, [pc, #0x324]         @ 0201D2F0 24339fe5 | ptr 0x0214BFDC
    add      sp, sp, #0x4c            @ 0201D2F4 4cd08de2
    ldrb     r2, [r3]                 @ 0201D2F8 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D2FC 0110d3e5
    strb     r2, [r0]                 @ 0201D300 0020c0e5
    strb     r1, [r0, #1]             @ 0201D304 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D308 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D30C 0310d3e5
    strb     r2, [r0, #2]             @ 0201D310 0220c0e5
    strb     r1, [r0, #3]             @ 0201D314 0310c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D318 f04fbde8
    add      sp, sp, #0x10            @ 0201D31C 10d08de2
    bx       lr                       @ 0201D320 1eff2fe1
loc_0201D324:
    ldrb     r0, [sp, #0x14]          @ 0201D324 1400dde5
    cmp      r0, #0                   @ 0201D328 000050e3
    beq      loc_0201D3B4             @ 0201D32C 2000000a
    cmp      r5, #0x41                @ 0201D330 410055e3
    sub      r0, r8, #5               @ 0201D334 050048e2
    bne      loc_0201D378             @ 0201D338 0e00001a
    ldr      r3, [pc, #0x2dc]         @ 0201D33C dc329fe5 | string "-NAN"
    add      sp, sp, #0x4c            @ 0201D340 4cd08de2
    ldrb     r2, [r3]                 @ 0201D344 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D348 0110d3e5
    strb     r2, [r0]                 @ 0201D34C 0020c0e5
    strb     r1, [r0, #1]             @ 0201D350 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D354 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D358 0310d3e5
    strb     r2, [r0, #2]             @ 0201D35C 0220c0e5
    strb     r1, [r0, #3]             @ 0201D360 0310c0e5
    ldrb     r1, [r3, #4]             @ 0201D364 0410d3e5
    strb     r1, [r0, #4]             @ 0201D368 0410c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D36C f04fbde8
    add      sp, sp, #0x10            @ 0201D370 10d08de2
    bx       lr                       @ 0201D374 1eff2fe1
loc_0201D378:
    ldr      r3, [pc, #0x2a4]         @ 0201D378 a4329fe5 | string "-nan"
    add      sp, sp, #0x4c            @ 0201D37C 4cd08de2
    ldrb     r2, [r3]                 @ 0201D380 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D384 0110d3e5
    strb     r2, [r0]                 @ 0201D388 0020c0e5
    strb     r1, [r0, #1]             @ 0201D38C 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D390 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D394 0310d3e5
    strb     r2, [r0, #2]             @ 0201D398 0220c0e5
    strb     r1, [r0, #3]             @ 0201D39C 0310c0e5
    ldrb     r1, [r3, #4]             @ 0201D3A0 0410d3e5
    strb     r1, [r0, #4]             @ 0201D3A4 0410c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D3A8 f04fbde8
    add      sp, sp, #0x10            @ 0201D3AC 10d08de2
    bx       lr                       @ 0201D3B0 1eff2fe1
loc_0201D3B4:
    cmp      r5, #0x41                @ 0201D3B4 410055e3
    sub      r0, r8, #4               @ 0201D3B8 040048e2
    bne      loc_0201D3F4             @ 0201D3BC 0c00001a
    ldr      r3, [pc, #0x260]         @ 0201D3C0 60329fe5 | ptr 0x0214BFF0
    add      sp, sp, #0x4c            @ 0201D3C4 4cd08de2
    ldrb     r2, [r3]                 @ 0201D3C8 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D3CC 0110d3e5
    strb     r2, [r0]                 @ 0201D3D0 0020c0e5
    strb     r1, [r0, #1]             @ 0201D3D4 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D3D8 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D3DC 0310d3e5
    strb     r2, [r0, #2]             @ 0201D3E0 0220c0e5
    strb     r1, [r0, #3]             @ 0201D3E4 0310c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D3E8 f04fbde8
    add      sp, sp, #0x10            @ 0201D3EC 10d08de2
    bx       lr                       @ 0201D3F0 1eff2fe1
loc_0201D3F4:
    ldr      r3, [pc, #0x230]         @ 0201D3F4 30329fe5 | ptr 0x0214BFF4
    add      sp, sp, #0x4c            @ 0201D3F8 4cd08de2
    ldrb     r2, [r3]                 @ 0201D3FC 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D400 0110d3e5
    strb     r2, [r0]                 @ 0201D404 0020c0e5
    strb     r1, [r0, #1]             @ 0201D408 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D40C 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D410 0310d3e5
    strb     r2, [r0, #2]             @ 0201D414 0220c0e5
    strb     r1, [r0, #3]             @ 0201D418 0310c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D41C f04fbde8
    add      sp, sp, #0x10            @ 0201D420 10d08de2
    bx       lr                       @ 0201D424 1eff2fe1
loc_0201D428:
    mov      r3, #0                   @ 0201D428 0030a0e3
    mov      r1, #1                   @ 0201D42C 0110a0e3
    mov      r0, #0x64                @ 0201D430 6400a0e3
    add      r7, sp, #0x70            @ 0201D434 70708de2
    strb     r1, [sp, #0x3c]          @ 0201D438 3c10cde5
    strb     r1, [sp, #0x3d]          @ 0201D43C 3d10cde5
    strb     r3, [sp, #0x3e]          @ 0201D440 3e30cde5
    strb     r3, [sp, #0x3f]          @ 0201D444 3f30cde5
    strb     r3, [sp, #0x40]          @ 0201D448 4030cde5
    str      r3, [sp, #0x44]          @ 0201D44C 44308de5
    str      r1, [sp, #0x48]          @ 0201D450 48108de5
    strb     r0, [sp, #0x41]          @ 0201D454 4100cde5

@ ======================================================================
@ sub_0201D458  [arm]  addr=0x0201D458 size=0x108  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201D458, sub_0201CC64, sub_0201D574, sub_0201D560
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201D458:
    .arm
    rsb      r1, r3, #7               @ 0201D458 071063e2
    ldrb     r2, [r7, r3]             @ 0201D45C 0320d7e7
    ldrb     r0, [r7, r1]             @ 0201D460 0100d7e7
    strb     r0, [r7, r3]             @ 0201D464 0300c7e7
    add      r3, r3, #1               @ 0201D468 013083e2
    strb     r2, [r7, r1]             @ 0201D46C 0120c7e7
    cmp      r3, #4                   @ 0201D470 040053e3
    blt      sub_0201D458             @ 0201D474 f7ffffba
    ldrb     r1, [sp, #0x71]          @ 0201D478 7110dde5
    ldrb     r2, [sp, #0x70]          @ 0201D47C 7020dde5
    ldr      r0, [pc, #0x1a8]         @ 0201D480 a8019fe5
    lsl      r1, r1, #0x11            @ 0201D484 8118a0e1
    orr      r1, r1, r2, lsl #25      @ 0201D488 821c81e1
    ands     r1, r0, r1, lsr #21      @ 0201D48C a11a10e0
    rsbne    r0, r0, #0x400           @ 0201D490 010b6012
    addne    sb, r1, r0               @ 0201D494 00908110
    add      r0, sp, #0x3c            @ 0201D498 3c008de2
    sub      r7, sp, #8               @ 0201D49C 08704de2
    ldm      r0, {r0, r1, r2, r3}     @ 0201D4A0 0f0090e8
    stm      r7, {r0, r1, r2, r3}     @ 0201D4A4 0f0087e8
    moveq    sb, #0                   @ 0201D4A8 0090a003
    mov      r0, sb                   @ 0201D4AC 0900a0e1
    mov      r1, r8                   @ 0201D4B0 0810a0e1
    ldm      r7, {r2, r3}             @ 0201D4B4 0c0097e8
    bl       sub_0201CC64             @ 0201D4B8 e9fdffeb
    cmp      r5, #0x61                @ 0201D4BC 610055e3
    sub      r7, r0, #1               @ 0201D4C0 017040e2
    moveq    r0, #0x70                @ 0201D4C4 7000a003
    movne    r0, #0x50                @ 0201D4C8 5000a013
    strb     r0, [r7]                 @ 0201D4CC 0000c7e5
    lsl      r0, r6, #2               @ 0201D4D0 0601a0e1
    mov      sb, r6                   @ 0201D4D4 0690a0e1
    cmp      r6, #1                   @ 0201D4D8 010056e3
    add      sl, r0, #0xb             @ 0201D4DC 0ba080e2
    add      lr, sp, #0x70            @ 0201D4E0 70e08de2
    blt      sub_0201D574             @ 0201D4E4 220000ba
    mov      r0, #0x30                @ 0201D4E8 3000a0e3
loc_0201D4EC:
    cmp      sl, #0x40                @ 0201D4EC 40005ae3
    bge      loc_0201D55C             @ 0201D4F0 190000aa
    ldrb     r1, [lr, sl, asr #3]     @ 0201D4F4 ca11dee7
    and      r2, sl, #7               @ 0201D4F8 07200ae2
    rsb      r3, r2, #7               @ 0201D4FC 073062e2
    asr      r2, r1, r3               @ 0201D500 5123a0e1
    sub      r1, sl, #4               @ 0201D504 04104ae2
    and      r8, r2, #0xff            @ 0201D508 ff8002e2
    bic      r1, r1, #7               @ 0201D50C 0710c1e3
    bic      r2, sl, #7               @ 0201D510 0720cae3
    add      ip, lr, sl, asr #3       @ 0201D514 cac18ee0
    cmp      r2, r1                   @ 0201D518 010052e1
    ldrbne   r1, [ip, #-1]            @ 0201D51C 01105c15
    lslne    r1, r1, #8               @ 0201D520 0114a011
    asrne    r1, r1, r3               @ 0201D524 5113a011
    andne    r1, r1, #0xff            @ 0201D528 ff100112
    orrne    r8, r8, r1               @ 0201D52C 01808811
    and      r1, r8, #0xf             @ 0201D530 0f1008e2
    cmp      r1, #0xa                 @ 0201D534 0a0051e3
    addlo    r1, r1, #0x30            @ 0201D538 30108132
    andlo    r8, r1, #0xff            @ 0201D53C ff800132
    blo      sub_0201D560             @ 0201D540 0600003a
    cmp      r5, #0x61                @ 0201D544 610055e3
    addeq    r1, r1, #0x57            @ 0201D548 57108102
    andeq    r8, r1, #0xff            @ 0201D54C ff800102
    addne    r1, r1, #0x37            @ 0201D550 37108112
    andne    r8, r1, #0xff            @ 0201D554 ff800112
    b        sub_0201D560             @ 0201D558 000000ea
loc_0201D55C:
    mov      r8, r0                   @ 0201D55C 0080a0e1

@ ======================================================================
@ sub_0201D560  [arm]  addr=0x0201D560 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201D560:
    .arm
    sub      sb, sb, #1               @ 0201D560 019049e2
    cmp      sb, #1                   @ 0201D564 010059e3
    strb     r8, [r7, #-1]!           @ 0201D568 018067e5
    sub      sl, sl, #4               @ 0201D56C 04a04ae2
    bge      loc_0201D4EC             @ 0201D570 ddffffaa

@ ======================================================================
@ sub_0201D574  [arm]  addr=0x0201D574 size=0xC0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020227CC, sub_020239BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201D574:
    .arm
    cmp      r6, #0                   @ 0201D574 000056e3
    cmpeq    fp, #0                   @ 0201D578 00005b03
    movne    r0, #0x2e                @ 0201D57C 2e00a013
    strbne   r0, [r7, #-1]!           @ 0201D580 01006715
    ldr      r0, [sp, #8]             @ 0201D584 08009de5
    ldr      r1, [sp, #0xc]           @ 0201D588 0c109de5
    bl       sub_020227CC             @ 0201D58C 8e1400eb
    mov      r2, r0                   @ 0201D590 0020a0e1
    mov      r0, #0                   @ 0201D594 0000a0e3
    mov      r3, r1                   @ 0201D598 0130a0e1
    mov      r1, r0                   @ 0201D59C 0010a0e1
    bl       sub_020239BC             @ 0201D5A0 051900eb
    movne    r0, #0x31                @ 0201D5A4 3100a013
    moveq    r0, #0x30                @ 0201D5A8 3000a003
    strb     r0, [r7, #-1]!           @ 0201D5AC 010067e5
    mov      r0, #0x78                @ 0201D5B0 7800a0e3
    cmp      r5, #0x61                @ 0201D5B4 610055e3
    movne    r0, #0x58                @ 0201D5B8 5800a013
    strb     r0, [r7, #-1]!           @ 0201D5BC 010067e5
    mov      r0, #0x30                @ 0201D5C0 3000a0e3
    strb     r0, [r7, #-1]!           @ 0201D5C4 010067e5
    ldrb     r0, [sp, #0x14]          @ 0201D5C8 1400dde5
    cmp      r0, #0                   @ 0201D5CC 000050e3
    movne    r0, #0x2d                @ 0201D5D0 2d00a013
    strbne   r0, [r7, #-1]!           @ 0201D5D4 01006715
    bne      loc_0201D5F8             @ 0201D5D8 0600001a
    cmp      r4, #1                   @ 0201D5DC 010054e3
    moveq    r0, #0x2b                @ 0201D5E0 2b00a003
    strbeq   r0, [r7, #-1]!           @ 0201D5E4 01006705
    beq      loc_0201D5F8             @ 0201D5E8 0200000a
    cmp      r4, #2                   @ 0201D5EC 020054e3
    moveq    r0, #0x20                @ 0201D5F0 2000a003
    strbeq   r0, [r7, #-1]!           @ 0201D5F4 01006705
loc_0201D5F8:
    mov      r0, r7                   @ 0201D5F8 0700a0e1
    add      sp, sp, #0x4c            @ 0201D5FC 4cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D600 f04fbde8
    add      sp, sp, #0x10            @ 0201D604 10d08de2
    bx       lr                       @ 0201D608 1eff2fe1
    .word    0x000001FD          @ 0201D60C
    .word    0x0214BFC8          @ 0201D610 | ptr to string "-INF"
    .word    0x0214BFD0          @ 0201D614 | ptr to string "-inf"
    .word    0x0214BFD8          @ 0201D618
    .word    0x0214BFDC          @ 0201D61C
    .word    0x0214BFE0          @ 0201D620 | ptr to string "-NAN"
    .word    0x0214BFE8          @ 0201D624 | ptr to string "-nan"
    .word    0x0214BFF0          @ 0201D628
    .word    0x0214BFF4          @ 0201D62C
    .word    0x000007FF          @ 0201D630

@ ======================================================================
@ sub_0201D634  [arm]  addr=0x0201D634 size=0x70  category=unknown
@   - Contains a loop
@   - Calls: sub_0201D6A4
@   - Called from 3 known site(s)
@ ======================================================================
sub_0201D634:
    .arm
    push     {r3, r4, r5, lr}         @ 0201D634 38402de9
    cmp      r1, #0                   @ 0201D638 000051e3
    mov      r2, #1                   @ 0201D63C 0120a0e3
    bge      loc_0201D65C             @ 0201D640 050000aa
loc_0201D644:
    mov      r1, #0x30                @ 0201D644 3010a0e3
    mov      r3, #0                   @ 0201D648 0030a0e3
    strb     r2, [r0, #4]             @ 0201D64C 0420c0e5
    strb     r1, [r0, #5]             @ 0201D650 0510c0e5
    strh     r3, [r0, #2]             @ 0201D654 b230c0e1
    pop      {r3, r4, r5, pc}         @ 0201D658 3880bde8
loc_0201D65C:
    ldrb     r4, [r0, #4]             @ 0201D65C 0440d0e5
    cmp      r1, r4                   @ 0201D660 040051e1
    popge    {r3, r4, r5, pc}         @ 0201D664 3880bda8
    add      lr, r0, #5               @ 0201D668 05e080e2
    add      r3, lr, r1               @ 0201D66C 01308ee0
    add      r3, r3, #1               @ 0201D670 013083e2
    ldrb     ip, [r3, #-1]!           @ 0201D674 01c073e5
    sub      ip, ip, #0x30            @ 0201D678 30c04ce2
    and      ip, ip, #0xff            @ 0201D67C ffc00ce2
    cmp      ip, #5                   @ 0201D680 05005ce3
    bne      loc_0201D6B8             @ 0201D684 0b00001a
    add      r4, lr, r4               @ 0201D688 04408ee0
loc_0201D68C:
    sub      r4, r4, #1               @ 0201D68C 014044e2
    cmp      r4, r3                   @ 0201D690 030054e1
    bls      sub_0201D6A4             @ 0201D694 0200009a
    ldrb     ip, [r4]                 @ 0201D698 00c0d4e5
    cmp      ip, #0x30                @ 0201D69C 30005ce3
    beq      loc_0201D68C             @ 0201D6A0 f9ffff0a

@ ======================================================================
@ sub_0201D6A4  [arm]  addr=0x0201D6A4 size=0xA8  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201D6A4:
    .arm
    cmp      r4, r3                   @ 0201D6A4 030054e1
    ldrbeq   ip, [r3, #-1]            @ 0201D6A8 01c05305
    andeq    r5, ip, #1               @ 0201D6AC 01500c02
    movne    r5, #1                   @ 0201D6B0 0150a013
    b        loc_0201D6C0             @ 0201D6B4 010000ea
loc_0201D6B8:
    movhi    r5, r2                   @ 0201D6B8 0250a081
    movls    r5, #0                   @ 0201D6BC 0050a093
loc_0201D6C0:
    cmp      r1, #0                   @ 0201D6C0 000051e3
    beq      loc_0201D714             @ 0201D6C4 1200000a
    mov      ip, #0                   @ 0201D6C8 00c0a0e3
loc_0201D6CC:
    ldrb     lr, [r3, #-1]!           @ 0201D6CC 01e073e5
    sub      lr, lr, #0x30            @ 0201D6D0 30e04ee2
    add      lr, lr, r5               @ 0201D6D4 05e08ee0
    and      r4, lr, #0xff            @ 0201D6D8 ff400ee2
    mov      r5, r2                   @ 0201D6DC 0250a0e1
    cmp      r4, #9                   @ 0201D6E0 090054e3
    movls    r5, ip                   @ 0201D6E4 0c50a091
    cmp      r5, #0                   @ 0201D6E8 000055e3
    bne      loc_0201D6F8             @ 0201D6EC 0100001a
    cmp      r4, #0                   @ 0201D6F0 000054e3
    bne      loc_0201D700             @ 0201D6F4 0100001a
loc_0201D6F8:
    sub      r1, r1, #1               @ 0201D6F8 011041e2
    b        loc_0201D70C             @ 0201D6FC 020000ea
loc_0201D700:
    add      ip, r4, #0x30            @ 0201D700 30c084e2
    strb     ip, [r3]                 @ 0201D704 00c0c3e5
    b        loc_0201D714             @ 0201D708 010000ea
loc_0201D70C:
    cmp      r1, #0                   @ 0201D70C 000051e3
    bne      loc_0201D6CC             @ 0201D710 edffff1a
loc_0201D714:
    cmp      r5, #0                   @ 0201D714 000055e3
    beq      loc_0201D738             @ 0201D718 0600000a
    ldrsh    r3, [r0, #2]             @ 0201D71C f230d0e1
    mov      r1, #0x31                @ 0201D720 3110a0e3
    strb     r2, [r0, #4]             @ 0201D724 0420c0e5
    add      r3, r3, #1               @ 0201D728 013083e2
    strb     r1, [r0, #5]             @ 0201D72C 0510c0e5
    strh     r3, [r0, #2]             @ 0201D730 b230c0e1
    pop      {r3, r4, r5, pc}         @ 0201D734 3880bde8
loc_0201D738:
    cmp      r1, #0                   @ 0201D738 000051e3
    beq      loc_0201D644             @ 0201D73C c0ffff0a
    strb     r1, [r0, #4]             @ 0201D740 0410c0e5
    pop      {r3, r4, r5, pc}         @ 0201D744 3880bde8
    .word    0xE92D000F          @ 0201D748

@ ======================================================================
@ sub_0201D74C  [arm]  addr=0x0201D74C size=0xA8  category=unknown
@   - Contains a loop
@   - Calls: sub_02020F4C, sub_0201D7F4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201D74C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D74C f04f2de9
    sub      sp, sp, #0x2c            @ 0201D750 2cd04de2
    ldr      r7, [sp, #0x68]          @ 0201D754 68709de5
    ldr      r3, [pc, #0x6cc]         @ 0201D758 cc369fe5
    ldrb     r6, [sp, #0x61]          @ 0201D75C 6160dde5
    ldrb     r5, [sp, #0x5f]          @ 0201D760 5f50dde5
    ldrb     r4, [sp, #0x5d]          @ 0201D764 5d40dde5
    cmp      r7, r3                   @ 0201D768 030057e1
    mov      r8, r0                   @ 0201D76C 0080a0e1
    mov      ip, #0                   @ 0201D770 00c0a0e3
    mov      fp, r1                   @ 0201D774 01b0a0e1
    mov      sb, r2                   @ 0201D778 0290a0e1
    addgt    sp, sp, #0x2c            @ 0201D77C 2cd08dc2
    movgt    r0, ip                   @ 0201D780 0c00a0c1
    popgt    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D784 f04fbdc8
    addgt    sp, sp, #0x10            @ 0201D788 10d08dc2
    bxgt     lr                       @ 0201D78C 1eff2fc1
    mov      sl, #0x20                @ 0201D790 20a0a0e3
    add      r0, sp, #0               @ 0201D794 00008de2
    add      r3, sp, #4               @ 0201D798 04308de2
    mov      r1, r8                   @ 0201D79C 0810a0e1
    mov      r2, fp                   @ 0201D7A0 0b20a0e1
    strb     ip, [sp]                 @ 0201D7A4 00c0cde5
    strh     sl, [sp, #2]             @ 0201D7A8 b2a0cde1
    bl       sub_02020F4C             @ 0201D7AC e60d00eb
    ldrb     r0, [sp, #8]             @ 0201D7B0 0800dde5
    add      r1, sp, #9               @ 0201D7B4 09108de2
    add      r1, r1, r0               @ 0201D7B8 001081e0
    mov      r0, #0                   @ 0201D7BC 0000a0e3
    b        loc_0201D7DC             @ 0201D7C0 050000ea
loc_0201D7C4:
    ldrb     r3, [sp, #8]             @ 0201D7C4 0830dde5
    ldrsh    r2, [sp, #6]             @ 0201D7C8 f620dde1
    sub      r3, r3, #1               @ 0201D7CC 013043e2
    add      r2, r2, #1               @ 0201D7D0 012082e2
    strb     r3, [sp, #8]             @ 0201D7D4 0830cde5
    strh     r2, [sp, #6]             @ 0201D7D8 b620cde1
loc_0201D7DC:
    ldrb     r2, [sp, #8]             @ 0201D7DC 0820dde5
    cmp      r2, #1                   @ 0201D7E0 010052e3
    bls      sub_0201D7F4             @ 0201D7E4 0200009a
    ldrb     r2, [r1, #-1]!           @ 0201D7E8 012071e5
    cmp      r2, #0x30                @ 0201D7EC 300052e3
    beq      loc_0201D7C4             @ 0201D7F0 f3ffff0a

@ ======================================================================
@ sub_0201D7F4  [arm]  addr=0x0201D7F4 size=0x324  category=unknown
@   - References strings: "-INF" | "-inf" | "-NAN"
@   - Calls: sub_02023894, sub_0201DE18, sub_0201DB18, sub_0201D634
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201D7F4:
    .arm
    ldrb     r1, [sp, #9]             @ 0201D7F4 0910dde5
    mov      sl, #0x30                @ 0201D7F8 30a0a0e3
    cmp      r1, #0x30                @ 0201D7FC 300051e3
    beq      loc_0201D818             @ 0201D800 0400000a
    cmp      r1, #0x49                @ 0201D804 490051e3
    beq      loc_0201D820             @ 0201D808 0400000a
    cmp      r1, #0x4e                @ 0201D80C 4e0051e3
    beq      loc_0201D960             @ 0201D810 5200000a
    b        loc_0201DA94             @ 0201D814 9e0000ea
loc_0201D818:
    strh     r0, [sp, #6]             @ 0201D818 b600cde1
    b        loc_0201DA94             @ 0201D81C 9c0000ea
loc_0201D820:
    mov      r2, #0                   @ 0201D820 0020a0e3
    mov      r0, r8                   @ 0201D824 0800a0e1
    mov      r1, fp                   @ 0201D828 0b10a0e1
    mov      r3, r2                   @ 0201D82C 0230a0e1
    bl       sub_02023894             @ 0201D830 171800eb
    bhs      loc_0201D8D4             @ 0201D834 2600002a
    cmp      r6, #0x80                @ 0201D838 800056e3
    movhs    r1, #0                   @ 0201D83C 0010a023
    ldrlo    r1, [pc, #0x5e8]         @ 0201D840 e8159f35 | ptr 0x0211BE08
    lsllo    r2, r6, #1               @ 0201D844 8620a031
    ldrhlo   r1, [r1, r2]             @ 0201D848 b2109131
    sub      r0, sb, #5               @ 0201D84C 050049e2
    andlo    r1, r1, #0x200           @ 0201D850 021c0132
    cmp      r1, #0                   @ 0201D854 000051e3
    beq      loc_0201D898             @ 0201D858 0e00000a
    ldr      r3, [pc, #0x5d0]         @ 0201D85C d0359fe5 | string "-INF"
    add      sp, sp, #0x2c            @ 0201D860 2cd08de2
    ldrb     r2, [r3]                 @ 0201D864 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D868 0110d3e5
    strb     r2, [r0]                 @ 0201D86C 0020c0e5
    strb     r1, [r0, #1]             @ 0201D870 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D874 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D878 0310d3e5
    strb     r2, [r0, #2]             @ 0201D87C 0220c0e5
    strb     r1, [r0, #3]             @ 0201D880 0310c0e5
    ldrb     r1, [r3, #4]             @ 0201D884 0410d3e5
    strb     r1, [r0, #4]             @ 0201D888 0410c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D88C f04fbde8
    add      sp, sp, #0x10            @ 0201D890 10d08de2
    bx       lr                       @ 0201D894 1eff2fe1
loc_0201D898:
    ldr      r3, [pc, #0x598]         @ 0201D898 98359fe5 | string "-inf"
    add      sp, sp, #0x2c            @ 0201D89C 2cd08de2
    ldrb     r2, [r3]                 @ 0201D8A0 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D8A4 0110d3e5
    strb     r2, [r0]                 @ 0201D8A8 0020c0e5
    strb     r1, [r0, #1]             @ 0201D8AC 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D8B0 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D8B4 0310d3e5
    strb     r2, [r0, #2]             @ 0201D8B8 0220c0e5
    strb     r1, [r0, #3]             @ 0201D8BC 0310c0e5
    ldrb     r1, [r3, #4]             @ 0201D8C0 0410d3e5
    strb     r1, [r0, #4]             @ 0201D8C4 0410c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D8C8 f04fbde8
    add      sp, sp, #0x10            @ 0201D8CC 10d08de2
    bx       lr                       @ 0201D8D0 1eff2fe1
loc_0201D8D4:
    cmp      r6, #0x80                @ 0201D8D4 800056e3
    movhs    r1, #0                   @ 0201D8D8 0010a023
    ldrlo    r1, [pc, #0x54c]         @ 0201D8DC 4c159f35 | ptr 0x0211BE08
    lsllo    r2, r6, #1               @ 0201D8E0 8620a031
    ldrhlo   r1, [r1, r2]             @ 0201D8E4 b2109131
    sub      r0, sb, #4               @ 0201D8E8 040049e2
    andlo    r1, r1, #0x200           @ 0201D8EC 021c0132
    cmp      r1, #0                   @ 0201D8F0 000051e3
    beq      loc_0201D92C             @ 0201D8F4 0c00000a
    ldr      r3, [pc, #0x53c]         @ 0201D8F8 3c359fe5 | ptr 0x0214BFD8
    add      sp, sp, #0x2c            @ 0201D8FC 2cd08de2
    ldrb     r2, [r3]                 @ 0201D900 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D904 0110d3e5
    strb     r2, [r0]                 @ 0201D908 0020c0e5
    strb     r1, [r0, #1]             @ 0201D90C 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D910 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D914 0310d3e5
    strb     r2, [r0, #2]             @ 0201D918 0220c0e5
    strb     r1, [r0, #3]             @ 0201D91C 0310c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D920 f04fbde8
    add      sp, sp, #0x10            @ 0201D924 10d08de2
    bx       lr                       @ 0201D928 1eff2fe1
loc_0201D92C:
    ldr      r3, [pc, #0x50c]         @ 0201D92C 0c359fe5 | ptr 0x0214BFDC
    add      sp, sp, #0x2c            @ 0201D930 2cd08de2
    ldrb     r2, [r3]                 @ 0201D934 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D938 0110d3e5
    strb     r2, [r0]                 @ 0201D93C 0020c0e5
    strb     r1, [r0, #1]             @ 0201D940 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D944 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D948 0310d3e5
    strb     r2, [r0, #2]             @ 0201D94C 0220c0e5
    strb     r1, [r0, #3]             @ 0201D950 0310c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D954 f04fbde8
    add      sp, sp, #0x10            @ 0201D958 10d08de2
    bx       lr                       @ 0201D95C 1eff2fe1
loc_0201D960:
    ldrb     r0, [sp, #4]             @ 0201D960 0400dde5
    cmp      r0, #0                   @ 0201D964 000050e3
    beq      loc_0201DA08             @ 0201D968 2600000a
    cmp      r6, #0x80                @ 0201D96C 800056e3
    movhs    r1, #0                   @ 0201D970 0010a023
    ldrlo    r1, [pc, #0x4b4]         @ 0201D974 b4149f35 | ptr 0x0211BE08
    lsllo    r2, r6, #1               @ 0201D978 8620a031
    ldrhlo   r1, [r1, r2]             @ 0201D97C b2109131
    sub      r0, sb, #5               @ 0201D980 050049e2
    andlo    r1, r1, #0x200           @ 0201D984 021c0132
    cmp      r1, #0                   @ 0201D988 000051e3
    beq      loc_0201D9CC             @ 0201D98C 0e00000a
    ldr      r3, [pc, #0x4ac]         @ 0201D990 ac349fe5 | string "-NAN"
    add      sp, sp, #0x2c            @ 0201D994 2cd08de2
    ldrb     r2, [r3]                 @ 0201D998 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D99C 0110d3e5
    strb     r2, [r0]                 @ 0201D9A0 0020c0e5
    strb     r1, [r0, #1]             @ 0201D9A4 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D9A8 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D9AC 0310d3e5
    strb     r2, [r0, #2]             @ 0201D9B0 0220c0e5
    strb     r1, [r0, #3]             @ 0201D9B4 0310c0e5
    ldrb     r1, [r3, #4]             @ 0201D9B8 0410d3e5
    strb     r1, [r0, #4]             @ 0201D9BC 0410c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D9C0 f04fbde8
    add      sp, sp, #0x10            @ 0201D9C4 10d08de2
    bx       lr                       @ 0201D9C8 1eff2fe1
loc_0201D9CC:
    ldr      r3, [pc, #0x474]         @ 0201D9CC 74349fe5 | string "-nan"
    add      sp, sp, #0x2c            @ 0201D9D0 2cd08de2
    ldrb     r2, [r3]                 @ 0201D9D4 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201D9D8 0110d3e5
    strb     r2, [r0]                 @ 0201D9DC 0020c0e5
    strb     r1, [r0, #1]             @ 0201D9E0 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201D9E4 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201D9E8 0310d3e5
    strb     r2, [r0, #2]             @ 0201D9EC 0220c0e5
    strb     r1, [r0, #3]             @ 0201D9F0 0310c0e5
    ldrb     r1, [r3, #4]             @ 0201D9F4 0410d3e5
    strb     r1, [r0, #4]             @ 0201D9F8 0410c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201D9FC f04fbde8
    add      sp, sp, #0x10            @ 0201DA00 10d08de2
    bx       lr                       @ 0201DA04 1eff2fe1
loc_0201DA08:
    cmp      r6, #0x80                @ 0201DA08 800056e3
    movhs    r1, #0                   @ 0201DA0C 0010a023
    ldrlo    r1, [pc, #0x418]         @ 0201DA10 18149f35 | ptr 0x0211BE08
    lsllo    r2, r6, #1               @ 0201DA14 8620a031
    ldrhlo   r1, [r1, r2]             @ 0201DA18 b2109131
    sub      r0, sb, #4               @ 0201DA1C 040049e2
    andlo    r1, r1, #0x200           @ 0201DA20 021c0132
    cmp      r1, #0                   @ 0201DA24 000051e3
    beq      loc_0201DA60             @ 0201DA28 0c00000a
    ldr      r3, [pc, #0x418]         @ 0201DA2C 18349fe5 | ptr 0x0214BFF0
    add      sp, sp, #0x2c            @ 0201DA30 2cd08de2
    ldrb     r2, [r3]                 @ 0201DA34 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201DA38 0110d3e5
    strb     r2, [r0]                 @ 0201DA3C 0020c0e5
    strb     r1, [r0, #1]             @ 0201DA40 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201DA44 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201DA48 0310d3e5
    strb     r2, [r0, #2]             @ 0201DA4C 0220c0e5
    strb     r1, [r0, #3]             @ 0201DA50 0310c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201DA54 f04fbde8
    add      sp, sp, #0x10            @ 0201DA58 10d08de2
    bx       lr                       @ 0201DA5C 1eff2fe1
loc_0201DA60:
    ldr      r3, [pc, #0x3e8]         @ 0201DA60 e8339fe5 | ptr 0x0214BFF4
    add      sp, sp, #0x2c            @ 0201DA64 2cd08de2
    ldrb     r2, [r3]                 @ 0201DA68 0020d3e5
    ldrb     r1, [r3, #1]             @ 0201DA6C 0110d3e5
    strb     r2, [r0]                 @ 0201DA70 0020c0e5
    strb     r1, [r0, #1]             @ 0201DA74 0110c0e5
    ldrb     r2, [r3, #2]             @ 0201DA78 0220d3e5
    ldrb     r1, [r3, #3]             @ 0201DA7C 0310d3e5
    strb     r2, [r0, #2]             @ 0201DA80 0220c0e5
    strb     r1, [r0, #3]             @ 0201DA84 0310c0e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201DA88 f04fbde8
    add      sp, sp, #0x10            @ 0201DA8C 10d08de2
    bx       lr                       @ 0201DA90 1eff2fe1
loc_0201DA94:
    ldrb     r1, [sp, #8]             @ 0201DA94 0810dde5
    ldrsh    r2, [sp, #6]             @ 0201DA98 f620dde1
    sub      r8, sb, #1               @ 0201DA9C 018049e2
    sub      r1, r1, #1               @ 0201DAA0 011041e2
    lsl      r1, r1, #0x10            @ 0201DAA4 0118a0e1
    add      r1, r2, r1, asr #16      @ 0201DAA8 411882e0
    strh     r1, [sp, #6]             @ 0201DAAC b610cde1
    strb     r0, [r8]                 @ 0201DAB0 0000c8e5
    cmp      r6, #0x65                @ 0201DAB4 650056e3
    bgt      loc_0201DAE8             @ 0201DAB8 0a0000ca
    bge      loc_0201DB70             @ 0201DABC 2b0000aa
    cmp      r6, #0x47                @ 0201DAC0 470056e3
    bgt      sub_0201DE18             @ 0201DAC4 d30000ca
    cmp      r6, #0x45                @ 0201DAC8 450056e3
    blt      sub_0201DE18             @ 0201DACC d10000ba
    beq      loc_0201DB70             @ 0201DAD0 2600000a
    cmp      r6, #0x46                @ 0201DAD4 460056e3
    beq      loc_0201DCAC             @ 0201DAD8 7300000a
    cmp      r6, #0x47                @ 0201DADC 470056e3
    beq      loc_0201DB00             @ 0201DAE0 0600000a
    b        sub_0201DE18             @ 0201DAE4 cb0000ea
loc_0201DAE8:
    cmp      r6, #0x66                @ 0201DAE8 660056e3
    bgt      loc_0201DAF8             @ 0201DAEC 010000ca
    beq      loc_0201DCAC             @ 0201DAF0 6d00000a
    b        sub_0201DE18             @ 0201DAF4 c70000ea
loc_0201DAF8:
    cmp      r6, #0x67                @ 0201DAF8 670056e3
    bne      sub_0201DE18             @ 0201DAFC c500001a
loc_0201DB00:
    ldrb     r0, [sp, #8]             @ 0201DB00 0800dde5
    cmp      r0, r7                   @ 0201DB04 070050e1
    ble      sub_0201DB18             @ 0201DB08 020000da
    add      r0, sp, #4               @ 0201DB0C 04008de2
    mov      r1, r7                   @ 0201DB10 0710a0e1
    bl       sub_0201D634             @ 0201DB14 c6feffeb

@ ======================================================================
@ sub_0201DB18  [arm]  addr=0x0201DB18 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201DB2C, sub_0201DB4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DB18:
    .arm
    ldrsh    r0, [sp, #6]             @ 0201DB18 f600dde1
    cmn      r0, #4                   @ 0201DB1C 040070e3
    blt      sub_0201DB2C             @ 0201DB20 010000ba
    cmp      r0, r7                   @ 0201DB24 070050e1
    blt      sub_0201DB4C             @ 0201DB28 070000ba

@ ======================================================================
@ sub_0201DB2C  [arm]  addr=0x0201DB2C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DB2C:
    .arm
    cmp      r5, #0                   @ 0201DB2C 000055e3
    ldrbeq   r0, [sp, #8]             @ 0201DB30 0800dd05
    subne    r7, r7, #1               @ 0201DB34 01704712
    subeq    r7, r0, #1               @ 0201DB38 01704002
    cmp      r6, #0x67                @ 0201DB3C 670056e3
    moveq    r6, #0x65                @ 0201DB40 6560a003
    movne    r6, #0x45                @ 0201DB44 4560a013
    b        loc_0201DB70             @ 0201DB48 080000ea

@ ======================================================================
@ sub_0201DB4C  [arm]  addr=0x0201DB4C size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201DB88, sub_0201D634
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DB4C:
    .arm
    cmp      r5, #0                   @ 0201DB4C 000055e3
    addne    r0, r0, #1               @ 0201DB50 01008012
    subne    r7, r7, r0               @ 0201DB54 00704710
    bne      loc_0201DCAC             @ 0201DB58 5300001a
    ldrb     r1, [sp, #8]             @ 0201DB5C 0810dde5
    add      r0, r0, #1               @ 0201DB60 010080e2
    subs     r7, r1, r0               @ 0201DB64 007051e0
    movmi    r7, #0                   @ 0201DB68 0070a043
    b        loc_0201DCAC             @ 0201DB6C 4e0000ea
loc_0201DB70:
    ldrb     r0, [sp, #8]             @ 0201DB70 0800dde5
    add      r1, r7, #1               @ 0201DB74 011087e2
    cmp      r0, r1                   @ 0201DB78 010050e1
    ble      sub_0201DB88             @ 0201DB7C 010000da
    add      r0, sp, #4               @ 0201DB80 04008de2
    bl       sub_0201D634             @ 0201DB84 aafeffeb

@ ======================================================================
@ sub_0201DB88  [arm]  addr=0x0201DB88 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DB88:
    .arm
    ldrsh    lr, [sp, #6]             @ 0201DB88 f6e0dde1
    mov      fp, #0x2b                @ 0201DB8C 2bb0a0e3
    mov      sl, #0                   @ 0201DB90 00a0a0e3
    cmp      lr, #0                   @ 0201DB94 00005ee3
    rsblt    lr, lr, #0               @ 0201DB98 00e06eb2
    movlt    fp, #0x2d                @ 0201DB9C 2db0a0b3
    ldr      r3, [pc, #0x2ac]         @ 0201DBA0 ac329fe5
    mov      r0, #0xa                 @ 0201DBA4 0a00a0e3
    b        loc_0201DBDC             @ 0201DBA8 0b0000ea

@ ======================================================================
@ sub_0201DBAC  [arm]  addr=0x0201DBAC size=0x140  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0201DBAC, sub_0201DCEC, sub_0201D634
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DBAC:
    .arm
    lsr      r1, lr, #0x1f            @ 0201DBAC ae1fa0e1
    smull    r2, ip, r3, lr           @ 0201DBB0 932ecce0
    add      ip, r1, ip, asr #2       @ 0201DBB4 4cc181e0
    smull    r1, r2, r0, ip           @ 0201DBB8 901cc2e0
    sub      ip, lr, r1               @ 0201DBBC 01c04ee0
    add      r1, ip, #0x30            @ 0201DBC0 30108ce2
    strb     r1, [r8, #-1]!           @ 0201DBC4 011068e5
    mov      r2, lr                   @ 0201DBC8 0e20a0e1
    smull    r1, lr, r3, r2           @ 0201DBCC 9312cee0
    lsr      r1, r2, #0x1f            @ 0201DBD0 a21fa0e1
    add      lr, r1, lr, asr #2       @ 0201DBD4 4ee181e0
    add      sl, sl, #1               @ 0201DBD8 01a08ae2
loc_0201DBDC:
    cmp      lr, #0                   @ 0201DBDC 00005ee3
    bne      sub_0201DBAC             @ 0201DBE0 f1ffff1a
    cmp      sl, #2                   @ 0201DBE4 02005ae3
    blt      sub_0201DBAC             @ 0201DBE8 efffffba
    strb     fp, [r8, #-1]            @ 0201DBEC 01b048e5
    strb     r6, [r8, #-2]!           @ 0201DBF0 026068e5
    sub      r1, sb, r8               @ 0201DBF4 081049e0
    ldr      r0, [pc, #0x22c]         @ 0201DBF8 2c029fe5
    add      r1, r7, r1               @ 0201DBFC 011087e0
    cmp      r1, r0                   @ 0201DC00 000051e1
    mov      r0, #0x30                @ 0201DC04 3000a0e3
    addgt    sp, sp, #0x2c            @ 0201DC08 2cd08dc2
    movgt    r0, #0                   @ 0201DC0C 0000a0c3
    popgt    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201DC10 f04fbdc8
    addgt    sp, sp, #0x10            @ 0201DC14 10d08dc2
    bxgt     lr                       @ 0201DC18 1eff2fc1
    ldrb     r2, [sp, #8]             @ 0201DC1C 0820dde5
    add      r1, r7, #1               @ 0201DC20 011087e2
    cmp      r2, r1                   @ 0201DC24 010052e1
    bge      loc_0201DC48             @ 0201DC28 060000aa
    add      r1, r7, #2               @ 0201DC2C 021087e2
    sub      r1, r1, r2               @ 0201DC30 021041e0
    subs     r1, r1, #1               @ 0201DC34 011051e2
    beq      loc_0201DC48             @ 0201DC38 0200000a
loc_0201DC3C:
    strb     r0, [r8, #-1]!           @ 0201DC3C 010068e5
    subs     r1, r1, #1               @ 0201DC40 011051e2
    bne      loc_0201DC3C             @ 0201DC44 fcffff1a
loc_0201DC48:
    ldrb     r1, [sp, #8]             @ 0201DC48 0810dde5
    add      r0, sp, #9               @ 0201DC4C 09008de2
    add      r2, r0, r1               @ 0201DC50 012080e0
    subs     r1, r1, #1               @ 0201DC54 011051e2
    beq      loc_0201DC6C             @ 0201DC58 0300000a
loc_0201DC5C:
    ldrb     r0, [r2, #-1]!           @ 0201DC5C 010072e5
    subs     r1, r1, #1               @ 0201DC60 011051e2
    strb     r0, [r8, #-1]!           @ 0201DC64 010068e5
    bne      loc_0201DC5C             @ 0201DC68 fbffff1a
loc_0201DC6C:
    cmp      r7, #0                   @ 0201DC6C 000057e3
    cmpeq    r5, #0                   @ 0201DC70 00005503
    movne    r0, #0x2e                @ 0201DC74 2e00a013
    strbne   r0, [r8, #-1]!           @ 0201DC78 01006815
    ldrb     r0, [sp, #9]             @ 0201DC7C 0900dde5
    strb     r0, [r8, #-1]!           @ 0201DC80 010068e5
    ldrb     r0, [sp, #4]             @ 0201DC84 0400dde5
    cmp      r0, #0                   @ 0201DC88 000050e3
    movne    r0, #0x2d                @ 0201DC8C 2d00a013
    strbne   r0, [r8, #-1]!           @ 0201DC90 01006815
    bne      sub_0201DE18             @ 0201DC94 5f00001a
    cmp      r4, #1                   @ 0201DC98 010054e3
    moveq    r0, #0x2b                @ 0201DC9C 2b00a003
    strbeq   r0, [r8, #-1]!           @ 0201DCA0 01006805
    beq      sub_0201DE18             @ 0201DCA4 5b00000a
    b        loc_0201DE0C             @ 0201DCA8 570000ea
loc_0201DCAC:
    ldrsh    r3, [sp, #6]             @ 0201DCAC f630dde1
    ldrb     r2, [sp, #8]             @ 0201DCB0 0820dde5
    sub      r0, r2, r3               @ 0201DCB4 030042e0
    subs     r1, r0, #1               @ 0201DCB8 011050e2
    movmi    r1, #0                   @ 0201DCBC 0010a043
    cmp      r1, r7                   @ 0201DCC0 070051e1
    ble      sub_0201DCEC             @ 0201DCC4 080000da
    sub      r1, r1, r7               @ 0201DCC8 071041e0
    add      r0, sp, #4               @ 0201DCCC 04008de2
    sub      r1, r2, r1               @ 0201DCD0 011042e0
    bl       sub_0201D634             @ 0201DCD4 56feffeb
    ldrsh    r3, [sp, #6]             @ 0201DCD8 f630dde1
    ldrb     r2, [sp, #8]             @ 0201DCDC 0820dde5
    sub      r0, r2, r3               @ 0201DCE0 030042e0
    subs     r1, r0, #1               @ 0201DCE4 011050e2
    movmi    r1, #0                   @ 0201DCE8 0010a043

@ ======================================================================
@ sub_0201DCEC  [arm]  addr=0x0201DCEC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0201DD3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DCEC:
    .arm
    adds     r0, r3, #1               @ 0201DCEC 010093e2
    movmi    r0, #0                   @ 0201DCF0 0000a043
    ldr      r3, [pc, #0x130]         @ 0201DCF4 30319fe5
    add      r6, r0, r1               @ 0201DCF8 016080e0
    cmp      r6, r3                   @ 0201DCFC 030056e1
    addgt    sp, sp, #0x2c            @ 0201DD00 2cd08dc2
    movgt    r0, #0                   @ 0201DD04 0000a0c3
    popgt    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201DD08 f04fbdc8
    addgt    sp, sp, #0x10            @ 0201DD0C 10d08dc2
    bxgt     lr                       @ 0201DD10 1eff2fc1
    add      r3, sp, #9               @ 0201DD14 09308de2
    sub      r6, r7, r1               @ 0201DD18 016047e0
    add      r2, r3, r2               @ 0201DD1C 022083e0
    cmp      r6, #0                   @ 0201DD20 000056e3
    mov      r3, #0                   @ 0201DD24 0030a0e3
    ble      thunk_0201DD3C           @ 0201DD28 030000da

@ ======================================================================
@ sub_0201DD2C  [arm]  addr=0x0201DD2C size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201DD2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DD2C:
    .arm
    add      r3, r3, #1               @ 0201DD2C 013083e2
    cmp      r3, r6                   @ 0201DD30 060053e1
    strb     sl, [r8, #-1]!           @ 0201DD34 01a068e5
    blt      sub_0201DD2C             @ 0201DD38 fbffffba

@ ======================================================================
@ thunk_0201DD3C  [arm]  addr=0x0201DD3C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0201DD3C:
    .arm
    mov      r3, #0x30                @ 0201DD3C 3030a0e3
    mov      sb, #0                   @ 0201DD40 0090a0e3
    b        loc_0201DD54             @ 0201DD44 020000ea

@ ======================================================================
@ sub_0201DD48  [arm]  addr=0x0201DD48 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201DD48
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DD48:
    .arm
    ldrb     r6, [r2, #-1]!           @ 0201DD48 016072e5
    add      sb, sb, #1               @ 0201DD4C 019089e2
    strb     r6, [r8, #-1]!           @ 0201DD50 016068e5
loc_0201DD54:
    cmp      sb, r1                   @ 0201DD54 010059e1
    bge      loc_0201DD68             @ 0201DD58 020000aa
    ldrb     r6, [sp, #8]             @ 0201DD5C 0860dde5
    cmp      sb, r6                   @ 0201DD60 060059e1
    blt      sub_0201DD48             @ 0201DD64 f7ffffba
loc_0201DD68:
    cmp      sb, r1                   @ 0201DD68 010059e1
    bge      loc_0201DD80             @ 0201DD6C 030000aa

@ ======================================================================
@ sub_0201DD70  [arm]  addr=0x0201DD70 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201DD70, sub_0201DDC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DD70:
    .arm
    add      sb, sb, #1               @ 0201DD70 019089e2
    cmp      sb, r1                   @ 0201DD74 010059e1
    strb     r3, [r8, #-1]!           @ 0201DD78 013068e5
    blt      sub_0201DD70             @ 0201DD7C fbffffba
loc_0201DD80:
    cmp      r7, #0                   @ 0201DD80 000057e3
    cmpeq    r5, #0                   @ 0201DD84 00005503
    movne    r1, #0x2e                @ 0201DD88 2e10a013
    strbne   r1, [r8, #-1]!           @ 0201DD8C 01106815
    cmp      r0, #0                   @ 0201DD90 000050e3
    beq      loc_0201DDE4             @ 0201DD94 1200000a
    ldrb     r1, [sp, #8]             @ 0201DD98 0810dde5
    mov      r5, #0                   @ 0201DD9C 0050a0e3
    sub      r1, r0, r1               @ 0201DDA0 011040e0
    cmp      r1, #0                   @ 0201DDA4 000051e3
    ble      sub_0201DDC4             @ 0201DDA8 050000da

@ ======================================================================
@ sub_0201DDAC  [arm]  addr=0x0201DDAC size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201DDAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DDAC:
    .arm
    strb     r3, [r8, #-1]!           @ 0201DDAC 013068e5
    ldrb     r1, [sp, #8]             @ 0201DDB0 0810dde5
    add      r5, r5, #1               @ 0201DDB4 015085e2
    sub      r1, r0, r1               @ 0201DDB8 011040e0
    cmp      r5, r1                   @ 0201DDBC 010055e1
    blt      sub_0201DDAC             @ 0201DDC0 f9ffffba

@ ======================================================================
@ sub_0201DDC4  [arm]  addr=0x0201DDC4 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DDC4:
    .arm
    cmp      r5, r0                   @ 0201DDC4 000055e1
    bge      loc_0201DDE8             @ 0201DDC8 060000aa

@ ======================================================================
@ sub_0201DDCC  [arm]  addr=0x0201DDCC size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201DDCC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DDCC:
    .arm
    ldrb     r1, [r2, #-1]!           @ 0201DDCC 011072e5
    add      r5, r5, #1               @ 0201DDD0 015085e2
    cmp      r5, r0                   @ 0201DDD4 000055e1
    strb     r1, [r8, #-1]!           @ 0201DDD8 011068e5
    blt      sub_0201DDCC             @ 0201DDDC faffffba
    b        loc_0201DDE8             @ 0201DDE0 000000ea
loc_0201DDE4:
    strb     r3, [r8, #-1]!           @ 0201DDE4 013068e5
loc_0201DDE8:
    ldrb     r0, [sp, #4]             @ 0201DDE8 0400dde5
    cmp      r0, #0                   @ 0201DDEC 000050e3
    movne    r0, #0x2d                @ 0201DDF0 2d00a013
    strbne   r0, [r8, #-1]!           @ 0201DDF4 01006815
    bne      sub_0201DE18             @ 0201DDF8 0600001a
    cmp      r4, #1                   @ 0201DDFC 010054e3
    moveq    r0, #0x2b                @ 0201DE00 2b00a003
    strbeq   r0, [r8, #-1]!           @ 0201DE04 01006805
    beq      sub_0201DE18             @ 0201DE08 0200000a
loc_0201DE0C:
    cmp      r4, #2                   @ 0201DE0C 020054e3
    moveq    r0, #0x20                @ 0201DE10 2000a003
    strbeq   r0, [r8, #-1]!           @ 0201DE14 01006805

@ ======================================================================
@ sub_0201DE18  [arm]  addr=0x0201DE18 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DE18:
    .arm
    mov      r0, r8                   @ 0201DE18 0800a0e1
    add      sp, sp, #0x2c            @ 0201DE1C 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201DE20 f04fbde8
    add      sp, sp, #0x10            @ 0201DE24 10d08de2
    bx       lr                       @ 0201DE28 1eff2fe1
    .word    0x000001FD          @ 0201DE2C
    .word    0x0211BE08          @ 0201DE30
    .word    0x0214BFC8          @ 0201DE34 | ptr to string "-INF"
    .word    0x0214BFD0          @ 0201DE38 | ptr to string "-inf"
    .word    0x0214BFD8          @ 0201DE3C
    .word    0x0214BFDC          @ 0201DE40
    .word    0x0214BFE0          @ 0201DE44 | ptr to string "-NAN"
    .word    0x0214BFE8          @ 0201DE48 | ptr to string "-nan"
    .word    0x0214BFF0          @ 0201DE4C
    .word    0x0214BFF4          @ 0201DE50
    .word    0x66666667          @ 0201DE54

@ ======================================================================
@ sub_0201DE58  [arm]  addr=0x0201DE58 size=0x7BC  category=unknown
@   - Contains a loop
@   - Calls: strlen_0201ECA4, strlen_0201E9F8, sub_0201C758, sub_0201CEB4, sub_0201CC64, sub_0201D188
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201DE58:
    .arm
    push     {r0, r1, r2, r3}         @ 0201DE58 0f002de9
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201DE5C f04f2de9
    sub      sp, sp, #0x22c           @ 0201DE60 8bdf4de2
    mov      r3, #0x20                @ 0201DE64 2030a0e3
    mov      fp, r2                   @ 0201DE68 02b0a0e1
    strb     r3, [sp, #0x19]          @ 0201DE6C 1930cde5
    ldrb     r2, [fp]                 @ 0201DE70 0020dbe5
    mov      sb, r0                   @ 0201DE74 0090a0e1
    ldr      r0, [sp, #0x260]         @ 0201DE78 60029de5
    mov      r8, r1                   @ 0201DE7C 0180a0e1
    cmp      r2, #0                   @ 0201DE80 000052e3
    str      r0, [sp, #0x260]         @ 0201DE84 60028de5
    mov      r4, #0                   @ 0201DE88 0040a0e3
    beq      loc_0201E6E8             @ 0201DE8C 1502000a
loc_0201DE90:
    mov      r0, fp                   @ 0201DE90 0b00a0e1
    mov      r1, #0x25                @ 0201DE94 2510a0e3
    bl       strlen_0201ECA4          @ 0201DE98 810300eb
    str      r0, [sp, #0xc]           @ 0201DE9C 0c008de5
    cmp      r0, #0                   @ 0201DEA0 000050e3
    bne      loc_0201DEE4             @ 0201DEA4 0e00001a
    mov      r0, fp                   @ 0201DEA8 0b00a0e1
    bl       strlen_0201E9F8          @ 0201DEAC d10200eb
    movs     r2, r0                   @ 0201DEB0 0020b0e1
    add      r4, r4, r2               @ 0201DEB4 024084e0
    beq      loc_0201E6E8             @ 0201DEB8 0a02000a
    mov      r0, r8                   @ 0201DEBC 0800a0e1
    mov      r1, fp                   @ 0201DEC0 0b10a0e1
    blx      sb                       @ 0201DEC4 39ff2fe1
    cmp      r0, #0                   @ 0201DEC8 000050e3
    bne      loc_0201E6E8             @ 0201DECC 0502001a
    add      sp, sp, #0x22c           @ 0201DED0 8bdf8de2
    mvn      r0, #0                   @ 0201DED4 0000e0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201DED8 f04fbde8
    add      sp, sp, #0x10            @ 0201DEDC 10d08de2
    bx       lr                       @ 0201DEE0 1eff2fe1
loc_0201DEE4:
    subs     r2, r0, fp               @ 0201DEE4 0b2050e0
    add      r4, r4, r2               @ 0201DEE8 024084e0
    beq      loc_0201DF14             @ 0201DEEC 0800000a
    mov      r0, r8                   @ 0201DEF0 0800a0e1
    mov      r1, fp                   @ 0201DEF4 0b10a0e1
    blx      sb                       @ 0201DEF8 39ff2fe1
    cmp      r0, #0                   @ 0201DEFC 000050e3
    addeq    sp, sp, #0x22c           @ 0201DF00 8bdf8d02
    mvneq    r0, #0                   @ 0201DF04 0000e003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201DF08 f04fbd08
    addeq    sp, sp, #0x10            @ 0201DF0C 10d08d02
    bxeq     lr                       @ 0201DF10 1eff2f01
loc_0201DF14:
    ldr      r0, [sp, #0xc]           @ 0201DF14 0c009de5
    add      r1, sp, #0x25c           @ 0201DF18 971f8de2
    add      r2, sp, #0x1c            @ 0201DF1C 1c208de2
    bl       sub_0201C758             @ 0201DF20 0cfaffeb
    ldrb     r1, [sp, #0x21]          @ 0201DF24 2110dde5
    mov      fp, r0                   @ 0201DF28 00b0a0e1
    cmp      r1, #0x61                @ 0201DF2C 610051e3
    bgt      loc_0201DF80             @ 0201DF30 120000ca
    bge      loc_0201E278             @ 0201DF34 cf0000aa
    cmp      r1, #0x47                @ 0201DF38 470051e3
    bgt      loc_0201DF74             @ 0201DF3C 0c0000ca
    subs     r0, r1, #0x41            @ 0201DF40 410051e2
    addpl    pc, pc, r0, lsl #2       @ 0201DF44 00f18f50
    b        loc_0201DF68             @ 0201DF48 060000ea
    .word    0xEA0000C9          @ 0201DF4C
    .word    0xEA000162          @ 0201DF50
    .word    0xEA000161          @ 0201DF54
    .word    0xEA000160          @ 0201DF58
    .word    0xEA0000AF          @ 0201DF5C
    .word    0xEA0000AE          @ 0201DF60
    .word    0xEA0000AD          @ 0201DF64
loc_0201DF68:
    cmp      r1, #0x25                @ 0201DF68 250051e3
    beq      loc_0201E4CC             @ 0201DF6C 5601000a
    b        loc_0201E4E0             @ 0201DF70 5a0100ea
loc_0201DF74:
    cmp      r1, #0x58                @ 0201DF74 580051e3
    beq      loc_0201E114             @ 0201DF78 6500000a
    b        loc_0201E4E0             @ 0201DF7C 570100ea
loc_0201DF80:
    cmp      r1, #0x75                @ 0201DF80 750051e3
    bgt      loc_0201DFE8             @ 0201DF84 170000ca
    subs     r0, r1, #0x64            @ 0201DF88 640051e2
    addpl    pc, pc, r0, lsl #2       @ 0201DF8C 00f18f50
    b        loc_0201DFDC             @ 0201DF90 110000ea
    .word    0xEA000017          @ 0201DF94
    .word    0xEA0000A0          @ 0201DF98
    .word    0xEA00009F          @ 0201DF9C
    .word    0xEA00009E          @ 0201DFA0
    .word    0xEA00014D          @ 0201DFA4
    .word    0xEA000012          @ 0201DFA8
    .word    0xEA00014B          @ 0201DFAC
    .word    0xEA00014A          @ 0201DFB0
    .word    0xEA000149          @ 0201DFB4
    .word    0xEA000148          @ 0201DFB8
    .word    0xEA000110          @ 0201DFBC
    .word    0xEA000053          @ 0201DFC0
    .word    0xEA000145          @ 0201DFC4
    .word    0xEA000144          @ 0201DFC8
    .word    0xEA000143          @ 0201DFCC
    .word    0xEA0000BE          @ 0201DFD0
    .word    0xEA000141          @ 0201DFD4
    .word    0xEA00004D          @ 0201DFD8
loc_0201DFDC:
    cmp      r1, #0x63                @ 0201DFDC 630051e3
    beq      loc_0201E4AC             @ 0201DFE0 3101000a
    b        loc_0201E4E0             @ 0201DFE4 3d0100ea
loc_0201DFE8:
    cmp      r1, #0x78                @ 0201DFE8 780051e3
    bgt      loc_0201E4E0             @ 0201DFEC 3b0100ca
    beq      loc_0201E114             @ 0201DFF0 4700000a
    b        loc_0201E4E0             @ 0201DFF4 390100ea
    .word    0xE5DD0020          @ 0201DFF8
    .word    0xE3500003          @ 0201DFFC
    .word    0x059D125C          @ 0201E000
    .word    0x02811004          @ 0201E004
    .word    0x058D125C          @ 0201E008
    .word    0x0511A004          @ 0201E00C
    .word    0x0A00001B          @ 0201E010
    .word    0xE3500004          @ 0201E014
    .word    0x1A000007          @ 0201E018
    .word    0xE59D125C          @ 0201E01C
    .word    0xE2811008          @ 0201E020
    .word    0xE58D125C          @ 0201E024
    .word    0xE5112008          @ 0201E028
    .word    0xE5111004          @ 0201E02C
    .word    0xE58D2010          @ 0201E030
    .word    0xE58D1014          @ 0201E034
    .word    0xEA000011          @ 0201E038
    .word    0xE3500006          @ 0201E03C
    .word    0x1A000000          @ 0201E040
    .word    0xEAFFFFF4          @ 0201E044
    .word    0xE3500007          @ 0201E048
    .word    0x059D125C          @ 0201E04C
    .word    0x02811004          @ 0201E050
    .word    0x058D125C          @ 0201E054
    .word    0x0511A004          @ 0201E058
    .word    0x0A000008          @ 0201E05C
    .word    0xE3500008          @ 0201E060
    .word    0x059D125C          @ 0201E064
    .word    0x02811004          @ 0201E068
    .word    0x058D125C          @ 0201E06C
    .word    0x0511A004          @ 0201E070
    .word    0x159D125C          @ 0201E074
    .word    0x12811004          @ 0201E078
    .word    0x158D125C          @ 0201E07C
    .word    0x1511A004          @ 0201E080
    .word    0xE3500002          @ 0201E084
    .word    0x01A0180A          @ 0201E088
    .word    0x01A0A841          @ 0201E08C
    .word    0xE3500001          @ 0201E090
    .word    0x01A01C0A          @ 0201E094
    .word    0x01A0AC41          @ 0201E098
    .word    0xE3500004          @ 0201E09C
    .word    0x0A000001          @ 0201E0A0
    .word    0xE3500006          @ 0201E0A4
    .word    0x1A00000B          @ 0201E0A8
    .word    0xE28D001C          @ 0201E0AC
    .word    0xE24D5004          @ 0201E0B0
    .word    0xE890000F          @ 0201E0B4
    .word    0xE885000F          @ 0201E0B8
    .word    0xE5953000          @ 0201E0BC
    .word    0xE59D0010          @ 0201E0C0
    .word    0xE59D1014          @ 0201E0C4
    .word    0xE28D2F8B          @ 0201E0C8
    .word    0xEBFFFB78          @ 0201E0CC
    .word    0xE1B07000          @ 0201E0D0
    .word    0x0A000101          @ 0201E0D4
    .word    0xEA000009          @ 0201E0D8
    .word    0xE28D001C          @ 0201E0DC
    .word    0xE24D5008          @ 0201E0E0
    .word    0xE890000F          @ 0201E0E4
    .word    0xE885000F          @ 0201E0E8
    .word    0xE1A0000A          @ 0201E0EC
    .word    0xE28D1F8B          @ 0201E0F0
    .word    0xE895000C          @ 0201E0F4
    .word    0xEBFFFAD9          @ 0201E0F8
    .word    0xE1B07000          @ 0201E0FC
    .word    0x0A0000F6          @ 0201E100
loc_0201E104:
    add      r0, sp, #0x200           @ 0201E104 020c8de2
    add      r0, r0, #0x2b            @ 0201E108 2b0080e2
    sub      r6, r0, r7               @ 0201E10C 076040e0
    b        loc_0201E52C             @ 0201E110 050100ea
loc_0201E114:
    ldrb     r0, [sp, #0x20]          @ 0201E114 2000dde5
    cmp      r0, #3                   @ 0201E118 030050e3
    ldreq    r1, [sp, #0x25c]         @ 0201E11C 5c129d05
    addeq    r1, r1, #4               @ 0201E120 04108102
    streq    r1, [sp, #0x25c]         @ 0201E124 5c128d05
    ldreq    sl, [r1, #-4]            @ 0201E128 04a01105
    beq      loc_0201E1A0             @ 0201E12C 1b00000a
    cmp      r0, #4                   @ 0201E130 040050e3
    bne      loc_0201E158             @ 0201E134 0700001a
loc_0201E138:
    ldr      r1, [sp, #0x25c]         @ 0201E138 5c129de5
    add      r1, r1, #8               @ 0201E13C 081081e2
    str      r1, [sp, #0x25c]         @ 0201E140 5c128de5
    ldr      r2, [r1, #-8]            @ 0201E144 082011e5
    ldr      r1, [r1, #-4]            @ 0201E148 041011e5
    str      r2, [sp, #0x10]          @ 0201E14C 10208de5
    str      r1, [sp, #0x14]          @ 0201E150 14108de5
    b        loc_0201E1A0             @ 0201E154 110000ea
loc_0201E158:
    cmp      r0, #6                   @ 0201E158 060050e3
    bne      loc_0201E164             @ 0201E15C 0000001a
    b        loc_0201E138             @ 0201E160 f4ffffea
loc_0201E164:
    cmp      r0, #7                   @ 0201E164 070050e3
    ldreq    r1, [sp, #0x25c]         @ 0201E168 5c129d05
    addeq    r1, r1, #4               @ 0201E16C 04108102
    streq    r1, [sp, #0x25c]         @ 0201E170 5c128d05
    ldreq    sl, [r1, #-4]            @ 0201E174 04a01105
    beq      loc_0201E1A0             @ 0201E178 0800000a
    cmp      r0, #8                   @ 0201E17C 080050e3
    ldreq    r1, [sp, #0x25c]         @ 0201E180 5c129d05
    addeq    r1, r1, #4               @ 0201E184 04108102
    streq    r1, [sp, #0x25c]         @ 0201E188 5c128d05
    ldreq    sl, [r1, #-4]            @ 0201E18C 04a01105
    ldrne    r1, [sp, #0x25c]         @ 0201E190 5c129d15
    addne    r1, r1, #4               @ 0201E194 04108112
    strne    r1, [sp, #0x25c]         @ 0201E198 5c128d15
    ldrne    sl, [r1, #-4]            @ 0201E19C 04a01115
loc_0201E1A0:
    cmp      r0, #2                   @ 0201E1A0 020050e3
    lsleq    r1, sl, #0x10            @ 0201E1A4 0a18a001
    lsreq    sl, r1, #0x10            @ 0201E1A8 21a8a001
    cmp      r0, #1                   @ 0201E1AC 010050e3
    andeq    sl, sl, #0xff            @ 0201E1B0 ffa00a02
    cmp      r0, #4                   @ 0201E1B4 040050e3
    beq      loc_0201E1C4             @ 0201E1B8 0100000a
    cmp      r0, #6                   @ 0201E1BC 060050e3
    bne      loc_0201E1F4             @ 0201E1C0 0b00001a
loc_0201E1C4:
    add      r0, sp, #0x1c            @ 0201E1C4 1c008de2
    sub      r5, sp, #4               @ 0201E1C8 04504de2
    ldm      r0, {r0, r1, r2, r3}     @ 0201E1CC 0f0090e8
    stm      r5, {r0, r1, r2, r3}     @ 0201E1D0 0f0085e8
    ldr      r3, [r5]                 @ 0201E1D4 003095e5
    ldr      r0, [sp, #0x10]          @ 0201E1D8 10009de5
    ldr      r1, [sp, #0x14]          @ 0201E1DC 14109de5
    add      r2, sp, #0x22c           @ 0201E1E0 8b2f8de2
    bl       sub_0201CEB4             @ 0201E1E4 32fbffeb
    movs     r7, r0                   @ 0201E1E8 0070b0e1
    beq      loc_0201E4E0             @ 0201E1EC bb00000a
    b        loc_0201E21C             @ 0201E1F0 090000ea
loc_0201E1F4:
    add      r0, sp, #0x1c            @ 0201E1F4 1c008de2
    sub      r5, sp, #8               @ 0201E1F8 08504de2
    ldm      r0, {r0, r1, r2, r3}     @ 0201E1FC 0f0090e8
    stm      r5, {r0, r1, r2, r3}     @ 0201E200 0f0085e8
    mov      r0, sl                   @ 0201E204 0a00a0e1
    add      r1, sp, #0x22c           @ 0201E208 8b1f8de2
    ldm      r5, {r2, r3}             @ 0201E20C 0c0095e8
    bl       sub_0201CC64             @ 0201E210 93faffeb
    movs     r7, r0                   @ 0201E214 0070b0e1
    beq      loc_0201E4E0             @ 0201E218 b000000a
loc_0201E21C:
    b        loc_0201E104             @ 0201E21C b8ffffea
    .word    0xE5DD0020          @ 0201E220
    .word    0xE24D5004          @ 0201E224
    .word    0xE3500009          @ 0201E228
    .word    0x059D025C          @ 0201E22C
    .word    0x02800008          @ 0201E230
    .word    0x058D025C          @ 0201E234
    .word    0x159D025C          @ 0201E238
    .word    0x12800008          @ 0201E23C
    .word    0x158D025C          @ 0201E240
    .word    0xE5106008          @ 0201E244
    .word    0xE5107004          @ 0201E248
    .word    0xE28D001C          @ 0201E24C
    .word    0xE890000F          @ 0201E250
    .word    0xE885000F          @ 0201E254
    .word    0xE5953000          @ 0201E258
    .word    0xE1A00006          @ 0201E25C
    .word    0xE1A01007          @ 0201E260
    .word    0xE28D2F8B          @ 0201E264
    .word    0xEBFFFD36          @ 0201E268
    .word    0xE1B07000          @ 0201E26C
    .word    0x0A00009A          @ 0201E270
    .word    0xEAFFFFA2          @ 0201E274
loc_0201E278:
    ldrb     r0, [sp, #0x20]          @ 0201E278 2000dde5
    sub      r5, sp, #4               @ 0201E27C 04504de2
    cmp      r0, #9                   @ 0201E280 090050e3
    ldreq    r0, [sp, #0x25c]         @ 0201E284 5c029d05
    addeq    r0, r0, #8               @ 0201E288 08008002
    streq    r0, [sp, #0x25c]         @ 0201E28C 5c028d05
    ldrne    r0, [sp, #0x25c]         @ 0201E290 5c029d15
    addne    r0, r0, #8               @ 0201E294 08008012
    strne    r0, [sp, #0x25c]         @ 0201E298 5c028d15
    ldr      r6, [r0, #-8]            @ 0201E29C 086010e5
    ldr      r7, [r0, #-4]            @ 0201E2A0 047010e5
    add      r0, sp, #0x1c            @ 0201E2A4 1c008de2
    ldm      r0, {r0, r1, r2, r3}     @ 0201E2A8 0f0090e8
    stm      r5, {r0, r1, r2, r3}     @ 0201E2AC 0f0085e8
    ldr      r3, [r5]                 @ 0201E2B0 003095e5
    mov      r0, r6                   @ 0201E2B4 0600a0e1
    mov      r1, r7                   @ 0201E2B8 0710a0e1
    add      r2, sp, #0x22c           @ 0201E2BC 8b2f8de2
    bl       sub_0201D188             @ 0201E2C0 b0fbffeb
    movs     r7, r0                   @ 0201E2C4 0070b0e1
    beq      loc_0201E4E0             @ 0201E2C8 8400000a
    b        loc_0201E104             @ 0201E2CC 8cffffea
    .word    0xE5DD0020          @ 0201E2D0
    .word    0xE3500005          @ 0201E2D4
    .word    0x1A00001B          @ 0201E2D8
    .word    0xE59D0260          @ 0201E2DC
    .word    0xE59D125C          @ 0201E2E0
    .word    0xE3500000          @ 0201E2E4
    .word    0xE2810004          @ 0201E2E8
    .word    0xE58D025C          @ 0201E2EC
    .word    0xE5101004          @ 0201E2F0
    .word    0x0A00000B          @ 0201E2F4
    .word    0xE3510000          @ 0201E2F8
    .word    0x1A000009          @ 0201E2FC
    .word    0xE3A00000          @ 0201E300
    .word    0xE3E04000          @ 0201E304
    .word    0xE1A01000          @ 0201E308
    .word    0xE1A02004          @ 0201E30C
    .word    0xEB0001AD          @ 0201E310
    .word    0xE28DDF8B          @ 0201E314
    .word    0xE1A00004          @ 0201E318
    .word    0xE8BD4FF0          @ 0201E31C
    .word    0xE28DD010          @ 0201E320
    .word    0xE12FFF1E          @ 0201E324
    .word    0xE3510000          @ 0201E328
    .word    0xE28D702C          @ 0201E32C
    .word    0x059F13C4          @ 0201E330
    .word    0xE3A02C02          @ 0201E334
    .word    0xE1A00007          @ 0201E338
    .word    0xEBFFF881          @ 0201E33C
    .word    0xE3500000          @ 0201E340
    .word    0xBA000065          @ 0201E344
    .word    0xEA000003          @ 0201E348
    .word    0xE59D025C          @ 0201E34C
    .word    0xE2800004          @ 0201E350
    .word    0xE58D025C          @ 0201E354
    .word    0xE5107004          @ 0201E358
    .word    0xE59D0260          @ 0201E35C
    .word    0xE3500000          @ 0201E360
    .word    0x0A00000B          @ 0201E364
    .word    0xE3570000          @ 0201E368
    .word    0x1A000009          @ 0201E36C
    .word    0xE3A00000          @ 0201E370
    .word    0xE3E04000          @ 0201E374
    .word    0xE1A01000          @ 0201E378
    .word    0xE1A02004          @ 0201E37C
    .word    0xEB000191          @ 0201E380
    .word    0xE28DDF8B          @ 0201E384
    .word    0xE1A00004          @ 0201E388
    .word    0xE8BD4FF0          @ 0201E38C
    .word    0xE28DD010          @ 0201E390
    .word    0xE12FFF1E          @ 0201E394
    .word    0xE5DD001F          @ 0201E398
    .word    0xE3570000          @ 0201E39C
    .word    0x059F7358          @ 0201E3A0
    .word    0xE3500000          @ 0201E3A4
    .word    0x0A000006          @ 0201E3A8
    .word    0xE5DD001E          @ 0201E3AC
    .word    0xE4D76001          @ 0201E3B0
    .word    0xE3500000          @ 0201E3B4
    .word    0x159D0028          @ 0201E3B8
    .word    0x11560000          @ 0201E3BC
    .word    0xC1A06000          @ 0201E3C0
    .word    0xEA000058          @ 0201E3C4
    .word    0xE5DD001E          @ 0201E3C8
    .word    0xE3500000          @ 0201E3CC
    .word    0x0A000007          @ 0201E3D0
    .word    0xE59D6028          @ 0201E3D4
    .word    0xE1A00007          @ 0201E3D8
    .word    0xE1A02006          @ 0201E3DC
    .word    0xE3A01000          @ 0201E3E0
    .word    0xEBFFF895          @ 0201E3E4
    .word    0xE3500000          @ 0201E3E8
    .word    0x10406007          @ 0201E3EC
    .word    0xEA00004D          @ 0201E3F0
    .word    0xE1A00007          @ 0201E3F4
    .word    0xEB00017E          @ 0201E3F8
    .word    0xE1A06000          @ 0201E3FC
    .word    0xEA000049          @ 0201E400
    .word    0xE59D0260          @ 0201E404
    .word    0xE59D125C          @ 0201E408
    .word    0xE3500000          @ 0201E40C
    .word    0xE2810004          @ 0201E410
    .word    0xE58D025C          @ 0201E414
    .word    0xE5101004          @ 0201E418
    .word    0x0A000009          @ 0201E41C
    .word    0xE3A00000          @ 0201E420
    .word    0xE3E04000          @ 0201E424
    .word    0xE1A01000          @ 0201E428
    .word    0xE1A02004          @ 0201E42C
    .word    0xEB000165          @ 0201E430
    .word    0xE28DDF8B          @ 0201E434
    .word    0xE1A00004          @ 0201E438
    .word    0xE8BD4FF0          @ 0201E43C
    .word    0xE28DD010          @ 0201E440
    .word    0xE12FFF1E          @ 0201E444
    .word    0xE5DD0020          @ 0201E448
    .word    0xE3500008          @ 0201E44C
    .word    0x908FF100          @ 0201E450
    .word    0xEA0000A0          @ 0201E454
    .word    0xEA000007          @ 0201E458
    .word    0xEA00009E          @ 0201E45C
    .word    0xEA000007          @ 0201E460
    .word    0xEA000008          @ 0201E464
    .word    0xEA00000E          @ 0201E468
    .word    0xEA00009A          @ 0201E46C
    .word    0xEA000006          @ 0201E470
    .word    0xEA000009          @ 0201E474
    .word    0xEA000009          @ 0201E478
    .word    0xE5814000          @ 0201E47C
    .word    0xEA000095          @ 0201E480
    .word    0xE1C140B0          @ 0201E484
    .word    0xEA000093          @ 0201E488
    .word    0xEAFFFFFA          @ 0201E48C
    .word    0xE5814000          @ 0201E490
    .word    0xE1A00FC4          @ 0201E494
    .word    0xE5810004          @ 0201E498
    .word    0xEA00008E          @ 0201E49C
    .word    0xEAFFFFF5          @ 0201E4A0
    .word    0xEAFFFFF4          @ 0201E4A4
    .word    0xEAFFFFF8          @ 0201E4A8
loc_0201E4AC:
    ldr      r0, [sp, #0x25c]         @ 0201E4AC 5c029de5
    add      r7, sp, #0x2c            @ 0201E4B0 2c708de2
    add      r0, r0, #4               @ 0201E4B4 040080e2
    str      r0, [sp, #0x25c]         @ 0201E4B8 5c028de5
    ldr      r0, [r0, #-4]            @ 0201E4BC 040010e5
    mov      r6, #1                   @ 0201E4C0 0160a0e3
    strb     r0, [sp, #0x2c]          @ 0201E4C4 2c00cde5
    b        loc_0201E52C             @ 0201E4C8 170000ea
loc_0201E4CC:
    mov      r0, #0x25                @ 0201E4CC 2500a0e3
    strb     r0, [sp, #0x2c]          @ 0201E4D0 2c00cde5
    add      r7, sp, #0x2c            @ 0201E4D4 2c708de2
    mov      r6, #1                   @ 0201E4D8 0160a0e3
    b        loc_0201E52C             @ 0201E4DC 120000ea
loc_0201E4E0:
    ldr      r0, [sp, #0xc]           @ 0201E4E0 0c009de5
    bl       strlen_0201E9F8          @ 0201E4E4 430100eb
    movs     r2, r0                   @ 0201E4E8 0020b0e1
    add      r4, r4, r2               @ 0201E4EC 024084e0
    beq      loc_0201E518             @ 0201E4F0 0800000a
    ldr      r1, [sp, #0xc]           @ 0201E4F4 0c109de5
    mov      r0, r8                   @ 0201E4F8 0800a0e1
    blx      sb                       @ 0201E4FC 39ff2fe1
    cmp      r0, #0                   @ 0201E500 000050e3
    addeq    sp, sp, #0x22c           @ 0201E504 8bdf8d02
    mvneq    r0, #0                   @ 0201E508 0000e003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201E50C f04fbd08
    addeq    sp, sp, #0x10            @ 0201E510 10d08d02
    bxeq     lr                       @ 0201E514 1eff2f01
loc_0201E518:
    add      sp, sp, #0x22c           @ 0201E518 8bdf8de2
    mov      r0, r4                   @ 0201E51C 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201E520 f04fbde8
    add      sp, sp, #0x10            @ 0201E524 10d08de2
    bx       lr                       @ 0201E528 1eff2fe1
loc_0201E52C:
    ldrb     r0, [sp, #0x1c]          @ 0201E52C 1c00dde5
    mov      r5, r6                   @ 0201E530 0650a0e1
    cmp      r0, #0                   @ 0201E534 000050e3
    beq      loc_0201E64C             @ 0201E538 4300000a
    mov      r3, #0x30                @ 0201E53C 3030a0e3
    cmp      r0, #2                   @ 0201E540 020050e3
    movne    r3, #0x20                @ 0201E544 2030a013
    strb     r3, [sp, #0x19]          @ 0201E548 1930cde5
    ldrb     r0, [r7]                 @ 0201E54C 0000d7e5
    cmp      r0, #0x2b                @ 0201E550 2b0050e3
    cmpne    r0, #0x2d                @ 0201E554 2d005013
    beq      loc_0201E564             @ 0201E558 0100000a
    cmp      r0, #0x20                @ 0201E55C 200050e3
    bne      loc_0201E5A0             @ 0201E560 0e00001a
loc_0201E564:
    and      r0, r3, #0xff            @ 0201E564 ff0003e2
    cmp      r0, #0x30                @ 0201E568 300050e3
    bne      loc_0201E5A0             @ 0201E56C 0b00001a
    mov      r0, r8                   @ 0201E570 0800a0e1
    mov      r1, r7                   @ 0201E574 0710a0e1
    mov      r2, #1                   @ 0201E578 0120a0e3
    blx      sb                       @ 0201E57C 39ff2fe1
    cmp      r0, #0                   @ 0201E580 000050e3
    addeq    sp, sp, #0x22c           @ 0201E584 8bdf8d02
    mvneq    r0, #0                   @ 0201E588 0000e003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201E58C f04fbd08
    addeq    sp, sp, #0x10            @ 0201E590 10d08d02
    bxeq     lr                       @ 0201E594 1eff2f01
    add      r7, r7, #1               @ 0201E598 017087e2
    sub      r6, r6, #1               @ 0201E59C 016046e2
loc_0201E5A0:
    ldrb     r0, [sp, #0x1c]          @ 0201E5A0 1c00dde5
    cmp      r0, #2                   @ 0201E5A4 020050e3
    bne      loc_0201E608             @ 0201E5A8 1600001a
    ldrb     r0, [sp, #0x21]          @ 0201E5AC 2100dde5
    cmp      r0, #0x61                @ 0201E5B0 610050e3
    beq      loc_0201E5C0             @ 0201E5B4 0100000a
    cmp      r0, #0x41                @ 0201E5B8 410050e3
    bne      loc_0201E608             @ 0201E5BC 1100001a
loc_0201E5C0:
    cmp      r6, #2                   @ 0201E5C0 020056e3
    addlt    sp, sp, #0x22c           @ 0201E5C4 8bdf8db2
    mvnlt    r0, #0                   @ 0201E5C8 0000e0b3
    poplt    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201E5CC f04fbdb8
    addlt    sp, sp, #0x10            @ 0201E5D0 10d08db2
    bxlt     lr                       @ 0201E5D4 1eff2fb1
    mov      r0, r8                   @ 0201E5D8 0800a0e1
    mov      r1, r7                   @ 0201E5DC 0710a0e1
    mov      r2, #2                   @ 0201E5E0 0220a0e3
    blx      sb                       @ 0201E5E4 39ff2fe1
    cmp      r0, #0                   @ 0201E5E8 000050e3
    addeq    sp, sp, #0x22c           @ 0201E5EC 8bdf8d02
    mvneq    r0, #0                   @ 0201E5F0 0000e003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201E5F4 f04fbd08
    addeq    sp, sp, #0x10            @ 0201E5F8 10d08d02
    bxeq     lr                       @ 0201E5FC 1eff2f01
    sub      r6, r6, #2               @ 0201E600 026046e2
    add      r7, r7, #2               @ 0201E604 027087e2
loc_0201E608:
    ldr      r0, [sp, #0x24]          @ 0201E608 24009de5
    cmp      r5, r0                   @ 0201E60C 000055e1
    bge      loc_0201E64C             @ 0201E610 0d0000aa

@ ======================================================================
@ sub_0201E614  [arm]  addr=0x0201E614 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201E614
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201E614:
    .arm
    mov      r0, r8                   @ 0201E614 0800a0e1
    add      r1, sp, #0x19            @ 0201E618 19108de2
    mov      r2, #1                   @ 0201E61C 0120a0e3
    blx      sb                       @ 0201E620 39ff2fe1
    cmp      r0, #0                   @ 0201E624 000050e3
    addeq    sp, sp, #0x22c           @ 0201E628 8bdf8d02
    mvneq    r0, #0                   @ 0201E62C 0000e003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201E630 f04fbd08
    addeq    sp, sp, #0x10            @ 0201E634 10d08d02
    bxeq     lr                       @ 0201E638 1eff2f01
    ldr      r0, [sp, #0x24]          @ 0201E63C 24009de5
    add      r5, r5, #1               @ 0201E640 015085e2
    cmp      r5, r0                   @ 0201E644 000055e1
    blt      sub_0201E614             @ 0201E648 f1ffffba
loc_0201E64C:
    cmp      r6, #0                   @ 0201E64C 000056e3
    beq      loc_0201E67C             @ 0201E650 0900000a
    mov      r0, r8                   @ 0201E654 0800a0e1
    mov      r1, r7                   @ 0201E658 0710a0e1
    mov      r2, r6                   @ 0201E65C 0620a0e1
    blx      sb                       @ 0201E660 39ff2fe1
    cmp      r0, #0                   @ 0201E664 000050e3
    addeq    sp, sp, #0x22c           @ 0201E668 8bdf8d02
    mvneq    r0, #0                   @ 0201E66C 0000e003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201E670 f04fbd08
    addeq    sp, sp, #0x10            @ 0201E674 10d08d02
    bxeq     lr                       @ 0201E678 1eff2f01
loc_0201E67C:
    ldrb     r0, [sp, #0x1c]          @ 0201E67C 1c00dde5
    cmp      r0, #0                   @ 0201E680 000050e3
    bne      loc_0201E6D8             @ 0201E684 1300001a
    ldr      r0, [sp, #0x24]          @ 0201E688 24009de5
    cmp      r5, r0                   @ 0201E68C 000055e1
    bge      loc_0201E6D8             @ 0201E690 100000aa
    mov      r6, #0x20                @ 0201E694 2060a0e3
    add      r7, sp, #0x18            @ 0201E698 18708de2

@ ======================================================================
@ sub_0201E69C  [arm]  addr=0x0201E69C size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201E69C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201E69C:
    .arm
    mov      r0, r8                   @ 0201E69C 0800a0e1
    mov      r1, r7                   @ 0201E6A0 0710a0e1
    mov      r2, #1                   @ 0201E6A4 0120a0e3
    strb     r6, [sp, #0x18]          @ 0201E6A8 1860cde5
    blx      sb                       @ 0201E6AC 39ff2fe1
    cmp      r0, #0                   @ 0201E6B0 000050e3
    addeq    sp, sp, #0x22c           @ 0201E6B4 8bdf8d02
    mvneq    r0, #0                   @ 0201E6B8 0000e003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201E6BC f04fbd08
    addeq    sp, sp, #0x10            @ 0201E6C0 10d08d02
    bxeq     lr                       @ 0201E6C4 1eff2f01
    ldr      r0, [sp, #0x24]          @ 0201E6C8 24009de5
    add      r5, r5, #1               @ 0201E6CC 015085e2
    cmp      r5, r0                   @ 0201E6D0 000055e1
    blt      sub_0201E69C             @ 0201E6D4 f0ffffba
loc_0201E6D8:
    add      r4, r4, r5               @ 0201E6D8 054084e0
    ldrb     r0, [fp]                 @ 0201E6DC 0000dbe5
    cmp      r0, #0                   @ 0201E6E0 000050e3
    bne      loc_0201DE90             @ 0201E6E4 e9fdff1a
loc_0201E6E8:
    mov      r0, r4                   @ 0201E6E8 0400a0e1
    add      sp, sp, #0x22c           @ 0201E6EC 8bdf8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201E6F0 f04fbde8
    add      sp, sp, #0x10            @ 0201E6F4 10d08de2
    bx       lr                       @ 0201E6F8 1eff2fe1
    .word    0x0214BFF8          @ 0201E6FC
    .word    0x0214BFFC          @ 0201E700

@ ======================================================================
@ sub_0201E704  [arm]  addr=0x0201E704 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: memcpy_0201C5C0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201E704:
    .arm
    push     {r3, r4, r5, lr}         @ 0201E704 38402de9
    mov      r4, r0                   @ 0201E708 0040a0e1
    ldr      r3, [r4, #8]             @ 0201E70C 083094e5
    mov      r5, r2                   @ 0201E710 0250a0e1
    ldr      r2, [r4, #4]             @ 0201E714 042094e5
    add      r0, r3, r5               @ 0201E718 050083e0
    cmp      r0, r2                   @ 0201E71C 020050e1
    ldr      r0, [r4]                 @ 0201E720 000094e5
    subhi    r5, r2, r3               @ 0201E724 03504280
    mov      r2, r5                   @ 0201E728 0520a0e1
    add      r0, r0, r3               @ 0201E72C 030080e0
    bl       memcpy_0201C5C0          @ 0201E730 a2f7ffeb
    ldr      r1, [r4, #8]             @ 0201E734 081094e5
    mov      r0, #1                   @ 0201E738 0100a0e3
    add      r1, r1, r5               @ 0201E73C 051081e0
    str      r1, [r4, #8]             @ 0201E740 081084e5
    pop      {r3, r4, r5, pc}         @ 0201E744 3880bde8

@ ======================================================================
@ sub_0201E748  [arm]  addr=0x0201E748 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201DE58
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201E748:
    .arm
    push     {r4, r5, r6, lr}         @ 0201E748 70402de9
    sub      sp, sp, #0x10            @ 0201E74C 10d04de2
    mov      r6, r0                   @ 0201E750 0060a0e1
    mov      r5, r1                   @ 0201E754 0150a0e1
    mov      r4, #0                   @ 0201E758 0040a0e3
    ldr      r0, [pc, #0x44]          @ 0201E75C 44009fe5 | func pointer
    add      r1, sp, #4               @ 0201E760 04108de2
    str      r6, [sp, #4]             @ 0201E764 04608de5
    str      r5, [sp, #8]             @ 0201E768 08508de5
    str      r4, [sp, #0xc]           @ 0201E76C 0c408de5
    str      r4, [sp]                 @ 0201E770 00408de5
    bl       sub_0201DE58             @ 0201E774 b7fdffeb
    cmp      r6, #0                   @ 0201E778 000056e3
    addeq    sp, sp, #0x10            @ 0201E77C 10d08d02
    popeq    {r4, r5, r6, pc}         @ 0201E780 7080bd08
    cmp      r0, r5                   @ 0201E784 050050e1
    addlo    sp, sp, #0x10            @ 0201E788 10d08d32
    strblo   r4, [r6, r0]             @ 0201E78C 0040c637
    poplo    {r4, r5, r6, pc}         @ 0201E790 7080bd38
    cmp      r5, #0                   @ 0201E794 000055e3
    addne    r1, r6, r5               @ 0201E798 05108610
    strbne   r4, [r1, #-1]            @ 0201E79C 01404115
    add      sp, sp, #0x10            @ 0201E7A0 10d08de2
    pop      {r4, r5, r6, pc}         @ 0201E7A4 7080bde8
    .word    0x0201E704          @ 0201E7A8 | func pointer -> sub_0201E704

@ ======================================================================
@ sub_0201E7AC  [arm]  addr=0x0201E7AC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201E748
@   - Called from 16 known site(s)
@ ======================================================================
sub_0201E7AC:
    .arm
    push     {r0, r1, r2, r3}         @ 0201E7AC 0f002de9
    push     {r3, lr}                 @ 0201E7B0 08402de9
    add      r1, sp, #0xc             @ 0201E7B4 0c108de2
    bic      r1, r1, #3               @ 0201E7B8 0310c1e3
    add      r3, r1, #4               @ 0201E7BC 043081e2
    ldr      r2, [sp, #0xc]           @ 0201E7C0 0c209de5
    mvn      r1, #0                   @ 0201E7C4 0010e0e3
    bl       sub_0201E748             @ 0201E7C8 deffffeb
    pop      {r3, lr}                 @ 0201E7CC 0840bde8
    add      sp, sp, #0x10            @ 0201E7D0 10d08de2
    bx       lr                       @ 0201E7D4 1eff2fe1

@ ======================================================================
@ sub_0201E7D8  [arm]  addr=0x0201E7D8 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201E7D8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201E7D8 f84f2de9
    sub      sp, sp, #8               @ 0201E7DC 08d04de2
    mov      sb, r1                   @ 0201E7E0 0190a0e1
    cmp      sb, #2                   @ 0201E7E4 020059e3
    mov      sl, r0                   @ 0201E7E8 00a0a0e1
    mov      r8, r2                   @ 0201E7EC 0280a0e1
    mov      r7, r3                   @ 0201E7F0 0370a0e1
    addlo    sp, sp, #8               @ 0201E7F4 08d08d32
    poplo    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201E7F8 f88fbd38
    lsr      r0, sb, #1               @ 0201E7FC a900a0e1
    add      fp, r0, #1               @ 0201E800 01b080e2
    sub      r0, fp, #1               @ 0201E804 01004be2
    mla      r0, r8, r0, sl           @ 0201E808 98a020e0
    sub      r1, sb, #1               @ 0201E80C 011049e2
    str      r0, [sp, #4]             @ 0201E810 04008de5
    mla      r0, r8, r1, sl           @ 0201E814 98a120e0
    str      r0, [sp]                 @ 0201E818 00008de5

@ ======================================================================
@ sub_0201E81C  [arm]  addr=0x0201E81C size=0xA4  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0201E81C, memcpy_0201E8C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201E81C:
    .arm
    cmp      fp, #1                   @ 0201E81C 01005be3
    ldrhi    r0, [sp, #4]             @ 0201E820 04009d85
    subhi    fp, fp, #1               @ 0201E824 01b04b82
    subhi    r0, r0, r8               @ 0201E828 08004080
    strhi    r0, [sp, #4]             @ 0201E82C 04008d85
    bhi      loc_0201E87C             @ 0201E830 1100008a
    mov      r2, r8                   @ 0201E834 0820a0e1
    ldr      r4, [sp]                 @ 0201E838 00409de5
    ldr      r3, [sp, #4]             @ 0201E83C 04309de5
    cmp      r8, #0                   @ 0201E840 000058e3
    beq      loc_0201E860             @ 0201E844 0500000a
loc_0201E848:
    ldrb     r0, [r4]                 @ 0201E848 0000d4e5
    ldrb     r1, [r3]                 @ 0201E84C 0010d3e5
    subs     r2, r2, #1               @ 0201E850 012052e2
    strb     r0, [r3], #1             @ 0201E854 0100c3e4
    strb     r1, [r4], #1             @ 0201E858 0110c4e4
    bne      loc_0201E848             @ 0201E85C f9ffff1a
loc_0201E860:
    sub      sb, sb, #1               @ 0201E860 019049e2
    cmp      sb, #1                   @ 0201E864 010059e3
    addeq    sp, sp, #8               @ 0201E868 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201E86C f88fbd08
    ldr      r0, [sp]                 @ 0201E870 00009de5
    sub      r0, r0, r8               @ 0201E874 080040e0
    str      r0, [sp]                 @ 0201E878 00008de5
loc_0201E87C:
    sub      r0, fp, #1               @ 0201E87C 01004be2
    mla      r5, r8, r0, sl           @ 0201E880 98a025e0
    mov      r4, fp                   @ 0201E884 0b40a0e1
    cmp      sb, fp, lsl #1           @ 0201E888 8b0059e1
    blo      sub_0201E81C             @ 0201E88C e2ffff3a
loc_0201E890:
    lsl      r4, r4, #1               @ 0201E890 8440a0e1
    sub      r0, r4, #1               @ 0201E894 010044e2
    mov      r6, r5                   @ 0201E898 0560a0e1
    mla      r5, r8, r0, sl           @ 0201E89C 98a025e0
    cmp      sb, r4                   @ 0201E8A0 040059e1
    bls      memcpy_0201E8C0          @ 0201E8A4 0500009a
    mov      r0, r5                   @ 0201E8A8 0500a0e1
    add      r1, r5, r8               @ 0201E8AC 081085e0
    blx      r7                       @ 0201E8B0 37ff2fe1
    cmp      r0, #0                   @ 0201E8B4 000050e3
    addlt    r4, r4, #1               @ 0201E8B8 014084b2
    addlt    r5, r5, r8               @ 0201E8BC 085085b0

@ ======================================================================
@ memcpy_0201E8C0  [arm]  addr=0x0201E8C0 size=0x50  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_0201E8C0:
    .arm
    mov      r0, r6                   @ 0201E8C0 0600a0e1
    mov      r1, r5                   @ 0201E8C4 0510a0e1
    blx      r7                       @ 0201E8C8 37ff2fe1
    cmp      r0, #0                   @ 0201E8CC 000050e3
    bge      sub_0201E81C             @ 0201E8D0 d1ffffaa
    mov      r2, r8                   @ 0201E8D4 0820a0e1
    mov      r3, r5                   @ 0201E8D8 0530a0e1
    cmp      r8, #0                   @ 0201E8DC 000058e3
    beq      loc_0201E8FC             @ 0201E8E0 0500000a
loc_0201E8E4:
    ldrb     r0, [r3]                 @ 0201E8E4 0000d3e5
    ldrb     r1, [r6]                 @ 0201E8E8 0010d6e5
    subs     r2, r2, #1               @ 0201E8EC 012052e2
    strb     r0, [r6], #1             @ 0201E8F0 0100c6e4
    strb     r1, [r3], #1             @ 0201E8F4 0110c3e4
    bne      loc_0201E8E4             @ 0201E8F8 f9ffff1a
loc_0201E8FC:
    cmp      sb, r4, lsl #1           @ 0201E8FC 840059e1
    bhs      loc_0201E890             @ 0201E900 e2ffff2a
    b        sub_0201E81C             @ 0201E904 c4ffffea
    .word    0xE28DD008          @ 0201E908
    .word    0xE8BD8FF8          @ 0201E90C

@ ======================================================================
@ sub_0201E910  [arm]  addr=0x0201E910 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 8 known site(s)
@ ======================================================================
sub_0201E910:
    .arm
    ldr      r2, [pc, #0x20]          @ 0201E910 20209fe5 | ptr 0x0214C000
    ldr      r0, [pc, #0x20]          @ 0201E914 20009fe5
    ldr      r3, [r2]                 @ 0201E918 003092e5
    ldr      r1, [pc, #0x1c]          @ 0201E91C 1c109fe5
    mul      r0, r3, r0               @ 0201E920 930000e0
    add      r0, r0, #0x39            @ 0201E924 390080e2
    add      r0, r0, #0x3000          @ 0201E928 030a80e2
    str      r0, [r2]                 @ 0201E92C 000082e5
    and      r0, r1, r0, lsr #16      @ 0201E930 200801e0
    bx       lr                       @ 0201E934 1eff2fe1
    .word    0x0214C000          @ 0201E938
    .word    0x41C64E6D          @ 0201E93C
    .word    0x00007FFF          @ 0201E940

@ ======================================================================
@ thunk_0201E944  [arm]  addr=0x0201E944 size=0x88  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 4 known site(s)
@ ======================================================================
thunk_0201E944:
    .arm
    ldr      r1, [pc, #4]             @ 0201E944 04109fe5 | ptr 0x0214C000
    str      r0, [r1]                 @ 0201E948 000081e5
    bx       lr                       @ 0201E94C 1eff2fe1
    .word    0x0214C000          @ 0201E950
    .word    0xE3520000          @ 0201E954
    .word    0x0A000004          @ 0201E958
    .word    0xE3520001          @ 0201E95C
    .word    0x0A00000C          @ 0201E960
    .word    0xE3520002          @ 0201E964
    .word    0x0A000013          @ 0201E968
    .word    0xEA000014          @ 0201E96C
    .word    0xE5901000          @ 0201E970
    .word    0xE5D12000          @ 0201E974
    .word    0xE3520000          @ 0201E978
    .word    0x03A01001          @ 0201E97C
    .word    0x05801004          @ 0201E980
    .word    0x02410002          @ 0201E984
    .word    0x12811001          @ 0201E988
    .word    0x15801000          @ 0201E98C
    .word    0x11A00002          @ 0201E990
    .word    0xE12FFF1E          @ 0201E994
    .word    0xE5902004          @ 0201E998
    .word    0xE3520000          @ 0201E99C
    .word    0x05902000          @ 0201E9A0
    .word    0x02422001          @ 0201E9A4
    .word    0x05802000          @ 0201E9A8
    .word    0x13A02000          @ 0201E9AC
    .word    0x15802004          @ 0201E9B0
    .word    0xE1A00001          @ 0201E9B4
    .word    0xE12FFF1E          @ 0201E9B8
    .word    0xE5900004          @ 0201E9BC
    .word    0xE12FFF1E          @ 0201E9C0
    .word    0xE3A00000          @ 0201E9C4
    .word    0xE12FFF1E          @ 0201E9C8

@ ======================================================================
@ sub_0201E9CC  [arm]  addr=0x0201E9CC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0201E9F4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201E9CC:
    .arm
    push     {r3, lr}                 @ 0201E9CC 08402de9
    ldr      r3, [pc, #0x18]          @ 0201E9D0 18309fe5
    ldr      r3, [r3]                 @ 0201E9D4 003093e5
    cmp      r3, #0                   @ 0201E9D8 000053e3
    beq      loc_0201E9E8             @ 0201E9DC 0100000a
    blx      r3                       @ 0201E9E0 33ff2fe1
    pop      {r3, pc}                 @ 0201E9E4 0880bde8
loc_0201E9E8:
    bl       thunk_0201E9F4           @ 0201E9E8 010000eb
    pop      {r3, pc}                 @ 0201E9EC 0880bde8
    .word    0x02160038          @ 0201E9F0

@ ======================================================================
@ thunk_0201E9F4  [arm]  addr=0x0201E9F4 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0201E9F4:
    .arm
    bx       lr                       @ 0201E9F4 1eff2fe1

@ ======================================================================
@ strlen_0201E9F8  [arm]  addr=0x0201E9F8 size=0x1C  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 68 known site(s)
@ ======================================================================
strlen_0201E9F8:
    .arm
    mvn      r2, #0                   @ 0201E9F8 0020e0e3
loc_0201E9FC:
    ldrb     r1, [r0], #1             @ 0201E9FC 0110d0e4
    add      r2, r2, #1               @ 0201EA00 012082e2
    cmp      r1, #0                   @ 0201EA04 000051e3
    bne      loc_0201E9FC             @ 0201EA08 fbffff1a
    mov      r0, r2                   @ 0201EA0C 0200a0e1
    bx       lr                       @ 0201EA10 1eff2fe1

@ ======================================================================
@ sub_0201EA14  [arm]  addr=0x0201EA14 size=0xC8  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 18 known site(s)
@ ======================================================================
sub_0201EA14:
    .arm
    push     {r3, r4, r5, lr}         @ 0201EA14 38402de9
    and      r4, r1, #3               @ 0201EA18 034001e2
    and      r3, r0, #3               @ 0201EA1C 033000e2
    mov      r2, r0                   @ 0201EA20 0020a0e1
    cmp      r3, r4                   @ 0201EA24 040053e1
    bne      loc_0201EAB0             @ 0201EA28 2000001a
    cmp      r4, #0                   @ 0201EA2C 000054e3
    beq      loc_0201EA6C             @ 0201EA30 0d00000a
    ldrb     r3, [r1]                 @ 0201EA34 0030d1e5
    strb     r3, [r0]                 @ 0201EA38 0030c0e5
    tst      r3, #0xff                @ 0201EA3C ff0013e3
    popeq    {r3, r4, r5, pc}         @ 0201EA40 3880bd08
    rsbs     r4, r4, #3               @ 0201EA44 034074e2
    beq      loc_0201EA64             @ 0201EA48 0500000a
loc_0201EA4C:
    ldrb     r3, [r1, #1]!            @ 0201EA4C 0130f1e5
    tst      r3, #0xff                @ 0201EA50 ff0013e3
    strb     r3, [r2, #1]!            @ 0201EA54 0130e2e5
    popeq    {r3, r4, r5, pc}         @ 0201EA58 3880bd08
    subs     r4, r4, #1               @ 0201EA5C 014054e2
    bne      loc_0201EA4C             @ 0201EA60 f9ffff1a
loc_0201EA64:
    add      r2, r2, #1               @ 0201EA64 012082e2
    add      r1, r1, #1               @ 0201EA68 011081e2
loc_0201EA6C:
    ldr      r5, [r1]                 @ 0201EA6C 005091e5
    ldr      r3, [pc, #0x5c]          @ 0201EA70 5c309fe5
    mvn      r4, r5                   @ 0201EA74 0540e0e1
    add      lr, r5, r3               @ 0201EA78 03e085e0
    ldr      ip, [pc, #0x54]          @ 0201EA7C 54c09fe5
    and      r4, lr, r4               @ 0201EA80 04400ee0
    tst      r4, ip                   @ 0201EA84 0c0014e1
    bne      loc_0201EAB0             @ 0201EA88 0800001a
    sub      r2, r2, #4               @ 0201EA8C 042042e2
loc_0201EA90:
    str      r5, [r2, #4]!            @ 0201EA90 0450a2e5
    ldr      r5, [r1, #4]!            @ 0201EA94 0450b1e5
    add      r4, r5, r3               @ 0201EA98 034085e0
    mvn      lr, r5                   @ 0201EA9C 05e0e0e1
    and      lr, r4, lr               @ 0201EAA0 0ee004e0
    tst      lr, ip                   @ 0201EAA4 0c001ee1
    beq      loc_0201EA90             @ 0201EAA8 f8ffff0a
    add      r2, r2, #4               @ 0201EAAC 042082e2
loc_0201EAB0:
    ldrb     r3, [r1]                 @ 0201EAB0 0030d1e5
    strb     r3, [r2]                 @ 0201EAB4 0030c2e5
    tst      r3, #0xff                @ 0201EAB8 ff0013e3
    popeq    {r3, r4, r5, pc}         @ 0201EABC 3880bd08
loc_0201EAC0:
    ldrb     r3, [r1, #1]!            @ 0201EAC0 0130f1e5
    tst      r3, #0xff                @ 0201EAC4 ff0013e3
    strb     r3, [r2, #1]!            @ 0201EAC8 0130e2e5
    bne      loc_0201EAC0             @ 0201EACC fbffff1a
    pop      {r3, r4, r5, pc}         @ 0201EAD0 3880bde8
    .word    0xFEFEFEFF          @ 0201EAD4
    .word    0x80808080          @ 0201EAD8

@ ======================================================================
@ memcpy_0201EADC  [arm]  addr=0x0201EADC size=0x50  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 13 known site(s)
@ ======================================================================
memcpy_0201EADC:
    .arm
    push     {r3, lr}                 @ 0201EADC 08402de9
    mov      lr, r0                   @ 0201EAE0 00e0a0e1
    cmp      r2, #0                   @ 0201EAE4 000052e3
    popeq    {r3, pc}                 @ 0201EAE8 0880bd08
loc_0201EAEC:
    ldrb     r3, [r1], #1             @ 0201EAEC 0130d1e4
    mov      ip, lr                   @ 0201EAF0 0ec0a0e1
    strb     r3, [lr], #1             @ 0201EAF4 0130cee4
    ldrb     r3, [ip]                 @ 0201EAF8 0030dce5
    cmp      r3, #0                   @ 0201EAFC 000053e3
    bne      loc_0201EB20             @ 0201EB00 0600001a
    subs     r2, r2, #1               @ 0201EB04 012052e2
    popeq    {r3, pc}                 @ 0201EB08 0880bd08
    mov      r1, #0                   @ 0201EB0C 0010a0e3
loc_0201EB10:
    strb     r1, [lr], #1             @ 0201EB10 0110cee4
    subs     r2, r2, #1               @ 0201EB14 012052e2
    bne      loc_0201EB10             @ 0201EB18 fcffff1a
    pop      {r3, pc}                 @ 0201EB1C 0880bde8
loc_0201EB20:
    subs     r2, r2, #1               @ 0201EB20 012052e2
    bne      loc_0201EAEC             @ 0201EB24 f0ffff1a
    pop      {r3, pc}                 @ 0201EB28 0880bde8

@ ======================================================================
@ memcpy_0201EB2C  [arm]  addr=0x0201EB2C size=0x30  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 3 known site(s)
@ ======================================================================
memcpy_0201EB2C:
    .arm
    mov      r3, r0                   @ 0201EB2C 0030a0e1
loc_0201EB30:
    ldrb     r2, [r3], #1             @ 0201EB30 0120d3e4
    cmp      r2, #0                   @ 0201EB34 000052e3
    bne      loc_0201EB30             @ 0201EB38 fcffff1a
    sub      r3, r3, #1               @ 0201EB3C 013043e2
loc_0201EB40:
    ldrb     r2, [r1], #1             @ 0201EB40 0120d1e4
    mov      ip, r3                   @ 0201EB44 03c0a0e1
    strb     r2, [r3], #1             @ 0201EB48 0120c3e4
    ldrb     r2, [ip]                 @ 0201EB4C 0020dce5
    cmp      r2, #0                   @ 0201EB50 000052e3
    bne      loc_0201EB40             @ 0201EB54 f9ffff1a
    bx       lr                       @ 0201EB58 1eff2fe1

@ ======================================================================
@ sub_0201EB5C  [arm]  addr=0x0201EB5C size=0x114  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 21 known site(s)
@ ======================================================================
sub_0201EB5C:
    .arm
    push     {r4, lr}                 @ 0201EB5C 10402de9
    ldrb     r2, [r0]                 @ 0201EB60 0020d0e5
    ldrb     r3, [r1]                 @ 0201EB64 0030d1e5
    subs     r3, r2, r3               @ 0201EB68 033052e0
    movne    r0, r3                   @ 0201EB6C 0300a011
    popne    {r4, pc}                 @ 0201EB70 1080bd18
    and      r4, r0, #3               @ 0201EB74 034000e2
    and      r3, r1, #3               @ 0201EB78 033001e2
    cmp      r3, r4                   @ 0201EB7C 040053e1
    bne      loc_0201EC38             @ 0201EB80 2c00001a
    cmp      r4, #0                   @ 0201EB84 000054e3
    beq      loc_0201EBD0             @ 0201EB88 1000000a
    cmp      r2, #0                   @ 0201EB8C 000052e3
    moveq    r0, #0                   @ 0201EB90 0000a003
    popeq    {r4, pc}                 @ 0201EB94 1080bd08
    rsbs     r4, r4, #3               @ 0201EB98 034074e2
    beq      loc_0201EBC8             @ 0201EB9C 0900000a
loc_0201EBA0:
    ldrb     r3, [r0, #1]!            @ 0201EBA0 0130f0e5
    ldrb     r2, [r1, #1]!            @ 0201EBA4 0120f1e5
    subs     r2, r3, r2               @ 0201EBA8 022053e0
    movne    r0, r2                   @ 0201EBAC 0200a011
    popne    {r4, pc}                 @ 0201EBB0 1080bd18
    cmp      r3, #0                   @ 0201EBB4 000053e3
    moveq    r0, #0                   @ 0201EBB8 0000a003
    popeq    {r4, pc}                 @ 0201EBBC 1080bd08
    subs     r4, r4, #1               @ 0201EBC0 014054e2
    bne      loc_0201EBA0             @ 0201EBC4 f5ffff1a
loc_0201EBC8:
    add      r0, r0, #1               @ 0201EBC8 010080e2
    add      r1, r1, #1               @ 0201EBCC 011081e2
loc_0201EBD0:
    ldr      r2, [r0]                 @ 0201EBD0 002090e5
    ldr      r3, [pc, #0x8c]          @ 0201EBD4 8c309fe5
    mvn      r4, r2                   @ 0201EBD8 0240e0e1
    add      lr, r2, r3               @ 0201EBDC 03e082e0
    ldr      ip, [pc, #0x84]          @ 0201EBE0 84c09fe5
    and      r4, lr, r4               @ 0201EBE4 04400ee0
    tst      r4, ip                   @ 0201EBE8 0c0014e1
    ldr      r4, [r1]                 @ 0201EBEC 004091e5
    bne      loc_0201EC24             @ 0201EBF0 0b00001a
    cmp      r2, r4                   @ 0201EBF4 040052e1
    bne      loc_0201EC18             @ 0201EBF8 0600001a
loc_0201EBFC:
    ldr      r2, [r0, #4]!            @ 0201EBFC 0420b0e5
    ldr      r4, [r1, #4]!            @ 0201EC00 0440b1e5
    add      lr, r2, r3               @ 0201EC04 03e082e0
    tst      lr, ip                   @ 0201EC08 0c001ee1
    bne      loc_0201EC24             @ 0201EC0C 0400001a
    cmp      r2, r4                   @ 0201EC10 040052e1
    beq      loc_0201EBFC             @ 0201EC14 f8ffff0a
loc_0201EC18:
    sub      r0, r0, #1               @ 0201EC18 010040e2
    sub      r1, r1, #1               @ 0201EC1C 011041e2
    b        loc_0201EC38             @ 0201EC20 040000ea
loc_0201EC24:
    ldrb     r2, [r0]                 @ 0201EC24 0020d0e5
    ldrb     r3, [r1]                 @ 0201EC28 0030d1e5
    subs     r3, r2, r3               @ 0201EC2C 033052e0
    movne    r0, r3                   @ 0201EC30 0300a011
    popne    {r4, pc}                 @ 0201EC34 1080bd18
loc_0201EC38:
    cmp      r2, #0                   @ 0201EC38 000052e3
    moveq    r0, #0                   @ 0201EC3C 0000a003
    popeq    {r4, pc}                 @ 0201EC40 1080bd08
loc_0201EC44:
    ldrb     r3, [r0, #1]!            @ 0201EC44 0130f0e5
    ldrb     r2, [r1, #1]!            @ 0201EC48 0120f1e5
    subs     r2, r3, r2               @ 0201EC4C 022053e0
    movne    r0, r2                   @ 0201EC50 0200a011
    popne    {r4, pc}                 @ 0201EC54 1080bd18
    cmp      r3, #0                   @ 0201EC58 000053e3
    bne      loc_0201EC44             @ 0201EC5C f8ffff1a
    mov      r0, #0                   @ 0201EC60 0000a0e3
    pop      {r4, pc}                 @ 0201EC64 1080bde8
    .word    0xFEFEFEFF          @ 0201EC68
    .word    0x80808080          @ 0201EC6C

@ ======================================================================
@ strlen_0201EC70  [arm]  addr=0x0201EC70 size=0x34  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 23 known site(s)
@ ======================================================================
strlen_0201EC70:
    .arm
    cmp      r2, #0                   @ 0201EC70 000052e3
    beq      loc_0201EC9C             @ 0201EC74 0800000a
loc_0201EC78:
    ldrb     ip, [r1], #1             @ 0201EC78 01c0d1e4
    ldrb     r3, [r0], #1             @ 0201EC7C 0130d0e4
    cmp      r3, ip                   @ 0201EC80 0c0053e1
    subne    r0, r3, ip               @ 0201EC84 0c004310
    bxne     lr                       @ 0201EC88 1eff2f11
    cmp      r3, #0                   @ 0201EC8C 000053e3
    beq      loc_0201EC9C             @ 0201EC90 0100000a
    subs     r2, r2, #1               @ 0201EC94 012052e2
    bne      loc_0201EC78             @ 0201EC98 f6ffff1a
loc_0201EC9C:
    mov      r0, #0                   @ 0201EC9C 0000a0e3
    bx       lr                       @ 0201ECA0 1eff2fe1

@ ======================================================================
@ strlen_0201ECA4  [arm]  addr=0x0201ECA4 size=0x38  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 6 known site(s)
@ ======================================================================
strlen_0201ECA4:
    .arm
    ldrb     r2, [r0], #1             @ 0201ECA4 0120d0e4
    and      r1, r1, #0xff            @ 0201ECA8 ff1001e2
    cmp      r2, #0                   @ 0201ECAC 000052e3
    beq      loc_0201ECCC             @ 0201ECB0 0500000a
loc_0201ECB4:
    cmp      r2, r1                   @ 0201ECB4 010052e1
    subeq    r0, r0, #1               @ 0201ECB8 01004002
    bxeq     lr                       @ 0201ECBC 1eff2f01
    ldrb     r2, [r0], #1             @ 0201ECC0 0120d0e4
    cmp      r2, #0                   @ 0201ECC4 000052e3
    bne      loc_0201ECB4             @ 0201ECC8 f9ffff1a
loc_0201ECCC:
    cmp      r1, #0                   @ 0201ECCC 000051e3
    movne    r0, #0                   @ 0201ECD0 0000a013
    subeq    r0, r0, #1               @ 0201ECD4 01004002
    bx       lr                       @ 0201ECD8 1eff2fe1

@ ======================================================================
@ memcpy_0201ECDC  [arm]  addr=0x0201ECDC size=0x6C  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 17 known site(s)
@ ======================================================================
memcpy_0201ECDC:
    .arm
    push     {r4, lr}                 @ 0201ECDC 10402de9
    cmp      r1, #0                   @ 0201ECE0 000051e3
    ldrbne   r2, [r1]                 @ 0201ECE4 0020d115
    cmpne    r2, #0                   @ 0201ECE8 00005213
    popeq    {r4, pc}                 @ 0201ECEC 1080bd08
    ldrb     r3, [r0]                 @ 0201ECF0 0030d0e5
    add      r4, r0, #1               @ 0201ECF4 014080e2
    cmp      r3, #0                   @ 0201ECF8 000053e3
    beq      loc_0201ED40             @ 0201ECFC 0f00000a
loc_0201ED00:
    cmp      r3, r2                   @ 0201ED00 020053e1
    bne      loc_0201ED34             @ 0201ED04 0a00001a
    mov      lr, r4                   @ 0201ED08 04e0a0e1
    add      ip, r1, #1               @ 0201ED0C 01c081e2
loc_0201ED10:
    ldrb     r3, [ip], #1             @ 0201ED10 0130dce4
    ldrb     r0, [lr], #1             @ 0201ED14 0100dee4
    cmp      r0, r3                   @ 0201ED18 030050e1
    bne      loc_0201ED28             @ 0201ED1C 0100001a
    cmp      r0, #0                   @ 0201ED20 000050e3
    bne      loc_0201ED10             @ 0201ED24 f9ffff1a
loc_0201ED28:
    cmp      r3, #0                   @ 0201ED28 000053e3
    subeq    r0, r4, #1               @ 0201ED2C 01004402
    popeq    {r4, pc}                 @ 0201ED30 1080bd08
loc_0201ED34:
    ldrb     r3, [r4], #1             @ 0201ED34 0130d4e4
    cmp      r3, #0                   @ 0201ED38 000053e3
    bne      loc_0201ED00             @ 0201ED3C efffff1a
loc_0201ED40:
    mov      r0, #0                   @ 0201ED40 0000a0e3
    pop      {r4, pc}                 @ 0201ED44 1080bde8

@ ======================================================================
@ sub_0201ED48  [arm]  addr=0x0201ED48 size=0x596  category=unknown
@   - References strings: "INFINITY" | "NAN("
@   - Contains a loop
@   - Calls: sub_02024AE8, strlen_02023C2C, sub_0201C320, sub_02022EC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201ED48:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201ED48 f84f2de9
    sub      sp, sp, #0xa8            @ 0201ED4C a8d04de2
    ldr      r5, [sp, #0xd0]          @ 0201ED50 d0509de5
    mov      r4, #0                   @ 0201ED54 0040a0e3
    str      r5, [sp, #0xd0]          @ 0201ED58 d0508de5
    str      r0, [sp]                 @ 0201ED5C 00008de5
    add      r7, sp, #0x80            @ 0201ED60 80708de2
    mov      sb, r1                   @ 0201ED64 0190a0e1
    mov      r8, r2                   @ 0201ED68 0280a0e1
    str      r3, [sp, #4]             @ 0201ED6C 04308de5
    mov      r5, r4                   @ 0201ED70 0450a0e1
    str      r4, [sp, #0x2c]          @ 0201ED74 2c408de5
    mov      r6, #1                   @ 0201ED78 0160a0e3
    mov      r0, #4                   @ 0201ED7C 0400a0e3
loc_0201ED80:
    strh     r4, [r7]                 @ 0201ED80 b040c7e1
    strh     r4, [r7, #2]             @ 0201ED84 b240c7e1
    strh     r4, [r7, #4]             @ 0201ED88 b440c7e1
    strh     r4, [r7, #6]             @ 0201ED8C b640c7e1
    add      r7, r7, #8               @ 0201ED90 087087e2
    subs     r0, r0, #1               @ 0201ED94 010050e2
    bne      loc_0201ED80             @ 0201ED98 f8ffff1a
    mov      r0, #0                   @ 0201ED9C 0000a0e3
    str      r0, [sp, #0x28]          @ 0201EDA0 28008de5
    strh     r4, [r7]                 @ 0201EDA4 b040c7e1
    strh     r4, [r7, #2]             @ 0201EDA8 b240c7e1
    ldr      r2, [sp, #0x28]          @ 0201EDAC 28209de5
    ldr      r1, [sp, #0xd0]          @ 0201EDB0 d0109de5
    strh     r4, [r7, #4]             @ 0201EDB4 b440c7e1
    str      r2, [r1]                 @ 0201EDB8 002081e5
    mov      r1, r2                   @ 0201EDBC 0210a0e1
    mov      r0, r8                   @ 0201EDC0 0800a0e1
    str      r1, [sp, #0x24]          @ 0201EDC4 24108de5
    str      r1, [sp, #0x20]          @ 0201EDC8 20108de5
    str      r1, [sp, #0x1c]          @ 0201EDCC 1c108de5
    str      r1, [sp, #0x18]          @ 0201EDD0 18108de5
    str      r1, [sp, #0x10]          @ 0201EDD4 10108de5
    str      r1, [sp, #0xc]           @ 0201EDD8 0c108de5
    str      r1, [sp, #8]             @ 0201EDDC 08108de5
    add      r5, r5, #1               @ 0201EDE0 015085e2
    blx      sb                       @ 0201EDE4 39ff2fe1
    mov      r1, r0                   @ 0201EDE8 0010a0e1
    ldr      fp, [pc, #0xe44]         @ 0201EDEC 44be9fe5 | string "INFINITY"
    add      r0, sp, #0x4d            @ 0201EDF0 4d008de2
    mov      r7, #4                   @ 0201EDF4 0470a0e3
loc_0201EDF8:
    ldrb     r3, [fp]                 @ 0201EDF8 0030dbe5
    ldrb     r2, [fp, #1]             @ 0201EDFC 0120dbe5
    add      fp, fp, #2               @ 0201EE00 02b08be2
    subs     r7, r7, #1               @ 0201EE04 017057e2
    strb     r2, [r0, #1]             @ 0201EE08 0120c0e5
    strb     r3, [r0], #2             @ 0201EE0C 0230c0e4
    bne      loc_0201EDF8             @ 0201EE10 f8ffff1a
    ldrb     r3, [fp]                 @ 0201EE14 0030dbe5
    ldr      r2, [pc, #0xe1c]         @ 0201EE18 1c2e9fe5 | string "NAN("
    strb     r3, [r0]                 @ 0201EE1C 0030c0e5
    ldrb     r3, [r2, #1]             @ 0201EE20 0130d2e5
    ldrb     r0, [r2, #2]             @ 0201EE24 0200d2e5
    ldrb     r7, [r2]                 @ 0201EE28 0070d2e5
    strb     r3, [sp, #0x31]          @ 0201EE2C 3130cde5
    strb     r0, [sp, #0x32]          @ 0201EE30 3200cde5
    ldrb     r3, [r2, #3]             @ 0201EE34 0330d2e5
    ldrb     r0, [r2, #4]             @ 0201EE38 0400d2e5
    strb     r7, [sp, #0x30]          @ 0201EE3C 3070cde5
    strb     r3, [sp, #0x33]          @ 0201EE40 3330cde5
    strb     r0, [sp, #0x34]          @ 0201EE44 3400cde5
    b        loc_0201F7DC             @ 0201EE48 630200ea
loc_0201EE4C:
    cmp      r6, #0x100               @ 0201EE4C 010c56e3
    bgt      loc_0201EEC4             @ 0201EE50 1b0000ca
    bge      loc_0201F478             @ 0201EE54 870100aa
    cmp      r6, #0x20                @ 0201EE58 200056e3
    bgt      loc_0201EEA8             @ 0201EE5C 110000ca
    bge      loc_0201F39C             @ 0201EE60 4d0100aa
    cmp      r6, #8                   @ 0201EE64 080056e3
    bgt      loc_0201EE9C             @ 0201EE68 0b0000ca
    cmp      r6, #0                   @ 0201EE6C 000056e3
    addge    pc, pc, r6, lsl #2       @ 0201EE70 06f18fa0
    b        loc_0201F7DC             @ 0201EE74 580200ea
    .word    0xEA000257          @ 0201EE78
    .word    0xEA000021          @ 0201EE7C
    .word    0xEA0000FD          @ 0201EE80
    .word    0xEA000254          @ 0201EE84
    .word    0xEA00011C          @ 0201EE88
    .word    0xEA000252          @ 0201EE8C
    .word    0xEA000251          @ 0201EE90
    .word    0xEA000250          @ 0201EE94
    .word    0xEA00011C          @ 0201EE98
loc_0201EE9C:
    cmp      r6, #0x10                @ 0201EE9C 100056e3
    beq      loc_0201F374             @ 0201EEA0 3301000a
    b        loc_0201F7DC             @ 0201EEA4 4c0200ea
loc_0201EEA8:
    cmp      r6, #0x40                @ 0201EEA8 400056e3
    bgt      loc_0201EEB8             @ 0201EEAC 010000ca
    beq      loc_0201F400             @ 0201EEB0 5201000a
    b        loc_0201F7DC             @ 0201EEB4 480200ea
loc_0201EEB8:
    cmp      r6, #0x80                @ 0201EEB8 800056e3
    beq      loc_0201F424             @ 0201EEBC 5801000a
    b        loc_0201F7DC             @ 0201EEC0 450200ea
loc_0201EEC4:
    cmp      r6, #0x2000              @ 0201EEC4 020a56e3
    bgt      loc_0201EEEC             @ 0201EEC8 070000ca
    bge      loc_0201F0E8             @ 0201EECC 850000aa
    cmp      r6, #0x200               @ 0201EED0 020c56e3
    bgt      loc_0201EEE0             @ 0201EED4 010000ca
    beq      loc_0201F4B0             @ 0201EED8 7401000a
    b        loc_0201F7DC             @ 0201EEDC 3e0200ea
loc_0201EEE0:
    cmp      r6, #0x400               @ 0201EEE0 010b56e3
    beq      loc_0201F4C0             @ 0201EEE4 7501000a
    b        loc_0201F7DC             @ 0201EEE8 3b0200ea
loc_0201EEEC:
    cmp      r6, #0x4000              @ 0201EEEC 010956e3
    bgt      loc_0201EEFC             @ 0201EEF0 010000ca
    beq      loc_0201F008             @ 0201EEF4 4300000a
    b        loc_0201F7DC             @ 0201EEF8 370200ea
loc_0201EEFC:
    cmp      r6, #0x8000              @ 0201EEFC 020956e3
    beq      loc_0201F500             @ 0201EF00 7e01000a
    b        loc_0201F7DC             @ 0201EF04 340200ea
    .word    0xE3510080          @ 0201EF08
    .word    0x23A00000          @ 0201EF0C
    .word    0x359F0D28          @ 0201EF10
    .word    0x31A02081          @ 0201EF14
    .word    0x319000B2          @ 0201EF18
    .word    0x32000C01          @ 0201EF1C
    .word    0xE3500000          @ 0201EF20
    .word    0x0A000008          @ 0201EF24
    .word    0xE3A01000          @ 0201EF28
    .word    0xE1A00008          @ 0201EF2C
    .word    0xE1A02001          @ 0201EF30
    .word    0xE12FFF39          @ 0201EF34
    .word    0xE1A01000          @ 0201EF38
    .word    0xE59D002C          @ 0201EF3C
    .word    0xE2800001          @ 0201EF40
    .word    0xE58D002C          @ 0201EF44
    .word    0xEA000223          @ 0201EF48
    .word    0xE3510080          @ 0201EF4C
    .word    0x21A00001          @ 0201EF50
    .word    0x359F0CE8          @ 0201EF54
    .word    0x37D00001          @ 0201EF58
    .word    0xE3500049          @ 0201EF5C
    .word    0xCA000008          @ 0201EF60
    .word    0xAA000015          @ 0201EF64
    .word    0xE350002D          @ 0201EF68
    .word    0xCA000023          @ 0201EF6C
    .word    0xE350002B          @ 0201EF70
    .word    0xBA000021          @ 0201EF74
    .word    0x0A000007          @ 0201EF78
    .word    0xE350002D          @ 0201EF7C
    .word    0x0A000003          @ 0201EF80
    .word    0xEA00001D          @ 0201EF84
    .word    0xE350004E          @ 0201EF88
    .word    0x0A000013          @ 0201EF8C
    .word    0xEA00001A          @ 0201EF90
    .word    0xE3A00001          @ 0201EF94
    .word    0xE58D0028          @ 0201EF98
    .word    0xE3A01000          @ 0201EF9C
    .word    0xE1A00008          @ 0201EFA0
    .word    0xE1A02001          @ 0201EFA4
    .word    0xE2855001          @ 0201EFA8
    .word    0xE12FFF39          @ 0201EFAC
    .word    0xE1A01000          @ 0201EFB0
    .word    0xE3A00001          @ 0201EFB4
    .word    0xE58D0018          @ 0201EFB8
    .word    0xEA000206          @ 0201EFBC
    .word    0xE2855001          @ 0201EFC0
    .word    0xE1A00008          @ 0201EFC4
    .word    0xE3A01000          @ 0201EFC8
    .word    0xE1A02001          @ 0201EFCC
    .word    0xE12FFF39          @ 0201EFD0
    .word    0xE1A01000          @ 0201EFD4
    .word    0xE3A06901          @ 0201EFD8
    .word    0xEA0001FE          @ 0201EFDC
    .word    0xE2855001          @ 0201EFE0
    .word    0xE1A00008          @ 0201EFE4
    .word    0xE3A01000          @ 0201EFE8
    .word    0xE1A02001          @ 0201EFEC
    .word    0xE12FFF39          @ 0201EFF0
    .word    0xE1A01000          @ 0201EFF4
    .word    0xE3A06A02          @ 0201EFF8
    .word    0xEA0001F6          @ 0201EFFC
    .word    0xE3A06002          @ 0201F000
    .word    0xEA0001F4          @ 0201F004
loc_0201F008:
    mov      r6, #1                   @ 0201F008 0160a0e3
    add      fp, sp, #0x4d            @ 0201F00C 4db08de2
    add      r7, sp, #0x76            @ 0201F010 76708de2
    mov      r3, #4                   @ 0201F014 0430a0e3
loc_0201F018:
    ldrb     r2, [fp]                 @ 0201F018 0020dbe5
    ldrb     r0, [fp, #1]             @ 0201F01C 0100dbe5
    add      fp, fp, #2               @ 0201F020 02b08be2
    subs     r3, r3, #1               @ 0201F024 013053e2
    strb     r0, [r7, #1]             @ 0201F028 0100c7e5
    strb     r2, [r7], #2             @ 0201F02C 0220c7e4
    bne      loc_0201F018             @ 0201F030 f8ffff1a
    ldrb     r0, [fp]                 @ 0201F034 0000dbe5
    add      fp, sp, #0x76            @ 0201F038 76b08de2
    strb     r0, [r7]                 @ 0201F03C 0000c7e5
    ldr      r7, [pc, #0xbfc]         @ 0201F040 fc7b9fe5 | ptr 0x0211BD88
    b        loc_0201F064             @ 0201F044 060000ea
loc_0201F048:
    mov      r1, #0                   @ 0201F048 0010a0e3
    mov      r0, r8                   @ 0201F04C 0800a0e1
    mov      r2, r1                   @ 0201F050 0120a0e1
    add      r6, r6, #1               @ 0201F054 016086e2
    add      r5, r5, #1               @ 0201F058 015085e2
    blx      sb                       @ 0201F05C 39ff2fe1
    mov      r1, r0                   @ 0201F060 0010a0e1
loc_0201F064:
    cmp      r6, #8                   @ 0201F064 080056e3
    bge      loc_0201F084             @ 0201F068 050000aa
    mov      r2, r1                   @ 0201F06C 0120a0e1
    cmp      r1, #0x80                @ 0201F070 800051e3
    ldrblo   r2, [r7, r1]             @ 0201F074 0120d737
    ldrb     r0, [fp, r6]             @ 0201F078 0600dbe7
    cmp      r0, r2                   @ 0201F07C 020050e1
    beq      loc_0201F048             @ 0201F080 f0ffff0a
loc_0201F084:
    cmp      r6, #3                   @ 0201F084 030056e3
    beq      loc_0201F094             @ 0201F088 0100000a
    cmp      r6, #8                   @ 0201F08C 080056e3
    bne      loc_0201F0E0             @ 0201F090 1200001a
loc_0201F094:
    ldr      r0, [sp, #0x28]          @ 0201F094 28009de5
    cmp      r0, #0                   @ 0201F098 000050e3
    beq      loc_0201F0B4             @ 0201F09C 0400000a
    ldr      r1, [pc, #0xba0]         @ 0201F0A0 a01b9fe5 | ptr 0x0214BD9C
    mov      r0, #0                   @ 0201F0A4 0000a0e3
    ldr      r1, [r1]                 @ 0201F0A8 001091e5
    bl       sub_02024AE8             @ 0201F0AC 8d1600eb
    b        loc_0201F0BC             @ 0201F0B0 010000ea
loc_0201F0B4:
    ldr      r0, [pc, #0xb8c]         @ 0201F0B4 8c0b9fe5 | ptr 0x0214BD9C
    ldr      r0, [r0]                 @ 0201F0B8 000090e5
loc_0201F0BC:
    bl       strlen_02023C2C          @ 0201F0BC da1200eb
    ldr      r2, [sp, #0x2c]          @ 0201F0C0 2c209de5
    add      r3, r2, r6               @ 0201F0C4 063082e0
    ldr      r2, [sp, #0x18]          @ 0201F0C8 18209de5
    add      r3, r2, r3               @ 0201F0CC 033082e0
    ldr      r2, [sp, #4]             @ 0201F0D0 04209de5
    add      sp, sp, #0xa8            @ 0201F0D4 a8d08de2
    str      r3, [r2]                 @ 0201F0D8 003082e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201F0DC f88fbde8
loc_0201F0E0:
    mov      r6, #0x1000              @ 0201F0E0 016aa0e3
    b        loc_0201F7DC             @ 0201F0E4 bc0100ea
loc_0201F0E8:
    ldrb     r3, [sp, #0x30]          @ 0201F0E8 3030dde5
    ldrb     r0, [sp, #0x32]          @ 0201F0EC 3200dde5
    ldrb     r2, [sp, #0x31]          @ 0201F0F0 3120dde5
    strb     r3, [sp, #0x40]          @ 0201F0F4 4030cde5
    strb     r0, [sp, #0x42]          @ 0201F0F8 4200cde5
    ldrb     r3, [sp, #0x33]          @ 0201F0FC 3330dde5
    ldrb     r0, [sp, #0x34]          @ 0201F100 3400dde5
    strb     r2, [sp, #0x41]          @ 0201F104 4120cde5
    mov      r6, #1                   @ 0201F108 0160a0e3
    strb     r0, [sp, #0x44]          @ 0201F10C 4400cde5
    mov      r7, #0                   @ 0201F110 0070a0e3
    add      r2, sp, #0x56            @ 0201F114 56208de2
    strb     r3, [sp, #0x43]          @ 0201F118 4330cde5
    mov      r0, #8                   @ 0201F11C 0800a0e3
loc_0201F120:
    strb     r7, [r2]                 @ 0201F120 0070c2e5
    strb     r7, [r2, #1]             @ 0201F124 0170c2e5
    strb     r7, [r2, #2]             @ 0201F128 0270c2e5
    strb     r7, [r2, #3]             @ 0201F12C 0370c2e5
    add      r2, r2, #4               @ 0201F130 042082e2
    subs     r0, r0, #1               @ 0201F134 010050e2
    bne      loc_0201F120             @ 0201F138 f8ffff1a
    ldr      fp, [pc, #0xb00]         @ 0201F13C 00bb9fe5 | ptr 0x0211BD88
    b        loc_0201F160             @ 0201F140 060000ea
loc_0201F144:
    mov      r1, #0                   @ 0201F144 0010a0e3
    mov      r0, r8                   @ 0201F148 0800a0e1
    mov      r2, r1                   @ 0201F14C 0120a0e1
    add      r6, r6, #1               @ 0201F150 016086e2
    add      r5, r5, #1               @ 0201F154 015085e2
    blx      sb                       @ 0201F158 39ff2fe1
    mov      r1, r0                   @ 0201F15C 0010a0e1
loc_0201F160:
    cmp      r6, #4                   @ 0201F160 040056e3
    bge      loc_0201F184             @ 0201F164 060000aa
    add      r0, sp, #0x40            @ 0201F168 40008de2
    mov      r2, r1                   @ 0201F16C 0120a0e1
    cmp      r1, #0x80                @ 0201F170 800051e3
    ldrblo   r2, [fp, r1]             @ 0201F174 0120db37
    ldrb     r0, [r0, r6]             @ 0201F178 0600d0e7
    cmp      r0, r2                   @ 0201F17C 020050e1
    beq      loc_0201F144             @ 0201F180 efffff0a
loc_0201F184:
    sub      r0, r6, #3               @ 0201F184 030046e2
    cmp      r0, #1                   @ 0201F188 010050e3
    bhi      loc_0201F278             @ 0201F18C 3900008a
    cmp      r6, #4                   @ 0201F190 040056e3
    bne      loc_0201F21C             @ 0201F194 2000001a
    ldr      fp, [pc, #0xaa0]         @ 0201F198 a0ba9fe5 | ptr 0x0211BE08
    b        loc_0201F1C4             @ 0201F19C 080000ea
loc_0201F1A0:
    add      r0, sp, #0x56            @ 0201F1A0 56008de2
    strb     r1, [r0, r7]             @ 0201F1A4 0710c0e7
    mov      r1, #0                   @ 0201F1A8 0010a0e3
    mov      r0, r8                   @ 0201F1AC 0800a0e1
    mov      r2, r1                   @ 0201F1B0 0120a0e1
    add      r7, r7, #1               @ 0201F1B4 017087e2
    add      r5, r5, #1               @ 0201F1B8 015085e2
    blx      sb                       @ 0201F1BC 39ff2fe1
    mov      r1, r0                   @ 0201F1C0 0010a0e1
loc_0201F1C4:
    cmp      r7, #0x20                @ 0201F1C4 200057e3
    bge      loc_0201F20C             @ 0201F1C8 0f0000aa
    cmp      r1, #0x80                @ 0201F1CC 800051e3
    movhs    r0, #0                   @ 0201F1D0 0000a023
    lsllo    r0, r1, #1               @ 0201F1D4 8100a031
    ldrhlo   r0, [fp, r0]             @ 0201F1D8 b0009b31
    andlo    r0, r0, #8               @ 0201F1DC 08000032
    cmp      r0, #0                   @ 0201F1E0 000050e3
    bne      loc_0201F1A0             @ 0201F1E4 edffff1a
    cmp      r1, #0x80                @ 0201F1E8 800051e3
    movhs    r0, #0                   @ 0201F1EC 0000a023
    lsllo    r0, r1, #1               @ 0201F1F0 8100a031
    ldrhlo   r0, [fp, r0]             @ 0201F1F4 b0009b31
    andlo    r0, r0, #1               @ 0201F1F8 01000032
    cmp      r0, #0                   @ 0201F1FC 000050e3
    bne      loc_0201F1A0             @ 0201F200 e6ffff1a
    cmp      r1, #0x2e                @ 0201F204 2e0051e3
    beq      loc_0201F1A0             @ 0201F208 e4ffff0a
loc_0201F20C:
    cmp      r1, #0x29                @ 0201F20C 290051e3
    movne    r6, #0x1000              @ 0201F210 016aa013
    bne      loc_0201F7DC             @ 0201F214 7001001a
    add      r7, r7, #1               @ 0201F218 017087e2
loc_0201F21C:
    ldr      r1, [sp, #0x28]          @ 0201F21C 28109de5
    add      r0, sp, #0x56            @ 0201F220 56008de2
    mov      r4, #0                   @ 0201F224 0040a0e3
    strb     r4, [r0, r7]             @ 0201F228 0740c0e7
    cmp      r1, #0                   @ 0201F22C 000051e3
    beq      loc_0201F250             @ 0201F230 0600000a
    bl       sub_0201C320             @ 0201F234 39f4ffeb
    mov      r2, r0                   @ 0201F238 0020a0e1
    mov      r3, r1                   @ 0201F23C 0130a0e1
    mov      r0, r4                   @ 0201F240 0400a0e1
    mov      r1, r4                   @ 0201F244 0410a0e1
    bl       sub_02022EC0             @ 0201F248 1c0f00eb
    b        loc_0201F254             @ 0201F24C 000000ea
loc_0201F250:
    bl       sub_0201C320             @ 0201F250 32f4ffeb
loc_0201F254:
    ldr      r2, [sp, #0x2c]          @ 0201F254 2c209de5
    add      r2, r2, r6               @ 0201F258 062082e0
    add      r3, r7, r2               @ 0201F25C 023087e0
    ldr      r2, [sp, #0x18]          @ 0201F260 18209de5
    add      r3, r2, r3               @ 0201F264 033082e0
    ldr      r2, [sp, #4]             @ 0201F268 04209de5
    add      sp, sp, #0xa8            @ 0201F26C a8d08de2
    str      r3, [r2]                 @ 0201F270 003082e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201F274 f88fbde8
loc_0201F278:
    b        loc_0201F0E0             @ 0201F278 98ffffea
    .word    0xE351002E          @ 0201F27C
    .word    0x1A000001          @ 0201F280
    .word    0xE3A06010          @ 0201F284
    .word    0xEA00014D          @ 0201F288
    .word    0xE3510080          @ 0201F28C
    .word    0x23A00000          @ 0201F290
    .word    0x359F09A4          @ 0201F294
    .word    0x31A02081          @ 0201F298
    .word    0x319000B2          @ 0201F29C
    .word    0x32000008          @ 0201F2A0
    .word    0xE3500000          @ 0201F2A4
    .word    0x03A06A01          @ 0201F2A8
    .word    0x0A00014A          @ 0201F2AC
    .word    0xE3510030          @ 0201F2B0
    .word    0x1A00000F          @ 0201F2B4
    .word    0xE2855001          @ 0201F2B8
    .word    0xE1A00008          @ 0201F2BC
    .word    0xE3A01000          @ 0201F2C0
    .word    0xE1A02001          @ 0201F2C4
    .word    0xE12FFF39          @ 0201F2C8
    .word    0xE3500000          @ 0201F2CC
    .word    0xE1A01000          @ 0201F2D0
    .word    0xBA000002          @ 0201F2D4
    .word    0xE3500080          @ 0201F2D8
    .hword   0x2960              @ 0201F2DC

@ ======================================================================
@ sub_0201F2DE  [thumb]  addr=0x0201F2DE size=0x354  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201F2DE:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 0201F2DE 9fb5
    movs     r0, r0                   @ 0201F2E0 0000
    .hword   0xB7D2              @ 0201F2E2
    .word    0xE3500058          @ 0201F2E4
    .word    0x03A06902          @ 0201F2E8
    .word    0x03A04001          @ 0201F2EC
    .word    0x13A06004          @ 0201F2F0
    .word    0xEA000138          @ 0201F2F4
    .word    0xE3A06008          @ 0201F2F8
    .word    0xEA000136          @ 0201F2FC
    .word    0xE3510030          @ 0201F300
    .word    0x13A06008          @ 0201F304
    .word    0x1A000133          @ 0201F308
    .word    0xEA00012C          @ 0201F30C
    .word    0xE3510080          @ 0201F310
    .word    0x23A00000          @ 0201F314
    .word    0x359F0920          @ 0201F318
    .word    0x31A02081          @ 0201F31C
    .word    0x319000B2          @ 0201F320
    .word    0x32000008          @ 0201F324
    .word    0xE3500000          @ 0201F328
    .word    0x1A000004          @ 0201F32C
    .word    0xE351002E          @ 0201F330
    .word    0x13A06040          @ 0201F334
    .word    0x1A000127          @ 0201F338
    .word    0xE3A06020          @ 0201F33C
    .word    0xEA00011F          @ 0201F340
    .word    0xE5DD2084          @ 0201F344
    .word    0xE3520014          @ 0201F348
    .word    0x259D001C          @ 0201F34C
    .word    0x22800001          @ 0201F350
    .word    0x258D001C          @ 0201F354
    .word    0x2A000004          @ 0201F358
    .word    0xE2820001          @ 0201F35C
    .word    0xE5CD0084          @ 0201F360
    .word    0xE28D0080          @ 0201F364
    .word    0xE0800002          @ 0201F368
    .word    0xE5C01005          @ 0201F36C
    .word    0xEA000113          @ 0201F370
    .arm
loc_0201F374:
    cmp      r1, #0x80                @ 0201F374 800051e3
    movhs    r0, #0                   @ 0201F378 0000a023
    ldrlo    r0, [pc, #0x8bc]         @ 0201F37C bc089f35 | ptr 0x0211BE08
    lsllo    r2, r1, #1               @ 0201F380 8120a031
    ldrhlo   r0, [r0, r2]             @ 0201F384 b2009031
    andlo    r0, r0, #8               @ 0201F388 08000032
    cmp      r0, #0                   @ 0201F38C 000050e3
    moveq    r6, #0x1000              @ 0201F390 016aa003
    movne    r6, #0x20                @ 0201F394 2060a013
    b        loc_0201F7DC             @ 0201F398 0f0100ea
loc_0201F39C:
    cmp      r1, #0x80                @ 0201F39C 800051e3
    movhs    r0, #0                   @ 0201F3A0 0000a023
    ldrlo    r0, [pc, #0x894]         @ 0201F3A4 94089f35 | ptr 0x0211BE08
    lsllo    r2, r1, #1               @ 0201F3A8 8120a031
    ldrhlo   r0, [r0, r2]             @ 0201F3AC b2009031
    andlo    r0, r0, #8               @ 0201F3B0 08000032
    cmp      r0, #0                   @ 0201F3B4 000050e3
    moveq    r6, #0x40                @ 0201F3B8 4060a003
    beq      loc_0201F7DC             @ 0201F3BC 0601000a
    ldrb     r3, [sp, #0x84]          @ 0201F3C0 8430dde5
    cmp      r3, #0x14                @ 0201F3C4 140053e3
    bhs      loc_0201F3FC             @ 0201F3C8 0b00002a
    cmp      r1, #0x30                @ 0201F3CC 300051e3
    cmpeq    r3, #0                   @ 0201F3D0 00005303
    beq      loc_0201F3F0             @ 0201F3D4 0500000a
    ldrb     r2, [sp, #0x84]          @ 0201F3D8 8420dde5
    add      r0, sp, #0x80            @ 0201F3DC 80008de2
    add      r0, r0, r3               @ 0201F3E0 030080e0
    add      r2, r2, #1               @ 0201F3E4 012082e2
    strb     r2, [sp, #0x84]          @ 0201F3E8 8420cde5
    strb     r1, [r0, #5]             @ 0201F3EC 0510c0e5
loc_0201F3F0:
    ldr      r0, [sp, #0x1c]          @ 0201F3F0 1c009de5
    sub      r0, r0, #1               @ 0201F3F4 010040e2
    str      r0, [sp, #0x1c]          @ 0201F3F8 1c008de5
loc_0201F3FC:
    b        loc_0201F7C4             @ 0201F3FC f00000ea
loc_0201F400:
    cmp      r1, #0x80                @ 0201F400 800051e3
    movhs    r0, r1                   @ 0201F404 0100a021
    ldrlo    r0, [pc, #0x834]         @ 0201F408 34089f35 | ptr 0x0211BD88
    ldrblo   r0, [r0, r1]             @ 0201F40C 0100d037
    cmp      r0, #0x45                @ 0201F410 450050e3
    movne    r6, #0x800               @ 0201F414 026ba013
    bne      loc_0201F7DC             @ 0201F418 ef00001a
    mov      r6, #0x80                @ 0201F41C 8060a0e3
    b        loc_0201F7C4             @ 0201F420 e70000ea
loc_0201F424:
    cmp      r1, #0x2b                @ 0201F424 2b0051e3
    bne      loc_0201F448             @ 0201F428 0600001a
    add      r5, r5, #1               @ 0201F42C 015085e2
    mov      r0, r8                   @ 0201F430 0800a0e1
    mov      r1, #0                   @ 0201F434 0010a0e3
    mov      r2, r1                   @ 0201F438 0120a0e1
    blx      sb                       @ 0201F43C 39ff2fe1
    mov      r1, r0                   @ 0201F440 0010a0e1
    b        loc_0201F470             @ 0201F444 090000ea
loc_0201F448:
    cmp      r1, #0x2d                @ 0201F448 2d0051e3
    bne      loc_0201F470             @ 0201F44C 0700001a
    mov      r1, #0                   @ 0201F450 0010a0e3
    mov      r0, r8                   @ 0201F454 0800a0e1
    mov      r2, r1                   @ 0201F458 0120a0e1
    add      r5, r5, #1               @ 0201F45C 015085e2
    blx      sb                       @ 0201F460 39ff2fe1
    mov      r1, r0                   @ 0201F464 0010a0e1
    mov      r0, #1                   @ 0201F468 0100a0e3
    str      r0, [sp, #0x24]          @ 0201F46C 24008de5
loc_0201F470:
    mov      r6, #0x100               @ 0201F470 016ca0e3
    b        loc_0201F7DC             @ 0201F474 d80000ea
loc_0201F478:
    cmp      r1, #0x80                @ 0201F478 800051e3
    movhs    r0, #0                   @ 0201F47C 0000a023
    ldrlo    r0, [pc, #0x7b8]         @ 0201F480 b8079f35 | ptr 0x0211BE08
    lsllo    r2, r1, #1               @ 0201F484 8120a031
    ldrhlo   r0, [r0, r2]             @ 0201F488 b2009031
    andlo    r0, r0, #8               @ 0201F48C 08000032
    cmp      r0, #0                   @ 0201F490 000050e3
    moveq    r6, #0x1000              @ 0201F494 016aa003
    beq      loc_0201F7DC             @ 0201F498 cf00000a
    cmp      r1, #0x30                @ 0201F49C 300051e3
    movne    r6, #0x400               @ 0201F4A0 016ba013
    bne      loc_0201F7DC             @ 0201F4A4 cc00001a
    mov      r6, #0x200               @ 0201F4A8 026ca0e3
    b        loc_0201F7C4             @ 0201F4AC c40000ea
loc_0201F4B0:
    cmp      r1, #0x30                @ 0201F4B0 300051e3
    movne    r6, #0x400               @ 0201F4B4 016ba013
    bne      loc_0201F7DC             @ 0201F4B8 c700001a
    b        loc_0201F7C4             @ 0201F4BC c00000ea
loc_0201F4C0:
    cmp      r1, #0x80                @ 0201F4C0 800051e3
    movhs    r0, #0                   @ 0201F4C4 0000a023
    ldrlo    r0, [pc, #0x770]         @ 0201F4C8 70079f35 | ptr 0x0211BE08
    lsllo    r2, r1, #1               @ 0201F4CC 8120a031
    ldrhlo   r0, [r0, r2]             @ 0201F4D0 b2009031
    andlo    r0, r0, #8               @ 0201F4D4 08000032
    cmp      r0, #0                   @ 0201F4D8 000050e3
    moveq    r6, #0x800               @ 0201F4DC 026ba003
    beq      loc_0201F7DC             @ 0201F4E0 bd00000a
    ldr      r0, [sp, #0x20]          @ 0201F4E4 20009de5
    sub      r2, r1, #0x30            @ 0201F4E8 302041e2
    mov      r1, #0xa                 @ 0201F4EC 0a10a0e3
    mla      r0, r1, r0, r2           @ 0201F4F0 912020e0
    str      r0, [sp, #0x20]          @ 0201F4F4 20008de5
    cmp      r0, #0x134               @ 0201F4F8 4d0f50e3
    b        loc_0201F7B8             @ 0201F4FC ad0000ea
loc_0201F500:
    cmp      r4, #0x20                @ 0201F500 200054e3
    bgt      loc_0201F550             @ 0201F504 110000ca
    bge      loc_0201F6FC             @ 0201F508 7b0000aa
    cmp      r4, #8                   @ 0201F50C 080054e3
    bgt      loc_0201F544             @ 0201F510 0b0000ca
    cmp      r4, #0                   @ 0201F514 000054e3
    addge    pc, pc, r4, lsl #2       @ 0201F518 04f18fa0
    b        loc_0201F7DC             @ 0201F51C ae0000ea
    .word    0xEA0000AD          @ 0201F520
    .word    0xEA000012          @ 0201F524
    .word    0xEA000022          @ 0201F528
    .word    0xEA0000AA          @ 0201F52C
    .word    0xEA000024          @ 0201F530
    .word    0xEA0000A8          @ 0201F534
    .word    0xEA0000A7          @ 0201F538
    .word    0xEA0000A6          @ 0201F53C
    .word    0xEA00004D          @ 0201F540
loc_0201F544:
    cmp      r4, #0x10                @ 0201F544 100054e3
    beq      loc_0201F6D8             @ 0201F548 6200000a
    b        loc_0201F7DC             @ 0201F54C a20000ea
loc_0201F550:
    cmp      r4, #0x80                @ 0201F550 800054e3
    bgt      loc_0201F568             @ 0201F554 030000ca
    bge      loc_0201F764             @ 0201F558 810000aa
    cmp      r4, #0x40                @ 0201F55C 400054e3
    beq      loc_0201F72C             @ 0201F560 7100000a
    b        loc_0201F7DC             @ 0201F564 9c0000ea
loc_0201F568:
    cmp      r4, #0x100               @ 0201F568 010c54e3
    beq      loc_0201F774             @ 0201F56C 8000000a
    b        loc_0201F7DC             @ 0201F570 990000ea
    .word    0xE3A01000          @ 0201F574
    .word    0xE28D0045          @ 0201F578
    .word    0xE58D0014          @ 0201F57C
    .word    0xE58D1008          @ 0201F580
    .word    0xE5C01000          @ 0201F584
    .word    0xE5C01001          @ 0201F588
    .word    0xE5C01002          @ 0201F58C
    .word    0xE5C01003          @ 0201F590
    .word    0xE5C01004          @ 0201F594
    .word    0xE5C01005          @ 0201F598
    .word    0xE5C01006          @ 0201F59C
    .word    0xE5C01007          @ 0201F5A0
    .word    0xE1A0A001          @ 0201F5A4
    .word    0xE3A04002          @ 0201F5A8
    .word    0xE2855001          @ 0201F5AC
    .word    0xE1A00008          @ 0201F5B0
    .word    0xEA000085          @ 0201F5B4
    .word    0xE3510030          @ 0201F5B8
    .word    0x13A04004          @ 0201F5BC
    .word    0x1A000085          @ 0201F5C0
    .word    0xEA00007E          @ 0201F5C4
    .word    0xE3510080          @ 0201F5C8
    .word    0x23A00000          @ 0201F5CC
    .word    0x359F0668          @ 0201F5D0
    .word    0x31A02081          @ 0201F5D4
    .word    0x319000B2          @ 0201F5D8
    .word    0x32000B01          @ 0201F5DC
    .word    0xE3500000          @ 0201F5E0
    .word    0x1A000004          @ 0201F5E4
    .word    0xE351002E          @ 0201F5E8
    .word    0x13A04010          @ 0201F5EC
    .word    0x1A000079          @ 0201F5F0
    .word    0xE3A04008          @ 0201F5F4
    .word    0xEA000071          @ 0201F5F8
    .word    0xE59D2008          @ 0201F5FC
    .word    0xE3A0000E          @ 0201F600
    .word    0xE1520000          @ 0201F604
    .word    0x2A00001A          @ 0201F608
    .word    0xE1A00002          @ 0201F60C
    .word    0xE2800001          @ 0201F610
    .word    0xE58D0008          @ 0201F614
    .word    0xE59D0014          @ 0201F618
    .word    0xE08A2FAA          @ 0201F61C
    .word    0xE3510000          @ 0201F620
    .word    0xE7D000C2          @ 0201F624
    .word    0xBA000002          @ 0201F628
    .word    0xE3510080          @ 0201F62C
    .hword   0x260C              @ 0201F630

@ ======================================================================
@ sub_0201F632  [thumb]  addr=0x0201F632 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201F632:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 0201F632 9fb5
    asrs     r1, r0, #0x20            @ 0201F634 0110
    .hword   0xB7D2              @ 0201F636
    .word    0xE3510041          @ 0201F638
    .word    0xA2411037          @ 0201F63C
    .word    0xB2411030          @ 0201F640
    .word    0xE1A02FAA          @ 0201F644
    .word    0xE20130FF          @ 0201F648
    .word    0xE0621F8A          @ 0201F64C
    .word    0xE0921FE1          @ 0201F650
    .word    0x01A01203          @ 0201F654
    .word    0xE08A2FAA          @ 0201F658
    .word    0x11800003          @ 0201F65C
    .word    0x020110FF          @ 0201F660
    .word    0x01800001          @ 0201F664
    .word    0xE59D1014          @ 0201F668
    .word    0xE28AA001          @ 0201F66C
    .word    0xE7C100C2          @ 0201F670
    .word    0xEA000052          @ 0201F674
    .word    0xEA000051          @ 0201F678
    .word    0xE3510080          @ 0201F67C
    .word    0x23A00000          @ 0201F680
    .word    0x359F05B4          @ 0201F684
    .word    0x31A02081          @ 0201F688
    .word    0x319000B2          @ 0201F68C
    .word    0x32000B01          @ 0201F690
    .word    0xE3500000          @ 0201F694
    .word    0x03A04010          @ 0201F698
    .word    0x0A00004E          @ 0201F69C
    .word    0xE59D2008          @ 0201F6A0
    .word    0xE3A0000E          @ 0201F6A4
    .word    0xE1520000          @ 0201F6A8
    .word    0x2A000008          @ 0201F6AC
    .word    0xE59D0014          @ 0201F6B0
    .word    0xE08A2FAA          @ 0201F6B4
    .word    0xE3510000          @ 0201F6B8
    .word    0xE7D000C2          @ 0201F6BC
    .word    0xBA000002          @ 0201F6C0
    .word    0xE3510080          @ 0201F6C4
    .hword   0x2574              @ 0201F6C8

@ ======================================================================
@ sub_0201F6CA  [thumb]  addr=0x0201F6CA size=0x162  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0201F82C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201F6CA:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 0201F6CA 9fb5
    asrs     r1, r0, #0x20            @ 0201F6CC 0110
    .hword   0xB7D2              @ 0201F6CE
    .word    0xEAFFFFD8          @ 0201F6D0
    .word    0xEA00003A          @ 0201F6D4
    .arm
loc_0201F6D8:
    cmp      r1, #0x80                @ 0201F6D8 800051e3
    movhs    r0, r1                   @ 0201F6DC 0100a021
    ldrlo    r0, [pc, #0x55c]         @ 0201F6E0 5c059f35 | ptr 0x0211BD88
    ldrblo   r0, [r0, r1]             @ 0201F6E4 0100d037
    cmp      r0, #0x50                @ 0201F6E8 500050e3
    movne    r6, #0x800               @ 0201F6EC 026ba013
    bne      loc_0201F7DC             @ 0201F6F0 3900001a
    mov      r4, #0x20                @ 0201F6F4 2040a0e3
    b        loc_0201F7C4             @ 0201F6F8 310000ea
loc_0201F6FC:
    cmp      r1, #0x2d                @ 0201F6FC 2d0051e3
    moveq    r0, #1                   @ 0201F700 0100a003
    streq    r0, [sp, #0xc]           @ 0201F704 0c008d05
    beq      loc_0201F724             @ 0201F708 0500000a
    cmp      r1, #0x2b                @ 0201F70C 2b0051e3
    beq      loc_0201F724             @ 0201F710 0300000a
    mov      r0, r8                   @ 0201F714 0800a0e1
    mov      r2, #1                   @ 0201F718 0120a0e3
    blx      sb                       @ 0201F71C 39ff2fe1
    sub      r5, r5, #1               @ 0201F720 015045e2
loc_0201F724:
    mov      r4, #0x40                @ 0201F724 4040a0e3
    b        loc_0201F7C4             @ 0201F728 250000ea
loc_0201F72C:
    cmp      r1, #0x80                @ 0201F72C 800051e3
    movhs    r0, #0                   @ 0201F730 0000a023
    ldrlo    r0, [pc, #0x504]         @ 0201F734 04059f35 | ptr 0x0211BE08
    lsllo    r2, r1, #1               @ 0201F738 8120a031
    ldrhlo   r0, [r0, r2]             @ 0201F73C b2009031
    andlo    r0, r0, #8               @ 0201F740 08000032
    cmp      r0, #0                   @ 0201F744 000050e3
    moveq    r6, #0x1000              @ 0201F748 016aa003
    beq      loc_0201F7DC             @ 0201F74C 2200000a
    cmp      r1, #0x30                @ 0201F750 300051e3
    movne    r4, #0x100               @ 0201F754 014ca013
    bne      loc_0201F7DC             @ 0201F758 1f00001a
    mov      r4, #0x80                @ 0201F75C 8040a0e3
    b        loc_0201F7C4             @ 0201F760 170000ea
loc_0201F764:
    cmp      r1, #0x30                @ 0201F764 300051e3
    movne    r4, #0x100               @ 0201F768 014ca013
    bne      loc_0201F7DC             @ 0201F76C 1a00001a
    b        loc_0201F7C4             @ 0201F770 130000ea
loc_0201F774:
    cmp      r1, #0x80                @ 0201F774 800051e3
    movhs    r0, #0                   @ 0201F778 0000a023
    ldrlo    r0, [pc, #0x4bc]         @ 0201F77C bc049f35 | ptr 0x0211BE08
    lsllo    r2, r1, #1               @ 0201F780 8120a031
    ldrhlo   r0, [r0, r2]             @ 0201F784 b2009031
    andlo    r0, r0, #8               @ 0201F788 08000032
    cmp      r0, #0                   @ 0201F78C 000050e3
    moveq    r6, #0x800               @ 0201F790 026ba003
    beq      loc_0201F7DC             @ 0201F794 1000000a
    ldr      r0, [sp, #0x10]          @ 0201F798 10009de5
    sub      r2, r1, #0x30            @ 0201F79C 302041e2
    mov      r1, #0xa                 @ 0201F7A0 0a10a0e3
    mla      r0, r1, r0, r2           @ 0201F7A4 912020e0
    str      r0, [sp, #0x10]          @ 0201F7A8 10008de5
    ldr      r1, [pc, #0x498]         @ 0201F7AC 98149fe5
    ldr      r0, [sp, #0x20]          @ 0201F7B0 20009de5
    cmp      r0, r1                   @ 0201F7B4 010050e1
loc_0201F7B8:
    ldrgt    r0, [sp, #0xd0]          @ 0201F7B8 d0009dc5
    movgt    r1, #1                   @ 0201F7BC 0110a0c3
    strgt    r1, [r0]                 @ 0201F7C0 001080c5
loc_0201F7C4:
    add      r5, r5, #1               @ 0201F7C4 015085e2
    mov      r0, r8                   @ 0201F7C8 0800a0e1
    mov      r1, #0                   @ 0201F7CC 0010a0e3
    mov      r2, r1                   @ 0201F7D0 0120a0e1
    blx      sb                       @ 0201F7D4 39ff2fe1
    mov      r1, r0                   @ 0201F7D8 0010a0e1
loc_0201F7DC:
    ldr      r0, [sp]                 @ 0201F7DC 00009de5
    cmp      r5, r0                   @ 0201F7E0 000055e1
    bgt      loc_0201F7F8             @ 0201F7E4 030000ca
    cmn      r1, #1                   @ 0201F7E8 010071e3
    beq      loc_0201F7F8             @ 0201F7EC 0100000a
    tst      r6, #0x1800              @ 0201F7F0 060b16e3
    beq      loc_0201EE4C             @ 0201F7F4 94fdff0a
loc_0201F7F8:
    cmp      r6, #0x8000              @ 0201F7F8 020956e3
    beq      loc_0201F814             @ 0201F7FC 0400000a
    ldr      r0, [pc, #0x448]         @ 0201F800 48049fe5
    tst      r6, r0                   @ 0201F804 000016e1
    moveq    r0, #1                   @ 0201F808 0100a003
    movne    r0, #0                   @ 0201F80C 0000a013
    b        loc_0201F838             @ 0201F810 080000ea
loc_0201F814:
    sub      r0, r5, #1               @ 0201F814 010045e2
    cmp      r0, #2                   @ 0201F818 020050e3
    ble      sub_0201F82C             @ 0201F81C 020000da
    ldr      r0, [pc, #0x42c]         @ 0201F820 2c049fe5
    tst      r4, r0                   @ 0201F824 000014e1
    bne      loc_0201F834             @ 0201F828 0100001a

@ ======================================================================
@ sub_0201F82C  [arm]  addr=0x0201F82C size=0xCC  category=unknown
@   - Contains a loop
@   - Calls: sub_0201F8F8, sub_0201F92C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201F82C:
    .arm
    mov      r0, #1                   @ 0201F82C 0100a0e3
    b        loc_0201F838             @ 0201F830 000000ea
loc_0201F834:
    mov      r0, #0                   @ 0201F834 0000a0e3
loc_0201F838:
    cmp      r0, #0                   @ 0201F838 000050e3
    ldrne    r0, [sp, #4]             @ 0201F83C 04009d15
    movne    r2, #0                   @ 0201F840 0020a013
    ldreq    r0, [sp, #0x2c]          @ 0201F844 2c009d05
    subeq    r2, r5, #1               @ 0201F848 01204502
    addeq    r2, r2, r0               @ 0201F84C 00208200
    ldreq    r0, [sp, #4]             @ 0201F850 04009d05
    str      r2, [r0]                 @ 0201F854 002080e5
    mov      r0, r8                   @ 0201F858 0800a0e1
    mov      r2, #1                   @ 0201F85C 0120a0e3
    blx      sb                       @ 0201F860 39ff2fe1
    cmp      r4, #0                   @ 0201F864 000054e3
    bne      loc_0201FA50             @ 0201F868 7800001a
    ldr      r0, [sp, #0x24]          @ 0201F86C 24009de5
    ldrb     r2, [sp, #0x84]          @ 0201F870 8420dde5
    cmp      r0, #0                   @ 0201F874 000050e3
    ldrne    r0, [sp, #0x20]          @ 0201F878 20009d15
    mov      r4, #0                   @ 0201F87C 0040a0e3
    rsbne    r0, r0, #0               @ 0201F880 00006012
    strne    r0, [sp, #0x20]          @ 0201F884 20008d15
    add      r0, sp, #0x85            @ 0201F888 85008de2
    add      r1, r0, r2               @ 0201F88C 021080e0
    b        loc_0201F8A0             @ 0201F890 020000ea
loc_0201F894:
    ldr      r0, [sp, #0x1c]          @ 0201F894 1c009de5
    add      r0, r0, #1               @ 0201F898 010080e2
    str      r0, [sp, #0x1c]          @ 0201F89C 1c008de5
loc_0201F8A0:
    cmp      r2, #0                   @ 0201F8A0 000052e3
    sub      r2, r2, #1               @ 0201F8A4 012042e2
    beq      loc_0201F8B8             @ 0201F8A8 0200000a
    ldrb     r0, [r1, #-1]!           @ 0201F8AC 010071e5
    cmp      r0, #0x30                @ 0201F8B0 300050e3
    beq      loc_0201F894             @ 0201F8B4 f6ffff0a
loc_0201F8B8:
    add      r0, r2, #1               @ 0201F8B8 010082e2
    ands     r3, r0, #0xff            @ 0201F8BC ff3010e2
    strb     r0, [sp, #0x84]          @ 0201F8C0 8400cde5
    addeq    r1, r3, #1               @ 0201F8C4 01108302
    strbeq   r1, [sp, #0x84]          @ 0201F8C8 8410cd05
    addeq    r0, sp, #0x85            @ 0201F8CC 85008d02
    moveq    r1, #0x30                @ 0201F8D0 3010a003
    strbeq   r1, [r0, r3]             @ 0201F8D4 0310c007
    mov      r1, #0x134               @ 0201F8D8 4d1fa0e3
    ldr      r0, [sp, #0x20]          @ 0201F8DC 20009de5
    rsb      r1, r1, #0               @ 0201F8E0 001061e2
    mov      r2, #1                   @ 0201F8E4 0120a0e3
    cmp      r0, r1                   @ 0201F8E8 010050e1
    blt      sub_0201F8F8             @ 0201F8EC 010000ba
    cmp      r0, #0x134               @ 0201F8F0 4d0f50e3
    ble      sub_0201F92C             @ 0201F8F4 0c0000da

@ ======================================================================
@ sub_0201F8F8  [arm]  addr=0x0201F8F8 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201F8F8:
    .arm
    ldr      r0, [sp, #0xd0]          @ 0201F8F8 d0009de5
    ldr      r0, [r0]                 @ 0201F8FC 000090e5
    cmp      r0, #0                   @ 0201F900 000050e3
    ldrbeq   r0, [sp, #0x85]          @ 0201F904 8500dd05
    cmpeq    r0, #0x30                @ 0201F908 30005003
    ldrbeq   r0, [sp, #0x86]          @ 0201F90C 8600dd05
    cmpeq    r0, #0                   @ 0201F910 00005003
    moveq    r0, #0                   @ 0201F914 0000a003
    addeq    sp, sp, #0xa8            @ 0201F918 a8d08d02
    moveq    r1, r0                   @ 0201F91C 0010a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201F920 f88fbd08
    ldr      r0, [sp, #0xd0]          @ 0201F924 d0009de5
    str      r2, [r0]                 @ 0201F928 002080e5

@ ======================================================================
@ sub_0201F92C  [arm]  addr=0x0201F92C size=0xE0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022EC0, sub_02020FF8, sub_020239BC, sub_02023894, sub_0201FA0C, sub_02023758
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201F92C:
    .arm
    ldr      r0, [sp, #0xd0]          @ 0201F92C d0009de5
    ldr      r1, [sp, #0x20]          @ 0201F930 20109de5
    ldr      r0, [r0]                 @ 0201F934 000090e5
    cmp      r0, #0                   @ 0201F938 000050e3
    ldr      r0, [sp, #0x1c]          @ 0201F93C 1c009de5
    add      r1, r1, r0               @ 0201F940 001081e0
    beq      loc_0201F994             @ 0201F944 1200000a
    ldr      r0, [sp, #0x24]          @ 0201F948 24009de5
    cmp      r0, #0                   @ 0201F94C 000050e3
    movne    r0, #0                   @ 0201F950 0000a013
    addne    sp, sp, #0xa8            @ 0201F954 a8d08d12
    movne    r1, r0                   @ 0201F958 0010a011
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201F95C f88fbd18
    ldr      r0, [sp, #0x28]          @ 0201F960 28009de5
    cmp      r0, #0                   @ 0201F964 000050e3
    ldreq    r1, [pc, #0x2e8]         @ 0201F968 e8129f05 | ptr 0x0214BDA4
    addeq    sp, sp, #0xa8            @ 0201F96C a8d08d02
    ldmeq    r1, {r0, r1}             @ 0201F970 03009108
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201F974 f88fbd08
    ldr      r1, [pc, #0x2d8]         @ 0201F978 d8129fe5 | ptr 0x0214BDA4
    mov      r0, #0                   @ 0201F97C 0000a0e3
    ldm      r1, {r2, r3}             @ 0201F980 0c0091e8
    mov      r1, r0                   @ 0201F984 0010a0e1
    bl       sub_02022EC0             @ 0201F988 4c0d00eb
    add      sp, sp, #0xa8            @ 0201F98C a8d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201F990 f88fbde8
loc_0201F994:
    add      r0, sp, #0x80            @ 0201F994 80008de2
    strh     r1, [sp, #0x82]          @ 0201F998 b218cde1
    bl       sub_02020FF8             @ 0201F99C 950500eb
    mov      r8, r0                   @ 0201F9A0 0080a0e1
    mov      sb, r1                   @ 0201F9A4 0190a0e1
    mov      r0, r4                   @ 0201F9A8 0400a0e1
    mov      r1, r4                   @ 0201F9AC 0410a0e1
    mov      r2, r8                   @ 0201F9B0 0820a0e1
    mov      r3, sb                   @ 0201F9B4 0930a0e1
    bl       sub_020239BC             @ 0201F9B8 ff0f00eb
    beq      loc_0201F9E4             @ 0201F9BC 0800000a
    mov      r2, r4                   @ 0201F9C0 0420a0e1
    mov      r0, r8                   @ 0201F9C4 0800a0e1
    mov      r1, sb                   @ 0201F9C8 0910a0e1
    mov      r3, #0x100000            @ 0201F9CC 0136a0e3
    mov      r4, #1                   @ 0201F9D0 0140a0e3
    bl       sub_02023894             @ 0201F9D4 ae0f00eb
    ldrlo    r0, [sp, #0xd0]          @ 0201F9D8 d0009d35
    strlo    r4, [r0]                 @ 0201F9DC 00408035
    blo      sub_0201FA0C             @ 0201F9E0 0900003a
loc_0201F9E4:
    ldr      r3, [pc, #0x270]         @ 0201F9E4 70329fe5
    mov      r0, r8                   @ 0201F9E8 0800a0e1
    mov      r1, sb                   @ 0201F9EC 0910a0e1
    mvn      r2, #0                   @ 0201F9F0 0020e0e3
    mov      r4, #1                   @ 0201F9F4 0140a0e3
    bl       sub_02023758             @ 0201F9F8 560f00eb
    ldrhi    r0, [sp, #0xd0]          @ 0201F9FC d0009d85
    ldrhi    r1, [pc, #0x250]         @ 0201FA00 50129f85 | ptr 0x0214BDA4
    strhi    r4, [r0]                 @ 0201FA04 00408085
    ldmhi    r1, {r8, sb}             @ 0201FA08 00039188

@ ======================================================================
@ sub_0201FA0C  [arm]  addr=0x0201FA0C size=0xF4  category=unknown
@   - Contains a loop
@   - Calls: sub_02022EC0, sub_0201FB00
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201FA0C:
    .arm
    ldr      r0, [sp, #0x28]          @ 0201FA0C 28009de5
    cmp      r0, #0                   @ 0201FA10 000050e3
    beq      loc_0201FA40             @ 0201FA14 0900000a
    ldr      r0, [pc, #0x230]         @ 0201FA18 30029fe5
    tst      r6, r0                   @ 0201FA1C 000016e1
    beq      loc_0201FA40             @ 0201FA20 0600000a
    mov      r0, #0                   @ 0201FA24 0000a0e3
    mov      r1, r0                   @ 0201FA28 0010a0e1
    mov      r2, r8                   @ 0201FA2C 0820a0e1
    mov      r3, sb                   @ 0201FA30 0930a0e1
    bl       sub_02022EC0             @ 0201FA34 210d00eb
    mov      r8, r0                   @ 0201FA38 0080a0e1
    mov      sb, r1                   @ 0201FA3C 0190a0e1
loc_0201FA40:
    add      sp, sp, #0xa8            @ 0201FA40 a8d08de2
    mov      r0, r8                   @ 0201FA44 0800a0e1
    mov      r1, sb                   @ 0201FA48 0910a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201FA4C f88fbde8
loc_0201FA50:
    ldr      r0, [sp, #0xc]           @ 0201FA50 0c009de5
    add      r4, sp, #0x38            @ 0201FA54 38408de2
    cmp      r0, #0                   @ 0201FA58 000050e3
    ldrne    r0, [sp, #0x10]          @ 0201FA5C 10009d15
    ldrb     r3, [sp, #0x45]          @ 0201FA60 4530dde5
    rsbne    r0, r0, #0               @ 0201FA64 00006012
    strne    r0, [sp, #0x10]          @ 0201FA68 10008d15
    ldr      r1, [sp, #0x10]          @ 0201FA6C 10109de5
    ldr      r0, [sp, #8]             @ 0201FA70 08009de5
    mov      r2, #0                   @ 0201FA74 0020a0e3
    add      r0, r1, r0, lsl #2       @ 0201FA78 000181e0
    str      r0, [sp, #0x10]          @ 0201FA7C 10008de5
    mov      r1, #0x80                @ 0201FA80 8010a0e3
    b        loc_0201FA98             @ 0201FA84 030000ea
loc_0201FA88:
    ldr      r0, [sp, #0x10]          @ 0201FA88 10009de5
    add      r2, r2, #1               @ 0201FA8C 012082e2
    sub      r0, r0, #1               @ 0201FA90 010040e2
    str      r0, [sp, #0x10]          @ 0201FA94 10008de5
loc_0201FA98:
    cmp      r2, #4                   @ 0201FA98 040052e3
    bhs      loc_0201FAA8             @ 0201FA9C 0100002a
    tst      r3, r1, asr r2           @ 0201FAA0 510213e1
    beq      loc_0201FA88             @ 0201FAA4 f7ffff0a
loc_0201FAA8:
    ldr      r0, [sp, #0x10]          @ 0201FAA8 10009de5
    adds     r5, r2, #1               @ 0201FAAC 015092e2
    sub      r0, r0, #1               @ 0201FAB0 010040e2
    str      r0, [sp, #0x10]          @ 0201FAB4 10008de5
    beq      sub_0201FB00             @ 0201FAB8 1000000a
    add      r0, sp, #0x4c            @ 0201FABC 4c008de2
    add      r3, sp, #0x45            @ 0201FAC0 45308de2
    str      r0, [sp, #0x14]          @ 0201FAC4 14008de5
    mov      r1, #0                   @ 0201FAC8 0010a0e3
    cmp      r0, r3                   @ 0201FACC 030050e1
    blo      sub_0201FB00             @ 0201FAD0 0a00003a
    rsb      r6, r5, #8               @ 0201FAD4 086065e2
loc_0201FAD8:
    ldr      r0, [sp, #0x14]          @ 0201FAD8 14009de5
    ldrb     r0, [r0]                 @ 0201FADC 0000d0e5
    orr      r2, r1, r0, lsl r5       @ 0201FAE0 102581e1
    asr      r1, r0, r6               @ 0201FAE4 5016a0e1
    ldr      r0, [sp, #0x14]          @ 0201FAE8 14009de5
    and      r1, r1, #0xff            @ 0201FAEC ff1001e2
    strb     r2, [r0], #-1            @ 0201FAF0 012040e4
    str      r0, [sp, #0x14]          @ 0201FAF4 14008de5
    cmp      r0, r3                   @ 0201FAF8 030050e1
    bhs      loc_0201FAD8             @ 0201FAFC f5ffff2a

@ ======================================================================
@ sub_0201FB00  [arm]  addr=0x0201FB00 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201FB00:
    .arm
    mov      r2, #0                   @ 0201FB00 0020a0e3
    strb     r2, [r4]                 @ 0201FB04 0020c4e5
    strb     r2, [r4, #1]             @ 0201FB08 0120c4e5
    strb     r2, [r4, #2]             @ 0201FB0C 0220c4e5
    strb     r2, [r4, #3]             @ 0201FB10 0320c4e5
    strb     r2, [r4, #4]             @ 0201FB14 0420c4e5
    strb     r2, [r4, #5]             @ 0201FB18 0520c4e5
    strb     r2, [r4, #6]             @ 0201FB1C 0620c4e5
    strb     r2, [r4, #7]             @ 0201FB20 0720c4e5
    mov      r3, #0xc                 @ 0201FB24 0c30a0e3
    mov      r0, #0xff                @ 0201FB28 ff00a0e3
    add      r1, sp, #0x45            @ 0201FB2C 45108de2

@ ======================================================================
@ sub_0201FB30  [arm]  addr=0x0201FB30 size=0xDC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201FB30
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201FB30:
    .arm
    add      r5, r2, #8               @ 0201FB30 085082e2
    cmp      r5, #0x34                @ 0201FB34 340055e3
    rsbhi    r6, r2, #0x34            @ 0201FB38 34606282
    ldrb     r5, [r1, r2, lsr #3]     @ 0201FB3C a251d1e7
    lslhi    r6, r0, r6               @ 0201FB40 1066a081
    andhi    r6, r6, #0xff            @ 0201FB44 ff600682
    andhi    r5, r5, r6               @ 0201FB48 06500580
    and      sb, r3, #7               @ 0201FB4C 079003e2
    asr      r6, r5, sb               @ 0201FB50 5569a0e1
    and      r7, r6, #0xff            @ 0201FB54 ff7006e2
    ldrb     r8, [r4, r3, lsr #3]     @ 0201FB58 a381d4e7
    rsb      r6, sb, #8               @ 0201FB5C 086069e2
    lsl      r5, r5, r6               @ 0201FB60 1556a0e1
    orr      r7, r8, r7               @ 0201FB64 077088e1
    strb     r7, [r4, r3, lsr #3]     @ 0201FB68 a371c4e7
    add      r3, r3, #8               @ 0201FB6C 083083e2
    add      r2, r2, #8               @ 0201FB70 082082e2
    ldrb     r6, [r4, r3, lsr #3]     @ 0201FB74 a361d4e7
    and      r5, r5, #0xff            @ 0201FB78 ff5005e2
    cmp      r2, #0x34                @ 0201FB7C 340052e3
    orr      r5, r6, r5               @ 0201FB80 055086e1
    strb     r5, [r4, r3, lsr #3]     @ 0201FB84 a351c4e7
    blo      sub_0201FB30             @ 0201FB88 e8ffff3a
    ldr      r0, [sp, #0x20]          @ 0201FB8C 20009de5
    mov      r1, #0x800               @ 0201FB90 021ba0e3
    add      r0, r0, #0xff            @ 0201FB94 ff0080e2
    add      r2, r0, #0x300           @ 0201FB98 032c80e2
    ldr      r0, [sp, #0x10]          @ 0201FB9C 10009de5
    rsb      r1, r1, #0               @ 0201FBA0 001061e2
    add      r0, r0, r2               @ 0201FBA4 020080e0
    tst      r0, r1                   @ 0201FBA8 010010e1
    ldrne    r2, [sp, #0xd0]          @ 0201FBAC d0209d15
    mov      r3, #1                   @ 0201FBB0 0130a0e3
    movne    r0, #0                   @ 0201FBB4 0000a013
    addne    sp, sp, #0xa8            @ 0201FBB8 a8d08d12
    movne    r1, r0                   @ 0201FBBC 0010a011
    strne    r3, [r2]                 @ 0201FBC0 00308215
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201FBC4 f88fbd18
    lsl      r0, r0, #0x15            @ 0201FBC8 800aa0e1
    lsr      r1, r0, #0x19            @ 0201FBCC a01ca0e1
    and      r2, r1, #0xff            @ 0201FBD0 ff2001e2
    lsr      r0, r0, #0x11            @ 0201FBD4 a008a0e1
    ldrb     r3, [r4]                 @ 0201FBD8 0030d4e5
    ldrb     r1, [r4, #1]             @ 0201FBDC 0110d4e5
    and      r0, r0, #0xff            @ 0201FBE0 ff0000e2
    orr      r2, r3, r2               @ 0201FBE4 022083e1
    orr      r0, r1, r0               @ 0201FBE8 000081e1
    strb     r0, [r4, #1]             @ 0201FBEC 0100c4e5
    ldr      r0, [sp, #0x28]          @ 0201FBF0 28009de5
    strb     r2, [r4]                 @ 0201FBF4 0020c4e5
    cmp      r0, #0                   @ 0201FBF8 000050e3
    andne    r0, r2, #0xff            @ 0201FBFC ff000212
    orrne    r0, r0, #0x80            @ 0201FC00 80008013
    strbne   r0, [r4]                 @ 0201FC04 0000c415
    mov      r3, #0                   @ 0201FC08 0030a0e3

@ ======================================================================
@ sub_0201FC0C  [arm]  addr=0x0201FC0C size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201FC0C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201FC0C:
    .arm
    rsb      r1, r3, #7               @ 0201FC0C 071063e2
    ldrb     r2, [r4, r3]             @ 0201FC10 0320d4e7
    ldrb     r0, [r4, r1]             @ 0201FC14 0100d4e7
    strb     r0, [r4, r3]             @ 0201FC18 0300c4e7
    add      r3, r3, #1               @ 0201FC1C 013083e2
    strb     r2, [r4, r1]             @ 0201FC20 0120c4e7
    cmp      r3, #4                   @ 0201FC24 040053e3
    blt      sub_0201FC0C             @ 0201FC28 f7ffffba
    ldm      r4, {r0, r1}             @ 0201FC2C 030094e8
    add      sp, sp, #0xa8            @ 0201FC30 a8d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201FC34 f88fbde8
    .word    0x0211BF10          @ 0201FC38 | ptr to string "INFINITY"
    .word    0x0211BF08          @ 0201FC3C | ptr to string "NAN("
    .word    0x0211BE08          @ 0201FC40
    .word    0x0211BD88          @ 0201FC44
    .word    0x0214BD9C          @ 0201FC48
    .word    0x00007FFF          @ 0201FC4C
    .word    0x00000E2C          @ 0201FC50
    .word    0x0000018E          @ 0201FC54
    .word    0x0214BDA4          @ 0201FC58
    .word    0x7FEFFFFF          @ 0201FC5C

@ ======================================================================
@ sub_0201FC60  [arm]  addr=0x0201FC60 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201ED48, sub_020227CC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201FC60:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0201FC60 f0402de9
    sub      sp, sp, #0x14            @ 0201FC64 14d04de2
    mov      r7, r0                   @ 0201FC68 0070a0e1
    mov      r0, #0                   @ 0201FC6C 0000a0e3
    mov      r6, r1                   @ 0201FC70 0160a0e1
    str      r0, [sp, #8]             @ 0201FC74 08008de5
    add      ip, sp, #0xc             @ 0201FC78 0cc08de2
    str      r7, [sp, #4]             @ 0201FC7C 04708de5
    ldr      r1, [pc, #0x58]          @ 0201FC80 58109fe5 | ptr 0x0201E954
    add      r2, sp, #4               @ 0201FC84 04208de2
    add      r3, sp, #0x10            @ 0201FC88 10308de2
    sub      r0, r0, #0x80000001      @ 0201FC8C 060140e2
    str      ip, [sp]                 @ 0201FC90 00c08de5
    bl       sub_0201ED48             @ 0201FC94 2bfcffeb
    mov      r5, r1                   @ 0201FC98 0150a0e1
    mov      r4, r0                   @ 0201FC9C 0040a0e1
    cmp      r6, #0                   @ 0201FCA0 000056e3
    ldrne    r0, [sp, #0x10]          @ 0201FCA4 10009d15
    mov      r1, r5                   @ 0201FCA8 0510a0e1
    addne    r0, r7, r0               @ 0201FCAC 00008710
    strne    r0, [r6]                 @ 0201FCB0 00008615
    mov      r0, r4                   @ 0201FCB4 0400a0e1
    bl       sub_020227CC             @ 0201FCB8 c30a00eb
    ldr      r0, [sp, #0xc]           @ 0201FCBC 0c009de5
    cmp      r0, #0                   @ 0201FCC0 000050e3
    ldrne    r0, [pc, #0x18]          @ 0201FCC4 18009f15
    movne    r1, #0x22                @ 0201FCC8 2210a013
    strne    r1, [r0]                 @ 0201FCCC 00108015
    mov      r0, r4                   @ 0201FCD0 0400a0e1
    mov      r1, r5                   @ 0201FCD4 0510a0e1
    add      sp, sp, #0x14            @ 0201FCD8 14d08de2
    pop      {r4, r5, r6, r7, pc}     @ 0201FCDC f080bde8
    .word    0x0201E954          @ 0201FCE0
    .word    0x02160034          @ 0201FCE4

@ ======================================================================
@ thunk_0201FCE8  [arm]  addr=0x0201FCE8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0201FCE8:
    .arm
    ldr      ip, [pc, #4]             @ 0201FCE8 04c09fe5 | func pointer
    mov      r1, #0                   @ 0201FCEC 0010a0e3
    bx       ip                       @ 0201FCF0 1cff2fe1
    .word    0x0201FC60          @ 0201FCF4 | func pointer -> sub_0201FC60

@ ======================================================================
@ sub_0201FCF8  [arm]  addr=0x0201FCF8 size=0x2A4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02024174, sub_0201FFB4, sub_0201FF9C
@   - Called from 2 known site(s)
@ ======================================================================
sub_0201FCF8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0201FCF8 f04f2de9
    sub      sp, sp, #0xc             @ 0201FCFC 0cd04de2
    ldr      r4, [sp, #0x38]          @ 0201FD00 38409de5
    movs     sb, r0                   @ 0201FD04 0090b0e1
    ldr      r0, [sp, #0x34]          @ 0201FD08 34009de5
    str      r4, [sp, #0x38]          @ 0201FD0C 38408de5
    mov      r4, #0                   @ 0201FD10 0040a0e3
    str      r0, [sp, #0x34]          @ 0201FD14 34008de5
    ldr      r0, [sp, #0x38]          @ 0201FD18 38009de5
    str      r1, [sp]                 @ 0201FD1C 00108de5
    str      r4, [r0]                 @ 0201FD20 004080e5
    mov      r0, r4                   @ 0201FD24 0400a0e1
    str      r0, [sp, #4]             @ 0201FD28 04008de5
    ldr      r0, [sp, #0x34]          @ 0201FD2C 34009de5
    mov      r1, r4                   @ 0201FD30 0410a0e1
    str      r1, [r0]                 @ 0201FD34 001080e5
    ldr      r0, [sp, #0x30]          @ 0201FD38 30009de5
    str      r4, [sp, #8]             @ 0201FD3C 08408de5
    mov      r8, r2                   @ 0201FD40 0280a0e1
    mov      r7, r3                   @ 0201FD44 0370a0e1
    mov      r5, r4                   @ 0201FD48 0450a0e1
    mov      sl, r4                   @ 0201FD4C 04a0a0e1
    str      r0, [sp, #0x30]          @ 0201FD50 30008de5
    mov      r4, #1                   @ 0201FD54 0140a0e3
    bmi      loc_0201FD78             @ 0201FD58 0600004a
    cmp      sb, #1                   @ 0201FD5C 010059e3
    beq      loc_0201FD78             @ 0201FD60 0400000a
    cmp      sb, #0x24                @ 0201FD64 240059e3
    bgt      loc_0201FD78             @ 0201FD68 020000ca
    ldr      r0, [sp]                 @ 0201FD6C 00009de5
    cmp      r0, #1                   @ 0201FD70 010050e3
    bge      loc_0201FD80             @ 0201FD74 010000aa
loc_0201FD78:
    mov      r4, #0x40                @ 0201FD78 4040a0e3
    b        loc_0201FD9C             @ 0201FD7C 060000ea
loc_0201FD80:
    ldr      r1, [sp, #8]             @ 0201FD80 08109de5
    mov      r0, r7                   @ 0201FD84 0700a0e1
    mov      r3, r1                   @ 0201FD88 0130a0e1
    mov      r2, r1                   @ 0201FD8C 0120a0e1
    add      r5, r3, #1               @ 0201FD90 015083e2
    blx      r8                       @ 0201FD94 38ff2fe1
    mov      r6, r0                   @ 0201FD98 0060a0e1
loc_0201FD9C:
    cmp      sb, #0                   @ 0201FD9C 000059e3
    beq      loc_0201FDB4             @ 0201FDA0 0300000a
    mov      r1, sb                   @ 0201FDA4 0910a0e1
    mvn      r0, #0                   @ 0201FDA8 0000e0e3
    bl       sub_02024174             @ 0201FDAC f01000eb
    str      r0, [sp, #4]             @ 0201FDB0 04008de5
loc_0201FDB4:
    mvn      fp, #0                   @ 0201FDB4 00b0e0e3
    b        loc_02020004             @ 0201FDB8 910000ea
loc_0201FDBC:
    cmp      r4, #8                   @ 0201FDBC 080054e3
    bgt      loc_0201FDF4             @ 0201FDC0 0b0000ca
    cmp      r4, #0                   @ 0201FDC4 000054e3
    addge    pc, pc, r4, lsl #2       @ 0201FDC8 04f18fa0
    b        loc_02020004             @ 0201FDCC 8c0000ea
    .word    0xEA00008B          @ 0201FDD0
    .word    0xEA000009          @ 0201FDD4
    .word    0xEA00002F          @ 0201FDD8
    .word    0xEA000088          @ 0201FDDC
    .word    0xEA000037          @ 0201FDE0
    .word    0xEA000086          @ 0201FDE4
    .word    0xEA000085          @ 0201FDE8
    .word    0xEA000084          @ 0201FDEC
    .word    0xEA00003D          @ 0201FDF0
loc_0201FDF4:
    cmp      r4, #0x10                @ 0201FDF4 100054e3
    beq      loc_0201FEEC             @ 0201FDF8 3b00000a
    b        loc_02020004             @ 0201FDFC 800000ea
    .word    0xE3560080          @ 0201FE00
    .word    0x23A00000          @ 0201FE04
    .word    0x359F0250          @ 0201FE08
    .word    0x31A01086          @ 0201FE0C
    .word    0x319000B1          @ 0201FE10
    .word    0x32000C01          @ 0201FE14
    .word    0xE3500000          @ 0201FE18
    .word    0x0A000008          @ 0201FE1C
    .word    0xE3A01000          @ 0201FE20
    .word    0xE1A00007          @ 0201FE24
    .word    0xE1A02001          @ 0201FE28
    .word    0xE12FFF38          @ 0201FE2C
    .word    0xE1A06000          @ 0201FE30
    .word    0xE59D0008          @ 0201FE34
    .word    0xE2800001          @ 0201FE38
    .word    0xE58D0008          @ 0201FE3C
    .word    0xEA00006F          @ 0201FE40
    .word    0xE356002B          @ 0201FE44
    .word    0x1A000006          @ 0201FE48
    .word    0xE3A01000          @ 0201FE4C
    .word    0xE1A00007          @ 0201FE50
    .word    0xE1A02001          @ 0201FE54
    .word    0xE2855001          @ 0201FE58
    .word    0xE12FFF38          @ 0201FE5C
    .word    0xE1A06000          @ 0201FE60
    .word    0xEA00000A          @ 0201FE64
    .word    0xE356002D          @ 0201FE68
    .word    0x1A000008          @ 0201FE6C
    .word    0xE3A01000          @ 0201FE70
    .word    0xE1A00007          @ 0201FE74
    .word    0xE1A02001          @ 0201FE78
    .word    0xE2855001          @ 0201FE7C
    .word    0xE12FFF38          @ 0201FE80
    .word    0xE1A06000          @ 0201FE84
    .word    0xE59D0034          @ 0201FE88
    .word    0xE3A01001          @ 0201FE8C
    .word    0xE5801000          @ 0201FE90
    .word    0xE3A04002          @ 0201FE94
    .word    0xEA000059          @ 0201FE98
    .word    0xE3590000          @ 0201FE9C
    .word    0x0A000001          @ 0201FEA0
    .word    0xE3590010          @ 0201FEA4
    .word    0x1A000003          @ 0201FEA8
    .word    0xE3560030          @ 0201FEAC
    .word    0x1A000001          @ 0201FEB0
    .word    0xE3A04004          @ 0201FEB4
    .word    0xEA00004B          @ 0201FEB8
    .word    0xE3A04008          @ 0201FEBC
    .word    0xEA00004F          @ 0201FEC0
    .word    0xE3560058          @ 0201FEC4
    .word    0x13560078          @ 0201FEC8
    .word    0x1A000002          @ 0201FECC
    .word    0xE3A09010          @ 0201FED0
    .word    0xE3A04008          @ 0201FED4
    .word    0xEA000043          @ 0201FED8
    .word    0xE3590000          @ 0201FEDC
    .word    0x03A09008          @ 0201FEE0
    .word    0xE3A04010          @ 0201FEE4
    .word    0xEA000045          @ 0201FEE8
loc_0201FEEC:
    ldr      r0, [sp, #4]             @ 0201FEEC 04009de5
    cmp      sb, #0                   @ 0201FEF0 000059e3
    moveq    sb, #0xa                 @ 0201FEF4 0a90a003
    cmp      r0, #0                   @ 0201FEF8 000050e3
    bne      loc_0201FF10             @ 0201FEFC 0300001a
    mov      r0, fp                   @ 0201FF00 0b00a0e1
    mov      r1, sb                   @ 0201FF04 0910a0e1
    bl       sub_02024174             @ 0201FF08 991000eb
    str      r0, [sp, #4]             @ 0201FF0C 04008de5
loc_0201FF10:
    cmp      r6, #0x80                @ 0201FF10 800056e3
    movhs    r0, #0                   @ 0201FF14 0000a023
    ldrlo    r0, [pc, #0x140]         @ 0201FF18 40019f35 | ptr 0x0211BE08
    lsllo    r1, r6, #1               @ 0201FF1C 8610a031
    ldrhlo   r0, [r0, r1]             @ 0201FF20 b1009031
    andlo    r0, r0, #8               @ 0201FF24 08000032
    cmp      r0, #0                   @ 0201FF28 000050e3
    beq      loc_0201FF50             @ 0201FF2C 0700000a
    sub      r6, r6, #0x30            @ 0201FF30 306046e2
    cmp      r6, sb                   @ 0201FF34 090056e1
    blt      sub_0201FFB4             @ 0201FF38 1d0000ba
    cmp      r4, #0x10                @ 0201FF3C 100054e3
    moveq    r4, #0x20                @ 0201FF40 2040a003
    movne    r4, #0x40                @ 0201FF44 4040a013
    add      r6, r6, #0x30            @ 0201FF48 306086e2
    b        loc_02020004             @ 0201FF4C 2c0000ea
loc_0201FF50:
    cmp      r6, #0x80                @ 0201FF50 800056e3
    movhs    r0, #0                   @ 0201FF54 0000a023
    ldrlo    r0, [pc, #0x100]         @ 0201FF58 00019f35 | ptr 0x0211BE08
    lsllo    r1, r6, #1               @ 0201FF5C 8610a031
    ldrhlo   r0, [r0, r1]             @ 0201FF60 b1009031
    andlo    r0, r0, #1               @ 0201FF64 01000032
    cmp      r0, #0                   @ 0201FF68 000050e3
    beq      loc_0201FF8C             @ 0201FF6C 0600000a
    cmp      r6, #0x80                @ 0201FF70 800056e3
    movhs    r0, r6                   @ 0201FF74 0600a021
    ldrlo    r0, [pc, #0xe4]          @ 0201FF78 e4009f35 | ptr 0x0211BD88
    ldrblo   r0, [r0, r6]             @ 0201FF7C 0600d037
    sub      r0, r0, #0x37            @ 0201FF80 370040e2
    cmp      r0, sb                   @ 0201FF84 090050e1
    blt      sub_0201FF9C             @ 0201FF88 030000ba
loc_0201FF8C:
    cmp      r4, #0x10                @ 0201FF8C 100054e3
    moveq    r4, #0x20                @ 0201FF90 2040a003
    movne    r4, #0x40                @ 0201FF94 4040a013
    b        loc_02020004             @ 0201FF98 190000ea

@ ======================================================================
@ sub_0201FF9C  [arm]  addr=0x0201FF9C size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201FFB0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201FF9C:
    .arm
    cmp      r6, #0                   @ 0201FF9C 000056e3
    blt      sub_0201FFB0             @ 0201FFA0 020000ba
    cmp      r6, #0x80                @ 0201FFA4 800056e3
    ldrlt    r0, [pc, #0xb4]          @ 0201FFA8 b4009fb5 | ptr 0x0211BD88
    .thumb
    str      r6, [r0]                 @ 0201FFAC 0660
    .hword   0xB7D0              @ 0201FFAE

@ ======================================================================
@ sub_0201FFB0  [arm]  addr=0x0201FFB0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201FFB0:
    .arm
    sub      r6, r6, #0x37            @ 0201FFB0 376046e2

@ ======================================================================
@ sub_0201FFB4  [arm]  addr=0x0201FFB4 size=0xB4  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201FFB4:
    .arm
    ldr      r0, [sp, #4]             @ 0201FFB4 04009de5
    mov      r4, #0x10                @ 0201FFB8 1040a0e3
    cmp      sl, r0                   @ 0201FFBC 00005ae1
    ldrhi    r0, [sp, #0x38]          @ 0201FFC0 38009d85
    movhi    r1, #1                   @ 0201FFC4 0110a083
    strhi    r1, [r0]                 @ 0201FFC8 00108085
    mul      r0, sl, sb               @ 0201FFCC 9a0900e0
    mov      sl, r0                   @ 0201FFD0 00a0a0e1
    sub      r0, fp, r0               @ 0201FFD4 00004be0
    cmp      r6, r0                   @ 0201FFD8 000056e1
    ldrhi    r0, [sp, #0x38]          @ 0201FFDC 38009d85
    movhi    r1, #1                   @ 0201FFE0 0110a083
    strhi    r1, [r0]                 @ 0201FFE4 00108085
    add      sl, sl, r6               @ 0201FFE8 06a08ae0
    mov      r1, #0                   @ 0201FFEC 0010a0e3
    mov      r0, r7                   @ 0201FFF0 0700a0e1
    mov      r2, r1                   @ 0201FFF4 0120a0e1
    add      r5, r5, #1               @ 0201FFF8 015085e2
    blx      r8                       @ 0201FFFC 38ff2fe1
    mov      r6, r0                   @ 02020000 0060a0e1
loc_02020004:
    ldr      r0, [sp]                 @ 02020004 00009de5
    cmp      r5, r0                   @ 02020008 000055e1
    bgt      loc_02020020             @ 0202000C 030000ca
    cmp      r6, fp                   @ 02020010 0b0056e1
    beq      loc_02020020             @ 02020014 0100000a
    tst      r4, #0x60                @ 02020018 600014e3
    beq      loc_0201FDBC             @ 0202001C 66ffff0a
loc_02020020:
    tst      r4, #0x34                @ 02020020 340014e3
    ldreq    r0, [sp, #0x30]          @ 02020024 30009d05
    moveq    sl, #0                   @ 02020028 00a0a003
    streq    sl, [r0]                 @ 0202002C 00a08005
    ldrne    r0, [sp, #8]             @ 02020030 08009d15
    subne    r1, r5, #1               @ 02020034 01104512
    addne    r1, r1, r0               @ 02020038 00108110
    ldrne    r0, [sp, #0x30]          @ 0202003C 30009d15
    mov      r2, #1                   @ 02020040 0120a0e3
    strne    r1, [r0]                 @ 02020044 00108015
    mov      r0, r7                   @ 02020048 0700a0e1
    mov      r1, r6                   @ 0202004C 0610a0e1
    blx      r8                       @ 02020050 38ff2fe1
    mov      r0, sl                   @ 02020054 0a00a0e1
    add      sp, sp, #0xc             @ 02020058 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202005C f08fbde8
    .word    0x0211BE08          @ 02020060
    .word    0x0211BD88          @ 02020064

@ ======================================================================
@ sub_02020068  [arm]  addr=0x02020068 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201FCF8
@   - Called from 5 known site(s)
@ ======================================================================
sub_02020068:
    .arm
    push     {r3, r4, r5, lr}         @ 02020068 38402de9
    sub      sp, sp, #0x20            @ 0202006C 20d04de2
    mov      r5, r0                   @ 02020070 0050a0e1
    mov      lr, #0                   @ 02020074 00e0a0e3
    mov      r0, r2                   @ 02020078 0200a0e1
    mov      r4, r1                   @ 0202007C 0140a0e1
    add      r2, sp, #0x1c            @ 02020080 1c208de2
    str      r5, [sp, #0xc]           @ 02020084 0c508de5
    str      lr, [sp, #0x10]          @ 02020088 10e08de5
    str      r2, [sp]                 @ 0202008C 00208de5
    add      r1, sp, #0x18            @ 02020090 18108de2
    str      r1, [sp, #4]             @ 02020094 04108de5
    add      ip, sp, #0x14            @ 02020098 14c08de2
    ldr      r2, [pc, #0x50]          @ 0202009C 50209fe5 | ptr 0x0201E954
    add      r3, sp, #0xc             @ 020200A0 0c308de2
    sub      r1, lr, #0x80000001      @ 020200A4 06114ee2
    str      ip, [sp, #8]             @ 020200A8 08c08de5
    bl       sub_0201FCF8             @ 020200AC 11ffffeb
    cmp      r4, #0                   @ 020200B0 000054e3
    ldrne    r1, [sp, #0x1c]          @ 020200B4 1c109d15
    addne    r1, r5, r1               @ 020200B8 01108510
    strne    r1, [r4]                 @ 020200BC 00108415
    ldr      r1, [sp, #0x14]          @ 020200C0 14109de5
    cmp      r1, #0                   @ 020200C4 000051e3
    ldrne    r0, [pc, #0x28]          @ 020200C8 28009f15
    movne    r1, #0x22                @ 020200CC 2210a013
    strne    r1, [r0]                 @ 020200D0 00108015
    addne    sp, sp, #0x20            @ 020200D4 20d08d12
    mvnne    r0, #0                   @ 020200D8 0000e013
    popne    {r3, r4, r5, pc}         @ 020200DC 3880bd18
    ldr      r1, [sp, #0x18]          @ 020200E0 18109de5
    cmp      r1, #0                   @ 020200E4 000051e3
    rsbne    r0, r0, #0               @ 020200E8 00006012
    add      sp, sp, #0x20            @ 020200EC 20d08de2
    pop      {r3, r4, r5, pc}         @ 020200F0 3880bde8
    .word    0x0201E954          @ 020200F4
    .word    0x02160034          @ 020200F8

@ ======================================================================
@ sub_020200FC  [arm]  addr=0x020200FC size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201FCF8, sub_020201A8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020200FC:
    .arm
    push     {r3, r4, r5, lr}         @ 020200FC 38402de9
    sub      sp, sp, #0x20            @ 02020100 20d04de2
    mov      r5, r0                   @ 02020104 0050a0e1
    mov      lr, #0                   @ 02020108 00e0a0e3
    mov      r0, r2                   @ 0202010C 0200a0e1
    mov      r4, r1                   @ 02020110 0140a0e1
    add      r2, sp, #0x1c            @ 02020114 1c208de2
    str      r5, [sp, #0xc]           @ 02020118 0c508de5
    str      lr, [sp, #0x10]          @ 0202011C 10e08de5
    str      r2, [sp]                 @ 02020120 00208de5
    add      r1, sp, #0x18            @ 02020124 18108de2
    str      r1, [sp, #4]             @ 02020128 04108de5
    add      ip, sp, #0x14            @ 0202012C 14c08de2
    ldr      r2, [pc, #0x80]          @ 02020130 80209fe5 | ptr 0x0201E954
    add      r3, sp, #0xc             @ 02020134 0c308de2
    sub      r1, lr, #0x80000001      @ 02020138 06114ee2
    str      ip, [sp, #8]             @ 0202013C 08c08de5
    bl       sub_0201FCF8             @ 02020140 ecfeffeb
    cmp      r4, #0                   @ 02020144 000054e3
    ldrne    r1, [sp, #0x1c]          @ 02020148 1c109d15
    addne    r1, r5, r1               @ 0202014C 01108510
    strne    r1, [r4]                 @ 02020150 00108415
    ldr      r1, [sp, #0x14]          @ 02020154 14109de5
    cmp      r1, #0                   @ 02020158 000051e3
    bne      loc_02020184             @ 0202015C 0800001a
    ldr      r1, [sp, #0x18]          @ 02020160 18109de5
    cmp      r1, #0                   @ 02020164 000051e3
    bne      loc_02020174             @ 02020168 0100001a
    cmn      r0, #0x80000001          @ 0202016C 060170e3
    bhi      loc_02020184             @ 02020170 0300008a
loc_02020174:
    cmp      r1, #0                   @ 02020174 000051e3
    beq      sub_020201A8             @ 02020178 0a00000a
    cmp      r0, #0x80000000          @ 0202017C 020150e3
    bls      sub_020201A8             @ 02020180 0800009a
loc_02020184:
    ldr      r0, [sp, #0x18]          @ 02020184 18009de5
    ldr      r1, [pc, #0x2c]          @ 02020188 2c109fe5
    mov      r2, #0x22                @ 0202018C 2220a0e3
    cmp      r0, #0                   @ 02020190 000050e3
    movne    r0, #0x80000000          @ 02020194 0201a013
    str      r2, [r1]                 @ 02020198 002081e5
    add      sp, sp, #0x20            @ 0202019C 20d08de2
    mvneq    r0, #0x80000000          @ 020201A0 0201e003
    pop      {r3, r4, r5, pc}         @ 020201A4 3880bde8

@ ======================================================================
@ sub_020201A8  [arm]  addr=0x020201A8 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020201A8:
    .arm
    cmp      r1, #0                   @ 020201A8 000051e3
    rsbne    r0, r0, #0               @ 020201AC 00006012
    add      sp, sp, #0x20            @ 020201B0 20d08de2
    pop      {r3, r4, r5, pc}         @ 020201B4 3880bde8
    .word    0x0201E954          @ 020201B8
    .word    0x02160034          @ 020201BC

@ ======================================================================
@ sub_020201C0  [arm]  addr=0x020201C0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 27 known site(s)
@ ======================================================================
sub_020201C0:
    .arm
    ldr      ip, [pc, #8]             @ 020201C0 08c09fe5 | func pointer
    mov      r1, #0                   @ 020201C4 0010a0e3
    mov      r2, #0xa                 @ 020201C8 0a20a0e3
    bx       ip                       @ 020201CC 1cff2fe1
    .word    0x020200FC          @ 020201D0 | func pointer -> sub_020200FC

@ ======================================================================
@ strlen_020201D4  [arm]  addr=0x020201D4 size=0x1C  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 4 known site(s)
@ ======================================================================
strlen_020201D4:
    .arm
    mvn      r2, #0                   @ 020201D4 0020e0e3
loc_020201D8:
    ldrh     r1, [r0], #2             @ 020201D8 b210d0e0
    add      r2, r2, #1               @ 020201DC 012082e2
    cmp      r1, #0                   @ 020201E0 000051e3
    bne      loc_020201D8             @ 020201E4 fbffff1a
    mov      r0, r2                   @ 020201E8 0200a0e1
    bx       lr                       @ 020201EC 1eff2fe1

@ ======================================================================
@ memcpy_020201F0  [arm]  addr=0x020201F0 size=0x20  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_020201F0:
    .arm
    mov      r3, r0                   @ 020201F0 0030a0e1
loc_020201F4:
    ldrh     r2, [r1], #2             @ 020201F4 b220d1e0
    mov      ip, r3                   @ 020201F8 03c0a0e1
    strh     r2, [r3], #2             @ 020201FC b220c3e0
    ldrh     r2, [ip]                 @ 02020200 b020dce1
    cmp      r2, #0                   @ 02020204 000052e3
    bne      loc_020201F4             @ 02020208 f9ffff1a
    bx       lr                       @ 0202020C 1eff2fe1

@ ======================================================================
@ sub_02020210  [arm]  addr=0x02020210 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020210:
    .arm
    add      r3, r0, #5               @ 02020210 053080e2
    ldrb     r2, [r3, r1]             @ 02020214 0120d3e7
    add      ip, r3, r1               @ 02020218 01c083e0
    cmp      r2, #5                   @ 0202021C 050052e3
    movhi    r0, #1                   @ 02020220 0100a083
    bxhi     lr                       @ 02020224 1eff2f81
    mvnlo    r0, #0                   @ 02020228 0000e033
    bxlo     lr                       @ 0202022C 1eff2f31
    ldrb     r2, [r0, #4]             @ 02020230 0420d0e5
    add      ip, ip, #1               @ 02020234 01c08ce2
    add      r3, r3, r2               @ 02020238 023083e0
    cmp      ip, r3                   @ 0202023C 03005ce1
    bhs      loc_02020260             @ 02020240 0600002a

@ ======================================================================
@ sub_02020244  [arm]  addr=0x02020244 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020244
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020244:
    .arm
    ldrb     r2, [ip]                 @ 02020244 0020dce5
    cmp      r2, #0                   @ 02020248 000052e3
    movne    r0, #1                   @ 0202024C 0100a013
    bxne     lr                       @ 02020250 1eff2f11
    add      ip, ip, #1               @ 02020254 01c08ce2
    cmp      ip, r3                   @ 02020258 03005ce1
    blo      sub_02020244             @ 0202025C f8ffff3a
loc_02020260:
    sub      r1, r1, #1               @ 02020260 011041e2
    add      r0, r0, r1               @ 02020264 010080e0
    ldrb     r0, [r0, #5]             @ 02020268 0500d0e5
    tst      r0, #1                   @ 0202026C 010010e3
    movne    r0, #1                   @ 02020270 0100a013
    mvneq    r0, #0                   @ 02020274 0000e003
    bx       lr                       @ 02020278 1eff2fe1

@ ======================================================================
@ memcpy_0202027C  [arm]  addr=0x0202027C size=0x50  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 3 known site(s)
@ ======================================================================
memcpy_0202027C:
    .arm
    add      r3, r0, #5               @ 0202027C 053080e2
    add      r1, r3, r1               @ 02020280 011083e0
    sub      ip, r1, #1               @ 02020284 01c041e2
    mov      r1, #0                   @ 02020288 0010a0e3
loc_0202028C:
    ldrb     r2, [ip]                 @ 0202028C 0020dce5
    cmp      r2, #9                   @ 02020290 090052e3
    addlo    r0, r2, #1               @ 02020294 01008232
    strblo   r0, [ip]                 @ 02020298 0000cc35
    bxlo     lr                       @ 0202029C 1eff2f31
    cmp      ip, r3                   @ 020202A0 03005ce1
    bne      loc_020202C0             @ 020202A4 0500001a
    mov      r1, #1                   @ 020202A8 0110a0e3
    strb     r1, [ip]                 @ 020202AC 0010cce5
    ldrsh    r1, [r0, #2]             @ 020202B0 f210d0e1
    add      r1, r1, #1               @ 020202B4 011081e2
    strh     r1, [r0, #2]             @ 020202B8 b210c0e1
    bx       lr                       @ 020202BC 1eff2fe1
loc_020202C0:
    strb     r1, [ip], #-1            @ 020202C0 01104ce4
    b        loc_0202028C             @ 020202C4 f0ffffea
    .word    0xE12FFF1E          @ 020202C8

@ ======================================================================
@ sub_020202CC  [arm]  addr=0x020202CC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020210, memcpy_0202027C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020202CC:
    .arm
    push     {r3, r4, r5, lr}         @ 020202CC 38402de9
    mov      r4, r1                   @ 020202D0 0140a0e1
    mov      r5, r0                   @ 020202D4 0050a0e1
    cmp      r4, #0                   @ 020202D8 000054e3
    pople    {r3, r4, r5, pc}         @ 020202DC 3880bdd8
    ldrb     r2, [r5, #4]             @ 020202E0 0420d5e5
    cmp      r4, r2                   @ 020202E4 020054e1
    popge    {r3, r4, r5, pc}         @ 020202E8 3880bda8
    bl       sub_02020210             @ 020202EC c7ffffeb
    strb     r4, [r5, #4]             @ 020202F0 0440c5e5
    cmp      r0, #0                   @ 020202F4 000050e3
    poplt    {r3, r4, r5, pc}         @ 020202F8 3880bdb8
    mov      r0, r5                   @ 020202FC 0500a0e1
    mov      r1, r4                   @ 02020300 0410a0e1
    bl       memcpy_0202027C          @ 02020304 dcffffeb
    pop      {r3, r4, r5, pc}         @ 02020308 3880bde8

@ ======================================================================
@ sub_0202030C  [arm]  addr=0x0202030C size=0x9C  category=unknown
@   - Contains a loop
@   - Calls: sub_02023F0C, thunk_02023F00
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202030C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0202030C f8432de9
    mov      r5, r2                   @ 02020310 0250a0e1
    mov      r7, r0                   @ 02020314 0070a0e1
    mov      r0, #0                   @ 02020318 0000a0e3
    mov      r6, r1                   @ 0202031C 0160a0e1
    cmp      r5, #0                   @ 02020320 000055e3
    strb     r0, [r7]                 @ 02020324 0000c7e5
    strb     r0, [r7, #4]             @ 02020328 0400c7e5
    cmpeq    r6, #0                   @ 0202032C 00005603
    beq      loc_02020390             @ 02020330 1600000a
    mov      sb, #0xa                 @ 02020334 0a90a0e3
    mov      r8, r0                   @ 02020338 0080a0e1
loc_0202033C:
    ldrb     r1, [r7, #4]             @ 0202033C 0410d7e5
    mov      r0, r6                   @ 02020340 0600a0e1
    mov      r2, sb                   @ 02020344 0920a0e1
    add      ip, r1, #1               @ 02020348 01c081e2
    mov      r4, r1                   @ 0202034C 0140a0e1
    mov      r1, r5                   @ 02020350 0510a0e1
    mov      r3, r8                   @ 02020354 0830a0e1
    strb     ip, [r7, #4]             @ 02020358 04c0c7e5
    bl       sub_02023F0C             @ 0202035C ea0e00eb
    add      r1, r7, r4               @ 02020360 041087e0
    strb     r0, [r1, #5]             @ 02020364 0500c1e5
    mov      r0, r6                   @ 02020368 0600a0e1
    mov      r1, r5                   @ 0202036C 0510a0e1
    mov      r2, sb                   @ 02020370 0920a0e1
    mov      r3, r8                   @ 02020374 0830a0e1
    bl       thunk_02023F00           @ 02020378 e00e00eb
    mov      r5, r1                   @ 0202037C 0150a0e1
    mov      r6, r0                   @ 02020380 0060a0e1
    cmp      r5, #0                   @ 02020384 000055e3
    cmpeq    r6, #0                   @ 02020388 00005603
    bne      loc_0202033C             @ 0202038C eaffff1a
loc_02020390:
    ldrb     r0, [r7, #4]             @ 02020390 0400d7e5
    add      r2, r7, #5               @ 02020394 052087e2
    add      r0, r2, r0               @ 02020398 000082e0
    sub      r3, r0, #1               @ 0202039C 013040e2
    cmp      r2, r3                   @ 020203A0 030052e1
    bhs      loc_020203C0             @ 020203A4 0500002a

@ ======================================================================
@ sub_020203A8  [arm]  addr=0x020203A8 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020203A8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020203A8:
    .arm
    ldrb     r1, [r2]                 @ 020203A8 0010d2e5
    ldrb     r0, [r3]                 @ 020203AC 0000d3e5
    strb     r1, [r3], #-1            @ 020203B0 011043e4
    strb     r0, [r2], #1             @ 020203B4 0100c2e4
    cmp      r2, r3                   @ 020203B8 030052e1
    blo      sub_020203A8             @ 020203BC f9ffff3a
loc_020203C0:
    ldrb     r0, [r7, #4]             @ 020203C0 0400d7e5
    sub      r0, r0, #1               @ 020203C4 010040e2
    strh     r0, [r7, #2]             @ 020203C8 b200c7e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020203CC f883bde8

@ ======================================================================
@ sub_020203D0  [arm]  addr=0x020203D0 size=0x94  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02020498, sub_02020464
@   - Called from 3 known site(s)
@ ======================================================================
sub_020203D0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020203D0 f84f2de9
    sub      sp, sp, #0x40            @ 020203D4 40d04de2
    ldrb     r6, [r1, #4]             @ 020203D8 0460d1e5
    ldrb     r5, [r2, #4]             @ 020203DC 0450d2e5
    mov      r4, #0                   @ 020203E0 0040a0e3
    add      r3, sp, #0               @ 020203E4 00308de2
    add      r5, r6, r5               @ 020203E8 055086e0
    sub      r5, r5, #1               @ 020203EC 015045e2
    add      r3, r3, r5               @ 020203F0 053083e0
    add      r6, r3, #1               @ 020203F4 016083e2
    mov      r7, r6                   @ 020203F8 0670a0e1
    strb     r4, [r0]                 @ 020203FC 0040c0e5
    cmp      r5, #0                   @ 02020400 000055e3
    ble      sub_02020498             @ 02020404 230000da
    add      lr, r1, #5               @ 02020408 05e081e2
    add      fp, r2, #5               @ 0202040C 05b082e2
loc_02020410:
    ldrb     r3, [r2, #4]             @ 02020410 0430d2e5
    sub      sl, r3, #1               @ 02020414 01a043e2
    sub      r3, r5, sl               @ 02020418 0a3045e0
    subs     sb, r3, #1               @ 0202041C 019053e2
    ldrb     r3, [r1, #4]             @ 02020420 0430d1e5
    movmi    sb, #0                   @ 02020424 0090a043
    submi    sl, r5, #1               @ 02020428 01a04542
    add      r8, sl, #1               @ 0202042C 01808ae2
    sub      r3, r3, sb               @ 02020430 093043e0
    cmp      r8, r3                   @ 02020434 030058e1
    movgt    r8, r3                   @ 02020438 0380a0c1
    add      sl, fp, sl               @ 0202043C 0aa08be0
    add      sb, lr, sb               @ 02020440 09908ee0
    cmp      r8, #0                   @ 02020444 000058e3
    ble      sub_02020464             @ 02020448 050000da
loc_0202044C:
    ldrb     ip, [sb], #1             @ 0202044C 01c0d9e4
    ldrb     r3, [sl], #-1            @ 02020450 01305ae4
    sub      r8, r8, #1               @ 02020454 018048e2
    cmp      r8, #0                   @ 02020458 000058e3
    mla      r4, ip, r3, r4           @ 0202045C 9c4324e0
    bgt      loc_0202044C             @ 02020460 f9ffffca

@ ======================================================================
@ sub_02020464  [arm]  addr=0x02020464 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020464:
    .arm
    ldr      r3, [pc, #0xe0]          @ 02020464 e0309fe5
    sub      r5, r5, #1               @ 02020468 015045e2
    umull    r8, sb, r4, r3           @ 0202046C 948389e0
    lsr      sb, sb, #3               @ 02020470 a991a0e1
    cmp      r5, #0                   @ 02020474 000055e3
    mov      sl, #0xa                 @ 02020478 0aa0a0e3
    umull    r8, sb, sl, sb           @ 0202047C 9a8989e0
    sub      sb, r4, r8               @ 02020480 089044e0
    strb     sb, [r6, #-1]!           @ 02020484 019066e5
    mov      r8, r4                   @ 02020488 0480a0e1
    umull    r3, r4, r8, r3           @ 0202048C 983384e0
    lsr      r4, r4, #3               @ 02020490 a441a0e1
    bgt      loc_02020410             @ 02020494 ddffffca

@ ======================================================================
@ sub_02020498  [arm]  addr=0x02020498 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020498:
    .arm
    ldrsh    r3, [r1, #2]             @ 02020498 f230d1e1
    ldrsh    r1, [r2, #2]             @ 0202049C f210d2e1
    cmp      r4, #0                   @ 020204A0 000054e3
    add      r1, r3, r1               @ 020204A4 011083e0
    strh     r1, [r0, #2]             @ 020204A8 b210c0e1
    strbne   r4, [r6, #-1]!           @ 020204AC 01406615
    ldrshne  r1, [r0, #2]             @ 020204B0 f210d011
    mov      r3, #0                   @ 020204B4 0030a0e3
    addne    r1, r1, #1               @ 020204B8 01108112
    strhne   r1, [r0, #2]             @ 020204BC b210c011
    b        loc_020204D4             @ 020204C0 030000ea

@ ======================================================================
@ sub_020204C4  [arm]  addr=0x020204C4 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020204C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020204C4:
    .arm
    ldrb     r2, [r6], #1             @ 020204C4 0120d6e4
    add      r1, r0, r3               @ 020204C8 031080e0
    add      r3, r3, #1               @ 020204CC 013083e2
    strb     r2, [r1, #5]             @ 020204D0 0520c1e5
loc_020204D4:
    cmp      r3, #0x20                @ 020204D4 200053e3
    bge      loc_020204E4             @ 020204D8 010000aa
    cmp      r6, r7                   @ 020204DC 070056e1
    blo      sub_020204C4             @ 020204E0 f7ffff3a
loc_020204E4:
    cmp      r6, r7                   @ 020204E4 070056e1
    addhs    sp, sp, #0x40            @ 020204E8 40d08d22
    strb     r3, [r0, #4]             @ 020204EC 0430c0e5
    pophs    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020204F0 f88fbd28
    ldrb     r1, [r6]                 @ 020204F4 0010d6e5
    cmp      r1, #5                   @ 020204F8 050051e3
    addlo    sp, sp, #0x40            @ 020204FC 40d08d32
    poplo    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02020500 f88fbd38
    bne      loc_0202053C             @ 02020504 0c00001a
    add      r2, r6, #1               @ 02020508 012086e2
    cmp      r2, r7                   @ 0202050C 070052e1
    bhs      loc_0202052C             @ 02020510 0500002a

@ ======================================================================
@ sub_02020514  [arm]  addr=0x02020514 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020514, memcpy_0202027C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020514:
    .arm
    ldrb     r1, [r2]                 @ 02020514 0010d2e5
    cmp      r1, #0                   @ 02020518 000051e3
    bne      loc_0202053C             @ 0202051C 0600001a
    add      r2, r2, #1               @ 02020520 012082e2
    cmp      r2, r7                   @ 02020524 070052e1
    blo      sub_02020514             @ 02020528 f9ffff3a
loc_0202052C:
    ldrb     r1, [r6, #-1]            @ 0202052C 011056e5
    tst      r1, #1                   @ 02020530 010011e3
    addeq    sp, sp, #0x40            @ 02020534 40d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02020538 f88fbd08
loc_0202053C:
    ldrb     r1, [r0, #4]             @ 0202053C 0410d0e5
    bl       memcpy_0202027C          @ 02020540 4dffffeb
    add      sp, sp, #0x40            @ 02020544 40d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02020548 f88fbde8
    .word    0xCCCCCCCD          @ 0202054C

@ ======================================================================
@ sub_02020550  [arm]  addr=0x02020550 size=0x9C  category=unknown
@   - Contains a loop
@   - Calls: memcpy_0202027C
@   - Called from 3 known site(s)
@ ======================================================================
sub_02020550:
    .arm
    push     {r3, lr}                 @ 02020550 08402de9
    mov      ip, #0                   @ 02020554 00c0a0e3
    strh     r2, [r0, #2]             @ 02020558 b220c0e1
    strb     ip, [r0]                 @ 0202055C 00c0c0e5
    b        loc_02020578             @ 02020560 040000ea
loc_02020564:
    ldrb     r3, [r1], #1             @ 02020564 0130d1e4
    add      r2, r0, ip               @ 02020568 0c2080e0
    add      ip, ip, #1               @ 0202056C 01c08ce2
    sub      r3, r3, #0x30            @ 02020570 303043e2
    strb     r3, [r2, #5]             @ 02020574 0530c2e5
loc_02020578:
    cmp      ip, #0x20                @ 02020578 20005ce3
    bge      loc_0202058C             @ 0202057C 020000aa
    ldrb     r2, [r1]                 @ 02020580 0020d1e5
    cmp      r2, #0                   @ 02020584 000052e3
    bne      loc_02020564             @ 02020588 f5ffff1a
loc_0202058C:
    ldrb     r2, [r1]                 @ 0202058C 0020d1e5
    strb     ip, [r0, #4]             @ 02020590 04c0c0e5
    cmp      r2, #0                   @ 02020594 000052e3
    popeq    {r3, pc}                 @ 02020598 0880bd08
    cmp      r2, #5                   @ 0202059C 050052e3
    poplo    {r3, pc}                 @ 020205A0 0880bd38
    bhi      loc_020205E0             @ 020205A4 0d00008a
    ldrb     r2, [r1, #1]             @ 020205A8 0120d1e5
    add      r1, r1, #1               @ 020205AC 011081e2
    cmp      r2, #0                   @ 020205B0 000052e3
    beq      loc_020205CC             @ 020205B4 0400000a
loc_020205B8:
    cmp      r2, #0x30                @ 020205B8 300052e3
    bne      loc_020205E0             @ 020205BC 0700001a
    ldrb     r2, [r1, #1]!            @ 020205C0 0120f1e5
    cmp      r2, #0                   @ 020205C4 000052e3
    bne      loc_020205B8             @ 020205C8 faffff1a
loc_020205CC:
    sub      r1, ip, #1               @ 020205CC 01104ce2
    add      r1, r0, r1               @ 020205D0 011080e0
    ldrb     r1, [r1, #5]             @ 020205D4 0510d1e5
    tst      r1, #1                   @ 020205D8 010011e3
    popeq    {r3, pc}                 @ 020205DC 0880bd08
loc_020205E0:
    ldrb     r1, [r0, #4]             @ 020205E0 0410d0e5
    bl       memcpy_0202027C          @ 020205E4 24ffffeb
    pop      {r3, pc}                 @ 020205E8 0880bde8

@ ======================================================================
@ sub_020205EC  [arm]  addr=0x020205EC size=0x308  category=unknown
@   - References strings: "5421010862427522170037264004349708557128" | "11102230246251565404236316680908203125"
@   - Contains a loop
@   - Calls: sub_02020550, sub_020205EC, sub_020203D0, sub_020208F4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020205EC:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020205EC 78402de9
    sub      sp, sp, #0x4c            @ 020205F0 4cd04de2
    mov      r4, r1                   @ 020205F4 0140a0e1
    mvn      r2, #0x34                @ 020205F8 3420e0e3
    mov      r5, r0                   @ 020205FC 0050a0e1
    cmp      r4, r2                   @ 02020600 020054e1
    bgt      loc_0202061C             @ 02020604 040000ca
    bge      loc_020206E8             @ 02020608 360000aa
    sub      r0, r2, #0xb             @ 0202060C 0b0042e2
    cmp      r4, r0                   @ 02020610 000054e1
    beq      loc_020206D0             @ 02020614 2d00000a
    b        loc_02020878             @ 02020618 960000ea
loc_0202061C:
    add      r1, r4, #0x20            @ 0202061C 201084e2
    cmp      r1, #0x28                @ 02020620 280051e3
    addls    pc, pc, r1, lsl #2       @ 02020624 01f18f90
    b        loc_02020878             @ 02020628 920000ea
    .word    0xEA000032          @ 0202062C
    .word    0xEA000090          @ 02020630
    .word    0xEA00008F          @ 02020634
    .word    0xEA00008E          @ 02020638
    .word    0xEA00008D          @ 0202063C
    .word    0xEA00008C          @ 02020640
    .word    0xEA00008B          @ 02020644
    .word    0xEA00008A          @ 02020648
    .word    0xEA000089          @ 0202064C
    .word    0xEA000088          @ 02020650
    .word    0xEA000087          @ 02020654
    .word    0xEA000086          @ 02020658
    .word    0xEA000085          @ 0202065C
    .word    0xEA000084          @ 02020660
    .word    0xEA000083          @ 02020664
    .word    0xEA000082          @ 02020668
    .word    0xEA000027          @ 0202066C
    .word    0xEA000080          @ 02020670
    .word    0xEA00007F          @ 02020674
    .word    0xEA00007E          @ 02020678
    .word    0xEA00007D          @ 0202067C
    .word    0xEA00007C          @ 02020680
    .word    0xEA00007B          @ 02020684
    .word    0xEA00007A          @ 02020688
    .word    0xEA000024          @ 0202068C
    .word    0xEA000028          @ 02020690
    .word    0xEA00002C          @ 02020694
    .word    0xEA000030          @ 02020698
    .word    0xEA000034          @ 0202069C
    .word    0xEA000038          @ 020206A0
    .word    0xEA00003C          @ 020206A4
    .word    0xEA000040          @ 020206A8
    .word    0xEA000044          @ 020206AC
    .word    0xEA000048          @ 020206B0
    .word    0xEA00004C          @ 020206B4
    .word    0xEA000050          @ 020206B8
    .word    0xEA000054          @ 020206BC
    .word    0xEA000058          @ 020206C0
    .word    0xEA00005C          @ 020206C4
    .word    0xEA000060          @ 020206C8
    .word    0xEA000064          @ 020206CC
loc_020206D0:
    ldr      r1, [pc, #0x240]         @ 020206D0 40129fe5 | string "542101086242752217003726400434970855712890625"
    mov      r0, r5                   @ 020206D4 0500a0e1
    mvn      r2, #0x13                @ 020206D8 1320e0e3
    bl       sub_02020550             @ 020206DC 9bffffeb
    add      sp, sp, #0x4c            @ 020206E0 4cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020206E4 7880bde8
loc_020206E8:
    ldr      r1, [pc, #0x22c]         @ 020206E8 2c129fe5 | string "11102230246251565404236316680908203125"
    add      r2, r2, #0x25            @ 020206EC 252082e2
    bl       sub_02020550             @ 020206F0 96ffffeb
    add      sp, sp, #0x4c            @ 020206F4 4cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020206F8 7880bde8
    .word    0xE59F121C          @ 020206FC
    .word    0xE282202B          @ 02020700
    .word    0xEBFFFF91          @ 02020704
    .word    0xE28DD04C          @ 02020708
    .word    0xE8BD8078          @ 0202070C
    .word    0xE59F120C          @ 02020710
    .word    0xE2822030          @ 02020714
    .word    0xEBFFFF8C          @ 02020718
    .word    0xE28DD04C          @ 0202071C
    .word    0xE8BD8078          @ 02020720
    .word    0xE59F11FC          @ 02020724
    .word    0xE2822032          @ 02020728
    .word    0xEBFFFF87          @ 0202072C
    .word    0xE28DD04C          @ 02020730
    .word    0xE8BD8078          @ 02020734
    .word    0xE59F11EC          @ 02020738
    .word    0xE2822032          @ 0202073C
    .word    0xEBFFFF82          @ 02020740
    .word    0xE28DD04C          @ 02020744
    .word    0xE8BD8078          @ 02020748
    .word    0xE59F11DC          @ 0202074C
    .word    0xE2822033          @ 02020750
    .word    0xEBFFFF7D          @ 02020754
    .word    0xE28DD04C          @ 02020758
    .word    0xE8BD8078          @ 0202075C
    .word    0xE59F11CC          @ 02020760
    .word    0xE2822033          @ 02020764
    .word    0xEBFFFF78          @ 02020768
    .word    0xE28DD04C          @ 0202076C
    .word    0xE8BD8078          @ 02020770
    .word    0xE59F11BC          @ 02020774
    .word    0xE2822033          @ 02020778
    .word    0xEBFFFF73          @ 0202077C
    .word    0xE28DD04C          @ 02020780
    .word    0xE8BD8078          @ 02020784
    .word    0xE59F11AC          @ 02020788
    .word    0xE2822034          @ 0202078C
    .word    0xEBFFFF6E          @ 02020790
    .word    0xE28DD04C          @ 02020794
    .word    0xE8BD8078          @ 02020798
    .word    0xE59F119C          @ 0202079C
    .word    0xE2822034          @ 020207A0
    .word    0xEBFFFF69          @ 020207A4
    .word    0xE28DD04C          @ 020207A8
    .word    0xE8BD8078          @ 020207AC
    .word    0xE59F118C          @ 020207B0
    .word    0xE2822034          @ 020207B4
    .word    0xEBFFFF64          @ 020207B8
    .word    0xE28DD04C          @ 020207BC
    .word    0xE8BD8078          @ 020207C0
    .word    0xE59F117C          @ 020207C4
    .word    0xE3A02000          @ 020207C8
    .word    0xEBFFFF5F          @ 020207CC
    .word    0xE28DD04C          @ 020207D0
    .word    0xE8BD8078          @ 020207D4
    .word    0xE59F116C          @ 020207D8
    .word    0xE3A02000          @ 020207DC
    .word    0xEBFFFF5A          @ 020207E0
    .word    0xE28DD04C          @ 020207E4
    .word    0xE8BD8078          @ 020207E8
    .word    0xE59F115C          @ 020207EC
    .word    0xE3A02000          @ 020207F0
    .word    0xEBFFFF55          @ 020207F4
    .word    0xE28DD04C          @ 020207F8
    .word    0xE8BD8078          @ 020207FC
    .word    0xE59F114C          @ 02020800
    .word    0xE3A02000          @ 02020804
    .word    0xEBFFFF50          @ 02020808
    .word    0xE28DD04C          @ 0202080C
    .word    0xE8BD8078          @ 02020810
    .word    0xE59F113C          @ 02020814
    .word    0xE3A02001          @ 02020818
    .word    0xEBFFFF4B          @ 0202081C
    .word    0xE28DD04C          @ 02020820
    .word    0xE8BD8078          @ 02020824
    .word    0xE59F112C          @ 02020828
    .word    0xE3A02001          @ 0202082C
    .word    0xEBFFFF46          @ 02020830
    .word    0xE28DD04C          @ 02020834
    .word    0xE8BD8078          @ 02020838
    .word    0xE59F111C          @ 0202083C
    .word    0xE3A02001          @ 02020840
    .word    0xEBFFFF41          @ 02020844
    .word    0xE28DD04C          @ 02020848
    .word    0xE8BD8078          @ 0202084C
    .word    0xE59F110C          @ 02020850
    .word    0xE3A02002          @ 02020854
    .word    0xEBFFFF3C          @ 02020858
    .word    0xE28DD04C          @ 0202085C
    .word    0xE8BD8078          @ 02020860
    .word    0xE59F10FC          @ 02020864
    .word    0xE3A02002          @ 02020868
    .word    0xEBFFFF37          @ 0202086C
    .word    0xE28DD04C          @ 02020870
    .word    0xE8BD8078          @ 02020874
loc_02020878:
    and      r0, r4, #0x80000000      @ 02020878 020104e2
    add      r1, r4, r0, lsr #31      @ 0202087C a01f84e0
    add      r6, sp, #0x26            @ 02020880 26608de2
    mov      r0, r6                   @ 02020884 0600a0e1
    asr      r1, r1, #1               @ 02020888 c110a0e1
    bl       sub_020205EC             @ 0202088C 56ffffeb
    mov      r0, r5                   @ 02020890 0500a0e1
    mov      r1, r6                   @ 02020894 0610a0e1
    mov      r2, r6                   @ 02020898 0620a0e1
    bl       sub_020203D0             @ 0202089C cbfeffeb
    tst      r4, #1                   @ 020208A0 010014e3
    addeq    sp, sp, #0x4c            @ 020208A4 4cd08d02
    popeq    {r3, r4, r5, r6, pc}     @ 020208A8 7880bd08
    add      r3, sp, #0               @ 020208AC 00308de2
    mov      ip, r5                   @ 020208B0 05c0a0e1
    mov      r2, #9                   @ 020208B4 0920a0e3
loc_020208B8:
    ldrh     r1, [ip]                 @ 020208B8 b010dce1
    ldrh     r0, [ip, #2]             @ 020208BC b200dce1
    add      ip, ip, #4               @ 020208C0 04c08ce2
    subs     r2, r2, #1               @ 020208C4 012052e2
    strh     r0, [r3, #2]             @ 020208C8 b200c3e1
    strh     r1, [r3], #4             @ 020208CC b410c3e0
    bne      loc_020208B8             @ 020208D0 f8ffff1a
    ldrh     r0, [ip]                 @ 020208D4 b000dce1
    cmp      r4, #0                   @ 020208D8 000054e3
    strh     r0, [r3]                 @ 020208DC b000c3e1
    add      r0, sp, #0x26            @ 020208E0 26008de2
    ble      sub_020208F4             @ 020208E4 020000da
    ldr      r1, [pc, #0x5c]          @ 020208E8 5c109fe5 | ptr 0x0214C0F8
    mov      r2, #0                   @ 020208EC 0020a0e3
    b        loc_020208FC             @ 020208F0 010000ea

@ ======================================================================
@ sub_020208F4  [arm]  addr=0x020208F4 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020550, sub_020203D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020208F4:
    .arm
    ldr      r1, [pc, #0x48]          @ 020208F4 48109fe5 | ptr 0x0214C0F0
    mvn      r2, #0                   @ 020208F8 0020e0e3
loc_020208FC:
    bl       sub_02020550             @ 020208FC 13ffffeb
    add      r1, sp, #0               @ 02020900 00108de2
    add      r2, sp, #0x26            @ 02020904 26208de2
    mov      r0, r5                   @ 02020908 0500a0e1
    bl       sub_020203D0             @ 0202090C affeffeb
    add      sp, sp, #0x4c            @ 02020910 4cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 02020914 7880bde8
    .word    0x0214C044          @ 02020918 | ptr to string "542101086242752217003726400434970855712890625"
    .word    0x0214C074          @ 0202091C | ptr to string "11102230246251565404236316680908203125"
    .word    0x0214C09C          @ 02020920 | ptr to string "23283064365386962890625"
    .word    0x0214C0B4          @ 02020924 | ptr to string "152587890625"
    .word    0x0214C0C4          @ 02020928 | ptr to string "390625"
    .word    0x0214C0CC          @ 0202092C | ptr to string "78125"
    .word    0x0214C0D4          @ 02020930 | ptr to string "15625"
    .word    0x0214C0DC          @ 02020934 | ptr to string "3125"
    .word    0x0214C0E4          @ 02020938
    .word    0x0214C0E8          @ 0202093C
    .word    0x0214C0EC          @ 02020940
    .word    0x0214C0F0          @ 02020944
    .word    0x0214C0F4          @ 02020948
    .word    0x0214C0F8          @ 0202094C
    .word    0x0214C0FC          @ 02020950
    .word    0x0214C100          @ 02020954
    .word    0x0214C104          @ 02020958
    .word    0x0214C108          @ 0202095C
    .word    0x0214C10C          @ 02020960
    .word    0x0214C110          @ 02020964
    .word    0x0214C114          @ 02020968

@ ======================================================================
@ sub_0202096C  [arm]  addr=0x0202096C size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020A04
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202096C:
    .arm
    push     {r4, lr}                 @ 0202096C 10402de9
    ldrb     r3, [r0, #5]             @ 02020970 0530d0e5
    cmp      r3, #0                   @ 02020974 000053e3
    bne      loc_02020990             @ 02020978 0400001a
    ldrb     r0, [r1, #5]             @ 0202097C 0500d1e5
    cmp      r0, #0                   @ 02020980 000050e3
    moveq    r0, #1                   @ 02020984 0100a003
    movne    r0, #0                   @ 02020988 0000a013
    pop      {r4, pc}                 @ 0202098C 1080bde8
loc_02020990:
    ldrb     r2, [r1, #5]             @ 02020990 0520d1e5
    cmp      r2, #0                   @ 02020994 000052e3
    bne      loc_020209AC             @ 02020998 0300001a
    mov      r0, #1                   @ 0202099C 0100a0e3
    cmp      r3, #0                   @ 020209A0 000053e3
    movne    r0, #0                   @ 020209A4 0000a013
    pop      {r4, pc}                 @ 020209A8 1080bde8
loc_020209AC:
    ldrsh    r3, [r0, #2]             @ 020209AC f230d0e1
    ldrsh    r2, [r1, #2]             @ 020209B0 f220d1e1
    cmp      r3, r2                   @ 020209B4 020053e1
    bne      loc_02020A44             @ 020209B8 2100001a
    ldrb     r4, [r0, #4]             @ 020209BC 0440d0e5
    ldrb     r2, [r1, #4]             @ 020209C0 0420d1e5
    mov      ip, #0                   @ 020209C4 00c0a0e3
    mov      lr, r4                   @ 020209C8 04e0a0e1
    cmp      r4, r2                   @ 020209CC 020054e1
    movgt    lr, r2                   @ 020209D0 02e0a0c1
    cmp      lr, #0                   @ 020209D4 00005ee3
    ble      sub_02020A04             @ 020209D8 090000da

@ ======================================================================
@ sub_020209DC  [arm]  addr=0x020209DC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020209DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020209DC:
    .arm
    add      r3, r0, ip               @ 020209DC 0c3080e0
    add      r2, r1, ip               @ 020209E0 0c2081e0
    ldrb     r3, [r3, #5]             @ 020209E4 0530d3e5
    ldrb     r2, [r2, #5]             @ 020209E8 0520d2e5
    cmp      r3, r2                   @ 020209EC 020053e1
    movne    r0, #0                   @ 020209F0 0000a013
    popne    {r4, pc}                 @ 020209F4 1080bd18
    add      ip, ip, #1               @ 020209F8 01c08ce2
    cmp      ip, lr                   @ 020209FC 0e005ce1
    blt      sub_020209DC             @ 02020A00 f5ffffba

@ ======================================================================
@ sub_02020A04  [arm]  addr=0x02020A04 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020A04:
    .arm
    cmp      lr, r4                   @ 02020A04 04005ee1
    moveq    r0, r1                   @ 02020A08 0100a001
    ldrb     r1, [r0, #4]             @ 02020A0C 0410d0e5
    cmp      ip, r1                   @ 02020A10 01005ce1
    bge      loc_02020A3C             @ 02020A14 080000aa

@ ======================================================================
@ sub_02020A18  [arm]  addr=0x02020A18 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020A18
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020A18:
    .arm
    add      r1, r0, ip               @ 02020A18 0c1080e0
    ldrb     r1, [r1, #5]             @ 02020A1C 0510d1e5
    cmp      r1, #0                   @ 02020A20 000051e3
    movne    r0, #0                   @ 02020A24 0000a013
    popne    {r4, pc}                 @ 02020A28 1080bd18
    ldrb     r1, [r0, #4]             @ 02020A2C 0410d0e5
    add      ip, ip, #1               @ 02020A30 01c08ce2
    cmp      ip, r1                   @ 02020A34 01005ce1
    blt      sub_02020A18             @ 02020A38 f6ffffba
loc_02020A3C:
    mov      r0, #1                   @ 02020A3C 0100a0e3
    pop      {r4, pc}                 @ 02020A40 1080bde8
loc_02020A44:
    mov      r0, #0                   @ 02020A44 0000a0e3
    pop      {r4, pc}                 @ 02020A48 1080bde8

@ ======================================================================
@ sub_02020A4C  [arm]  addr=0x02020A4C size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020AE4
@   - Called from 2 known site(s)
@ ======================================================================
sub_02020A4C:
    .arm
    push     {r3, r4, r5, lr}         @ 02020A4C 38402de9
    ldrb     r2, [r0, #5]             @ 02020A50 0520d0e5
    cmp      r2, #0                   @ 02020A54 000052e3
    bne      loc_02020A70             @ 02020A58 0400001a
    ldrb     r0, [r1, #5]             @ 02020A5C 0500d1e5
    cmp      r0, #0                   @ 02020A60 000050e3
    movne    r0, #1                   @ 02020A64 0100a013
    moveq    r0, #0                   @ 02020A68 0000a003
    pop      {r3, r4, r5, pc}         @ 02020A6C 3880bde8
loc_02020A70:
    ldrb     r2, [r1, #5]             @ 02020A70 0520d1e5
    cmp      r2, #0                   @ 02020A74 000052e3
    moveq    r0, #0                   @ 02020A78 0000a003
    popeq    {r3, r4, r5, pc}         @ 02020A7C 3880bd08
    ldrsh    r3, [r1, #2]             @ 02020A80 f230d1e1
    ldrsh    r2, [r0, #2]             @ 02020A84 f220d0e1
    cmp      r2, r3                   @ 02020A88 030052e1
    bne      loc_02020B20             @ 02020A8C 2300001a
    ldrb     r5, [r0, #4]             @ 02020A90 0450d0e5
    ldrb     r4, [r1, #4]             @ 02020A94 0440d1e5
    mov      ip, #0                   @ 02020A98 00c0a0e3
    mov      lr, r5                   @ 02020A9C 05e0a0e1
    cmp      r5, r4                   @ 02020AA0 040055e1
    movgt    lr, r4                   @ 02020AA4 04e0a0c1
    cmp      lr, #0                   @ 02020AA8 00005ee3
    ble      sub_02020AE4             @ 02020AAC 0c0000da

@ ======================================================================
@ sub_02020AB0  [arm]  addr=0x02020AB0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020AB0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020AB0:
    .arm
    add      r3, r1, ip               @ 02020AB0 0c3081e0
    add      r2, r0, ip               @ 02020AB4 0c2080e0
    ldrb     r3, [r3, #5]             @ 02020AB8 0530d3e5
    ldrb     r2, [r2, #5]             @ 02020ABC 0520d2e5
    cmp      r2, r3                   @ 02020AC0 030052e1
    movlo    r0, #1                   @ 02020AC4 0100a033
    poplo    {r3, r4, r5, pc}         @ 02020AC8 3880bd38
    cmp      r3, r2                   @ 02020ACC 020053e1
    movlo    r0, #0                   @ 02020AD0 0000a033
    poplo    {r3, r4, r5, pc}         @ 02020AD4 3880bd38
    add      ip, ip, #1               @ 02020AD8 01c08ce2
    cmp      ip, lr                   @ 02020ADC 0e005ce1
    blt      sub_02020AB0             @ 02020AE0 f2ffffba

@ ======================================================================
@ sub_02020AE4  [arm]  addr=0x02020AE4 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020AE4:
    .arm
    cmp      lr, r5                   @ 02020AE4 05005ee1
    bne      loc_02020B18             @ 02020AE8 0a00001a
    cmp      ip, r4                   @ 02020AEC 04005ce1
    bge      loc_02020B18             @ 02020AF0 080000aa

@ ======================================================================
@ sub_02020AF4  [arm]  addr=0x02020AF4 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020AF4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020AF4:
    .arm
    add      r0, r1, ip               @ 02020AF4 0c0081e0
    ldrb     r0, [r0, #5]             @ 02020AF8 0500d0e5
    cmp      r0, #0                   @ 02020AFC 000050e3
    movne    r0, #1                   @ 02020B00 0100a013
    popne    {r3, r4, r5, pc}         @ 02020B04 3880bd18
    ldrb     r0, [r1, #4]             @ 02020B08 0400d1e5
    add      ip, ip, #1               @ 02020B0C 01c08ce2
    cmp      ip, r0                   @ 02020B10 00005ce1
    blt      sub_02020AF4             @ 02020B14 f6ffffba
loc_02020B18:
    mov      r0, #0                   @ 02020B18 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02020B1C 3880bde8
loc_02020B20:
    movlt    r0, #1                   @ 02020B20 0100a0b3
    movge    r0, #0                   @ 02020B24 0000a0a3
    pop      {r3, r4, r5, pc}         @ 02020B28 3880bde8

@ ======================================================================
@ memcpy_02020B2C  [arm]  addr=0x02020B2C size=0x70  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_02020B2C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02020B2C f8402de9
    mov      r6, r0                   @ 02020B30 0060a0e1
    mov      r5, #9                   @ 02020B34 0950a0e3
loc_02020B38:
    ldrh     r3, [r1, #2]             @ 02020B38 b230d1e1
    ldrh     r4, [r1], #4             @ 02020B3C b440d1e0
    subs     r5, r5, #1               @ 02020B40 015055e2
    strh     r3, [r6, #2]             @ 02020B44 b230c6e1
    strh     r4, [r6], #4             @ 02020B48 b440c6e0
    bne      loc_02020B38             @ 02020B4C f9ffff1a
    ldrh     r1, [r1]                 @ 02020B50 b010d1e1
    strh     r1, [r6]                 @ 02020B54 b010c6e1
    ldrb     r1, [r2, #5]             @ 02020B58 0510d2e5
    cmp      r1, #0                   @ 02020B5C 000051e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02020B60 f880bd08
    ldrb     r7, [r0, #4]             @ 02020B64 0470d0e5
    ldrb     r3, [r2, #4]             @ 02020B68 0430d2e5
    ldrsh    r4, [r0, #2]             @ 02020B6C f240d0e1
    mov      r1, r7                   @ 02020B70 0710a0e1
    cmp      r7, r3                   @ 02020B74 030057e1
    movlt    r1, r3                   @ 02020B78 0310a0b1
    ldrsh    r3, [r2, #2]             @ 02020B7C f230d2e1
    sub      r6, r4, r3               @ 02020B80 036044e0
    add      r1, r1, r6               @ 02020B84 061081e0
    cmp      r1, #0x20                @ 02020B88 200051e3
    movgt    r1, #0x20                @ 02020B8C 2010a0c3
    cmp      r7, r1                   @ 02020B90 010057e1
    bge      loc_02020BBC             @ 02020B94 080000aa
    mov      r4, #0                   @ 02020B98 0040a0e3

@ ======================================================================
@ sub_02020B9C  [arm]  addr=0x02020B9C size=0xC4  category=unknown
@   - Contains a loop
@   - Calls: sub_02020B9C, sub_02020C60
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020B9C:
    .arm
    ldrb     r5, [r0, #4]             @ 02020B9C 0450d0e5
    add      r3, r0, r7               @ 02020BA0 073080e0
    add      r5, r5, #1               @ 02020BA4 015085e2
    strb     r5, [r0, #4]             @ 02020BA8 0450c0e5
    strb     r4, [r3, #5]             @ 02020BAC 0540c3e5
    ldrb     r7, [r0, #4]             @ 02020BB0 0470d0e5
    cmp      r7, r1                   @ 02020BB4 010057e1
    blt      sub_02020B9C             @ 02020BB8 f7ffffba
loc_02020BBC:
    ldrb     r4, [r2, #4]             @ 02020BBC 0440d2e5
    add      r3, r0, #5               @ 02020BC0 053080e2
    add      ip, r3, r1               @ 02020BC4 01c083e0
    add      r4, r4, r6               @ 02020BC8 064084e0
    cmp      r4, r1                   @ 02020BCC 010054e1
    addlt    ip, r3, r4               @ 02020BD0 04c083b0
    sub      r4, ip, r3               @ 02020BD4 03404ce0
    add      r1, r2, #5               @ 02020BD8 051082e2
    sub      r4, r4, r6               @ 02020BDC 064044e0
    add      lr, r1, r4               @ 02020BE0 04e081e0
    mov      r4, lr                   @ 02020BE4 0e40a0e1
    b        loc_02020C50             @ 02020BE8 180000ea
loc_02020BEC:
    ldrb     r7, [ip, #-1]!           @ 02020BEC 01707ce5
    ldrb     r5, [lr, #-1]!           @ 02020BF0 01507ee5
    cmp      r7, r5                   @ 02020BF4 050057e1
    bhs      loc_02020C40             @ 02020BF8 1000002a
    ldrb     r7, [ip, #-1]            @ 02020BFC 01705ce5
    sub      r5, ip, #1               @ 02020C00 01504ce2
    cmp      r7, #0                   @ 02020C04 000057e3
    bne      loc_02020C18             @ 02020C08 0200001a
loc_02020C0C:
    ldrb     r7, [r5, #-1]!           @ 02020C0C 017075e5
    cmp      r7, #0                   @ 02020C10 000057e3
    beq      loc_02020C0C             @ 02020C14 fcffff0a
loc_02020C18:
    cmp      r5, ip                   @ 02020C18 0c0055e1
    beq      loc_02020C40             @ 02020C1C 0700000a
loc_02020C20:
    ldrb     r7, [r5]                 @ 02020C20 0070d5e5
    sub      r7, r7, #1               @ 02020C24 017047e2
    strb     r7, [r5]                 @ 02020C28 0070c5e5
    ldrb     r7, [r5, #1]!            @ 02020C2C 0170f5e5
    cmp      r5, ip                   @ 02020C30 0c0055e1
    add      r7, r7, #0xa             @ 02020C34 0a7087e2
    strb     r7, [r5]                 @ 02020C38 0070c5e5
    bne      loc_02020C20             @ 02020C3C f7ffff1a
loc_02020C40:
    ldrb     r7, [ip]                 @ 02020C40 0070dce5
    ldrb     r5, [lr]                 @ 02020C44 0050dee5
    sub      r5, r7, r5               @ 02020C48 055047e0
    strb     r5, [ip]                 @ 02020C4C 0050cce5
loc_02020C50:
    cmp      ip, r3                   @ 02020C50 03005ce1
    bls      sub_02020C60             @ 02020C54 0100009a
    cmp      lr, r1                   @ 02020C58 01005ee1
    bhi      loc_02020BEC             @ 02020C5C e2ffff8a

@ ======================================================================
@ sub_02020C60  [arm]  addr=0x02020C60 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020CCC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020C60:
    .arm
    ldrb     r5, [r2, #4]             @ 02020C60 0450d2e5
    sub      lr, r4, r1               @ 02020C64 01e044e0
    cmp      lr, r5                   @ 02020C68 05005ee1
    bge      loc_02020D30             @ 02020C6C 2f0000aa
    ldrb     r1, [r4]                 @ 02020C70 0010d4e5
    mov      r7, #0                   @ 02020C74 0070a0e3
    cmp      r1, #5                   @ 02020C78 050051e3
    movlo    r7, #1                   @ 02020C7C 0170a033
    blo      sub_02020CCC             @ 02020C80 1100003a
    bne      sub_02020CCC             @ 02020C84 1000001a
    add      r1, r2, #5               @ 02020C88 051082e2
    add      r2, r1, r5               @ 02020C8C 052081e0
    add      r4, r4, #1               @ 02020C90 014084e2
    cmp      r4, r2                   @ 02020C94 020054e1
    bhs      loc_02020CB4             @ 02020C98 0500002a

@ ======================================================================
@ sub_02020C9C  [arm]  addr=0x02020C9C size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020C9C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020C9C:
    .arm
    ldrb     r1, [r4]                 @ 02020C9C 0010d4e5
    cmp      r1, #0                   @ 02020CA0 000051e3
    bne      loc_02020D30             @ 02020CA4 2100001a
    add      r4, r4, #1               @ 02020CA8 014084e2
    cmp      r4, r2                   @ 02020CAC 020054e1
    blo      sub_02020C9C             @ 02020CB0 f9ffff3a
loc_02020CB4:
    add      r1, r3, lr               @ 02020CB4 0e1083e0
    add      r2, r1, r6               @ 02020CB8 062081e0
    ldrb     r1, [r2, #-1]            @ 02020CBC 011052e5
    sub      ip, r2, #1               @ 02020CC0 01c042e2
    tst      r1, #1                   @ 02020CC4 010011e3
    movne    r7, #1                   @ 02020CC8 0170a013

@ ======================================================================
@ sub_02020CCC  [arm]  addr=0x02020CCC size=0xAC  category=unknown
@   - Contains a loop
@   - Calls: sub_02020D94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020CCC:
    .arm
    cmp      r7, #0                   @ 02020CCC 000057e3
    beq      loc_02020D30             @ 02020CD0 1600000a
    ldrb     r1, [ip]                 @ 02020CD4 0010dce5
    cmp      r1, #1                   @ 02020CD8 010051e3
    bhs      loc_02020D24             @ 02020CDC 1000002a
    ldrb     r1, [ip, #-1]            @ 02020CE0 01105ce5
    sub      r2, ip, #1               @ 02020CE4 01204ce2
    cmp      r1, #0                   @ 02020CE8 000051e3
    bne      loc_02020CFC             @ 02020CEC 0200001a
loc_02020CF0:
    ldrb     r1, [r2, #-1]!           @ 02020CF0 011072e5
    cmp      r1, #0                   @ 02020CF4 000051e3
    beq      loc_02020CF0             @ 02020CF8 fcffff0a
loc_02020CFC:
    cmp      r2, ip                   @ 02020CFC 0c0052e1
    beq      loc_02020D24             @ 02020D00 0700000a
loc_02020D04:
    ldrb     r1, [r2]                 @ 02020D04 0010d2e5
    sub      r1, r1, #1               @ 02020D08 011041e2
    strb     r1, [r2]                 @ 02020D0C 0010c2e5
    ldrb     r1, [r2, #1]!            @ 02020D10 0110f2e5
    cmp      r2, ip                   @ 02020D14 0c0052e1
    add      r1, r1, #0xa             @ 02020D18 0a1081e2
    strb     r1, [r2]                 @ 02020D1C 0010c2e5
    bne      loc_02020D04             @ 02020D20 f7ffff1a
loc_02020D24:
    ldrb     r1, [ip]                 @ 02020D24 0010dce5
    sub      r1, r1, #1               @ 02020D28 011041e2
    strb     r1, [ip]                 @ 02020D2C 0010cce5
loc_02020D30:
    ldrb     r1, [r3]                 @ 02020D30 0010d3e5
    mov      r6, r3                   @ 02020D34 0360a0e1
    cmp      r1, #0                   @ 02020D38 000051e3
    bne      loc_02020D4C             @ 02020D3C 0200001a
loc_02020D40:
    ldrb     r1, [r6, #1]!            @ 02020D40 0110f6e5
    cmp      r1, #0                   @ 02020D44 000051e3
    beq      loc_02020D40             @ 02020D48 fcffff0a
loc_02020D4C:
    cmp      r6, r3                   @ 02020D4C 030056e1
    bls      sub_02020D94             @ 02020D50 0f00009a
    ldrb     r1, [r0, #4]             @ 02020D54 0410d0e5
    sub      r4, r6, r3               @ 02020D58 034046e0
    ldrsh    r2, [r0, #2]             @ 02020D5C f220d0e1
    and      r5, r4, #0xff            @ 02020D60 ff5004e2
    add      r4, r3, r1               @ 02020D64 014083e0
    sub      r1, r2, r5               @ 02020D68 051042e0
    strh     r1, [r0, #2]             @ 02020D6C b210c0e1
    cmp      r6, r4                   @ 02020D70 040056e1
    bhs      loc_02020D88             @ 02020D74 0300002a

@ ======================================================================
@ sub_02020D78  [arm]  addr=0x02020D78 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020D78
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020D78:
    .arm
    ldrb     r1, [r6], #1             @ 02020D78 0110d6e4
    cmp      r6, r4                   @ 02020D7C 040056e1
    strb     r1, [r3], #1             @ 02020D80 0110c3e4
    blo      sub_02020D78             @ 02020D84 fbffff3a
loc_02020D88:
    ldrb     r1, [r0, #4]             @ 02020D88 0410d0e5
    sub      r1, r1, r5               @ 02020D8C 051041e0
    strb     r1, [r0, #4]             @ 02020D90 0410c0e5

@ ======================================================================
@ sub_02020D94  [arm]  addr=0x02020D94 size=0x28  category=unknown
@   - Contains a loop
@   - Calls: sub_02020DBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020D94:
    .arm
    ldrb     r1, [r0, #4]             @ 02020D94 0410d0e5
    add      r2, r0, #5               @ 02020D98 052080e2
    add      r3, r2, r1               @ 02020D9C 013082e0
    cmp      r3, r2                   @ 02020DA0 020053e1
    bls      sub_02020DBC             @ 02020DA4 0400009a
loc_02020DA8:
    ldrb     r1, [r3, #-1]!           @ 02020DA8 011073e5
    cmp      r1, #0                   @ 02020DAC 000051e3
    bne      sub_02020DBC             @ 02020DB0 0100001a
    cmp      r3, r2                   @ 02020DB4 020053e1
    bhi      loc_02020DA8             @ 02020DB8 faffff8a

@ ======================================================================
@ sub_02020DBC  [arm]  addr=0x02020DBC size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020DBC:
    .arm
    sub      r1, r3, r2               @ 02020DBC 021043e0
    add      r1, r1, #1               @ 02020DC0 011081e2
    strb     r1, [r0, #4]             @ 02020DC4 0410c0e5
    pop      {r3, r4, r5, r6, r7, pc} @ 02020DC8 f880bde8

@ ======================================================================
@ sub_02020DCC  [arm]  addr=0x02020DCC size=0x180  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C454, sub_02023930, sub_0201C470, sub_02022EC0, sub_020227EC, sub_0201C3C0, sub_020205EC, sub_020228AC ...
@   - Called from 2 known site(s)
@ ======================================================================
sub_02020DCC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02020DCC f8432de9
    sub      sp, sp, #0x58            @ 02020DD0 58d04de2
    mov      r8, r1                   @ 02020DD4 0180a0e1
    mov      r6, r2                   @ 02020DD8 0260a0e1
    mov      r7, r0                   @ 02020DDC 0070a0e1
    mov      r0, r8                   @ 02020DE0 0800a0e1
    mov      r1, r6                   @ 02020DE4 0610a0e1
    bl       sub_0201C454             @ 02020DE8 99edffeb
    mov      r4, #0                   @ 02020DEC 0040a0e3
    cmp      r0, #0                   @ 02020DF0 000050e3
    mov      r5, #1                   @ 02020DF4 0150a0e3
    moveq    r5, #0                   @ 02020DF8 0050a003
    mov      r0, r4                   @ 02020DFC 0400a0e1
    mov      r1, r4                   @ 02020E00 0410a0e1
    mov      r2, r8                   @ 02020E04 0820a0e1
    mov      r3, r6                   @ 02020E08 0630a0e1
    and      r5, r5, #0xff            @ 02020E0C ff5005e2
    bl       sub_02023930             @ 02020E10 c60a00eb
    bne      loc_02020E34             @ 02020E14 0600001a
    mov      r0, #1                   @ 02020E18 0100a0e3
    add      sp, sp, #0x58            @ 02020E1C 58d08de2
    strb     r5, [r7]                 @ 02020E20 0050c7e5
    strh     r4, [r7, #2]             @ 02020E24 b240c7e1
    strb     r0, [r7, #4]             @ 02020E28 0400c7e5
    strb     r4, [r7, #5]             @ 02020E2C 0540c7e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02020E30 f883bde8
loc_02020E34:
    mov      r0, r8                   @ 02020E34 0800a0e1
    mov      r1, r6                   @ 02020E38 0610a0e1
    bl       sub_0201C470             @ 02020E3C 8bedffeb
    cmp      r0, #2                   @ 02020E40 020050e3
    bgt      loc_02020E7C             @ 02020E44 0c0000ca
    mov      r2, #1                   @ 02020E48 0120a0e3
    mov      r0, r8                   @ 02020E4C 0800a0e1
    mov      r1, r6                   @ 02020E50 0610a0e1
    strb     r5, [r7]                 @ 02020E54 0050c7e5
    strh     r4, [r7, #2]             @ 02020E58 b240c7e1
    strb     r2, [r7, #4]             @ 02020E5C 0420c7e5
    bl       sub_0201C470             @ 02020E60 82edffeb
    cmp      r0, #1                   @ 02020E64 010050e3
    moveq    r0, #0x4e                @ 02020E68 4e00a003
    movne    r0, #0x49                @ 02020E6C 4900a013
    add      sp, sp, #0x58            @ 02020E70 58d08de2
    strb     r0, [r7, #5]             @ 02020E74 0500c7e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02020E78 f883bde8
loc_02020E7C:
    cmp      r5, #0                   @ 02020E7C 000055e3
    beq      loc_02020EA0             @ 02020E80 0600000a
    mov      r0, r4                   @ 02020E84 0400a0e1
    mov      r1, r4                   @ 02020E88 0410a0e1
    mov      r2, r8                   @ 02020E8C 0820a0e1
    mov      r3, r6                   @ 02020E90 0630a0e1
    bl       sub_02022EC0             @ 02020E94 090800eb
    mov      r8, r0                   @ 02020E98 0080a0e1
    mov      r6, r1                   @ 02020E9C 0160a0e1
loc_02020EA0:
    add      r2, sp, #8               @ 02020EA0 08208de2
    mov      r0, r8                   @ 02020EA4 0800a0e1
    mov      r1, r6                   @ 02020EA8 0610a0e1
    bl       sub_020227EC             @ 02020EAC 4e0600eb
    mov      r4, r0                   @ 02020EB0 0040a0e1
    mov      r6, r1                   @ 02020EB4 0160a0e1
    orr      r8, r4, #0               @ 02020EB8 008084e3
    rsbs     r2, r8, #0               @ 02020EBC 002078e2
    orr      r3, r6, #0x100000        @ 02020EC0 013686e3
    rsc      r1, r3, #0               @ 02020EC4 0010e3e2
    mov      r0, #0                   @ 02020EC8 0000a0e3
    and      r3, r3, r1               @ 02020ECC 013003e0
    sub      r1, r0, #1               @ 02020ED0 011040e2
    and      r8, r8, r2               @ 02020ED4 028008e0
    mov      r2, r1                   @ 02020ED8 0120a0e1
    adds     r0, r8, r1               @ 02020EDC 010098e0
    adc      r1, r3, r2               @ 02020EE0 0210a3e0
    str      r4, [sp]                 @ 02020EE4 00408de5
    str      r6, [sp, #4]             @ 02020EE8 04608de5
    bl       sub_0201C3C0             @ 02020EEC 33edffeb
    ldr      r1, [sp, #8]             @ 02020EF0 08109de5
    rsb      sb, r0, #0x35            @ 02020EF4 359060e2
    add      r8, sp, #0xc             @ 02020EF8 0c808de2
    sub      r1, r1, sb               @ 02020EFC 091041e0
    mov      r0, r8                   @ 02020F00 0800a0e1
    bl       sub_020205EC             @ 02020F04 b8fdffeb
    mov      r0, r4                   @ 02020F08 0400a0e1
    mov      r1, r6                   @ 02020F0C 0610a0e1
    mov      r2, sb                   @ 02020F10 0920a0e1
    bl       sub_020228AC             @ 02020F14 640600eb
    bl       sub_020243CC             @ 02020F18 2b0d00eb
    mov      r2, r1                   @ 02020F1C 0120a0e1
    add      r4, sp, #0x32            @ 02020F20 32408de2
    mov      r1, r0                   @ 02020F24 0010a0e1
    mov      r0, r4                   @ 02020F28 0400a0e1
    bl       sub_0202030C             @ 02020F2C f6fcffeb
    mov      r1, r4                   @ 02020F30 0410a0e1
    mov      r2, r8                   @ 02020F34 0820a0e1
    mov      r0, r7                   @ 02020F38 0700a0e1
    bl       sub_020203D0             @ 02020F3C 23fdffeb
    strb     r5, [r7]                 @ 02020F40 0050c7e5
    add      sp, sp, #0x58            @ 02020F44 58d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02020F48 f883bde8

@ ======================================================================
@ sub_02020F4C  [arm]  addr=0x02020F4C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020DCC, sub_020202CC
@   - Called from 2 known site(s)
@ ======================================================================
sub_02020F4C:
    .arm
    push     {r3, r4, r5, lr}         @ 02020F4C 38402de9
    mov      r4, r3                   @ 02020F50 0340a0e1
    ldrsh    r5, [r0, #2]             @ 02020F54 f250d0e1
    mov      r0, r4                   @ 02020F58 0400a0e1
    bl       sub_02020DCC             @ 02020F5C 9affffeb
    ldrb     r0, [r4, #5]             @ 02020F60 0500d4e5
    cmp      r0, #9                   @ 02020F64 090050e3
    pophi    {r3, r4, r5, pc}         @ 02020F68 3880bd88
    cmp      r5, #0x20                @ 02020F6C 200055e3
    movgt    r5, #0x20                @ 02020F70 2050a0c3
    mov      r0, r4                   @ 02020F74 0400a0e1
    mov      r1, r5                   @ 02020F78 0510a0e1
    bl       sub_020202CC             @ 02020F7C d2fcffeb
    ldrb     r0, [r4, #4]             @ 02020F80 0400d4e5
    cmp      r0, r5                   @ 02020F84 050050e1
    bge      loc_02020FB0             @ 02020F88 080000aa
    mov      r1, #0                   @ 02020F8C 0010a0e3

@ ======================================================================
@ sub_02020F90  [arm]  addr=0x02020F90 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020F90
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020F90:
    .arm
    ldrb     r2, [r4, #4]             @ 02020F90 0420d4e5
    add      r0, r4, r0               @ 02020F94 000084e0
    add      r2, r2, #1               @ 02020F98 012082e2
    strb     r2, [r4, #4]             @ 02020F9C 0420c4e5
    strb     r1, [r0, #5]             @ 02020FA0 0510c0e5
    ldrb     r0, [r4, #4]             @ 02020FA4 0400d4e5
    cmp      r0, r5                   @ 02020FA8 050050e1
    blt      sub_02020F90             @ 02020FAC f7ffffba
loc_02020FB0:
    ldrsh    r2, [r4, #2]             @ 02020FB0 f220d4e1
    sub      r0, r0, #1               @ 02020FB4 010040e2
    ldrb     r1, [r4, #4]             @ 02020FB8 0410d4e5
    lsl      r0, r0, #0x10            @ 02020FBC 0008a0e1
    sub      r0, r2, r0, asr #16      @ 02020FC0 400842e0
    strh     r0, [r4, #2]             @ 02020FC4 b200c4e1
    cmp      r1, #0                   @ 02020FC8 000051e3
    mov      r2, #0                   @ 02020FCC 0020a0e3
    pople    {r3, r4, r5, pc}         @ 02020FD0 3880bdd8

@ ======================================================================
@ sub_02020FD4  [arm]  addr=0x02020FD4 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02020FD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020FD4:
    .arm
    add      r1, r4, r2               @ 02020FD4 021084e0
    ldrb     r0, [r1, #5]             @ 02020FD8 0500d1e5
    add      r2, r2, #1               @ 02020FDC 012082e2
    add      r0, r0, #0x30            @ 02020FE0 300080e2
    strb     r0, [r1, #5]             @ 02020FE4 0500c1e5
    ldrb     r0, [r4, #4]             @ 02020FE8 0400d4e5
    cmp      r2, r0                   @ 02020FEC 000052e1
    blt      sub_02020FD4             @ 02020FF0 f7ffffba
    pop      {r3, r4, r5, pc}         @ 02020FF4 3880bde8

@ ======================================================================
@ sub_02020FF8  [arm]  addr=0x02020FF8 size=0x138  category=unknown
@   - Contains a loop
@   - Calls: sub_020227A4, strlen_02023C2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02020FF8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02020FF8 f04f2de9
    sub      sp, sp, #0xfc            @ 02020FFC fcd04de2
    mov      r4, r0                   @ 02021000 0040a0e1
    ldrb     r0, [r4, #4]             @ 02021004 0400d4e5
    cmp      r0, #0                   @ 02021008 000050e3
    bne      loc_02021038             @ 0202100C 0900001a
    ldrb     r0, [r4]                 @ 02021010 0000d4e5
    ldr      r3, [pc, #0x5b0]         @ 02021014 b0359fe5
    mov      r2, #0                   @ 02021018 0020a0e3
    cmp      r0, #0                   @ 0202101C 000050e3
    mov      r0, #0                   @ 02021020 0000a0e3
    ldrne    r3, [pc, #0x5a4]         @ 02021024 a4359f15
    mov      r1, r0                   @ 02021028 0010a0e1
    bl       sub_020227A4             @ 0202102C dc0500eb
    add      sp, sp, #0xfc            @ 02021030 fcd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02021034 f08fbde8
loc_02021038:
    ldrb     r0, [r4, #5]             @ 02021038 0500d4e5
    cmp      r0, #0x30                @ 0202103C 300050e3
    beq      loc_02021058             @ 02021040 0400000a
    cmp      r0, #0x49                @ 02021044 490050e3
    beq      loc_02021080             @ 02021048 0c00000a
    cmp      r0, #0x4e                @ 0202104C 4e0050e3
    beq      loc_020210B4             @ 02021050 1700000a
    b        loc_020210F0             @ 02021054 250000ea
loc_02021058:
    ldrb     r0, [r4]                 @ 02021058 0000d4e5
    ldr      r3, [pc, #0x568]         @ 0202105C 68359fe5
    mov      r2, #0                   @ 02021060 0020a0e3
    cmp      r0, #0                   @ 02021064 000050e3
    mov      r0, #0                   @ 02021068 0000a0e3
    ldrne    r3, [pc, #0x55c]         @ 0202106C 5c359f15
    mov      r1, r0                   @ 02021070 0010a0e1
    bl       sub_020227A4             @ 02021074 ca0500eb
    add      sp, sp, #0xfc            @ 02021078 fcd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202107C f08fbde8
loc_02021080:
    ldrb     r0, [r4]                 @ 02021080 0000d4e5
    ldr      r4, [pc, #0x540]         @ 02021084 40459fe5
    mov      r5, #0                   @ 02021088 0050a0e3
    cmp      r0, #0                   @ 0202108C 000050e3
    ldr      r0, [pc, #0x53c]         @ 02021090 3c059fe5 | ptr 0x0214BD9C
    ldrne    r4, [pc, #0x534]         @ 02021094 34459f15
    ldr      r0, [r0]                 @ 02021098 000090e5
    bl       strlen_02023C2C          @ 0202109C e20a00eb
    mov      r2, r5                   @ 020210A0 0520a0e1
    mov      r3, r4                   @ 020210A4 0430a0e1
    bl       sub_020227A4             @ 020210A8 bd0500eb
    add      sp, sp, #0xfc            @ 020210AC fcd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020210B0 f08fbde8
loc_020210B4:
    ldrb     r1, [r4]                 @ 020210B4 0010d4e5
    add      r3, sp, #0x10            @ 020210B8 10308de2
    ldr      r2, [pc, #0x514]         @ 020210BC 14259fe5
    mov      r0, #0                   @ 020210C0 0000a0e3
    cmp      r1, #0                   @ 020210C4 000051e3
    stm      r3, {r0, r2}             @ 020210C8 050083e8
    orrne    r1, r2, #0x80000000      @ 020210CC 02118213
    orrne    r0, r0, r0               @ 020210D0 00008011
    stmne    r3, {r0, r1}             @ 020210D4 03008318
    ldm      r3, {r0, r1}             @ 020210D8 030093e8
    orr      r0, r0, #0               @ 020210DC 000080e3
    orr      r1, r1, #0x80000         @ 020210E0 021781e3
    add      sp, sp, #0xfc            @ 020210E4 fcd08de2
    stm      r3, {r0, r1}             @ 020210E8 030083e8
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020210EC f08fbde8
loc_020210F0:
    add      r3, sp, #0xd6            @ 020210F0 d6308de2
    mov      r5, r4                   @ 020210F4 0450a0e1
    mov      r2, #9                   @ 020210F8 0920a0e3
loc_020210FC:
    ldrh     r0, [r5, #2]             @ 020210FC b200d5e1
    ldrh     r1, [r5], #4             @ 02021100 b410d5e0
    subs     r2, r2, #1               @ 02021104 012052e2
    strh     r0, [r3, #2]             @ 02021108 b200c3e1
    strh     r1, [r3], #4             @ 0202110C b410c3e0
    bne      loc_020210FC             @ 02021110 f9ffff1a
    ldrh     r0, [r5]                 @ 02021114 b000d5e1
    add      r1, sp, #0xdb            @ 02021118 db108de2
    strh     r0, [r3]                 @ 0202111C b000c3e1
    ldrb     r0, [sp, #0xda]          @ 02021120 da00dde5
    add      r5, r1, r0               @ 02021124 005081e0
    cmp      r1, r5                   @ 02021128 050051e1
    bhs      loc_02021144             @ 0202112C 0400002a

@ ======================================================================
@ sub_02021130  [arm]  addr=0x02021130 size=0xAC  category=unknown
@   - References strings: "179769313486231580793728714053034151"
@   - Calls: sub_02021130, sub_02020550, sub_02020A4C, strlen_02023C2C, sub_020227A4, sub_0202371C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02021130:
    .arm
    ldrb     r0, [r1]                 @ 02021130 0000d1e5
    sub      r0, r0, #0x30            @ 02021134 300040e2
    strb     r0, [r1], #1             @ 02021138 0100c1e4
    cmp      r1, r5                   @ 0202113C 050051e1
    blo      sub_02021130             @ 02021140 faffff3a
loc_02021144:
    ldrb     r0, [sp, #0xda]          @ 02021144 da00dde5
    ldrsh    r1, [sp, #0xd8]          @ 02021148 f81ddde1
    add      r6, sp, #0xb0            @ 0202114C b0608de2
    sub      r0, r0, #1               @ 02021150 010040e2
    lsl      r0, r0, #0x10            @ 02021154 0008a0e1
    add      r0, r1, r0, asr #16      @ 02021158 400881e0
    strh     r0, [sp, #0xd8]          @ 0202115C b80dcde1
    ldr      r1, [pc, #0x474]         @ 02021160 74149fe5 | string "179769313486231580793728714053034151"
    mov      r0, r6                   @ 02021164 0600a0e1
    mov      r2, #0x134               @ 02021168 4d2fa0e3
    ldrsh    fp, [sp, #0xd8]          @ 0202116C f8bddde1
    bl       sub_02020550             @ 02021170 f6fcffeb
    add      r1, sp, #0xd6            @ 02021174 d6108de2
    mov      r0, r6                   @ 02021178 0600a0e1
    bl       sub_02020A4C             @ 0202117C 32feffeb
    cmp      r0, #0                   @ 02021180 000050e3
    beq      loc_020211BC             @ 02021184 0c00000a
    ldrb     r0, [r4]                 @ 02021188 0000d4e5
    ldr      r4, [pc, #0x438]         @ 0202118C 38449fe5
    mov      r5, #0                   @ 02021190 0050a0e3
    cmp      r0, #0                   @ 02021194 000050e3
    ldr      r0, [pc, #0x434]         @ 02021198 34049fe5 | ptr 0x0214BD9C
    ldrne    r4, [pc, #0x42c]         @ 0202119C 2c449f15
    ldr      r0, [r0]                 @ 020211A0 000090e5
    bl       strlen_02023C2C          @ 020211A4 a00a00eb
    mov      r2, r5                   @ 020211A8 0520a0e1
    mov      r3, r4                   @ 020211AC 0430a0e1
    bl       sub_020227A4             @ 020211B0 7b0500eb
    add      sp, sp, #0xfc            @ 020211B4 fcd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020211B8 f08fbde8
loc_020211BC:
    add      r1, sp, #0xdb            @ 020211BC db108de2
    ldrb     r0, [r1]                 @ 020211C0 0000d1e5
    add      r8, r1, #1               @ 020211C4 018081e2
    bl       sub_0202371C             @ 020211C8 530900eb
    str      r0, [sp, #8]             @ 020211CC 08008de5
    str      r1, [sp, #0xc]           @ 020211D0 0c108de5
    cmp      r8, r5                   @ 020211D4 050058e1
    bhs      loc_02021294             @ 020211D8 2d00002a

@ ======================================================================
@ sub_020211DC  [arm]  addr=0x020211DC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02021218
@   - Called from 1 known site(s)
@ ======================================================================
sub_020211DC:
    .arm
    sub      r0, r5, r8               @ 020211DC 080045e0
    lsr      r1, r0, #0x1f            @ 020211E0 a01fa0e1
    rsb      r0, r1, r0, lsl #29      @ 020211E4 800e61e0
    adds     r7, r1, r0, ror #29      @ 020211E8 e07e91e0
    moveq    r7, #8                   @ 020211EC 0870a003
    mov      r6, #0                   @ 020211F0 0060a0e3
    mov      r2, #0                   @ 020211F4 0020a0e3
    cmp      r7, #0                   @ 020211F8 000057e3
    ble      sub_02021218             @ 020211FC 050000da
    mov      r0, #0xa                 @ 02021200 0a00a0e3

@ ======================================================================
@ sub_02021204  [arm]  addr=0x02021204 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02021204
@   - Called from 1 known site(s)
@ ======================================================================
sub_02021204:
    .arm
    ldrb     r1, [r8], #1             @ 02021204 0110d8e4
    add      r2, r2, #1               @ 02021208 012082e2
    cmp      r2, r7                   @ 0202120C 070052e1
    mla      r6, r0, r6, r1           @ 02021210 901626e0
    blt      sub_02021204             @ 02021214 faffffba

@ ======================================================================
@ sub_02021218  [arm]  addr=0x02021218 size=0x3D4  category=unknown
@   - Contains a loop
@   - Calls: sub_02023274, sub_0202371C, sub_02022B90, sub_02023930, sub_020211DC, sub_020236DC, thunk_02022B0C, sub_0202513C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02021218:
    .arm
    ldr      r0, [pc, #0x3c0]         @ 02021218 c0039fe5 | ptr 0x0214C004
    ldr      r1, [sp, #0xc]           @ 0202121C 0c109de5
    add      r3, r0, r7, lsl #3       @ 02021220 873180e0
    ldr      r2, [r3, #-8]            @ 02021224 082013e5
    ldr      r0, [sp, #8]             @ 02021228 08009de5
    ldr      r3, [r3, #-4]            @ 0202122C 043013e5
    bl       sub_02023274             @ 02021230 0f0800eb
    mov      r4, r0                   @ 02021234 0040a0e1
    mov      sb, r1                   @ 02021238 0190a0e1
    mov      r0, r6                   @ 0202123C 0600a0e1
    bl       sub_0202371C             @ 02021240 350900eb
    mov      r2, r0                   @ 02021244 0020a0e1
    mov      r3, r1                   @ 02021248 0130a0e1
    mov      r0, r4                   @ 0202124C 0400a0e1
    mov      r1, sb                   @ 02021250 0910a0e1
    bl       sub_02022B90             @ 02021254 4d0600eb
    cmp      r6, #0                   @ 02021258 000056e3
    mov      r6, r0                   @ 0202125C 0060a0e1
    mov      sl, r1                   @ 02021260 01a0a0e1
    beq      loc_02021280             @ 02021264 0500000a
    mov      r0, r4                   @ 02021268 0400a0e1
    mov      r1, sb                   @ 0202126C 0910a0e1
    mov      r2, r6                   @ 02021270 0620a0e1
    mov      r3, sl                   @ 02021274 0a30a0e1
    bl       sub_02023930             @ 02021278 ac0900eb
    beq      loc_02021294             @ 0202127C 0400000a
loc_02021280:
    str      r6, [sp, #8]             @ 02021280 08608de5
    str      sl, [sp, #0xc]           @ 02021284 0ca08de5
    cmp      r8, r5                   @ 02021288 050058e1
    sub      fp, fp, r7               @ 0202128C 07b04be0
    blo      sub_020211DC             @ 02021290 d1ffff3a
loc_02021294:
    cmp      fp, #0                   @ 02021294 00005be3
    add      r7, sp, #0x8a            @ 02021298 8a708de2
    add      r4, sp, #0xd6            @ 0202129C d6408de2
    bge      loc_020212D8             @ 020212A0 0c0000aa
    rsb      r0, fp, #0               @ 020212A4 00006be2
    bl       sub_020236DC             @ 020212A8 0b0900eb
    mov      r3, r1                   @ 020212AC 0130a0e1
    mov      r2, r0                   @ 020212B0 0020a0e1
    ldr      r1, [pc, #0x328]         @ 020212B4 28139fe5
    mov      r0, #0                   @ 020212B8 0000a0e3
    bl       thunk_02022B0C           @ 020212BC 120600eb
    mov      r2, r0                   @ 020212C0 0020a0e1
    mov      r3, r1                   @ 020212C4 0130a0e1
    ldr      r0, [sp, #8]             @ 020212C8 08009de5
    ldr      r1, [sp, #0xc]           @ 020212CC 0c109de5
    bl       sub_0202513C             @ 020212D0 990f00eb
    b        loc_02021308             @ 020212D4 0b0000ea
loc_020212D8:
    mov      r0, fp                   @ 020212D8 0b00a0e1
    bl       sub_020236DC             @ 020212DC fe0800eb
    mov      r3, r1                   @ 020212E0 0130a0e1
    mov      r2, r0                   @ 020212E4 0020a0e1
    ldr      r1, [pc, #0x2f4]         @ 020212E8 f4129fe5
    mov      r0, #0                   @ 020212EC 0000a0e3
    bl       thunk_02022B0C           @ 020212F0 050600eb
    mov      r2, r0                   @ 020212F4 0020a0e1
    mov      r3, r1                   @ 020212F8 0130a0e1
    ldr      r0, [sp, #8]             @ 020212FC 08009de5
    ldr      r1, [sp, #0xc]           @ 02021300 0c109de5
    bl       sub_02023274             @ 02021304 da0700eb
loc_02021308:
    str      r0, [sp, #8]             @ 02021308 08008de5
    str      r1, [sp, #0xc]           @ 0202130C 0c108de5
    ldr      r0, [sp, #8]             @ 02021310 08009de5
    ldr      r1, [sp, #0xc]           @ 02021314 0c109de5
    mov      r2, fp                   @ 02021318 0b20a0e1
    bl       sub_020228AC             @ 0202131C 620500eb
    str      r0, [sp, #8]             @ 02021320 08008de5
    str      r1, [sp, #0xc]           @ 02021324 0c108de5
    bl       sub_0201C470             @ 02021328 50ecffeb
    cmp      r0, #2                   @ 0202132C 020050e3
    ldreq    r1, [pc, #0x2b0]         @ 02021330 b0129f05
    mvneq    r0, #0                   @ 02021334 0000e003
    streq    r0, [sp, #8]             @ 02021338 08008d05
    streq    r1, [sp, #0xc]           @ 0202133C 0c108d05
    ldr      r1, [sp, #8]             @ 02021340 08109de5
    ldr      r2, [sp, #0xc]           @ 02021344 0c209de5
    mov      r0, r7                   @ 02021348 0700a0e1
    add      r5, sp, #0               @ 0202134C 00508de2
    mov      r6, #0                   @ 02021350 0060a0e3
    bl       sub_02020DCC             @ 02021354 9cfeffeb
    mov      r0, r7                   @ 02021358 0700a0e1
    mov      r1, r4                   @ 0202135C 0410a0e1
    bl       sub_0202096C             @ 02021360 81fdffeb
    cmp      r0, #0                   @ 02021364 000050e3
    bne      loc_02021594             @ 02021368 8900001a
    mov      r0, r7                   @ 0202136C 0700a0e1
    mov      r1, r4                   @ 02021370 0410a0e1
    bl       sub_02020A4C             @ 02021374 b4fdffeb
    cmp      r0, #0                   @ 02021378 000050e3
    ldr      r0, [sp, #8]             @ 0202137C 08009de5
    ldr      r1, [sp, #0xc]           @ 02021380 0c109de5
    movne    r6, #1                   @ 02021384 0160a013
    mov      r7, #1                   @ 02021388 0170a0e3
    cmp      r6, #0                   @ 0202138C 000056e3
    str      r0, [sp]                 @ 02021390 00008de5
    str      r1, [sp, #4]             @ 02021394 04108de5
    movne    r7, #0                   @ 02021398 0070a013
    add      sb, sp, #0xd6            @ 0202139C d6908de2
    add      r4, sp, #0x64            @ 020213A0 64408de2
    mov      r8, #0                   @ 020213A4 0080a0e3
loc_020213A8:
    cmp      r7, #0                   @ 020213A8 000057e3
    ldm      r5, {r0, r1}             @ 020213AC 030095e8
    bne      loc_020213D0             @ 020213B0 0600001a
    adds     r0, r0, #1               @ 020213B4 010090e2
    adc      r1, r1, #0               @ 020213B8 0010a1e2
    stm      r5, {r0, r1}             @ 020213BC 030085e8
    bl       sub_0201C470             @ 020213C0 2aecffeb
    cmp      r0, #2                   @ 020213C4 020050e3
    beq      loc_02021594             @ 020213C8 7100000a
    b        loc_020213DC             @ 020213CC 020000ea
loc_020213D0:
    subs     r0, r0, #1               @ 020213D0 010050e2
    sbc      r1, r1, #0               @ 020213D4 0010c1e2
    stm      r5, {r0, r1}             @ 020213D8 030085e8
loc_020213DC:
    ldr      r1, [sp]                 @ 020213DC 00109de5
    ldr      r2, [sp, #4]             @ 020213E0 04209de5
    mov      r0, r4                   @ 020213E4 0400a0e1
    bl       sub_02020DCC             @ 020213E8 77feffeb
    cmp      r6, #0                   @ 020213EC 000056e3
    beq      loc_02021408             @ 020213F0 0400000a
    add      r1, sp, #0xd6            @ 020213F4 d6108de2
    mov      r0, r4                   @ 020213F8 0400a0e1
    bl       sub_02020A4C             @ 020213FC 92fdffeb
    cmp      r0, #0                   @ 02021400 000050e3
    beq      loc_0202150C             @ 02021404 4000000a
loc_02021408:
    cmp      r6, #0                   @ 02021408 000056e3
    bne      loc_020214CC             @ 0202140C 2e00001a
    add      r0, sp, #0xd6            @ 02021410 d6008de2
    add      r1, sp, #0x64            @ 02021414 64108de2
    bl       sub_02020A4C             @ 02021418 8bfdffeb
    cmp      r0, #0                   @ 0202141C 000050e3
    bne      loc_020214CC             @ 02021420 2900001a
    add      r3, sp, #0x8a            @ 02021424 8a308de2
    add      r5, sp, #0x3e            @ 02021428 3e508de2
    mov      r2, #9                   @ 0202142C 0920a0e3
loc_02021430:
    ldrh     r0, [r3, #2]             @ 02021430 b200d3e1
    ldrh     r1, [r3], #4             @ 02021434 b410d3e0
    subs     r2, r2, #1               @ 02021438 012052e2
    strh     r0, [r5, #2]             @ 0202143C b200c5e1
    strh     r1, [r5], #4             @ 02021440 b410c5e0
    bne      loc_02021430             @ 02021444 f9ffff1a
    ldrh     r0, [r3]                 @ 02021448 b000d3e1
    add      r3, sp, #0x64            @ 0202144C 64308de2
    add      r4, sp, #0x8a            @ 02021450 8a408de2
    strh     r0, [r5]                 @ 02021454 b000c5e1
    mov      r2, #9                   @ 02021458 0920a0e3
loc_0202145C:
    ldrh     r0, [r3, #2]             @ 0202145C b200d3e1
    ldrh     r1, [r3], #4             @ 02021460 b410d3e0
    subs     r2, r2, #1               @ 02021464 012052e2
    strh     r0, [r4, #2]             @ 02021468 b200c4e1
    strh     r1, [r4], #4             @ 0202146C b410c4e0
    bne      loc_0202145C             @ 02021470 f9ffff1a
    ldrh     r0, [r3]                 @ 02021474 b000d3e1
    add      r3, sp, #0x3e            @ 02021478 3e308de2
    add      r5, sp, #0x64            @ 0202147C 64508de2
    strh     r0, [r4]                 @ 02021480 b000c4e1
    mov      r2, #9                   @ 02021484 0920a0e3
loc_02021488:
    ldrh     r0, [r3, #2]             @ 02021488 b200d3e1
    ldrh     r1, [r3], #4             @ 0202148C b410d3e0
    subs     r2, r2, #1               @ 02021490 012052e2
    strh     r0, [r5, #2]             @ 02021494 b200c5e1
    strh     r1, [r5], #4             @ 02021498 b410c5e0
    bne      loc_02021488             @ 0202149C f9ffff1a
    ldrh     r4, [r3]                 @ 020214A0 b040d3e1
    ldr      r2, [sp, #8]             @ 020214A4 08209de5
    ldr      r0, [sp]                 @ 020214A8 00009de5
    ldr      r3, [sp, #0xc]           @ 020214AC 0c309de5
    ldr      r1, [sp, #4]             @ 020214B0 04109de5
    strh     r4, [r5]                 @ 020214B4 b040c5e1
    str      r0, [sp, #8]             @ 020214B8 08008de5
    str      r1, [sp, #0xc]           @ 020214BC 0c108de5
    str      r2, [sp]                 @ 020214C0 00208de5
    str      r3, [sp, #4]             @ 020214C4 04308de5
    b        loc_0202150C             @ 020214C8 0f0000ea
loc_020214CC:
    add      sl, sp, #0x64            @ 020214CC 64a08de2
    add      r3, sp, #0x8a            @ 020214D0 8a308de2
    mov      r2, #9                   @ 020214D4 0920a0e3
loc_020214D8:
    ldrh     r0, [sl, #2]             @ 020214D8 b200dae1
    ldrh     r1, [sl], #4             @ 020214DC b410dae0
    subs     r2, r2, #1               @ 020214E0 012052e2
    strh     r0, [r3, #2]             @ 020214E4 b200c3e1
    strh     r1, [r3], #4             @ 020214E8 b410c3e0
    bne      loc_020214D8             @ 020214EC f9ffff1a
    ldrh     r2, [sl]                 @ 020214F0 b020dae1
    ldr      r0, [sp]                 @ 020214F4 00009de5
    ldr      r1, [sp, #4]             @ 020214F8 04109de5
    strh     r2, [r3]                 @ 020214FC b020c3e1
    str      r0, [sp, #8]             @ 02021500 08008de5
    str      r1, [sp, #0xc]           @ 02021504 0c108de5
    b        loc_020213A8             @ 02021508 a6ffffea
loc_0202150C:
    add      r5, sp, #0x3e            @ 0202150C 3e508de2
    add      r2, sp, #0x8a            @ 02021510 8a208de2
    mov      r0, r5                   @ 02021514 0500a0e1
    mov      r1, sb                   @ 02021518 0910a0e1
    bl       memcpy_02020B2C          @ 0202151C 82fdffeb
    add      r4, sp, #0x18            @ 02021520 18408de2
    add      r1, sp, #0x64            @ 02021524 64108de2
    mov      r0, r4                   @ 02021528 0400a0e1
    mov      r2, sb                   @ 0202152C 0920a0e1
    bl       memcpy_02020B2C          @ 02021530 7dfdffeb
    mov      r0, r5                   @ 02021534 0500a0e1
    mov      r1, r4                   @ 02021538 0410a0e1
    bl       sub_0202096C             @ 0202153C 0afdffeb
    cmp      r0, #0                   @ 02021540 000050e3
    beq      loc_02021574             @ 02021544 0a00000a
    ldr      r0, [sp, #8]             @ 02021548 08009de5
    ldr      r1, [sp, #0xc]           @ 0202154C 0c109de5
    and      r0, r0, #1               @ 02021550 010000e2
    and      r1, r1, r8               @ 02021554 081001e0
    cmp      r1, r8                   @ 02021558 080051e1
    cmpeq    r0, r8                   @ 0202155C 08005001
    ldrne    r0, [sp]                 @ 02021560 00009d15
    ldrne    r1, [sp, #4]             @ 02021564 04109d15
    strne    r0, [sp, #8]             @ 02021568 08008d15
    strne    r1, [sp, #0xc]           @ 0202156C 0c108d15
    b        loc_02021594             @ 02021570 070000ea
loc_02021574:
    mov      r0, r5                   @ 02021574 0500a0e1
    mov      r1, r4                   @ 02021578 0410a0e1
    bl       sub_02020A4C             @ 0202157C 32fdffeb
    cmp      r0, #0                   @ 02021580 000050e3
    ldreq    r0, [sp]                 @ 02021584 00009d05
    ldreq    r1, [sp, #4]             @ 02021588 04109d05
    streq    r0, [sp, #8]             @ 0202158C 08008d05
    streq    r1, [sp, #0xc]           @ 02021590 0c108d05
loc_02021594:
    ldrb     r0, [sp, #0xd6]          @ 02021594 d600dde5
    cmp      r0, #0                   @ 02021598 000050e3
    beq      loc_020215BC             @ 0202159C 0600000a
    mov      r0, #0                   @ 020215A0 0000a0e3
    ldr      r2, [sp, #8]             @ 020215A4 08209de5
    ldr      r3, [sp, #0xc]           @ 020215A8 0c309de5
    mov      r1, r0                   @ 020215AC 0010a0e1
    bl       sub_02022EC0             @ 020215B0 420600eb
    str      r0, [sp, #8]             @ 020215B4 08008de5
    str      r1, [sp, #0xc]           @ 020215B8 0c108de5
loc_020215BC:
    ldr      r0, [sp, #8]             @ 020215BC 08009de5
    ldr      r1, [sp, #0xc]           @ 020215C0 0c109de5
    add      sp, sp, #0xfc            @ 020215C4 fcd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020215C8 f08fbde8
    .word    0x3FF00000          @ 020215CC
    .word    0xBFF00000          @ 020215D0
    .word    0x0214BD9C          @ 020215D4
    .word    0x7FF00000          @ 020215D8
    .word    0x0214C118          @ 020215DC | ptr to string "179769313486231580793728714053034151"
    .word    0x0214C004          @ 020215E0
    .word    0x40140000          @ 020215E4
    .word    0x7FEFFFFF          @ 020215E8

@ ======================================================================
@ sub_020215EC  [arm]  addr=0x020215EC size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020227EC, sub_020228AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020215EC:
    .arm
    push     {r3, r4, lr}             @ 020215EC 18402de9
    sub      sp, sp, #4               @ 020215F0 04d04de2
    mov      r4, r2                   @ 020215F4 0240a0e1
    add      r2, sp, #0               @ 020215F8 00208de2
    bl       sub_020227EC             @ 020215FC 7a0400eb
    ldr      r2, [sp]                 @ 02021600 00209de5
    add      r2, r2, r4               @ 02021604 042082e0
    str      r2, [sp]                 @ 02021608 00208de5
    bl       sub_020228AC             @ 0202160C a60400eb
    add      sp, sp, #4               @ 02021610 04d08de2
    pop      {r3, r4, pc}             @ 02021614 1880bde8
    .word    0xE92D000F          @ 02021618

