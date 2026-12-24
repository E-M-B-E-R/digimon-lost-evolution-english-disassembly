@ FILE 081_display_020E64B0.s  addr=0x020E64B0-0x020ED948  category=display
@ Mostly: Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ display_020E64B0  [arm]  addr=0x020E64B0 size=0x6C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: mode_change, resource_ref_acquire, sub_020CA784, msg_copy_string_pack1
@   - Called from 1 known site(s)
@ ======================================================================
display_020E64B0:
    .arm
    push     {r4, r5, r6, lr}         @ 020E64B0 70402de9
    mov      r6, #8                   @ 020E64B4 0860a0e3
    mov      r0, r6                   @ 020E64B8 0600a0e1
    bl       mode_change              @ 020E64BC 9275feeb
    mov      r4, #0                   @ 020E64C0 0040a0e3
    mov      r0, r4                   @ 020E64C4 0400a0e1
    bl       resource_ref_acquire     @ 020E64C8 178afeeb
    ldr      r5, [pc, #0x44]          @ 020E64CC 44509fe5
    mov      r0, r4                   @ 020E64D0 0400a0e1
    ldr      r2, [r5]                 @ 020E64D4 002095e5
    mov      r1, r6                   @ 020E64D8 0610a0e1
    ldr      r2, [r2, #0x1c]          @ 020E64DC 1c2092e5
    bl       sub_020CA784             @ 020E64E0 a790ffeb
    ldr      r1, [r5]                 @ 020E64E4 001095e5
    mov      r0, #6                   @ 020E64E8 0600a0e3
    ldr      r1, [r1, #0x1c]          @ 020E64EC 1c1091e5
    mov      r2, r0                   @ 020E64F0 0020a0e1
    add      r1, r1, #0x6e            @ 020E64F4 6e1081e2
    add      r1, r1, #0x400           @ 020E64F8 011b81e2
    bl       msg_copy_string_pack1    @ 020E64FC 1c94ffeb
    str      r4, [r5, #8]             @ 020E6500 084085e5
    str      r4, [r5, #0xc]           @ 020E6504 0c4085e5
    ldr      r0, [r5]                 @ 020E6508 000095e5
    ldr      r0, [r0, #0x1c]          @ 020E650C 1c0090e5
    str      r4, [r0, #0x948]         @ 020E6510 484980e5
    pop      {r4, r5, r6, pc}         @ 020E6514 7080bde8
    .word    0x0223B42C          @ 020E6518

@ ======================================================================
@ sub_020E651C  [arm]  addr=0x020E651C size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E9AF0, sub_020CA888, resource_ref_release, display_02083B54, alloc_count_dec, heap_free
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E651C:
    .arm
    push     {r3, r4, r5, lr}         @ 020E651C 38402de9
    bl       sub_020E9AF0             @ 020E6520 720d00eb
    ldr      r4, [pc, #0x54]          @ 020E6524 54409fe5
    mov      r5, #0                   @ 020E6528 0050a0e3
    ldr      r1, [r4]                 @ 020E652C 001094e5
    mov      r0, r5                   @ 020E6530 0500a0e1
    ldr      r2, [r1, #0x1c]          @ 020E6534 1c2091e5
    mov      r1, #8                   @ 020E6538 0810a0e3
    bl       sub_020CA888             @ 020E653C d190ffeb
    mov      r0, r5                   @ 020E6540 0500a0e1
    bl       resource_ref_release     @ 020E6544 168afeeb
    bl       display_02083B54         @ 020E6548 8175feeb
    ldr      r0, [r4]                 @ 020E654C 000094e5
    ldr      r4, [r0, #0x1c]          @ 020E6550 1c4090e5
    cmp      r4, #0                   @ 020E6554 000054e3
    beq      loc_020E6560             @ 020E6558 0000000a
    bl       alloc_count_dec          @ 020E655C f34efeeb
loc_020E6560:
    ldr      r0, [pc, #0x1c]          @ 020E6560 1c009fe5
    mov      r1, r4                   @ 020E6564 0410a0e1
    ldr      r0, [r0]                 @ 020E6568 000090e5
    bl       heap_free                @ 020E656C 6208fdeb
    ldr      r0, [pc, #8]             @ 020E6570 08009fe5
    mov      r1, #0                   @ 020E6574 0010a0e3
    str      r1, [r0]                 @ 020E6578 001080e5
    pop      {r3, r4, r5, pc}         @ 020E657C 3880bde8
    .word    0x0223B42C          @ 020E6580
    .word    0x02173614          @ 020E6584

@ ======================================================================
@ sub_020E6588  [arm]  addr=0x020E6588 size=0x20C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E30A4
@   - Called from 4 known site(s)
@ ======================================================================
sub_020E6588:
    .arm
    push     {r4, r5, r6, lr}         @ 020E6588 70402de9
    mov      r5, #0                   @ 020E658C 0050a0e3
    mov      r6, r0                   @ 020E6590 0060a0e1
    mov      r2, r5                   @ 020E6594 0520a0e1
    mov      r0, #0x400               @ 020E6598 010ba0e3
    ldr      r4, [pc, #0x1ec]         @ 020E659C ec419fe5
    bl       sub_020E30A4             @ 020E65A0 bff2ffeb
    cmp      r6, #7                   @ 020E65A4 070056e3
    addls    pc, pc, r6, lsl #2       @ 020E65A8 06f18f90
    pop      {r4, r5, r6, pc}         @ 020E65AC 7080bde8
    .word    0xEA000006          @ 020E65B0
    .word    0xEA000013          @ 020E65B4
    .word    0xEA000020          @ 020E65B8
    .word    0xEA00002D          @ 020E65BC
    .word    0xEA00003A          @ 020E65C0
    .word    0xEA000047          @ 020E65C4
    .word    0xEA000054          @ 020E65C8
    .word    0xEA000061          @ 020E65CC
    .word    0xE5941000          @ 020E65D0
    .word    0xE1A00005          @ 020E65D4
    .word    0xE591101C          @ 020E65D8
    .word    0xE281106E          @ 020E65DC
    .word    0xE2811B01          @ 020E65E0
    .word    0xEBFF9428          @ 020E65E4
    .word    0xE5940000          @ 020E65E8
    .word    0xE590001C          @ 020E65EC
    .word    0xE280006E          @ 020E65F0
    .word    0xE2800B01          @ 020E65F4
    .word    0xEB000EF8          @ 020E65F8
    .word    0xE3A00001          @ 020E65FC
    .word    0xEBFFF269          @ 020E6600
    .word    0xE8BD8070          @ 020E6604
    .word    0xE5941000          @ 020E6608
    .word    0xE3A00001          @ 020E660C
    .word    0xE591101C          @ 020E6610
    .word    0xE281106E          @ 020E6614
    .word    0xE2811B01          @ 020E6618
    .word    0xEBFF941A          @ 020E661C
    .word    0xE3A00002          @ 020E6620
    .word    0xEBFFF260          @ 020E6624
    .word    0xE5940000          @ 020E6628
    .word    0xE590001C          @ 020E662C
    .word    0xE280006E          @ 020E6630
    .word    0xE2800B01          @ 020E6634
    .word    0xEB000EE8          @ 020E6638
    .word    0xE8BD8070          @ 020E663C
    .word    0xE5941000          @ 020E6640
    .word    0xE3A00002          @ 020E6644
    .word    0xE591101C          @ 020E6648
    .word    0xE281106E          @ 020E664C
    .word    0xE2811B01          @ 020E6650
    .word    0xEBFF940C          @ 020E6654
    .word    0xE3A00004          @ 020E6658
    .word    0xEBFFF252          @ 020E665C
    .word    0xE5940000          @ 020E6660
    .word    0xE590001C          @ 020E6664
    .word    0xE280006E          @ 020E6668
    .word    0xE2800B01          @ 020E666C
    .word    0xEB000EDA          @ 020E6670
    .word    0xE8BD8070          @ 020E6674
    .word    0xE5941000          @ 020E6678
    .word    0xE3A00003          @ 020E667C
    .word    0xE591101C          @ 020E6680
    .word    0xE281106E          @ 020E6684
    .word    0xE2811B01          @ 020E6688
    .word    0xEBFF93FE          @ 020E668C
    .word    0xE3A00008          @ 020E6690
    .word    0xEBFFF244          @ 020E6694
    .word    0xE5940000          @ 020E6698
    .word    0xE590001C          @ 020E669C
    .word    0xE280006E          @ 020E66A0
    .word    0xE2800B01          @ 020E66A4
    .word    0xEB000ECC          @ 020E66A8
    .word    0xE8BD8070          @ 020E66AC
    .word    0xE5941000          @ 020E66B0
    .word    0xE3A00004          @ 020E66B4
    .word    0xE591101C          @ 020E66B8
    .word    0xE281106E          @ 020E66BC
    .word    0xE2811B01          @ 020E66C0
    .word    0xEBFF93F0          @ 020E66C4
    .word    0xE3A00010          @ 020E66C8
    .word    0xEBFFF236          @ 020E66CC
    .word    0xE5940000          @ 020E66D0
    .word    0xE590001C          @ 020E66D4
    .word    0xE280006E          @ 020E66D8
    .word    0xE2800B01          @ 020E66DC
    .word    0xEB000EBE          @ 020E66E0
    .word    0xE8BD8070          @ 020E66E4
    .word    0xE5941000          @ 020E66E8
    .word    0xE3A00005          @ 020E66EC
    .word    0xE591101C          @ 020E66F0
    .word    0xE281106E          @ 020E66F4
    .word    0xE2811B01          @ 020E66F8
    .word    0xEBFF93E2          @ 020E66FC
    .word    0xE5940000          @ 020E6700
    .word    0xE590001C          @ 020E6704
    .word    0xE280006E          @ 020E6708
    .word    0xE2800B01          @ 020E670C
    .word    0xEB000EB2          @ 020E6710
    .word    0xE3A00020          @ 020E6714
    .word    0xEBFFF223          @ 020E6718
    .word    0xE8BD8070          @ 020E671C
    .word    0xE5941000          @ 020E6720
    .word    0xE3A00006          @ 020E6724
    .word    0xE591101C          @ 020E6728
    .word    0xE281106E          @ 020E672C
    .word    0xE2811B01          @ 020E6730
    .word    0xEBFF93D4          @ 020E6734
    .word    0xE5940000          @ 020E6738
    .word    0xE590001C          @ 020E673C
    .word    0xE280006E          @ 020E6740
    .word    0xE2800B01          @ 020E6744
    .word    0xEB000EA4          @ 020E6748
    .word    0xE3A00040          @ 020E674C
    .word    0xEBFFF215          @ 020E6750
    .word    0xE8BD8070          @ 020E6754
    .word    0xE5941000          @ 020E6758
    .word    0xE3A00007          @ 020E675C
    .word    0xE591101C          @ 020E6760
    .word    0xE281106E          @ 020E6764
    .word    0xE2811B01          @ 020E6768
    .word    0xEBFF93C6          @ 020E676C
    .word    0xE5940000          @ 020E6770
    .word    0xE590001C          @ 020E6774
    .word    0xE280006E          @ 020E6778
    .word    0xE2800B01          @ 020E677C
    .word    0xEB000E96          @ 020E6780
    .word    0xE3A0007F          @ 020E6784
    .word    0xEBFFF207          @ 020E6788
    .word    0xE8BD8070          @ 020E678C
    .word    0x0223B42C          @ 020E6790

@ ======================================================================
@ sub_020E6794  [arm]  addr=0x020E6794 size=0xBC  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E6794:
    .arm
    push     {r3, lr}                 @ 020E6794 08402de9
    cmp      r0, #0                   @ 020E6798 000050e3
    mov      r3, #1                   @ 020E679C 0130a0e3
    bne      loc_020E67F8             @ 020E67A0 1400001a
    ldr      r2, [pc, #0xa0]          @ 020E67A4 a0209fe5
    mov      ip, #7                   @ 020E67A8 07c0a0e3
loc_020E67AC:
    ldr      r0, [r2]                 @ 020E67AC 000092e5
    ldr      r0, [r0, #0x1c]          @ 020E67B0 1c0090e5
    add      r0, r0, #0x700           @ 020E67B4 070c80e2
    ldrsh    lr, [r0, #0x96]          @ 020E67B8 f6e9d0e1
    sub      lr, lr, #1               @ 020E67BC 01e04ee2
    strh     lr, [r0, #0x96]          @ 020E67C0 b6e9c0e1
    ldr      r0, [r2]                 @ 020E67C4 000092e5
    ldr      r0, [r0, #0x1c]          @ 020E67C8 1c0090e5
    add      r0, r0, #0x700           @ 020E67CC 070c80e2
    ldrsh    lr, [r0, #0x96]          @ 020E67D0 f6e9d0e1
    cmp      lr, #0                   @ 020E67D4 00005ee3
    strhlt   ip, [r0, #0x96]          @ 020E67D8 b6c9c0b1
    ldr      r0, [r2]                 @ 020E67DC 000092e5
    ldr      r0, [r0, #0x1c]          @ 020E67E0 1c0090e5
    add      r0, r0, #0x700           @ 020E67E4 070c80e2
    ldrsh    r0, [r0, #0x96]          @ 020E67E8 f609d0e1
    tst      r1, r3, lsl r0           @ 020E67EC 130011e1
    beq      loc_020E67AC             @ 020E67F0 edffff0a
    pop      {r3, pc}                 @ 020E67F4 0880bde8
loc_020E67F8:
    ldr      r2, [pc, #0x4c]          @ 020E67F8 4c209fe5
    mov      ip, #0                   @ 020E67FC 00c0a0e3
loc_020E6800:
    ldr      r0, [r2]                 @ 020E6800 000092e5
    ldr      r0, [r0, #0x1c]          @ 020E6804 1c0090e5
    add      r0, r0, #0x700           @ 020E6808 070c80e2
    ldrsh    lr, [r0, #0x96]          @ 020E680C f6e9d0e1
    add      lr, lr, #1               @ 020E6810 01e08ee2
    strh     lr, [r0, #0x96]          @ 020E6814 b6e9c0e1
    ldr      r0, [r2]                 @ 020E6818 000092e5
    ldr      r0, [r0, #0x1c]          @ 020E681C 1c0090e5
    add      r0, r0, #0x700           @ 020E6820 070c80e2
    ldrsh    lr, [r0, #0x96]          @ 020E6824 f6e9d0e1
    cmp      lr, #7                   @ 020E6828 07005ee3
    strhgt   ip, [r0, #0x96]          @ 020E682C b6c9c0c1
    ldr      r0, [r2]                 @ 020E6830 000092e5
    ldr      r0, [r0, #0x1c]          @ 020E6834 1c0090e5
    add      r0, r0, #0x700           @ 020E6838 070c80e2
    ldrsh    r0, [r0, #0x96]          @ 020E683C f609d0e1
    tst      r1, r3, lsl r0           @ 020E6840 130011e1
    beq      loc_020E6800             @ 020E6844 edffff0a
    pop      {r3, pc}                 @ 020E6848 0880bde8
    .word    0x0223B42C          @ 020E684C

@ ======================================================================
@ sub_020E6850  [arm]  addr=0x020E6850 size=0x230  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E2E8C, save_digimon_find_slot, save_digimon_get, strcpy, msg_copy_string_pack1, sub_02098EC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E6850:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020E6850 f8402de9
    sub      sp, sp, #0x60            @ 020E6854 60d04de2
    bl       sub_020E2E8C             @ 020E6858 8bf1ffeb
    cmp      r1, #0                   @ 020E685C 000051e3
    cmpeq    r0, #0                   @ 020E6860 00005003
    mov      r7, #0                   @ 020E6864 0070a0e3
    addeq    sp, sp, #0x60            @ 020E6868 60d08d02
    popeq    {r3, r4, r5, r6, r7, pc} @ 020E686C f880bd08
    bl       save_digimon_find_slot   @ 020E6870 621dffeb
    bl       save_digimon_get         @ 020E6874 7a1dffeb
    mov      r5, #6                   @ 020E6878 0650a0e3
    ldr      r4, [pc, #0x1f4]         @ 020E687C f4419fe5
    sub      r1, r7, #1               @ 020E6880 011047e2
    str      r1, [sp, #0x1c]          @ 020E6884 1c108de5
    ldr      r3, [r4]                 @ 020E6888 003094e5
    str      r7, [sp, #0x14]          @ 020E688C 14708de5
    str      r7, [sp, #0x18]          @ 020E6890 18708de5
    strb     r5, [sp, #0x22]          @ 020E6894 2250cde5
    strb     r5, [sp, #0x21]          @ 020E6898 2150cde5
    strb     r5, [sp, #0x20]          @ 020E689C 2050cde5
    str      r7, [sp, #0x28]          @ 020E68A0 28708de5
    mov      r6, r0                   @ 020E68A4 0060a0e1
    ldr      r0, [r3, #0x1c]          @ 020E68A8 1c0093e5
    ldr      r1, [pc, #0x1c8]         @ 020E68AC c8119fe5
    add      r2, r0, #0x164           @ 020E68B0 592f80e2
    mov      r0, #3                   @ 020E68B4 0300a0e3
    str      r1, [sp, #0x3c]          @ 020E68B8 3c108de5
    str      r2, [sp, #0x38]          @ 020E68BC 38208de5
    str      r0, [sp, #0x2c]          @ 020E68C0 2c008de5
    ldr      r0, [r3, #0x1c]          @ 020E68C4 1c0093e5
    add      r1, r6, #0xe             @ 020E68C8 0e1086e2
    add      r0, r0, #0x6e            @ 020E68CC 6e0080e2
    add      r0, r0, #0x100           @ 020E68D0 010c80e2
    bl       strcpy                   @ 020E68D4 d8d0fceb
    ldr      r0, [r6, #0x24]          @ 020E68D8 240096e5
    tst      r0, #0xc                 @ 020E68DC 0c0010e3
    beq      loc_020E6930             @ 020E68E0 1200000a
    ldr      r0, [r4]                 @ 020E68E4 000094e5
    mov      r2, r5                   @ 020E68E8 0520a0e1
    ldr      r1, [r0, #0x1c]          @ 020E68EC 1c1090e5
    mov      r0, #0x11                @ 020E68F0 1100a0e3
    add      r1, r1, #0xee            @ 020E68F4 ee1081e2
    add      r1, r1, #0x100           @ 020E68F8 011c81e2
    bl       msg_copy_string_pack1    @ 020E68FC 1c93ffeb
    ldr      r0, [r4]                 @ 020E6900 000094e5
    mov      r2, r5                   @ 020E6904 0520a0e1
    ldr      r1, [r0, #0x1c]          @ 020E6908 1c1090e5
    mov      r0, #0x12                @ 020E690C 1200a0e3
    add      r1, r1, #0x6e            @ 020E6910 6e1081e2
    add      r1, r1, #0x200           @ 020E6914 021c81e2
    bl       msg_copy_string_pack1    @ 020E6918 1593ffeb
    ldr      r0, [r4]                 @ 020E691C 000094e5
    mov      r2, r5                   @ 020E6920 0520a0e1
    ldr      r1, [r0, #0x1c]          @ 020E6924 1c1090e5
    mov      r0, #0x15                @ 020E6928 1500a0e3
    b        loc_020E69BC             @ 020E692C 220000ea
loc_020E6930:
    ldrsh    r0, [r6, #0xc]           @ 020E6930 fc00d6e1
    mov      r2, r5                   @ 020E6934 0520a0e1
    cmp      r0, #0x36                @ 020E6938 360050e3
    ldr      r0, [r4]                 @ 020E693C 000094e5
    ldr      r1, [r0, #0x1c]          @ 020E6940 1c1090e5
    mov      r0, #0x11                @ 020E6944 1100a0e3
    add      r1, r1, #0xee            @ 020E6948 ee1081e2
    bge      loc_020E6988             @ 020E694C 0d0000aa
    add      r1, r1, #0x100           @ 020E6950 011c81e2
    bl       msg_copy_string_pack1    @ 020E6954 0693ffeb
    ldr      r0, [r4]                 @ 020E6958 000094e5
    mov      r2, r5                   @ 020E695C 0520a0e1
    ldr      r1, [r0, #0x1c]          @ 020E6960 1c1090e5
    mov      r0, #0x12                @ 020E6964 1200a0e3
    add      r1, r1, #0x6e            @ 020E6968 6e1081e2
    add      r1, r1, #0x200           @ 020E696C 021c81e2
    bl       msg_copy_string_pack1    @ 020E6970 ff92ffeb
    ldr      r0, [r4]                 @ 020E6974 000094e5
    mov      r2, r5                   @ 020E6978 0520a0e1
    ldr      r1, [r0, #0x1c]          @ 020E697C 1c1090e5
    mov      r0, #0x14                @ 020E6980 1400a0e3
    b        loc_020E69BC             @ 020E6984 0c0000ea
loc_020E6988:
    add      r1, r1, #0x100           @ 020E6988 011c81e2
    bl       msg_copy_string_pack1    @ 020E698C f892ffeb
    ldr      r0, [r4]                 @ 020E6990 000094e5
    mov      r2, r5                   @ 020E6994 0520a0e1
    ldr      r1, [r0, #0x1c]          @ 020E6998 1c1090e5
    mov      r0, #0x12                @ 020E699C 1200a0e3
    add      r1, r1, #0x6e            @ 020E69A0 6e1081e2
    add      r1, r1, #0x200           @ 020E69A4 021c81e2
    bl       msg_copy_string_pack1    @ 020E69A8 f192ffeb
    ldr      r0, [r4]                 @ 020E69AC 000094e5
    mov      r2, r5                   @ 020E69B0 0520a0e1
    ldr      r1, [r0, #0x1c]          @ 020E69B4 1c1090e5
    mov      r0, #0x13                @ 020E69B8 1300a0e3
loc_020E69BC:
    add      r1, r1, #0xee            @ 020E69BC ee1081e2
    add      r1, r1, #0x200           @ 020E69C0 021c81e2
    bl       msg_copy_string_pack1    @ 020E69C4 ea92ffeb
    ldr      r0, [r4]                 @ 020E69C8 000094e5
    mov      r2, r5                   @ 020E69CC 0520a0e1
    ldr      r1, [r0, #0x1c]          @ 020E69D0 1c1090e5
    mov      r0, #0x10                @ 020E69D4 1000a0e3
    add      r1, r1, #0x6e            @ 020E69D8 6e1081e2
    add      r1, r1, #0x300           @ 020E69DC 031c81e2
    bl       msg_copy_string_pack1    @ 020E69E0 e392ffeb
    ldr      r0, [pc, #0x8c]          @ 020E69E4 8c009fe5
    ldr      r1, [r0, #4]             @ 020E69E8 041090e5
    cmp      r1, #2                   @ 020E69EC 020051e3
    bne      loc_020E6A10             @ 020E69F0 0600001a
    ldr      r1, [r0]                 @ 020E69F4 001090e5
    mov      r0, #0x23                @ 020E69F8 2300a0e3
    ldr      r1, [r1, #0x1c]          @ 020E69FC 1c1091e5
    mov      r2, #0xb                 @ 020E6A00 0b20a0e3
    add      r1, r1, #0xee            @ 020E6A04 ee1081e2
    add      r1, r1, #0x100           @ 020E6A08 011c81e2
    bl       msg_copy_string_pack1    @ 020E6A0C d892ffeb
loc_020E6A10:
    ldr      r1, [pc, #0x60]          @ 020E6A10 60109fe5
    add      r0, sp, #0x14            @ 020E6A14 14008de2
    ldr      r1, [r1]                 @ 020E6A18 001091e5
    add      r2, sp, #0               @ 020E6A1C 00208de2
    ldr      r3, [r1, #0x1c]          @ 020E6A20 1c3091e5
    add      r3, r3, #0xee            @ 020E6A24 ee3083e2
    add      r3, r3, #0x100           @ 020E6A28 013c83e2
    str      r3, [sp]                 @ 020E6A2C 00308de5
    ldr      r3, [r1, #0x1c]          @ 020E6A30 1c3091e5
    add      r3, r3, #0x6e            @ 020E6A34 6e3083e2
    add      r3, r3, #0x200           @ 020E6A38 023c83e2
    str      r3, [sp, #4]             @ 020E6A3C 04308de5
    ldr      r3, [r1, #0x1c]          @ 020E6A40 1c3091e5
    add      r3, r3, #0xee            @ 020E6A44 ee3083e2
    add      r3, r3, #0x200           @ 020E6A48 023c83e2
    str      r3, [sp, #8]             @ 020E6A4C 08308de5
    ldr      r3, [r1, #0x1c]          @ 020E6A50 1c3091e5
    add      r3, r3, #0x6e            @ 020E6A54 6e3083e2
    add      r3, r3, #0x300           @ 020E6A58 033c83e2
    str      r3, [sp, #0xc]           @ 020E6A5C 0c308de5
    ldr      r1, [r1, #0x1c]          @ 020E6A60 1c1091e5
    add      r1, r1, #0x6e            @ 020E6A64 6e1081e2
    add      r1, r1, #0x100           @ 020E6A68 011c81e2
    bl       sub_02098EC0             @ 020E6A6C 13c9feeb
    add      sp, sp, #0x60            @ 020E6A70 60d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020E6A74 f880bde8
    .word    0x0223B42C          @ 020E6A78
    .word    0x00010100          @ 020E6A7C

@ ======================================================================
@ sub_020E6A80  [arm]  addr=0x020E6A80 size=0x160  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A50FC, sub_020A513C, msg_copy_string_pack1, msg_expand_escapes, sub_02098EC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E6A80:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020E6A80 f8412de9
    sub      sp, sp, #0x54            @ 020E6A84 54d04de2
    ldr      r4, [sp, #0x70]          @ 020E6A88 70409de5
    mov      r8, r0                   @ 020E6A8C 0080a0e1
    mov      r7, r1                   @ 020E6A90 0170a0e1
    mov      r6, r2                   @ 020E6A94 0260a0e1
    mov      r5, r3                   @ 020E6A98 0350a0e1
    cmp      r4, #0                   @ 020E6A9C 000054e3
    beq      loc_020E6AF8             @ 020E6AA0 1400000a
    bl       sub_020A50FC             @ 020E6AA4 94f9feeb
    ldr      r1, [sp, #0x70]          @ 020E6AA8 70109de5
    mov      r0, #0                   @ 020E6AAC 0000a0e3
    bl       sub_020A513C             @ 020E6AB0 a1f9feeb
    ldr      r4, [pc, #0x120]         @ 020E6AB4 20419fe5
    mov      r0, r8                   @ 020E6AB8 0800a0e1
    ldr      r1, [r4]                 @ 020E6ABC 001094e5
    mov      r2, #6                   @ 020E6AC0 0620a0e3
    ldr      r1, [r1, #0x1c]          @ 020E6AC4 1c1091e5
    add      r1, r1, #0x36            @ 020E6AC8 361081e2
    add      r1, r1, #0x700           @ 020E6ACC 071c81e2
    bl       msg_copy_string_pack1    @ 020E6AD0 a792ffeb
    ldr      r0, [r4]                 @ 020E6AD4 000094e5
    mov      r2, #0x40                @ 020E6AD8 4020a0e3
    ldr      r1, [r0, #0x1c]          @ 020E6ADC 1c1090e5
    add      r0, r1, #0x36            @ 020E6AE0 360081e2
    add      r0, r0, #0x700           @ 020E6AE4 070c80e2
    add      r1, r1, #0x16            @ 020E6AE8 161081e2
    add      r1, r1, #0x600           @ 020E6AEC 061c81e2
    bl       msg_expand_escapes       @ 020E6AF0 92f7feeb
    b        loc_020E6B14             @ 020E6AF4 060000ea
loc_020E6AF8:
    ldr      r1, [pc, #0xdc]          @ 020E6AF8 dc109fe5
    mov      r2, #6                   @ 020E6AFC 0620a0e3
    ldr      r1, [r1]                 @ 020E6B00 001091e5
    ldr      r1, [r1, #0x1c]          @ 020E6B04 1c1091e5
    add      r1, r1, #0x16            @ 020E6B08 161081e2
    add      r1, r1, #0x600           @ 020E6B0C 061c81e2
    bl       msg_copy_string_pack1    @ 020E6B10 9792ffeb
loc_020E6B14:
    ldr      r8, [pc, #0xc0]          @ 020E6B14 c0809fe5
    mov      r4, #6                   @ 020E6B18 0640a0e3
    ldr      r1, [r8]                 @ 020E6B1C 001098e5
    mov      r0, r7                   @ 020E6B20 0700a0e1
    ldr      r1, [r1, #0x1c]          @ 020E6B24 1c1091e5
    mov      r2, r4                   @ 020E6B28 0420a0e1
    add      r1, r1, #0x76            @ 020E6B2C 761081e2
    add      r1, r1, #0x600           @ 020E6B30 061c81e2
    bl       msg_copy_string_pack1    @ 020E6B34 8e92ffeb
    ldr      r1, [r8]                 @ 020E6B38 001098e5
    mov      r0, r6                   @ 020E6B3C 0600a0e1
    ldr      r1, [r1, #0x1c]          @ 020E6B40 1c1091e5
    mov      r2, r4                   @ 020E6B44 0420a0e1
    add      r1, r1, #0xd6            @ 020E6B48 d61081e2
    add      r1, r1, #0x600           @ 020E6B4C 061c81e2
    bl       msg_copy_string_pack1    @ 020E6B50 8792ffeb
    mov      r6, #0                   @ 020E6B54 0060a0e3
    sub      r4, r6, #1               @ 020E6B58 014046e2
    mov      r2, #7                   @ 020E6B5C 0720a0e3
    mov      r0, #9                   @ 020E6B60 0900a0e3
    mov      r1, #8                   @ 020E6B64 0810a0e3
    strb     r2, [sp, #0x14]          @ 020E6B68 1420cde5
    strb     r0, [sp, #0x16]          @ 020E6B6C 1600cde5
    ldr      r3, [r8]                 @ 020E6B70 003098e5
    str      r6, [sp, #8]             @ 020E6B74 08608de5
    str      r6, [sp, #0xc]           @ 020E6B78 0c608de5
    str      r4, [sp, #0x10]          @ 020E6B7C 10408de5
    str      r5, [sp, #0x1c]          @ 020E6B80 1c508de5
    strb     r1, [sp, #0x15]          @ 020E6B84 1510cde5
    ldr      r1, [r3, #0x1c]          @ 020E6B88 1c1093e5
    mov      r0, #1                   @ 020E6B8C 0100a0e3
    add      r1, r1, #0x164           @ 020E6B90 591f81e2
    str      r0, [sp, #0x30]          @ 020E6B94 30008de5
    str      r1, [sp, #0x2c]          @ 020E6B98 2c108de5
    ldr      r1, [r3, #0x1c]          @ 020E6B9C 1c1093e5
    add      r0, sp, #8               @ 020E6BA0 08008de2
    add      r1, r1, #0x76            @ 020E6BA4 761081e2
    add      r1, r1, #0x600           @ 020E6BA8 061c81e2
    str      r1, [sp]                 @ 020E6BAC 00108de5
    ldr      r1, [r3, #0x1c]          @ 020E6BB0 1c1093e5
    add      r2, sp, #0               @ 020E6BB4 00208de2
    add      r1, r1, #0xd6            @ 020E6BB8 d61081e2
    add      r1, r1, #0x600           @ 020E6BBC 061c81e2
    str      r1, [sp, #4]             @ 020E6BC0 04108de5
    ldr      r1, [r3, #0x1c]          @ 020E6BC4 1c1093e5
    add      r1, r1, #0x16            @ 020E6BC8 161081e2
    add      r1, r1, #0x600           @ 020E6BCC 061c81e2
    bl       sub_02098EC0             @ 020E6BD0 bac8feeb
    add      sp, sp, #0x54            @ 020E6BD4 54d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020E6BD8 f881bde8
    .word    0x0223B42C          @ 020E6BDC

@ ======================================================================
@ sub_020E6BE0  [arm]  addr=0x020E6BE0 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02098EC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E6BE0:
    .arm
    push     {r4, r5, r6, lr}         @ 020E6BE0 70402de9
    sub      sp, sp, #0x50            @ 020E6BE4 50d04de2
    mov      r1, #0                   @ 020E6BE8 0010a0e3
    mov      r4, #8                   @ 020E6BEC 0840a0e3
    ldr      lr, [pc, #0x50]          @ 020E6BF0 50e09fe5 | ptr 0x0215AF4C
    ldr      ip, [pc, #0x50]          @ 020E6BF4 50c09fe5
    str      r0, [sp]                 @ 020E6BF8 00008de5
    sub      r6, r1, #1               @ 020E6BFC 016041e2
    mov      r5, #7                   @ 020E6C00 0750a0e3
    mov      r3, #0x10                @ 020E6C04 1030a0e3
    add      r0, sp, #4               @ 020E6C08 04008de2
    add      r2, sp, #0               @ 020E6C0C 00208de2
    str      r1, [sp, #4]             @ 020E6C10 04108de5
    str      r1, [sp, #8]             @ 020E6C14 08108de5
    str      r6, [sp, #0xc]           @ 020E6C18 0c608de5
    strb     r5, [sp, #0x10]          @ 020E6C1C 1050cde5
    strb     r4, [sp, #0x11]          @ 020E6C20 1140cde5
    strb     r4, [sp, #0x12]          @ 020E6C24 1240cde5
    str      lr, [sp, #0x14]          @ 020E6C28 14e08de5
    str      r1, [sp, #0x18]          @ 020E6C2C 18108de5
    str      r1, [sp, #0x28]          @ 020E6C30 28108de5
    str      ip, [sp, #0x2c]          @ 020E6C34 2cc08de5
    str      r3, [sp, #0x34]          @ 020E6C38 34308de5
    bl       sub_02098EC0             @ 020E6C3C 9fc8feeb
    add      sp, sp, #0x50            @ 020E6C40 50d08de2
    pop      {r4, r5, r6, pc}         @ 020E6C44 7080bde8
    .word    0x0215AF4C          @ 020E6C48
    .word    0x00080020          @ 020E6C4C

@ ======================================================================
@ sub_020E6C50  [arm]  addr=0x020E6C50 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_020E6C50:
    .arm
    ldr      r2, [pc, #0x14]          @ 020E6C50 14209fe5
    mov      r1, r0                   @ 020E6C54 0010a0e1
    ldr      r0, [r2]                 @ 020E6C58 000092e5
    ldr      ip, [pc, #0xc]           @ 020E6C5C 0cc09fe5 | func pointer
    ldr      r0, [r0, #0x1c]          @ 020E6C60 1c0090e5
    add      r0, r0, #0x20            @ 020E6C64 200080e2
    bx       ip                       @ 020E6C68 1cff2fe1
    .word    0x0223B42C          @ 020E6C6C
    .word    0x020CA964          @ 020E6C70 | func pointer -> sub_020CA964

@ ======================================================================
@ sub_020E6C74  [arm]  addr=0x020E6C74 size=0x1A4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02088128, sub_02087A48, sub_020881FC, sub_020E2CCC, sub_020EA104, sub_020CA7AC, sub_020CA7D4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E6C74:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 020E6C74 f0432de9
    sub      sp, sp, #0x6c            @ 020E6C78 6cd04de2
    mov      r4, #0xcb                @ 020E6C7C cb40a0e3
    mov      r0, r4                   @ 020E6C80 0400a0e1
    bl       thunk_02088128           @ 020E6C84 2785feeb
    mov      r7, #0                   @ 020E6C88 0070a0e3
    str      r7, [sp]                 @ 020E6C8C 00708de5
    str      r7, [sp, #4]             @ 020E6C90 04708de5
    mov      r6, #3                   @ 020E6C94 0360a0e3
    mov      r0, r7                   @ 020E6C98 0700a0e1
    mov      r1, r6                   @ 020E6C9C 0610a0e1
    mov      r2, r4                   @ 020E6CA0 0420a0e1
    mov      r3, r7                   @ 020E6CA4 0730a0e1
    str      r7, [sp, #8]             @ 020E6CA8 08708de5
    bl       sub_02087A48             @ 020E6CAC 6583feeb
    str      r7, [sp]                 @ 020E6CB0 00708de5
    mov      r5, #1                   @ 020E6CB4 0150a0e3
    str      r7, [sp, #4]             @ 020E6CB8 04708de5
    mov      r0, r5                   @ 020E6CBC 0500a0e1
    mov      r1, r6                   @ 020E6CC0 0610a0e1
    mov      r2, r4                   @ 020E6CC4 0420a0e1
    mov      r3, r7                   @ 020E6CC8 0730a0e1
    str      r7, [sp, #8]             @ 020E6CCC 08708de5
    bl       sub_02087A48             @ 020E6CD0 5c83feeb
    mov      r0, r4                   @ 020E6CD4 0400a0e1
    bl       sub_020881FC             @ 020E6CD8 4785feeb
    mov      sb, #2                   @ 020E6CDC 0290a0e3
    rsb      r0, r5, #0x6100          @ 020E6CE0 610c65e2
    mov      r8, #0x20                @ 020E6CE4 2080a0e3
    rsb      r4, r5, #0x204           @ 020E6CE8 814f65e2
    str      r0, [sp, #0x40]          @ 020E6CEC 40008de5
    mov      r0, r4                   @ 020E6CF0 0400a0e1
    add      r1, sp, #0x24            @ 020E6CF4 24108de2
    str      r7, [sp, #0x24]          @ 020E6CF8 24708de5
    str      r5, [sp, #0x2c]          @ 020E6CFC 2c508de5
    strh     r5, [sp, #0x30]          @ 020E6D00 b053cde1
    strh     r7, [sp, #0x32]          @ 020E6D04 b273cde1
    strh     r7, [sp, #0x3a]          @ 020E6D08 ba73cde1
    strh     r7, [sp, #0x36]          @ 020E6D0C b673cde1
    strh     r7, [sp, #0x38]          @ 020E6D10 b873cde1
    strh     r7, [sp, #0x3c]          @ 020E6D14 bc73cde1
    str      sb, [sp, #0x28]          @ 020E6D18 28908de5
    strb     sb, [sp, #0x44]          @ 020E6D1C 4490cde5
    strh     r8, [sp, #0x34]          @ 020E6D20 b483cde1
    bl       sub_020E2CCC             @ 020E6D24 e8efffeb
    strh     r8, [sp, #0x18]          @ 020E6D28 b881cde1
    ldr      r8, [pc, #0xe0]          @ 020E6D2C e0809fe5
    mov      r0, r4                   @ 020E6D30 0400a0e1
    mov      r4, #5                   @ 020E6D34 0540a0e3
    add      r1, r4, #0x180           @ 020E6D38 061d84e2
    strh     r1, [sp, #0x1a]          @ 020E6D3C ba11cde1
    ldr      r2, [r8]                 @ 020E6D40 002098e5
    str      sb, [sp, #0x10]          @ 020E6D44 10908de5
    str      r7, [sp, #0xc]           @ 020E6D48 0c708de5
    strh     r6, [sp, #0x16]          @ 020E6D4C b661cde1
    strh     r7, [sp, #0x1c]          @ 020E6D50 bc71cde1
    strh     r4, [sp, #0x14]          @ 020E6D54 b441cde1
    ldr      r2, [r2, #0x1c]          @ 020E6D58 1c2092e5
    add      r1, sp, #0xc             @ 020E6D5C 0c108de2
    add      r2, r2, #0x6e            @ 020E6D60 6e2082e2
    add      r2, r2, #0x400           @ 020E6D64 012b82e2
    str      r2, [sp, #0x20]          @ 020E6D68 20208de5
    bl       sub_020EA104             @ 020E6D6C e40c00eb
    ldr      r0, [r8, #4]             @ 020E6D70 040098e5
    cmp      r0, #0                   @ 020E6D74 000050e3
    bne      loc_020E6DBC             @ 020E6D78 0f00001a
    add      sb, sp, #0x48            @ 020E6D7C 48908de2
    str      r7, [sp]                 @ 020E6D80 00708de5
    mov      r0, sb                   @ 020E6D84 0900a0e1
    mov      r2, r6                   @ 020E6D88 0620a0e1
    mov      r3, r7                   @ 020E6D8C 0730a0e1
    str      r7, [sp, #4]             @ 020E6D90 04708de5
    mov      r1, #0x30                @ 020E6D94 3010a0e3
    bl       sub_020CA7AC             @ 020E6D98 838effeb
    stm      sp, {r7, sb}             @ 020E6D9C 80028de8
    ldr      r0, [r8]                 @ 020E6DA0 000098e5
    mov      r2, r5                   @ 020E6DA4 0520a0e1
    ldr      r0, [r0, #0x1c]          @ 020E6DA8 1c0090e5
    mov      r3, r7                   @ 020E6DAC 0730a0e1
    add      r0, r0, #0x1c            @ 020E6DB0 1c0080e2
    rsb      r1, r4, #0xbc0           @ 020E6DB4 2f1d64e2
    bl       sub_020CA7D4             @ 020E6DB8 858effeb
loc_020E6DBC:
    mov      r0, #8                   @ 020E6DBC 0800a0e3
    mov      r4, #0                   @ 020E6DC0 0040a0e3
    add      r5, sp, #0x48            @ 020E6DC4 48508de2
    str      r0, [sp]                 @ 020E6DC8 00008de5
    mov      r6, #0xa8                @ 020E6DCC a860a0e3
    mov      r0, r5                   @ 020E6DD0 0500a0e1
    mov      r2, r4                   @ 020E6DD4 0420a0e1
    mov      r3, r4                   @ 020E6DD8 0430a0e1
    str      r6, [sp, #4]             @ 020E6DDC 04608de5
    mov      r1, #0x10                @ 020E6DE0 1010a0e3
    bl       sub_020CA7AC             @ 020E6DE4 708effeb
    ldr      r0, [pc, #0x24]          @ 020E6DE8 24009fe5
    stm      sp, {r4, r5}             @ 020E6DEC 30008de8
    ldr      r0, [r0]                 @ 020E6DF0 000090e5
    mov      r2, r4                   @ 020E6DF4 0420a0e1
    ldr      r0, [r0, #0x1c]          @ 020E6DF8 1c0090e5
    add      r1, r6, #0xb00           @ 020E6DFC 0b1c86e2
    add      r0, r0, #0x20            @ 020E6E00 200080e2
    mov      r3, #4                   @ 020E6E04 0430a0e3
    bl       sub_020CA7D4             @ 020E6E08 718effeb
    add      sp, sp, #0x6c            @ 020E6E0C 6cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 020E6E10 f083bde8
    .word    0x0223B42C          @ 020E6E14

@ ======================================================================
@ sub_020E6E18  [arm]  addr=0x020E6E18 size=0x2A6  category=unknown
@   - Contains a loop
@   - Calls: sub_020E6C74, msg_copy_string_pack1, sub_020797EC, thunk_020930A8, sub_020E2E8C, save_digimon_find_slot, thunk_020F799C, sub_02079920 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E6E18:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020E6E18 f84f2de9
    sub      sp, sp, #0x130           @ 020E6E1C 13de4de2
    ldr      sb, [pc, #0xf90]         @ 020E6E20 909f9fe5
    ldr      r5, [pc, #0xf90]         @ 020E6E24 905f9fe5 | ptr 0x021448F0
    add      r3, sp, #0x68            @ 020E6E28 68308de2
    mov      r7, #0                   @ 020E6E2C 0070a0e3
    mov      r4, #1                   @ 020E6E30 0140a0e3
    mov      r2, #4                   @ 020E6E34 0420a0e3
loc_020E6E38:
    ldrh     r0, [r5, #2]             @ 020E6E38 b200d5e1
    ldrh     r1, [r5], #4             @ 020E6E3C b410d5e0
    subs     r2, r2, #1               @ 020E6E40 012052e2
    strh     r0, [r3, #2]             @ 020E6E44 b200c3e1
    strh     r1, [r3], #4             @ 020E6E48 b410c3e0
    bne      loc_020E6E38             @ 020E6E4C f9ffff1a
    ldr      r8, [sb]                 @ 020E6E50 008099e5
    mov      r6, #0                   @ 020E6E54 0060a0e3
    ldr      r3, [r8, #0x1c]          @ 020E6E58 1c3098e5
    add      r1, r3, #0x100           @ 020E6E5C 011c83e2
    ldrsh    r0, [r1, #0x68]          @ 020E6E60 f806d1e1
    cmp      r0, #0                   @ 020E6E64 000050e3
    bne      loc_020E6EF8             @ 020E6E68 2200001a
    mov      r4, #7                   @ 020E6E6C 0740a0e3
    bl       sub_020E6C74             @ 020E6E70 7fffffeb
    ldr      r0, [sb, #4]             @ 020E6E74 040099e5
    cmp      r0, #1                   @ 020E6E78 010050e3
    bne      loc_020E6EB0             @ 020E6E7C 0b00001a
    ldr      r1, [sb]                 @ 020E6E80 001099e5
    mov      r0, #0x3c                @ 020E6E84 3c00a0e3
    ldr      r1, [r1, #0x1c]          @ 020E6E88 1c1091e5
    mov      r2, #0xb                 @ 020E6E8C 0b20a0e3
    add      r1, r1, #0x6e            @ 020E6E90 6e1081e2
    add      r1, r1, #0x100           @ 020E6E94 011c81e2
    bl       msg_copy_string_pack1    @ 020E6E98 b591ffeb
    ldr      r0, [sb]                 @ 020E6E9C 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E6EA0 1c0090e5
    .thumb
loc_020E6EA4:
    lsls     r6, r5, #1               @ 020E6EA4 6e00
    b        loc_020E73AA             @ 020E6EA6 80e2
    .word    0xE2800C01          @ 020E6EA8
    .word    0xEB000AA1          @ 020E6EAC
    .arm
loc_020E6EB0:
    mov      r1, #0                   @ 020E6EB0 0010a0e3
    mov      r2, r1                   @ 020E6EB4 0120a0e1
    mov      r0, #3                   @ 020E6EB8 0300a0e3
    mov      r3, #0x1e                @ 020E6EBC 1e30a0e3
    bl       sub_020797EC             @ 020E6EC0 494afeeb
    ldr      r0, [sb]                 @ 020E6EC4 000099e5
    ldr      r1, [r0, #0x1c]          @ 020E6EC8 1c1090e5
    mov      r0, #1                   @ 020E6ECC 0100a0e3
    .thumb
loc_020E6ED0:
    adds     r1, r0, #0               @ 020E6ED0 011c
    b        loc_020E73D8             @ 020E6ED2 81e2
    .word    0xE1D126F8          @ 020E6ED4
    .word    0xE2822001          @ 020E6ED8
    .word    0xE1C126B8          @ 020E6EDC
    .word    0xE5991000          @ 020E6EE0
    .word    0xE591101C          @ 020E6EE4
    .word    0xE2811C07          @ 020E6EE8
    .word    0xE1C149B6          @ 020E6EEC
    .arm
loc_020E6EF0:
    bl       thunk_020930A8           @ 020E6EF0 6cb0feeb
    b        loc_020E8A68             @ 020E6EF4 db0600ea
loc_020E6EF8:
    cmp      r0, #1                   @ 020E6EF8 010050e3
    bne      loc_020E6F3C             @ 020E6EFC 0e00001a
    bl       sub_020E2E8C             @ 020E6F00 e1efffeb
    cmp      r1, r6                   @ 020E6F04 060051e1
    cmpeq    r0, r6                   @ 020E6F08 06005001
    beq      loc_020E6F34             @ 020E6F0C 0800000a
    bl       save_digimon_find_slot   @ 020E6F10 ba1bffeb
    .thumb
loc_020E6F14:
    subs     r2, r2, r7               @ 020E6F14 d21b
    .hword   0xEBFF              @ 020E6F16
    .word    0xE5991004          @ 020E6F18
    .word    0xE3510001          @ 020E6F1C
    .word    0x1A000001          @ 020E6F20
    .word    0xEB00424D          @ 020E6F24
    .word    0xEA000002          @ 020E6F28
    .word    0xEB004228          @ 020E6F2C
    .word    0xEA000000          @ 020E6F30
    .arm
loc_020E6F34:
    bl       thunk_020F799C           @ 020E6F34 984200eb
loc_020E6F38:
    b        loc_020E8640             @ 020E6F38 c00500ea
loc_020E6F3C:
    cmp      r0, #2                   @ 020E6F3C 020050e3
    bne      loc_020E6F74             @ 020E6F40 0b00001a
    mov      r0, r6                   @ 020E6F44 0600a0e1
    bl       sub_02079920             @ 020E6F48 744afeeb
    cmp      r0, #0                   @ 020E6F4C 000050e3
    beq      loc_020E8A68             @ 020E6F50 c406000a
    ldr      r1, [sb]                 @ 020E6F54 001099e5
    mov      r0, r6                   @ 020E6F58 0600a0e1
    ldr      r1, [r1, #0x1c]          @ 020E6F5C 1c1091e5
    add      r1, r1, #0x100           @ 020E6F60 011c81e2
    ldrsh    r2, [r1, #0x68]          @ 020E6F64 f826d1e1
    add      r2, r2, #1               @ 020E6F68 012082e2
    strh     r2, [r1, #0x68]          @ 020E6F6C b826c1e1
loc_020E6F70:
    b        loc_020E6EF0             @ 020E6F70 deffffea
loc_020E6F74:
    cmp      r0, #3                   @ 020E6F74 030050e3
    bne      loc_020E7264             @ 020E6F78 b900001a
    mov      r0, r4                   @ 020E6F7C 0400a0e1
    mov      r5, r6                   @ 020E6F80 0650a0e1
    bl       sub_020E2DDC             @ 020E6F84 94efffeb
    mov      r0, r6                   @ 020E6F88 0600a0e1
    bl       thunk_020EA1C4           @ 020E6F8C 8c0c00eb
    bl       sub_020E3354             @ 020E6F90 eff0ffeb
    cmp      r0, #0                   @ 020E6F94 000050e3
    bne      loc_020E6FD0             @ 020E6F98 0c00001a
    mov      r0, r4                   @ 020E6F9C 0400a0e1
    bl       sub_020E6C50             @ 020E6FA0 2affffeb
    add      r0, sp, #0x68            @ 020E6FA4 68008de2
    mov      r1, r4                   @ 020E6FA8 0410a0e1
    bl       sub_020CA4BC             @ 020E6FAC 428dffeb
    cmp      r0, #0                   @ 020E6FB0 000050e3
    bne      loc_020E6FD8             @ 020E6FB4 0700001a
    add      r0, r6, #1               @ 020E6FB8 010086e2
    lsl      r1, r0, #0x10            @ 020E6FBC 0018a0e1
    mov      r0, #2                   @ 020E6FC0 0200a0e3
    asr      r6, r1, #0x10            @ 020E6FC4 4168a0e1
    bl       sub_0208C1D4             @ 020E6FC8 8194feeb
    b        loc_020E6FD8             @ 020E6FCC 010000ea
loc_020E6FD0:
    mov      r0, r6                   @ 020E6FD0 0600a0e1
    bl       sub_020E6C50             @ 020E6FD4 1dffffeb
loc_020E6FD8:
    bl       thunk_020E2EF4           @ 020E6FD8 c5efffeb
    mvn      r2, #2                   @ 020E6FDC 0220e0e3
    cmp      r0, r2                   @ 020E6FE0 020050e1
    beq      loc_020E7004             @ 020E6FE4 0600000a
    add      r1, r2, #1               @ 020E6FE8 011082e2
    cmp      r0, r1                   @ 020E6FEC 010050e1
    beq      loc_020E7164             @ 020E6FF0 5b00000a
    add      r1, r2, #2               @ 020E6FF4 021082e2
    cmp      r0, r1                   @ 020E6FF8 010050e1
    beq      loc_020E7224             @ 020E6FFC 8800000a
    b        loc_020E7174             @ 020E7000 5b0000ea
loc_020E7004:
    bl       sub_020936E4             @ 020E7004 b6b1feeb
    cmp      r0, #0                   @ 020E7008 000050e3
    beq      loc_020E704C             @ 020E700C 0e00000a
    bl       sub_020E2E8C             @ 020E7010 9defffeb
    cmp      r1, r5                   @ 020E7014 050051e1
    cmpeq    r0, r5                   @ 020E7018 05005001
    beq      loc_020E7044             @ 020E701C 0800000a
    bl       save_digimon_find_slot   @ 020E7020 761bffeb
    bl       save_digimon_get         @ 020E7024 8e1bffeb
    ldr      r1, [sb, #4]             @ 020E7028 041099e5
    cmp      r1, #1                   @ 020E702C 010051e3
    bne      loc_020E703C             @ 020E7030 0100001a
loc_020E7034:
    bl       sub_020F7860             @ 020E7034 094200eb
    b        loc_020E7224             @ 020E7038 790000ea
loc_020E703C:
    bl       sub_020F77D4             @ 020E703C e44100eb
    b        loc_020E7224             @ 020E7040 770000ea
loc_020E7044:
    bl       thunk_020F799C           @ 020E7044 544200eb
    b        loc_020E7224             @ 020E7048 750000ea
loc_020E704C:
    bl       sub_020E2F00             @ 020E704C abefffeb
    cmp      r0, #0                   @ 020E7050 000050e3
    beq      loc_020E7088             @ 020E7054 0b00000a
    bl       sub_020E2E8C             @ 020E7058 8befffeb
    cmp      r1, r5                   @ 020E705C 050051e1
    cmpeq    r0, r5                   @ 020E7060 05005001
    beq      loc_020E7084             @ 020E7064 0600000a
    bl       save_digimon_find_slot   @ 020E7068 641bffeb
    bl       save_digimon_get         @ 020E706C 7c1bffeb
    ldr      r1, [sb, #4]             @ 020E7070 041099e5
    cmp      r1, #1                   @ 020E7074 010051e3
    bne      loc_020E7080             @ 020E7078 0000001a
    b        loc_020E7034             @ 020E707C ecffffea
loc_020E7080:
    b        loc_020E703C             @ 020E7080 edffffea
loc_020E7084:
    b        loc_020E7044             @ 020E7084 eeffffea
loc_020E7088:
    bl       sub_020E3354             @ 020E7088 b1f0ffeb
    cmp      r0, #0                   @ 020E708C 000050e3
    bne      loc_020E7158             @ 020E7090 3000001a
    mov      r0, #0                   @ 020E7094 0000a0e3
    bl       thunk_020EA1C4           @ 020E7098 490c00eb
    bl       thunk_020EA250           @ 020E709C 6b0c00eb
    mov      r7, r0                   @ 020E70A0 0070a0e1
    mov      r8, #0xff                @ 020E70A4 ff80a0e3
    bl       sub_020AE81C             @ 020E70A8 db1dffeb
    cmp      r0, #1                   @ 020E70AC 010050e3
    ldrlt    r1, [pc, #0xd08]         @ 020E70B0 081d9fb5
    .thumb
    strh     r1, [r0]                 @ 020E70B4 0180
    add      sp, #0x20                @ 020E70B6 08b0
    movs     r2, r0                   @ 020E70B8 0200
    b        loc_020E775E             @ 020E70BA 50e3
    .hword   0x1D00              @ 020E70BC

@ ======================================================================
@ sub_020E70BE  [thumb]  addr=0x020E70BE size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E70BE:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020E70BE 9fb5
    strh     r1, [r0]                 @ 020E70C0 0180
    add      sp, #0x20                @ 020E70C2 08b0
    movs     r3, r0                   @ 020E70C4 0300
    b        loc_020E776A             @ 020E70C6 50e3
    .hword   0x1CF8              @ 020E70C8

@ ======================================================================
@ sub_020E70CA  [thumb]  addr=0x020E70CA size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E70CA:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020E70CA 9fb5
    strh     r1, [r0]                 @ 020E70CC 0180
    add      sp, #0x20                @ 020E70CE 08b0
    movs     r4, r0                   @ 020E70D0 0400
    b        loc_020E7776             @ 020E70D2 50e3
    .hword   0x0CF0              @ 020E70D4

@ ======================================================================
@ sub_020E70D6  [thumb]  addr=0x020E70D6 size=0x3E8  category=unknown
@   - Contains a loop
@   - Calls: thunk_020EA1C4, sub_020E2E8C, save_digimon_find_slot, save_digimon_get, sub_020F7860, sub_020F77D4, thunk_020F799C, sub_020E6850 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E70D6:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020E70D6 9fb5
    strh     r0, [r0]                 @ 020E70D8 0080
    add      sp, #0x20                @ 020E70DA 08b0
    movs     r1, r0                   @ 020E70DC 0100
    b        loc_020E7790             @ 020E70DE 57e3
    .word    0x1A000002          @ 020E70E0
    .word    0xE1A01008          @ 020E70E4
    .word    0xE3A00000          @ 020E70E8
    .word    0xEA000003          @ 020E70EC
    .word    0xE3570002          @ 020E70F0
    .word    0x1A000002          @ 020E70F4
    .word    0xE1A01008          @ 020E70F8
    .word    0xE3A00001          @ 020E70FC
    .word    0xEBFFFDA3          @ 020E7100
    .word    0xE3570000          @ 020E7104
    .word    0x0A000045          @ 020E7108
    .word    0xE5990000          @ 020E710C
    .word    0xE1A01005          @ 020E7110
    .word    0xE590001C          @ 020E7114
    .word    0xE2800C07          @ 020E7118
    .word    0xE1D009F6          @ 020E711C
    .word    0xEBFFFD18          @ 020E7120
    .word    0xEBFEB01B          @ 020E7124
    .word    0xEBFFEF57          @ 020E7128
    .word    0xE1510005          @ 020E712C
    .word    0x01500005          @ 020E7130
    .word    0x0A000006          @ 020E7134
    .word    0xEBFF1B30          @ 020E7138
    .word    0xEBFF1B48          @ 020E713C
    .word    0xE5991004          @ 020E7140
    .word    0xE3510001          @ 020E7144
    .word    0x1A000000          @ 020E7148
    .word    0xEAFFFFB8          @ 020E714C
    .word    0xEAFFFFB9          @ 020E7150
    .word    0xEAFFFFBA          @ 020E7154
    .arm
loc_020E7158:
    mov      r0, #1                   @ 020E7158 0100a0e3
    bl       thunk_020EA1C4           @ 020E715C 180c00eb
    b        loc_020E7224             @ 020E7160 2f0000ea
loc_020E7164:
    add      r0, r6, #1               @ 020E7164 010086e2
    lsl      r0, r0, #0x10            @ 020E7168 0008a0e1
    asr      r6, r0, #0x10            @ 020E716C 4068a0e1
    b        loc_020E7224             @ 020E7170 2b0000ea
loc_020E7174:
    bl       sub_020E2E8C             @ 020E7174 44efffeb
    cmp      r1, r5                   @ 020E7178 050051e1
    cmpeq    r0, r5                   @ 020E717C 05005001
    beq      loc_020E71A8             @ 020E7180 0800000a
    bl       save_digimon_find_slot   @ 020E7184 1d1bffeb
    bl       save_digimon_get         @ 020E7188 351bffeb
    ldr      r1, [sb, #4]             @ 020E718C 041099e5
    cmp      r1, #1                   @ 020E7190 010051e3
    bne      loc_020E71A0             @ 020E7194 0100001a
    bl       sub_020F7860             @ 020E7198 b04100eb
    b        loc_020E71AC             @ 020E719C 020000ea
loc_020E71A0:
    bl       sub_020F77D4             @ 020E71A0 8b4100eb
    b        loc_020E71AC             @ 020E71A4 000000ea
loc_020E71A8:
    bl       thunk_020F799C           @ 020E71A8 fb4100eb
loc_020E71AC:
    mov      r0, #1                   @ 020E71AC 0100a0e3
    bl       thunk_020EA1C4           @ 020E71B0 030c00eb
    ldr      r0, [sb, #4]             @ 020E71B4 040099e5
    cmp      r0, #0                   @ 020E71B8 000050e3
    bne      loc_020E71C4             @ 020E71BC 0000001a
    b        loc_020E71E0             @ 020E71C0 060000ea
loc_020E71C4:
    cmp      r0, #1                   @ 020E71C4 010050e3
    bne      loc_020E71D8             @ 020E71C8 0200001a
    ldr      r0, [sb]                 @ 020E71CC 000099e5
    mov      r1, #0xc8                @ 020E71D0 c810a0e3
    b        loc_020E71EC             @ 020E71D4 040000ea
loc_020E71D8:
    cmp      r0, #2                   @ 020E71D8 020050e3
    bne      loc_020E71F8             @ 020E71DC 0500001a
loc_020E71E0:
    bl       sub_020E6850             @ 020E71E0 9afdffeb
    ldr      r0, [sb]                 @ 020E71E4 000099e5
    mov      r1, #0x14                @ 020E71E8 1410a0e3
loc_020E71EC:
    ldr      r0, [r0, #0x1c]          @ 020E71EC 1c0090e5
    add      r0, r0, #0x100           @ 020E71F0 010c80e2
    strh     r1, [r0, #0x68]          @ 020E71F4 b816c0e1
loc_020E71F8:
    mov      r0, #1                   @ 020E71F8 0100a0e3
    bl       sub_020E2DB4             @ 020E71FC eceeffeb
    mov      r0, r5                   @ 020E7200 0500a0e1
    bl       sub_020E6C50             @ 020E7204 91feffeb
    bl       sub_020E2E8C             @ 020E7208 1fefffeb
    ldr      r2, [sb]                 @ 020E720C 002099e5
    ldr      r2, [r2, #0x1c]          @ 020E7210 1c2092e5
    str      r0, [r2, #0x79c]         @ 020E7214 9c0782e5
    mov      r0, r5                   @ 020E7218 0500a0e1
    str      r1, [r2, #0x7a0]         @ 020E721C a01782e5
    bl       sub_020E2DDC             @ 020E7220 edeeffeb
loc_020E7224:
    cmp      r6, #0                   @ 020E7224 000056e3
    beq      loc_020E8A68             @ 020E7228 0e06000a
    mov      r0, r4                   @ 020E722C 0400a0e1
    bl       sub_020E2E70             @ 020E7230 0eefffeb
    mov      r0, r4                   @ 020E7234 0400a0e1
    bl       thunk_020930A8           @ 020E7238 9aaffeeb
    ldr      r0, [sb]                 @ 020E723C 000099e5
    mov      r2, #0xa                 @ 020E7240 0a20a0e3
    ldr      r1, [r0, #0x1c]          @ 020E7244 1c1090e5
    mov      r0, r5                   @ 020E7248 0500a0e1
    add      r1, r1, #0x100           @ 020E724C 011c81e2
    strh     r2, [r1, #0x68]          @ 020E7250 b826c1e1
    bl       sub_020E6C50             @ 020E7254 7dfeffeb
    mov      r0, r5                   @ 020E7258 0500a0e1
loc_020E725C:
    bl       sub_020E2DDC             @ 020E725C deeeffeb
    b        loc_020E8A68             @ 020E7260 000600ea
loc_020E7264:
    cmp      r0, #0xa                 @ 020E7264 0a0050e3
    bne      loc_020E7294             @ 020E7268 0900001a
    mov      r2, r6                   @ 020E726C 0620a0e1
    mov      r0, #3                   @ 020E7270 0300a0e3
    mov      r1, #1                   @ 020E7274 0110a0e3
    mov      r3, #0x1e                @ 020E7278 1e30a0e3
    bl       sub_020797EC             @ 020E727C 5a49feeb
    ldr      r0, [sb]                 @ 020E7280 000099e5
    mov      r1, #0xb                 @ 020E7284 0b10a0e3
loc_020E7288:
    ldr      r0, [r0, #0x1c]          @ 020E7288 1c0090e5
    add      r0, r0, #0x100           @ 020E728C 010c80e2
    b        loc_020E8654             @ 020E7290 ef0400ea
loc_020E7294:
    cmp      r0, #0xb                 @ 020E7294 0b0050e3
    bne      loc_020E72C4             @ 020E7298 0900001a
    mov      r0, r6                   @ 020E729C 0600a0e1
    bl       sub_02079920             @ 020E72A0 9e49feeb
    cmp      r0, #0                   @ 020E72A4 000050e3
    beq      loc_020E8A68             @ 020E72A8 ee05000a
    bl       sub_020E2D64             @ 020E72AC aceeffeb
    bl       thunk_020EA1A4           @ 020E72B0 bb0b00eb
    bl       thunk_020F799C           @ 020E72B4 b84100eb
    ldr      r0, [sb]                 @ 020E72B8 000099e5
    mov      r1, #0xc                 @ 020E72BC 0c10a0e3
    b        loc_020E7288             @ 020E72C0 f0ffffea
loc_020E72C4:
    cmp      r0, #0xc                 @ 020E72C4 0c0050e3
    bne      loc_020E72E4             @ 020E72C8 0500001a
    bl       sub_0209AB68             @ 020E72CC 25cefeeb
    cmp      r0, #0                   @ 020E72D0 000050e3
    beq      loc_020E8A68             @ 020E72D4 e305000a
    ldr      r0, [sb]                 @ 020E72D8 000099e5
    bl       sub_02079118             @ 020E72DC 8d47feeb
    b        loc_020E8A68             @ 020E72E0 e00500ea
loc_020E72E4:
    cmp      r0, #0x14                @ 020E72E4 140050e3
    bne      loc_020E74F8             @ 020E72E8 8200001a
    mov      r0, r4                   @ 020E72EC 0400a0e1
    mov      r7, #0x1e                @ 020E72F0 1e70a0e3
    mov      r5, #3                   @ 020E72F4 0350a0e3
    bl       thunk_020EA1C4           @ 020E72F8 b10b00eb
    bl       sub_0209AB68             @ 020E72FC 19cefeeb
    cmp      r0, #0                   @ 020E7300 000050e3
    beq      loc_020E8A68             @ 020E7304 d705000a
    ldr      r8, [sb]                 @ 020E7308 008099e5
    ldr      r1, [r8, #0x1c]          @ 020E730C 1c1098e5
    ldr      r0, [r1, #0x164]         @ 020E7310 640191e5
    cmp      r0, #3                   @ 020E7314 030050e3
    addls    pc, pc, r0, lsl #2       @ 020E7318 00f18f90
    b        loc_020E8A68             @ 020E731C d10500ea
    .word    0xEA000002          @ 020E7320
    .word    0xEA00004B          @ 020E7324
    .word    0xEA000053          @ 020E7328
    .word    0xEA00006A          @ 020E732C
    .word    0xE5990004          @ 020E7330
    .word    0xE3500000          @ 020E7334
    .word    0x1A000041          @ 020E7338
    .word    0xE591079C          @ 020E733C
    .word    0xE59117A0          @ 020E7340
    .word    0xEBFF910A          @ 020E7344
    .word    0xE1A04000          @ 020E7348
    .word    0xE3540004          @ 020E734C
    .word    0x908FF104          @ 020E7350
    .word    0xEA000030          @ 020E7354
    .thumb
loc_020E7358:
    movs     r3, r0                   @ 020E7358 0300
    and.w    r0, r0, lr, lsr #32      @ 020E735A 00ea1e00
    and.w    r0, r0, r0, asr #32      @ 020E735E 00ea2000
    and.w    r0, r0, r2, asr #32      @ 020E7362 00ea2200
    and.w    r0, r0, r4, asr #32      @ 020E7366 00ea2400
    and.w    r0, r0, r0               @ 020E736A 00ea0000
    b        loc_020E6EA4             @ 020E736E 99e5
    .word    0xE590001C          @ 020E7370
    .word    0xE2800C01          @ 020E7374
    .word    0xE1C076B8          @ 020E7378
    .word    0xEB004186          @ 020E737C
    .word    0xE5995000          @ 020E7380
    .word    0xEBFFEEC0          @ 020E7384
    .word    0xE595201C          @ 020E7388
    .word    0xE582079C          @ 020E738C
    .word    0xE58217A0          @ 020E7390
    .word    0xE595101C          @ 020E7394
    .word    0xE591079C          @ 020E7398
    .word    0xE59117A0          @ 020E739C
    .word    0xEBFF9093          @ 020E73A0
    .word    0xE5991000          @ 020E73A4
    .hword   0x101C              @ 020E73A8
loc_020E73AA:
    b        loc_020E6ED0             @ 020E73AA 91e5
    .word    0xE2811C07          @ 020E73AC
    .word    0xE1C109B8          @ 020E73B0
    .word    0xE5990000          @ 020E73B4
    .word    0xE590101C          @ 020E73B8
    .word    0xE591079C          @ 020E73BC
    .word    0xE59117A0          @ 020E73C0
    .word    0xEBFF908A          @ 020E73C4
    .word    0xE5991000          @ 020E73C8
    .word    0xE591101C          @ 020E73CC
    .word    0xE2811C07          @ 020E73D0
    .word    0xE1C109BA          @ 020E73D4
loc_020E73D8:
    movs     r7, r1                   @ 020E73D8 0f00
    and.w    r0, r0, r0, lsl #4       @ 020E73DA 00ea0010
    b        loc_020E6F14             @ 020E73DE 99e5
    .word    0xE3A00016          @ 020E73E0
    .word    0xEA000007          @ 020E73E4
    .word    0xE5991000          @ 020E73E8
    .word    0xE3A00017          @ 020E73EC
    .word    0xEA000004          @ 020E73F0
    .word    0xE5991000          @ 020E73F4
    .word    0xE3A00018          @ 020E73F8
    .word    0xEA000001          @ 020E73FC
    .word    0xE5991000          @ 020E7400
    .word    0xE3A00019          @ 020E7404
    .word    0xE591101C          @ 020E7408
    .word    0xE3A02006          @ 020E740C
    .word    0xE2811096          @ 020E7410
    .word    0xE2811B01          @ 020E7414
    .word    0xEBFF9055          @ 020E7418
    .word    0xE3540000          @ 020E741C
    .word    0x0A000590          @ 020E7420
    .word    0xE5990000          @ 020E7424
    .word    0xE590001C          @ 020E7428
    .word    0xE2800096          @ 020E742C
    .word    0xE2800B01          @ 020E7430
loc_020E7434:
    stc2l    p11, c14, [sb, #0x3fc]!  @ 020E7434 e9fdffeb
    movs     r0, r0                   @ 020E7438 0000
    b        loc_020E6F70             @ 020E743A 99e5
    .word    0xE3A01015          @ 020E743C
    .word    0xEAFFFF90          @ 020E7440
    .word    0xE3500002          @ 020E7444
    .word    0x02810C01          @ 020E7448
    .word    0x03A01F4B          @ 020E744C
    .word    0x01C016B8          @ 020E7450
    .word    0xEA000583          @ 020E7454
    .word    0xEBFFEE8B          @ 020E7458
    .word    0xE598301C          @ 020E745C
    .word    0xE3A02064          @ 020E7460
    .word    0xE583079C          @ 020E7464
    .word    0xE58317A0          @ 020E7468
    .word    0xE598001C          @ 020E746C
    .word    0xE2800C01          @ 020E7470
    .word    0xE1C026B8          @ 020E7474
    .word    0xEA00057A          @ 020E7478
    .word    0xEBFFEE82          @ 020E747C
loc_020E7480:
    subs     r6, r3, r1               @ 020E7480 5e1a
    .hword   0xEBFF              @ 020E7482
    .word    0xEBFF1A76          @ 020E7484
    .word    0xE1A05000          @ 020E7488
    .word    0xE1A00004          @ 020E748C
    .word    0xEBFFEE47          @ 020E7490
    .word    0xE5950024          @ 020E7494
loc_020E7498:
    movs     r4, r1                   @ 020E7498 0c00
    b        loc_020E7ABE             @ 020E749A 10e3
    .word    0x0A000002          @ 020E749C
    .word    0xE5990000          @ 020E74A0
    .word    0xE3A01046          @ 020E74A4
    .word    0xEAFFFF76          @ 020E74A8
    .word    0xE1D500FC          @ 020E74AC
    .word    0xE3500036          @ 020E74B0
    .word    0xE5990000          @ 020E74B4
    .word    0xB3A0103C          @ 020E74B8
    .hword   0x001C              @ 020E74BC

@ ======================================================================
@ sub_020E74BE  [thumb]  addr=0x020E74BE size=0x270  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E2DB4, sub_0209AB68, mi_cpu_fill8, sub_020E3178, sub_020E30A4, sub_020E6588, sub_020E2DDC, sub_020E3354 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E74BE:
    .thumb
    push     {r4, r7, lr}             @ 020E74BE 90b5
    lsrs     r1, r0, #0x10            @ 020E74C0 010c
    uxth     r0, r0                   @ 020E74C2 80b2
    asrs     r0, r7, #0x1a            @ 020E74C4 b816
    cbz      r0, #0x20e74fa           @ 020E74C6 c0b1
    movs     r4, r3                   @ 020E74C8 1c00
    adr      r5, #0x240               @ 020E74CA 90a5
    asrs     r2, r6, #0x20            @ 020E74CC 3210
    adr      r3, #0x280               @ 020E74CE a0a3
    lsrs     r1, r0, #0x10            @ 020E74D0 010c
    adr      r2, #0x200               @ 020E74D2 80a2
    asrs     r0, r7, #0x1a            @ 020E74D4 b816
    adr      r1, #0x300               @ 020E74D6 c0a1
    lsls     r2, r4, #0x15            @ 020E74D8 6205
    and.w    r0, r0, r6               @ 020E74DA 00ea0600
    b        loc_020E7822             @ 020E74DE a0e1
    .arm
loc_020E74E0:
    bl       sub_020E2DB4             @ 020E74E0 33eeffeb
    ldr      r0, [sb]                 @ 020E74E4 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E74E8 1c0090e5
    add      r0, r0, #0x100           @ 020E74EC 010c80e2
    strh     r5, [r0, #0x68]          @ 020E74F0 b856c0e1
    b        loc_020E8A68             @ 020E74F4 5b0500ea
loc_020E74F8:
    cmp      r0, #0x15                @ 020E74F8 150050e3
    bne      loc_020E752C             @ 020E74FC 0a00001a
    mov      r4, #3                   @ 020E7500 0340a0e3
    bl       sub_0209AB68             @ 020E7504 97cdfeeb
    cmp      r0, #0                   @ 020E7508 000050e3
    beq      loc_020E8A68             @ 020E750C 5505000a
loc_020E7510:
    mov      r0, r6                   @ 020E7510 0600a0e1
    bl       sub_020E2DB4             @ 020E7514 26eeffeb
loc_020E7518:
    ldr      r0, [sb]                 @ 020E7518 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E751C 1c0090e5
    add      r0, r0, #0x100           @ 020E7520 010c80e2
    strh     r4, [r0, #0x68]          @ 020E7524 b846c0e1
    b        loc_020E8A68             @ 020E7528 4e0500ea
loc_020E752C:
    cmp      r0, #0x1e                @ 020E752C 1e0050e3
    bne      loc_020E7600             @ 020E7530 3200001a
    strh     r4, [r1, #0x6a]          @ 020E7534 ba46c1e1
    ldr      r0, [sb]                 @ 020E7538 000099e5
    mov      r4, r6                   @ 020E753C 0640a0e1
    ldr      r0, [r0, #0x1c]          @ 020E7540 1c0090e5
    mov      r2, #0x140               @ 020E7544 052da0e3
    add      r0, r0, #0x100           @ 020E7548 010c80e2
    ldrsh    r1, [r0, #0x68]          @ 020E754C f816d0e1
    add      r1, r1, #1               @ 020E7550 011081e2
    strh     r1, [r0, #0x68]          @ 020E7554 b816c0e1
    ldr      r0, [sb]                 @ 020E7558 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E755C 1c0090e5
    add      r0, r0, #0x700           @ 020E7560 070c80e2
    ldrsh    r1, [r0, #0x96]          @ 020E7564 f619d0e1
    cmp      r1, #6                   @ 020E7568 060051e3
    strhgt   r6, [r0, #0x96]          @ 020E756C b669c0c1
    ldr      r0, [sb]                 @ 020E7570 000099e5
    mov      r1, r4                   @ 020E7574 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 020E7578 1c0090e5
    add      r0, r0, #0x700           @ 020E757C 070c80e2
    ldrsh    r3, [r0, #0x96]          @ 020E7580 f639d0e1
    strh     r3, [r0, #0x9a]          @ 020E7584 ba39c0e1
    ldr      r0, [sb]                 @ 020E7588 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E758C 1c0090e5
    add      r0, r0, #0x3ac           @ 020E7590 eb0f80e2
    add      r0, r0, #0x400           @ 020E7594 010b80e2
    bl       mi_cpu_fill8             @ 020E7598 7a82fceb
    ldr      r5, [sb]                 @ 020E759C 005099e5
    ldr      r1, [r5, #0x1c]          @ 020E75A0 1c1095e5
    add      r0, r1, #0x39c           @ 020E75A4 e70f81e2
    add      r2, r0, #0x400           @ 020E75A8 012b80e2
    add      r1, r1, #0x3ac           @ 020E75AC eb1f81e2
    add      r0, r1, #0x400           @ 020E75B0 010b81e2
    ldm      r2, {r2, r3}             @ 020E75B4 0c0092e8
    stm      r0, {r2, r3}             @ 020E75B8 0c0080e8
    ldr      r0, [r5, #0x1c]          @ 020E75BC 1c0095e5
    add      r0, r0, #0x3ac           @ 020E75C0 eb0f80e2
    add      r0, r0, #0x400           @ 020E75C4 010b80e2
    bl       sub_020E3178             @ 020E75C8 eaeeffeb
    mov      r1, r4                   @ 020E75CC 0410a0e1
    mov      r2, r4                   @ 020E75D0 0420a0e1
    mov      r0, #0x400               @ 020E75D4 010ba0e3
    bl       sub_020E30A4             @ 020E75D8 b1eeffeb
    ldr      r0, [sb]                 @ 020E75DC 000099e5
    mov      r1, #1                   @ 020E75E0 0110a0e3
    ldr      r0, [r0, #0x1c]          @ 020E75E4 1c0090e5
    add      r0, r0, #0x700           @ 020E75E8 070c80e2
    ldrsh    r0, [r0, #0x96]          @ 020E75EC f609d0e1
    bl       sub_020E6588             @ 020E75F0 e4fbffeb
    mov      r0, r4                   @ 020E75F4 0400a0e1
loc_020E75F8:
    bl       sub_020E2DB4             @ 020E75F8 ededffeb
    b        loc_020E8A68             @ 020E75FC 190500ea
loc_020E7600:
    cmp      r0, #0x1f                @ 020E7600 1f0050e3
    mov      r5, #3                   @ 020E7604 0350a0e3
    bne      loc_020E7A44             @ 020E7608 0d01001a
    mov      r0, r4                   @ 020E760C 0400a0e1
    bl       sub_020E2DDC             @ 020E7610 f1edffeb
    bl       sub_020E3354             @ 020E7614 4eefffeb
    cmp      r0, #0                   @ 020E7618 000050e3
    bne      loc_020E7648             @ 020E761C 0900001a
    mov      r0, r4                   @ 020E7620 0400a0e1
    bl       sub_020E6C50             @ 020E7624 89fdffeb
    add      r0, sp, #0x68            @ 020E7628 68008de2
    mov      r1, r4                   @ 020E762C 0410a0e1
    bl       sub_020CA4BC             @ 020E7630 a18bffeb
    cmp      r0, #0                   @ 020E7634 000050e3
    addeq    r0, r6, #1               @ 020E7638 01008602
    lsleq    r0, r0, #0x10            @ 020E763C 0008a001
    asreq    r6, r0, #0x10            @ 020E7640 4068a001
    b        loc_020E7650             @ 020E7644 010000ea
loc_020E7648:
    mov      r0, r6                   @ 020E7648 0600a0e1
    bl       sub_020E6C50             @ 020E764C 7ffdffeb
loc_020E7650:
    bl       thunk_020E2EF4           @ 020E7650 27eeffeb
    mvn      r2, #2                   @ 020E7654 0220e0e3
    cmp      r0, r2                   @ 020E7658 020050e1
    beq      loc_020E767C             @ 020E765C 0600000a
    add      r1, r2, #1               @ 020E7660 011082e2
    cmp      r0, r1                   @ 020E7664 010050e1
    beq      loc_020E77CC             @ 020E7668 5700000a
    add      r1, r2, #2               @ 020E766C 021082e2
    cmp      r0, r1                   @ 020E7670 010050e1
    beq      loc_020E79E8             @ 020E7674 db00000a
    b        loc_020E77DC             @ 020E7678 570000ea
loc_020E767C:
    bl       sub_020936E4             @ 020E767C 18b0feeb
    cmp      r0, #0                   @ 020E7680 000050e3
    beq      loc_020E76F8             @ 020E7684 1b00000a
    ldr      r5, [sb]                 @ 020E7688 005099e5
    bl       sub_020E2E8C             @ 020E768C feedffeb
    ldr      r2, [r5, #0x1c]          @ 020E7690 1c2095e5
    str      r0, [r2, #0x7a4]         @ 020E7694 a40782e5
    str      r1, [r2, #0x7a8]         @ 020E7698 a81782e5
    ldr      r0, [r5, #0x1c]          @ 020E769C 1c0095e5
    ldr      r1, [r0, #0x7a8]         @ 020E76A0 a81790e5
    ldr      r0, [r0, #0x7a4]         @ 020E76A4 a40790e5
    cmp      r1, r7                   @ 020E76A8 070051e1
    cmpeq    r0, r7                   @ 020E76AC 07005001
    bne      loc_020E76D0             @ 020E76B0 0600001a
    ldr      r0, [sb]                 @ 020E76B4 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E76B8 1c0090e5
    add      r0, r0, #0x700           @ 020E76BC 070c80e2
    ldrsh    r1, [r0, #0x96]          @ 020E76C0 f619d0e1
    strh     r1, [r0, #0x9a]          @ 020E76C4 ba19c0e1
    bl       thunk_020F799C           @ 020E76C8 b34000eb
    b        loc_020E76E4             @ 020E76CC 040000ea
loc_020E76D0:
    bl       sub_020CB5F4             @ 020E76D0 c78fffeb
    ldr      r1, [sb]                 @ 020E76D4 001099e5
    ldr      r1, [r1, #0x1c]          @ 020E76D8 1c1091e5
    add      r1, r1, #0x700           @ 020E76DC 071c81e2
    strh     r0, [r1, #0x9a]          @ 020E76E0 ba09c1e1
loc_020E76E4:
    ldr      r0, [sb]                 @ 020E76E4 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E76E8 1c0090e5
    add      r0, r0, #0x100           @ 020E76EC 010c80e2
    strh     r4, [r0, #0x6c]          @ 020E76F0 bc46c0e1
    b        loc_020E79E8             @ 020E76F4 bb0000ea
loc_020E76F8:
    bl       sub_020E3354             @ 020E76F8 15efffeb
    cmp      r0, #0                   @ 020E76FC 000050e3
    bne      loc_020E77C0             @ 020E7700 2e00001a
    mov      r0, #0                   @ 020E7704 0000a0e3
    bl       thunk_020EA1C4           @ 020E7708 ad0a00eb
    bl       thunk_020EA250           @ 020E770C cf0a00eb
    mov      r5, r0                   @ 020E7710 0050a0e1
    mov      r7, #0x7f                @ 020E7714 7f70a0e3
    bl       sub_020AE81C             @ 020E7718 3f1cffeb
    cmp      r0, #1                   @ 020E771C 010050e3
    ldrlt    r1, [pc, #0x698]         @ 020E7720 98169fb5
    .thumb
    strb     r1, [r0]                 @ 020E7724 0170
    add      sp, #0x1c                @ 020E7726 07b0
    movs     r2, r0                   @ 020E7728 0200
    b        loc_020E7DCE             @ 020E772A 50e3
    .hword   0x1690              @ 020E772C

@ ======================================================================
@ sub_020E772E  [thumb]  addr=0x020E772E size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E772E:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020E772E 9fb5
    strb     r1, [r0]                 @ 020E7730 0170
    add      sp, #0x1c                @ 020E7732 07b0
    movs     r3, r0                   @ 020E7734 0300
    b        loc_020E7DDA             @ 020E7736 50e3
    .hword   0x1688              @ 020E7738

@ ======================================================================
@ sub_020E773A  [thumb]  addr=0x020E773A size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E773A:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020E773A 9fb5
    strb     r1, [r0]                 @ 020E773C 0170
    add      sp, #0x1c                @ 020E773E 07b0
    movs     r4, r0                   @ 020E7740 0400
    b        loc_020E7DE6             @ 020E7742 50e3
    .hword   0x0680              @ 020E7744

@ ======================================================================
@ sub_020E7746  [thumb]  addr=0x020E7746 size=0xBDE  category=unknown
@   - Contains a loop
@   - Calls: thunk_020EA1C4, sub_020E2DDC, sub_020E6C50, sub_020E2E8C, sub_020CB5F4, sub_020E2DB4, sub_020CB82C, sub_020E6BE0 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E7746:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020E7746 9fb5
    strb     r0, [r0]                 @ 020E7748 0070
    add      sp, #0x1c                @ 020E774A 07b0
    movs     r1, r0                   @ 020E774C 0100
    b        loc_020E7DFC             @ 020E774E 55e3
    .word    0x1A000002          @ 020E7750
    .word    0xE1A01007          @ 020E7754
    .word    0xE3A00000          @ 020E7758
    .hword   0x0003              @ 020E775C
loc_020E775E:
    and.w    r0, r0, r2               @ 020E775E 00ea0200
    b        loc_020E7E10             @ 020E7762 55e3
    .word    0x1A000002          @ 020E7764
    .hword   0x1007              @ 020E7768
loc_020E776A:
    b        loc_020E7AAE             @ 020E776A a0e1
    .word    0xE3A00001          @ 020E776C
    .word    0xEBFFFC07          @ 020E7770
    .hword   0x0000              @ 020E7774
loc_020E7776:
    b        loc_020E7E24             @ 020E7776 55e3
    .word    0x0A00009A          @ 020E7778
    .word    0xEBFEAE85          @ 020E777C
    .word    0xE5990000          @ 020E7780
    .word    0xE1A01004          @ 020E7784
    .word    0xE590001C          @ 020E7788
    .word    0xE2800C07          @ 020E778C
loc_020E7790:
    lsrs     r6, r6, #7               @ 020E7790 f609
    b        loc_020E7B36             @ 020E7792 d0e1
    .word    0xEBFFFB7B          @ 020E7794
    .word    0xE5995000          @ 020E7798
    .word    0xEBFFEDBA          @ 020E779C
    .word    0xE595201C          @ 020E77A0
    .word    0xE58207A4          @ 020E77A4
    .word    0xE58217A8          @ 020E77A8
    .word    0xE595001C          @ 020E77AC
    .word    0xE2800C07          @ 020E77B0
    .word    0xE1D019F6          @ 020E77B4
    .word    0xE1C019BA          @ 020E77B8
    .word    0xEAFFFFC8          @ 020E77BC
    .arm
loc_020E77C0:
    mov      r0, #1                   @ 020E77C0 0100a0e3
    bl       thunk_020EA1C4           @ 020E77C4 7e0a00eb
    b        loc_020E79E8             @ 020E77C8 860000ea
loc_020E77CC:
    add      r0, r6, #1               @ 020E77CC 010086e2
    lsl      r0, r0, #0x10            @ 020E77D0 0008a0e1
    asr      r6, r0, #0x10            @ 020E77D4 4068a0e1
    b        loc_020E79E8             @ 020E77D8 820000ea
loc_020E77DC:
    mov      r0, r7                   @ 020E77DC 0700a0e1
    bl       sub_020E2DDC             @ 020E77E0 7dedffeb
    mov      r0, #1                   @ 020E77E4 0100a0e3
    bl       thunk_020EA1C4           @ 020E77E8 750a00eb
    mov      r0, r7                   @ 020E77EC 0700a0e1
    bl       sub_020E6C50             @ 020E77F0 16fdffeb
    ldr      r5, [sb]                 @ 020E77F4 005099e5
    bl       sub_020E2E8C             @ 020E77F8 a3edffeb
    ldr      r2, [r5, #0x1c]          @ 020E77FC 1c2095e5
    str      r0, [r2, #0x7a4]         @ 020E7800 a40782e5
    str      r1, [r2, #0x7a8]         @ 020E7804 a81782e5
    ldr      r0, [r5, #0x1c]          @ 020E7808 1c0095e5
    ldr      r1, [r0, #0x7a8]         @ 020E780C a81790e5
    ldr      r0, [r0, #0x7a4]         @ 020E7810 a40790e5
    cmp      r1, r7                   @ 020E7814 070051e1
    cmpeq    r0, r7                   @ 020E7818 07005001
    bne      loc_020E7838             @ 020E781C 0500001a
    ldr      r0, [sb]                 @ 020E7820 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E7824 1c0090e5
    add      r0, r0, #0x700           @ 020E7828 070c80e2
    ldrsh    r1, [r0, #0x96]          @ 020E782C f619d0e1
    strh     r1, [r0, #0x9a]          @ 020E7830 ba19c0e1
    b        loc_020E784C             @ 020E7834 040000ea
loc_020E7838:
    bl       sub_020CB5F4             @ 020E7838 6d8fffeb
    ldr      r1, [sb]                 @ 020E783C 001099e5
    ldr      r1, [r1, #0x1c]          @ 020E7840 1c1091e5
    add      r1, r1, #0x700           @ 020E7844 071c81e2
    strh     r0, [r1, #0x9a]          @ 020E7848 ba09c1e1
loc_020E784C:
    mov      r0, #1                   @ 020E784C 0100a0e3
    bl       sub_020E2DB4             @ 020E7850 57edffeb
    ldr      r0, [sb]                 @ 020E7854 000099e5
    ldr      r3, [r0, #0x1c]          @ 020E7858 1c3090e5
    add      r0, r3, #0x700           @ 020E785C 070c83e2
    ldrsh    r0, [r0, #0x9a]          @ 020E7860 fa09d0e1
    str      r0, [sp]                 @ 020E7864 00008de5
    ldr      r0, [r3, #0x79c]         @ 020E7868 9c0793e5
    ldr      r1, [r3, #0x7a0]         @ 020E786C a01793e5
    ldr      r2, [r3, #0x7a4]         @ 020E7870 a42793e5
    ldr      r3, [r3, #0x7a8]         @ 020E7874 a83793e5
    bl       sub_020CB82C             @ 020E7878 eb8fffeb
    mov      r5, r0                   @ 020E787C 0050a0e1
    cmp      r5, #0xf                 @ 020E7880 0f0055e3
    addls    pc, pc, r5, lsl #2       @ 020E7884 05f18f90
    b        loc_020E79B8             @ 020E7888 4a0000ea
    .word    0xEA00000E          @ 020E788C
    .word    0xEA000019          @ 020E7890
    .word    0xEA00001B          @ 020E7894
    .word    0xEA00001D          @ 020E7898
    .word    0xEA00001D          @ 020E789C
    .word    0xEA00001F          @ 020E78A0
    .word    0xEA000021          @ 020E78A4
    .word    0xEA000023          @ 020E78A8
    .word    0xEA000025          @ 020E78AC
    .word    0xEA000027          @ 020E78B0
    .word    0xEA000029          @ 020E78B4
    .word    0xEA00002B          @ 020E78B8
    .word    0xEA00002D          @ 020E78BC
    .word    0xEA00002F          @ 020E78C0
    .word    0xEA000031          @ 020E78C4
    .word    0xEA000033          @ 020E78C8
    .word    0xE3A03000          @ 020E78CC
    .word    0xE58D3000          @ 020E78D0
    .word    0xE3A00028          @ 020E78D4
    .word    0xE3A01029          @ 020E78D8
    .word    0xE3A0202A          @ 020E78DC
    .word    0xEBFFFC66          @ 020E78E0
    .word    0xE5990000          @ 020E78E4
    .word    0xE3A01022          @ 020E78E8
    .word    0xE590001C          @ 020E78EC
    .word    0xE2800C01          @ 020E78F0
    .word    0xE1C016B8          @ 020E78F4
    .word    0xEA00002E          @ 020E78F8
    .hword   0x1000              @ 020E78FC
    .thumb
loc_020E78FE:
    b        loc_020E7434             @ 020E78FE 99e5
    .word    0xE3A0001A          @ 020E7900
    .word    0xEA000026          @ 020E7904
    .word    0xE5991000          @ 020E7908
    .word    0xE3A0001B          @ 020E790C
    .word    0xEAFFFFFB          @ 020E7910
    .word    0xEA000020          @ 020E7914
    .word    0xE5991000          @ 020E7918
    .word    0xE3A0001D          @ 020E791C
    .word    0xEAFFFFF7          @ 020E7920
    .word    0xE5991000          @ 020E7924
    .word    0xE3A0001E          @ 020E7928
    .word    0xEAFFFFF4          @ 020E792C
    .word    0xE5991000          @ 020E7930
    .word    0xE3A0001F          @ 020E7934
    .word    0xEAFFFFF1          @ 020E7938
    .word    0xE5991000          @ 020E793C
    .word    0xE3A00020          @ 020E7940
    .word    0xEAFFFFEE          @ 020E7944
loc_020E7948:
    asrs     r0, r0, #0x20            @ 020E7948 0010
    b        loc_020E7480             @ 020E794A 99e5
    .word    0xE3A00021          @ 020E794C
    .word    0xEAFFFFEB          @ 020E7950
    .word    0xE5991000          @ 020E7954
    .word    0xE3A00022          @ 020E7958
    .word    0xEAFFFFE8          @ 020E795C
loc_020E7960:
    asrs     r0, r0, #0x20            @ 020E7960 0010
    b        loc_020E7498             @ 020E7962 99e5
    .word    0xE3A00023          @ 020E7964
    .word    0xEAFFFFE5          @ 020E7968
    .word    0xE5991000          @ 020E796C
    .word    0xE3A00024          @ 020E7970
    .word    0xEAFFFFE2          @ 020E7974
    .word    0xE5991000          @ 020E7978
    .word    0xE3A00025          @ 020E797C
    .word    0xEAFFFFDF          @ 020E7980
    .word    0xE5991000          @ 020E7984
    .word    0xE3A00026          @ 020E7988
    .word    0xEAFFFFDC          @ 020E798C
    .word    0xE5991000          @ 020E7990
    .word    0xE3A00027          @ 020E7994
    .word    0xEAFFFFD9          @ 020E7998
    .word    0xE5991000          @ 020E799C
    .word    0xE3A0001C          @ 020E79A0
    .word    0xE591101C          @ 020E79A4
    .word    0xE3A02006          @ 020E79A8
    .word    0xE2811096          @ 020E79AC
    .word    0xE2811B01          @ 020E79B0
    .word    0xEBFF8EEE          @ 020E79B4
    .arm
loc_020E79B8:
    cmp      r5, #0                   @ 020E79B8 000055e3
    beq      loc_020E79E8             @ 020E79BC 0900000a
    ldr      r0, [sb]                 @ 020E79C0 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E79C4 1c0090e5
    add      r0, r0, #0x96            @ 020E79C8 960080e2
    add      r0, r0, #0x400           @ 020E79CC 010b80e2
    bl       sub_020E6BE0             @ 020E79D0 82fcffeb
    ldr      r0, [sb]                 @ 020E79D4 000099e5
    mov      r1, #0x21                @ 020E79D8 2110a0e3
    ldr      r0, [r0, #0x1c]          @ 020E79DC 1c0090e5
    add      r0, r0, #0x100           @ 020E79E0 010c80e2
    strh     r1, [r0, #0x68]          @ 020E79E4 b816c0e1
loc_020E79E8:
    cmp      r6, #0                   @ 020E79E8 000056e3
    mov      r6, #0                   @ 020E79EC 0060a0e3
    ldr      r5, [pc, #0x3c0]         @ 020E79F0 c0539fe5
    beq      loc_020E8A68             @ 020E79F4 1b04000a
    mov      r0, r4                   @ 020E79F8 0400a0e1
    bl       thunk_020EA1C4           @ 020E79FC f00900eb
    mov      r3, r4                   @ 020E7A00 0430a0e1
    mov      r0, #0x2f                @ 020E7A04 2f00a0e3
    mov      r1, #0x30                @ 020E7A08 3010a0e3
    mov      r2, #0x31                @ 020E7A0C 3120a0e3
    str      r6, [sp]                 @ 020E7A10 00608de5
    bl       sub_020E6A80             @ 020E7A14 19fcffeb
    ldr      r1, [r5]                 @ 020E7A18 001095e5
    mov      r0, r4                   @ 020E7A1C 0400a0e1
    ldr      r1, [r1, #0x1c]          @ 020E7A20 1c1091e5
    mov      r2, #0x20                @ 020E7A24 2020a0e3
    add      r1, r1, #0x100           @ 020E7A28 011c81e2
    strh     r2, [r1, #0x68]          @ 020E7A2C b826c1e1
    bl       sub_020E2DB4             @ 020E7A30 dfecffeb
    mov      r0, r6                   @ 020E7A34 0600a0e1
    bl       sub_020E6C50             @ 020E7A38 84fcffeb
    mov      r0, r6                   @ 020E7A3C 0600a0e1
    b        loc_020E725C             @ 020E7A40 05feffea
loc_020E7A44:
    cmp      r0, #0x20                @ 020E7A44 200050e3
    bne      loc_020E7AB0             @ 020E7A48 1800001a
    mov      r7, #0x1f                @ 020E7A4C 1f70a0e3
    mov      r5, #2                   @ 020E7A50 0250a0e3
    bl       sub_0209AB68             @ 020E7A54 43ccfeeb
    cmp      r0, #0                   @ 020E7A58 000050e3
    beq      loc_020E8A68             @ 020E7A5C 0104000a
    mov      r0, r6                   @ 020E7A60 0600a0e1
    bl       sub_020E2DB4             @ 020E7A64 d2ecffeb
    ldr      r0, [sb]                 @ 020E7A68 000099e5
    ldr      r1, [r0, #0x1c]          @ 020E7A6C 1c1090e5
    ldr      r0, [r1, #0x164]         @ 020E7A70 640191e5
    cmp      r0, #0                   @ 020E7A74 000050e3
    add      r0, r1, #0x100           @ 020E7A78 010c81e2
    strhne   r7, [r0, #0x68]          @ 020E7A7C b876c011
    bne      loc_020E8A68             @ 020E7A80 f803001a
    strh     r4, [r0, #0x68]          @ 020E7A84 b846c0e1
    ldr      r0, [sb]                 @ 020E7A88 000099e5
    mov      r1, r6                   @ 020E7A8C 0610a0e1
    ldr      r0, [r0, #0x1c]          @ 020E7A90 1c0090e5
    mov      r2, r6                   @ 020E7A94 0620a0e1
    add      r3, r0, #0x100           @ 020E7A98 013c80e2
    mov      r0, #0x400               @ 020E7A9C 010ba0e3
    strh     r5, [r3, #0x6c]          @ 020E7AA0 bc56c3e1
    bl       sub_020E30A4             @ 020E7AA4 7eedffeb
    bl       sub_020E32D8             @ 020E7AA8 0aeeffeb
    b        loc_020E8A68             @ 020E7AAC ed0300ea
loc_020E7AB0:
    cmp      r0, #0x21                @ 020E7AB0 210050e3
    bne      loc_020E7ACC             @ 020E7AB4 0400001a
    mov      r4, #0x1f                @ 020E7AB8 1f40a0e3
    bl       sub_0209AB68             @ 020E7ABC 29ccfeeb
    cmp      r0, #0                   @ 020E7AC0 000050e3
    beq      loc_020E8A68             @ 020E7AC4 e703000a
    b        loc_020E7510             @ 020E7AC8 90feffea
loc_020E7ACC:
    cmp      r0, #0x22                @ 020E7ACC 220050e3
    bne      loc_020E7BEC             @ 020E7AD0 4500001a
    mov      r4, #0x1f                @ 020E7AD4 1f40a0e3
    bl       sub_0209AB68             @ 020E7AD8 22ccfeeb
    cmp      r0, #0                   @ 020E7ADC 000050e3
    beq      loc_020E8A68             @ 020E7AE0 e003000a
    ldr      r0, [sb]                 @ 020E7AE4 000099e5
    ldr      r1, [r0, #0x1c]          @ 020E7AE8 1c1090e5
    ldr      r0, [r1, #0x164]         @ 020E7AEC 640191e5
    cmp      r0, #0                   @ 020E7AF0 000050e3
    bne      loc_020E7BE8             @ 020E7AF4 3b00001a
    ldr      r0, [r1, #0x79c]         @ 020E7AF8 9c0791e5
    ldr      r1, [r1, #0x7a0]         @ 020E7AFC a01791e5
    bl       sub_020CB5F4             @ 020E7B00 bb8effeb
    cmp      r0, #0                   @ 020E7B04 000050e3
    beq      loc_020E7B28             @ 020E7B08 0600000a
    ldr      r0, [sb]                 @ 020E7B0C 000099e5
    ldr      r1, [r0, #0x1c]          @ 020E7B10 1c1090e5
    ldr      r0, [r1, #0x7a4]         @ 020E7B14 a40791e5
    ldr      r1, [r1, #0x7a8]         @ 020E7B18 a81791e5
    bl       sub_020CB5F4             @ 020E7B1C b48effeb
    cmp      r0, #0                   @ 020E7B20 000050e3
    bne      loc_020E7BE4             @ 020E7B24 2e00001a
loc_020E7B28:
    ldr      r0, [sb]                 @ 020E7B28 000099e5
    mov      r4, #0                   @ 020E7B2C 0040a0e3
    ldr      r0, [r0, #0x1c]          @ 020E7B30 1c0090e5
    ldr      r1, [r0, #0x7a0]         @ 020E7B34 a01790e5
    ldr      r0, [r0, #0x79c]         @ 020E7B38 9c0790e5
    cmp      r1, #0                   @ 020E7B3C 000051e3
    cmpeq    r0, #0                   @ 020E7B40 00005003
    beq      loc_020E7B6C             @ 020E7B44 0800000a
    bl       save_digimon_find_slot   @ 020E7B48 ac18ffeb
    bl       save_digimon_get         @ 020E7B4C c418ffeb
    ldrsh    r2, [r0, #0x4e]          @ 020E7B50 fe24d0e1
    sub      r1, r4, #1               @ 020E7B54 011044e2
    cmp      r2, r1                   @ 020E7B58 010052e1
    ldrsheq  r1, [r0, #0x50]          @ 020E7B5C f015d001
    subeq    r0, r4, #1               @ 020E7B60 01004402
    cmpeq    r1, r0                   @ 020E7B64 00005101
    orrne    r4, r4, #1               @ 020E7B68 01408413
loc_020E7B6C:
    ldr      r0, [sb]                 @ 020E7B6C 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E7B70 1c0090e5
    ldr      r1, [r0, #0x7a8]         @ 020E7B74 a81790e5
    ldr      r0, [r0, #0x7a4]         @ 020E7B78 a40790e5
    .thumb
loc_020E7B7C:
    movs     r7, r0                   @ 020E7B7C 0700
    b        loc_020E7E24             @ 020E7B7E 51e1
    .word    0x01500007          @ 020E7B80
    .word    0x0A000008          @ 020E7B84
    .word    0xEBFF189C          @ 020E7B88
    .word    0xEBFF18B4          @ 020E7B8C
    .word    0xE1D024FE          @ 020E7B90
    .word    0xE2471001          @ 020E7B94
    .word    0xE1520001          @ 020E7B98
    .word    0x01D015F0          @ 020E7B9C
    .word    0x02470001          @ 020E7BA0
    .word    0x01510000          @ 020E7BA4
    .word    0x13844002          @ 020E7BA8
    .word    0xE3540000          @ 020E7BAC
    .word    0x0A000008          @ 020E7BB0
    .word    0xE3A0002B          @ 020E7BB4
    .word    0xE3A0102C          @ 020E7BB8
    .word    0xE3A0202D          @ 020E7BBC
    .word    0xE3A03001          @ 020E7BC0
    .word    0xE58D7000          @ 020E7BC4
    .word    0xEBFFFBAC          @ 020E7BC8
    .word    0xE5990000          @ 020E7BCC
    .word    0xE3A01025          @ 020E7BD0
    .word    0xEAFFFDAB          @ 020E7BD4
    .arm
loc_020E7BD8:
    ldr      r0, [sb]                 @ 020E7BD8 000099e5
    mov      r1, #0x23                @ 020E7BDC 2310a0e3
    b        loc_020E7288             @ 020E7BE0 a8fdffea
loc_020E7BE4:
    b        loc_020E7BD8             @ 020E7BE4 fbffffea
loc_020E7BE8:
    b        loc_020E7510             @ 020E7BE8 48feffea
loc_020E7BEC:
    cmp      r0, #0x23                @ 020E7BEC 230050e3
    bne      loc_020E7CD8             @ 020E7BF0 3800001a
    add      r0, r3, #0x700           @ 020E7BF4 070c83e2
    ldrsh    r2, [r0, #0x98]          @ 020E7BF8 f829d0e1
    ldr      r0, [r3, #0x79c]         @ 020E7BFC 9c0793e5
    ldr      r1, [r3, #0x7a0]         @ 020E7C00 a01793e5
    bl       sub_020CBACC             @ 020E7C04 b08fffeb
    ldr      r0, [sb]                 @ 020E7C08 000099e5
    ldr      r2, [r0, #0x1c]          @ 020E7C0C 1c2090e5
    ldr      r1, [r2, #0x7a8]         @ 020E7C10 a81792e5
    ldr      r0, [r2, #0x7a4]         @ 020E7C14 a40792e5
    cmp      r1, r6                   @ 020E7C18 060051e1
    cmpeq    r0, r6                   @ 020E7C1C 06005001
    beq      loc_020E7C30             @ 020E7C20 0200000a
    add      r2, r2, #0x700           @ 020E7C24 072c82e2
    ldrsh    r2, [r2, #0x9a]          @ 020E7C28 fa29d2e1
    bl       sub_020CBACC             @ 020E7C2C a68fffeb
loc_020E7C30:
    ldr      r0, [sb]                 @ 020E7C30 000099e5
    ldr      r1, [r0, #0x1c]          @ 020E7C34 1c1090e5
    add      r0, r1, #0x700           @ 020E7C38 070c81e2
    ldrsh    r2, [r0, #0x9a]          @ 020E7C3C fa29d0e1
    ldr      r0, [r1, #0x79c]         @ 020E7C40 9c0791e5
    ldr      r1, [r1, #0x7a0]         @ 020E7C44 a01791e5
    bl       sub_020CBB20             @ 020E7C48 b48fffeb
    ldr      r0, [sb]                 @ 020E7C4C 000099e5
    ldr      r2, [r0, #0x1c]          @ 020E7C50 1c2090e5
    ldr      r1, [r2, #0x7a8]         @ 020E7C54 a81792e5
    ldr      r0, [r2, #0x7a4]         @ 020E7C58 a40792e5
    cmp      r1, r7                   @ 020E7C5C 070051e1
    cmpeq    r0, r7                   @ 020E7C60 07005001
    beq      loc_020E7C74             @ 020E7C64 0200000a
    add      r2, r2, #0x700           @ 020E7C68 072c82e2
    ldrsh    r2, [r2, #0x98]          @ 020E7C6C f829d2e1
    bl       sub_020CBB20             @ 020E7C70 aa8fffeb
loc_020E7C74:
    ldr      r0, [sb]                 @ 020E7C74 000099e5
    mov      r1, r7                   @ 020E7C78 0710a0e1
    ldr      r0, [r0, #0x1c]          @ 020E7C7C 1c0090e5
    add      r0, r0, #0x700           @ 020E7C80 070c80e2
    ldrsh    r0, [r0, #0x96]          @ 020E7C84 f609d0e1
    bl       sub_020E6588             @ 020E7C88 3efaffeb
    bl       sub_02093198             @ 020E7C8C 41adfeeb
    mov      r1, r7                   @ 020E7C90 0710a0e1
    mov      r2, r7                   @ 020E7C94 0720a0e1
    mov      r0, #0x400               @ 020E7C98 010ba0e3
    bl       sub_020E30A4             @ 020E7C9C 00edffeb
    bl       sub_020E32D8             @ 020E7CA0 8cedffeb
    ldr      r1, [sb]                 @ 020E7CA4 001099e5
    mov      r0, #0x2e                @ 020E7CA8 2e00a0e3
    ldr      r1, [r1, #0x1c]          @ 020E7CAC 1c1091e5
    mov      r2, #6                   @ 020E7CB0 0620a0e3
    add      r1, r1, #0x96            @ 020E7CB4 961081e2
    add      r1, r1, #0x400           @ 020E7CB8 011b81e2
    bl       msg_copy_string_pack1    @ 020E7CBC 2c8effeb
    ldr      r0, [sb]                 @ 020E7CC0 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E7CC4 1c0090e5
    add      r0, r0, #0x96            @ 020E7CC8 960080e2
    add      r0, r0, #0x400           @ 020E7CCC 010b80e2
    bl       sub_020E6BE0             @ 020E7CD0 c2fbffeb
    b        loc_020E6F38             @ 020E7CD4 97fcffea
loc_020E7CD8:
    cmp      r0, #0x24                @ 020E7CD8 240050e3
    bne      loc_020E7D2C             @ 020E7CDC 1200001a
    mov      r5, #2                   @ 020E7CE0 0250a0e3
    bl       sub_0209AB68             @ 020E7CE4 9fcbfeeb
    cmp      r0, #0                   @ 020E7CE8 000050e3
    beq      loc_020E8A68             @ 020E7CEC 5d03000a
    ldr      r0, [sb]                 @ 020E7CF0 000099e5
    mov      r1, r6                   @ 020E7CF4 0610a0e1
    ldr      r0, [r0, #0x1c]          @ 020E7CF8 1c0090e5
    mov      r2, r6                   @ 020E7CFC 0620a0e1
    add      r0, r0, #0x100           @ 020E7D00 010c80e2
    strh     r4, [r0, #0x68]          @ 020E7D04 b846c0e1
    ldr      r0, [sb]                 @ 020E7D08 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E7D0C 1c0090e5
    add      r3, r0, #0x100           @ 020E7D10 013c80e2
    mov      r0, #0x400               @ 020E7D14 010ba0e3
    strh     r5, [r3, #0x6c]          @ 020E7D18 bc56c3e1
    bl       sub_020E30A4             @ 020E7D1C e0ecffeb
    bl       sub_020E32D8             @ 020E7D20 6cedffeb
    mov      r0, r6                   @ 020E7D24 0600a0e1
    b        loc_020E75F8             @ 020E7D28 32feffea
loc_020E7D2C:
    cmp      r0, #0x25                @ 020E7D2C 250050e3
    bne      loc_020E7D68             @ 020E7D30 0c00001a
    mov      r4, #0x1f                @ 020E7D34 1f40a0e3
    bl       sub_0209AB68             @ 020E7D38 8acbfeeb
    cmp      r0, #0                   @ 020E7D3C 000050e3
    beq      loc_020E8A68             @ 020E7D40 4803000a
    ldr      r0, [sb]                 @ 020E7D44 000099e5
    ldr      r1, [r0, #0x1c]          @ 020E7D48 1c1090e5
    ldr      r0, [r1, #0x164]         @ 020E7D4C 640191e5
    cmp      r0, #0                   @ 020E7D50 000050e3
    addeq    r0, r1, #0x100           @ 020E7D54 010c8102
    moveq    r1, #0x23                @ 020E7D58 2310a003
    strheq   r1, [r0, #0x68]          @ 020E7D5C b816c001
    beq      loc_020E8A68             @ 020E7D60 4003000a
    b        loc_020E7510             @ 020E7D64 e9fdffea
loc_020E7D68:
    cmp      r0, #0x32                @ 020E7D68 320050e3
    bne      loc_020E7E68             @ 020E7D6C 3d00001a
    mov      r4, #0x33                @ 020E7D70 3340a0e3
    bl       sub_020E2E8C             @ 020E7D74 44ecffeb
    ldr      r2, [r8, #0x1c]          @ 020E7D78 1c2098e5
    str      r0, [r2, #0x79c]         @ 020E7D7C 9c0782e5
    str      r1, [r2, #0x7a0]         @ 020E7D80 a01782e5
    ldr      r1, [r8, #0x1c]          @ 020E7D84 1c1098e5
    ldr      r0, [r1, #0x79c]         @ 020E7D88 9c0791e5
    ldr      r1, [r1, #0x7a0]         @ 020E7D8C a01791e5
    bl       sub_020CBA6C             @ 020E7D90 358fffeb
    mov      r5, r0                   @ 020E7D94 0050a0e1
    cmp      r5, #4                   @ 020E7D98 040055e3
    addls    pc, pc, r5, lsl #2       @ 020E7D9C 05f18f90
    b        loc_020E7E44             @ 020E7DA0 270000ea
    .word    0xEA000009          @ 020E7DA4
    .word    0xEA000025          @ 020E7DA8
    .word    0xEA000017          @ 020E7DAC
    .word    0xEA000019          @ 020E7DB0
    .word    0xEA00001B          @ 020E7DB4
    .word    0x0223B42C          @ 020E7DB8
    .word    0x021448F0          @ 020E7DBC
    .word    0x0000FFE1          @ 020E7DC0
    .word    0x0000FFE3          @ 020E7DC4
    .word    0x0000FFE7          @ 020E7DC8
    .hword   0xFFEF              @ 020E7DCC
    .thumb
loc_020E7DCE:
    movs     r0, r0                   @ 020E7DCE 0000
    .word    0xEBFFEC2D          @ 020E7DD0
    .word    0xEBFF1809          @ 020E7DD4
    .word    0xEBFF1821          @ 020E7DD8
    .word    0xE280000E          @ 020E7DDC
    .word    0xE58D0000          @ 020E7DE0
    .hword   0x003C              @ 020E7DE4
loc_020E7DE6:
    b        loc_020E852A             @ 020E7DE6 a0e3
    .word    0xE3A0103D          @ 020E7DE8
    .word    0xE3A0203E          @ 020E7DEC
    .word    0xE3A03001          @ 020E7DF0
    .word    0xEBFFFB21          @ 020E7DF4
    .word    0xE5990000          @ 020E7DF8
loc_020E7DFC:
    asrs     r4, r6, #0x20            @ 020E7DFC 3410
    b        loc_020E8542             @ 020E7DFE a0e3
    .word    0xE590001C          @ 020E7E00
    .word    0xE2800C01          @ 020E7E04
    .word    0xE1C016B8          @ 020E7E08
    .word    0xEA00000C          @ 020E7E0C
loc_020E7E10:
    asrs     r0, r0, #0x20            @ 020E7E10 0010
    b        loc_020E7948             @ 020E7E12 99e5
    .word    0xE3A00039          @ 020E7E14
    .word    0xEA000004          @ 020E7E18
    .word    0xE5991000          @ 020E7E1C
    .word    0xE3A0003A          @ 020E7E20
loc_020E7E24:
    movs     r1, r0                   @ 020E7E24 0100
    and.w    r0, r0, r0, lsl #4       @ 020E7E26 00ea0010
    b        loc_020E7960             @ 020E7E2A 99e5
    .word    0xE3A0003B          @ 020E7E2C
    .word    0xE591101C          @ 020E7E30
    .word    0xE3A02006          @ 020E7E34
    .word    0xE2811096          @ 020E7E38
    .word    0xE2811B01          @ 020E7E3C
    .word    0xEBFF8DCB          @ 020E7E40
    .arm
loc_020E7E44:
    cmp      r5, #0                   @ 020E7E44 000055e3
    cmpne    r5, #1                   @ 020E7E48 01005513
    beq      loc_020E8A68             @ 020E7E4C 0503000a
    ldr      r0, [sb]                 @ 020E7E50 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E7E54 1c0090e5
    add      r0, r0, #0x96            @ 020E7E58 960080e2
    add      r0, r0, #0x400           @ 020E7E5C 010b80e2
    bl       sub_020E6BE0             @ 020E7E60 5efbffeb
    b        loc_020E7518             @ 020E7E64 abfdffea
loc_020E7E68:
    cmp      r0, #0x33                @ 020E7E68 330050e3
    mov      r8, #0xb                 @ 020E7E6C 0b80a0e3
    mov      sl, #8                   @ 020E7E70 08a0a0e3
    bne      loc_020E7ED8             @ 020E7E74 1700001a
    bl       sub_0209AB68             @ 020E7E78 3acbfeeb
    cmp      r0, #0                   @ 020E7E7C 000050e3
    beq      loc_020E8A68             @ 020E7E80 f802000a
    mov      r0, r6                   @ 020E7E84 0600a0e1
    bl       sub_020E2DB4             @ 020E7E88 c9ebffeb
    ldr      r0, [sb]                 @ 020E7E8C 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E7E90 1c0090e5
    add      r0, r0, #0x100           @ 020E7E94 010c80e2
    strh     r5, [r0, #0x68]          @ 020E7E98 b856c0e1
    bl       sub_020E2E8C             @ 020E7E9C faebffeb
    cmp      r1, r6                   @ 020E7EA0 060051e1
    cmpeq    r0, r6                   @ 020E7EA4 06005001
    beq      loc_020E7ED0             @ 020E7EA8 0800000a
    bl       save_digimon_find_slot   @ 020E7EAC d317ffeb
    bl       save_digimon_get         @ 020E7EB0 eb17ffeb
    ldr      r1, [sb, #4]             @ 020E7EB4 041099e5
    cmp      r1, #1                   @ 020E7EB8 010051e3
    bne      loc_020E7EC8             @ 020E7EBC 0100001a
    bl       sub_020F7860             @ 020E7EC0 663e00eb
    b        loc_020E8A68             @ 020E7EC4 e70200ea
loc_020E7EC8:
    bl       sub_020F77D4             @ 020E7EC8 413e00eb
    b        loc_020E8A68             @ 020E7ECC e50200ea
loc_020E7ED0:
    bl       thunk_020F799C           @ 020E7ED0 b13e00eb
    b        loc_020E8A68             @ 020E7ED4 e30200ea
loc_020E7ED8:
    cmp      r0, #0x34                @ 020E7ED8 340050e3
    bne      loc_020E7F28             @ 020E7EDC 1100001a
    bl       sub_0209AB68             @ 020E7EE0 20cbfeeb
    cmp      r0, #0                   @ 020E7EE4 000050e3
    beq      loc_020E8A68             @ 020E7EE8 de02000a
    ldr      r0, [sb]                 @ 020E7EEC 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E7EF0 1c0090e5
    ldr      r0, [r0, #0x164]         @ 020E7EF4 640190e5
    cmp      r0, #0                   @ 020E7EF8 000050e3
    bne      loc_020E7F24             @ 020E7EFC 0800001a
    str      r6, [sp]                 @ 020E7F00 00608de5
    mov      r0, #0x3f                @ 020E7F04 3f00a0e3
    mov      r1, #0x2c                @ 020E7F08 2c10a0e3
    mov      r2, #0x2d                @ 020E7F0C 2d20a0e3
    mov      r3, #1                   @ 020E7F10 0130a0e3
    bl       sub_020E6A80             @ 020E7F14 d9faffeb
    ldr      r0, [sb]                 @ 020E7F18 000099e5
    mov      r1, #0x35                @ 020E7F1C 3510a0e3
    b        loc_020E7288             @ 020E7F20 d8fcffea
loc_020E7F24:
    b        loc_020E74DC             @ 020E7F24 6cfdffea
loc_020E7F28:
    cmp      r0, #0x35                @ 020E7F28 350050e3
    bne      loc_020E7F78             @ 020E7F2C 1100001a
    bl       sub_0209AB68             @ 020E7F30 0ccbfeeb
    cmp      r0, #0                   @ 020E7F34 000050e3
    beq      loc_020E8A68             @ 020E7F38 ca02000a
    ldr      r0, [sb]                 @ 020E7F3C 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E7F40 1c0090e5
    ldr      r0, [r0, #0x164]         @ 020E7F44 640190e5
    cmp      r0, #0                   @ 020E7F48 000050e3
    bne      loc_020E7F74             @ 020E7F4C 0800001a
    str      r6, [sp]                 @ 020E7F50 00608de5
    mov      r0, #0x40                @ 020E7F54 4000a0e3
    mov      r1, #0x2c                @ 020E7F58 2c10a0e3
    mov      r2, #0x2d                @ 020E7F5C 2d20a0e3
    mov      r3, #1                   @ 020E7F60 0130a0e3
    bl       sub_020E6A80             @ 020E7F64 c5faffeb
    ldr      r0, [sb]                 @ 020E7F68 000099e5
    mov      r1, #0x36                @ 020E7F6C 3610a0e3
    b        loc_020E7288             @ 020E7F70 c4fcffea
loc_020E7F74:
    b        loc_020E74DC             @ 020E7F74 58fdffea
loc_020E7F78:
    cmp      r0, #0x36                @ 020E7F78 360050e3
    bne      loc_020E8080             @ 020E7F7C 3f00001a
    mov      r4, #0x33                @ 020E7F80 3340a0e3
    bl       sub_0209AB68             @ 020E7F84 f7cafeeb
    cmp      r0, #0                   @ 020E7F88 000050e3
    beq      loc_020E8A68             @ 020E7F8C b502000a
    ldr      r0, [sb]                 @ 020E7F90 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E7F94 1c0090e5
    ldr      r0, [r0, #0x164]         @ 020E7F98 640190e5
    cmp      r0, #0                   @ 020E7F9C 000050e3
    bne      loc_020E807C             @ 020E7FA0 3500001a
    bl       sub_020E2E8C             @ 020E7FA4 b8ebffeb
    mov      r7, r0                   @ 020E7FA8 0070a0e1
    mov      r8, r1                   @ 020E7FAC 0180a0e1
    bl       save_digimon_find_slot   @ 020E7FB0 9217ffeb
    bl       save_digimon_get         @ 020E7FB4 aa17ffeb
    mov      r5, r0                   @ 020E7FB8 0050a0e1
    bl       sub_020A50FC             @ 020E7FBC 4ef4feeb
    mov      r0, r6                   @ 020E7FC0 0600a0e1
    add      r1, r5, #0xe             @ 020E7FC4 0e1085e2
    bl       sub_020A513C             @ 020E7FC8 5bf4feeb
    ldr      r1, [sb]                 @ 020E7FCC 001099e5
    mov      r0, #0x41                @ 020E7FD0 4100a0e3
    ldr      r1, [r1, #0x1c]          @ 020E7FD4 1c1091e5
    mov      r2, #6                   @ 020E7FD8 0620a0e3
    add      r1, r1, #0x16            @ 020E7FDC 161081e2
    add      r1, r1, #0x500           @ 020E7FE0 051c81e2
    bl       msg_copy_string_pack1    @ 020E7FE4 628dffeb
    ldr      r0, [sb]                 @ 020E7FE8 000099e5
    mov      r2, #0x40                @ 020E7FEC 4020a0e3
    ldr      r1, [r0, #0x1c]          @ 020E7FF0 1c1090e5
    add      r0, r1, #0x16            @ 020E7FF4 160081e2
    add      r1, r1, #0x96            @ 020E7FF8 961081e2
    add      r0, r0, #0x500           @ 020E7FFC 050c80e2
    add      r1, r1, #0x400           @ 020E8000 011b81e2
    bl       msg_expand_escapes       @ 020E8004 4df2feeb
    ldr      r0, [sb]                 @ 020E8008 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E800C 1c0090e5
    add      r0, r0, #0x96            @ 020E8010 960080e2
    add      r0, r0, #0x400           @ 020E8014 010b80e2
    bl       sub_020E6BE0             @ 020E8018 f0faffeb
    ldrsh    r0, [r5, #0xc]           @ 020E801C fc00d5e1
    bl       dex_get_scan_rate        @ 020E8020 b819ffeb
    cmp      r0, #0x64                @ 020E8024 640050e3
    bge      loc_020E8038             @ 020E8028 020000aa
    ldrsh    r0, [r5, #0xc]           @ 020E802C fc00d5e1
    mov      r1, #0x64                @ 020E8030 6410a0e3
    bl       sub_020AE72C             @ 020E8034 bc19ffeb
loc_020E8038:
    mov      r0, r7                   @ 020E8038 0700a0e1
    mov      r1, r8                   @ 020E803C 0810a0e1
    bl       sub_020AE11C             @ 020E8040 3518ffeb
    .thumb
loc_020E8044:
    movs     r0, r0                   @ 020E8044 0000
    b        loc_020E7B7C             @ 020E8046 99e5
loc_020E8048:
    asrs     r0, r0, #0x20            @ 020E8048 0010
    b        loc_020E878E             @ 020E804A a0e3
    .word    0xE590001C          @ 020E804C
    .word    0xE2800C07          @ 020E8050
    .word    0xE1D009F6          @ 020E8054
    .word    0xEBFFF94A          @ 020E8058
    .word    0xEBFEAC4D          @ 020E805C
    .word    0xE5995000          @ 020E8060
    .word    0xEBFFEB88          @ 020E8064
    .word    0xE595201C          @ 020E8068
    .word    0xE582079C          @ 020E806C
    .word    0xE58217A0          @ 020E8070
    .word    0xE595001C          @ 020E8074
    .word    0xEAFFFD28          @ 020E8078
    .arm
loc_020E807C:
    b        loc_020E74DC             @ 020E807C 16fdffea
loc_020E8080:
    cmp      r0, #0x3c                @ 020E8080 3c0050e3
    bne      loc_020E80AC             @ 020E8084 0800001a
    bl       sub_020E2E8C             @ 020E8088 7febffeb
    bl       save_digimon_find_slot   @ 020E808C 5b17ffeb
    bl       save_digimon_get         @ 020E8090 7317ffeb
    add      r0, r0, #0xe             @ 020E8094 0e0080e2
    str      r0, [sp]                 @ 020E8098 00008de5
    mov      r0, #0x33                @ 020E809C 3300a0e3
    mov      r1, #0x34                @ 020E80A0 3410a0e3
    mov      r2, #0x35                @ 020E80A4 3520a0e3
    b        loc_020E8218             @ 020E80A8 5a0000ea
loc_020E80AC:
    cmp      r0, #0x3d                @ 020E80AC 3d0050e3
    bne      loc_020E80FC             @ 020E80B0 1100001a
    bl       sub_0209AB68             @ 020E80B4 abcafeeb
    cmp      r0, #0                   @ 020E80B8 000050e3
    beq      loc_020E8A68             @ 020E80BC 6902000a
    ldr      r0, [sb]                 @ 020E80C0 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E80C4 1c0090e5
    ldr      r0, [r0, #0x164]         @ 020E80C8 640190e5
    cmp      r0, #0                   @ 020E80CC 000050e3
    bne      loc_020E80F8             @ 020E80D0 0800001a
    str      r6, [sp]                 @ 020E80D4 00608de5
    mov      r0, #0x36                @ 020E80D8 3600a0e3
    mov      r1, #0x2c                @ 020E80DC 2c10a0e3
    mov      r2, #0x2d                @ 020E80E0 2d20a0e3
    mov      r3, #1                   @ 020E80E4 0130a0e3
    bl       sub_020E6A80             @ 020E80E8 64faffeb
    ldr      r0, [sb]                 @ 020E80EC 000099e5
    mov      r1, #0x3e                @ 020E80F0 3e10a0e3
    b        loc_020E7288             @ 020E80F4 63fcffea
loc_020E80F8:
    b        loc_020E74DC             @ 020E80F8 f7fcffea
loc_020E80FC:
    cmp      r0, #0x3e                @ 020E80FC 3e0050e3
    bne      loc_020E8200             @ 020E8100 3e00001a
    mov      r4, #0x33                @ 020E8104 3340a0e3
    bl       sub_0209AB68             @ 020E8108 96cafeeb
    cmp      r0, #0                   @ 020E810C 000050e3
    beq      loc_020E8A68             @ 020E8110 5402000a
    ldr      r0, [sb]                 @ 020E8114 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E8118 1c0090e5
    ldr      r0, [r0, #0x164]         @ 020E811C 640190e5
    cmp      r0, #0                   @ 020E8120 000050e3
    bne      loc_020E81FC             @ 020E8124 3400001a
    bl       sub_020E2E8C             @ 020E8128 57ebffeb
    mov      r5, r0                   @ 020E812C 0050a0e1
    mov      r7, r1                   @ 020E8130 0170a0e1
    bl       save_digimon_find_slot   @ 020E8134 3117ffeb
    bl       save_digimon_get         @ 020E8138 4917ffeb
    mov      r8, r0                   @ 020E813C 0080a0e1
    bl       sub_020A50FC             @ 020E8140 edf3feeb
    add      r1, r8, #0xe             @ 020E8144 0e1088e2
    mov      r0, r6                   @ 020E8148 0600a0e1
    bl       sub_020A513C             @ 020E814C faf3feeb
    ldr      r1, [sb]                 @ 020E8150 001099e5
    mov      r0, #0x38                @ 020E8154 3800a0e3
    ldr      r1, [r1, #0x1c]          @ 020E8158 1c1091e5
    mov      r2, #6                   @ 020E815C 0620a0e3
    add      r1, r1, #0x16            @ 020E8160 161081e2
    add      r1, r1, #0x500           @ 020E8164 051c81e2
    bl       msg_copy_string_pack1    @ 020E8168 018dffeb
    ldr      r0, [sb]                 @ 020E816C 000099e5
    mov      r2, #0x40                @ 020E8170 4020a0e3
    ldr      r1, [r0, #0x1c]          @ 020E8174 1c1090e5
    add      r0, r1, #0x16            @ 020E8178 160081e2
    add      r1, r1, #0x96            @ 020E817C 961081e2
    add      r0, r0, #0x500           @ 020E8180 050c80e2
    add      r1, r1, #0x400           @ 020E8184 011b81e2
    bl       msg_expand_escapes       @ 020E8188 ecf1feeb
    ldr      r0, [sb]                 @ 020E818C 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E8190 1c0090e5
    add      r0, r0, #0x96            @ 020E8194 960080e2
    add      r0, r0, #0x400           @ 020E8198 010b80e2
    bl       sub_020E6BE0             @ 020E819C 8ffaffeb
    mov      r0, r5                   @ 020E81A0 0500a0e1
    mov      r1, r7                   @ 020E81A4 0710a0e1
    bl       sub_020AE11C             @ 020E81A8 db17ffeb
    ldr      r0, [sb]                 @ 020E81AC 000099e5
    mov      r1, r6                   @ 020E81B0 0610a0e1
    ldr      r0, [r0, #0x1c]          @ 020E81B4 1c0090e5
    add      r0, r0, #0x700           @ 020E81B8 070c80e2
    ldrsh    r0, [r0, #0x96]          @ 020E81BC f609d0e1
    bl       sub_020E6588             @ 020E81C0 f0f8ffeb
    bl       sub_02093198             @ 020E81C4 f3abfeeb
    ldr      r5, [sb]                 @ 020E81C8 005099e5
    bl       sub_020E2E8C             @ 020E81CC 2eebffeb
    ldr      r2, [r5, #0x1c]          @ 020E81D0 1c2095e5
    str      r0, [r2, #0x79c]         @ 020E81D4 9c0782e5
    str      r1, [r2, #0x7a0]         @ 020E81D8 a01782e5
    ldr      r1, [r5, #0x1c]          @ 020E81DC 1c1095e5
    ldr      r0, [r1, #0x79c]         @ 020E81E0 9c0791e5
    ldr      r1, [r1, #0x7a0]         @ 020E81E4 a01791e5
    cmp      r1, r6                   @ 020E81E8 060051e1
    cmpeq    r0, r6                   @ 020E81EC 06005001
    bne      loc_020E81F8             @ 020E81F0 0000001a
    bl       thunk_020F799C           @ 020E81F4 e83d00eb
loc_020E81F8:
    b        loc_020E7518             @ 020E81F8 c6fcffea
loc_020E81FC:
    b        loc_020E74DC             @ 020E81FC b6fcffea
loc_020E8200:
    cmp      r0, #0x46                @ 020E8200 460050e3
    bne      loc_020E8224             @ 020E8204 0600001a
    str      r6, [sp]                 @ 020E8208 00608de5
    mov      r0, #0x42                @ 020E820C 4200a0e3
    mov      r1, #0x2c                @ 020E8210 2c10a0e3
    mov      r2, #0x2d                @ 020E8214 2d20a0e3
loc_020E8218:
    mov      r3, #1                   @ 020E8218 0130a0e3
    bl       sub_020E6A80             @ 020E821C 17faffeb
    b        loc_020E6F38             @ 020E8220 44fbffea
loc_020E8224:
    cmp      r0, #0x47                @ 020E8224 470050e3
    bne      loc_020E8274             @ 020E8228 1100001a
    bl       sub_0209AB68             @ 020E822C 4dcafeeb
    cmp      r0, #0                   @ 020E8230 000050e3
    beq      loc_020E8A68             @ 020E8234 0b02000a
    ldr      r0, [sb]                 @ 020E8238 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E823C 1c0090e5
    ldr      r0, [r0, #0x164]         @ 020E8240 640190e5
    cmp      r0, #0                   @ 020E8244 000050e3
    bne      loc_020E8270             @ 020E8248 0800001a
    str      r6, [sp]                 @ 020E824C 00608de5
    mov      r0, #0x43                @ 020E8250 4300a0e3
    mov      r1, #0x2c                @ 020E8254 2c10a0e3
    mov      r2, #0x2d                @ 020E8258 2d20a0e3
    mov      r3, #1                   @ 020E825C 0130a0e3
    bl       sub_020E6A80             @ 020E8260 06faffeb
    ldr      r0, [sb]                 @ 020E8264 000099e5
    mov      r1, #0x48                @ 020E8268 4810a0e3
    b        loc_020E7288             @ 020E826C 05fcffea
loc_020E8270:
    b        loc_020E74DC             @ 020E8270 99fcffea
loc_020E8274:
    cmp      r0, #0x48                @ 020E8274 480050e3
    bne      loc_020E82C4             @ 020E8278 1100001a
    bl       sub_0209AB68             @ 020E827C 39cafeeb
    cmp      r0, #0                   @ 020E8280 000050e3
    beq      loc_020E8A68             @ 020E8284 f701000a
    ldr      r0, [sb]                 @ 020E8288 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E828C 1c0090e5
    ldr      r0, [r0, #0x164]         @ 020E8290 640190e5
    cmp      r0, #0                   @ 020E8294 000050e3
    bne      loc_020E82C0             @ 020E8298 0800001a
    str      r6, [sp]                 @ 020E829C 00608de5
    mov      r0, #0x44                @ 020E82A0 4400a0e3
    mov      r1, #0x2c                @ 020E82A4 2c10a0e3
    mov      r2, #0x2d                @ 020E82A8 2d20a0e3
    mov      r3, #1                   @ 020E82AC 0130a0e3
    bl       sub_020E6A80             @ 020E82B0 f2f9ffeb
    ldr      r0, [sb]                 @ 020E82B4 000099e5
    mov      r1, #0x49                @ 020E82B8 4910a0e3
    b        loc_020E7288             @ 020E82BC f1fbffea
loc_020E82C0:
    b        loc_020E74DC             @ 020E82C0 85fcffea
loc_020E82C4:
    cmp      r0, #0x49                @ 020E82C4 490050e3
    bne      loc_020E8398             @ 020E82C8 3200001a
    mov      r4, #0x33                @ 020E82CC 3340a0e3
    bl       sub_0209AB68             @ 020E82D0 24cafeeb
    cmp      r0, #0                   @ 020E82D4 000050e3
    beq      loc_020E8A68             @ 020E82D8 e201000a
    ldr      r0, [sb]                 @ 020E82DC 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E82E0 1c0090e5
    ldr      r0, [r0, #0x164]         @ 020E82E4 640190e5
    cmp      r0, #0                   @ 020E82E8 000050e3
    bne      loc_020E8394             @ 020E82EC 2800001a
    bl       sub_020E2E8C             @ 020E82F0 e5eaffeb
    ldr      r1, [sb]                 @ 020E82F4 001099e5
    mov      r0, #0x45                @ 020E82F8 4500a0e3
    ldr      r1, [r1, #0x1c]          @ 020E82FC 1c1091e5
    mov      r2, #6                   @ 020E8300 0620a0e3
    add      r1, r1, #0x96            @ 020E8304 961081e2
    add      r1, r1, #0x400           @ 020E8308 011b81e2
    bl       msg_copy_string_pack1    @ 020E830C 988cffeb
    ldr      r0, [sb]                 @ 020E8310 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E8314 1c0090e5
    add      r0, r0, #0x96            @ 020E8318 960080e2
    add      r0, r0, #0x400           @ 020E831C 010b80e2
    bl       sub_020E6BE0             @ 020E8320 2efaffeb

@ ======================================================================
@ sub_020E8324  [arm]  addr=0x020E8324 size=0x3C0  category=unknown
@   - Contains a loop
@   - Calls: save_digimon_get, digimon_uid_valid, sub_020AE11C, sub_020E8324, sub_02093198, sub_020E6588, sub_0209310C, sub_020797EC ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E8324:
    .arm
    mov      r0, r6                   @ 020E8324 0600a0e1
    bl       save_digimon_get         @ 020E8328 cd16ffeb
    mov      r5, r0                   @ 020E832C 0050a0e1
    bl       digimon_uid_valid        @ 020E8330 d416ffeb
    cmp      r0, #0                   @ 020E8334 000050e3
    beq      loc_020E8360             @ 020E8338 0800000a
    ldr      r0, [r5, #0x24]          @ 020E833C 240095e5
    tst      r0, #4                   @ 020E8340 040010e3
    bicne    r0, r0, #4               @ 020E8344 0400c013
    strne    r0, [r5, #0x24]          @ 020E8348 24008515
    bne      loc_020E8360             @ 020E834C 0300001a
    tst      r0, #8                   @ 020E8350 080010e3
    beq      loc_020E8360             @ 020E8354 0100000a
    ldm      r5, {r0, r1}             @ 020E8358 030095e8
    bl       sub_020AE11C             @ 020E835C 6e17ffeb
loc_020E8360:
    add      r0, r6, #1               @ 020E8360 010086e2
    lsl      r0, r0, #0x10            @ 020E8364 0008a0e1
    asr      r6, r0, #0x10            @ 020E8368 4068a0e1
    cmp      r6, #0x28                @ 020E836C 280056e3
    blt      sub_020E8324             @ 020E8370 ebffffba
    bl       sub_02093198             @ 020E8374 87abfeeb
    ldr      r0, [sb]                 @ 020E8378 000099e5
    mov      r1, #0                   @ 020E837C 0010a0e3
    ldr      r0, [r0, #0x1c]          @ 020E8380 1c0090e5
    add      r0, r0, #0x700           @ 020E8384 070c80e2
    ldrsh    r0, [r0, #0x96]          @ 020E8388 f609d0e1
    bl       sub_020E6588             @ 020E838C 7df8ffeb
    b        loc_020E7518             @ 020E8390 60fcffea
loc_020E8394:
    b        loc_020E74DC             @ 020E8394 50fcffea
loc_020E8398:
    cmp      r0, #0x64                @ 020E8398 640050e3
    bne      loc_020E83D8             @ 020E839C 0d00001a
    add      r0, r3, #0xec            @ 020E83A0 ec0083e2
    add      r1, r3, #0xee            @ 020E83A4 ee1083e2
    add      r0, r0, #0x800           @ 020E83A8 020b80e2
    add      r1, r1, #0x800           @ 020E83AC 021b81e2
    add      r2, r3, #0x8f0           @ 020E83B0 8f2e83e2
    bl       sub_0209310C             @ 020E83B4 54abfeeb
    mov      r2, r6                   @ 020E83B8 0620a0e1
    mov      r0, r5                   @ 020E83BC 0500a0e1
    mov      r1, #1                   @ 020E83C0 0110a0e3
    mov      r3, #0x1e                @ 020E83C4 1e30a0e3
    bl       sub_020797EC             @ 020E83C8 0745feeb
    ldr      r0, [sb]                 @ 020E83CC 000099e5
    mov      r1, #0x65                @ 020E83D0 6510a0e3
    b        loc_020E7288             @ 020E83D4 abfbffea
loc_020E83D8:
    cmp      r0, #0x65                @ 020E83D8 650050e3
    bne      loc_020E83F4             @ 020E83DC 0400001a
    mov      r0, r6                   @ 020E83E0 0600a0e1
    bl       sub_02079920             @ 020E83E4 4d45feeb
    cmp      r0, #0                   @ 020E83E8 000050e3
    beq      loc_020E8A68             @ 020E83EC 9d01000a
    b        loc_020E8944             @ 020E83F0 530100ea
loc_020E83F4:
    cmp      r0, #0x66                @ 020E83F4 660050e3
    bne      loc_020E8400             @ 020E83F8 0000001a
    b        loc_020E8974             @ 020E83FC 5c0100ea
loc_020E8400:
    cmp      r0, #0x67                @ 020E8400 670050e3
    bne      loc_020E8578             @ 020E8404 5b00001a
    ldr      r0, [r3, #0x79c]         @ 020E8408 9c0793e5
    ldr      r1, [r3, #0x7a0]         @ 020E840C a01793e5
    bl       save_digimon_find_slot   @ 020E8410 7a16ffeb
    bl       save_digimon_get         @ 020E8414 9216ffeb
    ldr      r1, [pc, #0x674]         @ 020E8418 74169fe5
    sub      ip, r6, #2               @ 020E841C 02c046e2
    strh     r6, [r1, #0xe4]          @ 020E8420 b46ec1e1
    mov      r5, r0                   @ 020E8424 0050a0e1
    strh     r6, [r1, #0xe6]          @ 020E8428 b66ec1e1
    str      ip, [r1, #0xdc]          @ 020E842C dcc081e5
    str      ip, [r1, #0xe0]          @ 020E8430 e0c081e5
    sub      ip, r6, #1               @ 020E8434 01c046e2
    strh     ip, [r1, #0xe8]          @ 020E8438 b8cec1e1
    strh     ip, [r1, #0xea]          @ 020E843C bacec1e1
    mov      ip, #0x19                @ 020E8440 19c0a0e3
    strh     ip, [r1, #0xec]          @ 020E8444 bccec1e1
    ldr      sb, [pc, #0x648]         @ 020E8448 48969fe5
    ldr      r8, [pc, #0x648]         @ 020E844C 48869fe5
    ldr      r3, [pc, #0x648]         @ 020E8450 48369fe5
    ldr      r2, [pc, #0x648]         @ 020E8454 48269fe5
    ldr      fp, [pc, #0x648]         @ 020E8458 48b69fe5
    strh     ip, [r1, #0xee]          @ 020E845C becec1e1
    sub      r7, sp, #0xc             @ 020E8460 0c704de2
    mov      sl, #2                   @ 020E8464 02a0a0e3
    mov      r0, #4                   @ 020E8468 0400a0e3
    strh     r6, [r1, #0xf0]          @ 020E846C b06fc1e1
    str      r4, [sp, #0xc4]          @ 020E8470 c4408de5
    add      lr, sp, #0xc4            @ 020E8474 c4e08de2
    mov      ip, r7                   @ 020E8478 07c0a0e1
    strh     r6, [r1, #0xf2]          @ 020E847C b26fc1e1
    str      sl, [sp, #0xc8]          @ 020E8480 c8a08de5
    str      r6, [sp, #0xcc]          @ 020E8484 cc608de5
    str      r6, [sp, #0xd0]          @ 020E8488 d0608de5
    str      r6, [sp, #0xd4]          @ 020E848C d4608de5
    str      r0, [sp, #0xd8]          @ 020E8490 d8008de5
    str      sb, [sp, #0xe0]          @ 020E8494 e0908de5
    str      r8, [sp, #0xe4]          @ 020E8498 e4808de5
    str      r3, [sp, #0xe8]          @ 020E849C e8308de5
    str      r2, [sp, #0xec]          @ 020E84A0 ec208de5
    str      fp, [sp, #0xf0]          @ 020E84A4 f0b08de5
    str      r5, [sp, #0x100]         @ 020E84A8 00518de5
    mov      r4, #6                   @ 020E84AC 0640a0e3
loc_020E84B0:
    ldm      lr!, {r0, r1, r2, r3}    @ 020E84B0 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 020E84B4 0f00ace8
    subs     r4, r4, #1               @ 020E84B8 014054e2
    ldr      r6, [pc, #-0x70c]        @ 020E84BC 0c671fe5
    bne      loc_020E84B0             @ 020E84C0 faffff1a
    mov      r4, #0                   @ 020E84C4 0040a0e3
    ldm      lr, {r0, r1, r2}         @ 020E84C8 07009ee8
    stm      ip, {r0, r1, r2}         @ 020E84CC 07008ce8
    mov      r0, r4                   @ 020E84D0 0400a0e1
    ldm      r7, {r1, r2, r3}         @ 020E84D4 0e0097e8
    bl       sub_020BAAD0             @ 020E84D8 7c49ffeb
    ldr      sl, [pc, #0x5c8]         @ 020E84DC c8a59fe5
    ldr      r3, [pc, #0x5c8]         @ 020E84E0 c8359fe5
    ldr      r2, [pc, #0x5c8]         @ 020E84E4 c8259fe5
    ldr      r1, [pc, #0x5c8]         @ 020E84E8 c8159fe5
    ldr      r0, [pc, #0x5c8]         @ 020E84EC c8059fe5
    mov      r8, #2                   @ 020E84F0 0280a0e3
    mov      r7, #5                   @ 020E84F4 0570a0e3
    str      r8, [sp, #0xc8]          @ 020E84F8 c8808de5
    sub      sb, sp, #0xc             @ 020E84FC 0c904de2
    str      r7, [sp, #0xd8]          @ 020E8500 d8708de5
    add      r8, sp, #0xc4            @ 020E8504 c4808de2
    mov      r7, sb                   @ 020E8508 0970a0e1
    str      sl, [sp, #0xe0]          @ 020E850C e0a08de5
    str      r4, [sp, #0xc4]          @ 020E8510 c4408de5
    str      r4, [sp, #0xcc]          @ 020E8514 cc408de5
    str      r4, [sp, #0xd0]          @ 020E8518 d0408de5
    str      r4, [sp, #0xd4]          @ 020E851C d4408de5
    str      r3, [sp, #0xe4]          @ 020E8520 e4308de5
    .thumb
loc_020E8524:
    movs     r0, #0xe8                @ 020E8524 e820
    b        loc_020E8044             @ 020E8526 8de5
    .hword   0x10EC              @ 020E8528
loc_020E852A:
    b        loc_020E8048             @ 020E852A 8de5
    .word    0xE58D00F0          @ 020E852C
    .word    0xE58D5100          @ 020E8530
    .word    0xE3A04006          @ 020E8534
    .word    0xE8B8000F          @ 020E8538
    .word    0xE8A7000F          @ 020E853C
    .hword   0x4001              @ 020E8540
loc_020E8542:
    b        loc_020E89EE             @ 020E8542 54e2
    .word    0x1AFFFFFB          @ 020E8544
    .word    0xE8980007          @ 020E8548
    .word    0xE8870007          @ 020E854C
    .word    0xE3A00001          @ 020E8550
    .word    0xE899000E          @ 020E8554
    .word    0xEBFF495C          @ 020E8558
    .word    0xEBFF4945          @ 020E855C
    .word    0xE5960000          @ 020E8560
    .word    0xE590001C          @ 020E8564
    .word    0xE2800C01          @ 020E8568
    .word    0xE1D016F8          @ 020E856C
    .word    0xE2811001          @ 020E8570
    .word    0xEAFFFB45          @ 020E8574
    .arm
loc_020E8578:
    cmp      r0, #0x68                @ 020E8578 680050e3
    bne      loc_020E8590             @ 020E857C 0300001a
    bl       sub_020BAAB4             @ 020E8580 4b49ffeb
    cmp      r0, #0                   @ 020E8584 000050e3
    beq      loc_020E8A68             @ 020E8588 3601000a
    b        loc_020E6F38             @ 020E858C 69faffea
loc_020E8590:
    cmp      r0, #0x69                @ 020E8590 690050e3
    bne      loc_020E85C4             @ 020E8594 0a00001a
loc_020E8598:
    mov      r0, sl                   @ 020E8598 0a00a0e1
    bl       mode_change              @ 020E859C 5a6dfeeb
    mov      r0, r6                   @ 020E85A0 0600a0e1
    bl       resource_ref_acquire     @ 020E85A4 e081feeb
    ldr      r1, [sb]                 @ 020E85A8 001099e5
    mov      r0, r6                   @ 020E85AC 0600a0e1
    ldr      r2, [r1, #0x1c]          @ 020E85B0 1c2091e5
    mov      r1, sl                   @ 020E85B4 0a10a0e1
    bl       sub_020CA784             @ 020E85B8 7188ffeb
    bl       sub_020E6C74             @ 020E85BC acf9ffeb
    b        loc_020E8640             @ 020E85C0 1e0000ea
loc_020E85C4:
    cmp      r0, #0x6a                @ 020E85C4 6a0050e3
    bne      loc_020E865C             @ 020E85C8 2300001a
    add      r0, r3, #0x700           @ 020E85CC 070c83e2
    ldrsh    r0, [r0, #0x96]          @ 020E85D0 f609d0e1
    mov      r1, r6                   @ 020E85D4 0610a0e1
    bl       sub_020E6588             @ 020E85D8 eaf7ffeb
    ldr      r0, [sb]                 @ 020E85DC 000099e5
    ldr      r1, [r0, #0x1c]          @ 020E85E0 1c1090e5
    add      r0, r1, #0xee            @ 020E85E4 ee0081e2
    add      r0, r0, #0x800           @ 020E85E8 020b80e2
    add      r1, r1, #0x8f0           @ 020E85EC 8f1e81e2
    bl       sub_0209316C             @ 020E85F0 ddaafeeb
    bl       sub_020E2E8C             @ 020E85F4 24eaffeb
    cmp      r1, r6                   @ 020E85F8 060051e1
    cmpeq    r0, r6                   @ 020E85FC 06005001
    beq      loc_020E8628             @ 020E8600 0800000a
    bl       save_digimon_find_slot   @ 020E8604 fd15ffeb
    bl       save_digimon_get         @ 020E8608 1516ffeb
    ldr      r1, [sb, #4]             @ 020E860C 041099e5
    cmp      r1, #1                   @ 020E8610 010051e3
    .thumb
loc_020E8614:
    movs     r1, r0                   @ 020E8614 0100
    subs     r0, r0, r0               @ 020E8616 001a
    subs     r4, #0x90                @ 020E8618 903c
    add.w    r0, r0, r2               @ 020E861A 00eb0200
loc_020E861E:
    and.w    ip, r0, fp, asr #13      @ 020E861E 00ea6b3c
    add.w    r0, r0, r0               @ 020E8622 00eb0000
    and.w    ip, r0, fp, lsr #15      @ 020E8626 00eadb3c
    add.w    r0, r0, r0, lsl #4       @ 020E862A 00eb0010
    b        loc_020E8D72             @ 020E862E a0e3
    .arm
    mov      r2, r1                   @ 020E8630 0120a0e1
    mov      r0, #3                   @ 020E8634 0300a0e3
    mov      r3, #0x1e                @ 020E8638 1e30a0e3
    bl       sub_020797EC             @ 020E863C 6a44feeb
loc_020E8640:
    ldr      r0, [sb]                 @ 020E8640 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E8644 1c0090e5
    add      r0, r0, #0x100           @ 020E8648 010c80e2
    ldrsh    r1, [r0, #0x68]          @ 020E864C f816d0e1
    add      r1, r1, #1               @ 020E8650 011081e2
loc_020E8654:
    strh     r1, [r0, #0x68]          @ 020E8654 b816c0e1
    b        loc_020E8A68             @ 020E8658 020100ea
loc_020E865C:
    cmp      r0, #0x6b                @ 020E865C 6b0050e3
    bne      loc_020E8668             @ 020E8660 0000001a
    b        loc_020E8A4C             @ 020E8664 f80000ea
loc_020E8668:
    cmp      r0, #0xc8                @ 020E8668 c80050e3
    bne      loc_020E8870             @ 020E866C 7f00001a
    bl       sub_020E2E8C             @ 020E8670 05eaffeb
    bl       save_digimon_find_slot   @ 020E8674 e115ffeb
    bl       save_digimon_get         @ 020E8678 f915ffeb
    mov      r5, r0                   @ 020E867C 0050a0e1
    bl       sub_020AE148             @ 020E8680 b016ffeb
    cmp      r0, #0x28                @ 020E8684 280050e3
    blt      sub_020E86E4             @ 020E8688 150000ba
    ldr      r1, [sb]                 @ 020E868C 001099e5
    mov      r0, #0x3a                @ 020E8690 3a00a0e3
loc_020E8694:
    ldr      r1, [r1, #0x1c]          @ 020E8694 1c1091e5
    mov      r2, r8                   @ 020E8698 0820a0e1
    add      r1, r1, #0x6e            @ 020E869C 6e1081e2
    add      r1, r1, #0x100           @ 020E86A0 011c81e2
    bl       msg_copy_string_pack1    @ 020E86A4 b28bffeb
    ldr      r1, [sb]                 @ 020E86A8 001099e5
    mov      r0, r6                   @ 020E86AC 0600a0e1
    ldr      r2, [r1, #0x1c]          @ 020E86B0 1c2091e5
    mov      r1, r6                   @ 020E86B4 0610a0e1
    add      r2, r2, #0x6e            @ 020E86B8 6e2082e2
    add      r2, r2, #0x100           @ 020E86BC 012c82e2
    str      r2, [sp]                 @ 020E86C0 00208de5
    mov      r2, #7                   @ 020E86C4 0720a0e3
    mov      r3, sl                   @ 020E86C8 0a30a0e1
    bl       sub_0209AB84             @ 020E86CC 2cc9feeb
    ldr      r0, [sb]                 @ 020E86D0 000099e5
    mov      r1, #0xca                @ 020E86D4 ca10a0e3
    ldr      r0, [r0, #0x1c]          @ 020E86D8 1c0090e5
    add      r0, r0, #0x100           @ 020E86DC 010c80e2
    b        loc_020E8654             @ 020E86E0 dbffffea

@ ======================================================================
@ sub_020E86E4  [arm]  addr=0x020E86E4 size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A50FC, sub_020A513C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E86E4:
    .arm
    ldrsh    r0, [r5, #0xc]           @ 020E86E4 fc00d5e1
    cmp      r0, #0x36                @ 020E86E8 360050e3
    bge      loc_020E86FC             @ 020E86EC 020000aa
    ldr      r1, [sb]                 @ 020E86F0 001099e5
    mov      r0, #0x2e                @ 020E86F4 2e00a0e3
    b        loc_020E8694             @ 020E86F8 e5ffffea
loc_020E86FC:
    ldr      r0, [r5, #0x24]          @ 020E86FC 240095e5
    tst      r0, #4                   @ 020E8700 040010e3
    beq      loc_020E8714             @ 020E8704 0200000a
    ldr      r1, [sb]                 @ 020E8708 001099e5
    mov      r0, #0x39                @ 020E870C 3900a0e3
    b        loc_020E8694             @ 020E8710 dfffffea
loc_020E8714:
    tst      r0, #8                   @ 020E8714 080010e3
    mov      r1, #7                   @ 020E8718 0710a0e3
    beq      loc_020E872C             @ 020E871C 0200000a
    ldr      r1, [sb]                 @ 020E8720 001099e5
    mov      r0, #0x3b                @ 020E8724 3b00a0e3
    b        loc_020E8694             @ 020E8728 d9ffffea
loc_020E872C:
    sub      r2, r6, #1               @ 020E872C 012046e2
    mov      r0, #9                   @ 020E8730 0900a0e3
    str      r6, [sp, #0x78]          @ 020E8734 78608de5
    str      r6, [sp, #0x7c]          @ 020E8738 7c608de5
    str      r2, [sp, #0x80]          @ 020E873C 80208de5
    strb     r1, [sp, #0x84]          @ 020E8740 8410cde5
    strb     sl, [sp, #0x85]          @ 020E8744 85a0cde5
    str      r4, [sp, #0x8c]          @ 020E8748 8c408de5
    strb     r0, [sp, #0x86]          @ 020E874C 8600cde5
    ldr      r0, [sb]                 @ 020E8750 000099e5
    ldr      r0, [r0, #0x1c]          @ 020E8754 1c0090e5
    add      r0, r0, #0x164           @ 020E8758 590f80e2
    str      r0, [sp, #0x9c]          @ 020E875C 9c008de5
    str      r4, [sp, #0xa0]          @ 020E8760 a0408de5
    bl       sub_020A50FC             @ 020E8764 64f2feeb
    bl       #0x223d1dc               @ 020E8768 9b5205eb
    mov      r1, r0                   @ 020E876C 0010a0e1
    mov      r0, r4                   @ 020E8770 0400a0e1
    bl       sub_020A513C             @ 020E8774 70f2feeb
    add      r1, r5, #0xe             @ 020E8778 0e1085e2
    mov      r0, #2                   @ 020E877C 0200a0e3
    bl       sub_020A513C             @ 020E8780 6df2feeb
    mov      r4, #0x80                @ 020E8784 8040a0e3

@ ======================================================================
@ sub_020E8788  [arm]  addr=0x020E8788 size=0x310  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_020E8788, msg_copy_string_pack1, msg_expand_escapes, sub_02098EC0, sub_0209AB68, sub_020E6C50, sub_0209310C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E8788:
    .arm
    ldr      r0, [sb]                 @ 020E8788 000099e5
    mov      r1, r7                   @ 020E878C 0710a0e1
    ldr      r0, [r0, #0x1c]          @ 020E8790 1c0090e5
    mov      r2, r4                   @ 020E8794 0420a0e1
    add      r0, r0, #0x6e            @ 020E8798 6e0080e2
    add      r0, r0, #0x100           @ 020E879C 010c80e2
    add      r0, r0, r6, lsl #7       @ 020E87A0 860380e0
    bl       mi_cpu_fill8             @ 020E87A4 f77dfceb
    add      r0, r6, #1               @ 020E87A8 010086e2
    lsl      r0, r0, #0x10            @ 020E87AC 0008a0e1
    asr      r6, r0, #0x10            @ 020E87B0 4068a0e1
    cmp      r6, #6                   @ 020E87B4 060056e3
    blt      sub_020E8788             @ 020E87B8 f2ffffba
    ldr      r0, [sb]                 @ 020E87BC 000099e5
    mov      r2, r8                   @ 020E87C0 0820a0e1
    ldr      r0, [r0, #0x1c]          @ 020E87C4 1c0090e5
    add      r0, r0, #0xee            @ 020E87C8 ee0080e2
    add      r1, r0, #0x200           @ 020E87CC 021c80e2
    mov      r0, #3                   @ 020E87D0 0300a0e3
    bl       msg_copy_string_pack1    @ 020E87D4 668bffeb
    ldr      r0, [sb]                 @ 020E87D8 000099e5
    mov      r2, r4                   @ 020E87DC 0420a0e1
    ldr      r1, [r0, #0x1c]          @ 020E87E0 1c1090e5
    add      r0, r1, #0xee            @ 020E87E4 ee0081e2
    add      r1, r1, #0x6e            @ 020E87E8 6e1081e2
    add      r0, r0, #0x200           @ 020E87EC 020c80e2
    add      r1, r1, #0x100           @ 020E87F0 011c81e2
    bl       msg_expand_escapes       @ 020E87F4 51f0feeb
    ldr      r0, [sb]                 @ 020E87F8 000099e5
    mov      r2, r8                   @ 020E87FC 0820a0e1
    ldr      r1, [r0, #0x1c]          @ 020E8800 1c1090e5
    mov      r0, #5                   @ 020E8804 0500a0e3
    add      r1, r1, #0xee            @ 020E8808 ee1081e2
    add      r1, r1, #0x100           @ 020E880C 011c81e2
    bl       msg_copy_string_pack1    @ 020E8810 578bffeb
    ldr      r0, [sb]                 @ 020E8814 000099e5
    mov      r2, r8                   @ 020E8818 0820a0e1
    ldr      r1, [r0, #0x1c]          @ 020E881C 1c1090e5
    mov      r0, #9                   @ 020E8820 0900a0e3
    add      r1, r1, #0x6e            @ 020E8824 6e1081e2
    add      r1, r1, #0x200           @ 020E8828 021c81e2
    bl       msg_copy_string_pack1    @ 020E882C 508bffeb
    ldr      r3, [sb]                 @ 020E8830 003099e5
    add      r0, sp, #0x78            @ 020E8834 78008de2
    ldr      r1, [r3, #0x1c]          @ 020E8838 1c1093e5
    add      r2, sp, #0x60            @ 020E883C 60208de2
    add      r1, r1, #0xee            @ 020E8840 ee1081e2
    add      r1, r1, #0x100           @ 020E8844 011c81e2
    str      r1, [sp, #0x60]          @ 020E8848 60108de5
    ldr      r1, [r3, #0x1c]          @ 020E884C 1c1093e5
    add      r1, r1, #0x6e            @ 020E8850 6e1081e2
    add      r1, r1, #0x200           @ 020E8854 021c81e2
    str      r1, [sp, #0x64]          @ 020E8858 64108de5
    ldr      r1, [r3, #0x1c]          @ 020E885C 1c1093e5
    add      r1, r1, #0x6e            @ 020E8860 6e1081e2
    add      r1, r1, #0x100           @ 020E8864 011c81e2
    bl       sub_02098EC0             @ 020E8868 94c1feeb
    b        loc_020E6F38             @ 020E886C b1f9ffea
loc_020E8870:
    cmp      r0, #0xc9                @ 020E8870 c90050e3
    bne      loc_020E88D8             @ 020E8874 1700001a
    bl       sub_0209AB68             @ 020E8878 bac8feeb
    cmp      r0, #0                   @ 020E887C 000050e3
    beq      loc_020E8A68             @ 020E8880 7800000a
    ldr      r4, [sb]                 @ 020E8884 004099e5
    ldr      r1, [r4, #0x1c]          @ 020E8888 1c1094e5
    ldr      r0, [r1, #0x164]         @ 020E888C 640191e5
    cmp      r0, #0                   @ 020E8890 000050e3
    bne      loc_020E88C8             @ 020E8894 0b00001a
    add      r0, r1, #0x39c           @ 020E8898 e70f81e2
    add      r1, r0, #0x400           @ 020E889C 011b80e2
    ldr      r0, [pc, #0x218]         @ 020E88A0 18029fe5
    ldm      r1, {r2, r3}             @ 020E88A4 0c0091e8
    stm      r0, {r2, r3}             @ 020E88A8 0c0080e8
    ldr      r1, [r4, #0x1c]          @ 020E88AC 1c1094e5
    mov      r0, r6                   @ 020E88B0 0600a0e1
    add      r1, r1, #0x100           @ 020E88B4 011c81e2
    mov      r2, #0xa                 @ 020E88B8 0a20a0e3
    strh     r2, [r1, #0x68]          @ 020E88BC b826c1e1
    bl       sub_020E6C50             @ 020E88C0 e2f8ffeb
    b        loc_020E8A68             @ 020E88C4 670000ea
loc_020E88C8:
    str      r6, [sb, #8]             @ 020E88C8 086089e5
    mov      r0, r6                   @ 020E88CC 0600a0e1
    str      r6, [sb, #0xc]           @ 020E88D0 0c6089e5
    b        loc_020E74E0             @ 020E88D4 01fbffea
loc_020E88D8:
    cmp      r0, #0xca                @ 020E88D8 ca0050e3
    bne      loc_020E88F0             @ 020E88DC 0300001a
    bl       sub_0209AB68             @ 020E88E0 a0c8feeb
    cmp      r0, #0                   @ 020E88E4 000050e3
    beq      loc_020E8A68             @ 020E88E8 5e00000a
    b        loc_020E74DC             @ 020E88EC fafaffea
loc_020E88F0:
    cmp      r0, #0x12c               @ 020E88F0 4b0f50e3
    bne      loc_020E8928             @ 020E88F4 0b00001a
    add      r0, r3, #0xec            @ 020E88F8 ec0083e2
    add      r1, r3, #0xee            @ 020E88FC ee1083e2
    add      r0, r0, #0x800           @ 020E8900 020b80e2
    add      r1, r1, #0x800           @ 020E8904 021b81e2
    add      r2, r3, #0x8f0           @ 020E8908 8f2e83e2
    bl       sub_0209310C             @ 020E890C fea9feeb
    mov      r2, r6                   @ 020E8910 0620a0e1
    mov      r0, r5                   @ 020E8914 0500a0e1
    mov      r1, #1                   @ 020E8918 0110a0e3
    mov      r3, #0x1e                @ 020E891C 1e30a0e3
    bl       sub_020797EC             @ 020E8920 b143feeb
    b        loc_020E6F38             @ 020E8924 83f9ffea
loc_020E8928:
    ldr      r2, [pc, #0x194]         @ 020E8928 94219fe5
    cmp      r0, r2                   @ 020E892C 020050e1
    bne      loc_020E8968             @ 020E8930 0c00001a
    mov      r0, r6                   @ 020E8934 0600a0e1
    bl       sub_02079920             @ 020E8938 f843feeb
    cmp      r0, #0                   @ 020E893C 000050e3
    beq      loc_020E8A68             @ 020E8940 4800000a
loc_020E8944:
    bl       sub_020E2D64             @ 020E8944 06e9ffeb
    bl       thunk_020EA1A4           @ 020E8948 150600eb
    bl       thunk_020F799C           @ 020E894C 123c00eb
    ldr      r1, [sb]                 @ 020E8950 001099e5
    mov      r0, r6                   @ 020E8954 0600a0e1
    ldr      r2, [r1, #0x1c]          @ 020E8958 1c2091e5
    mov      r1, sl                   @ 020E895C 0a10a0e1
    bl       sub_020CA888             @ 020E8960 c887ffeb
    b        loc_020E6F38             @ 020E8964 73f9ffea
loc_020E8968:
    add      r1, r2, #1               @ 020E8968 011082e2
    cmp      r0, r1                   @ 020E896C 010050e1
    bne      loc_020E8984             @ 020E8970 0300001a
loc_020E8974:
    mov      r0, r6                   @ 020E8974 0600a0e1
    bl       resource_ref_release     @ 020E8978 0981feeb
    bl       display_02083B54         @ 020E897C 746cfeeb
    b        loc_020E6F38             @ 020E8980 6cf9ffea
loc_020E8984:
    add      r1, r2, #2               @ 020E8984 021082e2
    cmp      r0, r1                   @ 020E8988 010050e1
    bne      loc_020E89A8             @ 020E898C 0500001a
    ldr      r0, [r3, #0x79c]         @ 020E8990 9c0793e5
    ldr      r1, [r3, #0x7a0]         @ 020E8994 a01793e5
    bl       save_digimon_find_slot   @ 020E8998 1815ffeb
    bl       save_digimon_get         @ 020E899C 3015ffeb
    bl       #0x224a22c               @ 020E89A0 218605eb
    b        loc_020E6F38             @ 020E89A4 63f9ffea
loc_020E89A8:
    cmp      r0, #0x130               @ 020E89A8 130e50e3
    bne      loc_020E89C0             @ 020E89AC 0300001a
    bl       #0x224afdc               @ 020E89B0 898905eb
    cmp      r0, #0                   @ 020E89B4 000050e3
    beq      loc_020E8A68             @ 020E89B8 2a00000a
    b        loc_020E6F38             @ 020E89BC 5df9ffea
loc_020E89C0:
    add      r1, r2, #4               @ 020E89C0 041082e2
    cmp      r0, r1                   @ 020E89C4 010050e1
    bne      loc_020E89D0             @ 020E89C8 0000001a
    b        loc_020E8598             @ 020E89CC f1feffea
loc_020E89D0:
    add      r1, r2, #5               @ 020E89D0 051082e2
    cmp      r0, r1                   @ 020E89D4 010050e1
    bne      loc_020E8A40             @ 020E89D8 1800001a
    add      r0, r3, #0x700           @ 020E89DC 070c83e2
    ldrsh    r0, [r0, #0x96]          @ 020E89E0 f609d0e1
    mov      r1, r6                   @ 020E89E4 0610a0e1
    bl       sub_020E6588             @ 020E89E8 e6f6ffeb
    ldr      r0, [sb]                 @ 020E89EC 000099e5
    ldr      r1, [r0, #0x1c]          @ 020E89F0 1c1090e5
    add      r0, r1, #0xee            @ 020E89F4 ee0081e2
    add      r0, r0, #0x800           @ 020E89F8 020b80e2
    add      r1, r1, #0x8f0           @ 020E89FC 8f1e81e2
    bl       sub_0209316C             @ 020E8A00 d9a9feeb
    bl       sub_020E2E8C             @ 020E8A04 20e9ffeb
    cmp      r1, r6                   @ 020E8A08 060051e1
    cmpeq    r0, r6                   @ 020E8A0C 06005001
    beq      loc_020E8A38             @ 020E8A10 0800000a
    bl       save_digimon_find_slot   @ 020E8A14 f914ffeb
    bl       save_digimon_get         @ 020E8A18 1115ffeb
    ldr      r1, [sb, #4]             @ 020E8A1C 041099e5
    cmp      r1, #1                   @ 020E8A20 010051e3
    bne      loc_020E8A30             @ 020E8A24 0100001a
    bl       sub_020F7860             @ 020E8A28 8c3b00eb
    b        loc_020E8A3C             @ 020E8A2C 020000ea
loc_020E8A30:
    bl       sub_020F77D4             @ 020E8A30 673b00eb
    b        loc_020E8A3C             @ 020E8A34 000000ea
loc_020E8A38:
    bl       thunk_020F799C           @ 020E8A38 d73b00eb
loc_020E8A3C:
    b        loc_020E862C             @ 020E8A3C fafeffea
loc_020E8A40:
    add      r1, r2, #6               @ 020E8A40 061082e2
    cmp      r0, r1                   @ 020E8A44 010050e1
    bne      loc_020E8A68             @ 020E8A48 0600001a
loc_020E8A4C:
    mov      r0, r6                   @ 020E8A4C 0600a0e1
    bl       sub_02079920             @ 020E8A50 b243feeb
    cmp      r0, #0                   @ 020E8A54 000050e3
    ldrne    r0, [sb]                 @ 020E8A58 00009915
    ldrne    r0, [r0, #0x1c]          @ 020E8A5C 1c009015
    addne    r0, r0, #0x100           @ 020E8A60 010c8012
    strhne   r4, [r0, #0x68]          @ 020E8A64 b846c011
loc_020E8A68:
    ldr      r0, [pc, #-0xcb8]        @ 020E8A68 b80c1fe5
    ldr      r0, [r0]                 @ 020E8A6C 000090e5
    ldr      r0, [r0, #0x1c]          @ 020E8A70 1c0090e5
    add      r0, r0, #0x100           @ 020E8A74 010c80e2
    ldrsh    r0, [r0, #0x6a]          @ 020E8A78 fa06d0e1
    cmp      r0, #0                   @ 020E8A7C 000050e3
    addeq    sp, sp, #0x130           @ 020E8A80 13de8d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E8A84 f88fbd08
    bl       memcpy_020E8AC8          @ 020E8A88 0e0000eb
    add      sp, sp, #0x130           @ 020E8A8C 13de8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E8A90 f88fbde8
    .word    0x0223B43C          @ 020E8A94

@ ======================================================================
@ sub_020E8A98  [thumb]  addr=0x020E8A98 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E8A98:
    .thumb
    push     {r3, r4, lr}             @ 020E8A98 18b5
    lsls     r3, r4, #8               @ 020E8A9A 2302

@ ======================================================================
@ sub_020E8A9C  [thumb]  addr=0x020E8A9C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E8A9C:
    .thumb
    push     {r3, r5, lr}             @ 020E8A9C 28b5
    lsls     r3, r4, #8               @ 020E8A9E 2302

@ ======================================================================
@ sub_020E8AA0  [thumb]  addr=0x020E8AA0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E8AA0:
    .thumb
    push     {r5, lr}                 @ 020E8AA0 20b5
    lsls     r3, r4, #8               @ 020E8AA2 2302

@ ======================================================================
@ sub_020E8AA4  [thumb]  addr=0x020E8AA4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E8AA4:
    .thumb
    push     {r2, r5, lr}             @ 020E8AA4 24b5
    lsls     r3, r4, #8               @ 020E8AA6 2302

@ ======================================================================
@ sub_020E8AA8  [thumb]  addr=0x020E8AA8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E8AA8:
    .thumb
    push     {r2, r3, r5, lr}         @ 020E8AA8 2cb5
    lsls     r3, r4, #8               @ 020E8AAA 2302

@ ======================================================================
@ sub_020E8AAC  [thumb]  addr=0x020E8AAC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E8AAC:
    .thumb
    push     {r2, r3, r4, lr}         @ 020E8AAC 1cb5
    lsls     r3, r4, #8               @ 020E8AAE 2302

@ ======================================================================
@ sub_020E8AB0  [thumb]  addr=0x020E8AB0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E8AB0:
    .thumb
    push     {r1, r3, r5, lr}         @ 020E8AB0 2ab5
    lsls     r3, r4, #8               @ 020E8AB2 2302

@ ======================================================================
@ sub_020E8AB4  [thumb]  addr=0x020E8AB4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E8AB4:
    .thumb
    push     {r1, r5, lr}             @ 020E8AB4 22b5
    lsls     r3, r4, #8               @ 020E8AB6 2302

@ ======================================================================
@ sub_020E8AB8  [thumb]  addr=0x020E8AB8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E8AB8:
    .thumb
    push     {r1, r2, r5, lr}         @ 020E8AB8 26b5
    lsls     r3, r4, #8               @ 020E8ABA 2302

@ ======================================================================
@ sub_020E8ABC  [thumb]  addr=0x020E8ABC size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E8ABC:
    .thumb
    push     {r1, r2, r3, r5, lr}     @ 020E8ABC 2eb5
    lsls     r3, r4, #8               @ 020E8ABE 2302
    push     {r2, r4, r5}             @ 020E8AC0 34b4
    lsls     r3, r4, #8               @ 020E8AC2 2302
    lsls     r5, r5, #4               @ 020E8AC4 2d01
    movs     r0, r0                   @ 020E8AC6 0000

@ ======================================================================
@ memcpy_020E8AC8  [thumb]  addr=0x020E8AC8 size=0xE70  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_020E8AC8:
    .thumb
    ldr      r7, [pc, #0x3e0]         @ 020E8AC8 f84f
    .hword   0xE92D              @ 020E8ACA
    .word    0xE24DD090          @ 020E8ACC
    .hword   0x6E50              @ 020E8AD0
loc_020E8AD2:
    b        loc_020E8614             @ 020E8AD2 9fe5
    .word    0xE28D5018          @ 020E8AD4
    .word    0xE8B6000F          @ 020E8AD8
    .word    0xE1A04005          @ 020E8ADC
    .word    0xE8A5000F          @ 020E8AE0
    .word    0xE8B6000F          @ 020E8AE4
    .word    0xE8A5000F          @ 020E8AE8
loc_020E8AEC:
    asrs     r0, r0, #0x20            @ 020E8AEC 0010
    b        loc_020E861E             @ 020E8AEE 96e5
    .word    0xE59F7E34          @ 020E8AF0
    .word    0xE5851000          @ 020E8AF4
    .word    0xE5970000          @ 020E8AF8
    .word    0xE3A06000          @ 020E8AFC
    .word    0xE590001C          @ 020E8B00
    .word    0xE2800C01          @ 020E8B04
    .word    0xE1D016FA          @ 020E8B08
    .word    0xE3510001          @ 020E8B0C
    .word    0x1A00003E          @ 020E8B10
    .word    0xE3A09020          @ 020E8B14
    .word    0xE58D9000          @ 020E8B18
    .word    0xE1A05006          @ 020E8B1C
    .word    0xE3A07018          @ 020E8B20
    .word    0xE58D7004          @ 020E8B24
    .word    0xE3A08001          @ 020E8B28
    .word    0xE1A00008          @ 020E8B2C
    .word    0xE1A02005          @ 020E8B30
    .word    0xE1A03005          @ 020E8B34
    .word    0xE58D5008          @ 020E8B38
    .word    0xE3A01002          @ 020E8B3C
    .word    0xE59F6DE4          @ 020E8B40
    .word    0xEBFE526A          @ 020E8B44
    .word    0xE58D9000          @ 020E8B48
    .word    0xE58D7004          @ 020E8B4C
    .word    0xE1A00008          @ 020E8B50
    .word    0xE1A01008          @ 020E8B54
    .word    0xE1A02005          @ 020E8B58
    .word    0xE1A03005          @ 020E8B5C
    .word    0xE58D5008          @ 020E8B60
    .word    0xEBFE5262          @ 020E8B64
    .word    0xE58D9000          @ 020E8B68
    .word    0xE58D7004          @ 020E8B6C
    .word    0xE1A00008          @ 020E8B70
    .word    0xE1A01005          @ 020E8B74
    .word    0xE1A02005          @ 020E8B78
    .word    0xE1A03005          @ 020E8B7C
    .word    0xE58D5008          @ 020E8B80
    .word    0xEBFE525A          @ 020E8B84
    .word    0xE3A070CB          @ 020E8B88
    .word    0xE1A00007          @ 020E8B8C
    .word    0xEBFE7D64          @ 020E8B90
    .word    0xE58D5000          @ 020E8B94
    .word    0xE58D5004          @ 020E8B98
    .word    0xE1A00008          @ 020E8B9C
    .word    0xE3A01003          @ 020E8BA0
    .word    0xE1A02007          @ 020E8BA4
    .word    0xE1A03005          @ 020E8BA8
    .word    0xE58D5008          @ 020E8BAC
    .word    0xEBFE7BA4          @ 020E8BB0
    .word    0xE1A00007          @ 020E8BB4
    .word    0xEBFE7D8F          @ 020E8BB8
    .word    0xEBFF1716          @ 020E8BBC
    .word    0xE1A08000          @ 020E8BC0
    .word    0xE3580000          @ 020E8BC4
    .word    0xDA000008          @ 020E8BC8
    .word    0xE59F7D5C          @ 020E8BCC
    .word    0xE1A00005          @ 020E8BD0
    .word    0xEBFF17E5          @ 020E8BD4
    .word    0xE0871105          @ 020E8BD8
    .word    0xE7940100          @ 020E8BDC
    .word    0xE2855001          @ 020E8BE0
    .word    0xE5810004          @ 020E8BE4
    .word    0xE1550008          @ 020E8BE8
    .word    0xBAFFFFF7          @ 020E8BEC
    .word    0xE5960000          @ 020E8BF0
    .word    0xE28DD090          @ 020E8BF4
    .word    0xE590001C          @ 020E8BF8
    .word    0xE2800C01          @ 020E8BFC
    .word    0xE1D016FA          @ 020E8C00
    .word    0xE2811001          @ 020E8C04
    .word    0xE1C016BA          @ 020E8C08
    .word    0xE8BD8FF8          @ 020E8C0C
    .word    0xE3510002          @ 020E8C10
    .word    0x1A000149          @ 020E8C14
    .word    0xE3A0006E          @ 020E8C18
    .word    0xEBFE7D41          @ 020E8C1C
    .word    0xE3A05002          @ 020E8C20
    .word    0xE3A0000C          @ 020E8C24
    .word    0xE1CD01B4          @ 020E8C28
    .word    0xE3A00008          @ 020E8C2C
    .word    0xE1CD01B6          @ 020E8C30
    .word    0xE3A00007          @ 020E8C34
    .word    0xE1CD00BE          @ 020E8C38
    .word    0xE1CD61B0          @ 020E8C3C
    .word    0xE1CD61B2          @ 020E8C40
    .word    0xE1CD50BC          @ 020E8C44
    .word    0xE3A04004          @ 020E8C48
    .word    0xE58D4000          @ 020E8C4C
    .word    0xE28D9010          @ 020E8C50
    .word    0xE28D800C          @ 020E8C54
    .word    0xE58D9004          @ 020E8C58
    .word    0xE3A00001          @ 020E8C5C
    .word    0xE1A01005          @ 020E8C60
    .word    0xE3A0206E          @ 020E8C64
    .word    0xE1A03006          @ 020E8C68
    .word    0xE58D8008          @ 020E8C6C
    .word    0xEBFE7B74          @ 020E8C70
    .word    0xE3A00007          @ 020E8C74
    .word    0xE1CD00BE          @ 020E8C78
    .word    0xE3A00012          @ 020E8C7C
    .word    0xE1CD00BC          @ 020E8C80
    .word    0xE88D0210          @ 020E8C84
    .word    0xE3A00001          @ 020E8C88
    .word    0xE1A01005          @ 020E8C8C
    .word    0xE3A0206E          @ 020E8C90
    .word    0xE1A03006          @ 020E8C94
    .word    0xE58D8008          @ 020E8C98
    .word    0xEBFE7B69          @ 020E8C9C
    .word    0xE3A00008          @ 020E8CA0
    .word    0xE1CD01B2          @ 020E8CA4
    .word    0xE3A00001          @ 020E8CA8
    .word    0xE3A0A00E          @ 020E8CAC
    .word    0xE1CD61B0          @ 020E8CB0
    .word    0xE1CD41B6          @ 020E8CB4
    .word    0xE1CD00BC          @ 020E8CB8
    .word    0xE1CD40BE          @ 020E8CBC
    .word    0xE1CDA1B4          @ 020E8CC0
    .word    0xE88D0210          @ 020E8CC4
    .word    0xE1A01000          @ 020E8CC8
    .word    0xE3A0206E          @ 020E8CCC
    .word    0xE1A03006          @ 020E8CD0
    .word    0xE58D8008          @ 020E8CD4
    .word    0xEBFE7B5A          @ 020E8CD8
    .word    0xE3A00011          @ 020E8CDC
    .word    0xE1CD00BC          @ 020E8CE0
    .word    0xE1CD40BE          @ 020E8CE4
    .word    0xE88D0210          @ 020E8CE8
    .word    0xE3A00001          @ 020E8CEC
    .word    0xE1A01000          @ 020E8CF0
    .word    0xE3A0206E          @ 020E8CF4
    .word    0xE1A03006          @ 020E8CF8
    .word    0xE58D8008          @ 020E8CFC
    .word    0xEBFE7B50          @ 020E8D00
    .word    0xE3A00006          @ 020E8D04
    .word    0xE1CD01B6          @ 020E8D08
    .word    0xE3A0B00D          @ 020E8D0C
    .word    0xE3A0000F          @ 020E8D10
    .word    0xE1CD00BE          @ 020E8D14
    .word    0xE3A00001          @ 020E8D18
    .word    0xE1CD61B2          @ 020E8D1C
    .word    0xE1CDA1B4          @ 020E8D20
    .word    0xE1CD50BC          @ 020E8D24
    .word    0xE1CDB1B0          @ 020E8D28
    .word    0xE88D0210          @ 020E8D2C
    .word    0xE1A01000          @ 020E8D30
    .word    0xE3A0206E          @ 020E8D34
    .word    0xE1A03006          @ 020E8D38
    .word    0xE58D8008          @ 020E8D3C
    .word    0xEBFE7B40          @ 020E8D40
    .word    0xE3A00012          @ 020E8D44
    .word    0xE1CD00BC          @ 020E8D48
    .word    0xE3A00006          @ 020E8D4C
    .word    0xE1CD01B6          @ 020E8D50
    .word    0xE3A0000F          @ 020E8D54
    .word    0xE1CD00BE          @ 020E8D58
    .word    0xE3A00001          @ 020E8D5C
    .word    0xE1CDB1B0          @ 020E8D60
    .word    0xE1CD61B2          @ 020E8D64
    .word    0xE1CDA1B4          @ 020E8D68
    .word    0xE88D0210          @ 020E8D6C
    .hword   0x1000              @ 020E8D70
loc_020E8D72:
    b        loc_020E90B6             @ 020E8D72 a0e1
    .word    0xE3A0206E          @ 020E8D74
    .word    0xE1A03006          @ 020E8D78
    .word    0xE58D8008          @ 020E8D7C
    .word    0xEBFE7B30          @ 020E8D80
    .word    0xE3A00020          @ 020E8D84
    .word    0xE1CD01B4          @ 020E8D88
    .word    0xE3A00014          @ 020E8D8C
    .word    0xE1CD00BE          @ 020E8D90
    .word    0xE1CD61B0          @ 020E8D94
    .word    0xE1CDB1B2          @ 020E8D98
    .word    0xE1CD41B6          @ 020E8D9C
loc_020E8DA0:
    str      r4, [r7, #8]             @ 020E8DA0 bc60
    b        loc_020E9140             @ 020E8DA2 cde1
    .word    0xE88D0210          @ 020E8DA4
    .word    0xE3A00001          @ 020E8DA8
    .word    0xE1A01005          @ 020E8DAC
    .word    0xE3A0206E          @ 020E8DB0
    .word    0xE1A03006          @ 020E8DB4
    .word    0xE58D8008          @ 020E8DB8
    .word    0xEBFE7B21          @ 020E8DBC
    .word    0xE3A0006E          @ 020E8DC0
    .word    0xEBFE7D0C          @ 020E8DC4
    .word    0xE3A00065          @ 020E8DC8
    .word    0xE58D003C          @ 020E8DCC
    .word    0xE3A00010          @ 020E8DD0
    .word    0xE5CD0054          @ 020E8DD4
    .word    0xE58D0040          @ 020E8DD8
    .word    0xE3A00038          @ 020E8DDC
    .word    0xE58D0044          @ 020E8DE0
    .word    0xE5970000          @ 020E8DE4
    .word    0xE5CD6055          @ 020E8DE8
    .word    0xE58D604C          @ 020E8DEC
    .word    0xE590101C          @ 020E8DF0
    .word    0xE28D903C          @ 020E8DF4
    .word    0xE2810004          @ 020E8DF8
    .word    0xE88D0240          @ 020E8DFC
    .word    0xE2811C07          @ 020E8E00
    .word    0xE1D119F8          @ 020E8E04
    .word    0xE59F8B20          @ 020E8E08
    .word    0xE3A02001          @ 020E8E0C
    .word    0xE7981101          @ 020E8E10
    .word    0xE1A03006          @ 020E8E14
    .word    0xEBFF866D          @ 020E8E18
    .word    0xE3A00038          @ 020E8E1C
    .word    0xE58D0044          @ 020E8E20
    .word    0xE3A00090          @ 020E8E24
    .word    0xE58D0040          @ 020E8E28
    .word    0xE5970000          @ 020E8E2C
    .word    0xE58D604C          @ 020E8E30
    .word    0xE590101C          @ 020E8E34
    .word    0xE3A02001          @ 020E8E38
    .word    0xE2810008          @ 020E8E3C
    .word    0xE88D0240          @ 020E8E40
    .word    0xE2811C07          @ 020E8E44
    .word    0xE1D119FA          @ 020E8E48
    .word    0xE1A03002          @ 020E8E4C
    .word    0xE7981101          @ 020E8E50
    .word    0xEBFF865E          @ 020E8E54
    .word    0xE3A0000B          @ 020E8E58
    .word    0xE58D004C          @ 020E8E5C
    .word    0xE3A00080          @ 020E8E60
    .word    0xE58D0040          @ 020E8E64
    .word    0xE3A00098          @ 020E8E68
    .word    0xE58D0044          @ 020E8E6C
    .word    0xE5970000          @ 020E8E70
    .word    0xE590101C          @ 020E8E74
    .word    0xE591079C          @ 020E8E78
    .word    0xE59117A0          @ 020E8E7C
    .word    0xEBFF13DE          @ 020E8E80
    .word    0xEBFF13F6          @ 020E8E84
    .word    0xE1D000FC          @ 020E8E88
    .word    0xEBFF0E51          @ 020E8E8C
    .word    0xE88D0240          @ 020E8E90
    .word    0xE1A08000          @ 020E8E94
    .word    0xE5981004          @ 020E8E98
    .word    0xE5970000          @ 020E8E9C
    .word    0xE1D110F0          @ 020E8EA0
    .word    0xE590001C          @ 020E8EA4
    .word    0xE3A02001          @ 020E8EA8
    .word    0xE1A03005          @ 020E8EAC
    .word    0xEBFF8647          @ 020E8EB0
    .word    0xE3A00006          @ 020E8EB4
    .word    0xE2601D2F          @ 020E8EB8
    .word    0xE3A00070          @ 020E8EBC
    .word    0xE58D0040          @ 020E8EC0
    .word    0xE3A00050          @ 020E8EC4
    .word    0xE58D604C          @ 020E8EC8
    .word    0xE58D0044          @ 020E8ECC
    .word    0xE88D0240          @ 020E8ED0
    .word    0xE5970000          @ 020E8ED4
    .word    0xE3A0300C          @ 020E8ED8
    .word    0xE590001C          @ 020E8EDC
    .word    0xE3A02001          @ 020E8EE0
    .word    0xE2800018          @ 020E8EE4
    .word    0xEBFF8639          @ 020E8EE8
    .word    0xE5981000          @ 020E8EEC
    .word    0xE3A00078          @ 020E8EF0
    .word    0xE1D110D2          @ 020E8EF4
    .word    0xE3A02001          @ 020E8EF8
    .word    0xE3A0300A          @ 020E8EFC
    .word    0xE58D0040          @ 020E8F00
    .word    0xE2810018          @ 020E8F04
    .word    0xE58D004C          @ 020E8F08
    .word    0xE3A000B8          @ 020E8F0C
    .word    0xE58D0044          @ 020E8F10
    .word    0xE88D0240          @ 020E8F14
    .word    0xE5970000          @ 020E8F18
    .word    0xE3A01037          @ 020E8F1C
    .word    0xE590001C          @ 020E8F20
    .word    0xE280000C          @ 020E8F24
    .word    0xEBFF8629          @ 020E8F28
    .word    0xE5980000          @ 020E8F2C
    .word    0xE3A08088          @ 020E8F30
    .word    0xE1D000D3          @ 020E8F34
    .word    0xE3A01037          @ 020E8F38
    .word    0xE3A0300A          @ 020E8F3C
    .word    0xE58D004C          @ 020E8F40
    .word    0xE3A000B8          @ 020E8F44
    .word    0xE58D8040          @ 020E8F48
    .word    0xE58D0044          @ 020E8F4C
    .word    0xE88D0240          @ 020E8F50
    .word    0xE5970000          @ 020E8F54
    .word    0xE3A02001          @ 020E8F58
    .word    0xE590001C          @ 020E8F5C
    .word    0xE2800010          @ 020E8F60
    .word    0xEBFF861A          @ 020E8F64
    .word    0xE3A000B8          @ 020E8F68
    .word    0xE58D8040          @ 020E8F6C
    .word    0xE58D0044          @ 020E8F70
    .word    0xE58D604C          @ 020E8F74
    .word    0xE88D0240          @ 020E8F78
    .word    0xE5970000          @ 020E8F7C
    .word    0xE3A0300B          @ 020E8F80
    .word    0xE590001C          @ 020E8F84
    .word    0xE3A0102D          @ 020E8F88
    .word    0xE3A02001          @ 020E8F8C
    .word    0xE2800014          @ 020E8F90
    .word    0xEBFF860E          @ 020E8F94
    .word    0xE3A00001          @ 020E8F98
    .word    0xE3A0801C          @ 020E8F9C
    .word    0xE58D0060          @ 020E8FA0
    .word    0xE58D006C          @ 020E8FA4
    .word    0xE58D007C          @ 020E8FA8
    .word    0xE1CD48B2          @ 020E8FAC
    .word    0xE1CD48B6          @ 020E8FB0
    .word    0xE3A04003          @ 020E8FB4
loc_020E8FB8:
    movs     r0, r0                   @ 020E8FB8 0000
    b        loc_020E8AEC             @ 020E8FBA 97e5
    .word    0xE58D6064          @ 020E8FBC
    .word    0xE58D6068          @ 020E8FC0
    .word    0xE58DB070          @ 020E8FC4
    .word    0xE58D6078          @ 020E8FC8
    .word    0xE1CD58B4          @ 020E8FCC
    .word    0xE1CD68B8          @ 020E8FD0
    .word    0xE58D4074          @ 020E8FD4
    .word    0xE1CD88B0          @ 020E8FD8
    .word    0xE590001C          @ 020E8FDC
    .word    0xE28D1060          @ 020E8FE0
    .word    0xE2800024          @ 020E8FE4
    .word    0xEBFE7F9B          @ 020E8FE8
    .word    0xE1DD38F0          @ 020E8FEC
    .word    0xE3A0000F          @ 020E8FF0
    .word    0xE1CD08B6          @ 020E8FF4
    .word    0xE3A00001          @ 020E8FF8
    .word    0xE1DD28F2          @ 020E8FFC
    .word    0xE3A01005          @ 020E9000
    .word    0xE58D0060          @ 020E9004
    .word    0xE1090283          @ 020E9008
    .word    0xE58D006C          @ 020E900C
    .word    0xE1CD18B2          @ 020E9010
    .word    0xE5970000          @ 020E9014
    .word    0xE58DB070          @ 020E9018
    .word    0xE58D6064          @ 020E901C
    .word    0xE58D6068          @ 020E9020
    .word    0xE58D4074          @ 020E9024
    .word    0xE58D6078          @ 020E9028
    .word    0xE1CD58B4          @ 020E902C
    .word    0xE1CD68B8          @ 020E9030
    .word    0xE1CD88B0          @ 020E9034
    .word    0xE58D907C          @ 020E9038
    .word    0xE590001C          @ 020E903C
    .word    0xE28D1060          @ 020E9040
    .word    0xE2800074          @ 020E9044
    .word    0xEBFE7F83          @ 020E9048
    .word    0xE1DD18F2          @ 020E904C
    .word    0xE1DD28F0          @ 020E9050
    .word    0xE3A00007          @ 020E9054
    .word    0xE1CD08B4          @ 020E9058
    .word    0xE1099182          @ 020E905C
    .word    0xE3A00001          @ 020E9060
    .word    0xE58D0060          @ 020E9064
    .word    0xE3A00008          @ 020E9068
    .word    0xE3A08015          @ 020E906C
    .word    0xE1CD08B0          @ 020E9070
    .word    0xE5970000          @ 020E9074
    .word    0xE58D6064          @ 020E9078
    .word    0xE58D4068          @ 020E907C
    .word    0xE58D506C          @ 020E9080
    .word    0xE58DA070          @ 020E9084
    .word    0xE58D4074          @ 020E9088
    .word    0xE58D6078          @ 020E908C
    .word    0xE1CD68B8          @ 020E9090
    .word    0xE58D907C          @ 020E9094
    .word    0xE1CD58B2          @ 020E9098
    .word    0xE1CD88B6          @ 020E909C
    .word    0xE590001C          @ 020E90A0
    .word    0xE28D1060          @ 020E90A4
    .word    0xE28000C4          @ 020E90A8
    .word    0xEBFE7F6A          @ 020E90AC
    .word    0xE1DD38F0          @ 020E90B0
    .hword   0x28F2              @ 020E90B4
loc_020E90B6:
    b        loc_020E9474             @ 020E90B6 dde1
    .word    0xE3A00014          @ 020E90B8
    .word    0xE1CD08B4          @ 020E90BC
    .word    0xE3A00001          @ 020E90C0
    .word    0xE1029283          @ 020E90C4
    .word    0xE58D0060          @ 020E90C8
    .word    0xE58D0068          @ 020E90CC
    .word    0xE5970000          @ 020E90D0
    .word    0xE58D4074          @ 020E90D4
    .word    0xE1CD88B6          @ 020E90D8
    .word    0xE58D6064          @ 020E90DC
    .word    0xE58D506C          @ 020E90E0
    .word    0xE58DA070          @ 020E90E4
    .word    0xE58D6078          @ 020E90E8
    .word    0xE1CD68B8          @ 020E90EC
    .word    0xE1CDA8B0          @ 020E90F0
    .word    0xE58D207C          @ 020E90F4
    .word    0xE1CD58B2          @ 020E90F8
    .word    0xE590001C          @ 020E90FC
    .word    0xE28D1060          @ 020E9100
    .word    0xE2800F45          @ 020E9104
    .word    0xEBFE7F53          @ 020E9108
    .word    0xE5970000          @ 020E910C
    .word    0xE28DD090          @ 020E9110
    .word    0xE590001C          @ 020E9114
    .word    0xE2800C01          @ 020E9118
    .word    0xE1D016FA          @ 020E911C
    .word    0xE2811001          @ 020E9120
    .word    0xE1C016BA          @ 020E9124
    .word    0xE5970000          @ 020E9128
    .word    0xE590001C          @ 020E912C
    .word    0xE2801C01          @ 020E9130
    .word    0xE3A00001          @ 020E9134
    .word    0xE1C106BC          @ 020E9138
    .word    0xE8BD8FF8          @ 020E913C
loc_020E9140:
    movs     r3, r0                   @ 020E9140 0300
    b        loc_020E97E8             @ 020E9142 51e3
    .word    0x128DD090          @ 020E9144
    .word    0x18BD8FF8          @ 020E9148
    .word    0xE1D016FC          @ 020E914C
    .word    0xE3510001          @ 020E9150
    .word    0x1A0001BC          @ 020E9154
    .word    0xE1A04006          @ 020E9158
    .word    0xE1C046BC          @ 020E915C
    .word    0xE3A05050          @ 020E9160
    .word    0xE5970000          @ 020E9164
    .word    0xE590001C          @ 020E9168
    .word    0xE2800024          @ 020E916C
    .word    0xE0200594          @ 020E9170
    .word    0xEBFE8055          @ 020E9174
    .word    0xE2844001          @ 020E9178
    .word    0xE3540004          @ 020E917C
    .word    0xBAFFFFF7          @ 020E9180
    .word    0xE5970000          @ 020E9184
    .word    0xE590101C          @ 020E9188
    .word    0xE2810C07          @ 020E918C
    .word    0xE1D009F8          @ 020E9190
    .word    0xE2811096          @ 020E9194
    .word    0xE2811C05          @ 020E9198
    .word    0xEBFF893A          @ 020E919C
    .word    0xE5970000          @ 020E91A0
    .word    0xE590001C          @ 020E91A4
    .word    0xE2800096          @ 020E91A8
    .word    0xE2800C05          @ 020E91AC
    .word    0xEBFCC6F8          @ 020E91B0
    .word    0xE5971000          @ 020E91B4
    .word    0xE3A05004          @ 020E91B8
    .word    0xE591401C          @ 020E91BC
    .word    0xE1A01080          @ 020E91C0
    .word    0xE2840096          @ 020E91C4
    .word    0xE3E08000          @ 020E91C8
    .word    0xE2800C05          @ 020E91CC
    .word    0xE58D8000          @ 020E91D0
    .word    0xE58D0004          @ 020E91D4
    .word    0xE2611030          @ 020E91D8
    .word    0xE2840024          @ 020E91DC
    .word    0xE1A02005          @ 020E91E0
    .word    0xE1A03006          @ 020E91E4
    .word    0xEBFE8023          @ 020E91E8
    .word    0xE2840024          @ 020E91EC
    .word    0xEBFE802B          @ 020E91F0
    .word    0xE5970000          @ 020E91F4
    .word    0xE590101C          @ 020E91F8
    .word    0xE2810C07          @ 020E91FC
    .word    0xE2811096          @ 020E9200
    .word    0xE1D009FA          @ 020E9204
    .word    0xE2811C05          @ 020E9208
    .word    0xEBFF891E          @ 020E920C
    .word    0xE5970000          @ 020E9210
    .word    0xE590001C          @ 020E9214
    .word    0xE2800096          @ 020E9218
    .word    0xE2800C05          @ 020E921C
    .word    0xEBFCC6DC          @ 020E9220
    .word    0xE1A00080          @ 020E9224
    .word    0xE26010B0          @ 020E9228
    .word    0xE5970000          @ 020E922C
    .word    0xE1A02005          @ 020E9230
    .word    0xE590401C          @ 020E9234
    .word    0xE1A03006          @ 020E9238
    .word    0xE2840096          @ 020E923C
    .word    0xE58D8000          @ 020E9240
    .word    0xE2800C05          @ 020E9244
    .word    0xE58D0004          @ 020E9248
    .word    0xE2840024          @ 020E924C
    .word    0xEBFE8009          @ 020E9250
    .word    0xE2840024          @ 020E9254
    .word    0xEBFE8011          @ 020E9258
    .word    0xE5971000          @ 020E925C
    .word    0xE3A0004A          @ 020E9260
    .word    0xE591101C          @ 020E9264
    .hword   0x2006              @ 020E9268
loc_020E926A:
    b        loc_020E99AE             @ 020E926A a0e3
    .word    0xE2811096          @ 020E926C
    .word    0xE2811C05          @ 020E9270
    .word    0xEBFF88BE          @ 020E9274
    .word    0xE5970000          @ 020E9278
    .word    0xE1A02005          @ 020E927C
    .word    0xE590401C          @ 020E9280
    .word    0xE3A01008          @ 020E9284
    .word    0xE2840096          @ 020E9288
    .word    0xE58D8000          @ 020E928C
    .word    0xE2800C05          @ 020E9290
    .word    0xE58D0004          @ 020E9294
    .word    0xE1A03006          @ 020E9298
    .word    0xE2840074          @ 020E929C
    .word    0xEBFE7FF5          @ 020E92A0
    .word    0xE2840074          @ 020E92A4
    .word    0xEBFE7FFD          @ 020E92A8
    .word    0xE5970000          @ 020E92AC
    .word    0xE590101C          @ 020E92B0
    .word    0xE2810C07          @ 020E92B4
    .word    0xE1D009F8          @ 020E92B8
    .word    0xE3500006          @ 020E92BC
    .word    0x908FF100          @ 020E92C0
    .word    0xEA00006A          @ 020E92C4
    .word    0xEA000005          @ 020E92C8
    .word    0xEA000009          @ 020E92CC
    .word    0xEA000008          @ 020E92D0
    .word    0xEA000007          @ 020E92D4
    .word    0xEA000006          @ 020E92D8
    .word    0xEA00005A          @ 020E92DC
    .word    0xEA00005E          @ 020E92E0
    .word    0xE2810096          @ 020E92E4
    .word    0xE2801C05          @ 020E92E8
    .word    0xE3A02006          @ 020E92EC
    .word    0xE3A0004B          @ 020E92F0
    .word    0xEA00005D          @ 020E92F4
    .word    0xE591079C          @ 020E92F8
    .word    0xE59117A0          @ 020E92FC
    .word    0xEBFF12BE          @ 020E9300
    .word    0xEBFF12D6          @ 020E9304
    .word    0xE1D000FC          @ 020E9308
    .word    0xEBFF0D31          @ 020E930C
    .word    0xE5901000          @ 020E9310
    .word    0xE5970000          @ 020E9314
    .word    0xE1D190D3          @ 020E9318
    .word    0xE590001C          @ 020E931C
    .word    0xE2800C07          @ 020E9320
    .word    0xE1D009F8          @ 020E9324
    .word    0xE2400001          @ 020E9328
    .word    0xEBFF160F          @ 020E932C
    .word    0xE5971000          @ 020E9330
    .word    0xE1A08000          @ 020E9334
    .word    0xE591201C          @ 020E9338
    .word    0xE1A00C08          @ 020E933C
    .word    0xE1A01C40          @ 020E9340
    .word    0xE2820C07          @ 020E9344
    .word    0xE1D009F8          @ 020E9348
    .word    0xE2400001          @ 020E934C
    .word    0xEBFF160F          @ 020E9350
    .word    0xE1A05000          @ 020E9354
    .word    0xE5970000          @ 020E9358
    .word    0xE590001C          @ 020E935C
    .word    0xE2800C07          @ 020E9360
    .word    0xE1D009F8          @ 020E9364
    .word    0xE2400001          @ 020E9368
    .word    0xEBFF161C          @ 020E936C
    .word    0xE5971000          @ 020E9370
    .word    0xE1A04000          @ 020E9374
    .word    0xE591201C          @ 020E9378
    .word    0xE1A00C04          @ 020E937C
    .word    0xE1A01C40          @ 020E9380
    .word    0xE2820C07          @ 020E9384
    .word    0xE1D009F8          @ 020E9388
    .word    0xE2400001          @ 020E938C
    .word    0xEBFF161C          @ 020E9390
    .word    0xE2451001          @ 020E9394
    .word    0xE1A01801          @ 020E9398
    .word    0xE1A05000          @ 020E939C
    .word    0xE1A01841          @ 020E93A0
    .word    0xE1A00008          @ 020E93A4
    .word    0xE1A02009          @ 020E93A8
    .word    0xEBFF8A01          @ 020E93AC
    .word    0xE2451001          @ 020E93B0
    .word    0xE1A01801          @ 020E93B4
    .word    0xE1A05000          @ 020E93B8
    .word    0xE1A01841          @ 020E93BC
    .word    0xE1A02009          @ 020E93C0
    .word    0xE1A00004          @ 020E93C4
    .word    0xEBFF8A05          @ 020E93C8
    .word    0xE58D6000          @ 020E93CC
    .word    0xE5973000          @ 020E93D0
    .word    0xE0850000          @ 020E93D4
    .word    0xE593301C          @ 020E93D8
    .word    0xE1A01FC0          @ 020E93DC
    .word    0xE2833016          @ 020E93E0
    .word    0xE3A02005          @ 020E93E4
    .word    0xE2833C05          @ 020E93E8
    .word    0xEBFEEF71          @ 020E93EC
    .word    0xEBFEEF41          @ 020E93F0
    .word    0xE5971000          @ 020E93F4
loc_020E93F8:
    movs     r6, r0                   @ 020E93F8 0600
    b        loc_020E973E             @ 020E93FA a0e1
    .word    0xE591101C          @ 020E93FC
    .word    0xE2811016          @ 020E9400
    .word    0xE2811C05          @ 020E9404
    .word    0xEBFEEF4B          @ 020E9408
    .word    0xE5971000          @ 020E940C
    .word    0xE3A02006          @ 020E9410
    .word    0xE591101C          @ 020E9414
    .word    0xE3A0004C          @ 020E9418
    .word    0xE2811016          @ 020E941C
    .word    0xE2811C05          @ 020E9420
    .word    0xEBFF8852          @ 020E9424
    .word    0xE5970000          @ 020E9428
    .word    0xE3A02040          @ 020E942C
    .word    0xE590101C          @ 020E9430
    .word    0xE2810016          @ 020E9434
    .word    0xE2811096          @ 020E9438
    .word    0xE2800C05          @ 020E943C
    .word    0xE2811C05          @ 020E9440
    .word    0xEBFEED3D          @ 020E9444
    .word    0xEA000009          @ 020E9448
    .word    0xE2810096          @ 020E944C
    .word    0xE2801C05          @ 020E9450
    .word    0xE3A02006          @ 020E9454
    .word    0xE3A0004D          @ 020E9458
    .word    0xEA000003          @ 020E945C
    .word    0xE2810096          @ 020E9460
    .word    0xE2801C05          @ 020E9464
    .word    0xE3A02006          @ 020E9468
    .word    0xE3A0004E          @ 020E946C
    .word    0xEBFF883F          @ 020E9470
loc_020E9474:
    str      r0, [r6, #0x48]          @ 020E9474 b064
    b        loc_020E8FB8             @ 020E9476 9fe5
    .word    0xE3A05000          @ 020E9478
    .word    0xE5960000          @ 020E947C
    .word    0xE3E08000          @ 020E9480
    .word    0xE590701C          @ 020E9484
    .word    0xE1A03005          @ 020E9488
    .word    0xE2870096          @ 020E948C
    .word    0xE2804C05          @ 020E9490
    .word    0xE58D8000          @ 020E9494
    .word    0xE2870074          @ 020E9498
    .word    0xE3A01008          @ 020E949C
    .word    0xE3A02014          @ 020E94A0
    .word    0xE58D4004          @ 020E94A4
    .word    0xEBFE7F73          @ 020E94A8
    .word    0xE2870074          @ 020E94AC
    .word    0xEBFE7F7B          @ 020E94B0
    .word    0xE5960000          @ 020E94B4
    .word    0xE3A04006          @ 020E94B8
    .word    0xE590001C          @ 020E94BC
    .word    0xE1A02004          @ 020E94C0
    .word    0xE2800096          @ 020E94C4
    .word    0xE2801C05          @ 020E94C8
    .word    0xE3A0004A          @ 020E94CC
    .word    0xEBFF8827          @ 020E94D0
    .word    0xE5960000          @ 020E94D4
    .word    0xE3A01088          @ 020E94D8
    .word    0xE590701C          @ 020E94DC
    .word    0xE3A02004          @ 020E94E0
    .word    0xE2870096          @ 020E94E4
    .word    0xE58D8000          @ 020E94E8
    .word    0xE2800C05          @ 020E94EC
    .word    0xE58D0004          @ 020E94F0
    .word    0xE2870074          @ 020E94F4
    .word    0xE1A03005          @ 020E94F8
    .word    0xEBFE7F5E          @ 020E94FC
    .word    0xE2870074          @ 020E9500
    .word    0xEBFE7F66          @ 020E9504
    .word    0xE5960000          @ 020E9508
    .word    0xE590101C          @ 020E950C
    .word    0xE2810C07          @ 020E9510
    .word    0xE1D009FA          @ 020E9514
    .word    0xE3500006          @ 020E9518
    .word    0x908FF100          @ 020E951C
    .word    0xEA00006A          @ 020E9520
    .word    0xEA000005          @ 020E9524
    .word    0xEA000009          @ 020E9528
    .word    0xEA000008          @ 020E952C
    .word    0xEA000007          @ 020E9530
    .word    0xEA000006          @ 020E9534
    .word    0xEA00005A          @ 020E9538
    .word    0xEA00005E          @ 020E953C
    .word    0xE2810096          @ 020E9540
    .word    0xE1A02004          @ 020E9544
    .word    0xE2801C05          @ 020E9548
    .word    0xE3A0004B          @ 020E954C
    .word    0xEA000062          @ 020E9550
    .word    0xE591079C          @ 020E9554
    .word    0xE59117A0          @ 020E9558
    .word    0xEBFF1227          @ 020E955C
    .word    0xEBFF123F          @ 020E9560
    .word    0xE1D000FC          @ 020E9564
    .word    0xEBFF0C9A          @ 020E9568
    .word    0xE5901000          @ 020E956C
    .word    0xE5960000          @ 020E9570
    .word    0xE1D1A0D3          @ 020E9574
    .word    0xE590001C          @ 020E9578
    .word    0xE2800C07          @ 020E957C
    .word    0xE1D009FA          @ 020E9580
    .word    0xE2400001          @ 020E9584
    .word    0xEBFF1578          @ 020E9588
    .word    0xE1A09000          @ 020E958C
    .word    0xE5961000          @ 020E9590
    .word    0xE1A00C09          @ 020E9594
    .word    0xE591201C          @ 020E9598
    .word    0xE1A01C40          @ 020E959C
    .word    0xE2820C07          @ 020E95A0
    .word    0xE1D009FA          @ 020E95A4
    .word    0xE2400001          @ 020E95A8
    .word    0xEBFF1578          @ 020E95AC
    .word    0xE1A08000          @ 020E95B0
    .word    0xE5960000          @ 020E95B4
    .word    0xE590001C          @ 020E95B8
    .word    0xE2800C07          @ 020E95BC
    .word    0xE1D009FA          @ 020E95C0
    .word    0xE2400001          @ 020E95C4
    .word    0xEBFF1585          @ 020E95C8
    .word    0xE1A07000          @ 020E95CC
    .word    0xE5961000          @ 020E95D0
    .word    0xE1A00C07          @ 020E95D4
    .word    0xE591201C          @ 020E95D8
    .word    0xE1A01C40          @ 020E95DC
    .word    0xE2820C07          @ 020E95E0
    .word    0xE1D009FA          @ 020E95E4
    .word    0xE2400001          @ 020E95E8
    .word    0xEBFF1585          @ 020E95EC
    .word    0xE2481001          @ 020E95F0
    .word    0xE1A01801          @ 020E95F4
    .word    0xE1A01841          @ 020E95F8
    .word    0xE1A08000          @ 020E95FC
    .word    0xE1A00009          @ 020E9600
    .word    0xE1A0200A          @ 020E9604
    .word    0xEBFF896A          @ 020E9608
    .word    0xE2481001          @ 020E960C
    .word    0xE1A01801          @ 020E9610
    .word    0xE1A01841          @ 020E9614
    .word    0xE1A0200A          @ 020E9618
    .word    0xE1A08000          @ 020E961C
    .word    0xE1A00007          @ 020E9620
    .word    0xEBFF896E          @ 020E9624
    .word    0xE0880000          @ 020E9628
    .word    0xE58D5000          @ 020E962C
    .word    0xE1A01FC0          @ 020E9630
    .word    0xE3A02005          @ 020E9634
    .word    0xE5963000          @ 020E9638
    .word    0xE593301C          @ 020E963C
    .word    0xE2833016          @ 020E9640
    .word    0xE2833C05          @ 020E9644
    .word    0xEBFEEEDA          @ 020E9648
    .word    0xEBFEEEAA          @ 020E964C
    .word    0xE1A00005          @ 020E9650
    .word    0xE5961000          @ 020E9654
    .word    0xE591101C          @ 020E9658
    .word    0xE2811016          @ 020E965C
    .word    0xE2811C05          @ 020E9660
    .word    0xEBFEEEB4          @ 020E9664
    .word    0xE1A02004          @ 020E9668
    .word    0xE3A0004C          @ 020E966C
    .word    0xE5961000          @ 020E9670
    .word    0xE591101C          @ 020E9674
    .word    0xE2811016          @ 020E9678
    .word    0xE2811C05          @ 020E967C
    .word    0xEBFF87BB          @ 020E9680
    .word    0xE5960000          @ 020E9684
    .word    0xE3A02040          @ 020E9688
    .word    0xE590101C          @ 020E968C
    .word    0xE2810016          @ 020E9690
    .word    0xE2811096          @ 020E9694
    .word    0xE2800C05          @ 020E9698
    .word    0xE2811C05          @ 020E969C
    .word    0xEBFEECA6          @ 020E96A0
    .word    0xEA00000E          @ 020E96A4
    .word    0xE2810096          @ 020E96A8
    .word    0xE1A02004          @ 020E96AC
    .word    0xE2801C05          @ 020E96B0
    .word    0xE3A0004D          @ 020E96B4
    .word    0xEA000008          @ 020E96B8
    .word    0xE2810096          @ 020E96BC
    .word    0xE1A02004          @ 020E96C0
    .word    0xE2801C05          @ 020E96C4
    .word    0xE3A0004E          @ 020E96C8
    .word    0xEA000003          @ 020E96CC
    .word    0xE2810096          @ 020E96D0
    .word    0xE2801C05          @ 020E96D4
    .word    0xE3A0004E          @ 020E96D8
    .word    0xE3A02006          @ 020E96DC
    .word    0xEBFF87A3          @ 020E96E0
    .word    0xE59F4240          @ 020E96E4
    .word    0xE3E07000          @ 020E96E8
    .word    0xE5940000          @ 020E96EC
    .word    0xE1A03005          @ 020E96F0
    .word    0xE590801C          @ 020E96F4
    .word    0xE3A01088          @ 020E96F8
    .word    0xE2880096          @ 020E96FC
    .word    0xE2806C05          @ 020E9700
    .word    0xE58D7000          @ 020E9704
    .word    0xE2880074          @ 020E9708
    .word    0xE3A02014          @ 020E970C
    .word    0xE58D6004          @ 020E9710
    .word    0xEBFE7ED8          @ 020E9714
    .word    0xE2880074          @ 020E9718
    .word    0xEBFE7EE0          @ 020E971C
    .word    0xE5940000          @ 020E9720
    .word    0xE590101C          @ 020E9724
    .word    0xE591079C          @ 020E9728
    .word    0xE59117A0          @ 020E972C
    .word    0xEBFF11B2          @ 020E9730
    .word    0xEBFF11CA          @ 020E9734
    .word    0xE1A06000          @ 020E9738
    .hword   0x0000              @ 020E973C
loc_020E973E:
    b        loc_020E926A             @ 020E973E 94e5
    .word    0xE286100E          @ 020E9740
    .word    0xE590001C          @ 020E9744
    .word    0xE2800096          @ 020E9748
    .word    0xE2800C05          @ 020E974C
    .word    0xEBFCC539          @ 020E9750
    .word    0xE5940000          @ 020E9754
    .word    0xE1A01005          @ 020E9758
    .word    0xE590801C          @ 020E975C
    .word    0xE1A02005          @ 020E9760
    .word    0xE2880096          @ 020E9764
    .word    0xE58D7000          @ 020E9768
    .word    0xE2800C05          @ 020E976C
    .word    0xE58D0004          @ 020E9770
    .word    0xE28800C4          @ 020E9774
    .word    0xE1A03005          @ 020E9778
    .word    0xEBFE7EBE          @ 020E977C
    .word    0xE28800C4          @ 020E9780
    .word    0xEBFE7EC6          @ 020E9784
    .word    0xE5940000          @ 020E9788
    .word    0xE1D623DC          @ 020E978C
    .word    0xE590001C          @ 020E9790
    .word    0xE59F1198          @ 020E9794
    .word    0xE2800096          @ 020E9798
    .word    0xE2800C05          @ 020E979C
    .word    0xEBFCD401          @ 020E97A0
    .word    0xE5940000          @ 020E97A4
    .word    0xE1A01005          @ 020E97A8
    .word    0xE590601C          @ 020E97AC
    .word    0xE3A02008          @ 020E97B0
    .word    0xE2860096          @ 020E97B4
    .word    0xE58D7000          @ 020E97B8
    .word    0xE2800C05          @ 020E97BC
    .word    0xE58D0004          @ 020E97C0
    .word    0xE2860F45          @ 020E97C4
    .word    0xE1A03005          @ 020E97C8
    .word    0xEBFE7EAA          @ 020E97CC
    .word    0xE2860F45          @ 020E97D0
    .word    0xEBFE7EB2          @ 020E97D4
    .word    0xE5940000          @ 020E97D8
    .word    0xE590001C          @ 020E97DC
    .word    0xE2800008          @ 020E97E0
    .word    0xEBFF8437          @ 020E97E4
loc_020E97E8:
    asrs     r5, r4, #1               @ 020E97E8 6510
    b        loc_020E9F2E             @ 020E97EA a0e3
    .word    0xE58D103C          @ 020E97EC
    .word    0xE3A01010          @ 020E97F0
    .word    0xE5CD1054          @ 020E97F4
    .word    0xE3A01090          @ 020E97F8
    .word    0xE58D1040          @ 020E97FC
    .word    0xE3A01038          @ 020E9800
    .word    0xE5940000          @ 020E9804
    .word    0xE5CD5055          @ 020E9808
    .word    0xE58D504C          @ 020E980C
    .word    0xE58D1044          @ 020E9810
    .word    0xE590101C          @ 020E9814
    .word    0xE28D003C          @ 020E9818
    .word    0xE58D5000          @ 020E981C
    .word    0xE58D0004          @ 020E9820
    .word    0xE2810008          @ 020E9824
    .word    0xE2811C07          @ 020E9828
    .word    0xE1D139FA          @ 020E982C
    .word    0xE59F10F8          @ 020E9830
    .word    0xE3A02001          @ 020E9834
    .word    0xE7911103          @ 020E9838
    .word    0xE1A03002          @ 020E983C
    .word    0xEBFF83E3          @ 020E9840
    .word    0xE28DD090          @ 020E9844
    .word    0xE8BD8FF8          @ 020E9848
    .word    0xE3510002          @ 020E984C
    .word    0x128DD090          @ 020E9850
    .word    0x18BD8FF8          @ 020E9854
    .word    0xE1A05006          @ 020E9858
    .word    0xE1C056BC          @ 020E985C
    .word    0xE5971000          @ 020E9860
    .word    0xE1A00005          @ 020E9864
    .word    0xE591201C          @ 020E9868
    .word    0xE3A01006          @ 020E986C
    .word    0xEBFF8404          @ 020E9870
    .word    0xE3A08050          @ 020E9874
    .word    0xE0040895          @ 020E9878
    .word    0xE5970000          @ 020E987C
    .word    0xE590001C          @ 020E9880
    .word    0xE2800024          @ 020E9884
    .word    0xE0800004          @ 020E9888
    .word    0xEBFE7E8F          @ 020E988C
    .word    0xE5970000          @ 020E9890
    .word    0xE590001C          @ 020E9894
    .word    0xE2800024          @ 020E9898
    .word    0xE0800004          @ 020E989C
    .word    0xEBFE7E5C          @ 020E98A0
    .word    0xE2855001          @ 020E98A4
    .word    0xE3550004          @ 020E98A8
    .word    0xBAFFFFF1          @ 020E98AC
    .word    0xE3A08020          @ 020E98B0
    .word    0xE58D8000          @ 020E98B4
    .word    0xE3A05018          @ 020E98B8
    .word    0xE3A04001          @ 020E98BC
    .word    0xE98D0060          @ 020E98C0
    .word    0xE1A00004          @ 020E98C4
    .word    0xE1A02006          @ 020E98C8
    .word    0xE1A03006          @ 020E98CC
    .word    0xE3A01002          @ 020E98D0
    .word    0xEBFE4F06          @ 020E98D4
loc_020E98D8:
    strh     r0, [r0]                 @ 020E98D8 0080
    b        loc_020E93F8             @ 020E98DA 8de5
    .word    0xE98D0060          @ 020E98DC
    .word    0xE1A00004          @ 020E98E0
    .word    0xE1A01004          @ 020E98E4
    .word    0xE1A02006          @ 020E98E8
    .word    0xE1A03006          @ 020E98EC
    .word    0xEBFE4EFF          @ 020E98F0
    .word    0xE58D8000          @ 020E98F4
    .word    0xE98D0060          @ 020E98F8
    .word    0xE1A00004          @ 020E98FC
    .word    0xE1A01006          @ 020E9900
    .word    0xE1A02006          @ 020E9904
    .word    0xE1A03006          @ 020E9908
    .word    0xEBFE4EF8          @ 020E990C
    .word    0xE5970000          @ 020E9910
    .word    0xE590001C          @ 020E9914
    .word    0xE2800C01          @ 020E9918
    .word    0xE1C066BA          @ 020E991C
    .word    0xE28DD090          @ 020E9920
    .word    0xE8BD8FF8          @ 020E9924
    .word    0x02144900          @ 020E9928
    .word    0x0223B42C          @ 020E992C
    .word    0x0215AF30          @ 020E9930
    .word    0x0215AF74          @ 020E9934

@ ======================================================================
@ sub_020E9938  [arm]  addr=0x020E9938 size=0x1B8  category=unknown
@   - General logic (not yet identified)
@   - Calls: strcpy, thunk_02088128, sub_02087A48, sub_020881FC, thunk_02088E5C, sub_0208927C, sub_020892A4, sub_020892D0
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E9938:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020E9938 f0412de9
    sub      sp, sp, #0x48            @ 020E993C 48d04de2
    ldr      r4, [pc, #0x1a4]         @ 020E9940 a4419fe5
    mov      r1, r0                   @ 020E9944 0010a0e1
    ldr      r0, [r4]                 @ 020E9948 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E994C 1c0090e5
    add      r0, r0, #0x14c           @ 020E9950 530f80e2
    add      r0, r0, #0x800           @ 020E9954 020b80e2
    bl       strcpy                   @ 020E9958 b7c4fceb
    ldr      r0, [r4]                 @ 020E995C 000094e5
    ldr      r1, [r0, #0x1c]          @ 020E9960 1c1090e5
    ldr      r0, [r1, #0x948]         @ 020E9964 480991e5
    cmp      r0, #0                   @ 020E9968 000050e3
    bne      loc_020E9A9C             @ 020E996C 4a00001a
    mov      r8, #0x37                @ 020E9970 3780a0e3
    mov      r6, #0                   @ 020E9974 0060a0e3
    mov      r5, #0x25                @ 020E9978 2550a0e3
    mov      r3, #0x20                @ 020E997C 2030a0e3
    mov      r2, #6                   @ 020E9980 0620a0e3
    mov      r1, #0x13                @ 020E9984 1310a0e3
    mov      r0, r8                   @ 020E9988 0800a0e1
    strh     r6, [sp, #0x10]          @ 020E998C b061cde1
    strh     r5, [sp, #0x12]          @ 020E9990 b251cde1
    strh     r3, [sp, #0x14]          @ 020E9994 b431cde1
    strh     r2, [sp, #0x16]          @ 020E9998 b621cde1
    strh     r6, [sp, #0xc]           @ 020E999C bc60cde1
    strh     r1, [sp, #0xe]           @ 020E99A0 be10cde1
    bl       thunk_02088128           @ 020E99A4 df79feeb
    mov      r7, #1                   @ 020E99A8 0170a0e3
    add      r0, sp, #0x10            @ 020E99AC 10008de2
    str      r7, [sp]                 @ 020E99B0 00708de5
    str      r0, [sp, #4]             @ 020E99B4 04008de5
    add      r5, sp, #0xc             @ 020E99B8 0c508de2
    mov      r0, r7                   @ 020E99BC 0700a0e1
    mov      r1, r7                   @ 020E99C0 0710a0e1
    mov      r2, r8                   @ 020E99C4 0820a0e1
    mov      r3, r6                   @ 020E99C8 0630a0e1
    str      r5, [sp, #8]             @ 020E99CC 08508de5
    bl       sub_02087A48             @ 020E99D0 1c78feeb
    mov      r0, r8                   @ 020E99D4 0800a0e1
    bl       sub_020881FC             @ 020E99D8 077afeeb
    mov      r0, #2                   @ 020E99DC 0200a0e3
    sub      r5, r7, #2               @ 020E99E0 025047e2
    str      r0, [sp, #0x28]          @ 020E99E4 28008de5
    strh     r0, [sp, #0x3c]          @ 020E99E8 bc03cde1
    mov      r0, #7                   @ 020E99EC 0700a0e3
    str      r0, [sp, #0x2c]          @ 020E99F0 2c008de5
    mov      r0, #0xd                 @ 020E99F4 0d00a0e3
    str      r0, [sp, #0x30]          @ 020E99F8 30008de5
    mov      r0, #0x80                @ 020E99FC 8000a0e3
    str      r0, [sp, #0x34]          @ 020E9A00 34008de5
    mov      r0, #0x1a                @ 020E9A04 1a00a0e3
    strh     r0, [sp, #0x38]          @ 020E9A08 b803cde1
    mov      r0, #4                   @ 020E9A0C 0400a0e3
    strh     r0, [sp, #0x3a]          @ 020E9A10 ba03cde1
    mov      r0, #0x14                @ 020E9A14 1400a0e3
    strh     r0, [sp, #0x3e]          @ 020E9A18 be03cde1
    ldr      r0, [r4]                 @ 020E9A1C 000094e5
    str      r7, [sp, #0x18]          @ 020E9A20 18708de5
    str      r7, [sp, #0x1c]          @ 020E9A24 1c708de5
    str      r6, [sp, #0x20]          @ 020E9A28 20608de5
    str      r5, [sp, #0x24]          @ 020E9A2C 24508de5
    strh     r6, [sp, #0x40]          @ 020E9A30 b064cde1
    ldr      r0, [r0, #0x1c]          @ 020E9A34 1c0090e5
    add      r1, sp, #0x18            @ 020E9A38 18108de2
    add      r0, r0, #0xf8            @ 020E9A3C f80080e2
    add      r0, r0, #0x800           @ 020E9A40 020b80e2
    bl       thunk_02088E5C           @ 020E9A44 047dfeeb
    ldr      r0, [r4]                 @ 020E9A48 000094e5
    mov      r1, r6                   @ 020E9A4C 0610a0e1
    ldr      r0, [r0, #0x1c]          @ 020E9A50 1c0090e5
    mov      r3, r6                   @ 020E9A54 0630a0e1
    str      r5, [sp]                 @ 020E9A58 00508de5
    add      r5, r0, #0xf8            @ 020E9A5C f85080e2
    add      r0, r0, #0x14c           @ 020E9A60 530f80e2
    add      r0, r0, #0x800           @ 020E9A64 020b80e2
    str      r0, [sp, #4]             @ 020E9A68 04008de5
    add      r0, r5, #0x800           @ 020E9A6C 020b85e2
    mov      r2, #8                   @ 020E9A70 0820a0e3
    bl       sub_0208927C             @ 020E9A74 007efeeb
    add      r0, r5, #0x800           @ 020E9A78 020b85e2
    bl       sub_020892A4             @ 020E9A7C 087efeeb
    ldr      r0, [r4]                 @ 020E9A80 000094e5
    add      sp, sp, #0x48            @ 020E9A84 48d08de2
    ldr      r1, [r0, #0x1c]          @ 020E9A88 1c1090e5
    ldr      r0, [r1, #0x948]         @ 020E9A8C 480991e5
    add      r0, r0, #1               @ 020E9A90 010080e2
    str      r0, [r1, #0x948]         @ 020E9A94 480981e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020E9A98 f081bde8
loc_020E9A9C:
    add      r0, r1, #0xf8            @ 020E9A9C f80081e2
    add      r0, r0, #0x800           @ 020E9AA0 020b80e2
    bl       sub_020892D0             @ 020E9AA4 097efeeb
    ldr      r0, [r4]                 @ 020E9AA8 000094e5
    mov      r1, #0                   @ 020E9AAC 0010a0e3
    ldr      r0, [r0, #0x1c]          @ 020E9AB0 1c0090e5
    mvn      r2, #0                   @ 020E9AB4 0020e0e3
    add      r4, r0, #0xf8            @ 020E9AB8 f84080e2
    add      r0, r0, #0x14c           @ 020E9ABC 530f80e2
    mov      r3, r1                   @ 020E9AC0 0130a0e1
    str      r2, [sp]                 @ 020E9AC4 00208de5
    add      r5, r0, #0x800           @ 020E9AC8 025b80e2
    add      r0, r4, #0x800           @ 020E9ACC 020b84e2
    mov      r2, #8                   @ 020E9AD0 0820a0e3
    str      r5, [sp, #4]             @ 020E9AD4 04508de5
    bl       sub_0208927C             @ 020E9AD8 e77dfeeb
    add      r0, r4, #0x800           @ 020E9ADC 020b84e2
    bl       sub_020892A4             @ 020E9AE0 ef7dfeeb
    add      sp, sp, #0x48            @ 020E9AE4 48d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020E9AE8 f081bde8
    .word    0x0223B42C          @ 020E9AEC

@ ======================================================================
@ sub_020E9AF0  [arm]  addr=0x020E9AF0 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_02089218, gfx_draw_clipped
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E9AF0:
    .arm
    push     {r3, r4, lr}             @ 020E9AF0 18402de9
    sub      sp, sp, #0xc             @ 020E9AF4 0cd04de2
    ldr      r4, [pc, #0x70]          @ 020E9AF8 70409fe5
    ldr      r0, [r4]                 @ 020E9AFC 000094e5
    ldr      r1, [r0, #0x1c]          @ 020E9B00 1c1090e5
    ldr      r0, [r1, #0x948]         @ 020E9B04 480991e5
    cmp      r0, #0                   @ 020E9B08 000050e3
    addeq    sp, sp, #0xc             @ 020E9B0C 0cd08d02
    popeq    {r3, r4, pc}             @ 020E9B10 1880bd08
    add      r0, r1, #0xf8            @ 020E9B14 f80081e2
    add      r0, r0, #0x800           @ 020E9B18 020b80e2
    bl       sub_020892D0             @ 020E9B1C eb7dfeeb
    ldr      r0, [r4]                 @ 020E9B20 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E9B24 1c0090e5
    add      r0, r0, #0xf8            @ 020E9B28 f80080e2
    add      r0, r0, #0x800           @ 020E9B2C 020b80e2
    bl       sub_02089218             @ 020E9B30 b87dfeeb
    ldr      r0, [r4]                 @ 020E9B34 000094e5
    mov      r2, #0                   @ 020E9B38 0020a0e3
    ldr      r1, [r0, #0x1c]          @ 020E9B3C 1c1090e5
    mov      r0, #1                   @ 020E9B40 0100a0e3
    str      r2, [r1, #0x948]         @ 020E9B44 482981e5
    mov      r1, #0x20                @ 020E9B48 2010a0e3
    str      r1, [sp]                 @ 020E9B4C 00108de5
    mov      r1, #4                   @ 020E9B50 0410a0e3
    str      r1, [sp, #4]             @ 020E9B54 04108de5
    mov      r1, r0                   @ 020E9B58 0010a0e1
    mov      r3, r2                   @ 020E9B5C 0230a0e1
    str      r2, [sp, #8]             @ 020E9B60 08208de5
    bl       gfx_draw_clipped         @ 020E9B64 624efeeb
    add      sp, sp, #0xc             @ 020E9B68 0cd08de2
    pop      {r3, r4, pc}             @ 020E9B6C 1880bde8
    .word    0x0223B42C          @ 020E9B70

@ ======================================================================
@ sub_020E9B74  [arm]  addr=0x020E9B74 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 6 known site(s)
@ ======================================================================
sub_020E9B74:
    .arm
    push     {r0, r1, r2, r3}         @ 020E9B74 0f002de9

@ ======================================================================
@ sub_020E9B78  [arm]  addr=0x020E9B78 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, text_next_char
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E9B78:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020E9B78 f0472de9
    mov      r5, #0                   @ 020E9B7C 0050a0e3
    mov      r8, r2                   @ 020E9B80 0280a0e1
    mov      r7, r3                   @ 020E9B84 0370a0e1
    mov      sb, r0                   @ 020E9B88 0090a0e1
    mov      r0, r8                   @ 020E9B8C 0800a0e1
    mov      r1, r5                   @ 020E9B90 0510a0e1
    mov      r2, r7                   @ 020E9B94 0720a0e1
    bl       mi_cpu_fill8             @ 020E9B98 fa78fceb
    add      r4, sp, #0x24            @ 020E9B9C 24408de2
    mov      r0, r4                   @ 020E9BA0 0400a0e1
    bl       text_next_char           @ 020E9BA4 a113fdeb
    and      r6, sb, #1               @ 020E9BA8 016009e2
    sub      sl, r7, #1               @ 020E9BAC 01a047e2
    b        loc_020E9C14             @ 020E9BB0 170000ea

@ ======================================================================
@ sub_020E9BB4  [arm]  addr=0x020E9BB4 size=0xF8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E9D68, text_next_char, sub_020E9BB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E9BB4:
    .arm
    cmp      r0, #0xa                 @ 020E9BB4 0a0050e3
    strbeq   r0, [r8, r5]             @ 020E9BB8 0500c807
    addeq    r5, r5, #1               @ 020E9BBC 01508502
    beq      loc_020E9C0C             @ 020E9BC0 1100000a
    cmp      r6, #0                   @ 020E9BC4 000056e3
    beq      loc_020E9BDC             @ 020E9BC8 0300000a
    tst      r0, #0xff00              @ 020E9BCC ff0c10e3
    bne      loc_020E9BDC             @ 020E9BD0 0100001a
    and      r0, r0, #0xff            @ 020E9BD4 ff0000e2
    bl       sub_020E9D68             @ 020E9BD8 620000eb
loc_020E9BDC:
    ands     r1, r0, #0xff00          @ 020E9BDC ff1c10e2
    beq      loc_020E9C04             @ 020E9BE0 0700000a
    asr      r1, r1, #8               @ 020E9BE4 4114a0e1
    strb     r1, [r8, r5]             @ 020E9BE8 0510c8e7
    add      r5, r5, #1               @ 020E9BEC 015085e2
    cmp      r5, sl                   @ 020E9BF0 0a0055e1
    subge    r5, r5, #1               @ 020E9BF4 015045a2
    movge    r0, #0                   @ 020E9BF8 0000a0a3
    strbge   r0, [r8, r5]             @ 020E9BFC 0500c8a7
    bge      loc_020E9C24             @ 020E9C00 070000aa
loc_020E9C04:
    strb     r0, [r8, r5]             @ 020E9C04 0500c8e7
    add      r5, r5, #1               @ 020E9C08 015085e2
loc_020E9C0C:
    mov      r0, r4                   @ 020E9C0C 0400a0e1
    bl       text_next_char           @ 020E9C10 8613fdeb
loc_020E9C14:
    cmp      r0, #0                   @ 020E9C14 000050e3
    beq      loc_020E9C24             @ 020E9C18 0100000a
    cmp      r5, sl                   @ 020E9C1C 0a0055e1
    blt      sub_020E9BB4             @ 020E9C20 e3ffffba
loc_020E9C24:
    tst      sb, #0xe                 @ 020E9C24 0e0019e3
    beq      loc_020E9C90             @ 020E9C28 1800000a
    tst      sb, #2                   @ 020E9C2C 020019e3
    ldrne    r3, [pc, #0x68]          @ 020E9C30 68309f15
    bne      loc_020E9C60             @ 020E9C34 0900001a
    tst      sb, #4                   @ 020E9C38 040019e3
    ldrne    r3, [pc, #0x60]          @ 020E9C3C 60309f15
    .thumb
loc_020E9C40:
    movs     r6, r0                   @ 020E9C40 0600
    subs     r0, r0, r0               @ 020E9C42 001a
    movs     r0, r1                   @ 020E9C44 0800
    b        sub_020EA27C             @ 020E9C46 19e3
    .word    0x159F3058          @ 020E9C48
    .word    0x1A000003          @ 020E9C4C
    .word    0xE1A00005          @ 020E9C50
    .word    0xE8BD47F0          @ 020E9C54
    .word    0xE28DD010          @ 020E9C58
    .word    0xE12FFF1E          @ 020E9C5C
    .arm
loc_020E9C60:
    cmp      r3, #0                   @ 020E9C60 000053e3
    beq      loc_020E9C90             @ 020E9C64 0900000a
    and      r0, r3, #0xff00          @ 020E9C68 ff0c03e2
    asr      r2, r0, #8               @ 020E9C6C 4024a0e1
    add      r1, r5, #1               @ 020E9C70 011085e2
    sub      r0, r7, #1               @ 020E9C74 010047e2
    cmp      r1, r0                   @ 020E9C78 000051e1
    strb     r2, [r8, r5]             @ 020E9C7C 0520c8e7
    movge    r0, #0                   @ 020E9C80 0000a0a3
    strbge   r0, [r8, r5]             @ 020E9C84 0500c8a7
    strblt   r3, [r8, r1]             @ 020E9C88 0130c8b7
    addlt    r5, r5, #2               @ 020E9C8C 025085b2
loc_020E9C90:
    mov      r0, r5                   @ 020E9C90 0500a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 020E9C94 f047bde8
    add      sp, sp, #0x10            @ 020E9C98 10d08de2
    bx       lr                       @ 020E9C9C 1eff2fe1
    .word    0x00008193          @ 020E9CA0
    .word    0x00008192          @ 020E9CA4
    .word    0x00009387          @ 020E9CA8

@ ======================================================================
@ sub_020E9CAC  [arm]  addr=0x020E9CAC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020E9CAC:
    .arm
    push     {r0, r1, r2, r3}         @ 020E9CAC 0f002de9

@ ======================================================================
@ sub_020E9CB0  [arm]  addr=0x020E9CB0 size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E9CB0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020E9CB0 f8412de9
    sub      sp, sp, #4               @ 020E9CB4 04d04de2
    mov      r4, r1                   @ 020E9CB8 0140a0e1
    mov      r0, r4                   @ 020E9CBC 0400a0e1
    mov      r1, #0xff                @ 020E9CC0 ff10a0e3
    mov      r5, r2                   @ 020E9CC4 0250a0e1
    mov      r8, #0                   @ 020E9CC8 0080a0e3
    bl       mi_cpu_fill8             @ 020E9CCC ad78fceb
    add      r6, sp, #0               @ 020E9CD0 00608de2
    mov      r1, r8                   @ 020E9CD4 0810a0e1
    mov      r0, r6                   @ 020E9CD8 0600a0e1
    mov      r2, #4                   @ 020E9CDC 0420a0e3
    bl       mi_cpu_fill8             @ 020E9CE0 a878fceb
    ldr      r0, [sp, #0x20]          @ 020E9CE4 20009de5
    cmp      r0, #0                   @ 020E9CE8 000050e3
    .thumb
loc_020E9CEC:
    beq      loc_020E9CF8             @ 020E9CEC 04d0
    lsls     r5, r1, #0xa             @ 020E9CEE 8d02
    rors     r0, r7                   @ 020E9CF0 f841
    lsrs     r5, r7, #2               @ 020E9CF2 bd08
    beq      loc_020E9D18             @ 020E9CF4 10d0
    lsls     r5, r1, #0xa             @ 020E9CF6 8d02
loc_020E9CF8:
    vrhadd.u16 d0, d14, d31             @ 020E9CF8 1eff2f01
    strb     r0, [r4]                 @ 020E9CFC 2070
    b        loc_020EA21C             @ 020E9CFE 8de2
    .word    0xE1A00007          @ 020E9D00
    .word    0xEBFD1349          @ 020E9D04
loc_020E9D08:
    str      r1, [r0, r0]             @ 020E9D08 0150
    b        loc_020EA198             @ 020E9D0A 45e2
    .word    0xEA00000A          @ 020E9D0C
    .word    0xE350000A          @ 020E9D10
    .word    0x0A000006          @ 020E9D14
loc_020E9D18:
    asrs     r0, r0, #0x11            @ 020E9D18 4014
    b        loc_020EA05E             @ 020E9D1A a0e1
    .word    0xE5CD0001          @ 020E9D1C
    .word    0xE1A00006          @ 020E9D20
    .word    0xE5CD1000          @ 020E9D24
    .word    0xEBFF837A          @ 020E9D28
    .word    0xE7C40008          @ 020E9D2C
    .word    0xE2888001          @ 020E9D30
    .word    0xE1A00007          @ 020E9D34
    .word    0xEBFD133C          @ 020E9D38
    .word    0xE3500000          @ 020E9D3C
    .word    0x028DD004          @ 020E9D40
    .hword   0x41F8              @ 020E9D44
loc_020E9D46:
    lsrs     r5, r7, #2               @ 020E9D46 bd08
    beq      loc_020E9D6C             @ 020E9D48 10d0
    lsls     r5, r1, #0xa             @ 020E9D4A 8d02
    vrhadd.u16 d0, d14, d31             @ 020E9D4C 1eff2f01
    movs     r5, r0                   @ 020E9D50 0500
    b        loc_020EA006             @ 020E9D52 58e1
    .word    0x3AFFFFED          @ 020E9D54
    .word    0xE28DD004          @ 020E9D58
    .word    0xE8BD41F8          @ 020E9D5C
    .word    0xE28DD010          @ 020E9D60
    .word    0xE12FFF1E          @ 020E9D64

@ ======================================================================
@ sub_020E9D68  [arm]  addr=0x020E9D68 size=0xC4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E9D68:
    .arm
    push     {r4, lr}                 @ 020E9D68 10402de9
    .thumb
loc_020E9D6C:
    asrs     r0, r0, #0x20            @ 020E9D6C 0010
    b        loc_020EA0B2             @ 020E9D6E a0e1
    .word    0xE3510061          @ 020E9D70
    .word    0x3A000009          @ 020E9D74
    .word    0xE351007A          @ 020E9D78
    .word    0x8A000007          @ 020E9D7C
    .word    0xE59F4088          @ 020E9D80
    .word    0xE1A00004          @ 020E9D84
    .word    0xEBFCC3F9          @ 020E9D88
    .word    0xE3500000          @ 020E9D8C
    .word    0x01A00004          @ 020E9D90
loc_020E9D94:
    asrs     r4, r6, #1               @ 020E9D94 7410
    b        loc_020E98D8             @ 020E9D96 9fe5
    .word    0xE59F2074          @ 020E9D98
    .word    0xEA000012          @ 020E9D9C
    .word    0xE3510041          @ 020E9DA0
    .word    0x3A000009          @ 020E9DA4
    .word    0xE351005A          @ 020E9DA8
    .word    0x8A000007          @ 020E9DAC
    .word    0xE59F4060          @ 020E9DB0
    .word    0xE1A00004          @ 020E9DB4
    .word    0xEBFCC3ED          @ 020E9DB8
    .word    0xE3500000          @ 020E9DBC
    .word    0x01A00004          @ 020E9DC0
    .word    0xE59F104C          @ 020E9DC4
    .word    0xE59F204C          @ 020E9DC8
    .word    0xEA000006          @ 020E9DCC
    .word    0xE59F4048          @ 020E9DD0
    .word    0xE1A00004          @ 020E9DD4
    .word    0xEBFCC3E5          @ 020E9DD8
    .word    0xE3500000          @ 020E9DDC
    .word    0xE59F1038          @ 020E9DE0
    .word    0xE59F2038          @ 020E9DE4
    .word    0x01A00004          @ 020E9DE8
    .word    0xE0400001          @ 020E9DEC
    .word    0xE0821080          @ 020E9DF0
    .word    0xE5D10000          @ 020E9DF4
    .word    0xE5D11001          @ 020E9DF8
    .word    0xE1A00800          @ 020E9DFC
    .word    0xE1810420          @ 020E9E00
    .word    0xE1A00800          @ 020E9E04
    .word    0xE1A00820          @ 020E9E08
    .word    0xE8BD8010          @ 020E9E0C
    .word    0x0214493C          @ 020E9E10 | ptr to string " abcdefghijklmnopqrstuvwxyz"
    .word    0x02144995          @ 020E9E14
    .word    0x02144958          @ 020E9E18 | ptr to string " ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    .word    0x021449CC          @ 020E9E1C
    .word    0x0214492B          @ 020E9E20 | ptr to string " 0123456789/:%-+"
    .word    0x02144974          @ 020E9E24
    .word    0xE92D000F          @ 020E9E28

@ ======================================================================
@ sub_020E9E2C  [arm]  addr=0x020E9E2C size=0x48  category=unknown
@   - Contains a loop
@   - Calls: text_next_char
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E9E2C:
    .arm
    push     {r3, r4, r5, lr}         @ 020E9E2C 38402de9
    add      r5, sp, #0x10            @ 020E9E30 10508de2
    mov      r0, r5                   @ 020E9E34 0500a0e1
    mov      r4, #0                   @ 020E9E38 0040a0e3
    bl       text_next_char           @ 020E9E3C fb12fdeb
    cmp      r0, #0                   @ 020E9E40 000050e3
    beq      loc_020E9E60             @ 020E9E44 0500000a
loc_020E9E48:
    cmp      r0, #0xa                 @ 020E9E48 0a0050e3
    mov      r0, r5                   @ 020E9E4C 0500a0e1
    addeq    r4, r4, #1               @ 020E9E50 01408402
    bl       text_next_char           @ 020E9E54 f512fdeb
    cmp      r0, #0                   @ 020E9E58 000050e3
    bne      loc_020E9E48             @ 020E9E5C f9ffff1a
loc_020E9E60:
    add      r0, r4, #1               @ 020E9E60 010084e2
    pop      {r3, r4, r5, lr}         @ 020E9E64 3840bde8
    add      sp, sp, #0x10            @ 020E9E68 10d08de2
    bx       lr                       @ 020E9E6C 1eff2fe1
    .word    0xE92D000F          @ 020E9E70

@ ======================================================================
@ sub_020E9E74  [arm]  addr=0x020E9E74 size=0x154  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, text_next_char, mi_cpu_fill8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E9E74:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020E9E74 f84f2de9
    ldr      r1, [pc, #0x144]         @ 020E9E78 44119fe5
    lsl      r5, r2, #1               @ 020E9E7C 8250a0e1
    mov      sl, r0                   @ 020E9E80 00a0a0e1
    ldr      r0, [r1]                 @ 020E9E84 000091e5
    mov      r1, r5                   @ 020E9E88 0510a0e1
    mov      r2, #4                   @ 020E9E8C 0420a0e3
    str      r3, [sp]                 @ 020E9E90 00308de5
    bl       heap_alloc               @ 020E9E94 0cfafceb
    movs     r7, r0                   @ 020E9E98 0070b0e1
    beq      loc_020E9EA4             @ 020E9E9C 0000000a
    bl       alloc_count_inc          @ 020E9EA0 9c40feeb
loc_020E9EA4:
    mov      r8, #0                   @ 020E9EA4 0080a0e3
    add      r0, sp, #0x2c            @ 020E9EA8 2c008de2
    mov      r6, r8                   @ 020E9EAC 0860a0e1
    bl       text_next_char           @ 020E9EB0 de12fdeb
    mov      sb, r0                   @ 020E9EB4 0090a0e1
    mov      r0, r7                   @ 020E9EB8 0700a0e1
    mov      r1, r8                   @ 020E9EBC 0810a0e1
    mov      r2, r5                   @ 020E9EC0 0520a0e1
    bl       mi_cpu_fill8             @ 020E9EC4 2f78fceb
    cmp      sb, #0                   @ 020E9EC8 000059e3
    .thumb
loc_020E9ECC:
    movs     r6, r4                   @ 020E9ECC 2600
    lsrs     r0, r0, #8               @ 020E9ECE 000a
    ands     r1, r0                   @ 020E9ED0 0140
    b        loc_020EA360             @ 020E9ED2 45e2
    .word    0xE1A0B008          @ 020E9ED4
    .word    0xE359000A          @ 020E9ED8
    .word    0x1A00000A          @ 020E9EDC
    .word    0xE1A0000A          @ 020E9EE0
    .word    0xE1A01006          @ 020E9EE4
    .word    0xE1A02007          @ 020E9EE8
    .word    0xEBFEEDAC          @ 020E9EEC
    .word    0xE1A00007          @ 020E9EF0
    .word    0xE1A0100B          @ 020E9EF4
    .word    0xE1A02005          @ 020E9EF8
    .word    0xEBFC7821          @ 020E9EFC
    .word    0xE1A0800B          @ 020E9F00
    .word    0xE2866001          @ 020E9F04
    .word    0xEA000013          @ 020E9F08
    .word    0xE2190CFF          @ 020E9F0C
    .word    0x0A00000F          @ 020E9F10
    .word    0xE1A00440          @ 020E9F14
    .word    0xE7C70008          @ 020E9F18
    .word    0xE2888001          @ 020E9F1C
    .word    0xE1580004          @ 020E9F20
    .word    0x3A00000A          @ 020E9F24
    .word    0xE3570000          @ 020E9F28
    .hword   0x0000              @ 020E9F2C
loc_020E9F2E:
    lsrs     r0, r0, #8               @ 020E9F2E 000a
    eors     r6, r7                   @ 020E9F30 7e40
    .hword   0xEBFE              @ 020E9F32
    .word    0xE59F0088          @ 020E9F34
    .word    0xE1A01007          @ 020E9F38
    .word    0xE5900000          @ 020E9F3C
    .word    0xEBFCF9ED          @ 020E9F40
    .word    0xE3A00000          @ 020E9F44
    .word    0xE8BD4FF8          @ 020E9F48
    .word    0xE28DD010          @ 020E9F4C
    .word    0xE12FFF1E          @ 020E9F50
    .word    0xE7C79008          @ 020E9F54
    .word    0xE2888001          @ 020E9F58
    .word    0xE28D002C          @ 020E9F5C
    .word    0xEBFD12B2          @ 020E9F60
    .word    0xE1B09000          @ 020E9F64
    .word    0x1AFFFFDA          @ 020E9F68
    .word    0xE1D700D0          @ 020E9F6C
    .word    0xE3500000          @ 020E9F70
    .word    0x0A000004          @ 020E9F74
    .word    0xE1A0000A          @ 020E9F78
    .word    0xE1A01006          @ 020E9F7C
    .word    0xE1A02007          @ 020E9F80
    .word    0xEBFEED86          @ 020E9F84
    .word    0xE2866001          @ 020E9F88
    .word    0xE3570000          @ 020E9F8C
    .word    0x0A000000          @ 020E9F90
    .word    0xEBFE4065          @ 020E9F94
    .word    0xE59F0024          @ 020E9F98
    .word    0xE1A01007          @ 020E9F9C
    .word    0xE5900000          @ 020E9FA0
    .word    0xEBFCF9D4          @ 020E9FA4
    .word    0xE59D0000          @ 020E9FA8
    .word    0xE1560000          @ 020E9FAC
    .word    0x03A00001          @ 020E9FB0
    .word    0x13A00000          @ 020E9FB4
    .word    0xE8BD4FF8          @ 020E9FB8
    .word    0xE28DD010          @ 020E9FBC
    .word    0xE12FFF1E          @ 020E9FC0
    .word    0x02173614          @ 020E9FC4

@ ======================================================================
@ sub_020E9FC8  [arm]  addr=0x020E9FC8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E9FC8:
    .arm
    push     {r0, r1, r2, r3}         @ 020E9FC8 0f002de9

@ ======================================================================
@ sub_020E9FCC  [arm]  addr=0x020E9FCC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E9FF0
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E9FCC:
    .arm
    push     {r3, lr}                 @ 020E9FCC 08402de9
    add      r3, sp, #0x10            @ 020E9FD0 10308de2
    bic      r3, r3, #3               @ 020E9FD4 0330c3e3
    ldr      r2, [sp, #0x10]          @ 020E9FD8 10209de5
    add      r3, r3, #4               @ 020E9FDC 043083e2
    bl       sub_020E9FF0             @ 020E9FE0 020000eb
    pop      {r3, lr}                 @ 020E9FE4 0840bde8
    add      sp, sp, #0x10            @ 020E9FE8 10d08de2
    bx       lr                       @ 020E9FEC 1eff2fe1

@ ======================================================================
@ sub_020E9FF0  [arm]  addr=0x020E9FF0 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, sub_0201B818, sub_020E9B74, alloc_count_dec, heap_free
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E9FF0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020E9FF0 f0412de9
    ldr      ip, [pc, #0x74]          @ 020E9FF4 74c09fe5
    mov      r8, r0                   @ 020E9FF8 0080a0e1
    ldr      r0, [ip]                 @ 020E9FFC 00009ce5
    mov      r6, r2                   @ 020EA000 0260a0e1
    mvn      r2, #3                   @ 020EA004 0320e0e3
    mov      r7, r1                   @ 020EA008 0170a0e1
    mov      r4, r3                   @ 020EA00C 0340a0e1
    bl       heap_alloc               @ 020EA010 adf9fceb
    movs     r5, r0                   @ 020EA014 0050b0e1
    beq      loc_020EA020             @ 020EA018 0000000a
    bl       alloc_count_inc          @ 020EA01C 3d40feeb
loc_020EA020:
    mov      r0, r5                   @ 020EA020 0500a0e1
    mov      r1, r7                   @ 020EA024 0710a0e1
    mov      r2, r6                   @ 020EA028 0620a0e1
    mov      r3, r4                   @ 020EA02C 0430a0e1
    bl       sub_0201B818             @ 020EA030 f8c5fceb
    mov      r1, r5                   @ 020EA034 0510a0e1
    mov      r2, r8                   @ 020EA038 0820a0e1
    mov      r3, r7                   @ 020EA03C 0730a0e1
    mov      r0, #1                   @ 020EA040 0100a0e3
    bl       sub_020E9B74             @ 020EA044 cafeffeb
    mov      r4, r0                   @ 020EA048 0040a0e1
    cmp      r5, #0                   @ 020EA04C 000055e3
    beq      loc_020EA058             @ 020EA050 0000000a
    bl       alloc_count_dec          @ 020EA054 3540feeb
loc_020EA058:
    ldr      r0, [pc, #0x10]          @ 020EA058 10009fe5
    mov      r1, r5                   @ 020EA05C 0510a0e1
    ldr      r0, [r0]                 @ 020EA060 000090e5
    bl       heap_free                @ 020EA064 a4f9fceb
    mov      r0, r4                   @ 020EA068 0400a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020EA06C f081bde8
    .word    0x02173614          @ 020EA070

@ ======================================================================
@ sub_020EA074  [arm]  addr=0x020EA074 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, mi_cpu_fill8, msg_expand_escapes
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA074:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020EA074 f8402de9
    mov      r6, r1                   @ 020EA078 0160a0e1
    mov      r7, r0                   @ 020EA07C 0070a0e1
    ldr      r0, [pc, #0x4c]          @ 020EA080 4c009fe5
    cmp      r6, #1                   @ 020EA084 010056e3
    movlt    r6, #2                   @ 020EA088 0260a0b3
    lsl      r5, r6, #1               @ 020EA08C 8650a0e1
    ldr      r0, [r0]                 @ 020EA090 000090e5
    mov      r1, r5                   @ 020EA094 0510a0e1
    mov      r2, #4                   @ 020EA098 0420a0e3
    bl       heap_alloc               @ 020EA09C 8af9fceb
    movs     r4, r0                   @ 020EA0A0 0040b0e1
    beq      loc_020EA0AC             @ 020EA0A4 0000000a
    bl       alloc_count_inc          @ 020EA0A8 1a40feeb
loc_020EA0AC:
    mov      r0, r4                   @ 020EA0AC 0400a0e1
    mov      r2, r5                   @ 020EA0B0 0520a0e1
    mov      r1, #0                   @ 020EA0B4 0010a0e3
    bl       mi_cpu_fill8             @ 020EA0B8 b277fceb
    mov      r0, r7                   @ 020EA0BC 0700a0e1
    mov      r1, r4                   @ 020EA0C0 0410a0e1
    sub      r2, r6, #1               @ 020EA0C4 012046e2
    bl       msg_expand_escapes       @ 020EA0C8 1ceafeeb
    mov      r0, r4                   @ 020EA0CC 0400a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020EA0D0 f880bde8
    .word    0x02173614          @ 020EA0D4

@ ======================================================================
@ sub_020EA0D8  [arm]  addr=0x020EA0D8 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA0D8:
    .arm
    push     {r4, lr}                 @ 020EA0D8 10402de9
    movs     r4, r0                   @ 020EA0DC 0040b0e1
    beq      loc_020EA0E8             @ 020EA0E0 0000000a
    bl       alloc_count_dec          @ 020EA0E4 1140feeb
loc_020EA0E8:
    ldr      r0, [pc, #0x10]          @ 020EA0E8 10009fe5
    mov      r1, r4                   @ 020EA0EC 0410a0e1
    ldr      r0, [r0]                 @ 020EA0F0 000090e5
    bl       heap_free                @ 020EA0F4 80f9fceb
    mov      r0, #1                   @ 020EA0F8 0100a0e3
    pop      {r4, pc}                 @ 020EA0FC 1080bde8
    .word    0x02173614          @ 020EA100

@ ======================================================================
@ sub_020EA104  [arm]  addr=0x020EA104 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create
@   - Called from 3 known site(s)
@ ======================================================================
sub_020EA104:
    .arm
    push     {r4, r5, r6, lr}         @ 020EA104 70402de9
    ldr      r5, [pc, #0x84]          @ 020EA108 84509fe5
    mov      r2, r0                   @ 020EA10C 0020a0e1
    ldr      r0, [r5]                 @ 020EA110 000095e5
    mov      r4, r1                   @ 020EA114 0140a0e1
    cmp      r0, #0                   @ 020EA118 000050e3
    popne    {r4, r5, r6, pc}         @ 020EA11C 7080bd18
    ldr      r0, [pc, #0x70]          @ 020EA120 70009fe5 | func pointer
    mov      r1, r2                   @ 020EA124 0210a0e1
    bl       task_create              @ 020EA128 bf3bfeeb
    ldr      r2, [pc, #0x68]          @ 020EA12C 68209fe5 | func pointer
    .thumb
loc_020EA130:
    movs     r0, r0                   @ 020EA130 0000
    b        loc_020E9C40             @ 020EA132 85e5
    .word    0xE5802010          @ 020EA134
    .word    0xE59F1060          @ 020EA138
    .word    0xE3A02004          @ 020EA13C
    .word    0xE5910000          @ 020EA140
    .word    0xE3A01094          @ 020EA144
    .word    0xEBFCF95F          @ 020EA148
    .word    0xE1B06000          @ 020EA14C
    .word    0x0A000000          @ 020EA150
    .word    0xEBFE3FEF          @ 020EA154
    .word    0xE59F5034          @ 020EA158
    .word    0xE3A01000          @ 020EA15C
    .word    0xE5950000          @ 020EA160
    .word    0xE3A02094          @ 020EA164
    .word    0xE580601C          @ 020EA168
    .word    0xE5950000          @ 020EA16C
    .word    0xE590001C          @ 020EA170
    .word    0xEBFC7783          @ 020EA174
    .word    0xE5951000          @ 020EA178
    .word    0xE1A00004          @ 020EA17C
    .word    0xE591101C          @ 020EA180
    .word    0xE3A02018          @ 020EA184
    .word    0xEBFC77DC          @ 020EA188
    .word    0xEB00003B          @ 020EA18C
    .word    0xE8BD8070          @ 020EA190

@ ======================================================================
@ sub_020EA194  [thumb]  addr=0x020EA194 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EA194:
    .thumb
    push     {r4, r5, lr}             @ 020EA194 30b5
    lsls     r3, r4, #8               @ 020EA196 2302
loc_020EA198:
    adr      r3, #0x200               @ 020EA198 80a3
    lsls     r6, r1, #8               @ 020EA19A 0e02
    adr      r2, #0x320               @ 020EA19C c8a2
    lsls     r6, r1, #8               @ 020EA19E 0e02
    adds     r6, #0x14                @ 020EA1A0 1436
    lsls     r7, r2, #8               @ 020EA1A2 1702

@ ======================================================================
@ thunk_020EA1A4  [thumb]  addr=0x020EA1A4 size=0x1C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 4 known site(s)
@ ======================================================================
thunk_020EA1A4:
    .thumb
    ands     r0, r1                   @ 020EA1A4 0840
    stmdb    sp!, {r4}                @ 020EA1A6 2de91000
    b        loc_020E9CEC             @ 020EA1AA 9fe5
    .word    0xE5900000          @ 020EA1AC
    .word    0xE3500000          @ 020EA1B0
    .word    0x08BD8008          @ 020EA1B4
    .word    0xEBFE3BD6          @ 020EA1B8
    .word    0xE8BD8008          @ 020EA1BC

@ ======================================================================
@ sub_020EA1C0  [thumb]  addr=0x020EA1C0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EA1C0:
    .thumb
    push     {r4, r5, lr}             @ 020EA1C0 30b5
    lsls     r3, r4, #8               @ 020EA1C2 2302

@ ======================================================================
@ thunk_020EA1C4  [thumb]  addr=0x020EA1C4 size=0x18  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 8 known site(s)
@ ======================================================================
thunk_020EA1C4:
    .thumb
    asrs     r0, r2, #0x20            @ 020EA1C4 1010
    b        loc_020E9D08             @ 020EA1C6 9fe5
    .word    0xE5911000          @ 020EA1C8
    .word    0xE3510000          @ 020EA1CC
    .word    0x1591101C          @ 020EA1D0
    .word    0x11C109B0          @ 020EA1D4
    .word    0xE12FFF1E          @ 020EA1D8

@ ======================================================================
@ sub_020EA1DC  [thumb]  addr=0x020EA1DC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EA1DC:
    .thumb
    push     {r4, r5, lr}             @ 020EA1DC 30b5
    lsls     r3, r4, #8               @ 020EA1DE 2302

@ ======================================================================
@ thunk_020EA1E0  [thumb]  addr=0x020EA1E0 size=0x6C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020EA1E0:
    .thumb
    ands     r0, r2                   @ 020EA1E0 1040
    .hword   0xE92D              @ 020EA1E2
    .word    0xE24DD008          @ 020EA1E4
    .word    0xE59F405C          @ 020EA1E8
    .word    0xE1A01000          @ 020EA1EC
    .word    0xE5940000          @ 020EA1F0
    .word    0xE590001C          @ 020EA1F4
    .word    0xE2800070          @ 020EA1F8
    .word    0xEBFCC28E          @ 020EA1FC
    .word    0xE5940000          @ 020EA200
    .word    0xE590001C          @ 020EA204
    .word    0xE2800020          @ 020EA208
    .word    0xEBFE7C2F          @ 020EA20C
    .word    0xE3A01000          @ 020EA210
    .word    0xE5942000          @ 020EA214
    .word    0xE3E00000          @ 020EA218
loc_020EA21C:
    ands     r4, r3                   @ 020EA21C 1c40
    b        loc_020E9D46             @ 020EA21E 92e5
    .word    0xE1A02001          @ 020EA220
    .word    0xE1A03001          @ 020EA224
    .word    0xE58D0000          @ 020EA228
    .word    0xE2840070          @ 020EA22C
    .word    0xE58D0004          @ 020EA230
    .word    0xE2840020          @ 020EA234
    .word    0xEBFE7C0F          @ 020EA238
    .word    0xE2840020          @ 020EA23C
    .word    0xEBFE7C17          @ 020EA240
    .word    0xE28DD008          @ 020EA244
    .word    0xE8BD8010          @ 020EA248

@ ======================================================================
@ sub_020EA24C  [thumb]  addr=0x020EA24C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EA24C:
    .thumb
    push     {r4, r5, lr}             @ 020EA24C 30b5
    lsls     r3, r4, #8               @ 020EA24E 2302

@ ======================================================================
@ thunk_020EA250  [thumb]  addr=0x020EA250 size=0x2C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 5 known site(s)
@ ======================================================================
thunk_020EA250:
    .thumb
    movs     r4, r4                   @ 020EA250 2400
    b        loc_020E9D94             @ 020EA252 9fe5
    .word    0xE5900000          @ 020EA254
    .word    0xE590001C          @ 020EA258
    .hword   0x08FA              @ 020EA25C
loc_020EA25E:
    b        loc_020EA602             @ 020EA25E d0e1
    .word    0xE3100001          @ 020EA260
    .word    0x13A00001          @ 020EA264
    .word    0x112FFF1E          @ 020EA268
    .word    0xE3100002          @ 020EA26C
    .word    0x13A00002          @ 020EA270
    .word    0x03A00000          @ 020EA274
    .word    0xE12FFF1E          @ 020EA278

@ ======================================================================
@ sub_020EA27C  [thumb]  addr=0x020EA27C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EA27C:
    .thumb
    push     {r4, r5, lr}             @ 020EA27C 30b5
    lsls     r3, r4, #8               @ 020EA27E 2302

@ ======================================================================
@ thunk_020EA280  [thumb]  addr=0x020EA280 size=0x44  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020EA280:
    .thumb
    ands     r0, r7                   @ 020EA280 3840
    push.w   {ip, lr}                 @ 020EA282 2de90050
    b        loc_020EA9CA             @ 020EA286 a0e3
    .word    0xE1A00005          @ 020EA288
    .word    0xEBFE7AA6          @ 020EA28C
    .word    0xE59F402C          @ 020EA290
    .word    0xE1A00005          @ 020EA294
    .word    0xE5942000          @ 020EA298
    .word    0xE3A01001          @ 020EA29C
    .word    0xE592201C          @ 020EA2A0
    .word    0xE2822018          @ 020EA2A4
    .word    0xEBFF8135          @ 020EA2A8
    .word    0xE5940000          @ 020EA2AC
    .word    0xE590001C          @ 020EA2B0
    .word    0xE5901014          @ 020EA2B4
    .word    0xE2800070          @ 020EA2B8
    .word    0xEBFCC25E          @ 020EA2BC
    .word    0xE8BD8038          @ 020EA2C0

@ ======================================================================
@ sub_020EA2C4  [thumb]  addr=0x020EA2C4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EA2C4:
    .thumb
    push     {r4, r5, lr}             @ 020EA2C4 30b5
    lsls     r3, r4, #8               @ 020EA2C6 2302

@ ======================================================================
@ sub_020EA2C8  [thumb]  addr=0x020EA2C8 size=0xB8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EA2C8:
    .thumb
    ands     r0, r6                   @ 020EA2C8 3040
    .hword   0xE92D              @ 020EA2CA
    .word    0xE24DD00C          @ 020EA2CC
    .word    0xE59F50A0          @ 020EA2D0
    .word    0xE3A04000          @ 020EA2D4
    .word    0xE5951000          @ 020EA2D8
    .word    0xE1A00004          @ 020EA2DC
    .word    0xE591201C          @ 020EA2E0
    .word    0xE3A01001          @ 020EA2E4
    .word    0xE2822018          @ 020EA2E8
    .word    0xEBFF8165          @ 020EA2EC
    .word    0xE5950000          @ 020EA2F0
    .word    0xE590001C          @ 020EA2F4
    .word    0xE2800020          @ 020EA2F8
    .word    0xEBFE7BF3          @ 020EA2FC
    .word    0xE5950000          @ 020EA300
    .word    0xE590001C          @ 020EA304
    .word    0xE2800020          @ 020EA308
    .word    0xEBFE7BC1          @ 020EA30C
    .word    0xE1A00004          @ 020EA310
    .word    0xEBFE7AA2          @ 020EA314
    .word    0xE5950000          @ 020EA318
    .word    0xE3A01020          @ 020EA31C
    .word    0xE590301C          @ 020EA320
    .word    0xE3A00004          @ 020EA324
    .word    0xE58D1000          @ 020EA328
    .word    0xE98D0011          @ 020EA32C
    .word    0xE8930003          @ 020EA330
    .word    0xE1D331F0          @ 020EA334
    .hword   0x2004              @ 020EA338
loc_020EA33A:
    b        loc_020EA67E             @ 020EA33A a0e1
    .word    0xEBFE4C6C          @ 020EA33C
    .word    0xE5950000          @ 020EA340
    .word    0xE590401C          @ 020EA344
    .word    0xE3540000          @ 020EA348
    .word    0x0A000000          @ 020EA34C
    .word    0xEBFE3F76          @ 020EA350
    .word    0xE59F0020          @ 020EA354
    .word    0xE1A01004          @ 020EA358
    .word    0xE5900000          @ 020EA35C
loc_020EA360:
    .word    0xEBFCF8E5          @ 020EA360
    .word    0xE59F000C          @ 020EA364
    .word    0xE3A01000          @ 020EA368
    .word    0xE5801000          @ 020EA36C
    .word    0xE28DD00C          @ 020EA370
    .hword   0x8030              @ 020EA374
loc_020EA376:
    pop.w    {r4, r5, r8, sl, ip, sp, pc} @ 020EA376 bde830b5
    lsls     r3, r4, #8               @ 020EA37A 2302
    adds     r6, #0x14                @ 020EA37C 1436
    lsls     r7, r2, #8               @ 020EA37E 1702

@ ======================================================================
@ sub_020EA380  [thumb]  addr=0x020EA380 size=0x3C8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EA380:
    .thumb
    rors     r0, r7                   @ 020EA380 f841
    .hword   0xE92D              @ 020EA382
    .word    0xE24DD084          @ 020EA384
    .word    0xE59F53B8          @ 020EA388
    .word    0xE59F43B8          @ 020EA38C
    .word    0xE28D3018          @ 020EA390
    .word    0xE3A02006          @ 020EA394
    .word    0xE1D400B2          @ 020EA398
    .word    0xE0D410B4          @ 020EA39C
    .hword   0x2001              @ 020EA3A0
loc_020EA3A2:
    b        loc_020EA84A             @ 020EA3A2 52e2
    .word    0xE1C300B2          @ 020EA3A4
    .word    0xE0C310B4          @ 020EA3A8
    .word    0x1AFFFFF9          @ 020EA3AC
    .word    0xE5952000          @ 020EA3B0
    .word    0xE3A04000          @ 020EA3B4
    .word    0xE592101C          @ 020EA3B8
    .word    0xE1A08004          @ 020EA3BC
    .word    0xE1D108F8          @ 020EA3C0
    .word    0xE3500000          @ 020EA3C4
    .word    0x1A000088          @ 020EA3C8
    .word    0xE3A00004          @ 020EA3CC
    .word    0xE3A07001          @ 020EA3D0
    .word    0xE3A0101E          @ 020EA3D4
    .word    0xE1CD41B0          @ 020EA3D8
    .word    0xE1CD41B2          @ 020EA3DC
    .word    0xE1CD01B6          @ 020EA3E0
    .word    0xE3A0606C          @ 020EA3E4
    .word    0xE1CD70BC          @ 020EA3E8
    .word    0xE1CD11B4          @ 020EA3EC
    .word    0xE592101C          @ 020EA3F0
    .hword   0x0006              @ 020EA3F4
loc_020EA3F6:
    b        loc_020EA73A             @ 020EA3F6 a0e1
    .word    0xE1D111F0          @ 020EA3F8
    .hword   0x10BE              @ 020EA3FC
loc_020EA3FE:
    b        loc_020EA79C             @ 020EA3FE cde1
    .word    0xEBFE7748          @ 020EA400
    .word    0xE5950000          @ 020EA404
    .word    0xE28D1010          @ 020EA408
    .word    0xE590801C          @ 020EA40C
    .word    0xE28D000C          @ 020EA410
    .word    0xE1D830F8          @ 020EA414
    .word    0xE1A02006          @ 020EA418
    .word    0xE20330FF          @ 020EA41C
    .word    0xE58D3000          @ 020EA420
    .word    0xE58D1004          @ 020EA424
    .word    0xE58D0008          @ 020EA428
    .word    0xE1D830FE          @ 020EA42C
    .word    0xE8980003          @ 020EA430
    .word    0xEBFE7583          @ 020EA434
    .word    0xE1A00006          @ 020EA438
    .word    0xEBFE776E          @ 020EA43C
    .word    0xE5950000          @ 020EA440
    .word    0xE246606D          @ 020EA444
    .word    0xE590101C          @ 020EA448
    .word    0xE3A0C00C          @ 020EA44C
    .word    0xE5911000          @ 020EA450
    .word    0xE3A0200A          @ 020EA454
    .word    0xE58D1054          @ 020EA458
    .word    0xE590301C          @ 020EA45C
    .word    0xE5938004          @ 020EA460
    .word    0xE28D1054          @ 020EA464
    .word    0xE58D405C          @ 020EA468
    .word    0xE58D6060          @ 020EA46C
    .word    0xE58D8058          @ 020EA470
    .word    0xE1D380F8          @ 020EA474
    .word    0xE20880FF          @ 020EA478
    .word    0xE58D7068          @ 020EA47C
    .word    0xE58DC06C          @ 020EA480
    .word    0xE58D8064          @ 020EA484
    .word    0xE1D380FE          @ 020EA488
    .word    0xE1CD27B4          @ 020EA48C
    .word    0xE2882016          @ 020EA490
    .word    0xE3A0C00B          @ 020EA494
    .word    0xE1CDC7B8          @ 020EA498
    .word    0xE3A03002          @ 020EA49C
    .word    0xE3A0C00C          @ 020EA4A0
    .word    0xE1CD37B6          @ 020EA4A4
    .word    0xE58D2070          @ 020EA4A8
    .word    0xE590201C          @ 020EA4AC
    .word    0xE1D221F0          @ 020EA4B0
    .word    0xE2822001          @ 020EA4B4
    .word    0xE1CD37BC          @ 020EA4B8
    .word    0xE1CD27BA          @ 020EA4BC
    .word    0xE590001C          @ 020EA4C0
    .word    0xE2800020          @ 020EA4C4
    .word    0xEBFE7A63          @ 020EA4C8
    .word    0xE5950000          @ 020EA4CC
    .hword   0x1004              @ 020EA4D0
loc_020EA4D2:
    b        loc_020EA816             @ 020EA4D2 a0e1
    .word    0xE590801C          @ 020EA4D4
    .word    0xE1A02004          @ 020EA4D8
    .word    0xE58D6000          @ 020EA4DC
    .word    0xE2880070          @ 020EA4E0
    .word    0xE58D0004          @ 020EA4E4
    .word    0xE2880020          @ 020EA4E8
    .word    0xE1A03004          @ 020EA4EC
    .word    0xEBFE7B61          @ 020EA4F0
    .word    0xE2880020          @ 020EA4F4
    .word    0xEBFE7B69          @ 020EA4F8
    .word    0xE5950000          @ 020EA4FC
    .word    0xE3A01061          @ 020EA500
    .word    0xE590001C          @ 020EA504
    .word    0xE3A08000          @ 020EA508
    .word    0xE5900000          @ 020EA50C
    .word    0xE3A060BA          @ 020EA510
    .word    0xE3500001          @ 020EA514
    .word    0xE3A00020          @ 020EA518
    .word    0xE58D1030          @ 020EA51C
    .word    0xE5CD0048          @ 020EA520
    .word    0xE5950000          @ 020EA524
    .word    0x01A04007          @ 020EA528
    .word    0xE590201C          @ 020EA52C
    .word    0xE3A0104E          @ 020EA530
    .word    0xE1D220FC          @ 020EA534
    .word    0xE28D7030          @ 020EA538
    .word    0xE58D1034          @ 020EA53C
    .word    0xE5CD2049          @ 020EA540
    .word    0xE590201C          @ 020EA544
    .word    0xE1A01006          @ 020EA548
    .word    0xE1D231F0          @ 020EA54C
    .word    0xE1A02004          @ 020EA550
    .word    0xE1A03183          @ 020EA554
    .word    0xE2833010          @ 020EA558
    .word    0xE58D3038          @ 020EA55C
    .word    0xE590001C          @ 020EA560
    .word    0xE58D8000          @ 020EA564
    .word    0xE58D7004          @ 020EA568
    .word    0xE1D030FA          @ 020EA56C
    .word    0xE2800018          @ 020EA570
    .word    0xE20330FF          @ 020EA574
    .word    0xEBFF8095          @ 020EA578
    .word    0xE3A000B2          @ 020EA57C
    .word    0xE58D0034          @ 020EA580
    .word    0xE5953000          @ 020EA584
    .word    0xE1A01006          @ 020EA588
    .word    0xE593001C          @ 020EA58C
    .word    0xE1A02004          @ 020EA590
    .word    0xE1D001F0          @ 020EA594
    .word    0xE1A00180          @ 020EA598
    .word    0xE2800010          @ 020EA59C
    .word    0xE58D0038          @ 020EA5A0
    .word    0xE593001C          @ 020EA5A4
    .word    0xE58D8000          @ 020EA5A8
    .word    0xE58D7004          @ 020EA5AC
    .word    0xE1D030FA          @ 020EA5B0
    .word    0xE280001C          @ 020EA5B4
    .word    0xE20330FF          @ 020EA5B8
    .word    0xEBFF8084          @ 020EA5BC
    .word    0xE5950000          @ 020EA5C0
    .word    0xE3A01001          @ 020EA5C4
    .word    0xE590001C          @ 020EA5C8
    .word    0xE280001C          @ 020EA5CC
    .word    0xEBFF80D6          @ 020EA5D0
    .word    0xE5950000          @ 020EA5D4
    .word    0xE28DD084          @ 020EA5D8
    .word    0xE590101C          @ 020EA5DC
    .word    0xE1D108F8          @ 020EA5E0
    .word    0xE2800001          @ 020EA5E4
    .word    0xE1C108B8          @ 020EA5E8
    .word    0xE8BD81F8          @ 020EA5EC
    .word    0xE3500001          @ 020EA5F0
    .word    0x128DD084          @ 020EA5F4
    .word    0x18BD81F8          @ 020EA5F8
    .word    0xE1C148BA          @ 020EA5FC
    .hword   0x0000              @ 020EA600
loc_020EA602:
    b        loc_020EA130             @ 020EA602 95e5
    .word    0xE1A07004          @ 020EA604
    .word    0xE590001C          @ 020EA608
    .word    0xE1D009F0          @ 020EA60C
    .word    0xE3500000          @ 020EA610
    .word    0x1A000043          @ 020EA614
    .word    0xE3A06001          @ 020EA618
    .word    0xE28D0018          @ 020EA61C
    .word    0xE1A01006          @ 020EA620
    .word    0xEBFF7FA4          @ 020EA624
    .word    0xE2461002          @ 020EA628
    .word    0xE1500001          @ 020EA62C
    .word    0x0A000014          @ 020EA630
    .word    0xE3500000          @ 020EA634
    .word    0x0A000002          @ 020EA638
    .word    0xE3500001          @ 020EA63C
    .word    0x0A000008          @ 020EA640
    .word    0xEA00000F          @ 020EA644
    .word    0xE5951000          @ 020EA648
    .word    0xE2840001          @ 020EA64C
    .word    0xE1A00800          @ 020EA650
    .word    0xE591101C          @ 020EA654
    .word    0xE1A07840          @ 020EA658
    .word    0xE1A08007          @ 020EA65C
    .word    0xE1C168BA          @ 020EA660
    .word    0xEA000007          @ 020EA664
    .word    0xE5951000          @ 020EA668
    .word    0xE2840001          @ 020EA66C
    .word    0xE1A00800          @ 020EA670
    .word    0xE1A07840          @ 020EA674
    .word    0xE591001C          @ 020EA678
    .hword   0x1002              @ 020EA67C
loc_020EA67E:
    b        loc_020EADC2             @ 020EA67E a0e3
    .word    0xE1A04007          @ 020EA680
    .word    0xE1C018BA          @ 020EA684
    .word    0xE3570000          @ 020EA688
    .word    0x1A000014          @ 020EA68C
    .word    0xEBFE3F4A          @ 020EA690
    .word    0xE3100C02          @ 020EA694
    .word    0x0A000007          @ 020EA698
    .word    0xE5951000          @ 020EA69C
    .word    0xE2880001          @ 020EA6A0
    .word    0xE591101C          @ 020EA6A4
    .word    0xE1A00800          @ 020EA6A8
    .word    0xE3A02001          @ 020EA6AC
    .word    0xE1C128BA          @ 020EA6B0
    .word    0xE1A08840          @ 020EA6B4
    .word    0xEA000009          @ 020EA6B8
    .word    0xEBFE3F3F          @ 020EA6BC
    .word    0xE3100C01          @ 020EA6C0
    .word    0x0A000006          @ 020EA6C4
    .word    0xE5951000          @ 020EA6C8
    .word    0xE2840001          @ 020EA6CC
    .word    0xE591101C          @ 020EA6D0
    .word    0xE1A00800          @ 020EA6D4
    .word    0xE3A02002          @ 020EA6D8
    .word    0xE1C128BA          @ 020EA6DC
    .word    0xE1A04840          @ 020EA6E0
    .word    0xE3580000          @ 020EA6E4
    .word    0x0A000005          @ 020EA6E8
    .word    0xE5950000          @ 020EA6EC
    .word    0xE590001C          @ 020EA6F0
    .word    0xE1D008FC          @ 020EA6F4
    .word    0xE3500000          @ 020EA6F8
    .word    0x1A000000          @ 020EA6FC
    .word    0xEA000006          @ 020EA700
    .word    0xE3540000          @ 020EA704
    .word    0x0A000006          @ 020EA708
    .word    0xE5950000          @ 020EA70C
    .word    0xE590001C          @ 020EA710
    .word    0xE1D008FE          @ 020EA714
    .word    0xE3500000          @ 020EA718
    .word    0x1A000001          @ 020EA71C
    .word    0xE3A00008          @ 020EA720
    .word    0xEBFE86AA          @ 020EA724
    .word    0xE5950000          @ 020EA728
    .word    0xE590001C          @ 020EA72C
    .word    0xE1C088BC          @ 020EA730
    .word    0xE5950000          @ 020EA734
    .hword   0x001C              @ 020EA738
loc_020EA73A:
    b        loc_020EA25E             @ 020EA73A 90e5
    .word    0xE1C048BE          @ 020EA73C
    .word    0xE28DD084          @ 020EA740
    .word    0xE8BD81F8          @ 020EA744

@ ======================================================================
@ sub_020EA748  [thumb]  addr=0x020EA748 size=0x8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EA748:
    .thumb
    push     {r4, r5, lr}             @ 020EA748 30b5
    lsls     r3, r4, #8               @ 020EA74A 2302
    ldr      r2, [pc, #0x10]          @ 020EA74C 044a
    lsls     r4, r2, #8               @ 020EA74E 1402

@ ======================================================================
@ sub_020EA750  [arm]  addr=0x020EA750 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB2D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA750:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020EA750 f0472de9
    mov      r6, #0                   @ 020EA754 0060a0e3
    mov      r7, r0                   @ 020EA758 0070a0e1
    str      r6, [r7]                 @ 020EA75C 006087e5
    mov      r4, r6                   @ 020EA760 0640a0e1
    mov      sb, r6                   @ 020EA764 0690a0e1
    mov      r8, r6                   @ 020EA768 0680a0e1
    mov      sl, r6                   @ 020EA76C 06a0a0e1
    mov      r5, r6                   @ 020EA770 0650a0e1
    bl       sub_020EB2D0             @ 020EA774 d50200eb
    mvn      r0, #0                   @ 020EA778 0000e0e3

@ ======================================================================
@ sub_020EA77C  [arm]  addr=0x020EA77C size=0x10  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA77C:
    .arm
    mov      r1, #0xd0                @ 020EA77C d010a0e3
    mla      r1, r6, r1, r7           @ 020EA780 967121e0
    mov      r3, r5                   @ 020EA784 0530a0e1
    str      r5, [r1, #4]             @ 020EA788 045081e5

@ ======================================================================
@ sub_020EA78C  [arm]  addr=0x020EA78C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EA78C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA78C:
    .arm
    add      r2, r1, r3, lsl #3       @ 020EA78C 832181e0
    str      r4, [r2, #0x1c]          @ 020EA790 1c4082e5
    add      r3, r3, #1               @ 020EA794 013083e2
    str      r4, [r2, #0x20]          @ 020EA798 204082e5
loc_020EA79C:
    cmp      r3, #8                   @ 020EA79C 080053e3
    blt      sub_020EA78C             @ 020EA7A0 f9ffffba
    mov      ip, r4                   @ 020EA7A4 04c0a0e1
    mov      r2, #0xc                 @ 020EA7A8 0c20a0e3

@ ======================================================================
@ sub_020EA7AC  [arm]  addr=0x020EA7AC size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EA7AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA7AC:
    .arm
    mla      r3, ip, r2, r1           @ 020EA7AC 9c1223e0
    add      ip, ip, #1               @ 020EA7B0 01c08ce2
    strh     r0, [r3, #0x5e]          @ 020EA7B4 be05c3e1
    cmp      ip, #6                   @ 020EA7B8 06005ce3
    blt      sub_020EA7AC             @ 020EA7BC faffffba
    mov      r3, sl                   @ 020EA7C0 0a30a0e1
    strb     r0, [r1, #0xa4]          @ 020EA7C4 a400c1e5

@ ======================================================================
@ sub_020EA7C8  [arm]  addr=0x020EA7C8 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EA7C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA7C8:
    .arm
    add      r2, r1, r3               @ 020EA7C8 032081e0
    add      r3, r3, #1               @ 020EA7CC 013083e2
    strb     sb, [r2, #0xa6]          @ 020EA7D0 a690c2e5
    cmp      r3, #9                   @ 020EA7D4 090053e3
    blt      sub_020EA7C8             @ 020EA7D8 faffffba
    mov      r3, sb                   @ 020EA7DC 0930a0e1
    strb     r0, [r1, #0xa5]          @ 020EA7E0 a500c1e5

@ ======================================================================
@ sub_020EA7E4  [arm]  addr=0x020EA7E4 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EA7E4, sub_020EA77C, sub_020EABD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA7E4:
    .arm
    add      r2, r1, r3               @ 020EA7E4 032081e0
    add      r3, r3, #1               @ 020EA7E8 013083e2
    strb     r8, [r2, #0xaf]          @ 020EA7EC af80c2e5
    cmp      r3, #9                   @ 020EA7F0 090053e3
    blt      sub_020EA7E4             @ 020EA7F4 faffffba
    add      r6, r6, #1               @ 020EA7F8 016086e2
    cmp      r6, #4                   @ 020EA7FC 040056e3
    blt      sub_020EA77C             @ 020EA800 ddffffba
    mov      r0, r7                   @ 020EA804 0700a0e1
    bl       sub_020EABD4             @ 020EA808 f10000eb
    mov      r0, #1                   @ 020EA80C 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020EA810 f087bde8
    .hword   0x0000              @ 020EA814
    .thumb
loc_020EA816:
    b        loc_020EA33A             @ 020EA816 90e5
    .word    0xE12FFF1E          @ 020EA818

@ ======================================================================
@ sub_020EA81C  [arm]  addr=0x020EA81C size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EA81C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020EA81C f8402de9
    sub      sp, sp, #0x20            @ 020EA820 20d04de2
    mov      r4, r0                   @ 020EA824 0040a0e1
    ldr      r0, [r4]                 @ 020EA828 000094e5
    cmp      r0, #4                   @ 020EA82C 040050e3
    addge    sp, sp, #0x20            @ 020EA830 20d08da2
    mvnge    r0, #0                   @ 020EA834 0000e0a3
    popge    {r3, r4, r5, r6, r7, pc} @ 020EA838 f880bda8
    mov      r3, #0                   @ 020EA83C 0030a0e3
    mov      r6, r3                   @ 020EA840 0360a0e1
    mov      r0, #0xd0                @ 020EA844 d000a0e3

@ ======================================================================
@ sub_020EA848  [arm]  addr=0x020EA848 size=0xB0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EA848, sub_0201B7F0, sub_020E9B74
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA848:
    .arm
    ldr      r2, [r4]                 @ 020EA848 002094e5
    mla      r1, r2, r0, r4           @ 020EA84C 924021e0
    add      r1, r1, r3, lsl #3       @ 020EA850 831181e0
    str      r6, [r1, #0x1c]          @ 020EA854 1c6081e5
    add      r3, r3, #1               @ 020EA858 013083e2
    str      r6, [r1, #0x20]          @ 020EA85C 206081e5
    cmp      r3, #8                   @ 020EA860 080053e3
    blt      sub_020EA848             @ 020EA864 f7ffffba
    ldr      r1, [r4]                 @ 020EA868 001094e5
    mov      r5, #0xd0                @ 020EA86C d050a0e3
    mla      r0, r1, r5, r4           @ 020EA870 914520e0
    mvn      r3, #0                   @ 020EA874 0030e0e3
    strb     r3, [r0, #0xa4]          @ 020EA878 a430c0e5
    ldr      r1, [r4]                 @ 020EA87C 001094e5
    add      r7, sp, #0               @ 020EA880 00708de2
    mla      r0, r1, r5, r4           @ 020EA884 914520e0
    strb     r3, [r0, #0xa5]          @ 020EA888 a530c0e5
    ldr      r1, [r4]                 @ 020EA88C 001094e5
    ldr      r2, [pc, #0x5c]          @ 020EA890 5c209fe5 | ptr 0x0215AF78
    mla      r0, r1, r5, r4           @ 020EA894 914520e0
    strh     r3, [r0, #0xb8]          @ 020EA898 b83bc0e1
    ldr      r1, [r4]                 @ 020EA89C 001094e5
    mov      r0, r7                   @ 020EA8A0 0700a0e1
    add      r3, r1, #1               @ 020EA8A4 013081e2
    mov      r1, #0x20                @ 020EA8A8 2010a0e3
    bl       sub_0201B7F0             @ 020EA8AC cfc3fceb
    ldr      r0, [r4]                 @ 020EA8B0 000094e5
    add      r1, r4, #8               @ 020EA8B4 081084e2
    mla      r2, r0, r5, r1           @ 020EA8B8 901522e0
    mov      r6, #1                   @ 020EA8BC 0160a0e3
    mov      r0, r6                   @ 020EA8C0 0600a0e1
    mov      r1, r7                   @ 020EA8C4 0710a0e1
    mov      r3, #0x12                @ 020EA8C8 1230a0e3
    bl       sub_020E9B74             @ 020EA8CC a8fcffeb
    .thumb
loc_020EA8D0:
    asrs     r0, r0, #0x20            @ 020EA8D0 0010
    b        loc_020EA3FE             @ 020EA8D2 94e5
    .word    0xE0204591          @ 020EA8D4
    .word    0xE5806004          @ 020EA8D8
    .word    0xE5940000          @ 020EA8DC
    .word    0xE2800001          @ 020EA8E0
    .word    0xE5840000          @ 020EA8E4
    .word    0xE2400001          @ 020EA8E8
    .word    0xE28DD020          @ 020EA8EC
    .word    0xE8BD80F8          @ 020EA8F0
    .word    0x0215AF78          @ 020EA8F4

@ ======================================================================
@ sub_020EA8F8  [arm]  addr=0x020EA8F8 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020EA910, sub_020EA918
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA8F8:
    .arm
    cmp      r1, #0                   @ 020EA8F8 000051e3
    blt      thunk_020EA910           @ 020EA8FC 030000ba
    cmp      r1, #4                   @ 020EA900 040051e3
    ldrle    r2, [r0]                 @ 020EA904 002090d5
    cmple    r1, r2                   @ 020EA908 020051d1
    blt      sub_020EA918             @ 020EA90C 010000ba

@ ======================================================================
@ thunk_020EA910  [arm]  addr=0x020EA910 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020EA910:
    .arm
    mov      r0, #0                   @ 020EA910 0000a0e3
    bx       lr                       @ 020EA914 1eff2fe1

@ ======================================================================
@ sub_020EA918  [arm]  addr=0x020EA918 size=0x10  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA918:
    .arm
    add      r2, r0, #8               @ 020EA918 082080e2
    mov      r0, #0xd0                @ 020EA91C d000a0e3
    mla      r0, r1, r0, r2           @ 020EA920 912020e0
    bx       lr                       @ 020EA924 1eff2fe1

@ ======================================================================
@ sub_020EA928  [arm]  addr=0x020EA928 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EA944, sub_020EA94C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA928:
    .arm
    push     {r4, lr}                 @ 020EA928 10402de9
    cmp      r1, #0                   @ 020EA92C 000051e3
    blt      sub_020EA944             @ 020EA930 030000ba
    cmp      r1, #4                   @ 020EA934 040051e3
    ldrle    ip, [r0]                 @ 020EA938 00c090d5
    cmple    r1, ip                   @ 020EA93C 0c0051d1
    blt      sub_020EA94C             @ 020EA940 010000ba

@ ======================================================================
@ sub_020EA944  [arm]  addr=0x020EA944 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA944:
    .arm
    mov      r0, #0                   @ 020EA944 0000a0e3
    pop      {r4, pc}                 @ 020EA948 1080bde8

@ ======================================================================
@ sub_020EA94C  [arm]  addr=0x020EA94C size=0x10  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA94C:
    .arm
    add      ip, r0, #4               @ 020EA94C 04c080e2
    mov      r0, #0xd0                @ 020EA950 d000a0e3
    mla      lr, r1, r0, ip           @ 020EA954 91c02ee0
    mov      r4, #0                   @ 020EA958 0040a0e3

@ ======================================================================
@ sub_020EA95C  [arm]  addr=0x020EA95C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EA95C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA95C:
    .arm
    add      r1, lr, r4, lsl #3       @ 020EA95C 84118ee0
    ldr      r0, [r1, #0x1c]          @ 020EA960 1c0091e5
    ldr      ip, [r1, #0x18]          @ 020EA964 18c091e5
    cmp      r0, #0                   @ 020EA968 000050e3
    cmpeq    ip, #0                   @ 020EA96C 00005c03
    streq    r2, [r1, #0x18]          @ 020EA970 18208105
    streq    r3, [r1, #0x1c]          @ 020EA974 1c308105
    moveq    r0, #1                   @ 020EA978 0100a003
    popeq    {r4, pc}                 @ 020EA97C 1080bd08
    add      r4, r4, #1               @ 020EA980 014084e2
    cmp      r4, #8                   @ 020EA984 080054e3
    blt      sub_020EA95C             @ 020EA988 f3ffffba
    mov      r0, #0                   @ 020EA98C 0000a0e3
    pop      {r4, pc}                 @ 020EA990 1080bde8

@ ======================================================================
@ sub_020EA994  [arm]  addr=0x020EA994 size=0x148  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EA994:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020EA994 f8432de9
    mov      r5, #0                   @ 020EA998 0050a0e3
    cmp      r1, #0                   @ 020EA99C 000051e3
    ldrlt    r8, [r0]                 @ 020EA9A0 008090b5
    .thumb
    asrs     r5, r0, #0x20            @ 020EA9A4 0510
    cbz      r0, #0x20ea9d2           @ 020EA9A6 a0b1
    movs     r5, r0                   @ 020EA9A8 0500
    rev      r0, r0                   @ 020EA9AA 00ba
    ands     r0, r0                   @ 020EA9AC 0040
    b        loc_020EA4D2             @ 020EA9AE 90e5
    .word    0xE1510004          @ 020EA9B0
    .word    0xB2818001          @ 020EA9B4
    .word    0xBA000001          @ 020EA9B8
    .word    0xE1A00005          @ 020EA9BC
    .word    0xE8BD83F8          @ 020EA9C0
    .word    0xE1510008          @ 020EA9C4
    .hword   0x0021              @ 020EA9C8
loc_020EA9CA:
    add      r2, sp, #0               @ 020EA9CA 00aa
    str      r4, [r0]                 @ 020EA9CC 0460
    b        loc_020EAED2             @ 020EA9CE 80e2
    .word    0xE3A000D0          @ 020EA9D0
    .word    0xE0276091          @ 020EA9D4
    .word    0xE1A09005          @ 020EA9D8
    .word    0xE0874189          @ 020EA9DC
    .word    0xE594C01C          @ 020EA9E0
    .word    0xE594E018          @ 020EA9E4
    .word    0xE153000C          @ 020EA9E8
    .word    0x0152000E          @ 020EA9EC
    .word    0x1A000011          @ 020EA9F0
    .word    0xE3A0E000          @ 020EA9F4
    .word    0xE584E018          @ 020EA9F8
    .word    0xE2895001          @ 020EA9FC
    .word    0xE584E01C          @ 020EAA00
    .word    0xE3550008          @ 020EAA04
    .word    0xAA000009          @ 020EAA08
    .word    0xE087C185          @ 020EAA0C
    .word    0xE28C1018          @ 020EAA10
    .word    0xE28C0010          @ 020EAA14
    .word    0xE891000C          @ 020EAA18
    .word    0xE880000C          @ 020EAA1C
    .word    0xE58CE018          @ 020EAA20
    .word    0xE2855001          @ 020EAA24
    .word    0xE58CE01C          @ 020EAA28
    .word    0xE3550008          @ 020EAA2C
    .word    0xBAFFFFF5          @ 020EAA30
    .word    0xE3A00001          @ 020EAA34
    .word    0xE8BD83F8          @ 020EAA38
    .word    0xE2899001          @ 020EAA3C
    .word    0xE3590008          @ 020EAA40
    .word    0xBAFFFFE4          @ 020EAA44
    .word    0xE2811001          @ 020EAA48
    .word    0xE1510008          @ 020EAA4C
    .word    0xBAFFFFDF          @ 020EAA50
    .word    0xE3A00000          @ 020EAA54
    .word    0xE8BD83F8          @ 020EAA58
    .word    0xE3510000          @ 020EAA5C
    .word    0xBA000003          @ 020EAA60
    .word    0xE3510004          @ 020EAA64
    .word    0xD5903000          @ 020EAA68
    .word    0xD1510003          @ 020EAA6C
    .word    0xBA000002          @ 020EAA70
    .word    0xE3A00000          @ 020EAA74
    .word    0xE1A01000          @ 020EAA78
    .word    0xE12FFF1E          @ 020EAA7C
    .word    0xE2803004          @ 020EAA80
    .word    0xE3A000D0          @ 020EAA84
    .word    0xE0203091          @ 020EAA88
    .word    0xE3520008          @ 020EAA8C
    .word    0x23A00000          @ 020EAA90
    .word    0x21A01000          @ 020EAA94
    .word    0x30801182          @ 020EAA98
    .word    0x35910018          @ 020EAA9C
    .word    0x3591101C          @ 020EAAA0
    .word    0xE12FFF1E          @ 020EAAA4
    .word    0xE3510008          @ 020EAAA8
    .word    0x23A00000          @ 020EAAAC
    .word    0x21A01000          @ 020EAAB0
    .word    0x30801181          @ 020EAAB4
    .word    0x35910018          @ 020EAAB8
    .word    0x3591101C          @ 020EAABC
    .word    0xE12FFF1E          @ 020EAAC0
    .word    0xE3510004          @ 020EAAC4
    .word    0x23A00000          @ 020EAAC8
    .word    0x32802004          @ 020EAACC
    .word    0x33A000D0          @ 020EAAD0
    .word    0x30202091          @ 020EAAD4
    .word    0xE12FFF1E          @ 020EAAD8

@ ======================================================================
@ sub_020EAADC  [arm]  addr=0x020EAADC size=0x54  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EAB30
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EAADC:
    .arm
    push     {r3, lr}                 @ 020EAADC 08402de9
    cmp      r1, #0                   @ 020EAAE0 000051e3
    poplt    {r3, pc}                 @ 020EAAE4 0880bdb8
    cmp      r1, #4                   @ 020EAAE8 040051e3
    popge    {r3, pc}                 @ 020EAAEC 0880bda8
    mov      r3, #0xd0                @ 020EAAF0 d030a0e3
    mla      r3, r1, r3, r0           @ 020EAAF4 910323e0
    strb     r2, [r3, #0xa4]          @ 020EAAF8 a420c3e5
    add      r3, r3, r2               @ 020EAAFC 023083e0
    ldrb     r3, [r3, #0xa6]          @ 020EAB00 a630d3e5
    cmp      r3, #0                   @ 020EAB04 000053e3
    popne    {r3, pc}                 @ 020EAB08 0880bd18
    mov      r3, #1                   @ 020EAB0C 0130a0e3
    bl       sub_020EAB30             @ 020EAB10 060000eb
    pop      {r3, pc}                 @ 020EAB14 0880bde8
    .word    0xE3510004          @ 020EAB18
    .word    0x23E00000          @ 020EAB1C
    .word    0x33A020D0          @ 020EAB20
    .word    0x30200291          @ 020EAB24
    .word    0x31D00AD4          @ 020EAB28
    .word    0xE12FFF1E          @ 020EAB2C

@ ======================================================================
@ sub_020EAB30  [arm]  addr=0x020EAB30 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAB30:
    .arm
    mov      ip, #0xd0                @ 020EAB30 d0c0a0e3
    mla      r0, r1, ip, r0           @ 020EAB34 910c20e0
    add      r0, r0, r2               @ 020EAB38 020080e0
    strb     r3, [r0, #0xa6]          @ 020EAB3C a630c0e5
    bx       lr                       @ 020EAB40 1eff2fe1
    .word    0xE3A030D0          @ 020EAB44
    .word    0xE0200391          @ 020EAB48
    .word    0xE0800002          @ 020EAB4C
    .word    0xE1D00AD6          @ 020EAB50
    .word    0xE12FFF1E          @ 020EAB54

@ ======================================================================
@ sub_020EAB58  [arm]  addr=0x020EAB58 size=0x54  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EABAC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EAB58:
    .arm
    push     {r3, lr}                 @ 020EAB58 08402de9
    cmp      r1, #0                   @ 020EAB5C 000051e3
    poplt    {r3, pc}                 @ 020EAB60 0880bdb8
    cmp      r1, #4                   @ 020EAB64 040051e3
    popge    {r3, pc}                 @ 020EAB68 0880bda8
    mov      r3, #0xd0                @ 020EAB6C d030a0e3
    mla      r3, r1, r3, r0           @ 020EAB70 910323e0
    strb     r2, [r3, #0xa5]          @ 020EAB74 a520c3e5
    add      r3, r3, r2               @ 020EAB78 023083e0
    ldrb     r3, [r3, #0xaf]          @ 020EAB7C af30d3e5
    cmp      r3, #0                   @ 020EAB80 000053e3
    popne    {r3, pc}                 @ 020EAB84 0880bd18
    mov      r3, #1                   @ 020EAB88 0130a0e3
    bl       sub_020EABAC             @ 020EAB8C 060000eb
    pop      {r3, pc}                 @ 020EAB90 0880bde8
    .word    0xE3510004          @ 020EAB94
    .word    0x23E00000          @ 020EAB98
    .word    0x33A020D0          @ 020EAB9C
    .word    0x30200291          @ 020EABA0
    .word    0x31D00AD5          @ 020EABA4
    .word    0xE12FFF1E          @ 020EABA8

@ ======================================================================
@ sub_020EABAC  [arm]  addr=0x020EABAC size=0x28  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EABAC:
    .arm
    mov      ip, #0xd0                @ 020EABAC d0c0a0e3
    mla      r0, r1, ip, r0           @ 020EABB0 910c20e0
    add      r0, r0, r2               @ 020EABB4 020080e0
    strb     r3, [r0, #0xaf]          @ 020EABB8 af30c0e5
    bx       lr                       @ 020EABBC 1eff2fe1
    .word    0xE3A030D0          @ 020EABC0
    .word    0xE0200391          @ 020EABC4
    .word    0xE0800002          @ 020EABC8
    .word    0xE1D00ADF          @ 020EABCC
    .word    0xE12FFF1E          @ 020EABD0

@ ======================================================================
@ sub_020EABD4  [arm]  addr=0x020EABD4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EABD4:
    .arm
    push     {r3, lr}                 @ 020EABD4 08402de9
    mov      lr, #0                   @ 020EABD8 00e0a0e3
    mvn      r3, #0                   @ 020EABDC 0030e0e3
    mov      r2, lr                   @ 020EABE0 0e20a0e1
    mov      r1, #0xc                 @ 020EABE4 0c10a0e3

@ ======================================================================
@ sub_020EABE8  [arm]  addr=0x020EABE8 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EABE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EABE8:
    .arm
    mla      ip, lr, r1, r0           @ 020EABE8 9e012ce0
    strb     r3, [ip, #0x34e]         @ 020EABEC 4e33cce5
    str      r2, [ip, #0x344]         @ 020EABF0 44238ce5
    add      lr, lr, #1               @ 020EABF4 01e08ee2
    str      r2, [ip, #0x348]         @ 020EABF8 48238ce5
    cmp      lr, #8                   @ 020EABFC 08005ee3
    blt      sub_020EABE8             @ 020EAC00 f8ffffba
    pop      {r3, pc}                 @ 020EAC04 0880bde8

@ ======================================================================
@ sub_020EAC08  [arm]  addr=0x020EAC08 size=0x4C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EAC54
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAC08:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020EAC08 f8402de9
    mov      r7, r0                   @ 020EAC0C 0070a0e1
    mov      r6, r1                   @ 020EAC10 0160a0e1
    mov      r5, r2                   @ 020EAC14 0250a0e1
    mov      r4, r3                   @ 020EAC18 0340a0e1
    bl       sub_020EAC54             @ 020EAC1C 0c0000eb
    cmn      r0, #1                   @ 020EAC20 010070e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 020EAC24 f880bd08
    mov      r1, #0xc                 @ 020EAC28 0c10a0e3
    mla      ip, r0, r1, r7           @ 020EAC2C 90712ce0
    strb     r4, [ip, #0x34e]         @ 020EAC30 4e43cce5
    add      r2, sp, #0x18            @ 020EAC34 18208de2
    strb     r6, [ip, #0x34f]         @ 020EAC38 4f63cce5
    add      r1, ip, #0x344           @ 020EAC3C d11f8ce2
    ldm      r2, {r2, r3}             @ 020EAC40 0c0092e8
    stm      r1, {r2, r3}             @ 020EAC44 0c0081e8
    add      r1, ip, #0x300           @ 020EAC48 031c8ce2
    strh     r5, [r1, #0x4c]          @ 020EAC4C bc54c1e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020EAC50 f880bde8

@ ======================================================================
@ sub_020EAC54  [arm]  addr=0x020EAC54 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAC54:
    .arm
    mov      ip, #0                   @ 020EAC54 00c0a0e3
    mov      r1, #0xc                 @ 020EAC58 0c10a0e3
    mvn      r3, #0                   @ 020EAC5C 0030e0e3

@ ======================================================================
@ sub_020EAC60  [arm]  addr=0x020EAC60 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EAC60
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAC60:
    .arm
    mla      r2, ip, r1, r0           @ 020EAC60 9c0122e0
    add      r2, r2, #0x300           @ 020EAC64 032c82e2
    ldrsb    r2, [r2, #0x4e]          @ 020EAC68 de24d2e1
    cmp      r2, r3                   @ 020EAC6C 030052e1
    moveq    r0, ip                   @ 020EAC70 0c00a001
    bxeq     lr                       @ 020EAC74 1eff2f01
    add      ip, ip, #1               @ 020EAC78 01c08ce2
    cmp      ip, #8                   @ 020EAC7C 08005ce3
    blt      sub_020EAC60             @ 020EAC80 f6ffffba
    mvn      r0, #0                   @ 020EAC84 0000e0e3
    bx       lr                       @ 020EAC88 1eff2fe1
    .word    0xE3510008          @ 020EAC8C
    .word    0x23A00000          @ 020EAC90
    .word    0x32802FD1          @ 020EAC94
    .word    0x33A0000C          @ 020EAC98
    .word    0x30202091          @ 020EAC9C
    .word    0xE12FFF1E          @ 020EACA0

@ ======================================================================
@ sub_020EACA4  [arm]  addr=0x020EACA4 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EACA4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020EACA4 f84f2de9
    mov      r6, #0                   @ 020EACA8 0060a0e3
    mov      sb, r0                   @ 020EACAC 0090a0e1
    mov      r8, r1                   @ 020EACB0 0180a0e1
    mov      r7, r2                   @ 020EACB4 0270a0e1
    mov      r4, r6                   @ 020EACB8 0640a0e1
    mvn      lr, #0                   @ 020EACBC 00e0e0e3
    mov      ip, r6                   @ 020EACC0 06c0a0e1

@ ======================================================================
@ sub_020EACC4  [arm]  addr=0x020EACC4 size=0x58  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EACC4:
    .arm
    mov      r1, #0xc                 @ 020EACC4 0c10a0e3
    mla      r0, r4, r1, sb           @ 020EACC8 949120e0
    add      r2, r0, #0x300           @ 020EACCC 032c80e2
    ldrsb    r2, [r2, #0x4e]          @ 020EACD0 de24d2e1
    sub      r1, r1, #0xd             @ 020EACD4 0d1041e2
    cmp      r2, r1                   @ 020EACD8 010052e1
    beq      loc_020EAD4C             @ 020EACDC 1a00000a
    ldr      r1, [r0, #0x348]         @ 020EACE0 481390e5
    ldr      r2, [r0, #0x344]         @ 020EACE4 442390e5
    cmp      r7, r1                   @ 020EACE8 010057e1
    cmpeq    r8, r2                   @ 020EACEC 02005801
    bne      loc_020EAD4C             @ 020EACF0 1500001a
    mov      r2, #0                   @ 020EACF4 0020a0e3
    strb     lr, [r0, #0x34e]         @ 020EACF8 4ee3c0e5
    add      r5, r4, #1               @ 020EACFC 015084e2
    str      r2, [r0, #0x344]         @ 020EAD00 442380e5
    mov      r1, r2                   @ 020EAD04 0210a0e1
    mov      r6, #1                   @ 020EAD08 0160a0e3
    str      r1, [r0, #0x348]         @ 020EAD0C 481380e5
    cmp      r5, #8                   @ 020EAD10 080055e3
    bge      loc_020EAD48             @ 020EAD14 0b0000aa
    mov      sl, #0xc                 @ 020EAD18 0ca0a0e3

@ ======================================================================
@ sub_020EAD1C  [arm]  addr=0x020EAD1C size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EAD1C, sub_020EACC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAD1C:
    .arm
    mla      r3, r5, sl, sb           @ 020EAD1C 959a23e0
    add      r0, r3, #0x344           @ 020EAD20 d10f83e2
    add      fp, r3, #0x338           @ 020EAD24 cebf83e2
    ldm      r0, {r0, r1, r2}         @ 020EAD28 070090e8
    stm      fp, {r0, r1, r2}         @ 020EAD2C 07008be8
    strb     lr, [r3, #0x34e]         @ 020EAD30 4ee3c3e5
    str      ip, [r3, #0x344]         @ 020EAD34 44c383e5
    add      r5, r5, #1               @ 020EAD38 015085e2
    str      ip, [r3, #0x348]         @ 020EAD3C 48c383e5
    cmp      r5, #8                   @ 020EAD40 080055e3
    blt      sub_020EAD1C             @ 020EAD44 f4ffffba
loc_020EAD48:
    sub      r4, r4, #1               @ 020EAD48 014044e2
loc_020EAD4C:
    add      r4, r4, #1               @ 020EAD4C 014084e2
    cmp      r4, #8                   @ 020EAD50 080054e3
    blt      sub_020EACC4             @ 020EAD54 daffffba
    mov      r0, r6                   @ 020EAD58 0600a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020EAD5C f88fbde8

@ ======================================================================
@ sub_020EAD60  [arm]  addr=0x020EAD60 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EAD60:
    .arm
    push     {r4, r5, r6, lr}         @ 020EAD60 70402de9
    mov      r3, #0xd0                @ 020EAD64 d030a0e3
    mul      lr, r1, r3               @ 020EAD68 91030ee0
    add      r6, r0, lr               @ 020EAD6C 0e6080e0
    mov      ip, #0                   @ 020EAD70 00c0a0e3
    mov      r1, #0xc                 @ 020EAD74 0c10a0e3
    mvn      r4, #0                   @ 020EAD78 0040e0e3

@ ======================================================================
@ sub_020EAD7C  [arm]  addr=0x020EAD7C size=0x80  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EAD7C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAD7C:
    .arm
    mul      r3, ip, r1               @ 020EAD7C 9c0103e0
    add      r5, r6, r3               @ 020EAD80 035086e0
    ldrsh    r5, [r5, #0x5e]          @ 020EAD84 fe55d5e1
    cmp      r5, r4                   @ 020EAD88 040055e1
    bne      loc_020EADE8             @ 020EAD8C 1500001a
    add      r1, r0, lr               @ 020EAD90 0e1080e0
    lsl      r2, r2, #0x10            @ 020EAD94 0228a0e1
    add      r0, r0, #0x5c            @ 020EAD98 5c0080e2
    add      lr, r0, lr               @ 020EAD9C 0ee080e0
    asr      r2, r2, #0x10            @ 020EADA0 4228a0e1
    add      r5, r1, r3               @ 020EADA4 035081e0
    strh     r2, [r5, #0x5e]          @ 020EADA8 be25c5e1
    mov      r4, #0                   @ 020EADAC 0040a0e3
    str      r4, [r5, #0x60]          @ 020EADB0 604085e5
    str      r4, [r5, #0x64]          @ 020EADB4 644085e5
    ldrsh    r4, [lr, r3]             @ 020EADB8 f3409ee1
    mov      r0, ip                   @ 020EADBC 0c00a0e1
    bic      r4, r4, #0x100           @ 020EADC0 014cc4e3
    strh     r4, [lr, r3]             @ 020EADC4 b3408ee1
    ldrsh    r4, [lr, r3]             @ 020EADC8 f3409ee1
    bic      r4, r4, #0x200           @ 020EADCC 024cc4e3
    strh     r4, [lr, r3]             @ 020EADD0 b3408ee1
    ldrsh    r4, [lr, r3]             @ 020EADD4 f3409ee1
    bic      r4, r4, #0xff            @ 020EADD8 ff40c4e3
    strh     r4, [lr, r3]             @ 020EADDC b3408ee1
    strh     r2, [r1, #0xb8]          @ 020EADE0 b82bc1e1
    pop      {r4, r5, r6, pc}         @ 020EADE4 7080bde8
loc_020EADE8:
    add      ip, ip, #1               @ 020EADE8 01c08ce2
    cmp      ip, #6                   @ 020EADEC 06005ce3
    blt      sub_020EAD7C             @ 020EADF0 e1ffffba
    mvn      r0, #0                   @ 020EADF4 0000e0e3
    pop      {r4, r5, r6, pc}         @ 020EADF8 7080bde8

@ ======================================================================
@ sub_020EADFC  [arm]  addr=0x020EADFC size=0x18  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EADFC:
    .arm
    push     {r3, r4, r5, lr}         @ 020EADFC 38402de9
    mov      r3, #0xd0                @ 020EAE00 d030a0e3
    mul      r5, r1, r3               @ 020EAE04 910305e0
    add      r4, r0, r5               @ 020EAE08 054080e0
    mov      lr, #0                   @ 020EAE0C 00e0a0e3
    mov      r3, #0xc                 @ 020EAE10 0c30a0e3

@ ======================================================================
@ sub_020EAE14  [arm]  addr=0x020EAE14 size=0x6C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EAE14
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAE14:
    .arm
    mul      r1, lr, r3               @ 020EAE14 9e0301e0
    add      ip, r4, r1               @ 020EAE18 01c084e0
    ldrsh    ip, [ip, #0x5e]          @ 020EAE1C fec5dce1
    cmp      r2, ip                   @ 020EAE20 0c0052e1
    bne      loc_020EAE6C             @ 020EAE24 1000001a
    add      r0, r0, #0x5c            @ 020EAE28 5c0080e2
    add      r3, r0, r5               @ 020EAE2C 053080e0
    ldrsh    r2, [r3, r1]             @ 020EAE30 f12093e1
    mov      r0, lr                   @ 020EAE34 0e00a0e1
    bic      r2, r2, #0x100           @ 020EAE38 012cc2e3
    strh     r2, [r3, r1]             @ 020EAE3C b12083e1
    ldrsh    r2, [r3, r1]             @ 020EAE40 f12093e1
    bic      r2, r2, #0x200           @ 020EAE44 022cc2e3
    strh     r2, [r3, r1]             @ 020EAE48 b12083e1
    ldrsh    r2, [r3, r1]             @ 020EAE4C f12093e1
    bic      r2, r2, #0xff            @ 020EAE50 ff20c2e3
    strh     r2, [r3, r1]             @ 020EAE54 b12083e1
    ldrsh    r2, [r3, r1]             @ 020EAE58 f12093e1
    bic      r2, r2, #0x1c00          @ 020EAE5C 072bc2e3
    orr      r2, r2, #0x1c00          @ 020EAE60 072b82e3
    strh     r2, [r3, r1]             @ 020EAE64 b12083e1
    pop      {r3, r4, r5, pc}         @ 020EAE68 3880bde8
loc_020EAE6C:
    add      lr, lr, #1               @ 020EAE6C 01e08ee2
    cmp      lr, #6                   @ 020EAE70 06005ee3
    blt      sub_020EAE14             @ 020EAE74 e6ffffba
    mvn      r0, #0                   @ 020EAE78 0000e0e3
    pop      {r3, r4, r5, pc}         @ 020EAE7C 3880bde8

@ ======================================================================
@ sub_020EAE80  [arm]  addr=0x020EAE80 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EAE80:
    .arm
    push     {r3, lr}                 @ 020EAE80 08402de9
    mov      r2, #0xd0                @ 020EAE84 d020a0e3
    mla      lr, r1, r2, r0           @ 020EAE88 91022ee0
    mov      r0, #0                   @ 020EAE8C 0000a0e3
    mov      ip, r0                   @ 020EAE90 00c0a0e1
    mov      r1, #0xc                 @ 020EAE94 0c10a0e3
    mvn      r2, #0                   @ 020EAE98 0020e0e3

@ ======================================================================
@ sub_020EAE9C  [arm]  addr=0x020EAE9C size=0x20  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EAE9C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAE9C:
    .arm
    mla      r3, ip, r1, lr           @ 020EAE9C 9ce123e0
    ldrsh    r3, [r3, #0x5e]          @ 020EAEA0 fe35d3e1
    add      ip, ip, #1               @ 020EAEA4 01c08ce2
    cmp      r3, r2                   @ 020EAEA8 020053e1
    addne    r0, r0, #1               @ 020EAEAC 01008012
    cmp      ip, #6                   @ 020EAEB0 06005ce3
    blt      sub_020EAE9C             @ 020EAEB4 f8ffffba
    pop      {r3, pc}                 @ 020EAEB8 0880bde8

@ ======================================================================
@ sub_020EAEBC  [arm]  addr=0x020EAEBC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EAEBC:
    .arm
    push     {r3, lr}                 @ 020EAEBC 08402de9
    mov      lr, #0                   @ 020EAEC0 00e0a0e3
    mov      ip, lr                   @ 020EAEC4 0ec0a0e1
    mov      r1, #0xc                 @ 020EAEC8 0c10a0e3
    mvn      r2, #0                   @ 020EAECC 0020e0e3

@ ======================================================================
@ sub_020EAED0  [arm]  addr=0x020EAED0 size=0x24  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EAED0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAED0:
    .arm
    mla      r3, ip, r1, r0           @ 020EAED0 9c0123e0
    ldrsh    r3, [r3, #0x5a]          @ 020EAED4 fa35d3e1
    add      ip, ip, #1               @ 020EAED8 01c08ce2
    cmp      r3, r2                   @ 020EAEDC 020053e1
    addne    lr, lr, #1               @ 020EAEE0 01e08e12
    cmp      ip, #6                   @ 020EAEE4 06005ce3
    blt      sub_020EAED0             @ 020EAEE8 f8ffffba
    mov      r0, lr                   @ 020EAEEC 0e00a0e1
    pop      {r3, pc}                 @ 020EAEF0 0880bde8

@ ======================================================================
@ sub_020EAEF4  [arm]  addr=0x020EAEF4 size=0x54  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EAF48
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EAEF4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020EAEF4 f0412de9
    ldr      r8, [r0]                 @ 020EAEF8 008090e5
    mov      r6, #0                   @ 020EAEFC 0060a0e3
    mov      r5, r6                   @ 020EAF00 0650a0e1
    cmp      r8, #0                   @ 020EAF04 000058e3
    ble      sub_020EAF48             @ 020EAF08 0e0000da
    mov      lr, r6                   @ 020EAF0C 06e0a0e1
    mov      r2, #0xc                 @ 020EAF10 0c20a0e3
    mov      r3, #0xd0                @ 020EAF14 d030a0e3
    mla      r7, r5, r3, r0           @ 020EAF18 950327e0
    .thumb
loc_020EAF1C:
    ands     r6, r1                   @ 020EAF1C 0e40
    b        loc_020EB262             @ 020EAF1E a0e1
    .word    0xE02C7294          @ 020EAF20
    .word    0xE1DCC5FE          @ 020EAF24
    .word    0xE2844001          @ 020EAF28
    .word    0xE151000C          @ 020EAF2C
    .word    0x02866001          @ 020EAF30
    .word    0xE3540006          @ 020EAF34
    .word    0xBAFFFFF8          @ 020EAF38
    .word    0xE2855001          @ 020EAF3C
    .word    0xE1550008          @ 020EAF40
    .word    0xBAFFFFF3          @ 020EAF44

@ ======================================================================
@ sub_020EAF48  [arm]  addr=0x020EAF48 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAF48:
    .arm
    mov      r0, r6                   @ 020EAF48 0600a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020EAF4C f081bde8
    .word    0xE3A0200C          @ 020EAF50
    .word    0xE0200291          @ 020EAF54
    .word    0xE1D005FA          @ 020EAF58
    .word    0xE12FFF1E          @ 020EAF5C

@ ======================================================================
@ sub_020EAF60  [arm]  addr=0x020EAF60 size=0x10  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAF60:
    .arm
    mov      r3, #0xd0                @ 020EAF60 d030a0e3
    mla      ip, r1, r3, r0           @ 020EAF64 91032ce0
    mov      r0, #0                   @ 020EAF68 0000a0e3
    mov      r1, #0xc                 @ 020EAF6C 0c10a0e3

@ ======================================================================
@ sub_020EAF70  [arm]  addr=0x020EAF70 size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EAF70
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAF70:
    .arm
    mla      r3, r0, r1, ip           @ 020EAF70 90c123e0
    ldrsh    r3, [r3, #0x5e]          @ 020EAF74 fe35d3e1
    cmp      r2, r3                   @ 020EAF78 030052e1
    bxeq     lr                       @ 020EAF7C 1eff2f01
    add      r0, r0, #1               @ 020EAF80 010080e2
    cmp      r0, #6                   @ 020EAF84 060050e3
    blt      sub_020EAF70             @ 020EAF88 f8ffffba
    mvn      r0, #0                   @ 020EAF8C 0000e0e3
    bx       lr                       @ 020EAF90 1eff2fe1
    .word    0xE3A030D0          @ 020EAF94
    .word    0xE0230391          @ 020EAF98
    .word    0xE3A0000C          @ 020EAF9C
    .word    0xE0203092          @ 020EAFA0
    .word    0xE1D005FE          @ 020EAFA4
    .word    0xE12FFF1E          @ 020EAFA8

@ ======================================================================
@ sub_020EAFAC  [arm]  addr=0x020EAFAC size=0xA0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EAF60
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EAFAC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020EAFAC f8402de9
    mov      r5, r0                   @ 020EAFB0 0050a0e1
    mov      r7, r1                   @ 020EAFB4 0170a0e1
    mov      r4, r2                   @ 020EAFB8 0240a0e1
    bl       sub_020EAF60             @ 020EAFBC e7ffffeb
    mvn      r3, #0                   @ 020EAFC0 0030e0e3
    cmp      r0, r3                   @ 020EAFC4 030050e1
    beq      loc_020EB044             @ 020EAFC8 1d00000a
    mov      r1, #0xd0                @ 020EAFCC d010a0e3
    mul      r6, r7, r1               @ 020EAFD0 970106e0
    add      r2, r5, r6               @ 020EAFD4 062085e0
    mov      r1, #0xc                 @ 020EAFD8 0c10a0e3
    mla      r1, r0, r1, r2           @ 020EAFDC 902121e0
    strh     r3, [r1, #0x5e]          @ 020EAFE0 be35c1e1
    .thumb
loc_020EAFE4:
    movs     r0, #0                   @ 020EAFE4 0020
    b        loc_020EB72A             @ 020EAFE6 a0e3
    .word    0xE5812060          @ 020EAFE8
    .word    0xE5812064          @ 020EAFEC
    .word    0xE28520B8          @ 020EAFF0
    .word    0xE19210F6          @ 020EAFF4
    .word    0xE280E001          @ 020EAFF8
    .word    0xE1540001          @ 020EAFFC
loc_020EB000:
    adds     r0, #0xb6                @ 020EB000 b630
    lsls     r2, r0, #6               @ 020EB002 8201
    movs     r6, r0                   @ 020EB004 0600
    b        loc_020EB6C6             @ 020EB006 5ee3
    .word    0xAA00000B          @ 020EB008
    .word    0xE0856006          @ 020EB00C
    .word    0xE3E04000          @ 020EB010
    .word    0xE3A0300C          @ 020EB014
    .word    0xE02C639E          @ 020EB018
    .word    0xE28C005C          @ 020EB01C
    .word    0xE28C5050          @ 020EB020
    .word    0xE8900007          @ 020EB024
    .word    0xE8850007          @ 020EB028
    .word    0xE28EE001          @ 020EB02C
    .word    0xE1CC45BE          @ 020EB030
    .word    0xE35E0006          @ 020EB034
    .word    0xBAFFFFF6          @ 020EB038
    .word    0xE3A00001          @ 020EB03C
    .word    0xE8BD80F8          @ 020EB040
    .arm
loc_020EB044:
    mov      r0, #0                   @ 020EB044 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 020EB048 f880bde8

@ ======================================================================
@ sub_020EB04C  [arm]  addr=0x020EB04C size=0x60  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB04C:
    .arm
    push     {r4, r5, r6, lr}         @ 020EB04C 70402de9
    mov      r3, #0xd0                @ 020EB050 d030a0e3
    mul      r3, r1, r3               @ 020EB054 910303e0
    add      r4, r0, #0x5c            @ 020EB058 5c4080e2
    mov      r1, #0xc                 @ 020EB05C 0c10a0e3
    add      r4, r4, r3               @ 020EB060 034084e0
    mla      r5, r2, r1, r4           @ 020EB064 924125e0
    ldrsh    lr, [r5, #2]             @ 020EB068 f2e0d5e1
    sub      ip, r1, #0xd             @ 020EB06C 0dc041e2
    cmp      lr, ip                   @ 020EB070 0c005ee1
    moveq    r0, #0                   @ 020EB074 0000a003
    popeq    {r4, r5, r6, pc}         @ 020EB078 7080bd08
    add      ip, r0, #0xb8            @ 020EB07C b8c080e2
    ldrsh    r4, [ip, r3]             @ 020EB080 f3409ce1
    add      r6, r2, #1               @ 020EB084 016082e2
    cmp      lr, r4                   @ 020EB088 04005ee1
    subeq    r1, r1, #0xd             @ 020EB08C 0d104102
    strheq   r1, [ip, r3]             @ 020EB090 b3108c01
    mvn      r4, #0                   @ 020EB094 0040e0e3
    strh     r4, [r5, #2]             @ 020EB098 b240c5e1
    cmp      r6, #6                   @ 020EB09C 060056e3
    bge      loc_020EB0D0             @ 020EB0A0 0a0000aa
    add      r5, r0, r3               @ 020EB0A4 035080e0
    mov      r3, #0xc                 @ 020EB0A8 0c30a0e3

@ ======================================================================
@ sub_020EB0AC  [arm]  addr=0x020EB0AC size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EB0AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB0AC:
    .arm
    mla      lr, r6, r3, r5           @ 020EB0AC 96532ee0
    add      r0, lr, #0x5c            @ 020EB0B0 5c008ee2
    add      ip, lr, #0x50            @ 020EB0B4 50c08ee2
    ldm      r0, {r0, r1, r2}         @ 020EB0B8 070090e8
    stm      ip, {r0, r1, r2}         @ 020EB0BC 07008ce8
    add      r6, r6, #1               @ 020EB0C0 016086e2
    strh     r4, [lr, #0x5e]          @ 020EB0C4 be45cee1
    cmp      r6, #6                   @ 020EB0C8 060056e3
    blt      sub_020EB0AC             @ 020EB0CC f6ffffba
loc_020EB0D0:
    mov      r0, #1                   @ 020EB0D0 0100a0e3
    pop      {r4, r5, r6, pc}         @ 020EB0D4 7080bde8

@ ======================================================================
@ sub_020EB0D8  [arm]  addr=0x020EB0D8 size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_020EB0D8:
    .arm
    push     {r3, lr}                 @ 020EB0D8 08402de9
    mov      lr, #0                   @ 020EB0DC 00e0a0e3
    mov      r2, #0xc                 @ 020EB0E0 0c20a0e3
    mul      ip, lr, r2               @ 020EB0E4 9e020ce0
    add      r3, r0, ip               @ 020EB0E8 0c3080e0
    ldrsh    r3, [r3, #0x5a]          @ 020EB0EC fa35d3e1
    cmp      r1, r3                   @ 020EB0F0 030051e1
    addeq    r0, r0, #0x58            @ 020EB0F4 58008002
    addeq    r0, r0, ip               @ 020EB0F8 0c008000
    popeq    {r3, pc}                 @ 020EB0FC 0880bd08
    add      lr, lr, #1               @ 020EB100 01e08ee2
    .thumb
loc_020EB104:
    movs     r6, r0                   @ 020EB104 0600
    b        loc_020EB7C6             @ 020EB106 5ee3
    .word    0xBAFFFFF5          @ 020EB108
    .word    0xE3A00000          @ 020EB10C
    .word    0xE8BD8008          @ 020EB110

@ ======================================================================
@ sub_020EB114  [arm]  addr=0x020EB114 size=0x18  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020EB114:
    .arm
    push     {r3, r4, r5, lr}         @ 020EB114 38402de9
    mov      r3, #0xd0                @ 020EB118 d030a0e3
    mul      r5, r1, r3               @ 020EB11C 910305e0
    add      r4, r0, r5               @ 020EB120 054080e0
    mov      lr, #0                   @ 020EB124 00e0a0e3
    mov      r1, #0xc                 @ 020EB128 0c10a0e3

@ ======================================================================
@ sub_020EB12C  [arm]  addr=0x020EB12C size=0x34  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EB12C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB12C:
    .arm
    mul      ip, lr, r1               @ 020EB12C 9e010ce0
    add      r3, r4, ip               @ 020EB130 0c3084e0
    ldrsh    r3, [r3, #0x5e]          @ 020EB134 fe35d3e1
    cmp      r2, r3                   @ 020EB138 030052e1
    addeq    r0, r0, #0x5c            @ 020EB13C 5c008002
    addeq    r0, r0, r5               @ 020EB140 05008000
    addeq    r0, r0, ip               @ 020EB144 0c008000
    popeq    {r3, r4, r5, pc}         @ 020EB148 3880bd08
    add      lr, lr, #1               @ 020EB14C 01e08ee2
    cmp      lr, #6                   @ 020EB150 06005ee3
    blt      sub_020EB12C             @ 020EB154 f4ffffba
    mov      r0, #0                   @ 020EB158 0000a0e3
    pop      {r3, r4, r5, pc}         @ 020EB15C 3880bde8

@ ======================================================================
@ sub_020EB160  [arm]  addr=0x020EB160 size=0x18  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB160:
    .arm
    add      r3, r0, #0x5c            @ 020EB160 5c3080e2
    mov      r0, #0xd0                @ 020EB164 d000a0e3
    mla      r3, r1, r0, r3           @ 020EB168 913023e0
    mov      r0, #0xc                 @ 020EB16C 0c00a0e3
    mla      r0, r2, r0, r3           @ 020EB170 923020e0
    bx       lr                       @ 020EB174 1eff2fe1

@ ======================================================================
@ sub_020EB178  [arm]  addr=0x020EB178 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB178:
    .arm
    push     {r4, r5, r6, lr}         @ 020EB178 70402de9
    mov      r6, #0                   @ 020EB17C 0060a0e3
    add      r5, r0, #0x58            @ 020EB180 585080e2
    mov      r3, #0xc                 @ 020EB184 0c30a0e3
    mvn      ip, #0                   @ 020EB188 00c0e0e3

@ ======================================================================
@ sub_020EB18C  [arm]  addr=0x020EB18C size=0x34  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020EB18C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB18C:
    .arm
    mla      r0, r6, r3, r5           @ 020EB18C 965320e0
    ldrsh    r4, [r0, #2]             @ 020EB190 f240d0e1
    cmp      r4, ip                   @ 020EB194 0c0054e1
    beq      loc_020EB1AC             @ 020EB198 0300000a
    ldmib    r0, {r4, lr}             @ 020EB19C 104090e9
    cmp      lr, r2                   @ 020EB1A0 02005ee1
    cmpeq    r4, r1                   @ 020EB1A4 01005401
    popeq    {r4, r5, r6, pc}         @ 020EB1A8 7080bd08
loc_020EB1AC:
    add      r6, r6, #1               @ 020EB1AC 016086e2
    cmp      r6, #6                   @ 020EB1B0 060056e3
    blt      sub_020EB18C             @ 020EB1B4 f4ffffba
    mov      r0, #0                   @ 020EB1B8 0000a0e3
    pop      {r4, r5, r6, pc}         @ 020EB1BC 7080bde8

@ ======================================================================
@ sub_020EB1C0  [arm]  addr=0x020EB1C0 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB0D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB1C0:
    .arm
    push     {r3, r4, r5, lr}         @ 020EB1C0 38402de9
    mov      r4, r2                   @ 020EB1C4 0240a0e1
    mov      r5, r3                   @ 020EB1C8 0350a0e1
    bl       sub_020EB0D8             @ 020EB1CC c1ffffeb
    cmp      r0, #0                   @ 020EB1D0 000050e3
    beq      loc_020EB21C             @ 020EB1D4 1000000a
    ldr      r1, [r0, #8]             @ 020EB1D8 081090e5
    ldr      r2, [r0, #4]             @ 020EB1DC 042090e5
    cmp      r1, #0                   @ 020EB1E0 000051e3
    cmpeq    r2, #0                   @ 020EB1E4 00005203
    bne      loc_020EB214             @ 020EB1E8 0900001a
    ldrsh    r1, [r0]                 @ 020EB1EC f010d0e1
    bic      r1, r1, #0xff            @ 020EB1F0 ff10c1e3
    strh     r1, [r0]                 @ 020EB1F4 b010c0e1
    ldrsh    r1, [r0]                 @ 020EB1F8 f010d0e1
    bic      r1, r1, #0x100           @ 020EB1FC 011cc1e3
    strh     r1, [r0]                 @ 020EB200 b010c0e1
    ldrsh    r1, [r0]                 @ 020EB204 f010d0e1
    bic      r1, r1, #0x200           @ 020EB208 021cc1e3
    strh     r1, [r0]                 @ 020EB20C b010c0e1
    stmib    r0, {r4, r5}             @ 020EB210 300080e9
loc_020EB214:
    mov      r0, #1                   @ 020EB214 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020EB218 3880bde8
loc_020EB21C:
    mov      r0, #0                   @ 020EB21C 0000a0e3
    pop      {r3, r4, r5, pc}         @ 020EB220 3880bde8

@ ======================================================================
@ sub_020EB224  [arm]  addr=0x020EB224 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB0D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB224:
    .arm
    push     {r3, lr}                 @ 020EB224 08402de9
    bl       sub_020EB0D8             @ 020EB228 aaffffeb
    cmp      r0, #0                   @ 020EB22C 000050e3
    beq      loc_020EB280             @ 020EB230 1200000a
    ldr      r1, [r0, #8]             @ 020EB234 081090e5
    ldr      r2, [r0, #4]             @ 020EB238 042090e5
    cmp      r1, #0                   @ 020EB23C 000051e3
    cmpeq    r2, #0                   @ 020EB240 00005203
    mov      r2, #0                   @ 020EB244 0020a0e3
    beq      loc_020EB278             @ 020EB248 0a00000a
    ldrsh    r1, [r0]                 @ 020EB24C f010d0e1
    bic      r1, r1, #0xff            @ 020EB250 ff10c1e3
    strh     r1, [r0]                 @ 020EB254 b010c0e1
    ldrsh    r1, [r0]                 @ 020EB258 f010d0e1
    bic      r1, r1, #0x100           @ 020EB25C 011cc1e3
    strh     r1, [r0]                 @ 020EB260 b010c0e1
    ldrsh    r1, [r0]                 @ 020EB264 f010d0e1
    bic      r1, r1, #0x200           @ 020EB268 021cc1e3
    strh     r1, [r0]                 @ 020EB26C b010c0e1
    .thumb
loc_020EB270:
    movs     r0, #4                   @ 020EB270 0420
    b        loc_020EAD76             @ 020EB272 80e5
    .word    0xE5802008          @ 020EB274
    .arm
loc_020EB278:
    mov      r0, #1                   @ 020EB278 0100a0e3
    pop      {r3, pc}                 @ 020EB27C 0880bde8
loc_020EB280:
    mov      r0, #0                   @ 020EB280 0000a0e3
    pop      {r3, pc}                 @ 020EB284 0880bde8

@ ======================================================================
@ sub_020EB288  [arm]  addr=0x020EB288 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB0D8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB288:
    .arm
    push     {r3, lr}                 @ 020EB288 08402de9
    bl       sub_020EB0D8             @ 020EB28C 91ffffeb
    cmp      r0, #0                   @ 020EB290 000050e3
    ldrne    r2, [r0, #4]             @ 020EB294 04209015
    ldrne    r1, [r0, #8]             @ 020EB298 08109015
    moveq    r2, #0                   @ 020EB29C 0020a003
    moveq    r1, r2                   @ 020EB2A0 0210a001
    mov      r0, r2                   @ 020EB2A4 0200a0e1
    pop      {r3, pc}                 @ 020EB2A8 0880bde8

@ ======================================================================
@ sub_020EB2AC  [arm]  addr=0x020EB2AC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB114
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB2AC:
    .arm
    push     {r3, lr}                 @ 020EB2AC 08402de9
    bl       sub_020EB114             @ 020EB2B0 97ffffeb
    cmp      r0, #0                   @ 020EB2B4 000050e3
    ldrne    r2, [r0, #4]             @ 020EB2B8 04209015
    ldrne    r1, [r0, #8]             @ 020EB2BC 08109015
    moveq    r2, #0                   @ 020EB2C0 0020a003
    moveq    r1, r2                   @ 020EB2C4 0210a001
    mov      r0, r2                   @ 020EB2C8 0200a0e1
    pop      {r3, pc}                 @ 020EB2CC 0880bde8

@ ======================================================================
@ sub_020EB2D0  [arm]  addr=0x020EB2D0 size=0x84  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB2D0:
    .arm
    ldr      r2, [pc, #0xc]           @ 020EB2D0 0c209fe5
    mov      r1, #8                   @ 020EB2D4 0810a0e3
    str      r2, [r0, #0x3a4]         @ 020EB2D8 a42380e5
    str      r1, [r0, #0x3a8]         @ 020EB2DC a81380e5
    bx       lr                       @ 020EB2E0 1eff2fe1
    .word    0x00001194          @ 020EB2E4
    .word    0xE59013A4          @ 020EB2E8
    .word    0xE3510000          @ 020EB2EC
    .word    0x12411001          @ 020EB2F0
    .word    0x158013A4          @ 020EB2F4
    .word    0x1A000009          @ 020EB2F8
    .word    0xE59013A8          @ 020EB2FC
    .word    0xE3510000          @ 020EB300
    .word    0x0A000006          @ 020EB304
    .word    0xE2411001          @ 020EB308
    .word    0xE58013A8          @ 020EB30C
    .word    0xE3510000          @ 020EB310
    .word    0xC59F1010          @ 020EB314
    .word    0xC58013A4          @ 020EB318
    .word    0xE3A00001          @ 020EB31C
    .word    0xE12FFF1E          @ 020EB320
    .word    0xE3A00000          @ 020EB324
    .word    0xE12FFF1E          @ 020EB328
    .word    0x00001194          @ 020EB32C
    .word    0xE59013A8          @ 020EB330
    .word    0xE3510000          @ 020EB334
    .word    0x059003A4          @ 020EB338
    .word    0x03500000          @ 020EB33C
    .word    0x03A00001          @ 020EB340
    .word    0x13A00000          @ 020EB344
    .word    0xE12FFF1E          @ 020EB348
    .word    0xE59003A8          @ 020EB34C
    .word    0xE12FFF1E          @ 020EB350

@ ======================================================================
@ sub_020EB354  [arm]  addr=0x020EB354 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB354:
    .arm
    mov      ip, #0                   @ 020EB354 00c0a0e3
    mov      r2, ip                   @ 020EB358 0c20a0e1
    mvn      r1, #0                   @ 020EB35C 0010e0e3

@ ======================================================================
@ sub_020EB360  [arm]  addr=0x020EB360 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB360
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB360:
    .arm
    strb     r2, [r0, ip, lsl #3]     @ 020EB360 8c21c0e7
    add      r3, r0, ip, lsl #3       @ 020EB364 8c3180e0
    strb     r2, [r3, #1]             @ 020EB368 0120c3e5
    strh     r1, [r3, #2]             @ 020EB36C b210c3e1
    strh     r1, [r3, #4]             @ 020EB370 b410c3e1
    add      ip, ip, #1               @ 020EB374 01c08ce2
    strh     r2, [r3, #6]             @ 020EB378 b620c3e1
    cmp      ip, #0x36                @ 020EB37C 36005ce3
    blt      sub_020EB360             @ 020EB380 f6ffffba
    mov      r0, #1                   @ 020EB384 0100a0e3
    bx       lr                       @ 020EB388 1eff2fe1

@ ======================================================================
@ sub_020EB38C  [arm]  addr=0x020EB38C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020EB3AC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB38C:
    .arm
    push     {r4, lr}                 @ 020EB38C 10402de9
    mov      r4, r0                   @ 020EB390 0040a0e1
    mov      r0, r1                   @ 020EB394 0100a0e1
    bl       thunk_020EB3AC           @ 020EB398 030000eb
    cmp      r0, #0                   @ 020EB39C 000050e3
    movlt    r0, #0                   @ 020EB3A0 0000a0b3
    addge    r0, r4, r0, lsl #3       @ 020EB3A4 800184a0
    pop      {r4, pc}                 @ 020EB3A8 1080bde8

@ ======================================================================
@ thunk_020EB3AC  [arm]  addr=0x020EB3AC size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020EB3AC:
    .arm
    cmp      r0, #0x36                @ 020EB3AC 360050e3
    mvnhs    r0, #0                   @ 020EB3B0 0000e023
    bx       lr                       @ 020EB3B4 1eff2fe1

@ ======================================================================
@ sub_020EB3B8  [arm]  addr=0x020EB3B8 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB3B8:
    .arm
    mov      r3, #0                   @ 020EB3B8 0030a0e3
    mov      r2, r3                   @ 020EB3BC 0320a0e1

@ ======================================================================
@ sub_020EB3C0  [arm]  addr=0x020EB3C0 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB3C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB3C0:
    .arm
    add      r1, r0, r3, lsl #3       @ 020EB3C0 831180e0
    str      r2, [r1]                 @ 020EB3C4 002081e5
    add      r3, r3, #1               @ 020EB3C8 013083e2
    str      r2, [r1, #4]             @ 020EB3CC 042081e5
    cmp      r3, #8                   @ 020EB3D0 080053e3
    blt      sub_020EB3C0             @ 020EB3D4 f9ffffba
    mov      r0, #1                   @ 020EB3D8 0100a0e3
    bx       lr                       @ 020EB3DC 1eff2fe1

@ ======================================================================
@ sub_020EB3E0  [arm]  addr=0x020EB3E0 size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB3E0:
    .arm
    push     {r4, lr}                 @ 020EB3E0 10402de9
    mov      r4, #0                   @ 020EB3E4 0040a0e3
    add      r3, r0, r4, lsl #3       @ 020EB3E8 843180e0
    ldr      ip, [r3, #4]             @ 020EB3EC 04c093e5
    ldr      lr, [r3]                 @ 020EB3F0 00e093e5
    cmp      ip, #0                   @ 020EB3F4 00005ce3
    .thumb
loc_020EB3F8:
    movs     r0, r0                   @ 020EB3F8 0000
    lsls     r6, r3, #0xd             @ 020EB3FA 5e03
    movs     r6, r0                   @ 020EB3FC 0600
    lsrs     r3, r0, #2               @ 020EB3FE 8308
    movs     r1, r0                   @ 020EB400 0100
    lsls     r0, r4, #0xe             @ 020EB402 a003
    strh     r0, [r2]                 @ 020EB404 1080
    lsrs     r5, r7, #2               @ 020EB406 bd08
    ands     r1, r0                   @ 020EB408 0140
    b        loc_020EB916             @ 020EB40A 84e2
    .word    0xE3540008          @ 020EB40C
    .word    0xBAFFFFF4          @ 020EB410
    .word    0xE3A00000          @ 020EB414
    .word    0xE8BD8010          @ 020EB418

@ ======================================================================
@ sub_020EB41C  [arm]  addr=0x020EB41C size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB41C:
    .arm
    push     {r4, lr}                 @ 020EB41C 10402de9
    mov      r4, #0                   @ 020EB420 0040a0e3

@ ======================================================================
@ sub_020EB424  [arm]  addr=0x020EB424 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB424
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EB424:
    .arm
    add      r3, r0, r4, lsl #3       @ 020EB424 843180e0
    ldr      ip, [r3, #4]             @ 020EB428 04c093e5
    ldr      lr, [r3]                 @ 020EB42C 00e093e5
    cmp      r2, ip                   @ 020EB430 0c0052e1
    cmpeq    r1, lr                   @ 020EB434 0e005101
    moveq    r0, #0                   @ 020EB438 0000a003
    streq    r0, [r3]                 @ 020EB43C 00008305
    streq    r0, [r3, #4]             @ 020EB440 04008305
    moveq    r0, #1                   @ 020EB444 0100a003
    popeq    {r4, pc}                 @ 020EB448 1080bd08
    add      r4, r4, #1               @ 020EB44C 014084e2
    cmp      r4, #8                   @ 020EB450 080054e3
    blt      sub_020EB424             @ 020EB454 f2ffffba
    mov      r0, #0                   @ 020EB458 0000a0e3
    pop      {r4, pc}                 @ 020EB45C 1080bde8
    .word    0xE3510008          @ 020EB460
    .word    0x23A00000          @ 020EB464
    .word    0x21A01000          @ 020EB468
    .word    0x30801181          @ 020EB46C
    .word    0x38910003          @ 020EB470
    .word    0xE12FFF1E          @ 020EB474

@ ======================================================================
@ sub_020EB478  [arm]  addr=0x020EB478 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 2 known site(s)
@ ======================================================================
sub_020EB478:
    .arm
    push     {r3, lr}                 @ 020EB478 08402de9
    ldr      r0, [pc, #0x14]          @ 020EB47C 14009fe5
    ldr      r0, [r0]                 @ 020EB480 000090e5
    cmp      r0, #0                   @ 020EB484 000050e3
    moveq    r0, #0                   @ 020EB488 0000a003
    popeq    {r3, pc}                 @ 020EB48C 0880bd08
    bl       task_find_by_id          @ 020EB490 3137feeb
    pop      {r3, pc}                 @ 020EB494 0880bde8

@ ======================================================================
@ sub_020EB498  [thumb]  addr=0x020EB498 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB498:
    .thumb
    push     {r2, r4, r5, lr}         @ 020EB498 34b5
    lsls     r3, r4, #8               @ 020EB49A 2302

@ ======================================================================
@ sub_020EB49C  [thumb]  addr=0x020EB49C size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB49C:
    .thumb
    eors     r0, r6                   @ 020EB49C 7040
    push.w   {r6, lr}                 @ 020EB49E 2de94040
    b        loc_020EAFE4             @ 020EB4A2 9fe5
    .word    0xE1A06000          @ 020EB4A4
    .word    0xE5940000          @ 020EB4A8
    .word    0xE1A05001          @ 020EB4AC
    .word    0xE3500000          @ 020EB4B0
    .word    0x13A00000          @ 020EB4B4
    .hword   0x8070              @ 020EB4B8
loc_020EB4BA:
    adds     r5, r7, r2               @ 020EB4BA bd18
    movs     r0, r5                   @ 020EB4BC 2800
    b        loc_020EB000             @ 020EB4BE 9fe5
    .word    0xE59F1028          @ 020EB4C0
    .word    0xE3A02C02          @ 020EB4C4
    .word    0xEBFE36DC          @ 020EB4C8
    .word    0xE5903014          @ 020EB4CC
    .word    0xE1A01006          @ 020EB4D0
    .word    0xE1A02005          @ 020EB4D4
    .word    0xE5843000          @ 020EB4D8
    .word    0xEB000097          @ 020EB4DC
    .word    0xE3A00001          @ 020EB4E0
    .word    0xE8BD8070          @ 020EB4E4

@ ======================================================================
@ sub_020EB4E8  [thumb]  addr=0x020EB4E8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB4E8:
    .thumb
    push     {r2, r4, r5, lr}         @ 020EB4E8 34b5
    lsls     r3, r4, #8               @ 020EB4EA 2302

@ ======================================================================
@ sub_020EB4EC  [thumb]  addr=0x020EB4EC size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB4EC:
    .thumb
    push     {r3, r6, lr}             @ 020EB4EC 48b5
    lsls     r6, r1, #8               @ 020EB4EE 0e02
    .word    0x020EB72C          @ 020EB4F0

@ ======================================================================
@ sub_020EB4F4  [arm]  addr=0x020EB4F4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB478
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB4F4:
    .arm
    push     {r3, lr}                 @ 020EB4F4 08402de9
    bl       sub_020EB478             @ 020EB4F8 deffffeb
    cmp      r0, #0                   @ 020EB4FC 000050e3
    ldrne    r0, [r0, #0x20]          @ 020EB500 20009015
    mvneq    r0, #0                   @ 020EB504 0000e003
    pop      {r3, pc}                 @ 020EB508 0880bde8

@ ======================================================================
@ sub_020EB50C  [arm]  addr=0x020EB50C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB478
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB50C:
    .arm
    push     {r3, lr}                 @ 020EB50C 08402de9
    bl       sub_020EB478             @ 020EB510 d8ffffeb
    cmp      r0, #0                   @ 020EB514 000050e3
    moveq    r0, #0                   @ 020EB518 0000a003
    movne    r1, #1                   @ 020EB51C 0110a013
    strne    r1, [r0, #0x1c]          @ 020EB520 1c108015
    movne    r0, r1                   @ 020EB524 0100a011
    pop      {r3, pc}                 @ 020EB528 0880bde8
    .word    0xE59F0010          @ 020EB52C
    .word    0xE5900000          @ 020EB530
    .word    0xE3500000          @ 020EB534
    .word    0x03A00001          @ 020EB538
    .word    0x13A00000          @ 020EB53C
    .word    0xE12FFF1E          @ 020EB540

@ ======================================================================
@ sub_020EB544  [thumb]  addr=0x020EB544 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB544:
    .thumb
    push     {r2, r4, r5, lr}         @ 020EB544 34b5
    lsls     r3, r4, #8               @ 020EB546 2302

@ ======================================================================
@ sub_020EB548  [thumb]  addr=0x020EB548 size=0x1F4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB548:
    .thumb
    lsrs     r0, r7                   @ 020EB548 f840
    .hword   0xE92D              @ 020EB54A
    .hword   0xD0D0              @ 020EB54C
loc_020EB54E:
    b        loc_020EB9EC             @ 020EB54E 4de2
    .word    0xEBFE36FA          @ 020EB550
    .word    0xE1A06000          @ 020EB554
    .word    0xE3A05000          @ 020EB558
    .word    0xE5963024          @ 020EB55C
    .word    0xE59F21BC          @ 020EB560
    .word    0xE1A00005          @ 020EB564
    .word    0xE3A01004          @ 020EB568
    .word    0xEBFE3FA6          @ 020EB56C
    .word    0xE5961024          @ 020EB570
    .word    0xE351000A          @ 020EB574
    .word    0xCA000004          @ 020EB578
    .word    0xAA00003C          @ 020EB57C
    .word    0xE3510000          @ 020EB580
    .word    0x0A00000B          @ 020EB584
    .word    0xE28DD0D0          @ 020EB588
    .word    0xE8BD80F8          @ 020EB58C
    .word    0xE3510FFA          @ 020EB590
    .word    0xCA000002          @ 020EB594
    .word    0x0A000049          @ 020EB598
    .word    0xE28DD0D0          @ 020EB59C
    .word    0xE8BD80F8          @ 020EB5A0
    .word    0xE59F017C          @ 020EB5A4
    .word    0xE1510000          @ 020EB5A8
    .word    0x0A00004E          @ 020EB5AC
    .word    0xE28DD0D0          @ 020EB5B0
    .word    0xE8BD80F8          @ 020EB5B4
    .word    0xE5960050          @ 020EB5B8
    .word    0xE5900004          @ 020EB5BC
    .word    0xE1D000FE          @ 020EB5C0
    .word    0xEB006BAA          @ 020EB5C4
    .word    0xE3A0E001          @ 020EB5C8
    .word    0xE1A04000          @ 020EB5CC
    .word    0xE3A01008          @ 020EB5D0
    .word    0xE3A0300B          @ 020EB5D4
    .word    0xE3A0C00D          @ 020EB5D8
    .word    0xE58D106C          @ 020EB5DC
    .word    0xE3A0701C          @ 020EB5E0
    .hword   0x3070              @ 020EB5E4
loc_020EB5E6:
    b        loc_020EB104             @ 020EB5E6 8de5
    .word    0xE28D2078          @ 020EB5E8
    .word    0xE1A00005          @ 020EB5EC
    .word    0xE1A01004          @ 020EB5F0
    .word    0xE1A03007          @ 020EB5F4
    .word    0xE58DC074          @ 020EB5F8
    .word    0xE58D5060          @ 020EB5FC
    .word    0xE58DE064          @ 020EB600
    .word    0xE58DE068          @ 020EB604
    .word    0xEBFFF959          @ 020EB608
    .word    0xE28D0094          @ 020EB60C
    .word    0xE1A01005          @ 020EB610
    .word    0xE1A02007          @ 020EB614
    .word    0xEBFC725A          @ 020EB618
    .word    0xE1A00005          @ 020EB61C
    .word    0xE1A01004          @ 020EB620
    .word    0xE1A03007          @ 020EB624
    .word    0xE28D20B0          @ 020EB628
    .word    0xEBFFF950          @ 020EB62C
    .word    0xE2860030          @ 020EB630
    .word    0xE24DE010          @ 020EB634
    .word    0xE58D00CC          @ 020EB638
    .word    0xE28DC060          @ 020EB63C
    .word    0xE1A0500E          @ 020EB640
    .word    0xE3A04007          @ 020EB644
    .word    0xE8BC000F          @ 020EB648
    .word    0xE8A5000F          @ 020EB64C
    .word    0xE2544001          @ 020EB650
    .word    0x1AFFFFFB          @ 020EB654
    .word    0xE89E000F          @ 020EB658
    .word    0xEBFF2E4E          @ 020EB65C
    .word    0xEBFF2E3F          @ 020EB660
    .word    0xE3A0000A          @ 020EB664
    .word    0xE28DD0D0          @ 020EB668
    .word    0xE5860024          @ 020EB66C
    .word    0xE8BD80F8          @ 020EB670
    .word    0xEBFF2E82          @ 020EB674
    .word    0xE3500000          @ 020EB678
    .word    0x028DD0D0          @ 020EB67C
    .word    0x08BD80F8          @ 020EB680
    .word    0xE596204C          @ 020EB684
    .word    0xE1A00005          @ 020EB688
    .word    0xE2861030          @ 020EB68C
    .word    0xE282200E          @ 020EB690
    .word    0xE3A03012          @ 020EB694
    .word    0xEBFFF935          @ 020EB698
    .word    0xE596004C          @ 020EB69C
    .word    0xEB000B0C          @ 020EB6A0
    .word    0xE596004C          @ 020EB6A4
    .word    0xEB000679          @ 020EB6A8
    .word    0xE3A00001          @ 020EB6AC
    .word    0xE5860020          @ 020EB6B0
    .word    0xE3A00FFA          @ 020EB6B4
    .word    0xE28DD0D0          @ 020EB6B8
    .word    0xE5860024          @ 020EB6BC
    .word    0xE8BD80F8          @ 020EB6C0
    .hword   0x001C              @ 020EB6C4
loc_020EB6C6:
    b        loc_020EB1F6             @ 020EB6C6 96e5
    .word    0xE3500000          @ 020EB6C8
    .word    0x028DD0D0          @ 020EB6CC
    .word    0x08BD80F8          @ 020EB6D0
    .word    0xEB000AD6          @ 020EB6D4
    .word    0xEB00064C          @ 020EB6D8
    .word    0xE59F0044          @ 020EB6DC
    .word    0xE28DD0D0          @ 020EB6E0
    .word    0xE5860024          @ 020EB6E4
    .word    0xE8BD80F8          @ 020EB6E8
loc_020EB6EC:
    lsrs     r1, r3, #0xb             @ 020EB6EC d90a
    add.w    r0, r0, r0               @ 020EB6EE 00eb0000
    b        loc_020EBD96             @ 020EB6F2 50e3
    .word    0x028DD0D0          @ 020EB6F4
    .word    0x08BD80F8          @ 020EB6F8
    .word    0xEB00064C          @ 020EB6FC
    .word    0xE3500000          @ 020EB700
    .word    0x028DD0D0          @ 020EB704
    .word    0x08BD80F8          @ 020EB708
    .word    0xE1A00006          @ 020EB70C
    .word    0xEB000054          @ 020EB710
    .word    0xE1A00006          @ 020EB714
    .word    0xEBFE367E          @ 020EB718
    .word    0xE28DD0D0          @ 020EB71C
    .word    0xE8BD80F8          @ 020EB720
    .word    0x0215AF88          @ 020EB724 | ptr to string "DigiConvertNameStep=%d"
    .hword   0x03F2              @ 020EB728
loc_020EB72A:
    movs     r0, r0                   @ 020EB72A 0000
    movs     r0, r1                   @ 020EB72C 0800
    b        loc_020EB270             @ 020EB72E 9fe5
    .word    0xE3A01000          @ 020EB730
    .word    0xE5801000          @ 020EB734
    .word    0xE12FFF1E          @ 020EB738

@ ======================================================================
@ sub_020EB73C  [thumb]  addr=0x020EB73C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB73C:
    .thumb
    push     {r2, r4, r5, lr}         @ 020EB73C 34b5
    lsls     r3, r4, #8               @ 020EB73E 2302

@ ======================================================================
@ thunk_020EB740  [thumb]  addr=0x020EB740 size=0x128  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020EB740:
    .thumb
    rors     r0, r6                   @ 020EB740 f041
    .hword   0xE92D              @ 020EB742
    .word    0xE24DD058          @ 020EB744
    .word    0xE1A08000          @ 020EB748
    .word    0xE3A07000          @ 020EB74C
    .word    0xE1A00001          @ 020EB750
    .word    0xE5881028          @ 020EB754
    .word    0xE1A01002          @ 020EB758
    .word    0xE588701C          @ 020EB75C
    .word    0xE5887020          @ 020EB760
    .word    0xE5887024          @ 020EB764
    .word    0xE588202C          @ 020EB768
    .word    0xEBFF09CE          @ 020EB76C
    .word    0xE588004C          @ 020EB770
    .word    0xE1D000FC          @ 020EB774
    .word    0xEBFF0416          @ 020EB778
    .word    0xE5880050          @ 020EB77C
    .word    0xE3A00061          @ 020EB780
    .word    0xE58D0034          @ 020EB784
    .word    0xE3A00014          @ 020EB788
    .word    0xE3A06003          @ 020EB78C
    .word    0xE5CD004C          @ 020EB790
    .word    0xE58D7038          @ 020EB794
    .word    0xE58D703C          @ 020EB798
    .word    0xE5CD604D          @ 020EB79C
    .word    0xE28D1034          @ 020EB7A0
    .word    0xE3A05001          @ 020EB7A4
    .word    0xE58D1000          @ 020EB7A8
    .word    0xE3A0001A          @ 020EB7AC
    .word    0xE1A01005          @ 020EB7B0
    .word    0xE1A02007          @ 020EB7B4
    .word    0xE1A03007          @ 020EB7B8
    .word    0xEBFE647A          @ 020EB7BC
    .word    0xE5880054          @ 020EB7C0
    .hword   0x0002              @ 020EB7C4
loc_020EB7C6:
    b        loc_020EBF0A             @ 020EB7C6 a0e3
    .word    0xE3A0400A          @ 020EB7C8
    .word    0xE58D0020          @ 020EB7CC
    .word    0xE5CD002A          @ 020EB7D0
    .word    0xE5CD002F          @ 020EB7D4
    .word    0xE3A00006          @ 020EB7D8
    .word    0xE1CD02B6          @ 020EB7DC
    .word    0xE3A0000B          @ 020EB7E0
    .word    0xE5CD0029          @ 020EB7E4
    .word    0xE3A00007          @ 020EB7E8
    .word    0xE5CD0031          @ 020EB7EC
    .word    0xE3A00008          @ 020EB7F0
    .word    0xE5CD0032          @ 020EB7F4
    .word    0xE28D001C          @ 020EB7F8
    .word    0xE58D501C          @ 020EB7FC
    .word    0xE1CD52B4          @ 020EB800
    .word    0xE5CD702B          @ 020EB804
    .word    0xE1CD52BC          @ 020EB808
    .word    0xE5CD502E          @ 020EB80C
    .word    0xE5CD6030          @ 020EB810
    .word    0xE5CD4028          @ 020EB814
    .word    0xEB000A6C          @ 020EB818
    .word    0xE3A000C8          @ 020EB81C
    .word    0xE58D000C          @ 020EB820
    .word    0xE3A00098          @ 020EB824
    .word    0xE58D0010          @ 020EB828
    .word    0xE58D5004          @ 020EB82C
    .word    0xE5CD4014          @ 020EB830
    .word    0xE5CD4019          @ 020EB834
    .word    0xE5CD7015          @ 020EB838
    .word    0xE5CD7018          @ 020EB83C
    .word    0xE5CD6016          @ 020EB840
    .word    0xE5CD6017          @ 020EB844
    .word    0xE28D0004          @ 020EB848
    .word    0xEB0005D6          @ 020EB84C
    .word    0xE598004C          @ 020EB850
    .word    0xEB000A9F          @ 020EB854
    .word    0xE598004C          @ 020EB858
    .word    0xEB00060C          @ 020EB85C
    .word    0xE28DD058          @ 020EB860
    .word    0xE8BD81F0          @ 020EB864

@ ======================================================================
@ sub_020EB868  [arm]  addr=0x020EB868 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB868:
    .arm
    push     {r3, r4, r5, lr}         @ 020EB868 38402de9
    mov      r5, r0                   @ 020EB86C 0050a0e1
    ldr      r0, [r5, #0x54]          @ 020EB870 540095e5
    mvn      r4, #0                   @ 020EB874 0040e0e3
    cmp      r0, r4                   @ 020EB878 040050e1
    popeq    {r3, r4, r5, pc}         @ 020EB87C 3880bd08
    bl       obj_destroy              @ 020EB880 4765feeb
    str      r4, [r5, #0x54]          @ 020EB884 544085e5
    pop      {r3, r4, r5, pc}         @ 020EB888 3880bde8

@ ======================================================================
@ sub_020EB88C  [arm]  addr=0x020EB88C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 3 known site(s)
@ ======================================================================
sub_020EB88C:
    .arm
    push     {r3, lr}                 @ 020EB88C 08402de9
    ldr      r0, [pc, #0x14]          @ 020EB890 14009fe5
    ldr      r0, [r0]                 @ 020EB894 000090e5
    cmp      r0, #0                   @ 020EB898 000050e3
    moveq    r0, #0                   @ 020EB89C 0000a003
    popeq    {r3, pc}                 @ 020EB8A0 0880bd08
    bl       task_find_by_id          @ 020EB8A4 2c36feeb
    pop      {r3, pc}                 @ 020EB8A8 0880bde8

@ ======================================================================
@ sub_020EB8AC  [thumb]  addr=0x020EB8AC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB8AC:
    .thumb
    push     {r3, r4, r5, lr}         @ 020EB8AC 38b5
    lsls     r3, r4, #8               @ 020EB8AE 2302

@ ======================================================================
@ sub_020EB8B0  [thumb]  addr=0x020EB8B0 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB8B0:
    .thumb
    ands     r0, r7                   @ 020EB8B0 3840
    push.w   {r3, r4, r5, lr}         @ 020EB8B2 2de93840
    b        loc_020EB3F8             @ 020EB8B6 9fe5
    .word    0xE1A05000          @ 020EB8B8
    .word    0xE5940000          @ 020EB8BC
    .word    0xE3500000          @ 020EB8C0
    .word    0x13A00000          @ 020EB8C4
    .word    0x18BD8038          @ 020EB8C8
    .word    0xE59F0024          @ 020EB8CC
    .word    0xE59F1024          @ 020EB8D0
    .word    0xE3A02C02          @ 020EB8D4
loc_020EB8D8:
    adds     r5, #0xd8                @ 020EB8D8 d835
    .hword   0xEBFE              @ 020EB8DA
    .word    0xE5902014          @ 020EB8DC
    .word    0xE1A01005          @ 020EB8E0
    .word    0xE5842000          @ 020EB8E4
    .word    0xEB00012E          @ 020EB8E8
    .word    0xE3A00001          @ 020EB8EC
    .word    0xE8BD8038          @ 020EB8F0

@ ======================================================================
@ sub_020EB8F4  [thumb]  addr=0x020EB8F4 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB8F4:
    .thumb
    push     {r3, r4, r5, lr}         @ 020EB8F4 38b5
    lsls     r3, r4, #8               @ 020EB8F6 2302
    cbnz     r0, #0x20eb91a           @ 020EB8F8 78b9
    lsls     r6, r1, #8               @ 020EB8FA 0e02
    pop      {r2, r4, r7, pc}         @ 020EB8FC 94bd
    .hword   0x020E              @ 020EB8FE

@ ======================================================================
@ sub_020EB900  [arm]  addr=0x020EB900 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB88C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB900:
    .arm
    push     {r3, lr}                 @ 020EB900 08402de9
    bl       sub_020EB88C             @ 020EB904 e0ffffeb
    cmp      r0, #0                   @ 020EB908 000050e3
    ldrne    r0, [r0, #0x24]          @ 020EB90C 24009015
    mvneq    r0, #0                   @ 020EB910 0000e003
    pop      {r3, pc}                 @ 020EB914 0880bde8

@ ======================================================================
@ sub_020EB918  [arm]  addr=0x020EB918 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB88C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB918:
    .arm
    push     {r3, lr}                 @ 020EB918 08402de9
    bl       sub_020EB88C             @ 020EB91C daffffeb
    cmp      r0, #0                   @ 020EB920 000050e3
    ldrne    r2, [r0, #0x34]          @ 020EB924 34209015
    ldrne    r1, [r0, #0x38]          @ 020EB928 38109015
    moveq    r2, #0                   @ 020EB92C 0020a003
    moveq    r1, r2                   @ 020EB930 0210a001
    mov      r0, r2                   @ 020EB934 0200a0e1
    pop      {r3, pc}                 @ 020EB938 0880bde8

@ ======================================================================
@ sub_020EB93C  [arm]  addr=0x020EB93C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EB88C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB93C:
    .arm
    push     {r3, lr}                 @ 020EB93C 08402de9
    bl       sub_020EB88C             @ 020EB940 d1ffffeb
    cmp      r0, #0                   @ 020EB944 000050e3
    moveq    r0, #0                   @ 020EB948 0000a003
    movne    r1, #1                   @ 020EB94C 0110a013
    strne    r1, [r0, #0x20]          @ 020EB950 20108015
    movne    r0, r1                   @ 020EB954 0100a011
    pop      {r3, pc}                 @ 020EB958 0880bde8
    .word    0xE59F0010          @ 020EB95C
    .word    0xE5900000          @ 020EB960
    .word    0xE3500000          @ 020EB964
    .word    0x03A00001          @ 020EB968
    .word    0x13A00000          @ 020EB96C
    .word    0xE12FFF1E          @ 020EB970

@ ======================================================================
@ sub_020EB974  [thumb]  addr=0x020EB974 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB974:
    .thumb
    push     {r3, r4, r5, lr}         @ 020EB974 38b5
    lsls     r3, r4, #8               @ 020EB976 2302

@ ======================================================================
@ sub_020EB978  [thumb]  addr=0x020EB978 size=0x23A  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EB978:
    .thumb
    rors     r0, r6                   @ 020EB978 f041
    .hword   0xE92D              @ 020EB97A
    .word    0xE24DD010          @ 020EB97C
    .word    0xE3A05002          @ 020EB980
    .word    0xE3A04001          @ 020EB984
    .word    0xEBFE35EC          @ 020EB988
    .word    0xE1A07000          @ 020EB98C
    .word    0xE3A06000          @ 020EB990
    .word    0xE5973028          @ 020EB994
    .word    0xE59F23E8          @ 020EB998
    .word    0xE1A00006          @ 020EB99C
    .word    0xE3A01004          @ 020EB9A0
    .word    0xEBFE3E98          @ 020EB9A4
    .word    0xE5971028          @ 020EB9A8
    .word    0xE59F83D8          @ 020EB9AC
    .word    0xE1510008          @ 020EB9B0
    .word    0xCA00001E          @ 020EB9B4
    .word    0xAA0000B4          @ 020EB9B8
    .word    0xE248000F          @ 020EB9BC
    .word    0xE1510000          @ 020EB9C0
    .word    0xCA000016          @ 020EB9C4
    .word    0xE2510FFA          @ 020EB9C8
    .word    0x508FF100          @ 020EB9CC
    .word    0xEA00000F          @ 020EB9D0
    .word    0xEA00003E          @ 020EB9D4
    .word    0xEA0000E8          @ 020EB9D8
    .word    0xEA0000E7          @ 020EB9DC
    .word    0xEA0000E6          @ 020EB9E0
    .word    0xEA0000E5          @ 020EB9E4
    .word    0xEA0000E4          @ 020EB9E8
loc_020EB9EC:
    lsls     r3, r4, #3               @ 020EB9EC e300
    and.w    r0, r0, r2, asr #3       @ 020EB9EE 00eae200
    and.w    r0, r0, r1, asr #3       @ 020EB9F2 00eae100
    and.w    r0, r0, r0, asr #3       @ 020EB9F6 00eae000
    and.w    r0, r0, ip, rrx          @ 020EB9FA 00ea3c00
    and.w    r0, r0, r5, lsl #1       @ 020EB9FE 00ea4500
    and.w    r0, r0, ip, lsl #1       @ 020EBA02 00ea4c00
    and.w    r0, r0, sl, lsr #1       @ 020EBA06 00ea5a00
    and.w    r0, r0, sb, asr #1       @ 020EBA0A 00ea6900
    and.w    r0, r0, r7, ror #1       @ 020EBA0E 00ea7700
    and.w    r0, r0, r0               @ 020EBA12 00ea0000
    b        loc_020EC0BC             @ 020EBA16 51e3
    .word    0x0A000017          @ 020EBA18
    .word    0xE28DD010          @ 020EBA1C
    .word    0xE8BD81F0          @ 020EBA20
    .word    0xE3510FFF          @ 020EBA24
    .word    0x0A000082          @ 020EBA28
    .word    0xE28DD010          @ 020EBA2C
    .word    0xE8BD81F0          @ 020EBA30
    .word    0xE3510E7D          @ 020EBA34
    .word    0xCA000004          @ 020EBA38
    .word    0xAA0000A6          @ 020EBA3C
loc_020EBA40:
    lsrs     r1, r0, #0x19            @ 020EBA40 410e
    b        loc_020EC0E8             @ 020EBA42 51e3
    .word    0x0A000098          @ 020EBA44
    .word    0xE28DD010          @ 020EBA48
    .word    0xE8BD81F0          @ 020EBA4C
    .word    0xE2880FF5          @ 020EBA50
    .word    0xE1510000          @ 020EBA54
    .word    0xCA000002          @ 020EBA58
    .word    0x0A0000AF          @ 020EBA5C
    .word    0xE28DD010          @ 020EBA60
    .word    0xE8BD81F0          @ 020EBA64
    .word    0xE59F0320          @ 020EBA68
    .word    0xE1510000          @ 020EBA6C
    .word    0x0A0000BC          @ 020EBA70
    .word    0xE28DD010          @ 020EBA74
    .word    0xE8BD81F0          @ 020EBA78
    .word    0xE597001C          @ 020EBA7C
    .word    0xE3500000          @ 020EBA80
    .word    0x159F0304          @ 020EBA84
    .word    0x128DD010          @ 020EBA88
    .word    0x15870028          @ 020EBA8C
    .word    0x18BD81F0          @ 020EBA90
    .word    0xE3A0100C          @ 020EBA94
    .word    0xE3A00000          @ 020EBA98
    .word    0xE58D1000          @ 020EBA9C
    .word    0xE58D0004          @ 020EBAA0
    .word    0xE3A01003          @ 020EBAA4
    .word    0xE58D1008          @ 020EBAA8
    .word    0xE58D000C          @ 020EBAAC
    .word    0xE597202C          @ 020EBAB0
    .word    0xE1A03000          @ 020EBAB4
    .word    0xEB000642          @ 020EBAB8
    .word    0xE597002C          @ 020EBABC
    .word    0xEB0009EB          @ 020EBAC0
    .word    0xE3A00FFA          @ 020EBAC4
    .word    0xE28DD010          @ 020EBAC8
    .word    0xE5870028          @ 020EBACC
    .word    0xE8BD81F0          @ 020EBAD0
    .word    0xEB000868          @ 020EBAD4
    .word    0xE3500000          @ 020EBAD8
    .word    0x13A0001E          @ 020EBADC
    .word    0x1587003C          @ 020EBAE0
    .word    0x12800FF5          @ 020EBAE4
    .word    0xE28DD010          @ 020EBAE8
    .word    0x15870028          @ 020EBAEC
    .word    0xE8BD81F0          @ 020EBAF0
    .word    0xE597003C          @ 020EBAF4
    .word    0xE28DD010          @ 020EBAF8
    .word    0xE2400001          @ 020EBAFC
    .word    0xE587003C          @ 020EBB00
    .word    0xE3500000          @ 020EBB04
    .word    0xD587503C          @ 020EBB08
    .word    0xD5876040          @ 020EBB0C
    .word    0xD2850FFD          @ 020EBB10
    .word    0xD5870028          @ 020EBB14
    .word    0xE8BD81F0          @ 020EBB18
    .word    0xE1A00004          @ 020EBB1C
    .word    0xEBFE377E          @ 020EBB20
    .word    0xE3500000          @ 020EBB24
    .word    0x1587503C          @ 020EBB28
    .word    0x13A00FFD          @ 020EBB2C
    .word    0xE28DD010          @ 020EBB30
    .word    0x15870028          @ 020EBB34
    .word    0xE8BD81F0          @ 020EBB38
    .word    0xE597003C          @ 020EBB3C
    .word    0xE2400001          @ 020EBB40
    .word    0xE3500000          @ 020EBB44
    .word    0xC28DD010          @ 020EBB48
    .word    0xE587003C          @ 020EBB4C
    .word    0xC8BD81F0          @ 020EBB50
    .word    0xE1A00004          @ 020EBB54
    .word    0xE1A01006          @ 020EBB58
    .word    0xE1A02004          @ 020EBB5C
    .word    0xE1A03005          @ 020EBB60
    .word    0xEBFE3720          @ 020EBB64
    .word    0xE2840FFD          @ 020EBB68
    .word    0xE28DD010          @ 020EBB6C
    .word    0xE5870028          @ 020EBB70
    .word    0xE8BD81F0          @ 020EBB74
    .word    0xE1A00004          @ 020EBB78
    .word    0xEBFE3767          @ 020EBB7C
    .word    0xE3500000          @ 020EBB80
    .word    0x028DD010          @ 020EBB84
    .word    0x08BD81F0          @ 020EBB88
    .word    0xE5970040          @ 020EBB8C
    .word    0xE28DD010          @ 020EBB90
    .word    0xE2800001          @ 020EBB94
    .word    0xE5870040          @ 020EBB98
    .word    0xE3500002          @ 020EBB9C
    .word    0xE587503C          @ 020EBBA0
    .word    0xA2640FFE          @ 020EBBA4
    .word    0xA5870028          @ 020EBBA8
    .word    0xB2850FFD          @ 020EBBAC
    .hword   0x0028              @ 020EBBB0

@ ======================================================================
@ sub_020EBBB2  [thumb]  addr=0x020EBBB2 size=0x1F2  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EBBB2:
    .thumb
    push     {r0, r1, r2, r7, lr}     @ 020EBBB2 87b5
    strh     r0, [r6, #0xe]           @ 020EBBB4 f081
    pop.w    {r2, r3, r4, r5}         @ 020EBBB6 bde83c00
    b        loc_020EB6EC             @ 020EBBBA 97e5
    .word    0xE2400001          @ 020EBBBC
    .word    0xE3500000          @ 020EBBC0
    .word    0xC28DD010          @ 020EBBC4
    .word    0xE587003C          @ 020EBBC8
    .word    0xC8BD81F0          @ 020EBBCC
    .word    0xE1A00004          @ 020EBBD0
    .word    0xE1A01004          @ 020EBBD4
    .word    0xE1A02004          @ 020EBBD8
    .word    0xE1A03005          @ 020EBBDC
    .word    0xEBFE3701          @ 020EBBE0
    .word    0xE2640FFD          @ 020EBBE4
    .word    0xE28DD010          @ 020EBBE8
    .word    0xE5870028          @ 020EBBEC
    .word    0xE8BD81F0          @ 020EBBF0
    .word    0xE597003C          @ 020EBBF4
    .word    0xE2400001          @ 020EBBF8
    .word    0xE3500000          @ 020EBBFC
    .word    0xC28DD010          @ 020EBC00
    .word    0xE587003C          @ 020EBC04
    .word    0xC8BD81F0          @ 020EBC08
    .word    0xE1A00004          @ 020EBC0C
    .word    0xE1A01004          @ 020EBC10
    .word    0xE1A02004          @ 020EBC14
    .word    0xE3A0303C          @ 020EBC18
    .word    0xEBFE36F2          @ 020EBC1C
    .word    0xE1A00004          @ 020EBC20
    .word    0xEB00084B          @ 020EBC24
    .word    0xE3A00FFF          @ 020EBC28
    .word    0xE28DD010          @ 020EBC2C
    .word    0xE5870028          @ 020EBC30
    .word    0xE8BD81F0          @ 020EBC34
    .word    0xE1A00004          @ 020EBC38
    .word    0xEBFE3737          @ 020EBC3C
    .word    0xE3500000          @ 020EBC40
    .word    0x028DD010          @ 020EBC44
    .word    0x08BD81F0          @ 020EBC48
    .word    0xE1A00005          @ 020EBC4C
    .word    0xEB000840          @ 020EBC50
    .word    0xE5970034          @ 020EBC54
    .word    0xE5971038          @ 020EBC58
    .word    0xEBFF0892          @ 020EBC5C
    .word    0xE3500000          @ 020EBC60
    .word    0x0A000000          @ 020EBC64
    .word    0xEB00099A          @ 020EBC68
    .word    0xE3A00001          @ 020EBC6C
    .word    0xE1A02000          @ 020EBC70
    .word    0xE3A01000          @ 020EBC74
    .word    0xE3A0303C          @ 020EBC78
    .word    0xEBFE36DA          @ 020EBC7C
    .word    0xE59F0104          @ 020EBC80
    .word    0xE28DD010          @ 020EBC84
    .word    0xE5870028          @ 020EBC88
    .word    0xE8BD81F0          @ 020EBC8C
    .word    0xE1A00004          @ 020EBC90
    .word    0xEBFE3721          @ 020EBC94
    .word    0xE3500000          @ 020EBC98
    .word    0x13A00E41          @ 020EBC9C
    .word    0xE28DD010          @ 020EBCA0
    .word    0x15870028          @ 020EBCA4
    .word    0xE8BD81F0          @ 020EBCA8
    .word    0xEBFE39C3          @ 020EBCAC
    .word    0xE3100001          @ 020EBCB0
    .word    0x1A000003          @ 020EBCB4
    .word    0xEBFE3DAC          @ 020EBCB8
    .word    0xE3500000          @ 020EBCBC
    .word    0x028DD010          @ 020EBCC0
    .word    0x08BD81F0          @ 020EBCC4
    .word    0xE5874024          @ 020EBCC8
    .word    0xE3A00E7D          @ 020EBCCC
    .word    0xE28DD010          @ 020EBCD0
    .word    0xE5870028          @ 020EBCD4
    .word    0xE8BD81F0          @ 020EBCD8
    .word    0xE5970020          @ 020EBCDC
    .word    0xE3500000          @ 020EBCE0
    .word    0x028DD010          @ 020EBCE4
    .word    0x08BD81F0          @ 020EBCE8
    .word    0xEB000950          @ 020EBCEC
    .word    0xEB000827          @ 020EBCF0
    .word    0xE597001C          @ 020EBCF4
    .word    0xE3500001          @ 020EBCF8
    .word    0x02880FF5          @ 020EBCFC
    .word    0x028DD010          @ 020EBD00
    .word    0x05870028          @ 020EBD04
    .word    0x08BD81F0          @ 020EBD08
    .word    0xEB0007E4          @ 020EBD0C
    .word    0xE2880FF5          @ 020EBD10
    .word    0xE28DD010          @ 020EBD14
    .word    0xE5870028          @ 020EBD18
    .word    0xE8BD81F0          @ 020EBD1C
    .hword   0x07E7              @ 020EBD20
loc_020EBD22:
    add.w    r0, r0, r0               @ 020EBD22 00eb0000
    b        loc_020EC3CA             @ 020EBD26 50e3
    .word    0x028DD010          @ 020EBD28
    .word    0x08BD81F0          @ 020EBD2C
    .word    0xEB000948          @ 020EBD30
    .word    0xE3500000          @ 020EBD34
    .word    0x028DD010          @ 020EBD38
    .word    0x08BD81F0          @ 020EBD3C
    .word    0xEB00081B          @ 020EBD40
    .word    0xE3500000          @ 020EBD44
    .word    0x028DD010          @ 020EBD48
    .word    0x08BD81F0          @ 020EBD4C
loc_020EBD50:
    movs     r7, r0                   @ 020EBD50 0700
    b        loc_020EC096             @ 020EBD52 a0e1
    .word    0xEB000055          @ 020EBD54
    .word    0xE1A00007          @ 020EBD58
    .word    0xEBFE34ED          @ 020EBD5C
    .word    0xE28DD010          @ 020EBD60
    .word    0xE8BD81F0          @ 020EBD64
    .word    0xE3A00003          @ 020EBD68
    .word    0xEBFE36EB          @ 020EBD6C
    .word    0xE3500000          @ 020EBD70
    .word    0x15874024          @ 020EBD74
    .word    0x13A00E7D          @ 020EBD78
    .word    0x15870028          @ 020EBD7C
    .word    0xE28DD010          @ 020EBD80
    .word    0xE8BD81F0          @ 020EBD84
    .hword   0xAFA0              @ 020EBD88
loc_020EBD8A:
    lsls     r5, r2, #8               @ 020EBD8A 1502
    lsls     r6, r0, #0x10            @ 020EBD8C 0604
    movs     r0, r0                   @ 020EBD8E 0000
    lsrs     r0, r7, #0xe             @ 020EBD90 b80b
loc_020EBD92:
    movs     r0, r0                   @ 020EBD92 0000
    movs     r0, r1                   @ 020EBD94 0800
loc_020EBD96:
    b        loc_020EB8D8             @ 020EBD96 9fe5
    .word    0xE3A01000          @ 020EBD98
    .word    0xE5801000          @ 020EBD9C
    .word    0xE12FFF1E          @ 020EBDA0

@ ======================================================================
@ sub_020EBDA4  [thumb]  addr=0x020EBDA4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EBDA4:
    .thumb
    push     {r3, r4, r5, lr}         @ 020EBDA4 38b5
    lsls     r3, r4, #8               @ 020EBDA6 2302

@ ======================================================================
@ sub_020EBDA8  [thumb]  addr=0x020EBDA8 size=0x108  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EBDA8:
    .thumb
    mvns     r0, r7                   @ 020EBDA8 f843
    .hword   0xE92D              @ 020EBDAA
    .word    0xE24DD028          @ 020EBDAC
    .word    0xE1A09000          @ 020EBDB0
    .word    0xE3A08000          @ 020EBDB4
    .word    0xE1A00001          @ 020EBDB8
    .word    0xE589102C          @ 020EBDBC
    .word    0xE5898020          @ 020EBDC0
    .word    0xE5898024          @ 020EBDC4
    .word    0xE5898028          @ 020EBDC8
    .word    0xE589801C          @ 020EBDCC
    .word    0xEBFF0A4C          @ 020EBDD0
    .word    0xE1A01000          @ 020EBDD4
    .word    0xE3A07001          @ 020EBDD8
    .word    0xE599002C          @ 020EBDDC
    .word    0xE1A02007          @ 020EBDE0
    .word    0xE5891030          @ 020EBDE4
    .word    0xEBFF0846          @ 020EBDE8
    .word    0xE3A06004          @ 020EBDEC
    .word    0xE5890034          @ 020EBDF0
    .word    0xE5891038          @ 020EBDF4
    .word    0xE1A01008          @ 020EBDF8
    .word    0xE1A02006          @ 020EBDFC
    .word    0xE2890044          @ 020EBE00
    .word    0xEBFC705F          @ 020EBE04
    .word    0xE2460005          @ 020EBE08
    .word    0xE5890044          @ 020EBE0C
    .word    0xE3A00002          @ 020EBE10
    .word    0xE3A05008          @ 020EBE14
    .word    0xE3A04007          @ 020EBE18
    .word    0xE58D0014          @ 020EBE1C
    .word    0xE5CD001E          @ 020EBE20
    .word    0xE5CD0023          @ 020EBE24
    .word    0xE3A0000A          @ 020EBE28
    .word    0xE5CD001C          @ 020EBE2C
    .word    0xE3A00009          @ 020EBE30
    .word    0xE5CD001D          @ 020EBE34
    .word    0xE3A00003          @ 020EBE38
    .word    0xE5CD0024          @ 020EBE3C
    .word    0xE3A00005          @ 020EBE40
    .word    0xE5CD0026          @ 020EBE44
    .word    0xE28D0010          @ 020EBE48
    .word    0xE58D7010          @ 020EBE4C
    .word    0xE5CD701F          @ 020EBE50
    .word    0xE1CD72B0          @ 020EBE54
    .word    0xE5CD7022          @ 020EBE58
    .word    0xE5CD6025          @ 020EBE5C
    .word    0xE1CD51B8          @ 020EBE60
    .word    0xE1CD41BA          @ 020EBE64
    .word    0xEB0008D8          @ 020EBE68
    .word    0xE5CD500C          @ 020EBE6C
    .word    0xE58D7000          @ 020EBE70
    .word    0xE58D7004          @ 020EBE74
    .word    0xE5CD700E          @ 020EBE78
    .word    0xE1CD40B8          @ 020EBE7C
    .word    0xE5CD400D          @ 020EBE80
    .word    0xE1CD80BA          @ 020EBE84
    .word    0xE5CD800F          @ 020EBE88
    .word    0xE5991030          @ 020EBE8C
    .word    0xE28D0000          @ 020EBE90
    .word    0xEB00079A          @ 020EBE94
    .word    0xE2890048          @ 020EBE98
    .word    0xE1A01008          @ 020EBE9C
    .word    0xE1A02006          @ 020EBEA0
    .word    0xEBFC7037          @ 020EBEA4
    .word    0xE28DD028          @ 020EBEA8
    .word    0xE8BD83F8          @ 020EBEAC

@ ======================================================================
@ sub_020EBEB0  [arm]  addr=0x020EBEB0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EBEB0:
    .arm
    push     {r3, r4, r5, lr}         @ 020EBEB0 38402de9
    mov      r5, r0                   @ 020EBEB4 0050a0e1
    ldr      r0, [r5, #0x44]          @ 020EBEB8 440095e5
    mvn      r4, #0                   @ 020EBEBC 0040e0e3
    cmp      r0, r4                   @ 020EBEC0 040050e1
    popeq    {r3, r4, r5, pc}         @ 020EBEC4 3880bd08
    bl       obj_destroy              @ 020EBEC8 b563feeb
    str      r4, [r5, #0x44]          @ 020EBECC 444085e5
    pop      {r3, r4, r5, pc}         @ 020EBED0 3880bde8

@ ======================================================================
@ sub_020EBED4  [arm]  addr=0x020EBED4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 2 known site(s)
@ ======================================================================
sub_020EBED4:
    .arm
    push     {r3, lr}                 @ 020EBED4 08402de9
    ldr      r0, [pc, #0x14]          @ 020EBED8 14009fe5
    ldr      r0, [r0]                 @ 020EBEDC 000090e5
    cmp      r0, #0                   @ 020EBEE0 000050e3
    moveq    r0, #0                   @ 020EBEE4 0000a003
    popeq    {r3, pc}                 @ 020EBEE8 0880bd08
    bl       task_find_by_id          @ 020EBEEC 9a34feeb
    pop      {r3, pc}                 @ 020EBEF0 0880bde8

@ ======================================================================
@ sub_020EBEF4  [thumb]  addr=0x020EBEF4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EBEF4:
    .thumb
    push     {r2, r3, r4, r5, lr}     @ 020EBEF4 3cb5
    lsls     r3, r4, #8               @ 020EBEF6 2302

@ ======================================================================
@ sub_020EBEF8  [thumb]  addr=0x020EBEF8 size=0xA4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EBEF8:
    .thumb
    lsrs     r0, r7                   @ 020EBEF8 f840
    push.w   {r3, r4, r7, ip, lr}     @ 020EBEFA 2de99850
    b        loc_020EBA40             @ 020EBEFE 9fe5
    .word    0xE5950000          @ 020EBF00
    .word    0xE3500000          @ 020EBF04
    .hword   0x0000              @ 020EBF08
loc_020EBF0A:
    asrs     r0, r4, #0xe             @ 020EBF0A a013
    strh     r0, [r7, #6]             @ 020EBF0C f880
    adds     r5, r7, r2               @ 020EBF0E bd18
    movs     r2, r1                   @ 020EBF10 0a00
    b        loc_020EC656             @ 020EBF12 a0e3
    .word    0xEBFE5EFC          @ 020EBF14
    .word    0xE59F0080          @ 020EBF18
    .word    0xE59F1080          @ 020EBF1C
    .word    0xE3A02C02          @ 020EBF20
    .word    0xEBFE3445          @ 020EBF24
    .word    0xE1A04000          @ 020EBF28
    .word    0xE5940014          @ 020EBF2C
    .word    0xE3A07000          @ 020EBF30
    .word    0xE5850000          @ 020EBF34
    .word    0xE584701C          @ 020EBF38
    .word    0xE5847020          @ 020EBF3C
    .word    0xE284002C          @ 020EBF40
    .word    0xE5847024          @ 020EBF44
    .word    0xEB001393          @ 020EBF48
    .word    0xE3A06001          @ 020EBF4C
    .word    0xE3A05008          @ 020EBF50
    .word    0xE1A00006          @ 020EBF54
    .word    0xE1A01005          @ 020EBF58
    .word    0xEBFEE67B          @ 020EBF5C
    .word    0xE2451009          @ 020EBF60
    .word    0xE5840044          @ 020EBF64
loc_020EBF68:
    movs     r1, r0                   @ 020EBF68 0100
    b        loc_020EC20E             @ 020EBF6A 50e1
    .word    0x1A000008          @ 020EBF6C
    .word    0xEBFEE694          @ 020EBF70
    .word    0xE1A01006          @ 020EBF74
    .word    0xE1A02005          @ 020EBF78
    .word    0xE1A03007          @ 020EBF7C
    .word    0xE5840044          @ 020EBF80
    .word    0xEBFEE5B3          @ 020EBF84
    .word    0xE594001C          @ 020EBF88
    .word    0xE3800004          @ 020EBF8C
    .word    0xE584001C          @ 020EBF90
    .word    0xE3A00001          @ 020EBF94
    .word    0xE8BD80F8          @ 020EBF98

@ ======================================================================
@ sub_020EBF9C  [thumb]  addr=0x020EBF9C size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EBF9C:
    .thumb
    push     {r2, r3, r4, r5, lr}     @ 020EBF9C 3cb5
    lsls     r3, r4, #8               @ 020EBF9E 2302
    .word    0x020EC000          @ 020EBFA0 | func pointer -> sub_020EC000
    .word    0x020EC404          @ 020EBFA4 | func pointer -> display_020EC404

@ ======================================================================
@ sub_020EBFA8  [arm]  addr=0x020EBFA8 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EBED4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EBFA8:
    .arm
    push     {r3, lr}                 @ 020EBFA8 08402de9
    bl       sub_020EBED4             @ 020EBFAC c8ffffeb
    cmp      r0, #0                   @ 020EBFB0 000050e3
    ldrne    r0, [r0, #0x20]          @ 020EBFB4 20009015
    mvneq    r0, #0                   @ 020EBFB8 0000e003
    pop      {r3, pc}                 @ 020EBFBC 0880bde8

@ ======================================================================
@ sub_020EBFC0  [arm]  addr=0x020EBFC0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EBED4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EBFC0:
    .arm
    push     {r3, lr}                 @ 020EBFC0 08402de9
    bl       sub_020EBED4             @ 020EBFC4 c2ffffeb
    cmp      r0, #0                   @ 020EBFC8 000050e3
    moveq    r0, #0                   @ 020EBFCC 0000a003
    ldrne    r1, [r0, #0x1c]          @ 020EBFD0 1c109015
    orrne    r1, r1, #1               @ 020EBFD4 01108113
    strne    r1, [r0, #0x1c]          @ 020EBFD8 1c108015
    movne    r0, #1                   @ 020EBFDC 0100a013
    pop      {r3, pc}                 @ 020EBFE0 0880bde8

@ ======================================================================
@ sub_020EBFE4  [arm]  addr=0x020EBFE4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EBFE4:
    .arm
    ldr      r0, [pc, #0x10]          @ 020EBFE4 10009fe5
    ldr      r0, [r0]                 @ 020EBFE8 000090e5
    cmp      r0, #0                   @ 020EBFEC 000050e3
    moveq    r0, #1                   @ 020EBFF0 0100a003
    movne    r0, #0                   @ 020EBFF4 0000a013
    bx       lr                       @ 020EBFF8 1eff2fe1

@ ======================================================================
@ sub_020EBFFC  [thumb]  addr=0x020EBFFC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EBFFC:
    .thumb
    push     {r2, r3, r4, r5, lr}     @ 020EBFFC 3cb5
    lsls     r3, r4, #8               @ 020EBFFE 2302

@ ======================================================================
@ sub_020EC000  [thumb]  addr=0x020EC000 size=0x1EA  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC000:
    .thumb
    lsrs     r0, r7                   @ 020EC000 f840
    .hword   0xE92D              @ 020EC002
    .word    0xE24DD008          @ 020EC004
    .word    0xE3A06000          @ 020EC008
    .word    0xE3A05003          @ 020EC00C
    .word    0xEBFE344A          @ 020EC010
    .word    0xE59F13D4          @ 020EC014
    .word    0xE1A04000          @ 020EC018
    .word    0xE5910004          @ 020EC01C
    .word    0xE5911000          @ 020EC020
    .word    0xE58D0004          @ 020EC024
    .word    0xE58D1000          @ 020EC028
    .word    0xE5941024          @ 020EC02C
    .word    0xE28D7000          @ 020EC030
    .word    0xE3510E4B          @ 020EC034
    .word    0xCA000018          @ 020EC038
    .word    0xAA000099          @ 020EC03C
    .word    0xE35100C8          @ 020EC040
    .word    0xCA000009          @ 020EC044
    .word    0xAA00004D          @ 020EC048
    .word    0xE3510000          @ 020EC04C
    .word    0xCA000002          @ 020EC050
    .word    0x0A00002D          @ 020EC054
    .word    0xE28DD008          @ 020EC058
    .word    0xE8BD80F8          @ 020EC05C
    .word    0xE3510064          @ 020EC060
    .word    0x0A000038          @ 020EC064
    .word    0xE28DD008          @ 020EC068
    .word    0xE8BD80F8          @ 020EC06C
    .word    0xE3510FFA          @ 020EC070
    .word    0xCA000004          @ 020EC074
    .word    0xAA000067          @ 020EC078
    .word    0xE3510F4B          @ 020EC07C
    .word    0x0A00004A          @ 020EC080
    .word    0xE28DD008          @ 020EC084
    .word    0xE8BD80F8          @ 020EC088
    .word    0xE59F0360          @ 020EC08C
    .word    0xE1510000          @ 020EC090
    .hword   0x0073              @ 020EC094
loc_020EC096:
    lsrs     r0, r0, #8               @ 020EC096 000a
    beq      loc_020EC0AC             @ 020EC098 08d0
    b        loc_020EC5B8             @ 020EC09A 8de2
    .word    0xE8BD80F8          @ 020EC09C
    .word    0xE59F5350          @ 020EC0A0
    .word    0xE1510005          @ 020EC0A4
    .word    0xCA00000A          @ 020EC0A8
loc_020EC0AC:
    lsls     r4, r4, #2               @ 020EC0AC a400
    add      r2, sp, #0               @ 020EC0AE 00aa
    lsrs     r2, r6, #0x18            @ 020EC0B0 320e
    b        loc_020EC540             @ 020EC0B2 45e2
    .word    0xE1510000          @ 020EC0B4
    .word    0xCA000002          @ 020EC0B8
loc_020EC0BC:
    lsls     r5, r0, #2               @ 020EC0BC 8500
    lsrs     r0, r0, #8               @ 020EC0BE 000a
    beq      loc_020EC0D4             @ 020EC0C0 08d0
    b        loc_020EC5E0             @ 020EC0C2 8de2
    .word    0xE8BD80F8          @ 020EC0C4
    .word    0xE3510E7D          @ 020EC0C8
    .word    0x0A00008E          @ 020EC0CC
    .word    0xE28DD008          @ 020EC0D0
loc_020EC0D4:
    strh     r0, [r7, #6]             @ 020EC0D4 f880
    pop.w    {r3, r6, r7}             @ 020EC0D6 bde8c800
    b        loc_020EC5E8             @ 020EC0DA 85e2
    .word    0xE1510000          @ 020EC0DC
    .word    0xCA000005          @ 020EC0E0
    .word    0xAA0000AE          @ 020EC0E4
loc_020EC0E8:
    lsls     r4, r4, #1               @ 020EC0E8 6400
    b        loc_020EC5F8             @ 020EC0EA 85e2
    .word    0xE1510000          @ 020EC0EC
    .word    0x0A0000A0          @ 020EC0F0
    .word    0xE28DD008          @ 020EC0F4
    .word    0xE8BD80F8          @ 020EC0F8
    .word    0xE59F02F8          @ 020EC0FC
    .word    0xE1510000          @ 020EC100
    .word    0x0A0000AB          @ 020EC104
    .word    0xE28DD008          @ 020EC108
    .word    0xE8BD80F8          @ 020EC10C
    .word    0xE5940044          @ 020EC110
    .word    0xE284102C          @ 020EC114
    .hword   0x1327              @ 020EC118
loc_020EC11A:
    add.w    r0, r0, r7               @ 020EC11A 00eb0700
    b        loc_020EC462             @ 020EC11E a0e1
    .word    0xE1A01007          @ 020EC120
    .word    0xEB0012DB          @ 020EC124
    .word    0xE1A01006          @ 020EC128
    .word    0xE1A02001          @ 020EC12C
    .word    0xE2413001          @ 020EC130
    .word    0xE1A00005          @ 020EC134
    .word    0xEBFE35AB          @ 020EC138
    .word    0xE3A00064          @ 020EC13C
    .word    0xE28DD008          @ 020EC140
    .word    0xE5840024          @ 020EC144
    .word    0xE8BD80F8          @ 020EC148
    .word    0xEB00133D          @ 020EC14C
    .word    0xE3500000          @ 020EC150
    .word    0x028DD008          @ 020EC154
    .word    0xE5840028          @ 020EC158
    .word    0x08BD80F8          @ 020EC15C
    .word    0xE1A02006          @ 020EC160
    .word    0xE2423001          @ 020EC164
    .word    0xE1A00005          @ 020EC168
    .word    0xE3A01001          @ 020EC16C
    .word    0xEBFE359D          @ 020EC170
    .word    0xE3A000C8          @ 020EC174
    .word    0xE28DD008          @ 020EC178
    .word    0xE5840024          @ 020EC17C
    .word    0xE8BD80F8          @ 020EC180
    .word    0xE1A00005          @ 020EC184
    .word    0xEBFE35E4          @ 020EC188
    .word    0xE3500000          @ 020EC18C
    .word    0x028DD008          @ 020EC190
    .word    0x08BD80F8          @ 020EC194
    .word    0xEB001330          @ 020EC198
    .word    0xEB0012EB          @ 020EC19C
    .word    0xE3A00F4B          @ 020EC1A0
    .word    0xE28DD008          @ 020EC1A4
    .word    0xE5840024          @ 020EC1A8
    .word    0xE8BD80F8          @ 020EC1AC
    .word    0xEB001333          @ 020EC1B0
    .word    0xE3500000          @ 020EC1B4
    .word    0x028DD008          @ 020EC1B8
    .word    0x08BD80F8          @ 020EC1BC
    .word    0xE5940028          @ 020EC1C0
    .word    0xE3500001          @ 020EC1C4
    .word    0x059F022C          @ 020EC1C8
    .word    0x028DD008          @ 020EC1CC
    .word    0x05840024          @ 020EC1D0
    .word    0x08BD80F8          @ 020EC1D4
    .word    0xE3500002          @ 020EC1D8
    .word    0x1A00000A          @ 020EC1DC
    .word    0xE594002C          @ 020EC1E0
    .word    0xE3500000          @ 020EC1E4
    .hword   0x020C              @ 020EC1E8

@ ======================================================================
@ sub_020EC1EA  [thumb]  addr=0x020EC1EA size=0x8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC1EA:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020EC1EA 9fb5
    beq      loc_020EC200             @ 020EC1EC 08d0
    uxth     r5, r1                   @ 020EC1EE 8db2
    movs     r4, r4                   @ 020EC1F0 2400

@ ======================================================================
@ sub_020EC1F2  [thumb]  addr=0x020EC1F2 size=0x212  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC1F2:
    .thumb
    push     {r2, r7, lr}             @ 020EC1F2 84b5
    strh     r0, [r7, #6]             @ 020EC1F4 f880
    .hword   0xB8BD              @ 020EC1F6
    .word    0xEBFE7FAF          @ 020EC1F8
    .word    0xE3A00FFA          @ 020EC1FC
loc_020EC200:
    beq      loc_020EC214             @ 020EC200 08d0
    b        loc_020EC720             @ 020EC202 8de2
    .word    0xE5840024          @ 020EC204
    .word    0xE8BD80F8          @ 020EC208
    .hword   0x01E8              @ 020EC20C
loc_020EC20E:
    b        loc_020EBD50             @ 020EC20E 9fe5
    .word    0xE28DD008          @ 020EC210
loc_020EC214:
    movs     r4, r4                   @ 020EC214 2400
    b        loc_020EBD22             @ 020EC216 84e5
    .word    0xE8BD80F8          @ 020EC218
    .word    0xEBFE5E4C          @ 020EC21C
    .word    0xE3A0000B          @ 020EC220
    .word    0xEBFE5E38          @ 020EC224
    .word    0xE1A00006          @ 020EC228
    .word    0xE1A01007          @ 020EC22C
    .word    0xEB001298          @ 020EC230
    .word    0xE1A00005          @ 020EC234
    .word    0xEBFE7F68          @ 020EC238
    .word    0xE594002C          @ 020EC23C
    .word    0xEBFFFD9A          @ 020EC240
    .word    0xE1A00005          @ 020EC244
loc_020EC248:
    adds     r0, #4                   @ 020EC248 0430
    b        loc_020EC6D8             @ 020EC24A 45e2
    .word    0xE1A01006          @ 020EC24C
    .word    0xE1A02006          @ 020EC250
    .word    0xEBFE3564          @ 020EC254
    .word    0xE59F0194          @ 020EC258
loc_020EC25C:
    beq      loc_020EC270             @ 020EC25C 08d0
    b        loc_020EC77C             @ 020EC25E 8de2
    .word    0xE5840024          @ 020EC260
    .word    0xE8BD80F8          @ 020EC264
    .word    0xEBFFFDA4          @ 020EC268
    .word    0xE3500000          @ 020EC26C
loc_020EC270:
    beq      loc_020EC284             @ 020EC270 08d0
    lsls     r5, r1, #0xa             @ 020EC272 8d02
    strh     r0, [r7, #6]             @ 020EC274 f880
    lsrs     r5, r7, #2               @ 020EC276 bd08
    stc2     p11, c14, [r6, #0x3fc]!  @ 020EC278 a6fdffeb
    movs     r4, r7                   @ 020EC27C 3c00
    b        loc_020EBD8A             @ 020EC27E 84e5
    .word    0xE1A02006          @ 020EC280
loc_020EC284:
    asrs     r0, r0, #1               @ 020EC284 4010
    b        loc_020EBD92             @ 020EC286 84e5
loc_020EC288:
    adds     r0, #1                   @ 020EC288 0130
    b        loc_020EC712             @ 020EC28A 42e2
    .word    0xE1A00005          @ 020EC28C
    .word    0xE3A01001          @ 020EC290
    .word    0xEBFE3554          @ 020EC294
    .word    0xE3A00E4B          @ 020EC298
    .word    0xE28DD008          @ 020EC29C
    .word    0xE5840024          @ 020EC2A0
    .word    0xE8BD80F8          @ 020EC2A4
    .word    0xE1A00005          @ 020EC2A8
    .word    0xEBFE359B          @ 020EC2AC
    .word    0xE3500000          @ 020EC2B0
    .word    0x028DD008          @ 020EC2B4
    .word    0x08BD80F8          @ 020EC2B8
    .word    0xEBFE7F7E          @ 020EC2BC
    .word    0xEB0012A2          @ 020EC2C0
    .word    0xEBFFFD9C          @ 020EC2C4
    .word    0xE59F0130          @ 020EC2C8
    .word    0xE28DD008          @ 020EC2CC
    .word    0xE5840024          @ 020EC2D0
    .word    0xE8BD80F8          @ 020EC2D4
    .word    0xEBFFFD9F          @ 020EC2D8
    .word    0xE3500000          @ 020EC2DC
    .word    0x028DD008          @ 020EC2E0
    .word    0x08BD80F8          @ 020EC2E4
    .word    0xE1A00006          @ 020EC2E8
    .word    0xEBFE7F3B          @ 020EC2EC
    .word    0xEBFE5E17          @ 020EC2F0
    .word    0xE3A0000A          @ 020EC2F4
    .word    0xEBFE5E03          @ 020EC2F8
    .word    0xE3A00E7D          @ 020EC2FC
    .word    0xE28DD008          @ 020EC300
    .word    0xE5840024          @ 020EC304
    .word    0xE8BD80F8          @ 020EC308
    .word    0xE594003C          @ 020EC30C
    .word    0xE5941040          @ 020EC310
    .word    0xEBFFFC60          @ 020EC314
    .word    0xE1A00007          @ 020EC318
    .word    0xE1A01007          @ 020EC31C
    .word    0xEB00125C          @ 020EC320
    .word    0xE1A01006          @ 020EC324
    .word    0xE1A02001          @ 020EC328
    .word    0xE2413001          @ 020EC32C
    .word    0xE3A00003          @ 020EC330
    .word    0xEBFE352C          @ 020EC334
    .word    0xE28DD008          @ 020EC338
    .word    0xE5845024          @ 020EC33C
    .word    0xE8BD80F8          @ 020EC340
    .word    0xEBFFFC6A          @ 020EC344
    .word    0xE3500000          @ 020EC348
    .word    0x028DD008          @ 020EC34C
    .word    0x08BD80F8          @ 020EC350
    .word    0xE1A02006          @ 020EC354
    .word    0xE2423001          @ 020EC358
    .word    0xE3A00003          @ 020EC35C
    .word    0xE3A01001          @ 020EC360
    .word    0xEBFE3520          @ 020EC364
    .word    0xE2850064          @ 020EC368
    .word    0xE28DD008          @ 020EC36C
    .word    0xE5840024          @ 020EC370
    .word    0xE8BD80F8          @ 020EC374
    .word    0xE3A00003          @ 020EC378
    .word    0xEBFE3567          @ 020EC37C
    .word    0xE3500000          @ 020EC380
    .word    0x028DD008          @ 020EC384
    .word    0x08BD80F8          @ 020EC388
    .word    0xEB00126F          @ 020EC38C
    .word    0xEBFFFC5D          @ 020EC390
    .word    0xE28500C8          @ 020EC394
    .word    0xE28DD008          @ 020EC398
    .word    0xE5840024          @ 020EC39C
    .word    0xE8BD80F8          @ 020EC3A0
    .word    0xEBFFFC60          @ 020EC3A4
    .word    0xE3500000          @ 020EC3A8
    .word    0xE28DD008          @ 020EC3AC
    .word    0x15846024          @ 020EC3B0
    .word    0xE8BD80F8          @ 020EC3B4
    .word    0xE3A00001          @ 020EC3B8
    .word    0xE5840020          @ 020EC3BC
    .word    0xE594001C          @ 020EC3C0
    .word    0xE3100001          @ 020EC3C4
    .hword   0xD008              @ 020EC3C8
loc_020EC3CA:
    lsls     r5, r1, #0xa             @ 020EC3CA 8d02
    strh     r0, [r7, #6]             @ 020EC3CC f880
    lsrs     r5, r7, #2               @ 020EC3CE bd08
    movs     r4, r0                   @ 020EC3D0 0400
    b        loc_020EC9F6             @ 020EC3D2 10e3
    .word    0x0A000001          @ 020EC3D4
    .word    0xE5940044          @ 020EC3D8
    .word    0xEBFEE50D          @ 020EC3DC
    .word    0xE1A00004          @ 020EC3E0
    .word    0xEBFE334B          @ 020EC3E4
    .word    0xE28DD008          @ 020EC3E8
    .word    0xE8BD80F8          @ 020EC3EC
    .word    0x02144A1C          @ 020EC3F0
    .word    0x0000044C          @ 020EC3F4
    .word    0x00000834          @ 020EC3F8
    .word    0x00002328          @ 020EC3FC
    .word    0x00000514          @ 020EC400

@ ======================================================================
@ display_020EC404  [arm]  addr=0x020EC404 size=0x18  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_02083B54
@   - Called from 0 known site(s)
@ ======================================================================
display_020EC404:
    .arm
    push     {r3, lr}                 @ 020EC404 08402de9
    bl       display_02083B54         @ 020EC408 d15dfeeb
    ldr      r0, [pc, #8]             @ 020EC40C 08009fe5
    mov      r1, #0                   @ 020EC410 0010a0e3
    str      r1, [r0]                 @ 020EC414 001080e5
    pop      {r3, pc}                 @ 020EC418 0880bde8

@ ======================================================================
@ sub_020EC41C  [thumb]  addr=0x020EC41C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC41C:
    .thumb
    push     {r2, r3, r4, r5, lr}     @ 020EC41C 3cb5
    lsls     r3, r4, #8               @ 020EC41E 2302

@ ======================================================================
@ thunk_020EC420  [thumb]  addr=0x020EC420 size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020EC420:
    .thumb
    ands     r0, r1                   @ 020EC420 0840
    push.w   {r2, r4}                 @ 020EC422 2de91400
    b        loc_020EBF68             @ 020EC426 9fe5
    .word    0xE5900000          @ 020EC428
    .word    0xE3500000          @ 020EC42C
    .word    0x03A00000          @ 020EC430
    .word    0x08BD8008          @ 020EC434
    .word    0xEBFE3347          @ 020EC438
    .word    0xE8BD8008          @ 020EC43C

@ ======================================================================
@ sub_020EC440  [thumb]  addr=0x020EC440 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC440:
    .thumb
    push     {r6, lr}                 @ 020EC440 40b5
    lsls     r3, r4, #8               @ 020EC442 2302

@ ======================================================================
@ sub_020EC444  [thumb]  addr=0x020EC444 size=0xAC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC444:
    .thumb
    mvns     r0, r7                   @ 020EC444 f843
    .hword   0xE92D              @ 020EC446
    .word    0xE59F70A0          @ 020EC448
    .word    0xE1A06000          @ 020EC44C
    .word    0xE5970000          @ 020EC450
    .word    0xE1A05001          @ 020EC454
    .word    0xE3500000          @ 020EC458
    .word    0x13A00000          @ 020EC45C
    .hword   0x83F8              @ 020EC460
loc_020EC462:
    adds     r5, r7, r2               @ 020EC462 bd18
    movs     r2, r1                   @ 020EC464 0a00
    b        loc_020ECBAA             @ 020EC466 a0e3
    .word    0xEBFE5DA7          @ 020EC468
    .word    0xE59F0080          @ 020EC46C
    .word    0xE59F1080          @ 020EC470
    .word    0xE3A02C02          @ 020EC474
    .word    0xEBFE32F0          @ 020EC478
    .word    0xE1A04000          @ 020EC47C
    .word    0xE5940014          @ 020EC480
    .word    0xE3A09001          @ 020EC484
    .word    0xE3A08008          @ 020EC488
    .word    0xE5870000          @ 020EC48C
    .word    0xE3A07000          @ 020EC490
    .word    0xE584701C          @ 020EC494
    .word    0xE5846024          @ 020EC498
    .word    0xE5847028          @ 020EC49C
    .word    0xE584502C          @ 020EC4A0
    .word    0xE1A00009          @ 020EC4A4
    .word    0xE1A01008          @ 020EC4A8
    .word    0xE5847030          @ 020EC4AC
    .word    0xEBFEE526          @ 020EC4B0
    .word    0xE2481009          @ 020EC4B4
    .word    0xE5840020          @ 020EC4B8
    .word    0xE1500001          @ 020EC4BC
    .word    0x1A000008          @ 020EC4C0
    .word    0xEBFEE53F          @ 020EC4C4
    .word    0xE1A01009          @ 020EC4C8
    .word    0xE1A02008          @ 020EC4CC
    .word    0xE1A03007          @ 020EC4D0
    .word    0xE5840020          @ 020EC4D4
    .word    0xEBFEE45E          @ 020EC4D8
    .word    0xE594001C          @ 020EC4DC
    .word    0xE3800004          @ 020EC4E0
    .word    0xE584001C          @ 020EC4E4
    .word    0xE3A00001          @ 020EC4E8
    .word    0xE8BD83F8          @ 020EC4EC

@ ======================================================================
@ sub_020EC4F0  [thumb]  addr=0x020EC4F0 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC4F0:
    .thumb
    push     {r6, lr}                 @ 020EC4F0 40b5
    lsls     r3, r4, #8               @ 020EC4F2 2302
    stm      r5!, {r2, r4, r6}        @ 020EC4F4 54c5
    lsls     r6, r1, #8               @ 020EC4F6 0e02
    stm      r6!, {r2, r5, r6, r7}    @ 020EC4F8 e4c6
    lsls     r6, r1, #8               @ 020EC4FA 0e02

@ ======================================================================
@ sub_020EC4FC  [thumb]  addr=0x020EC4FC size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC4FC:
    .thumb
    ands     r0, r1                   @ 020EC4FC 0840
    .hword   0xE92D              @ 020EC4FE
    .word    0xEBFFFFC6          @ 020EC500
    .word    0xE3500000          @ 020EC504
    .word    0x15900028          @ 020EC508
    .word    0x03A00000          @ 020EC50C
    .word    0xE8BD8008          @ 020EC510

@ ======================================================================
@ sub_020EC514  [arm]  addr=0x020EC514 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020EC420
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC514:
    .arm
    push     {r3, lr}                 @ 020EC514 08402de9
    bl       thunk_020EC420           @ 020EC518 c0ffffeb
    cmp      r0, #0                   @ 020EC51C 000050e3
    moveq    r0, #0                   @ 020EC520 0000a003
    ldrne    r1, [r0, #0x1c]          @ 020EC524 1c109015
    orrne    r1, r1, #1               @ 020EC528 01108113
    strne    r1, [r0, #0x1c]          @ 020EC52C 1c108015
    movne    r0, #1                   @ 020EC530 0100a013
    pop      {r3, pc}                 @ 020EC534 0880bde8
    .word    0xE59F0010          @ 020EC538
    .word    0xE5900000          @ 020EC53C
    .thumb
loc_020EC540:
    movs     r0, r0                   @ 020EC540 0000
    b        loc_020ECBE6             @ 020EC542 50e3
    .word    0x03A00001          @ 020EC544
    .word    0x13A00000          @ 020EC548
    .word    0xE12FFF1E          @ 020EC54C

@ ======================================================================
@ sub_020EC550  [thumb]  addr=0x020EC550 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC550:
    .thumb
    push     {r6, lr}                 @ 020EC550 40b5
    lsls     r3, r4, #8               @ 020EC552 2302

@ ======================================================================
@ sub_020EC554  [thumb]  addr=0x020EC554 size=0x190  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC554:
    .thumb
    ands     r0, r7                   @ 020EC554 3840
    .hword   0xE92D              @ 020EC556
    .word    0xE24DD008          @ 020EC558
    .word    0xEBFE32F7          @ 020EC55C
    .word    0xE59F1170          @ 020EC560
    .word    0xE1A04000          @ 020EC564
    .word    0xE5910004          @ 020EC568
    .word    0xE5911000          @ 020EC56C
    .word    0xE58D0004          @ 020EC570
    .word    0xE58D1000          @ 020EC574
    .word    0xE5941030          @ 020EC578
    .word    0xE59F5158          @ 020EC57C
    .word    0xE28D0000          @ 020EC580
    .word    0xE1510005          @ 020EC584
    .word    0xCA000009          @ 020EC588
    .word    0xAA000030          @ 020EC58C
    .word    0xE3510000          @ 020EC590
    .word    0xCA000002          @ 020EC594
    .word    0x0A00000F          @ 020EC598
    .word    0xE28DD008          @ 020EC59C
    .word    0xE8BD8038          @ 020EC5A0
    .word    0xE3510FFA          @ 020EC5A4
    .word    0x0A00001C          @ 020EC5A8
    .word    0xE28DD008          @ 020EC5AC
    .word    0xE8BD8038          @ 020EC5B0
    .word    0xE3510E4B          @ 020EC5B4
loc_020EC5B8:
    movs     r2, r0                   @ 020EC5B8 0200
    .hword   0xCA00              @ 020EC5BA
    .word    0x0A00002E          @ 020EC5BC
    .word    0xE28DD008          @ 020EC5C0
    .word    0xE8BD8038          @ 020EC5C4
    .word    0xE59F0110          @ 020EC5C8
    .word    0xE1510000          @ 020EC5CC
    .word    0x0A000032          @ 020EC5D0
    .word    0xE28DD008          @ 020EC5D4
    .word    0xE8BD8038          @ 020EC5D8
    .word    0xE3A05000          @ 020EC5DC
loc_020EC5E0:
    asrs     r0, r0, #0x20            @ 020EC5E0 0010
    b        loc_020EC926             @ 020EC5E2 a0e1
    .word    0xE5845028          @ 020EC5E4
loc_020EC5E8:
    asrs     r2, r5, #6               @ 020EC5E8 aa11
    add.w    r0, r0, r0, asr #32      @ 020EC5EA 00eb2000
    b        loc_020EC11A             @ 020EC5EE 94e5
    .word    0xE5941024          @ 020EC5F0
    .word    0xE594202C          @ 020EC5F4
loc_020EC5F8:
    asrs     r2, r5, #0x1a            @ 020EC5F8 aa16
    add.w    r0, r0, r3               @ 020EC5FA 00eb0300
    b        loc_020ECD42             @ 020EC5FE a0e3
    .word    0xE1A01005          @ 020EC600
    .word    0xE1A02005          @ 020EC604
    .word    0xE2403004          @ 020EC608
    .word    0xEBFE3476          @ 020EC60C
    .word    0xE3A00FFA          @ 020EC610
    .word    0xE28DD008          @ 020EC614
    .word    0xE5840030          @ 020EC618
    .word    0xE8BD8038          @ 020EC61C
    .word    0xEB0016E6          @ 020EC620
    .word    0xE3500000          @ 020EC624
    .word    0x028DD008          @ 020EC628
    .word    0xE584002C          @ 020EC62C
    .word    0x08BD8038          @ 020EC630
    .word    0xE3A02000          @ 020EC634
    .word    0xE2423001          @ 020EC638
    .word    0xE3A00003          @ 020EC63C
    .word    0xE3A01001          @ 020EC640
    .word    0xEBFE3468          @ 020EC644
    .word    0xE28DD008          @ 020EC648
    .word    0xE5845030          @ 020EC64C
    .word    0xE8BD8038          @ 020EC650
    .hword   0x0003              @ 020EC654
loc_020EC656:
    b        loc_020ECD9A             @ 020EC656 a0e3
    .word    0xEBFE34B0          @ 020EC658
    .word    0xE3500000          @ 020EC65C
    .word    0x028DD008          @ 020EC660
    .word    0x08BD8038          @ 020EC664
    .word    0xEB0016DA          @ 020EC668
    .word    0xE3A00E4B          @ 020EC66C
    .word    0xE28DD008          @ 020EC670
    .word    0xE5840030          @ 020EC674
    .word    0xE8BD8038          @ 020EC678
    .word    0xEB0016DD          @ 020EC67C
    .word    0xE3500000          @ 020EC680
    .word    0x028DD008          @ 020EC684
    .word    0x08BD8038          @ 020EC688
    .word    0xEB0011AF          @ 020EC68C
    .word    0xE59F0048          @ 020EC690
    .word    0xE28DD008          @ 020EC694
    .word    0xE5840030          @ 020EC698
    .word    0xE8BD8038          @ 020EC69C
    .word    0xE594002C          @ 020EC6A0
    .word    0xE5840028          @ 020EC6A4
    .word    0xE594001C          @ 020EC6A8
    .word    0xE3100001          @ 020EC6AC
    .word    0x028DD008          @ 020EC6B0
    .word    0x08BD8038          @ 020EC6B4
    .word    0xE3100004          @ 020EC6B8
    .word    0x0A000001          @ 020EC6BC
    .word    0xE5940020          @ 020EC6C0
    .word    0xEBFEE453          @ 020EC6C4
    .word    0xE1A00004          @ 020EC6C8
    .word    0xEBFE3291          @ 020EC6CC
    .word    0xE28DD008          @ 020EC6D0
    .word    0xE8BD8038          @ 020EC6D4
loc_020EC6D8:
    ldr      r2, [pc, #0x90]          @ 020EC6D8 244a
    lsls     r4, r2, #8               @ 020EC6DA 1402
    lsls     r4, r1, #0x11            @ 020EC6DC 4c04
    movs     r0, r0                   @ 020EC6DE 0000
    movs     r3, #0x28                @ 020EC6E0 2823
    movs     r0, r0                   @ 020EC6E2 0000

@ ======================================================================
@ sub_020EC6E4  [thumb]  addr=0x020EC6E4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC6E4:
    .thumb
    ands     r0, r1                   @ 020EC6E4 0840
    push.w   {r0, r3, r4, r8, sl, fp, ip, lr} @ 020EC6E6 2de9195d
    .hword   0xEBFE              @ 020EC6EA
    .word    0xE59F0008          @ 020EC6EC
    .word    0xE3A01000          @ 020EC6F0
    .word    0xE5801000          @ 020EC6F4
    .word    0xE8BD8008          @ 020EC6F8

@ ======================================================================
@ sub_020EC6FC  [thumb]  addr=0x020EC6FC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC6FC:
    .thumb
    push     {r6, lr}                 @ 020EC6FC 40b5
    lsls     r3, r4, #8               @ 020EC6FE 2302

@ ======================================================================
@ sub_020EC700  [thumb]  addr=0x020EC700 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EC700:
    .thumb
    ands     r0, r2                   @ 020EC700 1040
    push.w   {r2, r3, r5, lr}         @ 020EC702 2de92c40
    b        loc_020EC248             @ 020EC706 9fe5
    .word    0xE5940000          @ 020EC708
    .word    0xE3500000          @ 020EC70C
    .hword   0x0000              @ 020EC710
loc_020EC712:
    asrs     r0, r4, #0xe             @ 020EC712 a013
    strh     r0, [r2]                 @ 020EC714 1080
    adds     r5, r7, r2               @ 020EC716 bd18
    movs     r4, r3                   @ 020EC718 1c00
    b        loc_020EC25C             @ 020EC71A 9fe5
    .word    0xE59F101C          @ 020EC71C
loc_020EC720:
    cmp      r4, #2                   @ 020EC720 022c
    b        loc_020ECE66             @ 020EC722 a0e3
    .word    0xEBFE3245          @ 020EC724
    .word    0xE5901014          @ 020EC728
    .word    0xE5841000          @ 020EC72C
    .word    0xEB000034          @ 020EC730
    .word    0xE8BD8010          @ 020EC734

@ ======================================================================
@ sub_020EC738  [thumb]  addr=0x020EC738 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC738:
    .thumb
    push     {r2, r6, lr}             @ 020EC738 44b5
    lsls     r3, r4, #8               @ 020EC73A 2302
    stm      r7!, {r2, r4, r6, r7}    @ 020EC73C d4c7
    lsls     r6, r1, #8               @ 020EC73E 0e02
    stm      r7!, {r2, r5, r6, r7}    @ 020EC740 e4c7
    lsls     r6, r1, #8               @ 020EC742 0e02
    movs     r0, r2                   @ 020EC744 1000
    b        loc_020EC288             @ 020EC746 9fe5
    .word    0xE5900000          @ 020EC748
    .word    0xE3500000          @ 020EC74C
    .word    0x03A00001          @ 020EC750
    .word    0x13A00000          @ 020EC754
    .word    0xE12FFF1E          @ 020EC758

@ ======================================================================
@ sub_020EC75C  [thumb]  addr=0x020EC75C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC75C:
    .thumb
    push     {r2, r6, lr}             @ 020EC75C 44b5
    lsls     r3, r4, #8               @ 020EC75E 2302

@ ======================================================================
@ sub_020EC760  [thumb]  addr=0x020EC760 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC760:
    .thumb
    ands     r0, r1                   @ 020EC760 0840
    .hword   0xE92D              @ 020EC762
    .word    0xEBFE7DE9          @ 020EC764
    .word    0xE3A000FE          @ 020EC768
    .word    0xEBFE7DC5          @ 020EC76C
    .word    0xE3A000FC          @ 020EC770
    .word    0xEBFE7DC3          @ 020EC774
    .word    0xE3A000FD          @ 020EC778
loc_020EC77C:
    ldrb     r1, [r0, #0x17]          @ 020EC77C c17d
    .hword   0xEBFE              @ 020EC77E
    .word    0xE3A000EB          @ 020EC780
    .word    0xEBFE7DBF          @ 020EC784
    .word    0xE3A000EC          @ 020EC788
    .word    0xEBFE7DBD          @ 020EC78C
    .word    0xE3A000ED          @ 020EC790
    .word    0xEBFE7DBB          @ 020EC794
    .word    0xE3A000EE          @ 020EC798
    .word    0xEBFE7DB9          @ 020EC79C
    .word    0xE3A000EF          @ 020EC7A0
    .word    0xEBFE7DB7          @ 020EC7A4
    .word    0xE3A000FF          @ 020EC7A8
    .word    0xEBFE7DB5          @ 020EC7AC
    .word    0xE3A0007F          @ 020EC7B0
    .word    0xEBFE7DB3          @ 020EC7B4
    .word    0xE3A000F8          @ 020EC7B8
    .word    0xEBFE7DB1          @ 020EC7BC
    .word    0xEBFE7DBB          @ 020EC7C0
    .word    0xE8BD8008          @ 020EC7C4

@ ======================================================================
@ thunk_020EC7C8  [arm]  addr=0x020EC7C8 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020EC7C8:
    .arm
    ldr      ip, [pc]                 @ 020EC7C8 00c09fe5 | func pointer
    bx       ip                       @ 020EC7CC 1cff2fe1
    .word    0x0208BF10          @ 020EC7D0 | func pointer -> sub_0208BF10

@ ======================================================================
@ sub_020EC7D4  [arm]  addr=0x020EC7D4 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020EC86C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC7D4:
    .arm
    push     {r3, lr}                 @ 020EC7D4 08402de9
    bl       task_get_current         @ 020EC7D8 5832feeb
    bl       sub_020EC86C             @ 020EC7DC 220000eb
    pop      {r3, pc}                 @ 020EC7E0 0880bde8

@ ======================================================================
@ sub_020EC7E4  [arm]  addr=0x020EC7E4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020EC854, thunk_020DFEA0
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC7E4:
    .arm
    push     {r3, lr}                 @ 020EC7E4 08402de9
    bl       task_get_current         @ 020EC7E8 5432feeb
    bl       sub_020EC854             @ 020EC7EC 180000eb
    bl       thunk_020DFEA0           @ 020EC7F0 aacdffeb
    ldr      r0, [pc, #8]             @ 020EC7F4 08009fe5
    mov      r1, #0                   @ 020EC7F8 0010a0e3
    str      r1, [r0]                 @ 020EC7FC 001080e5
    pop      {r3, pc}                 @ 020EC800 0880bde8

@ ======================================================================
@ sub_020EC804  [thumb]  addr=0x020EC804 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC804:
    .thumb
    push     {r2, r6, lr}             @ 020EC804 44b5
    lsls     r3, r4, #8               @ 020EC806 2302

@ ======================================================================
@ sub_020EC808  [thumb]  addr=0x020EC808 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC808:
    .thumb
    eors     r0, r6                   @ 020EC808 7040
    .hword   0xE92D              @ 020EC80A
    .word    0xE1A06000          @ 020EC80C
    .word    0xE3A05000          @ 020EC810
    .word    0xE3A00002          @ 020EC814
    .word    0xE5865020          @ 020EC818
    .word    0xE5865024          @ 020EC81C
    .word    0xE5865028          @ 020EC820
    .word    0xE586002C          @ 020EC824
    .word    0xEBFEE466          @ 020EC828
    .word    0xE3A04001          @ 020EC82C
    .word    0xE1A01004          @ 020EC830
    .word    0xE1A03005          @ 020EC834
    .word    0xE3A02008          @ 020EC838
    .word    0xE586001C          @ 020EC83C
    .word    0xEBFEE384          @ 020EC840
    .word    0xE5865024          @ 020EC844
    .word    0xEBFFFFC4          @ 020EC848
    .word    0xE1A00004          @ 020EC84C
    .word    0xE8BD8070          @ 020EC850

@ ======================================================================
@ sub_020EC854  [arm]  addr=0x020EC854 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: msg_free_slot, thunk_020EC7C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EC854:
    .arm
    push     {r3, lr}                 @ 020EC854 08402de9
    ldr      r0, [r0, #0x1c]          @ 020EC858 1c0090e5
    bl       msg_free_slot            @ 020EC85C ede3feeb
    bl       thunk_020EC7C8           @ 020EC860 d8ffffeb
    mov      r0, #1                   @ 020EC864 0100a0e3
    pop      {r3, pc}                 @ 020EC868 0880bde8

@ ======================================================================
@ sub_020EC86C  [arm]  addr=0x020EC86C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02079118
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EC86C:
    .arm
    push     {r4, lr}                 @ 020EC86C 10402de9
    mov      r4, r0                   @ 020EC870 0040a0e1
    ldr      r2, [r4, #0x20]          @ 020EC874 202094e5
    cmn      r2, #1                   @ 020EC878 010072e3
    moveq    r0, #1                   @ 020EC87C 0100a003
    popeq    {r4, pc}                 @ 020EC880 1080bd08
    ldr      r1, [pc, #0x34]          @ 020EC884 34109fe5 | ptr 0x0215AFB8
    add      r0, r4, #0x24            @ 020EC888 240084e2
    ldr      r1, [r1, r2, lsl #2]     @ 020EC88C 021191e7
    blx      r1                       @ 020EC890 31ff2fe1
    ldr      r1, [r4, #0x20]          @ 020EC894 201094e5
    cmp      r1, r0                   @ 020EC898 000051e1
    movne    r1, #0                   @ 020EC89C 0010a013
    strne    r0, [r4, #0x20]          @ 020EC8A0 20008415
    strne    r1, [r4, #0x28]          @ 020EC8A4 28108415
    cmn      r0, #1                   @ 020EC8A8 010070e3
    bne      loc_020EC8B8             @ 020EC8AC 0100001a
    mov      r0, r4                   @ 020EC8B0 0400a0e1
    bl       sub_02079118             @ 020EC8B4 1732feeb
loc_020EC8B8:
    mov      r0, #1                   @ 020EC8B8 0100a0e3
    pop      {r4, pc}                 @ 020EC8BC 1080bde8
    .word    0x0215AFB8          @ 020EC8C0

@ ======================================================================
@ sub_020EC8C4  [arm]  addr=0x020EC8C4 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208BFE0
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC8C4:
    .arm
    push     {r3, lr}                 @ 020EC8C4 08402de9
    mov      r0, #0                   @ 020EC8C8 0000a0e3
    bl       sub_0208BFE0             @ 020EC8CC c37dfeeb
    mov      r0, #1                   @ 020EC8D0 0100a0e3
    pop      {r3, pc}                 @ 020EC8D4 0880bde8

@ ======================================================================
@ sub_020EC8D8  [arm]  addr=0x020EC8D8 size=0xCC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC8D8:
    .arm
    push     {r4, lr}                 @ 020EC8D8 10402de9
    .thumb
loc_020EC8DC:
    ands     r0, r0                   @ 020EC8DC 0040
    b        loc_020ECC22             @ 020EC8DE a0e1
    .word    0xE5940004          @ 020EC8E0
    .word    0xE3500000          @ 020EC8E4
    .word    0x0A000004          @ 020EC8E8
    .word    0xE3500064          @ 020EC8EC
    .word    0x0A000008          @ 020EC8F0
    .word    0xE35000C8          @ 020EC8F4
    .word    0x0A00000D          @ 020EC8F8
    .word    0xEA000026          @ 020EC8FC
    .word    0xE5940000          @ 020EC900
    .word    0xE5941008          @ 020EC904
    .word    0xEBFFFECD          @ 020EC908
    .word    0xE3A00064          @ 020EC90C
    .word    0xE5840004          @ 020EC910
    .word    0xEA000020          @ 020EC914
    .word    0xEBFFFEF7          @ 020EC918
    .word    0xE5840008          @ 020EC91C
    .word    0xE3500000          @ 020EC920
    .hword   0x001C              @ 020EC924
loc_020EC926:
    lsrs     r0, r0, #8               @ 020EC926 000a
    .word    0xEBFFFEF9          @ 020EC928
    .word    0xE3A000C8          @ 020EC92C
    .word    0xEAFFFFF6          @ 020EC930
    .word    0xEBFFFEFF          @ 020EC934
    .word    0xE3500000          @ 020EC938
    .word    0x0A000016          @ 020EC93C
    .word    0xE5940008          @ 020EC940
    .word    0xE3500001          @ 020EC944
    .word    0x03A00008          @ 020EC948
    .word    0x08BD8010          @ 020EC94C
    .word    0xE3500005          @ 020EC950
    .word    0x03A00002          @ 020EC954
    .word    0x08BD8010          @ 020EC958
    .word    0xE3500006          @ 020EC95C
    .word    0x03A00003          @ 020EC960
    .word    0x08BD8010          @ 020EC964
    .word    0xE3500002          @ 020EC968
    .word    0x03A00004          @ 020EC96C
    .word    0x08BD8010          @ 020EC970
    .word    0xE3500004          @ 020EC974
    .word    0x03A00005          @ 020EC978
    .word    0x08BD8010          @ 020EC97C
    .word    0xE3500003          @ 020EC980
    .word    0x03A00006          @ 020EC984
    .word    0x08BD8010          @ 020EC988
    .word    0xE3500007          @ 020EC98C
    .word    0x03A00007          @ 020EC990
    .word    0x13A00008          @ 020EC994
    .word    0xE8BD8010          @ 020EC998
    .word    0xE3A00001          @ 020EC99C
    .word    0xE8BD8010          @ 020EC9A0

@ ======================================================================
@ sub_020EC9A4  [arm]  addr=0x020EC9A4 size=0x6C  category=unknown
@   - Contains a loop
@   - Calls: sub_020EBEF8, sub_020EBFA8, sub_020EBFC0, sub_020EBFE4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EC9A4:
    .arm
    push     {r4, lr}                 @ 020EC9A4 10402de9
    mov      r4, r0                   @ 020EC9A8 0040a0e1
    ldr      r0, [r4, #4]             @ 020EC9AC 040094e5
    cmp      r0, #0                   @ 020EC9B0 000050e3
    beq      loc_020EC9CC             @ 020EC9B4 0400000a
    cmp      r0, #0x64                @ 020EC9B8 640050e3
    beq      loc_020EC9DC             @ 020EC9BC 0600000a
    cmp      r0, #0xc8                @ 020EC9C0 c80050e3
    beq      loc_020EC9F8             @ 020EC9C4 0b00000a
    b        loc_020ECA08             @ 020EC9C8 0e0000ea
loc_020EC9CC:
    bl       sub_020EBEF8             @ 020EC9CC 49fdffeb
    mov      r0, #0x64                @ 020EC9D0 6400a0e3
loc_020EC9D4:
    str      r0, [r4, #4]             @ 020EC9D4 040084e5
    b        loc_020ECA08             @ 020EC9D8 0a0000ea
loc_020EC9DC:
    bl       sub_020EBFA8             @ 020EC9DC 71fdffeb
    str      r0, [r4, #0xc]           @ 020EC9E0 0c0084e5
    cmp      r0, #0                   @ 020EC9E4 000050e3
    beq      loc_020ECA08             @ 020EC9E8 0600000a
    bl       sub_020EBFC0             @ 020EC9EC 73fdffeb
    mov      r0, #0xc8                @ 020EC9F0 c800a0e3
    b        loc_020EC9D4             @ 020EC9F4 f6ffffea
loc_020EC9F8:
    bl       sub_020EBFE4             @ 020EC9F8 79fdffeb
    cmp      r0, #0                   @ 020EC9FC 000050e3
    movne    r0, #1                   @ 020ECA00 0100a013
    popne    {r4, pc}                 @ 020ECA04 1080bd18
loc_020ECA08:
    mov      r0, #2                   @ 020ECA08 0200a0e3
    pop      {r4, pc}                 @ 020ECA0C 1080bde8

@ ======================================================================
@ sub_020ECA10  [arm]  addr=0x020ECA10 size=0x74  category=unknown
@   - Contains a loop
@   - Calls: sub_020F3220, sub_020F32F4, sub_020F330C, 0x020F3330
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ECA10:
    .arm
    push     {r4, lr}                 @ 020ECA10 10402de9
    mov      r4, r0                   @ 020ECA14 0040a0e1
    ldr      r0, [r4, #4]             @ 020ECA18 040094e5
    cmp      r0, #0                   @ 020ECA1C 000050e3
    beq      loc_020ECA38             @ 020ECA20 0400000a
    cmp      r0, #0x64                @ 020ECA24 640050e3
    beq      loc_020ECA50             @ 020ECA28 0800000a
    cmp      r0, #0xc8                @ 020ECA2C c80050e3
    beq      loc_020ECA6C             @ 020ECA30 0d00000a
    b        loc_020ECA7C             @ 020ECA34 100000ea
loc_020ECA38:
    mov      r0, #0                   @ 020ECA38 0000a0e3
    mov      r1, r0                   @ 020ECA3C 0010a0e1
    bl       sub_020F3220             @ 020ECA40 f61900eb
    mov      r0, #0x64                @ 020ECA44 6400a0e3
loc_020ECA48:
    str      r0, [r4, #4]             @ 020ECA48 040084e5
    b        loc_020ECA7C             @ 020ECA4C 0a0000ea
loc_020ECA50:
    bl       sub_020F32F4             @ 020ECA50 271a00eb
    str      r0, [r4, #0xc]           @ 020ECA54 0c0084e5
    cmp      r0, #0                   @ 020ECA58 000050e3
    beq      loc_020ECA7C             @ 020ECA5C 0600000a
    bl       sub_020F330C             @ 020ECA60 291a00eb
    mov      r0, #0xc8                @ 020ECA64 c800a0e3
    b        loc_020ECA48             @ 020ECA68 f6ffffea
loc_020ECA6C:
    bl       loc_020F3330             @ 020ECA6C 2f1a00eb
    cmp      r0, #0                   @ 020ECA70 000050e3
    movne    r0, #1                   @ 020ECA74 0100a013
    popne    {r4, pc}                 @ 020ECA78 1080bd18
loc_020ECA7C:
    mov      r0, #3                   @ 020ECA7C 0300a0e3
    pop      {r4, pc}                 @ 020ECA80 1080bde8

@ ======================================================================
@ sub_020ECA84  [arm]  addr=0x020ECA84 size=0x6C  category=unknown
@   - Contains a loop
@   - Calls: sub_020F0224, sub_020F02DC, 0x020F02F4, sub_020F0318
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ECA84:
    .arm
    push     {r4, lr}                 @ 020ECA84 10402de9
    mov      r4, r0                   @ 020ECA88 0040a0e1
    ldr      r0, [r4, #4]             @ 020ECA8C 040094e5
    cmp      r0, #0                   @ 020ECA90 000050e3
    beq      loc_020ECAAC             @ 020ECA94 0400000a
    cmp      r0, #0x64                @ 020ECA98 640050e3
    beq      loc_020ECABC             @ 020ECA9C 0600000a
    cmp      r0, #0xc8                @ 020ECAA0 c80050e3
    beq      loc_020ECAD8             @ 020ECAA4 0b00000a
    b        loc_020ECAE8             @ 020ECAA8 0e0000ea
loc_020ECAAC:
    bl       sub_020F0224             @ 020ECAAC dc0d00eb
    mov      r0, #0x64                @ 020ECAB0 6400a0e3
loc_020ECAB4:
    str      r0, [r4, #4]             @ 020ECAB4 040084e5
    b        loc_020ECAE8             @ 020ECAB8 0a0000ea
loc_020ECABC:
    bl       sub_020F02DC             @ 020ECABC 060e00eb
    str      r0, [r4, #0xc]           @ 020ECAC0 0c0084e5
    cmp      r0, #0                   @ 020ECAC4 000050e3
    beq      loc_020ECAE8             @ 020ECAC8 0600000a
    bl       loc_020F02F4             @ 020ECACC 080e00eb
    mov      r0, #0xc8                @ 020ECAD0 c800a0e3
    b        loc_020ECAB4             @ 020ECAD4 f6ffffea
loc_020ECAD8:
    bl       sub_020F0318             @ 020ECAD8 0e0e00eb
    cmp      r0, #0                   @ 020ECADC 000050e3
    movne    r0, #1                   @ 020ECAE0 0100a013
    popne    {r4, pc}                 @ 020ECAE4 1080bd18
loc_020ECAE8:
    mov      r0, #4                   @ 020ECAE8 0400a0e3
    pop      {r4, pc}                 @ 020ECAEC 1080bde8

@ ======================================================================
@ thunk_020ECAF0  [arm]  addr=0x020ECAF0 size=0x6C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020ECAF0:
    .arm
    push     {r4, lr}                 @ 020ECAF0 10402de9
    .thumb
loc_020ECAF4:
    ands     r0, r0                   @ 020ECAF4 0040
    b        loc_020ECE3A             @ 020ECAF6 a0e1
    .word    0xE5940004          @ 020ECAF8
    .word    0xE3500000          @ 020ECAFC
    .word    0x0A000004          @ 020ECB00
    .word    0xE3500064          @ 020ECB04
    .word    0x0A000006          @ 020ECB08
    .word    0xE35000C8          @ 020ECB0C
    .word    0x0A00000B          @ 020ECB10
    .word    0xEA00000E          @ 020ECB14
    .word    0xEB000ED7          @ 020ECB18
    .word    0xE3A00064          @ 020ECB1C
    .word    0xE5840004          @ 020ECB20
    .word    0xEA00000A          @ 020ECB24
    .word    0xEB000EFF          @ 020ECB28
    .word    0xE584000C          @ 020ECB2C
    .word    0xE3500000          @ 020ECB30
    .word    0x0A000006          @ 020ECB34
    .word    0xEB000F01          @ 020ECB38
    .word    0xE3A000C8          @ 020ECB3C
    .word    0xEAFFFFF6          @ 020ECB40
    .word    0xEB000F07          @ 020ECB44
    .word    0xE3500000          @ 020ECB48
    .word    0x13A00001          @ 020ECB4C
    .word    0x18BD8010          @ 020ECB50
    .word    0xE3A00005          @ 020ECB54
    .word    0xE8BD8010          @ 020ECB58

@ ======================================================================
@ sub_020ECB5C  [arm]  addr=0x020ECB5C size=0x6C  category=unknown
@   - Contains a loop
@   - Calls: thunk_020EFBD8, sub_020EFC80, sub_020EFC98, sub_020EFCBC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ECB5C:
    .arm
    push     {r4, lr}                 @ 020ECB5C 10402de9
    mov      r4, r0                   @ 020ECB60 0040a0e1
    ldr      r0, [r4, #4]             @ 020ECB64 040094e5
    cmp      r0, #0                   @ 020ECB68 000050e3
    beq      loc_020ECB84             @ 020ECB6C 0400000a
    cmp      r0, #0x64                @ 020ECB70 640050e3
    beq      loc_020ECB94             @ 020ECB74 0600000a
    cmp      r0, #0xc8                @ 020ECB78 c80050e3
    beq      loc_020ECBB0             @ 020ECB7C 0b00000a
    b        loc_020ECBC0             @ 020ECB80 0e0000ea
loc_020ECB84:
    bl       thunk_020EFBD8           @ 020ECB84 130c00eb
    mov      r0, #0x64                @ 020ECB88 6400a0e3
loc_020ECB8C:
    str      r0, [r4, #4]             @ 020ECB8C 040084e5
    b        loc_020ECBC0             @ 020ECB90 0a0000ea
loc_020ECB94:
    bl       sub_020EFC80             @ 020ECB94 390c00eb
    str      r0, [r4, #0xc]           @ 020ECB98 0c0084e5
    cmp      r0, #0                   @ 020ECB9C 000050e3
    beq      loc_020ECBC0             @ 020ECBA0 0600000a
    bl       sub_020EFC98             @ 020ECBA4 3b0c00eb
    mov      r0, #0xc8                @ 020ECBA8 c800a0e3
    b        loc_020ECB8C             @ 020ECBAC f6ffffea
loc_020ECBB0:
    bl       sub_020EFCBC             @ 020ECBB0 410c00eb
    cmp      r0, #0                   @ 020ECBB4 000050e3
    movne    r0, #1                   @ 020ECBB8 0100a013
    popne    {r4, pc}                 @ 020ECBBC 1080bd18
loc_020ECBC0:
    mov      r0, #6                   @ 020ECBC0 0600a0e3
    pop      {r4, pc}                 @ 020ECBC4 1080bde8

@ ======================================================================
@ sub_020ECBC8  [arm]  addr=0x020ECBC8 size=0x6C  category=unknown
@   - Contains a loop
@   - Calls: sub_020EF670, thunk_020EF718, sub_020EF730, sub_020EF754
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ECBC8:
    .arm
    push     {r4, lr}                 @ 020ECBC8 10402de9
    mov      r4, r0                   @ 020ECBCC 0040a0e1
    ldr      r0, [r4, #4]             @ 020ECBD0 040094e5
    cmp      r0, #0                   @ 020ECBD4 000050e3
    beq      loc_020ECBF0             @ 020ECBD8 0400000a
    cmp      r0, #0x64                @ 020ECBDC 640050e3
    beq      loc_020ECC00             @ 020ECBE0 0600000a
    cmp      r0, #0xc8                @ 020ECBE4 c80050e3
    beq      loc_020ECC1C             @ 020ECBE8 0b00000a
    b        loc_020ECC2C             @ 020ECBEC 0e0000ea
loc_020ECBF0:
    bl       sub_020EF670             @ 020ECBF0 9e0a00eb
    mov      r0, #0x64                @ 020ECBF4 6400a0e3
loc_020ECBF8:
    str      r0, [r4, #4]             @ 020ECBF8 040084e5
    b        loc_020ECC2C             @ 020ECBFC 0a0000ea
loc_020ECC00:
    bl       thunk_020EF718           @ 020ECC00 c40a00eb
    str      r0, [r4, #0xc]           @ 020ECC04 0c0084e5
    cmp      r0, #0                   @ 020ECC08 000050e3
    beq      loc_020ECC2C             @ 020ECC0C 0600000a
    bl       sub_020EF730             @ 020ECC10 c60a00eb
    mov      r0, #0xc8                @ 020ECC14 c800a0e3
    b        loc_020ECBF8             @ 020ECC18 f6ffffea
loc_020ECC1C:
    bl       sub_020EF754             @ 020ECC1C cc0a00eb
    cmp      r0, #0                   @ 020ECC20 000050e3
    movne    r0, #1                   @ 020ECC24 0100a013
    popne    {r4, pc}                 @ 020ECC28 1080bd18
loc_020ECC2C:
    mov      r0, #7                   @ 020ECC2C 0700a0e3
    pop      {r4, pc}                 @ 020ECC30 1080bde8

@ ======================================================================
@ sub_020ECC34  [arm]  addr=0x020ECC34 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208C0BC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ECC34:
    .arm
    push     {r3, lr}                 @ 020ECC34 08402de9
    bl       sub_0208C0BC             @ 020ECC38 1f7dfeeb
    mvn      r0, #0                   @ 020ECC3C 0000e0e3
    pop      {r3, pc}                 @ 020ECC40 0880bde8

@ ======================================================================
@ sub_020ECC44  [arm]  addr=0x020ECC44 size=0x1F0  category=unknown
@   - Uses multiply instructions
@   - Calls: resource_ref_acquire, heap_alloc, alloc_count_inc, thunk_02088138
@   - Called from 7 known site(s)
@ ======================================================================
sub_020ECC44:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020ECC44 f04f2de9
    sub      sp, sp, #0x44            @ 020ECC48 44d04de2
    ldr      r5, [sp, #0x70]          @ 020ECC4C 70509de5
    mov      r8, r0                   @ 020ECC50 0080a0e1
    cmp      r5, #4                   @ 020ECC54 040055e3
    mov      r7, r1                   @ 020ECC58 0170a0e1
    str      r2, [sp, #0xc]           @ 020ECC5C 0c208de5
    mov      r6, r3                   @ 020ECC60 0360a0e1
    movgt    r5, #4                   @ 020ECC64 0450a0c3
    bgt      loc_020ECC74             @ 020ECC68 010000ca
    cmp      r5, #0                   @ 020ECC6C 000055e3
    movlt    r5, #0                   @ 020ECC70 0050a0b3
loc_020ECC74:
    mov      r0, #0                   @ 020ECC74 0000a0e3
    bl       resource_ref_acquire     @ 020ECC78 2b70feeb
    ldr      r0, [pc, #0x188]         @ 020ECC7C 88019fe5
    mov      r1, #0x68                @ 020ECC80 6810a0e3
    ldr      r0, [r0]                 @ 020ECC84 000090e5
    mov      r2, #4                   @ 020ECC88 0420a0e3
    bl       heap_alloc               @ 020ECC8C 8eeefceb
    movs     sl, r0                   @ 020ECC90 00a0b0e1
    beq      loc_020ECC9C             @ 020ECC94 0000000a
    bl       alloc_count_inc          @ 020ECC98 1e35feeb
loc_020ECC9C:
    mov      r0, #0x14                @ 020ECC9C 1400a0e3
    mul      r4, r5, r0               @ 020ECCA0 950004e0
    mov      sb, #0                   @ 020ECCA4 0090a0e3
    ldr      r0, [pc, #0x160]         @ 020ECCA8 60019fe5 | ptr 0x0215AFE2
    strh     sb, [sl, #0x64]          @ 020ECCAC b496cae1
    ldrsh    r0, [r0, r4]             @ 020ECCB0 f40090e1
    cmp      r0, #0                   @ 020ECCB4 000050e3
    ldrne    r0, [pc, #0x154]         @ 020ECCB8 54019f15 | ptr 0x0215AFE4
    ldrshne  r0, [r0, r4]             @ 020ECCBC f4009011
    cmpne    r0, #0                   @ 020ECCC0 00005013
    beq      loc_020ECD24             @ 020ECCC4 1600000a
    ldr      fp, [pc, #0x148]         @ 020ECCC8 48b19fe5 | ptr 0x0215AFDC
    ldrsh    r1, [sp, #0x68]          @ 020ECCCC f816dde1
    ldrsh    r0, [fp, r4]             @ 020ECCD0 f4009be1
    strh     r6, [sp, #0x10]          @ 020ECCD4 b061cde1
    strh     r1, [sp, #0x12]          @ 020ECCD8 b211cde1
    add      sb, fp, r4               @ 020ECCDC 04908be0
    bl       thunk_02088138           @ 020ECCE0 146dfeeb
    ldrb     r2, [sp, #0x6c]          @ 020ECCE4 6c20dde5
    .thumb
loc_020ECCE8:
    asrs     r2, r0, #0x20            @ 020ECCE8 0210
    b        loc_020ED200             @ 020ECCEA 89e2
    .word    0xE28D0010          @ 020ECCEC
    .word    0xE58D2000          @ 020ECCF0
    .word    0xE58D1004          @ 020ECCF4
    .word    0xE58D0008          @ 020ECCF8
    .word    0xE19B20F4          @ 020ECCFC
    .word    0xE59D300C          @ 020ECD00
    .word    0xE1A00008          @ 020ECD04
    .word    0xE1A01007          @ 020ECD08
    .word    0xEBFE6B4D          @ 020ECD0C
    .word    0xE19B00F4          @ 020ECD10
    .word    0xEBFE6D0E          @ 020ECD14
    .word    0xE1A09000          @ 020ECD18
    .word    0xE19B00F4          @ 020ECD1C
    .word    0xEBFE6D35          @ 020ECD20
    .arm
loc_020ECD24:
    ldrh     r1, [sl, #0x64]          @ 020ECD24 b416dae1
    lsl      r0, sb, #0x10            @ 020ECD28 0908a0e1
    ldrb     r3, [sp, #0x6c]          @ 020ECD2C 6c30dde5
    add      r0, r1, r0, lsr #16      @ 020ECD30 200881e0
    strh     r0, [sl, #0x64]          @ 020ECD34 b406cae1
    ldr      r1, [pc, #0xdc]          @ 020ECD38 dc109fe5 | ptr 0x0215AFEE
    ldr      r0, [pc, #0xdc]          @ 020ECD3C dc009fe5 | ptr 0x0215AFEF
    ldrb     r2, [r1, r4]             @ 020ECD40 0420d1e7
    ldrb     r0, [r0, r4]             @ 020ECD44 0400d0e7
    add      r1, r3, #3               @ 020ECD48 031083e2
    and      r3, r1, #0xff            @ 020ECD4C ff3001e2
    mov      sb, #0                   @ 020ECD50 0090a0e3
    mov      fp, #8                   @ 020ECD54 08b0a0e3
    str      fp, [sp, #0x20]          @ 020ECD58 20b08de5
    str      r3, [sp, #0x24]          @ 020ECD5C 24308de5
    ldr      fp, [pc, #0xbc]          @ 020ECD60 bcb09fe5 | ptr 0x0215AFEA
    ldr      r3, [pc, #0xbc]          @ 020ECD64 bc309fe5 | ptr 0x0215AFEC
    ldr      ip, [pc, #0xbc]          @ 020ECD68 bcc09fe5 | ptr 0x0215AFE6
    str      r2, [sp, #0x28]          @ 020ECD6C 28208de5
    ldrsh    r2, [ip, r4]             @ 020ECD70 f4209ce1
    str      r8, [sp, #0x14]          @ 020ECD74 14808de5
    str      r7, [sp, #0x18]          @ 020ECD78 18708de5
    str      sb, [sp, #0x1c]          @ 020ECD7C 1c908de5
    str      r0, [sp, #0x2c]          @ 020ECD80 2c008de5
    ldrh     r0, [sl, #0x64]          @ 020ECD84 b406dae1
    ldr      ip, [sp, #0xc]           @ 020ECD88 0cc09de5
    ldrsh    fp, [fp, r4]             @ 020ECD8C f4b09be1
    add      ip, ip, r0               @ 020ECD90 00c08ce0
    ldrsh    r3, [r3, r4]             @ 020ECD94 f43093e1
    ldr      r1, [pc, #0x90]          @ 020ECD98 90109fe5 | ptr 0x0215AFE8
    add      r2, r6, r2               @ 020ECD9C 022086e0
    ldrsh    r4, [r1, r4]             @ 020ECDA0 f44091e1
    ldrsh    r0, [sp, #0x68]          @ 020ECDA4 f806dde1
    add      r1, sp, #0x14            @ 020ECDA8 14108de2
    str      ip, [sp, #0x30]          @ 020ECDAC 30c08de5
    add      r0, r0, r4               @ 020ECDB0 040080e0
    strh     r0, [sp, #0x3a]          @ 020ECDB4 ba03cde1
    strh     fp, [sp, #0x34]          @ 020ECDB8 b4b3cde1
    .thumb
loc_020ECDBC:
    adds     r3, #0xb6                @ 020ECDBC b633
    b        loc_020ED15C             @ 020ECDBE cde1
    .word    0xE1CD23B8          @ 020ECDC0
    .word    0xE1CD93BC          @ 020ECDC4
    .word    0xE28A0014          @ 020ECDC8
    .word    0xEBFE7022          @ 020ECDCC
    .word    0xE1DA26B4          @ 020ECDD0
    .word    0xE1DD16F8          @ 020ECDD4
    .word    0xE0820000          @ 020ECDD8
    .word    0xE1CA06B4          @ 020ECDDC
    .word    0xE58A8000          @ 020ECDE0
    .word    0xE58A7004          @ 020ECDE4
    .word    0xE1CA60BA          @ 020ECDE8
    .word    0xE1CA10BC          @ 020ECDEC
    .word    0xE1CA50B8          @ 020ECDF0
    .word    0xE1CA90BE          @ 020ECDF4
    .word    0xE1CA91B0          @ 020ECDF8
    .word    0xE1A0000A          @ 020ECDFC
    .word    0xE1CA91B2          @ 020ECE00
    .word    0xE28DD044          @ 020ECE04
    .hword   0x8FF0              @ 020ECE08
loc_020ECE0A:
    pop.w    {r2, r4, sb, sl, ip, sp} @ 020ECE0A bde81436
    lsls     r7, r2, #8               @ 020ECE0E 1702
    add      r7, sp, #0x388           @ 020ECE10 e2af
    lsls     r5, r2, #8               @ 020ECE12 1502
    add      r7, sp, #0x390           @ 020ECE14 e4af
    lsls     r5, r2, #8               @ 020ECE16 1502
    add      r7, sp, #0x370           @ 020ECE18 dcaf
loc_020ECE1A:
    lsls     r5, r2, #8               @ 020ECE1A 1502
    add      r7, sp, #0x3b8           @ 020ECE1C eeaf
    lsls     r5, r2, #8               @ 020ECE1E 1502
    add      r7, sp, #0x3bc           @ 020ECE20 efaf
    lsls     r5, r2, #8               @ 020ECE22 1502
    add      r7, sp, #0x3a8           @ 020ECE24 eaaf
    lsls     r5, r2, #8               @ 020ECE26 1502
    add      r7, sp, #0x3b0           @ 020ECE28 ecaf
    lsls     r5, r2, #8               @ 020ECE2A 1502
    add      r7, sp, #0x398           @ 020ECE2C e6af
    lsls     r5, r2, #8               @ 020ECE2E 1502
    add      r7, sp, #0x3a0           @ 020ECE30 e8af
    lsls     r5, r2, #8               @ 020ECE32 1502

@ ======================================================================
@ sub_020ECE34  [thumb]  addr=0x020ECE34 size=0xAC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 9 known site(s)
@ ======================================================================
sub_020ECE34:
    .thumb
    ands     r0, r3                   @ 020ECE34 1840
    .hword   0xE92D              @ 020ECE36
    .hword   0xD00C              @ 020ECE38
loc_020ECE3A:
    b        loc_020ED2D8             @ 020ECE3A 4de2
    .word    0xE1A04000          @ 020ECE3C
    .word    0xE2840014          @ 020ECE40
    .word    0xEBFE70F3          @ 020ECE44
    .word    0xE3540000          @ 020ECE48
    .word    0x0A000000          @ 020ECE4C
    .word    0xEBFE34B6          @ 020ECE50
    .word    0xE59F0070          @ 020ECE54
    .word    0xE1A01004          @ 020ECE58
    .word    0xE5900000          @ 020ECE5C
    .word    0xEBFCEE25          @ 020ECE60
    .hword   0x0000              @ 020ECE64
loc_020ECE66:
    b        loc_020ED5AA             @ 020ECE66 a0e3
    .word    0xEBFE6FCD          @ 020ECE68
    .word    0xE1D420F8          @ 020ECE6C
    .word    0xE3A00014          @ 020ECE70
    .word    0xE59F1054          @ 020ECE74
    .word    0xE16C0082          @ 020ECE78
    .word    0xE59F0050          @ 020ECE7C
    .word    0xE19110FC          @ 020ECE80
    .word    0xE19000FC          @ 020ECE84
    .word    0xE1D420FA          @ 020ECE88
    .word    0xE3510000          @ 020ECE8C
    .word    0x13500000          @ 020ECE90
    .word    0x059F103C          @ 020ECE94
    .word    0x059F003C          @ 020ECE98
    .word    0xE1D430FC          @ 020ECE9C
    .word    0x019110FC          @ 020ECEA0
    .word    0x019000FC          @ 020ECEA4
    .word    0xE58D1000          @ 020ECEA8
    .word    0xE58D0004          @ 020ECEAC
    .word    0xE3A00000          @ 020ECEB0
    .word    0xE58D0008          @ 020ECEB4
    .word    0xE8940003          @ 020ECEB8
loc_020ECEBC:
    sbcs     r4, r1                   @ 020ECEBC 8c41
    .hword   0xEBFE              @ 020ECEBE
    .word    0xE3A00001          @ 020ECEC0
    .word    0xE28DD00C          @ 020ECEC4
    .word    0xE8BD8018          @ 020ECEC8
    .word    0x02173614          @ 020ECECC
    .word    0x0215AFE2          @ 020ECED0
    .word    0x0215AFE4          @ 020ECED4
    .word    0x0215AFEA          @ 020ECED8
    .word    0x0215AFEC          @ 020ECEDC

@ ======================================================================
@ sub_020ECEE0  [arm]  addr=0x020ECEE0 size=0x8C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 9 known site(s)
@ ======================================================================
sub_020ECEE0:
    .arm
    push     {r3, r4, r5, lr}         @ 020ECEE0 38402de9
    sub      sp, sp, #8               @ 020ECEE4 08d04de2
    mov      r5, r0                   @ 020ECEE8 0050a0e1
    .thumb
loc_020ECEEC:
    movs     r4, r2                   @ 020ECEEC 1400
    b        loc_020ED3FC             @ 020ECEEE 85e2
    .word    0xE1A04001          @ 020ECEF0
    .word    0xEBFE70F5          @ 020ECEF4
    .word    0xE1D501B2          @ 020ECEF8
    .word    0xE3A03000          @ 020ECEFC
    .hword   0x0001              @ 020ECF00
loc_020ECF02:
    b        loc_020ED526             @ 020ECF02 10e3
    .word    0x11D502B4          @ 020ECF04
    .word    0x01D512B4          @ 020ECF08
    .word    0x13800002          @ 020ECF0C
    .word    0x059F004C          @ 020ECF10
    .word    0x00010000          @ 020ECF14
    .word    0xE1C502B4          @ 020ECF18
    .word    0xE1D501B2          @ 020ECF1C
    .word    0xE3100002          @ 020ECF20
    .word    0x11D502B4          @ 020ECF24
    .word    0x01D512B4          @ 020ECF28
    .word    0x13800008          @ 020ECF2C
    .word    0x059F0030          @ 020ECF30
    .word    0x00010000          @ 020ECF34
    .word    0xE1C502B4          @ 020ECF38
    .word    0xE3E00000          @ 020ECF3C
    .word    0xE88D0011          @ 020ECF40
    .word    0xE1D510FE          @ 020ECF44
    .word    0xE1D521F0          @ 020ECF48
    .word    0xE2850014          @ 020ECF4C
    .word    0xEBFE70C9          @ 020ECF50
    .word    0xE2850014          @ 020ECF54
    .word    0xEBFE70D1          @ 020ECF58
    .word    0xE28DD008          @ 020ECF5C
    .word    0xE8BD8038          @ 020ECF60
    .word    0x0000FFFD          @ 020ECF64
    .word    0x0000FFF7          @ 020ECF68

@ ======================================================================
@ sub_020ECF6C  [arm]  addr=0x020ECF6C size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_020892A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020ECF6C:
    .arm
    push     {r4, lr}                 @ 020ECF6C 10402de9
    mov      r4, r0                   @ 020ECF70 0040a0e1
    add      r0, r4, #0x14            @ 020ECF74 140084e2
    bl       sub_020892D0             @ 020ECF78 d470feeb
    add      r0, r4, #0x14            @ 020ECF7C 140084e2
    bl       sub_020892A4             @ 020ECF80 c770feeb
    pop      {r4, pc}                 @ 020ECF84 1080bde8

@ ======================================================================
@ sub_020ECF88  [arm]  addr=0x020ECF88 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 1 known site(s)
@ ======================================================================
sub_020ECF88:
    .arm
    push     {r3, lr}                 @ 020ECF88 08402de9
    ldr      r0, [pc, #0x14]          @ 020ECF8C 14009fe5
    ldr      r0, [r0]                 @ 020ECF90 000090e5
    cmp      r0, #0                   @ 020ECF94 000050e3
    moveq    r0, #0                   @ 020ECF98 0000a003
    popeq    {r3, pc}                 @ 020ECF9C 0880bd08
    bl       task_find_by_id          @ 020ECFA0 6d30feeb
    pop      {r3, pc}                 @ 020ECFA4 0880bde8

@ ======================================================================
@ sub_020ECFA8  [thumb]  addr=0x020ECFA8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ECFA8:
    .thumb
    push     {r3, r6, lr}             @ 020ECFA8 48b5
    lsls     r3, r4, #8               @ 020ECFAA 2302

@ ======================================================================
@ thunk_020ECFAC  [thumb]  addr=0x020ECFAC size=0x40  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020ECFAC:
    .thumb
    ands     r0, r7                   @ 020ECFAC 3840
    push.w   {r2, r4, r5, lr}         @ 020ECFAE 2de93440
    b        loc_020ECAF4             @ 020ECFB2 9fe5
    .word    0xE1A05000          @ 020ECFB4
    .word    0xE5940000          @ 020ECFB8
    .word    0xE3500000          @ 020ECFBC
    .word    0x13A00000          @ 020ECFC0
    .word    0x18BD8038          @ 020ECFC4
    .word    0xE59F0020          @ 020ECFC8
    .word    0xE59F1020          @ 020ECFCC
    .word    0xE3A02C02          @ 020ECFD0
    .word    0xEBFE3019          @ 020ECFD4
    .word    0xE5902014          @ 020ECFD8
    .word    0xE1A01005          @ 020ECFDC
    .word    0xE5842000          @ 020ECFE0
    .word    0xEB00004D          @ 020ECFE4
    .word    0xE8BD8038          @ 020ECFE8

@ ======================================================================
@ memset_020ECFEC  [thumb]  addr=0x020ECFEC size=0xC  category=memset
@   - Small leaf loop that only stores memory (memset/fill-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memset_020ECFEC:
    .thumb
    push     {r3, r6, lr}             @ 020ECFEC 48b5
    lsls     r3, r4, #8               @ 020ECFEE 2302
    beq      memset_020ECFEC          @ 020ECFF0 fcd0
    lsls     r6, r1, #8               @ 020ECFF2 0e02
    bne      sub_020ED010             @ 020ECFF4 0cd1
    lsls     r6, r1, #8               @ 020ECFF6 0e02

@ ======================================================================
@ sub_020ECFF8  [thumb]  addr=0x020ECFF8 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020ECFF8:
    .thumb
    ands     r0, r1                   @ 020ECFF8 0840
    push.w   {r2, r3}                 @ 020ECFFA 2de90c00
    add.w    r0, r0, r0               @ 020ECFFE 00eb0000
    b        loc_020ED6A6             @ 020ED002 50e3
    .word    0x03A00001          @ 020ED004
    .word    0x13A00000          @ 020ED008
    .word    0xE8BD8008          @ 020ED00C

@ ======================================================================
@ sub_020ED010  [thumb]  addr=0x020ED010 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020ED010:
    .thumb
    ands     r0, r1                   @ 020ED010 0840
    .hword   0xE92D              @ 020ED012
    .word    0xEBFFFFDB          @ 020ED014
    .word    0xE3500000          @ 020ED018
    .word    0x03A00000          @ 020ED01C
    .word    0x15901034          @ 020ED020
    .word    0x13811102          @ 020ED024
    .word    0x15801034          @ 020ED028
    .word    0x13A00001          @ 020ED02C
    .word    0xE8BD8008          @ 020ED030

@ ======================================================================
@ sub_020ED034  [arm]  addr=0x020ED034 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020ED034:
    .arm
    ldr      r0, [pc, #0x10]          @ 020ED034 10009fe5
    ldr      r0, [r0]                 @ 020ED038 000090e5
    cmp      r0, #0                   @ 020ED03C 000050e3
    moveq    r0, #1                   @ 020ED040 0100a003
    movne    r0, #0                   @ 020ED044 0000a013
    bx       lr                       @ 020ED048 1eff2fe1

@ ======================================================================
@ sub_020ED04C  [thumb]  addr=0x020ED04C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ED04C:
    .thumb
    push     {r3, r6, lr}             @ 020ED04C 48b5
    lsls     r3, r4, #8               @ 020ED04E 2302

@ ======================================================================
@ thunk_020ED050  [thumb]  addr=0x020ED050 size=0x44  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020ED050:
    .thumb
    ands     r0, r2                   @ 020ED050 1040
    stmdb    sp!, {lr}                @ 020ED052 2de90040
    b        loc_020ED39A             @ 020ED056 a0e1
    .word    0xEBFFFFCA          @ 020ED058
    .word    0xE3500000          @ 020ED05C
    .word    0x03A00000          @ 020ED060
    .word    0x08BD8010          @ 020ED064
    .word    0xE5901034          @ 020ED068
    .word    0xE3540000          @ 020ED06C
    .word    0xE3C1100A          @ 020ED070
    .word    0xE5801034          @ 020ED074
    .word    0xE1A01001          @ 020ED078
    .word    0xB3811008          @ 020ED07C
    .word    0xA3811002          @ 020ED080
    .word    0xE5801034          @ 020ED084
    .word    0xE5804038          @ 020ED088
    .word    0xE3A00001          @ 020ED08C
    .word    0xE8BD8010          @ 020ED090

@ ======================================================================
@ sub_020ED094  [arm]  addr=0x020ED094 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: digimon_uid_valid, sub_020ED0D4, thunk_020ED050
@   - Called from 1 known site(s)
@ ======================================================================
sub_020ED094:
    .arm
    push     {r4, lr}                 @ 020ED094 10402de9
    movs     r4, r0                   @ 020ED098 0040b0e1
    beq      loc_020ED0AC             @ 020ED09C 0200000a
    bl       digimon_uid_valid        @ 020ED0A0 7803ffeb
    cmp      r0, #0                   @ 020ED0A4 000050e3
    bne      loc_020ED0B8             @ 020ED0A8 0200001a
loc_020ED0AC:
    bl       sub_020ED0D4             @ 020ED0AC 080000eb
    mov      r0, #1                   @ 020ED0B0 0100a0e3
    pop      {r4, pc}                 @ 020ED0B4 1080bde8
loc_020ED0B8:
    ldrsh    r0, [r4, #0xc]           @ 020ED0B8 fc00d4e1
    bl       thunk_020ED050           @ 020ED0BC e3ffffeb
    pop      {r4, pc}                 @ 020ED0C0 1080bde8

@ ======================================================================
@ sub_020ED0C4  [arm]  addr=0x020ED0C4 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: digimon_find_by_uid, sub_020ED094
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ED0C4:
    .arm
    push     {r3, lr}                 @ 020ED0C4 08402de9
    bl       digimon_find_by_uid      @ 020ED0C8 7703ffeb
    bl       sub_020ED094             @ 020ED0CC f0ffffeb
    pop      {r3, pc}                 @ 020ED0D0 0880bde8

@ ======================================================================
@ sub_020ED0D4  [arm]  addr=0x020ED0D4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020ECF88
@   - Called from 1 known site(s)
@ ======================================================================
sub_020ED0D4:
    .arm
    push     {r3, lr}                 @ 020ED0D4 08402de9
loc_020ED0D8:
    bl       sub_020ECF88             @ 020ED0D8 aaffffeb
    cmp      r0, #0                   @ 020ED0DC 000050e3
    moveq    r0, #0                   @ 020ED0E0 0000a003
    ldrne    r1, [r0, #0x34]          @ 020ED0E4 34109015
    bicne    r1, r1, #0xa             @ 020ED0E8 0a10c113
    orrne    r1, r1, #8               @ 020ED0EC 08108113
    strne    r1, [r0, #0x34]          @ 020ED0F0 34108015
    movne    r0, #1                   @ 020ED0F4 0100a013
    pop      {r3, pc}                 @ 020ED0F8 0880bde8

@ ======================================================================
@ sub_020ED0FC  [arm]  addr=0x020ED0FC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020ED1E0
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ED0FC:
    .arm
    push     {r3, lr}                 @ 020ED0FC 08402de9
    bl       task_get_current         @ 020ED100 0e30feeb
    bl       sub_020ED1E0             @ 020ED104 350000eb
    pop      {r3, pc}                 @ 020ED108 0880bde8
    .word    0xE59F0008          @ 020ED10C
    .word    0xE3A01000          @ 020ED110
    .word    0xE5801000          @ 020ED114
    .word    0xE12FFF1E          @ 020ED118

@ ======================================================================
@ sub_020ED11C  [thumb]  addr=0x020ED11C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ED11C:
    .thumb
    push     {r3, r6, lr}             @ 020ED11C 48b5
    lsls     r3, r4, #8               @ 020ED11E 2302

@ ======================================================================
@ sub_020ED120  [thumb]  addr=0x020ED120 size=0xC0  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ED120:
    .thumb
    eors     r0, r6                   @ 020ED120 7040
    .hword   0xE92D              @ 020ED122
    .word    0xE24DD028          @ 020ED124
    .word    0xE1A05000          @ 020ED128
    .word    0xE3A04000          @ 020ED12C
    .word    0xE1A0C001          @ 020ED130
    .word    0xE5854034          @ 020ED134
    .word    0xE285601C          @ 020ED138
    .word    0xE8BC000F          @ 020ED13C
    .word    0xE8A6000F          @ 020ED140
    .word    0xE89C0003          @ 020ED144
    .word    0xE8860003          @ 020ED148
    .word    0xE3A06008          @ 020ED14C
    .word    0xE1A01004          @ 020ED150
    .word    0xE1A02006          @ 020ED154
    .word    0xE2850040          @ 020ED158
loc_020ED15C:
    ldr      r1, [r1, #0x38]          @ 020ED15C 896b
    .hword   0xEBFC              @ 020ED15E
    .word    0xE2461009          @ 020ED160
    .word    0xE5950020          @ 020ED164
    .word    0xE5851040          @ 020ED168
    .word    0xE5851044          @ 020ED16C
    .word    0xE3100002          @ 020ED170
    .word    0x1A000014          @ 020ED174
    .word    0xE3A00061          @ 020ED178
    .word    0xE58D0004          @ 020ED17C
    .word    0xE5950024          @ 020ED180
    .word    0xE3A03000          @ 020ED184
    .word    0xE58D0008          @ 020ED188
    .word    0xE5950028          @ 020ED18C
    .word    0xE58D000C          @ 020ED190
    .word    0xE5D50031          @ 020ED194
    .word    0xE5CD001C          @ 020ED198
    .word    0xE5D5002F          @ 020ED19C
    .word    0xE5CD001D          @ 020ED1A0
    .word    0xE595001C          @ 020ED1A4
    .word    0xE3500000          @ 020ED1A8
    .word    0xE28D0004          @ 020ED1AC
    .word    0xE58D0000          @ 020ED1B0
    .word    0x13A04001          @ 020ED1B4
    .word    0xE5D5202C          @ 020ED1B8
    .word    0xE1A01004          @ 020ED1BC
    .word    0xE3A0002A          @ 020ED1C0
    .word    0xEBFE5DF8          @ 020ED1C4
    .word    0xE5850044          @ 020ED1C8
    .word    0xE3A00000          @ 020ED1CC
    .word    0xE585003C          @ 020ED1D0
    .word    0xE3A00001          @ 020ED1D4
    .word    0xE28DD028          @ 020ED1D8
    .word    0xE8BD8070          @ 020ED1DC

@ ======================================================================
@ sub_020ED1E0  [arm]  addr=0x020ED1E0 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020ED27C, sub_02079118
@   - Called from 1 known site(s)
@ ======================================================================
sub_020ED1E0:
    .arm
    push     {r4, lr}                 @ 020ED1E0 10402de9
    mov      r4, r0                   @ 020ED1E4 0040a0e1
    ldr      r1, [r4, #0x34]          @ 020ED1E8 341094e5
    tst      r1, #0x80000000          @ 020ED1EC 020111e3
    beq      loc_020ED208             @ 020ED1F0 0400000a
    bl       sub_020ED27C             @ 020ED1F4 200000eb
    mov      r0, r4                   @ 020ED1F8 0400a0e1
    bl       sub_02079118             @ 020ED1FC c52ffeeb
    .thumb
loc_020ED200:
    movs     r1, r0                   @ 020ED200 0100
    b        loc_020ED946             @ 020ED202 a0e3
    .word    0xE8BD8010          @ 020ED204
    .arm
loc_020ED208:
    ldr      r0, [r4, #0x3c]          @ 020ED208 3c0094e5
    cmp      r0, #0                   @ 020ED20C 000050e3
    subgt    r0, r0, #1               @ 020ED210 010040c2
    strgt    r0, [r4, #0x3c]          @ 020ED214 3c0084c5
    .thumb
loc_020ED218:
    movs     r1, r0                   @ 020ED218 0100
    stm      r3!, {r5, r7}            @ 020ED21A a0c3
    strh     r0, [r2]                 @ 020ED21C 1080
    ldm      r0, {r0, r2, r3, r4, r5, r7} @ 020ED21E bdc8
    movs     r2, r0                   @ 020ED220 0200
    b        loc_020ED848             @ 020ED222 11e3
    .word    0x0A000008          @ 020ED224
    .word    0xE5941038          @ 020ED228
    .word    0xE2840040          @ 020ED22C
    .word    0xE284201C          @ 020ED230
    .word    0xEB00001C          @ 020ED234
    .word    0xE5941034          @ 020ED238
    .word    0xE3A0000F          @ 020ED23C
    .word    0xE3C11002          @ 020ED240
    .word    0xE5841034          @ 020ED244
    .word    0xE584003C          @ 020ED248
    .word    0xE5940034          @ 020ED24C
    .word    0xE3100008          @ 020ED250
    .word    0x0A000006          @ 020ED254
    .word    0xE2840040          @ 020ED258
    .word    0xEB000047          @ 020ED25C
    .word    0xE5941034          @ 020ED260
    .word    0xE3A0000F          @ 020ED264
    .word    0xE3C11008          @ 020ED268
    .word    0xE5841034          @ 020ED26C
    .word    0xE584003C          @ 020ED270
    .word    0xE3A00001          @ 020ED274
    .word    0xE8BD8010          @ 020ED278

@ ======================================================================
@ sub_020ED27C  [arm]  addr=0x020ED27C size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020ED380, obj_destroy
@   - Called from 1 known site(s)
@ ======================================================================
sub_020ED27C:
    .arm
    push     {r3, r4, r5, lr}         @ 020ED27C 38402de9
    mov      r5, r0                   @ 020ED280 0050a0e1
    add      r0, r5, #0x40            @ 020ED284 400085e2
    bl       thunk_020ED380           @ 020ED288 3c0000eb
    ldr      r0, [r5, #0x44]          @ 020ED28C 440095e5
    mvn      r4, #0                   @ 020ED290 0040e0e3
    cmp      r0, r4                   @ 020ED294 040050e1
    beq      loc_020ED2A4             @ 020ED298 0100000a
    bl       obj_destroy              @ 020ED29C c05efeeb
    str      r4, [r5, #0x44]          @ 020ED2A0 444085e5
loc_020ED2A4:
    mov      r0, #1                   @ 020ED2A4 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020ED2A8 3880bde8

@ ======================================================================
@ sub_020ED2AC  [arm]  addr=0x020ED2AC size=0x5A  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info, thunk_020ED380
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ED2AC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020ED2AC f0412de9
    sub      sp, sp, #0x30            @ 020ED2B0 30d04de2
    mov      r7, r1                   @ 020ED2B4 0170a0e1
    mov      r6, r0                   @ 020ED2B8 0060a0e1
    mov      r0, r7                   @ 020ED2BC 0700a0e1
    mov      r5, r2                   @ 020ED2C0 0250a0e1
    bl       species_get_info         @ 020ED2C4 43fdfeeb
    mov      r4, r0                   @ 020ED2C8 0040a0e1
    mov      r0, r6                   @ 020ED2CC 0600a0e1
    bl       thunk_020ED380           @ 020ED2D0 2a0000eb
    cmp      r4, #0                   @ 020ED2D4 000054e3
    .thumb
loc_020ED2D8:
    movs     r3, r0                   @ 020ED2D8 0300
    subs     r0, r0, r0               @ 020ED2DA 001a
    movs     r4, r0                   @ 020ED2DC 0400
    b        loc_020ECE0A             @ 020ED2DE 94e5
    .word    0xE3500000          @ 020ED2E0
    .word    0x028DD030          @ 020ED2E4
    .word    0x08BD81F0          @ 020ED2E8
    .hword   0x0004              @ 020ED2EC
loc_020ED2EE:
    b        loc_020ECE1A             @ 020ED2EE 94e5
    .word    0xE28D1008          @ 020ED2F0
    .word    0xE1D040F6          @ 020ED2F4
    .word    0xE28D2004          @ 020ED2F8
    .word    0xE1A00007          @ 020ED2FC
    .word    0xE3540000          @ 020ED300
    .hword   0x4070              @ 020ED304

@ ======================================================================
@ sub_020ED306  [thumb]  addr=0x020ED306 size=0x7A  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ED306:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020ED306 9fb5
    str      r1, [r2, #0x38]          @ 020ED308 9163
    add.w    r0, r0, r2, lsr #8       @ 020ED30A 00eb1220
    b        loc_020ECEBC             @ 020ED30E d5e5
    .word    0xE595E00C          @ 020ED310
    .word    0xE5D53014          @ 020ED314
    .word    0xE5951000          @ 020ED318
    .word    0xE5CD2025          @ 020ED31C
    .word    0xE3A00061          @ 020ED320
    .word    0xE3510000          @ 020ED324
    .word    0x03A01000          @ 020ED328
    .word    0xE58D000C          @ 020ED32C
    .word    0xE5CD3024          @ 020ED330
    .word    0xE5958008          @ 020ED334
    .word    0xE59D7008          @ 020ED338
loc_020ED33C:
    movs     r0, #0x11                @ 020ED33C 1120
    b        loc_020ECEEC             @ 020ED33E d5e5
    .word    0xE0887007          @ 020ED340
    .word    0xE59DC004          @ 020ED344
    .word    0xE24EE060          @ 020ED348
    .word    0xE08EC00C          @ 020ED34C
    .word    0xE58D7010          @ 020ED350
    .word    0xE58DC014          @ 020ED354
    .word    0xE28D500C          @ 020ED358
    .word    0x13A01001          @ 020ED35C
    .word    0xE1A00004          @ 020ED360
    .word    0xE3A03000          @ 020ED364
    .word    0xE58D5000          @ 020ED368
    .word    0xEBFE5D8E          @ 020ED36C
    .word    0xE5860000          @ 020ED370
    .word    0xE28DD030          @ 020ED374
    .word    0xE8BD81F0          @ 020ED378
    .word    0x00000401          @ 020ED37C

@ ======================================================================
@ thunk_020ED380  [thumb]  addr=0x020ED380 size=0x24  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020ED380:
    .thumb
    ands     r0, r7                   @ 020ED380 3840
    push.w   {ip, lr}                 @ 020ED382 2de90050
    b        loc_020ED6CA             @ 020ED386 a0e1
    .word    0xE5950000          @ 020ED388
    .word    0xE3E04000          @ 020ED38C
    .word    0xE1500004          @ 020ED390
    .word    0x08BD8038          @ 020ED394
    .word    0xEBFE5E81          @ 020ED398
    .word    0xE5854000          @ 020ED39C
    .word    0xE8BD8038          @ 020ED3A0

@ ======================================================================
@ sub_020ED3A4  [arm]  addr=0x020ED3A4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 1 known site(s)
@ ======================================================================
sub_020ED3A4:
    .arm
    push     {r3, lr}                 @ 020ED3A4 08402de9
    ldr      r0, [pc, #0x14]          @ 020ED3A8 14009fe5
    ldr      r0, [r0]                 @ 020ED3AC 000090e5
    cmp      r0, #0                   @ 020ED3B0 000050e3
    moveq    r0, #0                   @ 020ED3B4 0000a003
    popeq    {r3, pc}                 @ 020ED3B8 0880bd08
    bl       task_find_by_id          @ 020ED3BC 662ffeeb
    pop      {r3, pc}                 @ 020ED3C0 0880bde8

@ ======================================================================
@ sub_020ED3C4  [thumb]  addr=0x020ED3C4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ED3C4:
    .thumb
    push     {r2, r3, r6, lr}         @ 020ED3C4 4cb5
    lsls     r3, r4, #8               @ 020ED3C6 2302

@ ======================================================================
@ sub_020ED3C8  [thumb]  addr=0x020ED3C8 size=0x2A0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ED3C8:
    .thumb
    ldr      r7, [pc, #0x3c0]         @ 020ED3C8 f04f
    .hword   0xE92D              @ 020ED3CA
    .word    0xE24DD024          @ 020ED3CC
    .word    0xE1A08000          @ 020ED3D0
    .word    0xE1A06001          @ 020ED3D4
    .word    0xE1A04002          @ 020ED3D8
    .word    0xE59F027C          @ 020ED3DC
    .word    0xE59F127C          @ 020ED3E0
    .word    0xE3A02C02          @ 020ED3E4
    .word    0xE1A05003          @ 020ED3E8
    .word    0xEBFE2F13          @ 020ED3EC
    .word    0xE1A07000          @ 020ED3F0
    .word    0xE5971014          @ 020ED3F4
    .word    0xE59F0268          @ 020ED3F8
loc_020ED3FC:
    asrs     r0, r0, #0x20            @ 020ED3FC 0010
    b        loc_020ECF02             @ 020ED3FE 80e5
    .word    0xE587801C          @ 020ED400
    .word    0xE5876020          @ 020ED404
    .word    0xEBFEE16E          @ 020ED408
    .word    0xE5870024          @ 020ED40C
    .word    0xE3A06000          @ 020ED410
    .word    0xE5DD1048          @ 020ED414
    .word    0xE5C75028          @ 020ED418
    .word    0xE5DD004C          @ 020ED41C
    .word    0xE5C71029          @ 020ED420
    .word    0xE5DD1050          @ 020ED424
    .word    0xE5C7002A          @ 020ED428
    .word    0xE5DD0054          @ 020ED42C
    .word    0xE5C7102B          @ 020ED430
    .word    0xE2468001          @ 020ED434
    .word    0xE5C7002C          @ 020ED438
    .word    0xE1C743B0          @ 020ED43C
    .word    0xE5876038          @ 020ED440
    .word    0xE587603C          @ 020ED444
    .word    0xE5878048          @ 020ED448
    .word    0xE5878044          @ 020ED44C
    .word    0xE5876054          @ 020ED450
    .word    0xE5876050          @ 020ED454
    .word    0xE587604C          @ 020ED458
    .word    0xE5876058          @ 020ED45C
    .word    0xE587605C          @ 020ED460
    .word    0xE5876070          @ 020ED464
    .word    0xE5876074          @ 020ED468
    .word    0xE5876078          @ 020ED46C
    .word    0xE1D703F0          @ 020ED470
    .word    0xEBFEFCD7          @ 020ED474
    .word    0xE5870034          @ 020ED478
loc_020ED47C:
    asrs     r0, r0, #0x20            @ 020ED47C 0010
    b        loc_020ECFA2             @ 020ED47E 90e5
    .word    0xE3510000          @ 020ED480
    .word    0x11D110D2          @ 020ED484
    .word    0x13510000          @ 020ED488
    .word    0xDA000002          @ 020ED48C
    .word    0xE3510007          @ 020ED490
    .word    0xB2811012          @ 020ED494
    .word    0xB2818C0A          @ 020ED498
    .word    0xE5900004          @ 020ED49C
    .word    0xE3E09000          @ 020ED4A0
    .word    0xE3500000          @ 020ED4A4
    .word    0x11D090FE          @ 020ED4A8
    .word    0xE5970024          @ 020ED4AC
    .word    0xE3580000          @ 020ED4B0
    .word    0xB3A08000          @ 020ED4B4
    .word    0xE3590000          @ 020ED4B8
    .word    0xE3A01001          @ 020ED4BC
    .word    0xE3A02009          @ 020ED4C0
    .word    0xE3A03000          @ 020ED4C4
    .word    0xB3A09000          @ 020ED4C8
    .word    0xEBFEE061          @ 020ED4CC
    .word    0xE59F0194          @ 020ED4D0
    .word    0xE3A01041          @ 020ED4D4
    .word    0xE5900000          @ 020ED4D8
    .word    0xE3A02004          @ 020ED4DC
    .word    0xEBFCEC79          @ 020ED4E0
    .word    0xE1B0A000          @ 020ED4E4
    .word    0x0A000000          @ 020ED4E8
    .word    0xEBFE3309          @ 020ED4EC
    .word    0xE5CA6000          @ 020ED4F0
    .word    0xE597101C          @ 020ED4F4
    .word    0xE3A0B004          @ 020ED4F8
    .word    0xE3A00006          @ 020ED4FC
    .word    0xE58D1000          @ 020ED500
    .word    0xE58D6004          @ 020ED504
    .word    0xE58DB008          @ 020ED508
    .word    0xE58D6010          @ 020ED50C
    .word    0xE58D6014          @ 020ED510
    .word    0xE58D000C          @ 020ED514
    .word    0xE5D7002C          @ 020ED518
    .word    0xE24B5F41          @ 020ED51C
    .word    0xE58D0018          @ 020ED520
    .hword   0x102B              @ 020ED524
loc_020ED526:
    b        loc_020ED0D8             @ 020ED526 d7e5
    .word    0xE28D0000          @ 020ED528
    .word    0xE58D101C          @ 020ED52C
    .word    0xE5D71029          @ 020ED530
    .word    0xE2811001          @ 020ED534
    .word    0xE58D1020          @ 020ED538
    .word    0xE58D5010          @ 020ED53C
    .word    0xE58D6014          @ 020ED540
    .word    0xEBFE808D          @ 020ED544
    .word    0xE587004C          @ 020ED548
    .word    0xE2464601          @ 020ED54C
    .word    0xE5874058          @ 020ED550
    .word    0xE587605C          @ 020ED554
    .word    0xE5970024          @ 020ED558
    .word    0xE1A01006          @ 020ED55C
    .word    0xEBFEE0C1          @ 020ED560
    .word    0xE1A01000          @ 020ED564
    .word    0xE597004C          @ 020ED568
    .word    0xEBFE80F7          @ 020ED56C
    .word    0xE58D5010          @ 020ED570
    .word    0xE58D6014          @ 020ED574
    .word    0xE28D0000          @ 020ED578
    .word    0xEBFE807F          @ 020ED57C
    .word    0xE5870050          @ 020ED580
    .word    0xE5874060          @ 020ED584
    .word    0xE1A00008          @ 020ED588
    .word    0xE5876064          @ 020ED58C
    .word    0xEB0063B7          @ 020ED590
    .word    0xE1A01000          @ 020ED594
    .word    0xE1A00006          @ 020ED598
    .word    0xEBFEDEE6          @ 020ED59C
    .word    0xE5970024          @ 020ED5A0
    .word    0xE3A01003          @ 020ED5A4
    .word    0xEBFEE0AF          @ 020ED5A8
    .word    0xE3A04020          @ 020ED5AC
    .word    0xE1A0100A          @ 020ED5B0
    .word    0xE1A02004          @ 020ED5B4
    .word    0xEBFEDCE0          @ 020ED5B8
    .word    0xE5970050          @ 020ED5BC
    .word    0xE1A0100A          @ 020ED5C0
    .word    0xEBFE80E1          @ 020ED5C4
    .word    0xE3A01C01          @ 020ED5C8
    .word    0xE59D2004          @ 020ED5CC
    .word    0xE58D1010          @ 020ED5D0
    .word    0xE3821001          @ 020ED5D4
    .word    0xE58D1004          @ 020ED5D8
    .word    0xE3A010AC          @ 020ED5DC
    .word    0xE28D0000          @ 020ED5E0
    .word    0xE58D1014          @ 020ED5E4
    .word    0xEBFE8064          @ 020ED5E8
    .word    0xE5870054          @ 020ED5EC
    .word    0xE3A01601          @ 020ED5F0
    .word    0xE5871068          @ 020ED5F4
    .word    0xE3A0192B          @ 020ED5F8
    .word    0xE1A00009          @ 020ED5FC
    .word    0xE587106C          @ 020ED600
    .word    0xEB00639A          @ 020ED604
    .word    0xE1A01000          @ 020ED608
    .word    0xE1A00006          @ 020ED60C
    .word    0xEBFEDEC9          @ 020ED610
    .word    0xE5970024          @ 020ED614
    .word    0xE1A0100B          @ 020ED618
    .word    0xEBFEE092          @ 020ED61C
    .word    0xE1A02004          @ 020ED620
    .word    0xE1A0100A          @ 020ED624
    .word    0xEBFEDCC4          @ 020ED628
    .word    0xE5970054          @ 020ED62C
    .word    0xE1A0100A          @ 020ED630
    .word    0xEBFE80C5          @ 020ED634
    .word    0xE35A0000          @ 020ED638
    .word    0x0A000000          @ 020ED63C
    .word    0xEBFE32BA          @ 020ED640
    .word    0xE59F0020          @ 020ED644
    .word    0xE1A0100A          @ 020ED648
    .word    0xE5900000          @ 020ED64C
    .word    0xEBFCEC29          @ 020ED650
    .word    0xE3A00001          @ 020ED654
    .word    0xE28DD024          @ 020ED658
    .word    0xE8BD8FF0          @ 020ED65C
    .word    0x020ED670          @ 020ED660 | func pointer -> sub_020ED670
    .word    0x020EDC58          @ 020ED664 | func pointer -> sub_020EDC58

@ ======================================================================
@ sub_020ED668  [thumb]  addr=0x020ED668 size=0x8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ED668:
    .thumb
    push     {r2, r3, r6, lr}         @ 020ED668 4cb5
    lsls     r3, r4, #8               @ 020ED66A 2302
    adds     r6, #0x14                @ 020ED66C 1436
    lsls     r7, r2, #8               @ 020ED66E 1702

@ ======================================================================
@ sub_020ED670  [thumb]  addr=0x020ED670 size=0x2C6  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ED670:
    .thumb
    lsrs     r0, r6                   @ 020ED670 f040
    .hword   0xE92D              @ 020ED672
    .word    0xE24DD074          @ 020ED674
    .word    0xE3A06001          @ 020ED678
    .word    0xE3A0403C          @ 020ED67C
    .word    0xE3A05000          @ 020ED680
    .word    0xEBFE2EAD          @ 020ED684
    .word    0xE1A07000          @ 020ED688
    .word    0xE5970038          @ 020ED68C
    .word    0xE3500011          @ 020ED690
    .word    0x908FF100          @ 020ED694
    .word    0xEA000159          @ 020ED698
    .word    0xEA000010          @ 020ED69C
    .word    0xEA00001E          @ 020ED6A0
    .hword   0x003A              @ 020ED6A4
loc_020ED6A6:
    and.w    r0, r0, r2, lsl #1       @ 020ED6A6 00ea4200
    and.w    r0, r0, fp, lsl #1       @ 020ED6AA 00ea4b00
    and.w    r0, r0, r2, lsr #1       @ 020ED6AE 00ea5200
    and.w    r0, r0, r4, asr #1       @ 020ED6B2 00ea6400
    and.w    r0, r0, r2, lsl #2       @ 020ED6B6 00ea8200
    and.w    r0, r0, r3, lsr #2       @ 020ED6BA 00ea9300
    and.w    r0, r0, r1, lsr #3       @ 020ED6BE 00ead100
    and.w    r0, r0, r6, asr #3       @ 020ED6C2 00eae600
    and.w    r0, r0, lr, asr #3       @ 020ED6C6 00eaee00
loc_020ED6CA:
    and.w    r0, r0, pc, ror #3       @ 020ED6CA 00eaff00
    and.w    r1, r0, r6               @ 020ED6CE 00ea0601
    and.w    r1, r0, sb               @ 020ED6D2 00ea0901
    and.w    r1, r0, r1, asr #32      @ 020ED6D6 00ea2101
    and.w    r1, r0, r6, asr #32      @ 020ED6DA 00ea2601
    and.w    r1, r0, sl, asr #32      @ 020ED6DE 00ea2a01
    and.w    r0, r0, ip, lsr #4       @ 020ED6E2 00ea1c10
    b        loc_020ED218             @ 020ED6E6 97e5
    .word    0xE28D005C          @ 020ED6E8
    .word    0xE58D105C          @ 020ED6EC
    .word    0xE5971020          @ 020ED6F0
    .word    0xE58D1060          @ 020ED6F4
    .word    0xE5D72028          @ 020ED6F8
    .word    0xE3A0101E          @ 020ED6FC
    .word    0xE58D2064          @ 020ED700
    .word    0xE58D5068          @ 020ED704
    .word    0xE58D506C          @ 020ED708
    .word    0xE58D1070          @ 020ED70C
    .word    0xEBFE6F1D          @ 020ED710
    .word    0xE5874040          @ 020ED714
    .word    0xE5876038          @ 020ED718
    .word    0xEA000138          @ 020ED71C
    .word    0xE5970040          @ 020ED720
    .word    0xE2400001          @ 020ED724
    .word    0xE5870040          @ 020ED728
    .word    0xE3500000          @ 020ED72C
    .word    0xCA000133          @ 020ED730
    .word    0xE3A02061          @ 020ED734
    .word    0xE3A01080          @ 020ED738
    .word    0xE3A00060          @ 020ED73C
    .word    0xE58D2038          @ 020ED740
    .word    0xE58D103C          @ 020ED744
    .word    0xE58D0040          @ 020ED748
    .word    0xE5D7002B          @ 020ED74C
    .word    0xE28D2038          @ 020ED750
    .word    0xE1A01005          @ 020ED754
    .word    0xE5CD0051          @ 020ED758
    .word    0xE5D7002C          @ 020ED75C
    .word    0xE3A03000          @ 020ED760
    .word    0xE5CD0050          @ 020ED764
    .word    0xE597001C          @ 020ED768
    .word    0xE3500000          @ 020ED76C
    .word    0xE58D2000          @ 020ED770
    .word    0xE5D72029          @ 020ED774
    .word    0x11A01006          @ 020ED778
    .word    0xE3A0003B          @ 020ED77C
    .word    0xEBFE5C89          @ 020ED780
    .word    0xE5870044          @ 020ED784
    .word    0xE5874040          @ 020ED788
    .word    0xE3A00002          @ 020ED78C
    .word    0xEA00009B          @ 020ED790
    .word    0xE5970040          @ 020ED794
    .word    0xE2400001          @ 020ED798
    .word    0xE5870040          @ 020ED79C
    .word    0xE3500000          @ 020ED7A0
    .word    0xCA000116          @ 020ED7A4
    .word    0xE3A00006          @ 020ED7A8
    .word    0xEBFE7A88          @ 020ED7AC
    .word    0xE3A00003          @ 020ED7B0
    .word    0xEA000092          @ 020ED7B4
    .word    0xE1A01005          @ 020ED7B8
    .word    0xE5970058          @ 020ED7BC
    .word    0xE2412901          @ 020ED7C0
    .word    0xEBFE3107          @ 020ED7C4
    .word    0xE5870058          @ 020ED7C8
    .word    0xE3500000          @ 020ED7CC
    .word    0xA3A00078          @ 020ED7D0
    .word    0xA5870040          @ 020ED7D4
    .word    0xA3A00004          @ 020ED7D8
    .word    0xEA000018          @ 020ED7DC
    .word    0xE5970040          @ 020ED7E0
    .word    0xE2400001          @ 020ED7E4
    .word    0xE5870040          @ 020ED7E8
    .word    0xE3500000          @ 020ED7EC
    .word    0xD3A00A01          @ 020ED7F0
    .word    0xD5870070          @ 020ED7F4
    .word    0xD3A00005          @ 020ED7F8
    .word    0xEA0000D6          @ 020ED7FC
    .word    0xE5971070          @ 020ED800
    .word    0xE59F0438          @ 020ED804
    .word    0xE0823091          @ 020ED808
    .word    0xE0222591          @ 020ED80C
    .word    0xE1A01FC1          @ 020ED810
    .word    0xE0222091          @ 020ED814
    .word    0xE2933B02          @ 020ED818
    .word    0xE0A20005          @ 020ED81C
    .word    0xE1A01623          @ 020ED820
    .word    0xE1811A00          @ 020ED824
loc_020ED828:
    asrs     r0, r6, #1               @ 020ED828 7010
    b        loc_020ED33C             @ 020ED82A 87e5
    .word    0xE5970058          @ 020ED82C
    .word    0xE0800001          @ 020ED830
    .word    0xE5870058          @ 020ED834
    .word    0xE3500601          @ 020ED838
    .word    0xA5874040          @ 020ED83C
    .word    0xA3A00006          @ 020ED840
    .word    0xA5870038          @ 020ED844
loc_020ED848:
    lsls     r5, r5, #3               @ 020ED848 ed00
    and.w    r0, r0, r0, lsl #1       @ 020ED84A 00ea4000
    b        thunk_020ED380           @ 020ED84E 97e5
    .word    0xE2400001          @ 020ED850
    .word    0xE5870040          @ 020ED854
    .word    0xE3500000          @ 020ED858
    .word    0xCA0000E8          @ 020ED85C
    .word    0xE59F53E0          @ 020ED860
    .word    0xE3A04A06          @ 020ED864
    .word    0xE58D5000          @ 020ED868
    .word    0xE98D0050          @ 020ED86C
    .word    0xE5D70028          @ 020ED870
    .word    0xE2666902          @ 020ED874
    .word    0xE1A03006          @ 020ED878
    .word    0xE1A00400          @ 020ED87C
    .word    0xE2800C01          @ 020ED880
    .word    0xE1A00800          @ 020ED884
    .word    0xE1A01820          @ 020ED888
    .word    0xE3A000C4          @ 020ED88C
    .word    0xE3A02C01          @ 020ED890
    .word    0xEBFE7589          @ 020ED894
    .word    0xE5870074          @ 020ED898
    .word    0xE58D5000          @ 020ED89C
    .word    0xE58D4004          @ 020ED8A0
    .word    0xE5D71029          @ 020ED8A4
    .word    0xE1A03006          @ 020ED8A8
    .word    0xE3A00000          @ 020ED8AC
    .word    0xE1A01201          @ 020ED8B0
    .word    0xE3A02010          @ 020ED8B4
    .word    0xEBFE7557          @ 020ED8B8
    .word    0xE5870078          @ 020ED8BC
    .word    0xE3A00007          @ 020ED8C0
    .word    0xEA00004E          @ 020ED8C4
    .word    0xE5970078          @ 020ED8C8
    .word    0xEBFE759E          @ 020ED8CC
    .word    0xE3500000          @ 020ED8D0
    .word    0x1A0000CA          @ 020ED8D4
    .word    0xE5970074          @ 020ED8D8
    .word    0xEBFE75AD          @ 020ED8DC
    .word    0xE3500000          @ 020ED8E0
    .word    0x0A0000C6          @ 020ED8E4
    .word    0xE5875078          @ 020ED8E8
    .word    0xE5970044          @ 020ED8EC
    .word    0xE2451001          @ 020ED8F0
    .word    0xE1500001          @ 020ED8F4
    .word    0x0A000002          @ 020ED8F8
    .word    0xEBFE5D28          @ 020ED8FC
    .word    0xE2450001          @ 020ED900
    .word    0xE5870044          @ 020ED904
    .word    0xE3A00008          @ 020ED908
    .word    0xEA00003C          @ 020ED90C
    .word    0xE5970034          @ 020ED910
    .word    0xE3E04000          @ 020ED914
    .word    0xE5900004          @ 020ED918
    .word    0xE28D1010          @ 020ED91C
    .word    0xE3500000          @ 020ED920
    .word    0x11D040F6          @ 020ED924
    .word    0xE1D703F0          @ 020ED928
    .word    0xE28D200C          @ 020ED92C
    .word    0xE3540000          @ 020ED930
    .hword   0x4310              @ 020ED934

@ ======================================================================
@ sub_020ED936  [thumb]  addr=0x020ED936 size=0x12  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020ED936:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020ED936 9fb5
    str      r5, [r0, #0x20]          @ 020ED938 0562
    add.w    r0, r0, r0, lsr #4       @ 020ED93A 00eb1010
    b        loc_020ED47C             @ 020ED93E 9de5
    .word    0xE59D000C          @ 020ED940
    .hword   0x1080              @ 020ED944
loc_020ED946:
    b        loc_020EDE4C             @ 020ED946 81e2

