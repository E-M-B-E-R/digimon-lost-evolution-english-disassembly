@ FILE 011_wifi_hw_0239262C.s  addr=0x0239262C-0x02393B50  category=wifi_hw
@ Mostly: WiFi hardware access. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ wifi_hw_0239262C  [arm]  addr=0x0239262C size=0x98  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_02392798, wifi_hw_023926C4, sub_02392C4C, sub_023988C4
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239262C:
    .arm
    ldrh     r7, [fp, #4]             @ 0239262C b470dbe1
    ldrh     sl, [fp]                 @ 02392630 b0a0dbe1
    cmp      r7, #1                   @ 02392634 010057e3
    blo      wifi_hw_02392798         @ 02392638 5600003a
    cmp      r7, #0xf                 @ 0239263C 0f0057e3
    bhi      wifi_hw_02392798         @ 02392640 5400008a
    cmp      sl, #2                   @ 02392644 02005ae3
    blo      wifi_hw_023926C4         @ 02392648 1d00003a
    ldr      r0, [sp, #0x30]          @ 0239264C 30009de5
    cmp      sl, r0                   @ 02392650 00005ae1
    beq      wifi_hw_023926C4         @ 02392654 1a00000a
    sub      r0, sl, #2               @ 02392658 02004ae2
    lsl      r0, r0, #0x10            @ 0239265C 0008a0e1
    lsrs     sl, r0, #0x10            @ 02392660 20a8b0e1
    strh     sl, [fp]                 @ 02392664 b0a0cbe1
    ldrh     r1, [r8, #0x86]          @ 02392668 b618d8e1
    lsl      r0, r4, r7               @ 0239266C 1407a0e1
    lsl      r0, r0, #0x10            @ 02392670 0008a0e1
    orr      r0, r1, r0, lsr #16      @ 02392674 200881e1
    strh     r0, [r8, #0x86]          @ 02392678 b608c8e1
    ldr      r0, [sp, #0x20]          @ 0239267C 20009de5
    add      r1, r8, r7, lsl #3       @ 02392680 871188e0
    str      r0, [r1, #0x738]         @ 02392684 380781e5
    ldr      r0, [sp, #0x24]          @ 02392688 24009de5
    str      r0, [r1, #0x73c]         @ 0239268C 3c0781e5
    beq      wifi_hw_02392798         @ 02392690 4000000a
    ldrh     r0, [fp, #2]             @ 02392694 b200dbe1
    asr      r0, r0, #8               @ 02392698 4004a0e1
    and      r0, r0, #0xff            @ 0239269C ff0000e2
    bl       sub_02392C4C             @ 023926A0 690100eb
    str      sl, [sp]                 @ 023926A4 00a08de5
    str      r6, [sp, #4]             @ 023926A8 04608de5
    mov      r3, r0                   @ 023926AC 0030a0e1
    mov      r0, r7                   @ 023926B0 0700a0e1
    ldrh     r1, [fp, #8]             @ 023926B4 b810dbe1
    add      r2, fp, #0xa             @ 023926B8 0a208be2
    bl       sub_023988C4             @ 023926BC 801800eb
    b        wifi_hw_02392798         @ 023926C0 340000ea

@ ======================================================================
@ wifi_hw_023926C4  [arm]  addr=0x023926C4 size=0xD4  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_02392798, sub_02391994
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023926C4:
    .arm
    cmp      sl, #0                   @ 023926C4 00005ae3
    bne      wifi_hw_02392798         @ 023926C8 3200001a
    add      r1, r8, r7, lsl #3       @ 023926CC 871188e0
    ldr      r0, [r1, #0x738]         @ 023926D0 380791e5
    ldr      r3, [r1, #0x73c]         @ 023926D4 3c3791e5
    lsl      r1, r4, r7               @ 023926D8 1417a0e1
    str      r1, [sp, #0x34]          @ 023926DC 34108de5
    ldr      r1, [sp, #0x1c]          @ 023926E0 1c109de5
    ldr      r2, [r8, #0x7b8]         @ 023926E4 b82798e5
    orr      r1, r1, r4, lsl r7       @ 023926E8 141781e1
    str      r1, [sp, #0x1c]          @ 023926EC 1c108de5
    ldr      r1, [r8, #0x7bc]         @ 023926F0 bc1798e5
    cmp      r1, #0                   @ 023926F4 000051e3
    cmpeq    r2, #0                   @ 023926F8 00005203
    beq      wifi_hw_02392798         @ 023926FC 2500000a
    cmp      r3, #0                   @ 02392700 000053e3
    cmpeq    r0, #0                   @ 02392704 00005003
    beq      wifi_hw_02392798         @ 02392708 2200000a
    ldr      sl, [sp, #0x20]          @ 0239270C 20a09de5
    subs     r0, sl, r0               @ 02392710 00005ae0
    ldr      sl, [sp, #0x24]          @ 02392714 24a09de5
    sbc      r3, sl, r3               @ 02392718 0330cae0
    cmp      r3, r1                   @ 0239271C 010053e1
    cmpeq    r0, r2                   @ 02392720 02005001
    bls      wifi_hw_02392798         @ 02392724 1b00009a
    bl       sub_02391994             @ 02392728 99fcffeb
    movs     r1, r0                   @ 0239272C 0010b0e1
    add      r0, r8, r7, lsl #3       @ 02392730 870188e0
    str      r5, [r0, #0x738]         @ 02392734 385780e5
    str      r5, [r0, #0x73c]         @ 02392738 3c5780e5
    moveq    r0, r5                   @ 0239273C 0500a001
    beq      loc_02392768             @ 02392740 0800000a
    mov      r0, #0x25                @ 02392744 2500a0e3
    str      r0, [r1]                 @ 02392748 000081e5
    ldr      r0, [sp, #0x34]          @ 0239274C 34009de5
    mov      r2, r5                   @ 02392750 0520a0e1
    str      r0, [r1, #4]             @ 02392754 040081e5
    ldr      r0, [pc, #0x384]         @ 02392758 84039fe5
    str      r0, [r1, #8]             @ 0239275C 080081e5
    ldr      r0, [pc, #0x360]         @ 02392760 60039fe5
    bl       #0x33acb00               @ 02392764 e56840eb
loc_02392768:
    cmp      r0, #0                   @ 02392768 000050e3
    bne      wifi_hw_02392798         @ 0239276C 0900001a
    bl       #0x33b7854               @ 02392770 379440eb
    mov      r1, #0x80                @ 02392774 8010a0e3
    strh     r1, [r0]                 @ 02392778 b010c0e1
    mov      r1, #8                   @ 0239277C 0810a0e3
    strh     r1, [r0, #2]             @ 02392780 b210c0e1
    mov      r1, #0x16                @ 02392784 1610a0e3
    strh     r1, [r0, #4]             @ 02392788 b410c0e1
    mov      r1, #0x25                @ 0239278C 2510a0e3
    strh     r1, [r0, #6]             @ 02392790 b610c0e1
    bl       #0x33b7808               @ 02392794 1b9440eb

@ ======================================================================
@ wifi_hw_02392798  [arm]  addr=0x02392798 size=0x444  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Contains a loop
@   - Calls: wifi_hw_0239262C, sub_02398378, sub_02392CF4, sub_02392BDC, sub_02392E24, sub_02391994
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_02392798:
    .arm
    ldr      r0, [sp, #0x2c]          @ 02392798 2c009de5
    add      r0, r0, #1               @ 0239279C 010080e2
    lsl      r0, r0, #0x10            @ 023927A0 0008a0e1
    lsr      r0, r0, #0x10            @ 023927A4 2008a0e1
    str      r0, [sp, #0x2c]          @ 023927A8 2c008de5
    ldrh     r0, [r6, #6]             @ 023927AC b600d6e1
    add      fp, fp, r0               @ 023927B0 00b08be0
loc_023927B4:
    ldrh     r1, [r6, #4]             @ 023927B4 b410d6e1
    ldr      r0, [sp, #0x2c]          @ 023927B8 2c009de5
    cmp      r0, r1                   @ 023927BC 010050e1
    blo      wifi_hw_0239262C         @ 023927C0 99ffff3a
    ldr      r0, [sp, #0x1c]          @ 023927C4 1c009de5
    mov      sl, #0                   @ 023927C8 00a0a0e3
    lsl      r0, r0, #0x10            @ 023927CC 0008a0e1
    lsr      r1, r0, #0x10            @ 023927D0 2018a0e1
    mov      r0, sl                   @ 023927D4 0a00a0e1
    mov      r7, #0xe                 @ 023927D8 0e70a0e3
    bl       sub_02398378             @ 023927DC e51600eb
    ldrh     r0, [r6]                 @ 023927E0 b000d6e1
    cmp      r0, #0                   @ 023927E4 000050e3
    movne    r0, #1                   @ 023927E8 0100a013
    strne    r0, [sp, #0x28]          @ 023927EC 28008d15
    bl       #0x33b7854               @ 023927F0 179440eb
    strh     r7, [r0]                 @ 023927F4 b070c0e1
    strh     sl, [r0, #2]             @ 023927F8 b2a0c0e1
    mov      r1, #0xb                 @ 023927FC 0b10a0e3
    strh     r1, [r0, #4]             @ 02392800 b410c0e1
    str      r6, [r0, #8]             @ 02392804 086080e5
    bl       #0x33b7808               @ 02392808 fe9340eb
    ldrh     r0, [r8, #0x70]          @ 0239280C b007d8e1
    eor      r0, r0, #1               @ 02392810 010020e2
    strh     r0, [r8, #0x70]          @ 02392814 b007c8e1
    bl       #0x33ae3cc               @ 02392818 eb6e40eb
    ldr      r1, [sp, #0x28]          @ 0239281C 28109de5
    cmp      r1, #0                   @ 02392820 000051e3
    ldrsheq  r1, [r8, #0x62]          @ 02392824 f216d801
    subeq    r1, r1, #1               @ 02392828 01104102
    strheq   r1, [r8, #0x62]          @ 0239282C b216c801
    ldrsh    r1, [r8, #0x64]          @ 02392830 f416d8e1
    cmp      r1, #0                   @ 02392834 000051e3
    subgt    r1, r1, #1               @ 02392838 011041c2
    strhgt   r1, [r8, #0x64]          @ 0239283C b416c8c1
    ldrsh    r1, [r8, #0x62]          @ 02392840 f216d8e1
    cmp      r1, #0                   @ 02392844 000051e3
    ldrshgt  r1, [r8, #0x64]          @ 02392848 f416d8c1
    cmpgt    r1, #0                   @ 0239284C 000051c3
    movgt    r6, #1                   @ 02392850 0160a0c3
    movle    r6, #0                   @ 02392854 0060a0d3
    bl       #0x33ae3e0               @ 02392858 e06e40eb
    cmp      r6, #0                   @ 0239285C 000056e3
    beq      sub_02392BDC             @ 02392860 dd00000a
    ldr      r0, [sp, #0x28]          @ 02392864 28009de5
    cmp      r0, #1                   @ 02392868 010050e3
    ldrheq   r6, [sb, #0x10]          @ 0239286C b061d901
    ldrh     r0, [r8, #0x44]          @ 02392870 b404d8e1
    ldrne    r6, [pc, #0x26c]         @ 02392874 6c629f15
    cmp      r0, #0                   @ 02392878 000050e3
    beq      loc_023928A8             @ 0239287C 0900000a
    ldr      r7, [pc, #0x264]         @ 02392880 64729fe5
    mov      r0, r7                   @ 02392884 0700a0e1
    bl       #0x33adcc8               @ 02392888 0e6d40eb
    str      r6, [sp]                 @ 0239288C 00608de5
    mov      r0, r7                   @ 02392890 0700a0e1
    ldr      r1, [r8, #0x48]          @ 02392894 481098e5
    ldr      r2, [r8, #0x4c]          @ 02392898 4c2098e5
    ldr      r3, [pc, #0x24c]         @ 0239289C 4c329fe5
loc_023928A0:
    bl       #0x33adbe4               @ 023928A0 cf6c40eb
    b        sub_02392BDC             @ 023928A4 cc0000ea
loc_023928A8:
    mov      r0, r6                   @ 023928A8 0600a0e1
    bl       sub_02392CF4             @ 023928AC 100100eb
    b        sub_02392BDC             @ 023928B0 c90000ea
loc_023928B4:
    ldr      r0, [r8, #0xc]           @ 023928B4 0c0098e5
    mov      fp, #0                   @ 023928B8 00b0a0e3
    cmp      r0, #0                   @ 023928BC 000050e3
    beq      sub_02392BDC             @ 023928C0 c500000a
    ldrh     r0, [sb, #0xe]           @ 023928C4 be00d9e1
    cmp      r0, #0                   @ 023928C8 000050e3
    bne      loc_02392914             @ 023928CC 1000001a
    ldr      r1, [pc, #0x21c]         @ 023928D0 1c129fe5 | HW: WiFi hardware
    mov      r7, #1                   @ 023928D4 0170a0e3
    ldrh     r0, [r1]                 @ 023928D8 b000d1e1 | HW: WiFi hardware
    ldrh     r3, [r1, #2]             @ 023928DC b230d1e1 | HW: WiFi hardware
    ldrh     r2, [r1]                 @ 023928E0 b020d1e1 | HW: WiFi hardware
    cmp      r0, r2                   @ 023928E4 020050e1
    ldrhhi   r3, [r1, #2]             @ 023928E8 b230d181 | HW: WiFi hardware
    asr      r0, r2, #4               @ 023928EC 4202a0e1
    orr      r0, r0, r3, lsl #12      @ 023928F0 030680e1
    ldrh     r1, [r8, #0x82]          @ 023928F4 b218d8e1
    lsl      r0, r0, #0x10            @ 023928F8 0008a0e1
    rsb      r0, r1, r0, lsr #16      @ 023928FC 200861e0
    lsl      r0, r0, #0x10            @ 02392900 0008a0e1
    asr      r0, r0, #0x10            @ 02392904 4008a0e1
    cmp      r0, #0                   @ 02392908 000050e3
    ble      sub_02392BDC             @ 0239290C b20000da
    b        loc_02392918             @ 02392910 000000ea
loc_02392914:
    mov      r7, fp                   @ 02392914 0b70a0e1
loc_02392918:
    bl       #0x33ae3cc               @ 02392918 ab6e40eb
    ldrh     r1, [r8, #0x84]          @ 0239291C b418d8e1
    mov      r6, r0                   @ 02392920 0060a0e1
    cmp      r1, #0                   @ 02392924 000051e3
    bne      loc_02392930             @ 02392928 0000001a
    b        loc_02391DD0             @ 0239292C 27fdffea
loc_02392930:
    ldr      r0, [pc, #0x1a0]         @ 02392930 a0019fe5
    strh     r5, [r8, #0x84]          @ 02392934 b458c8e1
    ldrh     sl, [r8, #0x90]          @ 02392938 b0a9d8e1
    bl       #0x33adcc8               @ 0239293C e16c40eb
    mov      r0, r6                   @ 02392940 0600a0e1
    bl       #0x33ae3e0               @ 02392944 a56e40eb
    ldrh     r3, [r8, #0x8c]          @ 02392948 bc38d8e1
    mov      r2, #1                   @ 0239294C 0120a0e3
    cmp      r3, #0                   @ 02392950 000053e3
    beq      loc_02392978             @ 02392954 0700000a
    cmp      r7, #0                   @ 02392958 000057e3
    bne      loc_02392974             @ 0239295C 0400001a
    ldrh     r1, [sb, #0x3e]          @ 02392960 be13d9e1
    add      r0, r8, #0x100           @ 02392964 010c88e2
    ldrh     r0, [r0, #0x88]          @ 02392968 b808d0e1
    tst      r1, r2, lsl r0           @ 0239296C 120011e1
    bne      loc_02392978             @ 02392970 0000001a
loc_02392974:
    mov      r2, #0                   @ 02392974 0020a0e3
loc_02392978:
    cmp      r3, #0                   @ 02392978 000053e3
    strhne   r5, [r8, #0x8c]          @ 0239297C bc58c811
    ldrh     r0, [r8, #0x8e]          @ 02392980 be08d8e1
    cmp      r0, #0                   @ 02392984 000050e3
    beq      loc_023929B0             @ 02392988 0800000a
    mov      r0, #0                   @ 0239298C 0000a0e3
    cmp      r2, #0                   @ 02392990 000052e3
    strh     r0, [r8, #0x8e]          @ 02392994 be08c8e1
    movne    r0, #1                   @ 02392998 0100a013
    lsl      r0, r0, #0x10            @ 0239299C 0008a0e1
    lsr      r1, r0, #0x10            @ 023929A0 2018a0e1
    mov      r0, r7                   @ 023929A4 0700a0e1
    bl       sub_02398378             @ 023929A8 721600eb
    mov      fp, r0                   @ 023929AC 00b0a0e1
loc_023929B0:
    cmp      sl, #0                   @ 023929B0 00005ae3
    beq      sub_02392BDC             @ 023929B4 8800000a
    bl       #0x33b7854               @ 023929B8 a59340eb
    mov      r6, r0                   @ 023929BC 0060a0e1
    mov      r0, #0xe                 @ 023929C0 0e00a0e3
    strh     r0, [r6]                 @ 023929C4 b000c6e1
    cmp      r7, #0                   @ 023929C8 000057e3
    movne    r0, #9                   @ 023929CC 0900a013
    strhne   r0, [r6, #2]             @ 023929D0 b200c611
    bne      loc_023929F4             @ 023929D4 0600001a
    add      r0, r8, #0x100           @ 023929D8 010c88e2
    ldrh     r1, [sb, #0x3e]          @ 023929DC be13d9e1
    ldrh     r0, [r0, #0x88]          @ 023929E0 b808d0e1
    tst      r1, r4, lsl r0           @ 023929E4 140011e1
    movne    r0, #0xf                 @ 023929E8 0f00a013
    strhne   r0, [r6, #2]             @ 023929EC b200c611
    strheq   r5, [r6, #2]             @ 023929F0 b250c601
loc_023929F4:
    mov      r0, #0xd                 @ 023929F4 0d00a0e3
    strh     r0, [r6, #4]             @ 023929F8 b400c6e1
    cmp      r7, #0                   @ 023929FC 000057e3
    str      r5, [r6, #8]             @ 02392A00 085086e5
    bne      loc_02392A50             @ 02392A04 1100001a
    ldrh     r1, [sb, #0x1c]          @ 02392A08 bc11d9e1
    add      r0, sb, #0x28            @ 02392A0C 280089e2
    strh     r1, [r6, #0xc]           @ 02392A10 bc10c6e1
    ldrh     r2, [sb, #0x1e]          @ 02392A14 be21d9e1
    add      r1, r6, #0x10            @ 02392A18 101086e2
    strh     r2, [r6, #0xe]           @ 02392A1C be20c6e1
    mov      r2, #6                   @ 02392A20 0620a0e3
    bl       #0x33ae748               @ 02392A24 476f40eb
    mov      r2, #6                   @ 02392A28 0620a0e3
    add      r0, sb, #0x2e            @ 02392A2C 2e0089e2
    add      r1, r6, #0x16            @ 02392A30 161086e2
    bl       #0x33ae748               @ 02392A34 436f40eb
    ldrh     r0, [sb, #0x3a]          @ 02392A38 ba03d9e1
    strh     r0, [r6, #0x1c]          @ 02392A3C bc01c6e1
    ldrh     r0, [sb, #0x3c]          @ 02392A40 bc03d9e1
    strh     r0, [r6, #0x1e]          @ 02392A44 be01c6e1
    ldrh     r0, [sb, #0x3e]          @ 02392A48 be03d9e1
    strh     r0, [r6, #0x20]          @ 02392A4C b002c6e1
loc_02392A50:
    mov      r0, r6                   @ 02392A50 0600a0e1
    bl       #0x33b7808               @ 02392A54 6b9340eb
    cmp      sl, #0                   @ 02392A58 00005ae3
    beq      sub_02392BDC             @ 02392A5C 5e00000a
    cmp      fp, #1                   @ 02392A60 01005be3
    beq      loc_02392A74             @ 02392A64 0200000a
    ldrh     r0, [r8, #0x5e]          @ 02392A68 be05d8e1
    cmp      r0, #0                   @ 02392A6C 000050e3
    bne      loc_02392AAC             @ 02392A70 0d00001a
loc_02392A74:
    ldrh     r0, [r8, #0x46]          @ 02392A74 b604d8e1
    cmp      r0, #0                   @ 02392A78 000050e3
    beq      loc_02392AA4             @ 02392A7C 0800000a
    ldr      r6, [pc, #0x64]          @ 02392A80 64609fe5
    mov      r0, r6                   @ 02392A84 0600a0e1
    bl       #0x33adcc8               @ 02392A88 8e6c40eb
    str      r5, [sp]                 @ 02392A8C 00508de5
    ldr      r1, [r8, #0x50]          @ 02392A90 501098e5
    ldr      r2, [r8, #0x54]          @ 02392A94 542098e5
    ldr      r3, [pc, #0x58]          @ 02392A98 58309fe5
    mov      r0, r6                   @ 02392A9C 0600a0e1
    b        loc_023928A0             @ 02392AA0 7effffea
loc_02392AA4:
    bl       sub_02392E24             @ 02392AA4 de0000eb
    b        sub_02392BDC             @ 02392AA8 4b0000ea
loc_02392AAC:
    strh     r5, [r8, #0x5e]          @ 02392AAC be55c8e1
    strh     r4, [r8, #0x60]          @ 02392AB0 b046c8e1
    strh     r5, [r8, #0x88]          @ 02392AB4 b858c8e1
    b        sub_02392BDC             @ 02392AB8 470000ea
    .word    0x027F77B4          @ 02392ABC
    .word    0x027F87B4          @ 02392AC0
    .word    0x00000182          @ 02392AC4
    .word    0x027F783C          @ 02392AC8
    .word    0x02FFFF98          @ 02392ACC
    .word    0x00008002          @ 02392AD0
    .word    0x000005E4          @ 02392AD4
    .word    0x0380A43C          @ 02392AD8
    .word    0x000082EA          @ 02392ADC
    .word    0x027E2EA4          @ 02392AE0
    .word    0x00008001          @ 02392AE4
    .word    0x0000FFFF          @ 02392AE8
    .word    0x0380A468          @ 02392AEC
    .word    0x027E2E10          @ 02392AF0
    .word    0x048080F8          @ 02392AF4 | HW: WiFi hardware
    .word    0x027E2F48          @ 02392AF8
loc_02392AFC:
    add      r0, r8, #0x700           @ 02392AFC 070c88e2
    ldrh     r0, [r0, #0xcc]          @ 02392B00 bc0cd0e1
    cmp      r0, #1                   @ 02392B04 010050e3
    ldrheq   r0, [sb, #0x10]          @ 02392B08 b001d901
    cmpeq    r0, #0x20                @ 02392B0C 20005003
    bne      loc_02392B5C             @ 02392B10 1100001a
    bl       #0x33ae3cc               @ 02392B14 2c6e40eb
    mov      r6, r0                   @ 02392B18 0060a0e1
    ldr      r0, [pc, #-0x4c]         @ 02392B1C 4c001fe5
    bl       #0x33adcc8               @ 02392B20 686c40eb
    mov      r0, r6                   @ 02392B24 0600a0e1
    strh     r5, [r8, #0x84]          @ 02392B28 b458c8e1
    bl       #0x33ae3e0               @ 02392B2C 2b6e40eb
    mov      r0, r4                   @ 02392B30 0400a0e1
    mov      r1, r5                   @ 02392B34 0510a0e1
    bl       sub_02398378             @ 02392B38 0e1600eb
    bl       #0x33b7854               @ 02392B3C 449340eb
    mov      r1, #0x80                @ 02392B40 8010a0e3
    strh     r1, [r0]                 @ 02392B44 b010c0e1
    strh     r5, [r0, #2]             @ 02392B48 b250c0e1
    mov      r1, #0x17                @ 02392B4C 1710a0e3
    strh     r1, [r0, #4]             @ 02392B50 b410c0e1
    strh     r4, [r0, #6]             @ 02392B54 b640c0e1
    b        loc_02391C2C             @ 02392B58 33fcffea
loc_02392B5C:
    bl       sub_02391994             @ 02392B5C 8cfbffeb
    movs     r1, r0                   @ 02392B60 0010b0e1
    moveq    r0, #0                   @ 02392B64 0000a003
    beq      loc_02392BAC             @ 02392B68 0f00000a
    mov      r0, #0x25                @ 02392B6C 2500a0e3
    str      r0, [r1]                 @ 02392B70 000081e5
    ldr      r0, [pc, #0x90]          @ 02392B74 90009fe5
    str      r0, [r1, #8]             @ 02392B78 080081e5
    ldrh     r0, [r8]                 @ 02392B7C b000d8e1
    cmp      r0, #9                   @ 02392B80 090050e3
    cmpne    r0, #7                   @ 02392B84 07005013
    ldreq    r0, [pc, #0x80]          @ 02392B88 80009f05
    streq    r0, [r1, #4]             @ 02392B8C 04008105
    beq      loc_02392BA0             @ 02392B90 0200000a
    cmp      r0, #0xa                 @ 02392B94 0a0050e3
    cmpne    r0, #8                   @ 02392B98 08005013
    streq    r4, [r1, #4]             @ 02392B9C 04408105
loc_02392BA0:
    ldr      r0, [pc, #-0xe0]         @ 02392BA0 e0001fe5
    mov      r2, #0                   @ 02392BA4 0020a0e3
    bl       #0x33acb00               @ 02392BA8 d46740eb
loc_02392BAC:
    cmp      r0, #0                   @ 02392BAC 000050e3
    bne      sub_02392BDC             @ 02392BB0 0900001a
    bl       #0x33b7854               @ 02392BB4 269340eb
    mov      r1, #0x80                @ 02392BB8 8010a0e3
    strh     r1, [r0]                 @ 02392BBC b010c0e1
    mov      r1, #8                   @ 02392BC0 0810a0e3
    strh     r1, [r0, #2]             @ 02392BC4 b210c0e1
    mov      r1, #0x16                @ 02392BC8 1610a0e3
    strh     r1, [r0, #4]             @ 02392BCC b410c0e1
    mov      r1, #0x25                @ 02392BD0 2510a0e3
    strh     r1, [r0, #6]             @ 02392BD4 b610c0e1
loc_02392BD8:
    bl       #0x33b7808               @ 02392BD8 0a9340eb

@ ======================================================================
@ sub_02392BDC  [arm]  addr=0x02392BDC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02392C14
@   - Called from 2 known site(s)
@ ======================================================================
sub_02392BDC:
    .arm
    mov      r0, sb                   @ 02392BDC 0900a0e1
    bl       sub_02392C14             @ 02392BE0 0b0000eb
    b        loc_02391B28             @ 02392BE4 cffbffea
loc_02392BE8:
    ldr      r0, [pc, #-0x134]        @ 02392BE8 34011fe5
    mov      r1, sb                   @ 02392BEC 0910a0e1
    add      r0, r0, #0x58            @ 02392BF0 580080e2
    mov      r2, #1                   @ 02392BF4 0120a0e3
    bl       #0x33acb00               @ 02392BF8 c06740eb
    b        loc_02391B28             @ 02392BFC c9fbffea
loc_02392C00:
    add      sp, sp, #0x44            @ 02392C00 44d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02392C04 f04fbde8
    bx       lr                       @ 02392C08 1eff2fe1
    .word    0x00008003          @ 02392C0C
    .word    0x00007FFE          @ 02392C10

@ ======================================================================
@ sub_02392C14  [arm]  addr=0x02392C14 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02392C14:
    .arm
    push     {r3, r4, r5, lr}         @ 02392C14 38402de9
    mov      r5, r0                   @ 02392C18 0050a0e1
    bl       #0x33ae3cc               @ 02392C1C ea6d40eb
    ldr      r1, [pc, #0x20]          @ 02392C20 20109fe5
    mov      r4, r0                   @ 02392C24 0040a0e1
    ldr      r0, [r1, #0x544]         @ 02392C28 440591e5
    ldr      r1, [r1, #0x548]         @ 02392C2C 481591e5
    mov      r2, r5                   @ 02392C30 0520a0e1
    bl       #0x33ad2dc               @ 02392C34 a86940eb
    mov      r0, r4                   @ 02392C38 0400a0e1
    bl       #0x33ae3e0               @ 02392C3C e76d40eb
    pop      {r3, r4, r5, lr}         @ 02392C40 3840bde8
    bx       lr                       @ 02392C44 1eff2fe1
    .word    0x027F87B4          @ 02392C48

@ ======================================================================
@ sub_02392C4C  [arm]  addr=0x02392C4C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02392C4C:
    .arm
    tst      r0, #2                   @ 02392C4C 020010e3
    asr      r0, r0, #2               @ 02392C50 4001a0e1
    addeq    r0, r0, #0x19            @ 02392C54 19008002
    and      r0, r0, #0xff            @ 02392C58 ff0000e2
    bx       lr                       @ 02392C5C 1eff2fe1

@ ======================================================================
@ sub_02392C60  [arm]  addr=0x02392C60 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391994
@   - Called from 2 known site(s)
@ ======================================================================
sub_02392C60:
    .arm
    push     {r4, lr}                 @ 02392C60 10402de9
    ldr      r0, [pc, #0x6c]          @ 02392C64 6c009fe5
    ldr      r4, [r0, #0x550]         @ 02392C68 504590e5
    bl       sub_02391994             @ 02392C6C 48fbffeb
    movs     r1, r0                   @ 02392C70 0010b0e1
    moveq    r0, #0                   @ 02392C74 0000a003
    beq      loc_02392C98             @ 02392C78 0600000a
    mov      r0, #0x2d                @ 02392C7C 2d00a0e3
    str      r0, [r1]                 @ 02392C80 000081e5
    ldrh     r3, [r4, #0x68]          @ 02392C84 b836d4e1
    ldr      r0, [pc, #0x4c]          @ 02392C88 4c009fe5
    mov      r2, #0                   @ 02392C8C 0020a0e3
    str      r3, [r1, #4]             @ 02392C90 043081e5
    bl       #0x33acb00               @ 02392C94 996740eb
loc_02392C98:
    cmp      r0, #0                   @ 02392C98 000050e3
    movne    r0, #1                   @ 02392C9C 0100a013
    strhne   r0, [r4, #0x66]          @ 02392CA0 b606c411
    bne      loc_02392CD0             @ 02392CA4 0900001a
    bl       #0x33b7854               @ 02392CA8 e99240eb
    mov      r1, #0x80                @ 02392CAC 8010a0e3
    strh     r1, [r0]                 @ 02392CB0 b010c0e1
    mov      r1, #8                   @ 02392CB4 0810a0e3
    strh     r1, [r0, #2]             @ 02392CB8 b210c0e1
    mov      r1, #0x16                @ 02392CBC 1610a0e3
    strh     r1, [r0, #4]             @ 02392CC0 b410c0e1
    mov      r1, #0x2d                @ 02392CC4 2d10a0e3
    strh     r1, [r0, #6]             @ 02392CC8 b610c0e1
    bl       #0x33b7808               @ 02392CCC cd9240eb
loc_02392CD0:
    pop      {r4, lr}                 @ 02392CD0 1040bde8
    bx       lr                       @ 02392CD4 1eff2fe1
    .word    0x027F87B4          @ 02392CD8
    .word    0x027F783C          @ 02392CDC
    .word    0xE59FC008          @ 02392CE0
    .word    0xE1A00800          @ 02392CE4
    .word    0xE1A00820          @ 02392CE8
    .word    0xE12FFF1C          @ 02392CEC
    .word    0x027E2E24          @ 02392CF0

@ ======================================================================
@ sub_02392CF4  [arm]  addr=0x02392CF4 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391994
@   - Called from 1 known site(s)
@ ======================================================================
sub_02392CF4:
    .arm
    push     {r3, r4, r5, lr}         @ 02392CF4 38402de9
    mov      r5, r0                   @ 02392CF8 0050a0e1
    bl       sub_02391994             @ 02392CFC 24fbffeb
    movs     r1, r0                   @ 02392D00 0010b0e1
    ldr      r4, [pc, #0x64]          @ 02392D04 64409fe5
    moveq    r0, #0                   @ 02392D08 0000a003
    beq      loc_02392D28             @ 02392D0C 0500000a
    mov      r0, #0x2b                @ 02392D10 2b00a0e3
    str      r0, [r1]                 @ 02392D14 000081e5
    add      r0, r4, #0x88            @ 02392D18 880084e2
    mov      r2, #0                   @ 02392D1C 0020a0e3
    str      r5, [r1, #4]             @ 02392D20 045081e5
    bl       #0x33acb00               @ 02392D24 756740eb
loc_02392D28:
    cmp      r0, #0                   @ 02392D28 000050e3
    bne      loc_02392D68             @ 02392D2C 0d00001a
    add      r0, r4, #0x1000          @ 02392D30 010a84e2
    ldr      r0, [r0, #0x54c]         @ 02392D34 4c0590e5
    cmp      r0, #0                   @ 02392D38 000050e3
    beq      loc_02392D68             @ 02392D3C 0900000a
    bl       #0x33b7854               @ 02392D40 c39240eb
    mov      r1, #0x80                @ 02392D44 8010a0e3
    strh     r1, [r0]                 @ 02392D48 b010c0e1
    mov      r1, #8                   @ 02392D4C 0810a0e3
    strh     r1, [r0, #2]             @ 02392D50 b210c0e1
    mov      r1, #0x16                @ 02392D54 1610a0e3
    strh     r1, [r0, #4]             @ 02392D58 b410c0e1
    mov      r1, #0x2b                @ 02392D5C 2b10a0e3
    strh     r1, [r0, #6]             @ 02392D60 b610c0e1
    bl       #0x33b7808               @ 02392D64 a79240eb
loc_02392D68:
    pop      {r3, r4, r5, lr}         @ 02392D68 3840bde8
    bx       lr                       @ 02392D6C 1eff2fe1
    .word    0x027F77B4          @ 02392D70

@ ======================================================================
@ sub_02392D74  [arm]  addr=0x02392D74 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02392C14
@   - Called from 0 known site(s)
@ ======================================================================
sub_02392D74:
    .arm
    push     {r3, r4, r5, lr}         @ 02392D74 38402de9
    ldr      r1, [pc, #0x8c]          @ 02392D78 8c109fe5
    mov      r2, #0x40                @ 02392D7C 4020a0e3
    ldr      r0, [r1, #0x544]         @ 02392D80 440591e5
    ldr      r1, [r1, #0x548]         @ 02392D84 481591e5
    ldr      r4, [pc, #0x80]          @ 02392D88 80409fe5
    bl       #0x33ad1c8               @ 02392D8C 0d6940eb
    movs     r5, r0                   @ 02392D90 0050b0e1
    moveq    r0, #0                   @ 02392D94 0000a003
    beq      loc_02392DB8             @ 02392D98 0600000a
    ldr      r0, [pc, #0x70]          @ 02392D9C 70009fe5
    mov      r1, r5                   @ 02392DA0 0510a0e1
    strh     r0, [r5, #0xc]           @ 02392DA4 bc00c5e1
    mov      r2, #0                   @ 02392DA8 0020a0e3
    add      r0, r4, #0x28            @ 02392DAC 280084e2
    strh     r2, [r5, #0xe]           @ 02392DB0 be20c5e1
    bl       #0x33acb00               @ 02392DB4 516740eb
loc_02392DB8:
    cmp      r0, #0                   @ 02392DB8 000050e3
    bne      loc_02392E04             @ 02392DBC 1000001a
    cmp      r5, #0                   @ 02392DC0 000055e3
    beq      loc_02392DD0             @ 02392DC4 0100000a
    mov      r0, r5                   @ 02392DC8 0500a0e1
    bl       sub_02392C14             @ 02392DCC 90ffffeb
loc_02392DD0:
    add      r0, r4, #0x1000          @ 02392DD0 010a84e2
    ldr      r0, [r0, #0x54c]         @ 02392DD4 4c0590e5
    cmp      r0, #0                   @ 02392DD8 000050e3
    beq      loc_02392E04             @ 02392DDC 0800000a
    bl       #0x33b7854               @ 02392DE0 9b9240eb
    mov      r2, #0x80                @ 02392DE4 8020a0e3
    strh     r2, [r0]                 @ 02392DE8 b020c0e1
    mov      r1, #8                   @ 02392DEC 0810a0e3
    strh     r1, [r0, #2]             @ 02392DF0 b210c0e1
    mov      r1, #0x16                @ 02392DF4 1610a0e3
    strh     r1, [r0, #4]             @ 02392DF8 b410c0e1
    strh     r2, [r0, #6]             @ 02392DFC b620c0e1
    bl       #0x33b7808               @ 02392E00 809240eb
loc_02392E04:
    pop      {r3, r4, r5, lr}         @ 02392E04 3840bde8
    bx       lr                       @ 02392E08 1eff2fe1
    .word    0x027F87B4          @ 02392E0C
    .word    0x027F77B4          @ 02392E10
    .word    0x00000185          @ 02392E14
    .word    0xE59FC000          @ 02392E18
    .word    0xE12FFF1C          @ 02392E1C
    .word    0x027E2F54          @ 02392E20

@ ======================================================================
@ sub_02392E24  [arm]  addr=0x02392E24 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391994
@   - Called from 1 known site(s)
@ ======================================================================
sub_02392E24:
    .arm
    push     {r4, lr}                 @ 02392E24 10402de9
    bl       sub_02391994             @ 02392E28 d9faffeb
    ldr      r2, [pc, #0x78]          @ 02392E2C 78209fe5
    movs     r1, r0                   @ 02392E30 0010b0e1
    ldr      r0, [r2, #0x550]         @ 02392E34 500592e5
    mov      r2, #0                   @ 02392E38 0020a0e3
    strh     r2, [r0, #0x5e]          @ 02392E3C be25c0e1
    strh     r2, [r0, #0x60]          @ 02392E40 b026c0e1
    ldr      r4, [pc, #0x64]          @ 02392E44 64409fe5
    strh     r2, [r0, #0x88]          @ 02392E48 b828c0e1
    beq      loc_02392E64             @ 02392E4C 0400000a
    mov      r3, #0x2c                @ 02392E50 2c30a0e3
    add      r0, r4, #0x88            @ 02392E54 880084e2
    str      r3, [r1]                 @ 02392E58 003081e5
    bl       #0x33acb00               @ 02392E5C 276740eb
    mov      r2, r0                   @ 02392E60 0020a0e1
loc_02392E64:
    cmp      r2, #0                   @ 02392E64 000052e3
    bne      loc_02392EA4             @ 02392E68 0d00001a
    add      r0, r4, #0x1000          @ 02392E6C 010a84e2
    ldr      r0, [r0, #0x54c]         @ 02392E70 4c0590e5
    cmp      r0, #0                   @ 02392E74 000050e3
    beq      loc_02392EA4             @ 02392E78 0900000a
    bl       #0x33b7854               @ 02392E7C 749240eb
    mov      r1, #0x80                @ 02392E80 8010a0e3
    strh     r1, [r0]                 @ 02392E84 b010c0e1
    mov      r1, #8                   @ 02392E88 0810a0e3
    strh     r1, [r0, #2]             @ 02392E8C b210c0e1
    mov      r1, #0x16                @ 02392E90 1610a0e3
    strh     r1, [r0, #4]             @ 02392E94 b410c0e1
    mov      r1, #0x2c                @ 02392E98 2c10a0e3
    strh     r1, [r0, #6]             @ 02392E9C b610c0e1
    bl       #0x33b7808               @ 02392EA0 589240eb
loc_02392EA4:
    pop      {r4, lr}                 @ 02392EA4 1040bde8
    bx       lr                       @ 02392EA8 1eff2fe1
    .word    0x027F87B4          @ 02392EAC
    .word    0x027F77B4          @ 02392EB0

@ ======================================================================
@ sub_02392EB4  [arm]  addr=0x02392EB4 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02392EB4:
    .arm
    push     {r3, lr}                 @ 02392EB4 08402de9
    ldr      r0, [pc, #0x10]          @ 02392EB8 10009fe5
    bl       #0x33adab4               @ 02392EBC fc6a40eb
    ldr      r0, [pc, #0xc]           @ 02392EC0 0c009fe5
    bl       #0x33adab4               @ 02392EC4 fa6a40eb
    pop      {r3, lr}                 @ 02392EC8 0840bde8
    bx       lr                       @ 02392ECC 1eff2fe1
    .word    0x0380A468          @ 02392ED0
    .word    0x0380A43C          @ 02392ED4

@ ======================================================================
@ memcpy_02392ED8  [arm]  addr=0x02392ED8 size=0xA4  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memcpy_02392ED8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02392ED8 f84f2de9
    ldr      r0, [pc, #0x84]          @ 02392EDC 84009fe5
    ldr      r8, [pc, #0x84]          @ 02392EE0 84809fe5
    ldr      sb, [r0, #0x550]         @ 02392EE4 509590e5
    ldr      r6, [pc, #0x80]          @ 02392EE8 80609fe5
    ldr      r4, [pc, #0x80]          @ 02392EEC 80409fe5
    add      fp, sp, #0               @ 02392EF0 00b08de2
    mov      r7, #1                   @ 02392EF4 0170a0e3
    mov      r5, #0                   @ 02392EF8 0050a0e3
loc_02392EFC:
    mov      r1, fp                   @ 02392EFC 0b10a0e1
    mov      r2, #1                   @ 02392F00 0120a0e3
    add      r0, r8, #0x88            @ 02392F04 880088e2
    bl       #0x33acb8c               @ 02392F08 1f6740eb
    ldr      r0, [sp]                 @ 02392F0C 00009de5
    cmp      r0, #0                   @ 02392F10 000050e3
    bne      loc_02392F20             @ 02392F14 0100001a
    bl       #0x33ac59c               @ 02392F18 9f6540eb
    b        loc_02392F60             @ 02392F1C 0f0000ea
loc_02392F20:
    ldrh     sl, [r0]                 @ 02392F20 b0a0d0e1
    tst      sl, #0x8000              @ 02392F24 02091ae3
    andne    sl, sl, r4               @ 02392F28 04a00a10
    cmp      sl, #0x2e                @ 02392F2C 2e005ae3
    bhs      loc_02392F50             @ 02392F30 0600002a
    str      r7, [sb, #4]             @ 02392F34 047089e5
    strh     sl, [sb, #2]             @ 02392F38 b2a0c9e1
    ldr      r0, [sp]                 @ 02392F3C 00009de5
    ldr      r1, [r6, sl, lsl #2]     @ 02392F40 0a1196e7
    mov      lr, pc                   @ 02392F44 0fe0a0e1
    bx       r1                       @ 02392F48 11ff2fe1
    .word    0xE5895004          @ 02392F4C
loc_02392F50:
    ldr      r0, [sp]                 @ 02392F50 00009de5
    orr      r1, sl, #0x8000          @ 02392F54 02198ae3
    strh     r1, [r0]                 @ 02392F58 b010c0e1
    b        loc_02392EFC             @ 02392F5C e6ffffea
loc_02392F60:
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02392F60 f84fbde8
    bx       lr                       @ 02392F64 1eff2fe1
    .word    0x027F87B4          @ 02392F68
    .word    0x027F77B4          @ 02392F6C
    .word    0x027F5D84          @ 02392F70
    .word    0x00007FFF          @ 02392F74
    .word    0xE12FFF1E          @ 02392F78

@ ======================================================================
@ sub_02392F7C  [arm]  addr=0x02392F7C size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 3 known site(s)
@ ======================================================================
sub_02392F7C:
    .arm
    push     {r4, lr}                 @ 02392F7C 10402de9
    mov      r3, #0                   @ 02392F80 0030a0e3
    mov      r2, #1                   @ 02392F84 0120a0e3
    strh     r3, [r0]                 @ 02392F88 b030c0e1
    strh     r3, [r0, #2]             @ 02392F8C b230c0e1
    strh     r3, [r0, #4]             @ 02392F90 b430c0e1
    strh     r3, [r0, #6]             @ 02392F94 b630c0e1
    strh     r3, [r0, #8]             @ 02392F98 b830c0e1
    strh     r3, [r0, #0xa]           @ 02392F9C ba30c0e1
    strh     r3, [r0, #0xc]           @ 02392FA0 bc30c0e1
    strh     r2, [r0, #0xe]           @ 02392FA4 be20c0e1
    strh     r1, [r0, #0x10]          @ 02392FA8 b011c0e1
    add      r4, r0, r2, lsl #1       @ 02392FAC 824080e0
    strh     r3, [r4, #0x10]          @ 02392FB0 b031c4e1
    strh     r2, [r4, #0x12]          @ 02392FB4 b221c4e1
    bl       sub_02391478             @ 02392FB8 2ef9ffeb
    add      r0, r4, #0x10            @ 02392FBC 100084e2
    pop      {r4, lr}                 @ 02392FC0 1040bde8
    bx       lr                       @ 02392FC4 1eff2fe1

@ ======================================================================
@ sub_02392FC8  [arm]  addr=0x02392FC8 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 6 known site(s)
@ ======================================================================
sub_02392FC8:
    .arm
    push     {r4, lr}                 @ 02392FC8 10402de9
    mov      lr, #0                   @ 02392FCC 00e0a0e3
    mov      ip, #1                   @ 02392FD0 01c0a0e3
    mov      r4, #3                   @ 02392FD4 0340a0e3
    strh     r4, [r0, #0xe]           @ 02392FD8 be40c0e1
    strh     lr, [r0]                 @ 02392FDC b0e0c0e1
    strh     lr, [r0, #2]             @ 02392FE0 b2e0c0e1
    strh     lr, [r0, #4]             @ 02392FE4 b4e0c0e1
    strh     lr, [r0, #6]             @ 02392FE8 b6e0c0e1
    strh     lr, [r0, #8]             @ 02392FEC b8e0c0e1
    strh     lr, [r0, #0xa]           @ 02392FF0 bae0c0e1
    strh     ip, [r0, #0xc]           @ 02392FF4 bcc0c0e1
    strh     r1, [r0, #0x10]          @ 02392FF8 b011c0e1
    strh     r2, [r0, #0x12]          @ 02392FFC b221c0e1
    strh     r3, [r0, #0x14]          @ 02393000 b431c0e1
    add      r4, r0, r4, lsl #1       @ 02393004 844080e0
    strh     ip, [r4, #0x10]          @ 02393008 b0c1c4e1
    strh     ip, [r4, #0x12]          @ 0239300C b2c1c4e1
    bl       sub_02391478             @ 02393010 18f9ffeb
    add      r0, r4, #0x10            @ 02393014 100084e2
    pop      {r4, lr}                 @ 02393018 1040bde8
    bx       lr                       @ 0239301C 1eff2fe1

@ ======================================================================
@ sub_02393020  [arm]  addr=0x02393020 size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 2 known site(s)
@ ======================================================================
sub_02393020:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02393020 f8402de9
    mov      r5, r0                   @ 02393024 0050a0e1
    mov      r6, #0                   @ 02393028 0060a0e3
    mov      r4, r1                   @ 0239302C 0140a0e1
    mov      r0, r2                   @ 02393030 0200a0e1
    mov      lr, #2                   @ 02393034 02e0a0e3
    mov      ip, #0x1f                @ 02393038 1fc0a0e3
    add      r1, r5, #0x10            @ 0239303C 101085e2
    mov      r2, #6                   @ 02393040 0620a0e3
    mov      r7, r3                   @ 02393044 0370a0e1
    strh     r6, [r5]                 @ 02393048 b060c5e1
    strh     r6, [r5, #2]             @ 0239304C b260c5e1
    strh     r6, [r5, #4]             @ 02393050 b460c5e1
    strh     r6, [r5, #6]             @ 02393054 b660c5e1
    strh     r6, [r5, #8]             @ 02393058 b860c5e1
    strh     r6, [r5, #0xa]           @ 0239305C ba60c5e1
    strh     lr, [r5, #0xc]           @ 02393060 bce0c5e1
    strh     ip, [r5, #0xe]           @ 02393064 bec0c5e1
    bl       #0x33ae620               @ 02393068 6c6d40eb
    ldr      r0, [sp, #0x18]          @ 0239306C 18009de5
    add      r1, r5, #0x18            @ 02393070 181085e2
    mov      r2, #0x20                @ 02393074 2020a0e3
    strh     r7, [r5, #0x16]          @ 02393078 b671c5e1
    bl       #0x33ae620               @ 0239307C 676d40eb
    ldrh     r1, [sp, #0x1c]          @ 02393080 bc11dde1
    ldr      r0, [sp, #0x20]          @ 02393084 20009de5
    strh     r1, [r5, #0x38]          @ 02393088 b813c5e1
    add      r1, r5, #0x3a            @ 0239308C 3a1085e2
    mov      r2, #0x10                @ 02393090 1020a0e3
    bl       #0x33ae620               @ 02393094 616d40eb
    ldrh     r0, [sp, #0x24]          @ 02393098 b402dde1
    strh     r6, [r5, #0x4c]          @ 0239309C bc64c5e1
    ldrh     r2, [r5, #0xe]           @ 023930A0 be20d5e1
    strh     r0, [r5, #0x4a]          @ 023930A4 ba04c5e1
    lsr      r0, r4, #1               @ 023930A8 a400a0e1
    ldrh     r1, [r5, #0xc]           @ 023930AC bc10d5e1
    add      r4, r5, r2, lsl #1       @ 023930B0 824085e0
    strh     r1, [r4, #0x10]          @ 023930B4 b011c4e1
    sub      r1, r0, #0x2c            @ 023930B8 2c1040e2
    mov      r0, r5                   @ 023930BC 0500a0e1
    strh     r1, [r4, #0x12]          @ 023930C0 b211c4e1
    bl       sub_02391478             @ 023930C4 ebf8ffeb
    add      r0, r4, #0x10            @ 023930C8 100084e2
    pop      {r3, r4, r5, r6, r7, lr} @ 023930CC f840bde8
    bx       lr                       @ 023930D0 1eff2fe1

@ ======================================================================
@ sub_023930D4  [arm]  addr=0x023930D4 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 1 known site(s)
@ ======================================================================
sub_023930D4:
    .arm
    push     {r3, r4, r5, lr}         @ 023930D4 38402de9
    mov      r4, r0                   @ 023930D8 0040a0e1
    mov      r3, #0x22                @ 023930DC 2230a0e3
    mov      ip, #0                   @ 023930E0 00c0a0e3
    mov      r5, #3                   @ 023930E4 0350a0e3
    mov      r0, r2                   @ 023930E8 0200a0e1
    strh     r1, [r4, #0x10]          @ 023930EC b011c4e1
    strh     r3, [r4, #0xe]           @ 023930F0 be30c4e1
    strh     r5, [r4, #0xc]           @ 023930F4 bc50c4e1
    add      r1, r4, #0x14            @ 023930F8 141084e2
    mov      r2, #0x44                @ 023930FC 4420a0e3
    strh     ip, [r4]                 @ 02393100 b0c0c4e1
    strh     ip, [r4, #2]             @ 02393104 b2c0c4e1
    strh     ip, [r4, #4]             @ 02393108 b4c0c4e1
    strh     ip, [r4, #6]             @ 0239310C b6c0c4e1
    strh     ip, [r4, #8]             @ 02393110 b8c0c4e1
    strh     ip, [r4, #0xa]           @ 02393114 bac0c4e1
    strh     ip, [r4, #0x12]          @ 02393118 b2c1c4e1
    bl       #0x33ae620               @ 0239311C 3f6d40eb
    ldrh     r1, [r4, #0xe]           @ 02393120 be10d4e1
    ldrh     r0, [r4, #0xc]           @ 02393124 bc00d4e1
    add      r5, r4, r1, lsl #1       @ 02393128 815084e0
    strh     r0, [r5, #0x10]          @ 0239312C b001c5e1
    mov      r1, #5                   @ 02393130 0510a0e3
    mov      r0, r4                   @ 02393134 0400a0e1
    strh     r1, [r5, #0x12]          @ 02393138 b211c5e1
    bl       sub_02391478             @ 0239313C cdf8ffeb
    add      r0, r5, #0x10            @ 02393140 100085e2
    pop      {r3, r4, r5, lr}         @ 02393144 3840bde8
    bx       lr                       @ 02393148 1eff2fe1

@ ======================================================================
@ sub_0239314C  [arm]  addr=0x0239314C size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239314C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239314C f8402de9
    mov      r5, r0                   @ 02393150 0050a0e1
    mov      r4, #5                   @ 02393154 0540a0e3
    mov      lr, #0                   @ 02393158 00e0a0e3
    mov      ip, #4                   @ 0239315C 04c0a0e3
    mov      r0, r1                   @ 02393160 0100a0e1
    strh     r4, [r5, #0xe]           @ 02393164 be40c5e1
    mov      r6, #6                   @ 02393168 0660a0e3
    mov      r4, r2                   @ 0239316C 0240a0e1
    mov      r2, r6                   @ 02393170 0620a0e1
    strh     ip, [r5, #0xc]           @ 02393174 bcc0c5e1
    add      r1, r5, #0x10            @ 02393178 101085e2
    mov      r7, r3                   @ 0239317C 0370a0e1
    strh     lr, [r5]                 @ 02393180 b0e0c5e1
    strh     lr, [r5, #2]             @ 02393184 b2e0c5e1
    strh     lr, [r5, #4]             @ 02393188 b4e0c5e1
    strh     lr, [r5, #6]             @ 0239318C b6e0c5e1
    strh     lr, [r5, #8]             @ 02393190 b8e0c5e1
    strh     lr, [r5, #0xa]           @ 02393194 bae0c5e1
    bl       #0x33ae620               @ 02393198 206d40eb
    ldrh     r1, [r5, #0xe]           @ 0239319C be10d5e1
    ldrh     r0, [r5, #0xc]           @ 023931A0 bc00d5e1
    strh     r4, [r5, #0x16]          @ 023931A4 b641c5e1
    strh     r7, [r5, #0x18]          @ 023931A8 b871c5e1
    add      r4, r5, r1, lsl #1       @ 023931AC 814085e0
    strh     r0, [r4, #0x10]          @ 023931B0 b001c4e1
    mov      r0, r5                   @ 023931B4 0500a0e1
    strh     r6, [r4, #0x12]          @ 023931B8 b261c4e1
    bl       sub_02391478             @ 023931BC adf8ffeb
    add      r0, r4, #0x10            @ 023931C0 100084e2
    pop      {r3, r4, r5, r6, r7, lr} @ 023931C4 f840bde8
    bx       lr                       @ 023931C8 1eff2fe1

@ ======================================================================
@ sub_023931CC  [arm]  addr=0x023931CC size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 5 known site(s)
@ ======================================================================
sub_023931CC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023931CC f8402de9
    mov      r4, r0                   @ 023931D0 0040a0e1
    mov      r6, #4                   @ 023931D4 0460a0e3
    mov      r5, #0                   @ 023931D8 0050a0e3
    mov      r3, #5                   @ 023931DC 0530a0e3
    mov      r7, r2                   @ 023931E0 0270a0e1
    mov      r0, r1                   @ 023931E4 0100a0e1
    strh     r6, [r4, #0xe]           @ 023931E8 be60c4e1
    strh     r3, [r4, #0xc]           @ 023931EC bc30c4e1
    add      r1, r4, #0x10            @ 023931F0 101084e2
    mov      r2, #6                   @ 023931F4 0620a0e3
    strh     r5, [r4]                 @ 023931F8 b050c4e1
    strh     r5, [r4, #2]             @ 023931FC b250c4e1
    strh     r5, [r4, #4]             @ 02393200 b450c4e1
    strh     r5, [r4, #6]             @ 02393204 b650c4e1
    strh     r5, [r4, #8]             @ 02393208 b850c4e1
    strh     r5, [r4, #0xa]           @ 0239320C ba50c4e1
    bl       #0x33ae620               @ 02393210 026d40eb
    ldrh     r1, [r4, #0xe]           @ 02393214 be10d4e1
    ldrh     r0, [r4, #0xc]           @ 02393218 bc00d4e1
    strh     r7, [r4, #0x16]          @ 0239321C b671c4e1
    add      r5, r4, r1, lsl #1       @ 02393220 815084e0
    strh     r0, [r5, #0x10]          @ 02393224 b001c5e1
    mov      r0, r4                   @ 02393228 0400a0e1
    strh     r6, [r5, #0x12]          @ 0239322C b261c5e1
    bl       sub_02391478             @ 02393230 90f8ffeb
    add      r0, r5, #0x10            @ 02393234 100085e2
    pop      {r3, r4, r5, r6, r7, lr} @ 02393238 f840bde8
    bx       lr                       @ 0239323C 1eff2fe1

@ ======================================================================
@ sub_02393240  [arm]  addr=0x02393240 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 1 known site(s)
@ ======================================================================
sub_02393240:
    .arm
    push     {r4, r5, r6, lr}         @ 02393240 70402de9
    mov      r4, r0                   @ 02393244 0040a0e1
    mov      r5, #5                   @ 02393248 0550a0e3
    mov      ip, #0                   @ 0239324C 00c0a0e3
    mov      r6, r2                   @ 02393250 0260a0e1
    mov      r2, #6                   @ 02393254 0620a0e3
    mov      r0, r1                   @ 02393258 0100a0e1
    strh     r5, [r4, #0xe]           @ 0239325C be50c4e1
    strh     r2, [r4, #0xc]           @ 02393260 bc20c4e1
    add      r1, r4, #0x10            @ 02393264 101084e2
    mov      r5, r3                   @ 02393268 0350a0e1
    strh     ip, [r4]                 @ 0239326C b0c0c4e1
    strh     ip, [r4, #2]             @ 02393270 b2c0c4e1
    strh     ip, [r4, #4]             @ 02393274 b4c0c4e1
    strh     ip, [r4, #6]             @ 02393278 b6c0c4e1
    strh     ip, [r4, #8]             @ 0239327C b8c0c4e1
    strh     ip, [r4, #0xa]           @ 02393280 bac0c4e1
    bl       #0x33ae620               @ 02393284 e56c40eb
    ldrh     r1, [r4, #0xe]           @ 02393288 be10d4e1
    ldrh     r0, [r4, #0xc]           @ 0239328C bc00d4e1
    strh     r6, [r4, #0x16]          @ 02393290 b661c4e1
    strh     r5, [r4, #0x18]          @ 02393294 b851c4e1
    add      r5, r4, r1, lsl #1       @ 02393298 815084e0
    strh     r0, [r5, #0x10]          @ 0239329C b001c5e1
    mov      r1, #3                   @ 023932A0 0310a0e3
    mov      r0, r4                   @ 023932A4 0400a0e1
    strh     r1, [r5, #0x12]          @ 023932A8 b211c5e1
    bl       sub_02391478             @ 023932AC 71f8ffeb
    add      r0, r5, #0x10            @ 023932B0 100085e2
    pop      {r4, r5, r6, lr}         @ 023932B4 7040bde8
    bx       lr                       @ 023932B8 1eff2fe1

@ ======================================================================
@ sub_023932BC  [arm]  addr=0x023932BC size=0xC0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 1 known site(s)
@ ======================================================================
sub_023932BC:
    .arm
    push     {r4, r5, r6, lr}         @ 023932BC 70402de9
    ldrh     r4, [sp, #0x20]          @ 023932C0 b042dde1
    mov      r5, r0                   @ 023932C4 0050a0e1
    add      r0, r4, #1               @ 023932C8 010084e2
    add      r0, r0, r0, lsr #31      @ 023932CC a00f80e0
    asr      r4, r0, #1               @ 023932D0 c040a0e1
    mov      lr, #0                   @ 023932D4 00e0a0e3
    mov      r0, r2                   @ 023932D8 0200a0e1
    strh     r1, [r5, #0x10]          @ 023932DC b011c5e1
    add      r6, r4, #0x17            @ 023932E0 176084e2
    mov      ip, #9                   @ 023932E4 09c0a0e3
    add      r1, r5, #0x12            @ 023932E8 121085e2
    mov      r2, #0x20                @ 023932EC 2020a0e3
    mov      r4, r3                   @ 023932F0 0340a0e1
    strh     lr, [r5]                 @ 023932F4 b0e0c5e1
    strh     lr, [r5, #2]             @ 023932F8 b2e0c5e1
    strh     lr, [r5, #4]             @ 023932FC b4e0c5e1
    strh     lr, [r5, #6]             @ 02393300 b6e0c5e1
    strh     lr, [r5, #8]             @ 02393304 b8e0c5e1
    strh     lr, [r5, #0xa]           @ 02393308 bae0c5e1
    strh     ip, [r5, #0xc]           @ 0239330C bcc0c5e1
    strh     r6, [r5, #0xe]           @ 02393310 be60c5e1
    bl       #0x33ae620               @ 02393314 c16c40eb
    ldrh     r6, [sp, #0x10]          @ 02393318 b061dde1
    ldrh     lr, [sp, #0x14]          @ 0239331C b4e1dde1
    ldrh     ip, [sp, #0x18]          @ 02393320 b8c1dde1
    ldrh     r3, [sp, #0x1c]          @ 02393324 bc31dde1
    ldrh     r2, [sp, #0x20]          @ 02393328 b022dde1
    ldr      r0, [sp, #0x24]          @ 0239332C 24009de5
    strh     r4, [r5, #0x32]          @ 02393330 b243c5e1
    add      r1, r5, #0x3e            @ 02393334 3e1085e2
    strh     r6, [r5, #0x34]          @ 02393338 b463c5e1
    strh     lr, [r5, #0x36]          @ 0239333C b6e3c5e1
    strh     ip, [r5, #0x38]          @ 02393340 b8c3c5e1
    strh     r3, [r5, #0x3a]          @ 02393344 ba33c5e1
    strh     r2, [r5, #0x3c]          @ 02393348 bc23c5e1
    bl       #0x33ae620               @ 0239334C b36c40eb
    ldrh     r1, [r5, #0xe]           @ 02393350 be10d5e1
    ldrh     r0, [r5, #0xc]           @ 02393354 bc00d5e1
    add      r4, r5, r1, lsl #1       @ 02393358 814085e0
    strh     r0, [r4, #0x10]          @ 0239335C b001c4e1
    mov      r1, #1                   @ 02393360 0110a0e3
    mov      r0, r5                   @ 02393364 0500a0e1
    strh     r1, [r4, #0x12]          @ 02393368 b211c4e1
    bl       sub_02391478             @ 0239336C 41f8ffeb
    add      r0, r4, #0x10            @ 02393370 100084e2
    pop      {r4, r5, r6, lr}         @ 02393374 7040bde8
    bx       lr                       @ 02393378 1eff2fe1

@ ======================================================================
@ sub_0239337C  [arm]  addr=0x0239337C size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239337C:
    .arm
    push     {r3, r4, r5, lr}         @ 0239337C 38402de9
    mov      r4, r0                   @ 02393380 0040a0e1
    mov      r5, #0xc                 @ 02393384 0c50a0e3
    mov      ip, #0xa                 @ 02393388 0ac0a0e3
    mov      lr, #0                   @ 0239338C 00e0a0e3
    strh     r1, [r4, #0x12]          @ 02393390 b211c4e1
    strh     r2, [r4, #0x14]          @ 02393394 b421c4e1
    ldr      r0, [sp, #0x10]          @ 02393398 10009de5
    strh     r5, [r4, #0xe]           @ 0239339C be50c4e1
    strh     ip, [r4, #0xc]           @ 023933A0 bcc0c4e1
    add      r1, r4, #0x18            @ 023933A4 181084e2
    mov      r2, #0x10                @ 023933A8 1020a0e3
    strh     lr, [r4]                 @ 023933AC b0e0c4e1
    strh     lr, [r4, #2]             @ 023933B0 b2e0c4e1
    strh     lr, [r4, #4]             @ 023933B4 b4e0c4e1
    strh     lr, [r4, #6]             @ 023933B8 b6e0c4e1
    strh     lr, [r4, #8]             @ 023933BC b8e0c4e1
    strh     lr, [r4, #0xa]           @ 023933C0 bae0c4e1
    strh     lr, [r4, #0x10]          @ 023933C4 b0e1c4e1
    strh     r3, [r4, #0x16]          @ 023933C8 b631c4e1
    bl       #0x33ae620               @ 023933CC 936c40eb
    ldrh     r1, [r4, #0xe]           @ 023933D0 be10d4e1
    ldrh     r0, [r4, #0xc]           @ 023933D4 bc00d4e1
    add      r5, r4, r1, lsl #1       @ 023933D8 815084e0
    strh     r0, [r5, #0x10]          @ 023933DC b001c5e1
    mov      r1, #0x12                @ 023933E0 1210a0e3
    mov      r0, r4                   @ 023933E4 0400a0e1
    strh     r1, [r5, #0x12]          @ 023933E8 b211c5e1
    bl       sub_02391478             @ 023933EC 21f8ffeb
    add      r0, r5, #0x10            @ 023933F0 100085e2
    pop      {r3, r4, r5, lr}         @ 023933F4 3840bde8
    bx       lr                       @ 023933F8 1eff2fe1

@ ======================================================================
@ sub_023933FC  [arm]  addr=0x023933FC size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 2 known site(s)
@ ======================================================================
sub_023933FC:
    .arm
    push     {r4, r5, r6, lr}         @ 023933FC 70402de9
    mov      r4, r0                   @ 02393400 0040a0e1
    mov      r5, #0                   @ 02393404 0050a0e3
    mov      r6, r1                   @ 02393408 0160a0e1
    mov      r1, #0x100               @ 0239340C 011ca0e3
    mov      r0, #0x18                @ 02393410 1800a0e3
    strh     r5, [r4]                 @ 02393414 b050c4e1
    strh     r5, [r4, #2]             @ 02393418 b250c4e1
    strh     r5, [r4, #4]             @ 0239341C b450c4e1
    strh     r5, [r4, #6]             @ 02393420 b650c4e1
    strh     r5, [r4, #8]             @ 02393424 b850c4e1
    strh     r5, [r4, #0xa]           @ 02393428 ba50c4e1
    strh     r1, [r4, #0xc]           @ 0239342C bc10c4e1
    strh     r0, [r4, #0xe]           @ 02393430 be00c4e1
    mov      r0, r6                   @ 02393434 0600a0e1
    add      r1, r4, #0x10            @ 02393438 101084e2
    mov      r2, #0x30                @ 0239343C 3020a0e3
    bl       #0x33ae620               @ 02393440 766c40eb
    strh     r5, [r6, #2]             @ 02393444 b250c6e1
    strh     r5, [r6, #4]             @ 02393448 b450c6e1
    strh     r5, [r6, #8]             @ 0239344C b850c6e1
    strh     r5, [r6, #0xa]           @ 02393450 ba50c6e1
    strh     r5, [r6, #0xc]           @ 02393454 bc50c6e1
    strh     r5, [r6, #0x10]          @ 02393458 b051c6e1
    strh     r5, [r6, #0x12]          @ 0239345C b251c6e1
    strh     r5, [r6, #0x14]          @ 02393460 b451c6e1
    strh     r5, [r6, #0x16]          @ 02393464 b651c6e1
    strh     r5, [r6, #0x24]          @ 02393468 b452c6e1
    strh     r5, [r6, #0x26]          @ 0239346C b652c6e1
    strh     r5, [r6, #0x28]          @ 02393470 b852c6e1
    strh     r5, [r6, #0x2a]          @ 02393474 ba52c6e1
    ldrh     r1, [r4, #0xe]           @ 02393478 be10d4e1
    ldrh     r0, [r4, #0xc]           @ 0239347C bc00d4e1
    add      r5, r4, r1, lsl #1       @ 02393480 815084e0
    strh     r0, [r5, #0x10]          @ 02393484 b001c5e1
    mov      r1, #2                   @ 02393488 0210a0e3
    mov      r0, r4                   @ 0239348C 0400a0e1
    strh     r1, [r5, #0x12]          @ 02393490 b211c5e1
    bl       sub_02391478             @ 02393494 f7f7ffeb
    add      r0, r5, #0x10            @ 02393498 100085e2
    pop      {r4, r5, r6, lr}         @ 0239349C 7040bde8
    bx       lr                       @ 023934A0 1eff2fe1

@ ======================================================================
@ sub_023934A4  [arm]  addr=0x023934A4 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 1 known site(s)
@ ======================================================================
sub_023934A4:
    .arm
    push     {r4, lr}                 @ 023934A4 10402de9
    ldr      r4, [pc, #0x54]          @ 023934A8 54409fe5
    mov      lr, #0                   @ 023934AC 00e0a0e3
    strh     r4, [r0, #0xc]           @ 023934B0 bc40c0e1
    ldrh     ip, [r0, #0xc]           @ 023934B4 bcc0d0e1
    mov      r4, #4                   @ 023934B8 0440a0e3
    strh     r4, [r0, #0xe]           @ 023934BC be40c0e1
    strh     r1, [r0, #0x10]          @ 023934C0 b011c0e1
    strh     lr, [r0]                 @ 023934C4 b0e0c0e1
    strh     lr, [r0, #2]             @ 023934C8 b2e0c0e1
    strh     lr, [r0, #4]             @ 023934CC b4e0c0e1
    strh     lr, [r0, #6]             @ 023934D0 b6e0c0e1
    strh     lr, [r0, #8]             @ 023934D4 b8e0c0e1
    strh     lr, [r0, #0xa]           @ 023934D8 bae0c0e1
    strh     r2, [r0, #0x12]          @ 023934DC b221c0e1
    str      r3, [r0, #0x14]          @ 023934E0 143080e5
    add      r4, r0, r4, lsl #1       @ 023934E4 844080e0
    strh     ip, [r4, #0x10]          @ 023934E8 b0c1c4e1
    mov      r1, #1                   @ 023934EC 0110a0e3
    strh     r1, [r4, #0x12]          @ 023934F0 b211c4e1
    bl       sub_02391478             @ 023934F4 dff7ffeb
    add      r0, r4, #0x10            @ 023934F8 100084e2
    pop      {r4, lr}                 @ 023934FC 1040bde8
    bx       lr                       @ 02393500 1eff2fe1
    .word    0x00000101          @ 02393504

@ ======================================================================
@ sub_02393508  [arm]  addr=0x02393508 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 2 known site(s)
@ ======================================================================
sub_02393508:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02393508 f0472de9
    ldr      r4, [pc, #0x84]          @ 0239350C 84409fe5
    mov      ip, #0                   @ 02393510 00c0a0e3
    strh     r4, [r0, #0xc]           @ 02393514 bc40c0e1
    ldrh     sb, [sp, #0x20]          @ 02393518 b092dde1
    ldrh     r8, [sp, #0x24]          @ 0239351C b482dde1
    ldrh     r7, [sp, #0x28]          @ 02393520 b872dde1
    ldrh     r6, [sp, #0x2c]          @ 02393524 bc62dde1
    ldrh     r5, [sp, #0x30]          @ 02393528 b053dde1
    ldr      r4, [sp, #0x34]          @ 0239352C 34409de5
    mov      sl, #0xa                 @ 02393530 0aa0a0e3
    strh     r1, [r0, #0x10]          @ 02393534 b011c0e1
    str      r4, [r0, #0x20]          @ 02393538 204080e5
    ldrh     lr, [r0, #0xc]           @ 0239353C bce0d0e1
    strh     sl, [r0, #0xe]           @ 02393540 bea0c0e1
    strh     ip, [r0]                 @ 02393544 b0c0c0e1
    strh     ip, [r0, #2]             @ 02393548 b2c0c0e1
    strh     ip, [r0, #4]             @ 0239354C b4c0c0e1
    strh     ip, [r0, #6]             @ 02393550 b6c0c0e1
    strh     ip, [r0, #8]             @ 02393554 b8c0c0e1
    strh     ip, [r0, #0xa]           @ 02393558 bac0c0e1
    strh     r2, [r0, #0x12]          @ 0239355C b221c0e1
    strh     r3, [r0, #0x14]          @ 02393560 b431c0e1
    strh     sb, [r0, #0x16]          @ 02393564 b691c0e1
    strh     r8, [r0, #0x18]          @ 02393568 b881c0e1
    strh     r7, [r0, #0x1a]          @ 0239356C ba71c0e1
    strh     r6, [r0, #0x1c]          @ 02393570 bc61c0e1
    strh     r5, [r0, #0x1e]          @ 02393574 be51c0e1
    add      r4, r0, sl, lsl #1       @ 02393578 8a4080e0
    strh     lr, [r4, #0x10]          @ 0239357C b0e1c4e1
    mov      r1, #1                   @ 02393580 0110a0e3
    strh     r1, [r4, #0x12]          @ 02393584 b211c4e1
    bl       sub_02391478             @ 02393588 baf7ffeb
    add      r0, r4, #0x10            @ 0239358C 100084e2
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 02393590 f047bde8
    bx       lr                       @ 02393594 1eff2fe1
    .word    0x00000102          @ 02393598

@ ======================================================================
@ sub_0239359C  [arm]  addr=0x0239359C size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239359C:
    .arm
    push     {r4, lr}                 @ 0239359C 10402de9
    mov      r2, #0x104               @ 023935A0 412fa0e3
    strh     r2, [r0, #0xc]           @ 023935A4 bc20c0e1
    mov      r4, #0                   @ 023935A8 0040a0e3
    mov      r3, #1                   @ 023935AC 0130a0e3
    ldrh     r2, [r0, #0xc]           @ 023935B0 bc20d0e1
    strh     r4, [r0]                 @ 023935B4 b040c0e1
    strh     r4, [r0, #2]             @ 023935B8 b240c0e1
    strh     r4, [r0, #4]             @ 023935BC b440c0e1
    strh     r4, [r0, #6]             @ 023935C0 b640c0e1
    strh     r4, [r0, #8]             @ 023935C4 b840c0e1
    strh     r4, [r0, #0xa]           @ 023935C8 ba40c0e1
    strh     r3, [r0, #0xe]           @ 023935CC be30c0e1
    strh     r1, [r0, #0x10]          @ 023935D0 b011c0e1
    add      r4, r0, r3, lsl #1       @ 023935D4 834080e0
    strh     r2, [r4, #0x10]          @ 023935D8 b021c4e1
    strh     r3, [r4, #0x12]          @ 023935DC b231c4e1
    bl       sub_02391478             @ 023935E0 a4f7ffeb
    add      r0, r4, #0x10            @ 023935E4 100084e2
    pop      {r4, lr}                 @ 023935E8 1040bde8
    bx       lr                       @ 023935EC 1eff2fe1

@ ======================================================================
@ sub_023935F0  [arm]  addr=0x023935F0 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 1 known site(s)
@ ======================================================================
sub_023935F0:
    .arm
    push     {r4, lr}                 @ 023935F0 10402de9
    mov      r1, #0x200               @ 023935F4 021ca0e3
    strh     r1, [r0, #0xc]           @ 023935F8 bc10c0e1
    mov      r3, #0                   @ 023935FC 0030a0e3
    mov      r2, #0x48                @ 02393600 4820a0e3
    ldrh     r1, [r0, #0xc]           @ 02393604 bc10d0e1
    strh     r3, [r0]                 @ 02393608 b030c0e1
    strh     r3, [r0, #2]             @ 0239360C b230c0e1
    strh     r3, [r0, #4]             @ 02393610 b430c0e1
    strh     r3, [r0, #6]             @ 02393614 b630c0e1
    strh     r3, [r0, #8]             @ 02393618 b830c0e1
    strh     r3, [r0, #0xa]           @ 0239361C ba30c0e1
    strh     r2, [r0, #0xe]           @ 02393620 be20c0e1
    add      r4, r0, r2, lsl #1       @ 02393624 824080e0
    strh     r1, [r4, #0x10]          @ 02393628 b011c4e1
    mov      r1, #1                   @ 0239362C 0110a0e3
    strh     r1, [r4, #0x12]          @ 02393630 b211c4e1
    bl       sub_02391478             @ 02393634 8ff7ffeb
    add      r0, r4, #0x10            @ 02393638 100084e2
    pop      {r4, lr}                 @ 0239363C 1040bde8
    bx       lr                       @ 02393640 1eff2fe1

@ ======================================================================
@ sub_02393644  [arm]  addr=0x02393644 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 1 known site(s)
@ ======================================================================
sub_02393644:
    .arm
    push     {r4, lr}                 @ 02393644 10402de9
    ldr      r2, [pc, #0x48]          @ 02393648 48209fe5
    mov      r4, #0                   @ 0239364C 0040a0e3
    strh     r2, [r0, #0xc]           @ 02393650 bc20c0e1
    mov      r3, #1                   @ 02393654 0130a0e3
    ldrh     r2, [r0, #0xc]           @ 02393658 bc20d0e1
    strh     r4, [r0]                 @ 0239365C b040c0e1
    strh     r4, [r0, #2]             @ 02393660 b240c0e1
    strh     r4, [r0, #4]             @ 02393664 b440c0e1
    strh     r4, [r0, #6]             @ 02393668 b640c0e1
    strh     r4, [r0, #8]             @ 0239366C b840c0e1
    strh     r4, [r0, #0xa]           @ 02393670 ba40c0e1
    strh     r3, [r0, #0xe]           @ 02393674 be30c0e1
    strh     r1, [r0, #0x10]          @ 02393678 b011c0e1
    add      r4, r0, r3, lsl #1       @ 0239367C 834080e0
    strh     r2, [r4, #0x10]          @ 02393680 b021c4e1
    strh     r3, [r4, #0x12]          @ 02393684 b231c4e1
    bl       sub_02391478             @ 02393688 7af7ffeb
    add      r0, r4, #0x10            @ 0239368C 100084e2
    pop      {r4, lr}                 @ 02393690 1040bde8
    bx       lr                       @ 02393694 1eff2fe1
    .word    0x00000207          @ 02393698

@ ======================================================================
@ sub_0239369C  [arm]  addr=0x0239369C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239369C:
    .arm
    push     {r4, lr}                 @ 0239369C 10402de9
    ldr      r2, [pc, #0x48]          @ 023936A0 48209fe5
    mov      r4, #0                   @ 023936A4 0040a0e3
    strh     r2, [r0, #0xc]           @ 023936A8 bc20c0e1
    mov      r3, #1                   @ 023936AC 0130a0e3
    ldrh     r2, [r0, #0xc]           @ 023936B0 bc20d0e1
    strh     r4, [r0]                 @ 023936B4 b040c0e1
    strh     r4, [r0, #2]             @ 023936B8 b240c0e1
    strh     r4, [r0, #4]             @ 023936BC b440c0e1
    strh     r4, [r0, #6]             @ 023936C0 b640c0e1
    strh     r4, [r0, #8]             @ 023936C4 b840c0e1
    strh     r4, [r0, #0xa]           @ 023936C8 ba40c0e1
    strh     r3, [r0, #0xe]           @ 023936CC be30c0e1
    strh     r1, [r0, #0x10]          @ 023936D0 b011c0e1
    add      r4, r0, r3, lsl #1       @ 023936D4 834080e0
    strh     r2, [r4, #0x10]          @ 023936D8 b021c4e1
    strh     r3, [r4, #0x12]          @ 023936DC b231c4e1
    bl       sub_02391478             @ 023936E0 64f7ffeb
    add      r0, r4, #0x10            @ 023936E4 100084e2
    pop      {r4, lr}                 @ 023936E8 1040bde8
    bx       lr                       @ 023936EC 1eff2fe1
    .word    0x0000020B          @ 023936F0

@ ======================================================================
@ sub_023936F4  [arm]  addr=0x023936F4 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 1 known site(s)
@ ======================================================================
sub_023936F4:
    .arm
    push     {r3, r4, r5, lr}         @ 023936F4 38402de9
    ldr      r3, [pc, #0x64]          @ 023936F8 64309fe5
    mov      r4, r0                   @ 023936FC 0040a0e1
    mov      r5, #0                   @ 02393700 0050a0e3
    mov      r2, #0x10                @ 02393704 1020a0e3
    mov      r0, r1                   @ 02393708 0100a0e1
    strh     r2, [r4, #0xe]           @ 0239370C be20c4e1
    strh     r3, [r4, #0xc]           @ 02393710 bc30c4e1
    add      r1, r4, #0x10            @ 02393714 101084e2
    mov      r2, #0x20                @ 02393718 2020a0e3
    strh     r5, [r4]                 @ 0239371C b050c4e1
    strh     r5, [r4, #2]             @ 02393720 b250c4e1
    strh     r5, [r4, #4]             @ 02393724 b450c4e1
    strh     r5, [r4, #6]             @ 02393728 b650c4e1
    strh     r5, [r4, #8]             @ 0239372C b850c4e1
    strh     r5, [r4, #0xa]           @ 02393730 ba50c4e1
    bl       #0x33ae620               @ 02393734 b96b40eb
    ldrh     r1, [r4, #0xe]           @ 02393738 be10d4e1
    ldrh     r0, [r4, #0xc]           @ 0239373C bc00d4e1
    add      r5, r4, r1, lsl #1       @ 02393740 815084e0
    strh     r0, [r5, #0x10]          @ 02393744 b001c5e1
    mov      r1, #1                   @ 02393748 0110a0e3
    mov      r0, r4                   @ 0239374C 0400a0e1
    strh     r1, [r5, #0x12]          @ 02393750 b211c5e1
    bl       sub_02391478             @ 02393754 47f7ffeb
    add      r0, r5, #0x10            @ 02393758 100085e2
    pop      {r3, r4, r5, lr}         @ 0239375C 3840bde8
    bx       lr                       @ 02393760 1eff2fe1
    .word    0x0000020D          @ 02393764

@ ======================================================================
@ sub_02393768  [arm]  addr=0x02393768 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 3 known site(s)
@ ======================================================================
sub_02393768:
    .arm
    push     {r4, lr}                 @ 02393768 10402de9
    ldr      r2, [pc, #0x48]          @ 0239376C 48209fe5
    mov      r4, #0                   @ 02393770 0040a0e3
    strh     r2, [r0, #0xc]           @ 02393774 bc20c0e1
    mov      r3, #1                   @ 02393778 0130a0e3
    ldrh     r2, [r0, #0xc]           @ 0239377C bc20d0e1
    strh     r4, [r0]                 @ 02393780 b040c0e1
    strh     r4, [r0, #2]             @ 02393784 b240c0e1
    strh     r4, [r0, #4]             @ 02393788 b440c0e1
    strh     r4, [r0, #6]             @ 0239378C b640c0e1
    strh     r4, [r0, #8]             @ 02393790 b840c0e1
    strh     r4, [r0, #0xa]           @ 02393794 ba40c0e1
    strh     r3, [r0, #0xe]           @ 02393798 be30c0e1
    strh     r1, [r0, #0x10]          @ 0239379C b011c0e1
    add      r4, r0, r3, lsl #1       @ 023937A0 834080e0
    strh     r2, [r4, #0x10]          @ 023937A4 b021c4e1
    strh     r3, [r4, #0x12]          @ 023937A8 b231c4e1
    bl       sub_02391478             @ 023937AC 31f7ffeb
    add      r0, r4, #0x10            @ 023937B0 100084e2
    pop      {r4, lr}                 @ 023937B4 1040bde8
    bx       lr                       @ 023937B8 1eff2fe1
    .word    0x0000020E          @ 023937BC

@ ======================================================================
@ sub_023937C0  [arm]  addr=0x023937C0 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 2 known site(s)
@ ======================================================================
sub_023937C0:
    .arm
    push     {r4, lr}                 @ 023937C0 10402de9
    ldr      r4, [pc, #0x54]          @ 023937C4 54409fe5
    mov      lr, #0                   @ 023937C8 00e0a0e3
    strh     r4, [r0, #0xc]           @ 023937CC bc40c0e1
    ldrh     ip, [r0, #0xc]           @ 023937D0 bcc0d0e1
    mov      r4, #3                   @ 023937D4 0340a0e3
    strh     r4, [r0, #0xe]           @ 023937D8 be40c0e1
    strh     r1, [r0, #0x10]          @ 023937DC b011c0e1
    strh     lr, [r0]                 @ 023937E0 b0e0c0e1
    strh     lr, [r0, #2]             @ 023937E4 b2e0c0e1
    strh     lr, [r0, #4]             @ 023937E8 b4e0c0e1
    strh     lr, [r0, #6]             @ 023937EC b6e0c0e1
    strh     lr, [r0, #8]             @ 023937F0 b8e0c0e1
    strh     lr, [r0, #0xa]           @ 023937F4 bae0c0e1
    strh     r2, [r0, #0x12]          @ 023937F8 b221c0e1
    strh     r3, [r0, #0x14]          @ 023937FC b431c0e1
    add      r4, r0, r4, lsl #1       @ 02393800 844080e0
    strh     ip, [r4, #0x10]          @ 02393804 b0c1c4e1
    mov      r1, #1                   @ 02393808 0110a0e3
    strh     r1, [r4, #0x12]          @ 0239380C b211c4e1
    bl       sub_02391478             @ 02393810 18f7ffeb
    add      r0, r4, #0x10            @ 02393814 100084e2
    pop      {r4, lr}                 @ 02393818 1040bde8
    bx       lr                       @ 0239381C 1eff2fe1
    .word    0x00000211          @ 02393820

@ ======================================================================
@ sub_02393824  [arm]  addr=0x02393824 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 1 known site(s)
@ ======================================================================
sub_02393824:
    .arm
    push     {r4, lr}                 @ 02393824 10402de9
    ldr      r2, [pc, #0x48]          @ 02393828 48209fe5
    mov      r4, #0                   @ 0239382C 0040a0e3
    strh     r2, [r0, #0xc]           @ 02393830 bc20c0e1
    mov      r3, #1                   @ 02393834 0130a0e3
    ldrh     r2, [r0, #0xc]           @ 02393838 bc20d0e1
    strh     r4, [r0]                 @ 0239383C b040c0e1
    strh     r4, [r0, #2]             @ 02393840 b240c0e1
    strh     r4, [r0, #4]             @ 02393844 b440c0e1
    strh     r4, [r0, #6]             @ 02393848 b640c0e1
    strh     r4, [r0, #8]             @ 0239384C b840c0e1
    strh     r4, [r0, #0xa]           @ 02393850 ba40c0e1
    strh     r3, [r0, #0xe]           @ 02393854 be30c0e1
    strh     r1, [r0, #0x10]          @ 02393858 b011c0e1
    add      r4, r0, r3, lsl #1       @ 0239385C 834080e0
    strh     r2, [r4, #0x10]          @ 02393860 b021c4e1
    strh     r3, [r4, #0x12]          @ 02393864 b231c4e1
    bl       sub_02391478             @ 02393868 02f7ffeb
    add      r0, r4, #0x10            @ 0239386C 100084e2
    pop      {r4, lr}                 @ 02393870 1040bde8
    bx       lr                       @ 02393874 1eff2fe1
    .word    0x00000212          @ 02393878

@ ======================================================================
@ sub_0239387C  [arm]  addr=0x0239387C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239387C:
    .arm
    push     {r4, lr}                 @ 0239387C 10402de9
    ldr      r2, [pc, #0x48]          @ 02393880 48209fe5
    mov      r4, #0                   @ 02393884 0040a0e3
    strh     r2, [r0, #0xc]           @ 02393888 bc20c0e1
    mov      r3, #1                   @ 0239388C 0130a0e3
    ldrh     r2, [r0, #0xc]           @ 02393890 bc20d0e1
    strh     r4, [r0]                 @ 02393894 b040c0e1
    strh     r4, [r0, #2]             @ 02393898 b240c0e1
    strh     r4, [r0, #4]             @ 0239389C b440c0e1
    strh     r4, [r0, #6]             @ 023938A0 b640c0e1
    strh     r4, [r0, #8]             @ 023938A4 b840c0e1
    strh     r4, [r0, #0xa]           @ 023938A8 ba40c0e1
    strh     r3, [r0, #0xe]           @ 023938AC be30c0e1
    strh     r1, [r0, #0x10]          @ 023938B0 b011c0e1
    add      r4, r0, r3, lsl #1       @ 023938B4 834080e0
    strh     r2, [r4, #0x10]          @ 023938B8 b021c4e1
    strh     r3, [r4, #0x12]          @ 023938BC b231c4e1
    bl       sub_02391478             @ 023938C0 ecf6ffeb
    add      r0, r4, #0x10            @ 023938C4 100084e2
    pop      {r4, lr}                 @ 023938C8 1040bde8
    bx       lr                       @ 023938CC 1eff2fe1
    .word    0x00000215          @ 023938D0

@ ======================================================================
@ sub_023938D4  [arm]  addr=0x023938D4 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 3 known site(s)
@ ======================================================================
sub_023938D4:
    .arm
    push     {r4, lr}                 @ 023938D4 10402de9
    ldr      r2, [pc, #0x48]          @ 023938D8 48209fe5
    mov      r4, #0                   @ 023938DC 0040a0e3
    strh     r2, [r0, #0xc]           @ 023938E0 bc20c0e1
    mov      r3, #1                   @ 023938E4 0130a0e3
    ldrh     r2, [r0, #0xc]           @ 023938E8 bc20d0e1
    strh     r4, [r0]                 @ 023938EC b040c0e1
    strh     r4, [r0, #2]             @ 023938F0 b240c0e1
    strh     r4, [r0, #4]             @ 023938F4 b440c0e1
    strh     r4, [r0, #6]             @ 023938F8 b640c0e1
    strh     r4, [r0, #8]             @ 023938FC b840c0e1
    strh     r4, [r0, #0xa]           @ 02393900 ba40c0e1
    strh     r3, [r0, #0xe]           @ 02393904 be30c0e1
    strh     r1, [r0, #0x10]          @ 02393908 b011c0e1
    add      r4, r0, r3, lsl #1       @ 0239390C 834080e0
    strh     r2, [r4, #0x10]          @ 02393910 b021c4e1
    strh     r3, [r4, #0x12]          @ 02393914 b231c4e1
    bl       sub_02391478             @ 02393918 d6f6ffeb
    add      r0, r4, #0x10            @ 0239391C 100084e2
    pop      {r4, lr}                 @ 02393920 1040bde8
    bx       lr                       @ 02393924 1eff2fe1
    .word    0x00000216          @ 02393928

@ ======================================================================
@ sub_0239392C  [arm]  addr=0x0239392C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239392C:
    .arm
    push     {r4, lr}                 @ 0239392C 10402de9
    ldr      r2, [pc, #0x48]          @ 02393930 48209fe5
    mov      r4, #0                   @ 02393934 0040a0e3
    strh     r2, [r0, #0xc]           @ 02393938 bc20c0e1
    mov      r3, #1                   @ 0239393C 0130a0e3
    ldrh     r2, [r0, #0xc]           @ 02393940 bc20d0e1
    strh     r4, [r0]                 @ 02393944 b040c0e1
    strh     r4, [r0, #2]             @ 02393948 b240c0e1
    strh     r4, [r0, #4]             @ 0239394C b440c0e1
    strh     r4, [r0, #6]             @ 02393950 b640c0e1
    strh     r4, [r0, #8]             @ 02393954 b840c0e1
    strh     r4, [r0, #0xa]           @ 02393958 ba40c0e1
    strh     r3, [r0, #0xe]           @ 0239395C be30c0e1
    strh     r1, [r0, #0x10]          @ 02393960 b011c0e1
    add      r4, r0, r3, lsl #1       @ 02393964 834080e0
    strh     r2, [r4, #0x10]          @ 02393968 b021c4e1
    strh     r3, [r4, #0x12]          @ 0239396C b231c4e1
    bl       sub_02391478             @ 02393970 c0f6ffeb
    add      r0, r4, #0x10            @ 02393974 100084e2
    pop      {r4, lr}                 @ 02393978 1040bde8
    bx       lr                       @ 0239397C 1eff2fe1
    .word    0x00000242          @ 02393980

@ ======================================================================
@ sub_02393984  [arm]  addr=0x02393984 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 2 known site(s)
@ ======================================================================
sub_02393984:
    .arm
    push     {r3, r4, r5, lr}         @ 02393984 38402de9
    mov      ip, r1                   @ 02393988 01c0a0e1
    add      r1, ip, #1               @ 0239398C 01108ce2
    add      r1, r1, r1, lsr #31      @ 02393990 a11f81e0
    asr      r1, r1, #1               @ 02393994 c110a0e1
    mov      r4, r0                   @ 02393998 0040a0e1
    ldr      r3, [pc, #0x64]          @ 0239399C 64309fe5
    mov      r5, #0                   @ 023939A0 0050a0e3
    add      r1, r1, #1               @ 023939A4 011081e2
    mov      r0, r2                   @ 023939A8 0200a0e1
    strh     r1, [r4, #0xe]           @ 023939AC be10c4e1
    mov      r2, ip                   @ 023939B0 0c20a0e1
    strh     r3, [r4, #0xc]           @ 023939B4 bc30c4e1
    add      r1, r4, #0x12            @ 023939B8 121084e2
    strh     r5, [r4]                 @ 023939BC b050c4e1
    strh     r5, [r4, #2]             @ 023939C0 b250c4e1
    strh     r5, [r4, #4]             @ 023939C4 b450c4e1
    strh     r5, [r4, #6]             @ 023939C8 b650c4e1
    strh     r5, [r4, #8]             @ 023939CC b850c4e1
    strh     r5, [r4, #0xa]           @ 023939D0 ba50c4e1
    strh     ip, [r4, #0x10]          @ 023939D4 b0c1c4e1
    bl       #0x33ae620               @ 023939D8 106b40eb
    ldrh     r1, [r4, #0xe]           @ 023939DC be10d4e1
    ldrh     r0, [r4, #0xc]           @ 023939E0 bc00d4e1
    add      r5, r4, r1, lsl #1       @ 023939E4 815084e0
    strh     r0, [r5, #0x10]          @ 023939E8 b001c5e1
    mov      r1, #1                   @ 023939EC 0110a0e3
    mov      r0, r4                   @ 023939F0 0400a0e1
    strh     r1, [r5, #0x12]          @ 023939F4 b211c5e1
    bl       sub_02391478             @ 023939F8 9ef6ffeb
    add      r0, r5, #0x10            @ 023939FC 100085e2
    pop      {r3, r4, r5, lr}         @ 02393A00 3840bde8
    bx       lr                       @ 02393A04 1eff2fe1
    .word    0x00000245          @ 02393A08

@ ======================================================================
@ sub_02393A0C  [arm]  addr=0x02393A0C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02393A0C:
    .arm
    ldr      r1, [pc, #8]             @ 02393A0C 08109fe5
    ldr      ip, [pc, #8]             @ 02393A10 08c09fe5
    mov      r2, #4                   @ 02393A14 0420a0e3
    bx       ip                       @ 02393A18 1cff2fe1
    .word    0x00000281          @ 02393A1C
    .word    0x027E3C38          @ 02393A20

@ ======================================================================
@ sub_02393A24  [arm]  addr=0x02393A24 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02393A24:
    .arm
    ldr      r1, [pc, #8]             @ 02393A24 08109fe5
    ldr      ip, [pc, #8]             @ 02393A28 08c09fe5
    mov      r2, #3                   @ 02393A2C 0320a0e3
    bx       ip                       @ 02393A30 1cff2fe1
    .word    0x00000283          @ 02393A34
    .word    0x027E3C38          @ 02393A38

@ ======================================================================
@ sub_02393A3C  [arm]  addr=0x02393A3C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02393A3C:
    .arm
    ldr      ip, [pc, #8]             @ 02393A3C 08c09fe5
    mov      r1, #0x284               @ 02393A40 a11fa0e3
    mov      r2, #2                   @ 02393A44 0220a0e3
    bx       ip                       @ 02393A48 1cff2fe1
    .word    0x027E3C38          @ 02393A4C

@ ======================================================================
@ sub_02393A50  [arm]  addr=0x02393A50 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02393A50:
    .arm
    ldr      r1, [pc, #8]             @ 02393A50 08109fe5
    ldr      ip, [pc, #8]             @ 02393A54 08c09fe5
    mov      r2, #1                   @ 02393A58 0120a0e3
    bx       ip                       @ 02393A5C 1cff2fe1
    .word    0x00000301          @ 02393A60
    .word    0x027E3C38          @ 02393A64

@ ======================================================================
@ sub_02393A68  [arm]  addr=0x02393A68 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_02393A68:
    .arm
    ldr      r1, [pc, #8]             @ 02393A68 08109fe5
    ldr      ip, [pc, #8]             @ 02393A6C 08c09fe5
    mov      r2, #1                   @ 02393A70 0120a0e3
    bx       ip                       @ 02393A74 1cff2fe1
    .word    0x00000302          @ 02393A78
    .word    0x027E3C38          @ 02393A7C

@ ======================================================================
@ sub_02393A80  [arm]  addr=0x02393A80 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_02393A80:
    .arm
    ldr      r1, [pc, #8]             @ 02393A80 08109fe5
    ldr      ip, [pc, #8]             @ 02393A84 08c09fe5
    mov      r2, #1                   @ 02393A88 0120a0e3
    bx       ip                       @ 02393A8C 1cff2fe1
    .word    0x00000303          @ 02393A90
    .word    0x027E3C38          @ 02393A94

@ ======================================================================
@ sub_02393A98  [arm]  addr=0x02393A98 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02393A98:
    .arm
    ldr      ip, [pc, #8]             @ 02393A98 08c09fe5
    mov      r1, #0x304               @ 02393A9C c11fa0e3
    mov      r2, #1                   @ 02393AA0 0120a0e3
    bx       ip                       @ 02393AA4 1cff2fe1
    .word    0x027E3C38          @ 02393AA8

@ ======================================================================
@ sub_02393AAC  [arm]  addr=0x02393AAC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02393AAC:
    .arm
    ldr      r1, [pc, #8]             @ 02393AAC 08109fe5
    ldr      ip, [pc, #8]             @ 02393AB0 08c09fe5
    mov      r2, #1                   @ 02393AB4 0120a0e3
    bx       ip                       @ 02393AB8 1cff2fe1
    .word    0x00000305          @ 02393ABC
    .word    0x027E3C38          @ 02393AC0

@ ======================================================================
@ sub_02393AC4  [arm]  addr=0x02393AC4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02393AC4:
    .arm
    ldr      r1, [pc, #8]             @ 02393AC4 08109fe5
    ldr      ip, [pc, #8]             @ 02393AC8 08c09fe5
    mov      r2, #9                   @ 02393ACC 0920a0e3
    bx       ip                       @ 02393AD0 1cff2fe1
    .word    0x00000306          @ 02393AD4
    .word    0x027E3C38          @ 02393AD8

@ ======================================================================
@ sub_02393ADC  [arm]  addr=0x02393ADC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02393ADC:
    .arm
    ldr      r1, [pc, #8]             @ 02393ADC 08109fe5
    ldr      ip, [pc, #8]             @ 02393AE0 08c09fe5
    mov      r2, #0x5c                @ 02393AE4 5c20a0e3
    bx       ip                       @ 02393AE8 1cff2fe1
    .word    0x00000307          @ 02393AEC
    .word    0x027E3C38          @ 02393AF0

@ ======================================================================
@ sub_02393AF4  [arm]  addr=0x02393AF4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02393AF4:
    .arm
    ldr      ip, [pc, #8]             @ 02393AF4 08c09fe5
    mov      r1, #0x308               @ 02393AF8 c21fa0e3
    mov      r2, #2                   @ 02393AFC 0220a0e3
    bx       ip                       @ 02393B00 1cff2fe1
    .word    0x027E3C38          @ 02393B04

@ ======================================================================
@ sub_02393B08  [arm]  addr=0x02393B08 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02391478
@   - Called from 0 known site(s)
@ ======================================================================
sub_02393B08:
    .arm
    push     {r4, lr}                 @ 02393B08 10402de9
    strh     r1, [r0, #0xc]           @ 02393B0C bc10c0e1
    mov      r3, #0                   @ 02393B10 0030a0e3
    ldrh     r1, [r0, #0xc]           @ 02393B14 bc10d0e1
    strh     r3, [r0]                 @ 02393B18 b030c0e1
    strh     r3, [r0, #2]             @ 02393B1C b230c0e1
    strh     r3, [r0, #4]             @ 02393B20 b430c0e1
    strh     r3, [r0, #6]             @ 02393B24 b630c0e1
    strh     r3, [r0, #8]             @ 02393B28 b830c0e1
    strh     r3, [r0, #0xa]           @ 02393B2C ba30c0e1
    strh     r3, [r0, #0xe]           @ 02393B30 be30c0e1
    add      r4, r0, r3, lsl #1       @ 02393B34 834080e0
    strh     r1, [r4, #0x10]          @ 02393B38 b011c4e1
    strh     r2, [r4, #0x12]          @ 02393B3C b221c4e1
    bl       sub_02391478             @ 02393B40 4cf6ffeb
    add      r0, r4, #0x10            @ 02393B44 100084e2
    pop      {r4, lr}                 @ 02393B48 1040bde8
    bx       lr                       @ 02393B4C 1eff2fe1

