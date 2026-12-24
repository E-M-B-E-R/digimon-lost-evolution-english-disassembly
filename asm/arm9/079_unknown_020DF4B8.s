@ FILE 079_unknown_020DF4B8.s  addr=0x020DF4B8-0x020E1574  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_020DF4B8  [arm]  addr=0x020DF4B8 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02092E88, sub_020DF50C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF4B8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020DF4B8 f84f2de9
    sub      sp, sp, #0x48            @ 020DF4BC 48d04de2
    ldr      r0, [pc, #0xf0]          @ 020DF4C0 f0009fe5
    bl       sub_02092E88             @ 020DF4C4 6fcefeeb
    ldr      r0, [pc, #0xec]          @ 020DF4C8 ec009fe5
    mov      sl, #0                   @ 020DF4CC 00a0a0e3
    ldr      r0, [r0]                 @ 020DF4D0 000090e5
    mov      r2, sl                   @ 020DF4D4 0a20a0e1
    ldr      r4, [r0, #0x2d8]         @ 020DF4D8 d84290e5
    add      r1, r4, r2, lsl #4       @ 020DF4DC 021284e0
    ldr      r1, [r1, #8]             @ 020DF4E0 081091e5
    cmp      r1, #0                   @ 020DF4E4 000051e3
    blt      sub_020DF50C             @ 020DF4E8 070000ba
    add      r1, r2, #1               @ 020DF4EC 011082e2
    add      r3, sl, #1               @ 020DF4F0 01308ae2
    lsl      r2, r1, #0x10            @ 020DF4F4 0128a0e1
    lsl      r1, r3, #0x10            @ 020DF4F8 0318a0e1
    .thumb
loc_020DF4FC:
    cmp      r0, #0x42                @ 020DF4FC 4228
    b        loc_020DF842             @ 020DF4FE a0e1
    .word    0xE3520008          @ 020DF500
    .word    0xE1A0A841          @ 020DF504
    .word    0xBAFFFFF3          @ 020DF508

@ ======================================================================
@ sub_020DF50C  [arm]  addr=0x020DF50C size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Calls: msg_copy_string_pack1, sub_02092ECC, sub_02092EF8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF50C:
    .arm
    mov      r4, #0x40                @ 020DF50C 4040a0e3
    mov      sb, #0                   @ 020DF510 0090a0e3
    mov      r7, #2                   @ 020DF514 0270a0e3
    mov      lr, #1                   @ 020DF518 01e0a0e3
    ldr      r8, [pc, #0x9c]          @ 020DF51C 9c809fe5 | func pointer
    ldr      r6, [pc, #0x90]          @ 020DF520 90609fe5
    add      r3, r4, #0x19000         @ 020DF524 193a84e2
    mov      r5, #5                   @ 020DF528 0550a0e3
    mov      ip, #3                   @ 020DF52C 03c0a0e3
    mov      fp, #9                   @ 020DF530 09b0a0e3
    add      r1, r0, #0x180           @ 020DF534 061d80e2
    mov      r0, #0x3e                @ 020DF538 3e00a0e3
    mov      r2, #7                   @ 020DF53C 0720a0e3
    str      r8, [sp, #4]             @ 020DF540 04808de5
    str      sb, [sp]                 @ 020DF544 00908de5
    str      sb, [sp, #8]             @ 020DF548 08908de5
    str      sb, [sp, #0x10]          @ 020DF54C 10908de5
    str      r7, [sp, #0x14]          @ 020DF550 14708de5
    strh     r6, [sp, #0x18]          @ 020DF554 b861cde1
    strh     r5, [sp, #0x1a]          @ 020DF558 ba51cde1
    strh     sb, [sp, #0x1c]          @ 020DF55C bc91cde1
    strh     r4, [sp, #0x1e]          @ 020DF560 be41cde1
    strh     lr, [sp, #0x20]          @ 020DF564 b0e2cde1
    strh     sl, [sp, #0x22]          @ 020DF568 b2a2cde1
    strh     lr, [sp, #0x24]          @ 020DF56C b4e2cde1
    strh     sb, [sp, #0x28]          @ 020DF570 b892cde1
    strh     sb, [sp, #0x2a]          @ 020DF574 ba92cde1
    strh     ip, [sp, #0x26]          @ 020DF578 b6c2cde1
    strh     r7, [sp, #0x2c]          @ 020DF57C bc72cde1
    strh     lr, [sp, #0x34]          @ 020DF580 b4e3cde1
    strh     fp, [sp, #0x36]          @ 020DF584 b6b3cde1
    strh     r7, [sp, #0x38]          @ 020DF588 b873cde1
    str      r3, [sp, #0x30]          @ 020DF58C 30308de5
    bl       msg_copy_string_pack1    @ 020DF590 f7afffeb
    ldr      r1, [pc, #0x20]          @ 020DF594 20109fe5
    add      r0, sp, #0               @ 020DF598 00008de2
    ldr      r1, [r1]                 @ 020DF59C 001091e5
    add      r1, r1, #0x180           @ 020DF5A0 061d81e2
    str      r1, [sp, #0x3c]          @ 020DF5A4 3c108de5
    bl       sub_02092ECC             @ 020DF5A8 47cefeeb
    bl       sub_02092EF8             @ 020DF5AC 51cefeeb
    add      sp, sp, #0x48            @ 020DF5B0 48d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DF5B4 f88fbde8
    .word    0x00000203          @ 020DF5B8
    .word    0x0223B3B0          @ 020DF5BC
    .word    0x020DF5C4          @ 020DF5C0 | func pointer -> sub_020DF5C4

@ ======================================================================
@ sub_020DF5C4  [arm]  addr=0x020DF5C4 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0209310C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DF5C4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020DF5C4 f84f2de9
    sub      sp, sp, #0x20            @ 020DF5C8 20d04de2
    add      r0, sp, #0x1c            @ 020DF5CC 1c008de2
    add      r1, sp, #0x1a            @ 020DF5D0 1a108de2
    add      r2, sp, #0x18            @ 020DF5D4 18208de2
    bl       sub_0209310C             @ 020DF5D8 cbcefeeb
    mov      r7, #0                   @ 020DF5DC 0070a0e3
    mov      r6, #0x18                @ 020DF5E0 1860a0e3
    ldr      r5, [pc, #0x374]         @ 020DF5E4 74539fe5
    mov      r4, r7                   @ 020DF5E8 0740a0e1
    mov      sl, r6                   @ 020DF5EC 06a0a0e1

@ ======================================================================
@ sub_020DF5F0  [arm]  addr=0x020DF5F0 size=0x134  category=unknown
@   - Uses multiply instructions
@   - Calls: mi_cpu_fill8, sub_020DF5F0, save_digimon_find_slot, save_digimon_get, sub_02093398, sub_020DF73C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF5F0:
    .arm
    ldr      r0, [r5]                 @ 020DF5F0 000095e5
    smulbb   r8, r7, sl               @ 020DF5F4 870a68e1
    add      r0, r0, #0x1b0           @ 020DF5F8 1b0e80e2
    mov      r1, r4                   @ 020DF5FC 0410a0e1
    mov      r2, r6                   @ 020DF600 0620a0e1
    add      r0, r0, r8               @ 020DF604 080080e0
    mov      sb, #0                   @ 020DF608 0090a0e3
    bl       mi_cpu_fill8             @ 020DF60C 5da2fceb
    ldr      r0, [r5]                 @ 020DF610 000095e5
    mov      r1, r4                   @ 020DF614 0410a0e1
    add      r0, r0, #0x240           @ 020DF618 090d80e2
    mov      r2, r6                   @ 020DF61C 0620a0e1
    add      r0, r0, r8               @ 020DF620 080080e0
    bl       mi_cpu_fill8             @ 020DF624 57a2fceb
    add      r0, r7, #1               @ 020DF628 010087e2
    lsl      r0, r0, #0x10            @ 020DF62C 0008a0e1
    asr      r7, r0, #0x10            @ 020DF630 4078a0e1
    cmp      r7, #6                   @ 020DF634 060057e3
    blt      sub_020DF5F0             @ 020DF638 ecffffba
    ldrsh    r0, [sp, #0x1c]          @ 020DF63C fc01dde1
    mov      r8, #2                   @ 020DF640 0280a0e3
    cmp      r0, #0                   @ 020DF644 000050e3
    addle    sp, sp, #0x20            @ 020DF648 20d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DF64C f88fbdd8
    mvn      r0, #0                   @ 020DF650 0000e0e3
    str      r0, [sp, #4]             @ 020DF654 04008de5
    add      fp, r0, #0x318           @ 020DF658 c6bf80e2
    add      r5, r0, #0x21c           @ 020DF65C 875f80e2
    rsb      r0, r0, #0x11c           @ 020DF660 470f60e2
    str      r0, [sp, #8]             @ 020DF664 08008de5
    ldr      r0, [sp, #4]             @ 020DF668 04009de5
    ldr      r6, [pc, #0x2ec]         @ 020DF66C ec629fe5
    add      r0, r0, #0x318           @ 020DF670 c60f80e2
    str      r0, [sp, #0x10]          @ 020DF674 10008de5
    ldr      r0, [sp, #4]             @ 020DF678 04009de5
    mov      r7, #0x80                @ 020DF67C 8070a0e3
    add      r0, r0, #0x21c           @ 020DF680 870f80e2
    str      r0, [sp, #0xc]           @ 020DF684 0c008de5
    ldr      r0, [pc, #0x2d4]         @ 020DF688 d4029fe5
    sub      r0, r0, #0xfc            @ 020DF68C fc0040e2
    str      r0, [sp, #0x14]          @ 020DF690 14008de5
loc_020DF694:
    ldr      r1, [r6]                 @ 020DF694 001096e5
    ldrsh    r0, [sp, #0x1a]          @ 020DF698 fa01dde1
    ldr      r2, [r1, #0x2d8]         @ 020DF69C d82291e5
    add      r0, r4, r0               @ 020DF6A0 000084e0
    add      r1, r2, r0, lsl #4       @ 020DF6A4 001282e0
    ldr      r2, [r1, #8]             @ 020DF6A8 082091e5
    ldr      r0, [r1]                 @ 020DF6AC 000091e5
    lsl      r2, r2, #0x10            @ 020DF6B0 0228a0e1
    ldr      r1, [r1, #4]             @ 020DF6B4 041091e5
    asr      sl, r2, #0x10            @ 020DF6B8 42a8a0e1
    bl       save_digimon_find_slot   @ 020DF6BC cf39ffeb
    bl       save_digimon_get         @ 020DF6C0 e739ffeb
    add      r0, r0, #0xe             @ 020DF6C4 0e0080e2
    str      r0, [sp]                 @ 020DF6C8 00008de5
    mov      r0, r4                   @ 020DF6CC 0400a0e1
    mov      r1, sb                   @ 020DF6D0 0910a0e1
    mov      r2, #8                   @ 020DF6D4 0820a0e3
    mov      r3, sb                   @ 020DF6D8 0930a0e1
    bl       sub_02093398             @ 020DF6DC 2dcffeeb
    ldr      r0, [pc, #0x280]         @ 020DF6E0 80029fe5 | ptr 0x0215AEA4
    mov      r1, #1                   @ 020DF6E4 0110a0e3
    str      r0, [sp]                 @ 020DF6E8 00008de5
    mov      r0, r4                   @ 020DF6EC 0400a0e1
    mov      r2, #0x40                @ 020DF6F0 4020a0e3
    mov      r3, sb                   @ 020DF6F4 0930a0e1
    bl       sub_02093398             @ 020DF6F8 26cffeeb
    ldr      r1, [r6]                 @ 020DF6FC 001096e5
    add      r0, r1, #0x200           @ 020DF700 020c81e2
    ldrsh    r0, [r0, #0xd6]          @ 020DF704 f60dd0e1
    cmp      r0, #0                   @ 020DF708 000050e3
    bne      loc_020DF8B8             @ 020DF70C 6900001a
    cmp      sl, r5                   @ 020DF710 05005ae1
    blt      sub_020DF73C             @ 020DF714 080000ba
    cmp      sl, fp                   @ 020DF718 0b005ae1
    bgt      sub_020DF73C             @ 020DF71C 060000ca
    mov      r0, sl                   @ 020DF720 0a00a0e1

@ ======================================================================
@ sub_020DF724  [thumb]  addr=0x020DF724 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DF724:
    .thumb
    push     {r2, r3, r4, r5, r7, lr} @ 020DF724 bcb5
    add.w    r0, r0, r0               @ 020DF726 00eb0000
    b        loc_020DFDCE             @ 020DF72A 50e3
    .word    0x0A000000          @ 020DF72C
    .word    0xEA000001          @ 020DF730
    .hword   0x0230              @ 020DF734
loc_020DF736:
    b        loc_020DF278             @ 020DF736 9fe5
    .word    0xEA000003          @ 020DF738

@ ======================================================================
@ sub_020DF73C  [arm]  addr=0x020DF73C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4, sub_02106474, sub_02093398, sub_020DF78C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF73C:
    .arm
    mov      r0, sl                   @ 020DF73C 0a00a0e1
    bl       sub_020AC8E4             @ 020DF740 6734ffeb
    ldrsh    r0, [r0, #4]             @ 020DF744 f400d0e1
    bl       sub_02106474             @ 020DF748 499b00eb
    str      r0, [sp]                 @ 020DF74C 00008de5
    mov      r0, r4                   @ 020DF750 0400a0e1
    mov      r1, r8                   @ 020DF754 0810a0e1
    mov      r2, #0x88                @ 020DF758 8820a0e3
    mov      r3, sb                   @ 020DF75C 0930a0e1
    bl       sub_02093398             @ 020DF760 0ccffeeb
    cmp      sl, #0x18                @ 020DF764 18005ae3
    blt      sub_020DF78C             @ 020DF768 070000ba
    cmp      sl, #0xe1                @ 020DF76C e1005ae3
    bgt      sub_020DF78C             @ 020DF770 050000ca
    mov      r0, sl                   @ 020DF774 0a00a0e1
    bl       sub_020AC8E4             @ 020DF778 5934ffeb
    ldr      r1, [r0, #0xc]           @ 020DF77C 0c1090e5
    mov      r0, r4                   @ 020DF780 0400a0e1
    ldrsh    r1, [r1]                 @ 020DF784 f010d1e1
loc_020DF788:
    b        loc_020DF874             @ 020DF788 390000ea

@ ======================================================================
@ sub_020DF78C  [arm]  addr=0x020DF78C size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DF7A8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF78C:
    .arm
    cmp      sl, #0                   @ 020DF78C 00005ae3
    blt      sub_020DF7A8             @ 020DF790 040000ba
    cmp      sl, #0x17                @ 020DF794 17005ae3
    bgt      sub_020DF7A8             @ 020DF798 020000ca
    mov      r0, r4                   @ 020DF79C 0400a0e1
    mov      r1, #0xb                 @ 020DF7A0 0b10a0e3
    b        loc_020DF788             @ 020DF7A4 f7ffffea

@ ======================================================================
@ sub_020DF7A8  [arm]  addr=0x020DF7A8 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DF7C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF7A8:
    .arm
    cmp      sl, #0xe2                @ 020DF7A8 e2005ae3
    blt      sub_020DF7C8             @ 020DF7AC 050000ba
    ldr      r0, [sp, #8]             @ 020DF7B0 08009de5
    cmp      sl, r0                   @ 020DF7B4 00005ae1
    bgt      sub_020DF7C8             @ 020DF7B8 020000ca
    mov      r0, r4                   @ 020DF7BC 0400a0e1
    mov      r1, #0xc                 @ 020DF7C0 0c10a0e3
    b        loc_020DF788             @ 020DF7C4 efffffea

@ ======================================================================
@ sub_020DF7C8  [arm]  addr=0x020DF7C8 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DF82C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF7C8:
    .arm
    ldr      r0, [sp, #0xc]           @ 020DF7C8 0c009de5
    cmp      sl, r0                   @ 020DF7CC 00005ae1
    blt      sub_020DF82C             @ 020DF7D0 150000ba
    ldr      r0, [sp, #0x10]          @ 020DF7D4 10009de5
    cmp      sl, r0                   @ 020DF7D8 00005ae1
    bgt      sub_020DF82C             @ 020DF7DC 120000ca
    mov      r0, sl                   @ 020DF7E0 0a00a0e1

@ ======================================================================
@ thunk_020DF7E4  [thumb]  addr=0x020DF7E4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020DF7E4:
    .thumb
    push     {r2, r3, r7, lr}         @ 020DF7E4 8cb5
    add.w    r0, r0, r0               @ 020DF7E6 00eb0000
    b        loc_020DFE8E             @ 020DF7EA 50e3
    .word    0x0A00000D          @ 020DF7EC
    .word    0xE1A0000A          @ 020DF7F0

@ ======================================================================
@ thunk_020DF7F4  [thumb]  addr=0x020DF7F4 size=0x1C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020DF7F4:
    .thumb
    push     {r0, r2, r3, r6, r7, lr} @ 020DF7F4 cdb5
    add.w    r0, r0, r0               @ 020DF7F6 00eb0000
    b        loc_020DFE9E             @ 020DF7FA 50e3
    .word    0xAA000002          @ 020DF7FC
    .word    0xE1A00004          @ 020DF800
    .word    0xE3A0101C          @ 020DF804
    .word    0xEA000019          @ 020DF808
    .word    0xE1A0000A          @ 020DF80C

@ ======================================================================
@ thunk_020DF810  [thumb]  addr=0x020DF810 size=0x1C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020DF810:
    .thumb
    push     {r1, r2, r6, r7, lr}     @ 020DF810 c6b5
    add.w    r0, r0, r3, lsr #32      @ 020DF812 00eb1300
loc_020DF816:
    b        loc_020DFD1A             @ 020DF816 80e2
    .word    0xE1A00800          @ 020DF818
    .word    0xE1A01840          @ 020DF81C
    .word    0xE1A00004          @ 020DF820
    .word    0xEA000012          @ 020DF824
    .word    0xEA00000F          @ 020DF828

@ ======================================================================
@ sub_020DF82C  [arm]  addr=0x020DF82C size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DF878
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF82C:
    .arm
    ldr      r0, [sp, #0x14]          @ 020DF82C 14009de5
    cmp      sl, r0                   @ 020DF830 00005ae1
    blt      sub_020DF878             @ 020DF834 0f0000ba
    ldr      r0, [pc, #0x124]         @ 020DF838 24019fe5
    cmp      sl, r0                   @ 020DF83C 00005ae1
    bgt      sub_020DF878             @ 020DF840 0c0000ca
    mov      r0, sl                   @ 020DF844 0a00a0e1

@ ======================================================================
@ thunk_020DF848  [thumb]  addr=0x020DF848 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020DF848:
    .thumb
    push     {r0, r1, r4, r5, r6, lr} @ 020DF848 73b5
    add.w    r0, r0, r0               @ 020DF84A 00eb0000
    b        loc_020DFEF2             @ 020DF84E 50e3
    .word    0x0A000005          @ 020DF850
    .word    0xE1A0000A          @ 020DF854

@ ======================================================================
@ sub_020DF858  [thumb]  addr=0x020DF858 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0209320C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DF858:
    .thumb
    push     {r2, r4, r5, r7, lr}     @ 020DF858 b4b5
    add.w    r0, r0, r0               @ 020DF85A 00eb0000
    b        loc_020DFF02             @ 020DF85E 50e3
    .word    0xAA000000          @ 020DF860
    .word    0xEAFFFFE5          @ 020DF864
    .word    0xEAFFFFE7          @ 020DF868
    .word    0xE1A00004          @ 020DF86C
    .word    0xE3A0101D          @ 020DF870
    .arm
loc_020DF874:
    bl       thunk_0209320C           @ 020DF874 64cefeeb

@ ======================================================================
@ sub_020DF878  [arm]  addr=0x020DF878 size=0xF8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0209327C, sub_02093938, sub_020A51B8, sub_02093398
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF878:
    .arm
    mov      r0, sb                   @ 020DF878 0900a0e1
    mov      r1, r7                   @ 020DF87C 0710a0e1
    bl       sub_0209327C             @ 020DF880 7dcefeeb
    mov      r0, #1                   @ 020DF884 0100a0e3
    mov      r1, r7                   @ 020DF888 0710a0e1
    bl       sub_0209327C             @ 020DF88C 7acefeeb
    mov      r0, r8                   @ 020DF890 0800a0e1
    mov      r1, r7                   @ 020DF894 0710a0e1
    bl       sub_0209327C             @ 020DF898 77cefeeb
    mov      r0, #0x40                @ 020DF89C 4000a0e3
    mov      r1, #1                   @ 020DF8A0 0110a0e3
    bl       sub_02093938             @ 020DF8A4 23d0feeb
    mov      r0, r7                   @ 020DF8A8 0700a0e1
    mov      r1, sb                   @ 020DF8AC 0910a0e1
    bl       sub_02093938             @ 020DF8B0 20d0feeb
    b        loc_020DF940             @ 020DF8B4 210000ea
loc_020DF8B8:
    mov      r0, #0x18                @ 020DF8B8 1800a0e3
    smulbb   sl, r4, r0               @ 020DF8BC 84006ae1
    str      r0, [sp]                 @ 020DF8C0 00008de5
    ldr      r0, [r1, #0x2d8]         @ 020DF8C4 d80291e5
    add      r1, r1, #0x1b0           @ 020DF8C8 1b1e81e2
    add      r3, r1, sl               @ 020DF8CC 0a3081e0
    ldrsh    r1, [sp, #0x1a]          @ 020DF8D0 fa11dde1
    mov      r2, #5                   @ 020DF8D4 0520a0e3
    add      r1, r4, r1               @ 020DF8D8 011084e0
    add      r0, r0, r1, lsl #4       @ 020DF8DC 010280e0
    ldr      r0, [r0, #0xc]           @ 020DF8E0 0c0090e5
    asr      r1, r0, #0x1f            @ 020DF8E4 c01fa0e1
    bl       sub_020A51B8             @ 020DF8E8 3216ffeb
    ldr      r1, [r6]                 @ 020DF8EC 001096e5
    mov      r0, r4                   @ 020DF8F0 0400a0e1
    add      r1, r1, #0x1b0           @ 020DF8F4 1b1e81e2
    add      r1, r1, sl               @ 020DF8F8 0a1081e0
    str      r1, [sp]                 @ 020DF8FC 00108de5
    mov      r1, r8                   @ 020DF900 0810a0e1
    mov      r2, #0xa8                @ 020DF904 a820a0e3
    mov      r3, sb                   @ 020DF908 0930a0e1
    bl       sub_02093398             @ 020DF90C a1cefeeb
    .thumb
loc_020DF910:
    asrs     r4, r0, #0x20            @ 020DF910 0410
    b        loc_020DF450             @ 020DF912 9de5
    .word    0xE1A00004          @ 020DF914
    .word    0xEBFECE3B          @ 020DF918
    .word    0xE3A00080          @ 020DF91C
    .word    0xE3A010B8          @ 020DF920
    .word    0xEBFECF90          @ 020DF924
    .word    0xE3A00040          @ 020DF928
    .word    0xE1A01009          @ 020DF92C
    .word    0xEBFED000          @ 020DF930
    .word    0xE3A00080          @ 020DF934
    .word    0xE3A01001          @ 020DF938
    .word    0xEBFECFFD          @ 020DF93C
    .arm
loc_020DF940:
    add      r0, r4, #1               @ 020DF940 010084e2
    lsl      r0, r0, #0x10            @ 020DF944 0008a0e1
    asr      r4, r0, #0x10            @ 020DF948 4048a0e1
    ldrsh    r1, [sp, #0x1c]          @ 020DF94C fc11dde1
    cmp      r1, r0, asr #16          @ 020DF950 400851e1
    bgt      loc_020DF694             @ 020DF954 4effffca
    add      sp, sp, #0x20            @ 020DF958 20d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DF95C f88fbde8
    .word    0x0223B3B0          @ 020DF960
    .word    0x0000021A          @ 020DF964
    .word    0x0215AEA4          @ 020DF968
    .word    0x0215AEA8          @ 020DF96C

@ ======================================================================
@ thunk_020DF970  [thumb]  addr=0x020DF970 size=0x48  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020DF970:
    .thumb
    ands     r0, r1                   @ 020DF970 0840
    push.w   {r3, r4}                 @ 020DF972 2de91800
    b        loc_020E001A             @ 020DF976 50e3
    .word    0xBA000004          @ 020DF978
    .word    0xE35000E1          @ 020DF97C
    .word    0xCA000002          @ 020DF980
    .word    0xE3A01003          @ 020DF984
    .word    0xEBFEC3A8          @ 020DF988
    .word    0xE8BD8008          @ 020DF98C
    .word    0xE3500000          @ 020DF990
    .word    0xBA000004          @ 020DF994
    .word    0xE3500017          @ 020DF998
    .word    0xCA000002          @ 020DF99C
    .word    0xE3A01003          @ 020DF9A0
    .word    0xEBFEC54B          @ 020DF9A4
    .word    0xE8BD8008          @ 020DF9A8
    .word    0xE3A01003          @ 020DF9AC
    .word    0xEBFEC7A2          @ 020DF9B0
    .word    0xE8BD8008          @ 020DF9B4

@ ======================================================================
@ sub_020DF9B8  [arm]  addr=0x020DF9B8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02092E88
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF9B8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020DF9B8 f84f2de9
    sub      sp, sp, #0x48            @ 020DF9BC 48d04de2
    ldr      r0, [pc, #0xf0]          @ 020DF9C0 f0009fe5
    bl       sub_02092E88             @ 020DF9C4 2fcdfeeb
    ldr      r0, [pc, #0xec]          @ 020DF9C8 ec009fe5
    mov      sl, #0                   @ 020DF9CC 00a0a0e3
    ldr      r0, [r0]                 @ 020DF9D0 000090e5
    mov      r2, sl                   @ 020DF9D4 0a20a0e1
    ldr      r4, [r0, #0x2d8]         @ 020DF9D8 d84290e5

@ ======================================================================
@ sub_020DF9DC  [arm]  addr=0x020DF9DC size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DFA0C, sub_020DF9DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF9DC:
    .arm
    add      r1, r4, r2, lsl #4       @ 020DF9DC 021284e0
    ldrsh    r1, [r1, #0x88]          @ 020DF9E0 f818d1e1
    cmp      r1, #0                   @ 020DF9E4 000051e3
    blt      sub_020DFA0C             @ 020DF9E8 070000ba
    add      r1, r2, #1               @ 020DF9EC 011082e2
    add      r3, sl, #1               @ 020DF9F0 01308ae2
    lsl      r2, r1, #0x10            @ 020DF9F4 0128a0e1
    lsl      r1, r3, #0x10            @ 020DF9F8 0318a0e1
    asr      r2, r2, #0x10            @ 020DF9FC 4228a0e1
    cmp      r2, #8                   @ 020DFA00 080052e3
    asr      sl, r1, #0x10            @ 020DFA04 41a8a0e1
    blt      sub_020DF9DC             @ 020DFA08 f3ffffba

@ ======================================================================
@ sub_020DFA0C  [arm]  addr=0x020DFA0C size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: msg_copy_string_pack1, sub_02092ECC, sub_02092EF8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DFA0C:
    .arm
    ldr      r8, [pc, #0xac]          @ 020DFA0C ac809fe5 | func pointer
    mov      sb, #0                   @ 020DFA10 0090a0e3
    mov      lr, #1                   @ 020DFA14 01e0a0e3
    mov      r7, #2                   @ 020DFA18 0270a0e3
    mov      r5, #5                   @ 020DFA1C 0550a0e3
    ldr      r6, [pc, #0x90]          @ 020DFA20 90609fe5
    ldr      fp, [pc, #0x98]          @ 020DFA24 98b09fe5
    mov      r4, #0x40                @ 020DFA28 4040a0e3
    mov      ip, #3                   @ 020DFA2C 03c0a0e3
    mov      r3, #9                   @ 020DFA30 0930a0e3
    add      r1, r0, #0x180           @ 020DFA34 061d80e2
    mov      r0, #0x3d                @ 020DFA38 3d00a0e3
    mov      r2, #7                   @ 020DFA3C 0720a0e3
    str      r8, [sp, #4]             @ 020DFA40 04808de5
    str      sb, [sp]                 @ 020DFA44 00908de5
    str      sb, [sp, #8]             @ 020DFA48 08908de5
    str      sb, [sp, #0x10]          @ 020DFA4C 10908de5
    str      r7, [sp, #0x14]          @ 020DFA50 14708de5
    strh     r6, [sp, #0x18]          @ 020DFA54 b861cde1
    strh     r5, [sp, #0x1a]          @ 020DFA58 ba51cde1
    strh     sb, [sp, #0x1c]          @ 020DFA5C bc91cde1
    strh     r4, [sp, #0x1e]          @ 020DFA60 be41cde1
    strh     lr, [sp, #0x20]          @ 020DFA64 b0e2cde1
    strh     sl, [sp, #0x22]          @ 020DFA68 b2a2cde1
    strh     lr, [sp, #0x24]          @ 020DFA6C b4e2cde1
    strh     sb, [sp, #0x28]          @ 020DFA70 b892cde1
    strh     sb, [sp, #0x2a]          @ 020DFA74 ba92cde1
    strh     ip, [sp, #0x26]          @ 020DFA78 b6c2cde1
    strh     r5, [sp, #0x2c]          @ 020DFA7C bc52cde1
    strh     lr, [sp, #0x34]          @ 020DFA80 b4e3cde1
    strh     r3, [sp, #0x36]          @ 020DFA84 b633cde1
    strh     r7, [sp, #0x38]          @ 020DFA88 b873cde1
    str      fp, [sp, #0x30]          @ 020DFA8C 30b08de5
    bl       msg_copy_string_pack1    @ 020DFA90 b7aeffeb
    ldr      r1, [pc, #0x20]          @ 020DFA94 20109fe5
    add      r0, sp, #0               @ 020DFA98 00008de2
    ldr      r1, [r1]                 @ 020DFA9C 001091e5
    add      r1, r1, #0x180           @ 020DFAA0 061d81e2
    str      r1, [sp, #0x3c]          @ 020DFAA4 3c108de5
    bl       sub_02092ECC             @ 020DFAA8 07cdfeeb
    bl       sub_02092EF8             @ 020DFAAC 11cdfeeb
    add      sp, sp, #0x48            @ 020DFAB0 48d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DFAB4 f88fbde8
    .word    0x00000203          @ 020DFAB8
    .word    0x0223B3B0          @ 020DFABC
    .word    0x020DFAC8          @ 020DFAC0 | func pointer -> sub_020DFAC8
    .word    0x00019200          @ 020DFAC4

@ ======================================================================
@ sub_020DFAC8  [arm]  addr=0x020DFAC8 size=0x290  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0209310C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DFAC8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020DFAC8 f04f2de9
    sub      sp, sp, #0xc             @ 020DFACC 0cd04de2
    add      r0, sp, #8               @ 020DFAD0 08008de2
    add      r1, sp, #6               @ 020DFAD4 06108de2
    add      r2, sp, #4               @ 020DFAD8 04208de2
    bl       sub_0209310C             @ 020DFADC 8acdfeeb
    mov      r6, #0                   @ 020DFAE0 0060a0e3
    mov      r5, #0x18                @ 020DFAE4 1850a0e3
    ldr      sb, [pc, #0x25c]         @ 020DFAE8 5c929fe5
    .thumb
loc_020DFAEC:
    ands     r6, r0                   @ 020DFAEC 0640
    b        loc_020DFE32             @ 020DFAEE a0e1
    .word    0xE1A08005          @ 020DFAF0
    .word    0xE5990000          @ 020DFAF4
    .word    0xE1670886          @ 020DFAF8
    .word    0xE2800E1B          @ 020DFAFC
    .word    0xE1A01004          @ 020DFB00
    .word    0xE1A02005          @ 020DFB04
    .word    0xE0800007          @ 020DFB08
    .word    0xEBFCA11D          @ 020DFB0C
    .word    0xE5990000          @ 020DFB10
    .word    0xE1A01004          @ 020DFB14
    .word    0xE2800D09          @ 020DFB18
    .word    0xE1A02005          @ 020DFB1C
    .word    0xE0800007          @ 020DFB20
    .word    0xEBFCA117          @ 020DFB24
    .word    0xE2860001          @ 020DFB28
    .word    0xE1A00800          @ 020DFB2C
    .word    0xE1A06840          @ 020DFB30
    .word    0xE3560006          @ 020DFB34
    .word    0xBAFFFFED          @ 020DFB38
    .word    0xE1DD00F8          @ 020DFB3C
    .word    0xE3500000          @ 020DFB40
    .word    0xD28DD00C          @ 020DFB44
    .word    0xD8BD8FF0          @ 020DFB48
    .word    0xE59F51F8          @ 020DFB4C
    .word    0xE3A07002          @ 020DFB50
    .word    0xE3A0B080          @ 020DFB54
    .word    0xE3E06000          @ 020DFB58
    .word    0xE3A09000          @ 020DFB5C
    .word    0xE3A08001          @ 020DFB60
    .word    0xE5951000          @ 020DFB64
    .word    0xE1DD00F6          @ 020DFB68
    .word    0xE59112D8          @ 020DFB6C
    .word    0xE0840000          @ 020DFB70
    .word    0xE0811200          @ 020DFB74
    .word    0xE1D1A8F8          @ 020DFB78
    .word    0xE5910080          @ 020DFB7C
    .word    0xE5911084          @ 020DFB80
    .word    0xEBFF389D          @ 020DFB84
    .word    0xEBFF38B5          @ 020DFB88
    .word    0xE280000E          @ 020DFB8C
    .word    0xE58D0000          @ 020DFB90
    .word    0xE1A00004          @ 020DFB94
    .word    0xE1A01009          @ 020DFB98
    .word    0xE3A02008          @ 020DFB9C
    .word    0xE1A03009          @ 020DFBA0
    .word    0xEBFECDFB          @ 020DFBA4
    .word    0xE59F01A0          @ 020DFBA8
    .word    0xE1A01008          @ 020DFBAC
    .word    0xE58D0000          @ 020DFBB0
    .word    0xE1A00004          @ 020DFBB4
    .word    0xE3A02040          @ 020DFBB8
    .word    0xE1A03009          @ 020DFBBC
    .word    0xEBFECDF4          @ 020DFBC0
    .word    0xE5951000          @ 020DFBC4
    .word    0xE2810C02          @ 020DFBC8
    .word    0xE1D00DF6          @ 020DFBCC
    .word    0xE3500000          @ 020DFBD0
    .word    0x1A00001D          @ 020DFBD4
    .word    0xE1A0000A          @ 020DFBD8
    .word    0xEBFF3340          @ 020DFBDC
    .word    0xE1D000F4          @ 020DFBE0
    .word    0xEB009A22          @ 020DFBE4
    .word    0xE58D0000          @ 020DFBE8
    .word    0xE1A00004          @ 020DFBEC
    .word    0xE3A01002          @ 020DFBF0
    .word    0xE3A02088          @ 020DFBF4
    .word    0xE1A03009          @ 020DFBF8
    .word    0xEBFECDE5          @ 020DFBFC
    .word    0xE59F014C          @ 020DFC00
    .word    0xE3A01003          @ 020DFC04
    .word    0xE58D0000          @ 020DFC08
    .word    0xE1A00004          @ 020DFC0C
    .word    0xE3A020A8          @ 020DFC10
    .word    0xE1A03009          @ 020DFC14
    .word    0xEBFECDDE          @ 020DFC18
    .word    0xE1A0000A          @ 020DFC1C
    .word    0xEBFF332F          @ 020DFC20
    .word    0xE590100C          @ 020DFC24
    .word    0xE1A00004          @ 020DFC28
    .word    0xE1D110F0          @ 020DFC2C
    .word    0xEBFECD75          @ 020DFC30
    .word    0xE3A00C02          @ 020DFC34
    .word    0xE1A01008          @ 020DFC38
    .word    0xEBFECF3D          @ 020DFC3C
    .word    0xE3A00B01          @ 020DFC40
    .word    0xE1A01009          @ 020DFC44
    .word    0xEBFECF3A          @ 020DFC48
    .word    0xEA000036          @ 020DFC4C
    .word    0xE1DD30F6          @ 020DFC50
    .word    0xE3A00018          @ 020DFC54
    .word    0xE16A0084          @ 020DFC58
    .word    0xE59102D8          @ 020DFC5C
    .word    0xE0843003          @ 020DFC60
    .word    0xE0800203          @ 020DFC64
    .word    0xE1D008FA          @ 020DFC68
    .word    0xE2811E1B          @ 020DFC6C
    .word    0xE081100A          @ 020DFC70
    .word    0xE1A02007          @ 020DFC74
    .word    0xE2800050          @ 020DFC78
    .word    0xEBFFAE3C          @ 020DFC7C
    .word    0xE5951000          @ 020DFC80
    .word    0xE1A00004          @ 020DFC84
    .word    0xE2811E1B          @ 020DFC88
    .word    0xE081100A          @ 020DFC8C
    .word    0xE58D1000          @ 020DFC90
    .word    0xE1A01007          @ 020DFC94
    .word    0xE1A0200B          @ 020DFC98
    .word    0xE1A03009          @ 020DFC9C
    .word    0xEBFECDBC          @ 020DFCA0
    .word    0xE5951000          @ 020DFCA4
    .word    0xE3A00018          @ 020DFCA8
    .word    0xE58D0000          @ 020DFCAC
    .word    0xE59102D8          @ 020DFCB0
    .word    0xE2811D09          @ 020DFCB4
    .word    0xE081300A          @ 020DFCB8
    .word    0xE1DD10F6          @ 020DFCBC
    .word    0xE3A02004          @ 020DFCC0
    .word    0xE0841001          @ 020DFCC4
    .word    0xE0800201          @ 020DFCC8
    .word    0xE1D008FC          @ 020DFCCC
    .word    0xE1A01FC0          @ 020DFCD0
    .word    0xEBFF1537          @ 020DFCD4
    .word    0xE5951000          @ 020DFCD8
    .word    0xE1A00004          @ 020DFCDC
    .word    0xE2811D09          @ 020DFCE0
    .word    0xE081100A          @ 020DFCE4
    .word    0xE58D1000          @ 020DFCE8
    .word    0xE3A01003          @ 020DFCEC
    .word    0xE3A020B8          @ 020DFCF0
    .hword   0x3009              @ 020DFCF4
loc_020DFCF6:
    b        loc_020E003A             @ 020DFCF6 a0e1
    .word    0xEBFECDA6          @ 020DFCF8
    .word    0xE1A00004          @ 020DFCFC
    .word    0xE1A01006          @ 020DFD00
    .word    0xEBFECD40          @ 020DFD04
    .word    0xE1A0000B          @ 020DFD08
    .word    0xE3A010B8          @ 020DFD0C
    .word    0xEBFECE95          @ 020DFD10
    .word    0xE3A00C02          @ 020DFD14
    .hword   0x1009              @ 020DFD18
loc_020DFD1A:
    b        loc_020E005E             @ 020DFD1A a0e1
    .word    0xEBFECF05          @ 020DFD1C
    .word    0xE3A00B01          @ 020DFD20
    .word    0xE1A01008          @ 020DFD24
    .word    0xEBFECF02          @ 020DFD28
    .word    0xE2840001          @ 020DFD2C
    .word    0xE1A00800          @ 020DFD30
    .word    0xE1A04840          @ 020DFD34
    .word    0xE1DD10F8          @ 020DFD38
    .word    0xE1510840          @ 020DFD3C
    .word    0xCAFFFF87          @ 020DFD40
    .word    0xE28DD00C          @ 020DFD44
    .word    0xE8BD8FF0          @ 020DFD48
    .word    0x0223B3B0          @ 020DFD4C
    .word    0x0215AEBC          @ 020DFD50
    .word    0x0215AEC0          @ 020DFD54

@ ======================================================================
@ sub_020DFD58  [arm]  addr=0x020DFD58 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020DFD58:
    .arm
    ldr      r1, [pc, #0xc]           @ 020DFD58 0c109fe5
    ldr      r1, [r1]                 @ 020DFD5C 001091e5
    add      r1, r1, #0x200           @ 020DFD60 021c81e2
    strh     r0, [r1, #0xd6]          @ 020DFD64 b60dc1e1
    bx       lr                       @ 020DFD68 1eff2fe1
    .word    0x0223B3B0          @ 020DFD6C

@ ======================================================================
@ sub_020DFD70  [arm]  addr=0x020DFD70 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DFD70:
    .arm
    cmp      r0, #4                   @ 020DFD70 040050e3
    movhs    r0, #0                   @ 020DFD74 0000a023
    bxhs     lr                       @ 020DFD78 1eff2f21
    ldr      r1, [pc, #0x10]          @ 020DFD7C 10109fe5
    ldr      r0, [r1, r0, lsl #2]     @ 020DFD80 000191e7
    ldr      r1, [r0, #0x50]          @ 020DFD84 501090e5
    cmp      r1, #0                   @ 020DFD88 000051e3
    movne    r0, #0                   @ 020DFD8C 0000a013
    bx       lr                       @ 020DFD90 1eff2fe1
    .word    0x0223B3B4          @ 020DFD94

@ ======================================================================
@ sub_020DFD98  [arm]  addr=0x020DFD98 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_020DFD98:
    .arm
    cmp      r0, #4                   @ 020DFD98 040050e3
    movhs    r0, #0                   @ 020DFD9C 0000a023
    bxhs     lr                       @ 020DFDA0 1eff2f21
    ldr      r1, [pc, #0x14]          @ 020DFDA4 14109fe5
    ldr      r1, [r1, r0, lsl #2]     @ 020DFDA8 001191e7
    ldr      r0, [r1, #0x50]          @ 020DFDAC 500091e5
    cmp      r0, #0                   @ 020DFDB0 000050e3
    movne    r0, #0                   @ 020DFDB4 0000a013
    addeq    r0, r1, #0x1c            @ 020DFDB8 1c008102
    bx       lr                       @ 020DFDBC 1eff2fe1
    .word    0x0223B3B4          @ 020DFDC0

@ ======================================================================
@ sub_020DFDC4  [arm]  addr=0x020DFDC4 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DFDC4:
    .arm
    ldr      r2, [pc, #0x20]          @ 020DFDC4 20209fe5
    mov      r0, #0                   @ 020DFDC8 0000a0e3

@ ======================================================================
@ sub_020DFDCC  [arm]  addr=0x020DFDCC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DFDCC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DFDCC:
    .arm
    ldr      r1, [r2, r0, lsl #2]     @ 020DFDCC 001192e7
    cmp      r1, #0                   @ 020DFDD0 000051e3
    bxeq     lr                       @ 020DFDD4 1eff2f01
    add      r0, r0, #1               @ 020DFDD8 010080e2
    cmp      r0, #4                   @ 020DFDDC 040050e3
    blt      sub_020DFDCC             @ 020DFDE0 f9ffffba
    mvn      r0, #0                   @ 020DFDE4 0000e0e3
    bx       lr                       @ 020DFDE8 1eff2fe1
    .word    0x0223B3B4          @ 020DFDEC

@ ======================================================================
@ sub_020DFDF0  [arm]  addr=0x020DFDF0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DFDF0:
    .arm
    cmp      r0, #4                   @ 020DFDF0 040050e3
    ldrlo    r2, [pc, #0xc]           @ 020DFDF4 0c209f35
    movhs    r0, #0                   @ 020DFDF8 0000a023
    strlo    r1, [r2, r0, lsl #2]     @ 020DFDFC 00118237
    movlo    r0, #1                   @ 020DFE00 0100a033
    bx       lr                       @ 020DFE04 1eff2fe1
    .word    0x0223B3B4          @ 020DFE08

@ ======================================================================
@ sub_020DFE0C  [arm]  addr=0x020DFE0C size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DFE0C:
    .arm
    ldr      r2, [pc, #0x2c]          @ 020DFE0C 2c209fe5
    mov      r3, #0                   @ 020DFE10 0030a0e3
    ldr      r1, [r2, r3, lsl #2]     @ 020DFE14 031192e7
    cmp      r1, r0                   @ 020DFE18 000051e1
    moveq    r0, #0                   @ 020DFE1C 0000a003
    streq    r0, [r2, r3, lsl #2]     @ 020DFE20 03018207
    moveq    r0, #1                   @ 020DFE24 0100a003
    bxeq     lr                       @ 020DFE28 1eff2f01
    .thumb
    adds     r0, #1                   @ 020DFE2C 0130
    b        loc_020E0338             @ 020DFE2E 83e2
    .hword   0x0004              @ 020DFE30
loc_020DFE32:
    b        loc_020E04DC             @ 020DFE32 53e3
    .word    0xBAFFFFF6          @ 020DFE34
    .word    0xE3A00000          @ 020DFE38
    .word    0xE12FFF1E          @ 020DFE3C
    .word    0x0223B3B4          @ 020DFE40

@ ======================================================================
@ sub_020DFE44  [arm]  addr=0x020DFE44 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020DFE58, sub_020DFE60
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DFE44:
    .arm
    cmp      r1, #0                   @ 020DFE44 000051e3
    blt      thunk_020DFE58           @ 020DFE48 020000ba
    ldrsh    r2, [r0, #4]             @ 020DFE4C f420d0e1
    cmp      r1, r2                   @ 020DFE50 020051e1
    blt      sub_020DFE60             @ 020DFE54 010000ba

@ ======================================================================
@ thunk_020DFE58  [arm]  addr=0x020DFE58 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020DFE58:
    .arm
    mov      r0, #0                   @ 020DFE58 0000a0e3
    bx       lr                       @ 020DFE5C 1eff2fe1

@ ======================================================================
@ sub_020DFE60  [arm]  addr=0x020DFE60 size=0x10  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DFE60:
    .arm
    ldr      r2, [r0, #0xc]           @ 020DFE60 0c2090e5
    mov      r0, #0x28                @ 020DFE64 2800a0e3
    mla      r0, r1, r0, r2           @ 020DFE68 912020e0
    bx       lr                       @ 020DFE6C 1eff2fe1

@ ======================================================================
@ sub_020DFE70  [arm]  addr=0x020DFE70 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DFE70:
    .arm
    mov      r2, #0                   @ 020DFE70 0020a0e3
    ldr      r0, [pc, #0x18]          @ 020DFE74 18009fe5
    mov      r1, r2                   @ 020DFE78 0210a0e1

@ ======================================================================
@ sub_020DFE7C  [arm]  addr=0x020DFE7C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DFE7C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DFE7C:
    .arm
    str      r1, [r0, r2, lsl #2]     @ 020DFE7C 021180e7
    add      r2, r2, #1               @ 020DFE80 012082e2
    cmp      r2, #4                   @ 020DFE84 040052e3
    blt      sub_020DFE7C             @ 020DFE88 fbffffba
    mov      r0, #1                   @ 020DFE8C 0100a0e3
    bx       lr                       @ 020DFE90 1eff2fe1
    .word    0x0223B3B4          @ 020DFE94
    .word    0xE3A00001          @ 020DFE98
    .hword   0xFF1E              @ 020DFE9C
    .thumb
loc_020DFE9E:
    b        loc_020E0100             @ 020DFE9E 2fe1

@ ======================================================================
@ thunk_020DFEA0  [arm]  addr=0x020DFEA0 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020DFEA0:
    .arm
    ldr      ip, [pc]                 @ 020DFEA0 00c09fe5 | ptr 0x020DFE98
    bx       ip                       @ 020DFEA4 1cff2fe1
    .word    0x020DFE98          @ 020DFEA8

@ ======================================================================
@ sub_020DFEAC  [arm]  addr=0x020DFEAC size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DFDC4, task_create, sub_020E0320, sub_020DFDF0
@   - Called from 10 known site(s)
@ ======================================================================
sub_020DFEAC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020DFEAC f8432de9
    sub      sp, sp, #8               @ 020DFEB0 08d04de2
    mov      r8, r0                   @ 020DFEB4 0080a0e1
    mov      r7, r1                   @ 020DFEB8 0170a0e1
    mov      r6, r2                   @ 020DFEBC 0260a0e1
    mov      sb, r3                   @ 020DFEC0 0390a0e1
    bl       sub_020DFDC4             @ 020DFEC4 beffffeb
    movs     r5, r0                   @ 020DFEC8 0050b0e1
    addmi    sp, sp, #8               @ 020DFECC 08d08d42
    mvnmi    r0, #0                   @ 020DFED0 0000e043
    popmi    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020DFED4 f883bd48
    ldr      r0, [pc, #0x54]          @ 020DFED8 54009fe5 | func pointer
    mov      r1, #0x200               @ 020DFEDC 021ca0e3
    bl       task_create              @ 020DFEE0 5164feeb
    ldr      ip, [sp, #0x28]          @ 020DFEE4 28c09de5
    mov      r4, r0                   @ 020DFEE8 0040a0e1
    and      r0, sb, #0xff            @ 020DFEEC ff0009e2
    lsl      r3, r6, #0x10            @ 020DFEF0 0638a0e1
    mov      r1, r8                   @ 020DFEF4 0810a0e1
    mov      r2, r7                   @ 020DFEF8 0720a0e1
    str      r0, [sp]                 @ 020DFEFC 00008de5
    and      r6, ip, #0xff            @ 020DFF00 ff600ce2
    add      r0, r4, #0x1c            @ 020DFF04 1c0084e2
    asr      r3, r3, #0x10            @ 020DFF08 4338a0e1
    str      r6, [sp, #4]             @ 020DFF0C 04608de5
    bl       sub_020E0320             @ 020DFF10 020100eb
    mov      r2, #0                   @ 020DFF14 0020a0e3
    mov      r0, r5                   @ 020DFF18 0500a0e1
    mov      r1, r4                   @ 020DFF1C 0410a0e1
    str      r2, [r4, #0x50]          @ 020DFF20 502084e5
    bl       sub_020DFDF0             @ 020DFF24 b1ffffeb
    mov      r0, r5                   @ 020DFF28 0500a0e1
    add      sp, sp, #8               @ 020DFF2C 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020DFF30 f883bde8
    .word    0x020E030C          @ 020DFF34 | func pointer -> sub_020E030C

@ ======================================================================
@ sub_020DFF38  [arm]  addr=0x020DFF38 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DFD98
@   - Called from 6 known site(s)
@ ======================================================================
sub_020DFF38:
    .arm
    push     {r4, lr}                 @ 020DFF38 10402de9
    mov      r4, r1                   @ 020DFF3C 0140a0e1
    bl       sub_020DFD98             @ 020DFF40 94ffffeb
    cmp      r0, #0                   @ 020DFF44 000050e3
    moveq    r0, #0                   @ 020DFF48 0000a003
    strne    r4, [r0, #8]             @ 020DFF4C 08408015
    movne    r0, #1                   @ 020DFF50 0100a013
    pop      {r4, pc}                 @ 020DFF54 1080bde8

@ ======================================================================
@ sub_020DFF58  [arm]  addr=0x020DFF58 size=0x80  category=unknown
@   - Contains a loop
@   - Calls: sub_020DFD98, sub_020E0640
@   - Called from 11 known site(s)
@ ======================================================================
sub_020DFF58:
    .arm
    push     {r4, r5, r6, lr}         @ 020DFF58 70402de9
    mov      r5, r1                   @ 020DFF5C 0150a0e1
    bl       sub_020DFD98             @ 020DFF60 8cffffeb
    movs     r6, r0                   @ 020DFF64 0060b0e1
    moveq    r0, #0                   @ 020DFF68 0000a003
    popeq    {r4, r5, r6, pc}         @ 020DFF6C 7080bd08
    ldr      r0, [r6, #8]             @ 020DFF70 080096e5
    mov      r4, #0                   @ 020DFF74 0040a0e3
    strh     r4, [r6, #0x30]          @ 020DFF78 b043c6e1
    mov      r1, r5                   @ 020DFF7C 0510a0e1
    strh     r4, [r6, #0x32]          @ 020DFF80 b243c6e1
    bl       sub_020E0640             @ 020DFF84 ad0100eb
    movs     r1, r0                   @ 020DFF88 0010b0e1
    moveq    r0, r4                   @ 020DFF8C 0400a001
    popeq    {r4, r5, r6, pc}         @ 020DFF90 7080bd08
    cmp      r1, #0                   @ 020DFF94 000051e3
    beq      loc_020DFFCC             @ 020DFF98 0b00000a
    ldr      r5, [pc, #0x30]          @ 020DFF9C 30509fe5 | ptr 0x02143D44
loc_020DFFA0:
    ldrsh    r0, [r1]                 @ 020DFFA0 f000d1e1
    add      r0, r5, r0, lsl #3       @ 020DFFA4 800185e0
    ldr      r2, [r0, #4]             @ 020DFFA8 042090e5
    cmp      r2, #0                   @ 020DFFAC 000052e3
    moveq    r1, r4                   @ 020DFFB0 0410a001
    beq      loc_020DFFC4             @ 020DFFB4 0200000a
    mov      r0, r6                   @ 020DFFB8 0600a0e1
    blx      r2                       @ 020DFFBC 32ff2fe1
    mov      r1, r0                   @ 020DFFC0 0010a0e1
loc_020DFFC4:
    cmp      r1, #0                   @ 020DFFC4 000051e3
    bne      loc_020DFFA0             @ 020DFFC8 f4ffff1a
loc_020DFFCC:
    mov      r0, #1                   @ 020DFFCC 0100a0e3
    pop      {r4, r5, r6, pc}         @ 020DFFD0 7080bde8
    .word    0x02143D44          @ 020DFFD4

@ ======================================================================
@ sub_020DFFD8  [arm]  addr=0x020DFFD8 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DFD70, sub_020E04C4, sub_020DFE0C, sub_02079118
@   - Called from 11 known site(s)
@ ======================================================================
sub_020DFFD8:
    .arm
    push     {r3, r4, r5, lr}         @ 020DFFD8 38402de9
    bl       sub_020DFD70             @ 020DFFDC 63ffffeb
    movs     r5, r0                   @ 020DFFE0 0050b0e1
    moveq    r0, #0                   @ 020DFFE4 0000a003
    popeq    {r3, r4, r5, pc}         @ 020DFFE8 3880bd08
    add      r0, r5, #0x1c            @ 020DFFEC 1c0085e2
    bl       sub_020E04C4             @ 020DFFF0 330100eb
    mov      r4, #1                   @ 020DFFF4 0140a0e3
    mov      r0, r5                   @ 020DFFF8 0500a0e1
    str      r4, [r5, #0x50]          @ 020DFFFC 504085e5
    bl       sub_020DFE0C             @ 020E0000 81ffffeb
    mov      r0, r5                   @ 020E0004 0500a0e1
    bl       sub_02079118             @ 020E0008 4264feeb
    mov      r0, r4                   @ 020E000C 0400a0e1
    pop      {r3, r4, r5, pc}         @ 020E0010 3880bde8

@ ======================================================================
@ sub_020E0014  [arm]  addr=0x020E0014 size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DFD98, sub_020DFE44, sub_020850D8, sub_0208506C, sub_02085674, sub_020E00E0
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E0014:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020E0014 f8402de9
    mov      r4, r1                   @ 020E0018 0140a0e1
    mov      r7, r2                   @ 020E001C 0270a0e1
    bl       sub_020DFD98             @ 020E0020 5cffffeb
    cmp      r0, #0                   @ 020E0024 000050e3
    moveq    r0, #0                   @ 020E0028 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 020E002C f880bd08
    mov      r1, r4                   @ 020E0030 0410a0e1
    bl       sub_020DFE44             @ 020E0034 82ffffeb
    movs     r4, r0                   @ 020E0038 0040b0e1
    moveq    r0, #0                   @ 020E003C 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 020E0040 f880bd08
    ldr      r0, [r4]                 @ 020E0044 000094e5
    mov      r5, #0                   @ 020E0048 0050a0e3
    bl       sub_020850D8             @ 020E004C 2194feeb
    mov      r6, r0                   @ 020E0050 0060a0e1
    ldr      r0, [r4]                 @ 020E0054 000094e5
    bl       sub_0208506C             @ 020E0058 0394feeb
    tst      r7, #1                   @ 020E005C 010017e3
    beq      loc_020E006C             @ 020E0060 0100000a
    tst      r0, #2                   @ 020E0064 020010e3
    orrne    r5, r5, #1               @ 020E0068 01508513
loc_020E006C:
    tst      r7, #2                   @ 020E006C 020017e3
    beq      loc_020E007C             @ 020E0070 0100000a
    tst      r0, #2                   @ 020E0074 020010e3
    orreq    r5, r5, #2               @ 020E0078 02508503
loc_020E007C:
    tst      r7, #4                   @ 020E007C 040017e3
    beq      loc_020E0098             @ 020E0080 0400000a
    ldrsh    r0, [r4, #0x14]          @ 020E0084 f401d4e1
    tst      r6, #0x10                @ 020E0088 100016e3
    orrne    r5, r5, #4               @ 020E008C 04508513
    cmp      r0, #0                   @ 020E0090 000050e3
    orrge    r5, r5, #4               @ 020E0094 045085a3
loc_020E0098:
    tst      r7, #8                   @ 020E0098 080017e3
    beq      loc_020E00B4             @ 020E009C 0400000a
    ldrsh    r0, [r4, #0x16]          @ 020E00A0 f601d4e1
    tst      r6, #0x20                @ 020E00A4 200016e3
    orrne    r5, r5, #8               @ 020E00A8 08508513
    cmp      r0, #0                   @ 020E00AC 000050e3
    orrge    r5, r5, #8               @ 020E00B0 085085a3
loc_020E00B4:
    tst      r7, #0x10                @ 020E00B4 100017e3
    ldrshne  r0, [r4, #0x18]          @ 020E00B8 f801d411
    cmpne    r0, #0                   @ 020E00BC 00005013
    bge      sub_020E00E0             @ 020E00C0 060000aa
    tst      r6, #0x40                @ 020E00C4 400016e3
    bne      loc_020E00DC             @ 020E00C8 0300001a
    ldr      r0, [r4]                 @ 020E00CC 000094e5
    bl       sub_02085674             @ 020E00D0 6795feeb
    cmp      r0, #0                   @ 020E00D4 000050e3
    ble      sub_020E00E0             @ 020E00D8 000000da
loc_020E00DC:
    orr      r5, r5, #0x10            @ 020E00DC 105085e3

@ ======================================================================
@ sub_020E00E0  [arm]  addr=0x020E00E0 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E00E0:
    .arm
    mov      r0, #1                   @ 020E00E0 0100a0e3
    cmp      r5, #0                   @ 020E00E4 000055e3
    moveq    r0, #0                   @ 020E00E8 0000a003
    pop      {r3, r4, r5, r6, r7, pc} @ 020E00EC f880bde8

@ ======================================================================
@ sub_020E00F0  [arm]  addr=0x020E00F0 size=0x90  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 9 known site(s)
@ ======================================================================
sub_020E00F0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020E00F0 f8432de9
    mov      r8, r1                   @ 020E00F4 0180a0e1
    .thumb
loc_020E00F8:
    strb     r2, [r0]                 @ 020E00F8 0270
    b        loc_020E043E             @ 020E00FA a0e1
    .word    0xE1A06003          @ 020E00FC
loc_020E0100:
    .word    0xEBFFFF24          @ 020E0100
    .word    0xE1B04000          @ 020E0104
    .word    0x03E00000          @ 020E0108
    .word    0x08BD83F8          @ 020E010C
    .word    0xE3580000          @ 020E0110
    .word    0xB1D450F4          @ 020E0114
    .word    0xB3A08000          @ 020E0118
    .word    0xBA000006          @ 020E011C
    .word    0xE1D400F4          @ 020E0120
    .word    0xE1580000          @ 020E0124
    .word    0xA3A00000          @ 020E0128
    .word    0xA8BD83F8          @ 020E012C
    .word    0xE2880001          @ 020E0130
    .word    0xE1A00800          @ 020E0134
    .word    0xE1A05840          @ 020E0138
    .word    0xE1580005          @ 020E013C
    .word    0xAA00000C          @ 020E0140
    .word    0xE3A09028          @ 020E0144
    .word    0xE0000998          @ 020E0148
    .word    0xE594200C          @ 020E014C
    .word    0xE1A01007          @ 020E0150
    .word    0xE7920000          @ 020E0154
    .word    0xE1A02006          @ 020E0158
    .word    0xEBFE945A          @ 020E015C
    .word    0xE3500000          @ 020E0160
    .word    0x11A00008          @ 020E0164
    .word    0x18BD83F8          @ 020E0168
    .word    0xE2888001          @ 020E016C
    .word    0xE1580005          @ 020E0170
    .word    0xBAFFFFF3          @ 020E0174
    .word    0xE3E00000          @ 020E0178
    .word    0xE8BD83F8          @ 020E017C

@ ======================================================================
@ sub_020E0180  [arm]  addr=0x020E0180 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DFD98
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0180:
    .arm
    push     {r4, lr}                 @ 020E0180 10402de9
    mov      r4, r1                   @ 020E0184 0140a0e1
    bl       sub_020DFD98             @ 020E0188 02ffffeb
    cmp      r0, #0                   @ 020E018C 000050e3
    moveq    r0, #0                   @ 020E0190 0000a003
    popeq    {r4, pc}                 @ 020E0194 1080bd08
    cmp      r4, #8                   @ 020E0198 080054e3
    movhs    r0, #0                   @ 020E019C 0000a023
    addlo    r0, r0, r4, lsl #2       @ 020E01A0 04018030
    ldrlo    r0, [r0, #0x10]          @ 020E01A4 10009035
    pop      {r4, pc}                 @ 020E01A8 1080bde8

@ ======================================================================
@ sub_020E01AC  [arm]  addr=0x020E01AC size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DFD98, sub_020E0228
@   - Called from 4 known site(s)
@ ======================================================================
sub_020E01AC:
    .arm
    push     {r3, r4, r5, lr}         @ 020E01AC 38402de9
    mov      r5, r1                   @ 020E01B0 0150a0e1
    mov      r4, r2                   @ 020E01B4 0240a0e1
    bl       sub_020DFD98             @ 020E01B8 f6feffeb
    cmp      r0, #0                   @ 020E01BC 000050e3
    moveq    r0, #0                   @ 020E01C0 0000a003
    popeq    {r3, r4, r5, pc}         @ 020E01C4 3880bd08
    cmp      r5, #8                   @ 020E01C8 080055e3
    movhs    r0, #0                   @ 020E01CC 0000a023
    addlo    r0, r0, r5, lsl #2       @ 020E01D0 05018030
    strlo    r4, [r0, #0x10]          @ 020E01D4 10408035
    .thumb
loc_020E01D8:
    movs     r1, r0                   @ 020E01D8 0100
    adds     r3, #0xa0                @ 020E01DA a033
    strh     r0, [r7]                 @ 020E01DC 3880
    pop.w    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020E01DE bde8f84f
    .byte    0x2D                @ 020E01E2
    .byte    0xE9                @ 020E01E3
    .arm
    mov      sl, r1                   @ 020E01E4 01a0a0e1
    mov      sb, r2                   @ 020E01E8 0290a0e1
    bl       sub_020DFD98             @ 020E01EC e9feffeb
    movs     r8, r0                   @ 020E01F0 0080b0e1
    moveq    r0, #0                   @ 020E01F4 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E01F8 f88fbd08
    cmp      sl, #0                   @ 020E01FC 00005ae3
    ldrshlt  r7, [r8, #4]             @ 020E0200 f470d8b1
    movlt    sl, #0                   @ 020E0204 00a0a0b3
    blt      sub_020E0228             @ 020E0208 060000ba
    ldrsh    r0, [r8, #4]             @ 020E020C f400d8e1
    cmp      sl, r0                   @ 020E0210 00005ae1
    movge    r0, #0                   @ 020E0214 0000a0a3
    popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E0218 f88fbda8
    add      r0, sl, #1               @ 020E021C 01008ae2
    lsl      r0, r0, #0x10            @ 020E0220 0008a0e1
    asr      r7, r0, #0x10            @ 020E0224 4078a0e1

@ ======================================================================
@ sub_020E0228  [arm]  addr=0x020E0228 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0228:
    .arm
    cmp      sl, r7                   @ 020E0228 07005ae1
    bge      loc_020E0280             @ 020E022C 130000aa
    mov      fp, #2                   @ 020E0230 02b0a0e3
    mov      r4, #0x28                @ 020E0234 2840a0e3
    mov      r6, fp                   @ 020E0238 0b60a0e1
    mov      r5, r4                   @ 020E023C 0450a0e1

@ ======================================================================
@ sub_020E0240  [arm]  addr=0x020E0240 size=0x48  category=unknown
@   - Uses multiply instructions
@   - Calls: obj_flags_clear, obj_flags_set, sub_020E0240
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0240:
    .arm
    cmp      sb, #0                   @ 020E0240 000059e3
    beq      loc_020E0260             @ 020E0244 0500000a
    mul      r0, sl, r5               @ 020E0248 9a0500e0
    ldr      r2, [r8, #0xc]           @ 020E024C 0c2098e5
    mov      r1, r6                   @ 020E0250 0610a0e1
    ldr      r0, [r2, r0]             @ 020E0254 000092e7
    bl       obj_flags_clear          @ 020E0258 9393feeb
    b        loc_020E0274             @ 020E025C 040000ea
loc_020E0260:
    mul      r0, sl, r4               @ 020E0260 9a0400e0
    ldr      r2, [r8, #0xc]           @ 020E0264 0c2098e5
    mov      r1, fp                   @ 020E0268 0b10a0e1
    ldr      r0, [r2, r0]             @ 020E026C 000092e7
    bl       obj_flags_set            @ 020E0270 8393feeb
loc_020E0274:
    add      sl, sl, #1               @ 020E0274 01a08ae2
    cmp      sl, r7                   @ 020E0278 07005ae1
    blt      sub_020E0240             @ 020E027C efffffba
loc_020E0280:
    mov      r0, #1                   @ 020E0280 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E0284 f88fbde8

@ ======================================================================
@ sub_020E0288  [arm]  addr=0x020E0288 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DFD98, sub_020E02BC, sub_020E02C4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E0288:
    .arm
    push     {r4, r5, r6, lr}         @ 020E0288 70402de9
    mov      r6, r1                   @ 020E028C 0160a0e1
    mov      r5, r2                   @ 020E0290 0250a0e1
    mov      r4, r3                   @ 020E0294 0340a0e1
    bl       sub_020DFD98             @ 020E0298 befeffeb
    cmp      r0, #0                   @ 020E029C 000050e3
    moveq    r0, #0                   @ 020E02A0 0000a003
    popeq    {r4, r5, r6, pc}         @ 020E02A4 7080bd08
    cmp      r6, #0                   @ 020E02A8 000056e3
    blt      sub_020E02BC             @ 020E02AC 020000ba
    ldrsh    r1, [r0, #4]             @ 020E02B0 f410d0e1
    cmp      r6, r1                   @ 020E02B4 010056e1
    blt      sub_020E02C4             @ 020E02B8 010000ba

@ ======================================================================
@ sub_020E02BC  [arm]  addr=0x020E02BC size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E02BC:
    .arm
    mov      r0, #0                   @ 020E02BC 0000a0e3
    pop      {r4, r5, r6, pc}         @ 020E02C0 7080bde8

@ ======================================================================
@ sub_020E02C4  [arm]  addr=0x020E02C4 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E02C4:
    .arm
    ldr      r1, [r0, #0xc]           @ 020E02C4 0c1090e5
    mov      r0, #0x28                @ 020E02C8 2800a0e3
    mla      r2, r6, r0, r1           @ 020E02CC 961022e0
    mov      r3, #0                   @ 020E02D0 0030a0e3
    mvn      r1, #0                   @ 020E02D4 0010e0e3

@ ======================================================================
@ sub_020E02D8  [arm]  addr=0x020E02D8 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E02D8, sub_02084F14
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E02D8:
    .arm
    add      r0, r2, r3, lsl #2       @ 020E02D8 030182e0
    strh     r1, [r0, #0x18]          @ 020E02DC b811c0e1
    add      r3, r3, #1               @ 020E02E0 013083e2
    strh     r1, [r0, #0x1a]          @ 020E02E4 ba11c0e1
    cmp      r3, #4                   @ 020E02E8 040053e3
    blt      sub_020E02D8             @ 020E02EC f9ffffba
    ldr      r0, [r2]                 @ 020E02F0 000092e5
    mov      r1, r5                   @ 020E02F4 0510a0e1
    mov      r2, r4                   @ 020E02F8 0420a0e1
    mov      r3, #0                   @ 020E02FC 0030a0e3
    bl       sub_02084F14             @ 020E0300 0393feeb
    mov      r0, #1                   @ 020E0304 0100a0e3
    pop      {r4, r5, r6, pc}         @ 020E0308 7080bde8

@ ======================================================================
@ sub_020E030C  [arm]  addr=0x020E030C size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020E0534
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E030C:
    .arm
    push     {r3, lr}                 @ 020E030C 08402de9
    bl       task_get_current         @ 020E0310 8a63feeb
    add      r0, r0, #0x1c            @ 020E0314 1c0080e2
    bl       sub_020E0534             @ 020E0318 850000eb
    pop      {r3, pc}                 @ 020E031C 0880bde8

@ ======================================================================
@ sub_020E0320  [arm]  addr=0x020E0320 size=0x1A4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0320:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020E0320 f0472de9
    sub      sp, sp, #0x28            @ 020E0324 28d04de2
    mov      sl, r0                   @ 020E0328 00a0a0e1
    strh     r3, [sl, #4]             @ 020E032C b430cae1
    mov      r0, #0                   @ 020E0330 0000a0e3
    str      r2, [sl]                 @ 020E0334 00208ae5
    .thumb
loc_020E0338:
    movs     r0, r1                   @ 020E0338 0800
    b        loc_020DFE52             @ 020E033A 8ae5
    .word    0xE1DA30F4          @ 020E033C
    .word    0xE59F2178          @ 020E0340
    .word    0xE3A00028          @ 020E0344
    .word    0xE1A04001          @ 020E0348
    .word    0xE1610083          @ 020E034C
    .word    0xE5920000          @ 020E0350
    .word    0xE3A02004          @ 020E0354
    .word    0xEBFD20DB          @ 020E0358
    .hword   0x6000              @ 020E035C
loc_020E035E:
    b        loc_020E06C2             @ 020E035E b0e1
    .word    0x0A000000          @ 020E0360
    .word    0xEBFE676B          @ 020E0364
    .word    0xE1DA10F4          @ 020E0368
    .word    0xE3A00028          @ 020E036C
    .word    0xE3A05000          @ 020E0370
    .word    0xE1620081          @ 020E0374
    .word    0xE1A00006          @ 020E0378
    .word    0xE1A01005          @ 020E037C
    .word    0xE58A600C          @ 020E0380
    .word    0xEBFC9EFF          @ 020E0384
    .word    0xE1A09005          @ 020E0388
    .word    0xE08A0105          @ 020E038C
    .word    0xE2855001          @ 020E0390
    .word    0xE5809010          @ 020E0394
    .word    0xE3550008          @ 020E0398
    .hword   0xFFFA              @ 020E039C
loc_020E039E:
    revsh    r7, r7                   @ 020E039E ffba
    lsls     r4, r6, #3               @ 020E03A0 f400
    b        loc_020E075A             @ 020E03A2 dae1
    .word    0xE3540000          @ 020E03A4
    .word    0x13A09001          @ 020E03A8
    .word    0xE3A08000          @ 020E03AC
    .word    0xE3500000          @ 020E03B0
    .word    0xDA00003E          @ 020E03B4
    .word    0xE5DD604C          @ 020E03B8
    .word    0xE5DD7048          @ 020E03BC
    .word    0xE59A1000          @ 020E03C0
    .word    0xE59A200C          @ 020E03C4
    .word    0xE3A0006D          @ 020E03C8
    .word    0xE58D0004          @ 020E03CC
    .word    0xE0814208          @ 020E03D0
    .word    0xE1D410F2          @ 020E03D4
    .word    0xE3A00028          @ 020E03D8
    .word    0xE0252098          @ 020E03DC
    .word    0xE58D1008          @ 020E03E0
    .word    0xE1D400F4          @ 020E03E4
    .word    0xE1A01009          @ 020E03E8
    .word    0xE58D000C          @ 020E03EC
    .word    0xE1D400FA          @ 020E03F0
    .word    0xE58D0014          @ 020E03F4
    .word    0xE1D400FC          @ 020E03F8
    .word    0xE1CD01B8          @ 020E03FC
    .word    0xE5D40008          @ 020E0400
    .word    0xE5CD001C          @ 020E0404
    .word    0xE5D40009          @ 020E0408
    .word    0xE5CD001D          @ 020E040C
    .word    0xE5D40006          @ 020E0410
    .word    0xE3500064          @ 020E0414
    .word    0x22400064          @ 020E0418
    .word    0x20860000          @ 020E041C
    .word    0x25D43007          @ 020E0420
    .word    0x220020FF          @ 020E0424
    .word    0x30870000          @ 020E0428
    .word    0x320020FF          @ 020E042C
    .word    0xE28D0004          @ 020E0430
    .word    0xE58D0000          @ 020E0434
    .word    0xE1D400F0          @ 020E0438
    .hword   0x3000              @ 020E043C
loc_020E043E:
    adds     r3, #0xa0                @ 020E043E a033
    str      r1, [sp, #0x164]         @ 020E0440 5991
    .hword   0xEBFE              @ 020E0442
    .word    0xE5850000          @ 020E0444
    .word    0xE1D410BE          @ 020E0448
    .word    0xE3510000          @ 020E044C
    .word    0x0A000001          @ 020E0450
    .word    0xE5950000          @ 020E0454
    .word    0xEBFE9309          @ 020E0458
    .word    0xE1D410F2          @ 020E045C
    .word    0xE3A00000          @ 020E0460
    .word    0xE2402001          @ 020E0464
    .word    0xE1A01601          @ 020E0468
    .word    0xE5851004          @ 020E046C
    .word    0xE1D410F4          @ 020E0470
    .word    0xE1A01601          @ 020E0474
    .word    0xE5851008          @ 020E0478
    .word    0xE585000C          @ 020E047C
    .word    0xE5850010          @ 020E0480
    .word    0xE1C521B4          @ 020E0484
    .word    0xE1C521B6          @ 020E0488
    .word    0xE0851100          @ 020E048C
    .word    0xE1C121B8          @ 020E0490
    .word    0xE2800001          @ 020E0494
    .word    0xE1C121BA          @ 020E0498
    .word    0xE3500004          @ 020E049C
    .word    0xBAFFFFF9          @ 020E04A0
    .word    0xE1DA00F4          @ 020E04A4
    .word    0xE2888001          @ 020E04A8
    .word    0xE1580000          @ 020E04AC
    .word    0xBAFFFFC2          @ 020E04B0
    .word    0xE3A00001          @ 020E04B4
    .word    0xE28DD028          @ 020E04B8
    .word    0xE8BD87F0          @ 020E04BC
    .word    0x02173614          @ 020E04C0

@ ======================================================================
@ sub_020E04C4  [arm]  addr=0x020E04C4 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0500
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E04C4:
    .arm
    push     {r4, r5, r6, lr}         @ 020E04C4 70402de9
    mov      r4, r0                   @ 020E04C8 0040a0e1
    ldrsh    r0, [r4, #4]             @ 020E04CC f400d4e1
    mov      r6, #0                   @ 020E04D0 0060a0e3
    cmp      r0, #0                   @ 020E04D4 000050e3
    ble      sub_020E0500             @ 020E04D8 080000da
    .thumb
loc_020E04DC:
    str      r0, [r5, r0]             @ 020E04DC 2850
    b        loc_020E0C22             @ 020E04DE a0e3
    .word    0xE0000596          @ 020E04E0
    .word    0xE594100C          @ 020E04E4
    .word    0xE7910000          @ 020E04E8
    .word    0xEBFE922C          @ 020E04EC
    .word    0xE1D400F4          @ 020E04F0
    .word    0xE2866001          @ 020E04F4
    .word    0xE1560000          @ 020E04F8
    .word    0xBAFFFFF7          @ 020E04FC

@ ======================================================================
@ sub_020E0500  [arm]  addr=0x020E0500 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0500:
    .arm
    ldr      r5, [r4, #0xc]           @ 020E0500 0c5094e5
    cmp      r5, #0                   @ 020E0504 000055e3
    beq      loc_020E0510             @ 020E0508 0000000a
    bl       alloc_count_dec          @ 020E050C 0767feeb
loc_020E0510:
    ldr      r0, [pc, #0x18]          @ 020E0510 18009fe5
    mov      r1, r5                   @ 020E0514 0510a0e1
    ldr      r0, [r0]                 @ 020E0518 000090e5
    bl       heap_free                @ 020E051C 7620fdeb
    mov      r0, #0                   @ 020E0520 0000a0e3
    str      r0, [r4, #0xc]           @ 020E0524 0c0084e5
    mov      r0, #1                   @ 020E0528 0100a0e3
    pop      {r4, r5, r6, pc}         @ 020E052C 7080bde8
    .word    0x02173614          @ 020E0530

@ ======================================================================
@ sub_020E0534  [arm]  addr=0x020E0534 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0620
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0534:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020E0534 f8402de9
    mov      r6, r0                   @ 020E0538 0060a0e1
    ldrsh    r0, [r6, #4]             @ 020E053C f400d6e1
    mov      r4, #0                   @ 020E0540 0040a0e3
    cmp      r0, #0                   @ 020E0544 000050e3
    ble      sub_020E0620             @ 020E0548 340000da

@ ======================================================================
@ sub_020E054C  [arm]  addr=0x020E054C size=0x94  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0208523C, sub_02085274, sub_020850D8, sub_02084F14
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E054C:
    .arm
    ldr      r1, [r6, #0xc]           @ 020E054C 0c1096e5
    mov      r0, #0x28                @ 020E0550 2800a0e3
    mla      r5, r4, r0, r1           @ 020E0554 941025e0
    ldrsh    r0, [r5, #0x14]          @ 020E0558 f401d5e1
    cmp      r0, #0                   @ 020E055C 000050e3
    bne      loc_020E0570             @ 020E0560 0200001a
    ldr      r2, [r5, #0xc]           @ 020E0564 0c2095e5
    ldm      r5, {r0, r1}             @ 020E0568 030095e8
    bl       sub_0208523C             @ 020E056C 3293feeb
loc_020E0570:
    ldrsh    r0, [r5, #0x14]          @ 020E0570 f401d5e1
    cmp      r0, #0                   @ 020E0574 000050e3
    subge    r0, r0, #1               @ 020E0578 010040a2
    strhge   r0, [r5, #0x14]          @ 020E057C b401c5a1
    ldrsh    r0, [r5, #0x16]          @ 020E0580 f601d5e1
    cmp      r0, #0                   @ 020E0584 000050e3
    bne      loc_020E059C             @ 020E0588 0300001a
    ldr      r0, [r5]                 @ 020E058C 000095e5
    ldr      r1, [r5, #8]             @ 020E0590 081095e5
    ldr      r2, [r5, #0x10]          @ 020E0594 102095e5
    bl       sub_02085274             @ 020E0598 3593feeb
loc_020E059C:
    ldrsh    r0, [r5, #0x16]          @ 020E059C f601d5e1
    cmp      r0, #0                   @ 020E05A0 000050e3
    subge    r0, r0, #1               @ 020E05A4 010040a2
    strhge   r0, [r5, #0x16]          @ 020E05A8 b601c5a1
    ldrsh    r0, [r5, #0x18]          @ 020E05AC f801d5e1
    cmn      r0, #1                   @ 020E05B0 010070e3
    beq      loc_020E0610             @ 020E05B4 1500000a
    ldr      r0, [r5]                 @ 020E05B8 000095e5
    bl       sub_020850D8             @ 020E05BC c592feeb
    tst      r0, #0x40                @ 020E05C0 400010e3
    beq      loc_020E0610             @ 020E05C4 1100000a
    ldrsh    r1, [r5, #0x18]          @ 020E05C8 f811d5e1
    mov      r7, #0                   @ 020E05CC 0070a0e3
    ldrsh    r2, [r5, #0x1a]          @ 020E05D0 fa21d5e1
    ldr      r0, [r5]                 @ 020E05D4 000095e5
    mov      r3, r7                   @ 020E05D8 0730a0e1
    bl       sub_02084F14             @ 020E05DC 4c92feeb

@ ======================================================================
@ sub_020E05E0  [arm]  addr=0x020E05E0 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E05E0, sub_020E054C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E05E0:
    .arm
    add      r2, r5, r7, lsl #2       @ 020E05E0 072185e0
    ldrh     r1, [r2, #0x1c]          @ 020E05E4 bc11d2e1
    ldrh     r0, [r2, #0x1e]          @ 020E05E8 be01d2e1
    add      r7, r7, #1               @ 020E05EC 017087e2
    cmp      r7, #3                   @ 020E05F0 030057e3
    strh     r1, [r2, #0x18]          @ 020E05F4 b811c2e1
    strh     r0, [r2, #0x1a]          @ 020E05F8 ba01c2e1
    blt      sub_020E05E0             @ 020E05FC f7ffffba
    add      r0, r5, r7, lsl #2       @ 020E0600 070185e0
    mvn      r1, #0                   @ 020E0604 0010e0e3
    strh     r1, [r0, #0x18]          @ 020E0608 b811c0e1
    strh     r1, [r0, #0x1a]          @ 020E060C ba11c0e1
loc_020E0610:
    ldrsh    r0, [r6, #4]             @ 020E0610 f400d6e1
    add      r4, r4, #1               @ 020E0614 014084e2
    cmp      r4, r0                   @ 020E0618 000054e1
    blt      sub_020E054C             @ 020E061C caffffba

@ ======================================================================
@ sub_020E0620  [arm]  addr=0x020E0620 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0620:
    .arm
    mov      r0, #1                   @ 020E0620 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 020E0624 f880bde8

@ ======================================================================
@ sub_020E0628  [arm]  addr=0x020E0628 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 20 known site(s)
@ ======================================================================
sub_020E0628:
    .arm
    ldrsh    r2, [r0]                 @ 020E0628 f020d0e1
    ldr      r1, [pc, #8]             @ 020E062C 08109fe5 | ptr 0x02143D44
    ldr      r1, [r1, r2, lsl #3]     @ 020E0630 821191e7
    add      r0, r0, r1, lsl #1       @ 020E0634 810080e0
    bx       lr                       @ 020E0638 1eff2fe1
    .word    0x02143D44          @ 020E063C

@ ======================================================================
@ sub_020E0640  [arm]  addr=0x020E0640 size=0x74  category=unknown
@   - Contains a loop
@   - Calls: sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0640:
    .arm
    push     {r4, lr}                 @ 020E0640 10402de9
    mov      r4, r1                   @ 020E0644 0140a0e1
    cmp      r0, #0                   @ 020E0648 000050e3
    moveq    r0, #0                   @ 020E064C 0000a003
    popeq    {r4, pc}                 @ 020E0650 1080bd08
loc_020E0654:
    ldrsh    r1, [r0]                 @ 020E0654 f010d0e1
    cmp      r1, #1                   @ 020E0658 010051e3
    bne      loc_020E066C             @ 020E065C 0200001a
    ldrsh    r1, [r0, #2]             @ 020E0660 f210d0e1
    cmp      r1, r4                   @ 020E0664 040051e1
    popeq    {r4, pc}                 @ 020E0668 1080bd08
loc_020E066C:
    bl       sub_020E0628             @ 020E066C edffffeb
    ldrsh    r1, [r0]                 @ 020E0670 f010d0e1
    cmp      r1, #0x14                @ 020E0674 140051e3
    bne      loc_020E0654             @ 020E0678 f5ffff1a
    mov      r0, #0                   @ 020E067C 0000a0e3
    pop      {r4, pc}                 @ 020E0680 1080bde8
    .word    0xE59FC004          @ 020E0684
    .word    0xE1A00001          @ 020E0688
    .word    0xE12FFF1C          @ 020E068C
    .thumb
loc_020E0690:
    lsls     r0, r5, #0x18            @ 020E0690 2806
    lsls     r6, r1, #8               @ 020E0692 0e02
    stm      r0!, {r2}                @ 020E0694 04c0
    b        loc_020E01D8             @ 020E0696 9fe5
    .word    0xE1A00001          @ 020E0698
    .word    0xE12FFF1C          @ 020E069C
    .word    0x020E0628          @ 020E06A0 | func pointer -> sub_020E0628
    .word    0xE3A00000          @ 020E06A4
    .word    0xE12FFF1E          @ 020E06A8
    .word    0xE3A00000          @ 020E06AC
    .word    0xE12FFF1E          @ 020E06B0

@ ======================================================================
@ sub_020E06B4  [arm]  addr=0x020E06B4 size=0xA8  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: obj_flags_clear, obj_flags_set, sub_020E0628
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E06B4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020E06B4 f84f2de9
    ldrsh    r8, [r1, #2]             @ 020E06B8 f280d1e1
    mov      sl, r0                   @ 020E06BC 00a0a0e1
    mov      r0, r1                   @ 020E06C0 0100a0e1
    cmp      r8, #0                   @ 020E06C4 000058e3
    str      r1, [sp]                 @ 020E06C8 00108de5
    ldrshlt  r7, [sl, #4]             @ 020E06CC f470dab1
    movlt    r8, #0                   @ 020E06D0 0080a0b3
    ldrsh    r1, [r0, #4]             @ 020E06D4 f410d0e1
    addge    r0, r8, #1               @ 020E06D8 010088a2
    lslge    r0, r0, #0x10            @ 020E06DC 0008a0a1
    asrge    r7, r0, #0x10            @ 020E06E0 4078a0a1
    mov      sb, #1                   @ 020E06E4 0190a0e3
    cmp      r1, #0                   @ 020E06E8 000051e3
    moveq    sb, #0                   @ 020E06EC 0090a003
    cmp      r8, r7                   @ 020E06F0 070058e1
    bge      loc_020E0750             @ 020E06F4 150000aa
    mov      fp, #2                   @ 020E06F8 02b0a0e3
    mov      r4, #0x28                @ 020E06FC 2840a0e3
    mov      r6, fp                   @ 020E0700 0b60a0e1
    mov      r5, r4                   @ 020E0704 0450a0e1
loc_020E0708:
    cmp      sb, #0                   @ 020E0708 000059e3
    beq      loc_020E0728             @ 020E070C 0500000a
    smulbb   r0, r8, r5               @ 020E0710 880560e1
    ldr      r2, [sl, #0xc]           @ 020E0714 0c209ae5
    mov      r1, r6                   @ 020E0718 0610a0e1
    ldr      r0, [r2, r0]             @ 020E071C 000092e7
    bl       obj_flags_clear          @ 020E0720 6192feeb
    b        loc_020E073C             @ 020E0724 040000ea
loc_020E0728:
    smulbb   r0, r8, r4               @ 020E0728 880460e1
    ldr      r2, [sl, #0xc]           @ 020E072C 0c209ae5
    mov      r1, fp                   @ 020E0730 0b10a0e1
    ldr      r0, [r2, r0]             @ 020E0734 000092e7
    bl       obj_flags_set            @ 020E0738 5192feeb
loc_020E073C:
    add      r0, r8, #1               @ 020E073C 010088e2
    lsl      r0, r0, #0x10            @ 020E0740 0008a0e1
    cmp      r7, r0, asr #16          @ 020E0744 400857e1
    asr      r8, r0, #0x10            @ 020E0748 4088a0e1
    bgt      loc_020E0708             @ 020E074C edffffca
loc_020E0750:
    ldr      r0, [sp]                 @ 020E0750 00009de5
    bl       sub_020E0628             @ 020E0754 b3ffffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E0758 f88fbde8

@ ======================================================================
@ sub_020E075C  [arm]  addr=0x020E075C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0784, sub_020E078C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E075C:
    .arm
    push     {r3, r4, r5, lr}         @ 020E075C 38402de9
    ldrsh    ip, [r1, #2]             @ 020E0760 f2c0d1e1
    ldrsh    r4, [r1, #4]             @ 020E0764 f440d1e1
    ldrsh    r5, [r1, #6]             @ 020E0768 f650d1e1
    cmp      ip, #0                   @ 020E076C 00005ce3
    ldrsh    r2, [r1, #8]             @ 020E0770 f820d1e1
    blt      sub_020E0784             @ 020E0774 020000ba
    ldrsh    r3, [r0, #4]             @ 020E0778 f430d0e1
    cmp      ip, r3                   @ 020E077C 03005ce1
    blt      sub_020E078C             @ 020E0780 010000ba

@ ======================================================================
@ sub_020E0784  [arm]  addr=0x020E0784 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0784:
    .arm
    mov      r0, #0                   @ 020E0784 0000a0e3
    pop      {r3, r4, r5, pc}         @ 020E0788 3880bde8

@ ======================================================================
@ sub_020E078C  [arm]  addr=0x020E078C size=0x48  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E078C:
    .arm
    mov      r3, #0x28                @ 020E078C 2830a0e3
    mul      lr, ip, r3               @ 020E0790 9c030ee0
    ldr      r3, [r0, #0xc]           @ 020E0794 0c3090e5
    lsl      ip, r4, #0xc             @ 020E0798 04c6a0e1
    add      r3, r3, lr               @ 020E079C 0e3083e0
    str      ip, [r3, #4]             @ 020E07A0 04c083e5
    ldr      r3, [r0, #0xc]           @ 020E07A4 0c3090e5
    lsl      ip, r5, #0xc             @ 020E07A8 05c6a0e1
    add      r3, r3, lr               @ 020E07AC 0e3083e0
    str      ip, [r3, #0xc]           @ 020E07B0 0cc083e5
    ldr      r3, [r0, #0xc]           @ 020E07B4 0c3090e5
    cmp      r2, #0                   @ 020E07B8 000052e3
    mov      r0, r1                   @ 020E07BC 0100a0e1
    movlt    r2, #0                   @ 020E07C0 0020a0b3
    add      r1, r3, lr               @ 020E07C4 0e1083e0
    strh     r2, [r1, #0x14]          @ 020E07C8 b421c1e1
    bl       sub_020E0628             @ 020E07CC 95ffffeb
    pop      {r3, r4, r5, pc}         @ 020E07D0 3880bde8

@ ======================================================================
@ sub_020E07D4  [arm]  addr=0x020E07D4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E07FC, sub_020E0804
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E07D4:
    .arm
    push     {r3, r4, r5, lr}         @ 020E07D4 38402de9
    ldrsh    ip, [r1, #2]             @ 020E07D8 f2c0d1e1
    ldrsh    r4, [r1, #4]             @ 020E07DC f440d1e1
    ldrsh    r5, [r1, #6]             @ 020E07E0 f650d1e1
    cmp      ip, #0                   @ 020E07E4 00005ce3
    ldrsh    r2, [r1, #8]             @ 020E07E8 f820d1e1
    blt      sub_020E07FC             @ 020E07EC 020000ba
    ldrsh    r3, [r0, #4]             @ 020E07F0 f430d0e1
    cmp      ip, r3                   @ 020E07F4 03005ce1
    blt      sub_020E0804             @ 020E07F8 010000ba

@ ======================================================================
@ sub_020E07FC  [arm]  addr=0x020E07FC size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E07FC:
    .arm
    mov      r0, #0                   @ 020E07FC 0000a0e3
    pop      {r3, r4, r5, pc}         @ 020E0800 3880bde8

@ ======================================================================
@ sub_020E0804  [arm]  addr=0x020E0804 size=0x48  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0804:
    .arm
    mov      r3, #0x28                @ 020E0804 2830a0e3
    mul      lr, ip, r3               @ 020E0808 9c030ee0
    ldr      r3, [r0, #0xc]           @ 020E080C 0c3090e5
    lsl      ip, r4, #0xc             @ 020E0810 04c6a0e1
    add      r3, r3, lr               @ 020E0814 0e3083e0
    str      ip, [r3, #8]             @ 020E0818 08c083e5
    ldr      r3, [r0, #0xc]           @ 020E081C 0c3090e5
    lsl      ip, r5, #0xc             @ 020E0820 05c6a0e1
    add      r3, r3, lr               @ 020E0824 0e3083e0
    str      ip, [r3, #0x10]          @ 020E0828 10c083e5
    ldr      r3, [r0, #0xc]           @ 020E082C 0c3090e5
    cmp      r2, #0                   @ 020E0830 000052e3
    mov      r0, r1                   @ 020E0834 0100a0e1
    movlt    r2, #0                   @ 020E0838 0020a0b3
    add      r1, r3, lr               @ 020E083C 0e1083e0
    strh     r2, [r1, #0x16]          @ 020E0840 b621c1e1
    bl       sub_020E0628             @ 020E0844 77ffffeb
    pop      {r3, r4, r5, pc}         @ 020E0848 3880bde8

@ ======================================================================
@ sub_020E084C  [arm]  addr=0x020E084C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0878, sub_020E0884
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E084C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020E084C f8402de9
    mov      r7, r1                   @ 020E0850 0170a0e1
    ldrsh    r3, [r7, #2]             @ 020E0854 f230d7e1
    ldrsh    r4, [r7, #4]             @ 020E0858 f440d7e1
    ldrsh    r5, [r7, #6]             @ 020E085C f650d7e1
    cmp      r3, #0                   @ 020E0860 000053e3
    ldrsh    r2, [r7, #8]             @ 020E0864 f820d7e1
    blt      sub_020E0878             @ 020E0868 020000ba
    ldrsh    r1, [r0, #4]             @ 020E086C f410d0e1
    cmp      r3, r1                   @ 020E0870 010053e1
    blt      sub_020E0884             @ 020E0874 020000ba

@ ======================================================================
@ sub_020E0878  [arm]  addr=0x020E0878 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0878:
    .arm
    mov      r0, r7                   @ 020E0878 0700a0e1
    bl       sub_020E0628             @ 020E087C 69ffffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020E0880 f880bde8

@ ======================================================================
@ sub_020E0884  [arm]  addr=0x020E0884 size=0x38  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02084F48, sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0884:
    .arm
    ldr      r1, [r0, #0xc]           @ 020E0884 0c1090e5
    mov      r0, #0x28                @ 020E0888 2800a0e3
    smlabb   r6, r3, r0, r1           @ 020E088C 831006e1
    cmp      r2, #1                   @ 020E0890 010052e3
    bne      loc_020E08B4             @ 020E0894 0600001a
    ldr      r0, [r6]                 @ 020E0898 000096e5
    bl       sub_02084F48             @ 020E089C a991feeb
    cmp      r4, r0                   @ 020E08A0 000054e1
    bne      loc_020E08B4             @ 020E08A4 0200001a
    mov      r0, r7                   @ 020E08A8 0700a0e1
    bl       sub_020E0628             @ 020E08AC 5dffffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020E08B0 f880bde8
loc_020E08B4:
    mov      r2, #0                   @ 020E08B4 0020a0e3
    mvn      r1, #0                   @ 020E08B8 0010e0e3

@ ======================================================================
@ sub_020E08BC  [arm]  addr=0x020E08BC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E08BC, sub_02084F14, sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E08BC:
    .arm
    add      r0, r6, r2, lsl #2       @ 020E08BC 020186e0
    strh     r1, [r0, #0x18]          @ 020E08C0 b811c0e1
    add      r2, r2, #1               @ 020E08C4 012082e2
    strh     r1, [r0, #0x1a]          @ 020E08C8 ba11c0e1
    cmp      r2, #4                   @ 020E08CC 040052e3
    blt      sub_020E08BC             @ 020E08D0 f9ffffba
    ldr      r0, [r6]                 @ 020E08D4 000096e5
    mov      r1, r4                   @ 020E08D8 0410a0e1
    mov      r2, r5                   @ 020E08DC 0520a0e1
    mov      r3, #0                   @ 020E08E0 0030a0e3
    bl       sub_02084F14             @ 020E08E4 8a91feeb
    mov      r0, r7                   @ 020E08E8 0700a0e1
    bl       sub_020E0628             @ 020E08EC 4dffffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020E08F0 f880bde8

@ ======================================================================
@ sub_020E08F4  [arm]  addr=0x020E08F4 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0918, sub_020E0924
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E08F4:
    .arm
    push     {r4, lr}                 @ 020E08F4 10402de9
    ldrsh    r3, [r1, #2]             @ 020E08F8 f230d1e1
    ldrsh    ip, [r1, #4]             @ 020E08FC f4c0d1e1
    ldrsh    lr, [r1, #6]             @ 020E0900 f6e0d1e1
    cmp      r3, #0                   @ 020E0904 000053e3
    blt      sub_020E0918             @ 020E0908 020000ba
    ldrsh    r2, [r0, #4]             @ 020E090C f420d0e1
    cmp      r3, r2                   @ 020E0910 020053e1
    blt      sub_020E0924             @ 020E0914 020000ba

@ ======================================================================
@ sub_020E0918  [arm]  addr=0x020E0918 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0918:
    .arm
    mov      r0, r1                   @ 020E0918 0100a0e1
    bl       sub_020E0628             @ 020E091C 41ffffeb
    pop      {r4, pc}                 @ 020E0920 1080bde8

@ ======================================================================
@ sub_020E0924  [arm]  addr=0x020E0924 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0924:
    .arm
    ldr      r2, [r0, #0xc]           @ 020E0924 0c2090e5
    mov      r0, #0x28                @ 020E0928 2800a0e3
    smlabb   r4, r3, r0, r2           @ 020E092C 832004e1
    mov      r3, #0                   @ 020E0930 0030a0e3
    mvn      r0, #0                   @ 020E0934 0000e0e3

@ ======================================================================
@ sub_020E0938  [arm]  addr=0x020E0938 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0938, sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0938:
    .arm
    add      r2, r4, r3, lsl #2       @ 020E0938 032184e0
    ldrsh    r2, [r2, #0x18]          @ 020E093C f821d2e1
    cmp      r2, r0                   @ 020E0940 000052e1
    beq      loc_020E0954             @ 020E0944 0200000a
    add      r3, r3, #1               @ 020E0948 013083e2
    cmp      r3, #4                   @ 020E094C 040053e3
    blt      sub_020E0938             @ 020E0950 f8ffffba
loc_020E0954:
    cmp      r3, #4                   @ 020E0954 040053e3
    bne      loc_020E0968             @ 020E0958 0200001a
    mov      r0, r1                   @ 020E095C 0100a0e1
    bl       sub_020E0628             @ 020E0960 30ffffeb
    pop      {r4, pc}                 @ 020E0964 1080bde8
loc_020E0968:
    add      r2, r4, r3, lsl #2       @ 020E0968 032184e0
    strh     ip, [r2, #0x18]          @ 020E096C b8c1c2e1
    mov      r0, r1                   @ 020E0970 0100a0e1
    strh     lr, [r2, #0x1a]          @ 020E0974 bae1c2e1
    bl       sub_020E0628             @ 020E0978 2affffeb
    pop      {r4, pc}                 @ 020E097C 1080bde8

@ ======================================================================
@ thunk_020E0980  [thumb]  addr=0x020E0980 size=0x70  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020E0980:
    .thumb
    eors     r0, r6                   @ 020E0980 7040
    push.w   {r0, ip, lr}             @ 020E0982 2de90150
    b        loc_020E0CCA             @ 020E0986 a0e1
    .word    0xE1D510F2          @ 020E0988
    .word    0xE1A06000          @ 020E098C
    .word    0xE1D540F4          @ 020E0990
    .word    0xE3510000          @ 020E0994
    .word    0xBA000002          @ 020E0998
    .word    0xE1D600F4          @ 020E099C
    .word    0xE1510000          @ 020E09A0
    .word    0xBA000002          @ 020E09A4
    .word    0xE1A00005          @ 020E09A8
    .word    0xEBFFFF1D          @ 020E09AC
    .word    0xE8BD8070          @ 020E09B0
    .word    0xE3540008          @ 020E09B4
    .word    0x3A000002          @ 020E09B8
    .word    0xE1A00005          @ 020E09BC
    .word    0xEBFFFF18          @ 020E09C0
    .word    0xE8BD8070          @ 020E09C4
    .word    0xE3A00028          @ 020E09C8
    .word    0xE1600081          @ 020E09CC
    .word    0xE596100C          @ 020E09D0
    .word    0xE7910000          @ 020E09D4
    .word    0xEBFE915A          @ 020E09D8
    .word    0xE0861104          @ 020E09DC
    .word    0xE5810010          @ 020E09E0
    .word    0xE1A00005          @ 020E09E4
    .word    0xEBFFFF0E          @ 020E09E8
    .word    0xE8BD8070          @ 020E09EC

@ ======================================================================
@ sub_020E09F0  [arm]  addr=0x020E09F0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0A1C, sub_020E0A28
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E09F0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020E09F0 f8432de9
    mov      r6, r1                   @ 020E09F4 0160a0e1
    ldrsh    r5, [r6, #2]             @ 020E09F8 f250d6e1
    mvn      r1, #0                   @ 020E09FC 0010e0e3
    mov      r7, r0                   @ 020E0A00 0070a0e1
    cmp      r5, r1                   @ 020E0A04 010055e1
    ldrsh    r2, [r6, #4]             @ 020E0A08 f420d6e1
    blt      sub_020E0A1C             @ 020E0A0C 020000ba
    ldrsh    r4, [r7, #4]             @ 020E0A10 f440d7e1
    cmp      r5, r4                   @ 020E0A14 040055e1
    blt      sub_020E0A28             @ 020E0A18 020000ba

@ ======================================================================
@ sub_020E0A1C  [arm]  addr=0x020E0A1C size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0A1C:
    .arm
    mov      r0, r6                   @ 020E0A1C 0600a0e1
    bl       sub_020E0628             @ 020E0A20 00ffffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020E0A24 f883bde8

@ ======================================================================
@ sub_020E0A28  [arm]  addr=0x020E0A28 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0A38, sub_020E0A44
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0A28:
    .arm
    cmp      r2, #0                   @ 020E0A28 000052e3
    blt      sub_020E0A38             @ 020E0A2C 010000ba
    cmp      r2, #0x7f                @ 020E0A30 7f0052e3
    ble      sub_020E0A44             @ 020E0A34 020000da

@ ======================================================================
@ sub_020E0A38  [arm]  addr=0x020E0A38 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0A38:
    .arm
    mov      r0, r6                   @ 020E0A38 0600a0e1
    bl       sub_020E0628             @ 020E0A3C f9feffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020E0A40 f883bde8

@ ======================================================================
@ sub_020E0A44  [arm]  addr=0x020E0A44 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0A44:
    .arm
    cmp      r5, r1                   @ 020E0A44 010055e1
    moveq    r5, #0                   @ 020E0A48 0050a003
    addne    r0, r5, #1               @ 020E0A4C 01008512
    lslne    r0, r0, #0x10            @ 020E0A50 0008a011
    asrne    r4, r0, #0x10            @ 020E0A54 4048a011
    cmp      r5, r4                   @ 020E0A58 040055e1
    bge      loc_020E0A88             @ 020E0A5C 090000aa
    and      sb, r2, #0xff            @ 020E0A60 ff9002e2
    mov      r8, #0x28                @ 020E0A64 2880a0e3

@ ======================================================================
@ sub_020E0A68  [arm]  addr=0x020E0A68 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02085004, sub_020E0A68, sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0A68:
    .arm
    mul      r0, r5, r8               @ 020E0A68 950800e0
    ldr      r2, [r7, #0xc]           @ 020E0A6C 0c2097e5
    mov      r1, sb                   @ 020E0A70 0910a0e1
    ldr      r0, [r2, r0]             @ 020E0A74 000092e7
    bl       sub_02085004             @ 020E0A78 6191feeb
    add      r5, r5, #1               @ 020E0A7C 015085e2
    cmp      r5, r4                   @ 020E0A80 040055e1
    blt      sub_020E0A68             @ 020E0A84 f7ffffba
loc_020E0A88:
    mov      r0, r6                   @ 020E0A88 0600a0e1
    bl       sub_020E0628             @ 020E0A8C e5feffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020E0A90 f883bde8

@ ======================================================================
@ sub_020E0A94  [arm]  addr=0x020E0A94 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0AC0, sub_020E0ACC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E0A94:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020E0A94 f8432de9
    mov      r6, r1                   @ 020E0A98 0160a0e1
    ldrsh    r5, [r6, #2]             @ 020E0A9C f250d6e1
    mvn      r1, #0                   @ 020E0AA0 0010e0e3
    mov      r7, r0                   @ 020E0AA4 0070a0e1
    cmp      r5, r1                   @ 020E0AA8 010055e1
    ldrsh    r2, [r6, #4]             @ 020E0AAC f420d6e1
    blt      sub_020E0AC0             @ 020E0AB0 020000ba
    ldrsh    r4, [r7, #4]             @ 020E0AB4 f440d7e1
    cmp      r5, r4                   @ 020E0AB8 040055e1
    blt      sub_020E0ACC             @ 020E0ABC 020000ba

@ ======================================================================
@ sub_020E0AC0  [arm]  addr=0x020E0AC0 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0AC0:
    .arm
    mov      r0, r6                   @ 020E0AC0 0600a0e1
    bl       sub_020E0628             @ 020E0AC4 d7feffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020E0AC8 f883bde8

@ ======================================================================
@ sub_020E0ACC  [arm]  addr=0x020E0ACC size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0ADC, sub_020E0AE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0ACC:
    .arm
    cmp      r2, #0                   @ 020E0ACC 000052e3
    blt      sub_020E0ADC             @ 020E0AD0 010000ba
    cmp      r2, #3                   @ 020E0AD4 030052e3
    ble      sub_020E0AE8             @ 020E0AD8 020000da

@ ======================================================================
@ sub_020E0ADC  [arm]  addr=0x020E0ADC size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0ADC:
    .arm
    mov      r0, r6                   @ 020E0ADC 0600a0e1
    bl       sub_020E0628             @ 020E0AE0 d0feffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020E0AE4 f883bde8

@ ======================================================================
@ sub_020E0AE8  [arm]  addr=0x020E0AE8 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0AE8:
    .arm
    cmp      r5, r1                   @ 020E0AE8 010055e1
    moveq    r5, #0                   @ 020E0AEC 0050a003
    addne    r0, r5, #1               @ 020E0AF0 01008512
    lslne    r0, r0, #0x10            @ 020E0AF4 0008a011
    asrne    r4, r0, #0x10            @ 020E0AF8 4048a011
    cmp      r5, r4                   @ 020E0AFC 040055e1
    bge      loc_020E0B2C             @ 020E0B00 090000aa
    and      sb, r2, #0xff            @ 020E0B04 ff9002e2
    mov      r8, #0x28                @ 020E0B08 2880a0e3

@ ======================================================================
@ sub_020E0B0C  [arm]  addr=0x020E0B0C size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02085028, sub_020E0B0C, sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0B0C:
    .arm
    mul      r0, r5, r8               @ 020E0B0C 950800e0
    ldr      r2, [r7, #0xc]           @ 020E0B10 0c2097e5
    mov      r1, sb                   @ 020E0B14 0910a0e1
    ldr      r0, [r2, r0]             @ 020E0B18 000092e7
    bl       sub_02085028             @ 020E0B1C 4191feeb
    add      r5, r5, #1               @ 020E0B20 015085e2
    cmp      r5, r4                   @ 020E0B24 040055e1
    blt      sub_020E0B0C             @ 020E0B28 f7ffffba
loc_020E0B2C:
    mov      r0, r6                   @ 020E0B2C 0600a0e1
    bl       sub_020E0628             @ 020E0B30 bcfeffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020E0B34 f883bde8

@ ======================================================================
@ sub_020E0B38  [arm]  addr=0x020E0B38 size=0xD4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E0B38:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020E0B38 f0412de9
    mov      r8, r0                   @ 020E0B3C 0080a0e1
    mov      r4, r8                   @ 020E0B40 0840a0e1
    .thumb
loc_020E0B44:
    str      r0, [r0, r0]             @ 020E0B44 0050
    b        loc_020E12AA             @ 020E0B46 b0e3
    .word    0x1A00002D          @ 020E0B48
    .word    0xE2026001          @ 020E0B4C
    .word    0xE2027002          @ 020E0B50
    .word    0xE1A00001          @ 020E0B54
    .word    0xEBFFFEB2          @ 020E0B58
    .word    0xE1A01000          @ 020E0B5C
    .word    0xE1D100F0          @ 020E0B60
    .word    0xE3500002          @ 020E0B64
    .word    0xCA000001          @ 020E0B68
    .word    0x0A000021          @ 020E0B6C
    .word    0xEA000021          @ 020E0B70
    .word    0xE240000B          @ 020E0B74
    .word    0xE3500009          @ 020E0B78
    .word    0x908FF100          @ 020E0B7C
    .word    0xEA00001D          @ 020E0B80
    .word    0xEA000008          @ 020E0B84
    .word    0xEA00000B          @ 020E0B88
    .word    0xEA00000E          @ 020E0B8C
    .word    0xEA000012          @ 020E0B90
    .word    0xEA000018          @ 020E0B94
    .word    0xEA000017          @ 020E0B98
    .word    0xEA000016          @ 020E0B9C
    .word    0xEA000015          @ 020E0BA0
    .word    0xEA000014          @ 020E0BA4
    .word    0xEA000012          @ 020E0BA8
    .word    0xE2880001          @ 020E0BAC
    .word    0xE1A00800          @ 020E0BB0
    .word    0xE1A08840          @ 020E0BB4
    .word    0xEA00000F          @ 020E0BB8
    .word    0xE1580004          @ 020E0BBC
    .word    0x1A00000D          @ 020E0BC0
    .word    0xE3560000          @ 020E0BC4
    .word    0xEA000002          @ 020E0BC8
    .word    0xE1580004          @ 020E0BCC
    .word    0x1A000009          @ 020E0BD0
    .word    0xE3570000          @ 020E0BD4
    .word    0x11A05001          @ 020E0BD8
    .word    0xEA000006          @ 020E0BDC
    .word    0xE1580004          @ 020E0BE0
    .word    0x12480001          @ 020E0BE4
    .word    0x11A00800          @ 020E0BE8
    .word    0x01A05001          @ 020E0BEC
    .word    0x11A08840          @ 020E0BF0
    .word    0xEA000000          @ 020E0BF4
    .word    0xE1A05001          @ 020E0BF8
    .word    0xE3550000          @ 020E0BFC
    .word    0x0AFFFFD3          @ 020E0C00
    .word    0xE1A00005          @ 020E0C04
    .word    0xE8BD81F0          @ 020E0C08

@ ======================================================================
@ sub_020E0C0C  [arm]  addr=0x020E0C0C size=0x8C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0C0C:
    .arm
    cmp      r1, #7                   @ 020E0C0C 070051e3
    mov      r3, #0                   @ 020E0C10 0030a0e3
    addls    pc, pc, r1, lsl #2       @ 020E0C14 01f18f90
    b        loc_020E0C90             @ 020E0C18 1c0000ea
    .word    0xEA00000A          @ 020E0C1C
    .hword   0x000C              @ 020E0C20
    .thumb
loc_020E0C22:
    and.w    r0, r0, lr               @ 020E0C22 00ea0e00
    and.w    r0, r0, r0, lsr #32      @ 020E0C26 00ea1000
    and.w    r0, r0, r2, lsr #32      @ 020E0C2A 00ea1200
    and.w    r0, r0, r4, lsr #32      @ 020E0C2E 00ea1400
    and.w    r0, r0, r0               @ 020E0C32 00ea0000
    and.w    r0, r0, r1               @ 020E0C36 00ea0100
    and.w    r0, r0, r2               @ 020E0C3A 00ea0200
    b        loc_020E0E62             @ 020E0C3E 10e1
    .word    0xEA000005          @ 020E0C40
    .word    0xE1100002          @ 020E0C44
    .word    0xEA000000          @ 020E0C48
    .word    0xE1500002          @ 020E0C4C
    .word    0x03A03001          @ 020E0C50
    .word    0xEA00000D          @ 020E0C54
    .word    0xE1500002          @ 020E0C58
    .word    0x13A03001          @ 020E0C5C
    .word    0xEA00000A          @ 020E0C60
    .word    0xE1500002          @ 020E0C64
    .word    0xD3A03001          @ 020E0C68
    .word    0xEA000007          @ 020E0C6C
    .word    0xE1500002          @ 020E0C70
    .word    0xB3A03001          @ 020E0C74
    .word    0xEA000004          @ 020E0C78
    .word    0xE1500002          @ 020E0C7C
    .word    0xA3A03001          @ 020E0C80
    .word    0xEA000001          @ 020E0C84
    .word    0xE1500002          @ 020E0C88
    .word    0xC3A03001          @ 020E0C8C
    .arm
loc_020E0C90:
    mov      r0, r3                   @ 020E0C90 0300a0e1
    bx       lr                       @ 020E0C94 1eff2fe1

@ ======================================================================
@ sub_020E0C98  [arm]  addr=0x020E0C98 size=0x88  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E0C98:
    .arm
    push     {r3, r4, r5, lr}         @ 020E0C98 38402de9
    mov      r4, r1                   @ 020E0C9C 0140a0e1
    ldrsh    ip, [r4, #4]             @ 020E0CA0 f4c0d4e1
    mov      r5, r0                   @ 020E0CA4 0050a0e1
    ldrsh    r1, [r4, #2]             @ 020E0CA8 f210d4e1
    ldrsh    r2, [r4, #6]             @ 020E0CAC f620d4e1
    cmp      ip, #8                   @ 020E0CB0 08005ce3
    .thumb
loc_020E0CB4:
    movs     r2, r0                   @ 020E0CB4 0200
    subs     r2, #0                   @ 020E0CB6 003a
    movs     r4, r0                   @ 020E0CB8 0400
    b        loc_020E0FFE             @ 020E0CBA a0e1
    .word    0xEBFFFE59          @ 020E0CBC
    .word    0xE8BD8038          @ 020E0CC0
    .word    0xE1D533F2          @ 020E0CC4
    .hword   0x010C              @ 020E0CC8
loc_020E0CCA:
    b        loc_020E0DD8             @ 020E0CCA 85e0
    .word    0xE2833001          @ 020E0CCC
    .word    0xE1C533B2          @ 020E0CD0
    .word    0xE5900010          @ 020E0CD4
    .word    0xEBFFFFCB          @ 020E0CD8
    .word    0xE3500000          @ 020E0CDC
    .word    0xE1D503F2          @ 020E0CE0
    .word    0x0A000009          @ 020E0CE4
    .word    0xE3A01001          @ 020E0CE8
    .word    0xE2400001          @ 020E0CEC
    .word    0xE1A00011          @ 020E0CF0
    .word    0xE1D523B0          @ 020E0CF4
    .word    0xE1A00800          @ 020E0CF8
    .word    0xE1821820          @ 020E0CFC
    .word    0xE1A00004          @ 020E0D00
    .word    0xE1C513B0          @ 020E0D04
    .word    0xEBFFFE46          @ 020E0D08
    .word    0xE8BD8038          @ 020E0D0C
    .word    0xE1A01004          @ 020E0D10
    .word    0xE3A02007          @ 020E0D14
    .word    0xEBFFFF86          @ 020E0D18
    .word    0xE8BD8038          @ 020E0D1C

@ ======================================================================
@ sub_020E0D20  [arm]  addr=0x020E0D20 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0B38, sub_020E0628
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E0D20:
    .arm
    push     {r3, lr}                 @ 020E0D20 08402de9
    ldrsh    lr, [r0, #0x32]          @ 020E0D24 f2e3d0e1
    ldrh     r3, [r0, #0x30]          @ 020E0D28 b033d0e1
    mov      ip, #1                   @ 020E0D2C 01c0a0e3
    sub      r2, lr, #1               @ 020E0D30 01204ee2
    tst      r3, ip, lsl r2           @ 020E0D34 1c0213e1
    lsl      r2, ip, r2               @ 020E0D38 1c22a0e1
    beq      loc_020E0D50             @ 020E0D3C 0300000a
    mov      r0, lr                   @ 020E0D40 0e00a0e1
    mov      r2, #4                   @ 020E0D44 0420a0e3
    bl       sub_020E0B38             @ 020E0D48 7affffeb
    pop      {r3, pc}                 @ 020E0D4C 0880bde8
loc_020E0D50:
    lsl      r2, r2, #0x10            @ 020E0D50 0228a0e1
    orr      r2, r3, r2, lsr #16      @ 020E0D54 222883e1
    strh     r2, [r0, #0x30]          @ 020E0D58 b023c0e1
    mov      r0, r1                   @ 020E0D5C 0100a0e1
    bl       sub_020E0628             @ 020E0D60 30feffeb
    pop      {r3, pc}                 @ 020E0D64 0880bde8

@ ======================================================================
@ sub_020E0D68  [arm]  addr=0x020E0D68 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0B38, sub_020E0C0C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E0D68:
    .arm
    push     {r4, r5, r6, lr}         @ 020E0D68 70402de9
    mov      r6, r0                   @ 020E0D6C 0060a0e1
    ldrsh    r0, [r6, #0x32]          @ 020E0D70 f203d6e1
    ldrh     r3, [r6, #0x30]          @ 020E0D74 b033d6e1
    mov      r5, r1                   @ 020E0D78 0150a0e1
    sub      r2, r0, #1               @ 020E0D7C 012040e2
    mov      r4, #1                   @ 020E0D80 0140a0e3
    tst      r3, r4, lsl r2           @ 020E0D84 140213e1
    ldrsh    ip, [r5, #2]             @ 020E0D88 f2c0d5e1
    ldrsh    r3, [r5, #4]             @ 020E0D8C f430d5e1
    ldrsh    r2, [r5, #6]             @ 020E0D90 f620d5e1
    beq      loc_020E0DA4             @ 020E0D94 0200000a
    mov      r2, #4                   @ 020E0D98 0420a0e3
    bl       sub_020E0B38             @ 020E0D9C 65ffffeb
    pop      {r4, r5, r6, pc}         @ 020E0DA0 7080bde8
loc_020E0DA4:
    add      r0, r6, r3, lsl #2       @ 020E0DA4 030186e0
    ldr      r0, [r0, #0x10]          @ 020E0DA8 100090e5
    mov      r1, ip                   @ 020E0DAC 0c10a0e1
    bl       sub_020E0C0C             @ 020E0DB0 95ffffeb
    cmp      r0, #0                   @ 020E0DB4 000050e3
    beq      loc_020E0DE4             @ 020E0DB8 0900000a
    ldrsh    r1, [r6, #0x32]          @ 020E0DBC f213d6e1
    ldrh     r2, [r6, #0x30]          @ 020E0DC0 b023d6e1
    mov      r0, r5                   @ 020E0DC4 0500a0e1
    sub      r1, r1, #1               @ 020E0DC8 011041e2
    lsl      r1, r4, r1               @ 020E0DCC 1411a0e1
    lsl      r1, r1, #0x10            @ 020E0DD0 0118a0e1
    orr      r1, r2, r1, lsr #16      @ 020E0DD4 211882e1
    .thumb
loc_020E0DD8:
    asrs     r0, r6, #0xe             @ 020E0DD8 b013
    b        loc_020E116A             @ 020E0DDA c6e1
    .word    0xEBFFFE11          @ 020E0DDC
    .word    0xE8BD8070          @ 020E0DE0
    .arm
loc_020E0DE4:
    ldrsh    r0, [r6, #0x32]          @ 020E0DE4 f203d6e1
    mov      r1, r5                   @ 020E0DE8 0510a0e1
    mov      r2, #7                   @ 020E0DEC 0720a0e3
    bl       sub_020E0B38             @ 020E0DF0 50ffffeb
    pop      {r4, r5, r6, pc}         @ 020E0DF4 7080bde8

@ ======================================================================
@ sub_020E0DF8  [arm]  addr=0x020E0DF8 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0628
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E0DF8:
    .arm
    push     {r3, lr}                 @ 020E0DF8 08402de9
    ldrsh    r2, [r0, #0x32]          @ 020E0DFC f223d0e1
    mov      ip, #1                   @ 020E0E00 01c0a0e3
    ldrh     lr, [r0, #0x30]          @ 020E0E04 b0e3d0e1
    sub      r3, r2, #1               @ 020E0E08 013042e2
    mvn      r2, ip, lsl r3           @ 020E0E0C 1c23e0e1
    lsl      r2, r2, #0x10            @ 020E0E10 0228a0e1
    and      r2, lr, r2, lsr #16      @ 020E0E14 22280ee0
    strh     r2, [r0, #0x30]          @ 020E0E18 b023c0e1
    strh     r3, [r0, #0x32]          @ 020E0E1C b233c0e1
    mov      r0, r1                   @ 020E0E20 0100a0e1
    bl       sub_020E0628             @ 020E0E24 fffdffeb
    pop      {r3, pc}                 @ 020E0E28 0880bde8

@ ======================================================================
@ sub_020E0E2C  [arm]  addr=0x020E0E2C size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208C1D4, sub_020E0628
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E0E2C:
    .arm
    push     {r4, lr}                 @ 020E0E2C 10402de9
    mov      r4, r1                   @ 020E0E30 0140a0e1
    ldrsh    r0, [r4, #2]             @ 020E0E34 f200d4e1
    bl       sub_0208C1D4             @ 020E0E38 e5acfeeb
    mov      r0, r4                   @ 020E0E3C 0400a0e1
    bl       sub_020E0628             @ 020E0E40 f8fdffeb
    pop      {r4, pc}                 @ 020E0E44 1080bde8

@ ======================================================================
@ sub_020E0E48  [arm]  addr=0x020E0E48 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0E68, sub_020E0628
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E0E48:
    .arm
    push     {r3, lr}                 @ 020E0E48 08402de9
    ldrsh    r2, [r1, #2]             @ 020E0E4C f220d1e1
    ldrsh    r3, [r1, #4]             @ 020E0E50 f430d1e1
    cmp      r2, #8                   @ 020E0E54 080052e3
    blo      sub_020E0E68             @ 020E0E58 0200003a
    mov      r0, r1                   @ 020E0E5C 0100a0e1
    bl       sub_020E0628             @ 020E0E60 f0fdffeb
    pop      {r3, pc}                 @ 020E0E64 0880bde8

@ ======================================================================
@ sub_020E0E68  [arm]  addr=0x020E0E68 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0628
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0E68:
    .arm
    add      r2, r0, r2, lsl #2       @ 020E0E68 022180e0
    mov      r0, r1                   @ 020E0E6C 0100a0e1
    str      r3, [r2, #0x10]          @ 020E0E70 103082e5
    bl       sub_020E0628             @ 020E0E74 ebfdffeb
    pop      {r3, pc}                 @ 020E0E78 0880bde8
    .word    0xE59FC004          @ 020E0E7C
    .word    0xE1A00001          @ 020E0E80
    .word    0xE12FFF1C          @ 020E0E84
    .word    0x020E0628          @ 020E0E88 | func pointer -> sub_020E0628
    .word    0xE59FC004          @ 020E0E8C
    .word    0xE1A00001          @ 020E0E90
    .word    0xE12FFF1C          @ 020E0E94
    .word    0x020E0628          @ 020E0E98 | func pointer -> sub_020E0628
    .word    0xE59FC004          @ 020E0E9C
    .word    0xE1A00001          @ 020E0EA0
    .word    0xE12FFF1C          @ 020E0EA4
    .word    0x020E0628          @ 020E0EA8 | func pointer -> sub_020E0628

@ ======================================================================
@ sub_020E0EAC  [arm]  addr=0x020E0EAC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0EAC:
    .arm
    ldr      r1, [pc, #8]             @ 020E0EAC 08109fe5 | ptr 0x02143E64
    lsl      r0, r0, #1               @ 020E0EB0 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0EB4 f00091e1
    bx       lr                       @ 020E0EB8 1eff2fe1
    .word    0x02143E64          @ 020E0EBC

@ ======================================================================
@ sub_020E0EC0  [arm]  addr=0x020E0EC0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0EC0:
    .arm
    ldr      r1, [pc, #8]             @ 020E0EC0 08109fe5 | ptr 0x02143E94
    lsl      r0, r0, #1               @ 020E0EC4 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0EC8 f00091e1
    bx       lr                       @ 020E0ECC 1eff2fe1
    .word    0x02143E94          @ 020E0ED0

@ ======================================================================
@ sub_020E0ED4  [arm]  addr=0x020E0ED4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E0ED4:
    .arm
    ldr      r1, [pc, #8]             @ 020E0ED4 08109fe5 | ptr 0x02143FAC
    lsl      r0, r0, #1               @ 020E0ED8 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0EDC f00091e1
    bx       lr                       @ 020E0EE0 1eff2fe1
    .word    0x02143FAC          @ 020E0EE4

@ ======================================================================
@ sub_020E0EE8  [arm]  addr=0x020E0EE8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E0EE8:
    .arm
    ldr      r1, [pc, #8]             @ 020E0EE8 08109fe5 | ptr 0x02143F2C
    lsl      r0, r0, #1               @ 020E0EEC 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0EF0 f00091e1
    bx       lr                       @ 020E0EF4 1eff2fe1
    .word    0x02143F2C          @ 020E0EF8

@ ======================================================================
@ sub_020E0EFC  [arm]  addr=0x020E0EFC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0EFC:
    .arm
    ldr      r1, [pc, #8]             @ 020E0EFC 08109fe5 | ptr 0x02143EC4
    lsl      r0, r0, #1               @ 020E0F00 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0F04 f00091e1
    bx       lr                       @ 020E0F08 1eff2fe1
    .word    0x02143EC4          @ 020E0F0C

@ ======================================================================
@ sub_020E0F10  [arm]  addr=0x020E0F10 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0F10:
    .arm
    ldr      r1, [pc, #8]             @ 020E0F10 08109fe5 | ptr 0x02143E04
    lsl      r0, r0, #1               @ 020E0F14 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0F18 f00091e1
    bx       lr                       @ 020E0F1C 1eff2fe1
    .word    0x02143E04          @ 020E0F20

@ ======================================================================
@ sub_020E0F24  [arm]  addr=0x020E0F24 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0F24:
    .arm
    ldr      r1, [pc, #8]             @ 020E0F24 08109fe5 | ptr 0x02143EF4
    lsl      r0, r0, #1               @ 020E0F28 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0F2C f00091e1
    bx       lr                       @ 020E0F30 1eff2fe1
    .word    0x02143EF4          @ 020E0F34

@ ======================================================================
@ sub_020E0F38  [arm]  addr=0x020E0F38 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0F38:
    .arm
    ldr      r1, [pc, #8]             @ 020E0F38 08109fe5 | ptr 0x021443BC
    lsl      r0, r0, #1               @ 020E0F3C 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0F40 f00091e1
    bx       lr                       @ 020E0F44 1eff2fe1
    .word    0x021443BC          @ 020E0F48

@ ======================================================================
@ sub_020E0F4C  [arm]  addr=0x020E0F4C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0F4C:
    .arm
    ldr      r1, [pc, #8]             @ 020E0F4C 08109fe5 | ptr 0x021441B4
    lsl      r0, r0, #1               @ 020E0F50 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0F54 f00091e1
    bx       lr                       @ 020E0F58 1eff2fe1
    .word    0x021441B4          @ 020E0F5C

@ ======================================================================
@ sub_020E0F60  [arm]  addr=0x020E0F60 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0F60:
    .arm
    ldr      r1, [pc, #8]             @ 020E0F60 08109fe5 | ptr 0x02143E34
    lsl      r0, r0, #1               @ 020E0F64 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0F68 f00091e1
    bx       lr                       @ 020E0F6C 1eff2fe1
    .word    0x02143E34          @ 020E0F70

@ ======================================================================
@ sub_020E0F74  [arm]  addr=0x020E0F74 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0F74:
    .arm
    ldr      r1, [pc, #8]             @ 020E0F74 08109fe5 | ptr 0x02143DEC
    lsl      r0, r0, #1               @ 020E0F78 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0F7C f00091e1
    bx       lr                       @ 020E0F80 1eff2fe1
    .word    0x02143DEC          @ 020E0F84

@ ======================================================================
@ sub_020E0F88  [arm]  addr=0x020E0F88 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0F88:
    .arm
    ldr      r1, [pc, #8]             @ 020E0F88 08109fe5 | ptr 0x0214403C
    lsl      r0, r0, #1               @ 020E0F8C 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0F90 f00091e1
    bx       lr                       @ 020E0F94 1eff2fe1
    .word    0x0214403C          @ 020E0F98

@ ======================================================================
@ sub_020E0F9C  [arm]  addr=0x020E0F9C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0F9C:
    .arm
    ldr      r1, [pc, #8]             @ 020E0F9C 08109fe5 | ptr 0x0214409C
    lsl      r0, r0, #1               @ 020E0FA0 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0FA4 f00091e1
    bx       lr                       @ 020E0FA8 1eff2fe1
    .word    0x0214409C          @ 020E0FAC

@ ======================================================================
@ sub_020E0FB0  [arm]  addr=0x020E0FB0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E0FB0:
    .arm
    ldr      r1, [pc, #8]             @ 020E0FB0 08109fe5 | ptr 0x021444C4
    lsl      r0, r0, #1               @ 020E0FB4 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0FB8 f00091e1
    bx       lr                       @ 020E0FBC 1eff2fe1
    .word    0x021444C4          @ 020E0FC0

@ ======================================================================
@ sub_020E0FC4  [arm]  addr=0x020E0FC4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0FC4:
    .arm
    ldr      r1, [pc, #8]             @ 020E0FC4 08109fe5 | ptr 0x02143F64
    lsl      r0, r0, #1               @ 020E0FC8 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0FCC f00091e1
    bx       lr                       @ 020E0FD0 1eff2fe1
    .word    0x02143F64          @ 020E0FD4

@ ======================================================================
@ sub_020E0FD8  [arm]  addr=0x020E0FD8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0FD8:
    .arm
    ldr      r1, [pc, #8]             @ 020E0FD8 08109fe5 | ptr 0x02143FF4
    lsl      r0, r0, #1               @ 020E0FDC 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0FE0 f00091e1
    bx       lr                       @ 020E0FE4 1eff2fe1
    .word    0x02143FF4          @ 020E0FE8

@ ======================================================================
@ sub_020E0FEC  [arm]  addr=0x020E0FEC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E0FEC:
    .arm
    ldr      r1, [pc, #8]             @ 020E0FEC 08109fe5 | ptr 0x021442EC
    lsl      r0, r0, #1               @ 020E0FF0 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E0FF4 f00091e1
    bx       lr                       @ 020E0FF8 1eff2fe1
    .hword   0x42EC              @ 020E0FFC
    .thumb
loc_020E0FFE:
    lsls     r4, r2, #8               @ 020E0FFE 1402

@ ======================================================================
@ thunk_020E1000  [thumb]  addr=0x020E1000 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020E1000:
    .thumb
    asrs     r0, r1, #0x20            @ 020E1000 0810
    b        loc_020E0B44             @ 020E1002 9fe5
    .word    0xE1A00080          @ 020E1004
    .word    0xE19100F0          @ 020E1008
    .word    0xE12FFF1E          @ 020E100C
    .word    0x0214424C          @ 020E1010

@ ======================================================================
@ sub_020E1014  [arm]  addr=0x020E1014 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E1014:
    .arm
    ldr      r1, [pc, #8]             @ 020E1014 08109fe5 | ptr 0x0214411C
    lsl      r0, r0, #1               @ 020E1018 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E101C f00091e1
    bx       lr                       @ 020E1020 1eff2fe1
    .word    0x0214411C          @ 020E1024

@ ======================================================================
@ sub_020E1028  [arm]  addr=0x020E1028 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E124C, sub_020C7E50, sub_020C6B4C, thunk_020E1260, sub_020C6D20, sub_020E10F8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E1028:
    .arm
    push     {r4, r5, r6, lr}         @ 020E1028 70402de9
    mov      r4, r0                   @ 020E102C 0040a0e1
    ldr      r0, [r4, #0x44]          @ 020E1030 440094e5
    mov      r6, #0                   @ 020E1034 0060a0e3
    ldrsh    r2, [r0]                 @ 020E1038 f020d0e1
    ldr      r1, [r4, #0x8c]          @ 020E103C 8c1094e5
    mov      r0, r6                   @ 020E1040 0600a0e1
    add      r2, r4, r2, lsl #2       @ 020E1044 022184e0
    ldr      r2, [r2, #0x74]          @ 020E1048 742092e5
    str      r2, [r1, #0x1cc]         @ 020E104C cc2181e5
    ldr      r2, [r4, #0x4c]          @ 020E1050 4c2094e5
    ldr      r1, [r4, #0x8c]          @ 020E1054 8c1094e5
    ldrsh    r2, [r2]                 @ 020E1058 f020d2e1
    add      r1, r1, #0x200           @ 020E105C 021c81e2
    strh     r2, [r1, #0x18]          @ 020E1060 b821c1e1
    bl       sub_020E124C             @ 020E1064 780000eb
    mov      r5, #1                   @ 020E1068 0150a0e3
    mov      r1, r0                   @ 020E106C 0010a0e1
    mov      r0, r4                   @ 020E1070 0400a0e1
    mov      r2, r5                   @ 020E1074 0520a0e1
    bl       sub_020C7E50             @ 020E1078 749bffeb
    mov      r0, r4                   @ 020E107C 0400a0e1
    mov      r1, r6                   @ 020E1080 0610a0e1
    bl       sub_020C6B4C             @ 020E1084 b096ffeb
    mov      r0, r6                   @ 020E1088 0600a0e1
    bl       thunk_020E1260           @ 020E108C 730000eb
    mov      r2, r5                   @ 020E1090 0520a0e1
    mov      r1, r0                   @ 020E1094 0010a0e1
    mov      r0, r4                   @ 020E1098 0400a0e1
    bl       sub_020C6D20             @ 020E109C 1f97ffeb
    mov      r0, r4                   @ 020E10A0 0400a0e1
    bl       sub_020E10F8             @ 020E10A4 130000eb
    ldr      r1, [r4, #0x8c]          @ 020E10A8 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020E10AC d40191e5
    orr      r0, r0, #1               @ 020E10B0 010080e3
    str      r0, [r1, #0x1d4]         @ 020E10B4 d40181e5
    pop      {r4, r5, r6, pc}         @ 020E10B8 7080bde8

@ ======================================================================
@ sub_020E10BC  [arm]  addr=0x020E10BC size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020E1148
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E10BC:
    .arm
    push     {r3, lr}                 @ 020E10BC 08402de9
    bl       task_get_current         @ 020E10C0 1e60feeb
    bl       sub_020E1148             @ 020E10C4 1f0000eb
    pop      {r3, pc}                 @ 020E10C8 0880bde8

@ ======================================================================
@ sub_020E10CC  [arm]  addr=0x020E10CC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020C6B4C, sub_020B3A28, sub_020C7EFC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E10CC:
    .arm
    push     {r3, r4, r5, lr}         @ 020E10CC 38402de9
    bl       task_get_current         @ 020E10D0 1a60feeb
    mov      r4, #1                   @ 020E10D4 0140a0e3
    mov      r5, r0                   @ 020E10D8 0050a0e1
    mov      r1, r4                   @ 020E10DC 0410a0e1
    bl       sub_020C6B4C             @ 020E10E0 9996ffeb
    bl       sub_020B3A28             @ 020E10E4 4f4affeb
    mov      r0, r5                   @ 020E10E8 0500a0e1
    mov      r1, r4                   @ 020E10EC 0410a0e1
    bl       sub_020C7EFC             @ 020E10F0 819bffeb
    pop      {r3, r4, r5, pc}         @ 020E10F4 3880bde8

@ ======================================================================
@ sub_020E10F8  [arm]  addr=0x020E10F8 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020B3974
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E10F8:
    .arm
    push     {r3, lr}                 @ 020E10F8 08402de9
    sub      sp, sp, #0x10            @ 020E10FC 10d04de2
    ldr      r2, [r0, #0x20]          @ 020E1100 202090e5
    mov      r1, #1                   @ 020E1104 0110a0e3
    str      r2, [sp]                 @ 020E1108 00208de5
    ldr      r3, [r0, #0x24]          @ 020E110C 243090e5
    mov      r2, #0x20                @ 020E1110 2020a0e3
    strh     r1, [sp, #8]             @ 020E1114 b810cde1
    str      r3, [sp, #4]             @ 020E1118 04308de5
    ldr      r3, [r0, #0x2c]          @ 020E111C 2c3090e5
    add      r1, sp, #0               @ 020E1120 00108de2
    strh     r3, [sp, #0xa]           @ 020E1124 ba30cde1
    strh     r2, [sp, #0xc]           @ 020E1128 bc20cde1
    ldr      r2, [r0, #0x8c]          @ 020E112C 8c2090e5
    mov      r0, #0x200               @ 020E1130 020ca0e3
    ldr      r2, [r2, #0x1cc]         @ 020E1134 cc2192e5
    ldrsh    r2, [r2, #0xc]           @ 020E1138 fc20d2e1
    bl       thunk_020B3974           @ 020E113C 0c4affeb
    add      sp, sp, #0x10            @ 020E1140 10d08de2
    pop      {r3, pc}                 @ 020E1144 0880bde8

@ ======================================================================
@ sub_020E1148  [arm]  addr=0x020E1148 size=0x104  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E1148:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 020E1148 f0402de9
    sub      sp, sp, #0x14            @ 020E114C 14d04de2
    mov      r4, r0                   @ 020E1150 0040a0e1
    ldr      r0, [r4, #0x8c]          @ 020E1154 8c0094e5
    mov      r7, #0                   @ 020E1158 0070a0e3
    ldr      r0, [r0, #0x1d4]         @ 020E115C d40190e5
    tst      r0, #0x10000000          @ 020E1160 010210e3
    addne    sp, sp, #0x14            @ 020E1164 14d08d12
    popne    {r4, r5, r6, r7, pc}     @ 020E1168 f080bd18
    .thumb
    str      r3, [r2, #0x48]          @ 020E116C 9364
    .hword   0xEBFE              @ 020E116E
    .word    0xE1A06000          @ 020E1170
    .word    0xE1A00007          @ 020E1174
    .word    0xEB00003C          @ 020E1178
    .word    0xE3A05001          @ 020E117C
    .word    0xE1A01000          @ 020E1180
    .word    0xE1A00007          @ 020E1184
    .word    0xE1A02005          @ 020E1188
    .word    0xEBFF5E5E          @ 020E118C
    .word    0xE1A00007          @ 020E1190
    .word    0xEB000035          @ 020E1194
    .word    0xE1A01000          @ 020E1198
    .word    0xE1A00005          @ 020E119C
    .word    0xE1A02005          @ 020E11A0
    .word    0xEBFF5E58          @ 020E11A4
    .word    0xE3160002          @ 020E11A8
    .word    0x1A000001          @ 020E11AC
    .word    0xE3500000          @ 020E11B0
    .word    0x1A000000          @ 020E11B4
    .word    0xE3A07001          @ 020E11B8
    .word    0xE3570000          @ 020E11BC
    .word    0x0A000007          @ 020E11C0
    .word    0xE3570001          @ 020E11C4
    .word    0x1A000005          @ 020E11C8
    .word    0xEBFF9C50          @ 020E11CC
    .word    0xE594108C          @ 020E11D0
    .word    0xE3A02009          @ 020E11D4
    .word    0xE3A00002          @ 020E11D8
    .word    0xE58121D8          @ 020E11DC
    .word    0xEBFEABFB          @ 020E11E0
    .word    0xE594108C          @ 020E11E4
    .word    0xE59101D4          @ 020E11E8
    .word    0xE3100001          @ 020E11EC
    .word    0x028DD014          @ 020E11F0
    .word    0x08BD80F0          @ 020E11F4
    .word    0xE2810C02          @ 020E11F8
    .word    0xE1D011F8          @ 020E11FC
    .word    0xE3A0200E          @ 020E1200
    .word    0xE28D0004          @ 020E1204
    .word    0xE24DC00C          @ 020E1208
    .word    0xE58D2004          @ 020E120C
    .word    0xE1CD10BC          @ 020E1210
    .word    0xE890000F          @ 020E1214
    .word    0xE88C000F          @ 020E1218
    .word    0xE594001C          @ 020E121C
    .word    0xE89C000E          @ 020E1220
    .word    0xE2600001          @ 020E1224
    .word    0xE1A00800          @ 020E1228
    .word    0xE1A00840          @ 020E122C
    .word    0xEBFF6A07          @ 020E1230
    .word    0xE594108C          @ 020E1234
    .word    0xE59101D4          @ 020E1238
    .word    0xE3C00001          @ 020E123C
    .word    0xE58101D4          @ 020E1240
    .word    0xE28DD014          @ 020E1244
    .word    0xE8BD80F0          @ 020E1248

@ ======================================================================
@ sub_020E124C  [arm]  addr=0x020E124C size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E124C:
    .arm
    ldr      r2, [pc, #8]             @ 020E124C 08209fe5 | ptr 0x0214460C
    mov      r1, #0xa                 @ 020E1250 0a10a0e3
    mla      r0, r1, r0, r2           @ 020E1254 912020e0
    bx       lr                       @ 020E1258 1eff2fe1
    .word    0x0214460C          @ 020E125C

@ ======================================================================
@ thunk_020E1260  [arm]  addr=0x020E1260 size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020E1260:
    .arm
    ldr      r1, [pc, #4]             @ 020E1260 04109fe5 | ptr 0x02144616
    add      r0, r1, r0, lsl #4       @ 020E1264 000281e0
    bx       lr                       @ 020E1268 1eff2fe1
    .word    0x02144616          @ 020E126C
    .word    0xE59F1004          @ 020E1270
    .word    0xE0810080          @ 020E1274
    .word    0xE12FFF1E          @ 020E1278
    .word    0x02144604          @ 020E127C

@ ======================================================================
@ thunk_020E1280  [arm]  addr=0x020E1280 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020E1280:
    .arm
    ldr      r1, [pc, #4]             @ 020E1280 04109fe5
    str      r0, [r1, #0x14]          @ 020E1284 140081e5
    bx       lr                       @ 020E1288 1eff2fe1
    .word    0x0223B3C4          @ 020E128C

@ ======================================================================
@ sub_020E1290  [arm]  addr=0x020E1290 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208C118, save_digimon_get, digimon_uid_valid, species_get_info, mi_cpu_fill8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E1290:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020E1290 f8432de9
    mov      r5, #0                   @ 020E1294 0050a0e3
loc_020E1298:
    ldr      r7, [pc, #0x214]         @ 020E1298 14729fe5
    ldrsh    r0, [r7]                 @ 020E129C f000d7e1
    cmp      r0, #0                   @ 020E12A0 000050e3
    bne      loc_020E12CC             @ 020E12A4 0800001a
    bl       sub_0208C118             @ 020E12A8 9aabfeeb
    str      r0, [r7, #8]             @ 020E12AC 080087e5
    str      r5, [r7, #0x10]          @ 020E12B0 105087e5
    str      r5, [r7, #0xc]           @ 020E12B4 0c5087e5
    ldrsh    r1, [r7]                 @ 020E12B8 f010d7e1
    sub      r0, r5, #1               @ 020E12BC 010045e2
    add      r1, r1, #1               @ 020E12C0 011081e2
    strh     r1, [r7]                 @ 020E12C4 b010c7e1
    b        loc_020E1430             @ 020E12C8 580000ea
loc_020E12CC:
    cmp      r0, #1                   @ 020E12CC 010050e3
    bne      loc_020E1408             @ 020E12D0 4c00001a
    ldr      r0, [r7, #0xc]           @ 020E12D4 0c0097e5
    bl       save_digimon_get         @ 020E12D8 e132ffeb
    str      r0, [r7, #0x18]          @ 020E12DC 180087e5
    bl       digimon_uid_valid        @ 020E12E0 e832ffeb
    cmp      r0, #1                   @ 020E12E4 010050e3
    bne      loc_020E13D8             @ 020E12E8 3a00001a
    ldr      r0, [r7, #0x18]          @ 020E12EC 180097e5
    ldrsh    r0, [r0, #0xc]           @ 020E12F0 fc00d0e1
    bl       species_get_info         @ 020E12F4 372dffeb
    ldr      r4, [pc, #0x1b8]         @ 020E12F8 b8419fe5
    mov      r6, r0                   @ 020E12FC 0060a0e1
    mov      r0, r4                   @ 020E1300 0400a0e1
    mov      r1, #0xff                @ 020E1304 ff10a0e3
    mov      r2, #0x10                @ 020E1308 1020a0e3
    bl       mi_cpu_fill8             @ 020E130C 1d9bfceb
    mov      ip, #0                   @ 020E1310 00c0a0e3
    ldr      lr, [r7, #0x18]          @ 020E1314 18e097e5
    mov      r0, ip                   @ 020E1318 0c00a0e1
    mov      r8, #1                   @ 020E131C 0180a0e3
    mvn      r7, #0                   @ 020E1320 0070e0e3

@ ======================================================================
@ sub_020E1324  [arm]  addr=0x020E1324 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E1324:
    .arm
    ldrb     r1, [lr, #0x21]          @ 020E1324 2110dee5
    tst      r1, r8, lsl r0           @ 020E1328 180011e1
    beq      loc_020E13C4             @ 020E132C 2400000a
    ldr      r1, [r6]                 @ 020E1330 001096e5
    add      r1, r1, r0, lsl #1       @ 020E1334 801081e0
    ldrsh    r1, [r1, #0x1e]          @ 020E1338 fe11d1e1
    cmp      r1, r7                   @ 020E133C 070051e1
    beq      loc_020E13D8             @ 020E1340 2400000a
    mov      sb, r5                   @ 020E1344 0590a0e1
    mov      r3, r5                   @ 020E1348 0530a0e1

@ ======================================================================
@ sub_020E134C  [arm]  addr=0x020E134C size=0x174  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E134C, sub_020E1324, sub_0208BFE0, sub_020E14C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E134C:
    .arm
    add      r2, lr, r3, lsl #1       @ 020E134C 83208ee0
    ldrsh    r2, [r2, #0x46]          @ 020E1350 f624d2e1
    cmp      r2, r7                   @ 020E1354 070052e1
    cmpne    r1, r2                   @ 020E1358 02005111
    bne      loc_020E138C             @ 020E135C 0a00001a
    add      r2, lr, r3, lsl #1       @ 020E1360 83208ee0
    strh     r1, [r2, #0x46]          @ 020E1364 b614c2e1
    mvn      r2, r8, lsl r0           @ 020E1368 1820e0e1
    add      r3, sb, #1               @ 020E136C 013089e2
    lsl      sb, r3, #0x10            @ 020E1370 0398a0e1
    ldrb     r3, [lr, #0x21]          @ 020E1374 2130dee5
    and      r2, r2, #0xff            @ 020E1378 ff2002e2
    asr      sb, sb, #0x10            @ 020E137C 4998a0e1
    and      r2, r3, r2               @ 020E1380 022003e0
    strb     r2, [lr, #0x21]          @ 020E1384 2120cee5
    b        loc_020E13A0             @ 020E1388 040000ea
loc_020E138C:
    add      r2, r3, #1               @ 020E138C 012083e2
    lsl      r2, r2, #0x10            @ 020E1390 0228a0e1
    asr      r3, r2, #0x10            @ 020E1394 4238a0e1
    cmp      r3, #4                   @ 020E1398 040053e3
    blt      sub_020E134C             @ 020E139C eaffffba
loc_020E13A0:
    cmp      sb, #0                   @ 020E13A0 000059e3
    bne      loc_020E13C4             @ 020E13A4 0600001a
    ldm      lr, {r2, r3}             @ 020E13A8 0c009ee8
    stm      r4, {r2, r3}             @ 020E13AC 0c0084e8
    add      sb, ip, #1               @ 020E13B0 01908ce2
    add      r3, r4, ip, lsl #1       @ 020E13B4 8c3084e0
    lsl      r2, sb, #0x10            @ 020E13B8 0928a0e1
    strh     r1, [r3, #8]             @ 020E13BC b810c3e1
    asr      ip, r2, #0x10            @ 020E13C0 42c8a0e1
loc_020E13C4:
    add      r0, r0, #1               @ 020E13C4 010080e2
    lsl      r0, r0, #0x10            @ 020E13C8 0008a0e1
    asr      r0, r0, #0x10            @ 020E13CC 4008a0e1
    cmp      r0, #4                   @ 020E13D0 040050e3
    blt      sub_020E1324             @ 020E13D4 d2ffffba
loc_020E13D8:
    ldr      r1, [pc, #0xd4]          @ 020E13D8 d4109fe5
    mvn      r0, #0                   @ 020E13DC 0000e0e3
    ldr      r2, [r1, #0x2c]          @ 020E13E0 2c2091e5
    ldr      r4, [r1, #0x28]          @ 020E13E4 284091e5
    cmp      r2, r0                   @ 020E13E8 000052e1
    cmpeq    r4, r0                   @ 020E13EC 00005401
    ldrsheq  r0, [r1]                 @ 020E13F0 f000d101
    addeq    r0, r0, #1               @ 020E13F4 01008002
    strheq   r0, [r1]                 @ 020E13F8 b000c101
    movne    r0, #3                   @ 020E13FC 0300a013
    strhne   r0, [r1]                 @ 020E1400 b000c111
    b        loc_020E1298             @ 020E1404 a3ffffea
loc_020E1408:
    cmp      r0, #2                   @ 020E1408 020050e3
    bne      loc_020E1468             @ 020E140C 1500001a
    ldr      r0, [r7, #0xc]           @ 020E1410 0c0097e5
    add      r0, r0, #1               @ 020E1414 010080e2
    str      r0, [r7, #0xc]           @ 020E1418 0c0087e5
    cmp      r0, #0x28                @ 020E141C 280050e3
    bge      loc_020E143C             @ 020E1420 050000aa
    mov      r0, #1                   @ 020E1424 0100a0e3
    strh     r0, [r7]                 @ 020E1428 b000c7e1
    sub      r0, r0, #2               @ 020E142C 020040e2
loc_020E1430:
    str      r0, [r7, #0x28]          @ 020E1430 280087e5
    str      r0, [r7, #0x2c]          @ 020E1434 2c0087e5
    b        loc_020E1298             @ 020E1438 96ffffea
loc_020E143C:
    ldr      r0, [r7, #0x14]          @ 020E143C 140097e5
    cmp      r0, #0                   @ 020E1440 000050e3
    ldrne    r0, [r7, #0x10]          @ 020E1444 10009715
    cmpne    r0, #0                   @ 020E1448 00005013
    beq      loc_020E1458             @ 020E144C 0100000a
    ldr      r0, [r7, #8]             @ 020E1450 080097e5
    bl       sub_0208BFE0             @ 020E1454 e1aafeeb
loc_020E1458:
    ldr      r0, [pc, #0x54]          @ 020E1458 54009fe5
    strh     r5, [r0]                 @ 020E145C b050c0e1
    mov      r0, #1                   @ 020E1460 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020E1464 f883bde8
loc_020E1468:
    cmp      r0, #3                   @ 020E1468 030050e3
    bne      loc_020E148C             @ 020E146C 0600001a
    ldr      r0, [pc, #0x44]          @ 020E1470 44009fe5
    ldr      r1, [pc, #0x3c]          @ 020E1474 3c109fe5
    bl       sub_020E14C0             @ 020E1478 100000eb
    ldrsh    r0, [r7]                 @ 020E147C f000d7e1
    add      r0, r0, #1               @ 020E1480 010080e2
    strh     r0, [r7]                 @ 020E1484 b000c7e1
    b        loc_020E14AC             @ 020E1488 070000ea
loc_020E148C:
    cmp      r0, #4                   @ 020E148C 040050e3
    ldreq    r0, [r7, #0x1c]          @ 020E1490 1c009705
    cmpeq    r0, #0                   @ 020E1494 00005003
    moveq    r0, #2                   @ 020E1498 0200a003
    strheq   r0, [r7]                 @ 020E149C b000c701
    ldreq    r0, [r7, #0x10]          @ 020E14A0 10009705
    addeq    r0, r0, #1               @ 020E14A4 01008002
    streq    r0, [r7, #0x10]          @ 020E14A8 10008705
loc_020E14AC:
    mov      r0, #0                   @ 020E14AC 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020E14B0 f883bde8
    .word    0x0223B3C4          @ 020E14B4
    .word    0x0223B3EC          @ 020E14B8
    .word    0x00000203          @ 020E14BC

@ ======================================================================
@ sub_020E14C0  [arm]  addr=0x020E14C0 size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create, heap_alloc, alloc_count_inc, mi_cpu_fill8, mi_cpu_copy8, display_020E1574, sub_0207FEC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E14C0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020E14C0 f8402de9
    mov      r2, r0                   @ 020E14C4 0020a0e1
    mov      r4, r1                   @ 020E14C8 0140a0e1
    ldr      r0, [pc, #0x90]          @ 020E14CC 90009fe5 | func pointer
    mov      r1, r2                   @ 020E14D0 0210a0e1
    bl       task_create              @ 020E14D4 d45efeeb
    ldr      r1, [pc, #0x88]          @ 020E14D8 88109fe5
    ldr      r2, [pc, #0x88]          @ 020E14DC 88209fe5 | func pointer
    str      r0, [r1, #0x1c]          @ 020E14E0 1c0081e5
    str      r2, [r0, #0x10]          @ 020E14E4 102080e5
    ldr      r1, [pc, #0x80]          @ 020E14E8 80109fe5
    mov      r2, #4                   @ 020E14EC 0420a0e3
    ldr      r0, [r1]                 @ 020E14F0 000091e5
    mov      r1, #0x324               @ 020E14F4 c91fa0e3
    bl       heap_alloc               @ 020E14F8 731cfdeb
    movs     r7, r0                   @ 020E14FC 0070b0e1
    beq      loc_020E1508             @ 020E1500 0000000a
    bl       alloc_count_inc          @ 020E1504 0363feeb
loc_020E1508:
    ldr      r5, [pc, #0x58]          @ 020E1508 58509fe5
    mov      r6, #0                   @ 020E150C 0060a0e3
    ldr      r0, [r5, #0x1c]          @ 020E1510 1c0095e5
    mov      r1, r6                   @ 020E1514 0610a0e1
    str      r7, [r0, #0x1c]          @ 020E1518 1c7080e5
    ldr      r0, [r5, #0x1c]          @ 020E151C 1c0095e5
    mov      r2, #0x324               @ 020E1520 c92fa0e3
    ldr      r0, [r0, #0x1c]          @ 020E1524 1c0090e5
    bl       mi_cpu_fill8             @ 020E1528 969afceb
    ldr      r1, [r5, #0x1c]          @ 020E152C 1c1095e5
    mov      r0, r4                   @ 020E1530 0400a0e1
    ldr      r1, [r1, #0x1c]          @ 020E1534 1c1091e5
    mov      r2, #0x10                @ 020E1538 1020a0e3
    add      r1, r1, #0x22c           @ 020E153C 8b1f81e2
    bl       mi_cpu_copy8             @ 020E1540 ee9afceb
    bl       display_020E1574         @ 020E1544 0a0000eb
    mov      r0, r6                   @ 020E1548 0600a0e1
    str      r6, [sp]                 @ 020E154C 00608de5
    mov      r1, #5                   @ 020E1550 0510a0e3
    mov      r2, #0x3a                @ 020E1554 3a20a0e3
    mov      r3, #0x64                @ 020E1558 6430a0e3
    bl       sub_0207FEC4             @ 020E155C 587afeeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020E1560 f880bde8
    .word    0x020E18BC          @ 020E1564 | func pointer -> sub_020E18BC
    .word    0x0223B3C4          @ 020E1568
    .word    0x020E15D0          @ 020E156C | func pointer -> sub_020E15D0
    .word    0x02173614          @ 020E1570

