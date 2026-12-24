@ FILE 073_format_020CB308.s  addr=0x020CB308-0x020CC0B4  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_020CB308  [arm]  addr=0x020CB308 size=0x258  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020CAEE0, sub_020CB560
@   - Called from 6 known site(s)
@ ======================================================================
sub_020CB308:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020CB308 f0412de9
    mov      r5, r1                   @ 020CB30C 0150a0e1
    mov      r6, r0                   @ 020CB310 0060a0e1
    mov      r8, r2                   @ 020CB314 0280a0e1
    mov      r7, #0x8c                @ 020CB318 8c70a0e3
    cmp      r5, #1                   @ 020CB31C 010055e3
    pople    {r4, r5, r6, r7, r8, pc} @ 020CB320 f081bdd8
    mov      r2, #3                   @ 020CB324 0320a0e3
    bl       sub_020CAEE0             @ 020CB328 ecfeffeb
    mov      r4, #0                   @ 020CB32C 0040a0e3
    mov      r0, r6                   @ 020CB330 0600a0e1
    mov      r1, r5                   @ 020CB334 0510a0e1
    mov      r2, r4                   @ 020CB338 0420a0e1
    bl       sub_020CAEE0             @ 020CB33C e7feffeb
    mov      r0, r6                   @ 020CB340 0600a0e1
    mov      r1, r5                   @ 020CB344 0510a0e1
    mov      r2, #1                   @ 020CB348 0120a0e3
    bl       sub_020CAEE0             @ 020CB34C e3feffeb
    mov      r0, r6                   @ 020CB350 0600a0e1
    mov      r1, r5                   @ 020CB354 0510a0e1
    mov      r2, #2                   @ 020CB358 0220a0e3
    bl       sub_020CAEE0             @ 020CB35C dffeffeb
    mov      r0, r6                   @ 020CB360 0600a0e1
    mov      r1, r5                   @ 020CB364 0510a0e1
    mov      r2, #4                   @ 020CB368 0420a0e3
    bl       sub_020CAEE0             @ 020CB36C dbfeffeb
    cmp      r8, #3                   @ 020CB370 030058e3
    addls    pc, pc, r8, lsl #2       @ 020CB374 08f18f90
    b        loc_020CB518             @ 020CB378 660000ea
    .word    0xEA000002          @ 020CB37C
    .word    0xEA00001A          @ 020CB380
    .word    0xEA000032          @ 020CB384
    .word    0xEA00004A          @ 020CB388
    .word    0xE3550000          @ 020CB38C
    .word    0xDA000060          @ 020CB390
    .word    0xE1016784          @ 020CB394
    .word    0xE1D108F0          @ 020CB398
    .word    0xE1D1E7FE          @ 020CB39C
    .word    0xE1D187FC          @ 020CB3A0
    .word    0xE1A00C00          @ 020CB3A4
    .word    0xE180280E          @ 020CB3A8
    .word    0xE1D138F4          @ 020CB3AC
    .word    0xE182C408          @ 020CB3B0
    .word    0xE2842001          @ 020CB3B4
    .word    0xE1A02802          @ 020CB3B8
    .word    0xE18C4003          @ 020CB3BC
    .word    0xE1A0CFC0          @ 020CB3C0
    .word    0xE1A0080E          @ 020CB3C4
    .word    0xE18CCFC0          @ 020CB3C8
    .word    0xE1A00408          @ 020CB3CC
    .word    0xE18C0FC0          @ 020CB3D0
    .word    0xE581406C          @ 020CB3D4
    .word    0xE1800FC3          @ 020CB3D8
    .word    0xE5810070          @ 020CB3DC
    .word    0xE1550842          @ 020CB3E0
    .word    0xE1A04842          @ 020CB3E4
    .word    0xCAFFFFE9          @ 020CB3E8
    .word    0xEA000049          @ 020CB3EC
    .word    0xE3550000          @ 020CB3F0
    .word    0xDA000047          @ 020CB3F4
    .word    0xE1016784          @ 020CB3F8
    .word    0xE1D107FE          @ 020CB3FC
    .word    0xE1D1E7FC          @ 020CB400
    .word    0xE1D188F2          @ 020CB404
    .word    0xE1A00C00          @ 020CB408
    .word    0xE180280E          @ 020CB40C
    .word    0xE1D138F4          @ 020CB410
    .word    0xE182C408          @ 020CB414
    .word    0xE2842001          @ 020CB418
    .word    0xE1A02802          @ 020CB41C
    .word    0xE18C4003          @ 020CB420
    .word    0xE1A0CFC0          @ 020CB424
    .word    0xE1A0080E          @ 020CB428
    .word    0xE18CCFC0          @ 020CB42C
    .word    0xE1A00408          @ 020CB430
    .word    0xE18C0FC0          @ 020CB434
    .word    0xE581406C          @ 020CB438
    .word    0xE1800FC3          @ 020CB43C
    .word    0xE5810070          @ 020CB440
    .word    0xE1550842          @ 020CB444
    .word    0xE1A04842          @ 020CB448
    .word    0xCAFFFFE9          @ 020CB44C
    .word    0xEA000030          @ 020CB450
    .word    0xE3550000          @ 020CB454
    .word    0xDA00002E          @ 020CB458
    .word    0xE1016784          @ 020CB45C
    .word    0xE1D108F2          @ 020CB460
    .word    0xE1D1E7FE          @ 020CB464
    .word    0xE1D187FC          @ 020CB468
    .word    0xE1A00C00          @ 020CB46C
    .word    0xE180280E          @ 020CB470
    .word    0xE1D138F4          @ 020CB474
    .word    0xE182C408          @ 020CB478
    .word    0xE2842001          @ 020CB47C
    .word    0xE1A02802          @ 020CB480
    .word    0xE18C4003          @ 020CB484
    .word    0xE1A0CFC0          @ 020CB488
    .word    0xE1A0080E          @ 020CB48C
    .word    0xE18CCFC0          @ 020CB490
    .word    0xE1A00408          @ 020CB494
    .word    0xE18C0FC0          @ 020CB498
    .word    0xE581406C          @ 020CB49C
    .word    0xE1800FC3          @ 020CB4A0
    .word    0xE5810070          @ 020CB4A4
    .word    0xE1550842          @ 020CB4A8
    .word    0xE1A04842          @ 020CB4AC
    .word    0xCAFFFFE9          @ 020CB4B0
    .word    0xEA000017          @ 020CB4B4
    .word    0xE3550000          @ 020CB4B8
    .word    0xDA000015          @ 020CB4BC
    .word    0xE1016784          @ 020CB4C0
    .word    0xE1D107FC          @ 020CB4C4
    .word    0xE1D187FE          @ 020CB4C8
    .word    0xE1D1C8F0          @ 020CB4CC
    .word    0xE1A00C00          @ 020CB4D0
    .word    0xE1802808          @ 020CB4D4
    .word    0xE1D138F4          @ 020CB4D8
    .word    0xE182E40C          @ 020CB4DC
    .word    0xE2842001          @ 020CB4E0
    .word    0xE1A02802          @ 020CB4E4
    .word    0xE18E4003          @ 020CB4E8
    .word    0xE1A0EFC0          @ 020CB4EC
    .word    0xE1A00808          @ 020CB4F0
    .word    0xE18E8FC0          @ 020CB4F4
    .word    0xE1A0040C          @ 020CB4F8
    .word    0xE1880FC0          @ 020CB4FC
    .word    0xE581406C          @ 020CB500
    .word    0xE1800FC3          @ 020CB504
    .word    0xE5810070          @ 020CB508
    .word    0xE1550842          @ 020CB50C
    .word    0xE1A04842          @ 020CB510
    .word    0xCAFFFFE9          @ 020CB514
loc_020CB518:
    cmp      r5, #0                   @ 020CB518 000055e3
    mov      r3, #0                   @ 020CB51C 0030a0e3
    ble      sub_020CB560             @ 020CB520 0e0000da
loc_020CB524:
    smlabb   r1, r3, r7, r6           @ 020CB524 836701e1
    ldr      r0, [r1, #0x78]          @ 020CB528 780091e5
    ldr      r2, [r1, #0x74]          @ 020CB52C 742091e5
    cmp      r0, #0                   @ 020CB530 000050e3
    cmpeq    r2, #0                   @ 020CB534 00005203
    mvneq    r0, #0                   @ 020CB538 0000e003
    streq    r0, [r1, #0x6c]          @ 020CB53C 6c008105
    moveq    r0, #0                   @ 020CB540 0000a003
    streq    r0, [r1, #0x70]          @ 020CB544 70008105
    beq      sub_020CB560             @ 020CB548 0400000a
    add      r0, r3, #1               @ 020CB54C 010083e2
    lsl      r0, r0, #0x10            @ 020CB550 0008a0e1
    cmp      r5, r0, asr #16          @ 020CB554 400855e1
    asr      r3, r0, #0x10            @ 020CB558 4038a0e1
    bgt      loc_020CB524             @ 020CB55C f0ffffca

@ ======================================================================
@ sub_020CB560  [arm]  addr=0x020CB560 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CAEE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CB560:
    .arm
    mov      r0, r6                   @ 020CB560 0600a0e1
    mov      r1, r5                   @ 020CB564 0510a0e1
    mov      r2, #5                   @ 020CB568 0520a0e3
    bl       sub_020CAEE0             @ 020CB56C 5bfeffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 020CB570 f081bde8

@ ======================================================================
@ msg_copy_string_pack1  [arm]  addr=0x020CB574 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: msg_alloc_slot, msg_load_pack, msg_get_string, strcpy, msg_free_slot
@   - Called from 17 known site(s)
@ ======================================================================
msg_copy_string_pack1:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020CB574 f8402de9
    mov      r5, r2                   @ 020CB578 0250a0e1
    mov      r7, r0                   @ 020CB57C 0070a0e1
    mov      r6, r1                   @ 020CB580 0160a0e1
    bl       msg_alloc_slot           @ 020CB584 0f69ffeb
    mov      r4, r0                   @ 020CB588 0040a0e1
    mov      r2, r5                   @ 020CB58C 0520a0e1
    mov      r1, #1                   @ 020CB590 0110a0e3
    mov      r3, #0                   @ 020CB594 0030a0e3
    bl       msg_load_pack            @ 020CB598 2e68ffeb
    mov      r0, r4                   @ 020CB59C 0400a0e1
    mov      r1, r7                   @ 020CB5A0 0710a0e1
    bl       msg_get_string           @ 020CB5A4 b068ffeb
    mov      r1, r0                   @ 020CB5A8 0010a0e1
    mov      r0, r6                   @ 020CB5AC 0600a0e1
    bl       strcpy                   @ 020CB5B0 a13dfdeb
    mov      r0, r4                   @ 020CB5B4 0400a0e1
    bl       msg_free_slot            @ 020CB5B8 9668ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020CB5BC f880bde8

@ ======================================================================
@ sub_020CB5C0  [arm]  addr=0x020CB5C0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: msg_alloc_slot, msg_setup_pack3_slot6, format_021064D8, strcpy, thunk_02106530
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CB5C0:
    .arm
    push     {r3, r4, r5, lr}         @ 020CB5C0 38402de9
    mov      r5, r0                   @ 020CB5C4 0050a0e1
    mov      r4, r1                   @ 020CB5C8 0140a0e1
    bl       msg_alloc_slot           @ 020CB5CC fd68ffeb
    mov      r0, r5                   @ 020CB5D0 0500a0e1
    bl       msg_setup_pack3_slot6    @ 020CB5D4 adeb00eb
    mov      r0, r5                   @ 020CB5D8 0500a0e1
    bl       format_021064D8          @ 020CB5DC bdeb00eb
    mov      r1, r0                   @ 020CB5E0 0010a0e1
    mov      r0, r4                   @ 020CB5E4 0400a0e1
    bl       strcpy                   @ 020CB5E8 933dfdeb
    bl       thunk_02106530           @ 020CB5EC cfeb00eb
    pop      {r3, r4, r5, pc}         @ 020CB5F0 3880bde8

@ ======================================================================
@ sub_020CB5F4  [arm]  addr=0x020CB5F4 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE46C, sub_020AE4C4, sub_020AE508
@   - Called from 7 known site(s)
@ ======================================================================
sub_020CB5F4:
    .arm
    push     {r4, r5, r6, lr}         @ 020CB5F4 70402de9
    mov      r6, r0                   @ 020CB5F8 0060a0e1
    mov      r5, r1                   @ 020CB5FC 0150a0e1
    mov      r4, #6                   @ 020CB600 0640a0e3
    bl       sub_020AE46C             @ 020CB604 988bffeb
    cmp      r0, #1                   @ 020CB608 010050e3
    mov      r0, r6                   @ 020CB60C 0600a0e1
    mov      r1, r5                   @ 020CB610 0510a0e1
    mov      r2, #0                   @ 020CB614 0020a0e3
    moveq    r4, #0                   @ 020CB618 0040a003
    bl       sub_020AE4C4             @ 020CB61C a88bffeb
    cmp      r0, #1                   @ 020CB620 010050e3
    mov      r0, r6                   @ 020CB624 0600a0e1
    mov      r1, r5                   @ 020CB628 0510a0e1
    mov      r2, #1                   @ 020CB62C 0120a0e3
    moveq    r4, #1                   @ 020CB630 0140a003
    bl       sub_020AE4C4             @ 020CB634 a28bffeb
    cmp      r0, #1                   @ 020CB638 010050e3
    mov      r0, r6                   @ 020CB63C 0600a0e1
    mov      r1, r5                   @ 020CB640 0510a0e1
    mov      r2, #2                   @ 020CB644 0220a0e3
    moveq    r4, #2                   @ 020CB648 0240a003
    bl       sub_020AE4C4             @ 020CB64C 9c8bffeb
    cmp      r0, #1                   @ 020CB650 010050e3
    mov      r0, r6                   @ 020CB654 0600a0e1
    mov      r1, r5                   @ 020CB658 0510a0e1
    mov      r2, #3                   @ 020CB65C 0320a0e3
    moveq    r4, #3                   @ 020CB660 0340a003
    bl       sub_020AE4C4             @ 020CB664 968bffeb
    cmp      r0, #1                   @ 020CB668 010050e3
    mov      r0, r6                   @ 020CB66C 0600a0e1
    mov      r1, r5                   @ 020CB670 0510a0e1
    moveq    r4, #4                   @ 020CB674 0440a003
    bl       sub_020AE508             @ 020CB678 a28bffeb
    cmp      r0, #1                   @ 020CB67C 010050e3
    moveq    r4, #5                   @ 020CB680 0540a003
    mov      r0, r4                   @ 020CB684 0400a0e1
    pop      {r4, r5, r6, pc}         @ 020CB688 7080bde8

@ ======================================================================
@ sub_020CB68C  [arm]  addr=0x020CB68C size=0xE8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CB68C:
    .arm
    push     {r4, lr}                 @ 020CB68C 10402de9
    mov      r4, r1                   @ 020CB690 0140a0e1
    cmp      r0, #8                   @ 020CB694 080050e3
    addls    pc, pc, r0, lsl #2       @ 020CB698 00f18f90
    pop      {r4, pc}                 @ 020CB69C 1080bde8
    .word    0xEA000007          @ 020CB6A0
    .word    0xEA00000A          @ 020CB6A4
    .word    0xEA00000F          @ 020CB6A8
    .word    0xEA000014          @ 020CB6AC
    .word    0xEA000019          @ 020CB6B0
    .word    0xEA00001E          @ 020CB6B4
    .word    0xEA000021          @ 020CB6B8
    .word    0xEA000024          @ 020CB6BC
    .word    0xEA000027          @ 020CB6C0
    .word    0xE3A00003          @ 020CB6C4
    .word    0xE3A02006          @ 020CB6C8
    .word    0xEBFFFFA8          @ 020CB6CC
    .word    0xE8BD8010          @ 020CB6D0
    .word    0xE3A00000          @ 020CB6D4
    .word    0xEBFF8C6D          @ 020CB6D8
    .word    0xE1A01000          @ 020CB6DC
    .word    0xE1A00004          @ 020CB6E0
    .word    0xEBFD4C30          @ 020CB6E4
    .word    0xE8BD8010          @ 020CB6E8
    .word    0xE3A00001          @ 020CB6EC
    .word    0xEBFF8C67          @ 020CB6F0
    .word    0xE1A01000          @ 020CB6F4
    .word    0xE1A00004          @ 020CB6F8
    .word    0xEBFD4C2A          @ 020CB6FC
    .word    0xE8BD8010          @ 020CB700
    .word    0xE3A00002          @ 020CB704
    .word    0xEBFF8C61          @ 020CB708
    .word    0xE1A01000          @ 020CB70C
    .word    0xE1A00004          @ 020CB710
    .word    0xEBFD4C24          @ 020CB714
    .word    0xE8BD8010          @ 020CB718
    .word    0xE3A00003          @ 020CB71C
    .word    0xEBFF8C5B          @ 020CB720
    .word    0xE1A01000          @ 020CB724
    .word    0xE1A00004          @ 020CB728
    .word    0xEBFD4C1E          @ 020CB72C
    .word    0xE8BD8010          @ 020CB730
    .word    0xE3A00005          @ 020CB734
    .word    0xE3A02006          @ 020CB738
    .word    0xEBFFFF8C          @ 020CB73C
    .word    0xE8BD8010          @ 020CB740
    .word    0xE3A00004          @ 020CB744
    .word    0xE3A02006          @ 020CB748
    .word    0xEBFFFF88          @ 020CB74C
    .word    0xE8BD8010          @ 020CB750
    .word    0xE3A00006          @ 020CB754
    .word    0xE1A02000          @ 020CB758
    .word    0xEBFFFF84          @ 020CB75C
    .word    0xE8BD8010          @ 020CB760
    .word    0xE3A00032          @ 020CB764
    .word    0xE3A02006          @ 020CB768
    .word    0xEBFFFF80          @ 020CB76C
    .word    0xE8BD8010          @ 020CB770

@ ======================================================================
@ sub_020CB774  [arm]  addr=0x020CB774 size=0xB0  category=unknown
@   - Contains a loop
@   - Calls: save_digimon_find_slot, save_digimon_get, species_get_info, sub_020CB5F4, sub_020AE38C, sub_020CB824
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CB774:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020CB774 f8402de9
    mov      r6, r0                   @ 020CB778 0060a0e1
    mov      r4, r1                   @ 020CB77C 0140a0e1
    bl       save_digimon_find_slot   @ 020CB780 9e89ffeb
    bl       save_digimon_get         @ 020CB784 b689ffeb
    mov      r5, r0                   @ 020CB788 0050a0e1
    ldrsh    r0, [r5, #0xc]           @ 020CB78C fc00d5e1
    bl       species_get_info         @ 020CB790 1084ffeb
    ldr      r0, [r5, #0x24]          @ 020CB794 240095e5
    tst      r0, #4                   @ 020CB798 040010e3
    movne    r0, #1                   @ 020CB79C 0100a013
    popne    {r3, r4, r5, r6, r7, pc} @ 020CB7A0 f880bd18
    mov      r0, r6                   @ 020CB7A4 0600a0e1
    mov      r1, r4                   @ 020CB7A8 0410a0e1
    bl       sub_020CB5F4             @ 020CB7AC 90ffffeb
    movs     r7, r0                   @ 020CB7B0 0070b0e1
    bne      loc_020CB7F8             @ 020CB7B4 0f00001a
    mov      r6, #0                   @ 020CB7B8 0060a0e3
    sub      r0, r6, #1               @ 020CB7BC 010046e2
    bl       sub_020AE38C             @ 020CB7C0 f18affeb
    sub      r1, r6, #1               @ 020CB7C4 011046e2
    cmp      r0, r1                   @ 020CB7C8 010050e1
    beq      loc_020CB7EC             @ 020CB7CC 0600000a
    mvn      r4, #0                   @ 020CB7D0 0040e0e3
loc_020CB7D4:
    add      r1, r6, #1               @ 020CB7D4 011086e2
    lsl      r1, r1, #0x10            @ 020CB7D8 0118a0e1
    asr      r6, r1, #0x10            @ 020CB7DC 4168a0e1
    bl       sub_020AE38C             @ 020CB7E0 e98affeb
    cmp      r0, r4                   @ 020CB7E4 040050e1
    bne      loc_020CB7D4             @ 020CB7E8 f9ffff1a
loc_020CB7EC:
    cmp      r6, #1                   @ 020CB7EC 010056e3
    moveq    r0, #2                   @ 020CB7F0 0200a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 020CB7F4 f880bd08
loc_020CB7F8:
    cmp      r7, #1                   @ 020CB7F8 010057e3
    blt      sub_020CB824             @ 020CB7FC 080000ba
    cmp      r7, #4                   @ 020CB800 040057e3
    bgt      sub_020CB824             @ 020CB804 060000ca
    ldr      r0, [r5, #0x24]          @ 020CB808 240095e5
    tst      r0, #2                   @ 020CB80C 020010e3
    movne    r0, #3                   @ 020CB810 0300a013
    popne    {r3, r4, r5, r6, r7, pc} @ 020CB814 f880bd18
    tst      r0, #0x10                @ 020CB818 100010e3
    movne    r0, #4                   @ 020CB81C 0400a013
    popne    {r3, r4, r5, r6, r7, pc} @ 020CB820 f880bd18

@ ======================================================================
@ sub_020CB824  [arm]  addr=0x020CB824 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CB824:
    .arm
    mov      r0, #0                   @ 020CB824 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 020CB828 f880bde8

@ ======================================================================
@ sub_020CB82C  [arm]  addr=0x020CB82C size=0x19C  category=unknown
@   - General logic (not yet identified)
@   - Calls: save_digimon_find_slot, save_digimon_get, sub_020CB5F4, sub_020CB9C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CB82C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020CB82C f0472de9
    mov      sl, r2                   @ 020CB830 02a0a0e1
    mov      sb, r3                   @ 020CB834 0390a0e1
    mov      r8, r0                   @ 020CB838 0080a0e1
    mov      r7, r1                   @ 020CB83C 0170a0e1
    ldr      r6, [sp, #0x20]          @ 020CB840 20609de5
    bl       save_digimon_find_slot   @ 020CB844 6d89ffeb
    bl       save_digimon_get         @ 020CB848 8589ffeb
    cmp      sb, #0                   @ 020CB84C 000059e3
    mov      r4, r0                   @ 020CB850 0040a0e1
    cmpeq    sl, #0                   @ 020CB854 00005a03
    mov      r5, #0                   @ 020CB858 0050a0e3
    beq      loc_020CB874             @ 020CB85C 0400000a
    mov      r0, sl                   @ 020CB860 0a00a0e1
    mov      r1, sb                   @ 020CB864 0910a0e1
    bl       save_digimon_find_slot   @ 020CB868 6489ffeb
    bl       save_digimon_get         @ 020CB86C 7c89ffeb
    mov      r5, r0                   @ 020CB870 0050a0e1
loc_020CB874:
    cmp      r5, #0                   @ 020CB874 000055e3
    beq      loc_020CB88C             @ 020CB878 0300000a
    ldr      r0, [r5, #0x24]          @ 020CB87C 240095e5
    tst      r0, #0x10                @ 020CB880 100010e3
    movne    r0, #0xb                 @ 020CB884 0b00a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB888 f087bd18
loc_020CB88C:
    ldrsh    r0, [r4, #0xc]           @ 020CB88C fc00d4e1
    cmp      r0, #0x36                @ 020CB890 360050e3
    bge      loc_020CB908             @ 020CB894 1b0000aa
    cmp      r5, #0                   @ 020CB898 000055e3
    beq      loc_020CB8BC             @ 020CB89C 0600000a
    ldr      r0, [r5, #0x24]          @ 020CB8A0 240095e5
    tst      r0, #4                   @ 020CB8A4 040010e3
    movne    r0, #5                   @ 020CB8A8 0500a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB8AC f087bd18
    tst      r0, #2                   @ 020CB8B0 020010e3
    movne    r0, #0xa                 @ 020CB8B4 0a00a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB8B8 f087bd18
loc_020CB8BC:
    cmp      r6, #0                   @ 020CB8BC 000056e3
    moveq    r0, #1                   @ 020CB8C0 0100a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB8C4 f087bd08
    cmp      r6, #5                   @ 020CB8C8 050056e3
    moveq    r0, #2                   @ 020CB8CC 0200a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB8D0 f087bd08
    mov      r0, r8                   @ 020CB8D4 0800a0e1
    mov      r1, r7                   @ 020CB8D8 0710a0e1
    bl       sub_020CB5F4             @ 020CB8DC 44ffffeb
    cmp      r0, #6                   @ 020CB8E0 060050e3
    bne      loc_020CB8F8             @ 020CB8E4 0300001a
    cmp      r6, #6                   @ 020CB8E8 060056e3
    bne      loc_020CBA64             @ 020CB8EC 5c00001a
    mov      r0, #3                   @ 020CB8F0 0300a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB8F4 f087bde8
loc_020CB8F8:
    cmp      r6, r0                   @ 020CB8F8 000056e1
    bne      loc_020CBA64             @ 020CB8FC 5800001a
    mov      r0, #4                   @ 020CB900 0400a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB904 f087bde8
loc_020CB908:
    cmp      r5, #0                   @ 020CB908 000055e3
    beq      loc_020CB920             @ 020CB90C 0300000a
    ldr      r0, [r5, #0x24]          @ 020CB910 240095e5
    tst      r0, #4                   @ 020CB914 040010e3
    movne    r0, #5                   @ 020CB918 0500a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB91C f087bd18
loc_020CB920:
    mov      r0, r8                   @ 020CB920 0800a0e1
    mov      r1, r7                   @ 020CB924 0710a0e1
    bl       sub_020CB5F4             @ 020CB928 31ffffeb
    cmp      r0, #0                   @ 020CB92C 000050e3
    bne      loc_020CB978             @ 020CB930 1000001a
    cmp      r6, r0                   @ 020CB934 000056e1
    moveq    r0, #6                   @ 020CB938 0600a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB93C f087bd08
    cmp      r5, #0                   @ 020CB940 000055e3
    beq      loc_020CBA64             @ 020CB944 4600000a
    ldr      r0, [r5, #0x24]          @ 020CB948 240095e5
    tst      r0, #8                   @ 020CB94C 080010e3
    movne    r0, #0xd                 @ 020CB950 0d00a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB954 f087bd18
    tst      r0, #2                   @ 020CB958 020010e3
    movne    r0, #0xa                 @ 020CB95C 0a00a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB960 f087bd18
    ldrsh    r0, [r5, #0xc]           @ 020CB964 fc00d5e1
    cmp      r0, #0x36                @ 020CB968 360050e3
    bge      loc_020CBA64             @ 020CB96C 3c0000aa
    mov      r0, #7                   @ 020CB970 0700a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB974 f087bde8
loc_020CB978:
    cmp      r0, #1                   @ 020CB978 010050e3
    blt      sub_020CB9C8             @ 020CB97C 110000ba
    cmp      r0, #4                   @ 020CB980 040050e3
    bgt      sub_020CB9C8             @ 020CB984 0f0000ca
    cmp      r6, r0                   @ 020CB988 000056e1
    moveq    r0, #8                   @ 020CB98C 0800a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB990 f087bd08
    ldr      r0, [r4, #0x24]          @ 020CB994 240094e5
    tst      r0, #8                   @ 020CB998 080010e3
    beq      loc_020CB9AC             @ 020CB99C 0200000a
    cmp      r6, #0                   @ 020CB9A0 000056e3
    moveq    r0, #9                   @ 020CB9A4 0900a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB9A8 f087bd08
loc_020CB9AC:
    cmp      r5, #0                   @ 020CB9AC 000055e3
    beq      loc_020CBA64             @ 020CB9B0 2b00000a
    ldr      r0, [r5, #0x24]          @ 020CB9B4 240095e5
    tst      r0, #2                   @ 020CB9B8 020010e3
    beq      loc_020CBA64             @ 020CB9BC 2800000a
    mov      r0, #0xa                 @ 020CB9C0 0a00a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB9C4 f087bde8

@ ======================================================================
@ sub_020CB9C8  [arm]  addr=0x020CB9C8 size=0xA4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CB9C8:
    .arm
    cmp      r0, #5                   @ 020CB9C8 050050e3
    bne      loc_020CBA20             @ 020CB9CC 1300001a
    cmp      r6, #5                   @ 020CB9D0 050056e3
    moveq    r0, #0xc                 @ 020CB9D4 0c00a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB9D8 f087bd08
    ldr      r0, [r4, #0x24]          @ 020CB9DC 240094e5
    tst      r0, #8                   @ 020CB9E0 080010e3
    beq      loc_020CB9F4             @ 020CB9E4 0200000a
    cmp      r6, #0                   @ 020CB9E8 000056e3
    moveq    r0, #0xd                 @ 020CB9EC 0d00a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CB9F0 f087bd08
loc_020CB9F4:
    cmp      r5, #0                   @ 020CB9F4 000055e3
    beq      loc_020CBA64             @ 020CB9F8 1900000a
    ldr      r0, [r5, #0x24]          @ 020CB9FC 240095e5
    tst      r0, #2                   @ 020CBA00 020010e3
    movne    r0, #0xa                 @ 020CBA04 0a00a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CBA08 f087bd18
    ldrsh    r0, [r5, #0xc]           @ 020CBA0C fc00d5e1
    cmp      r0, #0x36                @ 020CBA10 360050e3
    bge      loc_020CBA64             @ 020CBA14 120000aa
    mov      r0, #0xe                 @ 020CBA18 0e00a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CBA1C f087bde8
loc_020CBA20:
    cmp      r0, #6                   @ 020CBA20 060050e3
    bne      loc_020CBA64             @ 020CBA24 0e00001a
    cmp      r6, #6                   @ 020CBA28 060056e3
    moveq    r0, #0xf                 @ 020CBA2C 0f00a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CBA30 f087bd08
    ldr      r0, [r4, #0x24]          @ 020CBA34 240094e5
    tst      r0, #8                   @ 020CBA38 080010e3
    beq      loc_020CBA4C             @ 020CBA3C 0200000a
    cmp      r6, #0                   @ 020CBA40 000056e3
    moveq    r0, #0xd                 @ 020CBA44 0d00a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CBA48 f087bd08
loc_020CBA4C:
    cmp      r5, #0                   @ 020CBA4C 000055e3
    beq      loc_020CBA64             @ 020CBA50 0300000a
    ldr      r0, [r5, #0x24]          @ 020CBA54 240095e5
    tst      r0, #2                   @ 020CBA58 020010e3
    movne    r0, #0xa                 @ 020CBA5C 0a00a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CBA60 f087bd18
loc_020CBA64:
    mov      r0, #0                   @ 020CBA64 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CBA68 f087bde8

@ ======================================================================
@ sub_020CBA6C  [arm]  addr=0x020CBA6C size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: save_digimon_find_slot, save_digimon_get, sub_020CB5F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CBA6C:
    .arm
    push     {r4, r5, r6, lr}         @ 020CBA6C 70402de9
    mov      r6, r0                   @ 020CBA70 0060a0e1
    mov      r5, r1                   @ 020CBA74 0150a0e1
    bl       save_digimon_find_slot   @ 020CBA78 e088ffeb
    bl       save_digimon_get         @ 020CBA7C f888ffeb
    mov      r4, r0                   @ 020CBA80 0040a0e1
    mov      r0, r6                   @ 020CBA84 0600a0e1
    mov      r1, r5                   @ 020CBA88 0510a0e1
    bl       sub_020CB5F4             @ 020CBA8C d8feffeb
    ldrsh    r1, [r4, #0xc]           @ 020CBA90 fc10d4e1
    cmp      r1, #0x36                @ 020CBA94 360051e3
    movlt    r0, #1                   @ 020CBA98 0100a0b3
    poplt    {r4, r5, r6, pc}         @ 020CBA9C 7080bdb8
    ldr      r1, [r4, #0x24]          @ 020CBAA0 241094e5
    tst      r1, #2                   @ 020CBAA4 020011e3
    movne    r0, #2                   @ 020CBAA8 0200a013
    popne    {r4, r5, r6, pc}         @ 020CBAAC 7080bd18
    tst      r1, #0x10                @ 020CBAB0 100011e3
    movne    r0, #3                   @ 020CBAB4 0300a013
    popne    {r4, r5, r6, pc}         @ 020CBAB8 7080bd18
    cmp      r0, #0                   @ 020CBABC 000050e3
    moveq    r0, #4                   @ 020CBAC0 0400a003
    movne    r0, #0                   @ 020CBAC4 0000a013
    pop      {r4, r5, r6, pc}         @ 020CBAC8 7080bde8

@ ======================================================================
@ sub_020CBACC  [arm]  addr=0x020CBACC size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CBACC:
    .arm
    push     {r3, lr}                 @ 020CBACC 08402de9
    mov      ip, r0                   @ 020CBAD0 00c0a0e1
    mov      r3, r1                   @ 020CBAD4 0130a0e1
    cmp      r2, #5                   @ 020CBAD8 050052e3
    addls    pc, pc, r2, lsl #2       @ 020CBADC 02f18f90
    pop      {r3, pc}                 @ 020CBAE0 0880bde8
    .word    0xEA000004          @ 020CBAE4
    .word    0xEA000005          @ 020CBAE8
    .word    0xEA000004          @ 020CBAEC
    .word    0xEA000003          @ 020CBAF0
    .word    0xEA000002          @ 020CBAF4
    .word    0xEA000006          @ 020CBAF8
    .word    0xEBFF8A45          @ 020CBAFC
    .word    0xE8BD8008          @ 020CBB00
    .word    0xE2420001          @ 020CBB04
    .word    0xE1A0100C          @ 020CBB08
    .word    0xE1A02003          @ 020CBB0C
    .word    0xEBFF8B80          @ 020CBB10
    .word    0xE8BD8008          @ 020CBB14
    .word    0xEBFF8C4E          @ 020CBB18
    .word    0xE8BD8008          @ 020CBB1C

@ ======================================================================
@ sub_020CBB20  [arm]  addr=0x020CBB20 size=0x98  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CBB20:
    .arm
    push     {r3, lr}                 @ 020CBB20 08402de9
    mov      ip, r0                   @ 020CBB24 00c0a0e1
    mov      r3, r1                   @ 020CBB28 0130a0e1
    cmp      r2, #5                   @ 020CBB2C 050052e3
    addls    pc, pc, r2, lsl #2       @ 020CBB30 02f18f90
    pop      {r3, pc}                 @ 020CBB34 0880bde8
    .word    0xEA000004          @ 020CBB38
    .word    0xEA000005          @ 020CBB3C
    .word    0xEA000004          @ 020CBB40
    .word    0xEA000003          @ 020CBB44
    .word    0xEA000002          @ 020CBB48
    .word    0xEA000006          @ 020CBB4C
    .word    0xEBFF8A27          @ 020CBB50
    .word    0xE8BD8008          @ 020CBB54
    .word    0xE2420001          @ 020CBB58
    .word    0xE1A0100C          @ 020CBB5C
    .word    0xE1A02003          @ 020CBB60
    .word    0xEBFF8B5C          @ 020CBB64
    .word    0xE8BD8008          @ 020CBB68
    .word    0xEBFF8C2F          @ 020CBB6C
    .word    0xE8BD8008          @ 020CBB70
    .word    0xE3510000          @ 020CBB74
    .word    0x03A00000          @ 020CBB78
    .word    0x012FFF1E          @ 020CBB7C
    .word    0xE3520000          @ 020CBB80
    .word    0xE2412001          @ 020CBB84
    .word    0xE3A0100A          @ 020CBB88
    .word    0x0A000003          @ 020CBB8C
    .word    0xE1012180          @ 020CBB90
    .word    0xE59F0014          @ 020CBB94
    .word    0xE7900101          @ 020CBB98
    .word    0xE12FFF1E          @ 020CBB9C
    .word    0xE1012180          @ 020CBBA0
    .word    0xE59F0008          @ 020CBBA4
    .word    0xE7900101          @ 020CBBA8
    .word    0xE12FFF1E          @ 020CBBAC
    .word    0x0226163C          @ 020CBBB0
    .word    0x022614D4          @ 020CBBB4

@ ======================================================================
@ sub_020CBBB8  [arm]  addr=0x020CBBB8 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CBBB8:
    .arm
    cmp      r1, #9                   @ 020CBBB8 090051e3
    movgt    r1, #9                   @ 020CBBBC 0910a0c3
    add      r3, r1, r1, lsl #3       @ 020CBBC0 813181e0
    mov      r1, #0x5a                @ 020CBBC4 5a10a0e3
    smlabb   r0, r0, r1, r3           @ 020CBBC8 803100e1
    add      r1, r2, r0               @ 020CBBCC 001082e0
    ldr      r0, [pc, #8]             @ 020CBBD0 08009fe5
    lsl      r1, r1, #1               @ 020CBBD4 8110a0e1
    ldrsh    r0, [r0, r1]             @ 020CBBD8 f10090e1
    bx       lr                       @ 020CBBDC 1eff2fe1
    .word    0x02261DF8          @ 020CBBE0

@ ======================================================================
@ sub_020CBBE4  [arm]  addr=0x020CBBE4 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CBBE4:
    .arm
    cmp      r1, #9                   @ 020CBBE4 090051e3
    movgt    r1, #9                   @ 020CBBE8 0910a0c3
    add      r3, r1, r1, lsl #3       @ 020CBBEC 813181e0
    mov      r1, #0x5a                @ 020CBBF0 5a10a0e3
    smlabb   r0, r0, r1, r3           @ 020CBBF4 803100e1
    add      r1, r2, r0               @ 020CBBF8 001082e0
    ldr      r0, [pc, #8]             @ 020CBBFC 08009fe5
    lsl      r1, r1, #1               @ 020CBC00 8110a0e1
    ldrsh    r0, [r0, r1]             @ 020CBC04 f10090e1
    bx       lr                       @ 020CBC08 1eff2fe1
    .word    0x022617A4          @ 020CBC0C

@ ======================================================================
@ sub_020CBC10  [arm]  addr=0x020CBC10 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CBC10:
    .arm
    add      r2, r0, r0, lsl #1       @ 020CBC10 802080e0
    ldr      r0, [pc, #8]             @ 020CBC14 08009fe5
    add      r1, r1, r2               @ 020CBC18 021081e0
    ldrb     r0, [r0, r1]             @ 020CBC1C 0100d0e7
    bx       lr                       @ 020CBC20 1eff2fe1
    .word    0x022614B8          @ 020CBC24

@ ======================================================================
@ thunk_020CBC28  [arm]  addr=0x020CBC28 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CBC28:
    .arm
    ldr      r1, [pc, #4]             @ 020CBC28 04109fe5
    ldrb     r0, [r1, r0]             @ 020CBC2C 0000d1e7
    bx       lr                       @ 020CBC30 1eff2fe1
    .word    0x022614AC          @ 020CBC34

@ ======================================================================
@ sub_020CBC38  [arm]  addr=0x020CBC38 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE8B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CBC38:
    .arm
    push     {r3, r4, r5, lr}         @ 020CBC38 38402de9
    mov      r5, r1                   @ 020CBC3C 0150a0e1
    mov      r4, r2                   @ 020CBC40 0240a0e1
    bl       sub_020AE8B8             @ 020CBC44 1b8bffeb
    cmp      r5, #0                   @ 020CBC48 000055e3
    bne      loc_020CBC6C             @ 020CBC4C 0600001a
    add      r1, r0, #0xa2            @ 020CBC50 a21080e2
    ldrb     r0, [r1, r4]             @ 020CBC54 0400d1e7
    cmp      r0, #0xa                 @ 020CBC58 0a0050e3
    movhi    r0, #0                   @ 020CBC5C 0000a083
    strbhi   r0, [r1, r4]             @ 020CBC60 0400c187
    ldrsb    r0, [r1, r4]             @ 020CBC64 d40091e1
    pop      {r3, r4, r5, pc}         @ 020CBC68 3880bde8
loc_020CBC6C:
    add      r1, r0, #0xab            @ 020CBC6C ab1080e2
    ldrb     r0, [r1, r4]             @ 020CBC70 0400d1e7
    cmp      r0, #0xa                 @ 020CBC74 0a0050e3
    movhi    r0, #0                   @ 020CBC78 0000a083
    strbhi   r0, [r1, r4]             @ 020CBC7C 0400c187
    ldrsb    r0, [r1, r4]             @ 020CBC80 d40091e1
    pop      {r3, r4, r5, pc}         @ 020CBC84 3880bde8

@ ======================================================================
@ sub_020CBC88  [arm]  addr=0x020CBC88 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE8B8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CBC88:
    .arm
    push     {r4, r5, r6, lr}         @ 020CBC88 70402de9
    mov      r5, r2                   @ 020CBC8C 0250a0e1
    mov      r6, r1                   @ 020CBC90 0160a0e1
    mov      r4, r3                   @ 020CBC94 0340a0e1
    bl       sub_020AE8B8             @ 020CBC98 068bffeb
    add      r0, r0, r5               @ 020CBC9C 050080e0
    cmp      r6, #0                   @ 020CBCA0 000056e3
    strbeq   r4, [r0, #0xa2]          @ 020CBCA4 a240c005
    strbne   r4, [r0, #0xab]          @ 020CBCA8 ab40c015
    pop      {r4, r5, r6, pc}         @ 020CBCAC 7080bde8

@ ======================================================================
@ sub_020CBCB0  [arm]  addr=0x020CBCB0 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: digimon_uid_valid, mi_cpu_fill8, mi_cpu_copy8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CBCB0:
    .arm
    push     {r4, r5, r6, lr}         @ 020CBCB0 70402de9
    mov      r5, r1                   @ 020CBCB4 0150a0e1
    mov      r6, r0                   @ 020CBCB8 0060a0e1
    mov      r0, r5                   @ 020CBCBC 0500a0e1
    mov      r4, r2                   @ 020CBCC0 0240a0e1
    bl       digimon_uid_valid        @ 020CBCC4 6f88ffeb
    cmp      r0, #0                   @ 020CBCC8 000050e3
    bne      loc_020CBCEC             @ 020CBCCC 0600001a
    mvn      r3, #0                   @ 020CBCD0 0030e0e3
    mov      r0, r6                   @ 020CBCD4 0600a0e1
    mov      r1, #0                   @ 020CBCD8 0010a0e3
    mov      r2, #0x34                @ 020CBCDC 3420a0e3
    strh     r3, [r6]                 @ 020CBCE0 b030c6e1
    bl       mi_cpu_fill8             @ 020CBCE4 a7f0fceb
    pop      {r4, r5, r6, pc}         @ 020CBCE8 7080bde8
loc_020CBCEC:
    ldrsh    r3, [r5, #0xc]           @ 020CBCEC fc30d5e1
    add      r0, r5, #0xe             @ 020CBCF0 0e0085e2
    add      r1, r6, #2               @ 020CBCF4 021086e2
    mov      r2, #0x12                @ 020CBCF8 1220a0e3
    strh     r3, [r6]                 @ 020CBCFC b030c6e1
    bl       mi_cpu_copy8             @ 020CBD00 fef0fceb
    mov      r0, #0x64                @ 020CBD04 6400a0e3
    strh     r0, [r6, #0x16]          @ 020CBD08 b601c6e1
    ldrsh    r0, [r5, #0x30]          @ 020CBD0C f003d5e1
    strh     r0, [r6, #0x18]          @ 020CBD10 b801c6e1
    ldrsh    r0, [r5, #0x32]          @ 020CBD14 f203d5e1
    strh     r0, [r6, #0x1a]          @ 020CBD18 ba01c6e1
    ldrsh    r0, [r5, #0x34]          @ 020CBD1C f403d5e1
    strh     r0, [r6, #0x1c]          @ 020CBD20 bc01c6e1
    ldrsh    r0, [r5, #0x2a]          @ 020CBD24 fa02d5e1
    str      r0, [r6, #0x20]          @ 020CBD28 200086e5
    ldrsh    r0, [r5, #0x2e]          @ 020CBD2C fe02d5e1
    strh     r0, [r6, #0x24]          @ 020CBD30 b402c6e1
    ldrsh    r0, [r5, #0x46]          @ 020CBD34 f604d5e1
    strh     r0, [r6, #0x26]          @ 020CBD38 b602c6e1
    ldrsh    r0, [r5, #0x48]          @ 020CBD3C f804d5e1
    strh     r0, [r6, #0x28]          @ 020CBD40 b802c6e1
    ldrsh    r0, [r5, #0x4a]          @ 020CBD44 fa04d5e1
    strh     r0, [r6, #0x2a]          @ 020CBD48 ba02c6e1
    ldrsh    r0, [r5, #0x4c]          @ 020CBD4C fc04d5e1
    strh     r0, [r6, #0x2c]          @ 020CBD50 bc02c6e1
    strb     r4, [r6, #0x2e]          @ 020CBD54 2e40c6e5
    ldrsb    r0, [r5, #0x3c]          @ 020CBD58 dc03d5e1
    strb     r0, [r6, #0x2f]          @ 020CBD5C 2f00c6e5
    ldrsh    r0, [r5, #0x4e]          @ 020CBD60 fe04d5e1
    strh     r0, [r6, #0x30]          @ 020CBD64 b003c6e1
    ldrsh    r0, [r5, #0x50]          @ 020CBD68 f005d5e1
    strh     r0, [r6, #0x32]          @ 020CBD6C b203c6e1
    pop      {r4, r5, r6, pc}         @ 020CBD70 7080bde8

@ ======================================================================
@ sub_020CBD74  [arm]  addr=0x020CBD74 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, sub_020CD874, sub_020CC7F4, sub_020CC288, sub_020CEA08, sub_020CF204
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CBD74:
    .arm
    push     {r4, lr}                 @ 020CBD74 10402de9
    ldr      r0, [pc, #0x38]          @ 020CBD78 38009fe5
    ldr      r1, [pc, #0x38]          @ 020CBD7C 38109fe5
    ldr      r0, [r0]                 @ 020CBD80 000090e5
    mov      r2, #4                   @ 020CBD84 0420a0e3
    bl       heap_alloc               @ 020CBD88 4f72fdeb
    movs     r4, r0                   @ 020CBD8C 0040b0e1
    beq      loc_020CBD98             @ 020CBD90 0000000a
    bl       alloc_count_inc          @ 020CBD94 dfb8feeb
loc_020CBD98:
    ldr      r0, [pc, #0x20]          @ 020CBD98 20009fe5
    str      r4, [r0]                 @ 020CBD9C 004080e5
    bl       sub_020CD874             @ 020CBDA0 b30600eb
    bl       sub_020CC7F4             @ 020CBDA4 920200eb
    bl       sub_020CC288             @ 020CBDA8 360100eb
    bl       sub_020CEA08             @ 020CBDAC 150b00eb
    bl       sub_020CF204             @ 020CBDB0 130d00eb
    pop      {r4, pc}                 @ 020CBDB4 1080bde8
    .word    0x02173614          @ 020CBDB8
    .word    0x0000059C          @ 020CBDBC
    .word    0x0223AFF0          @ 020CBDC0

@ ======================================================================
@ sub_020CBDC4  [arm]  addr=0x020CBDC4 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CD8AC, thunk_020CC85C, sub_020CC2C8, sub_020CEA44, sub_020CF244, alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CBDC4:
    .arm
    push     {r4, lr}                 @ 020CBDC4 10402de9
    bl       sub_020CD8AC             @ 020CBDC8 b70600eb
    bl       thunk_020CC85C           @ 020CBDCC a20200eb
    bl       sub_020CC2C8             @ 020CBDD0 3c0100eb
    bl       sub_020CEA44             @ 020CBDD4 1a0b00eb
    bl       sub_020CF244             @ 020CBDD8 190d00eb
    ldr      r0, [pc, #0x2c]          @ 020CBDDC 2c009fe5
    ldr      r4, [r0]                 @ 020CBDE0 004090e5
    cmp      r4, #0                   @ 020CBDE4 000054e3
    beq      loc_020CBDF0             @ 020CBDE8 0000000a
    bl       alloc_count_dec          @ 020CBDEC cfb8feeb
loc_020CBDF0:
    ldr      r0, [pc, #0x1c]          @ 020CBDF0 1c009fe5
    mov      r1, r4                   @ 020CBDF4 0410a0e1
    ldr      r0, [r0]                 @ 020CBDF8 000090e5
    bl       heap_free                @ 020CBDFC 3e72fdeb
    ldr      r0, [pc, #8]             @ 020CBE00 08009fe5
    mov      r1, #0                   @ 020CBE04 0010a0e3
    str      r1, [r0]                 @ 020CBE08 001080e5
    pop      {r4, pc}                 @ 020CBE0C 1080bde8
    .word    0x0223AFF0          @ 020CBE10
    .word    0x02173614          @ 020CBE14

@ ======================================================================
@ sub_020CBE18  [arm]  addr=0x020CBE18 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CDD94, sub_020CCE78, sub_020CC310, sub_020CEAA8, sub_020CF2AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CBE18:
    .arm
    push     {r3, lr}                 @ 020CBE18 08402de9
    bl       sub_020CDD94             @ 020CBE1C dc0700eb
    bl       sub_020CCE78             @ 020CBE20 140400eb
    bl       sub_020CC310             @ 020CBE24 390100eb
    bl       sub_020CEAA8             @ 020CBE28 1e0b00eb
    bl       sub_020CF2AC             @ 020CBE2C 1e0d00eb
    pop      {r3, pc}                 @ 020CBE30 0880bde8

@ ======================================================================
@ format_020CBE34  [arm]  addr=0x020CBE34 size=0x24  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020D5F58, msg_copy_string_pack1_page12_slot1
@   - Called from 1 known site(s)
@ ======================================================================
format_020CBE34:
    .arm
    push     {r4, lr}                 @ 020CBE34 10402de9
    bl       sub_020D5F58             @ 020CBE38 462800eb
    ldr      r4, [pc, #0x10]          @ 020CBE3C 10409fe5
    ldr      r0, [r0]                 @ 020CBE40 000090e5
    mov      r1, r4                   @ 020CBE44 0410a0e1
    bl       msg_copy_string_pack1_page12_slot1 @ 020CBE48 ab0000eb
    mov      r0, r4                   @ 020CBE4C 0400a0e1
    pop      {r4, pc}                 @ 020CBE50 1080bde8
    .word    0x0223AFF4          @ 020CBE54

@ ======================================================================
@ format_020CBE58  [arm]  addr=0x020CBE58 size=0x24  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020D5F58, msg_copy_string_pack1_page12_slot1
@   - Called from 1 known site(s)
@ ======================================================================
format_020CBE58:
    .arm
    push     {r4, lr}                 @ 020CBE58 10402de9
    bl       sub_020D5F58             @ 020CBE5C 3d2800eb
    ldr      r4, [pc, #0x10]          @ 020CBE60 10409fe5
    ldr      r0, [r0, #4]             @ 020CBE64 040090e5
    mov      r1, r4                   @ 020CBE68 0410a0e1
    bl       msg_copy_string_pack1_page12_slot1 @ 020CBE6C a20000eb
    mov      r0, r4                   @ 020CBE70 0400a0e1
    pop      {r4, pc}                 @ 020CBE74 1080bde8
    .word    0x0223B074          @ 020CBE78

@ ======================================================================
@ sub_020CBE7C  [arm]  addr=0x020CBE7C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5F58
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CBE7C:
    .arm
    push     {r3, r4, r5, lr}         @ 020CBE7C 38402de9
    mov      r4, r2                   @ 020CBE80 0240a0e1
    mov      r5, r1                   @ 020CBE84 0150a0e1
    bl       sub_020D5F58             @ 020CBE88 322800eb
    add      r0, r0, r4, lsl #2       @ 020CBE8C 040180e0
    ldr      r0, [r0, #0xc8]          @ 020CBE90 c80090e5
    cmp      r0, #0                   @ 020CBE94 000050e3
    ldrlt    r0, [pc, #0x18]          @ 020CBE98 18009fb5 | ptr 0x0215AAF4
    .thumb
    strh     r0, [r7]                 @ 020CBE9C 3880
    .hword   0xB8BD              @ 020CBE9E
    .word    0xE59F1014          @ 020CBEA0
    .word    0xE0814385          @ 020CBEA4
    .word    0xE1A01004          @ 020CBEA8
    .word    0xEB000092          @ 020CBEAC
    .word    0xE1A00004          @ 020CBEB0
    .word    0xE8BD8038          @ 020CBEB4
    .word    0x0215AAF4          @ 020CBEB8
    .word    0x0223B0F4          @ 020CBEBC

@ ======================================================================
@ sub_020CBEC0  [arm]  addr=0x020CBEC0 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5F58, species_get_info, sub_02106474
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CBEC0:
    .arm
    push     {r3, lr}                 @ 020CBEC0 08402de9
    bl       sub_020D5F58             @ 020CBEC4 232800eb
    ldr      r0, [r0, #0xb8]          @ 020CBEC8 b80090e5
    cmn      r0, #1                   @ 020CBECC 010070e3
    ldreq    r0, [pc, #0x14]          @ 020CBED0 14009f05 | ptr 0x0215AAFB
    popeq    {r3, pc}                 @ 020CBED4 0880bd08
    bl       species_get_info         @ 020CBED8 3e82ffeb
    ldr      r0, [r0, #4]             @ 020CBEDC 040090e5
    ldrsh    r0, [r0, #0xe]           @ 020CBEE0 fe00d0e1
    bl       sub_02106474             @ 020CBEE4 62e900eb
    pop      {r3, pc}                 @ 020CBEE8 0880bde8
    .word    0x0215AAFB          @ 020CBEEC

@ ======================================================================
@ sub_020CBEF0  [arm]  addr=0x020CBEF0 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5F58
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CBEF0:
    .arm
    push     {r3, lr}                 @ 020CBEF0 08402de9
    bl       sub_020D5F58             @ 020CBEF4 172800eb
    ldrsb    r0, [r0, #0x18]          @ 020CBEF8 d801d0e1
    pop      {r3, pc}                 @ 020CBEFC 0880bde8

@ ======================================================================
@ sub_020CBF00  [arm]  addr=0x020CBF00 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CBF00:
    .arm
    push     {r3, r4, r5, lr}         @ 020CBF00 38402de9
    ldr      r5, [pc, #0x6c]          @ 020CBF04 6c509fe5
    mov      r4, #0                   @ 020CBF08 0040a0e3
    ldr      r0, [r5]                 @ 020CBF0C 000095e5
    mov      r1, #0xff                @ 020CBF10 ff10a0e3
    add      r0, r0, #0x500           @ 020CBF14 050c80e2
    strh     r4, [r0, #0x98]          @ 020CBF18 b849c0e1
    ldr      r0, [r5]                 @ 020CBF1C 000095e5
    mov      r2, #0x68                @ 020CBF20 6820a0e3
    add      r0, r0, #0x530           @ 020CBF24 530e80e2
    bl       mi_cpu_fill8             @ 020CBF28 16f0fceb

@ ======================================================================
@ sub_020CBF2C  [arm]  addr=0x020CBF2C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D62DC, sub_020CBF2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CBF2C:
    .arm
    mov      r0, r4                   @ 020CBF2C 0400a0e1
    bl       sub_020D62DC             @ 020CBF30 e92800eb
    cmp      r0, #0                   @ 020CBF34 000050e3
    beq      loc_020CBF60             @ 020CBF38 0800000a
    ldr      r0, [r5]                 @ 020CBF3C 000095e5
    add      r0, r0, #0x500           @ 020CBF40 050c80e2
    ldrsh    r2, [r0, #0x98]          @ 020CBF44 f829d0e1
    add      r1, r2, #1               @ 020CBF48 011082e2
    strh     r1, [r0, #0x98]          @ 020CBF4C b819c0e1
    ldr      r0, [r5]                 @ 020CBF50 000095e5
    add      r0, r0, r2, lsl #1       @ 020CBF54 820080e0
    add      r0, r0, #0x500           @ 020CBF58 050c80e2
    strh     r4, [r0, #0x30]          @ 020CBF5C b043c0e1
loc_020CBF60:
    add      r0, r4, #1               @ 020CBF60 010084e2
    lsl      r0, r0, #0x10            @ 020CBF64 0008a0e1
    asr      r4, r0, #0x10            @ 020CBF68 4048a0e1
    cmp      r4, #0x34                @ 020CBF6C 340054e3
    blt      sub_020CBF2C             @ 020CBF70 edffffba
    pop      {r3, r4, r5, pc}         @ 020CBF74 3880bde8
    .word    0x0223AFF0          @ 020CBF78

@ ======================================================================
@ sub_020CBF7C  [arm]  addr=0x020CBF7C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CBF7C:
    .arm
    ldr      r0, [pc, #0xc]           @ 020CBF7C 0c009fe5
    ldr      r0, [r0]                 @ 020CBF80 000090e5
    add      r0, r0, #0x500           @ 020CBF84 050c80e2
    ldrsh    r0, [r0, #0x98]          @ 020CBF88 f809d0e1
    bx       lr                       @ 020CBF8C 1eff2fe1
    .word    0x0223AFF0          @ 020CBF90

@ ======================================================================
@ sub_020CBF94  [arm]  addr=0x020CBF94 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 8 known site(s)
@ ======================================================================
sub_020CBF94:
    .arm
    ldr      r1, [pc, #0x10]          @ 020CBF94 10109fe5
    ldr      r1, [r1]                 @ 020CBF98 001091e5
    add      r0, r1, r0, lsl #1       @ 020CBF9C 800081e0
    add      r0, r0, #0x500           @ 020CBFA0 050c80e2
    ldrsh    r0, [r0, #0x30]          @ 020CBFA4 f003d0e1
    bx       lr                       @ 020CBFA8 1eff2fe1
    .word    0x0223AFF0          @ 020CBFAC

@ ======================================================================
@ sub_020CBFB0  [arm]  addr=0x020CBFB0 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5F58
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CBFB0:
    .arm
    push     {r4, lr}                 @ 020CBFB0 10402de9
    mov      r4, r1                   @ 020CBFB4 0140a0e1
    bl       sub_020D5F58             @ 020CBFB8 e62700eb
    add      r0, r0, r4               @ 020CBFBC 040080e0
    ldrsb    r0, [r0, #0xc0]          @ 020CBFC0 d00cd0e1
    pop      {r4, pc}                 @ 020CBFC4 1080bde8

@ ======================================================================
@ sub_020CBFC8  [arm]  addr=0x020CBFC8 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D6118
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CBFC8:
    .arm
    push     {r3, lr}                 @ 020CBFC8 08402de9
    ldr      r1, [pc, #0x1c]          @ 020CBFCC 1c109fe5
    ldr      r1, [r1]                 @ 020CBFD0 001091e5
    add      r0, r1, r0, lsl #1       @ 020CBFD4 800081e0
    add      r0, r0, #0x500           @ 020CBFD8 050c80e2
    ldrsh    r0, [r0, #0x30]          @ 020CBFDC f003d0e1
    bl       sub_020D6118             @ 020CBFE0 4c2800eb
    lsl      r0, r0, #0x10            @ 020CBFE4 0008a0e1
    asr      r0, r0, #0x10            @ 020CBFE8 4008a0e1
    pop      {r3, pc}                 @ 020CBFEC 0880bde8
    .word    0x0223AFF0          @ 020CBFF0

@ ======================================================================
@ sub_020CBFF4  [arm]  addr=0x020CBFF4 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5F70
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CBFF4:
    .arm
    push     {r4, lr}                 @ 020CBFF4 10402de9
    mov      r4, r0                   @ 020CBFF8 0040a0e1
    bl       sub_020D5F70             @ 020CBFFC db2700eb
    ldr      r1, [pc, #0x24]          @ 020CC000 24109fe5
    ldr      r1, [r1]                 @ 020CC004 001091e5
    add      r1, r1, r4, lsl #1       @ 020CC008 841081e0
    add      r1, r1, #0x500           @ 020CC00C 051c81e2
    ldrsh    r1, [r1, #0x30]          @ 020CC010 f013d1e1
    cmp      r0, r1                   @ 020CC014 010050e1
    moveq    r0, #1                   @ 020CC018 0100a003
    movne    r0, #0                   @ 020CC01C 0000a013
    lsl      r0, r0, #0x10            @ 020CC020 0008a0e1
    asr      r0, r0, #0x10            @ 020CC024 4008a0e1
    pop      {r4, pc}                 @ 020CC028 1080bde8
    .word    0x0223AFF0          @ 020CC02C

@ ======================================================================
@ sub_020CC030  [arm]  addr=0x020CC030 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5F70
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CC030:
    .arm
    push     {r4, lr}                 @ 020CC030 10402de9
    mov      r4, r0                   @ 020CC034 0040a0e1
    bl       sub_020D5F70             @ 020CC038 cc2700eb
    cmp      r0, #0                   @ 020CC03C 000050e3
    movlt    r0, #0                   @ 020CC040 0000a0b3
    poplt    {r4, pc}                 @ 020CC044 1080bdb8
    ldr      r1, [pc, #0x24]          @ 020CC048 24109fe5
    ldr      r1, [r1]                 @ 020CC04C 001091e5
    add      r1, r1, r4, lsl #1       @ 020CC050 841081e0
    add      r1, r1, #0x500           @ 020CC054 051c81e2
    ldrsh    r1, [r1, #0x30]          @ 020CC058 f013d1e1
    cmp      r0, r1                   @ 020CC05C 010050e1
    movne    r0, #1                   @ 020CC060 0100a013
    moveq    r0, #0                   @ 020CC064 0000a003
    lsl      r0, r0, #0x10            @ 020CC068 0008a0e1
    asr      r0, r0, #0x10            @ 020CC06C 4008a0e1
    pop      {r4, pc}                 @ 020CC070 1080bde8
    .word    0x0223AFF0          @ 020CC074
    .word    0xE59F1014          @ 020CC078
    .word    0xE59FC014          @ 020CC07C
    .word    0xE5911000          @ 020CC080
    .word    0xE0810080          @ 020CC084
    .word    0xE2800C05          @ 020CC088
    .word    0xE1D003F0          @ 020CC08C
    .word    0xE12FFF1C          @ 020CC090
    .word    0x0223AFF0          @ 020CC094
    .word    0x020D5FB8          @ 020CC098 | func pointer -> sub_020D5FB8

@ ======================================================================
@ sub_020CC09C  [arm]  addr=0x020CC09C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5F70, sub_020D6020
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CC09C:
    .arm
    push     {r3, lr}                 @ 020CC09C 08402de9
    bl       sub_020D5F70             @ 020CC0A0 b22700eb
    cmp      r0, #0                   @ 020CC0A4 000050e3
    poplt    {r3, pc}                 @ 020CC0A8 0880bdb8
    bl       sub_020D6020             @ 020CC0AC db2700eb
    pop      {r3, pc}                 @ 020CC0B0 0880bde8

