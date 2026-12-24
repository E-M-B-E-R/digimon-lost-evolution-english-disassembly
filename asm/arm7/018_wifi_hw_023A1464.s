@ FILE 018_wifi_hw_023A1464.s  addr=0x023A1464-0x023A1C3C  category=wifi_hw
@ Mostly: WiFi hardware access. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ wifi_hw_023A1464  [arm]  addr=0x023A1464 size=0x20  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0239CDB8, wifi_hw_023A1484, wifi_hw_0239CA18
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A1464:
    .arm
    mov      r0, r4                   @ 023A1464 0400a0e1
    bl       sub_0239CDB8             @ 023A1468 52eeffeb
    cmp      r0, #0x30                @ 023A146C 300050e3
    bls      wifi_hw_023A1484         @ 023A1470 0300009a
    lsl      r0, r4, #0x10            @ 023A1474 0408a0e1
    mov      r1, #0x30                @ 023A1478 3010a0e3
    lsr      r0, r0, #0x10            @ 023A147C 2008a0e1
    bl       wifi_hw_0239CA18         @ 023A1480 64edffeb

@ ======================================================================
@ wifi_hw_023A1484  [arm]  addr=0x023A1484 size=0x34  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_023A1464, wifi_hw_023A14B8, wifi_hw_0239AE80
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A1484:
    .arm
    add      r4, r4, #1               @ 023A1484 014084e2
loc_023A1488:
    ldr      r0, [fp]                 @ 023A1488 00009be5
    add      r0, r0, #0x300           @ 023A148C 030c80e2
    ldrh     r0, [r0, #0x22]          @ 023A1490 b202d0e1
    cmp      r4, r0                   @ 023A1494 000054e1
    blo      wifi_hw_023A1464         @ 023A1498 f1ffff3a
    b        wifi_hw_023A14B8         @ 023A149C 050000ea
loc_023A14A0:
    ldrh     r0, [r8, #8]             @ 023A14A0 b800d8e1
    cmp      r0, #0x30                @ 023A14A4 300050e3
    bls      wifi_hw_023A14B8         @ 023A14A8 0200009a
    mov      r0, #0x30                @ 023A14AC 3000a0e3
    bl       #0x33a9004               @ 023A14B0 d31e40eb
    bl       wifi_hw_0239AE80         @ 023A14B4 71e6ffeb

@ ======================================================================
@ wifi_hw_023A14B8  [arm]  addr=0x023A14B8 size=0x90  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0239E890, sub_0239CDB8, wifi_hw_023A159C, wifi_hw_0239CA18
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_023A14B8:
    .arm
    ldrh     r0, [sb]                 @ 023A14B8 b000d9e1
    cmp      r0, #0x71                @ 023A14BC 710050e3
    ldreq    r0, [sb, #4]             @ 023A14C0 04009905
    cmpeq    r6, r0                   @ 023A14C4 00005601
    bne      loc_023A163C             @ 023A14C8 5b00001a
    ldrh     r0, [r6, #8]             @ 023A14CC b800d6e1
    tst      r0, #2                   @ 023A14D0 020010e3
    ldreq    r1, [sb, #0x1c]          @ 023A14D4 1c109905
    moveq    r0, #0                   @ 023A14D8 0000a003
    strheq   r0, [r1, #4]             @ 023A14DC b400c101
    ldrne    r0, [sb, #0x1c]          @ 023A14E0 1c009915
    movne    r1, #0xc                 @ 023A14E4 0c10a013
    strhne   r1, [r0, #4]             @ 023A14E8 b410c011
    mov      r0, #0                   @ 023A14EC 0000a0e3
    strh     r0, [sb]                 @ 023A14F0 b000c9e1
    bl       sub_0239E890             @ 023A14F4 e5f4ffeb
    b        loc_023A163C             @ 023A14F8 4f0000ea
loc_023A14FC:
    ldrh     r0, [r8, #0xc]           @ 023A14FC bc00d8e1
    cmp      r0, #1                   @ 023A1500 010050e3
    bne      loc_023A1584             @ 023A1504 1e00001a
    cmp      r4, #0                   @ 023A1508 000054e3
    beq      loc_023A1534             @ 023A150C 0800000a
    mov      r0, r4                   @ 023A1510 0400a0e1
    bl       sub_0239CDB8             @ 023A1514 27eeffeb
    cmp      r0, #0x20                @ 023A1518 200050e3
    bls      wifi_hw_023A159C         @ 023A151C 1e00009a
    lsl      r0, r4, #0x10            @ 023A1520 0408a0e1
    lsr      r0, r0, #0x10            @ 023A1524 2008a0e1
    mov      r1, #0x20                @ 023A1528 2010a0e3
    bl       wifi_hw_0239CA18         @ 023A152C 39edffeb
    b        wifi_hw_023A159C         @ 023A1530 190000ea
loc_023A1534:
    ldrh     r0, [r6, #0x18]          @ 023A1534 b801d6e1
    tst      r0, #1                   @ 023A1538 010010e3
    beq      wifi_hw_023A159C         @ 023A153C 1600000a
    mov      r7, #1                   @ 023A1540 0170a0e3
    b        loc_023A156C             @ 023A1544 080000ea

@ ======================================================================
@ wifi_hw_023A1548  [arm]  addr=0x023A1548 size=0x20  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0239CDB8, wifi_hw_023A1568, wifi_hw_0239CA18
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A1548:
    .arm
    mov      r0, r7                   @ 023A1548 0700a0e1
    bl       sub_0239CDB8             @ 023A154C 19eeffeb
    cmp      r0, #0x20                @ 023A1550 200050e3
    bls      wifi_hw_023A1568         @ 023A1554 0300009a
    lsl      r0, r7, #0x10            @ 023A1558 0708a0e1
    lsr      r0, r0, #0x10            @ 023A155C 2008a0e1
    mov      r1, #0x20                @ 023A1560 2010a0e3
    bl       wifi_hw_0239CA18         @ 023A1564 2bedffeb

@ ======================================================================
@ wifi_hw_023A1568  [arm]  addr=0x023A1568 size=0x34  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_023A1548, wifi_hw_023A159C, wifi_hw_0239AE80
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A1568:
    .arm
    add      r7, r7, #1               @ 023A1568 017087e2
loc_023A156C:
    ldr      r0, [fp]                 @ 023A156C 00009be5
    add      r0, r0, #0x300           @ 023A1570 030c80e2
    ldrh     r0, [r0, #0x22]          @ 023A1574 b202d0e1
    cmp      r7, r0                   @ 023A1578 000057e1
    blo      wifi_hw_023A1548         @ 023A157C f1ffff3a
    b        wifi_hw_023A159C         @ 023A1580 050000ea
loc_023A1584:
    ldrh     r0, [r8, #8]             @ 023A1584 b800d8e1
    cmp      r0, #0x20                @ 023A1588 200050e3
    bls      wifi_hw_023A159C         @ 023A158C 0200009a
    mov      r0, #0x20                @ 023A1590 2000a0e3
    bl       #0x33a9004               @ 023A1594 9a1e40eb
    bl       wifi_hw_0239AE80         @ 023A1598 38e6ffeb

@ ======================================================================
@ wifi_hw_023A159C  [arm]  addr=0x023A159C size=0x14C  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0239E890, sub_0239D1E4, sub_0239E964, wifi_hw_0239C9AC, sub_023A0C80
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_023A159C:
    .arm
    ldrh     r0, [sb]                 @ 023A159C b000d9e1
    cmp      r0, #0x41                @ 023A15A0 410050e3
    ldreq    r0, [sb, #4]             @ 023A15A4 04009905
    cmpeq    r6, r0                   @ 023A15A8 00005601
    bne      loc_023A15DC             @ 023A15AC 0a00001a
    ldrh     r0, [r6, #8]             @ 023A15B0 b800d6e1
    tst      r0, #2                   @ 023A15B4 020010e3
    ldreq    r1, [sb, #0x1c]          @ 023A15B8 1c109905
    moveq    r0, #0                   @ 023A15BC 0000a003
    strheq   r0, [r1, #4]             @ 023A15C0 b400c101
    ldrne    r0, [sb, #0x1c]          @ 023A15C4 1c009915
    movne    r1, #0xc                 @ 023A15C8 0c10a013
    strhne   r1, [r0, #4]             @ 023A15CC b410c011
    mov      r0, #0                   @ 023A15D0 0000a0e3
    strh     r0, [sb]                 @ 023A15D4 b000c9e1
    bl       sub_0239E890             @ 023A15D8 acf4ffeb
loc_023A15DC:
    ldrh     r0, [r6]                 @ 023A15DC b000d6e1
    cmp      r0, #1                   @ 023A15E0 010050e3
    bne      loc_023A1628             @ 023A15E4 0f00001a
    cmp      r4, #0                   @ 023A15E8 000054e3
    beq      loc_023A161C             @ 023A15EC 0a00000a
    ldr      r0, [fp]                 @ 023A15F0 00009be5
    lsl      r2, r4, #0x10            @ 023A15F4 0428a0e1
    add      r1, r0, #0x500           @ 023A15F8 051c80e2
    mov      r0, #1                   @ 023A15FC 0100a0e3
    mvn      r0, r0, lsl r4           @ 023A1600 1004e0e1
    ldrh     r3, [r1, #0x38]          @ 023A1604 b833d1e1
    lsl      r0, r0, #0x10            @ 023A1608 0008a0e1
    and      r3, r3, r0, lsr #16      @ 023A160C 203803e0
    lsr      r0, r2, #0x10            @ 023A1610 2208a0e1
    strh     r3, [r1, #0x38]          @ 023A1614 b833c1e1
    bl       sub_0239D1E4             @ 023A1618 f1eeffeb
loc_023A161C:
    add      r0, r6, #0x18            @ 023A161C 180086e2
    mov      r1, #1                   @ 023A1620 0110a0e3
    b        loc_023A1638             @ 023A1624 030000ea
loc_023A1628:
    cmp      r0, #2                   @ 023A1628 020050e3
    bne      loc_023A163C             @ 023A162C 0200001a
    ldrh     r1, [r6, #0x2c]          @ 023A1630 bc12d6e1
    add      r0, r6, #0x18            @ 023A1634 180086e2
loc_023A1638:
    bl       sub_0239E964             @ 023A1638 c9f4ffeb
loc_023A163C:
    mov      r0, r6                   @ 023A163C 0600a0e1
    bl       wifi_hw_0239C9AC         @ 023A1640 d9ecffeb
    mov      r0, sl                   @ 023A1644 0a00a0e1
    sub      r1, r6, #0x10            @ 023A1648 101046e2
    bl       #0x33a8760               @ 023A164C 431c40eb
    ldr      r0, [fp]                 @ 023A1650 00009be5
    cmp      r5, #0                   @ 023A1654 000055e3
    add      r1, r0, #0x400           @ 023A1658 011b80e2
    mov      r0, #0                   @ 023A165C 0000a0e3
    strh     r0, [r1, #0x40]          @ 023A1660 b004c1e1
    ldrhne   r0, [sl, #8]             @ 023A1664 b800da11
    cmpne    r0, #0                   @ 023A1668 00005013
    beq      loc_023A1678             @ 023A166C 0100000a
    mov      r0, #1                   @ 023A1670 0100a0e3
    bl       sub_023A0C80             @ 023A1674 81fdffeb
loc_023A1678:
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A1678 f84fbde8
    bx       lr                       @ 023A167C 1eff2fe1
    .word    0x0380FFF4          @ 023A1680
    .word    0xE59F2058          @ 023A1684
    .word    0xE1D010B4          @ 023A1688
    .word    0xE5923000          @ 023A168C
    .word    0xE20110FF          @ 023A1690
    .word    0xE5932548          @ 023A1694
    .word    0xE0821001          @ 023A1698
    .word    0xE5831548          @ 023A169C
    .word    0xE1D000B0          @ 023A16A0
    .word    0xE3A01000          @ 023A16A4
    .word    0xE3100002          @ 023A16A8
    .word    0x05930540          @ 023A16AC
    .word    0x02800001          @ 023A16B0
    .word    0x05830540          @ 023A16B4
    .word    0x05930550          @ 023A16B8
    .word    0x02800001          @ 023A16BC
    .word    0x05830550          @ 023A16C0
    .word    0x15930544          @ 023A16C4
    .word    0x12800001          @ 023A16C8
    .word    0x15830544          @ 023A16CC
    .word    0xE59F000C          @ 023A16D0
    .word    0xE5900000          @ 023A16D4
    .word    0xE2800B01          @ 023A16D8
    .word    0xE1C015B4          @ 023A16DC
    .word    0xE12FFF1E          @ 023A16E0
    .word    0x0380FFF4          @ 023A16E4

@ ======================================================================
@ wifi_hw_023A16E8  [arm]  addr=0x023A16E8 size=0x10C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239C920, sub_023A11E4, sub_023A0C48, sub_023A0C80, wifi_hw_0239CF94
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_023A16E8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023A16E8 f8402de9
    ldr      r2, [pc, #0xf8]          @ 023A16EC f8209fe5
    mov      r6, r0                   @ 023A16F0 0060a0e1
    ldr      r2, [r2]                 @ 023A16F4 002092e5
    mov      r5, r1                   @ 023A16F8 0150a0e1
    ldr      r1, [r2, #0x554]         @ 023A16FC 541592e5
    add      r4, r2, #0x17c           @ 023A1700 5f4f82e2
    add      r1, r1, #1               @ 023A1704 011081e2
    str      r1, [r2, #0x554]         @ 023A1708 541582e5
    ldrh     r1, [r6, #0x14]          @ 023A170C b411d6e1
    mov      r7, #0                   @ 023A1710 0070a0e3
    lsl      r1, r1, #0x1c            @ 023A1714 011ea0e1
    lsrs     r1, r1, #0x1e            @ 023A1718 211fb0e1
    bne      loc_023A1744             @ 023A171C 0800001a
    bl       wifi_hw_0239C920         @ 023A1720 7eecffeb
    add      r0, r4, #0x30            @ 023A1724 300084e2
    add      r1, r4, #0x24            @ 023A1728 241084e2
    sub      r2, r6, #0x10            @ 023A172C 102046e2
    bl       #0x33a87e0               @ 023A1730 2a1c40eb
    mov      r0, r6                   @ 023A1734 0600a0e1
    mov      r1, r7                   @ 023A1738 0710a0e1
    bl       sub_023A11E4             @ 023A173C a8feffeb
    b        loc_023A1750             @ 023A1740 020000ea
loc_023A1744:
    add      r0, r4, #0x30            @ 023A1744 300084e2
    sub      r1, r6, #0x10            @ 023A1748 101046e2
    bl       sub_023A0C48             @ 023A174C 3dfdffeb
loc_023A1750:
    ldr      r1, [pc, #0x94]          @ 023A1750 94109fe5
    ldr      r0, [r1]                 @ 023A1754 000091e5
    add      r0, r0, #0x400           @ 023A1758 010b80e2
    strh     r7, [r0, #0x54]          @ 023A175C b475c0e1
    ldr      r0, [r1]                 @ 023A1760 000091e5
    ldr      r0, [r0, #0x45c]         @ 023A1764 5c0490e5
    ldrh     r0, [r0, #0xc]           @ 023A1768 bc00d0e1
    lsl      r0, r0, #0x12            @ 023A176C 0009a0e1
    lsrs     r0, r0, #0x1f            @ 023A1770 a00fb0e1
    bne      loc_023A17BC             @ 023A1774 1000001a
    ldr      r1, [pc, #0x70]          @ 023A1778 70109fe5 | HW: WiFi hardware
    mov      r0, #8                   @ 023A177C 0800a0e3
    strh     r0, [r1]                 @ 023A1780 b000c1e1 | HW: WiFi hardware
    mov      r0, #5                   @ 023A1784 0500a0e3
    strh     r0, [r1, #2]             @ 023A1788 b200c1e1 | HW: WiFi hardware
    cmp      r5, #0                   @ 023A178C 000055e3
    beq      loc_023A17BC             @ 023A1790 0900000a
    ldrh     r0, [r4, #0x2c]          @ 023A1794 bc02d4e1
    cmp      r0, #0                   @ 023A1798 000050e3
    beq      loc_023A17A8             @ 023A179C 0100000a
    mov      r0, #1                   @ 023A17A0 0100a0e3
    bl       sub_023A0C80             @ 023A17A4 35fdffeb
loc_023A17A8:
    ldrh     r0, [r4, #0x20]          @ 023A17A8 b002d4e1
    cmp      r0, #0                   @ 023A17AC 000050e3
    beq      loc_023A17BC             @ 023A17B0 0100000a
    mov      r0, #0                   @ 023A17B4 0000a0e3
    bl       sub_023A0C80             @ 023A17B8 30fdffeb
loc_023A17BC:
    ldrh     r0, [r4, #0x38]          @ 023A17BC b803d4e1
    cmp      r0, #0                   @ 023A17C0 000050e3
    beq      loc_023A17DC             @ 023A17C4 0400000a
    cmp      r5, #0                   @ 023A17C8 000055e3
    beq      loc_023A17E4             @ 023A17CC 0400000a
    mov      r0, #2                   @ 023A17D0 0200a0e3
    bl       sub_023A0C80             @ 023A17D4 29fdffeb
    b        loc_023A17E4             @ 023A17D8 010000ea
loc_023A17DC:
    mov      r0, #0                   @ 023A17DC 0000a0e3
    bl       wifi_hw_0239CF94         @ 023A17E0 ebedffeb
loc_023A17E4:
    pop      {r3, r4, r5, r6, r7, lr} @ 023A17E4 f840bde8
    bx       lr                       @ 023A17E8 1eff2fe1
    .word    0x0380FFF4          @ 023A17EC
    .word    0x048080AC          @ 023A17F0 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_023A17F4  [arm]  addr=0x023A17F4 size=0x48  category=wifi_hw (inferred)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A17F4:
    .arm
    ldr      r2, [r0, #8]             @ 023A17F4 082090e5
    ldr      r1, [pc, #0x38]          @ 023A17F8 38109fe5
    ldrh     r3, [r2, #4]             @ 023A17FC b430d2e1
    ldr      r2, [r1]                 @ 023A1800 002091e5
    ands     r3, r3, #0xff            @ 023A1804 ff3013e2
    ldreq    r1, [r2, #0x5ac]         @ 023A1808 ac159205
    addeq    r1, r1, #1               @ 023A180C 01108102
    streq    r1, [r2, #0x5ac]         @ 023A1810 ac158205
    ldrne    r1, [r2, #0x5a8]         @ 023A1814 a8159215
    addne    r1, r1, r3               @ 023A1818 03108110
    strne    r1, [r2, #0x5a8]         @ 023A181C a8158215
    ldrh     r2, [r0, #4]             @ 023A1820 b420d0e1
    mov      r1, #0                   @ 023A1824 0010a0e3
    add      r2, r2, #1               @ 023A1828 012082e2
    strh     r2, [r0, #4]             @ 023A182C b420c0e1
    strh     r1, [r0]                 @ 023A1830 b010c0e1
    bx       lr                       @ 023A1834 1eff2fe1
    .word    0x0380FFF4          @ 023A1838

@ ======================================================================
@ wifi_hw_023A183C  [arm]  addr=0x023A183C size=0x70  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239AEF8
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_023A183C:
    .arm
    push     {r3, r4, r5, lr}         @ 023A183C 38402de9
    ldr      r5, [pc, #0x5c]          @ 023A1840 5c509fe5
    mov      r0, #0x1000000           @ 023A1844 0104a0e3
    ldr      r1, [r5]                 @ 023A1848 001095e5
    add      r1, r1, #0x2c            @ 023A184C 2c1081e2
    add      r4, r1, #0x400           @ 023A1850 014b81e2
    bl       #0x33abc84               @ 023A1854 0a2940eb
    ldr      r1, [r5]                 @ 023A1858 001095e5
    mov      r5, r0                   @ 023A185C 0050a0e1
    add      r0, r1, #0x300           @ 023A1860 030c81e2
    ldrh     r0, [r0, #0x3a]          @ 023A1864 ba03d0e1
    lsl      r0, r0, #0x18            @ 023A1868 000ca0e1
    lsrs     r0, r0, #0x1f            @ 023A186C a00fb0e1
    bne      loc_023A187C             @ 023A1870 0100001a
    mov      r0, #0                   @ 023A1874 0000a0e3
    bl       wifi_hw_0239AEF8         @ 023A1878 9ee5ffeb
loc_023A187C:
    ldr      r0, [pc, #0x24]          @ 023A187C 24009fe5 | HW: WiFi hardware
    mov      r1, #0xc0                @ 023A1880 c010a0e3
    strh     r1, [r0]                 @ 023A1884 b010c0e1 | HW: WiFi hardware
    mov      r1, #0                   @ 023A1888 0010a0e3
    strh     r1, [r4, #0x50]          @ 023A188C b015c4e1
    mov      r0, r5                   @ 023A1890 0500a0e1
    strh     r1, [r4, #0x64]          @ 023A1894 b416c4e1
    bl       #0x33abc4c               @ 023A1898 eb2840eb
    pop      {r3, r4, r5, lr}         @ 023A189C 3840bde8
    bx       lr                       @ 023A18A0 1eff2fe1
    .word    0x0380FFF4          @ 023A18A4
    .word    0x048080B4          @ 023A18A8 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_023A18AC  [arm]  addr=0x023A18AC size=0x54  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A18AC:
    .arm
    push     {r4, lr}                 @ 023A18AC 10402de9
    ldr      r1, [pc, #0x40]          @ 023A18B0 40109fe5
    mov      r0, #0x1000000           @ 023A18B4 0104a0e3
    ldr      r1, [r1]                 @ 023A18B8 001091e5
    add      r1, r1, #0x2c            @ 023A18BC 2c1081e2
    add      r4, r1, #0x400           @ 023A18C0 014b81e2
    bl       #0x33abc84               @ 023A18C4 ee2840eb
    ldr      r1, [pc, #0x2c]          @ 023A18C8 2c109fe5 | HW: WiFi hardware
    mov      r2, #2                   @ 023A18CC 0220a0e3
    strh     r2, [r1]                 @ 023A18D0 b020c1e1 | HW: WiFi hardware
    ldrh     r1, [r4, #0x3c]          @ 023A18D4 bc13d4e1
    mov      r4, r0                   @ 023A18D8 0040a0e1
    cmp      r1, #0                   @ 023A18DC 000051e3
    beq      loc_023A18E8             @ 023A18E0 0000000a
    bl       #0x33aaa44               @ 023A18E4 562440eb
loc_023A18E8:
    mov      r0, r4                   @ 023A18E8 0400a0e1
    bl       #0x33abc4c               @ 023A18EC d62840eb
    pop      {r4, lr}                 @ 023A18F0 1040bde8
    bx       lr                       @ 023A18F4 1eff2fe1
    .word    0x0380FFF4          @ 023A18F8
    .word    0x048080B4          @ 023A18FC | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_023A1900  [arm]  addr=0x023A1900 size=0xA4  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_023A19A4, wifi_hw_023A1D14
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A1900:
    .arm
    push     {r4, r5, r6, lr}         @ 023A1900 70402de9
    ldr      r5, [pc, #0x90]          @ 023A1904 90509fe5
    mov      r0, #0x1000000           @ 023A1908 0104a0e3
    ldr      r1, [r5]                 @ 023A190C 001095e5
    mov      r6, #1                   @ 023A1910 0160a0e3
    add      r1, r1, #0x2c            @ 023A1914 2c1081e2
    add      r4, r1, #0x400           @ 023A1918 014b81e2
    bl       #0x33abc84               @ 023A191C d82840eb
    ldr      r1, [r5]                 @ 023A1920 001095e5
    mov      r5, r0                   @ 023A1924 0050a0e1
    add      r0, r1, #0x300           @ 023A1928 030c81e2
    ldrh     r0, [r0, #0x50]          @ 023A192C b005d0e1
    cmp      r0, #1                   @ 023A1930 010050e3
    ldr      r0, [pc, #0x64]          @ 023A1934 64009fe5 | HW: WiFi hardware
    bne      loc_023A1968             @ 023A1938 0a00001a
    mov      r1, #9                   @ 023A193C 0910a0e3
    strh     r1, [r0]                 @ 023A1940 b010c0e1 | HW: WiFi hardware
    ldrh     r0, [r4, #0x28]          @ 023A1944 b802d4e1
    cmp      r0, #0                   @ 023A1948 000050e3
    beq      loc_023A1958             @ 023A194C 0100000a
    mov      r0, #2                   @ 023A1950 0200a0e3
    bl       wifi_hw_023A19A4         @ 023A1954 120000eb
loc_023A1958:
    mov      r0, #2                   @ 023A1958 0200a0e3
    mov      r1, #1                   @ 023A195C 0110a0e3
    bl       wifi_hw_023A1D14         @ 023A1960 eb0000eb
    b        loc_023A196C             @ 023A1964 000000ea
loc_023A1968:
    strh     r6, [r0]                 @ 023A1968 b060c0e1
loc_023A196C:
    ldrh     r0, [r4]                 @ 023A196C b000d4e1
    cmp      r0, #0                   @ 023A1970 000050e3
    beq      loc_023A1980             @ 023A1974 0100000a
    mov      r0, #0                   @ 023A1978 0000a0e3
    bl       wifi_hw_023A19A4         @ 023A197C 080000eb
loc_023A1980:
    mov      r0, #0                   @ 023A1980 0000a0e3
    mov      r1, #1                   @ 023A1984 0110a0e3
    bl       wifi_hw_023A1D14         @ 023A1988 e10000eb
    mov      r0, r5                   @ 023A198C 0500a0e1
    bl       #0x33abc4c               @ 023A1990 ad2840eb
    pop      {r4, r5, r6, lr}         @ 023A1994 7040bde8
    bx       lr                       @ 023A1998 1eff2fe1
    .word    0x0380FFF4          @ 023A199C
    .word    0x048080B4          @ 023A19A0 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_023A19A4  [arm]  addr=0x023A19A4 size=0x64  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
wifi_hw_023A19A4:
    .arm
    push     {r3, lr}                 @ 023A19A4 08402de9
    ldr      r2, [pc, #0x54]          @ 023A19A8 54209fe5
    mov      r1, #0x14                @ 023A19AC 1410a0e3
    ldr      r2, [r2]                 @ 023A19B0 002092e5
    mul      r1, r0, r1               @ 023A19B4 900101e0
    add      r0, r2, #0x2c            @ 023A19B8 2c0082e2
    add      r2, r0, #0x400           @ 023A19BC 012b80e2
    ldrh     r0, [r2, r1]             @ 023A19C0 b10092e1
    add      r2, r2, r1               @ 023A19C4 012082e0
    cmp      r0, #0                   @ 023A19C8 000050e3
    beq      loc_023A19FC             @ 023A19CC 0a00000a
    ldr      r0, [r2, #8]             @ 023A19D0 080092e5
    ldrh     r1, [r0]                 @ 023A19D4 b010d0e1
    ldr      r0, [r2, #0xc]           @ 023A19D8 0c0092e5
    cmp      r1, #0                   @ 023A19DC 000051e3
    moveq    r1, #2                   @ 023A19E0 0210a003
    strh     r1, [r0, #8]             @ 023A19E4 b810c0e1
    ldr      r0, [r2, #0xc]           @ 023A19E8 0c0092e5
    ldr      r2, [r2, #0x10]          @ 023A19EC 102092e5
    mov      r1, #0                   @ 023A19F0 0010a0e3
    mov      lr, pc                   @ 023A19F4 0fe0a0e1
    bx       r2                       @ 023A19F8 12ff2fe1
loc_023A19FC:
    pop      {r3, lr}                 @ 023A19FC 0840bde8
    bx       lr                       @ 023A1A00 1eff2fe1
    .word    0x0380FFF4          @ 023A1A04

@ ======================================================================
@ wifi_hw_023A1A08  [arm]  addr=0x023A1A08 size=0x8C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_023A1A08:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023A1A08 f8402de9
    ldr      r1, [pc, #0x74]          @ 023A1A0C 74109fe5
    mov      r7, r0                   @ 023A1A10 0070a0e1
    mov      r0, #0x14                @ 023A1A14 1400a0e3
    ldr      r1, [r1]                 @ 023A1A18 001091e5
    mul      r4, r7, r0               @ 023A1A1C 970004e0
    add      r0, r1, #0x2c            @ 023A1A20 2c0081e2
    add      r5, r0, #0x400           @ 023A1A24 015b80e2
    mov      r0, #0x1000000           @ 023A1A28 0104a0e3
    add      r6, r5, r4               @ 023A1A2C 046085e0
    bl       #0x33abc84               @ 023A1A30 932840eb
    ldr      r1, [pc, #0x50]          @ 023A1A34 50109fe5
    lsl      r2, r7, #1               @ 023A1A38 8720a0e1
    ldrh     r2, [r1, r2]             @ 023A1A3C b22091e1
    ldr      r1, [pc, #0x48]          @ 023A1A40 48109fe5 | HW: WiFi hardware
    strh     r2, [r1]                 @ 023A1A44 b020c1e1 | HW: WiFi hardware
    ldrh     r1, [r5, r4]             @ 023A1A48 b41095e1
    cmp      r1, #0                   @ 023A1A4C 000051e3
    beq      loc_023A1A7C             @ 023A1A50 0900000a
    ldr      r2, [r6, #0xc]           @ 023A1A54 0c2096e5
    ldrh     r1, [r2, #0x14]          @ 023A1A58 b411d2e1
    tst      r1, #0x4000              @ 023A1A5C 010911e3
    ldreq    r1, [r6, #8]             @ 023A1A60 08109605
    ldrheq   r1, [r1, #4]             @ 023A1A64 b410d101
    strheq   r1, [r2, #0xc]           @ 023A1A68 bc10c201
    ldr      r2, [r6, #8]             @ 023A1A6C 082096e5
    ldr      r1, [r6, #0xc]           @ 023A1A70 0c1096e5
    ldrh     r2, [r2, #0x22]          @ 023A1A74 b222d2e1
    strh     r2, [r1, #0x2a]          @ 023A1A78 ba22c1e1
loc_023A1A7C:
    bl       #0x33abc4c               @ 023A1A7C 722840eb
    pop      {r3, r4, r5, r6, r7, lr} @ 023A1A80 f840bde8
    bx       lr                       @ 023A1A84 1eff2fe1
    .word    0x0380FFF4          @ 023A1A88
    .word    0x027F6480          @ 023A1A8C
    .word    0x048080B4          @ 023A1A90 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_023A1A94  [arm]  addr=0x023A1A94 size=0x1C  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0239CEC4
@   - Called from 6 known site(s)
@ ======================================================================
wifi_hw_023A1A94:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A1A94 f84f2de9
    mov      fp, r0                   @ 023A1A98 00b0a0e1
    mov      r7, #0                   @ 023A1A9C 0070a0e3
    bl       sub_0239CEC4             @ 023A1AA0 07edffeb
    cmp      r0, #0                   @ 023A1AA4 000050e3
    beq      loc_023A1B80             @ 023A1AA8 3400000a
    mov      r8, r7                   @ 023A1AAC 0780a0e1

@ ======================================================================
@ wifi_hw_023A1AB0  [arm]  addr=0x023A1AB0 size=0xDC  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: wifi_hw_0239C9AC, wifi_hw_0239C920, sub_023A0C48, wifi_hw_023A1AB0
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A1AB0:
    .arm
    ldr      r0, [pc, #0xd0]          @ 023A1AB0 d0009fe5
    mov      r1, #0xc                 @ 023A1AB4 0c10a0e3
    ldr      r2, [r0]                 @ 023A1AB8 002090e5
    mul      sl, r8, r1               @ 023A1ABC 98010ae0
    sub      r0, r1, #0xd             @ 023A1AC0 0d0041e2
    add      r1, r2, sl               @ 023A1AC4 0a1082e0
    ldr      r5, [r1, #0x194]         @ 023A1AC8 945191e5
    cmp      r5, r0                   @ 023A1ACC 000055e1
    beq      loc_023A1B74             @ 023A1AD0 2700000a
    mov      r0, #0x14                @ 023A1AD4 1400a0e3
    mul      sb, r8, r0               @ 023A1AD8 980009e0
    mvn      r4, #0                   @ 023A1ADC 0040e0e3
loc_023A1AE0:
    mov      r0, r5                   @ 023A1AE0 0500a0e1
    bl       #0x33a88d8               @ 023A1AE4 7b1b40eb
    add      r6, r5, #0x10            @ 023A1AE8 106085e2
    ldrh     r1, [r6, #2]             @ 023A1AEC b210d6e1
    str      r0, [sp]                 @ 023A1AF0 00008de5
    cmp      r1, fp                   @ 023A1AF4 0b0051e1
    bne      loc_023A1B64             @ 023A1AF8 1900001a
    cmp      r8, #1                   @ 023A1AFC 010058e3
    ldrne    r0, [pc, #0x80]          @ 023A1B00 80009f15
    ldrne    r0, [r0]                 @ 023A1B04 00009015
    addne    r0, sb, r0               @ 023A1B08 00008910
    ldrne    r0, [r0, #0x438]         @ 023A1B0C 38049015
    cmpne    r6, r0                   @ 023A1B10 00005611
    bne      loc_023A1B34             @ 023A1B14 0600001a
    mov      r0, r6                   @ 023A1B18 0600a0e1
    bl       wifi_hw_0239C9AC         @ 023A1B1C a2ebffeb
    mov      r1, #0                   @ 023A1B20 0010a0e3
    mov      r0, r6                   @ 023A1B24 0600a0e1
    strh     r1, [r6, #2]             @ 023A1B28 b210c6e1
    bl       wifi_hw_0239C920         @ 023A1B2C 7bebffeb
    b        loc_023A1B64             @ 023A1B30 0b0000ea
loc_023A1B34:
    mov      r0, #2                   @ 023A1B34 0200a0e3
    strh     r0, [r6, #8]             @ 023A1B38 b800c6e1
    mov      r0, r6                   @ 023A1B3C 0600a0e1
    bl       wifi_hw_0239C9AC         @ 023A1B40 99ebffeb
    ldr      r0, [pc, #0x3c]          @ 023A1B44 3c009fe5
    mov      r1, r5                   @ 023A1B48 0510a0e1
    ldr      r0, [r0]                 @ 023A1B4C 000090e5
    add      r0, r0, #0x194           @ 023A1B50 650f80e2
    add      r0, r0, sl               @ 023A1B54 0a0080e0
    bl       sub_023A0C48             @ 023A1B58 3afcffeb
    cmp      r7, #0                   @ 023A1B5C 000057e3
    moveq    r7, #1                   @ 023A1B60 0170a003
loc_023A1B64:
    ldr      r5, [sp]                 @ 023A1B64 00509de5
    mov      r0, r5                   @ 023A1B68 0500a0e1
    cmp      r0, r4                   @ 023A1B6C 040050e1
    bne      loc_023A1AE0             @ 023A1B70 daffff1a
loc_023A1B74:
    add      r8, r8, #1               @ 023A1B74 018088e2
    cmp      r8, #3                   @ 023A1B78 030058e3
    blo      wifi_hw_023A1AB0         @ 023A1B7C cbffff3a
loc_023A1B80:
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A1B80 f84fbde8
    bx       lr                       @ 023A1B84 1eff2fe1
    .word    0x0380FFF4          @ 023A1B88

@ ======================================================================
@ sub_023A1B8C  [arm]  addr=0x023A1B8C size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_023A1C30
@   - Called from 2 known site(s)
@ ======================================================================
sub_023A1B8C:
    .arm
    push     {r3, r4, r5, lr}         @ 023A1B8C 38402de9
    ldr      r4, [pc, #0xa0]          @ 023A1B90 a0409fe5
    ldrh     r1, [r0]                 @ 023A1B94 b010d0e1
    ldr      r2, [r4]                 @ 023A1B98 002094e5
    tst      r1, #1                   @ 023A1B9C 010011e3
    beq      loc_023A1BE0             @ 023A1BA0 0e00000a
    add      r0, r2, #0x300           @ 023A1BA4 030c82e2
    ldrh     r0, [r0, #0x22]          @ 023A1BA8 b202d0e1
    mov      r5, #1                   @ 023A1BAC 0150a0e3
    cmp      r0, #1                   @ 023A1BB0 010050e3
    bls      thunk_023A1C30           @ 023A1BB4 1d00009a
    b        loc_023A1BC8             @ 023A1BB8 020000ea

@ ======================================================================
@ sub_023A1BBC  [arm]  addr=0x023A1BBC size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_hw_023A1A94, sub_023A1BBC, sub_0239C6DC, sub_0239CDB8, wifi_hw_0239CA18, wifi_hw_023A183C
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A1BBC:
    .arm
    mov      r0, r5                   @ 023A1BBC 0500a0e1
    bl       wifi_hw_023A1A94         @ 023A1BC0 b3ffffeb
    add      r5, r5, #1               @ 023A1BC4 015085e2
loc_023A1BC8:
    ldr      r0, [r4]                 @ 023A1BC8 000094e5
    add      r0, r0, #0x300           @ 023A1BCC 030c80e2
    ldrh     r0, [r0, #0x22]          @ 023A1BD0 b202d0e1
    cmp      r5, r0                   @ 023A1BD4 000055e1
    blo      sub_023A1BBC             @ 023A1BD8 f7ffff3a
    b        thunk_023A1C30           @ 023A1BDC 130000ea
loc_023A1BE0:
    bl       sub_0239C6DC             @ 023A1BE0 bdeaffeb
    mov      r4, r0                   @ 023A1BE4 0040a0e1
    cmp      r4, #0xff                @ 023A1BE8 ff0054e3
    beq      loc_023A1BF4             @ 023A1BEC 0000000a
    bl       wifi_hw_023A1A94         @ 023A1BF0 a7ffffeb
loc_023A1BF4:
    ldr      r0, [pc, #0x3c]          @ 023A1BF4 3c009fe5
    ldr      r0, [r0]                 @ 023A1BF8 000090e5
    add      r0, r0, #0x300           @ 023A1BFC 030c80e2
    ldrh     r0, [r0, #0x2e]          @ 023A1C00 be02d0e1
    cmp      r0, #1                   @ 023A1C04 010050e3
    bne      thunk_023A1C30           @ 023A1C08 0800001a
    mov      r0, r4                   @ 023A1C0C 0400a0e1
    bl       sub_0239CDB8             @ 023A1C10 68ecffeb
    cmp      r0, #0x40                @ 023A1C14 400050e3
    bne      thunk_023A1C30           @ 023A1C18 0400001a
    lsl      r0, r4, #0x10            @ 023A1C1C 0408a0e1
    lsr      r0, r0, #0x10            @ 023A1C20 2008a0e1
    mov      r1, #0x20                @ 023A1C24 2010a0e3
    bl       wifi_hw_0239CA18         @ 023A1C28 7aebffeb
    bl       wifi_hw_023A183C         @ 023A1C2C 02ffffeb

@ ======================================================================
@ thunk_023A1C30  [arm]  addr=0x023A1C30 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023A1C30:
    .arm
    pop      {r3, r4, r5, lr}         @ 023A1C30 3840bde8
    bx       lr                       @ 023A1C34 1eff2fe1
    .word    0x0380FFF4          @ 023A1C38

