@ FILE 060_format_020A5424.s  addr=0x020A5424-0x020A5A10  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_020A5424  [arm]  addr=0x020A5424 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A51B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5424:
    .arm
    push     {r3, lr}                 @ 020A5424 08402de9
    ldr      r3, [pc, #0x10]          @ 020A5428 10309fe5
    mov      ip, #0x20                @ 020A542C 20c0a0e3
    mov      r2, #0xc                 @ 020A5430 0c20a0e3
    str      ip, [sp]                 @ 020A5434 00c08de5
    bl       sub_020A51B8             @ 020A5438 5effffeb
    pop      {r3, pc}                 @ 020A543C 0880bde8
    .word    0x02232974          @ 020A5440

@ ======================================================================
@ sub_020A5444  [arm]  addr=0x020A5444 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4, sub_02106474, msg_expand_escapes, sub_020A51B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5444:
    .arm
    push     {r3, r4, lr}             @ 020A5444 18402de9
    sub      sp, sp, #4               @ 020A5448 04d04de2
    mov      r4, r1                   @ 020A544C 0140a0e1
    bl       sub_020AC8E4             @ 020A5450 231d00eb
    ldrsh    r0, [r0, #4]             @ 020A5454 f400d0e1
    bl       sub_02106474             @ 020A5458 058401eb
    ldr      r1, [pc, #0x28]          @ 020A545C 28109fe5
    mov      r2, #0x14                @ 020A5460 1420a0e3
    bl       msg_expand_escapes       @ 020A5464 35fdffeb
    mov      r0, #0                   @ 020A5468 0000a0e3
    str      r0, [sp]                 @ 020A546C 00008de5
    ldr      r3, [pc, #0x18]          @ 020A5470 18309fe5
    asr      r1, r4, #0x1f            @ 020A5474 c41fa0e1
    mov      r0, r4                   @ 020A5478 0400a0e1
    mov      r2, #2                   @ 020A547C 0220a0e3
    bl       sub_020A51B8             @ 020A5480 4cffffeb
    add      sp, sp, #4               @ 020A5484 04d08de2
    pop      {r3, r4, pc}             @ 020A5488 1880bde8
    .word    0x0223294A          @ 020A548C
    .word    0x02232920          @ 020A5490

@ ======================================================================
@ sub_020A5494  [arm]  addr=0x020A5494 size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: heap_alloc, alloc_count_inc, sub_020A5524
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5494:
    .arm
    push     {r4, r5, r6, lr}         @ 020A5494 70402de9
    mov      r5, r1                   @ 020A5498 0150a0e1
    add      r1, r5, #1               @ 020A549C 011085e2
    lsl      r1, r1, #1               @ 020A54A0 8110a0e1
    mov      r6, r0                   @ 020A54A4 0060a0e1
    add      r0, r1, #4               @ 020A54A8 040081e2
    mul      r1, r6, r0               @ 020A54AC 960001e0
    ldr      r0, [pc, #0x74]          @ 020A54B0 74009fe5
    add      r1, r1, #0x10            @ 020A54B4 101081e2
    ldr      r0, [r0]                 @ 020A54B8 000090e5
    mov      r2, #4                   @ 020A54BC 0420a0e3
    bl       heap_alloc               @ 020A54C0 810cfeeb
    movs     r4, r0                   @ 020A54C4 0040b0e1
    beq      loc_020A54D0             @ 020A54C8 0000000a
    bl       alloc_count_inc          @ 020A54CC 1153ffeb
loc_020A54D0:
    str      r6, [r4]                 @ 020A54D0 006084e5
    mov      ip, #0                   @ 020A54D4 00c0a0e3
    add      r0, r4, #0x10            @ 020A54D8 100084e2
    str      ip, [r4, #4]             @ 020A54DC 04c084e5
    add      r3, r5, #1               @ 020A54E0 013085e2
    str      r3, [r4, #8]             @ 020A54E4 083084e5
    str      r0, [r4, #0xc]           @ 020A54E8 0c0084e5
    cmp      r6, #0                   @ 020A54EC 000056e3
    add      r5, r0, r6, lsl #2       @ 020A54F0 065180e0
    ble      sub_020A5524             @ 020A54F4 0a0000da
    mov      r1, ip                   @ 020A54F8 0c10a0e1

@ ======================================================================
@ sub_020A54FC  [arm]  addr=0x020A54FC size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A54FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A54FC:
    .arm
    mul      r2, r3, ip               @ 020A54FC 930c02e0
    ldr      r0, [r4, #0xc]           @ 020A5500 0c0094e5
    add      r2, r5, r2, lsl #1       @ 020A5504 822085e0
    str      r2, [r0, ip, lsl #2]     @ 020A5508 0c2180e7
    ldr      r0, [r4, #0xc]           @ 020A550C 0c0094e5
    ldr      r0, [r0, ip, lsl #2]     @ 020A5510 0c0190e7
    add      ip, ip, #1               @ 020A5514 01c08ce2
    strb     r1, [r0]                 @ 020A5518 0010c0e5
    cmp      ip, r6                   @ 020A551C 06005ce1
    blt      sub_020A54FC             @ 020A5520 f5ffffba

@ ======================================================================
@ sub_020A5524  [arm]  addr=0x020A5524 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5524:
    .arm
    mov      r0, r4                   @ 020A5524 0400a0e1
    pop      {r4, r5, r6, pc}         @ 020A5528 7080bde8
    .word    0x02173614          @ 020A552C

@ ======================================================================
@ sub_020A5530  [arm]  addr=0x020A5530 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5530:
    .arm
    push     {r4, lr}                 @ 020A5530 10402de9
    movs     r4, r0                   @ 020A5534 0040b0e1
    beq      loc_020A5540             @ 020A5538 0000000a
    bl       alloc_count_dec          @ 020A553C fb52ffeb
loc_020A5540:
    ldr      r0, [pc, #0xc]           @ 020A5540 0c009fe5
    mov      r1, r4                   @ 020A5544 0410a0e1
    ldr      r0, [r0]                 @ 020A5548 000090e5
    bl       heap_free                @ 020A554C 6a0cfeeb
    pop      {r4, pc}                 @ 020A5550 1080bde8
    .word    0x02173614          @ 020A5554

@ ======================================================================
@ sub_020A5558  [arm]  addr=0x020A5558 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A55A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5558:
    .arm
    push     {r4, lr}                 @ 020A5558 10402de9
    mov      r4, r0                   @ 020A555C 0040a0e1
    mov      r2, r1                   @ 020A5560 0120a0e1
    ldr      r1, [r4, #4]             @ 020A5564 041094e5
    bl       sub_020A55A4             @ 020A5568 0d0000eb
    cmp      r0, #0                   @ 020A556C 000050e3
    ldrne    r0, [r4, #4]             @ 020A5570 04009415
    addne    r0, r0, #1               @ 020A5574 01008012
    strne    r0, [r4, #4]             @ 020A5578 04008415
    pop      {r4, pc}                 @ 020A557C 1080bde8
    .word    0xE590300C          @ 020A5580
    .thumb
loc_020A5584:
    movs     r0, #8                   @ 020A5584 0820
    b        loc_020A50AA             @ 020A5586 90e5
    .word    0xE7930101          @ 020A5588
    .word    0xE2821001          @ 020A558C
    .word    0xE1A02081          @ 020A5590
    .word    0xE59FC004          @ 020A5594
    .word    0xE3A01000          @ 020A5598
    .word    0xE12FFF1C          @ 020A559C
    .word    0x02007F88          @ 020A55A0 | func pointer -> mi_cpu_fill8

@ ======================================================================
@ sub_020A55A4  [arm]  addr=0x020A55A4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: msg_expand_escapes
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A55A4:
    .arm
    push     {r3, r4, r5, lr}         @ 020A55A4 38402de9
    mov      r5, r0                   @ 020A55A8 0050a0e1
    ldr      r0, [r5]                 @ 020A55AC 000095e5
    mov      r4, r1                   @ 020A55B0 0140a0e1
    cmp      r4, r0                   @ 020A55B4 000054e1
    movge    r0, #0                   @ 020A55B8 0000a0a3
    popge    {r3, r4, r5, pc}         @ 020A55BC 3880bda8
    ldr      r1, [r5, #0xc]           @ 020A55C0 0c1095e5
    mov      r0, r2                   @ 020A55C4 0200a0e1
    ldr      r1, [r1, r4, lsl #2]     @ 020A55C8 041191e7
    ldr      r2, [r5, #8]             @ 020A55CC 082095e5
    bl       msg_expand_escapes       @ 020A55D0 dafcffeb
    ldr      r0, [r5, #4]             @ 020A55D4 040095e5
    cmp      r0, r4                   @ 020A55D8 040050e1
    addlt    r0, r4, #1               @ 020A55DC 010084b2
    strlt    r0, [r5, #4]             @ 020A55E0 040085b5
    .thumb
    movs     r1, r0                   @ 020A55E4 0100
    b        loc_020A5D2A             @ 020A55E6 a0e3
    .word    0xE8BD8038          @ 020A55E8

@ ======================================================================
@ thunk_020A55EC  [arm]  addr=0x020A55EC size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020A55EC:
    .arm
    ldr      r0, [r0, #0xc]           @ 020A55EC 0c0090e5
    add      r0, r0, r1, lsl #2       @ 020A55F0 010180e0
    bx       lr                       @ 020A55F4 1eff2fe1

@ ======================================================================
@ thunk_020A55F8  [arm]  addr=0x020A55F8 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020A55F8:
    .arm
    ldr      r0, [r0, #0xc]           @ 020A55F8 0c0090e5
    ldr      r0, [r0, r1, lsl #2]     @ 020A55FC 010190e7
    bx       lr                       @ 020A5600 1eff2fe1

@ ======================================================================
@ thunk_020A5604  [arm]  addr=0x020A5604 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020A5604:
    .arm
    ldr      r0, [pc, #4]             @ 020A5604 04009fe5 | ptr 0x021533D8
    ldrsh    r0, [r0]                 @ 020A5608 f000d0e1
    bx       lr                       @ 020A560C 1eff2fe1
    .word    0x021533D8          @ 020A5610

@ ======================================================================
@ sub_020A5614  [arm]  addr=0x020A5614 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5614:
    .arm
    mov      ip, #0                   @ 020A5614 00c0a0e3
    ldr      r3, [pc, #0x34]          @ 020A5618 34309fe5
    mov      r1, ip                   @ 020A561C 0c10a0e1
    mov      r0, #0x18                @ 020A5620 1800a0e3

@ ======================================================================
@ sub_020A5624  [arm]  addr=0x020A5624 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A5624
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5624:
    .arm
    mul      r2, ip, r0               @ 020A5624 9c0002e0
    str      r1, [r3, r2]             @ 020A5628 021083e7
    add      r2, r3, r2               @ 020A562C 022083e0
    str      r1, [r2, #4]             @ 020A5630 041082e5
    str      r1, [r2, #8]             @ 020A5634 081082e5
    str      r1, [r2, #0xc]           @ 020A5638 0c1082e5
    str      r1, [r2, #0x10]          @ 020A563C 101082e5
    add      ip, ip, #1               @ 020A5640 01c08ce2
    str      r1, [r2, #0x14]          @ 020A5644 141082e5
    cmp      ip, #8                   @ 020A5648 08005ce3
    blt      sub_020A5624             @ 020A564C f4ffffba
    bx       lr                       @ 020A5650 1eff2fe1
    .word    0x02232B44          @ 020A5654

@ ======================================================================
@ msg_load_pack  [arm]  addr=0x020A5658 size=0x1C0  category=format
@   - References strings: "%s%s" | "/MSG/"
@   - Uses multiply instructions
@   - Calls: alloc_count_dec, heap_free, heap_alloc, alloc_count_inc, sprintf, fs_read_file_range, fs_load_file
@   - Called from 23 known site(s)
@ ======================================================================
msg_load_pack:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020A5658 f0472de9
    sub      sp, sp, #0x40            @ 020A565C 40d04de2
    ldr      r5, [pc, #0x190]         @ 020A5660 90519fe5
    mov      r4, #0x18                @ 020A5664 1840a0e3
    mla      r6, r0, r4, r5           @ 020A5668 905426e0
    ldr      r4, [r6, #0x14]          @ 020A566C 144096e5
    mov      r0, #0                   @ 020A5670 0000a0e3
    mov      sb, r2                   @ 020A5674 0290a0e1
    cmp      r4, #1                   @ 020A5678 010054e3
    mov      sl, r1                   @ 020A567C 01a0a0e1
    mov      r8, r3                   @ 020A5680 0380a0e1
    mov      r2, r0                   @ 020A5684 0020a0e1
    mov      r5, r0                   @ 020A5688 0050a0e1
    mov      r4, r0                   @ 020A568C 0040a0e1
    bne      loc_020A56E4             @ 020A5690 1300001a
    ldr      r1, [r6]                 @ 020A5694 001096e5
    mov      r2, #1                   @ 020A5698 0120a0e3
    cmp      sl, r1                   @ 020A569C 01005ae1
    beq      loc_020A56D4             @ 020A56A0 0b00000a
    ldr      r7, [r6, #8]             @ 020A56A4 087096e5
    cmp      r7, #0                   @ 020A56A8 000057e3
    beq      loc_020A56CC             @ 020A56AC 0600000a
    beq      loc_020A56B8             @ 020A56B0 0000000a
    bl       alloc_count_dec          @ 020A56B4 9d52ffeb
loc_020A56B8:
    ldr      r0, [pc, #0x13c]         @ 020A56B8 3c019fe5
    mov      r1, r7                   @ 020A56BC 0710a0e1
    ldr      r0, [r0]                 @ 020A56C0 000090e5
    bl       heap_free                @ 020A56C4 0c0cfeeb
    str      r5, [r6, #8]             @ 020A56C8 085086e5
loc_020A56CC:
    mov      r2, #0                   @ 020A56CC 0020a0e3
    b        loc_020A56E4             @ 020A56D0 030000ea
loc_020A56D4:
    ldr      r1, [r6, #4]             @ 020A56D4 041096e5
    cmp      sb, r1                   @ 020A56D8 010059e1
    addeq    sp, sp, #0x40            @ 020A56DC 40d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020A56E0 f087bd08
loc_020A56E4:
    cmp      r8, #0                   @ 020A56E4 000058e3
    bne      loc_020A5778             @ 020A56E8 2200001a
    ldr      r0, [pc, #0x10c]         @ 020A56EC 0c019fe5 | ptr 0x02121F30
    cmp      r2, #0                   @ 020A56F0 000052e3
    ldr      r1, [r0, sl, lsl #2]     @ 020A56F4 0a1190e7
    asr      r0, r1, #1               @ 020A56F8 c100a0e1
    add      r0, r1, r0, lsr #30      @ 020A56FC 200f81e0
    asr      r0, r0, #2               @ 020A5700 4001a0e1
    add      r0, r0, #1               @ 020A5704 010080e2
    lsl      r5, r0, #2               @ 020A5708 0051a0e1
    bne      loc_020A5734             @ 020A570C 0800001a
    ldr      r0, [pc, #0xe4]          @ 020A5710 e4009fe5
    mov      r1, r5                   @ 020A5714 0510a0e1
    ldr      r0, [r0]                 @ 020A5718 000090e5
    mov      r2, #4                   @ 020A571C 0420a0e3
    bl       heap_alloc               @ 020A5720 e90bfeeb
    movs     r4, r0                   @ 020A5724 0040b0e1
    beq      loc_020A5730             @ 020A5728 0000000a
    bl       alloc_count_inc          @ 020A572C 7952ffeb
loc_020A5730:
    str      r4, [r6, #8]             @ 020A5730 084086e5
loc_020A5734:
    ldr      r0, [pc, #0xc8]          @ 020A5734 c8009fe5 | ptr 0x02153694
    add      r4, sp, #0               @ 020A5738 00408de2
    ldr      r3, [r0, sl, lsl #2]     @ 020A573C 0a3190e7
    ldr      r1, [pc, #0xc0]          @ 020A5740 c0109fe5 | string "%s%s"
    ldr      r2, [pc, #0xc0]          @ 020A5744 c0209fe5 | string "/MSG/"
    mov      r0, r4                   @ 020A5748 0400a0e1
    bl       sprintf                  @ 020A574C 16e4fdeb
    ldr      r2, [r6, #8]             @ 020A5750 082096e5
    mov      r0, r4                   @ 020A5754 0400a0e1
    mov      r1, sb                   @ 020A5758 0910a0e1
    mov      r3, r5                   @ 020A575C 0530a0e1
    bl       fs_read_file_range       @ 020A5760 cf92ffeb
    cmp      r0, #0                   @ 020A5764 000050e3
    bne      loc_020A57DC             @ 020A5768 1b00001a
    add      sp, sp, #0x40            @ 020A576C 40d08de2
    mvn      r0, #0                   @ 020A5770 0000e0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020A5774 f087bde8
loc_020A5778:
    ldr      r5, [r6, #8]             @ 020A5778 085096e5
    cmp      r5, #0                   @ 020A577C 000055e3
    beq      loc_020A57A0             @ 020A5780 0600000a
    beq      loc_020A578C             @ 020A5784 0000000a
    bl       alloc_count_dec          @ 020A5788 6852ffeb
loc_020A578C:
    ldr      r0, [pc, #0x68]          @ 020A578C 68009fe5
    mov      r1, r5                   @ 020A5790 0510a0e1
    ldr      r0, [r0]                 @ 020A5794 000090e5
    bl       heap_free                @ 020A5798 d70bfeeb
    str      r4, [r6, #8]             @ 020A579C 084086e5
loc_020A57A0:
    ldr      r0, [pc, #0x5c]          @ 020A57A0 5c009fe5 | ptr 0x02153694
    add      r4, sp, #0               @ 020A57A4 00408de2
    ldr      r3, [r0, sl, lsl #2]     @ 020A57A8 0a3190e7
    ldr      r1, [pc, #0x5c]          @ 020A57AC 5c109fe5 | string "%s%s"
    ldr      r2, [pc, #0x5c]          @ 020A57B0 5c209fe5 | string "/MSG/"
    mov      r0, r4                   @ 020A57B4 0400a0e1
    bl       sprintf                  @ 020A57B8 fbe3fdeb
    mov      r0, r4                   @ 020A57BC 0400a0e1
    mov      r1, sb                   @ 020A57C0 0910a0e1
    bl       fs_load_file             @ 020A57C4 7992ffeb
    cmp      r0, #0                   @ 020A57C8 000050e3
    addeq    sp, sp, #0x40            @ 020A57CC 40d08d02
    mvneq    r0, #0                   @ 020A57D0 0000e003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020A57D4 f087bd08
    str      r0, [r6, #8]             @ 020A57D8 080086e5
loc_020A57DC:
    str      sl, [r6]                 @ 020A57DC 00a086e5
    str      sb, [r6, #4]             @ 020A57E0 049086e5
    mov      r0, #1                   @ 020A57E4 0100a0e3
    str      r0, [r6, #0x14]          @ 020A57E8 140086e5
    mov      r0, #0                   @ 020A57EC 0000a0e3
    add      sp, sp, #0x40            @ 020A57F0 40d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020A57F4 f087bde8
    .word    0x02232B44          @ 020A57F8
    .word    0x02173614          @ 020A57FC
    .word    0x02121F30          @ 020A5800
    .word    0x02153694          @ 020A5804
    .word    0x021536AC          @ 020A5808 | ptr to string "%s%s"
    .word    0x021536B4          @ 020A580C | ptr to string "/MSG/"
    .word    0x021536BC          @ 020A5810 | ptr to string "%s%s"
    .word    0x021536C4          @ 020A5814 | ptr to string "/MSG/"

@ ======================================================================
@ msg_free_slot  [arm]  addr=0x020A5818 size=0x54  category=unknown
@   - Uses multiply instructions
@   - Calls: alloc_count_dec, heap_free
@   - Called from 24 known site(s)
@ ======================================================================
msg_free_slot:
    .arm
    push     {r3, r4, r5, lr}         @ 020A5818 38402de9
    ldr      r2, [pc, #0x40]          @ 020A581C 40209fe5
    mov      r1, #0x18                @ 020A5820 1810a0e3
    mla      r4, r0, r1, r2           @ 020A5824 902124e0
    ldr      r5, [r4, #8]             @ 020A5828 085094e5
    cmp      r5, #0                   @ 020A582C 000055e3
    beq      loc_020A5854             @ 020A5830 0700000a
    beq      loc_020A583C             @ 020A5834 0000000a
    bl       alloc_count_dec          @ 020A5838 3c52ffeb
loc_020A583C:
    ldr      r0, [pc, #0x24]          @ 020A583C 24009fe5
    mov      r1, r5                   @ 020A5840 0510a0e1
    ldr      r0, [r0]                 @ 020A5844 000090e5
    bl       heap_free                @ 020A5848 ab0bfeeb
    mov      r0, #0                   @ 020A584C 0000a0e3
    str      r0, [r4, #8]             @ 020A5850 080084e5
loc_020A5854:
    mov      r0, #0                   @ 020A5854 0000a0e3
    str      r0, [r4, #0x14]          @ 020A5858 140084e5
    str      r0, [r4, #0xc]           @ 020A585C 0c0084e5
    pop      {r3, r4, r5, pc}         @ 020A5860 3880bde8
    .word    0x02232B44          @ 020A5864
    .word    0x02173614          @ 020A5868

@ ======================================================================
@ msg_get_string  [arm]  addr=0x020A586C size=0x34  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 38 known site(s)
@ ======================================================================
msg_get_string:
    .arm
    ldr      r3, [pc, #0x28]          @ 020A586C 28309fe5
    mov      r2, #0x18                @ 020A5870 1820a0e3
    mla      r3, r0, r2, r3           @ 020A5874 903223e0
    ldr      r0, [r3, #0x14]          @ 020A5878 140093e5
    cmp      r0, #0                   @ 020A587C 000050e3
    ldrne    r2, [r3, #8]             @ 020A5880 08209315
    moveq    r0, #0                   @ 020A5884 0000a003
    addne    r0, r2, r1, lsl #2       @ 020A5888 01018210
    ldrne    r0, [r0, #8]             @ 020A588C 08009015
    strne    r1, [r3, #0x10]          @ 020A5890 10108315
    addne    r0, r2, r0               @ 020A5894 00008210
    bx       lr                       @ 020A5898 1eff2fe1
    .word    0x02232B44          @ 020A589C

@ ======================================================================
@ msg_get_string_paged  [arm]  addr=0x020A58A0 size=0x7C  category=format (inferred)
@   - Uses multiply instructions
@   - Calls: divmod_u32, msg_load_pack
@   - Called from 4 known site(s)
@ ======================================================================
msg_get_string_paged:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020A58A0 f0412de9
    ldr      r2, [pc, #0x6c]          @ 020A58A4 6c209fe5
    mov      r5, r0                   @ 020A58A8 0050a0e1
    mov      r0, #0x18                @ 020A58AC 1800a0e3
    mla      r6, r5, r0, r2           @ 020A58B0 952026e0
    ldr      r8, [r6, #0xc]           @ 020A58B4 0c8096e5
    mov      r4, r1                   @ 020A58B8 0140a0e1
    cmp      r8, #0                   @ 020A58BC 000058e3
    moveq    r8, r4                   @ 020A58C0 0480a001
    moveq    r7, #0                   @ 020A58C4 0070a003
    beq      loc_020A58EC             @ 020A58C8 0700000a
    mov      r0, r4                   @ 020A58CC 0400a0e1
    mov      r1, r8                   @ 020A58D0 0810a0e1
    bl       divmod_u32               @ 020A58D4 26fafdeb
    mov      r7, r0                   @ 020A58D8 0070a0e1
    mov      r0, r4                   @ 020A58DC 0400a0e1
    mov      r1, r8                   @ 020A58E0 0810a0e1
    bl       divmod_u32               @ 020A58E4 22fafdeb
    mov      r8, r1                   @ 020A58E8 0180a0e1
loc_020A58EC:
    ldr      r1, [r6]                 @ 020A58EC 001096e5
    mov      r0, r5                   @ 020A58F0 0500a0e1
    mov      r2, r7                   @ 020A58F4 0720a0e1
    mov      r3, #0                   @ 020A58F8 0030a0e3
    bl       msg_load_pack            @ 020A58FC 55ffffeb
    ldr      r1, [r6, #8]             @ 020A5900 081096e5
    add      r0, r1, r8, lsl #2       @ 020A5904 080181e0
    ldr      r0, [r0, #8]             @ 020A5908 080090e5
    str      r4, [r6, #0x10]          @ 020A590C 104086e5
    add      r0, r1, r0               @ 020A5910 000081e0
    pop      {r4, r5, r6, r7, r8, pc} @ 020A5914 f081bde8
    .word    0x02232B44          @ 020A5918

@ ======================================================================
@ msg_set_page_size  [arm]  addr=0x020A591C size=0x18  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
msg_set_page_size:
    .arm
    ldr      r3, [pc, #0xc]           @ 020A591C 0c309fe5
    mov      r2, #0x18                @ 020A5920 1820a0e3
    mla      r2, r0, r2, r3           @ 020A5924 903222e0
    str      r1, [r2, #0xc]           @ 020A5928 0c1082e5
    bx       lr                       @ 020A592C 1eff2fe1
    .word    0x02232B44          @ 020A5930

@ ======================================================================
@ sub_020A5934  [arm]  addr=0x020A5934 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_020A5934:
    .arm
    cmp      r0, #8                   @ 020A5934 080050e3
    ldrlo    r2, [pc, #0xc]           @ 020A5938 0c209f35
    movhs    r0, #0                   @ 020A593C 0000a023
    movlo    r1, #0x18                @ 020A5940 1810a033
    mlalo    r0, r1, r0, r2           @ 020A5944 91202030
    bx       lr                       @ 020A5948 1eff2fe1
    .word    0x02232B44          @ 020A594C

@ ======================================================================
@ sub_020A5950  [arm]  addr=0x020A5950 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A5950:
    .arm
    push     {r3, r4, r5, lr}         @ 020A5950 38402de9
    mov      r4, #0                   @ 020A5954 0040a0e3
    sub      r2, r4, #1               @ 020A5958 012044e2
    cmp      r1, r2                   @ 020A595C 020051e1
    ldr      ip, [pc, #0x5c]          @ 020A5960 5cc09fe5
    moveq    r4, #1                   @ 020A5964 0140a003
    mov      r5, #0                   @ 020A5968 0050a0e3
    mov      r2, #0x18                @ 020A596C 1820a0e3

@ ======================================================================
@ sub_020A5970  [arm]  addr=0x020A5970 size=0x58  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A5970
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5970:
    .arm
    mla      lr, r5, r2, ip           @ 020A5970 95c22ee0
    ldr      r3, [lr, #0x14]          @ 020A5974 14309ee5
    cmp      r3, #0                   @ 020A5978 000053e3
    beq      loc_020A59B0             @ 020A597C 0b00000a
    ldr      r3, [lr]                 @ 020A5980 00309ee5
    cmp      r0, r3                   @ 020A5984 030050e1
    bne      loc_020A59B0             @ 020A5988 0800001a
    cmp      r4, #0                   @ 020A598C 000054e3
    bne      loc_020A59A8             @ 020A5990 0400001a
    ldr      r3, [lr, #4]             @ 020A5994 04309ee5
    cmp      r1, r3                   @ 020A5998 030051e1
    bne      loc_020A59B0             @ 020A599C 0300001a
    mov      r0, r5                   @ 020A59A0 0500a0e1
    pop      {r3, r4, r5, pc}         @ 020A59A4 3880bde8
loc_020A59A8:
    mov      r0, r5                   @ 020A59A8 0500a0e1
    pop      {r3, r4, r5, pc}         @ 020A59AC 3880bde8
loc_020A59B0:
    add      r5, r5, #1               @ 020A59B0 015085e2
    cmp      r5, #8                   @ 020A59B4 080055e3
    blt      sub_020A5970             @ 020A59B8 ecffffba
    mvn      r0, #0                   @ 020A59BC 0000e0e3
    pop      {r3, r4, r5, pc}         @ 020A59C0 3880bde8
    .word    0x02232B44          @ 020A59C4

@ ======================================================================
@ msg_alloc_slot  [arm]  addr=0x020A59C8 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 30 known site(s)
@ ======================================================================
msg_alloc_slot:
    .arm
    ldr      r3, [pc, #0x3c]          @ 020A59C8 3c309fe5
    mov      r0, #0                   @ 020A59CC 0000a0e3
    mov      r1, #0x18                @ 020A59D0 1810a0e3

@ ======================================================================
@ sub_020A59D4  [arm]  addr=0x020A59D4 size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A59D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A59D4:
    .arm
    smlabb   ip, r0, r1, r3           @ 020A59D4 80310ce1
    ldr      r2, [ip, #0x14]          @ 020A59D8 14209ce5
    cmp      r2, #0                   @ 020A59DC 000052e3
    bne      loc_020A59F0             @ 020A59E0 0200001a
    ldr      r2, [ip, #8]             @ 020A59E4 08209ce5
    cmp      r2, #0                   @ 020A59E8 000052e3
    bxeq     lr                       @ 020A59EC 1eff2f01
loc_020A59F0:
    add      r0, r0, #1               @ 020A59F0 010080e2
    lsl      r0, r0, #0x10            @ 020A59F4 0008a0e1
    asr      r0, r0, #0x10            @ 020A59F8 4008a0e1
    cmp      r0, #8                   @ 020A59FC 080050e3
    blt      sub_020A59D4             @ 020A5A00 f3ffffba
    mvn      r0, #0                   @ 020A5A04 0000e0e3
    bx       lr                       @ 020A5A08 1eff2fe1
    .word    0x02232B44          @ 020A5A0C

