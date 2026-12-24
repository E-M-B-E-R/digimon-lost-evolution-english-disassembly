@ FILE 004_format_0226765C.s  addr=0x0226765C-0x02267D6C  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ net_matching_debug_print  [arm]  addr=0x0226765C size=0x710  category=format
@   - References strings: "step=%d" | "myAid=%d" | "opAid=%d"
@   - Calls: thunk_02265628, thunk_02265638, thunk_02265618, WH_Finalize
@   - Called from 0 known site(s)
@ ======================================================================
net_matching_debug_print:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0226765C f8432de9
    sub      sp, sp, #8               @ 02267660 08d04de2
    ldr      r1, [pc, #0x6c8]         @ 02267664 c8169fe5
    mov      r8, r0                   @ 02267668 0080a0e1
    ldr      r7, [r1, #4]             @ 0226766C 047091e5
    mov      r4, #0                   @ 02267670 0040a0e3
    cmp      r7, #0                   @ 02267674 000057e3
    addeq    sp, sp, #8               @ 02267678 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0226767C f883bd08
    mov      r6, r4                   @ 02267680 0460a0e1
    ldr      r3, [r8, #0x20]          @ 02267684 203098e5
    ldr      r2, [pc, #0x6a8]         @ 02267688 a8269fe5 | string "step=%d"
    mov      r0, r6                   @ 0226768C 0600a0e1
    mov      r1, #2                   @ 02267690 0210a0e3
    bl       thunk_0207B40C           @ 02267694 5c4ff8eb
    ldrsb    r3, [r7, #0x39]          @ 02267698 d933d7e1
    ldr      r2, [pc, #0x698]         @ 0226769C 98269fe5 | string "myAid=%d"
    mov      r0, r6                   @ 022676A0 0600a0e1
    mov      r1, #3                   @ 022676A4 0310a0e3
    bl       thunk_0207B40C           @ 022676A8 574ff8eb
    ldrsb    r3, [r7, #0x3a]          @ 022676AC da33d7e1
    ldr      r2, [pc, #0x688]         @ 022676B0 88269fe5 | string "opAid=%d"
    mov      r0, r6                   @ 022676B4 0600a0e1
    mov      r1, #4                   @ 022676B8 0410a0e3
    bl       thunk_0207B40C           @ 022676BC 524ff8eb
    add      r0, r7, #0x100           @ 022676C0 010c87e2
    ldrsh    r2, [r0, #0x40]          @ 022676C4 f024d0e1
    mov      r0, r6                   @ 022676C8 0600a0e1
    mov      r1, #5                   @ 022676CC 0510a0e3
    str      r2, [sp]                 @ 022676D0 00208de5
    ldrh     r3, [r7, #0xc8]          @ 022676D4 b83cd7e1
    ldr      r2, [pc, #0x664]         @ 022676D8 64269fe5 | string "0)tgid=0x%08X count=%d"
    bl       thunk_0207B40C           @ 022676DC 4a4ff8eb
    add      r0, r7, #0x200           @ 022676E0 020c87e2
    ldrsh    r2, [r0, #4]             @ 022676E4 f420d0e1
    add      r3, r7, #0x100           @ 022676E8 013c87e2
    mov      r0, r6                   @ 022676EC 0600a0e1
    str      r2, [sp]                 @ 022676F0 00208de5
    ldrh     r3, [r3, #0x8c]          @ 022676F4 bc38d3e1
    ldr      r2, [pc, #0x648]         @ 022676F8 48269fe5 | string "1)tgid=0x%08X count=%d"
    mov      r1, #6                   @ 022676FC 0610a0e3
    bl       thunk_0207B40C           @ 02267700 414ff8eb
    add      r2, r7, #0x200           @ 02267704 022c87e2
    ldrsh    r3, [r2, #0xc8]          @ 02267708 f83cd2e1
    mov      r0, r6                   @ 0226770C 0600a0e1
    mov      r1, #7                   @ 02267710 0710a0e3
    str      r3, [sp]                 @ 02267714 00308de5
    ldrh     r3, [r2, #0x50]          @ 02267718 b035d2e1
    ldr      r2, [pc, #0x628]         @ 0226771C 28269fe5 | string "2)tgid=0x%08X count=%d"
    bl       thunk_0207B40C           @ 02267720 394ff8eb
    add      r2, r7, #0x300           @ 02267724 032c87e2
    ldrsh    r3, [r2, #0x8c]          @ 02267728 fc38d2e1
    mov      r0, r6                   @ 0226772C 0600a0e1
    mov      r1, #8                   @ 02267730 0810a0e3
    str      r3, [sp]                 @ 02267734 00308de5
    ldrh     r3, [r2, #0x14]          @ 02267738 b431d2e1
    ldr      r2, [pc, #0x60c]         @ 0226773C 0c269fe5 | string "3)tgid=0x%08X count=%d"
    bl       thunk_0207B40C           @ 02267740 314ff8eb
    ldr      r0, [r7, #0x418]         @ 02267744 180497e5
    bic      r0, r0, #1               @ 02267748 0100c0e3
    str      r0, [r7, #0x418]         @ 0226774C 180487e5
    bl       thunk_02265628           @ 02267750 b4f7ffeb
    mov      r5, r0                   @ 02267754 0050a0e1
    cmp      r5, #0xa                 @ 02267758 0a0055e3
    addls    pc, pc, r5, lsl #2       @ 0226775C 05f18f90
    b        loc_022677CC             @ 02267760 190000ea
    .word    0xEA000018          @ 02267764
    .word    0xEA000017          @ 02267768
    .word    0xEA000016          @ 0226776C
    .word    0xEA000015          @ 02267770
    .word    0xEA000014          @ 02267774
    .word    0xEA000013          @ 02267778
    .word    0xEA000012          @ 0226777C
    .word    0xEA000009          @ 02267780
    .word    0xEA000001          @ 02267784
    .word    0xEA000000          @ 02267788
    .word    0xEAFFFFFF          @ 0226778C
    .word    0xEBFFF7AC          @ 02267790
    .word    0xE1A06000          @ 02267794
    .word    0xE355000A          @ 02267798
    .word    0x05970418          @ 0226779C
    .word    0x03800A02          @ 022677A0
    .word    0x05870418          @ 022677A4
    .word    0xEA000007          @ 022677A8
    .word    0xEBFFF83F          @ 022677AC
    .word    0xE1A09000          @ 022677B0
    .word    0xEBF6AB07          @ 022677B4
    .word    0xE1C700B0          @ 022677B8
    .word    0xE1D710B0          @ 022677BC
    .word    0xE1A00006          @ 022677C0
    .word    0xE1A02009          @ 022677C4
    .word    0xEBFFF8E3          @ 022677C8
loc_022677CC:
    ldr      r0, [r8, #0x20]          @ 022677CC 200098e5
    cmp      r0, #0xb                 @ 022677D0 0b0050e3
    beq      loc_022677E0             @ 022677D4 0100000a
    cmp      r0, #0xc                 @ 022677D8 0c0050e3
    bne      loc_0226780C             @ 022677DC 0a00001a
loc_022677E0:
    bl       thunk_02265638           @ 022677E0 94f7ffeb
    cmp      r0, #0                   @ 022677E4 000050e3
    bne      loc_0226780C             @ 022677E8 0700001a
    bl       thunk_02265618           @ 022677EC 89f7ffeb
    bl       sub_0201981C             @ 022677F0 09c8f6eb
    sub      r0, r0, #1               @ 022677F4 010040e2
    tst      r0, #0xff                @ 022677F8 ff0010e3
    bne      loc_0226780C             @ 022677FC 0200001a
    ldr      r0, [r7, #0x418]         @ 02267800 180497e5
    tst      r0, #0x200               @ 02267804 020c10e3
    moveq    r6, #0x1b                @ 02267808 1b60a003
loc_0226780C:
    cmp      r6, #0                   @ 0226780C 000056e3
    beq      loc_02267824             @ 02267810 0300000a
    str      r6, [r8, #0x24]          @ 02267814 246088e5
    bl       WH_Finalize              @ 02267818 70f9ffeb
    mov      r0, #0xe                 @ 0226781C 0e00a0e3
    str      r0, [r8, #0x20]          @ 02267820 200088e5
loc_02267824:
    ldr      r0, [r8, #0x20]          @ 02267824 200098e5
    cmp      r0, #0xe                 @ 02267828 0e0050e3
    addls    pc, pc, r0, lsl #2       @ 0226782C 00f18f90
    b        loc_02267D2C             @ 02267830 3d0100ea
    .word    0xEA00013C          @ 02267834
    .word    0xEA00013B          @ 02267838
    .word    0xEA00000B          @ 0226783C
    .word    0xEA000012          @ 02267840
    .word    0xEA00005F          @ 02267844
    .word    0xEA000048          @ 02267848
    .word    0xEA000062          @ 0226784C
    .word    0xEA000079          @ 02267850
    .word    0xEA00009A          @ 02267854
    .word    0xEA0000AF          @ 02267858
    .word    0xEA0000C0          @ 0226785C
    .word    0xEA0000D3          @ 02267860
    .word    0xEA000103          @ 02267864
    .word    0xEA00011A          @ 02267868
    .word    0xEA00012E          @ 0226786C
    .word    0xE3550001          @ 02267870
    .word    0x128DD008          @ 02267874
    .word    0x18BD83F8          @ 02267878
    .word    0xEBFFF776          @ 0226787C
    .word    0xE3A00003          @ 02267880
    .word    0xE28DD008          @ 02267884
    .word    0xE5880020          @ 02267888
    .word    0xE8BD83F8          @ 0226788C
    .word    0xE3550004          @ 02267890
    .word    0x128DD008          @ 02267894
    .word    0x18BD83F8          @ 02267898
    .word    0xE3A04000          @ 0226789C
    .word    0xE5C74039          @ 022678A0
    .word    0xE2440001          @ 022678A4
    .word    0xE5C7003A          @ 022678A8
    .word    0xEBF6A8F4          @ 022678AC
    .word    0xE3A01001          @ 022678B0
    .word    0xEA000003          @ 022678B4
    .word    0xE1100411          @ 022678B8
    .word    0x15C7403A          @ 022678BC
    .word    0x1A000002          @ 022678C0
    .word    0xE2844001          @ 022678C4
    .word    0xE3540010          @ 022678C8
    .word    0xBAFFFFF9          @ 022678CC
    .word    0xEBFFF750          @ 022678D0
    .word    0xEBF6C7D0          @ 022678D4
    .word    0xE2401001          @ 022678D8
    .word    0xE5D70038          @ 022678DC
    .word    0xE20140FF          @ 022678E0
    .word    0xE1500004          @ 022678E4
    .word    0x2A000006          @ 022678E8
    .word    0xE5970398          @ 022678EC
    .word    0xE3A01000          @ 022678F0
    .word    0xE3A02C0A          @ 022678F4
    .word    0xEBF681A2          @ 022678F8
    .word    0xE5970418          @ 022678FC
    .word    0xE3C00020          @ 02267900
    .word    0xE5870418          @ 02267904
    .word    0xE5C74038          @ 02267908
    .word    0xE1D703DA          @ 0226790C
    .word    0xE3500000          @ 02267910
    .word    0xBA00000A          @ 02267914
    .word    0xE5970418          @ 02267918
    .word    0xE3100020          @ 0226791C
    .word    0x028DD008          @ 02267920
    .word    0x08BD83F8          @ 02267924
    .word    0xE3A00000          @ 02267928
    .word    0xE1A01000          @ 0226792C
    .word    0xEBF6B1CC          @ 02267930
    .word    0xE3A00005          @ 02267934
    .word    0xE28DD008          @ 02267938
    .word    0xE5880020          @ 0226793C
    .word    0xE8BD83F8          @ 02267940
    .word    0xE1D710B0          @ 02267944
    .word    0xE59F0404          @ 02267948
    .word    0xE59F3404          @ 0226794C
    .word    0xE58D1000          @ 02267950
    .word    0xE3A04001          @ 02267954
    .word    0xE2871020          @ 02267958
    .word    0xE3A02060          @ 0226795C
    .word    0xE58D4004          @ 02267960
    .word    0xEBF6B141          @ 02267964
    .word    0xE28DD008          @ 02267968
    .word    0xE8BD83F8          @ 0226796C
    .word    0xE59F23E4          @ 02267970
    .word    0xE3A00000          @ 02267974
    .word    0xE3A0100A          @ 02267978
    .word    0xEBF84EA2          @ 0226797C
    .word    0xEBFFF724          @ 02267980
    .word    0xEBF6C7A4          @ 02267984
    .word    0xE3500001          @ 02267988
    .word    0x0A000003          @ 0226798C
    .word    0xE5970418          @ 02267990
    .word    0xE3100020          @ 02267994
    .word    0x128DD008          @ 02267998
    .word    0x18BD83F8          @ 0226799C
    .word    0xE3A00000          @ 022679A0
    .word    0xE3A01001          @ 022679A4
    .word    0xEBF6B1AE          @ 022679A8
    .word    0xE5971418          @ 022679AC
    .word    0xE3A00003          @ 022679B0
    .word    0xE3C11020          @ 022679B4
    .word    0xE5871418          @ 022679B8
    .word    0xE28DD008          @ 022679BC
    .word    0xE5880020          @ 022679C0
    .word    0xE8BD83F8          @ 022679C4
    .word    0xE3550004          @ 022679C8
    .word    0x03A0000B          @ 022679CC
    .word    0xE28DD008          @ 022679D0
    .word    0x05880020          @ 022679D4
    .word    0xE8BD83F8          @ 022679D8
    .word    0xE3550001          @ 022679DC
    .word    0x128DD008          @ 022679E0
    .word    0x18BD83F8          @ 022679E4
    .word    0xE3E05000          @ 022679E8
    .word    0xE1A00005          @ 022679EC
    .word    0xEBFFFE67          @ 022679F0
    .word    0xE5C75390          @ 022679F4
    .word    0xE5970398          @ 022679F8
    .word    0xE1A01004          @ 022679FC
    .word    0xE3A02C0A          @ 02267A00
    .word    0xEBF6815F          @ 02267A04
    .word    0xE5971418          @ 02267A08
    .word    0xE59F034C          @ 02267A0C
    .word    0xE3C130E0          @ 02267A10
    .word    0xE1A01004          @ 02267A14
    .word    0xE1A02004          @ 02267A18
    .word    0xE5873418          @ 02267A1C
    .word    0xEBFFF38B          @ 02267A20
    .word    0xE5C75039          @ 02267A24
    .word    0xE5C7503A          @ 02267A28
    .word    0xE3A00007          @ 02267A2C
    .word    0xE28DD008          @ 02267A30
    .word    0xE5880020          @ 02267A34
    .word    0xE8BD83F8          @ 02267A38
    .word    0xE3A00000          @ 02267A3C
    .word    0xE2873D05          @ 02267A40
    .word    0xE3A010C4          @ 02267A44
    .word    0xEA000008          @ 02267A48
    .word    0xE0050190          @ 02267A4C
    .word    0xE0872005          @ 02267A50
    .word    0xE2822C01          @ 02267A54
    .word    0xE1D224F0          @ 02267A58
    .word    0xE2800001          @ 02267A5C
    .word    0xE3520000          @ 02267A60
    .word    0xC19320F5          @ 02267A64
    .word    0xC2422001          @ 02267A68
    .word    0xC18320B5          @ 02267A6C
    .word    0xE3500004          @ 02267A70
    .word    0xBAFFFFF4          @ 02267A74
    .word    0xE3A00000          @ 02267A78
    .word    0xE2876018          @ 02267A7C
    .word    0xE3A050C4          @ 02267A80
    .word    0xEA00000A          @ 02267A84
    .word    0xE0217590          @ 02267A88
    .word    0xE2811C01          @ 02267A8C
    .word    0xE1D114F0          @ 02267A90
    .word    0xE3510001          @ 02267A94
    .word    0x1A000004          @ 02267A98
    .word    0xEBFFFE3C          @ 02267A9C
    .word    0xE5961400          @ 02267AA0
    .word    0xE1A00004          @ 02267AA4
    .word    0xE3811001          @ 02267AA8
    .word    0xE5861400          @ 02267AAC
    .word    0xE2800001          @ 02267AB0
    .word    0xE3500004          @ 02267AB4
    .word    0xBAFFFFF2          @ 02267AB8
    .word    0xE28DD008          @ 02267ABC
    .word    0xE8BD83F8          @ 02267AC0
    .word    0xE3550002          @ 02267AC4
    .word    0x1A000002          @ 02267AC8
    .word    0xEBFFF488          @ 02267ACC
    .word    0xE28DD008          @ 02267AD0
    .word    0xE8BD83F8          @ 02267AD4
    .word    0xE3550001          @ 02267AD8
    .word    0x128DD008          @ 02267ADC
    .word    0x18BD83F8          @ 02267AE0
    .word    0xE2870C03          @ 02267AE4
    .word    0xE1D019D0          @ 02267AE8
    .word    0xE3A000C4          @ 02267AEC
    .word    0xE2875080          @ 02267AF0
    .word    0xE1640081          @ 02267AF4
    .word    0xE0850004          @ 02267AF8
    .word    0xEBFFF6D5          @ 02267AFC
    .word    0xE0851004          @ 02267B00
    .word    0xE3A00001          @ 02267B04
    .word    0xEBFFF854          @ 02267B08
    .word    0xE3A00009          @ 02267B0C
    .word    0xE28DD008          @ 02267B10
    .word    0xE5880020          @ 02267B14
    .word    0xE8BD83F8          @ 02267B18
    .word    0xE3550004          @ 02267B1C
    .word    0x128DD008          @ 02267B20
    .word    0x18BD83F8          @ 02267B24
    .word    0xEBF6A849          @ 02267B28
    .word    0xE5C70039          @ 02267B2C
    .word    0xE3A05060          @ 02267B30
    .word    0xE1A00008          @ 02267B34
    .word    0xE1A03005          @ 02267B38
    .word    0xE2441001          @ 02267B3C
    .word    0xE2872020          @ 02267B40
    .word    0xE5C7403A          @ 02267B44
    .word    0xEB0001D1          @ 02267B48
    .word    0xE2451061          @ 02267B4C
    .word    0xE1500001          @ 02267B50
    .word    0x13A0000A          @ 02267B54
    .word    0xE28DD008          @ 02267B58
    .word    0x15880020          @ 02267B5C
    .word    0xE8BD83F8          @ 02267B60
    .word    0xE59F21F8          @ 02267B64
    .word    0xE1A00004          @ 02267B68
    .word    0xE3A0100A          @ 02267B6C
    .word    0xEBF84E25          @ 02267B70
    .word    0xE5970418          @ 02267B74
    .word    0xE3100080          @ 02267B78
    .word    0x0A000007          @ 02267B7C
    .word    0xE1A00004          @ 02267B80
    .word    0xE1A01004          @ 02267B84
    .word    0xEBF6ABD1          @ 02267B88
    .word    0xEBFFF881          @ 02267B8C
    .word    0xE3A00006          @ 02267B90
    .word    0xE28DD008          @ 02267B94
    .word    0xE5880020          @ 02267B98
    .word    0xE8BD83F8          @ 02267B9C
    .word    0xE3100040          @ 02267BA0
    .word    0x13A0000B          @ 02267BA4
    .word    0xE28DD008          @ 02267BA8
    .word    0x15880020          @ 02267BAC
    .word    0xE8BD83F8          @ 02267BB0
    .word    0xE59F21AC          @ 02267BB4
    .word    0xE3A00000          @ 02267BB8
    .word    0xE3A0100A          @ 02267BBC
    .word    0xEBF84E11          @ 02267BC0
    .word    0xE5970418          @ 02267BC4
    .word    0xE3100C03          @ 02267BC8
    .word    0x0A00000E          @ 02267BCC
    .word    0xE5980000          @ 02267BD0
    .word    0xE3100C01          @ 02267BD4
    .word    0x0A000004          @ 02267BD8
    .word    0xEB0002C1          @ 02267BDC
    .word    0xE3A0000C          @ 02267BE0
    .word    0xE28DD008          @ 02267BE4
    .word    0xE5880020          @ 02267BE8
    .word    0xE8BD83F8          @ 02267BEC
    .word    0xE3A0001C          @ 02267BF0
    .word    0xE5880024          @ 02267BF4
    .word    0xEBFFF878          @ 02267BF8
    .word    0xE3A0000E          @ 02267BFC
    .word    0xE28DD008          @ 02267C00
    .word    0xE5880020          @ 02267C04
    .word    0xE8BD83F8          @ 02267C08
    .word    0xEB0008A0          @ 02267C0C
    .word    0xE3500000          @ 02267C10
    .word    0x1A000002          @ 02267C14
    .word    0xE5970418          @ 02267C18
    .word    0xE3100902          @ 02267C1C
    .word    0x0A000006          @ 02267C20
    .word    0xE3A00019          @ 02267C24
    .word    0xE5880024          @ 02267C28
    .word    0xEBFFF86B          @ 02267C2C
    .word    0xE3A0000E          @ 02267C30
    .word    0xE28DD008          @ 02267C34
    .word    0xE5880020          @ 02267C38
    .word    0xE8BD83F8          @ 02267C3C
    .word    0xEB0008E5          @ 02267C40
    .word    0xE3500000          @ 02267C44
    .word    0x1A000003          @ 02267C48
    .word    0xE5970418          @ 02267C4C
    .word    0xE3100901          @ 02267C50
    .word    0x028DD008          @ 02267C54
    .word    0x08BD83F8          @ 02267C58
    .word    0xE3A0001A          @ 02267C5C
    .word    0xE5880024          @ 02267C60
    .word    0xEBFFF85D          @ 02267C64
    .word    0xE3A0000E          @ 02267C68
    .word    0xE28DD008          @ 02267C6C
    .word    0xE5880020          @ 02267C70
    .word    0xE8BD83F8          @ 02267C74
    .word    0xE1A00008          @ 02267C78
    .word    0xEB0001B7          @ 02267C7C
    .word    0xE3500000          @ 02267C80
    .word    0x128DD008          @ 02267C84
    .word    0x18BD83F8          @ 02267C88
    .word    0xEBFFF669          @ 02267C8C
    .word    0xE3500001          @ 02267C90
    .word    0x1A000005          @ 02267C94
    .word    0xE5970418          @ 02267C98
    .word    0xE3100C01          @ 02267C9C
    .word    0x13A0000D          @ 02267CA0
    .word    0x128DD008          @ 02267CA4
    .word    0x15880020          @ 02267CA8
    .word    0x18BD83F8          @ 02267CAC
    .word    0xEBFFF660          @ 02267CB0
    .word    0xE3500000          @ 02267CB4
    .word    0x128DD008          @ 02267CB8
    .word    0x18BD83F8          @ 02267CBC
    .word    0xE5970418          @ 02267CC0
    .word    0xE28DD008          @ 02267CC4
    .word    0xE3100C02          @ 02267CC8
    .word    0x13A0000D          @ 02267CCC
    .word    0x15880020          @ 02267CD0
    .word    0xE8BD83F8          @ 02267CD4
    .word    0xE3550004          @ 02267CD8
    .word    0x1A000002          @ 02267CDC
    .word    0xEBFFF83E          @ 02267CE0
    .word    0xE28DD008          @ 02267CE4
    .word    0xE8BD83F8          @ 02267CE8
    .word    0xE3550002          @ 02267CEC
    .word    0x1A000002          @ 02267CF0
    .word    0xEBFFF3FE          @ 02267CF4
    .word    0xE28DD008          @ 02267CF8
    .word    0xE8BD83F8          @ 02267CFC
    .word    0xE3550001          @ 02267D00
    .word    0x1A000002          @ 02267D04
    .word    0xEBFFF885          @ 02267D08
    .word    0xE28DD008          @ 02267D0C
    .word    0xE8BD83F8          @ 02267D10
    .word    0xE3550000          @ 02267D14
    .word    0x128DD008          @ 02267D18
    .word    0x18BD83F8          @ 02267D1C
    .word    0xEBFFFD74          @ 02267D20
    .word    0xEB000783          @ 02267D24
    .word    0xE5884020          @ 02267D28
loc_02267D2C:
    add      sp, sp, #8               @ 02267D2C 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02267D30 f883bde8
    .word    0x022782C0          @ 02267D34
    .word    0x02275748          @ 02267D38 | ptr to string "step=%d"
    .word    0x02275750          @ 02267D3C | ptr to string "myAid=%d"
    .word    0x0227575C          @ 02267D40 | ptr to string "opAid=%d"
    .word    0x02275768          @ 02267D44 | ptr to string "0)tgid=0x%08X count=%d"
    .word    0x02275780          @ 02267D48 | ptr to string "1)tgid=0x%08X count=%d"
    .word    0x02275798          @ 02267D4C | ptr to string "2)tgid=0x%08X count=%d"
    .word    0x022757B0          @ 02267D50 | ptr to string "3)tgid=0x%08X count=%d"
    .word    0x02267208          @ 02267D54
    .word    0x00001354          @ 02267D58
    .word    0x022757C8          @ 02267D5C | ptr to string "PAPPROVE"
    .word    0x022674D4          @ 02267D60 | func pointer -> sub_022674D4
    .word    0x022757D4          @ 02267D64 | ptr to string "CAPPROVEWAIT"
    .word    0x022757E4          @ 02267D68 | ptr to string "GAME"

