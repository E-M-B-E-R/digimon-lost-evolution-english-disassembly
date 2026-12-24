@ FILE 080_display_020E1574.s  addr=0x020E1574-0x020E64B0  category=display
@ Mostly: Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ display_020E1574  [arm]  addr=0x020E1574 size=0x5C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020CA784, mode_change, resource_ref_acquire
@   - Called from 1 known site(s)
@ ======================================================================
display_020E1574:
    .arm
    push     {r4, lr}                 @ 020E1574 10402de9
    ldr      r3, [pc, #0x4c]          @ 020E1578 4c309fe5
    mov      r4, #0                   @ 020E157C 0040a0e3
    ldr      r1, [r3, #0x1c]          @ 020E1580 1c1093e5
    mov      r0, r4                   @ 020E1584 0400a0e1
    ldr      r2, [r1, #0x1c]          @ 020E1588 1c2091e5
    mov      r1, #5                   @ 020E158C 0510a0e3
    add      r2, r2, #0x200           @ 020E1590 022c82e2
    strh     r4, [r2, #0x3c]          @ 020E1594 bc43c2e1
    ldr      r2, [r3, #0x1c]          @ 020E1598 1c2093e5
    ldr      r2, [r2, #0x1c]          @ 020E159C 1c2092e5
    add      r2, r2, #0x200           @ 020E15A0 022c82e2
    strh     r4, [r2, #0x3e]          @ 020E15A4 be43c2e1
    ldr      r2, [r3, #0x1c]          @ 020E15A8 1c2093e5
    ldr      r2, [r2, #0x1c]          @ 020E15AC 1c2092e5
    add      r2, r2, #0x184           @ 020E15B0 612f82e2
    bl       sub_020CA784             @ 020E15B4 72a4ffeb
    mov      r0, #8                   @ 020E15B8 0800a0e3
    bl       mode_change              @ 020E15BC 5289feeb
    mov      r0, r4                   @ 020E15C0 0400a0e1
    bl       resource_ref_acquire     @ 020E15C4 d89dfeeb
    pop      {r4, pc}                 @ 020E15C8 1080bde8
    .word    0x0223B3C4          @ 020E15CC

@ ======================================================================
@ sub_020E15D0  [arm]  addr=0x020E15D0 size=0xE0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E1838, sub_020CA888, gfx_draw_clipped, sub_020892D0, sub_02089218, alloc_count_dec, heap_free, resource_ref_release ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E15D0:
    .arm
    push     {r4, r5, lr}             @ 020E15D0 30402de9
    sub      sp, sp, #0xc             @ 020E15D4 0cd04de2
    bl       sub_020E1838             @ 020E15D8 960000eb
    ldr      r5, [pc, #0xc4]          @ 020E15DC c4509fe5
    mov      r4, #0                   @ 020E15E0 0040a0e3
    ldr      r1, [r5, #0x1c]          @ 020E15E4 1c1095e5
    mov      r0, r4                   @ 020E15E8 0400a0e1
    ldr      r2, [r1, #0x1c]          @ 020E15EC 1c2091e5
    mov      r1, #5                   @ 020E15F0 0510a0e3
    add      r2, r2, #0x184           @ 020E15F4 612f82e2
    bl       sub_020CA888             @ 020E15F8 a2a4ffeb
    mov      r0, #0x20                @ 020E15FC 2000a0e3
    str      r0, [sp]                 @ 020E1600 00008de5
    mov      r0, #0x18                @ 020E1604 1800a0e3
    stmib    sp, {r0, r4}             @ 020E1608 11008de9
    mov      r1, r4                   @ 020E160C 0410a0e1
    mov      r2, r4                   @ 020E1610 0420a0e1
    mov      r3, r4                   @ 020E1614 0430a0e1
    mov      r0, #1                   @ 020E1618 0100a0e3
    bl       gfx_draw_clipped         @ 020E161C b46ffeeb
    ldr      r0, [r5, #0x1c]          @ 020E1620 1c0095e5
    ldr      r1, [r0, #0x1c]          @ 020E1624 1c1090e5
    add      r0, r1, #0x200           @ 020E1628 020c81e2
    ldrsh    r0, [r0, #0x44]          @ 020E162C f404d0e1
    cmp      r0, #0                   @ 020E1630 000050e3
    beq      loc_020E1660             @ 020E1634 0900000a
    add      r0, r1, #0x19c           @ 020E1638 670f81e2
    bl       sub_020892D0             @ 020E163C 239ffeeb
    ldr      r0, [r5, #0x1c]          @ 020E1640 1c0095e5
    ldr      r0, [r0, #0x1c]          @ 020E1644 1c0090e5
    add      r0, r0, #0x19c           @ 020E1648 670f80e2
    bl       sub_02089218             @ 020E164C f19efeeb
    ldr      r0, [r5, #0x1c]          @ 020E1650 1c0095e5
    ldr      r0, [r0, #0x1c]          @ 020E1654 1c0090e5
    add      r0, r0, #0x200           @ 020E1658 020c80e2
    strh     r4, [r0, #0x44]          @ 020E165C b444c0e1
loc_020E1660:
    ldr      r0, [pc, #0x40]          @ 020E1660 40009fe5
    ldr      r0, [r0, #0x1c]          @ 020E1664 1c0090e5
    ldr      r4, [r0, #0x1c]          @ 020E1668 1c4090e5
    cmp      r4, #0                   @ 020E166C 000054e3
    beq      loc_020E168C             @ 020E1670 0500000a
    beq      loc_020E167C             @ 020E1674 0000000a
    bl       alloc_count_dec          @ 020E1678 ac62feeb
loc_020E167C:
    ldr      r0, [pc, #0x28]          @ 020E167C 28009fe5
    mov      r1, r4                   @ 020E1680 0410a0e1
    ldr      r0, [r0]                 @ 020E1684 000090e5
    bl       heap_free                @ 020E1688 1b1cfdeb
loc_020E168C:
    ldr      r1, [pc, #0x14]          @ 020E168C 14109fe5
    mov      r0, #0                   @ 020E1690 0000a0e3
    str      r0, [r1, #0x1c]          @ 020E1694 1c0081e5
    bl       resource_ref_release     @ 020E1698 c19dfeeb
    bl       display_02083B54         @ 020E169C 2c89feeb
    add      sp, sp, #0xc             @ 020E16A0 0cd08de2
    pop      {r4, r5, pc}             @ 020E16A4 3080bde8
    .word    0x0223B3C4          @ 020E16A8
    .word    0x02173614          @ 020E16AC

@ ======================================================================
@ sub_020E16B0  [arm]  addr=0x020E16B0 size=0x188  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02088128, sub_02087A48, sub_020881FC, thunk_02088E5C, sub_0208927C, sub_020892A4, sub_020892D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E16B0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020E16B0 f0472de9
    sub      sp, sp, #0x48            @ 020E16B4 48d04de2
    ldr      r4, [pc, #0x174]         @ 020E16B8 74419fe5
    mov      sb, r0                   @ 020E16BC 0090a0e1
    ldr      r0, [r4, #0x1c]          @ 020E16C0 1c0094e5
    mov      r8, r1                   @ 020E16C4 0180a0e1
    ldr      r1, [r0, #0x1c]          @ 020E16C8 1c1090e5
    add      r0, r1, #0x200           @ 020E16CC 020c81e2
    ldrsh    r0, [r0, #0x50]          @ 020E16D0 f005d0e1
    cmp      r0, #0                   @ 020E16D4 000050e3
    bne      loc_020E17F4             @ 020E16D8 4500001a
    mov      r6, #0x37                @ 020E16DC 3760a0e3
    mov      r7, #0                   @ 020E16E0 0070a0e3
    mov      r3, #0x26                @ 020E16E4 2630a0e3
    mov      r2, #0x20                @ 020E16E8 2020a0e3
    mov      r1, #5                   @ 020E16EC 0510a0e3
    mov      r0, r6                   @ 020E16F0 0600a0e1
    strh     r7, [sp, #0x10]          @ 020E16F4 b071cde1
    strh     r3, [sp, #0x12]          @ 020E16F8 b231cde1
    strh     r2, [sp, #0x14]          @ 020E16FC b421cde1
    strh     r1, [sp, #0x16]          @ 020E1700 b611cde1
    strh     r7, [sp, #0xc]           @ 020E1704 bc70cde1
    strh     r7, [sp, #0xe]           @ 020E1708 be70cde1
    bl       thunk_02088128           @ 020E170C 859afeeb
    mov      r5, #7                   @ 020E1710 0750a0e3
    mov      sl, #1                   @ 020E1714 01a0a0e3
    add      r0, sp, #0x10            @ 020E1718 10008de2
    str      r5, [sp]                 @ 020E171C 00508de5
    str      r0, [sp, #4]             @ 020E1720 04008de5
    add      r2, sp, #0xc             @ 020E1724 0c208de2
    str      r2, [sp, #8]             @ 020E1728 08208de5
    mov      r0, r7                   @ 020E172C 0700a0e1
    mov      r1, sl                   @ 020E1730 0a10a0e1
    mov      r2, r6                   @ 020E1734 0620a0e1
    mov      r3, r7                   @ 020E1738 0730a0e1
    bl       sub_02087A48             @ 020E173C c198feeb
    mov      r0, r6                   @ 020E1740 0600a0e1
    bl       sub_020881FC             @ 020E1744 ac9afeeb
    mov      r0, #8                   @ 020E1748 0800a0e3
    str      r0, [sp, #0x28]          @ 020E174C 28008de5
    mov      r0, #0xd                 @ 020E1750 0d00a0e3
    str      r0, [sp, #0x30]          @ 020E1754 30008de5
    mov      r0, #0x80                @ 020E1758 8000a0e3
    str      r0, [sp, #0x34]          @ 020E175C 34008de5
    mov      r0, #0x1c                @ 020E1760 1c00a0e3
    strh     r0, [sp, #0x38]          @ 020E1764 b803cde1
    mov      r0, #4                   @ 020E1768 0400a0e3
    strh     r0, [sp, #0x3a]          @ 020E176C ba03cde1
    mov      r0, #2                   @ 020E1770 0200a0e3
    str      r5, [sp, #0x2c]          @ 020E1774 2c508de5
    sub      r5, sl, #2               @ 020E1778 02504ae2
    strh     r0, [sp, #0x3c]          @ 020E177C bc03cde1
    ldr      r0, [r4, #0x1c]          @ 020E1780 1c0094e5
    str      r7, [sp, #0x18]          @ 020E1784 18708de5
    str      sl, [sp, #0x1c]          @ 020E1788 1ca08de5
    str      r7, [sp, #0x20]          @ 020E178C 20708de5
    str      r5, [sp, #0x24]          @ 020E1790 24508de5
    strh     r7, [sp, #0x3e]          @ 020E1794 be73cde1
    strh     r7, [sp, #0x40]          @ 020E1798 b074cde1
    ldr      r0, [r0, #0x1c]          @ 020E179C 1c0090e5
    add      r1, sp, #0x18            @ 020E17A0 18108de2
    add      r0, r0, #0x254           @ 020E17A4 950f80e2
    bl       thunk_02088E5C           @ 020E17A8 ab9dfeeb
    ldr      r0, [r4, #0x1c]          @ 020E17AC 1c0094e5
    mov      r2, r8                   @ 020E17B0 0820a0e1
    ldr      r6, [r0, #0x1c]          @ 020E17B4 1c6090e5
    mov      r1, r7                   @ 020E17B8 0710a0e1
    mov      r3, r7                   @ 020E17BC 0730a0e1
    stm      sp, {r5, sb}             @ 020E17C0 20028de8
    add      r0, r6, #0x254           @ 020E17C4 950f86e2
    bl       sub_0208927C             @ 020E17C8 ab9efeeb
    add      r0, r6, #0x254           @ 020E17CC 950f86e2
    bl       sub_020892A4             @ 020E17D0 b39efeeb
    ldr      r0, [r4, #0x1c]          @ 020E17D4 1c0094e5
    add      sp, sp, #0x48            @ 020E17D8 48d08de2
    ldr      r0, [r0, #0x1c]          @ 020E17DC 1c0090e5
    add      r0, r0, #0x200           @ 020E17E0 020c80e2
    ldrsh    r1, [r0, #0x50]          @ 020E17E4 f015d0e1
    add      r1, r1, #1               @ 020E17E8 011081e2
    strh     r1, [r0, #0x50]          @ 020E17EC b015c0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020E17F0 f087bde8
loc_020E17F4:
    add      r0, r1, #0x254           @ 020E17F4 950f81e2
    bl       sub_020892D0             @ 020E17F8 b49efeeb
    ldr      r0, [r4, #0x1c]          @ 020E17FC 1c0094e5
    mov      r1, #0                   @ 020E1800 0010a0e3
    ldr      r4, [r0, #0x1c]          @ 020E1804 1c4090e5
    mvn      r0, #0                   @ 020E1808 0000e0e3
    str      r0, [sp]                 @ 020E180C 00008de5
    mov      r2, r8                   @ 020E1810 0820a0e1
    mov      r3, r1                   @ 020E1814 0130a0e1
    add      r0, r4, #0x254           @ 020E1818 950f84e2
    str      sb, [sp, #4]             @ 020E181C 04908de5
    bl       sub_0208927C             @ 020E1820 959efeeb
    add      r0, r4, #0x254           @ 020E1824 950f84e2
    bl       sub_020892A4             @ 020E1828 9d9efeeb
    add      sp, sp, #0x48            @ 020E182C 48d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020E1830 f087bde8
    .word    0x0223B3C4          @ 020E1834

@ ======================================================================
@ sub_020E1838  [arm]  addr=0x020E1838 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_02089218, gfx_draw_clipped
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E1838:
    .arm
    push     {r3, r4, lr}             @ 020E1838 18402de9
    sub      sp, sp, #0xc             @ 020E183C 0cd04de2
    ldr      r4, [pc, #0x70]          @ 020E1840 70409fe5
    ldr      r0, [r4, #0x1c]          @ 020E1844 1c0094e5
    ldr      r1, [r0, #0x1c]          @ 020E1848 1c1090e5
    add      r0, r1, #0x200           @ 020E184C 020c81e2
    ldrsh    r0, [r0, #0x50]          @ 020E1850 f005d0e1
    cmp      r0, #0                   @ 020E1854 000050e3
    addeq    sp, sp, #0xc             @ 020E1858 0cd08d02
    popeq    {r3, r4, pc}             @ 020E185C 1880bd08
    add      r0, r1, #0x254           @ 020E1860 950f81e2
    bl       sub_020892D0             @ 020E1864 999efeeb
    ldr      r0, [r4, #0x1c]          @ 020E1868 1c0094e5
    ldr      r0, [r0, #0x1c]          @ 020E186C 1c0090e5
    add      r0, r0, #0x254           @ 020E1870 950f80e2
    bl       sub_02089218             @ 020E1874 679efeeb
    mov      r0, #0                   @ 020E1878 0000a0e3
    ldr      r1, [r4, #0x1c]          @ 020E187C 1c1094e5
    mov      r3, #0x20                @ 020E1880 2030a0e3
    ldr      r1, [r1, #0x1c]          @ 020E1884 1c1091e5
    mov      r2, #5                   @ 020E1888 0520a0e3
    add      r1, r1, #0x200           @ 020E188C 021c81e2
    strh     r0, [r1, #0x50]          @ 020E1890 b005c1e1
    str      r3, [sp]                 @ 020E1894 00308de5
    str      r2, [sp, #4]             @ 020E1898 04208de5
    mov      r2, r0                   @ 020E189C 0020a0e1
    mov      r3, r0                   @ 020E18A0 0030a0e1
    mov      r1, #1                   @ 020E18A4 0110a0e3
    str      r0, [sp, #8]             @ 020E18A8 08008de5
    bl       gfx_draw_clipped         @ 020E18AC 106ffeeb
    add      sp, sp, #0xc             @ 020E18B0 0cd08de2
    pop      {r3, r4, pc}             @ 020E18B4 1880bde8
    .word    0x0223B3C4          @ 020E18B8

@ ======================================================================
@ sub_020E18BC  [arm]  addr=0x020E18BC size=0x1E0  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02088128, sub_02087A48, sub_020881FC, sub_020CA7D4, sub_020CA964, sub_020CA930, sub_020797EC, sub_0208BFE0 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E18BC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020E18BC f84f2de9
    sub      sp, sp, #0x98            @ 020E18C0 98d04de2
    ldr      r8, [pc, #0xd70]         @ 020E18C4 708d9fe5
    mov      sb, #0xa                 @ 020E18C8 0a90a0e3
    ldr      r0, [r8, #0x1c]          @ 020E18CC 1c0098e5
    mov      r6, #3                   @ 020E18D0 0360a0e3
    ldr      r2, [r0, #0x1c]          @ 020E18D4 1c2090e5
    mov      r4, #2                   @ 020E18D8 0240a0e3
    add      r1, r2, #0x200           @ 020E18DC 021c82e2
    ldrsh    r1, [r1, #0x3c]          @ 020E18E0 fc13d1e1
    mov      r5, #1                   @ 020E18E4 0150a0e3
    mov      r7, #0                   @ 020E18E8 0070a0e3
    cmp      r1, #0                   @ 020E18EC 000051e3
    bne      loc_020E1A1C             @ 020E18F0 4900001a
    mov      sb, #0xcb                @ 020E18F4 cb90a0e3
    mov      r0, sb                   @ 020E18F8 0900a0e1
    bl       thunk_02088128           @ 020E18FC 099afeeb
    str      r7, [sp]                 @ 020E1900 00708de5
    str      r7, [sp, #4]             @ 020E1904 04708de5
    mov      r0, r7                   @ 020E1908 0700a0e1
    mov      r1, r6                   @ 020E190C 0610a0e1
    mov      r2, sb                   @ 020E1910 0920a0e1
    mov      r3, r7                   @ 020E1914 0730a0e1
    str      r7, [sp, #8]             @ 020E1918 08708de5
    bl       sub_02087A48             @ 020E191C 4998feeb
    str      r7, [sp]                 @ 020E1920 00708de5
    str      r7, [sp, #4]             @ 020E1924 04708de5
    mov      r0, r5                   @ 020E1928 0500a0e1
    mov      r1, r6                   @ 020E192C 0610a0e1
    mov      r2, sb                   @ 020E1930 0920a0e1
    mov      r3, r7                   @ 020E1934 0730a0e1
    str      r7, [sp, #8]             @ 020E1938 08708de5
    bl       sub_02087A48             @ 020E193C 4198feeb
    mov      r0, sb                   @ 020E1940 0900a0e1
    bl       sub_020881FC             @ 020E1944 2c9afeeb
    mov      r0, #0x65                @ 020E1948 6500a0e3
    str      r0, [sp, #0x74]          @ 020E194C 74008de5
    mov      r0, #0x10                @ 020E1950 1000a0e3
    strb     r0, [sp, #0x8c]          @ 020E1954 8c00cde5
    mov      r0, #8                   @ 020E1958 0800a0e3
    str      r0, [sp, #0x78]          @ 020E195C 78008de5
    mov      r0, #0xa8                @ 020E1960 a800a0e3
    strb     r4, [sp, #0x8d]          @ 020E1964 8d40cde5
    mov      r4, #0xf                 @ 020E1968 0f40a0e3
    str      r7, [sp, #0x84]          @ 020E196C 84708de5
    str      r0, [sp, #0x7c]          @ 020E1970 7c008de5
    str      r7, [sp]                 @ 020E1974 00708de5
    add      sb, sp, #0x74            @ 020E1978 74908de2
    str      sb, [sp, #4]             @ 020E197C 04908de5
    add      r1, r0, #0xb00           @ 020E1980 0b1c80e2
    ldr      r0, [r8, #0x1c]          @ 020E1984 1c0098e5
    mov      r2, r7                   @ 020E1988 0720a0e1
    ldr      r0, [r0, #0x1c]          @ 020E198C 1c0090e5
    mov      r3, r4                   @ 020E1990 0430a0e1
    add      r0, r0, #0x194           @ 020E1994 650f80e2
    bl       sub_020CA7D4             @ 020E1998 8da3ffeb
    ldr      r0, [r8, #0x1c]          @ 020E199C 1c0098e5
    mov      r1, r7                   @ 020E19A0 0710a0e1
    ldr      r0, [r0, #0x1c]          @ 020E19A4 1c0090e5
    add      r0, r0, #0x194           @ 020E19A8 650f80e2
    bl       sub_020CA964             @ 020E19AC eca3ffeb
    ldr      r0, [r8, #0x1c]          @ 020E19B0 1c0098e5
    mov      r1, r6                   @ 020E19B4 0610a0e1
    ldr      r0, [r0, #0x1c]          @ 020E19B8 1c0090e5
    add      r0, r0, #0x194           @ 020E19BC 650f80e2
    bl       sub_020CA930             @ 020E19C0 daa3ffeb
    mov      r0, #0x30                @ 020E19C4 3000a0e3
    strb     r6, [sp, #0x8d]          @ 020E19C8 8d60cde5
    str      r7, [sp, #0x84]          @ 020E19CC 84708de5
    str      r7, [sp, #0x78]          @ 020E19D0 78708de5
    str      r7, [sp, #0x7c]          @ 020E19D4 7c708de5
    strb     r0, [sp, #0x8c]          @ 020E19D8 8c00cde5
    stm      sp, {r7, sb}             @ 020E19DC 80028de8
    ldr      r0, [r8, #0x1c]          @ 020E19E0 1c0098e5
    ldr      r1, [pc, #0xc54]         @ 020E19E4 541c9fe5
    ldr      r0, [r0, #0x1c]          @ 020E19E8 1c0090e5
    mov      r2, r5                   @ 020E19EC 0520a0e1
    mov      r3, r4                   @ 020E19F0 0430a0e1
    add      r0, r0, #0x198           @ 020E19F4 660f80e2
    bl       sub_020CA7D4             @ 020E19F8 75a3ffeb
    mov      r0, r6                   @ 020E19FC 0600a0e1
    mov      r1, r7                   @ 020E1A00 0710a0e1
    mov      r2, r7                   @ 020E1A04 0720a0e1
    mov      r3, #0x14                @ 020E1A08 1430a0e3
    bl       sub_020797EC             @ 020E1A0C 765ffeeb
    mov      r0, r7                   @ 020E1A10 0700a0e1
    bl       sub_0208BFE0             @ 020E1A14 71a9feeb
    b        loc_020E1DC0             @ 020E1A18 e80000ea
loc_020E1A1C:
    cmp      r1, #1                   @ 020E1A1C 010051e3
    bne      loc_020E1A38             @ 020E1A20 0400001a
    mov      r0, r7                   @ 020E1A24 0700a0e1
    bl       sub_02079920             @ 020E1A28 bc5ffeeb
    cmp      r0, #0                   @ 020E1A2C 000050e3
    beq      loc_020E2058             @ 020E1A30 8801000a
    b        loc_020E1DC0             @ 020E1A34 e10000ea
loc_020E1A38:
    cmp      r1, #2                   @ 020E1A38 020051e3
    bne      loc_020E1A54             @ 020E1A3C 0400001a
    mov      r0, #0x1d                @ 020E1A40 1d00a0e3
    mov      r1, #0x1e                @ 020E1A44 1e10a0e3
    mov      r2, #0x1f                @ 020E1A48 1f20a0e3
    mov      r3, r7                   @ 020E1A4C 0730a0e1
    b        loc_020E1B84             @ 020E1A50 4b0000ea
loc_020E1A54:
    cmp      r1, #3                   @ 020E1A54 030051e3
    bne      loc_020E1B3C             @ 020E1A58 3700001a
    bl       sub_0209AB68             @ 020E1A5C 41e4feeb
    cmp      r0, #0                   @ 020E1A60 000050e3
    beq      loc_020E2058             @ 020E1A64 7b01000a
    ldr      r0, [r8, #0x1c]          @ 020E1A68 1c0098e5
    ldr      r1, [r0, #0x1c]          @ 020E1A6C 1c1090e5
    ldr      r0, [r1, #0x180]         @ 020E1A70 800191e5
    cmp      r0, #0                   @ 020E1A74 000050e3
    bne      loc_020E1ADC             @ 020E1A78 1700001a
    add      r0, r1, #0x200           @ 020E1A7C 020c81e2
    strh     sb, [r0, #0x3c]          @ 020E1A80 bc93c0e1
    ldr      r0, [r8, #0x1c]          @ 020E1A84 1c0098e5
    ldr      r1, [r0, #0x1c]          @ 020E1A88 1c1090e5
    rsb      r0, r5, #0x204           @ 020E1A8C 810f65e2
    add      r1, r1, #0x200           @ 020E1A90 021c81e2
    strh     r5, [r1, #0x46]          @ 020E1A94 b654c1e1
    mov      r1, r4                   @ 020E1A98 0410a0e1

@ ======================================================================
@ sub_020E1A9C  [thumb]  addr=0x020E1A9C size=0x11C  category=unknown
@   - General logic (not yet identified)
@   - Calls: save_digimon_find_slot, save_digimon_get, sub_020797EC, sub_0208C0D0, sub_02079920, task_get_current, sub_02079118, sub_020CA964 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E1A9C:
    .thumb
    push     {r2, r5, r7, lr}         @ 020E1A9C a4b5
    .hword   0xEBFE              @ 020E1A9E
    .word    0xE598001C          @ 020E1AA0
    .word    0xE1A01007          @ 020E1AA4
    .word    0xE590001C          @ 020E1AA8
    .word    0xE2800C02          @ 020E1AAC
    .word    0xE1C014BA          @ 020E1AB0
    .word    0xE598001C          @ 020E1AB4
    .word    0xE590001C          @ 020E1AB8
    .word    0xE2800C02          @ 020E1ABC
    .word    0xE1D024FA          @ 020E1AC0
    .word    0xE1C024B8          @ 020E1AC4
    .word    0xE598001C          @ 020E1AC8
    .word    0xE590001C          @ 020E1ACC
    .word    0xE2800F65          @ 020E1AD0
    .word    0xEBFFA3A2          @ 020E1AD4
    .word    0xEA00015E          @ 020E1AD8
    .arm
loc_020E1ADC:
    ldr      r0, [r1, #0x22c]         @ 020E1ADC 2c0291e5
    ldr      r1, [r1, #0x230]         @ 020E1AE0 301291e5
    bl       save_digimon_find_slot   @ 020E1AE4 c530ffeb
    bl       save_digimon_get         @ 020E1AE8 dd30ffeb
    ldr      r1, [r8, #0x1c]          @ 020E1AEC 1c1098e5
    mov      r4, #0x14                @ 020E1AF0 1440a0e3
    ldr      r1, [r1, #0x1c]          @ 020E1AF4 1c1091e5
    mov      r3, r4                   @ 020E1AF8 0430a0e1
    str      r0, [r1, #0x24c]         @ 020E1AFC 4c0281e5
    ldr      r0, [r8, #0x1c]          @ 020E1B00 1c0098e5
    mov      r2, r7                   @ 020E1B04 0720a0e1
    ldr      r1, [r0, #0x1c]          @ 020E1B08 1c1090e5
    mov      r0, r6                   @ 020E1B0C 0600a0e1
    ldr      r5, [r1, #0x24c]         @ 020E1B10 4c5291e5
    mov      r1, #1                   @ 020E1B14 0110a0e3
    strb     r2, [r5, #0x21]          @ 020E1B18 2120c5e5
    bl       sub_020797EC             @ 020E1B1C 325ffeeb
    sub      r0, r4, #0x15            @ 020E1B20 150044e2
    bl       sub_0208C0D0             @ 020E1B24 69a9feeb
    ldr      r0, [r8, #0x1c]          @ 020E1B28 1c0098e5
    mov      r1, #4                   @ 020E1B2C 0410a0e3
    ldr      r0, [r0, #0x1c]          @ 020E1B30 1c0090e5
    add      r0, r0, #0x200           @ 020E1B34 020c80e2
    b        loc_020E1DD4             @ 020E1B38 a50000ea
loc_020E1B3C:
    cmp      r1, #4                   @ 020E1B3C 040051e3
    bne      loc_020E1B60             @ 020E1B40 0600001a
    mov      r0, r7                   @ 020E1B44 0700a0e1
    bl       sub_02079920             @ 020E1B48 745ffeeb
    cmp      r0, #0                   @ 020E1B4C 000050e3
    beq      loc_020E2058             @ 020E1B50 4001000a
    bl       task_get_current         @ 020E1B54 795dfeeb
    bl       sub_02079118             @ 020E1B58 6e5dfeeb
    b        loc_020E2058             @ 020E1B5C 3d0100ea
loc_020E1B60:
    cmp      r1, #5                   @ 020E1B60 050051e3
    bne      loc_020E1B8C             @ 020E1B64 0800001a
    add      r0, r2, #0x194           @ 020E1B68 650f82e2
    mov      r1, r7                   @ 020E1B6C 0710a0e1
    bl       sub_020CA964             @ 020E1B70 7ba3ffeb
    mov      r0, #0x20                @ 020E1B74 2000a0e3
    mov      r1, #0x21                @ 020E1B78 2110a0e3
    mov      r2, #0x22                @ 020E1B7C 2220a0e3
    mov      r3, r5                   @ 020E1B80 0530a0e1
loc_020E1B84:
    bl       sub_020E2644             @ 020E1B84 ae0200eb
    b        loc_020E1DC0             @ 020E1B88 8c0000ea
loc_020E1B8C:
    cmp      r1, #6                   @ 020E1B8C 060051e3
    bne      loc_020E1C98             @ 020E1B90 4000001a
    bl       sub_0209AB68             @ 020E1B94 f3e3feeb
    cmp      r0, #0                   @ 020E1B98 000050e3
    beq      loc_020E2058             @ 020E1B9C 2d01000a
    ldr      r0, [r8, #0x1c]          @ 020E1BA0 1c0098e5
    ldr      r0, [r0, #0x1c]          @ 020E1BA4 1c0090e5
    ldr      r0, [r0, #0x180]         @ 020E1BA8 800190e5
    cmp      r0, #0                   @ 020E1BAC 000050e3
    bne      loc_020E1C24             @ 020E1BB0 1b00001a
    bl       sub_020B43A0             @ 020E1BB4 f949ffeb

@ ======================================================================
@ sub_020E1BB8  [thumb]  addr=0x020E1BB8 size=0x7B4  category=unknown
@   - Contains a loop
@   - Calls: sub_020B444C, msg_copy_string_pack1, sub_020E16B0, sub_020CA964, sub_020CA930, save_digimon_find_slot, save_digimon_get, sub_020B42D0 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E1BB8:
    .thumb
    push     {r1, r2, r3, r6, r7, lr} @ 020E1BB8 ceb5
    .hword   0xEBFE              @ 020E1BBA
    .word    0xE1A02007          @ 020E1BBC
    .word    0xE1A00006          @ 020E1BC0
    .word    0xE1A01005          @ 020E1BC4
    .word    0xE3A03014          @ 020E1BC8
    .word    0xEBFE5F06          @ 020E1BCC
    .word    0xE598001C          @ 020E1BD0
    .word    0xE3A02004          @ 020E1BD4
    .word    0xE590101C          @ 020E1BD8
    .word    0xE2420005          @ 020E1BDC
    .word    0xE2811C02          @ 020E1BE0
    .word    0xE1C123BC          @ 020E1BE4
    .word    0xEBFEA938          @ 020E1BE8
    .word    0xE598001C          @ 020E1BEC
    .word    0xE590101C          @ 020E1BF0
    .word    0xE591022C          @ 020E1BF4
    .word    0xE5911230          @ 020E1BF8
    .word    0xEBFF307F          @ 020E1BFC
    .word    0xEBFF3097          @ 020E1C00
    .word    0xE598101C          @ 020E1C04
    .word    0xE591101C          @ 020E1C08
    .word    0xE581024C          @ 020E1C0C
    .word    0xE598001C          @ 020E1C10
    .word    0xE590001C          @ 020E1C14
    .word    0xE590024C          @ 020E1C18
    .word    0xE5C07021          @ 020E1C1C
    .word    0xEA00010C          @ 020E1C20
    .arm
loc_020E1C24:
    mov      r0, r5                   @ 020E1C24 0500a0e1
    bl       sub_020B444C             @ 020E1C28 074affeb
    ldr      r0, [r8, #0x1c]          @ 020E1C2C 1c0098e5
    mov      r2, #0xb                 @ 020E1C30 0b20a0e3
    ldr      r1, [r0, #0x1c]          @ 020E1C34 1c1090e5
    mov      r0, #0x4a                @ 020E1C38 4a00a0e3
    add      r1, r1, #0x200           @ 020E1C3C 021c81e2
    strh     r2, [r1, #0x3c]          @ 020E1C40 bc23c1e1
    ldr      r1, [r8, #0x1c]          @ 020E1C44 1c1098e5
    mov      r2, #7                   @ 020E1C48 0720a0e3
    ldr      r1, [r1, #0x1c]          @ 020E1C4C 1c1091e5
    add      r1, r1, #0x2a4           @ 020E1C50 a91f81e2
    bl       msg_copy_string_pack1    @ 020E1C54 46a6ffeb
    ldr      r0, [r8, #0x1c]          @ 020E1C58 1c0098e5
    mov      r1, r7                   @ 020E1C5C 0710a0e1
    ldr      r0, [r0, #0x1c]          @ 020E1C60 1c0090e5
    add      r0, r0, #0x2a4           @ 020E1C64 a90f80e2
    bl       sub_020E16B0             @ 020E1C68 90feffeb
    ldr      r0, [r8, #0x1c]          @ 020E1C6C 1c0098e5
    mov      r1, r5                   @ 020E1C70 0510a0e1
    ldr      r0, [r0, #0x1c]          @ 020E1C74 1c0090e5
    add      r0, r0, #0x194           @ 020E1C78 650f80e2
    bl       sub_020CA964             @ 020E1C7C 38a3ffeb
    ldr      r0, [r8, #0x1c]          @ 020E1C80 1c0098e5
    mov      r1, r6                   @ 020E1C84 0610a0e1
    ldr      r0, [r0, #0x1c]          @ 020E1C88 1c0090e5
    add      r0, r0, #0x194           @ 020E1C8C 650f80e2
    bl       sub_020CA930             @ 020E1C90 26a3ffeb
    b        loc_020E2058             @ 020E1C94 ef0000ea
loc_020E1C98:
    cmp      r1, #0xa                 @ 020E1C98 0a0051e3
    bne      loc_020E1DDC             @ 020E1C9C 4e00001a
    mov      r3, #4                   @ 020E1CA0 0430a0e3
    mov      r2, #9                   @ 020E1CA4 0920a0e3
    mov      r1, #0x20                @ 020E1CA8 2010a0e3
    str      r7, [sp, #0x28]          @ 020E1CAC 28708de5
    str      r4, [sp, #0x2c]          @ 020E1CB0 2c408de5
    strh     r3, [sp, #0x30]          @ 020E1CB4 b033cde1
    strh     r2, [sp, #0x32]          @ 020E1CB8 b223cde1
    strh     r1, [sp, #0x34]          @ 020E1CBC b413cde1
    ldr      r1, [r0, #0x1c]          @ 020E1CC0 1c1090e5
    add      r1, r1, #0x200           @ 020E1CC4 021c81e2
    ldrsh    r1, [r1, #0x48]          @ 020E1CC8 f814d1e1
    strh     r5, [sp, #0x38]          @ 020E1CCC b853cde1
    strh     r1, [sp, #0x36]          @ 020E1CD0 b613cde1
    ldr      r1, [r0, #0x1c]          @ 020E1CD4 1c1090e5
    add      r1, r1, #0x200           @ 020E1CD8 021c81e2
    ldrsh    r1, [r1, #0x34]          @ 020E1CDC f413d1e1
    strh     r1, [sp, #0x3a]          @ 020E1CE0 ba13cde1
    ldr      r1, [r0, #0x1c]          @ 020E1CE4 1c1090e5
    add      r1, r1, #0x200           @ 020E1CE8 021c81e2
    ldrsh    r1, [r1, #0x36]          @ 020E1CEC f613d1e1
    strh     r1, [sp, #0x3c]          @ 020E1CF0 bc13cde1
    ldr      r1, [r0, #0x1c]          @ 020E1CF4 1c1090e5
    add      r1, r1, #0x200           @ 020E1CF8 021c81e2
    ldrsh    r1, [r1, #0x38]          @ 020E1CFC f813d1e1
    strh     r1, [sp, #0x3e]          @ 020E1D00 be13cde1
    ldr      r1, [r0, #0x1c]          @ 020E1D04 1c1090e5
    add      r1, r1, #0x200           @ 020E1D08 021c81e2
    ldrsh    r1, [r1, #0x3a]          @ 020E1D0C fa13d1e1
    strh     r1, [sp, #0x40]          @ 020E1D10 b014cde1
    ldr      r1, [r0, #0x1c]          @ 020E1D14 1c1090e5
    ldr      r0, [r1, #0x22c]         @ 020E1D18 2c0291e5
    ldr      r1, [r1, #0x230]         @ 020E1D1C 301291e5
    bl       save_digimon_find_slot   @ 020E1D20 3630ffeb
    bl       save_digimon_get         @ 020E1D24 4e30ffeb
    ldr      r2, [r8, #0x1c]          @ 020E1D28 1c2098e5
    add      r1, sp, #0x28            @ 020E1D2C 28108de2
    ldr      r2, [r2, #0x1c]          @ 020E1D30 1c2092e5
    str      r0, [r2, #0x24c]         @ 020E1D34 4c0282e5
    ldr      r2, [r8, #0x1c]          @ 020E1D38 1c2098e5
    rsb      r0, r5, #0x204           @ 020E1D3C 810f65e2
    ldr      r2, [r2, #0x1c]          @ 020E1D40 1c2092e5
    ldr      r2, [r2, #0x24c]         @ 020E1D44 4c2292e5
    ldrsh    r2, [r2, #0xc]           @ 020E1D48 fc20d2e1
    bl       sub_020B42D0             @ 020E1D4C 5f49ffeb
    bl       sub_020B43E4             @ 020E1D50 a349ffeb
    ldr      r1, [r8, #0x1c]          @ 020E1D54 1c1098e5
    ldr      r1, [r1, #0x1c]          @ 020E1D58 1c1091e5
    add      r0, r1, r0, lsl #1       @ 020E1D5C 800081e0
    add      r0, r0, #0x200           @ 020E1D60 020c80e2
    ldrsh    r0, [r0, #0x34]          @ 020E1D64 f403d0e1
    bl       sub_020929CC             @ 020E1D68 17c3feeb
    ldr      r0, [r8, #0x1c]          @ 020E1D6C 1c0098e5
    mov      r1, r5                   @ 020E1D70 0510a0e1
    ldr      r0, [r0, #0x1c]          @ 020E1D74 1c0090e5
    add      r0, r0, #0x194           @ 020E1D78 650f80e2
    bl       sub_020CA964             @ 020E1D7C f8a2ffeb
    ldr      r0, [r8, #0x1c]          @ 020E1D80 1c0098e5
    mov      r1, r6                   @ 020E1D84 0610a0e1
    ldr      r0, [r0, #0x1c]          @ 020E1D88 1c0090e5
    add      r0, r0, #0x194           @ 020E1D8C 650f80e2
    bl       sub_020CA930             @ 020E1D90 e6a2ffeb
    ldr      r1, [r8, #0x1c]          @ 020E1D94 1c1098e5
    mov      r0, #0x4a                @ 020E1D98 4a00a0e3
    ldr      r1, [r1, #0x1c]          @ 020E1D9C 1c1091e5
    mov      r2, #7                   @ 020E1DA0 0720a0e3
    add      r1, r1, #0x2a4           @ 020E1DA4 a91f81e2
    bl       msg_copy_string_pack1    @ 020E1DA8 f1a5ffeb
    ldr      r0, [r8, #0x1c]          @ 020E1DAC 1c0098e5
    mov      r1, r7                   @ 020E1DB0 0710a0e1
    ldr      r0, [r0, #0x1c]          @ 020E1DB4 1c0090e5
    add      r0, r0, #0x2a4           @ 020E1DB8 a90f80e2
    bl       sub_020E16B0             @ 020E1DBC 3bfeffeb
loc_020E1DC0:
    ldr      r0, [r8, #0x1c]          @ 020E1DC0 1c0098e5
    ldr      r0, [r0, #0x1c]          @ 020E1DC4 1c0090e5
    add      r0, r0, #0x200           @ 020E1DC8 020c80e2
    ldrsh    r1, [r0, #0x3c]          @ 020E1DCC fc13d0e1
    add      r1, r1, #1               @ 020E1DD0 011081e2
loc_020E1DD4:
    strh     r1, [r0, #0x3c]          @ 020E1DD4 bc13c0e1
    b        loc_020E2058             @ 020E1DD8 9e0000ea
loc_020E1DDC:
    cmp      r1, #0xb                 @ 020E1DDC 0b0051e3
    bne      loc_020E1E64             @ 020E1DE0 1f00001a
    bl       thunk_020B4420           @ 020E1DE4 8d49ffeb
    cmp      r0, #0                   @ 020E1DE8 000050e3
    beq      loc_020E2058             @ 020E1DEC 9900000a
    cmp      r0, #2                   @ 020E1DF0 020050e3
    beq      loc_020E1E24             @ 020E1DF4 0a00000a
    cmp      r0, #3                   @ 020E1DF8 030050e3
    bne      loc_020E1E54             @ 020E1DFC 1400001a
    mov      r0, r7                   @ 020E1E00 0700a0e1
    bl       sub_020B444C             @ 020E1E04 9049ffeb
    ldr      r0, [r8, #0x1c]          @ 020E1E08 1c0098e5
    mov      r1, #5                   @ 020E1E0C 0510a0e3
    ldr      r0, [r0, #0x1c]          @ 020E1E10 1c0090e5
    add      r0, r0, #0x200           @ 020E1E14 020c80e2
    strh     r1, [r0, #0x3c]          @ 020E1E18 bc13c0e1
    bl       sub_020E1838             @ 020E1E1C 85feffeb
    b        loc_020E2058             @ 020E1E20 8c0000ea
loc_020E1E24:
    ldr      r0, [r8, #0x1c]          @ 020E1E24 1c0098e5
    mov      r1, #0xc                 @ 020E1E28 0c10a0e3
    ldr      r0, [r0, #0x1c]          @ 020E1E2C 1c0090e5
    add      r0, r0, #0x200           @ 020E1E30 020c80e2
    strh     r1, [r0, #0x3c]          @ 020E1E34 bc13c0e1
    bl       sub_020B43E4             @ 020E1E38 6949ffeb
    ldr      r1, [r8, #0x1c]          @ 020E1E3C 1c1098e5
    ldr      r1, [r1, #0x1c]          @ 020E1E40 1c1091e5
    add      r1, r1, #0x200           @ 020E1E44 021c81e2
    strh     r0, [r1, #0x48]          @ 020E1E48 b804c1e1
loc_020E1E4C:
    bl       sub_020B43A0             @ 020E1E4C 5349ffeb
    b        loc_020E2058             @ 020E1E50 800000ea
loc_020E1E54:
    bl       sub_020B4430             @ 020E1E54 7549ffeb
    cmp      r0, #0                   @ 020E1E58 000050e3
    beq      loc_020E2058             @ 020E1E5C 7d00000a
    b        loc_020E2050             @ 020E1E60 7a0000ea
loc_020E1E64:
    cmp      r1, #0xc                 @ 020E1E64 0c0051e3
    bne      loc_020E1F80             @ 020E1E68 4400001a
    bl       sub_020B43C0             @ 020E1E6C 5349ffeb
    cmp      r0, #0                   @ 020E1E70 000050e3
    bne      loc_020E2058             @ 020E1E74 7700001a
    mov      r2, #4                   @ 020E1E78 0420a0e3
    mov      r5, #9                   @ 020E1E7C 0950a0e3
    mov      r1, #0x20                @ 020E1E80 2010a0e3
    ldr      r0, [r8, #0x1c]          @ 020E1E84 1c0098e5
    str      r7, [sp, #0xc]           @ 020E1E88 0c708de5
    str      r4, [sp, #0x10]          @ 020E1E8C 10408de5
    strh     r2, [sp, #0x14]          @ 020E1E90 b421cde1
    strh     r5, [sp, #0x16]          @ 020E1E94 b651cde1
    strh     r7, [sp, #0x1a]          @ 020E1E98 ba71cde1
    strh     r7, [sp, #0x1c]          @ 020E1E9C bc71cde1
    strh     r1, [sp, #0x18]          @ 020E1EA0 b811cde1
    ldr      r1, [r0, #0x1c]          @ 020E1EA4 1c1090e5
    ldr      r1, [r1, #0x24c]         @ 020E1EA8 4c1291e5
    ldrsh    r1, [r1, #0x46]          @ 020E1EAC f614d1e1
    strh     r1, [sp, #0x1e]          @ 020E1EB0 be11cde1
    ldr      r1, [r0, #0x1c]          @ 020E1EB4 1c1090e5
    ldr      r1, [r1, #0x24c]         @ 020E1EB8 4c1291e5
    ldrsh    r1, [r1, #0x48]          @ 020E1EBC f814d1e1
    strh     r1, [sp, #0x20]          @ 020E1EC0 b012cde1
    ldr      r1, [r0, #0x1c]          @ 020E1EC4 1c1090e5
    ldr      r1, [r1, #0x24c]         @ 020E1EC8 4c1291e5
    ldrsh    r1, [r1, #0x4a]          @ 020E1ECC fa14d1e1
    strh     r1, [sp, #0x22]          @ 020E1ED0 b212cde1
    ldr      r1, [r0, #0x1c]          @ 020E1ED4 1c1090e5
    ldr      r1, [r1, #0x24c]         @ 020E1ED8 4c1291e5
    ldrsh    r1, [r1, #0x4c]          @ 020E1EDC fc14d1e1
    strh     r1, [sp, #0x24]          @ 020E1EE0 b412cde1
    ldr      r1, [r0, #0x1c]          @ 020E1EE4 1c1090e5
    ldr      r0, [r1, #0x22c]         @ 020E1EE8 2c0291e5
    ldr      r1, [r1, #0x230]         @ 020E1EEC 301291e5
    bl       save_digimon_find_slot   @ 020E1EF0 c22fffeb
    bl       save_digimon_get         @ 020E1EF4 da2fffeb
    ldr      r2, [r8, #0x1c]          @ 020E1EF8 1c2098e5
    add      r1, sp, #0xc             @ 020E1EFC 0c108de2
    ldr      r2, [r2, #0x1c]          @ 020E1F00 1c2092e5
    str      r0, [r2, #0x24c]         @ 020E1F04 4c0282e5
    ldr      r2, [r8, #0x1c]          @ 020E1F08 1c2098e5
    rsb      r0, r5, #0x20c           @ 020E1F0C 830f65e2
    ldr      r2, [r2, #0x1c]          @ 020E1F10 1c2092e5
    ldr      r2, [r2, #0x24c]         @ 020E1F14 4c2292e5
    ldrsh    r2, [r2, #0xc]           @ 020E1F18 fc20d2e1
    bl       sub_020B42D0             @ 020E1F1C eb48ffeb
    bl       sub_020B43E4             @ 020E1F20 2f49ffeb
    ldr      r1, [r8, #0x1c]          @ 020E1F24 1c1098e5
    ldr      r1, [r1, #0x1c]          @ 020E1F28 1c1091e5
    ldr      r1, [r1, #0x24c]         @ 020E1F2C 4c1291e5
    add      r0, r1, r0, lsl #1       @ 020E1F30 800081e0
    ldrsh    r0, [r0, #0x46]          @ 020E1F34 f604d0e1
    bl       sub_020929CC             @ 020E1F38 a3c2feeb
    ldr      r1, [r8, #0x1c]          @ 020E1F3C 1c1098e5
    mov      r0, #0x4b                @ 020E1F40 4b00a0e3
    ldr      r1, [r1, #0x1c]          @ 020E1F44 1c1091e5
    mov      r2, #7                   @ 020E1F48 0720a0e3
    add      r1, r1, #0x2a4           @ 020E1F4C a91f81e2
    bl       msg_copy_string_pack1    @ 020E1F50 87a5ffeb
    ldr      r0, [r8, #0x1c]          @ 020E1F54 1c0098e5
    mov      r1, #8                   @ 020E1F58 0810a0e3
    ldr      r0, [r0, #0x1c]          @ 020E1F5C 1c0090e5
    add      r0, r0, #0x2a4           @ 020E1F60 a90f80e2
    bl       sub_020E16B0             @ 020E1F64 d1fdffeb
    ldr      r0, [r8, #0x1c]          @ 020E1F68 1c0098e5
    mov      r1, r7                   @ 020E1F6C 0710a0e1
    ldr      r0, [r0, #0x1c]          @ 020E1F70 1c0090e5
    add      r0, r0, #0x194           @ 020E1F74 650f80e2
    bl       sub_020CA930             @ 020E1F78 6ca2ffeb
    b        loc_020E1DC0             @ 020E1F7C 8fffffea
loc_020E1F80:
    cmp      r1, #0xd                 @ 020E1F80 0d0051e3
    bne      loc_020E2058             @ 020E1F84 3300001a
    bl       thunk_020B4420           @ 020E1F88 2449ffeb
    cmp      r0, #0                   @ 020E1F8C 000050e3
    beq      loc_020E2058             @ 020E1F90 3000000a
    cmp      r0, #2                   @ 020E1F94 020050e3
    beq      loc_020E1FCC             @ 020E1F98 0b00000a
    cmp      r0, #3                   @ 020E1F9C 030050e3
    bne      loc_020E2044             @ 020E1FA0 2700001a
    ldr      r0, [r8, #0x1c]          @ 020E1FA4 1c0098e5
    ldr      r0, [r0, #0x1c]          @ 020E1FA8 1c0090e5
    add      r0, r0, #0x200           @ 020E1FAC 020c80e2
    strh     sb, [r0, #0x3c]          @ 020E1FB0 bc93c0e1
    bl       sub_020B43E4             @ 020E1FB4 0a49ffeb
    ldr      r1, [r8, #0x1c]          @ 020E1FB8 1c1098e5
    ldr      r1, [r1, #0x1c]          @ 020E1FBC 1c1091e5
    add      r1, r1, #0x200           @ 020E1FC0 021c81e2
    strh     r0, [r1, #0x4a]          @ 020E1FC4 ba04c1e1
    b        loc_020E1E4C             @ 020E1FC8 9fffffea
loc_020E1FCC:
    ldr      r0, [r8, #0x1c]          @ 020E1FCC 1c0098e5
    ldr      r0, [r0, #0x1c]          @ 020E1FD0 1c0090e5
    add      r0, r0, #0x200           @ 020E1FD4 020c80e2
    strh     sb, [r0, #0x3c]          @ 020E1FD8 bc93c0e1
    bl       sub_020B43E4             @ 020E1FDC 0049ffeb
    ldr      r1, [r8, #0x1c]          @ 020E1FE0 1c1098e5
    ldr      r1, [r1, #0x1c]          @ 020E1FE4 1c1091e5
    add      r1, r1, #0x200           @ 020E1FE8 021c81e2
    strh     r0, [r1, #0x4a]          @ 020E1FEC ba04c1e1
    bl       sub_020B43A0             @ 020E1FF0 ea48ffeb
    ldr      r0, [r8, #0x1c]          @ 020E1FF4 1c0098e5
    ldr      r4, [r0, #0x1c]          @ 020E1FF8 1c4090e5
    add      r0, r4, #0x200           @ 020E1FFC 020c84e2
    ldrsh    r1, [r0, #0x48]          @ 020E2000 f814d0e1
    ldrsh    r3, [r0, #0x4a]          @ 020E2004 fa34d0e1
    ldr      r2, [r4, #0x24c]         @ 020E2008 4c2294e5
    add      r0, r4, r1, lsl #1       @ 020E200C 810084e0
    add      r1, r2, r3, lsl #1       @ 020E2010 831082e0
    add      r0, r0, #0x200           @ 020E2014 020c80e2
    ldrsh    r2, [r1, #0x46]          @ 020E2018 f624d1e1
    ldrsh    r0, [r0, #0x34]          @ 020E201C f403d0e1
    strh     r0, [r1, #0x46]          @ 020E2020 b604c1e1
    ldr      r0, [r8, #0x1c]          @ 020E2024 1c0098e5
    ldr      r1, [r0, #0x1c]          @ 020E2028 1c1090e5
    add      r0, r1, #0x200           @ 020E202C 020c81e2
    ldrsh    r0, [r0, #0x48]          @ 020E2030 f804d0e1
    add      r0, r1, r0, lsl #1       @ 020E2034 800081e0
    add      r0, r0, #0x200           @ 020E2038 020c80e2
    strh     r2, [r0, #0x34]          @ 020E203C b423c0e1
    b        loc_020E2058             @ 020E2040 040000ea
loc_020E2044:
    bl       sub_020B4430             @ 020E2044 f948ffeb
    cmp      r0, #0                   @ 020E2048 000050e3
    beq      loc_020E2058             @ 020E204C 0100000a
loc_020E2050:
    bl       sub_020B43FC             @ 020E2050 e948ffeb
    bl       sub_020929CC             @ 020E2054 5cc2feeb
loc_020E2058:
    ldr      r4, [pc, #0x5dc]         @ 020E2058 dc459fe5
    mov      r5, #0xa                 @ 020E205C 0a50a0e3
    ldr      r0, [r4, #0x1c]          @ 020E2060 1c0094e5
    mov      r6, #2                   @ 020E2064 0260a0e3
    ldr      r0, [r0, #0x1c]          @ 020E2068 1c0090e5
    mov      r7, #1                   @ 020E206C 0170a0e3
    add      r0, r0, #0x200           @ 020E2070 020c80e2
    ldrsh    r1, [r0, #0x46]          @ 020E2074 f614d0e1
    mov      sb, #0                   @ 020E2078 0090a0e3
    cmp      r1, #0                   @ 020E207C 000051e3
    ldrshne  r1, [r0, #0x3e]          @ 020E2080 fe13d011
    cmpne    r1, #8                   @ 020E2084 08005113
    bge      loc_020E20A4             @ 020E2088 050000aa
    strh     sb, [r0, #0x46]          @ 020E208C b694c0e1
    ldr      r0, [r4, #0x1c]          @ 020E2090 1c0094e5
    mov      r1, #8                   @ 020E2094 0810a0e3
    ldr      r0, [r0, #0x1c]          @ 020E2098 1c0090e5
    add      r0, r0, #0x200           @ 020E209C 020c80e2
    strh     r1, [r0, #0x3e]          @ 020E20A0 be13c0e1
loc_020E20A4:
    ldr      r0, [r4, #0x1c]          @ 020E20A4 1c0094e5
    ldr      r2, [r0, #0x1c]          @ 020E20A8 1c2090e5
    add      r0, r2, #0x200           @ 020E20AC 020c82e2
    ldrsh    r1, [r0, #0x3e]          @ 020E20B0 fe13d0e1
    cmp      r1, #0                   @ 020E20B4 000051e3
    bne      loc_020E22CC             @ 020E20B8 8300001a
    ldr      r0, [r2, #0x22c]         @ 020E20BC 2c0292e5
    ldr      r1, [r2, #0x230]         @ 020E20C0 301292e5
    bl       save_digimon_find_slot   @ 020E20C4 4d2fffeb
    bl       save_digimon_get         @ 020E20C8 652fffeb
    mov      r8, r0                   @ 020E20CC 0080a0e1
    ldrsh    r0, [r8, #0xc]           @ 020E20D0 fc00d8e1
    bl       species_get_info         @ 020E20D4 bf29ffeb
    add      fp, sp, #0x44            @ 020E20D8 44b08de2
    mov      sl, r0                   @ 020E20DC 00a0a0e1
    mov      r1, sb                   @ 020E20E0 0910a0e1
    mov      r0, fp                   @ 020E20E4 0b00a0e1
    mov      r2, #0x30                @ 020E20E8 3020a0e3
    bl       mi_cpu_fill8             @ 020E20EC a597fceb
    mov      r0, #0xc                 @ 020E20F0 0c00a0e3
    mov      r1, fp                   @ 020E20F4 0b10a0e1
    strh     r0, [sp, #0x64]          @ 020E20F8 b406cde1
    mov      fp, #0xf                 @ 020E20FC 0fb0a0e3
    ldr      r0, [r4, #0x1c]          @ 020E2100 1c0094e5
    str      r7, [sp, #0x44]          @ 020E2104 44708de5
    str      sb, [sp, #0x48]          @ 020E2108 48908de5
    str      sb, [sp, #0x4c]          @ 020E210C 4c908de5
    str      r7, [sp, #0x50]          @ 020E2110 50708de5
    str      r7, [sp, #0x54]          @ 020E2114 54708de5
    str      r7, [sp, #0x58]          @ 020E2118 58708de5
    str      sb, [sp, #0x5c]          @ 020E211C 5c908de5
    str      r7, [sp, #0x60]          @ 020E2120 60708de5
    strh     r6, [sp, #0x66]          @ 020E2124 b666cde1
    strh     r5, [sp, #0x68]          @ 020E2128 b856cde1
    strh     r6, [sp, #0x6c]          @ 020E212C bc66cde1
    strh     fp, [sp, #0x6a]          @ 020E2130 bab6cde1
    ldr      r0, [r0, #0x1c]          @ 020E2134 1c0090e5
    add      r0, r0, #0x19c           @ 020E2138 670f80e2
    bl       thunk_02088E5C           @ 020E213C 469bfeeb
    ldr      r2, [r4, #0x1c]          @ 020E2140 1c2094e5
    add      r0, r8, #0xe             @ 020E2144 0e0088e2
    ldr      r8, [r2, #0x1c]          @ 020E2148 1c8092e5
    sub      r3, fp, #0x10            @ 020E214C 10304be2
    str      r3, [sp]                 @ 020E2150 00308de5
    str      r0, [sp, #4]             @ 020E2154 04008de5
    mov      r1, sb                   @ 020E2158 0910a0e1
    mov      r2, sb                   @ 020E215C 0920a0e1
    add      r0, r8, #0x19c           @ 020E2160 670f88e2
    mov      r3, sb                   @ 020E2164 0930a0e1
    bl       sub_0208927C             @ 020E2168 439cfeeb
    add      r0, r8, #0x19c           @ 020E216C 670f88e2
    bl       sub_020892A4             @ 020E2170 4b9cfeeb
    ldr      r0, [r4, #0x1c]          @ 020E2174 1c0094e5
    mov      r1, #0x65                @ 020E2178 6510a0e3
    ldr      r0, [r0, #0x1c]          @ 020E217C 1c0090e5
    mov      r8, #0x10                @ 020E2180 1080a0e3
    add      r0, r0, #0x200           @ 020E2184 020c80e2
    strh     r7, [r0, #0x44]          @ 020E2188 b474c0e1
    mov      r0, #0xb                 @ 020E218C 0b00a0e3
    str      r0, [sp, #0x84]          @ 020E2190 84008de5
    sub      r0, r0, #0x4b            @ 020E2194 4b0040e2
    str      r0, [sp, #0x78]          @ 020E2198 78008de5
    mov      r0, #0xb8                @ 020E219C b800a0e3
    strb     r6, [sp, #0x8d]          @ 020E21A0 8d60cde5
    str      r1, [sp, #0x74]          @ 020E21A4 74108de5
    strb     r8, [sp, #0x8c]          @ 020E21A8 8c80cde5
    str      r0, [sp, #0x7c]          @ 020E21AC 7c008de5
    str      sb, [sp]                 @ 020E21B0 00908de5
    add      r6, sp, #0x74            @ 020E21B4 74608de2
    str      r6, [sp, #4]             @ 020E21B8 04608de5
    ldr      r1, [r4, #0x1c]          @ 020E21BC 1c1094e5
    ldr      r0, [sl, #4]             @ 020E21C0 04009ae5
    ldr      r3, [r1, #0x1c]          @ 020E21C4 1c3091e5
    ldrsh    r1, [r0]                 @ 020E21C8 f010d0e1
    add      r0, r3, #0x184           @ 020E21CC 610f83e2
    mov      r2, r7                   @ 020E21D0 0720a0e1
    mov      r3, sb                   @ 020E21D4 0930a0e1
    bl       sub_020CA7D4             @ 020E21D8 7da1ffeb
    mov      fp, #0x80                @ 020E21DC 80b0a0e3
    mov      r0, #0x90                @ 020E21E0 9000a0e3
    str      sb, [sp, #0x84]          @ 020E21E4 84908de5
    str      fp, [sp, #0x78]          @ 020E21E8 78b08de5
    str      r0, [sp, #0x7c]          @ 020E21EC 7c008de5
    str      sb, [sp]                 @ 020E21F0 00908de5
    str      r6, [sp, #4]             @ 020E21F4 04608de5
    ldr      r0, [r4, #0x1c]          @ 020E21F8 1c0094e5
    mov      r2, r7                   @ 020E21FC 0720a0e1
    ldr      r0, [r0, #0x1c]          @ 020E2200 1c0090e5
    mov      r3, #0xe                 @ 020E2204 0e30a0e3
    add      r0, r0, #0x188           @ 020E2208 620f80e2
    rsb      r1, r5, #0x720           @ 020E220C 721e65e2
    bl       sub_020CA7D4             @ 020E2210 6fa1ffeb
    mov      r0, #0xe                 @ 020E2214 0e00a0e3
    str      sb, [sp, #0x84]          @ 020E2218 84908de5
    str      fp, [sp, #0x78]          @ 020E221C 78b08de5
    str      r8, [sp, #0x7c]          @ 020E2220 7c808de5
    ldr      r1, [sl, #4]             @ 020E2224 04109ae5
    sub      r0, r0, #0xf             @ 020E2228 0f0040e2
    ldrsh    r1, [r1, #6]             @ 020E222C f610d1e1
    cmp      r1, r0                   @ 020E2230 000051e1
    beq      loc_020E2258             @ 020E2234 0700000a
    str      sb, [sp]                 @ 020E2238 00908de5
    str      r6, [sp, #4]             @ 020E223C 04608de5
    ldr      r0, [r4, #0x1c]          @ 020E2240 1c0094e5
    mov      r2, r7                   @ 020E2244 0720a0e1
    ldr      r0, [r0, #0x1c]          @ 020E2248 1c0090e5
    mov      r3, r7                   @ 020E224C 0730a0e1
    add      r0, r0, #0x18c           @ 020E2250 630f80e2
    bl       sub_020CA7D4             @ 020E2254 5ea1ffeb
loc_020E2258:
    mov      r0, #0x18                @ 020E2258 1800a0e3
    mov      r2, #0                   @ 020E225C 0020a0e3
    mov      r1, #0x88                @ 020E2260 8810a0e3
    str      r2, [sp, #0x84]          @ 020E2264 84208de5
    str      r1, [sp, #0x78]          @ 020E2268 78108de5
    str      r0, [sp, #0x7c]          @ 020E226C 7c008de5
    ldr      r1, [sl, #4]             @ 020E2270 04109ae5
    sub      r0, r0, #0x19            @ 020E2274 190040e2
    ldrsh    r1, [r1, #6]             @ 020E2278 f610d1e1
    ldr      r4, [pc, #0x3b8]         @ 020E227C b8439fe5
    cmp      r1, r0                   @ 020E2280 000051e1
    beq      loc_020E22AC             @ 020E2284 0800000a
    str      r2, [sp]                 @ 020E2288 00208de5
    add      r0, sp, #0x74            @ 020E228C 74008de2
    str      r0, [sp, #4]             @ 020E2290 04008de5
    ldr      r0, [r4, #0x1c]          @ 020E2294 1c0094e5
    mov      r2, #1                   @ 020E2298 0120a0e3
    ldr      r0, [r0, #0x1c]          @ 020E229C 1c0090e5
    mov      r3, #2                   @ 020E22A0 0230a0e3
    add      r0, r0, #0x190           @ 020E22A4 190e80e2
    bl       sub_020CA7D4             @ 020E22A8 49a1ffeb
loc_020E22AC:
    ldr      r0, [r4, #0x1c]          @ 020E22AC 1c0094e5
    add      sp, sp, #0x98            @ 020E22B0 98d08de2
    ldr      r0, [r0, #0x1c]          @ 020E22B4 1c0090e5
    add      r0, r0, #0x200           @ 020E22B8 020c80e2
    ldrsh    r1, [r0, #0x3e]          @ 020E22BC fe13d0e1
    add      r1, r1, #1               @ 020E22C0 011081e2
    strh     r1, [r0, #0x3e]          @ 020E22C4 be13c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E22C8 f88fbde8
loc_020E22CC:
    cmp      r1, #1                   @ 020E22CC 010051e3
    bne      loc_020E2308             @ 020E22D0 0c00001a
    mov      r0, #1                   @ 020E22D4 0100a0e3
    add      r1, r0, #0x300           @ 020E22D8 031c80e2
    mov      r2, #0xff                @ 020E22DC ff20a0e3
    mov      r3, #0                   @ 020E22E0 0030a0e3
    bl       sub_0207F5D8             @ 020E22E4 bb74feeb
    ldr      r0, [r4, #0x1c]          @ 020E22E8 1c0094e5
    add      sp, sp, #0x98            @ 020E22EC 98d08de2
    ldr      r0, [r0, #0x1c]          @ 020E22F0 1c0090e5
    add      r0, r0, #0x200           @ 020E22F4 020c80e2
    ldrsh    r1, [r0, #0x3e]          @ 020E22F8 fe13d0e1
    add      r1, r1, #1               @ 020E22FC 011081e2
    strh     r1, [r0, #0x3e]          @ 020E2300 be13c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E2304 f88fbde8
loc_020E2308:
    cmp      r1, #2                   @ 020E2308 020051e3
    bne      loc_020E2390             @ 020E230C 1f00001a
    ldrsh    r1, [r0, #0x40]          @ 020E2310 f014d0e1
    add      r1, r1, #2               @ 020E2314 021081e2
    strh     r1, [r0, #0x40]          @ 020E2318 b014c0e1
    ldr      r0, [r4, #0x1c]          @ 020E231C 1c0094e5
    ldr      r1, [r0, #0x1c]          @ 020E2320 1c1090e5
    add      r0, r1, #0x200           @ 020E2324 020c81e2
    ldrsh    r0, [r0, #0x40]          @ 020E2328 f004d0e1
    cmp      r0, #0x80                @ 020E232C 800050e3
    blt      sub_020E236C             @ 020E2330 0d0000ba
    add      r0, r1, #0x184           @ 020E2334 610f81e2
    mov      r1, #0xa                 @ 020E2338 0a10a0e3
    bl       sub_020CA930             @ 020E233C 7ba1ffeb
    ldr      r0, [r4, #0x1c]          @ 020E2340 1c0094e5
    mov      r1, #6                   @ 020E2344 0610a0e3
    ldr      r0, [r0, #0x1c]          @ 020E2348 1c0090e5
    add      r0, r0, #0x200           @ 020E234C 020c80e2
    strh     r1, [r0, #0x42]          @ 020E2350 b214c0e1
    ldr      r0, [r4, #0x1c]          @ 020E2354 1c0094e5
    ldr      r0, [r0, #0x1c]          @ 020E2358 1c0090e5
    add      r0, r0, #0x200           @ 020E235C 020c80e2
    ldrsh    r1, [r0, #0x3e]          @ 020E2360 fe13d0e1
    add      r1, r1, #1               @ 020E2364 011081e2
    strh     r1, [r0, #0x3e]          @ 020E2368 be13c0e1

@ ======================================================================
@ sub_020E236C  [arm]  addr=0x020E236C size=0x214  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA8EC, sub_020CA930, sub_020E2580
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E236C:
    .arm
    ldr      r0, [r4, #0x1c]          @ 020E236C 1c0094e5
    mov      r2, #0xb8                @ 020E2370 b820a0e3
    ldr      r3, [r0, #0x1c]          @ 020E2374 1c3090e5
    add      r0, r3, #0x200           @ 020E2378 020c83e2
    ldrsh    r1, [r0, #0x40]          @ 020E237C f014d0e1
    add      r0, r3, #0x184           @ 020E2380 610f83e2
    bl       sub_020CA8EC             @ 020E2384 58a1ffeb
    add      sp, sp, #0x98            @ 020E2388 98d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E238C f88fbde8
loc_020E2390:
    cmp      r1, #3                   @ 020E2390 030051e3
    bne      loc_020E2400             @ 020E2394 1900001a
    ldrsh    r1, [r0, #0x42]          @ 020E2398 f214d0e1
    sub      r1, r1, #1               @ 020E239C 011041e2
    strh     r1, [r0, #0x42]          @ 020E23A0 b214c0e1
    ldr      r0, [r4, #0x1c]          @ 020E23A4 1c0094e5
    ldr      r1, [r0, #0x1c]          @ 020E23A8 1c1090e5
    add      r0, r1, #0x200           @ 020E23AC 020c81e2
    ldrsh    r0, [r0, #0x42]          @ 020E23B0 f204d0e1
    cmp      r0, #0                   @ 020E23B4 000050e3
    addne    sp, sp, #0x98            @ 020E23B8 98d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E23BC f88fbd18
    add      r0, r1, #0x184           @ 020E23C0 610f81e2
    mov      r1, #8                   @ 020E23C4 0810a0e3
    bl       sub_020CA930             @ 020E23C8 58a1ffeb
    ldr      r0, [r4, #0x1c]          @ 020E23CC 1c0094e5
    mov      r1, #6                   @ 020E23D0 0610a0e3
    ldr      r0, [r0, #0x1c]          @ 020E23D4 1c0090e5
    add      sp, sp, #0x98            @ 020E23D8 98d08de2
    add      r0, r0, #0x200           @ 020E23DC 020c80e2
    strh     r1, [r0, #0x42]          @ 020E23E0 b214c0e1
    ldr      r0, [r4, #0x1c]          @ 020E23E4 1c0094e5
    ldr      r0, [r0, #0x1c]          @ 020E23E8 1c0090e5
    add      r0, r0, #0x200           @ 020E23EC 020c80e2
    ldrsh    r1, [r0, #0x3e]          @ 020E23F0 fe13d0e1
    add      r1, r1, #1               @ 020E23F4 011081e2
    strh     r1, [r0, #0x3e]          @ 020E23F8 be13c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E23FC f88fbde8
loc_020E2400:
    cmp      r1, #4                   @ 020E2400 040051e3
    bne      loc_020E2470             @ 020E2404 1900001a
    ldrsh    r1, [r0, #0x42]          @ 020E2408 f214d0e1
    sub      r1, r1, #1               @ 020E240C 011041e2
    strh     r1, [r0, #0x42]          @ 020E2410 b214c0e1
    ldr      r0, [r4, #0x1c]          @ 020E2414 1c0094e5
    ldr      r2, [r0, #0x1c]          @ 020E2418 1c2090e5
    add      r0, r2, #0x200           @ 020E241C 020c82e2
    ldrsh    r0, [r0, #0x42]          @ 020E2420 f204d0e1
    cmp      r0, #0                   @ 020E2424 000050e3
    addne    sp, sp, #0x98            @ 020E2428 98d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E242C f88fbd18
    mov      r5, #6                   @ 020E2430 0650a0e3
    mov      r1, r5                   @ 020E2434 0510a0e1
    add      r0, r2, #0x184           @ 020E2438 610f82e2
    bl       sub_020CA930             @ 020E243C 3ba1ffeb
    ldr      r0, [r4, #0x1c]          @ 020E2440 1c0094e5
    add      sp, sp, #0x98            @ 020E2444 98d08de2
    ldr      r0, [r0, #0x1c]          @ 020E2448 1c0090e5
    add      r0, r0, #0x200           @ 020E244C 020c80e2
    strh     r5, [r0, #0x42]          @ 020E2450 b254c0e1
    ldr      r0, [r4, #0x1c]          @ 020E2454 1c0094e5
    ldr      r0, [r0, #0x1c]          @ 020E2458 1c0090e5
    add      r0, r0, #0x200           @ 020E245C 020c80e2
    ldrsh    r1, [r0, #0x3e]          @ 020E2460 fe13d0e1
    add      r1, r1, #1               @ 020E2464 011081e2
    strh     r1, [r0, #0x3e]          @ 020E2468 be13c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E246C f88fbde8
loc_020E2470:
    cmp      r1, #5                   @ 020E2470 050051e3
    bne      loc_020E24E0             @ 020E2474 1900001a
    ldrsh    r1, [r0, #0x42]          @ 020E2478 f214d0e1
    sub      r1, r1, #1               @ 020E247C 011041e2
    strh     r1, [r0, #0x42]          @ 020E2480 b214c0e1
    ldr      r0, [r4, #0x1c]          @ 020E2484 1c0094e5
    ldr      r1, [r0, #0x1c]          @ 020E2488 1c1090e5
    add      r0, r1, #0x200           @ 020E248C 020c81e2
    ldrsh    r0, [r0, #0x42]          @ 020E2490 f204d0e1
    cmp      r0, #0                   @ 020E2494 000050e3
    addne    sp, sp, #0x98            @ 020E2498 98d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E249C f88fbd18
    add      r0, r1, #0x184           @ 020E24A0 610f81e2
    mov      r1, #0                   @ 020E24A4 0010a0e3
    bl       sub_020CA930             @ 020E24A8 20a1ffeb
    ldr      r0, [r4, #0x1c]          @ 020E24AC 1c0094e5
    mov      r1, #0x4f                @ 020E24B0 4f10a0e3
    ldr      r0, [r0, #0x1c]          @ 020E24B4 1c0090e5
    add      sp, sp, #0x98            @ 020E24B8 98d08de2
    add      r0, r0, #0x200           @ 020E24BC 020c80e2
    strh     r1, [r0, #0x42]          @ 020E24C0 b214c0e1
    ldr      r0, [r4, #0x1c]          @ 020E24C4 1c0094e5
    ldr      r0, [r0, #0x1c]          @ 020E24C8 1c0090e5
    add      r0, r0, #0x200           @ 020E24CC 020c80e2
    ldrsh    r1, [r0, #0x3e]          @ 020E24D0 fe13d0e1
    add      r1, r1, #1               @ 020E24D4 011081e2
    strh     r1, [r0, #0x3e]          @ 020E24D8 be13c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E24DC f88fbde8
loc_020E24E0:
    cmp      r1, #6                   @ 020E24E0 060051e3
    bne      loc_020E253C             @ 020E24E4 1400001a
    ldrsh    r1, [r0, #0x42]          @ 020E24E8 f214d0e1
    sub      r1, r1, #1               @ 020E24EC 011041e2
    strh     r1, [r0, #0x42]          @ 020E24F0 b214c0e1
    ldr      r0, [r4, #0x1c]          @ 020E24F4 1c0094e5
    ldr      r1, [r0, #0x1c]          @ 020E24F8 1c1090e5
    add      r0, r1, #0x200           @ 020E24FC 020c81e2
    ldrsh    r0, [r0, #0x42]          @ 020E2500 f204d0e1
    cmp      r0, #0                   @ 020E2504 000050e3
    addne    sp, sp, #0x98            @ 020E2508 98d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E250C f88fbd18
    add      r0, r1, #0x184           @ 020E2510 610f81e2
    mov      r1, #0xb                 @ 020E2514 0b10a0e3
    bl       sub_020CA930             @ 020E2518 04a1ffeb
    ldr      r0, [r4, #0x1c]          @ 020E251C 1c0094e5
    add      sp, sp, #0x98            @ 020E2520 98d08de2
    ldr      r0, [r0, #0x1c]          @ 020E2524 1c0090e5
    add      r0, r0, #0x200           @ 020E2528 020c80e2
    ldrsh    r1, [r0, #0x3e]          @ 020E252C fe13d0e1
    add      r1, r1, #1               @ 020E2530 011081e2
    strh     r1, [r0, #0x3e]          @ 020E2534 be13c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E2538 f88fbde8
loc_020E253C:
    cmp      r1, #7                   @ 020E253C 070051e3
    bne      loc_020E25A4             @ 020E2540 1700001a
    ldrsh    r1, [r0, #0x40]          @ 020E2544 f014d0e1
    add      r1, r1, #2               @ 020E2548 021081e2
    strh     r1, [r0, #0x40]          @ 020E254C b014c0e1
    ldr      r0, [r4, #0x1c]          @ 020E2550 1c0094e5
    ldr      r0, [r0, #0x1c]          @ 020E2554 1c0090e5
    add      r0, r0, #0x200           @ 020E2558 020c80e2
    ldrsh    r1, [r0, #0x40]          @ 020E255C f014d0e1
    cmp      r1, #0x100               @ 020E2560 010c51e3
    blt      sub_020E2580             @ 020E2564 050000ba
    strh     r6, [r0, #0x3e]          @ 020E2568 be63c0e1
    ldr      r0, [r4, #0x1c]          @ 020E256C 1c0094e5
    sub      r1, r6, #0x1a            @ 020E2570 1a1046e2
    ldr      r0, [r0, #0x1c]          @ 020E2574 1c0090e5
    add      r0, r0, #0x200           @ 020E2578 020c80e2
    strh     r1, [r0, #0x40]          @ 020E257C b014c0e1

@ ======================================================================
@ sub_020E2580  [arm]  addr=0x020E2580 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA8EC, sub_020892D0, sub_02089218, sub_020CA888, gfx_draw_clipped
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E2580:
    .arm
    ldr      r0, [r4, #0x1c]          @ 020E2580 1c0094e5
    mov      r2, #0xb8                @ 020E2584 b820a0e3
    ldr      r3, [r0, #0x1c]          @ 020E2588 1c3090e5
    add      r0, r3, #0x200           @ 020E258C 020c83e2
    ldrsh    r1, [r0, #0x40]          @ 020E2590 f014d0e1
    add      r0, r3, #0x184           @ 020E2594 610f83e2
    bl       sub_020CA8EC             @ 020E2598 d3a0ffeb
    add      sp, sp, #0x98            @ 020E259C 98d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E25A0 f88fbde8
loc_020E25A4:
    cmp      r1, #8                   @ 020E25A4 080051e3
    addne    sp, sp, #0x98            @ 020E25A8 98d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E25AC f88fbd18
    ldrsh    r0, [r0, #0x44]          @ 020E25B0 f404d0e1
    cmp      r0, #0                   @ 020E25B4 000050e3
    beq      loc_020E25E4             @ 020E25B8 0900000a
    add      r0, r2, #0x19c           @ 020E25BC 670f82e2
    bl       sub_020892D0             @ 020E25C0 429bfeeb
    ldr      r0, [r4, #0x1c]          @ 020E25C4 1c0094e5
    ldr      r0, [r0, #0x1c]          @ 020E25C8 1c0090e5
    add      r0, r0, #0x19c           @ 020E25CC 670f80e2
    bl       sub_02089218             @ 020E25D0 109bfeeb
    ldr      r0, [r4, #0x1c]          @ 020E25D4 1c0094e5
    ldr      r0, [r0, #0x1c]          @ 020E25D8 1c0090e5
    add      r0, r0, #0x200           @ 020E25DC 020c80e2
    strh     sb, [r0, #0x44]          @ 020E25E0 b494c0e1
loc_020E25E4:
    ldr      r0, [r4, #0x1c]          @ 020E25E4 1c0094e5
    ldr      r1, [r0, #0x1c]          @ 020E25E8 1c1090e5
    mov      r0, sb                   @ 020E25EC 0900a0e1
    add      r2, r1, #0x184           @ 020E25F0 612f81e2
    mov      r1, #3                   @ 020E25F4 0310a0e3
    bl       sub_020CA888             @ 020E25F8 a2a0ffeb
    mov      r0, #0x20                @ 020E25FC 2000a0e3
    str      r0, [sp]                 @ 020E2600 00008de5
    mov      r0, #0x18                @ 020E2604 1800a0e3
    stmib    sp, {r0, sb}             @ 020E2608 01028de9
    mov      r1, sb                   @ 020E260C 0910a0e1
    mov      r2, sb                   @ 020E2610 0920a0e1
    mov      r3, sb                   @ 020E2614 0930a0e1
    mov      r0, #1                   @ 020E2618 0100a0e3
    bl       gfx_draw_clipped         @ 020E261C b46bfeeb
    ldr      r0, [r4, #0x1c]          @ 020E2620 1c0094e5
    mov      r1, #9                   @ 020E2624 0910a0e3
    ldr      r0, [r0, #0x1c]          @ 020E2628 1c0090e5
    add      r0, r0, #0x200           @ 020E262C 020c80e2
    strh     r1, [r0, #0x3e]          @ 020E2630 be13c0e1
    add      sp, sp, #0x98            @ 020E2634 98d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E2638 f88fbde8
    .word    0x0223B3C4          @ 020E263C
    .word    0x00000BAC          @ 020E2640

@ ======================================================================
@ sub_020E2644  [arm]  addr=0x020E2644 size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: msg_copy_string_pack1, sub_02098EC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E2644:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020E2644 f8412de9
    sub      sp, sp, #0x54            @ 020E2648 54d04de2
    ldr      r5, [pc, #0xc0]          @ 020E264C c0509fe5
    mov      r8, r1                   @ 020E2650 0180a0e1
    ldr      r1, [r5, #0x1c]          @ 020E2654 1c1095e5
    mov      r6, #4                   @ 020E2658 0460a0e3
    ldr      r1, [r1, #0x1c]          @ 020E265C 1c1091e5
    mov      r7, r2                   @ 020E2660 0270a0e1
    mov      r2, r6                   @ 020E2664 0620a0e1
    mov      r4, r3                   @ 020E2668 0340a0e1
    bl       msg_copy_string_pack1    @ 020E266C c0a3ffeb
    ldr      r1, [r5, #0x1c]          @ 020E2670 1c1095e5
    mov      r0, r8                   @ 020E2674 0800a0e1
    ldr      r1, [r1, #0x1c]          @ 020E2678 1c1091e5
    mov      r2, r6                   @ 020E267C 0620a0e1
    add      r1, r1, #0x80            @ 020E2680 801081e2
    bl       msg_copy_string_pack1    @ 020E2684 baa3ffeb
    ldr      r1, [r5, #0x1c]          @ 020E2688 1c1095e5
    mov      r0, r7                   @ 020E268C 0700a0e1
    ldr      r1, [r1, #0x1c]          @ 020E2690 1c1091e5
    mov      r2, r6                   @ 020E2694 0620a0e1
    add      r1, r1, #0x100           @ 020E2698 011c81e2
    bl       msg_copy_string_pack1    @ 020E269C b4a3ffeb
    mov      r1, #0                   @ 020E26A0 0010a0e3
    sub      r0, r1, #1               @ 020E26A4 010041e2
    str      r0, [sp, #0x10]          @ 020E26A8 10008de5
    mov      r0, #2                   @ 020E26AC 0200a0e3
    mov      r2, #1                   @ 020E26B0 0120a0e3
    strb     r0, [sp, #0x15]          @ 020E26B4 1500cde5
    mov      r0, #3                   @ 020E26B8 0300a0e3
    strb     r0, [sp, #0x16]          @ 020E26BC 1600cde5
    ldr      r3, [r5, #0x1c]          @ 020E26C0 1c3095e5
    str      r4, [sp, #0x1c]          @ 020E26C4 1c408de5
    strb     r2, [sp, #0x14]          @ 020E26C8 1420cde5
    str      r1, [sp, #8]             @ 020E26CC 08108de5
    str      r1, [sp, #0xc]           @ 020E26D0 0c108de5
    ldr      r1, [r3, #0x1c]          @ 020E26D4 1c1093e5
    add      r0, sp, #8               @ 020E26D8 08008de2
    str      r2, [sp, #0x30]          @ 020E26DC 30208de5
    add      r1, r1, #0x180           @ 020E26E0 061d81e2
    str      r1, [sp, #0x2c]          @ 020E26E4 2c108de5
    ldr      r1, [r3, #0x1c]          @ 020E26E8 1c1093e5
    add      r2, sp, #0               @ 020E26EC 00208de2
    add      r1, r1, #0x80            @ 020E26F0 801081e2
    str      r1, [sp]                 @ 020E26F4 00108de5
    ldr      r1, [r3, #0x1c]          @ 020E26F8 1c1093e5
    add      r1, r1, #0x100           @ 020E26FC 011c81e2
    str      r1, [sp, #4]             @ 020E2700 04108de5
    ldr      r1, [r3, #0x1c]          @ 020E2704 1c1093e5
    bl       sub_02098EC0             @ 020E2708 ecd9feeb
    add      sp, sp, #0x54            @ 020E270C 54d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020E2710 f881bde8
    .word    0x0223B3C4          @ 020E2714

@ ======================================================================
@ sub_020E2718  [arm]  addr=0x020E2718 size=0x3C  category=unknown
@   - References strings: "/BPDATA.BIN"
@   - Calls: thunk_0208A154
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E2718:
    .arm
    push     {r4, lr}                 @ 020E2718 10402de9
    ldr      r4, [pc, #0x28]          @ 020E271C 28409fe5
    ldr      r0, [r4, #8]             @ 020E2720 080094e5
    cmp      r0, #1                   @ 020E2724 010050e3
    bge      loc_020E2738             @ 020E2728 020000aa
    ldr      r0, [pc, #0x1c]          @ 020E272C 1c009fe5 | string "/BPDATA.BIN"
    bl       thunk_0208A154           @ 020E2730 879efeeb
    str      r0, [r4, #4]             @ 020E2734 040084e5
loc_020E2738:
    ldr      r0, [pc, #0xc]           @ 020E2738 0c009fe5
    ldr      r1, [r0, #8]             @ 020E273C 081090e5
    add      r1, r1, #1               @ 020E2740 011081e2
    str      r1, [r0, #8]             @ 020E2744 081080e5
    pop      {r4, pc}                 @ 020E2748 1080bde8
    .word    0x0223B3FC          @ 020E274C
    .word    0x0215AEC4          @ 020E2750 | ptr to string "/BPDATA.BIN"

@ ======================================================================
@ sub_020E2754  [arm]  addr=0x020E2754 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E2754:
    .arm
    push     {r4, lr}                 @ 020E2754 10402de9
    ldr      r0, [pc, #0x44]          @ 020E2758 44009fe5
    ldr      r4, [r0, #4]             @ 020E275C 044090e5
    cmp      r4, #0                   @ 020E2760 000054e3
    ldrne    r1, [r0, #8]             @ 020E2764 08109015
    subne    r1, r1, #1               @ 020E2768 01104112
    strne    r1, [r0, #8]             @ 020E276C 08108015
    cmpne    r1, #1                   @ 020E2770 01005113
    popge    {r4, pc}                 @ 020E2774 1080bda8
    cmp      r4, #0                   @ 020E2778 000054e3
    beq      loc_020E2784             @ 020E277C 0000000a
    bl       alloc_count_dec          @ 020E2780 6a5efeeb
loc_020E2784:
    ldr      r0, [pc, #0x1c]          @ 020E2784 1c009fe5
    mov      r1, r4                   @ 020E2788 0410a0e1
    ldr      r0, [r0]                 @ 020E278C 000090e5
    bl       heap_free                @ 020E2790 d917fdeb
    ldr      r0, [pc, #8]             @ 020E2794 08009fe5
    mov      r1, #0                   @ 020E2798 0010a0e3
    str      r1, [r0, #4]             @ 020E279C 041080e5
    pop      {r4, pc}                 @ 020E27A0 1080bde8
    .word    0x0223B3FC          @ 020E27A4
    .word    0x02173614          @ 020E27A8

@ ======================================================================
@ sub_020E27AC  [arm]  addr=0x020E27AC size=0x18  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E27AC:
    .arm
    ldr      r2, [pc, #0xc]           @ 020E27AC 0c209fe5
    mov      r1, #0x74                @ 020E27B0 7410a0e3
    ldr      r2, [r2, #4]             @ 020E27B4 042092e5
    mla      r0, r1, r0, r2           @ 020E27B8 912020e0
    bx       lr                       @ 020E27BC 1eff2fe1
    .word    0x0223B3FC          @ 020E27C0

@ ======================================================================
@ sub_020E27C4  [arm]  addr=0x020E27C4 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E27D4, sub_020E27AC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E27C4:
    .arm
    push     {r3, lr}                 @ 020E27C4 08402de9
    bl       sub_020E27D4             @ 020E27C8 010000eb
    bl       sub_020E27AC             @ 020E27CC f6ffffeb
    pop      {r3, pc}                 @ 020E27D0 0880bde8

@ ======================================================================
@ sub_020E27D4  [arm]  addr=0x020E27D4 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E2718
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E27D4:
    .arm
    push     {r4, r5, r6, lr}         @ 020E27D4 70402de9
    mov      r6, r0                   @ 020E27D8 0060a0e1
    bl       sub_020E2718             @ 020E27DC cdffffeb
    mvn      r4, #0                   @ 020E27E0 0040e0e3
    mov      r5, #0                   @ 020E27E4 0050a0e3

@ ======================================================================
@ sub_020E27E8  [arm]  addr=0x020E27E8 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E27AC, sub_020E27E8, sub_020E2754
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E27E8:
    .arm
    mov      r0, r5                   @ 020E27E8 0500a0e1
    bl       sub_020E27AC             @ 020E27EC eeffffeb
    ldr      r0, [r0, #8]             @ 020E27F0 080090e5
    cmp      r0, r6                   @ 020E27F4 060050e1
    moveq    r4, r5                   @ 020E27F8 0540a001
    beq      loc_020E280C             @ 020E27FC 0200000a
    add      r5, r5, #1               @ 020E2800 015085e2
    cmp      r5, #0xfd                @ 020E2804 fd0055e3
    blt      sub_020E27E8             @ 020E2808 f6ffffba
loc_020E280C:
    bl       sub_020E2754             @ 020E280C d0ffffeb
    mov      r0, r4                   @ 020E2810 0400a0e1
    pop      {r4, r5, r6, pc}         @ 020E2814 7080bde8
    .word    0xE1A02000          @ 020E2818
    .word    0xE59F0008          @ 020E281C
    .word    0xE59FC008          @ 020E2820
    .word    0xE0811082          @ 020E2824
    .word    0xE12FFF1C          @ 020E2828
    .word    0x0215AED0          @ 020E282C | ptr to string "/BPLAYER.BIN"
    .word    0x0208A1B0          @ 020E2830 | func pointer -> fs_load_file

@ ======================================================================
@ sub_020E2834  [arm]  addr=0x020E2834 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E2834:
    .arm
    push     {r4, lr}                 @ 020E2834 10402de9
    movs     r4, r0                   @ 020E2838 0040b0e1
    beq      loc_020E2844             @ 020E283C 0000000a
    bl       alloc_count_dec          @ 020E2840 3a5efeeb
loc_020E2844:
    ldr      r0, [pc, #0xc]           @ 020E2844 0c009fe5
    mov      r1, r4                   @ 020E2848 0410a0e1
    ldr      r0, [r0]                 @ 020E284C 000090e5
    bl       heap_free                @ 020E2850 a917fdeb
    pop      {r4, pc}                 @ 020E2854 1080bde8
    .word    0x02173614          @ 020E2858

@ ======================================================================
@ sub_020E285C  [arm]  addr=0x020E285C size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create, sub_020E27D4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E285C:
    .arm
    push     {r4, r5, r6, lr}         @ 020E285C 70402de9
    ldr      r6, [pc, #0x60]          @ 020E2860 60609fe5
    mov      r5, r0                   @ 020E2864 0050a0e1
    ldr      r0, [r6]                 @ 020E2868 000096e5
    cmp      r0, #0                   @ 020E286C 000050e3
    popne    {r4, r5, r6, pc}         @ 020E2870 7080bd18
    ldr      r0, [pc, #0x50]          @ 020E2874 50009fe5 | func pointer
    mov      r1, #0x200               @ 020E2878 021ca0e3
    bl       task_create              @ 020E287C ea59feeb
    mov      r1, #0                   @ 020E2880 0010a0e3
    ldr      r2, [pc, #0x44]          @ 020E2884 44209fe5 | func pointer
    mov      r4, r0                   @ 020E2888 0040a0e1
    str      r2, [r4, #0x10]          @ 020E288C 102084e5
    str      r1, [r4, #0x1c]          @ 020E2890 1c1084e5
    sub      r0, r1, #1               @ 020E2894 010041e2
    str      r0, [r4, #0x20]          @ 020E2898 200084e5
    ldr      r0, [r5]                 @ 020E289C 000095e5
    str      r0, [r4, #0x24]          @ 020E28A0 240084e5
    ldrsh    r0, [r5, #4]             @ 020E28A4 f400d5e1
    str      r0, [r4, #0x2c]          @ 020E28A8 2c0084e5
    ldrsh    r0, [r5, #6]             @ 020E28AC f600d5e1
    strh     r0, [r4, #0x30]          @ 020E28B0 b003c4e1
    ldrsh    r0, [r5, #4]             @ 020E28B4 f400d5e1
    bl       sub_020E27D4             @ 020E28B8 c5ffffeb
    str      r0, [r4, #0x28]          @ 020E28BC 280084e5
    str      r4, [r6]                 @ 020E28C0 004086e5
    pop      {r4, r5, r6, pc}         @ 020E28C4 7080bde8
    .word    0x0223B3FC          @ 020E28C8
    .word    0x020E28D4          @ 020E28CC | func pointer -> sub_020E28D4
    .word    0x020E2C34          @ 020E28D0 | func pointer -> sub_020E2C34

@ ======================================================================
@ sub_020E28D4  [arm]  addr=0x020E28D4 size=0x150  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020E2AC0, sub_020E2A24, sub_020797EC, sub_02079920, sub_020E2C74, thunk_020FA8A4, sub_020FA888 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E28D4:
    .arm
    push     {r4, lr}                 @ 020E28D4 10402de9
    bl       task_get_current         @ 020E28D8 185afeeb
    mov      r4, r0                   @ 020E28DC 0040a0e1
    ldr      r1, [r4, #0x20]          @ 020E28E0 201094e5
    mvn      r0, #0                   @ 020E28E4 0000e0e3
    cmp      r1, r0                   @ 020E28E8 000051e1
    strne    r1, [r4, #0x1c]          @ 020E28EC 1c108415
    strne    r0, [r4, #0x20]          @ 020E28F0 20008415
    ldr      r2, [r4, #0x1c]          @ 020E28F4 1c2094e5
    cmp      r2, #0xc8                @ 020E28F8 c80052e3
    bgt      loc_020E2924             @ 020E28FC 080000ca
    bge      loc_020E29B4             @ 020E2900 2b0000aa
    cmp      r2, #1                   @ 020E2904 010052e3
    popgt    {r4, pc}                 @ 020E2908 1080bdc8
    cmp      r2, #0                   @ 020E290C 000052e3
    poplt    {r4, pc}                 @ 020E2910 1080bdb8
    beq      loc_020E2964             @ 020E2914 1200000a
    cmp      r2, #1                   @ 020E2918 010052e3
    beq      loc_020E299C             @ 020E291C 1e00000a
    pop      {r4, pc}                 @ 020E2920 1080bde8
loc_020E2924:
    ldr      r1, [pc, #0xf4]          @ 020E2924 f4109fe5
    cmp      r2, r1                   @ 020E2928 010052e1
    bgt      loc_020E2938             @ 020E292C 010000ca
    beq      loc_020E29C0             @ 020E2930 2200000a
    pop      {r4, pc}                 @ 020E2934 1080bde8
loc_020E2938:
    add      r0, r1, #2               @ 020E2938 020081e2
    cmp      r2, r0                   @ 020E293C 000052e1
    popgt    {r4, pc}                 @ 020E2940 1080bdc8
    add      r0, r1, #1               @ 020E2944 010081e2
    cmp      r2, r0                   @ 020E2948 000052e1
    poplt    {r4, pc}                 @ 020E294C 1080bdb8
    beq      loc_020E29E4             @ 020E2950 2300000a
    add      r0, r1, #2               @ 020E2954 020081e2
    cmp      r2, r0                   @ 020E2958 000052e1
    beq      loc_020E2A08             @ 020E295C 2900000a
    pop      {r4, pc}                 @ 020E2960 1080bde8
loc_020E2964:
    mov      r0, r4                   @ 020E2964 0400a0e1
    bl       sub_020E2AC0             @ 020E2968 540000eb
    ldr      r0, [r4, #0x24]          @ 020E296C 240094e5
    ldr      r1, [r4, #0x38]          @ 020E2970 381094e5
    bl       sub_020E2A24             @ 020E2974 2a0000eb
    mov      r1, #0                   @ 020E2978 0010a0e3
    mov      r2, r1                   @ 020E297C 0120a0e1
    mov      r0, #3                   @ 020E2980 0300a0e3
    mov      r3, #0x14                @ 020E2984 1430a0e3
    bl       sub_020797EC             @ 020E2988 975bfeeb
    ldr      r0, [r4, #0x1c]          @ 020E298C 1c0094e5
    add      r0, r0, #1               @ 020E2990 010080e2
    str      r0, [r4, #0x20]          @ 020E2994 200084e5
    pop      {r4, pc}                 @ 020E2998 1080bde8
loc_020E299C:
    mov      r0, #3                   @ 020E299C 0300a0e3
    bl       sub_02079920             @ 020E29A0 de5bfeeb
    cmp      r0, #0                   @ 020E29A4 000050e3
    movne    r0, #0xc8                @ 020E29A8 c800a013
    strne    r0, [r4, #0x20]          @ 020E29AC 20008415
    pop      {r4, pc}                 @ 020E29B0 1080bde8
loc_020E29B4:
    mov      r0, r4                   @ 020E29B4 0400a0e1
    bl       sub_020E2C74             @ 020E29B8 ad0000eb
    pop      {r4, pc}                 @ 020E29BC 1080bde8
loc_020E29C0:
    mov      r0, #3                   @ 020E29C0 0300a0e3
    mov      r1, #1                   @ 020E29C4 0110a0e3
    mov      r2, #0                   @ 020E29C8 0020a0e3
    mov      r3, #0x14                @ 020E29CC 1430a0e3
    bl       sub_020797EC             @ 020E29D0 855bfeeb
    ldr      r0, [r4, #0x1c]          @ 020E29D4 1c0094e5
    add      r0, r0, #1               @ 020E29D8 010080e2
    str      r0, [r4, #0x20]          @ 020E29DC 200084e5
    pop      {r4, pc}                 @ 020E29E0 1080bde8
loc_020E29E4:
    mov      r0, #3                   @ 020E29E4 0300a0e3
    bl       sub_02079920             @ 020E29E8 cc5bfeeb
    cmp      r0, #0                   @ 020E29EC 000050e3
    popeq    {r4, pc}                 @ 020E29F0 1080bd08
    bl       thunk_020FA8A4           @ 020E29F4 aa5f00eb
    ldr      r0, [r4, #0x1c]          @ 020E29F8 1c0094e5
    add      r0, r0, #1               @ 020E29FC 010080e2
    str      r0, [r4, #0x20]          @ 020E2A00 200084e5
    pop      {r4, pc}                 @ 020E2A04 1080bde8
loc_020E2A08:
    bl       sub_020FA888             @ 020E2A08 9e5f00eb
    cmp      r0, #0                   @ 020E2A0C 000050e3
    popeq    {r4, pc}                 @ 020E2A10 1080bd08
    mov      r0, r4                   @ 020E2A14 0400a0e1
    bl       sub_02079118             @ 020E2A18 be59feeb
    pop      {r4, pc}                 @ 020E2A1C 1080bde8
    .word    0x00002710          @ 020E2A20

@ ======================================================================
@ sub_020E2A24  [arm]  addr=0x020E2A24 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E2A24:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020E2A24 f84f2de9
    mov      r5, #0                   @ 020E2A28 0050a0e3
    mov      sl, r1                   @ 020E2A2C 01a0a0e1
    and      r6, r0, #1               @ 020E2A30 016000e2
    and      r7, r0, #2               @ 020E2A34 027000e2
    and      r8, r0, #8               @ 020E2A38 088000e2
    and      sb, r0, #4               @ 020E2A3C 049000e2
    mov      fp, r5                   @ 020E2A40 05b0a0e1
    mvn      r4, #0                   @ 020E2A44 0040e0e3

@ ======================================================================
@ sub_020E2A48  [arm]  addr=0x020E2A48 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02086CB0, sub_020E2A48
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E2A48:
    .arm
    add      r0, sl, r5, lsl #6       @ 020E2A48 05038ae0
    ldr      r1, [r0]                 @ 020E2A4C 001090e5
    tst      r1, #1                   @ 020E2A50 010011e3
    ldrne    r0, [r0, #8]             @ 020E2A54 08009015
    cmpne    r0, r4                   @ 020E2A58 04005011
    beq      loc_020E2AB0             @ 020E2A5C 1300000a
    tst      r1, #0x20                @ 020E2A60 200011e3
    beq      loc_020E2A70             @ 020E2A64 0100000a
    cmp      r6, #0                   @ 020E2A68 000056e3
    bne      loc_020E2A98             @ 020E2A6C 0900001a
loc_020E2A70:
    tst      r1, #0x1c                @ 020E2A70 1c0011e3
    beq      loc_020E2A80             @ 020E2A74 0100000a
    cmp      r7, #0                   @ 020E2A78 000057e3
    bne      loc_020E2A98             @ 020E2A7C 0500001a
loc_020E2A80:
    tst      r1, #0x40                @ 020E2A80 400011e3
    cmpne    r8, #0                   @ 020E2A84 00005813
    bne      loc_020E2A98             @ 020E2A88 0200001a
    tst      r1, #0x80                @ 020E2A8C 800011e3
    cmpne    sb, #0                   @ 020E2A90 00005913
    beq      loc_020E2AA4             @ 020E2A94 0200000a
loc_020E2A98:
    mov      r1, #0x20                @ 020E2A98 2010a0e3
    mov      r2, r1                   @ 020E2A9C 0120a0e1
    b        loc_020E2AAC             @ 020E2AA0 010000ea
loc_020E2AA4:
    mov      r1, fp                   @ 020E2AA4 0b10a0e1
    mov      r2, #0x100               @ 020E2AA8 012ca0e3
loc_020E2AAC:
    bl       sub_02086CB0             @ 020E2AAC 7f90feeb
loc_020E2AB0:
    add      r5, r5, #1               @ 020E2AB0 015085e2
    cmp      r5, #6                   @ 020E2AB4 060055e3
    blt      sub_020E2A48             @ 020E2AB8 e2ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E2ABC f88fbde8

@ ======================================================================
@ sub_020E2AC0  [arm]  addr=0x020E2AC0 size=0x174  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, mode_change, sub_020E2718, thunk_02088128, sub_02087A48, sub_020FA844, thunk_020FA80C, obj_create
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E2AC0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020E2AC0 f8472de9
    sub      sp, sp, #0x54            @ 020E2AC4 54d04de2
    bl       task_get_current         @ 020E2AC8 9c59feeb
    ldr      r1, [pc, #0x154]         @ 020E2ACC 54119fe5 | ptr 0x02144628
    mov      r6, #1                   @ 020E2AD0 0160a0e3
    ldrh     r3, [r1]                 @ 020E2AD4 b030d1e1
    ldrh     r2, [r1, #2]             @ 020E2AD8 b220d1e1
    mov      sl, r0                   @ 020E2ADC 00a0a0e1
    strh     r3, [sp, #0x10]          @ 020E2AE0 b031cde1
    strh     r2, [sp, #0x12]          @ 020E2AE4 b221cde1
    ldrh     r2, [r1, #4]             @ 020E2AE8 b420d1e1
    ldrh     r1, [r1, #6]             @ 020E2AEC b610d1e1
    add      r8, sp, #0xc             @ 020E2AF0 0c808de2
    mov      r7, #0                   @ 020E2AF4 0070a0e3
    mov      r0, r6                   @ 020E2AF8 0600a0e1
    strh     r2, [sp, #0x14]          @ 020E2AFC b421cde1
    strh     r1, [sp, #0x16]          @ 020E2B00 b611cde1
    strh     r7, [r8]                 @ 020E2B04 b070c8e1
    strh     r7, [r8, #2]             @ 020E2B08 b270c8e1
    add      sb, sp, #0x10            @ 020E2B0C 10908de2
    bl       mode_change              @ 020E2B10 fd83feeb
    bl       sub_020E2718             @ 020E2B14 fffeffeb
    mov      r0, r7                   @ 020E2B18 0700a0e1
    mov      r1, #0x10                @ 020E2B1C 1010a0e3
    bl       #0x2259920               @ 020E2B20 7edb05eb
    mov      r5, #0x62                @ 020E2B24 6250a0e3
    mov      r0, r5                   @ 020E2B28 0500a0e1
    bl       thunk_02088128           @ 020E2B2C 7d95feeb
    stm      sp, {r7, sb}             @ 020E2B30 80028de8
    mov      r4, #3                   @ 020E2B34 0340a0e3
    mov      r0, r7                   @ 020E2B38 0700a0e1
    mov      r1, r4                   @ 020E2B3C 0410a0e1
    mov      r2, r5                   @ 020E2B40 0520a0e1
    mov      r3, r7                   @ 020E2B44 0730a0e1
    str      r8, [sp, #8]             @ 020E2B48 08808de5
    bl       sub_02087A48             @ 020E2B4C bd93feeb
    bl       #0x22594e8               @ 020E2B50 64da05eb
    mov      r1, r0                   @ 020E2B54 0010a0e1
    str      r1, [sl, #0x38]          @ 020E2B58 38108ae5
    ldr      r0, [sl, #0x28]          @ 020E2B5C 28009ae5
    bl       #0x2259998               @ 020E2B60 8cdb05eb
    ldr      r0, [sl, #0x24]          @ 020E2B64 24009ae5
    tst      r0, #0x10                @ 020E2B68 100010e3
    beq      loc_020E2BC0             @ 020E2B6C 1300000a
    ldrsh    r1, [sl, #0x30]          @ 020E2B70 f013dae1
    ldr      r0, [sl, #0x2c]          @ 020E2B74 2c009ae5
    sub      r8, sp, #0x10            @ 020E2B78 10804de2
    mov      r2, #2                   @ 020E2B7C 0220a0e3
    add      r5, sp, #0x3c            @ 020E2B80 3c508de2
    mov      r4, r8                   @ 020E2B84 0840a0e1
    str      r6, [sp, #0x3c]          @ 020E2B88 3c608de5
    str      r7, [sp, #0x44]          @ 020E2B8C 44708de5
    str      r7, [sp, #0x48]          @ 020E2B90 48708de5
    str      r2, [sp, #0x40]          @ 020E2B94 40208de5
    str      r1, [sp, #0x4c]          @ 020E2B98 4c108de5
    str      r0, [sp, #0x50]          @ 020E2B9C 50008de5
    ldm      r5!, {r0, r1, r2, r3}    @ 020E2BA0 0f00b5e8
    stm      r4!, {r0, r1, r2, r3}    @ 020E2BA4 0f00a4e8
    ldm      r5, {r0, r1}             @ 020E2BA8 030095e8
    stm      r4, {r0, r1}             @ 020E2BAC 030084e8
    ldm      r8, {r0, r1, r2, r3}     @ 020E2BB0 0f0098e8
    bl       sub_020FA844             @ 020E2BB4 225f00eb
    bl       thunk_020FA80C           @ 020E2BB8 135f00eb
    b        loc_020E2BDC             @ 020E2BBC 060000ea
loc_020E2BC0:
    stm      sp, {r7, sb}             @ 020E2BC0 80028de8
    mov      r0, r6                   @ 020E2BC4 0600a0e1
    mov      r1, r4                   @ 020E2BC8 0410a0e1
    mov      r2, r5                   @ 020E2BCC 0520a0e1
    mov      r3, r7                   @ 020E2BD0 0730a0e1
    str      r8, [sp, #8]             @ 020E2BD4 08808de5
    bl       sub_02087A48             @ 020E2BD8 9a93feeb
loc_020E2BDC:
    ldr      r6, [pc, #0x48]          @ 020E2BDC 48609fe5
    mov      r2, #0                   @ 020E2BE0 0020a0e3
    mov      r5, #8                   @ 020E2BE4 0850a0e3
    mov      r1, #0xa8                @ 020E2BE8 a810a0e3
    str      r1, [sp, #0x20]          @ 020E2BEC 20108de5
    ldr      r0, [pc, #0x38]          @ 020E2BF0 38009fe5
    add      r4, sp, #0x18            @ 020E2BF4 18408de2
    mov      r3, r2                   @ 020E2BF8 0230a0e1
    str      r6, [sp, #0x18]          @ 020E2BFC 18608de5
    str      r5, [sp, #0x1c]          @ 020E2C00 1c508de5
    str      r2, [sp, #0x28]          @ 020E2C04 28208de5
    strb     r2, [sp, #0x30]          @ 020E2C08 3020cde5
    strb     r2, [sp, #0x31]          @ 020E2C0C 3120cde5
    mov      r1, #2                   @ 020E2C10 0210a0e3
    str      r4, [sp]                 @ 020E2C14 00408de5
    bl       obj_create               @ 020E2C18 6387feeb
    str      r0, [sl, #0x34]          @ 020E2C1C 34008ae5
    add      sp, sp, #0x54            @ 020E2C20 54d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020E2C24 f887bde8
    .word    0x02144628          @ 020E2C28
    .word    0x00020065          @ 020E2C2C
    .word    0x0000070F          @ 020E2C30

@ ======================================================================
@ sub_020E2C34  [arm]  addr=0x020E2C34 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, obj_destroy, thunk_02088148, sub_020E2754, display_02083B54
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E2C34:
    .arm
    push     {r4, lr}                 @ 020E2C34 10402de9
    bl       task_get_current         @ 020E2C38 4059feeb
    mov      r4, r0                   @ 020E2C3C 0040a0e1
    ldr      r0, [r4, #0x34]          @ 020E2C40 340094e5
    bl       obj_destroy              @ 020E2C44 5688feeb
    ldr      r0, [r4, #0x38]          @ 020E2C48 380094e5
    bl       #0x22596d0               @ 020E2C4C 9fda05eb
    mov      r0, #0x62                @ 020E2C50 6200a0e3
    bl       thunk_02088148           @ 020E2C54 3b95feeb
    bl       sub_020E2754             @ 020E2C58 bdfeffeb
    bl       display_02083B54         @ 020E2C5C bc83feeb
    ldr      r0, [pc, #8]             @ 020E2C60 08009fe5
    mov      r1, #0                   @ 020E2C64 0010a0e3
    str      r1, [r0]                 @ 020E2C68 001080e5
    pop      {r4, pc}                 @ 020E2C6C 1080bde8
    .word    0x0223B3FC          @ 020E2C70

@ ======================================================================
@ sub_020E2C74  [arm]  addr=0x020E2C74 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, sub_02098DB4, sub_0208C1D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E2C74:
    .arm
    push     {r4, lr}                 @ 020E2C74 10402de9
    mov      r4, r0                   @ 020E2C78 0040a0e1
    bl       thunk_0207A3C0           @ 020E2C7C cf5dfeeb
    tst      r0, #2                   @ 020E2C80 020010e3
    bne      loc_020E2C98             @ 020E2C84 0300001a
    ldr      r0, [r4, #0x34]          @ 020E2C88 340094e5
    bl       sub_02098DB4             @ 020E2C8C 48d8feeb
    cmp      r0, #0                   @ 020E2C90 000050e3
    popeq    {r4, pc}                 @ 020E2C94 1080bd08
loc_020E2C98:
    mov      r0, #2                   @ 020E2C98 0200a0e3
    bl       sub_0208C1D4             @ 020E2C9C 4ca5feeb
    ldr      r0, [pc, #4]             @ 020E2CA0 04009fe5
    str      r0, [r4, #0x20]          @ 020E2CA4 200084e5
    pop      {r4, pc}                 @ 020E2CA8 1080bde8
    .word    0x00002710          @ 020E2CAC

@ ======================================================================
@ sub_020E2CB0  [arm]  addr=0x020E2CB0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E2CB0:
    .arm
    ldr      r0, [pc, #0x10]          @ 020E2CB0 10009fe5
    ldr      r0, [r0]                 @ 020E2CB4 000090e5
    cmp      r0, #0                   @ 020E2CB8 000050e3
    moveq    r0, #1                   @ 020E2CBC 0100a003
    movne    r0, #0                   @ 020E2CC0 0000a013
    bx       lr                       @ 020E2CC4 1eff2fe1
    .word    0x0223B3FC          @ 020E2CC8

@ ======================================================================
@ sub_020E2CCC  [arm]  addr=0x020E2CCC size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create, heap_alloc, alloc_count_inc, mi_cpu_fill8, mi_cpu_copy8, sub_020E33A0
@   - Called from 7 known site(s)
@ ======================================================================
sub_020E2CCC:
    .arm
    push     {r4, r5, r6, lr}         @ 020E2CCC 70402de9
    mov      r2, r0                   @ 020E2CD0 0020a0e1
    mov      r4, r1                   @ 020E2CD4 0140a0e1
    ldr      r0, [pc, #0x70]          @ 020E2CD8 70009fe5 | func pointer
    mov      r1, r2                   @ 020E2CDC 0210a0e1
    bl       task_create              @ 020E2CE0 d158feeb
    ldr      r1, [pc, #0x68]          @ 020E2CE4 68109fe5
    ldr      r2, [pc, #0x68]          @ 020E2CE8 68209fe5 | func pointer
    str      r0, [r1]                 @ 020E2CEC 000081e5
    str      r2, [r0, #0x10]          @ 020E2CF0 102080e5
    ldr      r1, [pc, #0x60]          @ 020E2CF4 60109fe5
    mov      r2, #4                   @ 020E2CF8 0420a0e3
    ldr      r0, [r1]                 @ 020E2CFC 000091e5
    ldr      r1, [pc, #0x58]          @ 020E2D00 58109fe5
    bl       heap_alloc               @ 020E2D04 7016fdeb
    movs     r6, r0                   @ 020E2D08 0060b0e1
    beq      loc_020E2D14             @ 020E2D0C 0000000a
    bl       alloc_count_inc          @ 020E2D10 005dfeeb
loc_020E2D14:
    ldr      r5, [pc, #0x38]          @ 020E2D14 38509fe5
    ldr      r2, [pc, #0x40]          @ 020E2D18 40209fe5
    ldr      r0, [r5]                 @ 020E2D1C 000095e5
    mov      r1, #0                   @ 020E2D20 0010a0e3
    str      r6, [r0, #0x1c]          @ 020E2D24 1c6080e5
    ldr      r0, [r5]                 @ 020E2D28 000095e5
    ldr      r0, [r0, #0x1c]          @ 020E2D2C 1c0090e5
    bl       mi_cpu_fill8             @ 020E2D30 9494fceb
    ldr      r1, [r5]                 @ 020E2D34 001095e5
    mov      r0, r4                   @ 020E2D38 0400a0e1
    ldr      r1, [r1, #0x1c]          @ 020E2D3C 1c1091e5
    mov      r2, #0x24                @ 020E2D40 2420a0e3
    bl       mi_cpu_copy8             @ 020E2D44 ed94fceb
    bl       sub_020E33A0             @ 020E2D48 940100eb
    pop      {r4, r5, r6, pc}         @ 020E2D4C 7080bde8
    .word    0x020E4500          @ 020E2D50 | func pointer -> sub_020E4500
    .word    0x0223B408          @ 020E2D54
    .word    0x020E3D0C          @ 020E2D58 | func pointer -> sub_020E3D0C
    .word    0x02173614          @ 020E2D5C
    .word    0x00001AD0          @ 020E2D60

@ ======================================================================
@ sub_020E2D64  [arm]  addr=0x020E2D64 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E2E3C, thunk_02092F3C, sub_02079118
@   - Called from 4 known site(s)
@ ======================================================================
sub_020E2D64:
    .arm
    push     {r4, lr}                 @ 020E2D64 10402de9
    ldr      r4, [pc, #0x1c]          @ 020E2D68 1c409fe5
    ldr      r0, [r4]                 @ 020E2D6C 000094e5
    cmp      r0, #0                   @ 020E2D70 000050e3
    popeq    {r4, pc}                 @ 020E2D74 1080bd08
    bl       sub_020E2E3C             @ 020E2D78 2f0000eb
    bl       thunk_02092F3C           @ 020E2D7C 6ec0feeb
    ldr      r0, [r4]                 @ 020E2D80 000094e5
    bl       sub_02079118             @ 020E2D84 e358feeb
    pop      {r4, pc}                 @ 020E2D88 1080bde8
    .word    0x0223B408          @ 020E2D8C
    .word    0xE59F0018          @ 020E2D90
    .word    0xE5900000          @ 020E2D94
    .word    0xE3500000          @ 020E2D98
    .word    0x13A00001          @ 020E2D9C
    .word    0x03A00000          @ 020E2DA0
    .word    0xE1A00800          @ 020E2DA4
    .word    0xE1A00840          @ 020E2DA8
    .word    0xE12FFF1E          @ 020E2DAC
    .word    0x0223B408          @ 020E2DB0

@ ======================================================================
@ sub_020E2DB4  [arm]  addr=0x020E2DB4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020930A8
@   - Called from 9 known site(s)
@ ======================================================================
sub_020E2DB4:
    .arm
    push     {r4, lr}                 @ 020E2DB4 10402de9
    mov      r4, r0                   @ 020E2DB8 0040a0e1
    bl       thunk_020930A8           @ 020E2DBC b9c0feeb
    ldr      r0, [pc, #0x10]          @ 020E2DC0 10009fe5
    ldr      r0, [r0]                 @ 020E2DC4 000090e5
    ldr      r0, [r0, #0x1c]          @ 020E2DC8 1c0090e5
    add      r0, r0, #0x1700          @ 020E2DCC 170c80e2
    strh     r4, [r0, #0x60]          @ 020E2DD0 b046c0e1
    pop      {r4, pc}                 @ 020E2DD4 1080bde8
    .word    0x0223B408          @ 020E2DD8

@ ======================================================================
@ sub_020E2DDC  [arm]  addr=0x020E2DDC size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA964
@   - Called from 10 known site(s)
@ ======================================================================
sub_020E2DDC:
    .arm
    push     {r3, lr}                 @ 020E2DDC 08402de9
    ldr      r2, [pc, #0x50]          @ 020E2DE0 50209fe5
    mov      r1, r0                   @ 020E2DE4 0010a0e1
    ldr      r0, [r2]                 @ 020E2DE8 000092e5
    ldr      r0, [r0, #0x1c]          @ 020E2DEC 1c0090e5
    add      r0, r0, #0x1700          @ 020E2DF0 170c80e2
    strh     r1, [r0, #0x68]          @ 020E2DF4 b816c0e1
    ldr      r0, [r2]                 @ 020E2DF8 000092e5
    ldr      r2, [r0, #0x1c]          @ 020E2DFC 1c2090e5
    add      r0, r2, #0x1000          @ 020E2E00 010a82e2
    ldr      r0, [r0, #0x754]         @ 020E2E04 540790e5
    cmp      r0, #0                   @ 020E2E08 000050e3
    beq      loc_020E2E20             @ 020E2E0C 0300000a
    add      r0, r2, #0x24            @ 020E2E10 240082e2
    mov      r1, #0                   @ 020E2E14 0010a0e3
    bl       sub_020CA964             @ 020E2E18 d19effeb
    pop      {r3, pc}                 @ 020E2E1C 0880bde8
loc_020E2E20:
    ldr      r0, [r2, #0x1c]          @ 020E2E20 1c0092e5
    tst      r0, #0x80                @ 020E2E24 800010e3
    popeq    {r3, pc}                 @ 020E2E28 0880bd08
    add      r0, r2, #0x24            @ 020E2E2C 240082e2
    bl       sub_020CA964             @ 020E2E30 cb9effeb
    pop      {r3, pc}                 @ 020E2E34 0880bde8
    .word    0x0223B408          @ 020E2E38

@ ======================================================================
@ sub_020E2E3C  [arm]  addr=0x020E2E3C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0209AB34
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E2E3C:
    .arm
    push     {r3, lr}                 @ 020E2E3C 08402de9
    ldr      r0, [pc, #0x24]          @ 020E2E40 24009fe5
    ldr      r0, [r0]                 @ 020E2E44 000090e5
    ldr      r0, [r0, #0x1c]          @ 020E2E48 1c0090e5
    add      r0, r0, #0x1700          @ 020E2E4C 170c80e2
    ldrsh    r1, [r0, #0x58]          @ 020E2E50 f815d0e1
    cmp      r1, #0                   @ 020E2E54 000051e3
    popeq    {r3, pc}                 @ 020E2E58 0880bd08
    mov      r1, #0                   @ 020E2E5C 0010a0e3
    strh     r1, [r0, #0x58]          @ 020E2E60 b815c0e1
    bl       thunk_0209AB34           @ 020E2E64 32dffeeb
    pop      {r3, pc}                 @ 020E2E68 0880bde8
    .word    0x0223B408          @ 020E2E6C

@ ======================================================================
@ sub_020E2E70  [arm]  addr=0x020E2E70 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020E2E70:
    .arm
    ldr      r1, [pc, #0x10]          @ 020E2E70 10109fe5
    ldr      r1, [r1]                 @ 020E2E74 001091e5
    ldr      r1, [r1, #0x1c]          @ 020E2E78 1c1091e5
    add      r1, r1, #0x1700          @ 020E2E7C 171c81e2
    strh     r0, [r1, #0x66]          @ 020E2E80 b606c1e1
    bx       lr                       @ 020E2E84 1eff2fe1
    .word    0x0223B408          @ 020E2E88

@ ======================================================================
@ sub_020E2E8C  [arm]  addr=0x020E2E8C size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0209310C
@   - Called from 13 known site(s)
@ ======================================================================
sub_020E2E8C:
    .arm
    push     {r3, lr}                 @ 020E2E8C 08402de9
    sub      sp, sp, #8               @ 020E2E90 08d04de2
    add      r0, sp, #4               @ 020E2E94 04008de2
    add      r1, sp, #2               @ 020E2E98 02108de2
    add      r2, sp, #0               @ 020E2E9C 00208de2
    bl       sub_0209310C             @ 020E2EA0 99c0feeb
    ldr      r0, [pc, #0x44]          @ 020E2EA4 44009fe5
    ldrsh    r2, [sp]                 @ 020E2EA8 f020dde1
    ldr      ip, [r0]                 @ 020E2EAC 00c090e5
    ldrsh    r1, [sp, #2]             @ 020E2EB0 f210dde1
    ldr      r3, [ip, #0x1c]          @ 020E2EB4 1c309ce5
    mov      r0, #0x8c                @ 020E2EB8 8c00a0e3
    add      r2, r2, r1               @ 020E2EBC 012082e0
    mla      r1, r2, r0, r3           @ 020E2EC0 923021e0
    add      r0, r3, #0x348           @ 020E2EC4 d20f83e2
    add      r1, r1, #0x9c            @ 020E2EC8 9c1081e2
    add      r0, r0, #0x1400          @ 020E2ECC 050b80e2
    ldm      r1, {r2, r3}             @ 020E2ED0 0c0091e8
    stm      r0, {r2, r3}             @ 020E2ED4 0c0080e8
    ldr      r0, [ip, #0x1c]          @ 020E2ED8 1c009ce5
    add      r1, r0, #0x1000          @ 020E2EDC 011a80e2
    ldr      r0, [r1, #0x748]         @ 020E2EE0 480791e5
    ldr      r1, [r1, #0x74c]         @ 020E2EE4 4c1791e5
    add      sp, sp, #8               @ 020E2EE8 08d08de2
    pop      {r3, pc}                 @ 020E2EEC 0880bde8
    .word    0x0223B408          @ 020E2EF0

@ ======================================================================
@ thunk_020E2EF4  [arm]  addr=0x020E2EF4 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 4 known site(s)
@ ======================================================================
thunk_020E2EF4:
    .arm
    ldr      ip, [pc]                 @ 020E2EF4 00c09fe5 | func pointer
    bx       ip                       @ 020E2EF8 1cff2fe1
    .word    0x020931C0          @ 020E2EFC | func pointer -> sub_020931C0

@ ======================================================================
@ sub_020E2F00  [arm]  addr=0x020E2F00 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E2F00:
    .arm
    ldr      r0, [pc, #0x10]          @ 020E2F00 10009fe5
    ldr      r0, [r0]                 @ 020E2F04 000090e5
    ldr      r0, [r0, #0x1c]          @ 020E2F08 1c0090e5
    add      r0, r0, #0x1700          @ 020E2F0C 170c80e2
    ldrsh    r0, [r0, #0x64]          @ 020E2F10 f406d0e1
    bx       lr                       @ 020E2F14 1eff2fe1
    .word    0x0223B408          @ 020E2F18

@ ======================================================================
@ sub_020E2F1C  [arm]  addr=0x020E2F1C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0209310C
@   - Called from 5 known site(s)
@ ======================================================================
sub_020E2F1C:
    .arm
    push     {r4, lr}                 @ 020E2F1C 10402de9
    mov      r4, r3                   @ 020E2F20 0340a0e1
    bl       sub_0209310C             @ 020E2F24 78c0feeb
    ldr      r0, [pc, #0x14]          @ 020E2F28 14009fe5
    ldr      r0, [r0]                 @ 020E2F2C 000090e5
    ldr      r0, [r0, #0x1c]          @ 020E2F30 1c0090e5
    add      r0, r0, #0x1700          @ 020E2F34 170c80e2
    ldrsh    r0, [r0, #0x5e]          @ 020E2F38 fe05d0e1
    strh     r0, [r4]                 @ 020E2F3C b000c4e1
    pop      {r4, pc}                 @ 020E2F40 1080bde8
    .word    0x0223B408          @ 020E2F44

@ ======================================================================
@ sub_020E2F48  [arm]  addr=0x020E2F48 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02093198, sub_020CB308, sub_02092F8C
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E2F48:
    .arm
    push     {r4, lr}                 @ 020E2F48 10402de9
    ldr      r1, [pc, #0x54]          @ 020E2F4C 54109fe5
    ldr      r1, [r1]                 @ 020E2F50 001091e5
    cmp      r1, #0                   @ 020E2F54 000051e3
    popeq    {r4, pc}                 @ 020E2F58 1080bd08
    cmp      r0, #0                   @ 020E2F5C 000050e3
    ldrge    r1, [r1, #0x1c]          @ 020E2F60 1c1091a5
    addge    r1, r1, #0x1700          @ 020E2F64 171c81a2
    strhge   r0, [r1, #0x5e]          @ 020E2F68 be05c1a1
    bl       sub_02093198             @ 020E2F6C 89c0feeb
    ldr      r4, [pc, #0x30]          @ 020E2F70 30409fe5
    ldr      r0, [r4]                 @ 020E2F74 000094e5
    ldr      r3, [r0, #0x1c]          @ 020E2F78 1c3090e5
    add      r0, r3, #0x1700          @ 020E2F7C 170c83e2
    ldrsh    r1, [r0, #0x5a]          @ 020E2F80 fa15d0e1
    ldrsh    r2, [r0, #0x5e]          @ 020E2F84 fe25d0e1
    add      r0, r3, #0x28            @ 020E2F88 280083e2
    bl       sub_020CB308             @ 020E2F8C dda0ffeb
    ldr      r0, [r4]                 @ 020E2F90 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E2F94 1c0090e5
    add      r0, r0, #0x1700          @ 020E2F98 170c80e2
    ldrsh    r0, [r0, #0x5a]          @ 020E2F9C fa05d0e1
    bl       sub_02092F8C             @ 020E2FA0 f9bffeeb
    pop      {r4, pc}                 @ 020E2FA4 1080bde8
    .word    0x0223B408          @ 020E2FA8

@ ======================================================================
@ sub_020E2FAC  [arm]  addr=0x020E2FAC size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E36CC, sub_020CB308, sub_02092F8C, sub_02093364, sub_020E3044, sub_02093330
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E2FAC:
    .arm
    push     {r3, r4, r5, lr}         @ 020E2FAC 38402de9
    ldr      r5, [pc, #0x88]          @ 020E2FB0 88509fe5
    mov      r4, r0                   @ 020E2FB4 0040a0e1
    ldr      r0, [r5]                 @ 020E2FB8 000095e5
    cmp      r0, #0                   @ 020E2FBC 000050e3
    popeq    {r3, r4, r5, pc}         @ 020E2FC0 3880bd08
    ldr      r1, [r0, #0x1c]          @ 020E2FC4 1c1090e5
    ldr      r0, [r1, #0x1c]          @ 020E2FC8 1c0091e5
    bic      r0, r0, #0x7f            @ 020E2FCC 7f00c0e3
    str      r0, [r1, #0x1c]          @ 020E2FD0 1c0081e5
    ldr      r0, [r5]                 @ 020E2FD4 000095e5
    ldr      r1, [r0, #0x1c]          @ 020E2FD8 1c1090e5
    ldr      r0, [r1, #0x1c]          @ 020E2FDC 1c0091e5
    orr      r0, r0, r4               @ 020E2FE0 040080e1
    str      r0, [r1, #0x1c]          @ 020E2FE4 1c0081e5
    bl       sub_020E36CC             @ 020E2FE8 b70100eb
    ldr      r0, [r5]                 @ 020E2FEC 000095e5
    ldr      r3, [r0, #0x1c]          @ 020E2FF0 1c3090e5
    add      r0, r3, #0x1700          @ 020E2FF4 170c83e2
    ldrsh    r1, [r0, #0x5a]          @ 020E2FF8 fa15d0e1
    ldrsh    r2, [r0, #0x5e]          @ 020E2FFC fe25d0e1
    add      r0, r3, #0x28            @ 020E3000 280083e2
    bl       sub_020CB308             @ 020E3004 bfa0ffeb
    ldr      r0, [r5]                 @ 020E3008 000095e5
    ldr      r0, [r0, #0x1c]          @ 020E300C 1c0090e5
    add      r0, r0, #0x1700          @ 020E3010 170c80e2
    ldrsh    r0, [r0, #0x5a]          @ 020E3014 fa05d0e1
    bl       sub_02092F8C             @ 020E3018 dbbffeeb
    ldr      r0, [r5]                 @ 020E301C 000095e5
    ldr      r0, [r0, #0x1c]          @ 020E3020 1c0090e5
    add      r0, r0, #0x1700          @ 020E3024 170c80e2
    ldrsh    r0, [r0, #0x5c]          @ 020E3028 fc05d0e1
    bl       sub_02093364             @ 020E302C ccc0feeb
    mov      r0, r4                   @ 020E3030 0400a0e1
    bl       sub_020E3044             @ 020E3034 020000eb
    bl       sub_02093330             @ 020E3038 bcc0feeb
    pop      {r3, r4, r5, pc}         @ 020E303C 3880bde8
    .word    0x0223B408          @ 020E3040

@ ======================================================================
@ sub_020E3044  [arm]  addr=0x020E3044 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE81C
@   - Called from 3 known site(s)
@ ======================================================================
sub_020E3044:
    .arm
    push     {r3, lr}                 @ 020E3044 08402de9
    and      r0, r0, #0x7f            @ 020E3048 7f0000e2
    cmp      r0, #0x7f                @ 020E304C 7f0050e3
    moveq    r0, #0x28                @ 020E3050 2800a003
    popeq    {r3, pc}                 @ 020E3054 0880bd08
    cmp      r0, #0x1e                @ 020E3058 1e0050e3
    bne      loc_020E3070             @ 020E305C 0300001a
    bl       sub_020AE81C             @ 020E3060 ed2dffeb
    lsl      r0, r0, #0x13            @ 020E3064 8009a0e1
    asr      r0, r0, #0x10            @ 020E3068 4008a0e1
    pop      {r3, pc}                 @ 020E306C 0880bde8
loc_020E3070:
    tst      r0, #0x1e                @ 020E3070 1e0010e3
    movne    r0, #8                   @ 020E3074 0800a013
    popne    {r3, pc}                 @ 020E3078 0880bd18
    tst      r0, #1                   @ 020E307C 010010e3
    movne    r0, #6                   @ 020E3080 0600a013
    popne    {r3, pc}                 @ 020E3084 0880bd18
    tst      r0, #0x20                @ 020E3088 200010e3
    movne    r0, #8                   @ 020E308C 0800a013
    popne    {r3, pc}                 @ 020E3090 0880bd18
    tst      r0, #0x40                @ 020E3094 400010e3
    movne    r0, #0x27                @ 020E3098 2700a013
    moveq    r0, #0                   @ 020E309C 0000a003
    pop      {r3, pc}                 @ 020E30A0 0880bde8

@ ======================================================================
@ sub_020E30A4  [arm]  addr=0x020E30A4 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E36CC, sub_020CB308, sub_02092F8C
@   - Called from 3 known site(s)
@ ======================================================================
sub_020E30A4:
    .arm
    push     {r4, lr}                 @ 020E30A4 10402de9
    ldr      r3, [pc, #0x6c]          @ 020E30A8 6c309fe5
    ldr      r3, [r3]                 @ 020E30AC 003093e5
    cmp      r3, #0                   @ 020E30B0 000053e3
    popeq    {r4, pc}                 @ 020E30B4 1080bd08
    ldr      r3, [r3, #0x1c]          @ 020E30B8 1c3093e5
    cmp      r1, #0                   @ 020E30BC 000051e3
    ldreq    r1, [r3, #0x1c]          @ 020E30C0 1c109305
    mvneq    r0, r0                   @ 020E30C4 0000e001
    andeq    r0, r1, r0               @ 020E30C8 00000100
    ldrne    r1, [r3, #0x1c]          @ 020E30CC 1c109315
    orrne    r0, r1, r0               @ 020E30D0 00008111
    str      r0, [r3, #0x1c]          @ 020E30D4 1c0083e5
    cmp      r2, #1                   @ 020E30D8 010052e3
    popne    {r4, pc}                 @ 020E30DC 1080bd18
    bl       sub_020E36CC             @ 020E30E0 790100eb
    ldr      r4, [pc, #0x30]          @ 020E30E4 30409fe5
    ldr      r0, [r4]                 @ 020E30E8 000094e5
    ldr      r3, [r0, #0x1c]          @ 020E30EC 1c3090e5
    add      r0, r3, #0x1700          @ 020E30F0 170c83e2
    ldrsh    r1, [r0, #0x5a]          @ 020E30F4 fa15d0e1
    ldrsh    r2, [r0, #0x5e]          @ 020E30F8 fe25d0e1
    add      r0, r3, #0x28            @ 020E30FC 280083e2
    bl       sub_020CB308             @ 020E3100 80a0ffeb
    ldr      r0, [r4]                 @ 020E3104 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E3108 1c0090e5
    add      r0, r0, #0x1700          @ 020E310C 170c80e2
    ldrsh    r0, [r0, #0x5a]          @ 020E3110 fa05d0e1
    bl       sub_02092F8C             @ 020E3114 9cbffeeb
    pop      {r4, pc}                 @ 020E3118 1080bde8
    .word    0x0223B408          @ 020E311C

@ ======================================================================
@ sub_020E3120  [arm]  addr=0x020E3120 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E3120:
    .arm
    push     {r4, r5, r6, lr}         @ 020E3120 70402de9
    ldr      lr, [pc, #0x48]          @ 020E3124 48e09fe5
    ldr      r3, [lr]                 @ 020E3128 00309ee5
    cmp      r3, #0                   @ 020E312C 000053e3
    popeq    {r4, r5, r6, pc}         @ 020E3130 7080bd08
    mov      r6, #0                   @ 020E3134 0060a0e3
    mov      ip, #0x8c                @ 020E3138 8cc0a0e3

@ ======================================================================
@ sub_020E313C  [arm]  addr=0x020E313C size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020E313C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E313C:
    .arm
    ldr      r3, [lr]                 @ 020E313C 00309ee5
    ldr      r3, [r3, #0x1c]          @ 020E3140 1c3093e5
    smlabb   r5, r6, ip, r3           @ 020E3144 863c05e1
    ldr      r3, [r5, #0xa0]          @ 020E3148 a03095e5
    ldr      r4, [r5, #0x9c]          @ 020E314C 9c4095e5
    cmp      r1, r3                   @ 020E3150 030051e1
    add      r3, r6, #1               @ 020E3154 013086e2
    lsl      r3, r3, #0x10            @ 020E3158 0338a0e1
    cmpeq    r0, r4                   @ 020E315C 04005001
    asr      r6, r3, #0x10            @ 020E3160 4368a0e1
    strheq   r2, [r5, #0xae]          @ 020E3164 be2ac501
    cmp      r6, #0x28                @ 020E3168 280056e3
    blt      sub_020E313C             @ 020E316C f2ffffba
    pop      {r4, r5, r6, pc}         @ 020E3170 7080bde8
    .word    0x0223B408          @ 020E3174

@ ======================================================================
@ sub_020E3178  [arm]  addr=0x020E3178 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E3178:
    .arm
    push     {r4, r5, r6, lr}         @ 020E3178 70402de9
    ldr      r6, [pc, #0xa0]          @ 020E317C a0609fe5
    mov      r5, r0                   @ 020E3180 0050a0e1
    ldr      r0, [r6]                 @ 020E3184 000096e5
    cmp      r0, #0                   @ 020E3188 000050e3
    popeq    {r4, r5, r6, pc}         @ 020E318C 7080bd08
    ldr      r0, [r0, #0x1c]          @ 020E3190 1c0090e5
    mov      r4, #0                   @ 020E3194 0040a0e3
    add      r0, r0, #0x208           @ 020E3198 820f80e2
    mov      r1, r4                   @ 020E319C 0410a0e1
    add      r0, r0, #0x1400          @ 020E31A0 050b80e2
    mov      r2, #0x140               @ 020E31A4 052da0e3
    bl       mi_cpu_fill8             @ 020E31A8 7693fceb
    ldr      r3, [r6]                 @ 020E31AC 003096e5

@ ======================================================================
@ sub_020E31B0  [arm]  addr=0x020E31B0 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E31B0, sub_020E36CC, sub_02093198, sub_02092F8C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E31B0:
    .arm
    add      r0, r5, r4, lsl #3       @ 020E31B0 840185e0
    ldr      r2, [r0, #4]             @ 020E31B4 042090e5
    ldr      r6, [r0]                 @ 020E31B8 006090e5
    cmp      r2, #0                   @ 020E31BC 000052e3
    cmpeq    r6, #0                   @ 020E31C0 00005603
    beq      loc_020E31F0             @ 020E31C4 0900000a
    ldr      r0, [r3, #0x1c]          @ 020E31C8 1c0093e5
    add      r1, r4, #1               @ 020E31CC 011084e2
    add      r0, r0, r4, lsl #3       @ 020E31D0 840180e0
    add      r0, r0, #0x1000          @ 020E31D4 010a80e2
    lsl      r1, r1, #0x10            @ 020E31D8 0118a0e1
    str      r6, [r0, #0x608]         @ 020E31DC 086680e5
    asr      r4, r1, #0x10            @ 020E31E0 4148a0e1
    str      r2, [r0, #0x60c]         @ 020E31E4 0c2680e5
    cmp      r4, #0x28                @ 020E31E8 280054e3
    blt      sub_020E31B0             @ 020E31EC efffffba
loc_020E31F0:
    ldr      r0, [r3, #0x1c]          @ 020E31F0 1c0093e5
    mov      r1, #0                   @ 020E31F4 0010a0e3
    add      r0, r0, #0x1700          @ 020E31F8 170c80e2
    strh     r1, [r0, #0x62]          @ 020E31FC b216c0e1
    bl       sub_020E36CC             @ 020E3200 310100eb
    bl       sub_02093198             @ 020E3204 e3bffeeb
    ldr      r0, [pc, #0x14]          @ 020E3208 14009fe5
    ldr      r0, [r0]                 @ 020E320C 000090e5
    ldr      r0, [r0, #0x1c]          @ 020E3210 1c0090e5
    add      r0, r0, #0x1700          @ 020E3214 170c80e2
    ldrsh    r0, [r0, #0x5a]          @ 020E3218 fa05d0e1
    bl       sub_02092F8C             @ 020E321C 5abffeeb
    pop      {r4, r5, r6, pc}         @ 020E3220 7080bde8
    .word    0x0223B408          @ 020E3224

@ ======================================================================
@ sub_020E3228  [arm]  addr=0x020E3228 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E3228:
    .arm
    push     {r4, r5, r6, lr}         @ 020E3228 70402de9
    ldr      r6, [pc, #0xa0]          @ 020E322C a0609fe5
    mov      r5, r0                   @ 020E3230 0050a0e1
    ldr      r0, [r6]                 @ 020E3234 000096e5
    cmp      r0, #0                   @ 020E3238 000050e3
    popeq    {r4, r5, r6, pc}         @ 020E323C 7080bd08
    ldr      r0, [r0, #0x1c]          @ 020E3240 1c0090e5
    mov      r4, #0                   @ 020E3244 0040a0e3
    add      r0, r0, #0x208           @ 020E3248 820f80e2
    mov      r1, r4                   @ 020E324C 0410a0e1
    add      r0, r0, #0x1400          @ 020E3250 050b80e2
    mov      r2, #0x140               @ 020E3254 052da0e3
    bl       mi_cpu_fill8             @ 020E3258 4a93fceb
    ldr      r3, [r6]                 @ 020E325C 003096e5

@ ======================================================================
@ sub_020E3260  [arm]  addr=0x020E3260 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E3260, sub_020E36CC, sub_02093198, sub_02092F8C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E3260:
    .arm
    add      r0, r5, r4, lsl #3       @ 020E3260 840185e0
    ldr      r2, [r0, #4]             @ 020E3264 042090e5
    ldr      r6, [r0]                 @ 020E3268 006090e5
    cmp      r2, #0                   @ 020E326C 000052e3
    cmpeq    r6, #0                   @ 020E3270 00005603
    beq      loc_020E32A0             @ 020E3274 0900000a
    ldr      r0, [r3, #0x1c]          @ 020E3278 1c0093e5
    add      r1, r4, #1               @ 020E327C 011084e2
    add      r0, r0, r4, lsl #3       @ 020E3280 840180e0
    add      r0, r0, #0x1000          @ 020E3284 010a80e2
    lsl      r1, r1, #0x10            @ 020E3288 0118a0e1
    str      r6, [r0, #0x608]         @ 020E328C 086680e5
    asr      r4, r1, #0x10            @ 020E3290 4148a0e1
    str      r2, [r0, #0x60c]         @ 020E3294 0c2680e5
    cmp      r4, #0x28                @ 020E3298 280054e3
    blt      sub_020E3260             @ 020E329C efffffba
loc_020E32A0:
    ldr      r0, [r3, #0x1c]          @ 020E32A0 1c0093e5
    mov      r1, #1                   @ 020E32A4 0110a0e3
    add      r0, r0, #0x1700          @ 020E32A8 170c80e2
    strh     r1, [r0, #0x62]          @ 020E32AC b216c0e1
    bl       sub_020E36CC             @ 020E32B0 050100eb
    bl       sub_02093198             @ 020E32B4 b7bffeeb
    ldr      r0, [pc, #0x14]          @ 020E32B8 14009fe5
    ldr      r0, [r0]                 @ 020E32BC 000090e5
    ldr      r0, [r0, #0x1c]          @ 020E32C0 1c0090e5
    add      r0, r0, #0x1700          @ 020E32C4 170c80e2
    ldrsh    r0, [r0, #0x5a]          @ 020E32C8 fa05d0e1
    bl       sub_02092F8C             @ 020E32CC 2ebffeeb
    pop      {r4, r5, r6, pc}         @ 020E32D0 7080bde8
    .word    0x0223B408          @ 020E32D4

@ ======================================================================
@ sub_020E32D8  [arm]  addr=0x020E32D8 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_020E36CC, sub_020CB308, sub_02092F8C, sub_02093364
@   - Called from 3 known site(s)
@ ======================================================================
sub_020E32D8:
    .arm
    push     {r4, lr}                 @ 020E32D8 10402de9
    ldr      r4, [pc, #0x6c]          @ 020E32DC 6c409fe5
    ldr      r0, [r4]                 @ 020E32E0 000094e5
    cmp      r0, #0                   @ 020E32E4 000050e3
    popeq    {r4, pc}                 @ 020E32E8 1080bd08
    ldr      r0, [r0, #0x1c]          @ 020E32EC 1c0090e5
    mov      r1, #0                   @ 020E32F0 0010a0e3
    add      r0, r0, #0x208           @ 020E32F4 820f80e2
    add      r0, r0, #0x1400          @ 020E32F8 050b80e2
    mov      r2, #0x140               @ 020E32FC 052da0e3
    bl       mi_cpu_fill8             @ 020E3300 2093fceb
    bl       sub_020E36CC             @ 020E3304 f00000eb
    ldr      r0, [r4]                 @ 020E3308 000094e5
    ldr      r3, [r0, #0x1c]          @ 020E330C 1c3090e5
    add      r0, r3, #0x1700          @ 020E3310 170c83e2
    ldrsh    r1, [r0, #0x5a]          @ 020E3314 fa15d0e1
    ldrsh    r2, [r0, #0x5e]          @ 020E3318 fe25d0e1
    add      r0, r3, #0x28            @ 020E331C 280083e2
    bl       sub_020CB308             @ 020E3320 f89fffeb
    ldr      r0, [r4]                 @ 020E3324 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E3328 1c0090e5
    add      r0, r0, #0x1700          @ 020E332C 170c80e2
    ldrsh    r0, [r0, #0x5a]          @ 020E3330 fa05d0e1
    bl       sub_02092F8C             @ 020E3334 14bffeeb
    ldr      r0, [r4]                 @ 020E3338 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E333C 1c0090e5
    add      r0, r0, #0x1700          @ 020E3340 170c80e2
    ldrsh    r0, [r0, #0x5c]          @ 020E3344 fc05d0e1
    bl       sub_02093364             @ 020E3348 05c0feeb
    pop      {r4, pc}                 @ 020E334C 1080bde8
    .word    0x0223B408          @ 020E3350

@ ======================================================================
@ sub_020E3354  [arm]  addr=0x020E3354 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
sub_020E3354:
    .arm
    ldr      r0, [pc, #0x18]          @ 020E3354 18009fe5
    ldr      r0, [r0]                 @ 020E3358 000090e5
    cmp      r0, #0                   @ 020E335C 000050e3
    moveq    r0, #0                   @ 020E3360 0000a003
    ldrne    r0, [r0, #0x1c]          @ 020E3364 1c009015
    addne    r0, r0, #0x1000          @ 020E3368 010a8012
    ldrne    r0, [r0, #0x754]         @ 020E336C 54079015
    bx       lr                       @ 020E3370 1eff2fe1
    .word    0x0223B408          @ 020E3374

@ ======================================================================
@ sub_020E3378  [arm]  addr=0x020E3378 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02093710
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E3378:
    .arm
    push     {r3, lr}                 @ 020E3378 08402de9
    bl       sub_02093710             @ 020E337C e3c0feeb
    ldr      r2, [pc, #0x14]          @ 020E3380 14209fe5
    mov      r1, #0x8c                @ 020E3384 8c10a0e3
    ldr      r2, [r2]                 @ 020E3388 002092e5
    ldr      r2, [r2, #0x1c]          @ 020E338C 1c2092e5
    smlabb   r0, r0, r1, r2           @ 020E3390 802100e1
    ldrsb    r0, [r0, #0xb1]          @ 020E3394 d10bd0e1
    pop      {r3, pc}                 @ 020E3398 0880bde8
    .word    0x0223B408          @ 020E339C

@ ======================================================================
@ sub_020E33A0  [arm]  addr=0x020E33A0 size=0x32C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA784, sub_020CA7D4, sub_020E36CC, sub_020CB308, sub_02092E88, msg_copy_string_pack1, sub_02092ECC, sub_02092EF8 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E33A0:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 020E33A0 f0402de9
    sub      sp, sp, #0x74            @ 020E33A4 74d04de2
    ldr      r4, [pc, #0x314]         @ 020E33A8 14439fe5
    mov      r7, #0                   @ 020E33AC 0070a0e3
    ldr      r1, [r4]                 @ 020E33B0 001094e5
    mov      r0, r7                   @ 020E33B4 0700a0e1
    ldr      r2, [r1, #0x1c]          @ 020E33B8 1c2091e5
    mov      r1, r7                   @ 020E33BC 0710a0e1
    add      r2, r2, #0x24            @ 020E33C0 242082e2
    bl       sub_020CA784             @ 020E33C4 ee9cffeb
    ldr      r0, [r4]                 @ 020E33C8 000094e5
    ldr      r5, [r4]                 @ 020E33CC 005094e5
    ldr      r1, [r0, #0x1c]          @ 020E33D0 1c1090e5
    mov      r6, #0                   @ 020E33D4 0060a0e3
    ldr      r1, [r1]                 @ 020E33D8 001091e5
    cmp      r1, #1                   @ 020E33DC 010051e3
    mov      r1, #0x61                @ 020E33E0 6110a0e3
    str      r1, [sp, #8]             @ 020E33E4 08108de5
    ldr      r2, [r5, #0x1c]          @ 020E33E8 1c2095e5
    mov      r1, #0x100               @ 020E33EC 011ca0e3
    ldrsh    r3, [r2, #0x10]          @ 020E33F0 f031d2e1
    mov      r2, #0xa8                @ 020E33F4 a820a0e3
    moveq    r7, #1                   @ 020E33F8 0170a003
    strb     r3, [sp, #0x20]          @ 020E33FC 2030cde5
    ldr      r3, [r5, #0x1c]          @ 020E3400 1c3095e5
    ldr      r3, [r3, #4]             @ 020E3404 043093e5
    strb     r3, [sp, #0x21]          @ 020E3408 2130cde5
    str      r2, [sp, #0x10]          @ 020E340C 10208de5
    str      r1, [sp, #0xc]           @ 020E3410 0c108de5
    ldr      r1, [r5, #0x1c]          @ 020E3414 1c1095e5
    mov      r5, #0x29                @ 020E3418 2950a0e3
    ldr      r1, [r1, #0x1c]          @ 020E341C 1c1091e5
    tst      r1, #0x2000              @ 020E3420 020a11e3
    strne    r2, [sp, #0x10]          @ 020E3424 10208d15
    ldr      ip, [r0, #0x1c]          @ 020E3428 1cc090e5
    add      r0, sp, #8               @ 020E342C 08008de2
    str      r6, [sp]                 @ 020E3430 00608de5
    str      r0, [sp, #4]             @ 020E3434 04008de5
    ldrsh    r3, [ip, #0xe]           @ 020E3438 fe30dce1
    mov      r1, r5                   @ 020E343C 0510a0e1
    mov      r2, r7                   @ 020E3440 0720a0e1
    add      r0, ip, #0x24            @ 020E3444 24008ce2
    and      r3, r3, #0xff            @ 020E3448 ff3003e2
    bl       sub_020CA7D4             @ 020E344C e09cffeb
    ldr      r0, [r4]                 @ 020E3450 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E3454 1c0090e5
    ldrsh    r1, [r0, #0x16]          @ 020E3458 f611d0e1
    add      r0, r0, #0x1700          @ 020E345C 170c80e2
    strh     r1, [r0, #0x5e]          @ 020E3460 be15c0e1
    bl       sub_020E36CC             @ 020E3464 980000eb
    ldr      r0, [r4]                 @ 020E3468 000094e5
    ldr      r3, [r0, #0x1c]          @ 020E346C 1c3090e5
    add      r0, r3, #0x1700          @ 020E3470 170c83e2
    ldrsh    r1, [r0, #0x5a]          @ 020E3474 fa15d0e1
    ldrsh    r2, [r0, #0x5e]          @ 020E3478 fe25d0e1
    add      r0, r3, #0x28            @ 020E347C 280083e2
    bl       sub_020CB308             @ 020E3480 a09fffeb
    rsb      r5, r5, #0x22c           @ 020E3484 8b5f65e2
    mov      r0, r5                   @ 020E3488 0500a0e1
    bl       sub_02092E88             @ 020E348C 7dbefeeb
    ldr      r1, [pc, #0x230]         @ 020E3490 30129fe5 | func pointer
    ldr      r0, [r4]                 @ 020E3494 000094e5
    str      r6, [sp, #0x2c]          @ 020E3498 2c608de5
    str      r6, [sp, #0x34]          @ 020E349C 34608de5
    str      r1, [sp, #0x30]          @ 020E34A0 30108de5
    ldr      r1, [r0, #0x1c]          @ 020E34A4 1c1090e5
    mov      r3, #1                   @ 020E34A8 0130a0e3
    ldr      r1, [r1]                 @ 020E34AC 001091e5
    mov      r2, #3                   @ 020E34B0 0320a0e3
    str      r1, [sp, #0x3c]          @ 020E34B4 3c108de5
    ldr      r1, [r0, #0x1c]          @ 020E34B8 1c1090e5
    ldr      ip, [r4]                 @ 020E34BC 00c094e5
    ldr      r1, [r1, #4]             @ 020E34C0 041091e5
    mov      r6, #3                   @ 020E34C4 0360a0e3
    strh     r5, [sp, #0x44]          @ 020E34C8 b454cde1
    str      r1, [sp, #0x40]          @ 020E34CC 40108de5
    ldr      r1, [r0, #0x1c]          @ 020E34D0 1c1090e5
    mov      r5, #1                   @ 020E34D4 0150a0e3
    ldrsh    r1, [r1, #0xc]           @ 020E34D8 fc10d1e1
    strh     r1, [sp, #0x46]          @ 020E34DC b614cde1
    ldr      r1, [r0, #0x1c]          @ 020E34E0 1c1090e5
    ldrsh    r1, [r1, #0xe]           @ 020E34E4 fe10d1e1
    add      r1, r1, #1               @ 020E34E8 011081e2
    strh     r1, [sp, #0x48]          @ 020E34EC b814cde1
    ldr      r1, [r0, #0x1c]          @ 020E34F0 1c1090e5
    ldrsh    r1, [r1, #0x10]          @ 020E34F4 f011d1e1
    strh     r1, [sp, #0x4a]          @ 020E34F8 ba14cde1
    ldr      r1, [r0, #0x1c]          @ 020E34FC 1c1090e5
    ldr      r1, [r1, #4]             @ 020E3500 041091e5
    strh     r1, [sp, #0x4c]          @ 020E3504 bc14cde1
    ldr      r1, [r0, #0x1c]          @ 020E3508 1c1090e5
    add      r1, r1, #0x1700          @ 020E350C 171c81e2
    ldrsh    r1, [r1, #0x5a]          @ 020E3510 fa15d1e1
    strh     r1, [sp, #0x4e]          @ 020E3514 be14cde1
    strh     r3, [sp, #0x50]          @ 020E3518 b035cde1
    strh     r2, [sp, #0x52]          @ 020E351C b225cde1
    ldr      r0, [r0, #0x1c]          @ 020E3520 1c0090e5
    mov      r3, #0xe                 @ 020E3524 0e30a0e3
    ldr      r0, [r0, #0x1c]          @ 020E3528 1c0090e5
    mov      r1, #2                   @ 020E352C 0210a0e3
    tst      r0, #0x2000              @ 020E3530 020a10e3
    movne    r0, #4                   @ 020E3534 0400a013
    strhne   r0, [sp, #0x52]          @ 020E3538 b205cd11
    ldr      r0, [ip, #0x1c]          @ 020E353C 1c009ce5
    ldrsh    r0, [r0, #0x14]          @ 020E3540 f401d0e1
    strh     r0, [sp, #0x54]          @ 020E3544 b405cde1
    ldr      r2, [ip, #0x1c]          @ 020E3548 1c209ce5
    mov      r0, #0x4d                @ 020E354C 4d00a0e3
    ldrsh    r7, [r2, #0x12]          @ 020E3550 f271d2e1
    mov      r2, #7                   @ 020E3554 0720a0e3
    strh     r7, [sp, #0x56]          @ 020E3558 b675cde1
    strh     r6, [sp, #0x58]          @ 020E355C b865cde1
    strh     r5, [sp, #0x60]          @ 020E3560 b056cde1
    strh     r3, [sp, #0x62]          @ 020E3564 b236cde1
    strh     r1, [sp, #0x64]          @ 020E3568 b416cde1
    ldr      r1, [ip, #0x1c]          @ 020E356C 1c109ce5
    add      r1, r1, #0xa6            @ 020E3570 a61081e2
    add      r1, r1, #0x1a00          @ 020E3574 1a1c81e2
    bl       msg_copy_string_pack1    @ 020E3578 fd9fffeb
    ldr      r0, [r4]                 @ 020E357C 000094e5
    mov      r2, #0x9000              @ 020E3580 092aa0e3
    ldr      r1, [r0, #0x1c]          @ 020E3584 1c1090e5
    add      r1, r1, #0xa6            @ 020E3588 a61081e2
    add      r1, r1, #0x1a00          @ 020E358C 1a1c81e2
    str      r2, [sp, #0x5c]          @ 020E3590 5c208de5
    str      r1, [sp, #0x68]          @ 020E3594 68108de5
    ldr      r1, [r0, #0x1c]          @ 020E3598 1c1090e5
    ldr      r1, [r1, #0x1c]          @ 020E359C 1c1091e5
    tst      r1, #0x100               @ 020E35A0 010c11e3
    orrne    r1, r2, #0x4000          @ 020E35A4 01198213
    bicne    r1, r1, #0x2000          @ 020E35A8 021ac113
    strne    r1, [sp, #0x5c]          @ 020E35AC 5c108d15
    orreq    r1, r2, #0x2000          @ 020E35B0 021a8203
    biceq    r1, r1, #0x4000          @ 020E35B4 0119c103
    streq    r1, [sp, #0x5c]          @ 020E35B8 5c108d05
    ldr      r1, [r0, #0x1c]          @ 020E35BC 1c1090e5
    ldr      r1, [r1, #0x1c]          @ 020E35C0 1c1091e5
    tst      r1, #0x200               @ 020E35C4 020c11e3
    ldrne    r1, [sp, #0x5c]          @ 020E35C8 5c109d15
    orrne    r1, r1, #0x80            @ 020E35CC 80108113
    strne    r1, [sp, #0x5c]          @ 020E35D0 5c108d15
    ldreq    r1, [sp, #0x5c]          @ 020E35D4 5c109d05
    orreq    r1, r1, #0x20            @ 020E35D8 20108103
    streq    r1, [sp, #0x5c]          @ 020E35DC 5c108d05
    ldr      r1, [r0, #0x1c]          @ 020E35E0 1c1090e5
    ldr      r1, [r1, #0x1c]          @ 020E35E4 1c1091e5
    tst      r1, #0x800               @ 020E35E8 020b11e3
    ldrne    r1, [sp, #0x5c]          @ 020E35EC 5c109d15
    orrne    r1, r1, #0x10000         @ 020E35F0 01188113
    strne    r1, [sp, #0x5c]          @ 020E35F4 5c108d15
    ldr      r1, [r0, #0x1c]          @ 020E35F8 1c1090e5
    ldr      r1, [r1, #0x1c]          @ 020E35FC 1c1091e5
    tst      r1, #0x4000              @ 020E3600 010911e3
    ldrne    r1, [sp, #0x5c]          @ 020E3604 5c109d15
    orrne    r1, r1, #0x20000         @ 020E3608 02188113
    strne    r1, [sp, #0x5c]          @ 020E360C 5c108d15
    ldr      r1, [r0, #0x1c]          @ 020E3610 1c1090e5
    ldr      r1, [r1, #0x1c]          @ 020E3614 1c1091e5
    tst      r1, #0x8000              @ 020E3618 020911e3
    ldrne    r1, [sp, #0x5c]          @ 020E361C 5c109d15
    orrne    r1, r1, #0x40000         @ 020E3620 01178113
    strne    r1, [sp, #0x5c]          @ 020E3624 5c108d15
    ldr      r1, [r0, #0x1c]          @ 020E3628 1c1090e5
    ldr      r1, [r1, #0x1c]          @ 020E362C 1c1091e5
    tst      r1, #0x1000              @ 020E3630 010a11e3
    movne    r2, #4                   @ 020E3634 0420a013
    movne    r1, #0x9100              @ 020E3638 911ca013
    strhne   r2, [sp, #0x58]          @ 020E363C b825cd11
    strne    r1, [sp, #0x5c]          @ 020E3640 5c108d15
    ldr      r1, [r0, #0x1c]          @ 020E3644 1c1090e5
    ldr      r1, [r1, #0x1c]          @ 020E3648 1c1091e5
    tst      r1, #0x10000             @ 020E364C 010811e3
    ldrne    r1, [sp, #0x5c]          @ 020E3650 5c109d15
    orrne    r1, r1, #0x80000         @ 020E3654 02178113
    strne    r1, [sp, #0x5c]          @ 020E3658 5c108d15
    ldr      r0, [r0, #0x1c]          @ 020E365C 1c0090e5
    ldr      r0, [r0, #0x1c]          @ 020E3660 1c0090e5
    tst      r0, #0x20000             @ 020E3664 020810e3
    ldrne    r0, [sp, #0x5c]          @ 020E3668 5c009d15
    orrne    r0, r0, #0x100000        @ 020E366C 01068013
    strne    r0, [sp, #0x5c]          @ 020E3670 5c008d15
    add      r0, sp, #0x2c            @ 020E3674 2c008de2
    bl       sub_02092ECC             @ 020E3678 13befeeb
    bl       sub_02092EF8             @ 020E367C 1dbefeeb
    ldr      r0, [r4]                 @ 020E3680 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E3684 1c0090e5
    add      r0, r0, #0x1700          @ 020E3688 170c80e2
    ldrsh    r0, [r0, #0x5a]          @ 020E368C fa05d0e1
    bl       sub_02093364             @ 020E3690 33bffeeb
    ldr      r0, [r4]                 @ 020E3694 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E3698 1c0090e5
    ldr      r0, [r0, #0x1c]          @ 020E369C 1c0090e5
    bl       sub_020E3044             @ 020E36A0 67feffeb
    bl       sub_02093330             @ 020E36A4 21bffeeb
    ldr      r0, [r4]                 @ 020E36A8 000094e5
    mov      r1, #1                   @ 020E36AC 0110a0e3
    ldr      r0, [r0, #0x1c]          @ 020E36B0 1c0090e5
    add      r0, r0, #0x1700          @ 020E36B4 170c80e2
    strh     r1, [r0, #0x68]          @ 020E36B8 b816c0e1
    add      sp, sp, #0x74            @ 020E36BC 74d08de2
    pop      {r4, r5, r6, r7, pc}     @ 020E36C0 f080bde8
    .word    0x0223B408          @ 020E36C4
    .word    0x020E3D68          @ 020E36C8 | func pointer -> sub_020E3D68

@ ======================================================================
@ sub_020E36CC  [arm]  addr=0x020E36CC size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 6 known site(s)
@ ======================================================================
sub_020E36CC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020E36CC f84f2de9
    ldr      r5, [pc, #0x62c]         @ 020E36D0 2c569fe5
    mov      r6, #0                   @ 020E36D4 0060a0e3
    ldr      r0, [r5]                 @ 020E36D8 000095e5
    ldr      r2, [pc, #0x624]         @ 020E36DC 24269fe5
    ldr      r0, [r0, #0x1c]          @ 020E36E0 1c0090e5
    mov      r1, r6                   @ 020E36E4 0610a0e1
    add      r0, r0, #0x28            @ 020E36E8 280080e2
    mov      fp, #1                   @ 020E36EC 01b0a0e3
    bl       mi_cpu_fill8             @ 020E36F0 2492fceb
    ldr      r0, [r5]                 @ 020E36F4 000095e5
    ldr      r3, [r0, #0x1c]          @ 020E36F8 1c3090e5
    add      r1, r3, #0x1700          @ 020E36FC 171c83e2
    ldrsh    r0, [r1, #0x62]          @ 020E3700 f206d1e1
    cmp      r0, #1                   @ 020E3704 010050e3
    bne      loc_020E3728             @ 020E3708 0600001a
    add      r0, r3, #0x1000          @ 020E370C 010a83e2
    ldr      r2, [r0, #0x60c]         @ 020E3710 0c2690e5
    ldr      r0, [r0, #0x608]         @ 020E3714 080690e5
    cmp      r2, r6                   @ 020E3718 060052e1
    cmpeq    r0, r6                   @ 020E371C 06005001
    strheq   r6, [r1, #0x5a]          @ 020E3720 ba65c101
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E3724 f88fbd08
loc_020E3728:
    ldr      r0, [r3, #0x1c]          @ 020E3728 1c0093e5
    mov      sb, #0                   @ 020E372C 0090a0e3
    tst      r0, #0x1000              @ 020E3730 010a10e3
    beq      loc_020E3960             @ 020E3734 8900000a
    mov      sl, sb                   @ 020E3738 09a0a0e1
    mov      r7, #4                   @ 020E373C 0470a0e3
    mov      r6, #3                   @ 020E3740 0360a0e3
    mov      r4, #2                   @ 020E3744 0240a0e3

@ ======================================================================
@ sub_020E3748  [arm]  addr=0x020E3748 size=0x21C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020AED04, save_digimon_find_slot, save_digimon_get, sub_020CB5F4, sub_020E3748
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E3748:
    .arm
    mov      r0, sl                   @ 020E3748 0a00a0e1
    bl       sub_020AED04             @ 020E374C 6c2dffeb
    mov      r8, r0                   @ 020E3750 0080a0e1
    ldm      r8, {r0, r1}             @ 020E3754 030098e8
    cmp      r1, #0                   @ 020E3758 000051e3
    cmpeq    r0, #0                   @ 020E375C 00005003
    beq      loc_020E3934             @ 020E3760 7300000a
    bl       save_digimon_find_slot   @ 020E3764 a529ffeb
    bl       save_digimon_get         @ 020E3768 bd29ffeb
    cmp      r0, #0                   @ 020E376C 000050e3
    beq      loc_020E3934             @ 020E3770 6f00000a
    ldr      r0, [r5]                 @ 020E3774 000095e5
    ldr      r0, [r0, #0x1c]          @ 020E3778 1c0090e5
    ldr      r0, [r0, #0x1c]          @ 020E377C 1c0090e5
    tst      r0, #2                   @ 020E3780 020010e3
    beq      loc_020E37E4             @ 020E3784 1600000a
    ldm      r8, {r0, r1}             @ 020E3788 030098e8
    bl       sub_020CB5F4             @ 020E378C 989fffeb
    cmp      r0, #1                   @ 020E3790 010050e3
    bne      loc_020E37E4             @ 020E3794 1200001a
    ldr      r1, [r5]                 @ 020E3798 001095e5
    add      r0, sb, #1               @ 020E379C 010089e2
    ldr      r2, [r1, #0x1c]          @ 020E37A0 1c2091e5
    lsl      r1, r0, #0x10            @ 020E37A4 0018a0e1
    mov      r0, #0x8c                @ 020E37A8 8c00a0e3
    smulbb   r0, sb, r0               @ 020E37AC 890060e1
    add      r2, r2, r0               @ 020E37B0 002082e0
    strb     sl, [r2, #0xb1]          @ 020E37B4 b1a0c2e5
    asr      sb, r1, #0x10            @ 020E37B8 4198a0e1
    ldr      r1, [r5]                 @ 020E37BC 001095e5
    ldr      r1, [r1, #0x1c]          @ 020E37C0 1c1091e5
    add      r1, r1, r0               @ 020E37C4 001081e0
    strh     r7, [r1, #0xa6]          @ 020E37C8 b67ac1e1
    ldr      r1, [r5]                 @ 020E37CC 001095e5
    ldm      r8, {r2, r3}             @ 020E37D0 0c0098e8
    ldr      r1, [r1, #0x1c]          @ 020E37D4 1c1091e5
    add      r0, r1, r0               @ 020E37D8 000081e0
    add      r0, r0, #0x9c            @ 020E37DC 9c0080e2
    stm      r0, {r2, r3}             @ 020E37E0 0c0080e8
loc_020E37E4:
    ldr      r0, [r5]                 @ 020E37E4 000095e5
    ldr      r0, [r0, #0x1c]          @ 020E37E8 1c0090e5
    ldr      r0, [r0, #0x1c]          @ 020E37EC 1c0090e5
    tst      r0, #4                   @ 020E37F0 040010e3
    beq      loc_020E3854             @ 020E37F4 1600000a
    ldm      r8, {r0, r1}             @ 020E37F8 030098e8
    bl       sub_020CB5F4             @ 020E37FC 7c9fffeb
    cmp      r0, #2                   @ 020E3800 020050e3
    bne      loc_020E3854             @ 020E3804 1200001a
    ldr      r1, [r5]                 @ 020E3808 001095e5
    add      r0, sb, #1               @ 020E380C 010089e2
    ldr      r2, [r1, #0x1c]          @ 020E3810 1c2091e5
    lsl      r1, r0, #0x10            @ 020E3814 0018a0e1
    mov      r0, #0x8c                @ 020E3818 8c00a0e3
    smulbb   r0, sb, r0               @ 020E381C 890060e1
    add      r2, r2, r0               @ 020E3820 002082e0
    strb     sl, [r2, #0xb1]          @ 020E3824 b1a0c2e5
    asr      sb, r1, #0x10            @ 020E3828 4198a0e1
    ldr      r1, [r5]                 @ 020E382C 001095e5
    ldr      r1, [r1, #0x1c]          @ 020E3830 1c1091e5
    add      r1, r1, r0               @ 020E3834 001081e0
    strh     r6, [r1, #0xa6]          @ 020E3838 b66ac1e1
    ldr      r1, [r5]                 @ 020E383C 001095e5
    ldm      r8, {r2, r3}             @ 020E3840 0c0098e8
    ldr      r1, [r1, #0x1c]          @ 020E3844 1c1091e5
    add      r0, r1, r0               @ 020E3848 000081e0
    add      r0, r0, #0x9c            @ 020E384C 9c0080e2
    stm      r0, {r2, r3}             @ 020E3850 0c0080e8
loc_020E3854:
    ldr      r0, [r5]                 @ 020E3854 000095e5
    ldr      r0, [r0, #0x1c]          @ 020E3858 1c0090e5
    ldr      r0, [r0, #0x1c]          @ 020E385C 1c0090e5
    tst      r0, #8                   @ 020E3860 080010e3
    beq      loc_020E38C4             @ 020E3864 1600000a
    ldm      r8, {r0, r1}             @ 020E3868 030098e8
    bl       sub_020CB5F4             @ 020E386C 609fffeb
    cmp      r0, #3                   @ 020E3870 030050e3
    bne      loc_020E38C4             @ 020E3874 1200001a
    ldr      r1, [r5]                 @ 020E3878 001095e5
    add      r0, sb, #1               @ 020E387C 010089e2
    ldr      r2, [r1, #0x1c]          @ 020E3880 1c2091e5
    lsl      r1, r0, #0x10            @ 020E3884 0018a0e1
    mov      r0, #0x8c                @ 020E3888 8c00a0e3
    smulbb   r0, sb, r0               @ 020E388C 890060e1
    add      r2, r2, r0               @ 020E3890 002082e0
    strb     sl, [r2, #0xb1]          @ 020E3894 b1a0c2e5
    asr      sb, r1, #0x10            @ 020E3898 4198a0e1
    ldr      r1, [r5]                 @ 020E389C 001095e5
    ldr      r1, [r1, #0x1c]          @ 020E38A0 1c1091e5
    add      r1, r1, r0               @ 020E38A4 001081e0
    strh     r4, [r1, #0xa6]          @ 020E38A8 b64ac1e1
    ldr      r1, [r5]                 @ 020E38AC 001095e5
    ldm      r8, {r2, r3}             @ 020E38B0 0c0098e8
    ldr      r1, [r1, #0x1c]          @ 020E38B4 1c1091e5
    add      r0, r1, r0               @ 020E38B8 000081e0
    add      r0, r0, #0x9c            @ 020E38BC 9c0080e2
    stm      r0, {r2, r3}             @ 020E38C0 0c0080e8
loc_020E38C4:
    ldr      r0, [r5]                 @ 020E38C4 000095e5
    ldr      r0, [r0, #0x1c]          @ 020E38C8 1c0090e5
    ldr      r0, [r0, #0x1c]          @ 020E38CC 1c0090e5
    tst      r0, #0x10                @ 020E38D0 100010e3
    beq      loc_020E3934             @ 020E38D4 1600000a
    ldm      r8, {r0, r1}             @ 020E38D8 030098e8
    bl       sub_020CB5F4             @ 020E38DC 449fffeb
    cmp      r0, #4                   @ 020E38E0 040050e3
    bne      loc_020E3934             @ 020E38E4 1200001a
    ldr      r1, [r5]                 @ 020E38E8 001095e5
    add      r0, sb, #1               @ 020E38EC 010089e2
    ldr      r2, [r1, #0x1c]          @ 020E38F0 1c2091e5
    lsl      r1, r0, #0x10            @ 020E38F4 0018a0e1
    mov      r0, #0x8c                @ 020E38F8 8c00a0e3
    smulbb   r0, sb, r0               @ 020E38FC 890060e1
    add      r2, r2, r0               @ 020E3900 002082e0
    strb     sl, [r2, #0xb1]          @ 020E3904 b1a0c2e5
    asr      sb, r1, #0x10            @ 020E3908 4198a0e1
    ldr      r1, [r5]                 @ 020E390C 001095e5
    ldr      r1, [r1, #0x1c]          @ 020E3910 1c1091e5
    add      r1, r1, r0               @ 020E3914 001081e0
    strh     fp, [r1, #0xa6]          @ 020E3918 b6bac1e1
    ldr      r1, [r5]                 @ 020E391C 001095e5
    ldm      r8, {r2, r3}             @ 020E3920 0c0098e8
    ldr      r1, [r1, #0x1c]          @ 020E3924 1c1091e5
    add      r0, r1, r0               @ 020E3928 000081e0
    add      r0, r0, #0x9c            @ 020E392C 9c0080e2
    stm      r0, {r2, r3}             @ 020E3930 0c0080e8
loc_020E3934:
    add      r0, sl, #1               @ 020E3934 01008ae2
    lsl      r0, r0, #0x10            @ 020E3938 0008a0e1
    asr      sl, r0, #0x10            @ 020E393C 40a8a0e1
    cmp      sl, #8                   @ 020E3940 08005ae3
    blt      sub_020E3748             @ 020E3944 7fffffba
    ldr      r0, [pc, #0x3b4]         @ 020E3948 b4039fe5
    ldr      r0, [r0]                 @ 020E394C 000090e5
    ldr      r0, [r0, #0x1c]          @ 020E3950 1c0090e5
    add      r0, r0, #0x1700          @ 020E3954 170c80e2
    strh     sb, [r0, #0x5a]          @ 020E3958 ba95c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E395C f88fbde8
loc_020E3960:
    mov      fp, sb                   @ 020E3960 09b0a0e1

@ ======================================================================
@ sub_020E3964  [arm]  addr=0x020E3964 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: save_digimon_get, digimon_uid_valid
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E3964:
    .arm
    mov      r0, fp                   @ 020E3964 0b00a0e1
    bl       save_digimon_get         @ 020E3968 3d29ffeb
    mov      r7, r0                   @ 020E396C 0070a0e1
    bl       digimon_uid_valid        @ 020E3970 4429ffeb
    cmp      r0, #0                   @ 020E3974 000050e3
    beq      loc_020E3C88             @ 020E3978 c200000a
    ldr      r0, [r5]                 @ 020E397C 000095e5
    ldr      r2, [r0, #0x1c]          @ 020E3980 1c2090e5
    add      r0, r2, #0x1700          @ 020E3984 170c82e2
    ldrsh    r0, [r0, #0x62]          @ 020E3988 f206d0e1
    cmp      r0, #0                   @ 020E398C 000050e3
    bne      loc_020E39EC             @ 020E3990 1500001a
    mov      r1, #0                   @ 020E3994 0010a0e3
    mov      r0, r1                   @ 020E3998 0100a0e1

@ ======================================================================
@ sub_020E399C  [arm]  addr=0x020E399C size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E399C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E399C:
    .arm
    add      r3, r2, r0, lsl #3       @ 020E399C 803182e0
    add      r3, r3, #0x1000          @ 020E39A0 013a83e2
    ldr      sl, [r3, #0x60c]         @ 020E39A4 0ca693e5
    ldr      ip, [r3, #0x608]         @ 020E39A8 08c693e5
    cmp      sl, #0                   @ 020E39AC 00005ae3
    cmpeq    ip, #0                   @ 020E39B0 00005c03
    beq      loc_020E39E0             @ 020E39B4 0900000a
    ldm      r7, {r4, r8}             @ 020E39B8 100197e8
    cmp      r8, sl                   @ 020E39BC 0a0058e1
    cmpeq    r4, ip                   @ 020E39C0 0c005401
    moveq    r1, #1                   @ 020E39C4 0110a003
    beq      loc_020E39E0             @ 020E39C8 0400000a
    add      r0, r0, #1               @ 020E39CC 010080e2
    lsl      r0, r0, #0x10            @ 020E39D0 0008a0e1
    asr      r0, r0, #0x10            @ 020E39D4 4008a0e1
    cmp      r0, #0x28                @ 020E39D8 280050e3
    blt      sub_020E399C             @ 020E39DC eeffffba
loc_020E39E0:
    cmp      r1, #0                   @ 020E39E0 000051e3
    bne      loc_020E3C88             @ 020E39E4 a700001a
    b        loc_020E3A48             @ 020E39E8 160000ea
loc_020E39EC:
    cmp      r0, #1                   @ 020E39EC 010050e3
    bne      loc_020E3A48             @ 020E39F0 1400001a
    mov      r0, #0                   @ 020E39F4 0000a0e3
    mov      r1, r0                   @ 020E39F8 0010a0e1

@ ======================================================================
@ sub_020E39FC  [arm]  addr=0x020E39FC size=0x310  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020E39FC, sub_020AE46C, sub_020AE4C4, sub_020AE508, sub_020E3964, sub_020E3044
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E39FC:
    .arm
    add      r3, r2, r1, lsl #3       @ 020E39FC 813182e0
    add      r3, r3, #0x1000          @ 020E3A00 013a83e2
    ldr      sl, [r3, #0x60c]         @ 020E3A04 0ca693e5
    ldr      ip, [r3, #0x608]         @ 020E3A08 08c693e5
    cmp      sl, #0                   @ 020E3A0C 00005ae3
    cmpeq    ip, #0                   @ 020E3A10 00005c03
    beq      loc_020E3A40             @ 020E3A14 0900000a
    ldm      r7, {r4, r8}             @ 020E3A18 100197e8
    cmp      r8, sl                   @ 020E3A1C 0a0058e1
    cmpeq    r4, ip                   @ 020E3A20 0c005401
    moveq    r0, #1                   @ 020E3A24 0100a003
    beq      loc_020E3A40             @ 020E3A28 0400000a
    add      r1, r1, #1               @ 020E3A2C 011081e2
    lsl      r1, r1, #0x10            @ 020E3A30 0118a0e1
    asr      r1, r1, #0x10            @ 020E3A34 4118a0e1
    cmp      r1, #0x28                @ 020E3A38 280051e3
    blt      sub_020E39FC             @ 020E3A3C eeffffba
loc_020E3A40:
    cmp      r0, #0                   @ 020E3A40 000050e3
    beq      loc_020E3C88             @ 020E3A44 8f00000a
loc_020E3A48:
    mov      sl, #0                   @ 020E3A48 00a0a0e3
    mov      r8, #6                   @ 020E3A4C 0680a0e3
    ldm      r7, {r0, r1}             @ 020E3A50 030097e8
    mov      r4, #0x8c                @ 020E3A54 8c40a0e3
    bl       sub_020AE46C             @ 020E3A58 832affeb
    cmp      r0, #0                   @ 020E3A5C 000050e3
    movne    r8, sl                   @ 020E3A60 0a80a011
    mov      r2, #0                   @ 020E3A64 0020a0e3
    ldm      r7, {r0, r1}             @ 020E3A68 030097e8
    bl       sub_020AE4C4             @ 020E3A6C 942affeb
    cmp      r0, #0                   @ 020E3A70 000050e3
    movne    r8, #1                   @ 020E3A74 0180a013
    mov      r2, #1                   @ 020E3A78 0120a0e3
    ldm      r7, {r0, r1}             @ 020E3A7C 030097e8
    bl       sub_020AE4C4             @ 020E3A80 8f2affeb
    cmp      r0, #0                   @ 020E3A84 000050e3
    movne    r8, #2                   @ 020E3A88 0280a013
    mov      r2, #2                   @ 020E3A8C 0220a0e3
    ldm      r7, {r0, r1}             @ 020E3A90 030097e8
    bl       sub_020AE4C4             @ 020E3A94 8a2affeb
    cmp      r0, #0                   @ 020E3A98 000050e3
    movne    r8, #3                   @ 020E3A9C 0380a013
    mov      r2, #3                   @ 020E3AA0 0320a0e3
    ldm      r7, {r0, r1}             @ 020E3AA4 030097e8
    bl       sub_020AE4C4             @ 020E3AA8 852affeb
    cmp      r0, #0                   @ 020E3AAC 000050e3
    movne    r8, #4                   @ 020E3AB0 0480a013
    ldm      r7, {r0, r1}             @ 020E3AB4 030097e8
    bl       sub_020AE508             @ 020E3AB8 922affeb
    cmp      r0, #0                   @ 020E3ABC 000050e3
    ldr      r0, [pc, #0x23c]         @ 020E3AC0 3c029fe5
    movne    r8, #5                   @ 020E3AC4 0580a013
    ldr      r0, [r0]                 @ 020E3AC8 000090e5
    ldr      r2, [r0, #0x1c]          @ 020E3ACC 1c2090e5
    ldr      r1, [r2, #0x1c]          @ 020E3AD0 1c1092e5
    tst      r1, #1                   @ 020E3AD4 010011e3
    beq      loc_020E3B0C             @ 020E3AD8 0b00000a
    cmp      r8, #0                   @ 020E3ADC 000058e3
    bne      loc_020E3B0C             @ 020E3AE0 0900001a
    smlabb   r1, sb, r4, r2           @ 020E3AE4 892401e1
    add      r2, sb, #1               @ 020E3AE8 012089e2
    lsl      r2, r2, #0x10            @ 020E3AEC 0228a0e1
    asr      sb, r2, #0x10            @ 020E3AF0 4298a0e1
    add      r2, sl, #1               @ 020E3AF4 01208ae2
    lsl      r2, r2, #0x10            @ 020E3AF8 0228a0e1
    asr      sl, r2, #0x10            @ 020E3AFC 42a8a0e1
    add      r1, r1, #0x9c            @ 020E3B00 9c1081e2
    ldm      r7, {r2, r3}             @ 020E3B04 0c0097e8
    stm      r1, {r2, r3}             @ 020E3B08 0c0081e8
loc_020E3B0C:
    ldr      r2, [r0, #0x1c]          @ 020E3B0C 1c2090e5
    ldr      r1, [r2, #0x1c]          @ 020E3B10 1c1092e5
    tst      r1, #2                   @ 020E3B14 020011e3
    beq      loc_020E3B4C             @ 020E3B18 0b00000a
    cmp      r8, #1                   @ 020E3B1C 010058e3
    bne      loc_020E3B4C             @ 020E3B20 0900001a
    smlabb   r1, sb, r4, r2           @ 020E3B24 892401e1
    add      r2, sb, #1               @ 020E3B28 012089e2
    lsl      r2, r2, #0x10            @ 020E3B2C 0228a0e1
    asr      sb, r2, #0x10            @ 020E3B30 4298a0e1
    add      r2, sl, #1               @ 020E3B34 01208ae2
    lsl      r2, r2, #0x10            @ 020E3B38 0228a0e1
    asr      sl, r2, #0x10            @ 020E3B3C 42a8a0e1
    add      r1, r1, #0x9c            @ 020E3B40 9c1081e2
    ldm      r7, {r2, r3}             @ 020E3B44 0c0097e8
    stm      r1, {r2, r3}             @ 020E3B48 0c0081e8
loc_020E3B4C:
    ldr      r2, [r0, #0x1c]          @ 020E3B4C 1c2090e5
    ldr      r1, [r2, #0x1c]          @ 020E3B50 1c1092e5
    tst      r1, #4                   @ 020E3B54 040011e3
    beq      loc_020E3B8C             @ 020E3B58 0b00000a
    cmp      r8, #2                   @ 020E3B5C 020058e3
    bne      loc_020E3B8C             @ 020E3B60 0900001a
    smlabb   r1, sb, r4, r2           @ 020E3B64 892401e1
    add      r2, sb, #1               @ 020E3B68 012089e2
    lsl      r2, r2, #0x10            @ 020E3B6C 0228a0e1
    asr      sb, r2, #0x10            @ 020E3B70 4298a0e1
    add      r2, sl, #1               @ 020E3B74 01208ae2
    lsl      r2, r2, #0x10            @ 020E3B78 0228a0e1
    asr      sl, r2, #0x10            @ 020E3B7C 42a8a0e1
    add      r1, r1, #0x9c            @ 020E3B80 9c1081e2
    ldm      r7, {r2, r3}             @ 020E3B84 0c0097e8
    stm      r1, {r2, r3}             @ 020E3B88 0c0081e8
loc_020E3B8C:
    ldr      r2, [r0, #0x1c]          @ 020E3B8C 1c2090e5
    ldr      r1, [r2, #0x1c]          @ 020E3B90 1c1092e5
    tst      r1, #8                   @ 020E3B94 080011e3
    beq      loc_020E3BCC             @ 020E3B98 0b00000a
    cmp      r8, #3                   @ 020E3B9C 030058e3
    bne      loc_020E3BCC             @ 020E3BA0 0900001a
    smlabb   r1, sb, r4, r2           @ 020E3BA4 892401e1
    add      r2, sb, #1               @ 020E3BA8 012089e2
    lsl      r2, r2, #0x10            @ 020E3BAC 0228a0e1
    asr      sb, r2, #0x10            @ 020E3BB0 4298a0e1
    add      r2, sl, #1               @ 020E3BB4 01208ae2
    lsl      r2, r2, #0x10            @ 020E3BB8 0228a0e1
    asr      sl, r2, #0x10            @ 020E3BBC 42a8a0e1
    add      r1, r1, #0x9c            @ 020E3BC0 9c1081e2
    ldm      r7, {r2, r3}             @ 020E3BC4 0c0097e8
    stm      r1, {r2, r3}             @ 020E3BC8 0c0081e8
loc_020E3BCC:
    ldr      r2, [r0, #0x1c]          @ 020E3BCC 1c2090e5
    ldr      r1, [r2, #0x1c]          @ 020E3BD0 1c1092e5
    tst      r1, #0x10                @ 020E3BD4 100011e3
    beq      loc_020E3C0C             @ 020E3BD8 0b00000a
    cmp      r8, #4                   @ 020E3BDC 040058e3
    bne      loc_020E3C0C             @ 020E3BE0 0900001a
    smlabb   r1, sb, r4, r2           @ 020E3BE4 892401e1
    add      r2, sb, #1               @ 020E3BE8 012089e2
    lsl      r2, r2, #0x10            @ 020E3BEC 0228a0e1
    asr      sb, r2, #0x10            @ 020E3BF0 4298a0e1
    add      r2, sl, #1               @ 020E3BF4 01208ae2
    lsl      r2, r2, #0x10            @ 020E3BF8 0228a0e1
    asr      sl, r2, #0x10            @ 020E3BFC 42a8a0e1
    add      r1, r1, #0x9c            @ 020E3C00 9c1081e2
    ldm      r7, {r2, r3}             @ 020E3C04 0c0097e8
    stm      r1, {r2, r3}             @ 020E3C08 0c0081e8
loc_020E3C0C:
    ldr      r2, [r0, #0x1c]          @ 020E3C0C 1c2090e5
    ldr      r1, [r2, #0x1c]          @ 020E3C10 1c1092e5
    tst      r1, #0x20                @ 020E3C14 200011e3
    beq      loc_020E3C4C             @ 020E3C18 0b00000a
    cmp      r8, #5                   @ 020E3C1C 050058e3
    bne      loc_020E3C4C             @ 020E3C20 0900001a
    smlabb   r1, sb, r4, r2           @ 020E3C24 892401e1
    add      r2, sb, #1               @ 020E3C28 012089e2
    lsl      r2, r2, #0x10            @ 020E3C2C 0228a0e1
    asr      sb, r2, #0x10            @ 020E3C30 4298a0e1
    add      r2, sl, #1               @ 020E3C34 01208ae2
    lsl      r2, r2, #0x10            @ 020E3C38 0228a0e1
    asr      sl, r2, #0x10            @ 020E3C3C 42a8a0e1
    add      r1, r1, #0x9c            @ 020E3C40 9c1081e2
    ldm      r7, {r2, r3}             @ 020E3C44 0c0097e8
    stm      r1, {r2, r3}             @ 020E3C48 0c0081e8
loc_020E3C4C:
    cmp      sl, #0                   @ 020E3C4C 00005ae3
    bne      loc_020E3C88             @ 020E3C50 0c00001a
    ldr      r1, [r0, #0x1c]          @ 020E3C54 1c1090e5
    ldr      r0, [r1, #0x1c]          @ 020E3C58 1c0091e5
    tst      r0, #0x40                @ 020E3C5C 400010e3
    beq      loc_020E3C88             @ 020E3C60 0800000a
    cmp      r8, #6                   @ 020E3C64 060058e3
    bne      loc_020E3C88             @ 020E3C68 0600001a
    smlabb   r1, sb, r4, r1           @ 020E3C6C 891401e1
    add      r0, sb, #1               @ 020E3C70 010089e2
    lsl      r0, r0, #0x10            @ 020E3C74 0008a0e1
    add      r1, r1, #0x9c            @ 020E3C78 9c1081e2
    ldm      r7, {r2, r3}             @ 020E3C7C 0c0097e8
    stm      r1, {r2, r3}             @ 020E3C80 0c0081e8
    asr      sb, r0, #0x10            @ 020E3C84 4098a0e1
loc_020E3C88:
    add      r0, fp, #1               @ 020E3C88 01008be2
    lsl      r0, r0, #0x10            @ 020E3C8C 0008a0e1
    asr      fp, r0, #0x10            @ 020E3C90 40b8a0e1
    cmp      fp, #0x28                @ 020E3C94 28005be3
    blt      sub_020E3964             @ 020E3C98 31ffffba
    ldr      r0, [r5]                 @ 020E3C9C 000095e5
    ldr      r0, [r0, #0x1c]          @ 020E3CA0 1c0090e5
    add      r0, r0, #0x1700          @ 020E3CA4 170c80e2
    strh     sb, [r0, #0x5c]          @ 020E3CA8 bc95c0e1
    ldr      r0, [r5]                 @ 020E3CAC 000095e5
    ldr      r0, [r0, #0x1c]          @ 020E3CB0 1c0090e5
    ldr      r0, [r0, #0x1c]          @ 020E3CB4 1c0090e5
    tst      r0, #0x400               @ 020E3CB8 010b10e3
    beq      loc_020E3CF0             @ 020E3CBC 0b00000a
    bl       sub_020E3044             @ 020E3CC0 dffcffeb
    cmp      sb, r0                   @ 020E3CC4 000059e1
    bge      loc_020E3CF0             @ 020E3CC8 080000aa
    ldr      r0, [r5]                 @ 020E3CCC 000095e5
    add      r2, sb, #1               @ 020E3CD0 012089e2
    ldr      r1, [r0, #0x1c]          @ 020E3CD4 1c1090e5
    mov      r0, #0x8c                @ 020E3CD8 8c00a0e3
    smlabb   r1, sb, r0, r1           @ 020E3CDC 891001e1
    str      r6, [r1, #0x9c]          @ 020E3CE0 9c6081e5
    lsl      r0, r2, #0x10            @ 020E3CE4 0208a0e1
    str      r6, [r1, #0xa0]          @ 020E3CE8 a06081e5
    asr      sb, r0, #0x10            @ 020E3CEC 4098a0e1
loc_020E3CF0:
    ldr      r0, [r5]                 @ 020E3CF0 000095e5
    ldr      r0, [r0, #0x1c]          @ 020E3CF4 1c0090e5
    add      r0, r0, #0x1700          @ 020E3CF8 170c80e2
    strh     sb, [r0, #0x5a]          @ 020E3CFC ba95c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E3D00 f88fbde8
    .word    0x0223B408          @ 020E3D04
    .word    0x000015E0          @ 020E3D08

@ ======================================================================
@ sub_020E3D0C  [arm]  addr=0x020E3D0C size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA888, alloc_count_dec, heap_free
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E3D0C:
    .arm
    push     {r4, lr}                 @ 020E3D0C 10402de9
    ldr      r4, [pc, #0x48]          @ 020E3D10 48409fe5
    mov      r0, #0                   @ 020E3D14 0000a0e3
    ldr      r2, [r4]                 @ 020E3D18 002094e5
    mov      r1, r0                   @ 020E3D1C 0010a0e1
    ldr      r2, [r2, #0x1c]          @ 020E3D20 1c2092e5
    add      r2, r2, #0x24            @ 020E3D24 242082e2
    bl       sub_020CA888             @ 020E3D28 d69affeb
    ldr      r0, [r4]                 @ 020E3D2C 000094e5
    ldr      r4, [r0, #0x1c]          @ 020E3D30 1c4090e5
    cmp      r4, #0                   @ 020E3D34 000054e3
    beq      loc_020E3D40             @ 020E3D38 0000000a
    bl       alloc_count_dec          @ 020E3D3C fb58feeb
loc_020E3D40:
    ldr      r0, [pc, #0x1c]          @ 020E3D40 1c009fe5
    mov      r1, r4                   @ 020E3D44 0410a0e1
    ldr      r0, [r0]                 @ 020E3D48 000090e5
    bl       heap_free                @ 020E3D4C 6a12fdeb
    ldr      r0, [pc, #8]             @ 020E3D50 08009fe5
    mov      r1, #0                   @ 020E3D54 0010a0e3
    str      r1, [r0]                 @ 020E3D58 001080e5
    pop      {r4, pc}                 @ 020E3D5C 1080bde8
    .word    0x0223B408          @ 020E3D60
    .word    0x02173614          @ 020E3D64

@ ======================================================================
@ sub_020E3D68  [arm]  addr=0x020E3D68 size=0x244  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0209310C, sub_02093398, thunk_0209320C, sub_020AED04, save_digimon_find_slot, save_digimon_get, species_get_info, sub_020AC8E4 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E3D68:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020E3D68 f04f2de9
    sub      sp, sp, #0x44            @ 020E3D6C 44d04de2
    ldr      r5, [pc, #0x75c]         @ 020E3D70 5c579fe5 | ptr 0x02144630
    add      r4, sp, #0x24            @ 020E3D74 24408de2
    ldm      r5!, {r0, r1, r2, r3}    @ 020E3D78 0f00b5e8
    str      r4, [sp, #0x10]          @ 020E3D7C 10408de5
    stm      r4!, {r0, r1, r2, r3}    @ 020E3D80 0f00a4e8
    ldm      r5, {r0, r1, r2, r3}     @ 020E3D84 0f0095e8
    stm      r4, {r0, r1, r2, r3}     @ 020E3D88 0f0084e8
    add      r0, sp, #0x20            @ 020E3D8C 20008de2
    add      r1, sp, #0x1e            @ 020E3D90 1e108de2
    add      r2, sp, #0x1c            @ 020E3D94 1c208de2
    mov      r4, #0x8c                @ 020E3D98 8c40a0e3
    mov      r6, #2                   @ 020E3D9C 0260a0e3
    bl       sub_0209310C             @ 020E3DA0 d9bcfeeb
    ldrsh    r0, [sp, #0x20]          @ 020E3DA4 f002dde1
    mov      sl, #0                   @ 020E3DA8 00a0a0e3
    cmp      r0, #0                   @ 020E3DAC 000050e3
    addle    sp, sp, #0x44            @ 020E3DB0 44d08dd2
    pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E3DB4 f08fbdd8
    ldr      r0, [sp, #0x3c]          @ 020E3DB8 3c009de5
    ldr      r5, [pc, #0x714]         @ 020E3DBC 14579fe5
    str      r0, [sp, #0xc]           @ 020E3DC0 0c008de5
    ldr      r0, [sp, #0x40]          @ 020E3DC4 40009de5
    mov      fp, sl                   @ 020E3DC8 0ab0a0e1
    str      r0, [sp, #8]             @ 020E3DCC 08008de5
    mvn      r0, #0                   @ 020E3DD0 0000e0e3
    str      r0, [sp, #0x14]          @ 020E3DD4 14008de5
    rsb      r0, r0, #0x118           @ 020E3DD8 460f60e2
    str      r0, [sp, #0x18]          @ 020E3DDC 18008de5
loc_020E3DE0:
    ldr      r1, [r5]                 @ 020E3DE0 001095e5
    ldrsh    r0, [sp, #0x1e]          @ 020E3DE4 fe01dde1
    ldr      r2, [r1, #0x1c]          @ 020E3DE8 1c2091e5
    add      r0, sl, r0               @ 020E3DEC 00008ae0
    mla      r3, r0, r4, r2           @ 020E3DF0 902423e0
    ldr      r0, [r3, #0x9c]          @ 020E3DF4 9c0093e5
    ldr      r1, [r3, #0xa0]          @ 020E3DF8 a01093e5
    cmp      r1, #0                   @ 020E3DFC 000051e3
    cmpeq    r0, #0                   @ 020E3E00 00005003
    bne      loc_020E3E74             @ 020E3E04 1a00001a
    ldr      r0, [pc, #0x6cc]         @ 020E3E08 cc069fe5 | ptr 0x0215AEE0
    mov      r1, fp                   @ 020E3E0C 0b10a0e1
    str      r0, [sp]                 @ 020E3E10 00008de5
    mov      r0, sl                   @ 020E3E14 0a00a0e1
    mov      r2, #8                   @ 020E3E18 0820a0e3
    mov      r3, fp                   @ 020E3E1C 0b30a0e1
    bl       sub_02093398             @ 020E3E20 5cbdfeeb
    ldr      r0, [pc, #0x6b4]         @ 020E3E24 b4069fe5 | ptr 0x0215AEF4
    mov      r1, #1                   @ 020E3E28 0110a0e3
    str      r0, [sp]                 @ 020E3E2C 00008de5
    mov      r0, sl                   @ 020E3E30 0a00a0e1
    mov      r2, #0x70                @ 020E3E34 7020a0e3
    mov      r3, fp                   @ 020E3E38 0b30a0e1
    bl       sub_02093398             @ 020E3E3C 55bdfeeb
    ldr      r0, [pc, #0x69c]         @ 020E3E40 9c069fe5 | ptr 0x0215AEF8
    mov      r1, r6                   @ 020E3E44 0610a0e1
    str      r0, [sp]                 @ 020E3E48 00008de5
    mov      r0, sl                   @ 020E3E4C 0a00a0e1
    mov      r2, #0x18                @ 020E3E50 1820a0e3
    mov      r3, fp                   @ 020E3E54 0b30a0e1
    bl       sub_02093398             @ 020E3E58 4ebdfeeb
    ldr      r1, [sp, #0x14]          @ 020E3E5C 14109de5
    mov      r0, sl                   @ 020E3E60 0a00a0e1
    bl       thunk_0209320C           @ 020E3E64 e8bcfeeb
    mov      r0, sl                   @ 020E3E68 0a00a0e1
    ldr      r1, [sp, #0x14]          @ 020E3E6C 14109de5
    b        loc_020E44B0             @ 020E3E70 8e0100ea
loc_020E3E74:
    ldr      r2, [r2, #0x1c]          @ 020E3E74 1c2092e5
    tst      r2, #0x1000              @ 020E3E78 010a12e3
    beq      loc_020E4278             @ 020E3E7C fd00000a
    ldrsb    r0, [r3, #0xb1]          @ 020E3E80 d10bd3e1
    bl       sub_020AED04             @ 020E3E84 9e2bffeb
    movs     sb, r0                   @ 020E3E88 0090b0e1
    beq      sub_020E44B4             @ 020E3E8C 8801000a
    ldm      sb, {r0, r1}             @ 020E3E90 030099e8
    bl       save_digimon_find_slot   @ 020E3E94 d927ffeb
    bl       save_digimon_get         @ 020E3E98 f127ffeb
    movs     r8, r0                   @ 020E3E9C 0080b0e1
    addeq    sp, sp, #0x44            @ 020E3EA0 44d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E3EA4 f08fbd08
    ldrsh    r0, [r8, #0xc]           @ 020E3EA8 fc00d8e1
    bl       species_get_info         @ 020E3EAC 4922ffeb
    movs     r7, r0                   @ 020E3EB0 0070b0e1
    addeq    sp, sp, #0x44            @ 020E3EB4 44d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E3EB8 f08fbd08
    add      r0, r8, #0xe             @ 020E3EBC 0e0088e2
    str      r0, [sp]                 @ 020E3EC0 00008de5
    ldr      r8, [r5]                 @ 020E3EC4 008095e5
    ldrsh    r3, [sp, #0x1e]          @ 020E3EC8 fe31dde1
    ldr      ip, [r8, #0x1c]          @ 020E3ECC 1cc098e5
    mov      r0, sl                   @ 020E3ED0 0a00a0e1
    add      r8, sl, r3               @ 020E3ED4 03808ae0
    mla      r3, r8, r4, ip           @ 020E3ED8 98c423e0
    ldrsh    r3, [r3, #0xae]          @ 020E3EDC fe3ad3e1
    mov      r1, fp                   @ 020E3EE0 0b10a0e1
    mov      r2, #8                   @ 020E3EE4 0820a0e3
    bl       sub_02093398             @ 020E3EE8 2abdfeeb
    ldr      r0, [pc, #0x5f4]         @ 020E3EEC f4059fe5 | ptr 0x0215AEFC
    mov      r1, #1                   @ 020E3EF0 0110a0e3
    str      r0, [sp]                 @ 020E3EF4 00008de5
    ldr      r8, [r5]                 @ 020E3EF8 008095e5
    ldrsh    r3, [sp, #0x1e]          @ 020E3EFC fe31dde1
    ldr      ip, [r8, #0x1c]          @ 020E3F00 1cc098e5
    mov      r0, sl                   @ 020E3F04 0a00a0e1
    add      r8, sl, r3               @ 020E3F08 03808ae0
    mla      r3, r8, r4, ip           @ 020E3F0C 98c423e0
    ldrsh    r3, [r3, #0xae]          @ 020E3F10 fe3ad3e1
    mov      r2, fp                   @ 020E3F14 0b20a0e1
    bl       sub_02093398             @ 020E3F18 1ebdfeeb
    ldrsh    r0, [sb, #8]             @ 020E3F1C f800d9e1
    bl       sub_020AC8E4             @ 020E3F20 6f22ffeb
    mov      r8, r0                   @ 020E3F24 0080a0e1
    ldrsh    r1, [sb, #8]             @ 020E3F28 f810d9e1
    ldr      r0, [sp, #0x18]          @ 020E3F2C 18009de5
    cmp      r1, r0                   @ 020E3F30 000051e1
    blt      sub_020E3FAC             @ 020E3F34 1c0000ba
    mov      r0, sl                   @ 020E3F38 0a00a0e1
    mov      r1, #3                   @ 020E3F3C 0310a0e3
    bl       thunk_0209320C           @ 020E3F40 b1bcfeeb
    ldrsh    r0, [r8, #4]             @ 020E3F44 f400d8e1
    bl       sub_02106474             @ 020E3F48 498900eb
    str      r0, [sp]                 @ 020E3F4C 00008de5
    ldr      r7, [r5]                 @ 020E3F50 007095e5
    ldrsh    r3, [sp, #0x1e]          @ 020E3F54 fe31dde1
    ldr      r8, [r7, #0x1c]          @ 020E3F58 1c8097e5
    mov      r0, sl                   @ 020E3F5C 0a00a0e1
    add      r7, sl, r3               @ 020E3F60 03708ae0
    mla      r3, r7, r4, r8           @ 020E3F64 978423e0
    ldrsh    r3, [r3, #0xae]          @ 020E3F68 fe3ad3e1
    mov      r1, r6                   @ 020E3F6C 0610a0e1
    mov      r2, #0x80                @ 020E3F70 8020a0e3
    bl       sub_02093398             @ 020E3F74 07bdfeeb
    ldr      r0, [pc, #0x56c]         @ 020E3F78 6c059fe5 | ptr 0x0215AF00
loc_020E3F7C:
    str      r0, [sp]                 @ 020E3F7C 00008de5
    ldr      r7, [r5]                 @ 020E3F80 007095e5
    ldrsh    r3, [sp, #0x1e]          @ 020E3F84 fe31dde1
    ldr      r8, [r7, #0x1c]          @ 020E3F88 1c8097e5
    mov      r0, sl                   @ 020E3F8C 0a00a0e1
    add      r7, sl, r3               @ 020E3F90 03708ae0
    mla      r3, r7, r4, r8           @ 020E3F94 978423e0
    ldrsh    r3, [r3, #0xae]          @ 020E3F98 fe3ad3e1
    mov      r1, #3                   @ 020E3F9C 0310a0e3
    mov      r2, #0xb8                @ 020E3FA0 b820a0e3
    bl       sub_02093398             @ 020E3FA4 fbbcfeeb
    b        sub_020E44B4             @ 020E3FA8 410100ea

@ ======================================================================
@ sub_020E3FAC  [arm]  addr=0x020E3FAC size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E44B4, sub_020E4010
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E3FAC:
    .arm
    ldr      r0, [r8, #0xc]           @ 020E3FAC 0c0098e5
    ldrsb    r0, [r0, #8]             @ 020E3FB0 d800d0e1
    cmp      r0, #0                   @ 020E3FB4 000050e3
    ble      sub_020E44B4             @ 020E3FB8 3d0100da
    ldrsb    r1, [sb, #0xa]           @ 020E3FBC da10d9e1
    sub      r1, r1, #1               @ 020E3FC0 011041e2
    lsl      r1, r1, #0x18            @ 020E3FC4 011ca0e1
    asr      r1, r1, #0x18            @ 020E3FC8 411ca0e1
    and      r1, r1, #0xff            @ 020E3FCC ff1001e2
    cmp      r1, #1                   @ 020E3FD0 010051e3
    bhi      loc_020E406C             @ 020E3FD4 2400008a
    cmp      r0, #0xf                 @ 020E3FD8 0f0050e3
    bne      loc_020E3FF0             @ 020E3FDC 0300001a
    lsl      r0, sl, #6               @ 020E3FE0 0a03a0e1
    str      r0, [sp, #4]             @ 020E3FE4 04008de5
    ldr      r0, [sp, #0xc]           @ 020E3FE8 0c009de5
    b        loc_020E4020             @ 020E3FEC 0b0000ea
loc_020E3FF0:
    cmp      r0, #6                   @ 020E3FF0 060050e3
    blt      sub_020E4010             @ 020E3FF4 050000ba
    cmp      r0, #0xe                 @ 020E3FF8 0e0050e3
    bgt      sub_020E4010             @ 020E3FFC 030000ca
    lsl      r0, sl, #6               @ 020E4000 0a03a0e1
    str      r0, [sp, #4]             @ 020E4004 04008de5
    ldr      r0, [sp, #8]             @ 020E4008 08009de5
    b        loc_020E4020             @ 020E400C 030000ea

@ ======================================================================
@ sub_020E4010  [arm]  addr=0x020E4010 size=0x4A4  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: msg_copy_string_pack1, sub_02093398, sub_020A51B8, thunk_0209320C, save_digimon_find_slot, save_digimon_get, species_get_info, sprintf ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E4010:
    .arm
    ldr      r1, [sp, #0x10]          @ 020E4010 10109de5
    ldr      r0, [r1, r0, lsl #2]     @ 020E4014 000191e7
    lsl      r1, sl, #6               @ 020E4018 0a13a0e1
    str      r1, [sp, #4]             @ 020E401C 04108de5
loc_020E4020:
    ldr      r1, [r5]                 @ 020E4020 001095e5
    mov      r2, #7                   @ 020E4024 0720a0e3
    ldr      r1, [r1, #0x1c]          @ 020E4028 1c1091e5
    add      r1, r1, #0x6a            @ 020E402C 6a1081e2
    add      r1, r1, #0x1700          @ 020E4030 171c81e2
    add      r1, r1, sl, lsl #6       @ 020E4034 0a1381e0
    bl       msg_copy_string_pack1    @ 020E4038 4d9dffeb
    ldr      r1, [r5]                 @ 020E403C 001095e5
    mov      r0, sl                   @ 020E4040 0a00a0e1
    ldr      ip, [r1, #0x1c]          @ 020E4044 1cc091e5
    mov      r1, r6                   @ 020E4048 0610a0e1
    add      r2, ip, #0x6a            @ 020E404C 6a208ce2
    add      r3, r2, #0x1700          @ 020E4050 173c82e2
    ldr      r2, [sp, #4]             @ 020E4054 04209de5
    add      r2, r3, r2               @ 020E4058 022083e0
    str      r2, [sp]                 @ 020E405C 00208de5
    mov      r2, #0x80                @ 020E4060 8020a0e3
    ldrsh    r3, [sp, #0x1e]          @ 020E4064 fe31dde1
    b        loc_020E408C             @ 020E4068 070000ea
loc_020E406C:
    ldr      r0, [pc, #0x47c]         @ 020E406C 7c049fe5 | ptr 0x0215AF04
    mov      r1, r6                   @ 020E4070 0610a0e1
    str      r0, [sp]                 @ 020E4074 00008de5
    ldr      ip, [r5]                 @ 020E4078 00c095e5
    ldrsh    r3, [sp, #0x1e]          @ 020E407C fe31dde1
    ldr      ip, [ip, #0x1c]          @ 020E4080 1cc09ce5
    mov      r0, sl                   @ 020E4084 0a00a0e1
    mov      r2, #0x80                @ 020E4088 8020a0e3
loc_020E408C:
    add      r3, sl, r3               @ 020E408C 03308ae0
    mla      ip, r3, r4, ip           @ 020E4090 93c42ce0
    ldrsh    r3, [ip, #0xae]          @ 020E4094 fe3adce1
    bl       sub_02093398             @ 020E4098 bebcfeeb
    ldr      r1, [r8, #0xc]           @ 020E409C 0c1098e5
    mov      r0, #1                   @ 020E40A0 0100a0e3
    ldrsb    r2, [r1, #8]             @ 020E40A4 d820d1e1
    cmp      r2, #6                   @ 020E40A8 060052e3
    ldreq    r3, [r7]                 @ 020E40AC 00309705
    ldrsbeq  r3, [r3, #3]             @ 020E40B0 d330d301
    cmpeq    r3, #0                   @ 020E40B4 00005303
    moveq    r0, r6                   @ 020E40B8 0600a001
    cmp      r2, #7                   @ 020E40BC 070052e3
    ldreq    r3, [r7]                 @ 020E40C0 00309705
    ldrsbeq  r3, [r3, #3]             @ 020E40C4 d330d301
    cmpeq    r3, #1                   @ 020E40C8 01005303
    moveq    r0, r6                   @ 020E40CC 0600a001
    cmp      r2, #8                   @ 020E40D0 080052e3
    ldreq    r3, [r7]                 @ 020E40D4 00309705
    ldrsbeq  r3, [r3, #3]             @ 020E40D8 d330d301
    cmpeq    r3, #2                   @ 020E40DC 02005303
    moveq    r0, r6                   @ 020E40E0 0600a001
    cmp      r2, #9                   @ 020E40E4 090052e3
    ldreq    r3, [r7]                 @ 020E40E8 00309705
    ldrsbeq  r3, [r3, #3]             @ 020E40EC d330d301
    cmpeq    r3, #3                   @ 020E40F0 03005303
    moveq    r0, r6                   @ 020E40F4 0600a001
    cmp      r2, #0xa                 @ 020E40F8 0a0052e3
    ldreq    r3, [r7]                 @ 020E40FC 00309705
    ldrsbeq  r3, [r3, #3]             @ 020E4100 d330d301
    cmpeq    r3, #4                   @ 020E4104 04005303
    moveq    r0, r6                   @ 020E4108 0600a001
    cmp      r2, #0xb                 @ 020E410C 0b0052e3
    ldreq    r3, [r7]                 @ 020E4110 00309705
    ldrsbeq  r3, [r3, #3]             @ 020E4114 d330d301
    cmpeq    r3, #5                   @ 020E4118 05005303
    moveq    r0, r6                   @ 020E411C 0600a001
    cmp      r2, #0xc                 @ 020E4120 0c0052e3
    ldreq    r3, [r7]                 @ 020E4124 00309705
    ldrsbeq  r3, [r3, #3]             @ 020E4128 d330d301
    cmpeq    r3, #6                   @ 020E412C 06005303
    moveq    r0, r6                   @ 020E4130 0600a001
    cmp      r2, #0xd                 @ 020E4134 0d0052e3
    ldreq    r3, [r7]                 @ 020E4138 00309705
    ldrsbeq  r3, [r3, #3]             @ 020E413C d330d301
    cmpeq    r3, #7                   @ 020E4140 07005303
    moveq    r0, r6                   @ 020E4144 0600a001
    cmp      r2, #0xe                 @ 020E4148 0e0052e3
    ldreq    r2, [r7]                 @ 020E414C 00209705
    ldrsbeq  r2, [r2, #3]             @ 020E4150 d320d201
    cmpeq    r2, #8                   @ 020E4154 08005203
    ldrsb    r2, [sb, #0xa]           @ 020E4158 da20d9e1
    moveq    r0, r6                   @ 020E415C 0600a001
    cmp      r2, #2                   @ 020E4160 020052e3
    bne      loc_020E41E0             @ 020E4164 1d00001a
    mov      r2, #0x18                @ 020E4168 1820a0e3
    str      r2, [sp]                 @ 020E416C 00208de5
    ldrsh    r3, [r1, #0xc]           @ 020E4170 fc30d1e1
    ldr      r1, [r5]                 @ 020E4174 001095e5
    mov      r2, #4                   @ 020E4178 0420a0e3
    smulbb   r0, r3, r0               @ 020E417C 830060e1
    ldr      r3, [r1, #0x1c]          @ 020E4180 1c3091e5
    asr      r1, r0, #0x1f            @ 020E4184 c01fa0e1
    add      r3, r3, #0xea            @ 020E4188 ea3083e2
    add      r3, r3, #0x1800          @ 020E418C 063b83e2
    add      r3, r3, sl, lsl #5       @ 020E4190 8a3283e0
    bl       sub_020A51B8             @ 020E4194 0704ffeb
    ldr      r1, [r5]                 @ 020E4198 001095e5
    mov      r0, sl                   @ 020E419C 0a00a0e1
    ldr      r3, [r1, #0x1c]          @ 020E41A0 1c3091e5
    mov      r1, #3                   @ 020E41A4 0310a0e3
    add      r2, r3, #0xea            @ 020E41A8 ea2083e2
    add      r2, r2, #0x1800          @ 020E41AC 062b82e2
    add      r2, r2, sl, lsl #5       @ 020E41B0 8a2282e0
    str      r2, [sp]                 @ 020E41B4 00208de5
    ldrsh    r7, [sp, #0x1e]          @ 020E41B8 fe71dde1
    mov      r2, #0xb8                @ 020E41BC b820a0e3
    add      r7, sl, r7               @ 020E41C0 07708ae0
    mla      r3, r7, r4, r3           @ 020E41C4 973423e0
    ldrsh    r3, [r3, #0xae]          @ 020E41C8 fe3ad3e1
    bl       sub_02093398             @ 020E41CC 71bcfeeb
    mov      r0, sl                   @ 020E41D0 0a00a0e1
    mov      r1, fp                   @ 020E41D4 0b10a0e1
loc_020E41D8:
    bl       thunk_0209320C           @ 020E41D8 0bbcfeeb
    b        sub_020E44B4             @ 020E41DC b40000ea
loc_020E41E0:
    cmp      r2, #1                   @ 020E41E0 010052e3
    bne      loc_020E425C             @ 020E41E4 1c00001a
    mov      r2, #0x18                @ 020E41E8 1820a0e3
    str      r2, [sp]                 @ 020E41EC 00208de5
    ldrsh    r3, [r1, #0xa]           @ 020E41F0 fa30d1e1
    ldr      r1, [r5]                 @ 020E41F4 001095e5
    mov      r2, #4                   @ 020E41F8 0420a0e3
    smulbb   r0, r3, r0               @ 020E41FC 830060e1
    ldr      r3, [r1, #0x1c]          @ 020E4200 1c3091e5
    asr      r1, r0, #0x1f            @ 020E4204 c01fa0e1
    add      r3, r3, #0xea            @ 020E4208 ea3083e2
    add      r3, r3, #0x1800          @ 020E420C 063b83e2
    add      r3, r3, sl, lsl #5       @ 020E4210 8a3283e0
    bl       sub_020A51B8             @ 020E4214 e703ffeb
    ldr      r1, [r5]                 @ 020E4218 001095e5
    mov      r0, sl                   @ 020E421C 0a00a0e1
    ldr      r3, [r1, #0x1c]          @ 020E4220 1c3091e5
    mov      r1, #3                   @ 020E4224 0310a0e3
    add      r2, r3, #0xea            @ 020E4228 ea2083e2
    add      r2, r2, #0x1800          @ 020E422C 062b82e2
    add      r2, r2, sl, lsl #5       @ 020E4230 8a2282e0
    str      r2, [sp]                 @ 020E4234 00208de5
    ldrsh    r7, [sp, #0x1e]          @ 020E4238 fe71dde1
    mov      r2, #0xb8                @ 020E423C b820a0e3
    add      r7, sl, r7               @ 020E4240 07708ae0
    mla      r3, r7, r4, r3           @ 020E4244 973423e0
    ldrsh    r3, [r3, #0xae]          @ 020E4248 fe3ad3e1
    bl       sub_02093398             @ 020E424C 51bcfeeb
    mov      r0, sl                   @ 020E4250 0a00a0e1
    mov      r1, #1                   @ 020E4254 0110a0e3
    b        loc_020E41D8             @ 020E4258 deffffea
loc_020E425C:
    cmp      r2, #0                   @ 020E425C 000052e3
    bne      sub_020E44B4             @ 020E4260 9300001a
    mov      r0, sl                   @ 020E4264 0a00a0e1
    mov      r1, r6                   @ 020E4268 0610a0e1
    bl       thunk_0209320C           @ 020E426C e6bbfeeb
    ldr      r0, [pc, #0x27c]         @ 020E4270 7c029fe5 | ptr 0x0215AF08
    b        loc_020E3F7C             @ 020E4274 40ffffea
loc_020E4278:
    bl       save_digimon_find_slot   @ 020E4278 e026ffeb
    bl       save_digimon_get         @ 020E427C f826ffeb
    movs     r7, r0                   @ 020E4280 0070b0e1
    addeq    sp, sp, #0x44            @ 020E4284 44d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E4288 f08fbd08
    ldrsh    r0, [r7, #0xc]           @ 020E428C fc00d7e1
    bl       species_get_info         @ 020E4290 5021ffeb
    movs     sb, r0                   @ 020E4294 0090b0e1
    addeq    sp, sp, #0x44            @ 020E4298 44d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E429C f08fbd08
    add      r0, r7, #0xe             @ 020E42A0 0e0087e2
    str      r0, [sp]                 @ 020E42A4 00008de5
    ldr      r8, [r5]                 @ 020E42A8 008095e5
    ldrsh    r3, [sp, #0x1e]          @ 020E42AC fe31dde1
    ldr      ip, [r8, #0x1c]          @ 020E42B0 1cc098e5
    mov      r0, sl                   @ 020E42B4 0a00a0e1
    add      r8, sl, r3               @ 020E42B8 03808ae0
    mla      r3, r8, r4, ip           @ 020E42BC 98c423e0
    ldrsh    r3, [r3, #0xae]          @ 020E42C0 fe3ad3e1
    mov      r1, fp                   @ 020E42C4 0b10a0e1
    mov      r2, #8                   @ 020E42C8 0820a0e3
    bl       sub_02093398             @ 020E42CC 31bcfeeb
    mov      r0, #6                   @ 020E42D0 0600a0e3
    mul      r8, sl, r0               @ 020E42D4 9a0008e0
    ldr      r0, [r5]                 @ 020E42D8 000095e5
    ldrsb    r2, [r7, #0x3c]          @ 020E42DC dc23d7e1
    ldr      r0, [r0, #0x1c]          @ 020E42E0 1c0090e5
    ldr      r1, [pc, #0x20c]         @ 020E42E4 0c129fe5 | ptr 0x0215AF0C
    add      r0, r0, #0xb2            @ 020E42E8 b20080e2
    add      r0, r0, #0x1900          @ 020E42EC 190c80e2
    add      r0, r0, r8               @ 020E42F0 080080e0
    bl       sprintf                  @ 020E42F4 2ce9fceb
    ldr      r1, [r5]                 @ 020E42F8 001095e5
    mov      r0, sl                   @ 020E42FC 0a00a0e1
    ldr      r3, [r1, #0x1c]          @ 020E4300 1c3091e5
    mov      r1, #1                   @ 020E4304 0110a0e3
    add      r2, r3, #0xb2            @ 020E4308 b22083e2
    add      r2, r2, #0x1900          @ 020E430C 192c82e2
    add      r2, r2, r8               @ 020E4310 082082e0
    str      r2, [sp]                 @ 020E4314 00208de5
    ldrsh    r8, [sp, #0x1e]          @ 020E4318 fe81dde1
    mov      r2, #0x70                @ 020E431C 7020a0e3
    add      r8, sl, r8               @ 020E4320 08808ae0
    mla      r3, r8, r4, r3           @ 020E4324 983423e0
    ldrsh    r3, [r3, #0xae]          @ 020E4328 fe3ad3e1
    bl       sub_02093398             @ 020E432C 19bcfeeb
    ldr      r1, [r5]                 @ 020E4330 001095e5
    ldrsh    r0, [sp, #0x1e]          @ 020E4334 fe01dde1
    ldr      r1, [r1, #0x1c]          @ 020E4338 1c1091e5
    add      r0, sl, r0               @ 020E433C 00008ae0
    mla      r1, r0, r4, r1           @ 020E4340 901421e0
    ldr      r0, [r1, #0x9c]          @ 020E4344 9c0091e5
    ldr      r1, [r1, #0xa0]          @ 020E4348 a01091e5
    bl       sub_020CB5F4             @ 020E434C a89cffeb
    cmp      r0, #0                   @ 020E4350 000050e3
    beq      loc_020E436C             @ 020E4354 0400000a
    cmp      r0, #5                   @ 020E4358 050050e3
    beq      loc_020E4370             @ 020E435C 0300000a
    cmp      r0, #6                   @ 020E4360 060050e3
    beq      loc_020E4374             @ 020E4364 0200000a
    b        loc_020E4390             @ 020E4368 080000ea
loc_020E436C:
    b        loc_020E4374             @ 020E436C 000000ea
loc_020E4370:
    b        loc_020E4374             @ 020E4370 ffffffea
loc_020E4374:
    ldr      r1, [r5]                 @ 020E4374 001095e5
    lsl      r8, sl, #6               @ 020E4378 0a83a0e1
    ldr      r1, [r1, #0x1c]          @ 020E437C 1c1091e5
    add      r1, r1, #0x6a            @ 020E4380 6a1081e2
    add      r1, r1, #0x1700          @ 020E4384 171c81e2
    add      r1, r1, sl, lsl #6       @ 020E4388 0a1381e0
    b        loc_020E43FC             @ 020E438C 1a0000ea
loc_020E4390:
    ldr      r1, [r5]                 @ 020E4390 001095e5
    ldr      r2, [r1, #0x1c]          @ 020E4394 1c2091e5
    ldr      r1, [r2, #0x1c]          @ 020E4398 1c1092e5
    tst      r1, #0x200               @ 020E439C 020c11e3
    beq      loc_020E43EC             @ 020E43A0 1100000a
    add      r0, r2, #0xd6            @ 020E43A4 d60082e2
    str      fp, [sp]                 @ 020E43A8 00b08de5
    add      r3, r0, #0x1900          @ 020E43AC 193c80e2
    ldrh     r0, [r7, #0x44]          @ 020E43B0 b404d7e1
    mov      r1, #0                   @ 020E43B4 0010a0e3
    mov      r2, #3                   @ 020E43B8 0320a0e3
    bl       sub_020A51B8             @ 020E43BC 7d03ffeb
    ldr      r0, [r5]                 @ 020E43C0 000095e5
    ldr      r1, [pc, #0x130]         @ 020E43C4 30119fe5 | ptr 0x0215AF10
    ldr      r2, [r0, #0x1c]          @ 020E43C8 1c2090e5
    lsl      r8, sl, #6               @ 020E43CC 0a83a0e1
    add      r0, r2, #0x6a            @ 020E43D0 6a0082e2
    add      r0, r0, #0x1700          @ 020E43D4 170c80e2
    add      r2, r2, #0xd6            @ 020E43D8 d62082e2
    add      r0, r0, sl, lsl #6       @ 020E43DC 0a0380e0
    add      r2, r2, #0x1900          @ 020E43E0 192c82e2
    bl       sprintf                  @ 020E43E4 f0e8fceb
    b        loc_020E4400             @ 020E43E8 040000ea
loc_020E43EC:
    add      r1, r2, #0x6a            @ 020E43EC 6a1082e2
    add      r1, r1, #0x1700          @ 020E43F0 171c81e2
    add      r1, r1, sl, lsl #6       @ 020E43F4 0a1381e0
    lsl      r8, sl, #6               @ 020E43F8 0a83a0e1
loc_020E43FC:
    bl       sub_020CB68C             @ 020E43FC a29cffeb
loc_020E4400:
    ldr      r1, [r5]                 @ 020E4400 001095e5
    mov      r0, sl                   @ 020E4404 0a00a0e1
    ldr      r3, [r1, #0x1c]          @ 020E4408 1c3091e5
    mov      r1, r6                   @ 020E440C 0610a0e1
    add      r2, r3, #0x6a            @ 020E4410 6a2083e2
    add      r2, r2, #0x1700          @ 020E4414 172c82e2
    add      r2, r2, r8               @ 020E4418 082082e0
    str      r2, [sp]                 @ 020E441C 00208de5
    ldrsh    r8, [sp, #0x1e]          @ 020E4420 fe81dde1
    mov      r2, #0x88                @ 020E4424 8820a0e3
    add      r8, sl, r8               @ 020E4428 08808ae0
    mla      r3, r8, r4, r3           @ 020E442C 983423e0
    ldrsh    r3, [r3, #0xae]          @ 020E4430 fe3ad3e1
    bl       sub_02093398             @ 020E4434 d7bbfeeb
    ldr      r0, [r7, #0x24]          @ 020E4438 240097e5
    tst      r0, #8                   @ 020E443C 080010e3
    beq      loc_020E4450             @ 020E4440 0200000a
    mov      r0, sl                   @ 020E4444 0a00a0e1
    mov      r1, #0x20                @ 020E4448 2010a0e3
    b        loc_020E41D8             @ 020E444C 61ffffea
loc_020E4450:
    tst      r0, #4                   @ 020E4450 040010e3
    beq      loc_020E4464             @ 020E4454 0200000a
    mov      r0, sl                   @ 020E4458 0a00a0e1
    mov      r1, #0x21                @ 020E445C 2110a0e3
    b        loc_020E41D8             @ 020E4460 5cffffea
loc_020E4464:
    tst      r0, #2                   @ 020E4464 020010e3
    beq      loc_020E4478             @ 020E4468 0200000a
    mov      r0, sl                   @ 020E446C 0a00a0e1
    mov      r1, #0x1f                @ 020E4470 1f10a0e3
    b        loc_020E41D8             @ 020E4474 57ffffea
loc_020E4478:
    tst      r0, #0x10                @ 020E4478 100010e3
    mov      r0, sl                   @ 020E447C 0a00a0e1
    beq      loc_020E448C             @ 020E4480 0100000a
    mov      r1, #0x22                @ 020E4484 2210a0e3
    b        loc_020E41D8             @ 020E4488 52ffffea
loc_020E448C:
    ldr      r1, [sb]                 @ 020E448C 001099e5
    ldrsb    r1, [r1, #3]             @ 020E4490 d310d1e1
    bl       thunk_0209320C           @ 020E4494 5cbbfeeb
    ldr      r1, [sb]                 @ 020E4498 001099e5
    mov      r0, sl                   @ 020E449C 0a00a0e1
    ldrsb    r1, [r1, #2]             @ 020E44A0 d210d1e1
    add      r1, r1, #0x18            @ 020E44A4 181081e2
    lsl      r1, r1, #0x10            @ 020E44A8 0118a0e1
    asr      r1, r1, #0x10            @ 020E44AC 4118a0e1
loc_020E44B0:
    bl       sub_02093228             @ 020E44B0 5cbbfeeb

@ ======================================================================
@ sub_020E44B4  [arm]  addr=0x020E44B4 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E44B4:
    .arm
    add      r0, sl, #1               @ 020E44B4 01008ae2
    lsl      r0, r0, #0x10            @ 020E44B8 0008a0e1
    asr      sl, r0, #0x10            @ 020E44BC 40a8a0e1
    ldrsh    r1, [sp, #0x20]          @ 020E44C0 f012dde1
    cmp      r1, r0, asr #16          @ 020E44C4 400851e1
    bgt      loc_020E3DE0             @ 020E44C8 44feffca
    add      sp, sp, #0x44            @ 020E44CC 44d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E44D0 f08fbde8
    .word    0x02144630          @ 020E44D4
    .word    0x0223B408          @ 020E44D8
    .word    0x0215AEE0          @ 020E44DC
    .word    0x0215AEF4          @ 020E44E0
    .word    0x0215AEF8          @ 020E44E4
    .word    0x0215AEFC          @ 020E44E8
    .word    0x0215AF00          @ 020E44EC
    .word    0x0215AF04          @ 020E44F0
    .word    0x0215AF08          @ 020E44F4
    .word    0x0215AF0C          @ 020E44F8
    .word    0x0215AF10          @ 020E44FC

@ ======================================================================
@ sub_020E4500  [arm]  addr=0x020E4500 size=0x15C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0209310C, sub_020CA964, sub_020931F0, thunk_020930A8, sub_02093738
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E4500:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020E4500 78402de9
    sub      sp, sp, #0x6c            @ 020E4504 6cd04de2
    add      r0, sp, #4               @ 020E4508 04008de2
    add      r1, sp, #2               @ 020E450C 02108de2
    add      r2, sp, #0               @ 020E4510 00208de2
    bl       sub_0209310C             @ 020E4514 fcbafeeb
    ldr      r4, [pc, #0x328]         @ 020E4518 28439fe5
    mov      r1, #0                   @ 020E451C 0010a0e3
    ldr      r0, [r4]                 @ 020E4520 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E4524 1c0090e5
    add      r0, r0, #0x1700          @ 020E4528 170c80e2
    strh     r1, [r0, #0x64]          @ 020E452C b416c0e1
    ldr      r0, [r4]                 @ 020E4530 000094e5
    ldr      r3, [r0, #0x1c]          @ 020E4534 1c3090e5
    add      r0, r3, #0x1700          @ 020E4538 170c83e2
    ldrsh    r2, [r0, #0x58]          @ 020E453C f825d0e1
    cmp      r2, #0                   @ 020E4540 000052e3
    bne      loc_020E4734             @ 020E4544 7a00001a
    ldr      r2, [r3, #0x1c]          @ 020E4548 1c2093e5
    tst      r2, #0x80                @ 020E454C 800012e3
    bne      loc_020E4568             @ 020E4550 0400001a
    ldrsh    r0, [r0, #0x68]          @ 020E4554 f806d0e1
    cmp      r0, #0                   @ 020E4558 000050e3
    beq      loc_020E4568             @ 020E455C 0100000a
    add      r0, r3, #0x24            @ 020E4560 240083e2
    bl       sub_020CA964             @ 020E4564 fe98ffeb
loc_020E4568:
    bl       sub_020931F0             @ 020E4568 20bbfeeb
    cmp      r0, #0                   @ 020E456C 000050e3
    beq      loc_020E4810             @ 020E4570 a600000a
    ldr      r0, [r4]                 @ 020E4574 000094e5
    ldr      r2, [r0, #0x1c]          @ 020E4578 1c2090e5
    ldr      r0, [r2, #0x1c]          @ 020E457C 1c0092e5
    tst      r0, #0x80                @ 020E4580 800010e3
    beq      loc_020E4810             @ 020E4584 a100000a
    add      r0, r2, #0x1700          @ 020E4588 170c82e2
    ldrsh    r1, [r0, #0x60]          @ 020E458C f016d0e1
    cmp      r1, #0                   @ 020E4590 000051e3
    ldrsheq  r1, [r0, #0x66]          @ 020E4594 f616d001
    cmpeq    r1, #0                   @ 020E4598 00005103
    bne      loc_020E4810             @ 020E459C 9b00001a
    ldrsh    r0, [r0, #0x68]          @ 020E45A0 f806d0e1
    cmp      r0, #0                   @ 020E45A4 000050e3
    beq      loc_020E45B8             @ 020E45A8 0200000a
    add      r0, r2, #0x24            @ 020E45AC 240082e2
    mov      r1, #1                   @ 020E45B0 0110a0e3
    bl       sub_020CA964             @ 020E45B4 ea98ffeb
loc_020E45B8:
    mov      r5, #1                   @ 020E45B8 0150a0e3
    mov      r0, r5                   @ 020E45BC 0500a0e1
    bl       thunk_020930A8           @ 020E45C0 b8bafeeb
    mov      r0, r5                   @ 020E45C4 0500a0e1
    bl       sub_02093738             @ 020E45C8 5abcfeeb
    ldr      r0, [r4]                 @ 020E45CC 000094e5
    sub      r1, r5, #2               @ 020E45D0 021045e2
    ldr      r0, [r0, #0x1c]          @ 020E45D4 1c0090e5
    ldr      r2, [pc, #0x26c]         @ 020E45D8 6c229fe5
    add      r0, r0, #0x1700          @ 020E45DC 170c80e2
    ldrsh    r6, [r0, #0x58]          @ 020E45E0 f865d0e1
    mov      r3, #4                   @ 020E45E4 0430a0e3
    mov      r5, #0                   @ 020E45E8 0050a0e3
    add      r6, r6, #1               @ 020E45EC 016086e2
    strh     r6, [r0, #0x58]          @ 020E45F0 b865c0e1
    ldr      r0, [r4]                 @ 020E45F4 000094e5
    ldr      r6, [r0, #0x1c]          @ 020E45F8 1c6090e5
    ldr      r6, [r6]                 @ 020E45FC 006096e5
    str      r6, [sp, #0x20]          @ 020E4600 20608de5
    ldr      r6, [r0, #0x1c]          @ 020E4604 1c6090e5
    ldr      r6, [r6, #8]             @ 020E4608 086096e5
    str      r6, [sp, #0x24]          @ 020E460C 24608de5
    str      r1, [sp, #0x28]          @ 020E4610 28108de5
    ldr      r1, [r0, #0x1c]          @ 020E4614 1c1090e5
    ldrsh    r1, [r1, #0xc]           @ 020E4618 fc10d1e1
    add      r6, r1, #3               @ 020E461C 036081e2
    and      r1, r6, #0xff            @ 020E4620 ff1006e2
    strb     r6, [sp, #0x2e]          @ 020E4624 2e60cde5
    strb     r1, [sp, #0x2d]          @ 020E4628 2d10cde5
    strb     r1, [sp, #0x2c]          @ 020E462C 2c10cde5
    ldr      r1, [r0, #0x1c]          @ 020E4630 1c1090e5
    mov      r6, #6                   @ 020E4634 0660a0e3
    add      r1, r1, #0x1700          @ 020E4638 171c81e2
    ldrsh    r1, [r1, #0x5e]          @ 020E463C fe15d1e1
    str      r1, [sp, #0x34]          @ 020E4640 34108de5
    ldr      r0, [r0, #0x1c]          @ 020E4644 1c0090e5
    add      r0, r0, #0x750           @ 020E4648 750e80e2
    add      r0, r0, #0x1000          @ 020E464C 010a80e2
    str      r0, [sp, #0x44]          @ 020E4650 44008de5
    str      r3, [sp, #0x38]          @ 020E4654 38308de5
    str      r2, [sp, #0x48]          @ 020E4658 48208de5

@ ======================================================================
@ sub_020E465C  [arm]  addr=0x020E465C size=0x1F4  category=unknown
@   - Uses multiply instructions
@   - Calls: msg_copy_string_pack1, sub_020E465C, sub_02098EC0, sub_0209AB68, sub_02093198, sub_020CB308, sub_02092F8C, thunk_020930A8 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E465C:
    .arm
    ldr      r0, [r4]                 @ 020E465C 000094e5
    mov      r2, r6                   @ 020E4660 0620a0e1
    ldr      r1, [r0, #0x1c]          @ 020E4664 1c1090e5
    add      r0, r5, #0xb             @ 020E4668 0b0085e2
    add      r1, r1, #0xe6            @ 020E466C e61081e2
    add      r1, r1, #0x1900          @ 020E4670 191c81e2
    add      r1, r1, r5, lsl #5       @ 020E4674 851281e0
    bl       msg_copy_string_pack1    @ 020E4678 bd9bffeb
    add      r0, r5, #1               @ 020E467C 010085e2
    lsl      r0, r0, #0x10            @ 020E4680 0008a0e1
    asr      r5, r0, #0x10            @ 020E4684 4058a0e1
    cmp      r5, #6                   @ 020E4688 060055e3
    blt      sub_020E465C             @ 020E468C f2ffffba
    ldr      r1, [r4]                 @ 020E4690 001094e5
    add      r0, sp, #0x20            @ 020E4694 20008de2
    ldr      r3, [r1, #0x1c]          @ 020E4698 1c3091e5
    add      r2, sp, #8               @ 020E469C 08208de2
    add      r3, r3, #6               @ 020E46A0 063083e2
    add      r3, r3, #0x1a00          @ 020E46A4 1a3c83e2
    str      r3, [sp, #8]             @ 020E46A8 08308de5
    ldr      r3, [r1, #0x1c]          @ 020E46AC 1c3091e5
    add      r3, r3, #0x26            @ 020E46B0 263083e2
    add      r3, r3, #0x1a00          @ 020E46B4 1a3c83e2
    str      r3, [sp, #0xc]           @ 020E46B8 0c308de5
    ldr      r3, [r1, #0x1c]          @ 020E46BC 1c3091e5
    add      r3, r3, #0x46            @ 020E46C0 463083e2
    add      r3, r3, #0x1a00          @ 020E46C4 1a3c83e2
    str      r3, [sp, #0x10]          @ 020E46C8 10308de5
    ldr      r3, [r1, #0x1c]          @ 020E46CC 1c3091e5
    add      r3, r3, #0x66            @ 020E46D0 663083e2
    add      r3, r3, #0x1a00          @ 020E46D4 1a3c83e2
    str      r3, [sp, #0x14]          @ 020E46D8 14308de5
    ldr      r3, [r1, #0x1c]          @ 020E46DC 1c3091e5
    add      r3, r3, #0x86            @ 020E46E0 863083e2
    add      r3, r3, #0x1a00          @ 020E46E4 1a3c83e2
    str      r3, [sp, #0x18]          @ 020E46E8 18308de5
    ldr      r1, [r1, #0x1c]          @ 020E46EC 1c1091e5
    add      r1, r1, #0xe6            @ 020E46F0 e61081e2
    add      r1, r1, #0x1900          @ 020E46F4 191c81e2
    bl       sub_02098EC0             @ 020E46F8 f0d1feeb
    ldr      r0, [r4]                 @ 020E46FC 000094e5
    mov      r1, #1                   @ 020E4700 0110a0e3
    ldr      r0, [r0, #0x1c]          @ 020E4704 1c0090e5
    add      r0, r0, #0x1000          @ 020E4708 010a80e2
    str      r1, [r0, #0x754]         @ 020E470C 541780e5
    ldr      r0, [r4]                 @ 020E4710 000094e5
    ldr      r1, [r0, #0x1c]          @ 020E4714 1c1090e5
    add      r0, r1, #0x1700          @ 020E4718 170c81e2
    ldrsh    r0, [r0, #0x68]          @ 020E471C f806d0e1
    cmp      r0, #0                   @ 020E4720 000050e3
    beq      loc_020E4810             @ 020E4724 3900000a
    add      r0, r1, #0x24            @ 020E4728 240081e2
    mov      r1, #0                   @ 020E472C 0010a0e3
    b        loc_020E480C             @ 020E4730 350000ea
loc_020E4734:
    cmp      r2, #1                   @ 020E4734 010052e3
    bne      loc_020E4810             @ 020E4738 3400001a
    bl       sub_0209AB68             @ 020E473C 09d9feeb
    cmp      r0, #0                   @ 020E4740 000050e3
    beq      loc_020E4810             @ 020E4744 3100000a
    ldr      r0, [r4]                 @ 020E4748 000094e5
    ldr      r2, [r0, #0x1c]          @ 020E474C 1c2090e5
    add      r0, r2, #0x1000          @ 020E4750 010a82e2
    ldr      r1, [r0, #0x750]         @ 020E4754 501790e5
    cmp      r1, #4                   @ 020E4758 040051e3
    bge      loc_020E4784             @ 020E475C 080000aa
    add      r0, r2, #0x1700          @ 020E4760 170c82e2
    strh     r1, [r0, #0x5e]          @ 020E4764 be15c0e1
    bl       sub_02093198             @ 020E4768 8abafeeb
    ldr      r0, [r4]                 @ 020E476C 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E4770 1c0090e5
    add      r0, r0, #0x1700          @ 020E4774 170c80e2
    ldrsh    r1, [r0, #0x64]          @ 020E4778 f416d0e1
    add      r1, r1, #1               @ 020E477C 011081e2
    strh     r1, [r0, #0x64]          @ 020E4780 b416c0e1
loc_020E4784:
    ldr      r0, [r4]                 @ 020E4784 000094e5
    mov      r5, #0                   @ 020E4788 0050a0e3
    ldr      r0, [r0, #0x1c]          @ 020E478C 1c0090e5
    add      r0, r0, #0x1700          @ 020E4790 170c80e2
    strh     r5, [r0, #0x58]          @ 020E4794 b855c0e1
    ldr      r0, [r4]                 @ 020E4798 000094e5
    ldr      r3, [r0, #0x1c]          @ 020E479C 1c3090e5
    add      r0, r3, #0x1700          @ 020E47A0 170c83e2
    ldrsh    r1, [r0, #0x5a]          @ 020E47A4 fa15d0e1
    ldrsh    r2, [r0, #0x5e]          @ 020E47A8 fe25d0e1
    add      r0, r3, #0x28            @ 020E47AC 280083e2
    bl       sub_020CB308             @ 020E47B0 d49affeb
    ldr      r0, [r4]                 @ 020E47B4 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E47B8 1c0090e5
    add      r0, r0, #0x1700          @ 020E47BC 170c80e2
    ldrsh    r0, [r0, #0x5a]          @ 020E47C0 fa05d0e1
    bl       sub_02092F8C             @ 020E47C4 f0b9feeb
    mov      r0, r5                   @ 020E47C8 0500a0e1
    bl       thunk_020930A8           @ 020E47CC 35bafeeb
    mov      r0, r5                   @ 020E47D0 0500a0e1
    bl       sub_02093738             @ 020E47D4 d7bbfeeb
    bl       sub_02093198             @ 020E47D8 6ebafeeb
    ldr      r0, [r4]                 @ 020E47DC 000094e5
    ldr      r0, [r0, #0x1c]          @ 020E47E0 1c0090e5
    add      r0, r0, #0x1000          @ 020E47E4 010a80e2
    str      r5, [r0, #0x754]         @ 020E47E8 545780e5
    ldr      r0, [r4]                 @ 020E47EC 000094e5
    ldr      r1, [r0, #0x1c]          @ 020E47F0 1c1090e5
    add      r0, r1, #0x1700          @ 020E47F4 170c81e2
    ldrsh    r0, [r0, #0x68]          @ 020E47F8 f806d0e1
    cmp      r0, #0                   @ 020E47FC 000050e3
    beq      loc_020E4810             @ 020E4800 0200000a
    add      r0, r1, #0x24            @ 020E4804 240081e2
    mov      r1, #1                   @ 020E4808 0110a0e3
loc_020E480C:
    bl       sub_020CA964             @ 020E480C 5498ffeb
loc_020E4810:
    ldr      r0, [r4]                 @ 020E4810 000094e5
    ldrsh    r2, [sp]                 @ 020E4814 f020dde1
    ldrsh    r1, [sp, #2]             @ 020E4818 f210dde1
    ldr      r3, [r0, #0x1c]          @ 020E481C 1c3090e5
    mov      r0, #0x8c                @ 020E4820 8c00a0e3
    add      r2, r2, r1               @ 020E4824 012082e0
    mla      r1, r2, r0, r3           @ 020E4828 923021e0
    add      r0, r3, #0x348           @ 020E482C d20f83e2
    add      r1, r1, #0x9c            @ 020E4830 9c1081e2
    add      r0, r0, #0x1400          @ 020E4834 050b80e2
    ldm      r1, {r2, r3}             @ 020E4838 0c0091e8
    stm      r0, {r2, r3}             @ 020E483C 0c0080e8
    add      sp, sp, #0x6c            @ 020E4840 6cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020E4844 7880bde8
    .word    0x0223B408          @ 020E4848
    .word    0x00010200          @ 020E484C

@ ======================================================================
@ sub_020E4850  [arm]  addr=0x020E4850 size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E6388, sub_020C7E50, sub_020E63D0, sub_020B802C, resource_ref_acquire, sub_020C87D4, sub_020E4C5C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E4850:
    .arm
    push     {r4, r5, r6, lr}         @ 020E4850 70402de9
    sub      sp, sp, #8               @ 020E4854 08d04de2
    mov      r5, r0                   @ 020E4858 0050a0e1
    ldr      r0, [r5, #0x8c]          @ 020E485C 8c0095e5
    mov      r4, #0                   @ 020E4860 0040a0e3
    str      r4, [r0, #0x1d4]         @ 020E4864 d44180e5
    ldr      r1, [r5, #0x48]          @ 020E4868 481095e5
    ldr      r0, [r5, #0x8c]          @ 020E486C 8c0095e5
    ldrsh    r1, [r1]                 @ 020E4870 f010d1e1
    add      r0, r0, #0x200           @ 020E4874 020c80e2
    mov      r6, #1                   @ 020E4878 0160a0e3
    strh     r1, [r0, #0x18]          @ 020E487C b811c0e1
    ldr      r1, [r5, #0x8c]          @ 020E4880 8c1095e5
    mov      r0, r6                   @ 020E4884 0600a0e1
    add      r1, r1, #0x200           @ 020E4888 021c81e2
    strh     r4, [r1, #0x1a]          @ 020E488C ba41c1e1
    ldr      r1, [r5, #0x8c]          @ 020E4890 8c1095e5
    add      r1, r1, #0x200           @ 020E4894 021c81e2
    strh     r4, [r1, #0x1c]          @ 020E4898 bc41c1e1
    bl       sub_020E6388             @ 020E489C b90600eb
    mov      r1, r0                   @ 020E48A0 0010a0e1
    mov      r0, r5                   @ 020E48A4 0500a0e1
    mov      r2, r6                   @ 020E48A8 0620a0e1
    bl       sub_020C7E50             @ 020E48AC 678dffeb
    mov      r0, r4                   @ 020E48B0 0400a0e1
    bl       sub_020E63D0             @ 020E48B4 c50600eb
    sub      r1, r6, #2               @ 020E48B8 021046e2
    str      r1, [sp]                 @ 020E48BC 00108de5
    str      r1, [sp, #4]             @ 020E48C0 04108de5
    ldr      r1, [r5, #0x20]          @ 020E48C4 201095e5
    ldr      r2, [r5, #0x24]          @ 020E48C8 242095e5
    lsl      r1, r1, #0x10            @ 020E48CC 0118a0e1
    asr      r1, r1, #0x10            @ 020E48D0 4118a0e1
    lsl      r2, r2, #0x10            @ 020E48D4 0228a0e1
    asr      r2, r2, #0x10            @ 020E48D8 4228a0e1
    ldr      r3, [r5, #0x28]          @ 020E48DC 283095e5
    lsl      r3, r3, #0x10            @ 020E48E0 0338a0e1
    asr      r3, r3, #0x10            @ 020E48E4 4338a0e1
    bl       sub_020B802C             @ 020E48E8 cf4dffeb
    mov      r0, #3                   @ 020E48EC 0300a0e3
    bl       resource_ref_acquire     @ 020E48F0 0d91feeb
    mov      r0, r4                   @ 020E48F4 0400a0e1
    bl       resource_ref_acquire     @ 020E48F8 0b91feeb
    mov      r0, r5                   @ 020E48FC 0500a0e1
    bl       sub_020C87D4             @ 020E4900 b38fffeb
    mov      r0, r5                   @ 020E4904 0500a0e1
    bl       sub_020E4C5C             @ 020E4908 d30000eb
    add      sp, sp, #8               @ 020E490C 08d08de2
    pop      {r4, r5, r6, pc}         @ 020E4910 7080bde8
    .word    0xE12FFF1E          @ 020E4914

@ ======================================================================
@ sub_020E4918  [arm]  addr=0x020E4918 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020E4D24, sub_020E4F0C, resource_ref_release, sub_020C7EFC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E4918:
    .arm
    push     {r4, lr}                 @ 020E4918 10402de9
    bl       task_get_current         @ 020E491C 0752feeb
    mov      r4, r0                   @ 020E4920 0040a0e1
    ldr      r1, [r4, #0x8c]          @ 020E4924 8c1094e5
    add      r1, r1, #0x200           @ 020E4928 021c81e2
    ldrsh    r1, [r1, #0x1a]          @ 020E492C fa11d1e1
    cmp      r1, #0                   @ 020E4930 000051e3
    bne      loc_020E4940             @ 020E4934 0100001a
    bl       sub_020E4D24             @ 020E4938 f90000eb
    b        loc_020E4944             @ 020E493C 000000ea
loc_020E4940:
    bl       sub_020E4F0C             @ 020E4940 710100eb
loc_020E4944:
    mov      r0, #0                   @ 020E4944 0000a0e3
    bl       resource_ref_release     @ 020E4948 1591feeb
    mov      r0, #3                   @ 020E494C 0300a0e3
    bl       resource_ref_release     @ 020E4950 1391feeb
    mov      r0, r4                   @ 020E4954 0400a0e1
    mov      r1, #1                   @ 020E4958 0110a0e3
    bl       sub_020C7EFC             @ 020E495C 668dffeb
    pop      {r4, pc}                 @ 020E4960 1080bde8
    .word    0xE92D000F          @ 020E4964

@ ======================================================================
@ sub_020E4968  [arm]  addr=0x020E4968 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E4F0C, sub_020E4C5C, sub_020E4D24, sub_020E4D98
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E4968:
    .arm
    push     {r4, lr}                 @ 020E4968 10402de9
    ldr      r1, [sp, #0xc]           @ 020E496C 0c109de5
    mov      r4, r0                   @ 020E4970 0040a0e1
    cmp      r1, #0xc                 @ 020E4974 0c0051e3
    ldrsh    r2, [sp, #0x14]          @ 020E4978 f421dde1
    popne    {r4, lr}                 @ 020E497C 1040bd18
    addne    sp, sp, #0x10            @ 020E4980 10d08d12
    bxne     lr                       @ 020E4984 1eff2f11
    ldr      r1, [r4, #0x8c]          @ 020E4988 8c1094e5
    add      r1, r1, #0x200           @ 020E498C 021c81e2
    strh     r2, [r1, #0x1a]          @ 020E4990 ba21c1e1
    ldr      r1, [r4, #0x8c]          @ 020E4994 8c1094e5
    add      r1, r1, #0x200           @ 020E4998 021c81e2
    ldrsh    r1, [r1, #0x1a]          @ 020E499C fa11d1e1
    cmp      r1, #0                   @ 020E49A0 000051e3
    bne      loc_020E49C0             @ 020E49A4 0500001a
    bl       sub_020E4F0C             @ 020E49A8 570100eb
    mov      r0, r4                   @ 020E49AC 0400a0e1
    bl       sub_020E4C5C             @ 020E49B0 a90000eb
    pop      {r4, lr}                 @ 020E49B4 1040bde8
    add      sp, sp, #0x10            @ 020E49B8 10d08de2
    bx       lr                       @ 020E49BC 1eff2fe1
loc_020E49C0:
    bl       sub_020E4D24             @ 020E49C0 d70000eb
    mov      r0, r4                   @ 020E49C4 0400a0e1
    bl       sub_020E4D98             @ 020E49C8 f20000eb
    pop      {r4, lr}                 @ 020E49CC 1040bde8
    add      sp, sp, #0x10            @ 020E49D0 10d08de2
    bx       lr                       @ 020E49D4 1eff2fe1

@ ======================================================================
@ sub_020E49D8  [arm]  addr=0x020E49D8 size=0x284  category=unknown
@   - Uses multiply instructions
@   - Calls: obj_flags_set, species_get_info, sub_02106474, sub_0208927C, sub_020892A4, sub_020C6E30, sub_02084F00, obj_flags_clear ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E49D8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020E49D8 f04f2de9
    sub      sp, sp, #0x24            @ 020E49DC 24d04de2
    mov      sl, r0                   @ 020E49E0 00a0a0e1
    ldr      r0, [sl, #0x8c]          @ 020E49E4 8c009ae5
    mov      r5, #2                   @ 020E49E8 0250a0e3
    ldr      r0, [r0, #0x2c]          @ 020E49EC 2c0090e5
    mov      r1, r5                   @ 020E49F0 0510a0e1
    bl       obj_flags_set            @ 020E49F4 a281feeb
    ldr      r0, [sl, #0x8c]          @ 020E49F8 8c009ae5
    mov      r1, r5                   @ 020E49FC 0510a0e1
    ldr      r0, [r0, #0x30]          @ 020E4A00 300090e5
    bl       obj_flags_set            @ 020E4A04 9e81feeb
    ldr      r0, [sl, #0x8c]          @ 020E4A08 8c009ae5
    sub      r1, r5, #3               @ 020E4A0C 031045e2
    add      r0, r0, #0x200           @ 020E4A10 020c80e2
    ldrsh    sb, [r0, #0x18]          @ 020E4A14 f891d0e1
    cmp      sb, r1                   @ 020E4A18 010059e1
    addeq    sp, sp, #0x24            @ 020E4A1C 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E4A20 f08fbd08
    mov      r0, sb                   @ 020E4A24 0900a0e1
    bl       species_get_info         @ 020E4A28 6a1fffeb
    movs     r6, r0                   @ 020E4A2C 0060b0e1
    addeq    sp, sp, #0x24            @ 020E4A30 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E4A34 f08fbd08
    ldr      r0, [r6, #4]             @ 020E4A38 040096e5
    ldrsh    r0, [r0, #0xc]           @ 020E4A3C fc00d0e1
    bl       sub_02106474             @ 020E4A40 8b8600eb
    ldr      r1, [sl, #0x8c]          @ 020E4A44 8c109ae5
    mov      fp, #0                   @ 020E4A48 00b0a0e3
    ldr      r4, [r1]                 @ 020E4A4C 004091e5
    sub      r8, r5, #3               @ 020E4A50 038045e2
    str      r8, [sp]                 @ 020E4A54 00808de5
    str      r0, [sp, #4]             @ 020E4A58 04008de5
    mov      r0, r4                   @ 020E4A5C 0400a0e1
    mov      r1, fp                   @ 020E4A60 0b10a0e1
    mov      r2, fp                   @ 020E4A64 0b20a0e1
    mov      r3, fp                   @ 020E4A68 0b30a0e1
    bl       sub_0208927C             @ 020E4A6C 0292feeb
    mov      r0, r4                   @ 020E4A70 0400a0e1
    bl       sub_020892A4             @ 020E4A74 0a92feeb
    ldr      r1, [r6]                 @ 020E4A78 001096e5
    add      r4, sp, #8               @ 020E4A7C 08408de2
    ldrsb    r1, [r1, #3]             @ 020E4A80 d310d1e1
    mov      r0, fp                   @ 020E4A84 0b00a0e1
    mov      r2, r4                   @ 020E4A88 0420a0e1
    bl       sub_020C6E30             @ 020E4A8C e788ffeb
    ldr      r0, [sl, #0x8c]          @ 020E4A90 8c009ae5
    ldrsh    r1, [sp, #8]             @ 020E4A94 f810dde1
    ldr      r0, [r0, #0x2c]          @ 020E4A98 2c0090e5
    bl       sub_02084F00             @ 020E4A9C 1781feeb
    ldr      r0, [sl, #0x8c]          @ 020E4AA0 8c009ae5
    mov      r1, r5                   @ 020E4AA4 0510a0e1
    ldr      r0, [r0, #0x2c]          @ 020E4AA8 2c0090e5
    bl       obj_flags_clear          @ 020E4AAC 7e81feeb
    ldrh     r0, [sp, #0xa]           @ 020E4AB0 ba00dde1
    bl       sub_02106474             @ 020E4AB4 6e8600eb
    ldr      r2, [sl, #0x8c]          @ 020E4AB8 8c209ae5
    mov      r1, #2                   @ 020E4ABC 0210a0e3
    ldr      r7, [r2, #4]             @ 020E4AC0 047092e5
    mov      r2, fp                   @ 020E4AC4 0b20a0e1
    str      r8, [sp]                 @ 020E4AC8 00808de5
    str      r0, [sp, #4]             @ 020E4ACC 04008de5
    mov      r0, r7                   @ 020E4AD0 0700a0e1
    mov      r3, fp                   @ 020E4AD4 0b30a0e1
    bl       sub_0208927C             @ 020E4AD8 e791feeb
    mov      r0, r7                   @ 020E4ADC 0700a0e1
    bl       sub_020892A4             @ 020E4AE0 ef91feeb
    ldr      r1, [r6]                 @ 020E4AE4 001096e5
    mov      r2, r4                   @ 020E4AE8 0420a0e1
    ldrsb    r1, [r1, #4]             @ 020E4AEC d410d1e1
    mov      r0, #1                   @ 020E4AF0 0100a0e3
    bl       sub_020C6E30             @ 020E4AF4 cd88ffeb
    ldr      r0, [sl, #0x8c]          @ 020E4AF8 8c009ae5
    ldrsh    r1, [sp, #0xc]           @ 020E4AFC fc10dde1
    ldr      r0, [r0, #0x30]          @ 020E4B00 300090e5
    bl       sub_02084F00             @ 020E4B04 fd80feeb
    ldr      r0, [sl, #0x8c]          @ 020E4B08 8c009ae5
    mov      r1, r5                   @ 020E4B0C 0510a0e1
    ldr      r0, [r0, #0x30]          @ 020E4B10 300090e5
    bl       obj_flags_clear          @ 020E4B14 6481feeb
    ldrh     r0, [sp, #0xe]           @ 020E4B18 be00dde1
    bl       sub_02106474             @ 020E4B1C 548600eb
    ldr      r2, [sl, #0x8c]          @ 020E4B20 8c209ae5
    mov      r1, #2                   @ 020E4B24 0210a0e3
    ldr      r4, [r2, #8]             @ 020E4B28 084092e5
    mov      r2, fp                   @ 020E4B2C 0b20a0e1
    str      r8, [sp]                 @ 020E4B30 00808de5
    str      r0, [sp, #4]             @ 020E4B34 04008de5
    mov      r3, fp                   @ 020E4B38 0b30a0e1
    mov      r0, r4                   @ 020E4B3C 0400a0e1
    bl       sub_0208927C             @ 020E4B40 cd91feeb
    mov      r0, r4                   @ 020E4B44 0400a0e1
    bl       sub_020892A4             @ 020E4B48 d591feeb
    mov      r0, sb                   @ 020E4B4C 0900a0e1
    bl       sub_020AD768             @ 020E4B50 0423ffeb
    ldr      r1, [sl, #0x8c]          @ 020E4B54 8c109ae5
    add      r1, r1, #0x200           @ 020E4B58 021c81e2
    strh     r0, [r1, #0x1c]          @ 020E4B5C bc01c1e1
    ldr      r1, [r6, #4]             @ 020E4B60 041096e5
    ldr      r0, [sl, #0x8c]          @ 020E4B64 8c009ae5
    ldrsh    r1, [r1, #0x10]          @ 020E4B68 f011d1e1
    ldr      r0, [r0, #0x18c]         @ 020E4B6C 8c0190e5
    bl       format_0210663C          @ 020E4B70 b18600eb
    mov      r4, r0                   @ 020E4B74 0040a0e1
    bl       sub_020C8A34             @ 020E4B78 ad8fffeb
    cmp      r0, #0                   @ 020E4B7C 000050e3
    ldrne    r1, [sl, #0x8c]          @ 020E4B80 8c109a15
    addne    r1, r1, #0x200           @ 020E4B84 021c8112
    ldrshne  r1, [r1, #0x1c]          @ 020E4B88 fc11d111
    cmpne    r1, #5                   @ 020E4B8C 05005113
    beq      loc_020E4BB0             @ 020E4B90 0600000a
    add      r1, r1, #1               @ 020E4B94 011081e2
    mul      r2, r1, r0               @ 020E4B98 910002e0
    ldr      r1, [pc, #0xb4]          @ 020E4B9C b4109fe5
    smull    r0, r3, r1, r2           @ 020E4BA0 9102c3e0
    add      r3, r3, r2, lsr #31      @ 020E4BA4 a23f83e0
    lsl      r0, r3, #0x10            @ 020E4BA8 0308a0e1
    asr      r8, r0, #0x10            @ 020E4BAC 4088a0e1
loc_020E4BB0:
    ldr      r1, [sl, #0x8c]          @ 020E4BB0 8c109ae5
    mov      r0, r4                   @ 020E4BB4 0400a0e1
    ldr      r1, [r1, #0x224]         @ 020E4BB8 241291e5
    mov      r2, r8                   @ 020E4BBC 0820a0e1
    bl       sub_020C8A84             @ 020E4BC0 af8fffeb
    ldr      r0, [sl, #0x8c]          @ 020E4BC4 8c009ae5
    mvn      r5, #0                   @ 020E4BC8 0050e0e3
    mov      r1, #0                   @ 020E4BCC 0010a0e3
    ldr      r7, [r0, #0xc]           @ 020E4BD0 0c7090e5
    mov      r2, r1                   @ 020E4BD4 0120a0e1
    str      r5, [sp]                 @ 020E4BD8 00508de5
    ldr      r4, [r0, #0x224]         @ 020E4BDC 244290e5
    mov      r0, r7                   @ 020E4BE0 0700a0e1
    mov      r3, r1                   @ 020E4BE4 0130a0e1
    str      r4, [sp, #4]             @ 020E4BE8 04408de5
    bl       sub_0208927C             @ 020E4BEC a291feeb
    mov      r0, r7                   @ 020E4BF0 0700a0e1
    bl       sub_020892A4             @ 020E4BF4 aa91feeb
    ldr      r0, [sl, #0x8c]          @ 020E4BF8 8c009ae5
    ldr      r0, [r0, #0x34]          @ 020E4BFC 340090e5
    bl       obj_destroy              @ 020E4C00 6780feeb
    ldr      r0, [r6, #4]             @ 020E4C04 040096e5
    ldrsh    r4, [r0]                 @ 020E4C08 f040d0e1
    cmp      r4, r5                   @ 020E4C0C 050054e1
    addeq    sp, sp, #0x24            @ 020E4C10 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E4C14 f08fbd08
    mov      r0, #3                   @ 020E4C18 0300a0e3
    bl       thunk_020E639C           @ 020E4C1C de0500eb
    ldr      r1, [sl, #0x20]          @ 020E4C20 20109ae5
    mov      r2, r5                   @ 020E4C24 0520a0e1
    lsl      r1, r1, #0x10            @ 020E4C28 0118a0e1
    mov      r3, r4                   @ 020E4C2C 0430a0e1
    asr      r1, r1, #0x10            @ 020E4C30 4118a0e1
    bl       sub_020B806C             @ 020E4C34 0c4dffeb
    ldr      r2, [sl, #0x8c]          @ 020E4C38 8c209ae5
    mov      r1, #2                   @ 020E4C3C 0210a0e3
    str      r0, [r2, #0x34]          @ 020E4C40 340082e5
    ldr      r0, [sl, #0x8c]          @ 020E4C44 8c009ae5
    ldr      r0, [r0, #0x34]          @ 020E4C48 340090e5
    bl       obj_flags_clear          @ 020E4C4C 1681feeb
    add      sp, sp, #0x24            @ 020E4C50 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E4C54 f08fbde8
    .word    0x2AAAAAAB          @ 020E4C58

@ ======================================================================
@ sub_020E4C5C  [arm]  addr=0x020E4C5C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E4C5C:
    .arm
    push     {r3, r4, r5, lr}         @ 020E4C5C 38402de9
    mov      r5, r0                   @ 020E4C60 0050a0e1
    ldr      r0, [r5, #0x8c]          @ 020E4C64 8c0095e5
    mov      r4, #0                   @ 020E4C68 0040a0e3
    str      r4, [r0, #0x1d4]         @ 020E4C6C d44180e5

@ ======================================================================
@ sub_020E4C70  [arm]  addr=0x020E4C70 size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020E63C0, sub_020B8320, sub_020892D0, sub_020E4C70, sub_020C6B4C, thunk_020E639C, sub_020C6D20, msg_alloc_slot ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E4C70:
    .arm
    add      r0, r4, #2               @ 020E4C70 020084e2
    bl       thunk_020E63C0           @ 020E4C74 d10500eb
    ldr      r2, [r5, #0x28]          @ 020E4C78 282095e5
    mov      r1, r0                   @ 020E4C7C 0010a0e1
    lsl      r0, r2, #0x10            @ 020E4C80 0208a0e1
    asr      r0, r0, #0x10            @ 020E4C84 4008a0e1
    str      r0, [sp]                 @ 020E4C88 00008de5
    ldr      r0, [r5, #0x24]          @ 020E4C8C 240095e5
    ldr      ip, [r5, #0x8c]          @ 020E4C90 8cc095e5
    ldr      r2, [r5, #0x20]          @ 020E4C94 202095e5
    sub      r0, r0, #1               @ 020E4C98 010040e2
    lsl      r2, r2, #0x10            @ 020E4C9C 0228a0e1
    lsl      r3, r0, #0x10            @ 020E4CA0 0038a0e1
    ldr      r0, [ip, r4, lsl #2]     @ 020E4CA4 04019ce7
    asr      r2, r2, #0x10            @ 020E4CA8 4228a0e1
    asr      r3, r3, #0x10            @ 020E4CAC 4338a0e1
    bl       sub_020B8320             @ 020E4CB0 9a4dffeb
    ldr      r0, [r5, #0x8c]          @ 020E4CB4 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020E4CB8 040190e7
    bl       sub_020892D0             @ 020E4CBC 8391feeb
    add      r0, r4, #1               @ 020E4CC0 010084e2
    lsl      r0, r0, #0x10            @ 020E4CC4 0008a0e1
    asr      r4, r0, #0x10            @ 020E4CC8 4048a0e1
    cmp      r4, #4                   @ 020E4CCC 040054e3
    blt      sub_020E4C70             @ 020E4CD0 e6ffffba
    mov      r4, #0                   @ 020E4CD4 0040a0e3
    mov      r0, r5                   @ 020E4CD8 0500a0e1
    mov      r1, r4                   @ 020E4CDC 0410a0e1
    bl       sub_020C6B4C             @ 020E4CE0 9987ffeb
    mov      r0, r4                   @ 020E4CE4 0400a0e1
    bl       thunk_020E639C           @ 020E4CE8 ab0500eb
    mov      r1, r0                   @ 020E4CEC 0010a0e1
    mov      r0, r5                   @ 020E4CF0 0500a0e1
    mov      r2, #4                   @ 020E4CF4 0420a0e3
    bl       sub_020C6D20             @ 020E4CF8 0888ffeb
    bl       msg_alloc_slot           @ 020E4CFC 3103ffeb
    ldr      r2, [r5, #0x8c]          @ 020E4D00 8c2095e5
    mov      r1, r4                   @ 020E4D04 0410a0e1
    str      r0, [r2, #0x18c]         @ 020E4D08 8c0182e5
    ldr      r0, [r5, #0x8c]          @ 020E4D0C 8c0095e5
    ldr      r0, [r0, #0x18c]         @ 020E4D10 8c0190e5
    bl       format_021065FC          @ 020E4D14 388600eb
    mov      r0, r5                   @ 020E4D18 0500a0e1
    bl       sub_020E49D8             @ 020E4D1C 2dffffeb
    pop      {r3, r4, r5, pc}         @ 020E4D20 3880bde8

@ ======================================================================
@ sub_020E4D24  [arm]  addr=0x020E4D24 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E4D24:
    .arm
    push     {r4, r5, lr}             @ 020E4D24 30402de9
    sub      sp, sp, #0xc             @ 020E4D28 0cd04de2
    mov      r4, r0                   @ 020E4D2C 0040a0e1
    mov      r5, #0                   @ 020E4D30 0050a0e3

@ ======================================================================
@ sub_020E4D34  [arm]  addr=0x020E4D34 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020E4D34, msg_free_slot, sub_020C6B4C, gfx_draw_clipped
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E4D34:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020E4D34 8c0094e5
    ldr      r0, [r0, r5, lsl #2]     @ 020E4D38 050190e7
    bl       sub_020B8308             @ 020E4D3C 714dffeb
    add      r0, r5, #1               @ 020E4D40 010085e2
    lsl      r0, r0, #0x10            @ 020E4D44 0008a0e1
    asr      r5, r0, #0x10            @ 020E4D48 4058a0e1
    cmp      r5, #4                   @ 020E4D4C 040055e3
    blt      sub_020E4D34             @ 020E4D50 f7ffffba
    ldr      r0, [r4, #0x8c]          @ 020E4D54 8c0094e5
    ldr      r0, [r0, #0x18c]         @ 020E4D58 8c0190e5
    bl       msg_free_slot            @ 020E4D5C 498600eb
    mov      r0, r4                   @ 020E4D60 0400a0e1
    mov      r1, #1                   @ 020E4D64 0110a0e3
    bl       sub_020C6B4C             @ 020E4D68 7787ffeb
    mov      r0, #0x20                @ 020E4D6C 2000a0e3
    mov      r2, #0                   @ 020E4D70 0020a0e3
    str      r0, [sp]                 @ 020E4D74 00008de5
    stmib    sp, {r0, r2}             @ 020E4D78 05008de9
    ldr      r1, [r4, #0x24]          @ 020E4D7C 241094e5
    ldr      r0, [r4, #0x20]          @ 020E4D80 200094e5
    mov      r3, r2                   @ 020E4D84 0230a0e1
    sub      r1, r1, #1               @ 020E4D88 011041e2
    bl       gfx_draw_clipped         @ 020E4D8C d861feeb
    add      sp, sp, #0xc             @ 020E4D90 0cd08de2
    pop      {r4, r5, pc}             @ 020E4D94 3080bde8

@ ======================================================================
@ sub_020E4D98  [arm]  addr=0x020E4D98 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E4D98:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020E4D98 f84f2de9
    sub      sp, sp, #8               @ 020E4D9C 08d04de2
    mov      r5, r0                   @ 020E4DA0 0050a0e1
    ldr      r0, [r5, #0x8c]          @ 020E4DA4 8c0095e5
    mov      r4, #0                   @ 020E4DA8 0040a0e3
    str      r4, [r0, #0x1d4]         @ 020E4DAC d44180e5

@ ======================================================================
@ sub_020E4DB0  [arm]  addr=0x020E4DB0 size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020E6378, sub_020B8320, sub_020892D0, sub_020E4DB0, sub_020C6B4C, thunk_020E6340, sub_020C6D20, format_020C80DC ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E4DB0:
    .arm
    mov      r0, r4                   @ 020E4DB0 0400a0e1
    bl       thunk_020E6378           @ 020E4DB4 6f0500eb
    ldr      r2, [r5, #0x28]          @ 020E4DB8 282095e5
    mov      r1, r0                   @ 020E4DBC 0010a0e1
    lsl      r0, r2, #0x10            @ 020E4DC0 0208a0e1
    asr      r0, r0, #0x10            @ 020E4DC4 4008a0e1
    str      r0, [sp]                 @ 020E4DC8 00008de5
    ldr      r0, [r5, #0x24]          @ 020E4DCC 240095e5
    ldr      r6, [r5, #0x8c]          @ 020E4DD0 8c6095e5
    ldr      r2, [r5, #0x20]          @ 020E4DD4 202095e5
    sub      r0, r0, #1               @ 020E4DD8 010040e2
    lsl      r2, r2, #0x10            @ 020E4DDC 0228a0e1
    lsl      r3, r0, #0x10            @ 020E4DE0 0038a0e1
    ldr      r0, [r6, r4, lsl #2]     @ 020E4DE4 040196e7
    asr      r2, r2, #0x10            @ 020E4DE8 4228a0e1
    asr      r3, r3, #0x10            @ 020E4DEC 4338a0e1
    bl       sub_020B8320             @ 020E4DF0 4a4dffeb
    ldr      r0, [r5, #0x8c]          @ 020E4DF4 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020E4DF8 040190e7
    bl       sub_020892D0             @ 020E4DFC 3391feeb
    add      r0, r4, #1               @ 020E4E00 010084e2
    lsl      r0, r0, #0x10            @ 020E4E04 0008a0e1
    asr      r4, r0, #0x10            @ 020E4E08 4048a0e1
    cmp      r4, #8                   @ 020E4E0C 080054e3
    blt      sub_020E4DB0             @ 020E4E10 e6ffffba
    mov      r4, #0                   @ 020E4E14 0040a0e3
    mov      r0, r5                   @ 020E4E18 0500a0e1
    mov      r1, r4                   @ 020E4E1C 0410a0e1
    bl       sub_020C6B4C             @ 020E4E20 4987ffeb
    mov      r0, r4                   @ 020E4E24 0400a0e1
    bl       thunk_020E6340           @ 020E4E28 440500eb
    mov      r1, r0                   @ 020E4E2C 0010a0e1
    mov      r0, r5                   @ 020E4E30 0500a0e1
    mov      r2, #7                   @ 020E4E34 0720a0e3
    bl       sub_020C6D20             @ 020E4E38 b887ffeb
    mov      r0, r5                   @ 020E4E3C 0500a0e1
    mov      r6, #1                   @ 020E4E40 0160a0e3
    mov      r1, r6                   @ 020E4E44 0610a0e1
    bl       format_020C80DC          @ 020E4E48 a38cffeb
    bl       msg_alloc_slot           @ 020E4E4C dd02ffeb
    mov      r1, r6                   @ 020E4E50 0610a0e1
    ldr      r3, [r5, #0x8c]          @ 020E4E54 8c3095e5
    mov      r2, #3                   @ 020E4E58 0320a0e3
    str      r0, [r3, #0x18c]         @ 020E4E5C 8c0183e5
    ldr      r0, [r5, #0x8c]          @ 020E4E60 8c0095e5
    mov      r3, r4                   @ 020E4E64 0430a0e1
    ldr      r0, [r0, #0x18c]         @ 020E4E68 8c0190e5
    bl       msg_load_pack            @ 020E4E6C f901ffeb
    mov      r7, r6                   @ 020E4E70 0670a0e1
    mvn      r6, #0                   @ 020E4E74 0060e0e3
    mov      fp, r4                   @ 020E4E78 04b0a0e1

@ ======================================================================
@ sub_020E4E7C  [arm]  addr=0x020E4E7C size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E6364, sub_020E6350, sub_020C8144, sub_0208927C, sub_020892A4, sub_020E4E7C, sub_020E4F94
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E4E7C:
    .arm
    lsl      r8, r4, #2               @ 020E4E7C 0481a0e1
    mov      r0, r8                   @ 020E4E80 0800a0e1
    bl       sub_020E6364             @ 020E4E84 360500eb
    mov      sl, r0                   @ 020E4E88 00a0a0e1
    add      r0, r8, #1               @ 020E4E8C 010088e2
    bl       sub_020E6364             @ 020E4E90 330500eb
    mov      sb, r0                   @ 020E4E94 0090a0e1
    add      r0, r8, #2               @ 020E4E98 020088e2
    bl       sub_020E6364             @ 020E4E9C 300500eb
    mov      r8, r0                   @ 020E4EA0 0080a0e1
    lsl      r0, r4, #1               @ 020E4EA4 8400a0e1
    bl       sub_020E6350             @ 020E4EA8 280500eb
    mov      r2, r0                   @ 020E4EAC 0020a0e1
    mov      r0, r5                   @ 020E4EB0 0500a0e1
    mov      r1, r7                   @ 020E4EB4 0710a0e1
    bl       sub_020C8144             @ 020E4EB8 a18cffeb
    mov      r1, sb                   @ 020E4EBC 0910a0e1
    mov      r2, r8                   @ 020E4EC0 0820a0e1
    ldr      r8, [r5, #0x8c]          @ 020E4EC4 8c8095e5
    mov      r3, fp                   @ 020E4EC8 0b30a0e1
    ldr      r8, [r8, sl, lsl #2]     @ 020E4ECC 0a8198e7
    str      r6, [sp]                 @ 020E4ED0 00608de5
    str      r0, [sp, #4]             @ 020E4ED4 04008de5
    mov      r0, r8                   @ 020E4ED8 0800a0e1
    bl       sub_0208927C             @ 020E4EDC e690feeb
    mov      r0, r8                   @ 020E4EE0 0800a0e1
    bl       sub_020892A4             @ 020E4EE4 ee90feeb
    add      r0, r4, #1               @ 020E4EE8 010084e2
    lsl      r0, r0, #0x10            @ 020E4EEC 0008a0e1
    asr      r4, r0, #0x10            @ 020E4EF0 4048a0e1
    cmp      r4, #5                   @ 020E4EF4 050054e3
    blt      sub_020E4E7C             @ 020E4EF8 dfffffba
    mov      r0, r5                   @ 020E4EFC 0500a0e1
    bl       sub_020E4F94             @ 020E4F00 230000eb
    add      sp, sp, #8               @ 020E4F04 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E4F08 f88fbde8

@ ======================================================================
@ sub_020E4F0C  [arm]  addr=0x020E4F0C size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E4F0C:
    .arm
    push     {r4, r5, lr}             @ 020E4F0C 30402de9
    sub      sp, sp, #0xc             @ 020E4F10 0cd04de2
    mov      r4, r0                   @ 020E4F14 0040a0e1
    mov      r5, #0                   @ 020E4F18 0050a0e3

@ ======================================================================
@ sub_020E4F1C  [arm]  addr=0x020E4F1C size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020E4F1C, sub_020C6B4C, sub_020C812C, gfx_draw_clipped
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E4F1C:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020E4F1C 8c0094e5
    ldr      r0, [r0, r5, lsl #2]     @ 020E4F20 050190e7
    bl       sub_020B8308             @ 020E4F24 f74cffeb
    add      r0, r5, #1               @ 020E4F28 010085e2
    lsl      r0, r0, #0x10            @ 020E4F2C 0008a0e1
    asr      r5, r0, #0x10            @ 020E4F30 4058a0e1
    cmp      r5, #8                   @ 020E4F34 080055e3
    blt      sub_020E4F1C             @ 020E4F38 f7ffffba
    mov      r5, #1                   @ 020E4F3C 0150a0e3
    mov      r0, r4                   @ 020E4F40 0400a0e1
    mov      r1, r5                   @ 020E4F44 0510a0e1
    bl       sub_020C6B4C             @ 020E4F48 ff86ffeb
    mov      r0, r4                   @ 020E4F4C 0400a0e1
    mov      r1, r5                   @ 020E4F50 0510a0e1
    bl       sub_020C812C             @ 020E4F54 748cffeb
    mov      r5, #0                   @ 020E4F58 0050a0e3
    mov      r0, r4                   @ 020E4F5C 0400a0e1
    mov      r1, r5                   @ 020E4F60 0510a0e1
    bl       sub_020C812C             @ 020E4F64 708cffeb
    mov      r0, #0x20                @ 020E4F68 2000a0e3
    str      r0, [sp]                 @ 020E4F6C 00008de5
    stmib    sp, {r0, r5}             @ 020E4F70 21008de9
    ldr      r1, [r4, #0x24]          @ 020E4F74 241094e5
    ldr      r0, [r4, #0x20]          @ 020E4F78 200094e5
    mov      r2, r5                   @ 020E4F7C 0520a0e1
    sub      r1, r1, #1               @ 020E4F80 011041e2
    mov      r3, r5                   @ 020E4F84 0530a0e1
    bl       gfx_draw_clipped         @ 020E4F88 5961feeb
    add      sp, sp, #0xc             @ 020E4F8C 0cd08de2
    pop      {r4, r5, pc}             @ 020E4F90 3080bde8

@ ======================================================================
@ sub_020E4F94  [arm]  addr=0x020E4F94 size=0x154  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info, sub_020AD768, sub_02106474, sub_0208927C, sub_020892A4, obj_destroy, thunk_020E6340, sub_020B806C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E4F94:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020E4F94 f8432de9
    sub      sp, sp, #0x10            @ 020E4F98 10d04de2
    mov      r5, r0                   @ 020E4F9C 0050a0e1
    ldr      r0, [r5, #0x8c]          @ 020E4FA0 8c0095e5
    mvn      r8, #0                   @ 020E4FA4 0080e0e3
    add      r0, r0, #0x200           @ 020E4FA8 020c80e2
    ldrsh    r4, [r0, #0x18]          @ 020E4FAC f841d0e1
    mov      r6, #0                   @ 020E4FB0 0060a0e3
    cmp      r4, r8                   @ 020E4FB4 080054e1
    addeq    sp, sp, #0x10            @ 020E4FB8 10d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020E4FBC f883bd08
    mov      r0, r4                   @ 020E4FC0 0400a0e1
    bl       species_get_info         @ 020E4FC4 031effeb
    movs     r7, r0                   @ 020E4FC8 0070b0e1
    addeq    sp, sp, #0x10            @ 020E4FCC 10d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020E4FD0 f883bd08
    mov      r0, r4                   @ 020E4FD4 0400a0e1
    bl       sub_020AD768             @ 020E4FD8 e221ffeb
    ldr      r1, [r5, #0x8c]          @ 020E4FDC 8c1095e5
    add      r1, r1, #0x200           @ 020E4FE0 021c81e2
    strh     r0, [r1, #0x1c]          @ 020E4FE4 bc01c1e1
    ldr      r0, [r7, #4]             @ 020E4FE8 040097e5
    ldrsh    r0, [r0, #0xc]           @ 020E4FEC fc00d0e1
    bl       sub_02106474             @ 020E4FF0 1f8500eb
    ldr      r3, [r5, #0x8c]          @ 020E4FF4 8c3095e5
    mov      r1, r6                   @ 020E4FF8 0610a0e1
    ldr      sb, [r3]                 @ 020E4FFC 009093e5
    mov      r2, r1                   @ 020E5000 0120a0e1
    str      r8, [sp]                 @ 020E5004 00808de5
    str      r0, [sp, #4]             @ 020E5008 04008de5
    mov      r3, r1                   @ 020E500C 0130a0e1
    mov      r0, sb                   @ 020E5010 0900a0e1
    bl       sub_0208927C             @ 020E5014 9890feeb
    mov      r0, sb                   @ 020E5018 0900a0e1
    bl       sub_020892A4             @ 020E501C a090feeb
    ldr      r0, [r5, #0x8c]          @ 020E5020 8c0095e5
    ldr      r0, [r0, #0x2c]          @ 020E5024 2c0090e5
    bl       obj_destroy              @ 020E5028 5d7ffeeb
    mov      r0, #1                   @ 020E502C 0100a0e3
    bl       thunk_020E6340           @ 020E5030 c20400eb
    ldr      r3, [r7, #4]             @ 020E5034 043097e5
    ldr      r1, [r5, #0x20]          @ 020E5038 201095e5
    ldr      r2, [r5, #0x30]          @ 020E503C 302095e5
    lsl      r1, r1, #0x10            @ 020E5040 0118a0e1
    lsl      r2, r2, #0x10            @ 020E5044 0228a0e1
    ldrsh    r3, [r3]                 @ 020E5048 f030d3e1
    asr      r1, r1, #0x10            @ 020E504C 4118a0e1
    asr      r2, r2, #0x10            @ 020E5050 4228a0e1
    bl       sub_020B806C             @ 020E5054 044cffeb
    ldr      r2, [r5, #0x8c]          @ 020E5058 8c2095e5
    mov      r1, #2                   @ 020E505C 0210a0e3
    str      r0, [r2, #0x2c]          @ 020E5060 2c0082e5
    ldr      r0, [r5, #0x8c]          @ 020E5064 8c0095e5
    ldr      r0, [r0, #0x2c]          @ 020E5068 2c0090e5
    bl       obj_flags_clear          @ 020E506C 0e80feeb
    ldr      r0, [r7, #4]             @ 020E5070 040097e5
    add      r1, sp, #0xc             @ 020E5074 0c108de2
    ldrsh    sb, [r0, #0x12]          @ 020E5078 f291d0e1
    mov      r0, sb                   @ 020E507C 0900a0e1
    bl       sub_020C8950             @ 020E5080 328effeb
    cmp      r0, r8                   @ 020E5084 080050e1
    beq      loc_020E51A4             @ 020E5088 4500000a
    ldrsh    r0, [sp, #0xc]           @ 020E508C fc00dde1
    mov      r7, r6                   @ 020E5090 0670a0e1
    cmp      r0, r8                   @ 020E5094 080050e1
    beq      sub_020E50E8             @ 020E5098 1200000a
    ldr      r1, [r5, #0x8c]          @ 020E509C 8c1095e5
    add      r0, r1, #0x200           @ 020E50A0 020c81e2
    ldrsh    r0, [r0, #0x1c]          @ 020E50A4 fc01d0e1
    cmp      r0, #2                   @ 020E50A8 020050e3
    blt      sub_020E50E8             @ 020E50AC 0d0000ba
    ldr      r0, [r1, #0x40]          @ 020E50B0 400091e5
    bl       obj_destroy              @ 020E50B4 3a7ffeeb
    mov      r0, #6                   @ 020E50B8 0600a0e3
    bl       thunk_020E6340           @ 020E50BC 9f0400eb
    ldr      r1, [r5, #0x20]          @ 020E50C0 201095e5
    ldr      r2, [r5, #0x30]          @ 020E50C4 302095e5
    lsl      r1, r1, #0x10            @ 020E50C8 0118a0e1
    asr      r1, r1, #0x10            @ 020E50CC 4118a0e1
    lsl      r2, r2, #0x10            @ 020E50D0 0228a0e1
    asr      r2, r2, #0x10            @ 020E50D4 4228a0e1
    ldrsh    r3, [sp, #0xc]           @ 020E50D8 fc30dde1
    bl       sub_020B806C             @ 020E50DC e24bffeb
    ldr      r1, [r5, #0x8c]          @ 020E50E0 8c1095e5
    str      r0, [r1, #0x40]          @ 020E50E4 400081e5

@ ======================================================================
@ sub_020E50E8  [arm]  addr=0x020E50E8 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E5144, sub_020C8144, sub_0208927C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E50E8:
    .arm
    ldrsh    r2, [sp, #0xe]           @ 020E50E8 fe20dde1
    mvn      r8, #0                   @ 020E50EC 0080e0e3
    cmp      r2, r8                   @ 020E50F0 080052e1
    beq      sub_020E5144             @ 020E50F4 1200000a
    ldr      r0, [r5, #0x8c]          @ 020E50F8 8c0095e5
    add      r0, r0, #0x200           @ 020E50FC 020c80e2
    ldrsh    r0, [r0, #0x1c]          @ 020E5100 fc01d0e1
    cmp      r0, #2                   @ 020E5104 020050e3
    blt      sub_020E5144             @ 020E5108 0d0000ba
    mov      r0, r5                   @ 020E510C 0500a0e1
    mov      r1, r7                   @ 020E5110 0710a0e1
    bl       sub_020C8144             @ 020E5114 0a8cffeb
    ldr      r2, [r5, #0x8c]          @ 020E5118 8c2095e5
    mov      r1, r7                   @ 020E511C 0710a0e1
    ldr      sb, [r2, #0x14]          @ 020E5120 149092e5
    mov      r2, r7                   @ 020E5124 0720a0e1
    str      r8, [sp]                 @ 020E5128 00808de5
    str      r0, [sp, #4]             @ 020E512C 04008de5
    mov      r0, sb                   @ 020E5130 0900a0e1
    mov      r3, r7                   @ 020E5134 0730a0e1
    bl       sub_0208927C             @ 020E5138 4f90feeb
    mov      r0, sb                   @ 020E513C 0900a0e1
    b        loc_020E51A0             @ 020E5140 160000ea

@ ======================================================================
@ sub_020E5144  [arm]  addr=0x020E5144 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E6350, sub_020C8144, sub_02106474, sub_0208927C, sub_020892A4, get_player_name_ptr, sub_020E521C, sub_020AE670 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E5144:
    .arm
    mvn      r7, #0                   @ 020E5144 0070e0e3
    cmp      sb, r7                   @ 020E5148 070059e1
    bne      loc_020E516C             @ 020E514C 0600001a
    mov      r0, #0xc                 @ 020E5150 0c00a0e3
    bl       sub_020E6350             @ 020E5154 7d0400eb
    mov      r2, r0                   @ 020E5158 0020a0e1
    mov      r0, r5                   @ 020E515C 0500a0e1
    mov      r1, #1                   @ 020E5160 0110a0e3
    bl       sub_020C8144             @ 020E5164 f68bffeb
    b        loc_020E5178             @ 020E5168 020000ea
loc_020E516C:
    mov      r0, #0xa                 @ 020E516C 0a00a0e3
    bl       sub_020E6350             @ 020E5170 760400eb
    bl       sub_02106474             @ 020E5174 be8400eb
loc_020E5178:
    ldr      r3, [r5, #0x8c]          @ 020E5178 8c3095e5
    mov      r1, #0                   @ 020E517C 0010a0e3
    ldr      r8, [r3, #0x14]          @ 020E5180 148093e5
    mov      r2, r1                   @ 020E5184 0120a0e1
    str      r7, [sp]                 @ 020E5188 00708de5
    str      r0, [sp, #4]             @ 020E518C 04008de5
    mov      r3, r1                   @ 020E5190 0130a0e1
    mov      r0, r8                   @ 020E5194 0800a0e1
    bl       sub_0208927C             @ 020E5198 3790feeb
    mov      r0, r8                   @ 020E519C 0800a0e1
loc_020E51A0:
    bl       sub_020892A4             @ 020E51A0 3f90feeb
loc_020E51A4:
    bl       get_player_name_ptr      @ 020E51A4 3b22ffeb
    ldr      r1, [r5, #0x8c]          @ 020E51A8 8c1095e5
    mov      sb, #0                   @ 020E51AC 0090a0e3
    ldr      r7, [r1, #0x18]          @ 020E51B0 187091e5
    mvn      r2, #0                   @ 020E51B4 0020e0e3
    str      r2, [sp]                 @ 020E51B8 00208de5
    str      r0, [sp, #4]             @ 020E51BC 04008de5
    mov      r1, sb                   @ 020E51C0 0910a0e1
    mov      r0, r7                   @ 020E51C4 0700a0e1
    mov      r2, sb                   @ 020E51C8 0920a0e1
    mov      r3, sb                   @ 020E51CC 0930a0e1
    bl       sub_0208927C             @ 020E51D0 2990feeb
    mov      r0, r7                   @ 020E51D4 0700a0e1
    bl       sub_020892A4             @ 020E51D8 3190feeb
    ldr      r0, [r5, #0x8c]          @ 020E51DC 8c0095e5
    add      r0, r0, #0x200           @ 020E51E0 020c80e2
    ldrsh    r0, [r0, #0x1c]          @ 020E51E4 fc01d0e1
    cmp      r0, #3                   @ 020E51E8 030050e3
    blt      sub_020E521C             @ 020E51EC 0a0000ba
    mov      r0, r4                   @ 020E51F0 0400a0e1
    bl       sub_020AE670             @ 020E51F4 1d25ffeb
    mov      r1, #8                   @ 020E51F8 0810a0e3
    stm      sp, {r1, sb}             @ 020E51FC 02028de8
    ldr      r2, [r5, #0x8c]          @ 020E5200 8c2095e5
    mov      r1, r0                   @ 020E5204 0010a0e1
    ldr      r0, [r2, #0x1c]          @ 020E5208 1c0092e5
    mov      r3, sb                   @ 020E520C 0930a0e1
    mov      r2, #0x18                @ 020E5210 1820a0e3
    bl       sub_020B8598             @ 020E5214 df4cffeb
    b        loc_020E525C             @ 020E5218 0f0000ea

@ ======================================================================
@ sub_020E521C  [arm]  addr=0x020E521C size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E521C:
    .arm
    mov      r8, #0x10                @ 020E521C 1080a0e3
    mov      r7, sb                   @ 020E5220 0970a0e1

@ ======================================================================
@ sub_020E5224  [arm]  addr=0x020E5224 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8868, sub_020E5224, sub_020E529C, sub_020AE6BC, sub_020B8598
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E5224:
    .arm
    lsl      r0, sb, #3               @ 020E5224 8901a0e1
    ldr      r1, [r5, #0x8c]          @ 020E5228 8c1095e5
    add      r0, r0, #8               @ 020E522C 080080e2
    lsl      r2, r0, #0x10            @ 020E5230 0028a0e1
    ldr      r0, [r1, #0x1c]          @ 020E5234 1c0091e5
    mov      r1, r8                   @ 020E5238 0810a0e1
    mov      r3, r7                   @ 020E523C 0730a0e1
    asr      r2, r2, #0x10            @ 020E5240 4228a0e1
    bl       sub_020B8868             @ 020E5244 874dffeb
    add      r0, sb, #1               @ 020E5248 010089e2
    lsl      r0, r0, #0x10            @ 020E524C 0008a0e1
    asr      sb, r0, #0x10            @ 020E5250 4098a0e1
    cmp      sb, #3                   @ 020E5254 030059e3
    blt      sub_020E5224             @ 020E5258 f1ffffba
loc_020E525C:
    ldr      r0, [r5, #0x8c]          @ 020E525C 8c0095e5
    add      r0, r0, #0x200           @ 020E5260 020c80e2
    ldrsh    r0, [r0, #0x1c]          @ 020E5264 fc01d0e1
    cmp      r0, #4                   @ 020E5268 040050e3
    blt      sub_020E529C             @ 020E526C 0a0000ba
    mov      r0, r4                   @ 020E5270 0400a0e1
    bl       sub_020AE6BC             @ 020E5274 1025ffeb
    mov      r1, #8                   @ 020E5278 0810a0e3
    stm      sp, {r1, r6}             @ 020E527C 42008de8
    ldr      r2, [r5, #0x8c]          @ 020E5280 8c2095e5
    mov      r1, r0                   @ 020E5284 0010a0e1
    ldr      r0, [r2, #0x1c]          @ 020E5288 1c0092e5
    mov      r2, #0x18                @ 020E528C 1820a0e3
    mov      r3, #0x10                @ 020E5290 1030a0e3
    bl       sub_020B8598             @ 020E5294 bf4cffeb
    b        loc_020E52DC             @ 020E5298 0f0000ea

@ ======================================================================
@ sub_020E529C  [arm]  addr=0x020E529C size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E529C:
    .arm
    mov      r7, #0                   @ 020E529C 0070a0e3
    mov      r6, #0x10                @ 020E52A0 1060a0e3

@ ======================================================================
@ sub_020E52A4  [arm]  addr=0x020E52A4 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8868, sub_020E52A4, dex_get_scan_rate, sub_020C6BC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E52A4:
    .arm
    lsl      r0, r7, #3               @ 020E52A4 8701a0e1
    ldr      r1, [r5, #0x8c]          @ 020E52A8 8c1095e5
    add      r0, r0, #8               @ 020E52AC 080080e2
    lsl      r2, r0, #0x10            @ 020E52B0 0028a0e1
    ldr      r0, [r1, #0x1c]          @ 020E52B4 1c0091e5
    mov      r1, r6                   @ 020E52B8 0610a0e1
    mov      r3, r6                   @ 020E52BC 0630a0e1
    asr      r2, r2, #0x10            @ 020E52C0 4228a0e1
    bl       sub_020B8868             @ 020E52C4 674dffeb
    add      r0, r7, #1               @ 020E52C8 010087e2
    lsl      r0, r0, #0x10            @ 020E52CC 0008a0e1
    asr      r7, r0, #0x10            @ 020E52D0 4078a0e1
    cmp      r7, #3                   @ 020E52D4 030057e3
    blt      sub_020E52A4             @ 020E52D8 f1ffffba
loc_020E52DC:
    mov      r0, r4                   @ 020E52DC 0400a0e1
    bl       dex_get_scan_rate        @ 020E52E0 0825ffeb
    mov      r2, #0x38                @ 020E52E4 3820a0e3
    lsl      r1, r0, #0x10            @ 020E52E8 0018a0e1
    str      r2, [sp]                 @ 020E52EC 00208de5
    mov      r2, #0x90                @ 020E52F0 9020a0e3
    str      r2, [sp, #4]             @ 020E52F4 04208de5
    mov      r4, #0x12                @ 020E52F8 1240a0e3
    asr      r2, r1, #0x10            @ 020E52FC 4128a0e1
    mov      r0, r5                   @ 020E5300 0500a0e1
    mov      r1, #2                   @ 020E5304 0210a0e3
    mov      r3, #3                   @ 020E5308 0330a0e3
    str      r4, [sp, #8]             @ 020E530C 08408de5
    bl       sub_020C6BC8             @ 020E5310 2c86ffeb
    add      sp, sp, #0x10            @ 020E5314 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020E5318 f883bde8

@ ======================================================================
@ sub_020E531C  [arm]  addr=0x020E531C size=0x16C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E6220, sub_020E6388, sub_020C7E50, sub_020E63D0, sub_020B802C, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E531C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020E531C f84f2de9
    sub      sp, sp, #8               @ 020E5320 08d04de2
    mov      sl, r0                   @ 020E5324 00a0a0e1
    ldr      r0, [sl, #0x8c]          @ 020E5328 8c009ae5
    mov      r4, #0                   @ 020E532C 0040a0e3
    str      r4, [r0, #0x1d4]         @ 020E5330 d44180e5
    ldr      r1, [sl, #0x8c]          @ 020E5334 8c109ae5
    ldr      r0, [r1, #0x1d4]         @ 020E5338 d40191e5
    orr      r0, r0, #1               @ 020E533C 010080e3
    str      r0, [r1, #0x1d4]         @ 020E5340 d40181e5
    ldr      r1, [sl, #0x4c]          @ 020E5344 4c109ae5
    ldr      r0, [sl, #0x8c]          @ 020E5348 8c009ae5
    ldrsh    r1, [r1]                 @ 020E534C f010d1e1
    add      r0, r0, #0x100           @ 020E5350 010c80e2
    strh     r1, [r0, #0xea]          @ 020E5354 ba1ec0e1
    ldr      r0, [sl, #0x40]          @ 020E5358 40009ae5
    ldrh     r0, [r0]                 @ 020E535C b000d0e1
    tst      r0, #2                   @ 020E5360 020010e3
    ldrne    r1, [sl, #0x8c]          @ 020E5364 8c109a15
    ldrne    r0, [r1, #0x1d4]         @ 020E5368 d4019115
    orrne    r0, r0, #0x400           @ 020E536C 010b8013
    strne    r0, [r1, #0x1d4]         @ 020E5370 d4018115
    ldr      r0, [sl, #0x34]          @ 020E5374 34009ae5
    cmp      r0, #0x45                @ 020E5378 450050e3
    ldreq    r1, [sl, #0x8c]          @ 020E537C 8c109a05
    ldreq    r0, [r1, #0x1d4]         @ 020E5380 d4019105
    orreq    r0, r0, #0x800           @ 020E5384 020b8003
    streq    r0, [r1, #0x1d4]         @ 020E5388 d4018105
    ldr      r1, [sl, #0x48]          @ 020E538C 48109ae5
    ldr      r0, [sl, #0x8c]          @ 020E5390 8c009ae5
    ldrsh    r1, [r1]                 @ 020E5394 f010d1e1
    add      r0, r0, #0x200           @ 020E5398 020c80e2
    strh     r1, [r0, #0x18]          @ 020E539C b811c0e1
    ldr      r0, [sl, #0x8c]          @ 020E53A0 8c009ae5
    add      r0, r0, #0x200           @ 020E53A4 020c80e2
    strh     r4, [r0, #0x1a]          @ 020E53A8 ba41c0e1
    ldr      r2, [sl, #0x8c]          @ 020E53AC 8c209ae5
    add      r0, r2, #0x100           @ 020E53B0 010c82e2
    ldrsh    r1, [r0, #0xea]          @ 020E53B4 fa1ed0e1
    cmp      r1, #2                   @ 020E53B8 020051e3
    addle    r0, r2, #0x200           @ 020E53BC 020c82d2
    strhle   r1, [r0, #0x1a]          @ 020E53C0 ba11c0d1
    ldr      r1, [sl, #0x8c]          @ 020E53C4 8c109ae5
    add      r0, r1, #0x200           @ 020E53C8 020c81e2
    ldrsh    r0, [r0, #0x1a]          @ 020E53CC fa01d0e1
    cmp      r0, #1                   @ 020E53D0 010050e3
    ldreq    r0, [r1, #0x1d4]         @ 020E53D4 d4019105
    orreq    r0, r0, #0x8000          @ 020E53D8 02098003
    streq    r0, [r1, #0x1d4]         @ 020E53DC d4018105
    ldr      r0, [sl, #0x8c]          @ 020E53E0 8c009ae5
    add      r0, r0, #0x200           @ 020E53E4 020c80e2
    ldrsh    r0, [r0, #0x18]          @ 020E53E8 f801d0e1
    bl       sub_020E6220             @ 020E53EC 8b0300eb
    cmp      r0, #1                   @ 020E53F0 010050e3
    ldreq    r1, [sl, #0x8c]          @ 020E53F4 8c109a05
    ldreq    r0, [r1, #0x1d4]         @ 020E53F8 d4019105
    orreq    r0, r0, #0x2000          @ 020E53FC 020a8003
    streq    r0, [r1, #0x1d4]         @ 020E5400 d4018105
    beq      loc_020E541C             @ 020E5404 0400000a
    cmp      r0, #2                   @ 020E5408 020050e3
    ldreq    r1, [sl, #0x8c]          @ 020E540C 8c109a05
    ldreq    r0, [r1, #0x1d4]         @ 020E5410 d4019105
    orreq    r0, r0, #0x4000          @ 020E5414 01098003
    streq    r0, [r1, #0x1d4]         @ 020E5418 d4018105
loc_020E541C:
    mov      r5, #1                   @ 020E541C 0150a0e3
    mov      r0, r5                   @ 020E5420 0500a0e1
    bl       sub_020E6388             @ 020E5424 d70300eb
    mov      r1, r0                   @ 020E5428 0010a0e1
    mov      r0, sl                   @ 020E542C 0a00a0e1
    mov      r2, r5                   @ 020E5430 0520a0e1
    bl       sub_020C7E50             @ 020E5434 858affeb
    mov      r0, r5                   @ 020E5438 0500a0e1
    bl       sub_020E63D0             @ 020E543C e30300eb
    sub      r1, r5, #2               @ 020E5440 021045e2
    str      r1, [sp]                 @ 020E5444 00108de5
    str      r1, [sp, #4]             @ 020E5448 04108de5
    ldr      r1, [sl, #0x20]          @ 020E544C 20109ae5
    ldr      r2, [sl, #0x24]          @ 020E5450 24209ae5
    ldr      r3, [sl, #0x28]          @ 020E5454 28309ae5
    lsl      r1, r1, #0x10            @ 020E5458 0118a0e1
    lsl      r2, r2, #0x10            @ 020E545C 0228a0e1
    lsl      r3, r3, #0x10            @ 020E5460 0338a0e1
    asr      r1, r1, #0x10            @ 020E5464 4118a0e1
    asr      r2, r2, #0x10            @ 020E5468 4228a0e1
    asr      r3, r3, #0x10            @ 020E546C 4338a0e1
    bl       sub_020B802C             @ 020E5470 ed4affeb
    mov      r0, #3                   @ 020E5474 0300a0e3
    bl       resource_ref_acquire     @ 020E5478 2b8efeeb
    mov      r5, #0                   @ 020E547C 0050a0e3
    mov      r0, r5                   @ 020E5480 0500a0e1
    bl       resource_ref_acquire     @ 020E5484 288efeeb

@ ======================================================================
@ sub_020E5488  [arm]  addr=0x020E5488 size=0x110  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020E63C0, sub_020B8320, sub_020892D0, sub_020E5488, sub_020C6B4C, thunk_020E639C, sub_020C6D20, format_020C80DC ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E5488:
    .arm
    mov      r0, r5                   @ 020E5488 0500a0e1
    bl       thunk_020E63C0           @ 020E548C cb0300eb
    ldr      r2, [sl, #0x28]          @ 020E5490 28209ae5
    mov      r1, r0                   @ 020E5494 0010a0e1
    lsl      r0, r2, #0x10            @ 020E5498 0208a0e1
    asr      r0, r0, #0x10            @ 020E549C 4008a0e1
    str      r0, [sp]                 @ 020E54A0 00008de5
    ldr      r0, [sl, #0x24]          @ 020E54A4 24009ae5
    ldr      r2, [sl, #0x20]          @ 020E54A8 20209ae5
    sub      r0, r0, #1               @ 020E54AC 010040e2
    lsl      r2, r2, #0x10            @ 020E54B0 0228a0e1
    lsl      r3, r0, #0x10            @ 020E54B4 0038a0e1
    ldr      r6, [sl, #0x8c]          @ 020E54B8 8c609ae5
    asr      r2, r2, #0x10            @ 020E54BC 4228a0e1
    ldr      r0, [r6, r5, lsl #2]     @ 020E54C0 050196e7
    asr      r3, r3, #0x10            @ 020E54C4 4338a0e1
    bl       sub_020B8320             @ 020E54C8 944bffeb
    ldr      r0, [sl, #0x8c]          @ 020E54CC 8c009ae5
    ldr      r0, [r0, r5, lsl #2]     @ 020E54D0 050190e7
    bl       sub_020892D0             @ 020E54D4 7d8ffeeb
    add      r0, r5, #1               @ 020E54D8 010085e2
    lsl      r0, r0, #0x10            @ 020E54DC 0008a0e1
    asr      r5, r0, #0x10            @ 020E54E0 4058a0e1
    cmp      r5, #2                   @ 020E54E4 020055e3
    blt      sub_020E5488             @ 020E54E8 e6ffffba
    mov      r0, sl                   @ 020E54EC 0a00a0e1
    mov      r1, #0                   @ 020E54F0 0010a0e3
    bl       sub_020C6B4C             @ 020E54F4 9485ffeb
    mov      r5, #4                   @ 020E54F8 0450a0e3
    mov      r0, r5                   @ 020E54FC 0500a0e1
    bl       thunk_020E639C           @ 020E5500 a50300eb
    mov      r1, r0                   @ 020E5504 0010a0e1
    mov      r0, sl                   @ 020E5508 0a00a0e1
    mov      r2, r5                   @ 020E550C 0520a0e1
    bl       sub_020C6D20             @ 020E5510 0286ffeb
    mov      r5, #1                   @ 020E5514 0150a0e3
    mov      r0, sl                   @ 020E5518 0a00a0e1
    mov      r1, r5                   @ 020E551C 0510a0e1
    bl       format_020C80DC          @ 020E5520 ed8affeb
    ldr      r0, [sl, #0x8c]          @ 020E5524 8c009ae5
    add      r0, r0, #0x200           @ 020E5528 020c80e2
    ldrsh    r0, [r0, #0x18]          @ 020E552C f801d0e1
    bl       sub_020E6204             @ 020E5530 330300eb
    sub      r1, r5, #2               @ 020E5534 021045e2
    cmp      r0, r1                   @ 020E5538 010050e1
    ldreq    r1, [sl, #0x8c]          @ 020E553C 8c109a05
    ldreq    r0, [r1, #0x1d4]         @ 020E5540 d4019105
    orreq    r0, r0, #2               @ 020E5544 02008003
    streq    r0, [r1, #0x1d4]         @ 020E5548 d4018105
    ldr      r0, [sl, #0x8c]          @ 020E554C 8c009ae5
    add      r0, r0, #0x200           @ 020E5550 020c80e2
    strh     r4, [r0, #0x1c]          @ 020E5554 bc41c0e1
    ldr      r0, [sl, #0x8c]          @ 020E5558 8c009ae5
    ldr      r0, [r0, #0x1d4]         @ 020E555C d40190e5
    tst      r0, #2                   @ 020E5560 020010e3
    bne      loc_020E5570             @ 020E5564 0100001a
    tst      r0, #0x4000              @ 020E5568 010910e3
    beq      loc_020E558C             @ 020E556C 0600000a
loc_020E5570:
    mov      r0, sl                   @ 020E5570 0a00a0e1
    mov      r1, #4                   @ 020E5574 0410a0e3
    mov      r2, #7                   @ 020E5578 0720a0e3
    bl       sub_020C83D8             @ 020E557C 958bffeb
    ldr      r1, [sl, #0x8c]          @ 020E5580 8c109ae5
    add      r1, r1, #0x200           @ 020E5584 021c81e2
    strh     r0, [r1, #0x1c]          @ 020E5588 bc01c1e1
loc_020E558C:
    mov      r5, #0                   @ 020E558C 0050a0e3
    mov      sb, r5                   @ 020E5590 0590a0e1
    mvn      fp, #0                   @ 020E5594 00b0e0e3

@ ======================================================================
@ sub_020E5598  [arm]  addr=0x020E5598 size=0x11C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E63AC, sub_020C8144, thunk_020B8344, sub_0208927C, sub_020892A4, sub_020E5598, sub_020E5754
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E5598:
    .arm
    lsl      r0, sb, #1               @ 020E5598 8900a0e1
    bl       sub_020E63AC             @ 020E559C 820300eb
    mov      r2, r0                   @ 020E55A0 0020a0e1
    mov      r0, sl                   @ 020E55A4 0a00a0e1
    mov      r1, #1                   @ 020E55A8 0110a0e3
    bl       sub_020C8144             @ 020E55AC e48affeb
    mov      r7, r0                   @ 020E55B0 0070a0e1
    mov      r8, r4                   @ 020E55B4 0480a0e1
    cmp      sb, #1                   @ 020E55B8 010059e3
    bne      loc_020E55D0             @ 020E55BC 0300001a
    ldr      r0, [sl, #0x8c]          @ 020E55C0 8c009ae5
    ldr      r0, [r0, #0x1d4]         @ 020E55C4 d40190e5
    tst      r0, #2                   @ 020E55C8 020010e3
    movne    r8, #1                   @ 020E55CC 0180a013
loc_020E55D0:
    cmp      sb, #2                   @ 020E55D0 020059e3
    bne      loc_020E55E8             @ 020E55D4 0300001a
    ldr      r0, [sl, #0x8c]          @ 020E55D8 8c009ae5
    ldr      r0, [r0, #0x1d4]         @ 020E55DC d40190e5
    tst      r0, #0x4000              @ 020E55E0 010910e3
    movne    r8, #1                   @ 020E55E4 0180a013
loc_020E55E8:
    cmp      sb, #2                   @ 020E55E8 020059e3
    bne      loc_020E5600             @ 020E55EC 0300001a
    ldr      r0, [sl, #0x8c]          @ 020E55F0 8c009ae5
    ldr      r0, [r0, #0x1d4]         @ 020E55F4 d40190e5
    tst      r0, #0x2000              @ 020E55F8 020a10e3
    bne      loc_020E566C             @ 020E55FC 1a00001a
loc_020E5600:
    cmp      r8, #1                   @ 020E5600 010058e3
    bne      loc_020E561C             @ 020E5604 0400001a
    ldr      r2, [sl, #0x8c]          @ 020E5608 8c209ae5
    add      r0, r2, #0x200           @ 020E560C 020c82e2
    ldrsh    r1, [r0, #0x1c]          @ 020E5610 fc11d0e1
    ldr      r0, [r2, #4]             @ 020E5614 040092e5
    bl       thunk_020B8344           @ 020E5618 494bffeb
loc_020E561C:
    ldr      r0, [sl, #0x8c]          @ 020E561C 8c009ae5
    mov      r1, r4                   @ 020E5620 0410a0e1
    ldr      r6, [r0, #4]             @ 020E5624 046090e5
    mov      r3, r4                   @ 020E5628 0430a0e1
    str      fp, [sp]                 @ 020E562C 00b08de5
    str      r7, [sp, #4]             @ 020E5630 04708de5
    mov      r0, r6                   @ 020E5634 0600a0e1
    lsl      r2, r5, #4               @ 020E5638 0522a0e1
    bl       sub_0208927C             @ 020E563C 0e8ffeeb
    mov      r0, r6                   @ 020E5640 0600a0e1
    bl       sub_020892A4             @ 020E5644 168ffeeb
    cmp      r8, #1                   @ 020E5648 010058e3
    bne      loc_020E5660             @ 020E564C 0300001a
    ldr      r0, [sl, #0x8c]          @ 020E5650 8c009ae5
    mov      r1, #3                   @ 020E5654 0310a0e3
    ldr      r0, [r0, #4]             @ 020E5658 040090e5
    bl       thunk_020B8344           @ 020E565C 384bffeb
loc_020E5660:
    add      r0, r5, #1               @ 020E5660 010085e2
    lsl      r0, r0, #0x10            @ 020E5664 0008a0e1
    asr      r5, r0, #0x10            @ 020E5668 4058a0e1
loc_020E566C:
    add      r0, sb, #1               @ 020E566C 010089e2
    lsl      r0, r0, #0x10            @ 020E5670 0008a0e1
    asr      sb, r0, #0x10            @ 020E5674 4098a0e1
    cmp      sb, #4                   @ 020E5678 040059e3
    blt      sub_020E5598             @ 020E567C c5ffffba
    ldr      r1, [sl, #0x8c]          @ 020E5680 8c109ae5
    ldr      r0, [r1, #0x1d4]         @ 020E5684 d40191e5
    tst      r0, #0x2000              @ 020E5688 020a10e3
    beq      loc_020E56A4             @ 020E568C 0400000a
    add      r0, r1, #0x100           @ 020E5690 010c81e2
    ldrsh    r1, [r0, #0xea]          @ 020E5694 fa1ed0e1
    cmp      r1, #3                   @ 020E5698 030051e3
    moveq    r1, #2                   @ 020E569C 0210a003
    strheq   r1, [r0, #0xea]          @ 020E56A0 ba1ec001
loc_020E56A4:
    mov      r0, sl                   @ 020E56A4 0a00a0e1
    bl       sub_020E5754             @ 020E56A8 290000eb
    add      sp, sp, #8               @ 020E56AC 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020E56B0 f88fbde8

@ ======================================================================
@ sub_020E56B4  [arm]  addr=0x020E56B4 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020E588C, sub_020E5DA8, sub_020E6260
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E56B4:
    .arm
    push     {r4, lr}                 @ 020E56B4 10402de9
    bl       task_get_current         @ 020E56B8 a04efeeb
    mov      r4, r0                   @ 020E56BC 0040a0e1
    ldr      r1, [r4, #0x8c]          @ 020E56C0 8c1094e5
    ldr      r1, [r1, #0x1d4]         @ 020E56C4 d41191e5
    tst      r1, #0x2000              @ 020E56C8 020a11e3
    bne      loc_020E56D8             @ 020E56CC 0100001a
    bl       sub_020E588C             @ 020E56D0 6d0000eb
    b        loc_020E56DC             @ 020E56D4 000000ea
loc_020E56D8:
    bl       sub_020E5DA8             @ 020E56D8 b20100eb
loc_020E56DC:
    mov      r0, r4                   @ 020E56DC 0400a0e1
    bl       sub_020E6260             @ 020E56E0 de0200eb
    pop      {r4, pc}                 @ 020E56E4 1080bde8

@ ======================================================================
@ sub_020E56E8  [arm]  addr=0x020E56E8 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E56E8:
    .arm
    push     {r3, r4, r5, lr}         @ 020E56E8 38402de9
    bl       task_get_current         @ 020E56EC 934efeeb
    mov      r5, r0                   @ 020E56F0 0050a0e1
    mov      r4, #0                   @ 020E56F4 0040a0e3

@ ======================================================================
@ sub_020E56F8  [arm]  addr=0x020E56F8 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020E56F8, resource_ref_release, sub_020C6B4C, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E56F8:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020E56F8 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020E56FC 040190e7
    bl       sub_020B8308             @ 020E5700 004bffeb
    add      r0, r4, #1               @ 020E5704 010084e2
    lsl      r0, r0, #0x10            @ 020E5708 0008a0e1
    asr      r4, r0, #0x10            @ 020E570C 4048a0e1
    cmp      r4, #2                   @ 020E5710 020054e3
    blt      sub_020E56F8             @ 020E5714 f7ffffba
    mov      r0, #3                   @ 020E5718 0300a0e3
    bl       resource_ref_release     @ 020E571C a08dfeeb
    mov      r0, #0                   @ 020E5720 0000a0e3
    bl       resource_ref_release     @ 020E5724 9e8dfeeb
    mov      r4, #1                   @ 020E5728 0140a0e3
    mov      r0, r5                   @ 020E572C 0500a0e1
    mov      r1, r4                   @ 020E5730 0410a0e1
    bl       sub_020C6B4C             @ 020E5734 0485ffeb
    mov      r0, r5                   @ 020E5738 0500a0e1
    mov      r1, r4                   @ 020E573C 0410a0e1
    bl       sub_020C7EFC             @ 020E5740 ed89ffeb
    mov      r0, r5                   @ 020E5744 0500a0e1
    mov      r1, r4                   @ 020E5748 0410a0e1
    bl       sub_020C812C             @ 020E574C 768affeb
    pop      {r3, r4, r5, pc}         @ 020E5750 3880bde8

@ ======================================================================
@ sub_020E5754  [arm]  addr=0x020E5754 size=0x138  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info, sub_02106474, sub_0208927C, sub_020892A4, obj_destroy, thunk_020E639C, sub_020B806C, obj_flags_clear ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E5754:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020E5754 f8412de9
    sub      sp, sp, #0x14            @ 020E5758 14d04de2
    mov      r6, r0                   @ 020E575C 0060a0e1
    ldr      r0, [r6, #0x8c]          @ 020E5760 8c0096e5
    mvn      r7, #0                   @ 020E5764 0070e0e3
    add      r0, r0, #0x200           @ 020E5768 020c80e2
    ldrsh    r5, [r0, #0x18]          @ 020E576C f851d0e1
    cmp      r5, r7                   @ 020E5770 070055e1
    addeq    sp, sp, #0x14            @ 020E5774 14d08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020E5778 f881bd08
    mov      r0, r5                   @ 020E577C 0500a0e1
    bl       species_get_info         @ 020E5780 141cffeb
    movs     r4, r0                   @ 020E5784 0040b0e1
    addeq    sp, sp, #0x14            @ 020E5788 14d08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020E578C f881bd08
    ldr      r0, [r4, #4]             @ 020E5790 040094e5
    ldrsh    r0, [r0, #0xe]           @ 020E5794 fe00d0e1
    bl       sub_02106474             @ 020E5798 358300eb
    ldr      r2, [r6, #0x8c]          @ 020E579C 8c2096e5
    mov      r1, #0                   @ 020E57A0 0010a0e3
    ldr      r8, [r2]                 @ 020E57A4 008092e5
    mov      r2, r1                   @ 020E57A8 0120a0e1
    str      r7, [sp]                 @ 020E57AC 00708de5
    str      r0, [sp, #4]             @ 020E57B0 04008de5
    mov      r0, r8                   @ 020E57B4 0800a0e1
    mov      r3, r1                   @ 020E57B8 0130a0e1
    bl       sub_0208927C             @ 020E57BC ae8efeeb
    mov      r0, r8                   @ 020E57C0 0800a0e1
    bl       sub_020892A4             @ 020E57C4 b68efeeb
    ldr      r0, [r4, #4]             @ 020E57C8 040094e5
    ldrsh    r0, [r0, #6]             @ 020E57CC f600d0e1
    cmp      r0, r7                   @ 020E57D0 070050e1
    addeq    sp, sp, #0x14            @ 020E57D4 14d08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020E57D8 f881bd08
    ldr      r0, [r6, #0x8c]          @ 020E57DC 8c0096e5
    ldr      r0, [r0, #0x34]          @ 020E57E0 340090e5
    bl       obj_destroy              @ 020E57E4 6e7dfeeb
    mov      r0, #7                   @ 020E57E8 0700a0e3
    bl       thunk_020E639C           @ 020E57EC ea0200eb
    ldr      r3, [r4, #4]             @ 020E57F0 043094e5
    ldr      r1, [r6, #0x20]          @ 020E57F4 201096e5
    ldr      r2, [r6, #0x30]          @ 020E57F8 302096e5
    lsl      r1, r1, #0x10            @ 020E57FC 0118a0e1
    lsl      r2, r2, #0x10            @ 020E5800 0228a0e1
    ldrsh    r3, [r3, #6]             @ 020E5804 f630d3e1
    asr      r1, r1, #0x10            @ 020E5808 4118a0e1
    asr      r2, r2, #0x10            @ 020E580C 4228a0e1
    bl       sub_020B806C             @ 020E5810 154affeb
    ldr      r2, [r6, #0x8c]          @ 020E5814 8c2096e5
    mov      r1, #2                   @ 020E5818 0210a0e3
    str      r0, [r2, #0x34]          @ 020E581C 340082e5
    ldr      r0, [r6, #0x8c]          @ 020E5820 8c0096e5
    ldr      r0, [r0, #0x34]          @ 020E5824 340090e5
    bl       obj_flags_clear          @ 020E5828 1f7efeeb
    add      r1, sp, #0x10            @ 020E582C 10108de2
    mov      r0, r5                   @ 020E5830 0500a0e1
    bl       sub_020C8590             @ 020E5834 558bffeb
    cmp      r0, #0                   @ 020E5838 000050e3
    addne    sp, sp, #0x14            @ 020E583C 14d08d12
    popne    {r3, r4, r5, r6, r7, r8, pc} @ 020E5840 f881bd18
    ldr      r0, [r6, #0x8c]          @ 020E5844 8c0096e5
    add      r1, sp, #8               @ 020E5848 08108de2
    ldr      r0, [r0, #0x34]          @ 020E584C 340090e5
    add      r2, sp, #0xc             @ 020E5850 0c208de2
    bl       sub_02084E94             @ 020E5854 8e7dfeeb
    ldrsh    r1, [sp, #0x10]          @ 020E5858 f011dde1
    ldr      r3, [sp, #8]             @ 020E585C 08309de5
    ldrsh    r0, [sp, #0x12]          @ 020E5860 f201dde1
    ldr      r2, [sp, #0xc]           @ 020E5864 0c209de5
    add      r1, r3, r1               @ 020E5868 011083e0
    add      r2, r2, r0               @ 020E586C 002082e0
    str      r1, [sp, #8]             @ 020E5870 08108de5
    str      r2, [sp, #0xc]           @ 020E5874 0c208de5
    ldr      r0, [r6, #0x8c]          @ 020E5878 8c0096e5
    ldr      r0, [r0, #0x34]          @ 020E587C 340090e5
    bl       obj_set_position         @ 020E5880 777dfeeb
    add      sp, sp, #0x14            @ 020E5884 14d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020E5888 f881bde8

@ ======================================================================
@ sub_020E588C  [arm]  addr=0x020E588C size=0x118  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, thunk_0207A3F0, thunk_020E63E4, sub_020B8B0C, sub_020E59A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E588C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020E588C f8472de9
    sub      sp, sp, #0x14            @ 020E5890 14d04de2
    mov      r5, r0                   @ 020E5894 0050a0e1
    ldr      r1, [r5, #0x8c]          @ 020E5898 8c1095e5
    mov      r7, #1                   @ 020E589C 0170a0e3
    ldr      r0, [r1, #0x1d4]         @ 020E58A0 d40191e5
    mov      sb, #0                   @ 020E58A4 0090a0e3
    tst      r0, #0x10000000          @ 020E58A8 010210e3
    addne    sp, sp, #0x14            @ 020E58AC 14d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020E58B0 f887bd18
    add      r0, r1, #0x100           @ 020E58B4 010c81e2
    ldrsh    r4, [r0, #0xea]          @ 020E58B8 fa4ed0e1
    bl       thunk_0207A3C0           @ 020E58BC bf52feeb
    mov      sl, r0                   @ 020E58C0 00a0a0e1
    bl       thunk_0207A3F0           @ 020E58C4 c952feeb
    mov      r8, r0                   @ 020E58C8 0080a0e1
    mov      r0, sb                   @ 020E58CC 0900a0e1
    bl       thunk_020E63E4           @ 020E58D0 c30200eb
    mov      r6, #5                   @ 020E58D4 0560a0e3
    mov      r1, r0                   @ 020E58D8 0010a0e1
    mov      r0, sb                   @ 020E58DC 0900a0e1
    mov      r2, r6                   @ 020E58E0 0620a0e1
    bl       sub_020B8B0C             @ 020E58E4 884cffeb
    mov      r0, sb                   @ 020E58E8 0900a0e1
    bl       thunk_020E63E4           @ 020E58EC bc0200eb
    mov      r1, r0                   @ 020E58F0 0010a0e1
    mov      r2, r6                   @ 020E58F4 0620a0e1
    mov      r0, r7                   @ 020E58F8 0700a0e1
    bl       sub_020B8B0C             @ 020E58FC 824cffeb
    tst      r8, #0x40                @ 020E5900 400018e3
    beq      loc_020E5934             @ 020E5904 0a00000a
    ldr      r1, [r5, #0x8c]          @ 020E5908 8c1095e5
    add      r1, r1, #0x100           @ 020E590C 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020E5910 fa2ed1e1
    sub      r2, r2, #1               @ 020E5914 012042e2
    strh     r2, [r1, #0xea]          @ 020E5918 ba2ec1e1
    ldr      r1, [r5, #0x8c]          @ 020E591C 8c1095e5
    add      r1, r1, #0x100           @ 020E5920 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020E5924 fa2ed1e1
    cmp      r2, #0                   @ 020E5928 000052e3
    strhle   sb, [r1, #0xea]          @ 020E592C ba9ec1d1
    b        loc_020E5968             @ 020E5930 0c0000ea
loc_020E5934:
    tst      r8, #0x80                @ 020E5934 800018e3
    mov      r2, #3                   @ 020E5938 0320a0e3
    beq      loc_020E5968             @ 020E593C 0900000a
    ldr      r1, [r5, #0x8c]          @ 020E5940 8c1095e5
    add      r1, r1, #0x100           @ 020E5944 011c81e2
    ldrsh    r3, [r1, #0xea]          @ 020E5948 fa3ed1e1
    add      r3, r3, #1               @ 020E594C 013083e2
    strh     r3, [r1, #0xea]          @ 020E5950 ba3ec1e1
    ldr      r1, [r5, #0x8c]          @ 020E5954 8c1095e5
    add      r1, r1, #0x100           @ 020E5958 011c81e2
    ldrsh    r3, [r1, #0xea]          @ 020E595C fa3ed1e1
    cmp      r3, #3                   @ 020E5960 030053e3
    strhge   r2, [r1, #0xea]          @ 020E5964 ba2ec1a1
loc_020E5968:
    mov      r8, #0                   @ 020E5968 0080a0e3
    cmp      r0, #0                   @ 020E596C 000050e3
    mov      r6, #3                   @ 020E5970 0360a0e3
    mov      r1, r8                   @ 020E5974 0810a0e1
    blt      sub_020E59A4             @ 020E5978 090000ba
    cmp      r0, #3                   @ 020E597C 030050e3
    bgt      sub_020E59A4             @ 020E5980 070000ca
    ldr      r2, [r5, #0x8c]          @ 020E5984 8c2095e5
    add      r2, r2, #0x100           @ 020E5988 012c82e2
    strh     r0, [r2, #0xea]          @ 020E598C ba0ec2e1
    ldr      r2, [r5, #0x8c]          @ 020E5990 8c2095e5
    add      r2, r2, #0x100           @ 020E5994 012c82e2
    ldrsh    r2, [r2, #0xea]          @ 020E5998 fa2ed2e1
    cmp      r4, r2                   @ 020E599C 020054e1
    moveq    r1, #1                   @ 020E59A0 0110a003

@ ======================================================================
@ sub_020E59A4  [arm]  addr=0x020E59A4 size=0x404  category=unknown
@   - Contains a loop
@   - Calls: sub_020E62F8, sub_020C8314, sub_020BBA54, sub_0208C1D4, sub_020B8F60, sub_020C8844, sub_020C7F3C, sub_020C832C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E59A4:
    .arm
    tst      sl, #1                   @ 020E59A4 01001ae3
    bne      loc_020E59B4             @ 020E59A8 0100001a
    cmp      r1, #1                   @ 020E59AC 010051e3
    bne      loc_020E59BC             @ 020E59B0 0100001a
loc_020E59B4:
    mov      sb, #2                   @ 020E59B4 0290a0e3
    b        loc_020E59F0             @ 020E59B8 0c0000ea
loc_020E59BC:
    tst      sl, #2                   @ 020E59BC 02001ae3
    bne      loc_020E59CC             @ 020E59C0 0100001a
    cmp      r0, #4                   @ 020E59C4 040050e3
    bne      loc_020E59D4             @ 020E59C8 0100001a
loc_020E59CC:
    mov      sb, #1                   @ 020E59CC 0190a0e3
    b        loc_020E59F0             @ 020E59D0 060000ea
loc_020E59D4:
    tst      sl, #0x800               @ 020E59D4 020b1ae3
    movne    sb, #3                   @ 020E59D8 0390a013
    bne      loc_020E59F0             @ 020E59DC 0300001a
    mov      r0, r5                   @ 020E59E0 0500a0e1
    bl       sub_020E62F8             @ 020E59E4 430200eb
    cmp      r0, #1                   @ 020E59E8 010050e3
    moveq    sb, #3                   @ 020E59EC 0390a003
loc_020E59F0:
    cmp      sb, #0                   @ 020E59F0 000059e3
    beq      loc_020E5C88             @ 020E59F4 a300000a
    cmp      sb, #2                   @ 020E59F8 020059e3
    bne      loc_020E5C00             @ 020E59FC 7f00001a
    ldr      r3, [r5, #0x8c]          @ 020E5A00 8c3095e5
    add      r0, r3, #0x100           @ 020E5A04 010c83e2
    ldrsh    r2, [r0, #0xea]          @ 020E5A08 fa2ed0e1
    cmp      r2, #0                   @ 020E5A0C 000052e3
    bne      loc_020E5AA8             @ 020E5A10 2400001a
    add      r0, r3, #0x200           @ 020E5A14 020c83e2
    ldrsh    r0, [r0, #0x1a]          @ 020E5A18 fa01d0e1
    cmp      r0, r2                   @ 020E5A1C 020050e1
    beq      loc_020E5A9C             @ 020E5A20 1d00000a
    ldr      r0, [r3, #0x1d4]         @ 020E5A24 d40193e5
    tst      r0, #0x800               @ 020E5A28 020b10e3
    beq      loc_020E5A5C             @ 020E5A2C 0a00000a
    bl       sub_020C8314             @ 020E5A30 378affeb
    ldr      r0, [r5, #0x8c]          @ 020E5A34 8c0095e5
    mov      r1, #0x3b                @ 020E5A38 3b10a0e3
    str      r1, [r0, #0x1d8]         @ 020E5A3C d81180e5
    ldr      r0, [r5, #0x4c]          @ 020E5A40 4c0095e5
    strh     r8, [r0]                 @ 020E5A44 b080c0e1
    ldr      r1, [r5, #0x40]          @ 020E5A48 401095e5
    ldrh     r0, [r1]                 @ 020E5A4C b000d1e1
    orr      r0, r0, #0x80            @ 020E5A50 800080e3
    strh     r0, [r1]                 @ 020E5A54 b000c1e1
    b        loc_020E5A90             @ 020E5A58 0c0000ea
loc_020E5A5C:
    mov      r1, #0xc                 @ 020E5A5C 0c10a0e3
    add      r0, sp, #4               @ 020E5A60 04008de2
    strh     r8, [sp, #0xc]           @ 020E5A64 bc80cde1
    str      r1, [sp, #4]             @ 020E5A68 04108de5
    sub      r7, sp, #0xc             @ 020E5A6C 0c704de2
    ldm      r0, {r0, r1, r2, r3}     @ 020E5A70 0f0090e8
    stm      r7, {r0, r1, r2, r3}     @ 020E5A74 0f0087e8
    ldr      r0, [r5, #0x1c]          @ 020E5A78 1c0095e5
    ldm      r7, {r1, r2, r3}         @ 020E5A7C 0e0097e8
    rsb      r0, r0, #1               @ 020E5A80 010060e2
    lsl      r0, r0, #0x10            @ 020E5A84 0008a0e1
    asr      r0, r0, #0x10            @ 020E5A88 4008a0e1
    bl       sub_020BBA54             @ 020E5A8C f057ffeb
loc_020E5A90:
    ldr      r0, [r5, #0x8c]          @ 020E5A90 8c0095e5
    add      r0, r0, #0x200           @ 020E5A94 020c80e2
    strh     r8, [r0, #0x1a]          @ 020E5A98 ba81c0e1
loc_020E5A9C:
    mov      r0, #1                   @ 020E5A9C 0100a0e3
loc_020E5AA0:
    bl       sub_0208C1D4             @ 020E5AA0 cb99feeb
    b        loc_020E5C88             @ 020E5AA4 770000ea
loc_020E5AA8:
    cmp      r2, #1                   @ 020E5AA8 010052e3
    bne      loc_020E5B50             @ 020E5AAC 2700001a
    ldr      r1, [r3, #0x1d4]         @ 020E5AB0 d41193e5
    tst      r1, #2                   @ 020E5AB4 020011e3
    bne      loc_020E5B44             @ 020E5AB8 2100001a
    add      r0, r3, #0x200           @ 020E5ABC 020c83e2
    ldrsh    r0, [r0, #0x1a]          @ 020E5AC0 fa01d0e1
    cmp      r0, r2                   @ 020E5AC4 020050e1
    beq      loc_020E5B40             @ 020E5AC8 1c00000a
    tst      r1, #0x800               @ 020E5ACC 020b11e3
    beq      loc_020E5B00             @ 020E5AD0 0a00000a
    bl       sub_020C8314             @ 020E5AD4 0e8affeb
    ldr      r0, [r5, #0x8c]          @ 020E5AD8 8c0095e5
    mov      r1, #0x3b                @ 020E5ADC 3b10a0e3
    str      r1, [r0, #0x1d8]         @ 020E5AE0 d81180e5
    ldr      r0, [r5, #0x4c]          @ 020E5AE4 4c0095e5
    strh     r7, [r0]                 @ 020E5AE8 b070c0e1
    ldr      r1, [r5, #0x40]          @ 020E5AEC 401095e5
    ldrh     r0, [r1]                 @ 020E5AF0 b000d1e1
    orr      r0, r0, #0x80            @ 020E5AF4 800080e3
    strh     r0, [r1]                 @ 020E5AF8 b000c1e1
    b        loc_020E5B34             @ 020E5AFC 0c0000ea
loc_020E5B00:
    mov      r1, #0xc                 @ 020E5B00 0c10a0e3
    add      r0, sp, #4               @ 020E5B04 04008de2
    strh     r7, [sp, #0xc]           @ 020E5B08 bc70cde1
    str      r1, [sp, #4]             @ 020E5B0C 04108de5
    sub      r8, sp, #0xc             @ 020E5B10 0c804de2
    ldm      r0, {r0, r1, r2, r3}     @ 020E5B14 0f0090e8
    stm      r8, {r0, r1, r2, r3}     @ 020E5B18 0f0088e8
    ldr      r0, [r5, #0x1c]          @ 020E5B1C 1c0095e5
    ldm      r8, {r1, r2, r3}         @ 020E5B20 0e0098e8
    rsb      r0, r0, #1               @ 020E5B24 010060e2
    lsl      r0, r0, #0x10            @ 020E5B28 0008a0e1
    asr      r0, r0, #0x10            @ 020E5B2C 4008a0e1
    bl       sub_020BBA54             @ 020E5B30 c757ffeb
loc_020E5B34:
    ldr      r0, [r5, #0x8c]          @ 020E5B34 8c0095e5
    add      r0, r0, #0x200           @ 020E5B38 020c80e2
    strh     r7, [r0, #0x1a]          @ 020E5B3C ba71c0e1
loc_020E5B40:
    b        loc_020E5A9C             @ 020E5B40 d5ffffea
loc_020E5B44:
    mov      r0, #3                   @ 020E5B44 0300a0e3
    bl       sub_020B8F60             @ 020E5B48 044dffeb
    b        loc_020E5C88             @ 020E5B4C 4d0000ea
loc_020E5B50:
    cmp      r2, #2                   @ 020E5B50 020052e3
    bne      loc_020E5BB8             @ 020E5B54 1700001a
    add      r0, r3, #0x200           @ 020E5B58 020c83e2
    ldrsh    r0, [r0, #0x18]          @ 020E5B5C f801d0e1
    bl       sub_020C8844             @ 020E5B60 378bffeb
    cmn      r0, #1                   @ 020E5B64 010070e3
    beq      loc_020E5BB4             @ 020E5B68 1100000a
    ldr      r0, [r5, #0x8c]          @ 020E5B6C 8c0095e5
    ldr      r0, [r0, #0x1d4]         @ 020E5B70 d40190e5
    tst      r0, #0x4000              @ 020E5B74 010910e3
    bne      loc_020E5BB4             @ 020E5B78 0d00001a
    tst      r0, #0x800               @ 020E5B7C 020b10e3
    bne      loc_020E5BB0             @ 020E5B80 0a00001a
    bl       sub_020C8314             @ 020E5B84 e289ffeb
    ldr      r0, [r5, #0x8c]          @ 020E5B88 8c0095e5
    mov      r1, #0x45                @ 020E5B8C 4510a0e3
    str      r1, [r0, #0x1d8]         @ 020E5B90 d81180e5
    ldr      r0, [r5, #0x4c]          @ 020E5B94 4c0095e5
    mov      r1, #2                   @ 020E5B98 0210a0e3
    strh     r1, [r0]                 @ 020E5B9C b010c0e1
    ldr      r1, [r5, #0x40]          @ 020E5BA0 401095e5
    ldrh     r0, [r1]                 @ 020E5BA4 b000d1e1
    orr      r0, r0, #0x80            @ 020E5BA8 800080e3
    strh     r0, [r1]                 @ 020E5BAC b000c1e1
loc_020E5BB0:
    b        loc_020E5A9C             @ 020E5BB0 b9ffffea
loc_020E5BB4:
    b        loc_020E5B44             @ 020E5BB4 e2ffffea
loc_020E5BB8:
    cmp      r2, #3                   @ 020E5BB8 030052e3
    bne      loc_020E5C88             @ 020E5BBC 3100001a
    bl       sub_020C8314             @ 020E5BC0 d389ffeb
    ldr      r0, [r5, #0x8c]          @ 020E5BC4 8c0095e5
    mov      r1, #5                   @ 020E5BC8 0510a0e3
    str      r1, [r0, #0x1d8]         @ 020E5BCC d81180e5
    ldr      r0, [r5, #0x1c]          @ 020E5BD0 1c0095e5
    mov      r1, #0                   @ 020E5BD4 0010a0e3
    lsl      r0, r0, #0x10            @ 020E5BD8 0008a0e1
    asr      r0, r0, #0x10            @ 020E5BDC 4008a0e1
    bl       sub_020C7F3C             @ 020E5BE0 d588ffeb
    ldr      r0, [r5, #0x1c]          @ 020E5BE4 1c0095e5
    mov      r1, r7                   @ 020E5BE8 0710a0e1
    lsl      r0, r0, #0x10            @ 020E5BEC 0008a0e1
    asr      r0, r0, #0x10            @ 020E5BF0 4008a0e1
    bl       sub_020C7F3C             @ 020E5BF4 d088ffeb
    mov      r0, r7                   @ 020E5BF8 0700a0e1
    b        loc_020E5AA0             @ 020E5BFC a7ffffea
loc_020E5C00:
    cmp      sb, #1                   @ 020E5C00 010059e3
    bne      loc_020E5C74             @ 020E5C04 1a00001a
    ldr      r0, [r5, #0x8c]          @ 020E5C08 8c0095e5
    ldr      r0, [r0, #0x1d4]         @ 020E5C0C d40190e5
    tst      r0, #0x400               @ 020E5C10 010b10e3
    beq      loc_020E5C4C             @ 020E5C14 0c00000a
    bl       sub_020C832C             @ 020E5C18 c389ffeb
    ldr      r0, [r5, #0x8c]          @ 020E5C1C 8c0095e5
    mvn      r1, #0                   @ 020E5C20 0010e0e3
    str      r1, [r0, #0x1d8]         @ 020E5C24 d81180e5
    mov      r0, #2                   @ 020E5C28 0200a0e3
    bl       sub_0208C1D4             @ 020E5C2C 6899feeb
    ldr      r0, [r5, #0x40]          @ 020E5C30 400095e5
    ldrh     r0, [r0]                 @ 020E5C34 b000d0e1
    tst      r0, #8                   @ 020E5C38 080010e3
    bne      loc_020E5C88             @ 020E5C3C 1100001a
    mov      r0, #4                   @ 020E5C40 0400a0e3
    bl       sub_0208C0D0             @ 020E5C44 2199feeb
    b        loc_020E5C88             @ 020E5C48 0e0000ea
loc_020E5C4C:
    bl       sub_020C8314             @ 020E5C4C b089ffeb
    ldr      r0, [r5, #0x8c]          @ 020E5C50 8c0095e5
    mov      r1, #0x35                @ 020E5C54 3510a0e3
    str      r1, [r0, #0x1d8]         @ 020E5C58 d81180e5
    ldr      r2, [r5, #0x40]          @ 020E5C5C 402095e5
    mov      r0, #2                   @ 020E5C60 0200a0e3
    ldrh     r1, [r2]                 @ 020E5C64 b010d2e1
    orr      r1, r1, #0x200           @ 020E5C68 021c81e3
    strh     r1, [r2]                 @ 020E5C6C b010c2e1
    b        loc_020E5AA0             @ 020E5C70 8affffea
loc_020E5C74:
    cmp      sb, #3                   @ 020E5C74 030059e3
    ldreq    r1, [r5, #0x8c]          @ 020E5C78 8c109505
    ldreq    r0, [r1, #0x1d4]         @ 020E5C7C d4019105
    orreq    r0, r0, #4               @ 020E5C80 04008003
    streq    r0, [r1, #0x1d4]         @ 020E5C84 d4018105
loc_020E5C88:
    ldr      r2, [r5, #0x8c]          @ 020E5C88 8c2095e5
    add      r0, r2, #0x100           @ 020E5C8C 010c82e2
    ldrsh    r1, [r0, #0xea]          @ 020E5C90 fa1ed0e1
    cmp      r4, r1                   @ 020E5C94 010054e1
    bne      loc_020E5CA8             @ 020E5C98 0200001a
    ldr      r0, [r2, #0x1d4]         @ 020E5C9C d40192e5
    tst      r0, #1                   @ 020E5CA0 010010e3
    beq      loc_020E5CE4             @ 020E5CA4 0e00000a
loc_020E5CA8:
    lsl      r1, r1, #4               @ 020E5CA8 0112a0e1
    ldr      r0, [r2, #0x2c]          @ 020E5CAC 2c0092e5
    add      r2, r1, #0x48            @ 020E5CB0 482081e2
    mov      r1, #0x10                @ 020E5CB4 1010a0e3
    bl       obj_set_position         @ 020E5CB8 697cfeeb
    ldr      r0, [r5, #0x8c]          @ 020E5CBC 8c0095e5
    ldr      r0, [r0, #0x1d4]         @ 020E5CC0 d40190e5
    tst      r0, #1                   @ 020E5CC4 010010e3
    bne      loc_020E5CD4             @ 020E5CC8 0100001a
    mov      r0, #0                   @ 020E5CCC 0000a0e3
    bl       sub_0208C1D4             @ 020E5CD0 3f99feeb
loc_020E5CD4:
    ldr      r1, [r5, #0x8c]          @ 020E5CD4 8c1095e5
    ldr      r0, [r1, #0x1d4]         @ 020E5CD8 d40191e5
    bic      r0, r0, #1               @ 020E5CDC 0100c0e3
    str      r0, [r1, #0x1d4]         @ 020E5CE0 d40181e5
loc_020E5CE4:
    ldr      r1, [r5, #0x8c]          @ 020E5CE4 8c1095e5
    ldr      r0, [r1, #0x1d4]         @ 020E5CE8 d40191e5
    tst      r0, #0x800               @ 020E5CEC 020b10e3
    beq      loc_020E5D40             @ 020E5CF0 1200000a
    tst      r0, #0x1000              @ 020E5CF4 010a10e3
    bne      loc_020E5D40             @ 020E5CF8 1000001a
    add      r0, r1, #0x200           @ 020E5CFC 020c81e2
    ldrsh    r0, [r0, #0x18]          @ 020E5D00 f801d0e1
    str      r6, [sp, #4]             @ 020E5D04 04608de5
    bl       sub_020C8844             @ 020E5D08 cd8affeb
    add      r1, sp, #4               @ 020E5D0C 04108de2
    strh     r0, [sp, #0xc]           @ 020E5D10 bc00cde1
    sub      r4, sp, #0xc             @ 020E5D14 0c404de2
    ldm      r1, {r0, r1, r2, r3}     @ 020E5D18 0f0091e8
    stm      r4, {r0, r1, r2, r3}     @ 020E5D1C 0f0084e8
    ldr      r0, [r5, #0x1c]          @ 020E5D20 1c0095e5
    ldm      r4, {r1, r2, r3}         @ 020E5D24 0e0094e8
    rsb      r0, r0, #1               @ 020E5D28 010060e2
    bl       sub_020BBA54             @ 020E5D2C 4857ffeb
    ldr      r1, [r5, #0x8c]          @ 020E5D30 8c1095e5
    ldr      r0, [r1, #0x1d4]         @ 020E5D34 d40191e5
    orr      r0, r0, #0x1000          @ 020E5D38 010a80e3
    str      r0, [r1, #0x1d4]         @ 020E5D3C d40181e5
loc_020E5D40:
    ldr      r1, [r5, #0x8c]          @ 020E5D40 8c1095e5
    ldr      r0, [r1, #0x1d4]         @ 020E5D44 d40191e5
    tst      r0, #0x8000              @ 020E5D48 020910e3
    addeq    sp, sp, #0x14            @ 020E5D4C 14d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020E5D50 f887bd08
    add      r0, r1, #0x200           @ 020E5D54 020c81e2
    ldrsh    r1, [r0, #0x1a]          @ 020E5D58 fa11d0e1
    mov      r2, #0xc                 @ 020E5D5C 0c20a0e3
    add      r0, sp, #4               @ 020E5D60 04008de2
    sub      r4, sp, #0xc             @ 020E5D64 0c404de2
    str      r2, [sp, #4]             @ 020E5D68 04208de5
    strh     r1, [sp, #0xc]           @ 020E5D6C bc10cde1
    ldm      r0, {r0, r1, r2, r3}     @ 020E5D70 0f0090e8
    stm      r4, {r0, r1, r2, r3}     @ 020E5D74 0f0084e8
    ldr      r0, [r5, #0x1c]          @ 020E5D78 1c0095e5
    ldm      r4, {r1, r2, r3}         @ 020E5D7C 0e0094e8
    rsb      r0, r0, #1               @ 020E5D80 010060e2
    lsl      r0, r0, #0x10            @ 020E5D84 0008a0e1
    asr      r0, r0, #0x10            @ 020E5D88 4008a0e1
    bl       sub_020BBA54             @ 020E5D8C 3057ffeb
    ldr      r1, [r5, #0x8c]          @ 020E5D90 8c1095e5
    ldr      r0, [r1, #0x1d4]         @ 020E5D94 d40191e5
    bic      r0, r0, #0x8000          @ 020E5D98 0209c0e3
    str      r0, [r1, #0x1d4]         @ 020E5D9C d40181e5
    add      sp, sp, #0x14            @ 020E5DA0 14d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020E5DA4 f887bde8

@ ======================================================================
@ sub_020E5DA8  [arm]  addr=0x020E5DA8 size=0x114  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, thunk_0207A3F0, thunk_020E63E4, sub_020B8B0C, sub_020E5EBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E5DA8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020E5DA8 f8472de9
    sub      sp, sp, #0x14            @ 020E5DAC 14d04de2
    mov      sb, r0                   @ 020E5DB0 0090a0e1
    ldr      r1, [sb, #0x8c]          @ 020E5DB4 8c1099e5
    mov      r4, #1                   @ 020E5DB8 0140a0e3
    ldr      r0, [r1, #0x1d4]         @ 020E5DBC d40191e5
    mov      r6, #0                   @ 020E5DC0 0060a0e3
    tst      r0, #0x10000000          @ 020E5DC4 010210e3
    addne    sp, sp, #0x14            @ 020E5DC8 14d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020E5DCC f887bd18
    add      r0, r1, #0x100           @ 020E5DD0 010c81e2
    ldrsh    r8, [r0, #0xea]          @ 020E5DD4 fa8ed0e1
    bl       thunk_0207A3C0           @ 020E5DD8 7851feeb
    mov      r7, r0                   @ 020E5DDC 0070a0e1
    bl       thunk_0207A3F0           @ 020E5DE0 8251feeb
    mov      sl, r0                   @ 020E5DE4 00a0a0e1
    mov      r0, r6                   @ 020E5DE8 0600a0e1
    bl       thunk_020E63E4           @ 020E5DEC 7c0100eb
    mov      r5, #5                   @ 020E5DF0 0550a0e3
    mov      r1, r0                   @ 020E5DF4 0010a0e1
    mov      r0, r6                   @ 020E5DF8 0600a0e1
    mov      r2, r5                   @ 020E5DFC 0520a0e1
    bl       sub_020B8B0C             @ 020E5E00 414bffeb
    mov      r0, r6                   @ 020E5E04 0600a0e1
    bl       thunk_020E63E4           @ 020E5E08 750100eb
    mov      r1, r0                   @ 020E5E0C 0010a0e1
    mov      r2, r5                   @ 020E5E10 0520a0e1
    mov      r0, r4                   @ 020E5E14 0400a0e1
    bl       sub_020B8B0C             @ 020E5E18 3b4bffeb
    tst      sl, #0x40                @ 020E5E1C 40001ae3
    beq      loc_020E5E50             @ 020E5E20 0a00000a
    ldr      r1, [sb, #0x8c]          @ 020E5E24 8c1099e5
    add      r1, r1, #0x100           @ 020E5E28 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020E5E2C fa2ed1e1
    sub      r2, r2, #1               @ 020E5E30 012042e2
    strh     r2, [r1, #0xea]          @ 020E5E34 ba2ec1e1
    ldr      r1, [sb, #0x8c]          @ 020E5E38 8c1099e5
    add      r1, r1, #0x100           @ 020E5E3C 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020E5E40 fa2ed1e1
    cmp      r2, #0                   @ 020E5E44 000052e3
    strhle   r6, [r1, #0xea]          @ 020E5E48 ba6ec1d1
    b        loc_020E5E84             @ 020E5E4C 0c0000ea
loc_020E5E50:
    tst      sl, #0x80                @ 020E5E50 80001ae3
    beq      loc_020E5E84             @ 020E5E54 0a00000a
    ldr      r1, [sb, #0x8c]          @ 020E5E58 8c1099e5
    add      r1, r1, #0x100           @ 020E5E5C 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020E5E60 fa2ed1e1
    add      r2, r2, #1               @ 020E5E64 012082e2
    strh     r2, [r1, #0xea]          @ 020E5E68 ba2ec1e1
    ldr      r1, [sb, #0x8c]          @ 020E5E6C 8c1099e5
    add      r1, r1, #0x100           @ 020E5E70 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020E5E74 fa2ed1e1
    cmp      r2, #2                   @ 020E5E78 020052e3
    movge    r2, #2                   @ 020E5E7C 0220a0a3
    strhge   r2, [r1, #0xea]          @ 020E5E80 ba2ec1a1
loc_020E5E84:
    mov      r5, #0                   @ 020E5E84 0050a0e3
    cmp      r0, #0                   @ 020E5E88 000050e3
    mov      r2, r5                   @ 020E5E8C 0520a0e1
    blt      sub_020E5EBC             @ 020E5E90 090000ba
    cmp      r0, #2                   @ 020E5E94 020050e3
    bgt      sub_020E5EBC             @ 020E5E98 070000ca
    ldr      r1, [sb, #0x8c]          @ 020E5E9C 8c1099e5
    add      r1, r1, #0x100           @ 020E5EA0 011c81e2
    strh     r0, [r1, #0xea]          @ 020E5EA4 ba0ec1e1
    ldr      r1, [sb, #0x8c]          @ 020E5EA8 8c1099e5
    add      r1, r1, #0x100           @ 020E5EAC 011c81e2
    ldrsh    r1, [r1, #0xea]          @ 020E5EB0 fa1ed1e1
    cmp      r8, r1                   @ 020E5EB4 010058e1
    moveq    r2, #1                   @ 020E5EB8 0120a003

@ ======================================================================
@ sub_020E5EBC  [arm]  addr=0x020E5EBC size=0x348  category=unknown
@   - Contains a loop
@   - Calls: sub_020E62F8, sub_020C8314, sub_020BBA54, sub_0208C1D4, sub_020B8F60, sub_020C7F3C, sub_020C832C, sub_0208C0D0 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E5EBC:
    .arm
    tst      r7, #1                   @ 020E5EBC 010017e3
    bne      loc_020E5ECC             @ 020E5EC0 0100001a
    cmp      r2, #1                   @ 020E5EC4 010052e3
    bne      loc_020E5ED4             @ 020E5EC8 0100001a
loc_020E5ECC:
    mov      r6, #2                   @ 020E5ECC 0260a0e3
    b        loc_020E5F08             @ 020E5ED0 0c0000ea
loc_020E5ED4:
    tst      r7, #2                   @ 020E5ED4 020017e3
    bne      loc_020E5EE4             @ 020E5ED8 0100001a
    cmp      r0, #4                   @ 020E5EDC 040050e3
    bne      loc_020E5EEC             @ 020E5EE0 0100001a
loc_020E5EE4:
    mov      r6, #1                   @ 020E5EE4 0160a0e3
    b        loc_020E5F08             @ 020E5EE8 060000ea
loc_020E5EEC:
    tst      r7, #0x800               @ 020E5EEC 020b17e3
    movne    r6, #3                   @ 020E5EF0 0360a013
    bne      loc_020E5F08             @ 020E5EF4 0300001a
    mov      r0, sb                   @ 020E5EF8 0900a0e1
    bl       sub_020E62F8             @ 020E5EFC fd0000eb
    cmp      r0, #1                   @ 020E5F00 010050e3
    moveq    r6, #3                   @ 020E5F04 0360a003
loc_020E5F08:
    cmp      r6, #0                   @ 020E5F08 000056e3
    beq      loc_020E6138             @ 020E5F0C 8900000a
    cmp      r6, #2                   @ 020E5F10 020056e3
    bne      loc_020E60B0             @ 020E5F14 6500001a
    ldr      r3, [sb, #0x8c]          @ 020E5F18 8c3099e5
    add      r0, r3, #0x100           @ 020E5F1C 010c83e2
    ldrsh    r2, [r0, #0xea]          @ 020E5F20 fa2ed0e1
    cmp      r2, #0                   @ 020E5F24 000052e3
    bne      loc_020E5FC0             @ 020E5F28 2400001a
    add      r0, r3, #0x200           @ 020E5F2C 020c83e2
    ldrsh    r0, [r0, #0x1a]          @ 020E5F30 fa01d0e1
    cmp      r0, r2                   @ 020E5F34 020050e1
    beq      loc_020E5FB4             @ 020E5F38 1d00000a
    ldr      r0, [r3, #0x1d4]         @ 020E5F3C d40193e5
    tst      r0, #0x800               @ 020E5F40 020b10e3
    beq      loc_020E5F74             @ 020E5F44 0a00000a
    bl       sub_020C8314             @ 020E5F48 f188ffeb
    ldr      r0, [sb, #0x8c]          @ 020E5F4C 8c0099e5
    mov      r1, #0x3b                @ 020E5F50 3b10a0e3
    str      r1, [r0, #0x1d8]         @ 020E5F54 d81180e5
    ldr      r0, [sb, #0x4c]          @ 020E5F58 4c0099e5
    strh     r5, [r0]                 @ 020E5F5C b050c0e1
    ldr      r1, [sb, #0x40]          @ 020E5F60 401099e5
    ldrh     r0, [r1]                 @ 020E5F64 b000d1e1
    orr      r0, r0, #0x80            @ 020E5F68 800080e3
    strh     r0, [r1]                 @ 020E5F6C b000c1e1
    b        loc_020E5FA8             @ 020E5F70 0c0000ea
loc_020E5F74:
    mov      r1, #0xc                 @ 020E5F74 0c10a0e3
    add      r0, sp, #4               @ 020E5F78 04008de2
    strh     r5, [sp, #0xc]           @ 020E5F7C bc50cde1
    str      r1, [sp, #4]             @ 020E5F80 04108de5
    sub      r4, sp, #0xc             @ 020E5F84 0c404de2
    ldm      r0, {r0, r1, r2, r3}     @ 020E5F88 0f0090e8
    stm      r4, {r0, r1, r2, r3}     @ 020E5F8C 0f0084e8
    ldr      r0, [sb, #0x1c]          @ 020E5F90 1c0099e5
    ldm      r4, {r1, r2, r3}         @ 020E5F94 0e0094e8
    rsb      r0, r0, #1               @ 020E5F98 010060e2
    lsl      r0, r0, #0x10            @ 020E5F9C 0008a0e1
    asr      r0, r0, #0x10            @ 020E5FA0 4008a0e1
    bl       sub_020BBA54             @ 020E5FA4 aa56ffeb
loc_020E5FA8:
    ldr      r0, [sb, #0x8c]          @ 020E5FA8 8c0099e5
    add      r0, r0, #0x200           @ 020E5FAC 020c80e2
    strh     r5, [r0, #0x1a]          @ 020E5FB0 ba51c0e1
loc_020E5FB4:
    mov      r0, #1                   @ 020E5FB4 0100a0e3
loc_020E5FB8:
    bl       sub_0208C1D4             @ 020E5FB8 8598feeb
    b        loc_020E6138             @ 020E5FBC 5d0000ea
loc_020E5FC0:
    cmp      r2, #1                   @ 020E5FC0 010052e3
    bne      loc_020E6068             @ 020E5FC4 2700001a
    ldr      r1, [r3, #0x1d4]         @ 020E5FC8 d41193e5
    tst      r1, #2                   @ 020E5FCC 020011e3
    bne      loc_020E605C             @ 020E5FD0 2100001a
    add      r0, r3, #0x200           @ 020E5FD4 020c83e2
    ldrsh    r0, [r0, #0x1a]          @ 020E5FD8 fa01d0e1
    cmp      r0, r2                   @ 020E5FDC 020050e1
    beq      loc_020E6058             @ 020E5FE0 1c00000a
    tst      r1, #0x800               @ 020E5FE4 020b11e3
    beq      loc_020E6018             @ 020E5FE8 0a00000a
    bl       sub_020C8314             @ 020E5FEC c888ffeb
    ldr      r0, [sb, #0x8c]          @ 020E5FF0 8c0099e5
    mov      r1, #0x3b                @ 020E5FF4 3b10a0e3
    str      r1, [r0, #0x1d8]         @ 020E5FF8 d81180e5
    ldr      r0, [sb, #0x4c]          @ 020E5FFC 4c0099e5
    strh     r4, [r0]                 @ 020E6000 b040c0e1
    ldr      r1, [sb, #0x40]          @ 020E6004 401099e5
    ldrh     r0, [r1]                 @ 020E6008 b000d1e1
    orr      r0, r0, #0x80            @ 020E600C 800080e3
    strh     r0, [r1]                 @ 020E6010 b000c1e1
    b        loc_020E604C             @ 020E6014 0c0000ea
loc_020E6018:
    mov      r1, #0xc                 @ 020E6018 0c10a0e3
    add      r0, sp, #4               @ 020E601C 04008de2
    strh     r4, [sp, #0xc]           @ 020E6020 bc40cde1
    str      r1, [sp, #4]             @ 020E6024 04108de5
    sub      r5, sp, #0xc             @ 020E6028 0c504de2
    ldm      r0, {r0, r1, r2, r3}     @ 020E602C 0f0090e8
    stm      r5, {r0, r1, r2, r3}     @ 020E6030 0f0085e8
    ldr      r0, [sb, #0x1c]          @ 020E6034 1c0099e5
    ldm      r5, {r1, r2, r3}         @ 020E6038 0e0095e8
    rsb      r0, r0, #1               @ 020E603C 010060e2
    lsl      r0, r0, #0x10            @ 020E6040 0008a0e1
    asr      r0, r0, #0x10            @ 020E6044 4008a0e1
    bl       sub_020BBA54             @ 020E6048 8156ffeb
loc_020E604C:
    ldr      r0, [sb, #0x8c]          @ 020E604C 8c0099e5
    add      r0, r0, #0x200           @ 020E6050 020c80e2
    strh     r4, [r0, #0x1a]          @ 020E6054 ba41c0e1
loc_020E6058:
    b        loc_020E5FB4             @ 020E6058 d5ffffea
loc_020E605C:
    mov      r0, #3                   @ 020E605C 0300a0e3
    bl       sub_020B8F60             @ 020E6060 be4bffeb
    b        loc_020E6138             @ 020E6064 330000ea
loc_020E6068:
    cmp      r2, #2                   @ 020E6068 020052e3
    bne      loc_020E6138             @ 020E606C 3100001a
    bl       sub_020C8314             @ 020E6070 a788ffeb
    ldr      r0, [sb, #0x8c]          @ 020E6074 8c0099e5
    mov      r1, #5                   @ 020E6078 0510a0e3
    str      r1, [r0, #0x1d8]         @ 020E607C d81180e5
    ldr      r0, [sb, #0x1c]          @ 020E6080 1c0099e5
    mov      r1, #0                   @ 020E6084 0010a0e3
    lsl      r0, r0, #0x10            @ 020E6088 0008a0e1
    asr      r0, r0, #0x10            @ 020E608C 4008a0e1
    bl       sub_020C7F3C             @ 020E6090 a987ffeb
    ldr      r0, [sb, #0x1c]          @ 020E6094 1c0099e5
    mov      r1, r4                   @ 020E6098 0410a0e1
    lsl      r0, r0, #0x10            @ 020E609C 0008a0e1
    asr      r0, r0, #0x10            @ 020E60A0 4008a0e1
    bl       sub_020C7F3C             @ 020E60A4 a487ffeb
    mov      r0, r4                   @ 020E60A8 0400a0e1
    b        loc_020E5FB8             @ 020E60AC c1ffffea
loc_020E60B0:
    cmp      r6, #1                   @ 020E60B0 010056e3
    bne      loc_020E6124             @ 020E60B4 1a00001a
    ldr      r0, [sb, #0x8c]          @ 020E60B8 8c0099e5
    ldr      r0, [r0, #0x1d4]         @ 020E60BC d40190e5
    tst      r0, #0x400               @ 020E60C0 010b10e3
    beq      loc_020E60FC             @ 020E60C4 0c00000a
    bl       sub_020C832C             @ 020E60C8 9788ffeb
    ldr      r0, [sb, #0x8c]          @ 020E60CC 8c0099e5
    mvn      r1, #0                   @ 020E60D0 0010e0e3
    str      r1, [r0, #0x1d8]         @ 020E60D4 d81180e5
    mov      r0, #2                   @ 020E60D8 0200a0e3
    bl       sub_0208C1D4             @ 020E60DC 3c98feeb
    ldr      r0, [sb, #0x40]          @ 020E60E0 400099e5
    ldrh     r0, [r0]                 @ 020E60E4 b000d0e1
    tst      r0, #8                   @ 020E60E8 080010e3
    bne      loc_020E6138             @ 020E60EC 1100001a
    mov      r0, #4                   @ 020E60F0 0400a0e3
    bl       sub_0208C0D0             @ 020E60F4 f597feeb
    b        loc_020E6138             @ 020E60F8 0e0000ea
loc_020E60FC:
    bl       sub_020C8314             @ 020E60FC 8488ffeb
    ldr      r0, [sb, #0x8c]          @ 020E6100 8c0099e5
    mov      r1, #0x35                @ 020E6104 3510a0e3
    str      r1, [r0, #0x1d8]         @ 020E6108 d81180e5
    ldr      r2, [sb, #0x40]          @ 020E610C 402099e5
    mov      r0, #2                   @ 020E6110 0200a0e3
    ldrh     r1, [r2]                 @ 020E6114 b010d2e1
    orr      r1, r1, #0x200           @ 020E6118 021c81e3
    strh     r1, [r2]                 @ 020E611C b010c2e1
    b        loc_020E5FB8             @ 020E6120 a4ffffea
loc_020E6124:
    cmp      r6, #3                   @ 020E6124 030056e3
    ldreq    r1, [sb, #0x8c]          @ 020E6128 8c109905
    ldreq    r0, [r1, #0x1d4]         @ 020E612C d4019105
    orreq    r0, r0, #4               @ 020E6130 04008003
    streq    r0, [r1, #0x1d4]         @ 020E6134 d4018105
loc_020E6138:
    ldr      r2, [sb, #0x8c]          @ 020E6138 8c2099e5
    add      r0, r2, #0x100           @ 020E613C 010c82e2
    ldrsh    r1, [r0, #0xea]          @ 020E6140 fa1ed0e1
    cmp      r8, r1                   @ 020E6144 010058e1
    bne      loc_020E6158             @ 020E6148 0200001a
    ldr      r0, [r2, #0x1d4]         @ 020E614C d40192e5
    tst      r0, #1                   @ 020E6150 010010e3
    beq      loc_020E6194             @ 020E6154 0e00000a
loc_020E6158:
    lsl      r1, r1, #4               @ 020E6158 0112a0e1
    ldr      r0, [r2, #0x2c]          @ 020E615C 2c0092e5
    add      r2, r1, #0x48            @ 020E6160 482081e2
    mov      r1, #0x10                @ 020E6164 1010a0e3
    bl       obj_set_position         @ 020E6168 3d7bfeeb
    ldr      r0, [sb, #0x8c]          @ 020E616C 8c0099e5
    ldr      r0, [r0, #0x1d4]         @ 020E6170 d40190e5
    tst      r0, #1                   @ 020E6174 010010e3
    bne      loc_020E6184             @ 020E6178 0100001a
    mov      r0, #0                   @ 020E617C 0000a0e3
    bl       sub_0208C1D4             @ 020E6180 1398feeb
loc_020E6184:
    ldr      r1, [sb, #0x8c]          @ 020E6184 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020E6188 d40191e5
    bic      r0, r0, #1               @ 020E618C 0100c0e3
    str      r0, [r1, #0x1d4]         @ 020E6190 d40181e5
loc_020E6194:
    ldr      r1, [sb, #0x8c]          @ 020E6194 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020E6198 d40191e5
    tst      r0, #0x800               @ 020E619C 020b10e3
    addeq    sp, sp, #0x14            @ 020E61A0 14d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020E61A4 f887bd08
    tst      r0, #0x1000              @ 020E61A8 010a10e3
    addne    sp, sp, #0x14            @ 020E61AC 14d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020E61B0 f887bd18
    add      r0, r1, #0x200           @ 020E61B4 020c81e2
    ldrsh    r0, [r0, #0x18]          @ 020E61B8 f801d0e1
    mov      r1, #3                   @ 020E61BC 0310a0e3
    str      r1, [sp, #4]             @ 020E61C0 04108de5
    bl       sub_020C8844             @ 020E61C4 9e89ffeb
    add      r1, sp, #4               @ 020E61C8 04108de2
    strh     r0, [sp, #0xc]           @ 020E61CC bc00cde1
    sub      r4, sp, #0xc             @ 020E61D0 0c404de2
    ldm      r1, {r0, r1, r2, r3}     @ 020E61D4 0f0091e8
    stm      r4, {r0, r1, r2, r3}     @ 020E61D8 0f0084e8
    ldr      r0, [sb, #0x1c]          @ 020E61DC 1c0099e5
    ldm      r4, {r1, r2, r3}         @ 020E61E0 0e0094e8
    rsb      r0, r0, #1               @ 020E61E4 010060e2
    bl       sub_020BBA54             @ 020E61E8 1956ffeb
    ldr      r1, [sb, #0x8c]          @ 020E61EC 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020E61F0 d40191e5
    orr      r0, r0, #0x1000          @ 020E61F4 010a80e3
    str      r0, [r1, #0x1d4]         @ 020E61F8 d40181e5
    add      sp, sp, #0x14            @ 020E61FC 14d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020E6200 f887bde8

@ ======================================================================
@ sub_020E6204  [arm]  addr=0x020E6204 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE77C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E6204:
    .arm
    push     {r4, lr}                 @ 020E6204 10402de9
    mov      r4, #0                   @ 020E6208 0040a0e3
    bl       sub_020AE77C             @ 020E620C 5a21ffeb
    cmp      r0, #0                   @ 020E6210 000050e3
    subeq    r4, r4, #1               @ 020E6214 01404402
    mov      r0, r4                   @ 020E6218 0400a0e1
    pop      {r4, pc}                 @ 020E621C 1080bde8

@ ======================================================================
@ sub_020E6220  [arm]  addr=0x020E6220 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AD5C8, sub_020C8844, sub_020AD5A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E6220:
    .arm
    push     {r4, lr}                 @ 020E6220 10402de9
    mov      r4, r0                   @ 020E6224 0040a0e1
    bl       sub_020AD5C8             @ 020E6228 e61cffeb
    cmp      r0, #0                   @ 020E622C 000050e3
    moveq    r0, #1                   @ 020E6230 0100a003
    popeq    {r4, pc}                 @ 020E6234 1080bd08
    mov      r0, r4                   @ 020E6238 0400a0e1
    bl       sub_020C8844             @ 020E623C 8089ffeb
    cmn      r0, #1                   @ 020E6240 010070e3
    moveq    r0, #1                   @ 020E6244 0100a003
    popeq    {r4, pc}                 @ 020E6248 1080bd08
    bl       sub_020AD5A4             @ 020E624C d41cffeb
    cmp      r0, #0                   @ 020E6250 000050e3
    moveq    r0, #2                   @ 020E6254 0200a003
    movne    r0, #0                   @ 020E6258 0000a013
    pop      {r4, pc}                 @ 020E625C 1080bde8

@ ======================================================================
@ sub_020E6260  [arm]  addr=0x020E6260 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02084F14, sub_020850D8, sub_02084F00
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E6260:
    .arm
    push     {r4, lr}                 @ 020E6260 10402de9
    mov      r4, r0                   @ 020E6264 0040a0e1
    ldr      r2, [r4, #0x8c]          @ 020E6268 8c2094e5
    ldr      r0, [r2, #0x1d4]         @ 020E626C d40192e5
    tst      r0, #4                   @ 020E6270 040010e3
    beq      loc_020E62B4             @ 020E6274 0e00000a
    tst      r0, #8                   @ 020E6278 080010e3
    bne      loc_020E62A4             @ 020E627C 0800001a
    mov      r1, #1                   @ 020E6280 0110a0e3
    ldr      r0, [r2, #0x34]          @ 020E6284 340092e5
    mov      r2, r1                   @ 020E6288 0120a0e1
    mov      r3, #0                   @ 020E628C 0030a0e3
    bl       sub_02084F14             @ 020E6290 1f7bfeeb
    ldr      r1, [r4, #0x8c]          @ 020E6294 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020E6298 d40191e5
    orr      r0, r0, #8               @ 020E629C 080080e3
    str      r0, [r1, #0x1d4]         @ 020E62A0 d40181e5
loc_020E62A4:
    ldr      r1, [r4, #0x8c]          @ 020E62A4 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020E62A8 d40191e5
    bic      r0, r0, #4               @ 020E62AC 0400c0e3
    str      r0, [r1, #0x1d4]         @ 020E62B0 d40181e5
loc_020E62B4:
    ldr      r1, [r4, #0x8c]          @ 020E62B4 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020E62B8 d40191e5
    tst      r0, #8                   @ 020E62BC 080010e3
    popeq    {r4, pc}                 @ 020E62C0 1080bd08
    ldr      r0, [r1, #0x34]          @ 020E62C4 340091e5
    bl       sub_020850D8             @ 020E62C8 827bfeeb
    tst      r0, #0x40                @ 020E62CC 400010e3
    popeq    {r4, pc}                 @ 020E62D0 1080bd08
    ldr      r0, [r4, #0x8c]          @ 020E62D4 8c0094e5
    mov      r1, #0                   @ 020E62D8 0010a0e3
    ldr      r0, [r0, #0x34]          @ 020E62DC 340090e5
    bl       sub_02084F00             @ 020E62E0 067bfeeb
    ldr      r1, [r4, #0x8c]          @ 020E62E4 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020E62E8 d40191e5
    bic      r0, r0, #8               @ 020E62EC 0800c0e3
    str      r0, [r1, #0x1d4]         @ 020E62F0 d40181e5
    pop      {r4, pc}                 @ 020E62F4 1080bde8

@ ======================================================================
@ sub_020E62F8  [arm]  addr=0x020E62F8 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207B3A0, thunk_0207B3D0, thunk_0207B3E0, sub_020852CC
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E62F8:
    .arm
    push     {r4, r5, r6, lr}         @ 020E62F8 70402de9
    mov      r6, r0                   @ 020E62FC 0060a0e1
    mov      r5, #0                   @ 020E6300 0050a0e3
    bl       thunk_0207B3A0           @ 020E6304 2554feeb
    cmp      r0, #1                   @ 020E6308 010050e3
    bne      loc_020E6338             @ 020E630C 0900001a
    bl       thunk_0207B3D0           @ 020E6310 2e54feeb
    mov      r4, r0                   @ 020E6314 0040a0e1
    bl       thunk_0207B3E0           @ 020E6318 3054feeb
    ldr      r1, [r6, #0x8c]          @ 020E631C 8c1096e5
    mov      r2, r0                   @ 020E6320 0020a0e1
    ldr      r0, [r1, #0x34]          @ 020E6324 340091e5
    mov      r1, r4                   @ 020E6328 0410a0e1
    bl       sub_020852CC             @ 020E632C e67bfeeb
    cmp      r0, #1                   @ 020E6330 010050e3
    moveq    r5, #1                   @ 020E6334 0150a003
loc_020E6338:
    mov      r0, r5                   @ 020E6338 0500a0e1
    pop      {r4, r5, r6, pc}         @ 020E633C 7080bde8

@ ======================================================================
@ thunk_020E6340  [arm]  addr=0x020E6340 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020E6340:
    .arm
    ldr      r1, [pc, #4]             @ 020E6340 04109fe5 | ptr 0x021446B8
    add      r0, r1, r0, lsl #4       @ 020E6344 000281e0
    bx       lr                       @ 020E6348 1eff2fe1
    .word    0x021446B8          @ 020E634C

@ ======================================================================
@ sub_020E6350  [arm]  addr=0x020E6350 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E6350:
    .arm
    ldr      r1, [pc, #8]             @ 020E6350 08109fe5 | ptr 0x02144672
    lsl      r0, r0, #1               @ 020E6354 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E6358 f00091e1
    bx       lr                       @ 020E635C 1eff2fe1
    .word    0x02144672          @ 020E6360

@ ======================================================================
@ sub_020E6364  [arm]  addr=0x020E6364 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E6364:
    .arm
    ldr      r1, [pc, #8]             @ 020E6364 08109fe5 | ptr 0x0214468E
    lsl      r0, r0, #1               @ 020E6368 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E636C f00091e1
    bx       lr                       @ 020E6370 1eff2fe1
    .word    0x0214468E          @ 020E6374

@ ======================================================================
@ thunk_020E6378  [arm]  addr=0x020E6378 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020E6378:
    .arm
    ldr      r1, [pc, #4]             @ 020E6378 04109fe5 | ptr 0x02144728
    add      r0, r1, r0, lsl #4       @ 020E637C 000281e0
    bx       lr                       @ 020E6380 1eff2fe1
    .word    0x02144728          @ 020E6384

@ ======================================================================
@ sub_020E6388  [arm]  addr=0x020E6388 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E6388:
    .arm
    ldr      r2, [pc, #8]             @ 020E6388 08209fe5 | ptr 0x021447B8
    mov      r1, #0xa                 @ 020E638C 0a10a0e3
    mla      r0, r1, r0, r2           @ 020E6390 912020e0
    bx       lr                       @ 020E6394 1eff2fe1
    .word    0x021447B8          @ 020E6398

@ ======================================================================
@ thunk_020E639C  [arm]  addr=0x020E639C size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 4 known site(s)
@ ======================================================================
thunk_020E639C:
    .arm
    ldr      r1, [pc, #4]             @ 020E639C 04109fe5 | ptr 0x02144870
    add      r0, r1, r0, lsl #4       @ 020E63A0 000281e0
    bx       lr                       @ 020E63A4 1eff2fe1
    .word    0x02144870          @ 020E63A8

@ ======================================================================
@ sub_020E63AC  [arm]  addr=0x020E63AC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020E63AC:
    .arm
    ldr      r1, [pc, #8]             @ 020E63AC 08109fe5 | ptr 0x021447A8
    lsl      r0, r0, #1               @ 020E63B0 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020E63B4 f00091e1
    bx       lr                       @ 020E63B8 1eff2fe1
    .word    0x021447A8          @ 020E63BC

@ ======================================================================
@ thunk_020E63C0  [arm]  addr=0x020E63C0 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020E63C0:
    .arm
    ldr      r1, [pc, #4]             @ 020E63C0 04109fe5 | ptr 0x02144810
    add      r0, r1, r0, lsl #4       @ 020E63C4 000281e0
    bx       lr                       @ 020E63C8 1eff2fe1
    .word    0x02144810          @ 020E63CC

@ ======================================================================
@ sub_020E63D0  [arm]  addr=0x020E63D0 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020E63D0:
    .arm
    ldr      r2, [pc, #8]             @ 020E63D0 08209fe5 | ptr 0x021447CC
    mov      r1, #0xe                 @ 020E63D4 0e10a0e3
    mla      r0, r1, r0, r2           @ 020E63D8 912020e0
    bx       lr                       @ 020E63DC 1eff2fe1
    .word    0x021447CC          @ 020E63E0

@ ======================================================================
@ thunk_020E63E4  [arm]  addr=0x020E63E4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020E63E4:
    .arm
    ldr      r1, [pc, #4]             @ 020E63E4 04109fe5 | ptr 0x021447E8
    add      r0, r1, r0, lsl #1       @ 020E63E8 800081e0
    bx       lr                       @ 020E63EC 1eff2fe1
    .word    0x021447E8          @ 020E63F0

@ ======================================================================
@ sub_020E63F4  [arm]  addr=0x020E63F4 size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create, heap_alloc, alloc_count_inc, mi_cpu_fill8, display_020E64B0
@   - Called from 0 known site(s)
@ ======================================================================
sub_020E63F4:
    .arm
    push     {r4, lr}                 @ 020E63F4 10402de9
    mov      r1, r0                   @ 020E63F8 0010a0e1
    ldr      r0, [pc, #0x58]          @ 020E63FC 58009fe5 | func pointer
    bl       task_create              @ 020E6400 094bfeeb
    ldr      r1, [pc, #0x54]          @ 020E6404 54109fe5
    ldr      r2, [pc, #0x54]          @ 020E6408 54209fe5 | func pointer
    str      r0, [r1]                 @ 020E640C 000081e5
    str      r2, [r0, #0x10]          @ 020E6410 102080e5
    ldr      r1, [pc, #0x4c]          @ 020E6414 4c109fe5
    mov      r2, #4                   @ 020E6418 0420a0e3
    ldr      r0, [r1]                 @ 020E641C 000091e5
    ldr      r1, [pc, #0x44]          @ 020E6420 44109fe5
    bl       heap_alloc               @ 020E6424 a808fdeb
    movs     r4, r0                   @ 020E6428 0040b0e1
    beq      loc_020E6434             @ 020E642C 0000000a
    bl       alloc_count_inc          @ 020E6430 384ffeeb
loc_020E6434:
    ldr      r0, [pc, #0x24]          @ 020E6434 24009fe5
    ldr      r2, [pc, #0x2c]          @ 020E6438 2c209fe5
    ldr      r3, [r0]                 @ 020E643C 003090e5
    mov      r1, #0                   @ 020E6440 0010a0e3
    str      r4, [r3, #0x1c]          @ 020E6444 1c4083e5
    ldr      r0, [r0]                 @ 020E6448 000090e5
    ldr      r0, [r0, #0x1c]          @ 020E644C 1c0090e5
    bl       mi_cpu_fill8             @ 020E6450 cc86fceb
    bl       display_020E64B0         @ 020E6454 150000eb
    pop      {r4, pc}                 @ 020E6458 1080bde8
    .word    0x020E6E18          @ 020E645C | func pointer -> sub_020E6E18
    .word    0x0223B42C          @ 020E6460
    .word    0x020E651C          @ 020E6464 | func pointer -> sub_020E651C
    .word    0x02173614          @ 020E6468
    .word    0x00000A4C          @ 020E646C
    .word    0xE59F0010          @ 020E6470
    .word    0xE5900000          @ 020E6474
    .word    0xE3500000          @ 020E6478
    .word    0x13A00001          @ 020E647C
    .word    0x03A00000          @ 020E6480
    .word    0xE12FFF1E          @ 020E6484
    .word    0x0223B42C          @ 020E6488
    .word    0xE59F1004          @ 020E648C
    .word    0xE5810004          @ 020E6490
    .word    0xE12FFF1E          @ 020E6494
    .word    0x0223B42C          @ 020E6498
    .word    0xE59F1008          @ 020E649C
    .word    0xE5910008          @ 020E64A0
    .word    0xE591100C          @ 020E64A4
    .word    0xE12FFF1E          @ 020E64A8
    .word    0x0223B42C          @ 020E64AC

