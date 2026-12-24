@ FILE 091_display_020F93E0.s  addr=0x020F93E0-0x020FBD1C  category=display
@ Mostly: Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_020F93E0  [arm]  addr=0x020F93E0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020F93E0:
    .arm
    push     {r0, r1, r2, r3}         @ 020F93E0 0f002de9

@ ======================================================================
@ sub_020F93E4  [arm]  addr=0x020F93E4 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create, sub_020AF1BC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F93E4:
    .arm
    push     {r3, lr}                 @ 020F93E4 08402de9
    ldr      r0, [pc, #0x58]          @ 020F93E8 58009fe5 | func pointer
    mov      r1, #0x200               @ 020F93EC 021ca0e3
    bl       task_create              @ 020F93F0 0dfffdeb
    ldr      r2, [pc, #0x50]          @ 020F93F4 50209fe5 | func pointer
    mov      lr, #0                   @ 020F93F8 00e0a0e3
    ldr      r1, [pc, #0x4c]          @ 020F93FC 4c109fe5
    str      r2, [r0, #0x10]          @ 020F9400 102080e5
    str      r1, [r0, #0x20]          @ 020F9404 201080e5
    str      lr, [r0, #0x28]          @ 020F9408 28e080e5
    sub      ip, lr, #1               @ 020F940C 01c04ee2
    str      ip, [r0, #0x2c]          @ 020F9410 2cc080e5
    ldr      r3, [r0, #0x14]          @ 020F9414 143090e5
    ldr      r1, [pc, #0x34]          @ 020F9418 34109fe5
    ldr      r2, [sp, #0xc]           @ 020F941C 0c209de5
    str      r3, [r1]                 @ 020F9420 003081e5
    str      lr, [r0, #0x24]          @ 020F9424 24e080e5
    ldr      r1, [sp, #8]             @ 020F9428 08109de5
    str      r2, [r0, #0x34]          @ 020F942C 342080e5
    str      r1, [r0, #0x30]          @ 020F9430 301080e5
    str      ip, [r2]                 @ 020F9434 00c082e5
    bl       sub_020AF1BC             @ 020F9438 5fd7feeb
    pop      {r3, lr}                 @ 020F943C 0840bde8
    add      sp, sp, #0x10            @ 020F9440 10d08de2
    bx       lr                       @ 020F9444 1eff2fe1
    .word    0x020F9458          @ 020F9448 | func pointer -> sub_020F9458
    .word    0x020F9624          @ 020F944C | func pointer -> sub_020F9624
    .word    0x53415648          @ 020F9450

@ ======================================================================
@ sub_020F9454  [thumb]  addr=0x020F9454 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9454:
    .thumb
    push     {r3, r4, r7, lr}         @ 020F9454 98b5
    lsls     r3, r4, #8               @ 020F9456 2302

@ ======================================================================
@ sub_020F9458  [thumb]  addr=0x020F9458 size=0x1CC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9458:
    .thumb
    ands     r0, r2                   @ 020F9458 1040
    .hword   0xE92D              @ 020F945A
    .word    0xEBFDFF37          @ 020F945C
    .word    0xE1A04000          @ 020F9460
    .word    0xE594001C          @ 020F9464
    .word    0xE3500000          @ 020F9468
    .word    0x12400001          @ 020F946C
    .word    0x1584001C          @ 020F9470
    .word    0x18BD8010          @ 020F9474
    .word    0xE594102C          @ 020F9478
    .hword   0x0000              @ 020F947C
loc_020F947E:
    b        loc_020F9C42             @ 020F947E e0e3
    .word    0xE1510000          @ 020F9480
    .word    0x15841028          @ 020F9484
    .word    0x1584002C          @ 020F9488
    .word    0xE5942028          @ 020F948C
    .word    0xE3520F96          @ 020F9490
    .word    0xCA000011          @ 020F9494
    .word    0xAA000053          @ 020F9498
    .word    0xE35200CC          @ 020F949C
    .word    0xCA00000B          @ 020F94A0
    .word    0xE25200C8          @ 020F94A4
    .word    0x508FF100          @ 020F94A8
    .word    0xEA000004          @ 020F94AC
    .word    0xEA00001C          @ 020F94B0
    .word    0xEA00001E          @ 020F94B4
    .word    0xEA000022          @ 020F94B8
    .word    0xEA00002A          @ 020F94BC
    .word    0xEA00002E          @ 020F94C0
    .word    0xE3520000          @ 020F94C4
    .word    0x03A000C8          @ 020F94C8
    .hword   0x002C              @ 020F94CC
loc_020F94CE:
    lsls     r4, r0, #0x16            @ 020F94CE 8405
    strh     r0, [r2]                 @ 020F94D0 1080
    pop.w    {r0, r3, r4, sb, sl, fp} @ 020F94D2 bde8190e
    b        loc_020F9B7E             @ 020F94D6 52e3
    .word    0x0A00003D          @ 020F94D8
    .word    0xE8BD8010          @ 020F94DC
    .word    0xE59F1134          @ 020F94E0
    .word    0xE1520001          @ 020F94E4
    .word    0xCA000004          @ 020F94E8
    .word    0xAA000044          @ 020F94EC
    .word    0xE2410001          @ 020F94F0
    .word    0xE1520000          @ 020F94F4
    .word    0x0A000041          @ 020F94F8
    .word    0xE8BD8010          @ 020F94FC
    .word    0xE2810001          @ 020F9500
    .word    0xE1520000          @ 020F9504
    .word    0xCA000002          @ 020F9508
    .word    0x02820001          @ 020F950C
    .word    0x0584002C          @ 020F9510
    .word    0xE8BD8010          @ 020F9514
    .word    0xE2810002          @ 020F9518
    .word    0xE1520000          @ 020F951C
    .word    0x0A00003A          @ 020F9520
    .word    0xE8BD8010          @ 020F9524
    .word    0xE2820001          @ 020F9528
    .word    0xE584002C          @ 020F952C
    .word    0xE8BD8010          @ 020F9530
    .word    0xE2820001          @ 020F9534
    .word    0xE584002C          @ 020F9538
    .word    0xE3A0001E          @ 020F953C
    .word    0xE584001C          @ 020F9540
    .word    0xE8BD8010          @ 020F9544
    .word    0xE3A00000          @ 020F9548
    .word    0xEB00005F          @ 020F954C
    .word    0xEBFECEBC          @ 020F9550
    .word    0xEBFE879F          @ 020F9554
    .word    0xE5940030          @ 020F9558
    .word    0xEB00003F          @ 020F955C
    .word    0xE5940028          @ 020F9560
    .word    0xE2800001          @ 020F9564
    .word    0xE584002C          @ 020F9568
    .word    0xEBFE87CD          @ 020F956C
    .word    0xE5940028          @ 020F9570
    .word    0xE2800001          @ 020F9574
    .word    0xE584002C          @ 020F9578
    .word    0xE8BD8010          @ 020F957C
    .word    0xEBFE8820          @ 020F9580
    .word    0xE3500001          @ 020F9584
    .word    0x1A000006          @ 020F9588
    .word    0xEBFE87D8          @ 020F958C
    .word    0xE3500000          @ 020F9590
    .word    0x08BD8010          @ 020F9594
    .word    0xE3A00E19          @ 020F9598
loc_020F959C:
    movs     r4, r5                   @ 020F959C 2c00
    b        loc_020F90AA             @ 020F959E 84e5
    .word    0xEBFECF15          @ 020F95A0
    .word    0xE8BD8010          @ 020F95A4
    .word    0xE5940024          @ 020F95A8
    .word    0xE3100001          @ 020F95AC
    .word    0x13A00F96          @ 020F95B0
    .word    0x1584002C          @ 020F95B4
    .word    0x18BD8010          @ 020F95B8
loc_020F95BC:
    movs     r1, r0                   @ 020F95BC 0100
loc_020F95BE:
    b        loc_020F9CC2             @ 020F95BE 80e3
    .word    0xE5840024          @ 020F95C0
    .word    0xE5940028          @ 020F95C4
    .word    0xE2400001          @ 020F95C8
    .word    0xE584002C          @ 020F95CC
    .word    0xE8BD8010          @ 020F95D0
    .word    0xE59F0040          @ 020F95D4
    .word    0xE3A01000          @ 020F95D8
    .word    0xE584002C          @ 020F95DC
loc_020F95E0:
    movs     r4, r6                   @ 020F95E0 3400
    b        loc_020F910E             @ 020F95E2 94e5
    .word    0xE5801000          @ 020F95E4
    .word    0xE8BD8010          @ 020F95E8
loc_020F95EC:
    movs     r4, r5                   @ 020F95EC 2c00
    b        loc_020F9130             @ 020F95EE 9fe5
    .word    0xE3A01001          @ 020F95F0
    .word    0xE584002C          @ 020F95F4
    .word    0xE5940034          @ 020F95F8
    .word    0xE5801000          @ 020F95FC
    .word    0xE8BD8010          @ 020F9600
    .word    0xE2820001          @ 020F9604
    .word    0xE584002C          @ 020F9608
    .word    0xE8BD8010          @ 020F960C
    .word    0xE1A00004          @ 020F9610
loc_020F9614:
    .word    0xEBFDFEBF          @ 020F9614
    .word    0xE8BD8010          @ 020F9618
    .word    0x00002710          @ 020F961C
    .word    0x0000270F          @ 020F9620

@ ======================================================================
@ sub_020F9624  [arm]  addr=0x020F9624 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_0209B464
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9624:
    .arm
    push     {r3, lr}                 @ 020F9624 08402de9
    bl       task_get_current         @ 020F9628 c4fefdeb
    bl       sub_0209B464             @ 020F962C 8c87feeb
    ldr      r0, [pc, #8]             @ 020F9630 08009fe5
    mov      r1, #0                   @ 020F9634 0010a0e3
    str      r1, [r0]                 @ 020F9638 001080e5
    pop      {r3, pc}                 @ 020F963C 0880bde8

@ ======================================================================
@ sub_020F9640  [thumb]  addr=0x020F9640 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9640:
    .thumb
    push     {r3, r4, r7, lr}         @ 020F9640 98b5
    lsls     r3, r4, #8               @ 020F9642 2302

@ ======================================================================
@ thunk_020F9644  [thumb]  addr=0x020F9644 size=0x18  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F9644:
    .thumb
    movs     r0, r2                   @ 020F9644 1000
    b        loc_020F9188             @ 020F9646 9fe5
    .word    0xE5900000          @ 020F9648
    .word    0xE3500000          @ 020F964C
    .word    0x03A00001          @ 020F9650
    .word    0x13A00000          @ 020F9654
    .word    0xE12FFF1E          @ 020F9658

@ ======================================================================
@ sub_020F965C  [thumb]  addr=0x020F965C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F965C:
    .thumb
    push     {r3, r4, r7, lr}         @ 020F965C 98b5
    lsls     r3, r4, #8               @ 020F965E 2302

@ ======================================================================
@ sub_020F9660  [thumb]  addr=0x020F9660 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9660:
    .thumb
    ands     r0, r2                   @ 020F9660 1040
    stmdb    sp!, {lr}                @ 020F9662 2de90040
    b        loc_020F99AA             @ 020F9666 a0e1
    .word    0xEBFE88C2          @ 020F9668
    .word    0xE3540000          @ 020F966C
    .word    0x1A000003          @ 020F9670
    .word    0xE3A01000          @ 020F9674
    .word    0xE1A02001          @ 020F9678
    .word    0xEBFECDF6          @ 020F967C
    .word    0xE8BD8010          @ 020F9680
    .word    0xE3A01002          @ 020F9684
    .word    0xE3A02000          @ 020F9688
    .word    0xEBFECDF2          @ 020F968C
    .hword   0x8010              @ 020F9690
loc_020F9692:
    pop.w    {r2, r3, lr, pc}         @ 020F9692 bde80cc0
    .hword   0xE59F              @ 020F9696
    .word    0xE98C0003          @ 020F9698
    .hword   0x200C              @ 020F969C
loc_020F969E:
    b        loc_020F91BA             @ 020F969E 8ce5
    .word    0xE58C3010          @ 020F96A0
    .word    0xE12FFF1E          @ 020F96A4

@ ======================================================================
@ sub_020F96A8  [thumb]  addr=0x020F96A8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F96A8:
    .thumb
    push     {r3, r4, r7, lr}         @ 020F96A8 98b5
    lsls     r3, r4, #8               @ 020F96AA 2302

@ ======================================================================
@ sub_020F96AC  [thumb]  addr=0x020F96AC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F96AC:
    .thumb
    ands     r0, r1                   @ 020F96AC 0840
    .hword   0xE92D              @ 020F96AE
    .word    0xE59FC014          @ 020F96B0
    .word    0xE1A0E000          @ 020F96B4
    .word    0xE8BC000F          @ 020F96B8
    .word    0xE8AE000F          @ 020F96BC
    .word    0xE59C0000          @ 020F96C0
    .word    0xE58E0000          @ 020F96C4
    .word    0xE8BD8008          @ 020F96C8

@ ======================================================================
@ sub_020F96CC  [thumb]  addr=0x020F96CC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F96CC:
    .thumb
    push     {r2, r3, r4, r7, lr}     @ 020F96CC 9cb5
    lsls     r3, r4, #8               @ 020F96CE 2302

@ ======================================================================
@ sub_020F96D0  [thumb]  addr=0x020F96D0 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F96D0:
    .thumb
    ands     r0, r1                   @ 020F96D0 0840
    .hword   0xE92D              @ 020F96D2
    .word    0xE24DD010          @ 020F96D4
    .word    0xE3500000          @ 020F96D8
    .word    0x128DD010          @ 020F96DC
    .word    0x18BD8008          @ 020F96E0
    .word    0xE28D0000          @ 020F96E4
    .word    0xE28D1004          @ 020F96E8
    .word    0xE28D2008          @ 020F96EC
    .word    0xEBFECEF7          @ 020F96F0
    .word    0xEBFED1B0          @ 020F96F4
    .word    0xE1A03000          @ 020F96F8
    .word    0xE59D0000          @ 020F96FC
    .word    0xE59D1004          @ 020F9700
    .word    0xE59D2008          @ 020F9704
    .word    0xE58D300C          @ 020F9708
    .word    0xEBFFFFE0          @ 020F970C
    .word    0xE59F000C          @ 020F9710
    .word    0xE3A01000          @ 020F9714
    .word    0xE5801014          @ 020F9718
    .word    0xE28DD010          @ 020F971C
    .word    0xE8BD8008          @ 020F9720

@ ======================================================================
@ sub_020F9724  [thumb]  addr=0x020F9724 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9724:
    .thumb
    push     {r3, r4, r7, lr}         @ 020F9724 98b5
    lsls     r3, r4, #8               @ 020F9726 2302

@ ======================================================================
@ sub_020F9728  [thumb]  addr=0x020F9728 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F9728:
    .thumb
    movs     r7, r1                   @ 020F9728 0f00
    push.w   {r3, lr}                 @ 020F972A 2de90840
    push.w   {r2, r3, r6}             @ 020F972E 2de94c00
    b        loc_020F9274             @ 020F9732 9fe5
    .arm
    mov      r1, #0x200               @ 020F9734 021ca0e3
    bl       task_create              @ 020F9738 3bfefdeb
    ldr      r2, [pc, #0x44]          @ 020F973C 44209fe5 | func pointer
    mov      r3, #0                   @ 020F9740 0030a0e3
    ldr      r1, [pc, #0x40]          @ 020F9744 40109fe5
    str      r2, [r0, #0x10]          @ 020F9748 102080e5
    str      r1, [r0, #0x1c]          @ 020F974C 1c1080e5
    str      r3, [r0, #0x20]          @ 020F9750 203080e5
    sub      r2, r3, #1               @ 020F9754 012043e2
    str      r2, [r0, #0x24]          @ 020F9758 242080e5
    ldr      r1, [sp, #8]             @ 020F975C 08109de5
    str      r3, [r0, #0x28]          @ 020F9760 283080e5
    str      r1, [r0, #0x40]          @ 020F9764 401080e5
    str      r2, [r1]                 @ 020F9768 002081e5
    ldr      r1, [r0, #0x14]          @ 020F976C 141090e5
    ldr      r0, [pc, #0x18]          @ 020F9770 18009fe5
    str      r1, [r0]                 @ 020F9774 001080e5
    pop      {r3, lr}                 @ 020F9778 0840bde8
    add      sp, sp, #0x10            @ 020F977C 10d08de2
    bx       lr                       @ 020F9780 1eff2fe1
    .word    0x020F9794          @ 020F9784 | func pointer -> sub_020F9794
    .word    0x020F9A3C          @ 020F9788 | func pointer -> sub_020F9A3C
    .word    0x4C4F4448          @ 020F978C

@ ======================================================================
@ sub_020F9790  [thumb]  addr=0x020F9790 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9790:
    .thumb
    push     {r4, r5, r7, lr}         @ 020F9790 b0b5
    lsls     r3, r4, #8               @ 020F9792 2302

@ ======================================================================
@ sub_020F9794  [thumb]  addr=0x020F9794 size=0x2A8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9794:
    .thumb
    ands     r0, r7                   @ 020F9794 3840
    push.w   {r3, r8, sb}             @ 020F9796 2de90803
    .hword   0xEBFE              @ 020F979A
    .word    0xEBFDFE67          @ 020F979C
    .word    0xE1A04000          @ 020F97A0
    .word    0xE5940028          @ 020F97A4
    .word    0xE3500000          @ 020F97A8
    .word    0x12400001          @ 020F97AC
    .hword   0x0028              @ 020F97B0
loc_020F97B2:
    asrs     r4, r0, #0x16            @ 020F97B2 8415
    strh     r0, [r7]                 @ 020F97B4 3880
    adds     r5, r7, r2               @ 020F97B6 bd18
    asrs     r4, r4, #0x20            @ 020F97B8 2410
    b        loc_020F92E6             @ 020F97BA 94e5
    .word    0xE3E00000          @ 020F97BC
    .word    0xE1510000          @ 020F97C0
    .word    0x15841020          @ 020F97C4
    .word    0x15840024          @ 020F97C8
    .hword   0x2020              @ 020F97CC
loc_020F97CE:
    b        loc_020F92FA             @ 020F97CE 94e5
    .word    0xE3520E7D          @ 020F97D0
    .word    0xCA000019          @ 020F97D4
    .word    0xAA000086          @ 020F97D8
    .word    0xE3520F96          @ 020F97DC
    .word    0xCA000008          @ 020F97E0
    .word    0xAA000051          @ 020F97E4
    .word    0xE3520001          @ 020F97E8
    .word    0xC8BD8038          @ 020F97EC
    .word    0xE3520000          @ 020F97F0
    .word    0xB8BD8038          @ 020F97F4
    .word    0x0A00002A          @ 020F97F8
    .word    0xE3520001          @ 020F97FC
    .word    0x0A000030          @ 020F9800
    .word    0xE8BD8038          @ 020F9804
    .word    0xE3520F97          @ 020F9808
    .word    0xCA000007          @ 020F980C
    .word    0xE59F5210          @ 020F9810
    .word    0xE0520005          @ 020F9814
    .word    0x508FF100          @ 020F9818
    .word    0xE8BD8038          @ 020F981C
    .word    0xEA000045          @ 020F9820
    .word    0xEA000047          @ 020F9824
    .word    0xEA00004C          @ 020F9828
    .word    0xEA000052          @ 020F982C
    .word    0xE59F01F4          @ 020F9830
    .word    0xE1520000          @ 020F9834
    .word    0x0A000068          @ 020F9838
    .word    0xE8BD8038          @ 020F983C
    .word    0xE59F11E8          @ 020F9840
    .word    0xE1520001          @ 020F9844
    .word    0xCA00000C          @ 020F9848
    .word    0xAA00006F          @ 020F984C
    .word    0xE59F01DC          @ 020F9850
    .word    0xE1520000          @ 020F9854
    .word    0xCA000004          @ 020F9858
    .word    0x05841024          @ 020F985C
    .word    0x05940040          @ 020F9860
    .word    0x03A01003          @ 020F9864
    .word    0x05801000          @ 020F9868
    .word    0xE8BD8038          @ 020F986C
    .word    0xE2410001          @ 020F9870
    .word    0xE1520000          @ 020F9874
    .word    0x0A000064          @ 020F9878
    .word    0xE8BD8038          @ 020F987C
    .word    0xE2810001          @ 020F9880
    .word    0xE1520000          @ 020F9884
    .word    0xCA000002          @ 020F9888
    .word    0x02820001          @ 020F988C
    .word    0x05840024          @ 020F9890
    .word    0xE8BD8038          @ 020F9894
    .word    0xE2810002          @ 020F9898
    .word    0xE1520000          @ 020F989C
    .word    0x0A00005D          @ 020F98A0
    .word    0xE8BD8038          @ 020F98A4
    .word    0xE2840030          @ 020F98A8
    .word    0xEBFE883E          @ 020F98AC
    .word    0xE3A00000          @ 020F98B0
    .word    0xE1C402BC          @ 020F98B4
    .word    0xE5940020          @ 020F98B8
    .word    0xE2800001          @ 020F98BC
    .word    0xE5840024          @ 020F98C0
    .word    0xE8BD8038          @ 020F98C4
    .word    0xE2840030          @ 020F98C8
    .word    0xEBFE884F          @ 020F98CC
    .word    0xE3500000          @ 020F98D0
    .word    0x11D402FC          @ 020F98D4
    .word    0x12800001          @ 020F98D8
    .word    0x11C402BC          @ 020F98DC
    .word    0x18BD8038          @ 020F98E0
    .word    0xE594003C          @ 020F98E4
    .word    0xE3100001          @ 020F98E8
    .word    0x159F0138          @ 020F98EC
    .word    0x15840024          @ 020F98F0
    .word    0x18BD8038          @ 020F98F4
    .word    0xE3100002          @ 020F98F8
    .word    0x159F0130          @ 020F98FC
    .word    0x15840024          @ 020F9900
    .word    0x18BD8038          @ 020F9904
    .word    0xE3100004          @ 020F9908
    .word    0x159F0118          @ 020F990C
    .word    0x15840024          @ 020F9910
    .word    0x18BD8038          @ 020F9914
    .word    0xE3100008          @ 020F9918
    .word    0x13A00E7D          @ 020F991C
    .word    0x15840024          @ 020F9920
    .word    0x03A00F96          @ 020F9924
    .word    0x05840024          @ 020F9928
    .word    0xE8BD8038          @ 020F992C
    .word    0xE2820001          @ 020F9930
    .word    0xE5840024          @ 020F9934
    .word    0xE8BD8038          @ 020F9938
    .word    0xE2820001          @ 020F993C
    .word    0xE5840024          @ 020F9940
    .word    0xE8BD8038          @ 020F9944
    .word    0xEBFE8813          @ 020F9948
    .word    0xEBFE86A1          @ 020F994C
    .word    0xE5940020          @ 020F9950
    .word    0xE2800001          @ 020F9954
    .word    0xE5840024          @ 020F9958
    .word    0xE8BD8038          @ 020F995C
    .word    0xEBFE86DC          @ 020F9960
    .word    0xE3A00000          @ 020F9964
    .word    0xE1C402BC          @ 020F9968
    .word    0xE5940020          @ 020F996C
    .word    0xE2800001          @ 020F9970
    .word    0xE5840024          @ 020F9974
    .word    0xE8BD8038          @ 020F9978
    .word    0xEBFE8721          @ 020F997C
    .word    0xE2651F96          @ 020F9980
    .word    0xE1500001          @ 020F9984
    .word    0x13500000          @ 020F9988
    .word    0x0A000010          @ 020F998C
    .word    0xE3500001          @ 020F9990
    .word    0x18BD8038          @ 020F9994
    .word    0xEBFE86D5          @ 020F9998
    .word    0xE3500000          @ 020F999C
    .word    0x08BD8038          @ 020F99A0
    .word    0xEBFE87F3          @ 020F99A4
    .hword   0x5000              @ 020F99A8
loc_020F99AA:
    b        loc_020FA0EE             @ 020F99AA a0e3
    .word    0xE1A01005          @ 020F99AC
    .word    0xEBFECD73          @ 020F99B0
    .word    0xEBFE86AA          @ 020F99B4
    .word    0xE5940040          @ 020F99B8
    .word    0xE59F106C          @ 020F99BC
    .word    0xE5805000          @ 020F99C0
    .word    0xE1A00005          @ 020F99C4
    .word    0xE5841024          @ 020F99C8
    .word    0xEBFFFF3F          @ 020F99CC
    .word    0xE8BD8038          @ 020F99D0
    .word    0xE59F0050          @ 020F99D4
    .word    0xE5840024          @ 020F99D8
    .word    0xE8BD8038          @ 020F99DC
    .word    0xE59F0050          @ 020F99E0
    .word    0xE3A01001          @ 020F99E4
    .word    0xE5840024          @ 020F99E8
    .word    0xE5940040          @ 020F99EC
    .word    0xE5801000          @ 020F99F0
    .word    0xE8BD8038          @ 020F99F4
    .word    0xE59F0030          @ 020F99F8
    .word    0xE3A01002          @ 020F99FC
    .word    0xE5840024          @ 020F9A00
    .word    0xE5940040          @ 020F9A04
    .word    0xE5801000          @ 020F9A08
    .word    0xE8BD8038          @ 020F9A0C
    .word    0xE2820001          @ 020F9A10
    .word    0xE5840024          @ 020F9A14
    .word    0xE8BD8038          @ 020F9A18
    .word    0xE1A00004          @ 020F9A1C
    .word    0xEBFDFDBC          @ 020F9A20
    .word    0xE8BD8038          @ 020F9A24
    .word    0x00000259          @ 020F9A28
    .hword   0x0708              @ 020F9A2C
loc_020F9A2E:
    movs     r0, r0                   @ 020F9A2E 0000
    movs     r7, #0x10                @ 020F9A30 1027
    movs     r0, r0                   @ 020F9A32 0000
    lsrs     r0, r3, #2               @ 020F9A34 9808
    movs     r0, r0                   @ 020F9A36 0000
    movs     r7, #0xf                 @ 020F9A38 0f27
    movs     r0, r0                   @ 020F9A3A 0000

@ ======================================================================
@ sub_020F9A3C  [thumb]  addr=0x020F9A3C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9A3C:
    .thumb
    ands     r0, r1                   @ 020F9A3C 0840
    .hword   0xE92D              @ 020F9A3E
    .word    0xEBFDFDBE          @ 020F9A40
    .word    0xE59F0008          @ 020F9A44
    .word    0xE3A01000          @ 020F9A48
    .word    0xE5801000          @ 020F9A4C
    .word    0xE8BD8008          @ 020F9A50

@ ======================================================================
@ sub_020F9A54  [thumb]  addr=0x020F9A54 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9A54:
    .thumb
    push     {r4, r5, r7, lr}         @ 020F9A54 b0b5
    lsls     r3, r4, #8               @ 020F9A56 2302

@ ======================================================================
@ thunk_020F9A58  [thumb]  addr=0x020F9A58 size=0x18  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F9A58:
    .thumb
    movs     r0, r2                   @ 020F9A58 1000
    b        loc_020F959C             @ 020F9A5A 9fe5
    .word    0xE5900000          @ 020F9A5C
    .word    0xE3500000          @ 020F9A60
    .word    0x03A00001          @ 020F9A64
    .word    0x13A00000          @ 020F9A68
    .word    0xE12FFF1E          @ 020F9A6C

@ ======================================================================
@ sub_020F9A70  [thumb]  addr=0x020F9A70 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9A70:
    .thumb
    push     {r4, r5, r7, lr}         @ 020F9A70 b0b5
    lsls     r3, r4, #8               @ 020F9A72 2302

@ ======================================================================
@ thunk_020F9A74  [thumb]  addr=0x020F9A74 size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F9A74:
    .thumb
    ands     r0, r1                   @ 020F9A74 0840
    push.w   {r2, r4, ip}             @ 020F9A76 2de91410
    b        loc_020F95BC             @ 020F9A7A 9fe5
    .word    0xE3A00000          @ 020F9A7C
    .word    0xE5911000          @ 020F9A80
    .word    0xE3510000          @ 020F9A84
    .word    0x08BD8008          @ 020F9A88
    .word    0xEBFE887A          @ 020F9A8C
    .word    0xE8BD8008          @ 020F9A90

@ ======================================================================
@ sub_020F9A94  [thumb]  addr=0x020F9A94 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9A94:
    .thumb
    push     {r4, r5, r7, lr}         @ 020F9A94 b0b5
    lsls     r3, r4, #8               @ 020F9A96 2302

@ ======================================================================
@ sub_020F9A98  [thumb]  addr=0x020F9A98 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9A98:
    .thumb
    ands     r0, r1                   @ 020F9A98 0840
    stmdb    sp!, {r5}                @ 020F9A9A 2de92000
    b        loc_020F95E0             @ 020F9A9E 9fe5
    .word    0xE3A01C02          @ 020F9AA0
loc_020F9AA4:
    stc2l    p11, c14, [r0, #-0x3f4]! @ 020F9AA4 60fdfdeb
    movs     r0, #0x18                @ 020F9AA8 1820
    b        loc_020F95EC             @ 020F9AAA 9fe5
    .word    0xE59F1018          @ 020F9AAC
    .word    0xE5802010          @ 020F9AB0
    .word    0xE5900014          @ 020F9AB4
    .word    0xE5810000          @ 020F9AB8
    .word    0xEB00000A          @ 020F9ABC
    .word    0xE8BD8008          @ 020F9AC0
    .word    0x020F9B0C          @ 020F9AC4 | func pointer -> sub_020F9B0C
    .word    0x020FA0BC          @ 020F9AC8 | func pointer -> thunk_020FA0BC

@ ======================================================================
@ sub_020F9ACC  [thumb]  addr=0x020F9ACC size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9ACC:
    .thumb
    push     {r2, r4, r5, r7, lr}     @ 020F9ACC b4b5
    lsls     r3, r4, #8               @ 020F9ACE 2302
    movs     r0, r2                   @ 020F9AD0 1000
    b        loc_020F9614             @ 020F9AD2 9fe5
    .word    0xE5900000          @ 020F9AD4
    .word    0xE3500000          @ 020F9AD8
    .word    0x03A00001          @ 020F9ADC
    .word    0x13A00000          @ 020F9AE0
    .word    0xE12FFF1E          @ 020F9AE4

@ ======================================================================
@ sub_020F9AE8  [thumb]  addr=0x020F9AE8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9AE8:
    .thumb
    push     {r2, r4, r5, r7, lr}     @ 020F9AE8 b4b5
    lsls     r3, r4, #8               @ 020F9AEA 2302

@ ======================================================================
@ thunk_020F9AEC  [thumb]  addr=0x020F9AEC size=0x1C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F9AEC:
    .thumb
    ands     r0, r1                   @ 020F9AEC 0840
    push.w   {r2, r3}                 @ 020F9AEE 2de90c00
    b        loc_020FA236             @ 020F9AF2 a0e3
    .word    0xEBFE2804          @ 020F9AF4
    .word    0xE59F0008          @ 020F9AF8
    .word    0xE3A01000          @ 020F9AFC
    .word    0xE5801008          @ 020F9B00
    .word    0xE8BD8008          @ 020F9B04

@ ======================================================================
@ sub_020F9B08  [thumb]  addr=0x020F9B08 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9B08:
    .thumb
    push     {r2, r4, r5, r7, lr}     @ 020F9B08 b4b5
    lsls     r3, r4, #8               @ 020F9B0A 2302

@ ======================================================================
@ sub_020F9B0C  [thumb]  addr=0x020F9B0C size=0x594  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F9B0C:
    .thumb
    mvns     r0, r6                   @ 020F9B0C f043
    .hword   0xE92D              @ 020F9B0E
    .word    0xE24DD01C          @ 020F9B10
    .word    0xE59F4584          @ 020F9B14
    .word    0xE59F5584          @ 020F9B18
    .word    0xE5941008          @ 020F9B1C
    .word    0xE59F6580          @ 020F9B20
    .word    0xE1510005          @ 020F9B24
    .word    0xE3A0703C          @ 020F9B28
    .word    0xE3A08001          @ 020F9B2C
    .word    0xE3A09000          @ 020F9B30
    .word    0xCA00001B          @ 020F9B34
    .word    0xE1510005          @ 020F9B38
    .word    0xAA00014C          @ 020F9B3C
    .word    0xE35100E6          @ 020F9B40
    .word    0xCA000009          @ 020F9B44
    .word    0xAA0000F0          @ 020F9B48
    .word    0xE3510032          @ 020F9B4C
    .word    0xCA000003          @ 020F9B50
    .word    0xAA000053          @ 020F9B54
    .word    0xE3510000          @ 020F9B58
    .word    0x0A00002B          @ 020F9B5C
    .word    0xEA00014B          @ 020F9B60
    .word    0xE35100C8          @ 020F9B64
    .word    0x0A0000DD          @ 020F9B68
    .word    0xEA000148          @ 020F9B6C
    .word    0xE35100FA          @ 020F9B70
    .word    0xCA000008          @ 020F9B74
    .word    0xAA000122          @ 020F9B78
    .hword   0x00F0              @ 020F9B7C
loc_020F9B7E:
    b        loc_020FA224             @ 020F9B7E 51e3
    .word    0xCA000143          @ 020F9B80
    .word    0xE35100EE          @ 020F9B84
    .word    0xBA000141          @ 020F9B88
    .word    0x0A0000EF          @ 020F9B8C
    .word    0xE35100F0          @ 020F9B90
    .word    0x0A0000F2          @ 020F9B94
    .word    0xEA00013D          @ 020F9B98
    .word    0xE3510F41          @ 020F9B9C
    .word    0x0A000123          @ 020F9BA0
    .word    0xEA00013A          @ 020F9BA4
    .word    0xE2850F55          @ 020F9BA8
    .word    0xE1510000          @ 020F9BAC
    .word    0xCA000008          @ 020F9BB0
    .word    0xAA000091          @ 020F9BB4
    .word    0xE3510F96          @ 020F9BB8
    .word    0xCA000001          @ 020F9BBC
    .word    0xAA000082          @ 020F9BC0
    .word    0xEA000132          @ 020F9BC4
    .word    0xE59F04DC          @ 020F9BC8
    .word    0xE1510000          @ 020F9BCC
    .word    0x0A000089          @ 020F9BD0
    .word    0xEA00012E          @ 020F9BD4
    .word    0xE3510F9B          @ 020F9BD8
    .word    0xCA000004          @ 020F9BDC
    .word    0xAA0000A1          @ 020F9BE0
    .word    0xE59F04C4          @ 020F9BE4
    .word    0xE1510000          @ 020F9BE8
    .word    0x0A00008E          @ 020F9BEC
    .word    0xEA000127          @ 020F9BF0
    .word    0xE59F04B8          @ 020F9BF4
    .word    0xE1510000          @ 020F9BF8
    .word    0xDA000124          @ 020F9BFC
    .word    0xE2800001          @ 020F9C00
loc_020F9C04:
    movs     r0, r0                   @ 020F9C04 0000
    b        loc_020F9EAC             @ 020F9C06 51e1
    .word    0x0A00011F          @ 020F9C08
    .word    0xEA000120          @ 020F9C0C
    .word    0xE5940004          @ 020F9C10
    .word    0xE3500000          @ 020F9C14
    .word    0x1A00001F          @ 020F9C18
    .word    0xEBFE888D          @ 020F9C1C
    .word    0xE3500001          @ 020F9C20
    .word    0x03A00032          @ 020F9C24
    .word    0x0A000017          @ 020F9C28
    .word    0xE3A00020          @ 020F9C2C
    .word    0xE58D0000          @ 020F9C30
    .word    0xE58D0004          @ 020F9C34
    .word    0xE1A00009          @ 020F9C38
    .word    0xE1A01009          @ 020F9C3C
    .hword   0x2009              @ 020F9C40
loc_020F9C42:
    b        loc_020F9F86             @ 020F9C42 a0e1
    .word    0xE1A03009          @ 020F9C44
    .word    0xE58D9008          @ 020F9C48
    .word    0xEBFE0E28          @ 020F9C4C
    .word    0xE1A00009          @ 020F9C50
    .word    0xE1A01009          @ 020F9C54
    .word    0xE1A02009          @ 020F9C58
    .word    0xE1A03008          @ 020F9C5C
    .word    0xEBFDFEE1          @ 020F9C60
    .word    0xE3A01008          @ 020F9C64
    .word    0xE28D000C          @ 020F9C68
    .word    0xE58D900C          @ 020F9C6C
    .word    0xE58D9010          @ 020F9C70
    .word    0xE58D9014          @ 020F9C74
    .word    0xE58D1018          @ 020F9C78
    .word    0xE890000F          @ 020F9C7C
    .word    0xEB00021F          @ 020F9C80
    .word    0xEB000210          @ 020F9C84
    .word    0xE59F0424          @ 020F9C88
    .word    0xE5840008          @ 020F9C8C
    .word    0xE59F0408          @ 020F9C90
    .word    0xE5808004          @ 020F9C94
    .word    0xEA0000FD          @ 020F9C98
    .word    0xE3A00032          @ 020F9C9C
    .word    0xE5840008          @ 020F9CA0
    .word    0xEA0000FA          @ 020F9CA4
    .word    0xE1A00008          @ 020F9CA8
    .word    0xEBFE1C79          @ 020F9CAC
    .word    0xE584000C          @ 020F9CB0
    .word    0xE1A00008          @ 020F9CB4
    .word    0xEBFE1C7B          @ 020F9CB8
    .word    0xE3A06003          @ 020F9CBC
    .hword   0x0010              @ 020F9CC0
loc_020F9CC2:
    b        loc_020F97CE             @ 020F9CC2 84e5
    .word    0xE1A00006          @ 020F9CC4
    .word    0xEBFE1C72          @ 020F9CC8
    .word    0xE5840014          @ 020F9CCC
    .word    0xE1A00006          @ 020F9CD0
    .word    0xEBFE1C74          @ 020F9CD4
    .word    0xE5840018          @ 020F9CD8
    .word    0xE3A05020          @ 020F9CDC
    .word    0xE58D5000          @ 020F9CE0
    .word    0xE98D0220          @ 020F9CE4
    .word    0xE1A00009          @ 020F9CE8
    .word    0xE1A01008          @ 020F9CEC
    .word    0xE1A02009          @ 020F9CF0
    .word    0xE1A03009          @ 020F9CF4
    .word    0xEBFE0DFD          @ 020F9CF8
    .word    0xE58D5000          @ 020F9CFC
    .word    0xE98D0220          @ 020F9D00
    .word    0xE1A00008          @ 020F9D04
    .word    0xE1A01008          @ 020F9D08
    .word    0xE1A02009          @ 020F9D0C
    .word    0xE1A03009          @ 020F9D10
    .word    0xEBFE0DF6          @ 020F9D14
    .word    0xE58D5000          @ 020F9D18
    .word    0xE98D0220          @ 020F9D1C
    .word    0xE1A00009          @ 020F9D20
    .word    0xE1A01006          @ 020F9D24
    .word    0xE1A02009          @ 020F9D28
    .word    0xE1A03009          @ 020F9D2C
    .word    0xEBFE0DEF          @ 020F9D30
    .word    0xE58D5000          @ 020F9D34
    .word    0xE1A01006          @ 020F9D38
    .word    0xE1A00008          @ 020F9D3C
    .word    0xE1A02009          @ 020F9D40
    .word    0xE1A03009          @ 020F9D44
    .word    0xE98D0220          @ 020F9D48
    .word    0xEBFE0DE8          @ 020F9D4C
    .word    0xE1A00009          @ 020F9D50
    .word    0xE1A01009          @ 020F9D54
    .word    0xE1A02008          @ 020F9D58
    .word    0xE1A03007          @ 020F9D5C
    .word    0xEBFDFEA1          @ 020F9D60
    .word    0xE1A00008          @ 020F9D64
    .word    0xE1A01009          @ 020F9D68
    .word    0xE1A02008          @ 020F9D6C
    .word    0xE1A03007          @ 020F9D70
    .word    0xEBFDFE9C          @ 020F9D74
    .word    0xE3A06005          @ 020F9D78
    .word    0xE1A00006          @ 020F9D7C
    .word    0xEB0074DA          @ 020F9D80
    .word    0xE2465006          @ 020F9D84
    .word    0xE1A01009          @ 020F9D88
    .word    0xE1A02005          @ 020F9D8C
    .word    0xE1A03005          @ 020F9D90
    .word    0xEBFEF851          @ 020F9D94
    .word    0xE1A00006          @ 020F9D98
    .word    0xEB0074D3          @ 020F9D9C
    .word    0xE1A01008          @ 020F9DA0
    .word    0xE1A02005          @ 020F9DA4
    .word    0xE1A03005          @ 020F9DA8
    .word    0xEBFEF84B          @ 020F9DAC
    .word    0xE1A00009          @ 020F9DB0
    .word    0xEB0074CD          @ 020F9DB4
    .word    0xE1A01005          @ 020F9DB8
    .word    0xE1A02005          @ 020F9DBC
    .word    0xE1A03005          @ 020F9DC0
    .word    0xEBFEF845          @ 020F9DC4
    .word    0xE3A00F96          @ 020F9DC8
    .word    0xEAFFFFB3          @ 020F9DCC
    .word    0xE1A00008          @ 020F9DD0
    .word    0xEBFDFED1          @ 020F9DD4
    .word    0xE3500001          @ 020F9DD8
    .word    0x1A0000AC          @ 020F9DDC
    .word    0xE1A02009          @ 020F9DE0
    .word    0xE59F02BC          @ 020F9DE4
    .word    0xE2423001          @ 020F9DE8
    .word    0xE1A01007          @ 020F9DEC
    .word    0xEBFEFB20          @ 020F9DF0
    .word    0xE2850F55          @ 020F9DF4
    .word    0xEAFFFFA8          @ 020F9DF8
    .word    0xEA00000E          @ 020F9DFC
    .word    0xE1A00006          @ 020F9E00
    .word    0xEBFEFB23          @ 020F9E04
    .word    0xE3500001          @ 020F9E08
    .word    0x1A0000A0          @ 020F9E0C
    .word    0xE1A02009          @ 020F9E10
    .word    0xE1A00006          @ 020F9E14
    .word    0xE2423001          @ 020F9E18
    .word    0xE1A01007          @ 020F9E1C
    .word    0xEBFEFB14          @ 020F9E20
    .word    0xE59F0284          @ 020F9E24
    .word    0xEAFFFF9C          @ 020F9E28
    .word    0xE59F0274          @ 020F9E2C
    .word    0xEBFEFB18          @ 020F9E30
    .word    0xE3500001          @ 020F9E34
    .word    0x1A000095          @ 020F9E38
    .word    0xE1A01008          @ 020F9E3C
    .word    0xE1A02008          @ 020F9E40
    .word    0xE1A03007          @ 020F9E44
    .word    0xE1A00009          @ 020F9E48
    .word    0xEBFDFE66          @ 020F9E4C
    .word    0xE1A00008          @ 020F9E50
    .word    0xE1A01008          @ 020F9E54
    .word    0xE1A02008          @ 020F9E58
    .word    0xE1A03007          @ 020F9E5C
    .word    0xEBFDFE61          @ 020F9E60
    .word    0xE3A00F9B          @ 020F9E64
    .word    0xEAFFFF8C          @ 020F9E68
    .word    0xE1A00009          @ 020F9E6C
    .word    0xEBFDFEAA          @ 020F9E70
    .word    0xE3500001          @ 020F9E74
    .word    0x1A000085          @ 020F9E78
    .word    0xE3A05002          @ 020F9E7C
    .word    0xE1A00005          @ 020F9E80
    .word    0xEB007499          @ 020F9E84
    .word    0xE2455003          @ 020F9E88
    .word    0xE1A01005          @ 020F9E8C
    .word    0xE1A02005          @ 020F9E90
    .word    0xE1A03005          @ 020F9E94
    .word    0xEBFEF810          @ 020F9E98
    .word    0xE3A00003          @ 020F9E9C
    .word    0xEB007492          @ 020F9EA0
    .word    0xE1A01005          @ 020F9EA4
    .word    0xE1A02005          @ 020F9EA8
loc_020F9EAC:
    adds     r0, #5                   @ 020F9EAC 0530
    b        loc_020FA1F2             @ 020F9EAE a0e1
    .word    0xEBFEF80A          @ 020F9EB0
    .word    0xE1A00009          @ 020F9EB4
    .word    0xE1A01009          @ 020F9EB8
    .word    0xE1A02008          @ 020F9EBC
    .word    0xE1A03007          @ 020F9EC0
    .word    0xEBFDFE48          @ 020F9EC4
    .word    0xE1A01009          @ 020F9EC8
    .word    0xE1A03007          @ 020F9ECC
    .word    0xE1A00008          @ 020F9ED0
    .word    0xE1A02008          @ 020F9ED4
    .word    0xEBFDFE43          @ 020F9ED8
    .word    0xE3A000C8          @ 020F9EDC
    .word    0xEAFFFF6E          @ 020F9EE0
    .word    0xE1A00008          @ 020F9EE4
    .word    0xEBFDFE8C          @ 020F9EE8
    .word    0xE3500001          @ 020F9EEC
    .word    0x1A000067          @ 020F9EF0
    .word    0xE1A02009          @ 020F9EF4
    .word    0xE59F01A8          @ 020F9EF8
    .word    0xE2423001          @ 020F9EFC
    .word    0xE3A01078          @ 020F9F00
    .word    0xEBFEFADB          @ 020F9F04
    .word    0xE3A000E6          @ 020F9F08
    .word    0xEAFFFF63          @ 020F9F0C
    .word    0xE59F0190          @ 020F9F10
    .word    0xEBFEFADF          @ 020F9F14
    .word    0xE3500001          @ 020F9F18
    .word    0x1A00005C          @ 020F9F1C
    .word    0xE1A01008          @ 020F9F20
    .word    0xE1A02008          @ 020F9F24
    .word    0xE1A03007          @ 020F9F28
    .word    0xE1A00009          @ 020F9F2C
    .word    0xEBFDFE2D          @ 020F9F30
    .word    0xE1A00008          @ 020F9F34
    .word    0xE1A01008          @ 020F9F38
    .word    0xE1A02008          @ 020F9F3C
    .word    0xE1A03007          @ 020F9F40
    .word    0xEBFDFE28          @ 020F9F44
    .word    0xE3A000EE          @ 020F9F48
    .word    0xEAFFFF53          @ 020F9F4C
    .word    0xE1A00009          @ 020F9F50
    .word    0xEBFDFE71          @ 020F9F54
    .word    0xE3500001          @ 020F9F58
    .word    0x03A000F0          @ 020F9F5C
    .word    0xEA000047          @ 020F9F60
    .word    0xE3A05020          @ 020F9F64
    .word    0xE58D5000          @ 020F9F68
    .word    0xE98D0220          @ 020F9F6C
    .word    0xE1A00009          @ 020F9F70
    .word    0xE1A01008          @ 020F9F74
    .word    0xE1A02009          @ 020F9F78
    .word    0xE1A03009          @ 020F9F7C
    .word    0xEBFE0D5B          @ 020F9F80
    .hword   0x5000              @ 020F9F84
loc_020F9F86:
    b        loc_020F9AA4             @ 020F9F86 8de5
    .word    0xE1A00008          @ 020F9F88
    .word    0xE1A01008          @ 020F9F8C
    .word    0xE1A02009          @ 020F9F90
    .word    0xE1A03009          @ 020F9F94
    .word    0xE98D0220          @ 020F9F98
    .word    0xEBFE0D54          @ 020F9F9C
    .word    0xE3A05004          @ 020F9FA0
    .word    0xE1A00005          @ 020F9FA4
    .word    0xEB007450          @ 020F9FA8
    .word    0xE2455005          @ 020F9FAC
    .word    0xE1A01005          @ 020F9FB0
    .word    0xE1A02005          @ 020F9FB4
    .word    0xE1A03005          @ 020F9FB8
    .word    0xEBFEF7C7          @ 020F9FBC
    .word    0xE3A00006          @ 020F9FC0
    .word    0xEB007449          @ 020F9FC4
    .word    0xE1A01005          @ 020F9FC8
    .word    0xE1A02005          @ 020F9FCC
    .word    0xE1A03005          @ 020F9FD0
    .word    0xEBFEF7C1          @ 020F9FD4
    .word    0xE1A00008          @ 020F9FD8
    .word    0xE1A01009          @ 020F9FDC
    .word    0xE1A02008          @ 020F9FE0
    .word    0xE1A03007          @ 020F9FE4
    .word    0xEBFDFDFF          @ 020F9FE8
    .word    0xE1A02008          @ 020F9FEC
    .word    0xE1A03007          @ 020F9FF0
    .word    0xE1A00009          @ 020F9FF4
    .word    0xE1A01009          @ 020F9FF8
    .word    0xEBFDFDFA          @ 020F9FFC
    .word    0xE3A000FA          @ 020FA000
    .word    0xEAFFFF25          @ 020FA004
    .word    0xE1A00008          @ 020FA008
    .word    0xEBFDFE43          @ 020FA00C
    .word    0xE3500001          @ 020FA010
loc_020FA014:
    movs     r6, r3                   @ 020FA014 1e00
    subs     r0, r0, r0               @ 020FA016 001a
    movs     r0, #9                   @ 020FA018 0920
    b        loc_020FA35E             @ 020FA01A a0e1
    .word    0xE59F0084          @ 020FA01C
    .word    0xE2423001          @ 020FA020
    .word    0xE3A01078          @ 020FA024
    .word    0xEBFEFA92          @ 020FA028
    .word    0xE3A00F41          @ 020FA02C
    .word    0xEAFFFF1A          @ 020FA030
    .word    0xE59F006C          @ 020FA034
    .word    0xEBFEFA96          @ 020FA038
    .word    0xE3500001          @ 020FA03C
    .word    0x1A000013          @ 020FA040
    .word    0xE1A01008          @ 020FA044
    .word    0xE1A02008          @ 020FA048
    .word    0xE1A03007          @ 020FA04C
    .word    0xE1A00009          @ 020FA050
    .word    0xEBFDFDE4          @ 020FA054
    .word    0xE1A00008          @ 020FA058
    .word    0xE1A01008          @ 020FA05C
    .word    0xE1A02008          @ 020FA060
    .word    0xE1A03007          @ 020FA064
    .word    0xEBFDFDDF          @ 020FA068
    .word    0xE5845008          @ 020FA06C
    .word    0xEA000007          @ 020FA070
    .word    0xE1A00008          @ 020FA074
    .word    0xEBFDFE28          @ 020FA078
    .word    0xE3500001          @ 020FA07C
    .word    0x059F0030          @ 020FA080
    .word    0x05840008          @ 020FA084
    .word    0xEA000001          @ 020FA088
    .word    0xEBFDFC2B          @ 020FA08C
    .word    0xEBFDFC20          @ 020FA090
    .word    0xEB00001D          @ 020FA094
    .word    0xE28DD01C          @ 020FA098
    .word    0xE8BD83F0          @ 020FA09C

@ ======================================================================
@ sub_020FA0A0  [thumb]  addr=0x020FA0A0 size=0x8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA0A0:
    .thumb
    push     {r2, r4, r5, r7, lr}     @ 020FA0A0 b4b5
    lsls     r3, r4, #8               @ 020FA0A2 2302
    lsls     r6, r1, #4               @ 020FA0A4 0e01
    movs     r0, r0                   @ 020FA0A6 0000

@ ======================================================================
@ sub_020FA0A8  [thumb]  addr=0x020FA0A8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA0A8:
    .thumb
    push     {r4, r6, r7, lr}         @ 020FA0A8 d0b5
    lsls     r3, r4, #8               @ 020FA0AA 2302
    lsls     r5, r3, #9               @ 020FA0AC 5d02
    movs     r0, r0                   @ 020FA0AE 0000
    lsls     r7, r4, #9               @ 020FA0B0 6702
    movs     r0, r0                   @ 020FA0B2 0000
    movs     r7, #0xf                 @ 020FA0B4 0f27
    movs     r0, r0                   @ 020FA0B6 0000
    movs     r7, #0x10                @ 020FA0B8 1027
    movs     r0, r0                   @ 020FA0BA 0000

@ ======================================================================
@ thunk_020FA0BC  [thumb]  addr=0x020FA0BC size=0x50  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020FA0BC:
    .thumb
    ands     r0, r7                   @ 020FA0BC 3840
    push.w   {r2, r6, lr}             @ 020FA0BE 2de94440
    b        loc_020F9C04             @ 020FA0C2 9fe5
    .word    0xE3A05001          @ 020FA0C4
    .word    0xE594100C          @ 020FA0C8
    .word    0xE1A00005          @ 020FA0CC
    .word    0xEBFE1B7A          @ 020FA0D0
    .word    0xE5941010          @ 020FA0D4
    .word    0xE1A00005          @ 020FA0D8
    .word    0xEBFE1B7D          @ 020FA0DC
    .word    0xE3A05003          @ 020FA0E0
    .word    0xE5941014          @ 020FA0E4
    .word    0xE1A00005          @ 020FA0E8
    .word    0xEBFE1B73          @ 020FA0EC
    .word    0xE5941018          @ 020FA0F0
    .word    0xE1A00005          @ 020FA0F4
    .word    0xEBFE1B76          @ 020FA0F8
    .word    0xE3A00000          @ 020FA0FC
    .word    0xE5840000          @ 020FA100
    .word    0xEBFE2692          @ 020FA104
    .word    0xE8BD8038          @ 020FA108

@ ======================================================================
@ sub_020FA10C  [thumb]  addr=0x020FA10C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA10C:
    .thumb
    push     {r2, r4, r5, r7, lr}     @ 020FA10C b4b5
    lsls     r3, r4, #8               @ 020FA10E 2302

@ ======================================================================
@ sub_020FA110  [thumb]  addr=0x020FA110 size=0x3B0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA110:
    .thumb
    lsrs     r0, r6                   @ 020FA110 f040
    .hword   0xE92D              @ 020FA112
    .word    0xE24DD00C          @ 020FA114
    .word    0xE3A07000          @ 020FA118
    .word    0xE59F439C          @ 020FA11C
    .word    0xE3A06001          @ 020FA120
    .word    0xE1A05007          @ 020FA124
    .word    0xEBFE00A4          @ 020FA128
    .word    0xE3100001          @ 020FA12C
    .word    0x1A000001          @ 020FA130
    .word    0xE3100008          @ 020FA134
    .word    0x0A000000          @ 020FA138
    .word    0xE3A05001          @ 020FA13C
    .word    0xEBFE0496          @ 020FA140
    .word    0xE3500001          @ 020FA144
    .word    0x03A05001          @ 020FA148
    .word    0xE3550000          @ 020FA14C
    .word    0x028DD00C          @ 020FA150
    .word    0x08BD80F0          @ 020FA154
    .word    0xE5941008          @ 020FA158
    .word    0xE35100FA          @ 020FA15C
    .word    0xCA00000E          @ 020FA160
    .word    0xAA00009B          @ 020FA164
    .word    0xE35100C8          @ 020FA168
    .word    0xCA000002          @ 020FA16C
    .word    0xAA000047          @ 020FA170
    .word    0xE28DD00C          @ 020FA174
    .word    0xE8BD80F0          @ 020FA178
    .word    0xE35100E6          @ 020FA17C
    .word    0xCA000002          @ 020FA180
    .word    0x0A000061          @ 020FA184
    .word    0xE28DD00C          @ 020FA188
    .word    0xE8BD80F0          @ 020FA18C
    .word    0xE35100EE          @ 020FA190
    .word    0x0A00005D          @ 020FA194
    .word    0xE28DD00C          @ 020FA198
    .word    0xE8BD80F0          @ 020FA19C
    .word    0xE3510F96          @ 020FA1A0
    .word    0xCA000006          @ 020FA1A4
    .word    0xAA000010          @ 020FA1A8
    .word    0xE3510F41          @ 020FA1AC
    .word    0xC28DD00C          @ 020FA1B0
    .word    0xC8BD80F0          @ 020FA1B4
    .word    0x0A0000A5          @ 020FA1B8
    .word    0xE28DD00C          @ 020FA1BC
    .word    0xE8BD80F0          @ 020FA1C0
    .word    0xE59F02F8          @ 020FA1C4
    .word    0xE1510000          @ 020FA1C8
    .word    0xCA000002          @ 020FA1CC
    .word    0x0A000020          @ 020FA1D0
    .word    0xE28DD00C          @ 020FA1D4
    .word    0xE8BD80F0          @ 020FA1D8
    .word    0xE2800005          @ 020FA1DC
    .word    0xE1510000          @ 020FA1E0
    .word    0x0A00001B          @ 020FA1E4
    .word    0xE28DD00C          @ 020FA1E8
    .word    0xE8BD80F0          @ 020FA1EC
    .hword   0x0007              @ 020FA1F0
loc_020FA1F2:
    b        loc_020FA536             @ 020FA1F2 a0e1
    .word    0xEBFDFDC9          @ 020FA1F4
    .word    0xE3500000          @ 020FA1F8
    .word    0x1A000001          @ 020FA1FC
    .word    0xE1A00007          @ 020FA200
    .word    0xEBFDFDDD          @ 020FA204
    .word    0xE1A00006          @ 020FA208
    .word    0xEBFDFDC3          @ 020FA20C
    .word    0xE3500000          @ 020FA210
    .word    0x1A000001          @ 020FA214
    .word    0xE1A00006          @ 020FA218
    .word    0xEBFDFDD7          @ 020FA21C
    .word    0xE1A00007          @ 020FA220
loc_020FA224:
    asrs     r7, r0, #0x20            @ 020FA224 0710
    b        loc_020FA56A             @ 020FA226 a0e1
    .word    0xE1A02006          @ 020FA228
    .word    0xE1A03007          @ 020FA22C
    .word    0xEBFDFD6D          @ 020FA230
    .hword   0x0006              @ 020FA234
loc_020FA236:
    b        loc_020FA57A             @ 020FA236 a0e1
    .word    0xE1A01007          @ 020FA238
    .word    0xE1A02006          @ 020FA23C
    .word    0xE1A03007          @ 020FA240
loc_020FA244:
    stc2l    p11, c14, [r8, #-0x3f4]! @ 020FA244 68fdfdeb
    lsrs     r7, r2, #0x1e            @ 020FA248 970f
    b        loc_020FA75A             @ 020FA24A 86e2
    .word    0xE28DD00C          @ 020FA24C
    .word    0xE5840008          @ 020FA250
    .word    0xE8BD80F0          @ 020FA254
    .word    0xE3A0503C          @ 020FA258
    .word    0xE1A01006          @ 020FA25C
    .word    0xE1A02006          @ 020FA260
    .word    0xE1A03005          @ 020FA264
    .word    0xE3A00000          @ 020FA268
    .word    0xEBFDFD5E          @ 020FA26C
    .word    0xE1A00006          @ 020FA270
    .word    0xE1A01006          @ 020FA274
    .word    0xE1A02006          @ 020FA278
    .word    0xE1A03005          @ 020FA27C
    .word    0xEBFDFD59          @ 020FA280
loc_020FA284:
    lsrs     r3, r3, #0x1e            @ 020FA284 9b0f
    b        loc_020FA9CA             @ 020FA286 a0e3
    .word    0xE28DD00C          @ 020FA288
    .word    0xE5840008          @ 020FA28C
    .word    0xE8BD80F0          @ 020FA290
    .word    0xE1A00007          @ 020FA294
    .word    0xEBFDFDA0          @ 020FA298
    .word    0xE3500000          @ 020FA29C
    .word    0x1A000001          @ 020FA2A0
    .word    0xE1A00007          @ 020FA2A4
    .word    0xEBFDFDB4          @ 020FA2A8
    .word    0xE1A00006          @ 020FA2AC
    .word    0xEBFDFD9A          @ 020FA2B0
    .word    0xE3500000          @ 020FA2B4
    .word    0x1A000001          @ 020FA2B8
    .word    0xE1A00006          @ 020FA2BC
    .word    0xEBFDFDAE          @ 020FA2C0
    .word    0xE1A00007          @ 020FA2C4
    .word    0xE1A01007          @ 020FA2C8
    .word    0xE1A02006          @ 020FA2CC
    .word    0xE1A03007          @ 020FA2D0
    .word    0xEBFDFD44          @ 020FA2D4
    .word    0xE1A00006          @ 020FA2D8
    .word    0xE1A01007          @ 020FA2DC
    .word    0xE1A02006          @ 020FA2E0
    .word    0xE1A03007          @ 020FA2E4
    .word    0xEBFDFD3F          @ 020FA2E8
    .word    0xE3A01078          @ 020FA2EC
    .word    0xE59F01D0          @ 020FA2F0
    .word    0xE1A02007          @ 020FA2F4
    .word    0xE2413079          @ 020FA2F8
    .word    0xEBFEF9DD          @ 020FA2FC
    .word    0xE3A000E6          @ 020FA300
    .word    0xE28DD00C          @ 020FA304
    .word    0xE5840008          @ 020FA308
    .word    0xE8BD80F0          @ 020FA30C
    .word    0xE1A00007          @ 020FA310
    .word    0xEBFDFD81          @ 020FA314
    .word    0xE3500000          @ 020FA318
    .word    0x1A000001          @ 020FA31C
    .word    0xE1A00007          @ 020FA320
    .word    0xEBFDFD95          @ 020FA324
    .word    0xE1A00006          @ 020FA328
    .word    0xEBFDFD7B          @ 020FA32C
    .word    0xE3500000          @ 020FA330
    .word    0x1A000001          @ 020FA334
    .word    0xE1A00006          @ 020FA338
    .word    0xEBFDFD8F          @ 020FA33C
    .word    0xE3A05020          @ 020FA340
    .word    0xE58D5000          @ 020FA344
    .word    0xE98D00A0          @ 020FA348
    .word    0xE1A00007          @ 020FA34C
    .word    0xE1A01006          @ 020FA350
loc_020FA354:
    movs     r0, #7                   @ 020FA354 0720
    b        loc_020FA69A             @ 020FA356 a0e1
    .word    0xE1A03007          @ 020FA358
    .word    0xEBFE0C64          @ 020FA35C
    .word    0xE58D5000          @ 020FA360
    .word    0xE1A00006          @ 020FA364
    .word    0xE1A01006          @ 020FA368
    .word    0xE1A02007          @ 020FA36C
    .word    0xE1A03007          @ 020FA370
    .word    0xE98D00A0          @ 020FA374
    .word    0xEBFE0C5D          @ 020FA378
    .word    0xE3A05004          @ 020FA37C
    .word    0xE1A00005          @ 020FA380
    .word    0xEB007359          @ 020FA384
    .word    0xE2455005          @ 020FA388
    .word    0xE1A01005          @ 020FA38C
    .word    0xE1A02005          @ 020FA390
    .word    0xE1A03005          @ 020FA394
    .word    0xEBFEF6D0          @ 020FA398
    .word    0xE3A00006          @ 020FA39C
    .word    0xEB007352          @ 020FA3A0
    .word    0xE1A01005          @ 020FA3A4
    .word    0xE1A02005          @ 020FA3A8
    .word    0xE1A03005          @ 020FA3AC
    .word    0xEBFEF6CA          @ 020FA3B0
    .word    0xE59F010C          @ 020FA3B4
    .word    0xE1A02007          @ 020FA3B8
    .word    0xE1A03005          @ 020FA3BC
    .word    0xE3A01078          @ 020FA3C0
    .word    0xEBFEF9AB          @ 020FA3C4
    .word    0xE3A00F41          @ 020FA3C8
    .word    0xE28DD00C          @ 020FA3CC
    .word    0xE5840008          @ 020FA3D0
    .word    0xE8BD80F0          @ 020FA3D4
    .word    0xE1A00007          @ 020FA3D8
    .word    0xEBFDFD4F          @ 020FA3DC
    .word    0xE3500000          @ 020FA3E0
    .word    0x1A000001          @ 020FA3E4
    .word    0xE1A00007          @ 020FA3E8
    .word    0xEBFDFD63          @ 020FA3EC
    .word    0xE1A00006          @ 020FA3F0
    .word    0xEBFDFD49          @ 020FA3F4
    .word    0xE3500000          @ 020FA3F8
    .word    0x1A000001          @ 020FA3FC
loc_020FA400:
    movs     r6, r0                   @ 020FA400 0600
    b        loc_020FA746             @ 020FA402 a0e1
    .word    0xEBFDFD5D          @ 020FA404
    .word    0xE1A00006          @ 020FA408
    .word    0xE1A01007          @ 020FA40C
    .word    0xE1A02006          @ 020FA410
    .word    0xE1A03007          @ 020FA414
    .word    0xEBFDFCF3          @ 020FA418
    .word    0xE1A00007          @ 020FA41C
    .word    0xE1A01007          @ 020FA420
    .word    0xE1A02006          @ 020FA424
    .word    0xE1A03007          @ 020FA428
    .word    0xEBFDFCEE          @ 020FA42C
    .word    0xE3A01078          @ 020FA430
    .word    0xE59F008C          @ 020FA434
    .word    0xE1A02007          @ 020FA438
    .word    0xE2413079          @ 020FA43C
    .word    0xEBFEF98C          @ 020FA440
    .word    0xE3A00F41          @ 020FA444
    .word    0xE28DD00C          @ 020FA448
    .word    0xE5840008          @ 020FA44C
    .word    0xE8BD80F0          @ 020FA450
    .word    0xE1A00007          @ 020FA454
    .word    0xEBFDFD30          @ 020FA458
    .word    0xE3500000          @ 020FA45C
    .word    0x1A000001          @ 020FA460
    .word    0xE1A00007          @ 020FA464
    .word    0xEBFDFD44          @ 020FA468
    .word    0xE1A00006          @ 020FA46C
    .word    0xEBFDFD2A          @ 020FA470
    .word    0xE3500000          @ 020FA474
    .word    0x1A000001          @ 020FA478
    .word    0xE1A00006          @ 020FA47C
    .word    0xEBFDFD3E          @ 020FA480
    .word    0xE3A0503C          @ 020FA484
    .word    0xE1A01006          @ 020FA488
    .word    0xE1A02006          @ 020FA48C
    .word    0xE1A03005          @ 020FA490
    .word    0xE3A00000          @ 020FA494
    .word    0xEBFDFCD3          @ 020FA498
    .word    0xE1A00006          @ 020FA49C
    .word    0xE1A01006          @ 020FA4A0
    .word    0xE1A02006          @ 020FA4A4
    .word    0xE1A03005          @ 020FA4A8
    .word    0xEBFDFCCE          @ 020FA4AC
    .word    0xE28500D2          @ 020FA4B0
    .word    0xE5840008          @ 020FA4B4
    .word    0xE28DD00C          @ 020FA4B8
    .word    0xE8BD80F0          @ 020FA4BC

@ ======================================================================
@ sub_020FA4C0  [thumb]  addr=0x020FA4C0 size=0x8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA4C0:
    .thumb
    push     {r2, r4, r5, r7, lr}     @ 020FA4C0 b4b5
    lsls     r3, r4, #8               @ 020FA4C2 2302
    lsls     r2, r4, #9               @ 020FA4C4 6202
    movs     r0, r0                   @ 020FA4C6 0000

@ ======================================================================
@ sub_020FA4C8  [thumb]  addr=0x020FA4C8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA4C8:
    .thumb
    push     {r4, r6, r7, lr}         @ 020FA4C8 d0b5
    lsls     r3, r4, #8               @ 020FA4CA 2302

@ ======================================================================
@ thunk_020FA4CC  [thumb]  addr=0x020FA4CC size=0x34  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020FA4CC:
    .thumb
    ands     r0, r1                   @ 020FA4CC 0840
    stmdb    sp!, {r5}                @ 020FA4CE 2de92000
    b        loc_020FA014             @ 020FA4D2 9fe5
    .word    0xE3A01C02          @ 020FA4D4
    .word    0xEBFDFAD3          @ 020FA4D8
    .word    0xE59F2018          @ 020FA4DC
    .word    0xE59F1018          @ 020FA4E0
    .word    0xE5802010          @ 020FA4E4
    .word    0xE5900014          @ 020FA4E8
    .word    0xE5810000          @ 020FA4EC
    .word    0xEB000010          @ 020FA4F0
    .word    0xE8BD8008          @ 020FA4F4
    .word    0x020FA700          @ 020FA4F8
    .word    0x020FA73C          @ 020FA4FC | func pointer -> thunk_020FA73C

@ ======================================================================
@ sub_020FA500  [thumb]  addr=0x020FA500 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA500:
    .thumb
    push     {r3, r5, r6, r7, lr}     @ 020FA500 e8b5
    lsls     r3, r4, #8               @ 020FA502 2302

@ ======================================================================
@ sub_020FA504  [thumb]  addr=0x020FA504 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020FA504:
    .thumb
    movs     r7, r1                   @ 020FA504 0f00
    .hword   0xE92D              @ 020FA506
    .word    0xE59D2000          @ 020FA508
    .word    0xE59F0020          @ 020FA50C
    .word    0xE59D1004          @ 020FA510
    .word    0xE58020B0          @ 020FA514
    .word    0xE59D2008          @ 020FA518
    .word    0xE58010B4          @ 020FA51C
    .word    0xE59D100C          @ 020FA520
    .word    0xE58020B8          @ 020FA524
    .word    0xE58010BC          @ 020FA528
    .word    0xE28DD010          @ 020FA52C
    .word    0xE12FFF1E          @ 020FA530

@ ======================================================================
@ sub_020FA534  [thumb]  addr=0x020FA534 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA534:
    .thumb
    push     {r2, r3, r5, r6, r7, lr} @ 020FA534 ecb5
loc_020FA536:
    lsls     r3, r4, #8               @ 020FA536 2302

@ ======================================================================
@ sub_020FA538  [thumb]  addr=0x020FA538 size=0x1C0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA538:
    .thumb
    lsrs     r0, r6                   @ 020FA538 f040
    .hword   0xE92D              @ 020FA53A
    .word    0xE24DD00C          @ 020FA53C
    .word    0xE3A04000          @ 020FA540
    .word    0xE59F11AC          @ 020FA544
    .word    0xE1A00004          @ 020FA548
    .word    0xE5814000          @ 020FA54C
    .word    0xEBFDFCF2          @ 020FA550
    .word    0xE3500000          @ 020FA554
    .word    0x1A000001          @ 020FA558
    .word    0xE1A00004          @ 020FA55C
    .word    0xEBFDFD06          @ 020FA560
    .word    0xE3A04001          @ 020FA564
    .hword   0x0004              @ 020FA568
loc_020FA56A:
    b        loc_020FA8AE             @ 020FA56A a0e1
    .word    0xEBFDFCEB          @ 020FA56C
    .word    0xE3500000          @ 020FA570
    .word    0x1A000001          @ 020FA574
    .hword   0x0004              @ 020FA578
loc_020FA57A:
    b        loc_020FA8BE             @ 020FA57A a0e1
    .word    0xEBFDFCFF          @ 020FA57C
    .word    0xE3A05000          @ 020FA580
    .word    0xE1A00005          @ 020FA584
    .word    0xE1A01005          @ 020FA588
    .word    0xE1A02005          @ 020FA58C
    .word    0xE1A03005          @ 020FA590
    .word    0xEBFDFC94          @ 020FA594
    .word    0xE1A01005          @ 020FA598
    .word    0xE1A02005          @ 020FA59C
    .word    0xE1A03005          @ 020FA5A0
    .word    0xE3A00001          @ 020FA5A4
    .word    0xEBFDFC8F          @ 020FA5A8
    .word    0xE1A00005          @ 020FA5AC
    .word    0xEBFE39DD          @ 020FA5B0
    .word    0xE59F013C          @ 020FA5B4
    .word    0xE59010B0          @ 020FA5B8
    .word    0xE59000B4          @ 020FA5BC
    .word    0xE3510000          @ 020FA5C0
    .word    0x1A000001          @ 020FA5C4
    .word    0xEBFE1A32          @ 020FA5C8
    .word    0xEA000002          @ 020FA5CC
    .word    0xE3510001          @ 020FA5D0
    .word    0x1A000001          @ 020FA5D4
    .word    0xEBFE1A33          @ 020FA5D8
    .word    0xE1A05000          @ 020FA5DC
    .word    0xE59F4110          @ 020FA5E0
    .word    0xE3A07000          @ 020FA5E4
    .word    0xE5845004          @ 020FA5E8
    .word    0xE3A00020          @ 020FA5EC
    .word    0xE58D0000          @ 020FA5F0
    .word    0xE98D0081          @ 020FA5F4
    .word    0xE59400B0          @ 020FA5F8
    .word    0xE59410B4          @ 020FA5FC
    .word    0xE1A02007          @ 020FA600
    .word    0xE1A03007          @ 020FA604
    .word    0xEBFE0BB9          @ 020FA608
    .word    0xE1A00007          @ 020FA60C
    .word    0xEB0058AF          @ 020FA610
    .word    0xE2476001          @ 020FA614
    .word    0xE58D6000          @ 020FA618
    .word    0xE58D6004          @ 020FA61C
    .word    0xE59410B0          @ 020FA620
    .word    0xE59420B4          @ 020FA624
    .word    0xE59430BC          @ 020FA628
    .word    0xE1A01801          @ 020FA62C
    .word    0xE1A02802          @ 020FA630
    .word    0xE1A03803          @ 020FA634
    .word    0xE1A01841          @ 020FA638
    .word    0xE1A02842          @ 020FA63C
    .word    0xE1A03843          @ 020FA640
    .word    0xEBFEF678          @ 020FA644
    .word    0xE1A00007          @ 020FA648
    .word    0xE59F50A8          @ 020FA64C
    .word    0xEB00589B          @ 020FA650
    .word    0xE59420BC          @ 020FA654
    .word    0xE1A01000          @ 020FA658
    .word    0xE1A02802          @ 020FA65C
    .word    0xE1A02842          @ 020FA660
    .word    0xE58D2000          @ 020FA664
    .word    0xE59420B0          @ 020FA668
    .word    0xE59430B4          @ 020FA66C
    .word    0xE1A02802          @ 020FA670
    .word    0xE1A03803          @ 020FA674
    .word    0xE1A00005          @ 020FA678
    .word    0xE1A02842          @ 020FA67C
    .word    0xE1A03843          @ 020FA680
    .word    0xEBFEF725          @ 020FA684
    .word    0xE1A00005          @ 020FA688
    .word    0xEBFE3B0F          @ 020FA68C
    .word    0xEBFEACCC          @ 020FA690
    .word    0xE3A01001          @ 020FA694
    .hword   0x00AC              @ 020FA698
loc_020FA69A:
    b        loc_020FA1A6             @ 020FA69A 84e5
    .word    0xE3A0200D          @ 020FA69C
    .word    0xE1A03001          @ 020FA6A0
    .word    0xEBFEABEB          @ 020FA6A4
    .word    0xE59410B8          @ 020FA6A8
    .word    0xE59400AC          @ 020FA6AC
    .word    0xE28110C5          @ 020FA6B0
    .word    0xEBFEAC6C          @ 020FA6B4
    .word    0xE58D6000          @ 020FA6B8
    .word    0xE58D0004          @ 020FA6BC
    .word    0xE1A00005          @ 020FA6C0
    .word    0xE1A01007          @ 020FA6C4
    .word    0xE1A02007          @ 020FA6C8
    .word    0xE1A03007          @ 020FA6CC
    .word    0xEBFE3AE9          @ 020FA6D0
    .word    0xE1A00005          @ 020FA6D4
    .word    0xEBFE3AF1          @ 020FA6D8
    .word    0xE59400B8          @ 020FA6DC
    .word    0xE3500002          @ 020FA6E0
    .word    0x828DD00C          @ 020FA6E4
    .word    0x88BD80F0          @ 020FA6E8
    .word    0xEB00002B          @ 020FA6EC
    .word    0xE28DD00C          @ 020FA6F0
    .word    0xE8BD80F0          @ 020FA6F4

@ ======================================================================
@ sub_020FA6F8  [thumb]  addr=0x020FA6F8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA6F8:
    .thumb
    push     {r2, r3, r5, r6, r7, lr} @ 020FA6F8 ecb5
    lsls     r3, r4, #8               @ 020FA6FA 2302

@ ======================================================================
@ sub_020FA6FC  [thumb]  addr=0x020FA6FC size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA6FC:
    .thumb
    push     {r3, r4, r5, r6, r7, lr} @ 020FA6FC f8b5
    lsls     r3, r4, #8               @ 020FA6FE 2302
    movs     r0, r6                   @ 020FA700 3000
    b        loc_020FA244             @ 020FA702 9fe5
    .word    0xE5901000          @ 020FA704
    .word    0xE35100C8          @ 020FA708
    .word    0xCA000004          @ 020FA70C
    .word    0xAA000005          @ 020FA710
    .word    0xE3510000          @ 020FA714
    .word    0x03A010C8          @ 020FA718
    .word    0x05801000          @ 020FA71C
    .word    0xE12FFF1E          @ 020FA720
    .word    0xE35100D2          @ 020FA724
    .word    0xE12FFF1E          @ 020FA728
    .word    0xE3A010D2          @ 020FA72C
    .word    0xE5801000          @ 020FA730
    .word    0xE12FFF1E          @ 020FA734

@ ======================================================================
@ sub_020FA738  [thumb]  addr=0x020FA738 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA738:
    .thumb
    push     {r2, r3, r5, r6, r7, lr} @ 020FA738 ecb5
    lsls     r3, r4, #8               @ 020FA73A 2302

@ ======================================================================
@ thunk_020FA73C  [thumb]  addr=0x020FA73C size=0x58  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020FA73C:
    .thumb
    ands     r0, r2                   @ 020FA73C 1040
    push.w   {r2, r3, r6}             @ 020FA73E 2de94c00
    b        loc_020FA284             @ 020FA742 9fe5
    .word    0xEBFEF6EF          @ 020FA744
    .word    0xE3A00000          @ 020FA748
    .word    0xEBFE3994          @ 020FA74C
    .word    0xE59F4040          @ 020FA750
    .word    0xE59400AC          @ 020FA754
    .word    0xEBFEAC2E          @ 020FA758
    .word    0xE59420B0          @ 020FA75C
    .word    0xE5941004          @ 020FA760
    .word    0xE3520000          @ 020FA764
    .word    0xE59400B4          @ 020FA768
    .word    0x1A000001          @ 020FA76C
    .word    0xEBFE19D2          @ 020FA770
    .word    0xEA000002          @ 020FA774
    .word    0xE3520001          @ 020FA778
    .word    0x1A000000          @ 020FA77C
    .word    0xEBFE19D4          @ 020FA780
    .word    0xE59F0010          @ 020FA784
    .word    0xE3A01000          @ 020FA788
    .word    0xE5801000          @ 020FA78C
    .word    0xE8BD8010          @ 020FA790

@ ======================================================================
@ sub_020FA794  [thumb]  addr=0x020FA794 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA794:
    .thumb
    push     {r3, r4, r5, r6, r7, lr} @ 020FA794 f8b5
    lsls     r3, r4, #8               @ 020FA796 2302

@ ======================================================================
@ sub_020FA798  [thumb]  addr=0x020FA798 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA798:
    .thumb
    push     {r2, r3, r5, r6, r7, lr} @ 020FA798 ecb5
    lsls     r3, r4, #8               @ 020FA79A 2302

@ ======================================================================
@ sub_020FA79C  [thumb]  addr=0x020FA79C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA79C:
    .thumb
    push     {r3, r5, r6, r7, lr}     @ 020FA79C e8b5
    lsls     r3, r4, #8               @ 020FA79E 2302

@ ======================================================================
@ sub_020FA7A0  [thumb]  addr=0x020FA7A0 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA7A0:
    .thumb
    eors     r0, r6                   @ 020FA7A0 7040
    push.w   {r2, r6, sb, sl, lr}     @ 020FA7A2 2de94446
    .hword   0xEBFE              @ 020FA7A6
    .word    0xE59F4058          @ 020FA7A8
    .word    0xE3A06000          @ 020FA7AC
    .word    0xE59400B0          @ 020FA7B0
    .word    0xE1A01006          @ 020FA7B4
    .word    0xE2600001          @ 020FA7B8
    .word    0xEBFE159E          @ 020FA7BC
    .word    0xE59400B4          @ 020FA7C0
    .word    0xE3A05001          @ 020FA7C4
    .word    0xE1A01015          @ 020FA7C8
    .word    0xE59400B0          @ 020FA7CC
    .word    0xEBFE1599          @ 020FA7D0
    .word    0xE1A00006          @ 020FA7D4
    .word    0xE1A01006          @ 020FA7D8
    .word    0xE1A02005          @ 020FA7DC
    .word    0xE1A03006          @ 020FA7E0
    .word    0xEBFE11E5          @ 020FA7E4
    .word    0xE1A00005          @ 020FA7E8
    .word    0xE1A02005          @ 020FA7EC
    .word    0xE1A01006          @ 020FA7F0
    .word    0xE1A03006          @ 020FA7F4
    .word    0xEBFE11E0          @ 020FA7F8
    .word    0xE3A00003          @ 020FA7FC
    .word    0xEBFE4673          @ 020FA800
    .word    0xE8BD8070          @ 020FA804

@ ======================================================================
@ sub_020FA808  [thumb]  addr=0x020FA808 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA808:
    .thumb
    push     {r2, r3, r5, r6, r7, lr} @ 020FA808 ecb5
    lsls     r3, r4, #8               @ 020FA80A 2302

@ ======================================================================
@ thunk_020FA80C  [thumb]  addr=0x020FA80C size=0x38  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020FA80C:
    .thumb
    ands     r0, r1                   @ 020FA80C 0840
    stmdb    sp!, {r5}                @ 020FA80E 2de92000
    b        loc_020FA354             @ 020FA812 9fe5
    .word    0xE3A01C02          @ 020FA814
    .word    0xEBFDFA03          @ 020FA818
    .word    0xE59F2018          @ 020FA81C
    .word    0xE59F1018          @ 020FA820
    .word    0xE5802010          @ 020FA824
    .word    0xE5900014          @ 020FA828
    .word    0xE5810000          @ 020FA82C
    .word    0xEB00001F          @ 020FA830
    .word    0xE8BD8008          @ 020FA834
    .word    0x020FAA0C          @ 020FA838 | func pointer -> sub_020FAA0C
    .word    0x020FAA38          @ 020FA83C
    .word    0x0223B6AC          @ 020FA840

@ ======================================================================
@ sub_020FA844  [arm]  addr=0x020FA844 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FA844:
    .arm
    push     {r0, r1, r2, r3}         @ 020FA844 0f002de9
    ldr      r2, [sp]                 @ 020FA848 00209de5
    ldr      r0, [pc, #0x30]          @ 020FA84C 30009fe5
    ldr      r1, [sp, #4]             @ 020FA850 04109de5
    str      r2, [r0, #0x14]          @ 020FA854 142080e5
    ldr      r2, [sp, #8]             @ 020FA858 08209de5
    str      r1, [r0, #0x18]          @ 020FA85C 181080e5
    ldr      r1, [sp, #0xc]           @ 020FA860 0c109de5
    str      r2, [r0, #0x1c]          @ 020FA864 1c2080e5
    ldr      r2, [sp, #0x14]          @ 020FA868 14209de5
    str      r1, [r0, #0x20]          @ 020FA86C 201080e5
    ldr      r1, [sp, #0x10]          @ 020FA870 10109de5
    str      r2, [r0, #0x28]          @ 020FA874 282080e5
    str      r1, [r0, #0x24]          @ 020FA878 241080e5
    add      sp, sp, #0x10            @ 020FA87C 10d08de2
    bx       lr                       @ 020FA880 1eff2fe1
    .word    0x0223B6AC          @ 020FA884

@ ======================================================================
@ sub_020FA888  [arm]  addr=0x020FA888 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FA888:
    .arm
    ldr      r0, [pc, #0x10]          @ 020FA888 10009fe5
    ldr      r0, [r0]                 @ 020FA88C 000090e5
    cmp      r0, #0                   @ 020FA890 000050e3
    moveq    r0, #1                   @ 020FA894 0100a003
    movne    r0, #0                   @ 020FA898 0000a013
    bx       lr                       @ 020FA89C 1eff2fe1
    .word    0x0223B6AC          @ 020FA8A0

@ ======================================================================
@ thunk_020FA8A4  [arm]  addr=0x020FA8A4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020FA8A4:
    .arm
    ldr      ip, [pc, #4]             @ 020FA8A4 04c09fe5 | func pointer
    mov      r0, #2                   @ 020FA8A8 0200a0e3
    bx       ip                       @ 020FA8AC 1cff2fe1
    .word    0x020BBA38          @ 020FA8B0 | func pointer -> sub_020BBA38

@ ======================================================================
@ sub_020FA8B4  [arm]  addr=0x020FA8B4 size=0x158  category=unknown
@   - Contains a loop
@   - Calls: sub_020BB588, sub_0210CD64, sub_020BBA54
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FA8B4:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 020FA8B4 f0402de9
    sub      sp, sp, #0xdc            @ 020FA8B8 dcd04de2
    ldr      r0, [pc, #0x12c]         @ 020FA8BC 2c019fe5
    mov      r6, #0                   @ 020FA8C0 0060a0e3
    strh     r6, [r0, #8]             @ 020FA8C4 b860c0e1
    sub      r1, r6, #2               @ 020FA8C8 021046e2
    str      r1, [r0, #4]             @ 020FA8CC 041080e5
    sub      r1, r6, #1               @ 020FA8D0 011046e2
    strh     r1, [r0, #0xa]           @ 020FA8D4 ba10c0e1
    mov      r1, #0x41                @ 020FA8D8 4110a0e3
    strh     r1, [r0, #0xc]           @ 020FA8DC bc10c0e1
    strh     r6, [r0, #0xe]           @ 020FA8E0 be60c0e1
    ldr      r5, [r0, #0x24]          @ 020FA8E4 245090e5
    mov      r1, #0x20                @ 020FA8E8 2010a0e3
    strh     r5, [r0, #0x10]          @ 020FA8EC b051c0e1
    ldr      r4, [r0, #0x14]          @ 020FA8F0 144090e5
    ldr      r3, [r0, #0x18]          @ 020FA8F4 183090e5
    ldr      r2, [r0, #0x1c]          @ 020FA8F8 1c2090e5
    ldr      r0, [r0, #0x20]          @ 020FA8FC 200090e5
    str      r4, [sp, #0x70]          @ 020FA900 70408de5
    str      r3, [sp, #0x74]          @ 020FA904 74308de5
    str      r2, [sp, #0x78]          @ 020FA908 78208de5
    str      r0, [sp, #0x7c]          @ 020FA90C 7c008de5
    str      r6, [sp, #0x80]          @ 020FA910 80608de5
    str      r1, [sp, #0x84]          @ 020FA914 84108de5
    cmp      r5, #1                   @ 020FA918 010055e3
    beq      loc_020FA92C             @ 020FA91C 0200000a
    sub      r0, r5, #3               @ 020FA920 030045e2
    cmp      r0, #1                   @ 020FA924 010050e3
    bhi      loc_020FA934             @ 020FA928 0100008a
loc_020FA92C:
    mov      r0, #0x22                @ 020FA92C 2200a0e3
    str      r0, [sp, #0x84]          @ 020FA930 84008de5
loc_020FA934:
    ldr      r6, [pc, #0xb8]          @ 020FA934 b8609fe5
    mov      r7, #0                   @ 020FA938 0070a0e3
    ldr      ip, [pc, #0xb4]          @ 020FA93C b4c09fe5
    ldr      r3, [pc, #0xb4]          @ 020FA940 b4309fe5
    ldr      r2, [pc, #0xb4]          @ 020FA944 b4209fe5
    ldr      r1, [pc, #0xb4]          @ 020FA948 b4109fe5
    ldr      r0, [pc, #0xb4]          @ 020FA94C b4009fe5
    sub      r5, sp, #0xc             @ 020FA950 0c504de2
    str      ip, [sp, #0x90]          @ 020FA954 90c08de5
    add      r4, sp, #0x70            @ 020FA958 70408de2
    mov      lr, r5                   @ 020FA95C 05e0a0e1
    strh     r7, [sp, #0x88]          @ 020FA960 b878cde1
    strh     r7, [sp, #0x8a]          @ 020FA964 ba78cde1
    str      r6, [sp, #0x8c]          @ 020FA968 8c608de5
    str      r3, [sp, #0x94]          @ 020FA96C 94308de5
    str      r2, [sp, #0x98]          @ 020FA970 98208de5
    str      r1, [sp, #0x9c]          @ 020FA974 9c108de5
    str      r0, [sp, #0xa8]          @ 020FA978 a8008de5
    mov      ip, #6                   @ 020FA97C 06c0a0e3
loc_020FA980:
    ldm      r4!, {r0, r1, r2, r3}    @ 020FA980 0f00b4e8
    stm      lr!, {r0, r1, r2, r3}    @ 020FA984 0f00aee8
    subs     ip, ip, #1               @ 020FA988 01c05ce2
    bne      loc_020FA980             @ 020FA98C fbffff1a
    ldm      r4, {r0, r1, r2}         @ 020FA990 070094e8
    stm      lr, {r0, r1, r2}         @ 020FA994 07008ee8
    mov      r0, #2                   @ 020FA998 0200a0e3
    ldm      r5, {r1, r2, r3}         @ 020FA99C 0e0095e8
    bl       sub_020BB588             @ 020FA9A0 f802ffeb
    ldr      r0, [pc, #0x44]          @ 020FA9A4 44009fe5
    ldr      r1, [sp, #0x84]          @ 020FA9A8 84109de5
    ldr      r0, [r0, #0x28]          @ 020FA9AC 280090e5
    mov      r2, #3                   @ 020FA9B0 0320a0e3
    str      r2, [sp, #0x60]          @ 020FA9B4 60208de5
    strh     r0, [sp, #0x68]          @ 020FA9B8 b806cde1
    cmp      r1, #0x22                @ 020FA9BC 220051e3
    bne      loc_020FA9CC             @ 020FA9C0 0100001a
    bl       sub_0210CD64             @ 020FA9C4 e64800eb
    strh     r0, [sp, #0x68]          @ 020FA9C8 b806cde1
loc_020FA9CC:
    add      r0, sp, #0x60            @ 020FA9CC 60008de2
    sub      ip, sp, #0xc             @ 020FA9D0 0cc04de2
    ldm      r0, {r0, r1, r2, r3}     @ 020FA9D4 0f0090e8
    stm      ip, {r0, r1, r2, r3}     @ 020FA9D8 0f008ce8
    mov      r0, #2                   @ 020FA9DC 0200a0e3
    ldm      ip, {r1, r2, r3}         @ 020FA9E0 0e009ce8
    bl       sub_020BBA54             @ 020FA9E4 1a04ffeb
    add      sp, sp, #0xdc            @ 020FA9E8 dcd08de2
    pop      {r4, r5, r6, r7, pc}     @ 020FA9EC f080bde8
    .word    0x0223B6AC          @ 020FA9F0
    .word    0x0223B6B0          @ 020FA9F4
    .word    0x0223B6B8          @ 020FA9F8
    .word    0x0223B6B4          @ 020FA9FC
    .word    0x0223B6B6          @ 020FAA00
    .word    0x0223B6BA          @ 020FAA04
    .word    0x0223B6BC          @ 020FAA08

@ ======================================================================
@ sub_020FAA0C  [arm]  addr=0x020FAA0C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BBA1C, task_find_by_id, sub_02079118
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FAA0C:
    .arm
    push     {r3, lr}                 @ 020FAA0C 08402de9
    mov      r0, #2                   @ 020FAA10 0200a0e3
    bl       sub_020BBA1C             @ 020FAA14 0004ffeb
    cmp      r0, #1                   @ 020FAA18 010050e3
    popne    {r3, pc}                 @ 020FAA1C 0880bd18
    ldr      r0, [pc, #0xc]           @ 020FAA20 0c009fe5
    ldr      r0, [r0]                 @ 020FAA24 000090e5
    bl       task_find_by_id          @ 020FAA28 cbf9fdeb
    bl       sub_02079118             @ 020FAA2C b9f9fdeb
    pop      {r3, pc}                 @ 020FAA30 0880bde8
    .word    0x0223B6AC          @ 020FAA34
    .word    0xE59F0008          @ 020FAA38
    .word    0xE3A01000          @ 020FAA3C
    .word    0xE5801000          @ 020FAA40
    .word    0xE12FFF1E          @ 020FAA44
    .word    0x0223B6AC          @ 020FAA48

@ ======================================================================
@ sub_020FAA4C  [arm]  addr=0x020FAA4C size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create, sub_020FAAD0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FAA4C:
    .arm
    push     {r3, lr}                 @ 020FAA4C 08402de9
    ldr      r0, [pc, #0x24]          @ 020FAA50 24009fe5 | func pointer
    mov      r1, #0x200               @ 020FAA54 021ca0e3
    bl       task_create              @ 020FAA58 73f9fdeb
    ldr      r2, [pc, #0x1c]          @ 020FAA5C 1c209fe5 | func pointer
    ldr      r1, [pc, #0x1c]          @ 020FAA60 1c109fe5
    str      r2, [r0, #0x10]          @ 020FAA64 102080e5
    ldr      r2, [r0, #0x14]          @ 020FAA68 142090e5
    mov      r0, #0                   @ 020FAA6C 0000a0e3
    str      r2, [r1]                 @ 020FAA70 002081e5
    bl       sub_020FAAD0             @ 020FAA74 150000eb
    pop      {r3, pc}                 @ 020FAA78 0880bde8
    .word    0x020FAB54          @ 020FAA7C | func pointer -> sub_020FAB54
    .word    0x020FB0FC          @ 020FAA80 | func pointer -> sub_020FB0FC
    .word    0x0223B6D8          @ 020FAA84

@ ======================================================================
@ sub_020FAA88  [arm]  addr=0x020FAA88 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FAA88:
    .arm
    ldr      r0, [pc, #0x10]          @ 020FAA88 10009fe5
    ldr      r0, [r0]                 @ 020FAA8C 000090e5
    cmp      r0, #0                   @ 020FAA90 000050e3
    moveq    r0, #1                   @ 020FAA94 0100a003
    movne    r0, #0                   @ 020FAA98 0000a013
    bx       lr                       @ 020FAA9C 1eff2fe1
    .word    0x0223B6D8          @ 020FAAA0

@ ======================================================================
@ sub_020FAAA4  [arm]  addr=0x020FAAA4 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FAAA4:
    .arm
    push     {r0, r1, r2, r3}         @ 020FAAA4 0f002de9
    ldr      r1, [sp]                 @ 020FAAA8 00109de5
    ldr      r0, [pc, #0x18]          @ 020FAAAC 18009fe5
    ldr      r2, [sp, #4]             @ 020FAAB0 04209de5
    str      r1, [r0, #0x110]         @ 020FAAB4 101180e5
    ldr      r1, [sp, #8]             @ 020FAAB8 08109de5
    str      r2, [r0, #0x114]         @ 020FAABC 142180e5
    str      r1, [r0, #0x118]         @ 020FAAC0 181180e5
    add      sp, sp, #0x10            @ 020FAAC4 10d08de2
    bx       lr                       @ 020FAAC8 1eff2fe1
    .word    0x0223B700          @ 020FAACC

@ ======================================================================
@ sub_020FAAD0  [arm]  addr=0x020FAAD0 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: resource_ref_acquire, sub_0208BE88, sub_0208BEB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FAAD0:
    .arm
    push     {r4, lr}                 @ 020FAAD0 10402de9
    ldr      r1, [pc, #0x68]          @ 020FAAD4 68109fe5
    mov      r4, #0                   @ 020FAAD8 0040a0e3
    str      r4, [r1, #0xd0]          @ 020FAADC d04081e5
    str      r4, [r1, #0xd4]          @ 020FAAE0 d44081e5
    cmp      r0, #1                   @ 020FAAE4 010050e3
    bne      loc_020FAB24             @ 020FAAE8 0d00001a
    orr      r0, r4, #1               @ 020FAAEC 010084e3
    ldr      r2, [pc, #0x50]          @ 020FAAF0 50209fe5
    str      r0, [r1, #0xd4]          @ 020FAAF4 d40081e5
    ldr      r0, [pc, #0x4c]          @ 020FAAF8 4c009fe5
    str      r2, [r1, #0x110]         @ 020FAAFC 102181e5
    ldr      r2, [pc, #0x48]          @ 020FAB00 48209fe5
    str      r0, [r1, #0x114]         @ 020FAB04 140181e5
    mov      r0, #0xc                 @ 020FAB08 0c00a0e3
    str      r2, [r1, #0x118]         @ 020FAB0C 182181e5
    .thumb
loc_020FAB10:
    movs     r3, #0xfd                @ 020FAB10 fd23
    .hword   0xEBFE              @ 020FAB12
    .word    0xE1A00004          @ 020FAB14
    .word    0xE1A02004          @ 020FAB18
    .word    0xE3A0100F          @ 020FAB1C
    .word    0xEBFE023C          @ 020FAB20
    .arm
loc_020FAB24:
    mov      r0, #4                   @ 020FAB24 0400a0e3
    bl       resource_ref_acquire     @ 020FAB28 7f38feeb
    mov      r0, #9                   @ 020FAB2C 0900a0e3
    bl       sub_0208BE88             @ 020FAB30 d444feeb
    mov      r0, #0x7f                @ 020FAB34 7f00a0e3
    bl       sub_0208BE88             @ 020FAB38 d244feeb
    bl       sub_0208BEB4             @ 020FAB3C dc44feeb
    pop      {r4, pc}                 @ 020FAB40 1080bde8
    .word    0x0223B700          @ 020FAB44
    .word    0x0223B6E0          @ 020FAB48
    .word    0x0223B6DC          @ 020FAB4C
    .word    0x0223B6E4          @ 020FAB50

@ ======================================================================
@ sub_020FAB54  [arm]  addr=0x020FAB54 size=0x268  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020FB32C, sub_0208BFE0, sub_020B8A98, sub_02111070, sub_020B7EE0, sub_020FB5D4, sub_020B8A78, thunk_021110A8 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FAB54:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020FAB54 f0412de9
    sub      sp, sp, #0x10            @ 020FAB58 10d04de2
    ldr      r6, [pc, #0x584]         @ 020FAB5C 84659fe5
    ldr      r4, [pc, #0x584]         @ 020FAB60 84459fe5
    ldr      r1, [r6, #0xd0]          @ 020FAB64 d01096e5
    mov      r8, #2                   @ 020FAB68 0280a0e3
    cmp      r1, r4                   @ 020FAB6C 040051e1
    mov      r5, #1                   @ 020FAB70 0150a0e3
    mov      r7, #0                   @ 020FAB74 0070a0e3
    bgt      loc_020FABFC             @ 020FAB78 1f0000ca
    cmp      r1, r4                   @ 020FAB7C 040051e1
    bge      loc_020FAF8C             @ 020FAB80 010100aa
    cmp      r1, #0xdc                @ 020FAB84 dc0051e3
    bgt      loc_020FABBC             @ 020FAB88 0b0000ca
    bge      loc_020FAD9C             @ 020FAB8C 820000aa
    cmp      r1, #0xc8                @ 020FAB90 c80051e3
    bgt      loc_020FABAC             @ 020FAB94 040000ca
    bge      loc_020FAC9C             @ 020FAB98 3f0000aa
    cmp      r1, #0                   @ 020FAB9C 000051e3
    beq      loc_020FAC80             @ 020FABA0 3600000a
    add      sp, sp, #0x10            @ 020FABA4 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FABA8 f081bde8
loc_020FABAC:
    cmp      r1, #0xd2                @ 020FABAC d20051e3
    beq      loc_020FACE0             @ 020FABB0 4a00000a
    add      sp, sp, #0x10            @ 020FABB4 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FABB8 f081bde8
loc_020FABBC:
    cmp      r1, #0xf0                @ 020FABBC f00051e3
    bgt      loc_020FABD8             @ 020FABC0 040000ca
    bge      loc_020FAE48             @ 020FABC4 9f0000aa
    cmp      r1, #0xe6                @ 020FABC8 e60051e3
    beq      loc_020FADF4             @ 020FABCC 8800000a
    add      sp, sp, #0x10            @ 020FABD0 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FABD4 f081bde8
loc_020FABD8:
    cmp      r1, #0xfa                @ 020FABD8 fa0051e3
    bgt      loc_020FABEC             @ 020FABDC 020000ca
    beq      loc_020FAE60             @ 020FABE0 9e00000a
    add      sp, sp, #0x10            @ 020FABE4 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FABE8 f081bde8
loc_020FABEC:
    cmp      r1, #0x104               @ 020FABEC 410f51e3
    beq      loc_020FAEE0             @ 020FABF0 ba00000a
    add      sp, sp, #0x10            @ 020FABF4 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FABF8 f081bde8
loc_020FABFC:
    cmp      r1, #0x1a4               @ 020FABFC 690f51e3
    bgt      loc_020FAC38             @ 020FAC00 0c0000ca
    bge      loc_020FB018             @ 020FAC04 030100aa
    cmp      r1, #0x190               @ 020FAC08 190e51e3
    bgt      loc_020FAC24             @ 020FAC0C 040000ca
    bge      loc_020FAFE0             @ 020FAC10 f20000aa
    cmp      r1, #0x118               @ 020FAC14 460f51e3
    beq      loc_020FAFC4             @ 020FAC18 e900000a
    add      sp, sp, #0x10            @ 020FAC1C 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAC20 f081bde8
loc_020FAC24:
    add      r0, r4, #0x8c            @ 020FAC24 8c0084e2
    cmp      r1, r0                   @ 020FAC28 000051e1
    beq      loc_020FAFF4             @ 020FAC2C f000000a
    add      sp, sp, #0x10            @ 020FAC30 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAC34 f081bde8
loc_020FAC38:
    cmp      r1, #0x1b8               @ 020FAC38 6e0f51e3
    bgt      loc_020FAC58             @ 020FAC3C 050000ca
    bge      loc_020FB0A0             @ 020FAC40 160100aa
    add      r0, r4, #0xa0            @ 020FAC44 a00084e2
    cmp      r1, r0                   @ 020FAC48 000051e1
    beq      loc_020FB030             @ 020FAC4C f700000a
    add      sp, sp, #0x10            @ 020FAC50 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAC54 f081bde8
loc_020FAC58:
    cmp      r1, #0x1cc               @ 020FAC58 730f51e3
    bgt      loc_020FAC6C             @ 020FAC5C 020000ca
    beq      loc_020FB0D8             @ 020FAC60 1c01000a
    add      sp, sp, #0x10            @ 020FAC64 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAC68 f081bde8
loc_020FAC6C:
    ldr      r0, [pc, #0x47c]         @ 020FAC6C 7c049fe5
    cmp      r1, r0                   @ 020FAC70 000051e1
    beq      loc_020FB0D8             @ 020FAC74 1701000a
    add      sp, sp, #0x10            @ 020FAC78 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAC7C f081bde8
loc_020FAC80:
    bl       sub_020FB32C             @ 020FAC80 a90100eb
    mov      r0, r7                   @ 020FAC84 0700a0e1
    bl       sub_0208BFE0             @ 020FAC88 d444feeb
    mov      r0, #0xc8                @ 020FAC8C c800a0e3
    add      sp, sp, #0x10            @ 020FAC90 10d08de2
    str      r0, [r6, #0xd0]          @ 020FAC94 d00086e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAC98 f081bde8
loc_020FAC9C:
    ldr      r0, [pc, #0x450]         @ 020FAC9C 50049fe5
    bl       sub_020B8A98             @ 020FACA0 7cf7feeb
    cmp      r0, #1                   @ 020FACA4 010050e3
    addne    sp, sp, #0x10            @ 020FACA8 10d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020FACAC f081bd18
    mov      r0, r8                   @ 020FACB0 0800a0e1
    bl       sub_02111070             @ 020FACB4 ed5800eb
    sub      r1, r8, #3               @ 020FACB8 031048e2
    mov      r2, r1                   @ 020FACBC 0120a0e1
    mov      r3, r1                   @ 020FACC0 0130a0e1
    bl       sub_020B7EE0             @ 020FACC4 85f4feeb
    mov      r0, r7                   @ 020FACC8 0700a0e1
    bl       sub_020FB5D4             @ 020FACCC 400200eb
    mov      r0, #0xd2                @ 020FACD0 d200a0e3
    add      sp, sp, #0x10            @ 020FACD4 10d08de2
    str      r0, [r6, #0xd0]          @ 020FACD8 d00086e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020FACDC f081bde8
loc_020FACE0:
    mov      r0, r5                   @ 020FACE0 0500a0e1
    bl       sub_020FB5D4             @ 020FACE4 3a0200eb
    cmp      r0, #1                   @ 020FACE8 010050e3
    addne    sp, sp, #0x10            @ 020FACEC 10d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020FACF0 f081bd18
    sub      r4, r7, #1               @ 020FACF4 014047e2
    ldr      r0, [pc, #0x3f4]         @ 020FACF8 f4039fe5
    mov      r2, r7                   @ 020FACFC 0720a0e1
    mov      r3, r4                   @ 020FAD00 0430a0e1
    mov      r1, #0xf                 @ 020FAD04 0f10a0e3
    bl       sub_020B8A78             @ 020FAD08 5af7feeb
    mov      r0, #3                   @ 020FAD0C 0300a0e3
    bl       sub_02111070             @ 020FAD10 d65800eb
    mov      r1, r4                   @ 020FAD14 0410a0e1
    mov      r2, r4                   @ 020FAD18 0420a0e1
    mov      r3, r4                   @ 020FAD1C 0430a0e1
    bl       sub_020B7EE0             @ 020FAD20 6ef4feeb
    mov      r0, r7                   @ 020FAD24 0700a0e1
    bl       thunk_021110A8           @ 020FAD28 de5800eb
    str      r4, [sp]                 @ 020FAD2C 00408de5
    mov      r1, r0                   @ 020FAD30 0010a0e1
    ldr      r0, [r6, #0x88]          @ 020FAD34 880096e5
    mov      r2, r4                   @ 020FAD38 0420a0e1
    mov      r3, r4                   @ 020FAD3C 0430a0e1
    bl       sub_020B8128             @ 020FAD40 f8f4feeb
    ldr      r0, [r6, #0x88]          @ 020FAD44 880096e5
    bl       sub_020892D0             @ 020FAD48 6039feeb
    str      r7, [r6, #0x90]          @ 020FAD4C 907086e5
    mov      r0, r7                   @ 020FAD50 0700a0e1
    bl       sub_02111094             @ 020FAD54 ce5800eb
    mov      r1, r0                   @ 020FAD58 0010a0e1
    ldr      r0, [r6, #0x98]          @ 020FAD5C 980096e5
    bl       msg_get_string           @ 020FAD60 c1aafeeb
    ldr      r5, [r6, #0x88]          @ 020FAD64 885096e5
    .thumb
loc_020FAD68:
    asrs     r7, r0, #0x20            @ 020FAD68 0710
    b        loc_020FB0AE             @ 020FAD6A a0e1
    .word    0xE58D4000          @ 020FAD6C
    .word    0xE58D0004          @ 020FAD70
    .word    0xE1A00005          @ 020FAD74
    .word    0xE1A02007          @ 020FAD78
    .word    0xE1A03007          @ 020FAD7C
    .word    0xEBFE393D          @ 020FAD80
    .word    0xE1A00005          @ 020FAD84
    .word    0xEBFE3945          @ 020FAD88
    .word    0xE3A000DC          @ 020FAD8C
    .word    0xE28DD010          @ 020FAD90
    .word    0xE58600D0          @ 020FAD94
    .word    0xE8BD81F0          @ 020FAD98
    .arm
loc_020FAD9C:
    ldr      r0, [pc, #0x350]         @ 020FAD9C 50039fe5
    bl       sub_020B8A98             @ 020FADA0 3cf7feeb
    cmp      r0, #1                   @ 020FADA4 010050e3
    addne    sp, sp, #0x10            @ 020FADA8 10d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020FADAC f081bd18
    mov      r4, r7                   @ 020FADB0 0740a0e1
    mov      r0, r4                   @ 020FADB4 0400a0e1
    bl       sub_020FB660             @ 020FADB8 280200eb

@ ======================================================================
@ sub_020FADBC  [arm]  addr=0x020FADBC size=0x340  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_clear, sub_020FADBC, sub_0208C1D4, sub_020FB660, sub_020FB7C8, sub_020FB7E0, sub_020FB7FC, sub_02084E94 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FADBC:
    .arm
    ldr      r0, [r6, r4, lsl #2]     @ 020FADBC 040196e7
    mov      r1, r8                   @ 020FADC0 0810a0e1
    bl       obj_flags_clear          @ 020FADC4 b828feeb
    add      r0, r4, #1               @ 020FADC8 010084e2
    lsl      r0, r0, #0x10            @ 020FADCC 0008a0e1
    asr      r4, r0, #0x10            @ 020FADD0 4048a0e1
    cmp      r4, #4                   @ 020FADD4 040054e3
    blt      sub_020FADBC             @ 020FADD8 f7ffffba
    mov      r0, #9                   @ 020FADDC 0900a0e3
    bl       sub_0208C1D4             @ 020FADE0 fb44feeb
    mov      r0, #0xe6                @ 020FADE4 e600a0e3
    add      sp, sp, #0x10            @ 020FADE8 10d08de2
    str      r0, [r6, #0xd0]          @ 020FADEC d00086e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020FADF0 f081bde8
loc_020FADF4:
    mov      r0, r5                   @ 020FADF4 0500a0e1
    bl       sub_020FB660             @ 020FADF8 180200eb
    cmp      r0, #1                   @ 020FADFC 010050e3
    addne    sp, sp, #0x10            @ 020FAE00 10d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020FAE04 f081bd18
    mov      r0, r7                   @ 020FAE08 0700a0e1
    mov      r1, r5                   @ 020FAE0C 0510a0e1
    bl       sub_020FB7C8             @ 020FAE10 6c0200eb
    mov      r0, r5                   @ 020FAE14 0500a0e1
    mov      r1, r8                   @ 020FAE18 0810a0e1
    bl       sub_020FB7C8             @ 020FAE1C 690200eb
    mov      r0, r7                   @ 020FAE20 0700a0e1
    mov      r1, r7                   @ 020FAE24 0710a0e1
    bl       sub_020FB7E0             @ 020FAE28 6c0200eb
    mov      r0, r5                   @ 020FAE2C 0500a0e1
    mov      r1, #0x27                @ 020FAE30 2710a0e3
    bl       sub_020FB7E0             @ 020FAE34 690200eb
    mov      r0, #0xf0                @ 020FAE38 f000a0e3
    add      sp, sp, #0x10            @ 020FAE3C 10d08de2
    str      r0, [r6, #0xd0]          @ 020FAE40 d00086e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAE44 f081bde8
loc_020FAE48:
    bl       sub_020FB7FC             @ 020FAE48 6b0200eb
    cmp      r0, #1                   @ 020FAE4C 010050e3
    moveq    r0, #0xfa                @ 020FAE50 fa00a003
    add      sp, sp, #0x10            @ 020FAE54 10d08de2
    streq    r0, [r6, #0xd0]          @ 020FAE58 d0008605
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAE5C f081bde8
loc_020FAE60:
    ldr      r0, [pc, #0x290]         @ 020FAE60 90029fe5
    add      r1, sp, #8               @ 020FAE64 08108de2
    ldrsh    r5, [r0, #0xc]           @ 020FAE68 fc50d0e1
    add      r2, sp, #0xc             @ 020FAE6C 0c208de2
    add      r4, r5, #2               @ 020FAE70 024085e2
    ldr      r0, [r6, r4, lsl #2]     @ 020FAE74 040196e7
    bl       sub_02084E94             @ 020FAE78 0528feeb
    cmp      r5, #0                   @ 020FAE7C 000055e3
    bne      loc_020FAEA8             @ 020FAE80 0800001a
    ldr      r0, [sp, #8]             @ 020FAE84 08009de5
    add      r0, r0, #4               @ 020FAE88 040080e2
    str      r0, [sp, #8]             @ 020FAE8C 08008de5
    cmp      r0, #0x80                @ 020FAE90 800050e3
    movge    r0, #0x80                @ 020FAE94 8000a0a3
    strge    r0, [sp, #8]             @ 020FAE98 08008da5
    movge    r0, #0x104               @ 020FAE9C 410fa0a3
    strge    r0, [r6, #0xd0]          @ 020FAEA0 d00086a5
    b        loc_020FAEC8             @ 020FAEA4 070000ea
loc_020FAEA8:
    ldr      r0, [sp, #8]             @ 020FAEA8 08009de5
    sub      r0, r0, #4               @ 020FAEAC 040040e2
    str      r0, [sp, #8]             @ 020FAEB0 08008de5
    cmp      r0, #0x80                @ 020FAEB4 800050e3
    movle    r0, #0x80                @ 020FAEB8 8000a0d3
    strle    r0, [sp, #8]             @ 020FAEBC 08008dd5
    movle    r0, #0x104               @ 020FAEC0 410fa0d3
    strle    r0, [r6, #0xd0]          @ 020FAEC4 d00086d5
loc_020FAEC8:
    ldr      r0, [r6, r4, lsl #2]     @ 020FAEC8 040196e7
    ldr      r1, [sp, #8]             @ 020FAECC 08109de5
    ldr      r2, [sp, #0xc]           @ 020FAED0 0c209de5
    bl       obj_set_position         @ 020FAED4 e227feeb
    add      sp, sp, #0x10            @ 020FAED8 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAEDC f081bde8
loc_020FAEE0:
    ldr      r0, [pc, #0x210]         @ 020FAEE0 10029fe5
    add      r1, sp, #8               @ 020FAEE4 08108de2
    ldrsh    r5, [r0, #0xc]           @ 020FAEE8 fc50d0e1
    add      r2, sp, #0xc             @ 020FAEEC 0c208de2
    add      r7, r5, #2               @ 020FAEF0 027085e2
    ldr      r0, [r6, r7, lsl #2]     @ 020FAEF4 070196e7
    bl       sub_02084E94             @ 020FAEF8 e527feeb
    ldr      r1, [sp, #0xc]           @ 020FAEFC 0c109de5
    rsb      r0, r4, #0xf6            @ 020FAF00 f60064e2
    sub      r1, r1, #4               @ 020FAF04 041041e2
    str      r1, [sp, #0xc]           @ 020FAF08 0c108de5
    cmp      r1, r0                   @ 020FAF0C 000051e1
    bgt      loc_020FAF40             @ 020FAF10 0a0000ca
    mov      ip, r0                   @ 020FAF14 00c0a0e1
    mov      r2, #0                   @ 020FAF18 0020a0e3
    ldr      r0, [pc, #0x1d0]         @ 020FAF1C d0019fe5
    sub      r3, r2, #1               @ 020FAF20 013042e2
    mov      r1, #0x1e                @ 020FAF24 1e10a0e3
    str      ip, [sp, #0xc]           @ 020FAF28 0cc08de5
    bl       sub_020B8A78             @ 020FAF2C d1f6feeb
    ldr      r0, [r6, r7, lsl #2]     @ 020FAF30 070196e7
    mov      r1, r8                   @ 020FAF34 0810a0e1
    bl       obj_flags_set            @ 020FAF38 5128feeb
    str      r4, [r6, #0xd0]          @ 020FAF3C d04086e5
loc_020FAF40:
    ldr      r0, [r6, r7, lsl #2]     @ 020FAF40 070196e7
    ldr      r1, [sp, #8]             @ 020FAF44 08109de5
    ldr      r2, [sp, #0xc]           @ 020FAF48 0c209de5
    bl       obj_set_position         @ 020FAF4C c427feeb
    ldr      r0, [sp, #0xc]           @ 020FAF50 0c009de5
    cmp      r0, #0x18                @ 020FAF54 180050e3
    bgt      loc_020FAF6C             @ 020FAF58 030000ca
    add      r0, r5, #4               @ 020FAF5C 040085e2
    ldr      r0, [r6, r0, lsl #2]     @ 020FAF60 000196e7
    mov      r1, #2                   @ 020FAF64 0210a0e3
    bl       obj_flags_clear          @ 020FAF68 4f28feeb
loc_020FAF6C:
    ldr      r2, [sp, #0xc]           @ 020FAF6C 0c209de5
    add      r0, r5, #4               @ 020FAF70 040085e2
    ldr      r0, [r6, r0, lsl #2]     @ 020FAF74 000196e7
    ldr      r1, [sp, #8]             @ 020FAF78 08109de5
    add      r2, r2, #0xc0            @ 020FAF7C c02082e2
    bl       obj_set_position         @ 020FAF80 b727feeb
    add      sp, sp, #0x10            @ 020FAF84 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAF88 f081bde8
loc_020FAF8C:
    ldr      r0, [pc, #0x160]         @ 020FAF8C 60019fe5
    bl       sub_020B8A98             @ 020FAF90 c0f6feeb
    cmp      r0, #1                   @ 020FAF94 010050e3
    addne    sp, sp, #0x10            @ 020FAF98 10d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020FAF9C f081bd18
    mov      r0, r7                   @ 020FAFA0 0700a0e1
    mov      r2, r0                   @ 020FAFA4 0020a0e1
    mov      r1, r5                   @ 020FAFA8 0510a0e1
    mov      r3, #8                   @ 020FAFAC 0830a0e3
    bl       sub_020797EC             @ 020FAFB0 0dfafdeb
    mov      r0, #0x118               @ 020FAFB4 460fa0e3
    add      sp, sp, #0x10            @ 020FAFB8 10d08de2
    str      r0, [r6, #0xd0]          @ 020FAFBC d00086e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAFC0 f081bde8
loc_020FAFC4:
    mov      r0, r7                   @ 020FAFC4 0700a0e1
    bl       sub_02079920             @ 020FAFC8 54fafdeb
    cmp      r0, #1                   @ 020FAFCC 010050e3
    moveq    r0, #0x190               @ 020FAFD0 190ea003
    add      sp, sp, #0x10            @ 020FAFD4 10d08de2
    streq    r0, [r6, #0xd0]          @ 020FAFD8 d0008605
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAFDC f081bde8
loc_020FAFE0:
    bl       sub_020FB928             @ 020FAFE0 500200eb
    add      r0, r4, #0x8c            @ 020FAFE4 8c0084e2
    add      sp, sp, #0x10            @ 020FAFE8 10d08de2
    str      r0, [r6, #0xd0]          @ 020FAFEC d00086e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020FAFF0 f081bde8
loc_020FAFF4:
    bl       sub_020B7084             @ 020FAFF4 22f0feeb
    cmp      r0, #1                   @ 020FAFF8 010050e3
    addne    sp, sp, #0x10            @ 020FAFFC 10d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020FB000 f081bd18
    bl       sub_020FBA98             @ 020FB004 a30200eb
    mov      r0, #0x1a4               @ 020FB008 690fa0e3
    add      sp, sp, #0x10            @ 020FB00C 10d08de2
    str      r0, [r6, #0xd0]          @ 020FB010 d00086e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020FB014 f081bde8
loc_020FB018:
    bl       sub_020FBBA0             @ 020FB018 e00200eb
    cmp      r0, #1                   @ 020FB01C 010050e3
    addeq    r0, r4, #0xa0            @ 020FB020 a0008402
    add      sp, sp, #0x10            @ 020FB024 10d08de2
    streq    r0, [r6, #0xd0]          @ 020FB028 d0008605
    pop      {r4, r5, r6, r7, r8, pc} @ 020FB02C f081bde8
loc_020FB030:
    mov      r0, #0x7f                @ 020FB030 7f00a0e3
    bl       sub_0208C3C0             @ 020FB034 e144feeb
    mov      r4, r0                   @ 020FB038 0040a0e1
    ldr      r0, [pc, #0xb0]          @ 020FB03C b0009fe5
    bl       sub_020B8A98             @ 020FB040 94f6feeb
    cmp      r0, #1                   @ 020FB044 010050e3
    addne    sp, sp, #0x10            @ 020FB048 10d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020FB04C f081bd18
    cmp      r4, #1                   @ 020FB050 010054e3
    addeq    sp, sp, #0x10            @ 020FB054 10d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 020FB058 f081bd08
    mov      r4, #0x1e                @ 020FB05C 1e40a0e3
    mov      r0, r7                   @ 020FB060 0700a0e1
    mov      r1, r5                   @ 020FB064 0510a0e1
    mov      r2, r7                   @ 020FB068 0720a0e1
    mov      r3, r4                   @ 020FB06C 0430a0e1
    bl       sub_020797EC             @ 020FB070 ddf9fdeb
    mov      r0, r5                   @ 020FB074 0500a0e1
    mov      r1, r5                   @ 020FB078 0510a0e1
    mov      r2, r7                   @ 020FB07C 0720a0e1
    mov      r3, r4                   @ 020FB080 0430a0e1
    bl       sub_020797EC             @ 020FB084 d8f9fdeb
    mov      r0, r4                   @ 020FB088 0400a0e1
    bl       sub_0208C0D0             @ 020FB08C 0f44feeb
    mov      r0, #0x1b8               @ 020FB090 6e0fa0e3
    add      sp, sp, #0x10            @ 020FB094 10d08de2
    str      r0, [r6, #0xd0]          @ 020FB098 d00086e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020FB09C f081bde8
loc_020FB0A0:
    mov      r0, r7                   @ 020FB0A0 0700a0e1
    bl       sub_02079920             @ 020FB0A4 1dfafdeb
    cmp      r0, #1                   @ 020FB0A8 010050e3
    addne    sp, sp, #0x10            @ 020FB0AC 10d08d12
    .thumb
    strh     r0, [r6, #0xe]           @ 020FB0B0 f081
    adds     r5, r7, r2               @ 020FB0B2 bd18
    lsls     r0, r3, #3               @ 020FB0B4 d800
    b        loc_020FABE6             @ 020FB0B6 96e5
    .word    0xE28DD010          @ 020FB0B8
    .word    0xE3500000          @ 020FB0BC
    .word    0xE5960110          @ 020FB0C0
    .word    0x05807000          @ 020FB0C4
    .word    0x15805000          @ 020FB0C8
    .word    0xE3A00F73          @ 020FB0CC
    .word    0xE58600D0          @ 020FB0D0
    .word    0xE8BD81F0          @ 020FB0D4
    .arm
loc_020FB0D8:
    bl       task_get_current         @ 020FB0D8 18f8fdeb
    bl       sub_02079118             @ 020FB0DC 0df8fdeb
    add      sp, sp, #0x10            @ 020FB0E0 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020FB0E4 f081bde8
    .word    0x0223B700          @ 020FB0E8
    .word    0x0000010E          @ 020FB0EC
    .word    0x00002710          @ 020FB0F0
    .word    0x0223B748          @ 020FB0F4
    .word    0x0223B800          @ 020FB0F8

@ ======================================================================
@ sub_020FB0FC  [arm]  addr=0x020FB0FC size=0x124  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FB0FC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020FB0FC f8432de9
    ldr      r6, [pc, #0x214]         @ 020FB100 14629fe5
    .thumb
loc_020FB104:
    ands     r3, r0                   @ 020FB104 0340
    b        loc_020FB84A             @ 020FB106 a0e3
    .word    0xE59610DC          @ 020FB108
    .word    0xE1A00004          @ 020FB10C
    .word    0xE3A05000          @ 020FB110
    .word    0xEBFE176F          @ 020FB114
    .word    0xE59610E0          @ 020FB118
    .word    0xE3A00002          @ 020FB11C
    .word    0xEBFE176C          @ 020FB120
    .word    0xE59610E4          @ 020FB124
    .word    0xE1A00004          @ 020FB128
    .word    0xEBFE1763          @ 020FB12C
    .word    0xE59610E8          @ 020FB130
    .word    0xE3A00001          @ 020FB134
    .word    0xEBFE1760          @ 020FB138
    .word    0xE1A07005          @ 020FB13C
    .word    0xE3E04000          @ 020FB140
    .word    0xE7960107          @ 020FB144
    .word    0xE1500004          @ 020FB148
    .word    0x0A000001          @ 020FB14C
    .word    0xEBFE2713          @ 020FB150
    .word    0xE7864107          @ 020FB154
    .word    0xE2870001          @ 020FB158
    .word    0xE1A00800          @ 020FB15C
    .word    0xE1A07840          @ 020FB160
    .word    0xE3570010          @ 020FB164
    .word    0xBAFFFFF5          @ 020FB168
    .word    0xE3A04000          @ 020FB16C
    .word    0xE0860104          @ 020FB170
    .word    0xE5900040          @ 020FB174
    .word    0xE3500000          @ 020FB178
    .word    0x0A000002          @ 020FB17C
    .word    0xEBFE3F8E          @ 020FB180
    .word    0xE0860104          @ 020FB184
    .word    0xE5805040          @ 020FB188
    .word    0xE2840001          @ 020FB18C
    .word    0xE1A00800          @ 020FB190
    .word    0xE1A04840          @ 020FB194
    .word    0xE3540002          @ 020FB198
    .word    0xBAFFFFF3          @ 020FB19C
    .word    0xE3A07000          @ 020FB1A0
    .word    0xE3E04000          @ 020FB1A4
    .word    0xE0860107          @ 020FB1A8
    .word    0xE5900098          @ 020FB1AC
    .word    0xE1500004          @ 020FB1B0
    .word    0x0A000002          @ 020FB1B4
    .word    0xEBFEA996          @ 020FB1B8
    .word    0xE0860107          @ 020FB1BC
    .word    0xE5804098          @ 020FB1C0
    .word    0xE2870001          @ 020FB1C4
    .word    0xE1A00800          @ 020FB1C8
    .word    0xE1A07840          @ 020FB1CC
    .word    0xE3570002          @ 020FB1D0
    .word    0xBAFFFFF3          @ 020FB1D4
    .word    0xE59F8140          @ 020FB1D8
    .word    0xE3A07000          @ 020FB1DC
    .word    0xE3E04000          @ 020FB1E0
    .word    0xE0861107          @ 020FB1E4
    .word    0xE5910090          @ 020FB1E8
    .word    0xE1500004          @ 020FB1EC
    .word    0x0A000003          @ 020FB1F0
    .word    0xE5910088          @ 020FB1F4
    .word    0xEBFEF442          @ 020FB1F8
    .word    0xE0860107          @ 020FB1FC
    .word    0xE5804090          @ 020FB200
    .word    0xE0860107          @ 020FB204
    .word    0xE5909088          @ 020FB208
    .word    0xE3590000          @ 020FB20C
    .word    0x0A000000          @ 020FB210
    .word    0xEBFDFBC5          @ 020FB214
    .word    0xE5980000          @ 020FB218
    .word    0xE1A01009          @ 020FB21C

@ ======================================================================
@ sub_020FB220  [thumb]  addr=0x020FB220 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FB220:
    .thumb
    push     {r0, r2, r4, r5, lr}     @ 020FB220 35b5
    .hword   0xEBFC              @ 020FB222
    .word    0xE2870001          @ 020FB224
    .word    0xE0861107          @ 020FB228
    .word    0xE1A00800          @ 020FB22C
    .word    0xE1A07840          @ 020FB230
    .word    0xE5815088          @ 020FB234
    .word    0xE3570002          @ 020FB238
    .word    0xBAFFFFE8          @ 020FB23C
    .word    0xE5964108          @ 020FB240
    .word    0xE3540000          @ 020FB244
    .word    0x0A000000          @ 020FB248
    .word    0xEBFDFBB7          @ 020FB24C
    .word    0xE59F00C8          @ 020FB250
    .word    0xE1A01004          @ 020FB254
    .word    0xE5900000          @ 020FB258

@ ======================================================================
@ sub_020FB25C  [thumb]  addr=0x020FB25C size=0xD0  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FB25C:
    .thumb
    push     {r1, r2, r5, lr}         @ 020FB25C 26b5
    .hword   0xEBFC              @ 020FB25E
    .word    0xE5865108          @ 020FB260
    .word    0xE3A00004          @ 020FB264
    .word    0xEBFE36CD          @ 020FB268
    .word    0xE59600D4          @ 020FB26C
    .word    0xE3100001          @ 020FB270
    .word    0x0A000001          @ 020FB274
    .word    0xEBFE0067          @ 020FB278
    .word    0xEBFE2234          @ 020FB27C
    .word    0xEBFE4322          @ 020FB280
    .word    0xE59F1098          @ 020FB284
    .word    0xE3A00000          @ 020FB288
    .word    0xE5810000          @ 020FB28C
    .word    0xE59610D8          @ 020FB290
    .word    0xE3510000          @ 020FB294
    .word    0x1A000010          @ 020FB298
    .word    0xE5962110          @ 020FB29C
    .word    0xE59F1080          @ 020FB2A0
    .word    0xE5820000          @ 020FB2A4
    .word    0xE1D120FC          @ 020FB2A8
    .word    0xE5961114          @ 020FB2AC
    .word    0xE5812000          @ 020FB2B0
    .word    0xE0862080          @ 020FB2B4
    .word    0xE2801001          @ 020FB2B8
    .word    0xE1D23EBC          @ 020FB2BC
    .word    0xE1A01801          @ 020FB2C0
    .word    0xE1A04080          @ 020FB2C4
    .word    0xE5962118          @ 020FB2C8
    .word    0xE1A00841          @ 020FB2CC
    .word    0xE18230B4          @ 020FB2D0
    .word    0xE3500005          @ 020FB2D4
    .word    0xBAFFFFF5          @ 020FB2D8
    .word    0xE8BD83F8          @ 020FB2DC
    .word    0xE5961110          @ 020FB2E0
    .word    0xE3A02001          @ 020FB2E4
    .word    0xE5812000          @ 020FB2E8
    .word    0xE5961114          @ 020FB2EC
    .word    0xE2422002          @ 020FB2F0
    .word    0xE5812000          @ 020FB2F4
    .word    0xE2801001          @ 020FB2F8
    .word    0xE1A01801          @ 020FB2FC
    .word    0xE1A02080          @ 020FB300
    .word    0xE5963118          @ 020FB304
    .word    0xE1A00841          @ 020FB308
    .word    0xE18350B2          @ 020FB30C
    .word    0xE3500005          @ 020FB310
    .word    0xBAFFFFF7          @ 020FB314
    .word    0xE8BD83F8          @ 020FB318
    .word    0x0223B700          @ 020FB31C
    .word    0x02173614          @ 020FB320
    .word    0x0223B6D8          @ 020FB324
    .word    0x0223B800          @ 020FB328

@ ======================================================================
@ sub_020FB32C  [arm]  addr=0x020FB32C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB32C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020FB32C f8472de9
    sub      sp, sp, #0xc             @ 020FB330 0cd04de2
    ldr      r0, [pc, #0x288]         @ 020FB334 88029fe5
    mov      r3, #0                   @ 020FB338 0030a0e3
    ldr      r2, [pc, #0x284]         @ 020FB33C 84229fe5
    strh     r3, [r0, #0xc]           @ 020FB340 bc30c0e1
    ldr      r0, [r2, #0x110]         @ 020FB344 100192e5
    sub      r1, r3, #1               @ 020FB348 011043e2
    str      r1, [r0]                 @ 020FB34C 001080e5

@ ======================================================================
@ sub_020FB350  [arm]  addr=0x020FB350 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020FB350
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB350:
    .arm
    add      r0, r3, #1               @ 020FB350 010083e2
    lsl      r0, r0, #0x10            @ 020FB354 0008a0e1
    str      r1, [r2, r3, lsl #2]     @ 020FB358 031182e7
    asr      r3, r0, #0x10            @ 020FB35C 4038a0e1
    cmp      r3, #0x10                @ 020FB360 100053e3
    blt      sub_020FB350             @ 020FB364 f9ffffba
    mov      r4, #0                   @ 020FB368 0040a0e3
    mov      r3, r4                   @ 020FB36C 0430a0e1

@ ======================================================================
@ sub_020FB370  [arm]  addr=0x020FB370 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020FB370
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB370:
    .arm
    add      r0, r4, #1               @ 020FB370 010084e2
    lsl      r0, r0, #0x10            @ 020FB374 0008a0e1
    add      r1, r2, r4, lsl #2       @ 020FB378 041182e0
    asr      r4, r0, #0x10            @ 020FB37C 4048a0e1
    str      r3, [r1, #0x40]          @ 020FB380 403081e5
    cmp      r4, #2                   @ 020FB384 020054e3
    blt      sub_020FB370             @ 020FB388 f8ffffba
    ldr      r8, [pc, #0x234]         @ 020FB38C 34829fe5
    mvn      r2, #0                   @ 020FB390 0020e0e3

@ ======================================================================
@ sub_020FB394  [arm]  addr=0x020FB394 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020FB394
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB394:
    .arm
    add      r0, r3, #1               @ 020FB394 010083e2
    lsl      r0, r0, #0x10            @ 020FB398 0008a0e1
    add      r1, r8, r3, lsl #2       @ 020FB39C 031188e0
    asr      r3, r0, #0x10            @ 020FB3A0 4038a0e1
    str      r2, [r1, #0x98]          @ 020FB3A4 982081e5
    cmp      r3, #2                   @ 020FB3A8 020053e3
    blt      sub_020FB394             @ 020FB3AC f8ffffba
    ldr      r4, [pc, #0x214]         @ 020FB3B0 14429fe5
    mov      sl, #0                   @ 020FB3B4 00a0a0e3
    mvn      r5, #0                   @ 020FB3B8 0050e0e3
    mov      r7, #0x50                @ 020FB3BC 5070a0e3
    mov      r6, #4                   @ 020FB3C0 0460a0e3

@ ======================================================================
@ sub_020FB3C4  [arm]  addr=0x020FB3C4 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, sub_020FB3C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB3C4:
    .arm
    ldr      r0, [r4]                 @ 020FB3C4 000094e5
    mov      r1, r7                   @ 020FB3C8 0710a0e1
    mov      r2, r6                   @ 020FB3CC 0620a0e1
    bl       heap_alloc               @ 020FB3D0 bdb4fceb
    movs     sb, r0                   @ 020FB3D4 0090b0e1
    beq      loc_020FB3E0             @ 020FB3D8 0000000a
    bl       alloc_count_inc          @ 020FB3DC 4dfbfdeb
loc_020FB3E0:
    add      r0, sl, #1               @ 020FB3E0 01008ae2
    add      r1, r8, sl, lsl #2       @ 020FB3E4 0a1188e0
    lsl      r0, r0, #0x10            @ 020FB3E8 0008a0e1
    str      sb, [r1, #0x88]          @ 020FB3EC 889081e5
    asr      sl, r0, #0x10            @ 020FB3F0 40a8a0e1
    str      r5, [r1, #0x90]          @ 020FB3F4 905081e5
    cmp      sl, #2                   @ 020FB3F8 02005ae3
    blt      sub_020FB3C4             @ 020FB3FC f0ffffba
    ldr      r0, [pc, #0x1c4]         @ 020FB400 c4019fe5
    mov      r1, #0x100               @ 020FB404 011ca0e3
    ldr      r0, [r0]                 @ 020FB408 000090e5
    mov      r2, #4                   @ 020FB40C 0420a0e3
    bl       heap_alloc               @ 020FB410 adb4fceb
    movs     r4, r0                   @ 020FB414 0040b0e1
    beq      loc_020FB420             @ 020FB418 0000000a
    bl       alloc_count_inc          @ 020FB41C 3dfbfdeb
loc_020FB420:
    mov      r2, #0                   @ 020FB420 0020a0e3
    str      r4, [r8, #0x108]         @ 020FB424 084188e5
    mov      r6, r2                   @ 020FB428 0260a0e1

@ ======================================================================
@ sub_020FB42C  [arm]  addr=0x020FB42C size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020FB42C, sub_02080EAC, sub_02080E98, sub_02111070, sub_020B7EE0, sub_0208AC90
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB42C:
    .arm
    add      r0, r2, #1               @ 020FB42C 010082e2
    ldr      r1, [r8, #0x108]         @ 020FB430 081198e5
    lsl      r0, r0, #0x10            @ 020FB434 0008a0e1
    strb     r6, [r1, r2]             @ 020FB438 0260c1e7
    asr      r2, r0, #0x10            @ 020FB43C 4028a0e1
    cmp      r2, #0x100               @ 020FB440 010c52e3
    blt      sub_020FB42C             @ 020FB444 f8ffffba
    mov      r4, #3                   @ 020FB448 0340a0e3
    mov      r0, r4                   @ 020FB44C 0400a0e1
    bl       sub_02080EAC             @ 020FB450 9516feeb
    str      r0, [r8, #0xdc]          @ 020FB454 dc0088e5
    mov      r0, #2                   @ 020FB458 0200a0e3
    bl       sub_02080EAC             @ 020FB45C 9216feeb
    str      r0, [r8, #0xe0]          @ 020FB460 e00088e5
    mov      r0, r4                   @ 020FB464 0400a0e1
    bl       sub_02080E98             @ 020FB468 8a16feeb
    mov      sl, #1                   @ 020FB46C 01a0a0e3
    str      r0, [r8, #0xe4]          @ 020FB470 e40088e5
    mov      r0, sl                   @ 020FB474 0a00a0e1
    bl       sub_02080E98             @ 020FB478 8616feeb
    str      r0, [r8, #0xe8]          @ 020FB47C e80088e5
    mov      r0, r6                   @ 020FB480 0600a0e1
    bl       sub_02111070             @ 020FB484 f95600eb
    sub      r5, sl, #2               @ 020FB488 02504ae2
    mov      r1, r5                   @ 020FB48C 0510a0e1
    mov      r2, r5                   @ 020FB490 0520a0e1
    mov      r3, r5                   @ 020FB494 0530a0e1
    bl       sub_020B7EE0             @ 020FB498 90f2feeb
    mov      sb, #0x6000              @ 020FB49C 069aa0e3
    mov      r7, #4                   @ 020FB4A0 0470a0e3
    mov      r4, #0xc                 @ 020FB4A4 0c40a0e3
    str      sb, [sp]                 @ 020FB4A8 00908de5
    mov      r0, #6                   @ 020FB4AC 0600a0e3
    mov      r1, r7                   @ 020FB4B0 0710a0e1
    mov      r2, r4                   @ 020FB4B4 0420a0e1
    mov      r3, sl                   @ 020FB4B8 0a30a0e1
    bl       sub_0208AC90             @ 020FB4BC f33dfeeb
    str      r0, [r8, #0x40]          @ 020FB4C0 400088e5
    mov      r0, sl                   @ 020FB4C4 0a00a0e1
    bl       sub_02111070             @ 020FB4C8 e85600eb
    mov      r1, r5                   @ 020FB4CC 0510a0e1
    mov      r2, r5                   @ 020FB4D0 0520a0e1
    mov      r3, r5                   @ 020FB4D4 0530a0e1
    bl       sub_020B7EE0             @ 020FB4D8 80f2feeb
    mov      r2, r4                   @ 020FB4DC 0420a0e1
    mov      r3, sl                   @ 020FB4E0 0a30a0e1
    mov      r0, r7                   @ 020FB4E4 0700a0e1
    mov      r1, r7                   @ 020FB4E8 0710a0e1
    str      sb, [sp]                 @ 020FB4EC 00908de5
    bl       sub_0208AC90             @ 020FB4F0 e63dfeeb
    ldr      r7, [pc, #0xcc]          @ 020FB4F4 cc709fe5
    str      r0, [r8, #0x44]          @ 020FB4F8 440088e5
    mov      r4, #0                   @ 020FB4FC 0040a0e3

@ ======================================================================
@ sub_020FB500  [arm]  addr=0x020FB500 size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02111084, thunk_020B805C, sub_020FB500, sub_020B8A78, msg_alloc_slot, msg_load_pack, sub_020797EC, gfx_draw_clipped ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB500:
    .arm
    mov      r0, r6                   @ 020FB500 0600a0e1
    bl       thunk_02111084           @ 020FB504 de5600eb
    mov      r1, r5                   @ 020FB508 0510a0e1
    mov      r2, r5                   @ 020FB50C 0520a0e1
    bl       thunk_020B805C           @ 020FB510 d1f2feeb
    add      r1, r6, #1               @ 020FB514 011086e2
    lsl      r1, r1, #0x10            @ 020FB518 0118a0e1
    str      r0, [r8, r6, lsl #2]     @ 020FB51C 060188e7
    asr      r6, r1, #0x10            @ 020FB520 4168a0e1
    cmp      r6, #6                   @ 020FB524 060056e3
    blt      sub_020FB500             @ 020FB528 f4ffffba
    ldr      r0, [pc, #0x9c]          @ 020FB52C 9c009fe5
    mov      r2, r4                   @ 020FB530 0420a0e1
    mov      r3, r5                   @ 020FB534 0530a0e1
    mov      r1, #0x1e                @ 020FB538 1e10a0e3
    bl       sub_020B8A78             @ 020FB53C 4df5feeb
    bl       msg_alloc_slot           @ 020FB540 20a9feeb
    mov      r6, #1                   @ 020FB544 0160a0e3
    mov      r1, r6                   @ 020FB548 0610a0e1
    mov      r2, r6                   @ 020FB54C 0620a0e1
    mov      r3, r6                   @ 020FB550 0630a0e1
    str      r0, [r7, #0x98]          @ 020FB554 980087e5
    bl       msg_load_pack            @ 020FB558 3ea8feeb
    mov      r5, #8                   @ 020FB55C 0850a0e3
    mov      r0, r4                   @ 020FB560 0400a0e1
    mov      r1, r4                   @ 020FB564 0410a0e1
    mov      r2, r4                   @ 020FB568 0420a0e1
    mov      r3, r5                   @ 020FB56C 0530a0e1
    bl       sub_020797EC             @ 020FB570 9df8fdeb
    mov      r3, r5                   @ 020FB574 0530a0e1
    mov      r0, r6                   @ 020FB578 0600a0e1
    mov      r1, r4                   @ 020FB57C 0410a0e1
    mov      r2, r4                   @ 020FB580 0420a0e1
    bl       sub_020797EC             @ 020FB584 98f8fdeb
    mov      r0, #0x20                @ 020FB588 2000a0e3
    str      r0, [sp]                 @ 020FB58C 00008de5
    mov      r0, #0x40                @ 020FB590 4000a0e3
    mov      r5, #2                   @ 020FB594 0250a0e3
    stmib    sp, {r0, r4}             @ 020FB598 11008de9
    mov      r0, r6                   @ 020FB59C 0600a0e1
    mov      r1, r5                   @ 020FB5A0 0510a0e1
    mov      r2, r4                   @ 020FB5A4 0420a0e1
    mov      r3, r4                   @ 020FB5A8 0430a0e1
    bl       gfx_draw_clipped         @ 020FB5AC d007feeb
    mov      r0, r6                   @ 020FB5B0 0600a0e1
    mov      r1, r5                   @ 020FB5B4 0510a0e1
    bl       sub_020B8370             @ 020FB5B8 6cf3feeb
    add      sp, sp, #0xc             @ 020FB5BC 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020FB5C0 f887bde8
    .word    0x0223B800          @ 020FB5C4
    .word    0x0223B700          @ 020FB5C8
    .word    0x02173614          @ 020FB5CC
    .word    0x0223B748          @ 020FB5D0

@ ======================================================================
@ sub_020FB5D4  [arm]  addr=0x020FB5D4 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8980, sub_020B89C0, sub_0207FB50
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB5D4:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020FB5D4 78402de9
    sub      sp, sp, #0xc             @ 020FB5D8 0cd04de2
    mov      r5, #0                   @ 020FB5DC 0050a0e3
    mov      r6, r5                   @ 020FB5E0 0560a0e1
    cmp      r0, #0                   @ 020FB5E4 000050e3
    bne      loc_020FB620             @ 020FB5E8 0c00001a
    str      r5, [sp]                 @ 020FB5EC 00508de5
    mov      r4, #0xc0                @ 020FB5F0 c040a0e3
    ldr      r0, [pc, #0x5c]          @ 020FB5F4 5c009fe5
    mov      r1, r5                   @ 020FB5F8 0510a0e1
    mov      r2, r4                   @ 020FB5FC 0420a0e1
    mov      r3, r5                   @ 020FB600 0530a0e1
    str      r5, [sp, #4]             @ 020FB604 04508de5
    sub      ip, r5, #4               @ 020FB608 04c045e2
    str      ip, [sp, #8]             @ 020FB60C 08c08de5
    bl       sub_020B8980             @ 020FB610 daf4feeb
    mov      r2, r5                   @ 020FB614 0520a0e1
    mov      r3, r4                   @ 020FB618 0430a0e1
    b        loc_020FB640             @ 020FB61C 070000ea
loc_020FB620:
    cmp      r0, #1                   @ 020FB620 010050e3
    bne      loc_020FB64C             @ 020FB624 0800001a
    ldr      r0, [pc, #0x28]          @ 020FB628 28009fe5
    bl       sub_020B89C0             @ 020FB62C e3f4feeb
    ldr      r1, [pc, #0x24]          @ 020FB630 24109fe5
    mov      r6, r0                   @ 020FB634 0060a0e1
    ldrsh    r3, [r1, #0x6e]          @ 020FB638 fe36d1e1
    mov      r2, r5                   @ 020FB63C 0520a0e1
loc_020FB640:
    mov      r0, #1                   @ 020FB640 0100a0e3
    mov      r1, #2                   @ 020FB644 0210a0e3
    bl       sub_0207FB50             @ 020FB648 4011feeb
loc_020FB64C:
    mov      r0, r6                   @ 020FB64C 0600a0e1
    add      sp, sp, #0xc             @ 020FB650 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020FB654 7880bde8
    .word    0x0223B760          @ 020FB658
    .word    0x0223B700          @ 020FB65C

@ ======================================================================
@ sub_020FB660  [arm]  addr=0x020FB660 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8980
@   - Called from 2 known site(s)
@ ======================================================================
sub_020FB660:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 020FB660 f0402de9
    sub      sp, sp, #0xc             @ 020FB664 0cd04de2
    mov      r5, #0                   @ 020FB668 0050a0e3
    mov      r4, r5                   @ 020FB66C 0540a0e1
    cmp      r0, #0                   @ 020FB670 000050e3
    bne      loc_020FB720             @ 020FB674 2900001a
    mov      r1, #4                   @ 020FB678 0410a0e3
    str      r5, [sp]                 @ 020FB67C 00508de5
    str      r1, [sp, #4]             @ 020FB680 04108de5
    ldr      r0, [pc, #0x134]         @ 020FB684 34019fe5
    mov      r2, r5                   @ 020FB688 0520a0e1
    mov      r3, r5                   @ 020FB68C 0530a0e1
    sub      r1, r1, #0x84            @ 020FB690 841041e2
    str      r5, [sp, #8]             @ 020FB694 08508de5
    bl       sub_020B8980             @ 020FB698 b8f4feeb
    ldr      r6, [pc, #0x120]         @ 020FB69C 20619fe5

@ ======================================================================
@ sub_020FB6A0  [arm]  addr=0x020FB6A0 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02111084, obj_set_position, sub_020FB6A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB6A0:
    .arm
    lsl      r7, r5, #1               @ 020FB6A0 8570a0e1
    mov      r0, r7                   @ 020FB6A4 0700a0e1
    bl       thunk_02111084           @ 020FB6A8 755600eb
    ldrsh    r3, [r0, #6]             @ 020FB6AC f630d0e1
    ldrsh    r1, [r6, #0x80]          @ 020FB6B0 f018d6e1
    ldrsh    r2, [r0, #8]             @ 020FB6B4 f820d0e1
    ldr      r0, [r6, r7, lsl #2]     @ 020FB6B8 070196e7
    add      r1, r3, r1               @ 020FB6BC 011083e0
    bl       obj_set_position         @ 020FB6C0 e725feeb
    add      r0, r5, #1               @ 020FB6C4 010085e2
    lsl      r0, r0, #0x10            @ 020FB6C8 0008a0e1
    asr      r5, r0, #0x10            @ 020FB6CC 4058a0e1
    cmp      r5, #2                   @ 020FB6D0 020055e3
    blt      sub_020FB6A0             @ 020FB6D4 f1ffffba
    ldr      r6, [pc, #0xe4]          @ 020FB6D8 e4609fe5
    mov      r7, #0                   @ 020FB6DC 0070a0e3

@ ======================================================================
@ sub_020FB6E0  [arm]  addr=0x020FB6E0 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02111084, obj_set_position, sub_020FB6E0, sub_020B89C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB6E0:
    .arm
    lsl      r5, r7, #1               @ 020FB6E0 8750a0e1
    add      r0, r5, #1               @ 020FB6E4 010085e2
    bl       thunk_02111084           @ 020FB6E8 655600eb
    ldrsh    r3, [r0, #6]             @ 020FB6EC f630d0e1
    ldrsh    r1, [r6, #0x80]          @ 020FB6F0 f018d6e1
    add      r5, r6, r5, lsl #2       @ 020FB6F4 055186e0
    ldrsh    r2, [r0, #8]             @ 020FB6F8 f820d0e1
    ldr      r0, [r5, #4]             @ 020FB6FC 040095e5
    sub      r1, r3, r1               @ 020FB700 011043e0
    bl       obj_set_position         @ 020FB704 d625feeb
    add      r0, r7, #1               @ 020FB708 010087e2
    lsl      r0, r0, #0x10            @ 020FB70C 0008a0e1
    asr      r7, r0, #0x10            @ 020FB710 4078a0e1
    cmp      r7, #2                   @ 020FB714 020057e3
    blt      sub_020FB6E0             @ 020FB718 f0ffffba
    b        loc_020FB7B4             @ 020FB71C 240000ea
loc_020FB720:
    cmp      r0, #1                   @ 020FB720 010050e3
    bne      loc_020FB7B4             @ 020FB724 2200001a
    ldr      r0, [pc, #0x90]          @ 020FB728 90009fe5
    bl       sub_020B89C0             @ 020FB72C a3f4feeb
    ldr      r6, [pc, #0x8c]          @ 020FB730 8c609fe5
    mov      r4, r0                   @ 020FB734 0040a0e1

@ ======================================================================
@ sub_020FB738  [arm]  addr=0x020FB738 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02111084, obj_set_position, sub_020FB738
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB738:
    .arm
    lsl      r7, r5, #1               @ 020FB738 8570a0e1
    mov      r0, r7                   @ 020FB73C 0700a0e1
    bl       thunk_02111084           @ 020FB740 4f5600eb
    ldrsh    r3, [r0, #6]             @ 020FB744 f630d0e1
    ldrsh    r1, [r6, #0x80]          @ 020FB748 f018d6e1
    ldrsh    r2, [r0, #8]             @ 020FB74C f820d0e1
    ldr      r0, [r6, r7, lsl #2]     @ 020FB750 070196e7
    add      r1, r3, r1               @ 020FB754 011083e0
    bl       obj_set_position         @ 020FB758 c125feeb
    add      r0, r5, #1               @ 020FB75C 010085e2
    lsl      r0, r0, #0x10            @ 020FB760 0008a0e1
    asr      r5, r0, #0x10            @ 020FB764 4058a0e1
    cmp      r5, #2                   @ 020FB768 020055e3
    blt      sub_020FB738             @ 020FB76C f1ffffba
    ldr      r6, [pc, #0x4c]          @ 020FB770 4c609fe5
    mov      r7, #0                   @ 020FB774 0070a0e3

@ ======================================================================
@ sub_020FB778  [arm]  addr=0x020FB778 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02111084, obj_set_position, sub_020FB778
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB778:
    .arm
    lsl      r5, r7, #1               @ 020FB778 8750a0e1
    add      r0, r5, #1               @ 020FB77C 010085e2
    bl       thunk_02111084           @ 020FB780 3f5600eb
    ldrsh    r3, [r0, #6]             @ 020FB784 f630d0e1
    ldrsh    r1, [r6, #0x80]          @ 020FB788 f018d6e1
    add      r5, r6, r5, lsl #2       @ 020FB78C 055186e0
    ldrsh    r2, [r0, #8]             @ 020FB790 f820d0e1
    ldr      r0, [r5, #4]             @ 020FB794 040095e5
    sub      r1, r3, r1               @ 020FB798 011043e0
    bl       obj_set_position         @ 020FB79C b025feeb
    add      r0, r7, #1               @ 020FB7A0 010087e2
    lsl      r0, r0, #0x10            @ 020FB7A4 0008a0e1
    asr      r7, r0, #0x10            @ 020FB7A8 4078a0e1
    cmp      r7, #2                   @ 020FB7AC 020057e3
    blt      sub_020FB778             @ 020FB7B0 f0ffffba
loc_020FB7B4:
    mov      r0, r4                   @ 020FB7B4 0400a0e1
    add      sp, sp, #0xc             @ 020FB7B8 0cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 020FB7BC f080bde8
    .word    0x0223B774          @ 020FB7C0
    .word    0x0223B700          @ 020FB7C4

@ ======================================================================
@ sub_020FB7C8  [arm]  addr=0x020FB7C8 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020FB7C8:
    .arm
    ldr      r2, [pc, #8]             @ 020FB7C8 08209fe5
    ldr      ip, [pc, #8]             @ 020FB7CC 08c09fe5 | func pointer
    ldr      r0, [r2, r0, lsl #2]     @ 020FB7D0 000192e7
    bx       ip                       @ 020FB7D4 1cff2fe1
    .word    0x0223B700          @ 020FB7D8
    .word    0x02084F00          @ 020FB7DC | func pointer -> sub_02084F00

@ ======================================================================
@ sub_020FB7E0  [arm]  addr=0x020FB7E0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020FB7E0:
    .arm
    ldr      r2, [pc, #0xc]           @ 020FB7E0 0c209fe5
    add      r0, r0, #2               @ 020FB7E4 020080e2
    ldr      r0, [r2, r0, lsl #2]     @ 020FB7E8 000192e7
    ldr      ip, [pc, #4]             @ 020FB7EC 04c09fe5 | func pointer
    bx       ip                       @ 020FB7F0 1cff2fe1
    .word    0x0223B700          @ 020FB7F4
    .word    0x02084F00          @ 020FB7F8 | func pointer -> sub_02084F00

@ ======================================================================
@ sub_020FB7FC  [arm]  addr=0x020FB7FC size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, thunk_021110B8, sub_020B8B0C, sub_020FB884
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB7FC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020FB7FC f0412de9
    ldr      r7, [pc, #0x11c]         @ 020FB800 1c719fe5
    mov      r4, #0                   @ 020FB804 0040a0e3
    ldrsh    r5, [r7, #0xc]           @ 020FB808 fc50d7e1
    bl       thunk_0207A3C0           @ 020FB80C ebfafdeb
    mov      r6, r0                   @ 020FB810 0060a0e1
    mov      r0, r4                   @ 020FB814 0400a0e1
    bl       thunk_021110B8           @ 020FB818 265600eb
    mov      r8, #2                   @ 020FB81C 0280a0e3
    mov      r1, r0                   @ 020FB820 0010a0e1
    mov      r0, r4                   @ 020FB824 0400a0e1
    mov      r2, r8                   @ 020FB828 0820a0e1
    bl       sub_020B8B0C             @ 020FB82C b6f4feeb
    mov      r0, r4                   @ 020FB830 0400a0e1
    bl       thunk_021110B8           @ 020FB834 1f5600eb
    mov      r2, r8                   @ 020FB838 0820a0e1
    mov      r8, #1                   @ 020FB83C 0180a0e3
    mov      r1, r0                   @ 020FB840 0010a0e1
    mov      r0, r8                   @ 020FB844 0800a0e1
    bl       sub_020B8B0C             @ 020FB848 aff4feeb
    tst      r6, #0x20                @ 020FB84C 200016e3
    strhne   r4, [r7, #0xc]           @ 020FB850 bc40c711
    bne      loc_020FB860             @ 020FB854 0100001a
    tst      r6, #0x10                @ 020FB858 100016e3
    strhne   r8, [r7, #0xc]           @ 020FB85C bc80c711
loc_020FB860:
    cmp      r0, #0                   @ 020FB860 000050e3
    mov      r2, #0                   @ 020FB864 0020a0e3
    blt      sub_020FB884             @ 020FB868 050000ba
    cmp      r0, #1                   @ 020FB86C 010050e3
    ldrle    r1, [pc, #0xac]          @ 020FB870 ac109fd5
    strhle   r0, [r1, #0xc]           @ 020FB874 bc00c1d1
    ldrshle  r0, [r1, #0xc]           @ 020FB878 fc00d1d1
    cmple    r5, r0                   @ 020FB87C 000055d1
    moveq    r2, #1                   @ 020FB880 0120a003

@ ======================================================================
@ sub_020FB884  [arm]  addr=0x020FB884 size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020FB7C8, sub_0208C1D4, sub_020FB7E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB884:
    .arm
    tst      r6, #1                   @ 020FB884 010016e3
    mov      r0, #0                   @ 020FB888 0000a0e3
    bne      loc_020FB898             @ 020FB88C 0100001a
    cmp      r2, #1                   @ 020FB890 010052e3
    bne      loc_020FB89C             @ 020FB894 0000001a
loc_020FB898:
    mov      r0, #1                   @ 020FB898 0100a0e3
loc_020FB89C:
    cmp      r0, #0                   @ 020FB89C 000050e3
    beq      loc_020FB8C4             @ 020FB8A0 0700000a
    cmp      r0, #1                   @ 020FB8A4 010050e3
    bne      loc_020FB8C4             @ 020FB8A8 0500001a
    mov      r0, r5                   @ 020FB8AC 0500a0e1
    mov      r4, #1                   @ 020FB8B0 0140a0e3
    mov      r1, #3                   @ 020FB8B4 0310a0e3
    bl       sub_020FB7C8             @ 020FB8B8 c2ffffeb
    mov      r0, r4                   @ 020FB8BC 0400a0e1
    bl       sub_0208C1D4             @ 020FB8C0 4342feeb
loc_020FB8C4:
    ldr      r0, [pc, #0x58]          @ 020FB8C4 58009fe5
    ldrsh    r6, [r0, #0xc]           @ 020FB8C8 fc60d0e1
    cmp      r5, r6                   @ 020FB8CC 060055e1
    beq      loc_020FB91C             @ 020FB8D0 1100000a
    mov      r0, r6                   @ 020FB8D4 0600a0e1
    mov      r1, #1                   @ 020FB8D8 0110a0e3
    bl       sub_020FB7C8             @ 020FB8DC b9ffffeb
    rsb      r7, r6, #1               @ 020FB8E0 017066e2
    lsl      r0, r7, #0x10            @ 020FB8E4 0708a0e1
    asr      r0, r0, #0x10            @ 020FB8E8 4008a0e1
    mov      r1, #2                   @ 020FB8EC 0210a0e3
    bl       sub_020FB7C8             @ 020FB8F0 b4ffffeb
    mov      r5, #0                   @ 020FB8F4 0050a0e3
    mov      r0, r6                   @ 020FB8F8 0600a0e1
    mov      r1, r5                   @ 020FB8FC 0510a0e1
    bl       sub_020FB7E0             @ 020FB900 b6ffffeb
    lsl      r0, r7, #0x10            @ 020FB904 0708a0e1
    asr      r0, r0, #0x10            @ 020FB908 4008a0e1
    mov      r1, #0x27                @ 020FB90C 2710a0e3
    bl       sub_020FB7E0             @ 020FB910 b2ffffeb
    mov      r0, r5                   @ 020FB914 0500a0e1
    bl       sub_0208C1D4             @ 020FB918 2d42feeb
loc_020FB91C:
    mov      r0, r4                   @ 020FB91C 0400a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020FB920 f081bde8
    .word    0x0223B800          @ 020FB924

@ ======================================================================
@ sub_020FB928  [arm]  addr=0x020FB928 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: gfx_draw_clipped
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB928:
    .arm
    push     {r4, r5, r6, lr}         @ 020FB928 70402de9
    sub      sp, sp, #0xd0            @ 020FB92C d0d04de2
    mov      r4, #0x20                @ 020FB930 2040a0e3
    mov      r6, #0                   @ 020FB934 0060a0e3
    str      r4, [sp]                 @ 020FB938 00408de5
    stmib    sp, {r4, r6}             @ 020FB93C 50008de9
    mov      r0, r6                   @ 020FB940 0600a0e1
    mov      r1, r6                   @ 020FB944 0610a0e1
    mov      r2, r6                   @ 020FB948 0620a0e1
    mov      r3, r6                   @ 020FB94C 0630a0e1
    bl       gfx_draw_clipped         @ 020FB950 e706feeb
    str      r4, [sp]                 @ 020FB954 00408de5
    mov      r0, r6                   @ 020FB958 0600a0e1
    mov      r2, r6                   @ 020FB95C 0620a0e1
    mov      r3, r6                   @ 020FB960 0630a0e1
    mov      r1, #1                   @ 020FB964 0110a0e3
    stmib    sp, {r4, r6}             @ 020FB968 50008de9
    bl       gfx_draw_clipped         @ 020FB96C e006feeb
    ldr      r5, [pc, #0x114]         @ 020FB970 14519fe5
    mov      r4, #2                   @ 020FB974 0240a0e3

@ ======================================================================
@ sub_020FB978  [arm]  addr=0x020FB978 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, sub_020FB978, sub_020797EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB978:
    .arm
    ldr      r0, [r5, r6, lsl #2]     @ 020FB978 060195e7
    mov      r1, r4                   @ 020FB97C 0410a0e1
    bl       obj_flags_set            @ 020FB980 bf25feeb
    add      r0, r6, #1               @ 020FB984 010086e2
    lsl      r0, r0, #0x10            @ 020FB988 0008a0e1
    asr      r6, r0, #0x10            @ 020FB98C 4068a0e1
    cmp      r6, #4                   @ 020FB990 040056e3
    blt      sub_020FB978             @ 020FB994 f7ffffba
    mov      r5, #0                   @ 020FB998 0050a0e3
    mov      r0, r5                   @ 020FB99C 0500a0e1
    mov      r1, r5                   @ 020FB9A0 0510a0e1
    mov      r2, r5                   @ 020FB9A4 0520a0e1
    mov      r3, #8                   @ 020FB9A8 0830a0e3
    bl       sub_020797EC             @ 020FB9AC 8ef7fdeb
    mov      r0, #4                   @ 020FB9B0 0400a0e3
    mov      r2, #1                   @ 020FB9B4 0120a0e3
    mov      r1, #5                   @ 020FB9B8 0510a0e3
    str      r2, [sp, #0x64]          @ 020FB9BC 64208de5
    str      r5, [sp, #0x60]          @ 020FB9C0 60508de5
    str      r5, [sp, #0x68]          @ 020FB9C4 68508de5
    str      r1, [sp, #0x6c]          @ 020FB9C8 6c108de5
    str      r0, [sp, #0x70]          @ 020FB9CC 70008de5
    str      r0, [sp, #0x74]          @ 020FB9D0 74008de5
    mov      r2, r5                   @ 020FB9D4 0520a0e1
    add      r4, sp, #0x60            @ 020FB9D8 60408de2

@ ======================================================================
@ sub_020FB9DC  [arm]  addr=0x020FB9DC size=0xBC  category=unknown
@   - Contains a loop
@   - Calls: sub_020FB9DC, sub_02111094, msg_get_string, msg_expand_escapes, sub_020B6F9C, sub_020B6F64
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FB9DC:
    .arm
    add      r1, r4, r5, lsl #1       @ 020FB9DC 851084e0
    add      r0, r5, #1               @ 020FB9E0 010085e2
    strh     r2, [r1, #0x18]          @ 020FB9E4 b821c1e1
    lsl      r0, r0, #0x10            @ 020FB9E8 0008a0e1
    strh     r2, [r1, #0x34]          @ 020FB9EC b423c1e1
    asr      r5, r0, #0x10            @ 020FB9F0 4058a0e1
    strh     r2, [r1, #0x50]          @ 020FB9F4 b025c1e1
    cmp      r5, #0xe                 @ 020FB9F8 0e0055e3
    blt      sub_020FB9DC             @ 020FB9FC f6ffffba
    ldr      r0, [pc, #0x88]          @ 020FBA00 88009fe5
    ldrsh    r0, [r0, #0xc]           @ 020FBA04 fc00d0e1
    add      r0, r0, #4               @ 020FBA08 040080e2
    lsl      r0, r0, #1               @ 020FBA0C 8000a0e1
    bl       sub_02111094             @ 020FBA10 9f5500eb
    ldr      r2, [pc, #0x70]          @ 020FBA14 70209fe5
    mov      r1, r0                   @ 020FBA18 0010a0e1
    ldr      r0, [r2, #0x98]          @ 020FBA1C 980092e5
    bl       msg_get_string           @ 020FBA20 91a7feeb
    ldr      r2, [sp, #0x6c]          @ 020FBA24 6c209de5
    add      r1, sp, #0x78            @ 020FBA28 78108de2
    lsl      r2, r2, #0x10            @ 020FBA2C 0228a0e1
    asr      r2, r2, #0x10            @ 020FBA30 4228a0e1
    mov      r5, r0                   @ 020FBA34 0050a0e1
    bl       msg_expand_escapes       @ 020FBA38 c0a3feeb
    ldr      r0, [sp, #0x6c]          @ 020FBA3C 6c009de5
    add      r1, sp, #0xb0            @ 020FBA40 b0108de2
    lsl      r2, r0, #0x10            @ 020FBA44 0028a0e1
    mov      r0, r5                   @ 020FBA48 0500a0e1
    asr      r2, r2, #0x10            @ 020FBA4C 4228a0e1
    bl       msg_expand_escapes       @ 020FBA50 baa3feeb
    ldr      r0, [pc, #0x38]          @ 020FBA54 38009fe5
    sub      r5, sp, #0x10            @ 020FBA58 10504de2
    mov      lr, r5                   @ 020FBA5C 05e0a0e1
    str      r0, [sp, #0xcc]          @ 020FBA60 cc008de5
    mov      ip, #7                   @ 020FBA64 07c0a0e3
loc_020FBA68:
    ldm      r4!, {r0, r1, r2, r3}    @ 020FBA68 0f00b4e8
    stm      lr!, {r0, r1, r2, r3}    @ 020FBA6C 0f00aee8
    subs     ip, ip, #1               @ 020FBA70 01c05ce2
    bne      loc_020FBA68             @ 020FBA74 fbffff1a
    ldm      r5, {r0, r1, r2, r3}     @ 020FBA78 0f0095e8
    bl       sub_020B6F9C             @ 020FBA7C 46edfeeb
    bl       sub_020B6F64             @ 020FBA80 37edfeeb
    add      sp, sp, #0xd0            @ 020FBA84 d0d08de2
    pop      {r4, r5, r6, pc}         @ 020FBA88 7080bde8
    .word    0x0223B700          @ 020FBA8C
    .word    0x0223B800          @ 020FBA90
    .word    0x0223B7EC          @ 020FBA94

@ ======================================================================
@ sub_020FBA98  [arm]  addr=0x020FBA98 size=0x108  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A513C, sub_02111094, msg_get_string, msg_expand_escapes, sub_02098EC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FBA98:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020FBA98 f8402de9
    sub      sp, sp, #0x58            @ 020FBA9C 58d04de2
    mov      r6, #1                   @ 020FBAA0 0160a0e3
    ldr      r2, [pc, #0xe4]          @ 020FBAA4 e4209fe5
    sub      r7, r6, #2               @ 020FBAA8 027046e2
    mov      r0, #0                   @ 020FBAAC 0000a0e3
    mov      r5, #4                   @ 020FBAB0 0450a0e3
    mov      r3, #5                   @ 020FBAB4 0530a0e3
    mov      r4, #6                   @ 020FBAB8 0640a0e3
    ldr      r1, [pc, #0xd0]          @ 020FBABC d0109fe5
    str      r0, [sp, #0xc]           @ 020FBAC0 0c008de5
    str      r6, [sp, #0x10]          @ 020FBAC4 10608de5
    str      r7, [sp, #0x14]          @ 020FBAC8 14708de5
    strb     r5, [sp, #0x18]          @ 020FBACC 1850cde5
    strb     r3, [sp, #0x19]          @ 020FBAD0 1930cde5
    strb     r4, [sp, #0x1a]          @ 020FBAD4 1a40cde5
    str      r6, [sp, #0x20]          @ 020FBAD8 20608de5
    str      r2, [sp, #0x30]          @ 020FBADC 30208de5
    str      r6, [sp, #0x34]          @ 020FBAE0 34608de5
    bl       sub_020A513C             @ 020FBAE4 94a5feeb
    ldr      r0, [pc, #0xa8]          @ 020FBAE8 a8009fe5
    ldrsh    r0, [r0, #0xc]           @ 020FBAEC fc00d0e1
    add      r0, r0, #6               @ 020FBAF0 060080e2
    lsl      r0, r0, #1               @ 020FBAF4 8000a0e1
    bl       sub_02111094             @ 020FBAF8 655500eb
    ldr      r7, [pc, #0x98]          @ 020FBAFC 98709fe5
    mov      r1, r0                   @ 020FBB00 0010a0e1
    ldr      r0, [r7, #0x98]          @ 020FBB04 980097e5
    bl       msg_get_string           @ 020FBB08 57a7feeb
    mov      r1, r0                   @ 020FBB0C 0010a0e1
    mov      r0, r6                   @ 020FBB10 0600a0e1
    str      r1, [sp]                 @ 020FBB14 00108de5
    bl       sub_020A513C             @ 020FBB18 87a5feeb
    mov      r0, #0x10                @ 020FBB1C 1000a0e3
    bl       sub_02111094             @ 020FBB20 5b5500eb
    mov      r1, r0                   @ 020FBB24 0010a0e1
    ldr      r0, [r7, #0x98]          @ 020FBB28 980097e5
    bl       msg_get_string           @ 020FBB2C 4ea7feeb
    str      r0, [sp]                 @ 020FBB30 00008de5
    ldr      r1, [r7, #0x108]         @ 020FBB34 081197e5
    mov      r2, #0x80                @ 020FBB38 8020a0e3
    bl       msg_expand_escapes       @ 020FBB3C 7fa3feeb
    ldr      r1, [r7, #0x108]         @ 020FBB40 081197e5
    mov      r0, r5                   @ 020FBB44 0500a0e1
    str      r1, [sp]                 @ 020FBB48 00108de5
    bl       sub_02111094             @ 020FBB4C 505500eb
    mov      r1, r0                   @ 020FBB50 0010a0e1
    ldr      r0, [r7, #0x98]          @ 020FBB54 980097e5
    bl       msg_get_string           @ 020FBB58 43a7feeb
    str      r0, [sp, #4]             @ 020FBB5C 04008de5
    mov      r0, r4                   @ 020FBB60 0400a0e1
    bl       sub_02111094             @ 020FBB64 4a5500eb
    mov      r1, r0                   @ 020FBB68 0010a0e1
    ldr      r0, [r7, #0x98]          @ 020FBB6C 980097e5
    bl       msg_get_string           @ 020FBB70 3da7feeb
    str      r0, [sp, #8]             @ 020FBB74 08008de5
    ldr      r1, [sp]                 @ 020FBB78 00109de5
    add      r0, sp, #0xc             @ 020FBB7C 0c008de2
    add      r2, sp, #4               @ 020FBB80 04208de2
    bl       sub_02098EC0             @ 020FBB84 cd74feeb
    add      sp, sp, #0x58            @ 020FBB88 58d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020FBB8C f880bde8
    .word    0x0223B7D8          @ 020FBB90
    .word    0x0223B7EC          @ 020FBB94
    .word    0x0223B800          @ 020FBB98
    .word    0x0223B700          @ 020FBB9C

@ ======================================================================
@ sub_020FBBA0  [arm]  addr=0x020FBBA0 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0209AB68, sub_020B8A78, sub_0208C0D0, sub_0208C1D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FBBA0:
    .arm
    push     {r3, r4, r5, lr}         @ 020FBBA0 38402de9
    mov      r5, #0                   @ 020FBBA4 0050a0e3
    bl       sub_0209AB68             @ 020FBBA8 ee7bfeeb
    cmp      r0, #1                   @ 020FBBAC 010050e3
    bne      loc_020FBBF0             @ 020FBBB0 0e00001a
    mov      r4, #0x1e                @ 020FBBB4 1e40a0e3
    ldr      r0, [pc, #0x38]          @ 020FBBB8 38009fe5
    mov      r1, r4                   @ 020FBBBC 0410a0e1
    mov      r2, r5                   @ 020FBBC0 0520a0e1
    sub      r3, r4, #0x1f            @ 020FBBC4 1f3044e2
    bl       sub_020B8A78             @ 020FBBC8 aaf3feeb
    ldr      r0, [pc, #0x28]          @ 020FBBCC 28009fe5
    ldr      r0, [r0, #0xd8]          @ 020FBBD0 d80090e5
    cmp      r0, #0                   @ 020FBBD4 000050e3
    bne      loc_020FBBEC             @ 020FBBD8 0300001a
    mov      r0, r4                   @ 020FBBDC 0400a0e1
    bl       sub_0208C0D0             @ 020FBBE0 3a41feeb
    mov      r0, #0x7f                @ 020FBBE4 7f00a0e3
    bl       sub_0208C1D4             @ 020FBBE8 7941feeb
loc_020FBBEC:
    mov      r5, #1                   @ 020FBBEC 0150a0e3
loc_020FBBF0:
    mov      r0, r5                   @ 020FBBF0 0500a0e1
    pop      {r3, r4, r5, pc}         @ 020FBBF4 3880bde8
    .word    0x0223B748          @ 020FBBF8
    .word    0x0223B700          @ 020FBBFC

@ ======================================================================
@ sub_020FBC00  [arm]  addr=0x020FBC00 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FBC00:
    .arm
    push     {r3, lr}                 @ 020FBC00 08402de9
    cmp      r0, #0                   @ 020FBC04 000050e3
    beq      loc_020FBC10             @ 020FBC08 0000000a
    blx      r0                       @ 020FBC0C 30ff2fe1
loc_020FBC10:
    ldr      r0, [pc]                 @ 020FBC10 00009fe5
    pop      {r3, pc}                 @ 020FBC14 0880bde8
    .word    0xFFE41136          @ 020FBC18

@ ======================================================================
@ sub_020FBC1C  [arm]  addr=0x020FBC1C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FBC1C:
    .arm
    push     {r3, lr}                 @ 020FBC1C 08402de9
    cmp      r0, #0                   @ 020FBC20 000050e3
    beq      loc_020FBC2C             @ 020FBC24 0000000a
    blx      r0                       @ 020FBC28 30ff2fe1
loc_020FBC2C:
    ldr      r0, [pc]                 @ 020FBC2C 00009fe5
    pop      {r3, pc}                 @ 020FBC30 0880bde8
    .word    0xFFE412C4          @ 020FBC34

@ ======================================================================
@ sub_020FBC38  [arm]  addr=0x020FBC38 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FBC38:
    .arm
    push     {r3, lr}                 @ 020FBC38 08402de9
    cmp      r0, #0                   @ 020FBC3C 000050e3
    beq      loc_020FBC48             @ 020FBC40 0000000a
    blx      r0                       @ 020FBC44 30ff2fe1
loc_020FBC48:
    ldr      r0, [pc]                 @ 020FBC48 00009fe5
    pop      {r3, pc}                 @ 020FBC4C 0880bde8
    .word    0xFFE412C4          @ 020FBC50

@ ======================================================================
@ sub_020FBC54  [arm]  addr=0x020FBC54 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FBC54:
    .arm
    push     {r3, lr}                 @ 020FBC54 08402de9
    cmp      r0, #0                   @ 020FBC58 000050e3
    beq      loc_020FBC64             @ 020FBC5C 0000000a
    blx      r0                       @ 020FBC60 30ff2fe1
loc_020FBC64:
    ldr      r0, [pc]                 @ 020FBC64 00009fe5
    pop      {r3, pc}                 @ 020FBC68 0880bde8
    .word    0x001BF27F          @ 020FBC6C

@ ======================================================================
@ sub_020FBC70  [arm]  addr=0x020FBC70 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FBC70:
    .arm
    push     {r3, lr}                 @ 020FBC70 08402de9
    cmp      r0, #0                   @ 020FBC74 000050e3
    beq      loc_020FBC80             @ 020FBC78 0000000a
    blx      r0                       @ 020FBC7C 30ff2fe1
loc_020FBC80:
    ldr      r0, [pc]                 @ 020FBC80 00009fe5
    pop      {r3, pc}                 @ 020FBC84 0880bde8
    .word    0x001BEFCB          @ 020FBC88

@ ======================================================================
@ sub_020FBC8C  [arm]  addr=0x020FBC8C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020FBC8C:
    .arm
    push     {r3, lr}                 @ 020FBC8C 08402de9
    cmp      r0, #0                   @ 020FBC90 000050e3
    beq      loc_020FBC9C             @ 020FBC94 0000000a
    blx      r0                       @ 020FBC98 30ff2fe1
loc_020FBC9C:
    ldr      r0, [pc]                 @ 020FBC9C 00009fe5
    pop      {r3, pc}                 @ 020FBCA0 0880bde8
    .word    0x001BEB10          @ 020FBCA4

@ ======================================================================
@ display_020FBCA8  [arm]  addr=0x020FBCA8 size=0x3C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: task_create, display_020FBD1C
@   - Called from 0 known site(s)
@ ======================================================================
display_020FBCA8:
    .arm
    push     {r3, lr}                 @ 020FBCA8 08402de9
    ldr      r0, [pc, #0x24]          @ 020FBCAC 24009fe5 | func pointer
    mov      r1, #0x200               @ 020FBCB0 021ca0e3
    bl       task_create              @ 020FBCB4 dcf4fdeb
    ldr      r2, [pc, #0x1c]          @ 020FBCB8 1c209fe5 | func pointer
    ldr      r1, [pc, #0x1c]          @ 020FBCBC 1c109fe5
    str      r2, [r0, #0x10]          @ 020FBCC0 102080e5
    ldr      r2, [r0, #0x14]          @ 020FBCC4 142090e5
    mov      r0, #0                   @ 020FBCC8 0000a0e3
    str      r2, [r1, #4]             @ 020FBCCC 042081e5
    bl       display_020FBD1C         @ 020FBCD0 110000eb
    pop      {r3, pc}                 @ 020FBCD4 0880bde8
    .word    0x020FBD98          @ 020FBCD8 | func pointer -> sub_020FBD98
    .word    0x020FC904          @ 020FBCDC | func pointer -> sub_020FC904
    .word    0x0223B81C          @ 020FBCE0

@ ======================================================================
@ sub_020FBCE4  [arm]  addr=0x020FBCE4 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FBCE4:
    .arm
    push     {r0, r1, r2, r3}         @ 020FBCE4 0f002de9
    ldr      r1, [sp]                 @ 020FBCE8 00109de5
    ldr      r0, [pc, #8]             @ 020FBCEC 08009fe5
    str      r1, [r0, #0x130]         @ 020FBCF0 301180e5
    add      sp, sp, #0x10            @ 020FBCF4 10d08de2
    bx       lr                       @ 020FBCF8 1eff2fe1
    .word    0x0223B824          @ 020FBCFC

@ ======================================================================
@ sub_020FBD00  [arm]  addr=0x020FBD00 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020FBD00:
    .arm
    ldr      r0, [pc, #0x10]          @ 020FBD00 10009fe5
    ldr      r0, [r0, #4]             @ 020FBD04 040090e5
    cmp      r0, #0                   @ 020FBD08 000050e3
    moveq    r0, #1                   @ 020FBD0C 0100a003
    movne    r0, #0                   @ 020FBD10 0000a013
    bx       lr                       @ 020FBD14 1eff2fe1
    .word    0x0223B81C          @ 020FBD18

