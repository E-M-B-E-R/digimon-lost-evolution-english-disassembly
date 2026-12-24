@ FILE 004_format_022583FC.s  addr=0x022583FC-0x0225BB20  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ format_022583FC  [arm]  addr=0x022583FC size=0x7C  category=format
@   - References strings: "%s -> "
@   - Leaf function (calls nothing)
@   - Called from 30 known site(s)
@ ======================================================================
format_022583FC:
    .arm
    push     {r4, lr}                 @ 022583FC 10402de9
    ldr      r1, [pc, #0x60]          @ 02258400 60109fe5
    mov      r4, r0                   @ 02258404 0040a0e1
    ldr      r3, [r1]                 @ 02258408 003091e5
    cmp      r3, #0                   @ 0225840C 000053e3
    beq      loc_02258430             @ 02258410 0600000a
    ldr      r1, [r1, #4]             @ 02258414 041091e5
    ldr      r0, [pc, #0x4c]          @ 02258418 4c009fe5 | ptr 0x0226179C
    ldr      r2, [r1, #0x40]          @ 0225841C 402091e5
    ldr      r1, [pc, #0x48]          @ 02258420 48109fe5 | string "%s -> "
    ldr      r2, [r0, r2, lsl #2]     @ 02258424 022190e7
    mov      r0, #0x8000000           @ 02258428 0203a0e3
    blx      r3                       @ 0225842C 33ff2fe1
loc_02258430:
    ldr      r0, [pc, #0x30]          @ 02258430 30009fe5
    ldr      r1, [r0, #4]             @ 02258434 041090e5
    str      r4, [r1, #0x40]          @ 02258438 404081e5
    ldr      r3, [r0]                 @ 0225843C 003090e5
    cmp      r3, #0                   @ 02258440 000053e3
    popeq    {r4, pc}                 @ 02258444 1080bd08
    ldr      r1, [r0, #4]             @ 02258448 041090e5
    ldr      r0, [pc, #0x18]          @ 0225844C 18009fe5 | ptr 0x0226179C
    ldr      r2, [r1, #0x40]          @ 02258450 402091e5
    ldr      r1, [pc, #0x18]          @ 02258454 18109fe5 | ptr 0x022617CC
    ldr      r2, [r0, r2, lsl #2]     @ 02258458 022190e7
    mov      r0, #0x8000000           @ 0225845C 0203a0e3
    blx      r3                       @ 02258460 33ff2fe1
    pop      {r4, pc}                 @ 02258464 1080bde8
    .word    0x02264060          @ 02258468
    .word    0x0226179C          @ 0225846C
    .word    0x022617C4          @ 02258470 | ptr to string "%s -> "
    .word    0x022617CC          @ 02258474

@ ======================================================================
@ format_02258478  [arm]  addr=0x02258478 size=0x20  category=format (inferred)
@   - Leaf function (calls nothing)
@   - Called from 27 known site(s)
@ ======================================================================
format_02258478:
    .arm
    ldr      r1, [pc, #0x14]          @ 02258478 14109fe5
    ldr      r2, [r1, #4]             @ 0225847C 042091e5
    ldr      r1, [r2, #0x40]          @ 02258480 401092e5
    sub      r1, r1, #9               @ 02258484 091041e2
    cmp      r1, #1                   @ 02258488 010051e3
    strhi    r0, [r2, #0x54]          @ 0225848C 54008285
    bx       lr                       @ 02258490 1eff2fe1
    .word    0x02264060          @ 02258494

@ ======================================================================
@ format_02258498  [arm]  addr=0x02258498 size=0x44  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC, format_02258478
@   - Called from 1 known site(s)
@ ======================================================================
format_02258498:
    .arm
    push     {r3, lr}                 @ 02258498 08402de9
    mov      r0, #3                   @ 0225849C 0300a0e3
    bl       format_022583FC          @ 022584A0 d5ffffeb
    ldr      r1, [pc, #0x28]          @ 022584A4 28109fe5
    ldr      r0, [pc, #0x28]          @ 022584A8 28009fe5 | func pointer
    ldr      r1, [r1, #4]             @ 022584AC 041091e5
    bl       sub_0201268C             @ 022584B0 75e8f6eb
    cmp      r0, #2                   @ 022584B4 020050e3
    moveq    r0, #1                   @ 022584B8 0100a003
    popeq    {r3, pc}                 @ 022584BC 0880bd08
    bl       format_02258478          @ 022584C0 ecffffeb
    mov      r0, #9                   @ 022584C4 0900a0e3
    bl       format_022583FC          @ 022584C8 cbffffeb
    mov      r0, #0                   @ 022584CC 0000a0e3
    pop      {r3, pc}                 @ 022584D0 0880bde8
    .word    0x02264060          @ 022584D4
    .word    0x022584DC          @ 022584D8 | func pointer -> format_022584DC

@ ======================================================================
@ format_022584DC  [arm]  addr=0x022584DC size=0x6C  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02258478, format_022583FC, format_02258548, format_022585E0
@   - Called from 0 known site(s)
@ ======================================================================
format_022584DC:
    .arm
    push     {r3, lr}                 @ 022584DC 08402de9
    ldrh     r0, [r0, #2]             @ 022584E0 b200d0e1
    cmp      r0, #0                   @ 022584E4 000050e3
    beq      loc_022584FC             @ 022584E8 0300000a
    bl       format_02258478          @ 022584EC e1ffffeb
    mov      r0, #9                   @ 022584F0 0900a0e3
    bl       format_022583FC          @ 022584F4 c0ffffeb
    pop      {r3, pc}                 @ 022584F8 0880bde8
loc_022584FC:
    ldr      r0, [pc, #0x40]          @ 022584FC 40009fe5
    ldr      r0, [r0, #4]             @ 02258500 040090e5
    add      r0, r0, #0x1000          @ 02258504 010a80e2
    ldr      r0, [r0, #0x3ac]         @ 02258508 ac0390e5
    cmp      r0, #0                   @ 0225850C 000050e3
    beq      loc_0225852C             @ 02258510 0500000a
    bl       format_02258548          @ 02258514 0b0000eb
    cmp      r0, #0                   @ 02258518 000050e3
    popne    {r3, pc}                 @ 0225851C 0880bd18
    mov      r0, #9                   @ 02258520 0900a0e3
    bl       format_022583FC          @ 02258524 b4ffffeb
    pop      {r3, pc}                 @ 02258528 0880bde8
loc_0225852C:
    bl       format_022585E0          @ 0225852C 2b0000eb
    cmp      r0, #0                   @ 02258530 000050e3
    popne    {r3, pc}                 @ 02258534 0880bd18
    mov      r0, #9                   @ 02258538 0900a0e3
    bl       format_022583FC          @ 0225853C aeffffeb
    pop      {r3, pc}                 @ 02258540 0880bde8
    .word    0x02264060          @ 02258544

@ ======================================================================
@ format_02258548  [arm]  addr=0x02258548 size=0x60  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC, format_02258478
@   - Called from 1 known site(s)
@ ======================================================================
format_02258548:
    .arm
    push     {r4, lr}                 @ 02258548 10402de9
    mov      r0, #3                   @ 0225854C 0300a0e3
    bl       format_022583FC          @ 02258550 a9ffffeb
    ldr      r4, [pc, #0x44]          @ 02258554 44409fe5
    ldr      r1, [r4, #4]             @ 02258558 041094e5
    add      r0, r1, #0x1000          @ 0225855C 010a81e2
    ldr      r2, [r0, #0x3ac]         @ 02258560 ac2390e5
    add      r0, r1, #0x13c0          @ 02258564 4f0d81e2
    blx      r2                       @ 02258568 32ff2fe1
    ldr      r2, [r4, #4]             @ 0225856C 042094e5
    mov      r1, r0                   @ 02258570 0010a0e1
    ldr      r0, [pc, #0x28]          @ 02258574 28009fe5 | func pointer
    add      r2, r2, #0x13c0          @ 02258578 4f2d82e2
    bl       sub_02013D60             @ 0225857C f7edf6eb
    cmp      r0, #2                   @ 02258580 020050e3
    moveq    r0, #1                   @ 02258584 0100a003
    popeq    {r4, pc}                 @ 02258588 1080bd08
    bl       format_02258478          @ 0225858C b9ffffeb
    mov      r0, #9                   @ 02258590 0900a0e3
    bl       format_022583FC          @ 02258594 98ffffeb
    mov      r0, #0                   @ 02258598 0000a0e3
    pop      {r4, pc}                 @ 0225859C 1080bde8
    .word    0x02264060          @ 022585A0
    .word    0x022585A8          @ 022585A4 | func pointer -> format_022585A8

@ ======================================================================
@ format_022585A8  [arm]  addr=0x022585A8 size=0x38  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02258478, format_022583FC, format_022585E0
@   - Called from 0 known site(s)
@ ======================================================================
format_022585A8:
    .arm
    push     {r3, lr}                 @ 022585A8 08402de9
    ldrh     r0, [r0, #2]             @ 022585AC b200d0e1
    cmp      r0, #0                   @ 022585B0 000050e3
    beq      loc_022585C8             @ 022585B4 0300000a
    bl       format_02258478          @ 022585B8 aeffffeb
    mov      r0, #9                   @ 022585BC 0900a0e3
    bl       format_022583FC          @ 022585C0 8dffffeb
    pop      {r3, pc}                 @ 022585C4 0880bde8
loc_022585C8:
    bl       format_022585E0          @ 022585C8 040000eb
    cmp      r0, #0                   @ 022585CC 000050e3
    popne    {r3, pc}                 @ 022585D0 0880bd18
    mov      r0, #9                   @ 022585D4 0900a0e3
    bl       format_022583FC          @ 022585D8 87ffffeb
    pop      {r3, pc}                 @ 022585DC 0880bde8

@ ======================================================================
@ format_022585E0  [arm]  addr=0x022585E0 size=0x60  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02258478
@   - Called from 2 known site(s)
@ ======================================================================
format_022585E0:
    .arm
    push     {r4, lr}                 @ 022585E0 10402de9
    ldr      r4, [pc, #0x4c]          @ 022585E4 4c409fe5
    ldr      r0, [r4, #4]             @ 022585E8 040094e5
    ldr      r0, [r0, #0x40]          @ 022585EC 400090e5
    sub      r0, r0, #4               @ 022585F0 040040e2
    cmp      r0, #2                   @ 022585F4 020050e3
    movls    r0, #1                   @ 022585F8 0100a093
    popls    {r4, pc}                 @ 022585FC 1080bd98
    ldr      r0, [pc, #0x34]          @ 02258600 34009fe5 | func pointer
    bl       #0x2012820               @ 02258604 85e8f6eb
    cmp      r0, #2                   @ 02258608 020050e3
    beq      loc_0225861C             @ 0225860C 0200000a
    bl       format_02258478          @ 02258610 98ffffeb
    mov      r0, #0                   @ 02258614 0000a0e3
    pop      {r4, pc}                 @ 02258618 1080bde8
loc_0225861C:
    ldr      r0, [r4, #4]             @ 0225861C 040094e5
    mov      r1, #0                   @ 02258620 0010a0e3
    strh     r1, [r0, #0x50]          @ 02258624 b015c0e1
    ldr      r1, [r4, #4]             @ 02258628 041094e5
    mov      r0, #1                   @ 0225862C 0100a0e3
    strh     r0, [r1, #0x52]          @ 02258630 b205c1e1
    pop      {r4, pc}                 @ 02258634 1080bde8
    .word    0x02264060          @ 02258638
    .word    0x02258640          @ 0225863C | func pointer -> dwci_mov_wh_parent_indicate

@ ======================================================================
@ dwci_mov_wh_parent_indicate  [arm]  addr=0x02258640 size=0x130  category=format (inferred)
@   - References strings: "StartParent - new child (aid %x) connect" | "StartParent - child (aid %x) disconnecte"
@   - Calls: format_02258478, format_022583FC, format_02258770, format_022587A0
@   - Called from 0 known site(s)
@ ======================================================================
dwci_mov_wh_parent_indicate:
    .arm
    push     {r4, r5, r6, lr}         @ 02258640 70402de9
    mov      r4, r0                   @ 02258644 0040a0e1
    ldrh     r2, [r4, #0x10]          @ 02258648 b021d4e1
    ldrh     r0, [r4, #2]             @ 0225864C b200d4e1
    mov      r1, #1                   @ 02258650 0110a0e3
    lsl      r1, r1, r2               @ 02258654 1112a0e1
    cmp      r0, #0                   @ 02258658 000050e3
    lsl      r5, r1, #0x10            @ 0225865C 0158a0e1
    ldr      r6, [pc, #0x128]         @ 02258660 28619fe5
    beq      loc_02258678             @ 02258664 0300000a
    bl       format_02258478          @ 02258668 82ffffeb
    mov      r0, #9                   @ 0225866C 0900a0e3
    bl       format_022583FC          @ 02258670 61ffffeb
    pop      {r4, r5, r6, pc}         @ 02258674 7080bde8
loc_02258678:
    ldrh     r0, [r4, #8]             @ 02258678 b800d4e1
    cmp      r0, #7                   @ 0225867C 070050e3
    bgt      loc_022586A8             @ 02258680 080000ca
    bge      loc_022586B4             @ 02258684 0a0000aa
    cmp      r0, #2                   @ 02258688 020050e3
    bgt      format_02258770          @ 0225868C 370000ca
    cmp      r0, #0                   @ 02258690 000050e3
    blt      format_02258770          @ 02258694 350000ba
    beq      loc_02258758             @ 02258698 2e00000a
    cmp      r0, #2                   @ 0225869C 020050e3
    popeq    {r4, r5, r6, pc}         @ 022586A0 7080bd08
    b        format_02258770          @ 022586A4 310000ea
loc_022586A8:
    cmp      r0, #9                   @ 022586A8 090050e3
    beq      loc_02258724             @ 022586AC 1c00000a
    b        format_02258770          @ 022586B0 2e0000ea
loc_022586B4:
    ldr      r3, [r6]                 @ 022586B4 003096e5
    cmp      r3, #0                   @ 022586B8 000053e3
    beq      loc_022586CC             @ 022586BC 0200000a
    ldr      r1, [pc, #0xcc]          @ 022586C0 cc109fe5 | string "StartParent - new child (aid %x) connected\n"
    mov      r0, #0x8000000           @ 022586C4 0203a0e3
    blx      r3                       @ 022586C8 33ff2fe1
loc_022586CC:
    ldr      r0, [r6, #4]             @ 022586CC 040096e5
    ldr      r1, [r0, #0x4c]          @ 022586D0 4c1090e5
    cmp      r1, #0                   @ 022586D4 000051e3
    beq      loc_02258710             @ 022586D8 0c00000a
    mov      r0, r4                   @ 022586DC 0400a0e1
    blx      r1                       @ 022586E0 31ff2fe1
    cmp      r0, #0                   @ 022586E4 000050e3
    bne      loc_02258710             @ 022586E8 0800001a
    ldrh     r1, [r4, #0x10]          @ 022586EC b011d4e1
    mov      r0, #0                   @ 022586F0 0000a0e3
    bl       sub_02012AD4             @ 022586F4 f6e8f6eb
    cmp      r0, #2                   @ 022586F8 020050e3
    popeq    {r4, r5, r6, pc}         @ 022586FC 7080bd08
    bl       format_02258478          @ 02258700 5cffffeb
    mov      r0, #9                   @ 02258704 0900a0e3
    bl       format_022583FC          @ 02258708 3bffffeb
    pop      {r4, r5, r6, pc}         @ 0225870C 7080bde8
loc_02258710:
    ldr      r1, [r6, #4]             @ 02258710 041096e5
    ldrh     r0, [r1, #0x52]          @ 02258714 b205d1e1
    orr      r0, r0, r5, lsr #16      @ 02258718 250880e1
    strh     r0, [r1, #0x52]          @ 0225871C b205c1e1
    pop      {r4, r5, r6, pc}         @ 02258720 7080bde8
loc_02258724:
    ldr      r3, [r6]                 @ 02258724 003096e5
    cmp      r3, #0                   @ 02258728 000053e3
    beq      loc_0225873C             @ 0225872C 0200000a
    ldr      r1, [pc, #0x60]          @ 02258730 60109fe5 | string "StartParent - child (aid %x) disconnected\n"
    mov      r0, #0x8000000           @ 02258734 0203a0e3
    blx      r3                       @ 02258738 33ff2fe1
loc_0225873C:
    ldr      r2, [r6, #4]             @ 0225873C 042096e5
    mvn      r0, r5, lsr #16          @ 02258740 2508e0e1
    ldrh     r1, [r2, #0x52]          @ 02258744 b215d2e1
    lsl      r0, r0, #0x10            @ 02258748 0008a0e1
    and      r0, r1, r0, lsr #16      @ 0225874C 200801e0
    strh     r0, [r2, #0x52]          @ 02258750 b205c2e1
    pop      {r4, r5, r6, pc}         @ 02258754 7080bde8
loc_02258758:
    bl       format_022587A0          @ 02258758 100000eb
    cmp      r0, #0                   @ 0225875C 000050e3
    popne    {r4, r5, r6, pc}         @ 02258760 7080bd18
    mov      r0, #9                   @ 02258764 0900a0e3
    bl       format_022583FC          @ 02258768 23ffffeb
    pop      {r4, r5, r6, pc}         @ 0225876C 7080bde8

@ ======================================================================
@ format_02258770  [arm]  addr=0x02258770 size=0x30  category=format
@   - References strings: "unknown indicate, state = %d\n"
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
format_02258770:
    .arm
    ldr      r3, [r6]                 @ 02258770 003096e5
    cmp      r3, #0                   @ 02258774 000053e3
    popeq    {r4, r5, r6, pc}         @ 02258778 7080bd08
    ldr      r1, [pc, #0x18]          @ 0225877C 18109fe5 | string "unknown indicate, state = %d\n"
    mov      r2, r0                   @ 02258780 0020a0e1
    mov      r0, #0x8000000           @ 02258784 0203a0e3
    blx      r3                       @ 02258788 33ff2fe1
    pop      {r4, r5, r6, pc}         @ 0225878C 7080bde8
    .word    0x02264060          @ 02258790
    .word    0x022617D0          @ 02258794 | ptr to string "StartParent - new child (aid %x) connected\n"
    .word    0x022617FC          @ 02258798 | ptr to string "StartParent - child (aid %x) disconnected\n"
    .word    0x02261828          @ 0225879C | ptr to string "unknown indicate, state = %d\n"

@ ======================================================================
@ format_022587A0  [arm]  addr=0x022587A0 size=0x94  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC, format_02258478
@   - Called from 1 known site(s)
@ ======================================================================
format_022587A0:
    .arm
    push     {r4, lr}                 @ 022587A0 10402de9
    sub      sp, sp, #8               @ 022587A4 08d04de2
    ldr      r4, [pc, #0x7c]          @ 022587A8 7c409fe5
    ldr      r0, [r4, #4]             @ 022587AC 040094e5
    ldr      r0, [r0, #0x40]          @ 022587B0 400090e5
    sub      r0, r0, #4               @ 022587B4 040040e2
    cmp      r0, #2                   @ 022587B8 020050e3
    addls    sp, sp, #8               @ 022587BC 08d08d92
    movls    r0, #1                   @ 022587C0 0100a093
    popls    {r4, pc}                 @ 022587C4 1080bd98
    mov      r0, #4                   @ 022587C8 0400a0e3
    bl       format_022583FC          @ 022587CC 0affffeb
    ldr      r3, [r4, #4]             @ 022587D0 043094e5
    mov      r4, #1                   @ 022587D4 0140a0e3
    add      r2, r3, #0x1000          @ 022587D8 012a83e2
    ldr      r0, [r2, #0x2a0]         @ 022587DC a00292e5
    add      r1, r3, #0x60            @ 022587E0 601083e2
    lsl      r0, r0, #0x10            @ 022587E4 0008a0e1
    lsr      r0, r0, #0x10            @ 022587E8 2008a0e1
    stm      sp, {r0, r4}             @ 022587EC 11008de8
    ldr      r2, [r2, #0x2a4]         @ 022587F0 a42292e5
    ldr      r0, [pc, #0x34]          @ 022587F4 34009fe5 | func pointer
    lsl      r2, r2, #0x10            @ 022587F8 0228a0e1
    add      r1, r1, #0x1000          @ 022587FC 011a81e2
    lsr      r2, r2, #0x10            @ 02258800 2228a0e1
    add      r3, r3, #0xf80           @ 02258804 3e3d83e2
    bl       sub_02012DE8             @ 02258808 76e9f6eb
    cmp      r0, #2                   @ 0225880C 020050e3
    addeq    sp, sp, #8               @ 02258810 08d08d02
    moveq    r0, r4                   @ 02258814 0400a001
    popeq    {r4, pc}                 @ 02258818 1080bd08
    bl       format_02258478          @ 0225881C 15ffffeb
    mov      r0, #0                   @ 02258820 0000a0e3
    add      sp, sp, #8               @ 02258824 08d08de2
    pop      {r4, pc}                 @ 02258828 1080bde8
    .word    0x02264060          @ 0225882C
    .word    0x02258834          @ 02258830 | func pointer -> DWCi_MOV_WH_StateInStartParentKeyShare

@ ======================================================================
@ DWCi_MOV_WH_StateInStartParentKeyShare  [arm]  addr=0x02258834 size=0x150  category=format
@   - References strings: "unknown indicate, state = %d\n"
@   - Calls: format_02258478, format_022583FC
@   - Called from 0 known site(s)
@ ======================================================================
DWCi_MOV_WH_StateInStartParentKeyShare:
    .arm
    push     {r3, r4, lr}             @ 02258834 18402de9
    sub      sp, sp, #4               @ 02258838 04d04de2
    ldrh     r1, [r0, #2]             @ 0225883C b210d0e1
    cmp      r1, #0                   @ 02258840 000051e3
    beq      loc_02258860             @ 02258844 0500000a
    mov      r0, r1                   @ 02258848 0100a0e1
    bl       format_02258478          @ 0225884C 09ffffeb
    mov      r0, #9                   @ 02258850 0900a0e3
    bl       format_022583FC          @ 02258854 e8feffeb
    add      sp, sp, #4               @ 02258858 04d08de2
    pop      {r3, r4, pc}             @ 0225885C 1880bde8
loc_02258860:
    ldrh     r2, [r0, #4]             @ 02258860 b420d0e1
    sub      r0, r2, #0xa             @ 02258864 0a0042e2
    cmp      r0, #3                   @ 02258868 030050e3
    addls    pc, pc, r0, lsl #2       @ 0225886C 00f18f90
    b        loc_02258950             @ 02258870 360000ea
    .word    0xEA000002          @ 02258874
    .word    0xEA00003C          @ 02258878
    .word    0xEA000033          @ 0225887C
    .word    0xEA000032          @ 02258880
    .word    0xE59F40EC          @ 02258884
    .word    0xE5941004          @ 02258888
    .word    0xE5910044          @ 0225888C
    .word    0xE3500002          @ 02258890
    .word    0x1A000014          @ 02258894
    .word    0xE5910040          @ 02258898
    .word    0xE3500004          @ 0225889C
    .word    0x1A00000D          @ 022588A0
    .word    0xEB000036          @ 022588A4
    .word    0xE3500000          @ 022588A8
    .word    0x128DD004          @ 022588AC
    .word    0x18BD8018          @ 022588B0
    .word    0xE5942000          @ 022588B4
    .word    0xE3520000          @ 022588B8
    .word    0x0A000002          @ 022588BC
    .word    0xE59F10B4          @ 022588C0
    .word    0xE3A00302          @ 022588C4
    .word    0xE12FFF32          @ 022588C8
    .word    0xE3A00009          @ 022588CC
    .word    0xEBFFFEC9          @ 022588D0
    .word    0xE28DD004          @ 022588D4
    .word    0xE8BD8018          @ 022588D8
    .word    0xE3500006          @ 022588DC
    .word    0x1A000016          @ 022588E0
    .word    0xE28DD004          @ 022588E4
    .word    0xE8BD8018          @ 022588E8
    .word    0xE3500004          @ 022588EC
    .word    0x1A000012          @ 022588F0
    .word    0xE2810E3E          @ 022588F4
    .word    0xE3A04001          @ 022588F8
    .word    0xE2800A01          @ 022588FC
    .word    0xE3A0100D          @ 02258900
    .word    0xE3A02007          @ 02258904
    .word    0xE3A03044          @ 02258908
    .word    0xE58D4000          @ 0225890C
    .word    0xEBF6EA34          @ 02258910
    .word    0xE3500000          @ 02258914
    .word    0x0A000004          @ 02258918
    .word    0xEBFFFED5          @ 0225891C
    .word    0xE3A00009          @ 02258920
    .word    0xEBFFFEB4          @ 02258924
    .word    0xE28DD004          @ 02258928
    .word    0xE8BD8018          @ 0225892C
    .word    0xE3A00005          @ 02258930
    .word    0xEBFFFEB0          @ 02258934
    .word    0xE28DD004          @ 02258938
    .word    0xE8BD8018          @ 0225893C
    .word    0xE3A00004          @ 02258940
    .word    0xEBFFFEAC          @ 02258944
    .word    0xE28DD004          @ 02258948
    .word    0xE8BD8018          @ 0225894C
loc_02258950:
    ldr      r0, [pc, #0x20]          @ 02258950 20009fe5
    ldr      r3, [r0]                 @ 02258954 003090e5
    cmp      r3, #0                   @ 02258958 000053e3
    addeq    sp, sp, #4               @ 0225895C 04d08d02
    popeq    {r3, r4, pc}             @ 02258960 1880bd08
    ldr      r1, [pc, #0x14]          @ 02258964 14109fe5 | string "unknown indicate, state = %d\n"
    mov      r0, #0x8000000           @ 02258968 0203a0e3
    blx      r3                       @ 0225896C 33ff2fe1
    add      sp, sp, #4               @ 02258970 04d08de2
    pop      {r3, r4, pc}             @ 02258974 1880bde8
    .word    0x02264060          @ 02258978
    .word    0x02261848          @ 0225897C | ptr to string "DWCi_MOV_WH_StateInStartParentKeyShare failed\n"
    .word    0x02261828          @ 02258980 | ptr to string "unknown indicate, state = %d\n"

@ ======================================================================
@ format_02258984  [arm]  addr=0x02258984 size=0x3C  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC, format_02258478
@   - Called from 0 known site(s)
@ ======================================================================
format_02258984:
    .arm
    push     {r3, lr}                 @ 02258984 08402de9
    mov      r0, #6                   @ 02258988 0600a0e3
    bl       format_022583FC          @ 0225898C 9afeffeb
    ldr      r0, [pc, #0x24]          @ 02258990 24009fe5
    mov      r1, #0xd                 @ 02258994 0d10a0e3
    ldr      r0, [r0, #4]             @ 02258998 040090e5
    add      r0, r0, #0x1e00          @ 0225899C 1e0c80e2
    bl       sub_02013D38             @ 022589A0 e4ecf6eb
    cmp      r0, #2                   @ 022589A4 020050e3
    moveq    r0, #1                   @ 022589A8 0100a003
    popeq    {r3, pc}                 @ 022589AC 0880bd08
    bl       format_02258478          @ 022589B0 b0feffeb
    mov      r0, #0                   @ 022589B4 0000a0e3
    pop      {r3, pc}                 @ 022589B8 0880bde8
    .word    0x02264060          @ 022589BC

@ ======================================================================
@ format_022589C0  [arm]  addr=0x022589C0 size=0x30  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02258478
@   - Called from 0 known site(s)
@ ======================================================================
format_022589C0:
    .arm
    push     {r3, lr}                 @ 022589C0 08402de9
    ldr      r0, [pc, #0x20]          @ 022589C4 20009fe5
    ldr      r0, [r0, #4]             @ 022589C8 040090e5
    add      r0, r0, #0x1e00          @ 022589CC 1e0c80e2
    bl       #0x2013d54               @ 022589D0 dfecf6eb
    cmp      r0, #2                   @ 022589D4 020050e3
    moveq    r0, #1                   @ 022589D8 0100a003
    popeq    {r3, pc}                 @ 022589DC 0880bd08
    bl       format_02258478          @ 022589E0 a4feffeb
    mov      r0, #0                   @ 022589E4 0000a0e3
    pop      {r3, pc}                 @ 022589E8 0880bde8
    .word    0x02264060          @ 022589EC

@ ======================================================================
@ format_022589F0  [arm]  addr=0x022589F0 size=0x30  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC, format_02258478
@   - Called from 0 known site(s)
@ ======================================================================
format_022589F0:
    .arm
    push     {r3, lr}                 @ 022589F0 08402de9
    mov      r0, #3                   @ 022589F4 0300a0e3
    bl       format_022583FC          @ 022589F8 7ffeffeb
    ldr      r0, [pc, #0x18]          @ 022589FC 18009fe5 | func pointer
    bl       sub_02012F88             @ 02258A00 60e9f6eb
    cmp      r0, #2                   @ 02258A04 020050e3
    moveq    r0, #1                   @ 02258A08 0100a003
    popeq    {r3, pc}                 @ 02258A0C 0880bd08
    bl       format_02258478          @ 02258A10 98feffeb
    mov      r0, #0                   @ 02258A14 0000a0e3
    pop      {r3, pc}                 @ 02258A18 0880bde8
    .word    0x02258A20          @ 02258A1C | func pointer -> DWCi_MOV_WH_StateInEndParent

@ ======================================================================
@ DWCi_MOV_WH_StateInEndParent  [arm]  addr=0x02258A20 size=0x54  category=wifi_net
@   - References strings: "DWCi_MOV_WH_StateInEndParent failed\n"
@   - Calls: format_02258478, format_022593D8, sub_02258A74
@   - Called from 0 known site(s)
@ ======================================================================
DWCi_MOV_WH_StateInEndParent:
    .arm
    push     {r3, lr}                 @ 02258A20 08402de9
    ldrh     r0, [r0, #2]             @ 02258A24 b200d0e1
    cmp      r0, #0                   @ 02258A28 000050e3
    beq      loc_02258A3C             @ 02258A2C 0200000a
    bl       format_02258478          @ 02258A30 90feffeb
    bl       format_022593D8          @ 02258A34 670200eb
    pop      {r3, pc}                 @ 02258A38 0880bde8
loc_02258A3C:
    bl       sub_02258A74             @ 02258A3C 0c0000eb
    cmp      r0, #0                   @ 02258A40 000050e3
    popne    {r3, pc}                 @ 02258A44 0880bd18
    ldr      r0, [pc, #0x1c]          @ 02258A48 1c009fe5
    ldr      r2, [r0]                 @ 02258A4C 002090e5
    cmp      r2, #0                   @ 02258A50 000052e3
    beq      loc_02258A64             @ 02258A54 0200000a
    ldr      r1, [pc, #0x10]          @ 02258A58 10109fe5 | string "DWCi_MOV_WH_StateInEndParent failed\n"
    mov      r0, #0x8000000           @ 02258A5C 0203a0e3
    blx      r2                       @ 02258A60 32ff2fe1
loc_02258A64:
    bl       format_022593D8          @ 02258A64 5b0200eb
    pop      {r3, pc}                 @ 02258A68 0880bde8
    .word    0x02264060          @ 02258A6C
    .word    0x02261878          @ 02258A70 | ptr to string "DWCi_MOV_WH_StateInEndParent failed\n"

@ ======================================================================
@ sub_02258A74  [arm]  addr=0x02258A74 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: format_02258478
@   - Called from 1 known site(s)
@ ======================================================================
sub_02258A74:
    .arm
    push     {r3, lr}                 @ 02258A74 08402de9
    ldr      r0, [pc, #0x18]          @ 02258A78 18009fe5 | func pointer
    bl       sub_02012830             @ 02258A7C 6be7f6eb
    cmp      r0, #2                   @ 02258A80 020050e3
    moveq    r0, #1                   @ 02258A84 0100a003
    popeq    {r3, pc}                 @ 02258A88 0880bd08
    bl       format_02258478          @ 02258A8C 79feffeb
    mov      r0, #0                   @ 02258A90 0000a0e3
    pop      {r3, pc}                 @ 02258A94 0880bde8
    .word    0x02258A9C          @ 02258A98 | func pointer -> format_02258A9C

@ ======================================================================
@ format_02258A9C  [arm]  addr=0x02258A9C size=0x24  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02258478, format_022583FC
@   - Called from 0 known site(s)
@ ======================================================================
format_02258A9C:
    .arm
    push     {r3, lr}                 @ 02258A9C 08402de9
    ldrh     r0, [r0, #2]             @ 02258AA0 b200d0e1
    cmp      r0, #0                   @ 02258AA4 000050e3
    beq      loc_02258AB4             @ 02258AA8 0100000a
    bl       format_02258478          @ 02258AAC 71feffeb
    pop      {r3, pc}                 @ 02258AB0 0880bde8
loc_02258AB4:
    mov      r0, #1                   @ 02258AB4 0100a0e3
    bl       format_022583FC          @ 02258AB8 4ffeffeb
    pop      {r3, pc}                 @ 02258ABC 0880bde8

@ ======================================================================
@ format_02258AC0  [arm]  addr=0x02258AC0 size=0x4C  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC, format_02258478
@   - Called from 0 known site(s)
@ ======================================================================
format_02258AC0:
    .arm
    push     {r4, lr}                 @ 02258AC0 10402de9
    ldr      r4, [pc, #0x3c]          @ 02258AC4 3c409fe5
    ldr      r0, [r4, #4]             @ 02258AC8 040094e5
    ldr      r0, [r0, #0x40]          @ 02258ACC 400090e5
    cmp      r0, #6                   @ 02258AD0 060050e3
    movne    r0, #0                   @ 02258AD4 0000a013
    popne    {r4, pc}                 @ 02258AD8 1080bd18
    mov      r0, #3                   @ 02258ADC 0300a0e3
    bl       format_022583FC          @ 02258AE0 45feffeb
    ldr      r0, [r4, #4]             @ 02258AE4 040094e5
    add      r0, r0, #0x1e00          @ 02258AE8 1e0c80e2
    bl       #0x2013d54               @ 02258AEC 98ecf6eb
    cmp      r0, #2                   @ 02258AF0 020050e3
    moveq    r0, #1                   @ 02258AF4 0100a003
    popeq    {r4, pc}                 @ 02258AF8 1080bd08
    bl       format_02258478          @ 02258AFC 5dfeffeb
    mov      r0, #0                   @ 02258B00 0000a0e3
    pop      {r4, pc}                 @ 02258B04 1080bde8
    .word    0x02264060          @ 02258B08

@ ======================================================================
@ format_02258B0C  [arm]  addr=0x02258B0C size=0x30  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC, format_02258478
@   - Called from 0 known site(s)
@ ======================================================================
format_02258B0C:
    .arm
    push     {r3, lr}                 @ 02258B0C 08402de9
    mov      r0, #3                   @ 02258B10 0300a0e3
    bl       format_022583FC          @ 02258B14 38feffeb
    ldr      r0, [pc, #0x18]          @ 02258B18 18009fe5 | func pointer
    bl       sub_02012F88             @ 02258B1C 19e9f6eb
    cmp      r0, #2                   @ 02258B20 020050e3
    moveq    r0, #1                   @ 02258B24 0100a003
    popeq    {r3, pc}                 @ 02258B28 0880bd08
    bl       format_02258478          @ 02258B2C 51feffeb
    mov      r0, #0                   @ 02258B30 0000a0e3
    pop      {r3, pc}                 @ 02258B34 0880bde8
    .word    0x02258B3C          @ 02258B38 | func pointer -> format_02258B3C

@ ======================================================================
@ format_02258B3C  [arm]  addr=0x02258B3C size=0x34  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02258478, DWCi_MOV_WH_Finalize, format_02258B70, format_022583FC
@   - Called from 0 known site(s)
@ ======================================================================
format_02258B3C:
    .arm
    push     {r3, lr}                 @ 02258B3C 08402de9
    ldrh     r0, [r0, #2]             @ 02258B40 b200d0e1
    cmp      r0, #0                   @ 02258B44 000050e3
    beq      loc_02258B58             @ 02258B48 0200000a
    bl       format_02258478          @ 02258B4C 49feffeb
    bl       DWCi_MOV_WH_Finalize     @ 02258B50 270200eb
    pop      {r3, pc}                 @ 02258B54 0880bde8
loc_02258B58:
    bl       format_02258B70          @ 02258B58 040000eb
    cmp      r0, #0                   @ 02258B5C 000050e3
    popne    {r3, pc}                 @ 02258B60 0880bd18
    mov      r0, #9                   @ 02258B64 0900a0e3
    bl       format_022583FC          @ 02258B68 23feffeb
    pop      {r3, pc}                 @ 02258B6C 0880bde8

@ ======================================================================
@ format_02258B70  [arm]  addr=0x02258B70 size=0x3C  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC, format_02258478, format_022593D8
@   - Called from 1 known site(s)
@ ======================================================================
format_02258B70:
    .arm
    push     {r4, lr}                 @ 02258B70 10402de9
    mov      r0, #3                   @ 02258B74 0300a0e3
    bl       format_022583FC          @ 02258B78 1ffeffeb
    mov      r4, #0                   @ 02258B7C 0040a0e3
    ldr      r0, [pc, #0x20]          @ 02258B80 20009fe5 | func pointer
    mov      r1, r4                   @ 02258B84 0410a0e1
    bl       sub_02012AD4             @ 02258B88 d1e7f6eb
    cmp      r0, #2                   @ 02258B8C 020050e3
    moveq    r0, #1                   @ 02258B90 0100a003
    popeq    {r4, pc}                 @ 02258B94 1080bd08
    bl       format_02258478          @ 02258B98 36feffeb
    bl       format_022593D8          @ 02258B9C 0d0200eb
    mov      r0, r4                   @ 02258BA0 0400a0e1
    pop      {r4, pc}                 @ 02258BA4 1080bde8
    .word    0x02258BAC          @ 02258BA8 | func pointer -> format_02258BAC

@ ======================================================================
@ format_02258BAC  [arm]  addr=0x02258BAC size=0x24  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02258478, format_022583FC
@   - Called from 0 known site(s)
@ ======================================================================
format_02258BAC:
    .arm
    push     {r3, lr}                 @ 02258BAC 08402de9
    ldrh     r0, [r0, #2]             @ 02258BB0 b200d0e1
    cmp      r0, #0                   @ 02258BB4 000050e3
    beq      loc_02258BC4             @ 02258BB8 0100000a
    bl       format_02258478          @ 02258BBC 2dfeffeb
    pop      {r3, pc}                 @ 02258BC0 0880bde8
loc_02258BC4:
    mov      r0, #1                   @ 02258BC4 0100a0e3
    bl       format_022583FC          @ 02258BC8 0bfeffeb
    pop      {r3, pc}                 @ 02258BCC 0880bde8

@ ======================================================================
@ format_02258BD0  [arm]  addr=0x02258BD0 size=0x30  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC, format_02258478
@   - Called from 1 known site(s)
@ ======================================================================
format_02258BD0:
    .arm
    push     {r3, lr}                 @ 02258BD0 08402de9
    mov      r0, #3                   @ 02258BD4 0300a0e3
    bl       format_022583FC          @ 02258BD8 07feffeb
    ldr      r0, [pc, #0x18]          @ 02258BDC 18009fe5 | func pointer
    bl       sub_0201260C             @ 02258BE0 89e6f6eb
    cmp      r0, #2                   @ 02258BE4 020050e3
    moveq    r0, #1                   @ 02258BE8 0100a003
    popeq    {r3, pc}                 @ 02258BEC 0880bd08
    bl       format_02258478          @ 02258BF0 20feffeb
    mov      r0, #0                   @ 02258BF4 0000a0e3
    pop      {r3, pc}                 @ 02258BF8 0880bde8
    .word    0x02258C00          @ 02258BFC | func pointer -> format_02258C00

@ ======================================================================
@ format_02258C00  [arm]  addr=0x02258C00 size=0x34  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC, format_02258478
@   - Called from 0 known site(s)
@ ======================================================================
format_02258C00:
    .arm
    push     {r4, lr}                 @ 02258C00 10402de9
    mov      r4, r0                   @ 02258C04 0040a0e1
    ldrh     r0, [r4, #2]             @ 02258C08 b200d4e1
    cmp      r0, #0                   @ 02258C0C 000050e3
    beq      loc_02258C28             @ 02258C10 0400000a
    mov      r0, #9                   @ 02258C14 0900a0e3
    bl       format_022583FC          @ 02258C18 f7fdffeb
    ldrh     r0, [r4, #2]             @ 02258C1C b200d4e1
    bl       format_02258478          @ 02258C20 14feffeb
    pop      {r4, pc}                 @ 02258C24 1080bde8
loc_02258C28:
    mov      r0, #1                   @ 02258C28 0100a0e3
    bl       format_022583FC          @ 02258C2C f2fdffeb
    pop      {r4, pc}                 @ 02258C30 1080bde8

@ ======================================================================
@ format_02258C34  [arm]  addr=0x02258C34 size=0x28  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC
@   - Called from 0 known site(s)
@ ======================================================================
format_02258C34:
    .arm
    push     {r3, lr}                 @ 02258C34 08402de9
    ldrh     r0, [r0, #2]             @ 02258C38 b200d0e1
    cmp      r0, #0                   @ 02258C3C 000050e3
    beq      loc_02258C50             @ 02258C40 0200000a
    mov      r0, #0xa                 @ 02258C44 0a00a0e3
    bl       format_022583FC          @ 02258C48 ebfdffeb
    pop      {r3, pc}                 @ 02258C4C 0880bde8
loc_02258C50:
    mov      r0, #0                   @ 02258C50 0000a0e3
    bl       format_022583FC          @ 02258C54 e8fdffeb
    pop      {r3, pc}                 @ 02258C58 0880bde8

@ ======================================================================
@ sub_02258C5C  [arm]  addr=0x02258C5C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02258C5C:
    .arm
    ldr      r1, [pc, #8]             @ 02258C5C 08109fe5
    ldr      r1, [r1, #4]             @ 02258C60 041091e5
    str      r0, [r1, #8]             @ 02258C64 080081e5
    bx       lr                       @ 02258C68 1eff2fe1
    .word    0x02264060          @ 02258C6C

@ ======================================================================
@ sub_02258C70  [arm]  addr=0x02258C70 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02258C70:
    .arm
    ldr      r0, [pc, #8]             @ 02258C70 08009fe5
    ldr      r0, [r0, #4]             @ 02258C74 040090e5
    ldrh     r0, [r0, #0x52]          @ 02258C78 b205d0e1
    bx       lr                       @ 02258C7C 1eff2fe1
    .word    0x02264060          @ 02258C80

@ ======================================================================
@ sub_02258C84  [arm]  addr=0x02258C84 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02258C84:
    .arm
    ldr      r0, [pc, #8]             @ 02258C84 08009fe5
    ldr      r0, [r0, #4]             @ 02258C88 040090e5
    ldr      r0, [r0, #0x40]          @ 02258C8C 400090e5
    bx       lr                       @ 02258C90 1eff2fe1
    .word    0x02264060          @ 02258C94

@ ======================================================================
@ format_02258C98  [arm]  addr=0x02258C98 size=0xDC  category=format (inferred)
@   - Uses multiply instructions
@   - Calls: format_022583FC, format_02258D74, format_02258478
@   - Called from 0 known site(s)
@ ======================================================================
format_02258C98:
    .arm
    push     {r3, r4, r5, lr}         @ 02258C98 38402de9
    sub      sp, sp, #8               @ 02258C9C 08d04de2
    add      r0, sp, #0               @ 02258CA0 00008de2
    bl       sub_0200747C             @ 02258CA4 f4b9f6eb
    ldr      r2, [pc, #0xb8]          @ 02258CA8 b8209fe5
    ldrh     r0, [sp]                 @ 02258CAC b000dde1
    ldr      r3, [r2]                 @ 02258CB0 003092e5
    ldrh     r2, [sp, #2]             @ 02258CB4 b220dde1
    add      r0, r0, r3               @ 02258CB8 030080e0
    ldr      r1, [pc, #0xa8]          @ 02258CBC a8109fe5
    add      r2, r2, r0               @ 02258CC0 002082e0
    ldrh     r3, [sp, #4]             @ 02258CC4 b430dde1
    ldr      r0, [r1, #4]             @ 02258CC8 040091e5
    mov      r4, #0                   @ 02258CCC 0040a0e3
    add      r2, r3, r2               @ 02258CD0 022083e0
    str      r2, [r0, #0x58]          @ 02258CD4 582080e5
    ldr      r3, [r1, #4]             @ 02258CD8 043091e5
    ldr      r0, [pc, #0x8c]          @ 02258CDC 8c009fe5
    ldr      r2, [r3, #0x58]          @ 02258CE0 582093e5
    mul      r0, r2, r0               @ 02258CE4 920000e0
    add      r0, r0, #0x39            @ 02258CE8 390080e2
    add      r0, r0, #0x3000          @ 02258CEC 030a80e2
    str      r0, [r3, #0x58]          @ 02258CF0 580083e5
    ldr      r0, [r1, #4]             @ 02258CF4 040091e5
    mov      r2, #0x65                @ 02258CF8 6520a0e3
    strh     r4, [r0, #0x5c]          @ 02258CFC bc45c0e1
    ldr      r1, [r1, #4]             @ 02258D00 041091e5
    mov      r0, #3                   @ 02258D04 0300a0e3
    strh     r2, [r1, #0x5e]          @ 02258D08 be25c1e1
    bl       format_022583FC          @ 02258D0C bafdffeb
    mov      r5, #1                   @ 02258D10 0150a0e3
    mov      r0, r5                   @ 02258D14 0500a0e1
    bl       format_02258D74          @ 02258D18 150000eb
    cmp      r0, #0x18                @ 02258D1C 180050e3
    bne      loc_02258D40             @ 02258D20 0600001a
    mov      r0, #0x18                @ 02258D24 1800a0e3
    bl       format_02258478          @ 02258D28 d2fdffeb
    mov      r0, #9                   @ 02258D2C 0900a0e3
    bl       format_022583FC          @ 02258D30 b1fdffeb
    add      sp, sp, #8               @ 02258D34 08d08de2
    mov      r0, r4                   @ 02258D38 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02258D3C 3880bde8
loc_02258D40:
    cmp      r0, #2                   @ 02258D40 020050e3
    addeq    sp, sp, #8               @ 02258D44 08d08d02
    moveq    r0, r5                   @ 02258D48 0500a001
    popeq    {r3, r4, r5, pc}         @ 02258D4C 3880bd08
    bl       format_02258478          @ 02258D50 c8fdffeb
    mov      r0, #9                   @ 02258D54 0900a0e3
    bl       format_022583FC          @ 02258D58 a7fdffeb
    mov      r0, r4                   @ 02258D5C 0400a0e1
    add      sp, sp, #8               @ 02258D60 08d08de2
    pop      {r3, r4, r5, pc}         @ 02258D64 3880bde8
    .word    0x02FFFC3C          @ 02258D68
    .word    0x02264060          @ 02258D6C
    .word    0x00010DCD          @ 02258D70

@ ======================================================================
@ format_02258D74  [arm]  addr=0x02258D74 size=0xA0  category=format (inferred)
@   - Contains a loop
@   - Calls: format_02258478, format_022583FC, format_02258EF4
@   - Called from 2 known site(s)
@ ======================================================================
format_02258D74:
    .arm
    push     {r4, lr}                 @ 02258D74 10402de9
    mov      r4, r0                   @ 02258D78 0040a0e1
    bl       sub_020120A0             @ 02258D7C c7e4f6eb
    cmp      r0, #0x8000              @ 02258D80 020950e3
    bne      loc_02258DA4             @ 02258D84 0600001a
    mov      r4, #3                   @ 02258D88 0340a0e3
    mov      r0, r4                   @ 02258D8C 0400a0e1
    bl       format_02258478          @ 02258D90 b8fdffeb
    mov      r0, #9                   @ 02258D94 0900a0e3
    bl       format_022583FC          @ 02258D98 97fdffeb
    mov      r0, r4                   @ 02258D9C 0400a0e1
    pop      {r4, pc}                 @ 02258DA0 1080bde8
loc_02258DA4:
    cmp      r0, #0                   @ 02258DA4 000050e3
    bne      loc_02258DC4             @ 02258DA8 0500001a
    mov      r0, #0x16                @ 02258DAC 1600a0e3
    bl       format_02258478          @ 02258DB0 b0fdffeb
    mov      r0, #9                   @ 02258DB4 0900a0e3
    bl       format_022583FC          @ 02258DB8 8ffdffeb
    mov      r0, #0x18                @ 02258DBC 1800a0e3
    pop      {r4, pc}                 @ 02258DC0 1080bde8
loc_02258DC4:
    sub      r1, r4, #1               @ 02258DC4 011044e2
    mov      r2, #1                   @ 02258DC8 0120a0e3
    tst      r0, r2, lsl r1           @ 02258DCC 120110e1
    bne      loc_02258DF8             @ 02258DD0 0800001a
loc_02258DD4:
    add      r1, r4, #1               @ 02258DD4 011084e2
    lsl      r1, r1, #0x10            @ 02258DD8 0118a0e1
    lsr      r4, r1, #0x10            @ 02258DDC 2148a0e1
    cmp      r4, #0x10                @ 02258DE0 100054e3
    movhi    r0, #0x18                @ 02258DE4 1800a083
    pophi    {r4, pc}                 @ 02258DE8 1080bd88
    sub      r1, r4, #1               @ 02258DEC 011044e2
    tst      r0, r2, lsl r1           @ 02258DF0 120110e1
    beq      loc_02258DD4             @ 02258DF4 f6ffff0a
loc_02258DF8:
    ldr      r0, [pc, #0x10]          @ 02258DF8 10009fe5 | func pointer
    mov      r1, r4                   @ 02258DFC 0410a0e1
    bl       format_02258EF4          @ 02258E00 3b0000eb
    lsl      r0, r0, #0x10            @ 02258E04 0008a0e1
    lsr      r0, r0, #0x10            @ 02258E08 2008a0e1
    pop      {r4, pc}                 @ 02258E0C 1080bde8
    .word    0x02258E14          @ 02258E10 | func pointer -> format_02258E14

@ ======================================================================
@ format_02258E14  [arm]  addr=0x02258E14 size=0x80  category=format
@   - References strings: "channel %d bratio = %x\n"
@   - Calls: format_02258478, format_022583FC, format_02258E94
@   - Called from 0 known site(s)
@ ======================================================================
format_02258E14:
    .arm
    push     {r4, lr}                 @ 02258E14 10402de9
    mov      r4, r0                   @ 02258E18 0040a0e1
    ldrh     r0, [r4, #2]             @ 02258E1C b200d4e1
    cmp      r0, #0                   @ 02258E20 000050e3
    beq      loc_02258E38             @ 02258E24 0300000a
    bl       format_02258478          @ 02258E28 92fdffeb
    mov      r0, #9                   @ 02258E2C 0900a0e3
    bl       format_022583FC          @ 02258E30 71fdffeb
    pop      {r4, pc}                 @ 02258E34 1080bde8
loc_02258E38:
    ldr      r0, [pc, #0xac]          @ 02258E38 ac009fe5
    ldr      ip, [r0]                 @ 02258E3C 00c090e5
    cmp      ip, #0                   @ 02258E40 00005ce3
    beq      loc_02258E5C             @ 02258E44 0400000a
    ldrh     r2, [r4, #8]             @ 02258E48 b820d4e1
    ldrh     r3, [r4, #0xa]           @ 02258E4C ba30d4e1
    ldr      r1, [pc, #0x98]          @ 02258E50 98109fe5 | string "channel %d bratio = %x\n"
    mov      r0, #0x8000000           @ 02258E54 0203a0e3
    blx      ip                       @ 02258E58 3cff2fe1
loc_02258E5C:
    ldr      r1, [pc, #0x88]          @ 02258E5C 88109fe5
    ldrh     ip, [r4, #0xa]           @ 02258E60 bac0d4e1
    ldr      r3, [r1, #4]             @ 02258E64 043091e5
    ldrh     r0, [r4, #8]             @ 02258E68 b800d4e1
    ldrh     r2, [r3, #0x5e]          @ 02258E6C be25d3e1
    cmp      r2, ip                   @ 02258E70 0c0052e1
    bls      format_02258E94          @ 02258E74 0600009a
    strh     ip, [r3, #0x5e]          @ 02258E78 bec5c3e1
    sub      r2, r0, #1               @ 02258E7C 012040e2
    mov      r3, #1                   @ 02258E80 0130a0e3
    lsl      r2, r3, r2               @ 02258E84 1322a0e1
    ldr      r1, [r1, #4]             @ 02258E88 041091e5
    strh     r2, [r1, #0x60]          @ 02258E8C b026c1e1
    b        loc_02258EB4             @ 02258E90 070000ea

@ ======================================================================
@ format_02258E94  [arm]  addr=0x02258E94 size=0x60  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02258D74, format_022583FC
@   - Called from 1 known site(s)
@ ======================================================================
format_02258E94:
    .arm
    bne      loc_02258EB4             @ 02258E94 0600001a
    sub      r1, r0, #1               @ 02258E98 011040e2
    mov      r2, #1                   @ 02258E9C 0120a0e3
    lsl      r1, r2, r1               @ 02258EA0 1211a0e1
    ldrh     r2, [r3, #0x60]          @ 02258EA4 b026d3e1
    lsl      r1, r1, #0x10            @ 02258EA8 0118a0e1
    orr      r1, r2, r1, lsr #16      @ 02258EAC 211882e1
    strh     r1, [r3, #0x60]          @ 02258EB0 b016c3e1
loc_02258EB4:
    add      r0, r0, #1               @ 02258EB4 010080e2
    lsl      r0, r0, #0x10            @ 02258EB8 0008a0e1
    lsr      r0, r0, #0x10            @ 02258EBC 2008a0e1
    bl       format_02258D74          @ 02258EC0 abffffeb
    cmp      r0, #0x18                @ 02258EC4 180050e3
    bne      loc_02258ED8             @ 02258EC8 0200001a
    mov      r0, #7                   @ 02258ECC 0700a0e3
    bl       format_022583FC          @ 02258ED0 49fdffeb
    pop      {r4, pc}                 @ 02258ED4 1080bde8
loc_02258ED8:
    cmp      r0, #2                   @ 02258ED8 020050e3
    popeq    {r4, pc}                 @ 02258EDC 1080bd08
    mov      r0, #9                   @ 02258EE0 0900a0e3
    bl       format_022583FC          @ 02258EE4 44fdffeb
    pop      {r4, pc}                 @ 02258EE8 1080bde8
    .word    0x02264060          @ 02258EEC
    .word    0x022618D0          @ 02258EF0 | ptr to string "channel %d bratio = %x\n"

@ ======================================================================
@ format_02258EF4  [arm]  addr=0x02258EF4 size=0x20  category=format (inferred)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
format_02258EF4:
    .arm
    push     {r3, lr}                 @ 02258EF4 08402de9
    mov      r3, r1                   @ 02258EF8 0130a0e1
    mov      ip, #0x1e                @ 02258EFC 1ec0a0e3
    mov      r1, #3                   @ 02258F00 0310a0e3
    mov      r2, #0x11                @ 02258F04 1120a0e3
    str      ip, [sp]                 @ 02258F08 00c08de5
    bl       sub_02013FEC             @ 02258F0C 36ecf6eb
    pop      {r3, pc}                 @ 02258F10 0880bde8

@ ======================================================================
@ dwci_mov_wh_decide_channel  [arm]  addr=0x02258F14 size=0x74  category=format
@   - References strings: "decided channel = %d\n"
@   - Calls: format_022583FC, sub_02258F88
@   - Called from 0 known site(s)
@ ======================================================================
dwci_mov_wh_decide_channel:
    .arm
    push     {r4, lr}                 @ 02258F14 10402de9
    ldr      r0, [pc, #0x60]          @ 02258F18 60009fe5
    ldr      r0, [r0, #4]             @ 02258F1C 040090e5
    ldr      r0, [r0, #0x40]          @ 02258F20 400090e5
    cmp      r0, #7                   @ 02258F24 070050e3
    beq      loc_02258F30             @ 02258F28 0000000a
    bl       cache_mpu_020076A4       @ 02258F2C dcb9f6eb
loc_02258F30:
    mov      r0, #1                   @ 02258F30 0100a0e3
    bl       format_022583FC          @ 02258F34 30fdffeb
    ldr      r4, [pc, #0x40]          @ 02258F38 40409fe5
    ldr      r0, [r4, #4]             @ 02258F3C 040094e5
    ldrh     r0, [r0, #0x60]          @ 02258F40 b006d0e1
    bl       sub_02258F88             @ 02258F44 0f0000eb
    ldr      r1, [r4, #4]             @ 02258F48 041094e5
    strh     r0, [r1, #0x5c]          @ 02258F4C bc05c1e1
    ldr      r3, [r4]                 @ 02258F50 003094e5
    cmp      r3, #0                   @ 02258F54 000053e3
    beq      loc_02258F70             @ 02258F58 0400000a
    ldr      r0, [r4, #4]             @ 02258F5C 040094e5
    ldr      r1, [pc, #0x1c]          @ 02258F60 1c109fe5 | string "decided channel = %d\n"
    ldrh     r2, [r0, #0x5c]          @ 02258F64 bc25d0e1
    mov      r0, #0x8000000           @ 02258F68 0203a0e3
    blx      r3                       @ 02258F6C 33ff2fe1
loc_02258F70:
    ldr      r0, [pc, #8]             @ 02258F70 08009fe5
    ldr      r0, [r0, #4]             @ 02258F74 040090e5
    ldrh     r0, [r0, #0x5c]          @ 02258F78 bc05d0e1
    pop      {r4, pc}                 @ 02258F7C 1080bde8
    .word    0x02264060          @ 02258F80
    .word    0x022618E8          @ 02258F84 | ptr to string "decided channel = %d\n"

@ ======================================================================
@ sub_02258F88  [arm]  addr=0x02258F88 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02258F88:
    .arm
    push     {r4, lr}                 @ 02258F88 10402de9
    mov      r3, #0                   @ 02258F8C 0030a0e3
    mov      r1, r3                   @ 02258F90 0310a0e1
    mov      ip, r3                   @ 02258F94 03c0a0e1
    mov      r4, #1                   @ 02258F98 0140a0e3

@ ======================================================================
@ sub_02258F9C  [arm]  addr=0x02258F9C size=0x7C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02258F9C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02258F9C:
    .arm
    tst      r0, r4, lsl ip           @ 02258F9C 140c10e1
    beq      loc_02258FBC             @ 02258FA0 0500000a
    add      r3, ip, #1               @ 02258FA4 01308ce2
    add      r2, r1, #1               @ 02258FA8 012081e2
    lsl      r1, r3, #0x10            @ 02258FAC 0318a0e1
    lsl      r2, r2, #0x10            @ 02258FB0 0228a0e1
    asr      r3, r1, #0x10            @ 02258FB4 4138a0e1
    lsr      r1, r2, #0x10            @ 02258FB8 2218a0e1
loc_02258FBC:
    add      r2, ip, #1               @ 02258FBC 01208ce2
    lsl      r2, r2, #0x10            @ 02258FC0 0228a0e1
    asr      ip, r2, #0x10            @ 02258FC4 42c8a0e1
    cmp      ip, #0x10                @ 02258FC8 10005ce3
    blt      sub_02258F9C             @ 02258FCC f2ffffba
    cmp      r1, #1                   @ 02258FD0 010051e3
    movls    r0, r3                   @ 02258FD4 0300a091
    popls    {r4, pc}                 @ 02258FD8 1080bd98
    ldr      ip, [pc, #0x80]          @ 02258FDC 80c09fe5
    ldr      r3, [pc, #0x80]          @ 02258FE0 80309fe5
    ldr      r4, [ip, #4]             @ 02258FE4 04409ce5
    mov      r2, #0                   @ 02258FE8 0020a0e3
    ldr      lr, [r4, #0x58]          @ 02258FEC 58e094e5
    mul      r3, lr, r3               @ 02258FF0 9e0303e0
    add      r3, r3, #0x39            @ 02258FF4 393083e2
    add      r3, r3, #0x3000          @ 02258FF8 033a83e2
    str      r3, [r4, #0x58]          @ 02258FFC 583084e5
    ldr      r3, [ip, #4]             @ 02259000 04309ce5
    ldr      r3, [r3, #0x58]          @ 02259004 583093e5
    and      r3, r3, #0xff            @ 02259008 ff3003e2
    mul      r3, r1, r3               @ 0225900C 910303e0
    lsl      r1, r3, #8               @ 02259010 0314a0e1
    lsr      r3, r1, #0x10            @ 02259014 2138a0e1

@ ======================================================================
@ sub_02259018  [arm]  addr=0x02259018 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02259018
@   - Called from 1 known site(s)
@ ======================================================================
sub_02259018:
    .arm
    tst      r0, #1                   @ 02259018 010010e3
    beq      loc_02259040             @ 0225901C 0700000a
    cmp      r3, #0                   @ 02259020 000053e3
    addeq    r0, r2, #1               @ 02259024 01008202
    lsleq    r0, r0, #0x10            @ 02259028 0008a001
    asreq    r0, r0, #0x10            @ 0225902C 4008a001
    popeq    {r4, pc}                 @ 02259030 1080bd08
    sub      r1, r3, #1               @ 02259034 011043e2
    lsl      r1, r1, #0x10            @ 02259038 0118a0e1
    lsr      r3, r1, #0x10            @ 0225903C 2138a0e1
loc_02259040:
    add      r1, r2, #1               @ 02259040 011082e2
    lsl      r1, r1, #0x10            @ 02259044 0118a0e1
    lsl      r0, r0, #0xf             @ 02259048 8007a0e1
    asr      r2, r1, #0x10            @ 0225904C 4128a0e1
    cmp      r2, #0x10                @ 02259050 100052e3
    lsr      r0, r0, #0x10            @ 02259054 2008a0e1
    blt      sub_02259018             @ 02259058 eeffffba
    mov      r0, #0                   @ 0225905C 0000a0e3
    pop      {r4, pc}                 @ 02259060 1080bde8
    .word    0x02264060          @ 02259064
    .word    0x00010DCD          @ 02259068

@ ======================================================================
@ format_0225906C  [arm]  addr=0x0225906C size=0x78  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02259104
@   - Called from 1 known site(s)
@ ======================================================================
format_0225906C:
    .arm
    push     {r3, r4, r5, lr}         @ 0225906C 38402de9
    ldr      r1, [pc, #0x68]          @ 02259070 68109fe5
    mov      r5, #0                   @ 02259074 0050a0e3
    ldr      r0, [r1, #4]             @ 02259078 040091e5
    mov      r4, #1                   @ 0225907C 0140a0e3
    add      r0, r0, #0x1000          @ 02259080 010a80e2
    str      r5, [r0, #0x2a4]         @ 02259084 a45280e5
    ldr      r0, [r1, #4]             @ 02259088 040091e5
    add      r0, r0, #0x1000          @ 0225908C 010a80e2
    str      r5, [r0, #0x2a0]         @ 02259090 a05280e5
    ldr      r0, [r1, #4]             @ 02259094 040091e5
    str      r5, [r0, #0x48]          @ 02259098 485080e5
    ldr      r0, [r1, #4]             @ 0225909C 040091e5
    strh     r5, [r0, #0x50]          @ 022590A0 b055c0e1
    ldr      r0, [r1, #4]             @ 022590A4 040091e5
    strh     r4, [r0, #0x52]          @ 022590A8 b245c0e1
    ldr      r0, [r1, #4]             @ 022590AC 040091e5
    str      r5, [r0, #0x54]          @ 022590B0 545080e5
    ldr      r0, [r1, #4]             @ 022590B4 040091e5
    str      r5, [r0]                 @ 022590B8 005080e5
    ldr      r0, [r1, #4]             @ 022590BC 040091e5
    strh     r5, [r0, #4]             @ 022590C0 b450c0e1
    ldr      r0, [r1, #4]             @ 022590C4 040091e5
    str      r5, [r0, #0x4c]          @ 022590C8 4c5080e5
    bl       format_02259104          @ 022590CC 0c0000eb
    cmp      r0, #0                   @ 022590D0 000050e3
    moveq    r0, r5                   @ 022590D4 0500a001
    movne    r0, r4                   @ 022590D8 0400a011
    pop      {r3, r4, r5, pc}         @ 022590DC 3880bde8
    .word    0x02264060          @ 022590E0

@ ======================================================================
@ format_022590E4  [arm]  addr=0x022590E4 size=0x20  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC
@   - Called from 0 known site(s)
@ ======================================================================
format_022590E4:
    .arm
    push     {r3, lr}                 @ 022590E4 08402de9
    ldrh     r0, [r0, #2]             @ 022590E8 b200d0e1
    cmp      r0, #8                   @ 022590EC 080050e3
    popne    {r3, pc}                 @ 022590F0 0880bd18
    mov      r0, #9                   @ 022590F4 0900a0e3
    bl       format_022583FC          @ 022590F8 bffcffeb
    bl       cache_mpu_020076A4       @ 022590FC 68b9f6eb
    pop      {r3, pc}                 @ 02259100 0880bde8

@ ======================================================================
@ format_02259104  [arm]  addr=0x02259104 size=0x4C  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC, format_02258478
@   - Called from 1 known site(s)
@ ======================================================================
format_02259104:
    .arm
    push     {r3, lr}                 @ 02259104 08402de9
    mov      r0, #3                   @ 02259108 0300a0e3
    bl       format_022583FC          @ 0225910C bafcffeb
    ldr      r0, [pc, #0x30]          @ 02259110 30009fe5
    ldr      r1, [pc, #0x30]          @ 02259114 30109fe5 | func pointer
    ldr      r0, [r0, #4]             @ 02259118 040090e5
    mov      r2, #2                   @ 0225911C 0220a0e3
    add      r0, r0, #0x80            @ 02259120 800080e2
    bl       thunk_02012594           @ 02259124 1ae5f6eb
    cmp      r0, #2                   @ 02259128 020050e3
    moveq    r0, #1                   @ 0225912C 0100a003
    popeq    {r3, pc}                 @ 02259130 0880bd08
    bl       format_02258478          @ 02259134 cffcffeb
    mov      r0, #0xa                 @ 02259138 0a00a0e3
    bl       format_022583FC          @ 0225913C aefcffeb
    mov      r0, #0                   @ 02259140 0000a0e3
    pop      {r3, pc}                 @ 02259144 0880bde8
    .word    0x02264060          @ 02259148
    .word    0x02259150          @ 0225914C | func pointer -> format_02259150

@ ======================================================================
@ format_02259150  [arm]  addr=0x02259150 size=0x50  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02258478, format_022583FC
@   - Called from 0 known site(s)
@ ======================================================================
format_02259150:
    .arm
    push     {r3, lr}                 @ 02259150 08402de9
    ldrh     r0, [r0, #2]             @ 02259154 b200d0e1
    cmp      r0, #0                   @ 02259158 000050e3
    beq      loc_02259170             @ 0225915C 0300000a
    bl       format_02258478          @ 02259160 c4fcffeb
    mov      r0, #0xa                 @ 02259164 0a00a0e3
    bl       format_022583FC          @ 02259168 a3fcffeb
    pop      {r3, pc}                 @ 0225916C 0880bde8
loc_02259170:
    ldr      r0, [pc, #0x24]          @ 02259170 24009fe5 | func pointer
    bl       sub_02011D08             @ 02259174 e3e2f6eb
    cmp      r0, #0                   @ 02259178 000050e3
    beq      loc_02259190             @ 0225917C 0300000a
    bl       format_02258478          @ 02259180 bcfcffeb
    mov      r0, #0xa                 @ 02259184 0a00a0e3
    bl       format_022583FC          @ 02259188 9bfcffeb
    pop      {r3, pc}                 @ 0225918C 0880bde8
loc_02259190:
    mov      r0, #1                   @ 02259190 0100a0e3
    bl       format_022583FC          @ 02259194 98fcffeb
    pop      {r3, pc}                 @ 02259198 0880bde8
    .word    0x022590E4          @ 0225919C | func pointer -> format_022590E4

@ ======================================================================
@ dwci_mov_wh_setup_connect  [arm]  addr=0x022591A0 size=0x15C  category=format
@   - References strings: "recv buffer size = %d\n" | "send buffer size = %d\n" | "unknown connect mode %d\n"
@   - Calls: format_022583FC, format_02258498
@   - Called from 0 known site(s)
@ ======================================================================
dwci_mov_wh_setup_connect:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 022591A0 f8402de9
    ldr      r4, [pc, #0x140]         @ 022591A4 40419fe5
    mov      r7, r0                   @ 022591A8 0070a0e1
    ldr      r0, [r4, #4]             @ 022591AC 040094e5
    mov      r6, r1                   @ 022591B0 0160a0e1
    ldr      r0, [r0, #0x40]          @ 022591B4 400090e5
    mov      r5, r2                   @ 022591B8 0250a0e1
    cmp      r0, #1                   @ 022591BC 010050e3
    beq      loc_022591C8             @ 022591C0 0000000a
    bl       cache_mpu_020076A4       @ 022591C4 36b9f6eb
loc_022591C8:
    ldr      r0, [r4, #4]             @ 022591C8 040094e5
    mov      r1, #0x180               @ 022591CC 061da0e3
    add      r0, r0, #0x1000          @ 022591D0 010a80e2
    str      r1, [r0, #0x2a4]         @ 022591D4 a41280e5
    ldr      r0, [r4, #4]             @ 022591D8 040094e5
    mov      r1, #0xe0                @ 022591DC e010a0e3
    add      r0, r0, #0x1000          @ 022591E0 010a80e2
    str      r1, [r0, #0x2a0]         @ 022591E4 a01280e5
    ldr      r3, [r4]                 @ 022591E8 003094e5
    cmp      r3, #0                   @ 022591EC 000053e3
    beq      loc_0225920C             @ 022591F0 0500000a
    ldr      r0, [r4, #4]             @ 022591F4 040094e5
    ldr      r1, [pc, #0xf0]          @ 022591F8 f0109fe5 | string "recv buffer size = %d\n"
    add      r0, r0, #0x1000          @ 022591FC 010a80e2
    ldr      r2, [r0, #0x2a4]         @ 02259200 a42290e5
    mov      r0, #0x8000000           @ 02259204 0203a0e3
    blx      r3                       @ 02259208 33ff2fe1
loc_0225920C:
    ldr      r3, [r4]                 @ 0225920C 003094e5
    cmp      r3, #0                   @ 02259210 000053e3
    beq      loc_02259230             @ 02259214 0500000a
    ldr      r0, [r4, #4]             @ 02259218 040094e5
    ldr      r1, [pc, #0xd0]          @ 0225921C d0109fe5 | string "send buffer size = %d\n"
    add      r0, r0, #0x1000          @ 02259220 010a80e2
    ldr      r2, [r0, #0x2a0]         @ 02259224 a02290e5
    mov      r0, #0x8000000           @ 02259228 0203a0e3
    blx      r3                       @ 0225922C 33ff2fe1
loc_02259230:
    ldr      r1, [r4, #4]             @ 02259230 041094e5
    mov      r0, #3                   @ 02259234 0300a0e3
    str      r7, [r1, #0x44]          @ 02259238 447081e5
    bl       format_022583FC          @ 0225923C 6efcffeb
    ldr      r0, [r4, #4]             @ 02259240 040094e5
    strh     r6, [r0, #0xc]           @ 02259244 bc60c0e1
    ldr      r0, [r4, #4]             @ 02259248 040094e5
    strh     r5, [r0, #0x32]          @ 0225924C b253c0e1
    bl       sub_02012154             @ 02259250 bfe3f6eb
    ldr      r1, [r4, #4]             @ 02259254 041094e5
    mov      r2, #0xd0                @ 02259258 d020a0e3
    strh     r0, [r1, #0x18]          @ 0225925C b801c1e1
    ldr      r0, [r4, #4]             @ 02259260 040094e5
    mov      r1, #0x44                @ 02259264 4410a0e3
    strh     r2, [r0, #0x34]          @ 02259268 b423c0e1
    ldr      r0, [r4, #4]             @ 0225926C 040094e5
    mov      r2, #2                   @ 02259270 0220a0e3
    strh     r1, [r0, #0x36]          @ 02259274 b613c0e1
    ldr      r0, [r4, #4]             @ 02259278 040094e5
    mov      r1, #0                   @ 0225927C 0010a0e3
    strh     r2, [r0, #0x10]          @ 02259280 b021c0e1
    ldr      r0, [r4, #4]             @ 02259284 040094e5
    mov      r2, #1                   @ 02259288 0120a0e3
    strh     r1, [r0, #0x16]          @ 0225928C b611c0e1
    ldr      r0, [r4, #4]             @ 02259290 040094e5
    cmp      r7, #2                   @ 02259294 020057e3
    strh     r1, [r0, #0x12]          @ 02259298 b211c0e1
    ldr      r0, [r4, #4]             @ 0225929C 040094e5
    strh     r2, [r0, #0xe]           @ 022592A0 be20c0e1
    movne    r2, r1                   @ 022592A4 0120a011
    ldr      r0, [r4, #4]             @ 022592A8 040094e5
    cmp      r7, #0                   @ 022592AC 000057e3
    cmpne    r7, #2                   @ 022592B0 02005713
    strh     r2, [r0, #0x14]          @ 022592B4 b421c0e1
    cmpne    r7, #4                   @ 022592B8 04005713
    bne      loc_022592C8             @ 022592BC 0100001a
    bl       format_02258498          @ 022592C0 74fcffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 022592C4 f880bde8
loc_022592C8:
    ldr      r3, [r4]                 @ 022592C8 003094e5
    cmp      r3, #0                   @ 022592CC 000053e3
    beq      loc_022592E4             @ 022592D0 0300000a
    ldr      r1, [pc, #0x1c]          @ 022592D4 1c109fe5 | string "unknown connect mode %d\n"
    mov      r2, r7                   @ 022592D8 0720a0e1
    mov      r0, #0x8000000           @ 022592DC 0203a0e3
    blx      r3                       @ 022592E0 33ff2fe1
loc_022592E4:
    mov      r0, #0                   @ 022592E4 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 022592E8 f880bde8
    .word    0x02264060          @ 022592EC
    .word    0x022618A0          @ 022592F0 | ptr to string "recv buffer size = %d\n"
    .word    0x022618B8          @ 022592F4 | ptr to string "send buffer size = %d\n"
    .word    0x02261900          @ 022592F8 | ptr to string "unknown connect mode %d\n"

@ ======================================================================
@ sub_022592FC  [arm]  addr=0x022592FC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_022592FC:
    .arm
    ldr      r1, [pc, #8]             @ 022592FC 08109fe5
    ldr      r1, [r1, #4]             @ 02259300 041091e5
    str      r0, [r1, #0x4c]          @ 02259304 4c0081e5
    bx       lr                       @ 02259308 1eff2fe1
    .word    0x02264060          @ 0225930C

@ ======================================================================
@ sub_02259310  [arm]  addr=0x02259310 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02259310:
    .arm
    ldr      r1, [pc, #0x18]          @ 02259310 18109fe5
    mov      r2, r0                   @ 02259314 0020a0e1
    ldr      r1, [r1, #4]             @ 02259318 041091e5
    ldr      ip, [pc, #0x10]          @ 0225931C 10c09fe5 | func pointer
    add      r0, r1, #0x3e0           @ 02259320 3e0e81e2
    add      r0, r0, #0x1000          @ 02259324 010a80e2
    add      r1, r1, #0x1c00          @ 02259328 071b81e2
    bx       ip                       @ 0225932C 1cff2fe1
    .word    0x02264060          @ 02259330
    .word    0x02013CB4          @ 02259334

@ ======================================================================
@ DWCi_MOV_WH_StepDataSharing  [arm]  addr=0x02259338 size=0xA0  category=wifi_net
@   - References strings: "DWCi_MOV_WH_StepDataSharing - Warning No" | "DWCi_MOV_WH_StepDataSharing - Warning No"
@   - Calls: format_02258478
@   - Called from 1 known site(s)
@ ======================================================================
DWCi_MOV_WH_StepDataSharing:
    .arm
    push     {r3, r4, r5, lr}         @ 02259338 38402de9
    ldr      r4, [pc, #0x88]          @ 0225933C 88409fe5
    mov      r1, r0                   @ 02259340 0010a0e1
    ldr      r2, [r4, #4]             @ 02259344 042094e5
    add      r0, r2, #0x3e0           @ 02259348 3e0e82e2
    add      r0, r0, #0x1000          @ 0225934C 010a80e2
    add      r2, r2, #0x1c00          @ 02259350 072b82e2
    bl       sub_02013474             @ 02259354 46e8f6eb
    mov      r5, r0                   @ 02259358 0050a0e1
    cmp      r5, #7                   @ 0225935C 070055e3
    bne      loc_02259384             @ 02259360 0700001a
    ldr      r2, [r4]                 @ 02259364 002094e5
    cmp      r2, #0                   @ 02259368 000052e3
    beq      loc_0225937C             @ 0225936C 0200000a
    ldr      r1, [pc, #0x58]          @ 02259370 58109fe5 | string "DWCi_MOV_WH_StepDataSharing - Warning No Child\n"
    mov      r0, #0x8000000           @ 02259374 0203a0e3
    blx      r2                       @ 02259378 32ff2fe1
loc_0225937C:
    mov      r0, #0                   @ 0225937C 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02259380 3880bde8
loc_02259384:
    cmp      r5, #5                   @ 02259384 050055e3
    bne      loc_022593B4             @ 02259388 0900001a
    ldr      r2, [r4]                 @ 0225938C 002094e5
    cmp      r2, #0                   @ 02259390 000052e3
    beq      loc_022593A4             @ 02259394 0200000a
    ldr      r1, [pc, #0x34]          @ 02259398 34109fe5 | string "DWCi_MOV_WH_StepDataSharing - Warning No DataSet"
    mov      r0, #0x8000000           @ 0225939C 0203a0e3
    blx      r2                       @ 022593A0 32ff2fe1
loc_022593A4:
    mov      r0, r5                   @ 022593A4 0500a0e1
    bl       format_02258478          @ 022593A8 32fcffeb
    mov      r0, #0                   @ 022593AC 0000a0e3
    pop      {r3, r4, r5, pc}         @ 022593B0 3880bde8
loc_022593B4:
    cmp      r5, #0                   @ 022593B4 000055e3
    moveq    r0, #1                   @ 022593B8 0100a003
    popeq    {r3, r4, r5, pc}         @ 022593BC 3880bd08
    bl       format_02258478          @ 022593C0 2cfcffeb
    mov      r0, #0                   @ 022593C4 0000a0e3
    pop      {r3, r4, r5, pc}         @ 022593C8 3880bde8
    .word    0x02264060          @ 022593CC
    .word    0x0226191C          @ 022593D0 | ptr to string "DWCi_MOV_WH_StepDataSharing - Warning No Child\n"
    .word    0x0226194C          @ 022593D4 | ptr to string "DWCi_MOV_WH_StepDataSharing - Warning No DataSet"

@ ======================================================================
@ format_022593D8  [arm]  addr=0x022593D8 size=0x1C  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02258BD0, format_022583FC
@   - Called from 3 known site(s)
@ ======================================================================
format_022593D8:
    .arm
    push     {r3, lr}                 @ 022593D8 08402de9
    bl       format_02258BD0          @ 022593DC fbfdffeb
    cmp      r0, #0                   @ 022593E0 000050e3
    popne    {r3, pc}                 @ 022593E4 0880bd18
    mov      r0, #0xa                 @ 022593E8 0a00a0e3
    bl       format_022583FC          @ 022593EC 02fcffeb
    pop      {r3, pc}                 @ 022593F0 0880bde8

@ ======================================================================
@ DWCi_MOV_WH_Finalize  [arm]  addr=0x022593F4 size=0x108  category=wifi_net
@   - References strings: "already DWCi_MOV_WH_SYSSTATE_IDLE\n" | "DWCi_MOV_WH_Finalize, state = %d\n"
@   - Calls: format_022583FC, format_022593D8
@   - Called from 1 known site(s)
@ ======================================================================
DWCi_MOV_WH_Finalize:
    .arm
    push     {r3, lr}                 @ 022593F4 08402de9
    ldr      r0, [pc, #0xf0]          @ 022593F8 f0009fe5
    ldr      r1, [r0, #4]             @ 022593FC 041090e5
    ldr      r2, [r1, #0x40]          @ 02259400 402091e5
    cmp      r2, #1                   @ 02259404 010052e3
    bne      loc_02259428             @ 02259408 0600001a
    ldr      r2, [r0]                 @ 0225940C 002090e5
    cmp      r2, #0                   @ 02259410 000052e3
    popeq    {r3, pc}                 @ 02259414 0880bd08
    ldr      r1, [pc, #0xd4]          @ 02259418 d4109fe5 | string "already DWCi_MOV_WH_SYSSTATE_IDLE\n"
    mov      r0, #0x8000000           @ 0225941C 0203a0e3
    blx      r2                       @ 02259420 32ff2fe1
    pop      {r3, pc}                 @ 02259424 0880bde8
loc_02259428:
    ldr      r3, [r0]                 @ 02259428 003090e5
    cmp      r3, #0                   @ 0225942C 000053e3
    beq      loc_02259440             @ 02259430 0200000a
    ldr      r1, [pc, #0xbc]          @ 02259434 bc109fe5 | string "DWCi_MOV_WH_Finalize, state = %d\n"
    mov      r0, #0x8000000           @ 02259438 0203a0e3
    blx      r3                       @ 0225943C 33ff2fe1
loc_02259440:
    ldr      r0, [pc, #0xa8]          @ 02259440 a8009fe5
    ldr      r0, [r0, #4]             @ 02259444 040090e5
    ldr      r0, [r0, #0x40]          @ 02259448 400090e5
    cmp      r0, #6                   @ 0225944C 060050e3
    cmpne    r0, #5                   @ 02259450 05005013
    cmpne    r0, #4                   @ 02259454 04005013
    mov      r0, #3                   @ 02259458 0300a0e3
    beq      loc_0225946C             @ 0225945C 0200000a
    bl       format_022583FC          @ 02259460 e5fbffeb
    bl       format_022593D8          @ 02259464 dbffffeb
    pop      {r3, pc}                 @ 02259468 0880bde8
loc_0225946C:
    bl       format_022583FC          @ 0225946C e2fbffeb
    ldr      r0, [pc, #0x78]          @ 02259470 78009fe5
    ldr      r0, [r0, #4]             @ 02259474 040090e5
    ldr      r0, [r0, #0x44]          @ 02259478 440090e5
    cmp      r0, #5                   @ 0225947C 050050e3
    addls    pc, pc, r0, lsl #2       @ 02259480 00f18f90
    pop      {r3, pc}                 @ 02259484 0880bde8
    .word    0xEA000013          @ 02259488
    .word    0xEA000008          @ 0225948C
    .word    0xEA00000C          @ 02259490
    .word    0xEA000001          @ 02259494
    .word    0xEA00000F          @ 02259498
    .word    0xEA000004          @ 0225949C
    .word    0xEBFFFD86          @ 022594A0
    .word    0xE3500000          @ 022594A4
    .word    0x18BD8008          @ 022594A8
    .word    0xEBFFFFC9          @ 022594AC
    .word    0xE8BD8008          @ 022594B0
    .word    0xEBFFFD94          @ 022594B4
    .word    0xE3500000          @ 022594B8
    .word    0x18BD8008          @ 022594BC
    .word    0xEBFFFFC4          @ 022594C0
    .word    0xE8BD8008          @ 022594C4
    .word    0xEBFFFD3C          @ 022594C8
    .word    0xE3500000          @ 022594CC
    .word    0x18BD8008          @ 022594D0
    .word    0xEBFFFFBF          @ 022594D4
    .word    0xE8BD8008          @ 022594D8
    .word    0xEBFFFD43          @ 022594DC
    .word    0xE3500000          @ 022594E0
    .word    0x18BD8008          @ 022594E4
    .word    0xEBFFFFBA          @ 022594E8
    .word    0xE8BD8008          @ 022594EC
    .word    0x02264060          @ 022594F0
    .word    0x02261980          @ 022594F4 | ptr to string "already DWCi_MOV_WH_SYSSTATE_IDLE\n"
    .word    0x022619A4          @ 022594F8 | ptr to string "DWCi_MOV_WH_Finalize, state = %d\n"

@ ======================================================================
@ format_022594FC  [arm]  addr=0x022594FC size=0x50  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022583FC
@   - Called from 1 known site(s)
@ ======================================================================
format_022594FC:
    .arm
    push     {r3, lr}                 @ 022594FC 08402de9
    ldr      r0, [pc, #0x3c]          @ 02259500 3c009fe5
    ldr      r0, [r0, #4]             @ 02259504 040090e5
    ldr      r0, [r0, #0x40]          @ 02259508 400090e5
    cmp      r0, #1                   @ 0225950C 010050e3
    beq      loc_02259518             @ 02259510 0000000a
    bl       cache_mpu_020076A4       @ 02259514 62b8f6eb
loc_02259518:
    mov      r0, #3                   @ 02259518 0300a0e3
    bl       format_022583FC          @ 0225951C b6fbffeb
    ldr      r0, [pc, #0x20]          @ 02259520 20009fe5 | func pointer
    bl       sub_02012648             @ 02259524 47e4f6eb
    cmp      r0, #2                   @ 02259528 020050e3
    moveq    r0, #1                   @ 0225952C 0100a003
    popeq    {r3, pc}                 @ 02259530 0880bd08
    mov      r0, #9                   @ 02259534 0900a0e3
    bl       format_022583FC          @ 02259538 affbffeb
    mov      r0, #0                   @ 0225953C 0000a0e3
    pop      {r3, pc}                 @ 02259540 0880bde8
    .word    0x02264060          @ 02259544
    .word    0x02258C34          @ 02259548 | func pointer -> format_02258C34

@ ======================================================================
@ sub_0225954C  [arm]  addr=0x0225954C size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02257738, sub_0225A014
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225954C:
    .arm
    push     {r3, r4, r5, lr}         @ 0225954C 38402de9
    ldr      r5, [pc, #0xd0]          @ 02259550 d0509fe5
    mov      r4, r1                   @ 02259554 0140a0e1
    str      r0, [r5]                 @ 02259558 000085e5
    add      r0, r0, #0xb00           @ 0225955C 0b0c80e2
    bl       sub_02257738             @ 02259560 74f8ffeb
    ldr      r0, [r5]                 @ 02259564 000095e5
    mov      r2, #0                   @ 02259568 0020a0e3
    add      r0, r0, #0x600           @ 0225956C 060c80e2
    strh     r2, [r0, #0x48]          @ 02259570 b824c0e1
    ldr      r0, [r5]                 @ 02259574 000095e5
    mov      r1, #1                   @ 02259578 0110a0e3
    add      r0, r0, #0x600           @ 0225957C 060c80e2
    strh     r2, [r0, #0x4a]          @ 02259580 ba24c0e1
    ldr      r0, [r5]                 @ 02259584 000095e5
    strb     r1, [r0, #0xa90]         @ 02259588 901ac0e5
    ldr      r0, [r5]                 @ 0225958C 000095e5
    strb     r1, [r0, #0xa91]         @ 02259590 911ac0e5
    ldr      r0, [r5]                 @ 02259594 000095e5
    str      r2, [r0, #0xa9c]         @ 02259598 9c2a80e5
    bl       sub_0225A014             @ 0225959C 9c0200eb
    ldr      r2, [r4]                 @ 022595A0 002094e5
    ldr      r0, [r5]                 @ 022595A4 000095e5
    mov      r1, #2                   @ 022595A8 0210a0e3
    str      r2, [r0, #0xab4]         @ 022595AC b42a80e5
    ldr      r2, [r4, #4]             @ 022595B0 042094e5
    ldr      r0, [r5]                 @ 022595B4 000095e5
    str      r2, [r0, #0xab8]         @ 022595B8 b82a80e5
    ldr      r2, [r4, #8]             @ 022595BC 082094e5
    ldr      r0, [r5]                 @ 022595C0 000095e5
    str      r2, [r0, #0xabc]         @ 022595C4 bc2a80e5
    ldr      r2, [r4, #0xc]           @ 022595C8 0c2094e5
    ldr      r0, [r5]                 @ 022595CC 000095e5
    str      r2, [r0, #0xac0]         @ 022595D0 c02a80e5
    ldr      r2, [r4, #0x10]          @ 022595D4 102094e5
    ldr      r0, [r5]                 @ 022595D8 000095e5
    str      r2, [r0, #0xac4]         @ 022595DC c42a80e5
    ldr      r2, [r4, #0x14]          @ 022595E0 142094e5
    ldr      r0, [r5]                 @ 022595E4 000095e5
    str      r2, [r0, #0xac8]         @ 022595E8 c82a80e5
    ldrb     r2, [r4, #0x18]          @ 022595EC 1820d4e5
    ldr      r0, [r5]                 @ 022595F0 000095e5
    strb     r2, [r0, #0xa92]         @ 022595F4 922ac0e5
    ldr      r0, [r5]                 @ 022595F8 000095e5
    strb     r1, [r0, #0xacc]         @ 022595FC cc1ac0e5

@ ======================================================================
@ sub_02259600  [thumb]  addr=0x02259600 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02259600:
    .thumb
    push     {r0, r2, r3, lr}         @ 02259600 0db5
    .hword   0xEBF6              @ 02259602
    .word    0xE5950000          @ 02259604
    .word    0xE2800F93          @ 02259608
    .word    0xE2800B01          @ 0225960C
    .word    0xEBF818C4          @ 02259610

@ ======================================================================
@ sub_02259614  [thumb]  addr=0x02259614 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02259614:
    .thumb
    push     {r3, lr}                 @ 02259614 08b5
    .hword   0xEBF6              @ 02259616
    .word    0xEBFFEFFA          @ 02259618
    .word    0xE5951000          @ 0225961C
    .word    0xE5810AA4          @ 02259620
    .word    0xE8BD8038          @ 02259624
    .word    0x02264068          @ 02259628

@ ======================================================================
@ sub_0225962C  [arm]  addr=0x0225962C size=0xD8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225962C:
    .arm
    push     {r3, lr}                 @ 0225962C 08402de9
    ldr      r0, [pc, #0xc8]          @ 02259630 c8009fe5
    ldr      r2, [r0]                 @ 02259634 002090e5
    ldrb     r1, [r2, #0xa90]         @ 02259638 901ad2e5
    cmp      r1, #1                   @ 0225963C 010051e3
    cmpne    r1, #0x14                @ 02259640 14005113
    cmpne    r1, #0x17                @ 02259644 17005113
    cmpne    r1, #0x1a                @ 02259648 1a005113
    cmpne    r1, #0x1d                @ 0225964C 1d005113
    bne      loc_02259674             @ 02259650 0700001a
    mov      r1, #0x22                @ 02259654 2210a0e3
    strb     r1, [r2, #0xa90]         @ 02259658 901ac2e5
    ldr      r0, [pc, #0x9c]          @ 0225965C 9c009fe5
    mov      r1, #0                   @ 02259660 0010a0e3
    ldr      r0, [r0]                 @ 02259664 000090e5
    strb     r1, [r0, #0xaac]         @ 02259668 ac1ac0e5
    mov      r0, #1                   @ 0225966C 0100a0e3
    pop      {r3, pc}                 @ 02259670 0880bde8
loc_02259674:
    cmp      r1, #4                   @ 02259674 040051e3
    cmpne    r1, #5                   @ 02259678 05005113
    cmpne    r1, #6                   @ 0225967C 06005113
    beq      loc_0225968C             @ 02259680 0100000a
    cmp      r1, #0xd                 @ 02259684 0d0051e3
    bne      loc_022596CC             @ 02259688 0f00001a
loc_0225968C:
    cmp      r1, #4                   @ 0225968C 040051e3
    bne      loc_022596A4             @ 02259690 0300001a
    ldr      r0, [r2, #0xa98]         @ 02259694 980a92e5
    cmp      r0, #6                   @ 02259698 060050e3
    movlo    r0, #0                   @ 0225969C 0000a033
    poplo    {r3, pc}                 @ 022596A0 0880bd38
loc_022596A4:
    bl       cache_mpu_0201848C       @ 022596A4 78fbf6eb
    ldr      r0, [pc, #0x50]          @ 022596A8 50009fe5
    mov      r3, #0x10                @ 022596AC 1030a0e3
    ldr      r1, [r0]                 @ 022596B0 001090e5
    mov      r2, #2                   @ 022596B4 0220a0e3
    strb     r3, [r1, #0xa90]         @ 022596B8 903ac1e5
    ldr      r1, [r0]                 @ 022596BC 001090e5
    mov      r0, #1                   @ 022596C0 0100a0e3
    strb     r2, [r1, #0xaac]         @ 022596C4 ac2ac1e5
    pop      {r3, pc}                 @ 022596C8 0880bde8
loc_022596CC:
    add      r0, r1, #0xf7            @ 022596CC f70081e2
    and      r0, r0, #0xff            @ 022596D0 ff0000e2
    cmp      r0, #1                   @ 022596D4 010050e3
    movls    r0, #0x20                @ 022596D8 2000a093
    strbls   r0, [r2, #0xa90]         @ 022596DC 900ac295
    movls    r0, #1                   @ 022596E0 0100a093
    popls    {r3, pc}                 @ 022596E4 0880bd98
    cmp      r1, #0xc                 @ 022596E8 0c0051e3
    moveq    r0, #0x22                @ 022596EC 2200a003
    strbeq   r0, [r2, #0xa90]         @ 022596F0 900ac205
    moveq    r0, #1                   @ 022596F4 0100a003
    movne    r0, #0                   @ 022596F8 0000a013
    pop      {r3, pc}                 @ 022596FC 0880bde8
    .word    0x02264068          @ 02259700

@ ======================================================================
@ sub_02259704  [arm]  addr=0x02259704 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02258C5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02259704:
    .arm
    push     {r4, lr}                 @ 02259704 10402de9
    ldr      r4, [pc, #0x64]          @ 02259708 64409fe5
    ldr      r0, [r4]                 @ 0225970C 000094e5
    ldr      r0, [r0, #0xac8]         @ 02259710 c80a90e5
    bl       sub_02258C5C             @ 02259714 50fdffeb
    ldr      r0, [r4]                 @ 02259718 000094e5
    mov      r1, #1                   @ 0225971C 0110a0e3
    strb     r1, [r0, #0xa90]         @ 02259720 901ac0e5
    bl       sub_020123D8             @ 02259724 2be3f6eb
    ldr      r1, [r4]                 @ 02259728 001094e5
    mov      r2, #0x40                @ 0225972C 4020a0e3
    add      r1, r1, #0x600           @ 02259730 061c81e2
    strh     r0, [r1, #0x48]          @ 02259734 b804c1e1
    ldr      r1, [r4]                 @ 02259738 001094e5
    ldr      r0, [r1, #0xaa4]         @ 0225973C a40a91e5
    add      r1, r1, #0xa50           @ 02259740 a51e81e2
    bl       mi_cpu_copy8             @ 02259744 6dbaf6eb
    ldr      r0, [r4]                 @ 02259748 000094e5
    mov      r1, #0                   @ 0225974C 0010a0e3
    strb     r1, [r0, #0xa93]         @ 02259750 931ac0e5
    ldr      r0, [r4]                 @ 02259754 000094e5
    str      r1, [r0, #0x204]         @ 02259758 041280e5
    ldr      r0, [r4]                 @ 0225975C 000094e5
    add      r0, r0, #0x600           @ 02259760 060c80e2
    ldrh     r1, [r0, #0x48]          @ 02259764 b814d0e1
    add      r1, r1, #1               @ 02259768 011081e2
    strh     r1, [r0, #0x48]          @ 0225976C b814c0e1
    pop      {r4, pc}                 @ 02259770 1080bde8
    .word    0x02264068          @ 02259774

@ ======================================================================
@ format_02259778  [arm]  addr=0x02259778 size=0x48  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02259704, format_0225906C
@   - Called from 1 known site(s)
@ ======================================================================
format_02259778:
    .arm
    push     {r3, lr}                 @ 02259778 08402de9
    ldr      r0, [pc, #0x38]          @ 0225977C 38009fe5
    ldr      r0, [r0]                 @ 02259780 000090e5
    ldrb     r0, [r0, #0xa90]         @ 02259784 900ad0e5
    cmp      r0, #1                   @ 02259788 010050e3
    cmpne    r0, #0x1a                @ 0225978C 1a005013
    cmpne    r0, #0x1d                @ 02259790 1d005013
    movne    r0, #0                   @ 02259794 0000a013
    popne    {r3, pc}                 @ 02259798 0880bd18
    bl       sub_02259704             @ 0225979C d8ffffeb
    bl       format_0225906C          @ 022597A0 31feffeb
    ldr      r0, [pc, #0x10]          @ 022597A4 10009fe5
    mov      r2, #2                   @ 022597A8 0220a0e3
    ldr      r1, [r0]                 @ 022597AC 001090e5
    mov      r0, #1                   @ 022597B0 0100a0e3
    strb     r2, [r1, #0xa90]         @ 022597B4 902ac1e5
    pop      {r3, pc}                 @ 022597B8 0880bde8
    .word    0x02264068          @ 022597BC

@ ======================================================================
@ sub_022597C0  [arm]  addr=0x022597C0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02257C00
@   - Called from 0 known site(s)
@ ======================================================================
sub_022597C0:
    .arm
    push     {r3, lr}                 @ 022597C0 08402de9
    ldr      r0, [pc, #0x24]          @ 022597C4 24009fe5
    ldr      r1, [r0]                 @ 022597C8 001090e5
    ldrb     r0, [r1, #0xa90]         @ 022597CC 900ad1e5
    cmp      r0, #5                   @ 022597D0 050050e3
    movne    r0, #0                   @ 022597D4 0000a013
    popne    {r3, pc}                 @ 022597D8 0880bd18
    mov      r0, #6                   @ 022597DC 0600a0e3
    strb     r0, [r1, #0xa90]         @ 022597E0 900ac1e5
    bl       sub_02257C00             @ 022597E4 05f9ffeb
    mov      r0, #1                   @ 022597E8 0100a0e3
    pop      {r3, pc}                 @ 022597EC 0880bde8
    .word    0x02264068          @ 022597F0

@ ======================================================================
@ sub_022597F4  [arm]  addr=0x022597F4 size=0x334  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_022597F4:
    .arm
    push     {r3, r4, r5, lr}         @ 022597F4 38402de9
    ldr      r5, [pc, #0x320]         @ 022597F8 20539fe5
    mov      r4, #0                   @ 022597FC 0040a0e3
    ldr      r0, [r5]                 @ 02259800 000095e5
    ldrb     r1, [r0, #0xa90]         @ 02259804 901ad0e5
    cmp      r1, #0x22                @ 02259808 220051e3
    addls    pc, pc, r1, lsl #2       @ 0225980C 01f18f90
    pop      {r3, r4, r5, pc}         @ 02259810 3880bde8
    .word    0xE8BD8038          @ 02259814
    .word    0xEA000020          @ 02259818
    .word    0xEA00002B          @ 0225981C
    .word    0xEA00002C          @ 02259820
    .word    0xEA000030          @ 02259824
    .word    0xEA000034          @ 02259828
    .word    0xEA000033          @ 0225982C
    .word    0xEA000034          @ 02259830
    .word    0xEA000035          @ 02259834
    .word    0xEA000034          @ 02259838
    .word    0xEA000033          @ 0225983C
    .word    0xEA000034          @ 02259840
    .word    0xE8BD8038          @ 02259844
    .word    0xE8BD8038          @ 02259848
    .word    0xE8BD8038          @ 0225984C
    .word    0xE8BD8038          @ 02259850
    .word    0xEA000031          @ 02259854
    .word    0xEA000035          @ 02259858
    .word    0xEA00003B          @ 0225985C
    .word    0xEA000041          @ 02259860
    .word    0xE8BD8038          @ 02259864
    .word    0xEA00004C          @ 02259868
    .word    0xEA000052          @ 0225986C
    .word    0xE8BD8038          @ 02259870
    .word    0xEA00005D          @ 02259874
    .word    0xEA000063          @ 02259878
    .word    0xE8BD8038          @ 0225987C
    .word    0xEA00006E          @ 02259880
    .word    0xEA000074          @ 02259884
    .word    0xE8BD8038          @ 02259888
    .word    0xEA0000A1          @ 0225988C
    .word    0xE8BD8038          @ 02259890
    .word    0xEA00008B          @ 02259894
    .word    0xEA000091          @ 02259898
    .word    0xE8BD8038          @ 0225989C
    .word    0xE5D01AAC          @ 022598A0
    .word    0xE3510001          @ 022598A4
    .word    0x1A000002          @ 022598A8
    .word    0xE5C04AAC          @ 022598AC
    .word    0xEBFFFFB0          @ 022598B0
    .word    0xE8BD8038          @ 022598B4
    .word    0xE3510002          @ 022598B8
    .word    0x05C04AAC          @ 022598BC
    .word    0x05950000          @ 022598C0
    .word    0x03A01022          @ 022598C4
    .word    0x05C01A90          @ 022598C8
    .word    0xE8BD8038          @ 022598CC
    .word    0xEB0000A9          @ 022598D0
    .word    0xE8BD8038          @ 022598D4
    .word    0xEB0000D1          @ 022598D8
    .word    0xE5950000          @ 022598DC
    .word    0xE3A01004          @ 022598E0
    .word    0xE5C01A90          @ 022598E4
    .word    0xE8BD8038          @ 022598E8
    .word    0xE5901A98          @ 022598EC
    .word    0xE2811001          @ 022598F0
    .word    0xE5801A98          @ 022598F4
    .word    0xEB0000D2          @ 022598F8
    .word    0xE8BD8038          @ 022598FC
    .word    0xEB0000D0          @ 02259900
    .word    0xE8BD8038          @ 02259904
    .word    0xEB000130          @ 02259908
    .word    0xE8BD8038          @ 0225990C
    .word    0xEB000139          @ 02259910
    .word    0xE8BD8038          @ 02259914
    .word    0xEB00019C          @ 02259918
    .word    0xE8BD8038          @ 0225991C
    .word    0xE5804A9C          @ 02259920
    .word    0xE5950000          @ 02259924
    .word    0xE3A01011          @ 02259928
    .word    0xE5C01A90          @ 0225992C
    .word    0xE8BD8038          @ 02259930
    .word    0xE5902A9C          @ 02259934
    .word    0xE2821001          @ 02259938
    .word    0xE5801A9C          @ 0225993C
    .word    0xE352001E          @ 02259940
    .word    0x98BD8038          @ 02259944
    .word    0xEB000196          @ 02259948
    .word    0xE8BD8038          @ 0225994C
    .word    0xEBF6FACD          @ 02259950
    .word    0xE5950000          @ 02259954
    .word    0xE3A01016          @ 02259958
    .word    0xE5804A9C          @ 0225995C
    .word    0xE5950000          @ 02259960
    .word    0xE5C01A90          @ 02259964
    .word    0xE8BD8038          @ 02259968
    .word    0xE5902A9C          @ 0225996C
    .word    0xE2821001          @ 02259970
    .word    0xE5801A9C          @ 02259974
    .word    0xE352001E          @ 02259978
    .word    0x98BD8038          @ 0225997C
    .word    0xEBFFFCBF          @ 02259980
    .word    0xE3500001          @ 02259984
    .word    0x18BD8038          @ 02259988
    .word    0xEBFFFEDA          @ 0225998C
    .word    0xE5950000          @ 02259990
    .word    0xE3A01014          @ 02259994
    .word    0xE5C01A90          @ 02259998
    .word    0xE8BD8038          @ 0225999C
    .word    0xEBFFFE93          @ 022599A0
    .word    0xE5950000          @ 022599A4
    .word    0xE3A01016          @ 022599A8
    .word    0xE5804A9C          @ 022599AC
    .word    0xE5950000          @ 022599B0
    .word    0xE5C01A90          @ 022599B4
    .word    0xE8BD8038          @ 022599B8
    .word    0xE5902A9C          @ 022599BC
    .word    0xE2821001          @ 022599C0
    .word    0xE5801A9C          @ 022599C4
    .word    0xE352001E          @ 022599C8
    .word    0x98BD8038          @ 022599CC
    .word    0xEBFFFCAB          @ 022599D0
    .word    0xE3500001          @ 022599D4
    .word    0x18BD8038          @ 022599D8
    .word    0xEBFFFEC6          @ 022599DC
    .word    0xE5950000          @ 022599E0
    .word    0xE3A01017          @ 022599E4
    .word    0xE5C01A90          @ 022599E8
    .word    0xE8BD8038          @ 022599EC
    .word    0xEBFFFE7F          @ 022599F0
    .word    0xE5950000          @ 022599F4
    .word    0xE3A01019          @ 022599F8
    .word    0xE5804A9C          @ 022599FC
    .word    0xE5950000          @ 02259A00
    .word    0xE5C01A90          @ 02259A04
    .word    0xE8BD8038          @ 02259A08
    .word    0xE5902A9C          @ 02259A0C
    .word    0xE2821001          @ 02259A10
    .word    0xE5801A9C          @ 02259A14
    .word    0xE352001E          @ 02259A18
    .word    0x98BD8038          @ 02259A1C
    .word    0xEBFFFC97          @ 02259A20
    .word    0xE3500001          @ 02259A24
    .word    0x18BD8038          @ 02259A28
    .word    0xEBFFFEB2          @ 02259A2C
    .word    0xE5950000          @ 02259A30
    .word    0xE3A0101A          @ 02259A34
    .word    0xE5C01A90          @ 02259A38
    .word    0xE8BD8038          @ 02259A3C
    .word    0xEBFFFE6B          @ 02259A40
    .word    0xE5950000          @ 02259A44
    .word    0xE3A0101C          @ 02259A48
    .word    0xE5804A9C          @ 02259A4C
    .word    0xE5950000          @ 02259A50
    .word    0xE5C01A90          @ 02259A54
    .word    0xE8BD8038          @ 02259A58
    .word    0xE5902A9C          @ 02259A5C
    .word    0xE2821001          @ 02259A60
    .word    0xE5801A9C          @ 02259A64
    .word    0xE352001E          @ 02259A68
    .word    0x98BD8038          @ 02259A6C
    .word    0xEBFFFC83          @ 02259A70
    .word    0xE3500001          @ 02259A74
    .word    0x1A000004          @ 02259A78
    .word    0xEBFFFE9E          @ 02259A7C
    .word    0xE5950000          @ 02259A80
    .word    0xE3A0101D          @ 02259A84
    .word    0xE5C01A90          @ 02259A88
    .word    0xE8BD8038          @ 02259A8C
    .word    0xE5951000          @ 02259A90
    .word    0xE59F0088          @ 02259A94
    .word    0xE5913A9C          @ 02259A98
    .word    0xE3A0201E          @ 02259A9C
    .word    0xE0810093          @ 02259AA0
    .word    0xE1A01221          @ 02259AA4
    .word    0xE0810192          @ 02259AA8
    .word    0xE0431000          @ 02259AAC
    .word    0xE3510001          @ 02259AB0
    .word    0x18BD8038          @ 02259AB4
    .word    0xE3530037          @ 02259AB8
    .word    0x98BD8038          @ 02259ABC
    .word    0xEBFFFE4B          @ 02259AC0
    .word    0xE8BD8038          @ 02259AC4
    .word    0xEBFFFE49          @ 02259AC8
    .word    0xE5950000          @ 02259ACC
    .word    0xE3A01021          @ 02259AD0
    .word    0xE5804A9C          @ 02259AD4
    .word    0xE5950000          @ 02259AD8
    .word    0xE5C01A90          @ 02259ADC
    .word    0xE8BD8038          @ 02259AE0
    .word    0xE5902A9C          @ 02259AE4
    .word    0xE2821001          @ 02259AE8
    .word    0xE5801A9C          @ 02259AEC
    .word    0xE352001E          @ 02259AF0
    .word    0x98BD8038          @ 02259AF4
    .word    0xEBFFFC61          @ 02259AF8
    .word    0xE3500001          @ 02259AFC
    .word    0x18BD8038          @ 02259B00
    .word    0xEBFFFE7C          @ 02259B04
    .word    0xE5950000          @ 02259B08
    .word    0xE3A01022          @ 02259B0C
    .word    0xE5C01A90          @ 02259B10
    .word    0xE8BD8038          @ 02259B14
    .word    0xEBFFFE35          @ 02259B18
    .word    0xE8BD8038          @ 02259B1C
    .word    0x02264068          @ 02259B20
    .word    0x88888889          @ 02259B24

@ ======================================================================
@ sub_02259B28  [arm]  addr=0x02259B28 size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02259B28:
    .arm
    ldr      r2, [pc, #0x38]          @ 02259B28 38209fe5
    ldr      r3, [r2]                 @ 02259B2C 003092e5
    ldrb     r3, [r3, #0xa90]         @ 02259B30 903ad3e5
    strb     r3, [r0]                 @ 02259B34 0030c0e5
    ldr      r0, [r2]                 @ 02259B38 000092e5
    ldrb     r2, [r0, #0xa90]         @ 02259B3C 902ad0e5
    ldrb     r0, [r0, #0xa91]         @ 02259B40 910ad0e5
    cmp      r2, r0                   @ 02259B44 000052e1
    movne    r0, #1                   @ 02259B48 0100a013
    moveq    r0, #0                   @ 02259B4C 0000a003
    strb     r0, [r1]                 @ 02259B50 0000c1e5
    ldr      r0, [pc, #0xc]           @ 02259B54 0c009fe5
    ldr      r1, [r0]                 @ 02259B58 001090e5
    ldrb     r0, [r1, #0xa90]         @ 02259B5C 900ad1e5
    strb     r0, [r1, #0xa91]         @ 02259B60 910ac1e5
    bx       lr                       @ 02259B64 1eff2fe1
    .word    0x02264068          @ 02259B68
    .word    0xE59FC004          @ 02259B6C
    .word    0xE3A00001          @ 02259B70
    .word    0xE12FFF1C          @ 02259B74
    .word    0x020140E4          @ 02259B78

@ ======================================================================
@ sub_02259B7C  [arm]  addr=0x02259B7C size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02258C84
@   - Called from 0 known site(s)
@ ======================================================================
sub_02259B7C:
    .arm
    push     {r3, lr}                 @ 02259B7C 08402de9
    bl       sub_02258C84             @ 02259B80 3ffcffeb
    cmp      r0, #9                   @ 02259B84 090050e3
    addls    pc, pc, r0, lsl #2       @ 02259B88 00f18f90
    b        loc_02259C18             @ 02259B8C 210000ea
    .word    0xEA000016          @ 02259B90
    .word    0xEA000007          @ 02259B94
    .word    0xEA00001E          @ 02259B98
    .word    0xE8BD8008          @ 02259B9C
    .word    0xEA00001C          @ 02259BA0
    .word    0xEA00001B          @ 02259BA4
    .word    0xEA00001A          @ 02259BA8
    .word    0xEA000003          @ 02259BAC
    .word    0xEA000018          @ 02259BB0
    .word    0xEA000015          @ 02259BB4
    .word    0xEBFFFC36          @ 02259BB8
    .word    0xE8BD8008          @ 02259BBC
    .word    0xEBFFFCD3          @ 02259BC0
    .word    0xE59F2054          @ 02259BC4
    .word    0xE3A0C000          @ 02259BC8
    .word    0xE5921000          @ 02259BCC
    .word    0xE3A03003          @ 02259BD0
    .word    0xE2811C06          @ 02259BD4
    .word    0xE1C104BA          @ 02259BD8
    .word    0xE5920000          @ 02259BDC
    .word    0xE580CA98          @ 02259BE0
    .word    0xE5920000          @ 02259BE4
    .word    0xE5C03A90          @ 02259BE8
    .word    0xE8BD8008          @ 02259BEC
    .word    0xE59F0028          @ 02259BF0
    .word    0xE3A03000          @ 02259BF4
    .word    0xE5902000          @ 02259BF8
    .word    0xE3A01003          @ 02259BFC
    .word    0xE5823A98          @ 02259C00
    .word    0xE5900000          @ 02259C04
    .word    0xE5C01A90          @ 02259C08
    .word    0xE8BD8008          @ 02259C0C
    .word    0xEBFFFDF0          @ 02259C10
    .word    0xE8BD8008          @ 02259C14
loc_02259C18:
    bl       cache_mpu_020076A4       @ 02259C18 a1b6f6eb
    pop      {r3, pc}                 @ 02259C1C 0880bde8
    .word    0x02264068          @ 02259C20
    .word    0xE59F0014          @ 02259C24
    .word    0xE59FC014          @ 02259C28
    .word    0xE5902000          @ 02259C2C
    .word    0xE2820C06          @ 02259C30
    .word    0xE1D014B8          @ 02259C34
    .word    0xE5920AC8          @ 02259C38
    .word    0xE12FFF1C          @ 02259C3C
    .word    0x02264068          @ 02259C40
    .word    0x02257774          @ 02259C44 | func pointer -> sub_02257774

@ ======================================================================
@ sub_02259C48  [arm]  addr=0x02259C48 size=0x188  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022581B4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02259C48:
    .arm
    push     {r3, r4, r5, lr}         @ 02259C48 38402de9
    ldr      r4, [pc, #0x178]         @ 02259C4C 78419fe5
    bl       sub_022581B4             @ 02259C50 57f9ffeb
    cmp      r0, #7                   @ 02259C54 070050e3
    addls    pc, pc, r0, lsl #2       @ 02259C58 00f18f90
    pop      {r3, r4, r5, pc}         @ 02259C5C 3880bde8
    .word    0xEA000047          @ 02259C60
    .word    0xEA000005          @ 02259C64
    .word    0xEA00000B          @ 02259C68
    .word    0xEA000029          @ 02259C6C
    .word    0xE8BD8038          @ 02259C70
    .word    0xEA000039          @ 02259C74
    .word    0xE8BD8038          @ 02259C78
    .word    0xEA00003B          @ 02259C7C
    .word    0xE5942000          @ 02259C80
    .word    0xE2820C06          @ 02259C84
    .word    0xE1D014BA          @ 02259C88
    .word    0xE2820FAD          @ 02259C8C
    .word    0xE2800B02          @ 02259C90
    .word    0xEBFFF6FB          @ 02259C94
    .word    0xE8BD8038          @ 02259C98
    .word    0xE3A05002          @ 02259C9C
    .word    0xE1A00005          @ 02259CA0
    .word    0xEBFFF947          @ 02259CA4
    .word    0xE3500000          @ 02259CA8
    .word    0x15940000          @ 02259CAC
    .word    0x13A01005          @ 02259CB0
    .word    0x15C01A90          @ 02259CB4
    .word    0x18BD8038          @ 02259CB8
    .word    0xE3A00003          @ 02259CBC
    .word    0xEBFFF940          @ 02259CC0
    .word    0xE3500000          @ 02259CC4
    .word    0x1A000003          @ 02259CC8
    .word    0xE3A00004          @ 02259CCC
    .word    0xEBFFF93C          @ 02259CD0
    .word    0xE3500000          @ 02259CD4
    .word    0x0A000003          @ 02259CD8
    .word    0xE5940000          @ 02259CDC
    .word    0xE3A01006          @ 02259CE0
    .word    0xE5C01A90          @ 02259CE4
    .word    0xE8BD8038          @ 02259CE8
    .word    0xE5940000          @ 02259CEC
    .word    0xE5D00A90          @ 02259CF0
    .word    0xE3500005          @ 02259CF4
    .word    0x18BD8038          @ 02259CF8
    .word    0xE1A00005          @ 02259CFC
    .word    0xEBFFF930          @ 02259D00
    .word    0xE3500000          @ 02259D04
    .word    0x05940000          @ 02259D08
    .word    0x03A0100D          @ 02259D0C
    .word    0x05C01A90          @ 02259D10
    .word    0xE8BD8038          @ 02259D14
    .word    0xEBFFF7F0          @ 02259D18
    .word    0xE3500000          @ 02259D1C
    .word    0x0A000001          @ 02259D20
    .word    0xEBFFF807          @ 02259D24
    .word    0xE8BD8038          @ 02259D28
    .word    0xE5940000          @ 02259D2C
    .word    0xE5D00A90          @ 02259D30
    .word    0xE28000FA          @ 02259D34
    .word    0xE20000FF          @ 02259D38
    .word    0xE3500001          @ 02259D3C
    .word    0x88BD8038          @ 02259D40
    .word    0xE3A00003          @ 02259D44
    .word    0xEBFFF91E          @ 02259D48
    .word    0xE3500000          @ 02259D4C
    .word    0x05940000          @ 02259D50
    .word    0x03A01012          @ 02259D54
    .word    0x05C01A90          @ 02259D58
    .word    0xE8BD8038          @ 02259D5C
    .word    0xE5940000          @ 02259D60
    .word    0xE3A01007          @ 02259D64
    .word    0xE5C01A90          @ 02259D68
    .word    0xE8BD8038          @ 02259D6C
    .word    0xEBFFF832          @ 02259D70
    .word    0xE5940000          @ 02259D74
    .word    0xE3A01001          @ 02259D78
    .word    0xE5C01A90          @ 02259D7C
    .word    0xE8BD8038          @ 02259D80
    .word    0xEBFFFBBE          @ 02259D84
    .word    0xE3500000          @ 02259D88
    .word    0x0A000006          @ 02259D8C
    .word    0xE3500001          @ 02259D90
    .word    0x0A000002          @ 02259D94
    .word    0xE3500003          @ 02259D98
    .word    0x08BD8038          @ 02259D9C
    .word    0xEA000005          @ 02259DA0
    .word    0xEBFFFDD4          @ 02259DA4
    .word    0xE8BD8038          @ 02259DA8
    .word    0xE5940000          @ 02259DAC
    .word    0xE3A0101F          @ 02259DB0
    .word    0xE5C01A90          @ 02259DB4
    .word    0xE8BD8038          @ 02259DB8
    .word    0xE5940000          @ 02259DBC
    .word    0xE3A0101F          @ 02259DC0
    .word    0xE5C01A90          @ 02259DC4
    .word    0xE8BD8038          @ 02259DC8
    .word    0x02264068          @ 02259DCC

@ ======================================================================
@ sub_02259DD0  [arm]  addr=0x02259DD0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A014, sub_022592FC
@   - Called from 0 known site(s)
@ ======================================================================
sub_02259DD0:
    .arm
    push     {r3, lr}                 @ 02259DD0 08402de9
    bl       sub_0225A014             @ 02259DD4 8e0000eb
    ldr      r0, [pc, #0x14]          @ 02259DD8 14009fe5 | func pointer
    bl       sub_022592FC             @ 02259DDC 46fdffeb
    ldr      r0, [pc, #0x10]          @ 02259DE0 10009fe5
    mov      r1, #8                   @ 02259DE4 0810a0e3
    ldr      r0, [r0]                 @ 02259DE8 000090e5
    strb     r1, [r0, #0xa90]         @ 02259DEC 901ac0e5
    pop      {r3, pc}                 @ 02259DF0 0880bde8
    .word    0x02259FD8          @ 02259DF4 | func pointer -> sub_02259FD8
    .word    0x02264068          @ 02259DF8

@ ======================================================================
@ sub_02259DFC  [arm]  addr=0x02259DFC size=0x1AC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02258C84
@   - Called from 0 known site(s)
@ ======================================================================
sub_02259DFC:
    .arm
    push     {r4, lr}                 @ 02259DFC 10402de9
    bl       sub_02258C84             @ 02259E00 9ffbffeb
    cmp      r0, #6                   @ 02259E04 060050e3
    addls    pc, pc, r0, lsl #2       @ 02259E08 00f18f90
    pop      {r4, pc}                 @ 02259E0C 1080bde8
    .word    0xE8BD8010          @ 02259E10
    .word    0xEA000004          @ 02259E14
    .word    0xE8BD8010          @ 02259E18
    .word    0xE8BD8010          @ 02259E1C
    .word    0xEA00000C          @ 02259E20
    .word    0xEA00000B          @ 02259E24
    .word    0xEA00000A          @ 02259E28
    .word    0xE59F1158          @ 02259E2C
    .word    0xE3A00004          @ 02259E30
    .word    0xE5911000          @ 02259E34
    .word    0xE2811C06          @ 02259E38
    .word    0xE1D134B8          @ 02259E3C
    .word    0xE1D124BA          @ 02259E40
    .word    0xE2831001          @ 02259E44
    .word    0xE1A01801          @ 02259E48
    .word    0xE1A01821          @ 02259E4C
    .word    0xEBFFFCD2          @ 02259E50
    .word    0xE8BD8010          @ 02259E54
    .word    0xE59F412C          @ 02259E58
    .word    0xE3A00000          @ 02259E5C
    .word    0xE5942000          @ 02259E60
    .word    0xE2821C02          @ 02259E64
    .word    0xE1D110B0          @ 02259E68
    .word    0xE592CAA4          @ 02259E6C
    .word    0xE1A03FA1          @ 02259E70
    .word    0xE0632E01          @ 02259E74
    .word    0xE0832E62          @ 02259E78
    .word    0xE08C2302          @ 02259E7C
    .word    0xEB000074          @ 02259E80
    .word    0xEB0000C6          @ 02259E84
    .word    0xE5941000          @ 02259E88
    .word    0xE5D10A90          @ 02259E8C
    .word    0xE350001B          @ 02259E90
    .word    0x08BD8010          @ 02259E94
    .word    0xE5910204          @ 02259E98
    .word    0xE3500E1E          @ 02259E9C
    .word    0x83A0001B          @ 02259EA0
    .word    0x85C10A90          @ 02259EA4
    .word    0x88BD8010          @ 02259EA8
    .word    0xEB0000F5          @ 02259EAC
    .word    0xE3500010          @ 02259EB0
    .word    0x0A000002          @ 02259EB4
    .word    0xEB0000F2          @ 02259EB8
    .word    0xE3500020          @ 02259EBC
    .word    0x1A000005          @ 02259EC0
    .word    0xEB0000EF          @ 02259EC4
    .word    0xE59F00BC          @ 02259EC8
    .word    0xE3A0100A          @ 02259ECC
    .word    0xE5900000          @ 02259ED0
    .word    0xE5C01A90          @ 02259ED4
    .word    0xE8BD8010          @ 02259ED8
    .word    0xEB0000E9          @ 02259EDC
    .word    0xE3500040          @ 02259EE0
    .word    0x05940000          @ 02259EE4
    .word    0x03A0100B          @ 02259EE8
    .word    0x05C01A90          @ 02259EEC
    .word    0x08BD8010          @ 02259EF0
    .word    0xEB0000E3          @ 02259EF4
    .word    0xE35000FF          @ 02259EF8
    .word    0x05940000          @ 02259EFC
    .word    0x03A0101B          @ 02259F00
    .word    0x05C01A90          @ 02259F04
    .word    0x08BD8010          @ 02259F08
    .word    0xEB0000DD          @ 02259F0C
    .word    0xE3500050          @ 02259F10
    .word    0x05940000          @ 02259F14
    .word    0x03A01015          @ 02259F18
    .word    0x05C01A90          @ 02259F1C
    .word    0x08BD8010          @ 02259F20
    .word    0xEB0000D7          @ 02259F24
    .word    0xE3500060          @ 02259F28
    .word    0x05940000          @ 02259F2C
    .word    0x03A01018          @ 02259F30
    .word    0x05C01A90          @ 02259F34
    .word    0x08BD8010          @ 02259F38
    .word    0xEB0000D1          @ 02259F3C
    .word    0xE3500070          @ 02259F40
    .word    0x05940000          @ 02259F44
    .word    0x03A0101B          @ 02259F48
    .word    0x05C01A90          @ 02259F4C
    .word    0x08BD8010          @ 02259F50
    .word    0xEB0000CB          @ 02259F54
    .word    0xE3500000          @ 02259F58
    .word    0x05940000          @ 02259F5C
    .word    0x03A01008          @ 02259F60
    .word    0x05C01A90          @ 02259F64
    .word    0x08BD8010          @ 02259F68
    .word    0xEB0000C5          @ 02259F6C
    .word    0xE35000BD          @ 02259F70
    .word    0xE5940000          @ 02259F74
    .word    0x03A01009          @ 02259F78
    .word    0x05C01A90          @ 02259F7C
    .word    0x13A0101F          @ 02259F80
    .word    0x15C01A90          @ 02259F84
    .word    0xE8BD8010          @ 02259F88
    .word    0x02264068          @ 02259F8C
    .word    0xE59F000C          @ 02259F90
    .word    0xE3A0100C          @ 02259F94
    .word    0xE5900000          @ 02259F98
    .word    0xE5C01A90          @ 02259F9C
    .word    0xE12FFF1E          @ 02259FA0
    .word    0x02264068          @ 02259FA4

@ ======================================================================
@ format_02259FA8  [arm]  addr=0x02259FA8 size=0x30  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02258C84, format_022594FC
@   - Called from 0 known site(s)
@ ======================================================================
format_02259FA8:
    .arm
    push     {r3, lr}                 @ 02259FA8 08402de9
    bl       sub_02258C84             @ 02259FAC 34fbffeb
    cmp      r0, #1                   @ 02259FB0 010050e3
    movne    r0, #0                   @ 02259FB4 0000a013
    popne    {r3, pc}                 @ 02259FB8 0880bd18
    bl       format_022594FC          @ 02259FBC 4efdffeb
    ldr      r1, [pc, #0xc]           @ 02259FC0 0c109fe5
    mov      r0, #1                   @ 02259FC4 0100a0e3
    ldr      r1, [r1]                 @ 02259FC8 001091e5
    strb     r0, [r1, #0xa90]         @ 02259FCC 900ac1e5
    pop      {r3, pc}                 @ 02259FD0 0880bde8
    .word    0x02264068          @ 02259FD4

@ ======================================================================
@ sub_02259FD8  [arm]  addr=0x02259FD8 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02258318, sub_022582E8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02259FD8:
    .arm
    push     {r4, lr}                 @ 02259FD8 10402de9
    add      r0, r0, #0xa             @ 02259FDC 0a0080e2
    bl       sub_02258318             @ 02259FE0 ccf8ffeb
    movs     r4, r0                   @ 02259FE4 0040b0e1
    moveq    r0, #0                   @ 02259FE8 0000a003
    popeq    {r4, pc}                 @ 02259FEC 1080bd08
    bl       sub_022582E8             @ 02259FF0 bcf8ffeb
    ldr      r1, [pc, #0x14]          @ 02259FF4 14109fe5
    sub      r2, r4, #1               @ 02259FF8 012044e2
    ldr      r1, [r1]                 @ 02259FFC 001091e5
    add      r1, r1, r2, lsl #2       @ 0225A000 021181e0
    str      r0, [r1, #0xaa0]         @ 0225A004 a00a81e5
    mov      r0, #1                   @ 0225A008 0100a0e3
    pop      {r4, pc}                 @ 0225A00C 1080bde8
    .word    0x02264068          @ 0225A010

@ ======================================================================
@ sub_0225A014  [arm]  addr=0x0225A014 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225A014:
    .arm
    push     {r4, r5, r6, lr}         @ 0225A014 70402de9
    ldr      r4, [pc, #0x34]          @ 0225A018 34409fe5
    mov      r6, #0                   @ 0225A01C 0060a0e3
    ldr      r0, [r4]                 @ 0225A020 000094e5
    mov      r5, #0x100               @ 0225A024 015ca0e3
    mov      r1, r6                   @ 0225A028 0610a0e1
    mov      r2, r5                   @ 0225A02C 0520a0e1
    add      r0, r0, #0x100           @ 0225A030 010c80e2
    bl       mi_cpu_fill8             @ 0225A034 d3b7f6eb
    ldr      r0, [r4]                 @ 0225A038 000094e5
    mov      r1, r6                   @ 0225A03C 0610a0e1
    mov      r2, r5                   @ 0225A040 0520a0e1
    bl       mi_cpu_fill8             @ 0225A044 cfb7f6eb
    ldr      r0, [r4]                 @ 0225A048 000094e5
    str      r0, [r0, #0xab0]         @ 0225A04C b00a80e5
    pop      {r4, r5, r6, pc}         @ 0225A050 7080bde8
    .word    0x02264068          @ 0225A054

@ ======================================================================
@ wifi_net_0225A058  [arm]  addr=0x0225A058 size=0xF4  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02258C84, DWCi_MOV_WH_StepDataSharing, sub_02258C70
@   - Called from 0 known site(s)
@ ======================================================================
wifi_net_0225A058:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0225A058 f8432de9
    ldr      r3, [pc, #0x13c]         @ 0225A05C 3c319fe5
    ldr      r5, [r3]                 @ 0225A060 005093e5
    ldrb     r4, [r5, #0xa93]         @ 0225A064 934ad5e5
    cmp      r4, #1                   @ 0225A068 010054e3
    bne      loc_0225A0A0             @ 0225A06C 0b00001a
    ldr      r4, [r5, #0xab0]         @ 0225A070 b04a95e5
    strh     r0, [r4]                 @ 0225A074 b000c4e1
    ldr      r4, [r3]                 @ 0225A078 004093e5
    mov      r0, r2                   @ 0225A07C 0200a0e1
    ldr      r4, [r4, #0xab0]         @ 0225A080 b04a94e5
    mov      r2, #0x40                @ 0225A084 4020a0e3
    strh     r1, [r4, #2]             @ 0225A088 b210c4e1
    ldr      r1, [r3]                 @ 0225A08C 001093e5
    ldr      r1, [r1, #0xab0]         @ 0225A090 b01a91e5
    add      r1, r1, #4               @ 0225A094 041081e2
    bl       mi_cpu_copy8             @ 0225A098 18b8f6eb
    b        loc_0225A0CC             @ 0225A09C 0a0000ea
loc_0225A0A0:
    ldr      r0, [r5, #0x204]         @ 0225A0A0 040295e5
    mov      r1, #0xbc                @ 0225A0A4 bc10a0e3
    add      r0, r0, #1               @ 0225A0A8 010080e2
    str      r0, [r5, #0x204]         @ 0225A0AC 040285e5
    ldr      r0, [r3]                 @ 0225A0B0 000093e5
    ldr      r0, [r0, #0xab0]         @ 0225A0B4 b00a90e5
    strh     r1, [r0]                 @ 0225A0B8 b010c0e1
    ldr      r0, [r3]                 @ 0225A0BC 000093e5
    ldrb     r1, [r0, #0xa92]         @ 0225A0C0 921ad0e5
    ldr      r0, [r0, #0xab0]         @ 0225A0C4 b00a90e5
    strb     r1, [r0, #4]             @ 0225A0C8 0410c0e5
loc_0225A0CC:
    bl       sub_02258C84             @ 0225A0CC ecfaffeb
    cmp      r0, #5                   @ 0225A0D0 050050e3
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0225A0D4 f883bd18
    ldr      r4, [pc, #0xc0]          @ 0225A0D8 c0409fe5
    ldr      r0, [r4]                 @ 0225A0DC 000094e5
    bl       DWCi_MOV_WH_StepDataSharing @ 0225A0E0 94fcffeb
    ldr      r1, [r4]                 @ 0225A0E4 001094e5
    cmp      r0, #0                   @ 0225A0E8 000050e3
    ldreq    r0, [r1, #0x204]         @ 0225A0EC 04029105
    addeq    r0, r0, #4               @ 0225A0F0 04008002
    streq    r0, [r1, #0x204]         @ 0225A0F4 04028105
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0225A0F8 f883bd08
    ldrb     r0, [r1, #0xa93]         @ 0225A0FC 930ad1e5
    cmp      r0, #0                   @ 0225A100 000050e3
    ldreq    r0, [r1, #0x204]         @ 0225A104 04029105
    addeq    r0, r0, #1               @ 0225A108 01008002
    streq    r0, [r1, #0x204]         @ 0225A10C 04028105
    beq      loc_0225A134             @ 0225A110 0700000a
    mov      r0, #0                   @ 0225A114 0000a0e3
    str      r0, [r1, #0x204]         @ 0225A118 040281e5
    bl       sub_02258C70             @ 0225A11C d3faffeb
    cmp      r0, #3                   @ 0225A120 030050e3
    ldrne    r0, [r4]                 @ 0225A124 00009415
    movne    r1, #0x1b                @ 0225A128 1b10a013
    strbne   r1, [r0, #0xa90]         @ 0225A12C 901ac015
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0225A130 f883bd18
loc_0225A134:
    mov      r7, #0                   @ 0225A134 0070a0e3
    mov      r6, #0x44                @ 0225A138 4460a0e3
    ldr      sb, [pc, #0x5c]          @ 0225A13C 5c909fe5
    mov      r4, r7                   @ 0225A140 0740a0e1
    mov      r5, #1                   @ 0225A144 0150a0e3
    mov      r8, r6                   @ 0225A148 0680a0e1

@ ======================================================================
@ sub_0225A14C  [arm]  addr=0x0225A14C size=0x58  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02259310, sub_0225A14C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A14C:
    .arm
    mov      r0, r7                   @ 0225A14C 0700a0e1
    bl       sub_02259310             @ 0225A150 6efcffeb
    cmp      r0, #0                   @ 0225A154 000050e3
    ldreq    r0, [sb]                 @ 0225A158 00009905
    addeq    r0, r0, r7, lsl #2       @ 0225A15C 07018000
    streq    r4, [r0, #0x208]         @ 0225A160 08428005
    beq      loc_0225A188             @ 0225A164 0700000a
    ldr      r1, [sb]                 @ 0225A168 001099e5
    mov      r2, r6                   @ 0225A16C 0620a0e1
    add      r1, r1, #0x100           @ 0225A170 011c81e2
    mla      r1, r7, r8, r1           @ 0225A174 971821e0
    bl       mi_cpu_copy8             @ 0225A178 e0b7f6eb
    ldr      r0, [sb]                 @ 0225A17C 000099e5
    add      r0, r0, r7, lsl #2       @ 0225A180 070180e0
    str      r5, [r0, #0x208]         @ 0225A184 085280e5
loc_0225A188:
    add      r0, r7, #1               @ 0225A188 010087e2
    lsl      r0, r0, #0x10            @ 0225A18C 0008a0e1
    lsr      r7, r0, #0x10            @ 0225A190 2078a0e1
    cmp      r7, #2                   @ 0225A194 020057e3
    blo      sub_0225A14C             @ 0225A198 ebffff3a
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0225A19C f883bde8
    .word    0x02264068          @ 0225A1A0

@ ======================================================================
@ sub_0225A1A4  [arm]  addr=0x0225A1A4 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225A1A4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0225A1A4 f0412de9
    mov      ip, #0                   @ 0225A1A8 00c0a0e3
    ldr      r4, [pc, #0xd0]          @ 0225A1AC d0409fe5
    mov      r0, #1                   @ 0225A1B0 0100a0e3
    mov      r5, ip                   @ 0225A1B4 0c50a0e1
    mov      r1, #0xbc                @ 0225A1B8 bc10a0e3
    mov      r2, ip                   @ 0225A1BC 0c20a0e1
    mov      lr, #0x44                @ 0225A1C0 44e0a0e3

@ ======================================================================
@ sub_0225A1C4  [arm]  addr=0x0225A1C4 size=0xDC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225A1C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A1C4:
    .arm
    ldr      r3, [r4]                 @ 0225A1C4 003094e5
    add      r6, r3, ip, lsl #2       @ 0225A1C8 0c6183e0
    ldr      r6, [r6, #0x208]         @ 0225A1CC 086296e5
    cmp      r6, #0                   @ 0225A1D0 000056e3
    beq      loc_0225A274             @ 0225A1D4 2600000a
    mul      r7, ip, lr               @ 0225A1D8 9c0e07e0
    cmp      ip, #1                   @ 0225A1DC 01005ce3
    add      r8, r3, #0x100           @ 0225A1E0 018c83e2
    bne      loc_0225A274             @ 0225A1E4 2200001a
    ldrb     r6, [r3, #0xa93]         @ 0225A1E8 936ad3e5
    cmp      r6, #1                   @ 0225A1EC 010056e3
    bne      loc_0225A244             @ 0225A1F0 1300001a
    ldrh     r6, [r8, r7]             @ 0225A1F4 b76098e1
    cmp      r6, #0x10                @ 0225A1F8 100056e3
    popne    {r4, r5, r6, r7, r8, pc} @ 0225A1FC f081bd18
    ldr      r6, [r3, #0xa94]         @ 0225A200 946a93e5
    add      r6, r6, #1               @ 0225A204 016086e2
    str      r6, [r3, #0xa94]         @ 0225A208 946a83e5
    ldr      r6, [r4]                 @ 0225A20C 006094e5
    ldr      r3, [r6, #0xa94]         @ 0225A210 943a96e5
    tst      r3, #1                   @ 0225A214 010013e3
    bne      loc_0225A274             @ 0225A218 1500001a
    add      r3, r6, #0x200           @ 0225A21C 023c86e2
    ldrh     r6, [r3]                 @ 0225A220 b060d3e1
    add      r6, r6, #1               @ 0225A224 016086e2
    strh     r6, [r3]                 @ 0225A228 b060c3e1
    ldr      r3, [r4]                 @ 0225A22C 003094e5
    add      r3, r3, #0x200           @ 0225A230 023c83e2
    ldrh     r6, [r3]                 @ 0225A234 b060d3e1
    cmp      r6, #0x24                @ 0225A238 240056e3
    strhhs   r2, [r3]                 @ 0225A23C b020c321
    b        loc_0225A274             @ 0225A240 0b0000ea
loc_0225A244:
    add      r3, r3, #0x200           @ 0225A244 023c83e2
    strh     r1, [r3, #2]             @ 0225A248 b210c3e1
    ldrh     r3, [r8, r7]             @ 0225A24C b73098e1
    cmp      r3, #0xbd                @ 0225A250 bd0053e3
    bne      loc_0225A274             @ 0225A254 0600001a
    ldr      r3, [r4]                 @ 0225A258 003094e5
    strb     r0, [r3, #0xa93]         @ 0225A25C 930ac3e5
    ldr      r3, [r4]                 @ 0225A260 003094e5
    add      r3, r3, #0x200           @ 0225A264 023c83e2
    strh     r5, [r3]                 @ 0225A268 b050c3e1
    ldr      r3, [r4]                 @ 0225A26C 003094e5
    str      r5, [r3, #0xa94]         @ 0225A270 945a83e5
loc_0225A274:
    add      ip, ip, #1               @ 0225A274 01c08ce2
    cmp      ip, #0x10                @ 0225A278 10005ce3
    blt      sub_0225A1C4             @ 0225A27C d0ffffba
    pop      {r4, r5, r6, r7, r8, pc} @ 0225A280 f081bde8
    .word    0x02264068          @ 0225A284
    .word    0xE59F000C          @ 0225A288
    .word    0xE5900000          @ 0225A28C
    .word    0xE2800C01          @ 0225A290
    .word    0xE1D004B4          @ 0225A294
    .word    0xE12FFF1E          @ 0225A298
    .word    0x02264068          @ 0225A29C

@ ======================================================================
@ dwc_utility_load  [arm]  addr=0x0225A2A0 size=0x1B4  category=wifi_net
@   - References strings: "rom:/dwc/utility.bin" | "%s:/"
@   - Calls: sub_0225BE48, sub_0225AE44
@   - Called from 1 known site(s)
@ ======================================================================
dwc_utility_load:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225A2A0 f8402de9
    sub      sp, sp, #0xe8            @ 0225A2A4 e8d04de2
    mov      r0, #0xe8                @ 0225A2A8 e800a0e3
    mov      r1, #4                   @ 0225A2AC 0410a0e3
    bl       sub_0225BE48             @ 0225A2B0 e40600eb
    ldr      r1, [pc, #0x178]         @ 0225A2B4 78119fe5
    add      r4, sp, #0xa0            @ 0225A2B8 a0408de2
    str      r0, [r1]                 @ 0225A2BC 000081e5
    mov      r0, r4                   @ 0225A2C0 0400a0e1
    bl       sub_0200B2EC             @ 0225A2C4 08c4f6eb
    ldr      r1, [pc, #0x168]         @ 0225A2C8 68119fe5 | string "rom:/dwc/utility.bin"
    mov      r0, r4                   @ 0225A2CC 0400a0e1
    bl       #0x200b67c               @ 0225A2D0 e9c4f6eb
    cmp      r0, #0                   @ 0225A2D4 000050e3
    bne      loc_0225A2E0             @ 0225A2D8 0000001a
    bl       cache_mpu_020076A4       @ 0225A2DC f0b4f6eb
loc_0225A2E0:
    bl       sub_02004EC4             @ 0225A2E0 f7aaf6eb
    ldr      r5, [pc, #0x148]         @ 0225A2E4 48519fe5
    add      r7, sp, #0xa0            @ 0225A2E8 a0708de2
    ldr      r1, [r5]                 @ 0225A2EC 001095e5
    strh     r0, [r1, #0xe4]          @ 0225A2F0 b40ec1e1
    mov      r0, r7                   @ 0225A2F4 0700a0e1
    bl       thunk_0200D180           @ 0225A2F8 a0cbf6eb
    mov      r6, #8                   @ 0225A2FC 0860a0e3
    mov      r4, r0                   @ 0225A300 0040a0e1
    add      r1, sp, #0x18            @ 0225A304 18108de2
    mov      r0, r7                   @ 0225A308 0700a0e1
    mov      r2, r6                   @ 0225A30C 0620a0e1
    bl       sub_0200B5B0             @ 0225A310 a6c4f6eb
    add      r1, sp, #0x10            @ 0225A314 10108de2
    mov      r2, r6                   @ 0225A318 0620a0e1
    mov      r0, r7                   @ 0225A31C 0700a0e1
    bl       sub_0200B5B0             @ 0225A320 a2c4f6eb
    mov      r0, r7                   @ 0225A324 0700a0e1
    bl       sub_0200B4C0             @ 0225A328 64c4f6eb
    ldr      r0, [r5]                 @ 0225A32C 000095e5
    add      r0, r0, #0x88            @ 0225A330 880080e2
    bl       sub_0200ACFC             @ 0225A334 70c2f6eb
    ldr      r0, [r5]                 @ 0225A338 000095e5
    ldr      r1, [pc, #0xf8]          @ 0225A33C f8109fe5 | ptr 0x0226047C
    add      r0, r0, #0x88            @ 0225A340 880080e2
    mov      r2, #3                   @ 0225A344 0320a0e3
    bl       sub_0200AD20             @ 0225A348 74c2f6eb
    cmp      r0, #0                   @ 0225A34C 000050e3
    bne      loc_0225A358             @ 0225A350 0000001a
    bl       cache_mpu_020076A4       @ 0225A354 d2b4f6eb
loc_0225A358:
    ldr      r5, [pc, #0xd4]          @ 0225A358 d4509fe5
    ldr      r1, [pc, #0xdc]          @ 0225A35C dc109fe5 | func pointer
    ldr      r0, [r5]                 @ 0225A360 000095e5
    ldr      r2, [pc, #0xd8]          @ 0225A364 d8209fe5
    add      r0, r0, #0x88            @ 0225A368 880080e2
    bl       sub_0200CF6C             @ 0225A36C fecaf6eb
    ldr      r0, [sp, #0x18]          @ 0225A370 18009de5
    ldr      r1, [pc, #0xcc]          @ 0225A374 cc109fe5 | func pointer
    str      r0, [sp]                 @ 0225A378 00008de5
    ldr      r2, [sp, #0x1c]          @ 0225A37C 1c209de5
    ldr      r0, [pc, #0xc4]          @ 0225A380 c4009fe5 | ptr 0x0225A594
    str      r2, [sp, #4]             @ 0225A384 04208de5
    str      r1, [sp, #8]             @ 0225A388 08108de5
    str      r0, [sp, #0xc]           @ 0225A38C 0c008de5
    ldr      r0, [r5]                 @ 0225A390 000095e5
    ldr      r2, [sp, #0x10]          @ 0225A394 10209de5
    ldr      r3, [sp, #0x14]          @ 0225A398 14309de5
    mov      r1, r4                   @ 0225A39C 0410a0e1
    add      r0, r0, #0x88            @ 0225A3A0 880080e2
    bl       power_0200CE74           @ 0225A3A4 b2caf6eb
    cmp      r0, #0                   @ 0225A3A8 000050e3
    bne      loc_0225A3B4             @ 0225A3AC 0000001a
    bl       cache_mpu_020076A4       @ 0225A3B0 bbb4f6eb
loc_0225A3B4:
    ldr      r4, [pc, #0x78]          @ 0225A3B4 78409fe5
    mov      r1, #0                   @ 0225A3B8 0010a0e3
    ldr      r0, [r4]                 @ 0225A3BC 000094e5
    mov      r2, r1                   @ 0225A3C0 0120a0e1
    add      r0, r0, #0x88            @ 0225A3C4 880080e2
    bl       sub_0200CF8C             @ 0225A3C8 efcaf6eb
    mov      r5, #4                   @ 0225A3CC 0450a0e3
    mov      r1, r5                   @ 0225A3D0 0510a0e1
    mov      r6, r0                   @ 0225A3D4 0060a0e1
    bl       sub_0225BE48             @ 0225A3D8 9a0600eb
    ldr      r1, [r4]                 @ 0225A3DC 001094e5
    mov      r2, r6                   @ 0225A3E0 0620a0e1
    str      r0, [r1]                 @ 0225A3E4 000081e5
    ldr      r0, [r4]                 @ 0225A3E8 000094e5
    ldr      r1, [r0], #0x88          @ 0225A3EC 881090e4
    bl       sub_0200CF8C             @ 0225A3F0 e5caf6eb
    ldr      r0, [r4]                 @ 0225A3F4 000094e5
    mov      r2, r5                   @ 0225A3F8 0520a0e1
    add      r1, r0, #4               @ 0225A3FC 041080e2
    mov      r0, #0x20                @ 0225A400 2000a0e3
    bl       sub_0225AE44             @ 0225A404 8e0200eb
    ldr      r1, [r4]                 @ 0225A408 001094e5
    add      r4, sp, #0x20            @ 0225A40C 20408de2
    str      r0, [r1, #0x84]          @ 0225A410 840081e5
    ldr      r1, [pc, #0x34]          @ 0225A414 34109fe5 | string "%s:/"
    ldr      r2, [pc, #0x1c]          @ 0225A418 1c209fe5 | ptr 0x0226047C
    mov      r0, r4                   @ 0225A41C 0400a0e1
    bl       sub_02004F4C             @ 0225A420 c9aaf6eb
    mov      r0, r4                   @ 0225A424 0400a0e1
    bl       #0x200b698               @ 0225A428 9ac4f6eb
    add      sp, sp, #0xe8            @ 0225A42C e8d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0225A430 f880bde8
    .word    0x0226406C          @ 0225A434
    .word    0x022619C8          @ 0225A438 | ptr to string "rom:/dwc/utility.bin"
    .word    0x0226047C          @ 0225A43C
    .word    0x0225A4C8          @ 0225A440 | func pointer -> sub_0225A4C8
    .word    0x00000602          @ 0225A444
    .word    0x0225A530          @ 0225A448 | func pointer -> sub_0225A530
    .word    0x0225A594          @ 0225A44C
    .word    0x022619E0          @ 0225A450 | ptr to string "%s:/"

@ ======================================================================
@ filesys_0225A454  [arm]  addr=0x0225A454 size=0x74  category=filesys
@   - References strings: "rom:/"
@   - Calls: sub_0225BE6C
@   - Called from 1 known site(s)
@ ======================================================================
filesys_0225A454:
    .arm
    push     {r3, r4, r5, lr}         @ 0225A454 38402de9
    ldr      r0, [pc, #0x5c]          @ 0225A458 5c009fe5 | string "rom:/"
    bl       #0x200b698               @ 0225A45C 8dc4f6eb
    ldr      r4, [pc, #0x58]          @ 0225A460 58409fe5
    ldr      r0, [r4]                 @ 0225A464 000094e5
    add      r0, r0, #0x88            @ 0225A468 880080e2
    bl       sub_0200D0CC             @ 0225A46C 16cbf6eb
    ldr      r0, [r4]                 @ 0225A470 000094e5
    add      r0, r0, #0x88            @ 0225A474 880080e2
    bl       #0x200cee0               @ 0225A478 98caf6eb
    ldr      r0, [r4]                 @ 0225A47C 000094e5
    add      r0, r0, #0x88            @ 0225A480 880080e2
    bl       cache_mpu_0200AE20       @ 0225A484 65c2f6eb
    ldr      r0, [r4]                 @ 0225A488 000094e5
    ldrh     r0, [r0, #0xe4]          @ 0225A48C b40ed0e1
    bl       sub_02004F1C             @ 0225A490 a1aaf6eb
    ldr      r0, [r4]                 @ 0225A494 000094e5
    mov      r5, #0                   @ 0225A498 0050a0e3
    strh     r5, [r0, #0xe4]          @ 0225A49C b45ec0e1
    ldr      r0, [r4]                 @ 0225A4A0 000094e5
    bl       sub_0225BE6C             @ 0225A4A4 700600eb
    ldr      r1, [r4]                 @ 0225A4A8 001094e5
    ldr      r0, [pc, #0x10]          @ 0225A4AC 10009fe5
    str      r5, [r1]                 @ 0225A4B0 005081e5
    bl       sub_0225BE6C             @ 0225A4B4 6c0600eb
    pop      {r3, r4, r5, pc}         @ 0225A4B8 3880bde8
    .word    0x022619E8          @ 0225A4BC | ptr to string "rom:/"
    .word    0x0226406C          @ 0225A4C0
    .word    0x0226406C          @ 0225A4C4

@ ======================================================================
@ sub_0225A4C8  [arm]  addr=0x0225A4C8 size=0x68  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225A4C8:
    .arm
    push     {r3, lr}                 @ 0225A4C8 08402de9
    cmp      r1, #1                   @ 0225A4CC 010051e3
    beq      loc_0225A518             @ 0225A4D0 1000000a
    cmp      r1, #9                   @ 0225A4D4 090051e3
    beq      loc_0225A4E8             @ 0225A4D8 0200000a
    cmp      r1, #0xa                 @ 0225A4DC 0a0051e3
    beq      loc_0225A500             @ 0225A4E0 0600000a
    b        loc_0225A520             @ 0225A4E4 0d0000ea
loc_0225A4E8:
    ldr      r0, [pc, #0x38]          @ 0225A4E8 38009fe5
    ldr      r0, [r0]                 @ 0225A4EC 000090e5
    ldrh     r0, [r0, #0xe4]          @ 0225A4F0 b40ed0e1
    bl       sub_0200FC3C             @ 0225A4F4 d0d5f6eb
    mov      r0, #0                   @ 0225A4F8 0000a0e3
    pop      {r3, pc}                 @ 0225A4FC 0880bde8
loc_0225A500:
    ldr      r0, [pc, #0x20]          @ 0225A500 20009fe5
    ldr      r0, [r0]                 @ 0225A504 000090e5
    ldrh     r0, [r0, #0xe4]          @ 0225A508 b40ed0e1
    bl       cache_mpu_0200FCAC       @ 0225A50C e6d5f6eb
    mov      r0, #0                   @ 0225A510 0000a0e3
    pop      {r3, pc}                 @ 0225A514 0880bde8
loc_0225A518:
    mov      r0, #4                   @ 0225A518 0400a0e3
    pop      {r3, pc}                 @ 0225A51C 0880bde8
loc_0225A520:
    ldr      r0, [pc, #4]             @ 0225A520 04009fe5
    pop      {r3, pc}                 @ 0225A524 0880bde8
    .word    0x0226406C          @ 0225A528
    .word    0x00000102          @ 0225A52C

@ ======================================================================
@ sub_0225A530  [arm]  addr=0x0225A530 size=0x6C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225A530:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0225A530 f0402de9
    sub      sp, sp, #0xc             @ 0225A534 0cd04de2
    mov      r7, r0                   @ 0225A538 0070a0e1
    mov      r6, r1                   @ 0225A53C 0160a0e1
    mov      r5, r2                   @ 0225A540 0250a0e1
    mov      r4, r3                   @ 0225A544 0340a0e1
    bl       #0x200d150               @ 0225A548 00cbf6eb
    ldr      r1, [pc, #0x2c]          @ 0225A54C 2c109fe5 | ptr 0x0225A584
    mov      lr, r0                   @ 0225A550 00e0a0e1
    mov      ip, #1                   @ 0225A554 01c0a0e3
    str      r1, [sp]                 @ 0225A558 00108de5
    mov      r2, r6                   @ 0225A55C 0620a0e1
    mov      r3, r4                   @ 0225A560 0430a0e1
    sub      r0, ip, #2               @ 0225A564 02004ce2
    add      r1, r5, lr               @ 0225A568 0e1085e0
    stmib    sp, {r7, ip}             @ 0225A56C 80108de9
    bl       sub_02010F08             @ 0225A570 64daf6eb
    mov      r0, #0x100               @ 0225A574 010ca0e3
    add      sp, sp, #0xc             @ 0225A578 0cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 0225A57C f080bde8
    .word    0x0225A584          @ 0225A580
    .word    0xE59FC004          @ 0225A584
    .word    0xE3A01000          @ 0225A588
    .word    0xE12FFF1C          @ 0225A58C
    .word    0x0200B0D0          @ 0225A590
    .word    0xE3A00001          @ 0225A594
    .word    0xE12FFF1E          @ 0225A598

@ ======================================================================
@ sub_0225A59C  [arm]  addr=0x0225A59C size=0x100  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AEF8, sub_0225A6D0, sub_0225BE48, sub_0225BE6C
@   - Called from 14 known site(s)
@ ======================================================================
sub_0225A59C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 0225A59C f8412de9
    sub      sp, sp, #0x4c            @ 0225A5A0 4cd04de2
    ldr      r3, [pc, #0xe8]          @ 0225A5A4 e8309fe5
    mov      r6, r0                   @ 0225A5A8 0060a0e1
    ldr      r0, [r3]                 @ 0225A5AC 000093e5
    mov      r5, r1                   @ 0225A5B0 0150a0e1
    ldr      r0, [r0, #0x84]          @ 0225A5B4 840090e5
    mov      r4, r2                   @ 0225A5B8 0240a0e1
    bl       sub_0225AEF8             @ 0225A5BC 4d0200eb
    add      r7, sp, #4               @ 0225A5C0 04708de2
    mov      r0, r7                   @ 0225A5C4 0700a0e1
    bl       sub_0200B2EC             @ 0225A5C8 47c3f6eb
    mov      r0, r7                   @ 0225A5CC 0700a0e1
    mov      r1, r6                   @ 0225A5D0 0610a0e1
    bl       #0x200b67c               @ 0225A5D4 28c4f6eb
    cmp      r0, #0                   @ 0225A5D8 000050e3
    bne      loc_0225A5E4             @ 0225A5DC 0000001a
    bl       cache_mpu_020076A4       @ 0225A5E0 2fb4f6eb
loc_0225A5E4:
    add      r0, sp, #4               @ 0225A5E4 04008de2
    bl       thunk_0200B68C           @ 0225A5E8 27c4f6eb
    mov      r7, #2                   @ 0225A5EC 0270a0e3
    mov      r8, r0                   @ 0225A5F0 0080a0e1
    cmp      r5, #0                   @ 0225A5F4 000055e3
    ldr      r1, [pc, #0x98]          @ 0225A5F8 98109fe5 | ptr 0x022619F0
    mov      r0, r6                   @ 0225A5FC 0600a0e1
    mov      r2, r7                   @ 0225A600 0720a0e1
    strne    r8, [r5]                 @ 0225A604 00808515
    bl       sub_0225A6D0             @ 0225A608 300000eb
    cmp      r0, #0                   @ 0225A60C 000050e3
    sub      r7, r7, #6               @ 0225A610 067047e2
    moveq    r7, r4                   @ 0225A614 0470a001
    mov      r0, r8                   @ 0225A618 0800a0e1
    mov      r1, r7                   @ 0225A61C 0710a0e1
    bl       sub_0225BE48             @ 0225A620 080600eb
    mov      r1, r0                   @ 0225A624 0010a0e1
    add      r6, sp, #4               @ 0225A628 04608de2
    mov      r2, r8                   @ 0225A62C 0820a0e1
    mov      r0, r6                   @ 0225A630 0600a0e1
    str      r1, [sp]                 @ 0225A634 00108de5
    bl       sub_0200B5B0             @ 0225A638 dcc3f6eb
    mov      r0, r6                   @ 0225A63C 0600a0e1
    bl       sub_0200B4C0             @ 0225A640 9ec3f6eb
    cmp      r7, #0                   @ 0225A644 000057e3
    ldrgt    r0, [sp]                 @ 0225A648 00009dc5
    addgt    sp, sp, #0x4c            @ 0225A64C 4cd08dc2
    popgt    {r3, r4, r5, r6, r7, r8, pc} @ 0225A650 f881bdc8
    ldr      r0, [sp]                 @ 0225A654 00009de5
    cmp      r5, #0                   @ 0225A658 000055e3
    ldr      r0, [r0]                 @ 0225A65C 000090e5
    mov      r1, r4                   @ 0225A660 0410a0e1
    lsr      r0, r0, #8               @ 0225A664 2004a0e1
    strne    r0, [r5]                 @ 0225A668 00008515
    bl       sub_0225BE48             @ 0225A66C f50500eb
    mov      r4, r0                   @ 0225A670 0040a0e1
    ldr      r0, [sp]                 @ 0225A674 00009de5
    mov      r1, r4                   @ 0225A678 0410a0e1
    bl       sub_0200886C             @ 0225A67C 7ab8f6eb
    add      r0, sp, #0               @ 0225A680 00008de2
    bl       sub_0225BE6C             @ 0225A684 f80500eb
    mov      r0, r4                   @ 0225A688 0400a0e1
    add      sp, sp, #0x4c            @ 0225A68C 4cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0225A690 f881bde8
    .word    0x0226406C          @ 0225A694
    .word    0x022619F0          @ 0225A698

@ ======================================================================
@ sub_0225A69C  [arm]  addr=0x0225A69C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 13 known site(s)
@ ======================================================================
sub_0225A69C:
    .arm
    push     {r0, r1, r2, r3}         @ 0225A69C 0f002de9

@ ======================================================================
@ sub_0225A6A0  [arm]  addr=0x0225A6A0 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE6C, sub_0225AEA0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225A6A0:
    .arm
    push     {r3, lr}                 @ 0225A6A0 08402de9
    add      r0, sp, #8               @ 0225A6A4 08008de2
    bl       sub_0225BE6C             @ 0225A6A8 ef0500eb
    ldr      r0, [pc, #0x18]          @ 0225A6AC 18009fe5
    ldr      r1, [sp, #8]             @ 0225A6B0 08109de5
    ldr      r0, [r0]                 @ 0225A6B4 000090e5
    ldr      r0, [r0, #0x84]          @ 0225A6B8 840090e5
    bl       sub_0225AEA0             @ 0225A6BC f70100eb
    pop      {r3, lr}                 @ 0225A6C0 0840bde8
    add      sp, sp, #0x10            @ 0225A6C4 10d08de2
    bx       lr                       @ 0225A6C8 1eff2fe1
    .word    0x0226406C          @ 0225A6CC

@ ======================================================================
@ sub_0225A6D0  [arm]  addr=0x0225A6D0 size=0x58  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A6D0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225A6D0 f8402de9
    mov      r6, r1                   @ 0225A6D4 0160a0e1
    mov      r7, r0                   @ 0225A6D8 0070a0e1
    mov      r5, r2                   @ 0225A6DC 0250a0e1
    bl       strlen                   @ 0225A6E0 c410f7eb
    mov      r4, r0                   @ 0225A6E4 0040a0e1
    mov      r0, r6                   @ 0225A6E8 0600a0e1
    bl       strlen                   @ 0225A6EC c110f7eb
    cmp      r4, r5                   @ 0225A6F0 050054e1
    cmpge    r0, r5                   @ 0225A6F4 050050a1
    movlt    r0, #0                   @ 0225A6F8 0000a0b3
    poplt    {r3, r4, r5, r6, r7, pc} @ 0225A6FC f880bdb8
    sub      r1, r0, r5               @ 0225A700 051040e0
    sub      r3, r4, r5               @ 0225A704 053044e0
    mov      r2, r5                   @ 0225A708 0520a0e1
    add      r0, r7, r3               @ 0225A70C 030087e0
    add      r1, r6, r1               @ 0225A710 011086e0
    bl       strlen_0201C66C          @ 0225A714 d407f7eb
    cmp      r0, #0                   @ 0225A718 000050e3
    moveq    r0, #1                   @ 0225A71C 0100a003
    movne    r0, #0                   @ 0225A720 0000a013
    pop      {r3, r4, r5, r6, r7, pc} @ 0225A724 f880bde8

@ ======================================================================
@ sub_0225A728  [arm]  addr=0x0225A728 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE48
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A728:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225A728 f84f2de9
    mov      r0, #0x450               @ 0225A72C 450ea0e3
    mov      r1, #4                   @ 0225A730 0410a0e3
    bl       sub_0225BE48             @ 0225A734 c30500eb
    ldr      r5, [pc, #0xb8]          @ 0225A738 b8509fe5
    mov      sb, #0                   @ 0225A73C 0090a0e3
    str      r0, [r5]                 @ 0225A740 000085e5
    mov      r8, #0x20                @ 0225A744 2080a0e3
    mov      r7, #0x10                @ 0225A748 1070a0e3
    mov      r6, #0x40                @ 0225A74C 4060a0e3
    mov      fp, #0x7f                @ 0225A750 7fb0a0e3
    mov      r4, #0x228               @ 0225A754 8a4fa0e3

@ ======================================================================
@ sub_0225A758  [arm]  addr=0x0225A758 size=0xA4  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225AE44, sub_0225C778, sub_0225C9B8, thunk_0225C838, thunk_0225C828, sub_0225A758
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A758:
    .arm
    mul      sl, sb, r4               @ 0225A758 99040ae0
    ldr      r1, [r5]                 @ 0225A75C 001095e5
    mov      r0, r8                   @ 0225A760 0800a0e1
    mov      r2, r7                   @ 0225A764 0720a0e1
    add      r1, r1, sl               @ 0225A768 0a1081e0
    bl       sub_0225AE44             @ 0225A76C b40100eb
    ldr      r1, [r5]                 @ 0225A770 001095e5
    add      r1, r1, sl               @ 0225A774 0a1081e0
    str      r0, [r1, #0x224]         @ 0225A778 240281e5
    bl       sub_0225C778             @ 0225A77C fd0700eb
    ldr      r2, [r5]                 @ 0225A780 002095e5
    mov      r1, r6                   @ 0225A784 0610a0e1
    add      r2, r2, sl               @ 0225A788 0a2082e0
    str      r0, [r2, #0x220]         @ 0225A78C 200282e5
    mov      r0, sb                   @ 0225A790 0900a0e1
    bl       sub_0225C9B8             @ 0225A794 870800eb
    ldr      r2, [r5]                 @ 0225A798 002095e5
    mov      r1, fp                   @ 0225A79C 0b10a0e1
    add      r2, r2, sl               @ 0225A7A0 0a2082e0
    str      r0, [r2, #0x208]         @ 0225A7A4 080282e5
    mov      r0, sb                   @ 0225A7A8 0900a0e1
    bl       sub_0225C9B8             @ 0225A7AC 810800eb
    add      r1, r0, #8               @ 0225A7B0 081080e2
    ldr      r0, [r5]                 @ 0225A7B4 000095e5
    add      r0, r0, sl               @ 0225A7B8 0a0080e0
    str      r1, [r0, #0x218]         @ 0225A7BC 181280e5
    ldr      r0, [r5]                 @ 0225A7C0 000095e5
    add      r1, r0, sl               @ 0225A7C4 0a1080e0
    ldr      r0, [r1, #0x220]         @ 0225A7C8 200291e5
    add      r1, r1, #0x200           @ 0225A7CC 021c81e2
    bl       thunk_0225C838           @ 0225A7D0 180800eb
    ldr      r0, [r5]                 @ 0225A7D4 000095e5
    add      r1, r0, sl               @ 0225A7D8 0a1080e0
    ldr      r0, [r1, #0x220]         @ 0225A7DC 200291e5
    add      r1, r1, #0x210           @ 0225A7E0 211e81e2
    bl       thunk_0225C828           @ 0225A7E4 0f0800eb
    add      sb, sb, #1               @ 0225A7E8 019089e2
    cmp      sb, #2                   @ 0225A7EC 020059e3
    blt      sub_0225A758             @ 0225A7F0 d8ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225A7F4 f88fbde8
    .word    0x02264070          @ 0225A7F8

@ ======================================================================
@ sub_0225A7FC  [arm]  addr=0x0225A7FC size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A7FC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225A7FC f8402de9
    ldr      r5, [pc, #0x40]          @ 0225A800 40509fe5
    mov      r6, #0                   @ 0225A804 0060a0e3
    mov      r4, #0x228               @ 0225A808 8a4fa0e3

@ ======================================================================
@ sub_0225A80C  [arm]  addr=0x0225A80C size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225C7A4, sub_0225AE84, sub_0225A80C, sub_0225BE6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A80C:
    .arm
    mul      r7, r6, r4               @ 0225A80C 960407e0
    ldr      r0, [r5]                 @ 0225A810 000095e5
    add      r0, r0, r7               @ 0225A814 070080e0
    ldr      r0, [r0, #0x220]         @ 0225A818 200290e5
    bl       sub_0225C7A4             @ 0225A81C e00700eb
    ldr      r0, [r5]                 @ 0225A820 000095e5
    add      r0, r0, r7               @ 0225A824 070080e0
    ldr      r0, [r0, #0x224]         @ 0225A828 240290e5
    bl       sub_0225AE84             @ 0225A82C 940100eb
    add      r6, r6, #1               @ 0225A830 016086e2
    cmp      r6, #2                   @ 0225A834 020056e3
    blt      sub_0225A80C             @ 0225A838 f3ffffba
    ldr      r0, [pc, #8]             @ 0225A83C 08009fe5
    bl       sub_0225BE6C             @ 0225A840 890500eb
    pop      {r3, r4, r5, r6, r7, pc} @ 0225A844 f880bde8
    .word    0x02264070          @ 0225A848
    .word    0x02264070          @ 0225A84C

@ ======================================================================
@ sub_0225A850  [arm]  addr=0x0225A850 size=0x104  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0225AEF8, sub_0225C7F8, sub_0225A954
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225A850:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225A850 f84f2de9
    mov      sl, r0                   @ 0225A854 00a0a0e1
    mov      fp, #0x228               @ 0225A858 8abfa0e3
    mul      r7, sl, fp               @ 0225A85C 9a0b07e0
    ldr      r4, [pc, #0x128]         @ 0225A860 28419fe5
    mov      sb, r1                   @ 0225A864 0190a0e1
    ldr      r0, [r4]                 @ 0225A868 000094e5
    mov      r8, r2                   @ 0225A86C 0280a0e1
    add      r0, r0, r7               @ 0225A870 070080e0
    ldr      r0, [r0, #0x224]         @ 0225A874 240290e5
    bl       sub_0225AEF8             @ 0225A878 9e0100eb
    mov      r5, r0                   @ 0225A87C 0050a0e1
    mov      r0, #1                   @ 0225A880 0100a0e3
    bl       irq_02004AB0             @ 0225A884 89a8f6eb
    ldr      r1, [r4]                 @ 0225A888 001094e5
    mov      r6, r0                   @ 0225A88C 0060a0e1
    mla      r0, sl, fp, r1           @ 0225A890 9a1b20e0
    cmp      r8, #0                   @ 0225A894 000058e3
    beq      loc_0225A908             @ 0225A898 1a00000a
    add      r4, r0, #0x200           @ 0225A89C 024c80e2
    add      r0, r0, #0x210           @ 0225A8A0 210e80e2
    cmp      r4, r0                   @ 0225A8A4 000054e1
    beq      loc_0225A8EC             @ 0225A8A8 0f00000a
    add      r0, r1, r7               @ 0225A8AC 070081e0
    add      r1, r0, #0x210           @ 0225A8B0 211e80e2
loc_0225A8B4:
    ldrb     r3, [r4, #0xc]           @ 0225A8B4 0c30d4e5
    ldmib    r4, {r0, r8}             @ 0225A8B8 010194e9
    add      r8, r8, r3, lsl #3       @ 0225A8BC 838188e0
    ldr      r2, [r0, #8]             @ 0225A8C0 082090e5
    add      r3, r8, sb, lsl #3       @ 0225A8C4 893188e0
    cmp      r3, r2                   @ 0225A8C8 020053e1
    bhi      loc_0225A8E0             @ 0225A8CC 0300008a
    mov      r1, r5                   @ 0225A8D0 0510a0e1
    str      r8, [r5, #8]             @ 0225A8D4 088085e5
    bl       sub_0225C7F8             @ 0225A8D8 c60700eb
    b        loc_0225A8EC             @ 0225A8DC 020000ea
loc_0225A8E0:
    mov      r4, r0                   @ 0225A8E0 0040a0e1
    cmp      r0, r1                   @ 0225A8E4 010050e1
    bne      loc_0225A8B4             @ 0225A8E8 f1ffff1a
loc_0225A8EC:
    ldr      r0, [pc, #0x9c]          @ 0225A8EC 9c009fe5
    ldr      r0, [r0]                 @ 0225A8F0 000090e5
    add      r0, r0, r7               @ 0225A8F4 070080e0
    add      r0, r0, #0x210           @ 0225A8F8 210e80e2
    cmp      r4, r0                   @ 0225A8FC 000054e1
    bne      loc_0225A97C             @ 0225A900 1d00001a
    b        loc_0225A978             @ 0225A904 1b0000ea
loc_0225A908:
    add      r4, r0, #0x210           @ 0225A908 214e80e2
    add      r0, r0, #0x200           @ 0225A90C 020c80e2
    cmp      r4, r0                   @ 0225A910 000054e1
    beq      loc_0225A960             @ 0225A914 1100000a
    add      r0, r1, r7               @ 0225A918 070081e0
    add      r0, r0, #0x200           @ 0225A91C 020c80e2
loc_0225A920:
    ldr      r8, [r4]                 @ 0225A920 008094e5
    ldr      r3, [r4, #8]             @ 0225A924 083094e5
    ldrb     r1, [r8, #0xc]           @ 0225A928 0c10d8e5
    ldr      r2, [r8, #8]             @ 0225A92C 082098e5
    sub      r3, r3, sb, lsl #3       @ 0225A930 893143e0
    add      r1, r2, r1, lsl #3       @ 0225A934 811182e0
    cmp      r3, r1                   @ 0225A938 010053e1
    blo      sub_0225A954             @ 0225A93C 0400003a
    mov      r0, r4                   @ 0225A940 0400a0e1
    mov      r1, r5                   @ 0225A944 0510a0e1
    str      r3, [r5, #8]             @ 0225A948 083085e5
    bl       sub_0225C7F8             @ 0225A94C a90700eb
    b        loc_0225A960             @ 0225A950 020000ea

@ ======================================================================
@ sub_0225A954  [arm]  addr=0x0225A954 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A954:
    .arm
    mov      r4, r8                   @ 0225A954 0840a0e1
    cmp      r8, r0                   @ 0225A958 000058e1
    bne      loc_0225A920             @ 0225A95C efffff1a
loc_0225A960:
    ldr      r0, [pc, #0x28]          @ 0225A960 28009fe5
    ldr      r0, [r0]                 @ 0225A964 000090e5
    add      r0, r0, r7               @ 0225A968 070080e0
    add      r0, r0, #0x200           @ 0225A96C 020c80e2
    cmp      r4, r0                   @ 0225A970 000054e1
    bne      loc_0225A97C             @ 0225A974 0000001a
loc_0225A978:
    bl       cache_mpu_020076A4       @ 0225A978 49b3f6eb
loc_0225A97C:
    mov      r0, r6                   @ 0225A97C 0600a0e1
    bl       irq_02004A80             @ 0225A980 3ea8f6eb
    mov      r0, r5                   @ 0225A984 0500a0e1
    strb     sb, [r5, #0xc]           @ 0225A988 0c90c5e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225A98C f88fbde8
    .word    0x02264070          @ 0225A990

@ ======================================================================
@ sub_0225A994  [arm]  addr=0x0225A994 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A9D8
@   - Called from 15 known site(s)
@ ======================================================================
sub_0225A994:
    .arm
    push     {r3, r4, r5, lr}         @ 0225A994 38402de9
    mov      r5, r0                   @ 0225A998 0050a0e1
    ldrb     r0, [r5, #0xc]           @ 0225A99C 0c00d5e5
    mov      r4, #0                   @ 0225A9A0 0040a0e3
    mov      r3, r4                   @ 0225A9A4 0430a0e1
    cmp      r0, #0                   @ 0225A9A8 000050e3
    ldr      r2, [r5, #8]             @ 0225A9AC 082095e5
    ble      sub_0225A9D8             @ 0225A9B0 080000da
    ldr      r0, [pc, #0x50]          @ 0225A9B4 50009fe5

@ ======================================================================
@ sub_0225A9B8  [arm]  addr=0x0225A9B8 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A9B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A9B8:
    .arm
    ldr      r1, [r2]                 @ 0225A9B8 001092e5
    add      r3, r3, #1               @ 0225A9BC 013083e2
    and      r1, r1, r0               @ 0225A9C0 001001e0
    orr      r1, r1, #0x200           @ 0225A9C4 021c81e3
    str      r1, [r2], #8             @ 0225A9C8 081082e4
    ldrb     r1, [r5, #0xc]           @ 0225A9CC 0c10d5e5
    cmp      r3, r1                   @ 0225A9D0 010053e1
    blt      sub_0225A9B8             @ 0225A9D4 f7ffffba

@ ======================================================================
@ sub_0225A9D8  [arm]  addr=0x0225A9D8 size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225C7C0, sub_0225AEA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A9D8:
    .arm
    mov      r0, r5                   @ 0225A9D8 0500a0e1
    bl       sub_0225C7C0             @ 0225A9DC 770700eb
    ldr      r0, [pc, #0x28]          @ 0225A9E0 28009fe5
    ldr      r1, [r0]                 @ 0225A9E4 001090e5
    add      r0, r1, #0x228           @ 0225A9E8 8a0f81e2
    cmp      r5, r0                   @ 0225A9EC 000055e1
    movhs    r4, #1                   @ 0225A9F0 0140a023
    mov      r0, #0x228               @ 0225A9F4 8a0fa0e3
    mla      r0, r4, r0, r1           @ 0225A9F8 941020e0
    ldr      r0, [r0, #0x224]         @ 0225A9FC 240290e5
    mov      r1, r5                   @ 0225AA00 0510a0e1
    bl       sub_0225AEA0             @ 0225AA04 250100eb
    pop      {r3, r4, r5, pc}         @ 0225AA08 3880bde8
    .word    0xC1FFFCFF          @ 0225AA0C
    .word    0x02264070          @ 0225AA10

@ ======================================================================
@ thunk_0225AA14  [arm]  addr=0x0225AA14 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 12 known site(s)
@ ======================================================================
thunk_0225AA14:
    .arm
    ldr      r0, [r0, #8]             @ 0225AA14 080090e5
    add      r0, r0, r1, lsl #3       @ 0225AA18 810180e0
    bx       lr                       @ 0225AA1C 1eff2fe1

@ ======================================================================
@ thunk_0225AA20  [arm]  addr=0x0225AA20 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0225AA20:
    .arm
    ldrb     r0, [r0, #0xc]           @ 0225AA20 0c00d0e5
    bx       lr                       @ 0225AA24 1eff2fe1

@ ======================================================================
@ sub_0225AA28  [arm]  addr=0x0225AA28 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AA74
@   - Called from 8 known site(s)
@ ======================================================================
sub_0225AA28:
    .arm
    push     {r4, lr}                 @ 0225AA28 10402de9
    cmp      r1, #0                   @ 0225AA2C 000051e3
    ldr      ip, [r0, #8]             @ 0225AA30 08c090e5
    blt      sub_0225AA74             @ 0225AA34 0e0000ba
    cmp      r2, #0x100               @ 0225AA38 010c52e3
    cmpne    r2, #0x300               @ 0225AA3C 030c5213
    ldr      r0, [pc, #0x80]          @ 0225AA40 80009fe5
    beq      loc_0225AA5C             @ 0225AA44 0400000a
    ldr      r3, [ip, r1, lsl #3]     @ 0225AA48 81319ce7
    and      r0, r3, r0               @ 0225AA4C 000003e0
    orr      r0, r0, r2               @ 0225AA50 020080e1
    str      r0, [ip, r1, lsl #3]     @ 0225AA54 81018ce7
    pop      {r4, pc}                 @ 0225AA58 1080bde8
loc_0225AA5C:
    ldr      r4, [ip, r1, lsl #3]     @ 0225AA5C 81419ce7
    and      r0, r4, r0               @ 0225AA60 000004e0
    orr      r0, r0, r2               @ 0225AA64 020080e1
    orr      r0, r0, r3, lsl #25      @ 0225AA68 830c80e1
    str      r0, [ip, r1, lsl #3]     @ 0225AA6C 81018ce7
    pop      {r4, pc}                 @ 0225AA70 1080bde8

@ ======================================================================
@ sub_0225AA74  [arm]  addr=0x0225AA74 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AA74:
    .arm
    ldrb     r4, [r0, #0xc]           @ 0225AA74 0c40d0e5
    mov      r1, #0                   @ 0225AA78 0010a0e3
    cmp      r4, #0                   @ 0225AA7C 000054e3
    pople    {r4, pc}                 @ 0225AA80 1080bdd8
    ldr      lr, [pc, #0x3c]          @ 0225AA84 3ce09fe5

@ ======================================================================
@ sub_0225AA88  [arm]  addr=0x0225AA88 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AA88
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AA88:
    .arm
    cmp      r2, #0x100               @ 0225AA88 010c52e3
    cmpne    r2, #0x300               @ 0225AA8C 030c5213
    ldrne    r4, [ip, r1, lsl #3]     @ 0225AA90 81419c17
    andne    r4, r4, lr               @ 0225AA94 0e400410
    orrne    r4, r4, r2               @ 0225AA98 02408411
    strne    r4, [ip, r1, lsl #3]     @ 0225AA9C 81418c17
    ldreq    r4, [ip, r1, lsl #3]     @ 0225AAA0 81419c07
    andeq    r4, r4, lr               @ 0225AAA4 0e400400
    orreq    r4, r4, r2               @ 0225AAA8 02408401
    orreq    r4, r4, r3, lsl #25      @ 0225AAAC 834c8401
    streq    r4, [ip, r1, lsl #3]     @ 0225AAB0 81418c07
    ldrb     r4, [r0, #0xc]           @ 0225AAB4 0c40d0e5
    add      r1, r1, #1               @ 0225AAB8 011081e2
    cmp      r1, r4                   @ 0225AABC 040051e1
    blt      sub_0225AA88             @ 0225AAC0 f0ffffba
    pop      {r4, pc}                 @ 0225AAC4 1080bde8
    .word    0xC1FFFCFF          @ 0225AAC8

@ ======================================================================
@ sub_0225AACC  [arm]  addr=0x0225AACC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AB04
@   - Called from 6 known site(s)
@ ======================================================================
sub_0225AACC:
    .arm
    push     {r4, lr}                 @ 0225AACC 10402de9
    cmp      r1, #0                   @ 0225AAD0 000051e3
    ldr      ip, [r0, #8]             @ 0225AAD4 08c090e5
    blt      sub_0225AB04             @ 0225AAD8 090000ba
    ldr      r0, [ip, r1, lsl #3]     @ 0225AADC 81019ce7
    add      lr, ip, r1, lsl #3       @ 0225AAE0 81e18ce0
    bic      r0, r0, #0xc00           @ 0225AAE4 030bc0e3
    orr      r0, r0, r2, lsl #10      @ 0225AAE8 020580e1
    str      r0, [ip, r1, lsl #3]     @ 0225AAEC 81018ce7
    ldrh     r0, [lr, #4]             @ 0225AAF0 b400dee1
    bic      r0, r0, #0xf000          @ 0225AAF4 0f0ac0e3
    orr      r0, r0, r3, lsl #12      @ 0225AAF8 030680e1
    strh     r0, [lr, #4]             @ 0225AAFC b400cee1
    pop      {r4, pc}                 @ 0225AB00 1080bde8

@ ======================================================================
@ sub_0225AB04  [arm]  addr=0x0225AB04 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AB04:
    .arm
    ldrb     r1, [r0, #0xc]           @ 0225AB04 0c10d0e5
    mov      r4, #0                   @ 0225AB08 0040a0e3
    cmp      r1, #0                   @ 0225AB0C 000051e3
    pople    {r4, pc}                 @ 0225AB10 1080bdd8

@ ======================================================================
@ sub_0225AB14  [arm]  addr=0x0225AB14 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AB14
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AB14:
    .arm
    ldr      r1, [ip, r4, lsl #3]     @ 0225AB14 84119ce7
    add      lr, ip, r4, lsl #3       @ 0225AB18 84e18ce0
    bic      r1, r1, #0xc00           @ 0225AB1C 031bc1e3
    orr      r1, r1, r2, lsl #10      @ 0225AB20 021581e1
    str      r1, [ip, r4, lsl #3]     @ 0225AB24 84118ce7
    ldrh     r1, [lr, #4]             @ 0225AB28 b410dee1
    add      r4, r4, #1               @ 0225AB2C 014084e2
    bic      r1, r1, #0xf000          @ 0225AB30 0f1ac1e3
    orr      r1, r1, r3, lsl #12      @ 0225AB34 031681e1
    strh     r1, [lr, #4]             @ 0225AB38 b410cee1
    ldrb     r1, [r0, #0xc]           @ 0225AB3C 0c10d0e5
    cmp      r4, r1                   @ 0225AB40 010054e1
    blt      sub_0225AB14             @ 0225AB44 f2ffffba
    pop      {r4, pc}                 @ 0225AB48 1080bde8

@ ======================================================================
@ sub_0225AB4C  [arm]  addr=0x0225AB4C size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AB88
@   - Called from 38 known site(s)
@ ======================================================================
sub_0225AB4C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225AB4C f8402de9
    sub      sp, sp, #0x10            @ 0225AB50 10d04de2
    cmp      r1, #0                   @ 0225AB54 000051e3
    ldr      ip, [r0, #8]             @ 0225AB58 08c090e5
    blt      sub_0225AB88             @ 0225AB5C 090000ba
    ldr      r4, [ip, r1, lsl #3]     @ 0225AB60 81419ce7
    ldr      r0, [pc, #0xb0]          @ 0225AB64 b0009fe5
    and      r3, r3, #0xff            @ 0225AB68 ff3003e2
    and      r0, r4, r0               @ 0225AB6C 000004e0
    lsl      r2, r2, #0x17            @ 0225AB70 822ba0e1
    orr      r0, r0, r3               @ 0225AB74 030080e1
    orr      r0, r0, r2, lsr #7       @ 0225AB78 a20380e1
    str      r0, [ip, r1, lsl #3]     @ 0225AB7C 81018ce7
    add      sp, sp, #0x10            @ 0225AB80 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0225AB84 f880bde8

@ ======================================================================
@ sub_0225AB88  [arm]  addr=0x0225AB88 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AB88:
    .arm
    ldr      r5, [ip]                 @ 0225AB88 00509ce5
    ldr      r4, [pc, #0x88]          @ 0225AB8C 88409fe5
    and      r1, r3, #0xff            @ 0225AB90 ff1003e2
    and      r5, r5, r4               @ 0225AB94 045005e0
    ldr      r7, [ip]                 @ 0225AB98 00709ce5
    orr      r1, r5, r1               @ 0225AB9C 011085e1
    lsl      r6, r2, #0x17            @ 0225ABA0 826ba0e1
    orr      r1, r1, r6, lsr #7       @ 0225ABA4 a61381e1
    str      r1, [ip]                 @ 0225ABA8 00108ce5
    ldrb     r1, [r0, #0xc]           @ 0225ABAC 0c10d0e5
    ldr      lr, [pc, #0x68]          @ 0225ABB0 68e09fe5
    and      r5, r7, #0xff            @ 0225ABB4 ff5007e2
    cmp      r1, #1                   @ 0225ABB8 010051e3
    and      r6, r7, lr               @ 0225ABBC 0e6007e0
    sub      r3, r3, r5               @ 0225ABC0 053043e0
    addle    sp, sp, #0x10            @ 0225ABC4 10d08dd2
    sub      r2, r2, r6, lsr #16      @ 0225ABC8 262842e0
    mov      r1, #1                   @ 0225ABCC 0110a0e3
    pople    {r3, r4, r5, r6, r7, pc} @ 0225ABD0 f880bdd8

@ ======================================================================
@ sub_0225ABD4  [arm]  addr=0x0225ABD4 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225ABD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225ABD4:
    .arm
    ldr      r7, [ip, r1, lsl #3]     @ 0225ABD4 81719ce7
    and      r5, r7, #0xff            @ 0225ABD8 ff5007e2
    mov      r6, r7                   @ 0225ABDC 0760a0e1
    and      r7, r7, lr               @ 0225ABE0 0e7007e0
    add      r5, r5, r3               @ 0225ABE4 035085e0
    add      r7, r2, r7, lsr #16      @ 0225ABE8 277882e0
    and      r6, r6, r4               @ 0225ABEC 046006e0
    and      r5, r5, #0xff            @ 0225ABF0 ff5005e2
    lsl      r7, r7, #0x17            @ 0225ABF4 877ba0e1
    orr      r5, r6, r5               @ 0225ABF8 055086e1
    orr      r5, r5, r7, lsr #7       @ 0225ABFC a75385e1
    str      r5, [ip, r1, lsl #3]     @ 0225AC00 81518ce7
    ldrb     r5, [r0, #0xc]           @ 0225AC04 0c50d0e5
    add      r1, r1, #1               @ 0225AC08 011081e2
    cmp      r1, r5                   @ 0225AC0C 050051e1
    blt      sub_0225ABD4             @ 0225AC10 efffffba
    add      sp, sp, #0x10            @ 0225AC14 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0225AC18 f880bde8
    .word    0xFE00FF00          @ 0225AC1C
    .word    0x01FF0000          @ 0225AC20

@ ======================================================================
@ sub_0225AC24  [arm]  addr=0x0225AC24 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AC4C
@   - Called from 20 known site(s)
@ ======================================================================
sub_0225AC24:
    .arm
    push     {r3, lr}                 @ 0225AC24 08402de9
    cmp      r1, #0                   @ 0225AC28 000051e3
    ldr      ip, [r0, #8]             @ 0225AC2C 08c090e5
    blt      sub_0225AC4C             @ 0225AC30 050000ba
    add      r1, ip, r1, lsl #3       @ 0225AC34 81118ce0
    ldrh     r0, [r1, #4]             @ 0225AC38 b400d1e1
    bic      r0, r0, #0xc00           @ 0225AC3C 030bc0e3
    orr      r0, r0, r2, lsl #10      @ 0225AC40 020580e1
    strh     r0, [r1, #4]             @ 0225AC44 b400c1e1
    pop      {r3, pc}                 @ 0225AC48 0880bde8

@ ======================================================================
@ sub_0225AC4C  [arm]  addr=0x0225AC4C size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AC4C:
    .arm
    ldrb     r1, [r0, #0xc]           @ 0225AC4C 0c10d0e5
    mov      lr, #0                   @ 0225AC50 00e0a0e3
    cmp      r1, #0                   @ 0225AC54 000051e3
    pople    {r3, pc}                 @ 0225AC58 0880bdd8

@ ======================================================================
@ sub_0225AC5C  [arm]  addr=0x0225AC5C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AC5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AC5C:
    .arm
    add      r3, ip, lr, lsl #3       @ 0225AC5C 8e318ce0
    ldrh     r1, [r3, #4]             @ 0225AC60 b410d3e1
    add      lr, lr, #1               @ 0225AC64 01e08ee2
    bic      r1, r1, #0xc00           @ 0225AC68 031bc1e3
    orr      r1, r1, r2, lsl #10      @ 0225AC6C 021581e1
    strh     r1, [r3, #4]             @ 0225AC70 b410c3e1
    ldrb     r1, [r0, #0xc]           @ 0225AC74 0c10d0e5
    cmp      lr, r1                   @ 0225AC78 01005ee1
    blt      sub_0225AC5C             @ 0225AC7C f6ffffba
    pop      {r3, pc}                 @ 0225AC80 0880bde8

@ ======================================================================
@ sub_0225AC84  [arm]  addr=0x0225AC84 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 17 known site(s)
@ ======================================================================
sub_0225AC84:
    .arm
    push     {r3, lr}                 @ 0225AC84 08402de9
    ldr      lr, [r0, #8]             @ 0225AC88 08e090e5
    ldr      r0, [pc, #0x1c]          @ 0225AC8C 1c009fe5
    ldr      ip, [lr, r1, lsl #3]     @ 0225AC90 81c19ee7
    and      r0, ip, r0               @ 0225AC94 00000ce0
    lsr      r0, r0, #0x10            @ 0225AC98 2008a0e1
    str      r0, [r2]                 @ 0225AC9C 000082e5
    ldr      r0, [lr, r1, lsl #3]     @ 0225ACA0 81019ee7
    and      r0, r0, #0xff            @ 0225ACA4 ff0000e2
    str      r0, [r3]                 @ 0225ACA8 000083e5
    pop      {r3, pc}                 @ 0225ACAC 0880bde8
    .word    0x01FF0000          @ 0225ACB0

@ ======================================================================
@ sub_0225ACB4  [arm]  addr=0x0225ACB4 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A59C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225ACB4:
    .arm
    push     {r3, r4, lr}             @ 0225ACB4 18402de9
    sub      sp, sp, #4               @ 0225ACB8 04d04de2
    mov      r4, r0                   @ 0225ACBC 0040a0e1
    mov      r0, r1                   @ 0225ACC0 0100a0e1
    add      r1, sp, #0               @ 0225ACC4 00108de2
    mov      r2, #4                   @ 0225ACC8 0420a0e3
    bl       sub_0225A59C             @ 0225ACCC 32feffeb
    ldr      r1, [pc, #8]             @ 0225ACD0 08109fe5
    str      r0, [r1, r4, lsl #2]     @ 0225ACD4 040181e7
    add      sp, sp, #4               @ 0225ACD8 04d08de2
    pop      {r3, r4, pc}             @ 0225ACDC 1880bde8
    .word    0x02264074          @ 0225ACE0

@ ======================================================================
@ sub_0225ACE4  [arm]  addr=0x0225ACE4 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A69C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225ACE4:
    .arm
    push     {r3, r4, r5, lr}         @ 0225ACE4 38402de9
    ldr      r4, [pc, #0x14]          @ 0225ACE8 14409fe5
    mov      r5, r0                   @ 0225ACEC 0050a0e1
    ldr      r0, [r4, r5, lsl #2]     @ 0225ACF0 050194e7
    bl       sub_0225A69C             @ 0225ACF4 68feffeb
    mov      r0, #0                   @ 0225ACF8 0000a0e3
    str      r0, [r4, r5, lsl #2]     @ 0225ACFC 050184e7
    pop      {r3, r4, r5, pc}         @ 0225AD00 3880bde8
    .word    0x02264074          @ 0225AD04

@ ======================================================================
@ sub_0225AD08  [arm]  addr=0x0225AD08 size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 15 known site(s)
@ ======================================================================
sub_0225AD08:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0225AD08 f0472de9
    sub      sp, sp, #8               @ 0225AD0C 08d04de2
    ldr      r3, [pc, #0x80]          @ 0225AD10 80309fe5
    mov      r6, r2                   @ 0225AD14 0260a0e1
    ldr      r7, [r3, r0, lsl #2]     @ 0225AD18 007193e7
    lsl      r2, r1, #3               @ 0225AD1C 8121a0e1
    add      r0, r7, r1, lsl #3       @ 0225AD20 810187e0
    ldrh     r4, [r7, r2]             @ 0225AD24 b24097e1
    add      sb, sp, #0               @ 0225AD28 00908de2
    ldr      r3, [r0, #4]             @ 0225AD2C 043090e5
    mov      r5, #0                   @ 0225AD30 0050a0e3
    mov      r0, r5                   @ 0225AD34 0500a0e1
    mov      r1, sb                   @ 0225AD38 0910a0e1
    mov      r2, #8                   @ 0225AD3C 0820a0e3
    add      sl, r7, r3               @ 0225AD40 03a087e0
    bl       sub_02007EC4             @ 0225AD44 5eb4f6eb
    cmp      r4, #0                   @ 0225AD48 000054e3
    addle    sp, sp, #8               @ 0225AD4C 08d08dd2
    pople    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0225AD50 f087bdd8
    mov      r8, #6                   @ 0225AD54 0680a0e3
    mov      r7, #8                   @ 0225AD58 0870a0e3

@ ======================================================================
@ sub_0225AD5C  [arm]  addr=0x0225AD5C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AD5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AD5C:
    .arm
    mov      r0, sl                   @ 0225AD5C 0a00a0e1
    mov      r1, sb                   @ 0225AD60 0910a0e1
    mov      r2, r8                   @ 0225AD64 0820a0e1
    bl       sub_02007EA8             @ 0225AD68 4eb4f6eb
    mov      r0, sb                   @ 0225AD6C 0900a0e1
    mov      r1, r6                   @ 0225AD70 0610a0e1
    mov      r2, r7                   @ 0225AD74 0720a0e1
    bl       sub_02007ED8             @ 0225AD78 56b4f6eb
    add      r5, r5, #1               @ 0225AD7C 015085e2
    cmp      r5, r4                   @ 0225AD80 040055e1
    add      sl, sl, #6               @ 0225AD84 06a08ae2
    add      r6, r6, #8               @ 0225AD88 086086e2
    blt      sub_0225AD5C             @ 0225AD8C f2ffffba
    add      sp, sp, #8               @ 0225AD90 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0225AD94 f087bde8
    .word    0x02264074          @ 0225AD98

@ ======================================================================
@ sub_0225AD9C  [arm]  addr=0x0225AD9C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C94C, sub_0225AD08
@   - Called from 11 known site(s)
@ ======================================================================
sub_0225AD9C:
    .arm
    push     {r4, r5, r6, lr}         @ 0225AD9C 70402de9
    mov      r6, r0                   @ 0225ADA0 0060a0e1
    mov      r5, r1                   @ 0225ADA4 0150a0e1
    bl       sub_0225C94C             @ 0225ADA8 e70600eb
    mov      r4, r0                   @ 0225ADAC 0040a0e1
    mov      r0, r6                   @ 0225ADB0 0600a0e1
    mov      r1, r5                   @ 0225ADB4 0510a0e1
    mov      r2, r4                   @ 0225ADB8 0420a0e1
    bl       sub_0225AD08             @ 0225ADBC d1ffffeb
    mov      r0, r4                   @ 0225ADC0 0400a0e1
    pop      {r4, r5, r6, pc}         @ 0225ADC4 7080bde8

@ ======================================================================
@ sub_0225ADC8  [arm]  addr=0x0225ADC8 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A850, thunk_0225AA14, sub_0225AD08
@   - Called from 11 known site(s)
@ ======================================================================
sub_0225ADC8:
    .arm
    push     {r4, r5, r6, lr}         @ 0225ADC8 70402de9
    ldr      r3, [pc, #0x38]          @ 0225ADCC 38309fe5
    mov      r6, r0                   @ 0225ADD0 0060a0e1
    mov      r5, r1                   @ 0225ADD4 0150a0e1
    ldr      r3, [r3, r6, lsl #2]     @ 0225ADD8 063193e7
    lsl      r1, r5, #3               @ 0225ADDC 8511a0e1
    ldrh     r1, [r3, r1]             @ 0225ADE0 b11093e1
    bl       sub_0225A850             @ 0225ADE4 99feffeb
    mov      r1, #0                   @ 0225ADE8 0010a0e3
    mov      r4, r0                   @ 0225ADEC 0040a0e1
    bl       thunk_0225AA14           @ 0225ADF0 07ffffeb
    mov      r2, r0                   @ 0225ADF4 0020a0e1
    mov      r0, r6                   @ 0225ADF8 0600a0e1
    mov      r1, r5                   @ 0225ADFC 0510a0e1
    bl       sub_0225AD08             @ 0225AE00 c0ffffeb
    mov      r0, r4                   @ 0225AE04 0400a0e1
    pop      {r4, r5, r6, pc}         @ 0225AE08 7080bde8
    .word    0x02264074          @ 0225AE0C

@ ======================================================================
@ sub_0225AE10  [arm]  addr=0x0225AE10 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE48
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225AE10:
    .arm
    push     {r4, lr}                 @ 0225AE10 10402de9
    mov      r4, r0                   @ 0225AE14 0040a0e1
    add      r0, r4, #1               @ 0225AE18 010084e2
    lsl      r0, r0, #2               @ 0225AE1C 0001a0e1
    add      r0, r0, #8               @ 0225AE20 080080e2
    mov      r1, #4                   @ 0225AE24 0410a0e3
    bl       sub_0225BE48             @ 0225AE28 060400eb
    add      r1, r4, #1               @ 0225AE2C 011084e2
    strh     r1, [r0]                 @ 0225AE30 b010c0e1
    mov      r1, #0                   @ 0225AE34 0010a0e3
    strb     r1, [r0, #2]             @ 0225AE38 0210c0e5
    strb     r1, [r0, #3]             @ 0225AE3C 0310c0e5
    pop      {r4, pc}                 @ 0225AE40 1080bde8

@ ======================================================================
@ sub_0225AE44  [arm]  addr=0x0225AE44 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AE10, sub_0225AE7C
@   - Called from 7 known site(s)
@ ======================================================================
sub_0225AE44:
    .arm
    push     {r4, r5, r6, lr}         @ 0225AE44 70402de9
    mov      r6, r0                   @ 0225AE48 0060a0e1
    mov      r5, r1                   @ 0225AE4C 0150a0e1
    mov      r4, r2                   @ 0225AE50 0240a0e1
    bl       sub_0225AE10             @ 0225AE54 edffffeb
    cmp      r6, #0                   @ 0225AE58 000056e3
    mov      r2, #0                   @ 0225AE5C 0020a0e3
    ble      sub_0225AE7C             @ 0225AE60 050000da

@ ======================================================================
@ sub_0225AE64  [arm]  addr=0x0225AE64 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AE64
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AE64:
    .arm
    add      r1, r0, r2, lsl #2       @ 0225AE64 021180e0
    add      r2, r2, #1               @ 0225AE68 012082e2
    str      r5, [r1, #4]             @ 0225AE6C 045081e5
    cmp      r2, r6                   @ 0225AE70 060052e1
    add      r5, r5, r4               @ 0225AE74 045085e0
    blt      sub_0225AE64             @ 0225AE78 f9ffffba

@ ======================================================================
@ sub_0225AE7C  [arm]  addr=0x0225AE7C size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AE7C:
    .arm
    strb     r6, [r0, #3]             @ 0225AE7C 0360c0e5
    pop      {r4, r5, r6, pc}         @ 0225AE80 7080bde8

@ ======================================================================
@ sub_0225AE84  [arm]  addr=0x0225AE84 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225AE84:
    .arm
    push     {r0, r1, r2, r3}         @ 0225AE84 0f002de9

@ ======================================================================
@ sub_0225AE88  [arm]  addr=0x0225AE88 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE6C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225AE88:
    .arm
    push     {r3, lr}                 @ 0225AE88 08402de9
    add      r0, sp, #8               @ 0225AE8C 08008de2
    bl       sub_0225BE6C             @ 0225AE90 f50300eb
    pop      {r3, lr}                 @ 0225AE94 0840bde8
    add      sp, sp, #0x10            @ 0225AE98 10d08de2
    bx       lr                       @ 0225AE9C 1eff2fe1

@ ======================================================================
@ sub_0225AEA0  [arm]  addr=0x0225AEA0 size=0x58  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_0225AEA0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225AEA0 f8402de9
    mov      r5, r0                   @ 0225AEA4 0050a0e1
    mov      r0, #1                   @ 0225AEA8 0100a0e3
    mov      r4, r1                   @ 0225AEAC 0140a0e1
    bl       irq_02004AB0             @ 0225AEB0 fea6f6eb
    ldrb     r2, [r5, #3]             @ 0225AEB4 0320d5e5
    mov      r6, r0                   @ 0225AEB8 0060a0e1
    ldrh     r1, [r5]                 @ 0225AEBC b010d5e1
    add      r0, r2, #1               @ 0225AEC0 010082e2
    bl       #0x20012f4               @ 0225AEC4 0a99f6eb
    ldrb     r1, [r5, #2]             @ 0225AEC8 0210d5e5
    mov      r7, r0                   @ 0225AECC 0070a0e1
    cmp      r7, r1                   @ 0225AED0 010057e1
    bne      loc_0225AEDC             @ 0225AED4 0000001a
    bl       cache_mpu_020076A4       @ 0225AED8 f1b1f6eb
loc_0225AEDC:
    ldrb     r1, [r5, #3]             @ 0225AEDC 0310d5e5
    mov      r0, r6                   @ 0225AEE0 0600a0e1
    add      r1, r5, r1, lsl #2       @ 0225AEE4 011185e0
    str      r4, [r1, #4]             @ 0225AEE8 044081e5
    strb     r7, [r5, #3]             @ 0225AEEC 0370c5e5
    bl       irq_02004A80             @ 0225AEF0 e2a6f6eb
    pop      {r3, r4, r5, r6, r7, pc} @ 0225AEF4 f880bde8

@ ======================================================================
@ sub_0225AEF8  [arm]  addr=0x0225AEF8 size=0x58  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 7 known site(s)
@ ======================================================================
sub_0225AEF8:
    .arm
    push     {r4, r5, r6, lr}         @ 0225AEF8 70402de9
    mov      r6, r0                   @ 0225AEFC 0060a0e1
    mov      r0, #1                   @ 0225AF00 0100a0e3
    mov      r4, #0                   @ 0225AF04 0040a0e3
    bl       irq_02004AB0             @ 0225AF08 e8a6f6eb
    ldrb     r2, [r6, #3]             @ 0225AF0C 0320d6e5
    ldrb     r1, [r6, #2]             @ 0225AF10 0210d6e5
    mov      r5, r0                   @ 0225AF14 0050a0e1
    cmp      r1, r2                   @ 0225AF18 020051e1
    beq      loc_0225AF40             @ 0225AF1C 0700000a
    ldrh     r1, [r6]                 @ 0225AF20 b010d6e1
    add      r0, r2, r1               @ 0225AF24 010082e0
    sub      r0, r0, #1               @ 0225AF28 010040e2
    bl       #0x20012f4               @ 0225AF2C f098f6eb
    and      r1, r0, #0xff            @ 0225AF30 ff1000e2
    strb     r0, [r6, #3]             @ 0225AF34 0300c6e5
    add      r0, r6, r1, lsl #2       @ 0225AF38 010186e0
    ldr      r4, [r0, #4]             @ 0225AF3C 044090e5
loc_0225AF40:
    mov      r0, r5                   @ 0225AF40 0500a0e1
    bl       irq_02004A80             @ 0225AF44 cda6f6eb
    mov      r0, r4                   @ 0225AF48 0400a0e1
    pop      {r4, r5, r6, pc}         @ 0225AF4C 7080bde8

@ ======================================================================
@ display_0225AF50  [arm]  addr=0x0225AF50 size=0x50  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - Calls: sub_0225BE48
@   - Called from 1 known site(s)
@ ======================================================================
display_0225AF50:
    .arm
    push     {r4, r5, r6, lr}         @ 0225AF50 70402de9
    mov      r0, #0x18                @ 0225AF54 1800a0e3
    mov      r1, #4                   @ 0225AF58 0410a0e3
    bl       sub_0225BE48             @ 0225AF5C b90300eb
    ldr      r1, [pc, #0x30]          @ 0225AF60 30109fe5
    mov      r5, #0x3f                @ 0225AF64 3f50a0e3
    mov      r4, #0x10                @ 0225AF68 1040a0e3
    ldr      r6, [pc, #0x28]          @ 0225AF6C 28609fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    str      r0, [r1]                 @ 0225AF70 000081e5
    mov      r0, r6                   @ 0225AF74 0600a0e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r1, r5                   @ 0225AF78 0510a0e1
    mov      r2, r4                   @ 0225AF7C 0420a0e1
    bl       #0x2001b20               @ 0225AF80 e69af6eb
    mov      r1, r5                   @ 0225AF84 0510a0e1
    mov      r2, r4                   @ 0225AF88 0420a0e1
    add      r0, r6, #0x1000          @ 0225AF8C 010a86e2 | HW: Engine B display regs
    bl       #0x2001b20               @ 0225AF90 e29af6eb
    pop      {r4, r5, r6, pc}         @ 0225AF94 7080bde8
    .word    0x0226407C          @ 0225AF98
    .word    0x04000050          @ 0225AF9C | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ thunk_0225AFA0  [arm]  addr=0x0225AFA0 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0225AFA0:
    .arm
    ldr      r0, [pc, #4]             @ 0225AFA0 04009fe5
    ldr      ip, [pc, #4]             @ 0225AFA4 04c09fe5 | func pointer
    bx       ip                       @ 0225AFA8 1cff2fe1
    .word    0x0226407C          @ 0225AFAC
    .word    0x0225BE6C          @ 0225AFB0 | func pointer -> sub_0225BE6C

@ ======================================================================
@ sub_0225AFB4  [arm]  addr=0x0225AFB4 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 90 known site(s)
@ ======================================================================
sub_0225AFB4:
    .arm
    cmp      r0, #1                   @ 0225AFB4 010050e3
    ldreq    r0, [pc, #0x14]          @ 0225AFB8 14009f05
    ldreq    r0, [r0]                 @ 0225AFBC 00009005
    ldrne    r0, [pc, #0xc]           @ 0225AFC0 0c009f15
    ldrne    r0, [r0]                 @ 0225AFC4 00009015
    addne    r0, r0, #0xc             @ 0225AFC8 0c008012
    ldrb     r0, [r0, #9]             @ 0225AFCC 0900d0e5
    bx       lr                       @ 0225AFD0 1eff2fe1
    .word    0x0226407C          @ 0225AFD4

@ ======================================================================
@ display_0225AFD8  [arm]  addr=0x0225AFD8 size=0xC8  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - Calls: sub_0225D0B4
@   - Called from 67 known site(s)
@ ======================================================================
display_0225AFD8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225AFD8 f8402de9
    ldr      r4, [pc, #0xa8]          @ 0225AFDC a8409fe5 | ptr 0x02260488
    mov      r6, r0                   @ 0225AFE0 0060a0e1
    ldrb     r0, [r4, #3]             @ 0225AFE4 0300d4e5
    ldrb     lr, [r4]                 @ 0225AFE8 00e0d4e5
    ldrb     ip, [r4, #1]             @ 0225AFEC 01c0d4e5
    strb     r0, [sp, #3]             @ 0225AFF0 0300cde5
    cmp      r1, #1                   @ 0225AFF4 010051e3
    ldrb     r7, [r4, #2]             @ 0225AFF8 0270d4e5
    ldreq    r0, [pc, #0x8c]          @ 0225AFFC 8c009f05
    mov      r5, r3                   @ 0225B000 0350a0e1
    ldreq    r4, [r0]                 @ 0225B004 00409005
    ldrne    r0, [pc, #0x80]          @ 0225B008 80009f15
    strb     lr, [sp]                 @ 0225B00C 00e0cde5
    ldrne    r0, [r0]                 @ 0225B010 00009015
    strb     ip, [sp, #1]             @ 0225B014 01c0cde5
    addne    r4, r0, #0xc             @ 0225B018 0c408012
    ldrb     r0, [r4, #9]             @ 0225B01C 0900d4e5
    strb     r7, [sp, #2]             @ 0225B020 0270cde5
    cmp      r0, #0                   @ 0225B024 000050e3
    movne    r0, #0                   @ 0225B028 0000a013
    popne    {r3, r4, r5, r6, r7, pc} @ 0225B02C f880bd18
    add      r0, sp, #0               @ 0225B030 00008de2
    cmp      r1, #1                   @ 0225B034 010051e3
    mov      r1, r2                   @ 0225B038 0210a0e1
    ldrsb    r2, [r0, r6]             @ 0225B03C d62090e1
    bne      loc_0225B04C             @ 0225B040 0100001a
    ldr      r0, [pc, #0x48]          @ 0225B044 48009fe5 | HW: Engine B display regs
    b        loc_0225B050             @ 0225B048 000000ea
loc_0225B04C:
    ldr      r0, [pc, #0x44]          @ 0225B04C 44009fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
loc_0225B050:
    bl       #0x2001b20               @ 0225B050 b29af6eb
    mov      r7, #1                   @ 0225B054 0170a0e3
    ldr      r1, [pc, #0x3c]          @ 0225B058 3c109fe5 | func pointer
    mov      r0, r7                   @ 0225B05C 0700a0e1
    mov      r2, r4                   @ 0225B060 0420a0e1
    mov      r3, #0xc8                @ 0225B064 c830a0e3
    bl       sub_0225D0B4             @ 0225B068 110800eb
    str      r0, [r4]                 @ 0225B06C 000084e5
    mov      r0, #0                   @ 0225B070 0000a0e3
    strh     r0, [r4, #4]             @ 0225B074 b400c4e1
    strb     r6, [r4, #8]             @ 0225B078 0860c4e5
    strh     r5, [r4, #6]             @ 0225B07C b650c4e1
    mov      r0, r7                   @ 0225B080 0700a0e1
    strb     r7, [r4, #9]             @ 0225B084 0970c4e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0225B088 f880bde8
    .word    0x02260488          @ 0225B08C
    .word    0x0226407C          @ 0225B090
    .word    0x04001050          @ 0225B094 | HW: Engine B display regs
    .word    0x04000050          @ 0225B098 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0x0225B0A0          @ 0225B09C | func pointer -> display_0225B0A0

@ ======================================================================
@ display_0225B0A0  [arm]  addr=0x0225B0A0 size=0x124  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - Calls: sub_0225D158
@   - Called from 0 known site(s)
@ ======================================================================
display_0225B0A0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0225B0A0 f0472de9
    sub      sp, sp, #8               @ 0225B0A4 08d04de2
    ldr      r3, [pc, #0x100]         @ 0225B0A8 00319fe5 | ptr 0x02260484
    ldr      r2, [pc, #0x100]         @ 0225B0AC 00219fe5 | ptr 0x02260480
    mov      r4, r1                   @ 0225B0B0 0140a0e1
    ldrsh    r1, [r4, #4]             @ 0225B0B4 f410d4e1
    ldrb     sb, [r3]                 @ 0225B0B8 0090d3e5
    ldrb     r8, [r3, #1]             @ 0225B0BC 0180d3e5
    ldrb     r7, [r3, #2]             @ 0225B0C0 0270d3e5
    ldrb     r6, [r3, #3]             @ 0225B0C4 0360d3e5
    ldrb     lr, [r2]                 @ 0225B0C8 00e0d2e5
    ldrb     ip, [r2, #1]             @ 0225B0CC 01c0d2e5
    ldrb     r3, [r2, #2]             @ 0225B0D0 0230d2e5
    ldrb     r2, [r2, #3]             @ 0225B0D4 0320d2e5
    add      r5, r1, #1               @ 0225B0D8 015081e2
    strb     r6, [sp, #7]             @ 0225B0DC 0760cde5
    strh     r5, [r4, #4]             @ 0225B0E0 b450c4e1
    ldrsh    sl, [r4, #4]             @ 0225B0E4 f4a0d4e1
    mov      r5, r0                   @ 0225B0E8 0050a0e1
    ldrh     r1, [r4, #6]             @ 0225B0EC b610d4e1
    lsl      r0, sl, #4               @ 0225B0F0 0a02a0e1
    strb     sb, [sp, #4]             @ 0225B0F4 0490cde5
    strb     r8, [sp, #5]             @ 0225B0F8 0580cde5
    strb     r7, [sp, #6]             @ 0225B0FC 0670cde5
    strb     lr, [sp]                 @ 0225B100 00e0cde5
    strb     ip, [sp, #1]             @ 0225B104 01c0cde5
    strb     r3, [sp, #2]             @ 0225B108 0230cde5
    strb     r2, [sp, #3]             @ 0225B10C 0320cde5
    add      r6, sp, #4               @ 0225B110 04608de2
    bl       #0x20012b8               @ 0225B114 6798f6eb
    ldrb     r2, [r4, #8]             @ 0225B118 0820d4e5
    mov      r1, r0                   @ 0225B11C 0010a0e1
    ldrb     r0, [r6, r2]             @ 0225B120 0200d6e7
    tst      r0, #1                   @ 0225B124 010010e3
    rsbne    r1, r1, #0x10            @ 0225B128 10106112
    tst      r0, #0x10                @ 0225B12C 100010e3
    ldr      r0, [pc, #0x80]          @ 0225B130 80009fe5
    rsbne    r1, r1, #0               @ 0225B134 00106112
    ldr      r0, [r0]                 @ 0225B138 000090e5
    cmp      r4, r0                   @ 0225B13C 000054e1
    bne      loc_0225B14C             @ 0225B140 0100001a
    ldr      r0, [pc, #0x70]          @ 0225B144 70009fe5 | HW: Engine B display regs
    b        loc_0225B150             @ 0225B148 000000ea
loc_0225B14C:
    ldr      r0, [pc, #0x6c]          @ 0225B14C 6c009fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
loc_0225B150:
    bl       #0x2001b44               @ 0225B150 7b9af6eb
    ldrsh    r1, [r4, #4]             @ 0225B154 f410d4e1
    ldrh     r0, [r4, #6]             @ 0225B158 b600d4e1
    cmp      r1, r0                   @ 0225B15C 000051e1
    addlt    sp, sp, #8               @ 0225B160 08d08db2
    poplt    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0225B164 f087bdb8
    ldr      r0, [pc, #0x48]          @ 0225B168 48009fe5
    ldrb     r2, [r4, #8]             @ 0225B16C 0820d4e5
    ldr      r0, [r0]                 @ 0225B170 000090e5
    add      r1, sp, #0               @ 0225B174 00108de2
    cmp      r4, r0                   @ 0225B178 000054e1
    bne      loc_0225B188             @ 0225B17C 0100001a
    ldr      r0, [pc, #0x34]          @ 0225B180 34009fe5 | HW: Engine B display regs
    b        loc_0225B18C             @ 0225B184 000000ea
loc_0225B188:
    ldr      r0, [pc, #0x30]          @ 0225B188 30009fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
loc_0225B18C:
    ldrsb    r1, [r1, r2]             @ 0225B18C d21091e1
    bl       #0x2001b44               @ 0225B190 6b9af6eb
    mov      r2, #0                   @ 0225B194 0020a0e3
    mov      r1, r5                   @ 0225B198 0510a0e1
    mov      r0, #1                   @ 0225B19C 0100a0e3
    strb     r2, [r4, #9]             @ 0225B1A0 0920c4e5
    bl       sub_0225D158             @ 0225B1A4 eb0700eb
    add      sp, sp, #8               @ 0225B1A8 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0225B1AC f087bde8
    .word    0x02260484          @ 0225B1B0
    .word    0x02260480          @ 0225B1B4
    .word    0x0226407C          @ 0225B1B8
    .word    0x04001050          @ 0225B1BC | HW: Engine B display regs
    .word    0x04000050          @ 0225B1C0 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ sub_0225B1C4  [arm]  addr=0x0225B1C4 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225D0B4
@   - Called from 23 known site(s)
@ ======================================================================
sub_0225B1C4:
    .arm
    push     {r4, r5, r6, lr}         @ 0225B1C4 70402de9
    ldr      r1, [pc, #0x48]          @ 0225B1C8 48109fe5
    mov      r6, r0                   @ 0225B1CC 0060a0e1
    ldr      r5, [r1]                 @ 0225B1D0 005091e5
    ldrb     r0, [r5, #9]             @ 0225B1D4 0900d5e5
    cmp      r0, #0                   @ 0225B1D8 000050e3
    movne    r0, #0                   @ 0225B1DC 0000a013
    popne    {r4, r5, r6, pc}         @ 0225B1E0 7080bd18
    mov      r4, #1                   @ 0225B1E4 0140a0e3
    ldr      r1, [pc, #0x2c]          @ 0225B1E8 2c109fe5 | func pointer
    mov      r0, r4                   @ 0225B1EC 0400a0e1
    mov      r2, r5                   @ 0225B1F0 0520a0e1
    mov      r3, #0xc8                @ 0225B1F4 c830a0e3
    bl       sub_0225D0B4             @ 0225B1F8 ad0700eb
    str      r0, [r5]                 @ 0225B1FC 000085e5
    mov      r0, #0                   @ 0225B200 0000a0e3
    strh     r0, [r5, #4]             @ 0225B204 b400c5e1
    strh     r6, [r5, #6]             @ 0225B208 b660c5e1
    mov      r0, r4                   @ 0225B20C 0400a0e1
    strb     r4, [r5, #9]             @ 0225B210 0940c5e5
    pop      {r4, r5, r6, pc}         @ 0225B214 7080bde8
    .word    0x0226407C          @ 0225B218
    .word    0x0225B220          @ 0225B21C | func pointer -> sub_0225B220

@ ======================================================================
@ sub_0225B220  [arm]  addr=0x0225B220 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225D158
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225B220:
    .arm
    push     {r3, lr}                 @ 0225B220 08402de9
    ldrsh    r3, [r1, #4]             @ 0225B224 f430d1e1
    ldrh     r2, [r1, #6]             @ 0225B228 b620d1e1
    add      r3, r3, #1               @ 0225B22C 013083e2
    strh     r3, [r1, #4]             @ 0225B230 b430c1e1
    ldrsh    r3, [r1, #4]             @ 0225B234 f430d1e1
    cmp      r3, r2                   @ 0225B238 020053e1
    poplt    {r3, pc}                 @ 0225B23C 0880bdb8
    mov      r2, #0                   @ 0225B240 0020a0e3
    strb     r2, [r1, #9]             @ 0225B244 0920c1e5
    mov      r1, r0                   @ 0225B248 0010a0e1
    mov      r0, #1                   @ 0225B24C 0100a0e3
    bl       sub_0225D158             @ 0225B250 c00700eb
    pop      {r3, pc}                 @ 0225B254 0880bde8

@ ======================================================================
@ sub_0225B258  [arm]  addr=0x0225B258 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE48, sub_0225AE44, thunk_022468FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B258:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0225B258 f0412de9
    mov      r0, #0x680               @ 0225B25C 1a0da0e3
    mov      r1, #4                   @ 0225B260 0410a0e3
    bl       sub_0225BE48             @ 0225B264 f70200eb
    ldr      r4, [pc, #0xbc]          @ 0225B268 bc409fe5
    add      r1, r0, #0x10            @ 0225B26C 101080e2
    str      r0, [r4]                 @ 0225B270 000084e5
    mov      r0, #0x20                @ 0225B274 2000a0e3
    mov      r2, #0x30                @ 0225B278 3020a0e3
    bl       sub_0225AE44             @ 0225B27C f0feffeb
    ldr      r1, [r4]                 @ 0225B280 001094e5
    str      r0, [r1, #0x670]         @ 0225B284 700681e5
    bl       thunk_022468FC           @ 0225B288 9badffeb
    cmp      r0, #6                   @ 0225B28C 060050e3
    mov      r8, #0                   @ 0225B290 0080a0e3
    mov      r5, #4                   @ 0225B294 0450a0e3
    bne      loc_0225B2E4             @ 0225B298 1100001a
    ldr      r7, [pc, #0x8c]          @ 0225B29C 8c709fe5 | ptr 0x022619F4
    mov      r6, r8                   @ 0225B2A0 0860a0e1

@ ======================================================================
@ sub_0225B2A4  [arm]  addr=0x0225B2A4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A59C, sub_0225B2A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B2A4:
    .arm
    ldr      r0, [r7, r8, lsl #2]     @ 0225B2A4 080197e7
    mov      r1, r6                   @ 0225B2A8 0610a0e1
    mov      r2, r5                   @ 0225B2AC 0520a0e1
    bl       sub_0225A59C             @ 0225B2B0 b9fcffeb
    ldr      r1, [r4]                 @ 0225B2B4 001094e5
    add      r1, r1, r8, lsl #2       @ 0225B2B8 081181e0
    str      r0, [r1, #0x674]         @ 0225B2BC 740681e5
    ldr      r2, [r4]                 @ 0225B2C0 002094e5
    add      r0, r2, r8, lsl #2       @ 0225B2C4 080182e0
    ldr      r1, [r0, #0x674]         @ 0225B2C8 741690e5
    add      r0, r2, r8, lsl #3       @ 0225B2CC 880182e0
    bl       thunk_0202CD18           @ 0225B2D0 9046f7eb
    add      r8, r8, #1               @ 0225B2D4 018088e2
    cmp      r8, #2                   @ 0225B2D8 020058e3
    blt      sub_0225B2A4             @ 0225B2DC f0ffffba
    pop      {r4, r5, r6, r7, r8, pc} @ 0225B2E0 f081bde8
loc_0225B2E4:
    ldr      r7, [pc, #0x48]          @ 0225B2E4 48709fe5 | ptr 0x022619FC
    mov      r6, r8                   @ 0225B2E8 0860a0e1

@ ======================================================================
@ sub_0225B2EC  [arm]  addr=0x0225B2EC size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A59C, sub_0225B2EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B2EC:
    .arm
    ldr      r0, [r7, r8, lsl #2]     @ 0225B2EC 080197e7
    mov      r1, r6                   @ 0225B2F0 0610a0e1
    mov      r2, r5                   @ 0225B2F4 0520a0e1
    bl       sub_0225A59C             @ 0225B2F8 a7fcffeb
    ldr      r1, [r4]                 @ 0225B2FC 001094e5
    add      r1, r1, r8, lsl #2       @ 0225B300 081181e0
    str      r0, [r1, #0x674]         @ 0225B304 740681e5
    ldr      r2, [r4]                 @ 0225B308 002094e5
    add      r0, r2, r8, lsl #2       @ 0225B30C 080182e0
    ldr      r1, [r0, #0x674]         @ 0225B310 741690e5
    add      r0, r2, r8, lsl #3       @ 0225B314 880182e0
    bl       thunk_0202CD18           @ 0225B318 7e46f7eb
    add      r8, r8, #1               @ 0225B31C 018088e2
    cmp      r8, #2                   @ 0225B320 020058e3
    blt      sub_0225B2EC             @ 0225B324 f0ffffba
    pop      {r4, r5, r6, r7, r8, pc} @ 0225B328 f081bde8
    .word    0x02264080          @ 0225B32C
    .word    0x022619F4          @ 0225B330
    .word    0x022619FC          @ 0225B334

@ ======================================================================
@ sub_0225B338  [arm]  addr=0x0225B338 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B338:
    .arm
    push     {r3, r4, r5, lr}         @ 0225B338 38402de9
    ldr      r4, [pc, #0x38]          @ 0225B33C 38409fe5
    mov      r5, #0                   @ 0225B340 0050a0e3

@ ======================================================================
@ sub_0225B344  [arm]  addr=0x0225B344 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A69C, sub_0225B344, sub_0225AE84, sub_0225BE6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B344:
    .arm
    ldr      r0, [r4]                 @ 0225B344 000094e5
    add      r0, r0, r5, lsl #2       @ 0225B348 050180e0
    ldr      r0, [r0, #0x674]         @ 0225B34C 740690e5
    bl       sub_0225A69C             @ 0225B350 d1fcffeb
    add      r5, r5, #1               @ 0225B354 015085e2
    cmp      r5, #2                   @ 0225B358 020055e3
    blt      sub_0225B344             @ 0225B35C f8ffffba
    ldr      r0, [pc, #0x14]          @ 0225B360 14009fe5
    ldr      r0, [r0]                 @ 0225B364 000090e5
    ldr      r0, [r0, #0x670]         @ 0225B368 700690e5
    bl       sub_0225AE84             @ 0225B36C c4feffeb
    ldr      r0, [pc, #8]             @ 0225B370 08009fe5
    bl       sub_0225BE6C             @ 0225B374 bc0200eb
    pop      {r3, r4, r5, pc}         @ 0225B378 3880bde8
    .word    0x02264080          @ 0225B37C
    .word    0x02264080          @ 0225B380

@ ======================================================================
@ gfx_mem_0225B384  [arm]  addr=0x0225B384 size=0xDC  category=gfx_mem
@   - Accesses hardware: VRAM
@   - Uses multiply instructions
@   - Calls: sub_0225AEF8, sub_0225CA90
@   - Called from 2 known site(s)
@ ======================================================================
gfx_mem_0225B384:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0225B384 f0412de9
    sub      sp, sp, #8               @ 0225B388 08d04de2
    ldr      r4, [pc, #0xc8]          @ 0225B38C c8409fe5
    mov      r7, r0                   @ 0225B390 0070a0e1
    ldr      r0, [r4]                 @ 0225B394 000094e5
    mov      r6, r1                   @ 0225B398 0160a0e1
    ldr      r0, [r0, #0x670]         @ 0225B39C 700690e5
    mov      r5, r2                   @ 0225B3A0 0250a0e1
    mov      r8, r3                   @ 0225B3A4 0380a0e1
    bl       sub_0225AEF8             @ 0225B3A8 d2feffeb
    mov      r4, r0                   @ 0225B3AC 0040a0e1
    strb     r6, [r4, #0x2e]          @ 0225B3B0 2e60c4e5
    mul      r1, r6, r5               @ 0225B3B4 960501e0
    mov      r2, r8                   @ 0225B3B8 0820a0e1
    strb     r5, [r4, #0x2f]          @ 0225B3BC 2f50c4e5
    mov      r0, r7                   @ 0225B3C0 0700a0e1
    add      r3, sp, #4               @ 0225B3C4 04308de2
    bl       sub_0225CA90             @ 0225B3C8 b00500eb
    str      r0, [r4, #0x28]          @ 0225B3CC 280084e5
    ldr      r1, [sp, #4]             @ 0225B3D0 04109de5
    mov      r0, r6                   @ 0225B3D4 0600a0e1
    strh     r1, [r4, #0x2c]          @ 0225B3D8 bc12c4e1
    mov      r1, r5                   @ 0225B3DC 0510a0e1
    bl       sub_0202DF24             @ 0225B3E0 cf4af7eb
    ldr      r1, [sp, #0x20]          @ 0225B3E4 20109de5
    mov      ip, #0x6600000           @ 0225B3E8 66c6a0e3 | HW: VRAM
    str      r0, [r1]                 @ 0225B3EC 000081e5
    cmp      r7, #1                   @ 0225B3F0 010057e3
    ldr      r7, [sp, #4]             @ 0225B3F4 04709de5
    mov      r1, #4                   @ 0225B3F8 0410a0e3
    movne    ip, #0x6400000           @ 0225B3FC 19c5a013 | HW: VRAM
    str      r1, [sp]                 @ 0225B400 00108de5
    mov      r0, r4                   @ 0225B404 0400a0e1
    mov      r2, r6                   @ 0225B408 0620a0e1
    mov      r3, r5                   @ 0225B40C 0530a0e1
    add      r1, ip, r7, lsl #7       @ 0225B410 87138ce0
    bl       sub_0202DD90             @ 0225B414 5d4af7eb
    ldr      r1, [r4, #0x14]          @ 0225B418 141094e5
    mov      r0, r4                   @ 0225B41C 0400a0e1
    ldr      r2, [r1, #4]             @ 0225B420 042091e5
    mov      r1, #0                   @ 0225B424 0010a0e3
    blx      r2                       @ 0225B428 32ff2fe1
    ldr      r0, [pc, #0x28]          @ 0225B42C 28009fe5
    ldr      r2, [sp, #0x24]          @ 0225B430 24209de5
    ldr      r0, [r0]                 @ 0225B434 000090e5
    mov      r1, #1                   @ 0225B438 0110a0e3
    str      r4, [r4, #0x18]          @ 0225B43C 184084e5
    add      r0, r0, r2, lsl #3       @ 0225B440 820180e0
    str      r0, [r4, #0x1c]          @ 0225B444 1c0084e5
    str      r1, [r4, #0x20]          @ 0225B448 201084e5
    mov      r0, r4                   @ 0225B44C 0400a0e1
    str      r1, [r4, #0x24]          @ 0225B450 241084e5
    add      sp, sp, #8               @ 0225B454 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0225B458 f081bde8
    .word    0x02264080          @ 0225B45C

@ ======================================================================
@ sub_0225B460  [arm]  addr=0x0225B460 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225CBF4, sub_0225AEA0
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225B460:
    .arm
    push     {r4, lr}                 @ 0225B460 10402de9
    mov      r4, r0                   @ 0225B464 0040a0e1
    ldr      r0, [r4, #0x28]          @ 0225B468 280094e5
    bl       sub_0225CBF4             @ 0225B46C e00500eb
    ldr      r0, [pc, #0x10]          @ 0225B470 10009fe5
    mov      r1, r4                   @ 0225B474 0410a0e1
    ldr      r0, [r0]                 @ 0225B478 000090e5
    ldr      r0, [r0, #0x670]         @ 0225B47C 700690e5
    bl       sub_0225AEA0             @ 0225B480 86feffeb
    pop      {r4, pc}                 @ 0225B484 1080bde8
    .word    0x02264080          @ 0225B488

@ ======================================================================
@ display_0225B48C  [arm]  addr=0x0225B48C size=0x164  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - Uses multiply instructions
@   - Calls: sub_0225BE48, sub_0225B948, sub_0225D0B4
@   - Called from 10 known site(s)
@ ======================================================================
display_0225B48C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0225B48C f0412de9
    sub      sp, sp, #0x10            @ 0225B490 10d04de2
    mov      r8, r0                   @ 0225B494 0080a0e1
    ldr      r0, [pc, #0x134]         @ 0225B498 34019fe5
    ldr      r3, [pc, #0x134]         @ 0225B49C 34319fe5 | ptr 0x02260492
    lsl      r4, r8, #2               @ 0225B4A0 0841a0e1
    ldr      r2, [pc, #0x130]         @ 0225B4A4 30219fe5 | ptr 0x02260490
    ldrh     r6, [r3, r4]             @ 0225B4A8 b46093e1
    ldrh     r7, [r2, r4]             @ 0225B4AC b47092e1
    ldr      r0, [r0]                 @ 0225B4B0 000090e5
    mov      r4, r1                   @ 0225B4B4 0140a0e1
    add      r3, r0, #0x610           @ 0225B4B8 613e80e2
    mov      r0, #0x30                @ 0225B4BC 3000a0e3
    mul      r2, r7, r6               @ 0225B4C0 970602e0
    mla      r5, r8, r0, r3           @ 0225B4C4 983025e0
    lsl      r0, r2, #5               @ 0225B4C8 8202a0e1
    mov      r1, #0x20                @ 0225B4CC 2010a0e3
    bl       sub_0225BE48             @ 0225B4D0 5c0200eb
    str      r0, [r5, #0x28]          @ 0225B4D4 280085e5
    cmp      r8, #1                   @ 0225B4D8 010058e3
    ldr      r0, [pc, #0xfc]          @ 0225B4DC fc009fe5
    bne      loc_0225B4EC             @ 0225B4E0 0100001a
    ldr      r2, [pc, #0xf8]          @ 0225B4E4 f8209fe5 | HW: Engine B display regs
    b        loc_0225B4F0             @ 0225B4E8 000000ea
loc_0225B4EC:
    ldr      r2, [pc, #0xf4]          @ 0225B4EC f4209fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
loc_0225B4F0:
    ldrh     r1, [r2]                 @ 0225B4F0 b010d2e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r1, r0               @ 0225B4F4 000001e0
    strh     r0, [r2]                 @ 0225B4F8 b000c2e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r2]                 @ 0225B4FC b000d2e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 0225B500 430000e2
    orr      r0, r0, #0xc00           @ 0225B504 030b80e3
    strh     r0, [r2]                 @ 0225B508 b000c2e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, #4                   @ 0225B50C 0400a0e3
    str      r0, [sp]                 @ 0225B510 00008de5
    ldr      r1, [r5, #0x28]          @ 0225B514 281095e5
    mov      r0, r5                   @ 0225B518 0500a0e1
    mov      r2, r7                   @ 0225B51C 0720a0e1
    mov      r3, r6                   @ 0225B520 0630a0e1
    bl       sub_0202DD64             @ 0225B524 0e4af7eb
    ldr      r0, [pc, #0xa4]          @ 0225B528 a4009fe5
    mov      r1, #1                   @ 0225B52C 0110a0e3
    ldr      r0, [r0]                 @ 0225B530 000090e5
    cmp      r8, #1                   @ 0225B534 010058e3
    str      r5, [r5, #0x18]          @ 0225B538 185085e5
    add      r0, r0, r4, lsl #3       @ 0225B53C 840180e0
    str      r0, [r5, #0x1c]          @ 0225B540 1c0085e5
    str      r1, [r5, #0x20]          @ 0225B544 201085e5
    str      r1, [r5, #0x24]          @ 0225B548 241085e5
    bne      loc_0225B558             @ 0225B54C 0100001a
    bl       display_02002004         @ 0225B550 ab9af6eb
    b        loc_0225B55C             @ 0225B554 000000ea
loc_0225B558:
    bl       display_02001FD0         @ 0225B558 9c9af6eb
loc_0225B55C:
    ldr      r1, [pc, #0x88]          @ 0225B55C 88109fe5 | ptr 0x0226048C
    lsl      r2, r8, #1               @ 0225B560 8820a0e1
    mov      r4, #0                   @ 0225B564 0040a0e3
    ldrh     ip, [r1, r2]             @ 0225B568 b2c091e1
    str      r4, [sp]                 @ 0225B56C 00408de5
    mov      r1, #0x20                @ 0225B570 2010a0e3
    str      r1, [sp, #4]             @ 0225B574 04108de5
    mov      r1, r7                   @ 0225B578 0710a0e1
    mov      r2, r6                   @ 0225B57C 0620a0e1
    mov      r3, r4                   @ 0225B580 0430a0e1
    str      ip, [sp, #8]             @ 0225B584 08c08de5
    mov      r6, #0xf                 @ 0225B588 0f60a0e3
    str      r6, [sp, #0xc]           @ 0225B58C 0c608de5
    bl       sub_0202DE18             @ 0225B590 204af7eb
    mov      r0, r5                   @ 0225B594 0500a0e1
    mov      r1, r4                   @ 0225B598 0410a0e1
    bl       sub_0225B948             @ 0225B59C e90000eb
    ldr      r0, [pc, #0x2c]          @ 0225B5A0 2c009fe5
    ldr      r1, [pc, #0x44]          @ 0225B5A4 44109fe5 | func pointer
    ldr      r2, [r0]                 @ 0225B5A8 002090e5
    mov      r0, #1                   @ 0225B5AC 0100a0e3
    add      r2, r2, #0x27c           @ 0225B5B0 9f2f82e2
    add      r2, r2, #0x400           @ 0225B5B4 012b82e2
    add      r2, r2, r8               @ 0225B5B8 082082e0
    mov      r3, #0xc8                @ 0225B5BC c830a0e3
    bl       sub_0225D0B4             @ 0225B5C0 bb0600eb
    str      r0, [r5, #0x2c]          @ 0225B5C4 2c0085e5
    mov      r0, r5                   @ 0225B5C8 0500a0e1
    add      sp, sp, #0x10            @ 0225B5CC 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0225B5D0 f081bde8
    .word    0x02264080          @ 0225B5D4
    .word    0x02260492          @ 0225B5D8
    .word    0x02260490          @ 0225B5DC
    .word    0x0000FFBF          @ 0225B5E0
    .word    0x04001008          @ 0225B5E4 | HW: Engine B display regs
    .word    0x04000008          @ 0225B5E8 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0x0226048C          @ 0225B5EC

@ ======================================================================
@ sub_0225B5F0  [thumb]  addr=0x0225B5F0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225B5F0:
    .thumb
    push     {r2, r4, r5, r6, r7, lr} @ 0225B5F0 f4b5
    lsls     r5, r4, #8               @ 0225B5F2 2502

@ ======================================================================
@ thunk_0225B5F4  [thumb]  addr=0x0225B5F4 size=0x88  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_0225B5F4:
    .thumb
    eors     r0, r6                   @ 0225B5F4 7040
    push.w   {r0, lr}                 @ 0225B5F6 2de90140
    b        loc_0225B93E             @ 0225B5FA a0e1
    .word    0xE5D40000          @ 0225B5FC
    .word    0xE3500000          @ 0225B600
    .word    0x08BD8070          @ 0225B604
    .word    0xE59F5068          @ 0225B608
    .word    0xE5951000          @ 0225B60C
    .word    0xE2810F9F          @ 0225B610
    .word    0xE2800B01          @ 0225B614
    .word    0xE1540000          @ 0225B618
    .word    0x1A000009          @ 0225B61C
    .word    0xE3A06A06          @ 0225B620
    .word    0xE5910638          @ 0225B624
    .word    0xE1A01006          @ 0225B628
    .word    0xEBF6AAC8          @ 0225B62C
    .word    0xE5950000          @ 0225B630
    .word    0xE1A02006          @ 0225B634
    .word    0xE5900638          @ 0225B638
    .word    0xE3A01000          @ 0225B63C
    .word    0xEBF69D1E          @ 0225B640
    .word    0xEA000008          @ 0225B644
    .word    0xE3A06A03          @ 0225B648
    .word    0xE5910668          @ 0225B64C
    .word    0xE1A01006          @ 0225B650
    .word    0xEBF6AABE          @ 0225B654
    .word    0xE5950000          @ 0225B658
    .word    0xE1A01006          @ 0225B65C
    .word    0xE5900668          @ 0225B660
    .word    0xE1A02006          @ 0225B664
    .word    0xEBF69D30          @ 0225B668
    .word    0xE3A00000          @ 0225B66C
    .word    0xE5C40000          @ 0225B670
    .word    0xE8BD8070          @ 0225B674
    .word    0x02264080          @ 0225B678

@ ======================================================================
@ sub_0225B67C  [arm]  addr=0x0225B67C size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0225D178, sub_0225BE6C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225B67C:
    .arm
    push     {r4, lr}                 @ 0225B67C 10402de9
    mov      r4, r0                   @ 0225B680 0040a0e1
    ldr      r1, [r4, #0x2c]          @ 0225B684 2c1094e5
    mov      r0, #1                   @ 0225B688 0100a0e3
    bl       thunk_0225D178           @ 0225B68C b90600eb
    ldr      r0, [pc, #0x40]          @ 0225B690 40009fe5
    ldr      r0, [r0]                 @ 0225B694 000090e5
    add      r0, r0, #0x610           @ 0225B698 610e80e2
    cmp      r4, r0                   @ 0225B69C 000054e1
    bne      loc_0225B6B8             @ 0225B6A0 0400001a
    bl       display_02002268         @ 0225B6A4 ef9af6eb
    mov      r1, r0                   @ 0225B6A8 0010a0e1
    mov      r0, #0                   @ 0225B6AC 0000a0e3
    mov      r2, #0x6000              @ 0225B6B0 062aa0e3
    b        loc_0225B6C8             @ 0225B6B4 030000ea
loc_0225B6B8:
    bl       display_02002268         @ 0225B6B8 ea9af6eb
    mov      r1, r0                   @ 0225B6BC 0010a0e1
    mov      r0, #0                   @ 0225B6C0 0000a0e3
    mov      r2, #0x3000              @ 0225B6C4 032aa0e3
loc_0225B6C8:
    bl       sub_02007E90             @ 0225B6C8 f0b1f6eb
    add      r0, r4, #0x28            @ 0225B6CC 280084e2
    bl       sub_0225BE6C             @ 0225B6D0 e50100eb
    pop      {r4, pc}                 @ 0225B6D4 1080bde8
    .word    0x02264080          @ 0225B6D8

@ ======================================================================
@ sub_0225B6DC  [arm]  addr=0x0225B6DC size=0x24  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 26 known site(s)
@ ======================================================================
sub_0225B6DC:
    .arm
    ldr      r2, [pc, #0x14]          @ 0225B6DC 14209fe5
    mov      r1, #0x30                @ 0225B6E0 3010a0e3
    ldr      r2, [r2]                 @ 0225B6E4 002092e5
    ldr      ip, [pc, #0xc]           @ 0225B6E8 0cc09fe5 | func pointer
    add      r2, r2, #0x610           @ 0225B6EC 612e82e2
    mla      r0, r1, r0, r2           @ 0225B6F0 912020e0
    bx       ip                       @ 0225B6F4 1cff2fe1
    .word    0x02264080          @ 0225B6F8
    .word    0x0225B67C          @ 0225B6FC | func pointer -> sub_0225B67C

@ ======================================================================
@ sub_0225B700  [arm]  addr=0x0225B700 size=0xA8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B700:
    .arm
    push     {r4, lr}                 @ 0225B700 10402de9
    sub      sp, sp, #0x10            @ 0225B704 10d04de2
    ldr      ip, [r0, #0x1c]          @ 0225B708 1cc090e5
    add      r4, sp, #0xc             @ 0225B70C 0c408de2
    ldr      ip, [ip]                 @ 0225B710 00c09ce5
    mov      lr, #0                   @ 0225B714 00e0a0e3
    ldr      ip, [ip, #8]             @ 0225B718 08c09ce5
    strb     lr, [r4]                 @ 0225B71C 00e0c4e5
    ldrb     ip, [ip, #7]             @ 0225B720 07c0dce5
    strb     lr, [r4, #1]             @ 0225B724 01e0c4e5
    cmp      ip, #7                   @ 0225B728 07005ce3
    addls    pc, pc, ip, lsl #2       @ 0225B72C 0cf18f90
    b        loc_0225B778             @ 0225B730 100000ea
    .word    0xEA000006          @ 0225B734
    .word    0xEA000008          @ 0225B738
    .word    0xEA000007          @ 0225B73C
    .word    0xEA000008          @ 0225B740
    .word    0xEA000007          @ 0225B744
    .word    0xEA000008          @ 0225B748
    .word    0xEA000007          @ 0225B74C
    .word    0xEAFFFFFF          @ 0225B750
    .word    0xE3A0C001          @ 0225B754
    .word    0xE5CDC00C          @ 0225B758
    .word    0xEA000005          @ 0225B75C
    .word    0xE3A0C001          @ 0225B760
    .word    0xEA000002          @ 0225B764
    .word    0xE24EC001          @ 0225B768
    .word    0xEAFFFFF9          @ 0225B76C
    .word    0xE24EC001          @ 0225B770
    .word    0xE5CDC00D          @ 0225B774
loc_0225B778:
    ldr      lr, [sp, #0x18]          @ 0225B778 18e09de5
    ldr      ip, [sp, #0x1c]          @ 0225B77C 1cc09de5
    str      lr, [sp]                 @ 0225B780 00e08de5
    ldrb     lr, [sp, #0xc]           @ 0225B784 0ce0dde5
    str      ip, [sp, #4]             @ 0225B788 04c08de5
    ldrb     ip, [sp, #0xd]           @ 0225B78C 0dc0dde5
    strb     lr, [sp, #8]             @ 0225B790 08e0cde5
    add      r0, r0, #0x18            @ 0225B794 180080e2
    strb     ip, [sp, #9]             @ 0225B798 09c0cde5
    bl       sub_0202E494             @ 0225B79C 3c4bf7eb
    add      sp, sp, #0x10            @ 0225B7A0 10d08de2
    pop      {r4, pc}                 @ 0225B7A4 1080bde8

@ ======================================================================
@ sub_0225B7A8  [arm]  addr=0x0225B7A8 size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B7A8:
    .arm
    push     {r3, lr}                 @ 0225B7A8 08402de9
    sub      sp, sp, #8               @ 0225B7AC 08d04de2
    ldrh     ip, [sp, #0x10]          @ 0225B7B0 b0c1dde1
    str      r3, [sp]                 @ 0225B7B4 00308de5
    ldr      r3, [pc, #0x20]          @ 0225B7B8 20309fe5
    str      ip, [sp, #4]             @ 0225B7BC 04c08de5
    ldr      lr, [r3]                 @ 0225B7C0 00e093e5
    ldr      ip, [sp, #0x14]          @ 0225B7C4 14c09de5
    mov      r3, r2                   @ 0225B7C8 0230a0e1
    mov      r2, r1                   @ 0225B7CC 0120a0e1
    add      r1, lr, ip, lsl #3       @ 0225B7D0 8c118ee0
    bl       sub_0202DC40             @ 0225B7D4 1949f7eb
    add      sp, sp, #8               @ 0225B7D8 08d08de2
    pop      {r3, pc}                 @ 0225B7DC 0880bde8
    .word    0x02264080          @ 0225B7E0

@ ======================================================================
@ sub_0225B7E4  [arm]  addr=0x0225B7E4 size=0xAC  category=unknown
@   - Contains a loop
@   - Calls: sub_0225B7A8
@   - Called from 6 known site(s)
@ ======================================================================
sub_0225B7E4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225B7E4 f84f2de9
    sub      sp, sp, #8               @ 0225B7E8 08d04de2
    ldr      r6, [sp, #0x34]          @ 0225B7EC 34609de5
    mov      sb, r1                   @ 0225B7F0 0190a0e1
    ldrh     r1, [r6]                 @ 0225B7F4 b010d6e1
    ldr      r7, [sp, #0x30]          @ 0225B7F8 30709de5
    ldr      r5, [sp, #0x38]          @ 0225B7FC 38509de5
    cmp      r1, #0                   @ 0225B800 000051e3
    mov      sl, r0                   @ 0225B804 00a0a0e1
    mov      r8, r2                   @ 0225B808 0280a0e1
    mov      fp, r3                   @ 0225B80C 03b0a0e1
    addeq    sp, sp, #8               @ 0225B810 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225B814 f88fbd08
loc_0225B818:
    ldr      r0, [pc, #0x68]          @ 0225B818 68009fe5
    ldr      r0, [r0]                 @ 0225B81C 000090e5
    add      r4, r0, r5, lsl #3       @ 0225B820 854180e0
    mov      r0, r4                   @ 0225B824 0400a0e1
    bl       sub_0202CD3C             @ 0225B828 4345f7eb
    mov      r1, r0                   @ 0225B82C 0010a0e1
    ldr      r0, [pc, #0x54]          @ 0225B830 54009fe5
    cmp      r1, r0                   @ 0225B834 000051e1
    ldreq    r0, [r4]                 @ 0225B838 00009405
    ldrheq   r1, [r0, #2]             @ 0225B83C b210d001
    mov      r0, r4                   @ 0225B840 0400a0e1
    bl       strlen_0202CD84          @ 0225B844 4e45f7eb
    ldrh     r1, [r6]                 @ 0225B848 b010d6e1
    mov      r2, r0                   @ 0225B84C 0020a0e1
    mov      r0, sl                   @ 0225B850 0a00a0e1
    stm      sp, {r1, r5}             @ 0225B854 22008de8
    ldrsb    r1, [r2, #2]             @ 0225B858 d210d2e1
    mov      r2, r8                   @ 0225B85C 0820a0e1
    mov      r3, fp                   @ 0225B860 0b30a0e1
    sub      r1, r7, r1               @ 0225B864 011047e0
    add      r1, sb, r1, asr #1       @ 0225B868 c11089e0
    bl       sub_0225B7A8             @ 0225B86C cdffffeb
    ldrh     r1, [r6, #2]!            @ 0225B870 b210f6e1
    add      sb, sb, r7               @ 0225B874 079089e0
    cmp      r1, #0                   @ 0225B878 000051e3
    bne      loc_0225B818             @ 0225B87C e5ffff1a
    add      sp, sp, #8               @ 0225B880 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225B884 f88fbde8
    .word    0x02264080          @ 0225B888
    .word    0x0000FFFF          @ 0225B88C

@ ======================================================================
@ sub_0225B890  [arm]  addr=0x0225B890 size=0xB8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 11 known site(s)
@ ======================================================================
sub_0225B890:
    .arm
    push     {r4, lr}                 @ 0225B890 10402de9
    sub      sp, sp, #0x18            @ 0225B894 18d04de2
    ldr      ip, [r0, #0x1c]          @ 0225B898 1cc090e5
    add      r4, sp, #0x14            @ 0225B89C 14408de2
    ldr      ip, [ip]                 @ 0225B8A0 00c09ce5
    mov      lr, #0                   @ 0225B8A4 00e0a0e3
    ldr      ip, [ip, #8]             @ 0225B8A8 08c09ce5
    strb     lr, [r4]                 @ 0225B8AC 00e0c4e5
    ldrb     ip, [ip, #7]             @ 0225B8B0 07c0dce5
    strb     lr, [r4, #1]             @ 0225B8B4 01e0c4e5
    cmp      ip, #7                   @ 0225B8B8 07005ce3
    addls    pc, pc, ip, lsl #2       @ 0225B8BC 0cf18f90
    b        loc_0225B908             @ 0225B8C0 100000ea
    .word    0xEA000006          @ 0225B8C4
    .word    0xEA000008          @ 0225B8C8
    .word    0xEA000007          @ 0225B8CC
    .word    0xEA000008          @ 0225B8D0
    .word    0xEA000007          @ 0225B8D4
    .word    0xEA000008          @ 0225B8D8
    .word    0xEA000007          @ 0225B8DC
    .word    0xEAFFFFFF          @ 0225B8E0
    .word    0xE3A0C001          @ 0225B8E4
    .word    0xE5CDC014          @ 0225B8E8
    .word    0xEA000005          @ 0225B8EC
    .word    0xE3A0C001          @ 0225B8F0
    .word    0xEA000002          @ 0225B8F4
    .word    0xE24EC001          @ 0225B8F8
    .word    0xEAFFFFF9          @ 0225B8FC
    .word    0xE24EC001          @ 0225B900
    .word    0xE5CDC015          @ 0225B904
loc_0225B908:
    ldr      lr, [sp, #0x20]          @ 0225B908 20e09de5
    ldr      ip, [sp, #0x24]          @ 0225B90C 24c09de5
    str      lr, [sp]                 @ 0225B910 00e08de5
    ldr      lr, [sp, #0x28]          @ 0225B914 28e09de5
    str      ip, [sp, #4]             @ 0225B918 04c08de5
    ldr      ip, [sp, #0x2c]          @ 0225B91C 2cc09de5
    str      lr, [sp, #8]             @ 0225B920 08e08de5
    ldrb     lr, [sp, #0x14]          @ 0225B924 14e0dde5
    str      ip, [sp, #0xc]           @ 0225B928 0cc08de5
    ldrb     ip, [sp, #0x15]          @ 0225B92C 15c0dde5
    strb     lr, [sp, #0x10]          @ 0225B930 10e0cde5
    add      r0, r0, #0x18            @ 0225B934 180080e2
    strb     ip, [sp, #0x11]          @ 0225B938 11c0cde5
    bl       sub_0202E5B8             @ 0225B93C 1d4bf7eb
    add      sp, sp, #0x18            @ 0225B940 18d08de2
    pop      {r4, pc}                 @ 0225B944 1080bde8

@ ======================================================================
@ sub_0225B948  [arm]  addr=0x0225B948 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_0225B948:
    .arm
    push     {r3, lr}                 @ 0225B948 08402de9
    ldr      r2, [r0, #0x14]          @ 0225B94C 142090e5
    ldr      r2, [r2, #4]             @ 0225B950 042092e5
    blx      r2                       @ 0225B954 32ff2fe1
    pop      {r3, pc}                 @ 0225B958 0880bde8

@ ======================================================================
@ sub_0225B95C  [arm]  addr=0x0225B95C size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0225AA14, sub_0225AA28, sub_0225AACC, sub_0225AC24
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225B95C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0225B95C f0472de9
    sub      sp, sp, #0x10            @ 0225B960 10d04de2
    mov      r8, r3                   @ 0225B964 0380a0e1
    mov      r4, r0                   @ 0225B968 0040a0e1
    mov      r7, #0                   @ 0225B96C 0070a0e3
    mov      sl, r1                   @ 0225B970 01a0a0e1
    mov      r0, r8                   @ 0225B974 0800a0e1
    mov      r1, r7                   @ 0225B978 0710a0e1
    mov      sb, r2                   @ 0225B97C 0290a0e1
    bl       thunk_0225AA14           @ 0225B980 23fcffeb
    sub      r5, r7, #1               @ 0225B984 015047e2
    mov      r6, r0                   @ 0225B988 0060a0e1
    mov      r0, r8                   @ 0225B98C 0800a0e1
    mov      r1, r5                   @ 0225B990 0510a0e1
    mov      r2, r7                   @ 0225B994 0720a0e1
    mov      r3, r7                   @ 0225B998 0730a0e1
    bl       sub_0225AA28             @ 0225B99C 21fcffeb
    mov      r0, r8                   @ 0225B9A0 0800a0e1
    mov      r1, r5                   @ 0225B9A4 0510a0e1
    mov      r2, r7                   @ 0225B9A8 0720a0e1
    mov      r3, #0xf                 @ 0225B9AC 0f30a0e3
    bl       sub_0225AACC             @ 0225B9B0 45fcffeb
    mov      r0, r8                   @ 0225B9B4 0800a0e1
    mov      r1, r5                   @ 0225B9B8 0510a0e1
    ldr      r2, [sp, #0x30]          @ 0225B9BC 30209de5
    bl       sub_0225AC24             @ 0225B9C0 97fcffeb
    str      sb, [sp]                 @ 0225B9C4 00908de5
    str      r7, [sp, #4]             @ 0225B9C8 04708de5
    mov      r0, r6                   @ 0225B9CC 0600a0e1
    mov      r3, sl                   @ 0225B9D0 0a30a0e1
    ldrh     r2, [r4, #0x2c]          @ 0225B9D4 bc22d4e1
    mov      r1, #2                   @ 0225B9D8 0210a0e3
    str      r2, [sp, #8]             @ 0225B9DC 08208de5
    str      r1, [sp, #0xc]           @ 0225B9E0 0c108de5
    ldrb     r1, [r4, #0x2e]          @ 0225B9E4 2e10d4e5
    ldrb     r2, [r4, #0x2f]          @ 0225B9E8 2f20d4e5
    bl       sub_0202DF80             @ 0225B9EC 6349f7eb
    add      sp, sp, #0x10            @ 0225B9F0 10d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0225B9F4 f087bde8

@ ======================================================================
@ sub_0225B9F8  [arm]  addr=0x0225B9F8 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 9 known site(s)
@ ======================================================================
sub_0225B9F8:
    .arm
    ldr      r1, [pc, #0x18]          @ 0225B9F8 18109fe5
    ldr      r2, [r1]                 @ 0225B9FC 002091e5
    add      r1, r2, #0x610           @ 0225BA00 611e82e2
    cmp      r0, r1                   @ 0225BA04 010050e1
    mov      r0, #1                   @ 0225BA08 0100a0e3
    strbeq   r0, [r2, #0x67c]         @ 0225BA0C 7c06c205
    strbne   r0, [r2, #0x67d]         @ 0225BA10 7d06c215
    bx       lr                       @ 0225BA14 1eff2fe1
    .word    0x02264080          @ 0225BA18

@ ======================================================================
@ thunk_0225BA1C  [arm]  addr=0x0225BA1C size=0x24  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0225BA1C:
    .arm
    strh     r0, [r2]                 @ 0225BA1C b000c2e1
    strh     r1, [r2, #2]             @ 0225BA20 b210c2e1
    bx       lr                       @ 0225BA24 1eff2fe1
    .word    0xE59DC000          @ 0225BA28
    .word    0xE1CC00B0          @ 0225BA2C
    .word    0xE1CC10B2          @ 0225BA30
    .word    0xE1CC20B4          @ 0225BA34
    .word    0xE1CC30B6          @ 0225BA38
    .word    0xE12FFF1E          @ 0225BA3C

@ ======================================================================
@ sub_0225BA40  [arm]  addr=0x0225BA40 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 20 known site(s)
@ ======================================================================
sub_0225BA40:
    .arm
    push     {r3, lr}                 @ 0225BA40 08402de9
    ldrh     lr, [r0]                 @ 0225BA44 b0e0d0e1
    ldrh     ip, [r0, #2]             @ 0225BA48 b2c0d0e1
    ldrh     r3, [r1]                 @ 0225BA4C b030d1e1
    ldrh     r0, [r1, #2]             @ 0225BA50 b200d1e1
    strh     lr, [r2]                 @ 0225BA54 b0e0c2e1
    add      r1, lr, r3               @ 0225BA58 03108ee0
    add      r0, ip, r0               @ 0225BA5C 00008ce0
    strh     ip, [r2, #2]             @ 0225BA60 b2c0c2e1
    strh     r1, [r2, #4]             @ 0225BA64 b410c2e1
    strh     r0, [r2, #6]             @ 0225BA68 b600c2e1
    pop      {r3, pc}                 @ 0225BA6C 0880bde8

@ ======================================================================
@ gx_disp_layers_on  [arm]  addr=0x0225BA70 size=0x54  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 36 known site(s)
@ ======================================================================
gx_disp_layers_on:
    .arm
    cmp      r0, #1                   @ 0225BA70 010050e3
    bne      loc_0225BA9C             @ 0225BA74 0800001a
    ldr      r3, [pc, #0x40]          @ 0225BA78 40309fe5 | HW: Engine B display regs
    ldr      r2, [r3]                 @ 0225BA7C 002093e5 | HW: Engine B display regs
    ldr      r0, [r3]                 @ 0225BA80 000093e5 | HW: Engine B display regs
    and      ip, r2, #0x1f00          @ 0225BA84 1fcc02e2
    bic      r2, r0, #0x1f00          @ 0225BA88 1f2cc0e3
    orr      r0, r1, ip, lsr #8       @ 0225BA8C 2c0481e1
    orr      r0, r2, r0, lsl #8       @ 0225BA90 000482e1
    str      r0, [r3]                 @ 0225BA94 000083e5 | HW: Engine B display regs
    bx       lr                       @ 0225BA98 1eff2fe1
loc_0225BA9C:
    mov      r3, #0x4000000           @ 0225BA9C 0133a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r3]                 @ 0225BAA0 002093e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r3]                 @ 0225BAA4 000093e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      ip, r2, #0x1f00          @ 0225BAA8 1fcc02e2
    bic      r2, r0, #0x1f00          @ 0225BAAC 1f2cc0e3
    orr      r0, r1, ip, lsr #8       @ 0225BAB0 2c0481e1
    orr      r0, r2, r0, lsl #8       @ 0225BAB4 000482e1
    str      r0, [r3]                 @ 0225BAB8 000083e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bx       lr                       @ 0225BABC 1eff2fe1
    .word    0x04001000          @ 0225BAC0 | HW: Engine B display regs

@ ======================================================================
@ gx_disp_layers_off  [arm]  addr=0x0225BAC4 size=0x5C  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 31 known site(s)
@ ======================================================================
gx_disp_layers_off:
    .arm
    cmp      r0, #1                   @ 0225BAC4 010050e3
    bne      loc_0225BAF4             @ 0225BAC8 0900001a
    ldr      r3, [pc, #0x48]          @ 0225BACC 48309fe5 | HW: Engine B display regs
    mvn      r0, r1                   @ 0225BAD0 0100e0e1
    ldr      r2, [r3]                 @ 0225BAD4 002093e5 | HW: Engine B display regs
    ldr      r1, [r3]                 @ 0225BAD8 001093e5 | HW: Engine B display regs
    and      r2, r2, #0x1f00          @ 0225BADC 1f2c02e2
    bic      r1, r1, #0x1f00          @ 0225BAE0 1f1cc1e3
    and      r0, r0, r2, lsr #8       @ 0225BAE4 220400e0
    orr      r0, r1, r0, lsl #8       @ 0225BAE8 000481e1
    str      r0, [r3]                 @ 0225BAEC 000083e5 | HW: Engine B display regs
    bx       lr                       @ 0225BAF0 1eff2fe1
loc_0225BAF4:
    mov      r3, #0x4000000           @ 0225BAF4 0133a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r3]                 @ 0225BAF8 000093e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r3]                 @ 0225BAFC 002093e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      ip, r0, #0x1f00          @ 0225BB00 1fcc00e2
    mvn      r0, r1                   @ 0225BB04 0100e0e1
    bic      r1, r2, #0x1f00          @ 0225BB08 1f1cc2e3
    and      r0, r0, ip, lsr #8       @ 0225BB0C 2c0400e0
    orr      r0, r1, r0, lsl #8       @ 0225BB10 000481e1
    str      r0, [r3]                 @ 0225BB14 000083e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bx       lr                       @ 0225BB18 1eff2fe1
    .word    0x04001000          @ 0225BB1C | HW: Engine B display regs

