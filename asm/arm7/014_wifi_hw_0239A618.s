@ FILE 014_wifi_hw_0239A618.s  addr=0x0239A618-0x0239F6F0  category=wifi_hw
@ Mostly: WiFi hardware access. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ wifi_hw_0239A618  [arm]  addr=0x0239A618 size=0x158  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_023A5AD0, wifi_hw_02399C64, wifi_hw_02399CC0, wifi_hw_02399CF0, wifi_hw_02399D30, wifi_hw_02399DAC, wifi_hw_02399DE0, wifi_hw_02399E94 ...
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239A618:
    .arm
    push     {r1, r2, r3, r4, r5, lr} @ 0239A618 3e402de9
    add      r5, sp, #2               @ 0239A61C 02508de2
    mov      r0, #0x36                @ 0239A620 3600a0e3
    mov      r2, r5                   @ 0239A624 0520a0e1
    mov      r1, #6                   @ 0239A628 0610a0e3
    bl       sub_023A5AD0             @ 0239A62C 272d00eb
    mov      r4, #2                   @ 0239A630 0240a0e3
    add      r2, sp, #0               @ 0239A634 00208de2
    mov      r1, r4                   @ 0239A638 0410a0e1
    mov      r0, #0x3c                @ 0239A63C 3c00a0e3
    bl       sub_023A5AD0             @ 0239A640 222d00eb
    mov      r0, r5                   @ 0239A644 0500a0e1
    bl       wifi_hw_02399C64         @ 0239A648 85fdffeb
    mov      r0, #7                   @ 0239A64C 0700a0e3
    bl       wifi_hw_02399CC0         @ 0239A650 9afdffeb
    ldrh     r1, [sp]                 @ 0239A654 b010dde1
    rsb      r0, r4, #0x8000          @ 0239A658 020964e2
    and      r0, r1, r0               @ 0239A65C 000001e0
    lsl      r0, r0, #0x10            @ 0239A660 0008a0e1
    lsr      r0, r0, #0x10            @ 0239A664 2008a0e1
    bl       wifi_hw_02399CF0         @ 0239A668 a0fdffeb
    mov      r0, r4                   @ 0239A66C 0400a0e1
    bl       wifi_hw_02399D30         @ 0239A670 aefdffeb
    mov      r5, #0                   @ 0239A674 0050a0e3
    mov      r0, r5                   @ 0239A678 0500a0e1
    bl       wifi_hw_02399DAC         @ 0239A67C cafdffeb
    mov      r0, r5                   @ 0239A680 0500a0e1
    bl       wifi_hw_02399DE0         @ 0239A684 d5fdffeb
    mov      r0, r5                   @ 0239A688 0500a0e1
    bl       wifi_hw_02399E94         @ 0239A68C 00feffeb
    ldr      r0, [pc, #0xc0]          @ 0239A690 c0009fe5
    bl       wifi_hw_02399EB8         @ 0239A694 07feffeb
    mov      r0, #0x1f4               @ 0239A698 7d0fa0e3
    bl       wifi_hw_0239A548         @ 0239A69C a9ffffeb
    mov      r0, r5                   @ 0239A6A0 0500a0e1
    bl       sub_02399F14             @ 0239A6A4 1afeffeb
    mov      r0, r5                   @ 0239A6A8 0500a0e1
    bl       sub_02399F4C             @ 0239A6AC 26feffeb
    mov      r0, #0x10                @ 0239A6B0 1000a0e3
    bl       sub_02399F84             @ 0239A6B4 32feffeb
    ldr      r0, [pc, #0x9c]          @ 0239A6B8 9c009fe5
    mov      r1, r5                   @ 0239A6BC 0510a0e1
    bl       wifi_hw_02399FBC         @ 0239A6C0 3dfeffeb
    ldr      r0, [pc, #0x94]          @ 0239A6C4 94009fe5
    bl       sub_0239A074             @ 0239A6C8 69feffeb
    mov      r4, #1                   @ 0239A6CC 0140a0e3
    mov      r0, r4                   @ 0239A6D0 0400a0e1
    bl       wifi_hw_0239A0A4         @ 0239A6D4 72feffeb
    mov      r0, r5                   @ 0239A6D8 0500a0e1
    bl       wifi_hw_0239A164         @ 0239A6DC a0feffeb
    ldr      r0, [pc, #0x7c]          @ 0239A6E0 7c009fe5
    bl       wifi_hw_0239A9DC         @ 0239A6E4 bc0000eb
    mov      r0, r5                   @ 0239A6E8 0500a0e1
    mov      r1, #0x1f                @ 0239A6EC 1f10a0e3
    bl       wifi_hw_0239A188         @ 0239A6F0 a4feffeb
    mov      r0, #5                   @ 0239A6F4 0500a0e3
    bl       wifi_hw_0239AC70         @ 0239A6F8 5c0100eb
    mov      r0, r5                   @ 0239A6FC 0500a0e1
    mov      r1, r5                   @ 0239A700 0510a0e1
    bl       wifi_hw_0239A234         @ 0239A704 cafeffeb
    mov      r0, r5                   @ 0239A708 0500a0e1
    bl       wifi_hw_0239A1CC         @ 0239A70C aefeffeb
    mov      r0, r5                   @ 0239A710 0500a0e1
    bl       wifi_hw_0239A300         @ 0239A714 f9feffeb
    mov      r0, r5                   @ 0239A718 0500a0e1
    bl       wifi_hw_0239A340         @ 0239A71C 07ffffeb
    mov      r0, r5                   @ 0239A720 0500a0e1
    bl       wifi_hw_0239A390         @ 0239A724 19ffffeb
    ldr      r1, [pc, #0x38]          @ 0239A728 38109fe5 | HW: WiFi hardware
    ldrh     r2, [r1]                 @ 0239A72C b020d1e1 | HW: WiFi hardware
    ldrh     r0, [r1]                 @ 0239A730 b000d1e1 | HW: WiFi hardware
    ldrh     r1, [r1]                 @ 0239A734 b010d1e1
    add      r0, r2, r0, lsl #8       @ 0239A738 000482e0
    bl       sub_0239BB68             @ 0239A73C 090500eb
    ldr      r0, [pc, #0x24]          @ 0239A740 24009fe5
    ldr      r0, [r0]                 @ 0239A744 000090e5
    add      r0, r0, #0x300           @ 0239A748 030c80e2
    strh     r4, [r0, #0x58]          @ 0239A74C b845c0e1
    pop      {r1, r2, r3, r4, r5, lr} @ 0239A750 3e40bde8
    bx       lr                       @ 0239A754 1eff2fe1
    .word    0x027F5F40          @ 0239A758
    .word    0x0000FFFF          @ 0239A75C
    .word    0x027F5EA0          @ 0239A760
    .word    0x027F5E9C          @ 0239A764
    .word    0x04808044          @ 0239A768 | HW: WiFi hardware
    .word    0x0380FFF4          @ 0239A76C

@ ======================================================================
@ wifi_hw_0239A770  [arm]  addr=0x0239A770 size=0x17C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 4 known site(s)
@ ======================================================================
wifi_hw_0239A770:
    .arm
    push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0239A770 fe4f2de9
    ldr      r7, [pc, #0x250]         @ 0239A774 50729fe5
    mov      r5, r0                   @ 0239A778 0050a0e1
    ldr      r0, [r7]                 @ 0239A77C 000097e5
    ldr      r4, [pc, #0x248]         @ 0239A780 48429fe5
    add      r0, r0, #0x300           @ 0239A784 030c80e2
    ldrh     r0, [r0, #0x2c]          @ 0239A788 bc02d0e1
    cmp      r1, #0                   @ 0239A78C 000051e3
    mov      fp, #1                   @ 0239A790 01b0a0e3
    ldreq    r4, [pc, #0x238]         @ 0239A794 38429f05
    tst      r0, fp, lsl r5           @ 0239A798 1b0510e1
    mov      r6, #0                   @ 0239A79C 0060a0e3
    moveq    r0, #5                   @ 0239A7A0 0500a003
    beq      loc_0239A9C4             @ 0239A7A4 8600000a
    ldr      r1, [pc, #0x228]         @ 0239A7A8 28129fe5 | HW: WiFi hardware
    add      r0, fp, #0x8000          @ 0239A7AC 02098be2
    ldrh     r8, [r1]                 @ 0239A7B0 b080d1e1 | HW: WiFi hardware
    strh     r0, [r1]                 @ 0239A7B4 b000c1e1 | HW: WiFi hardware
    sub      r3, r1, #4               @ 0239A7B8 043041e2
    add      r1, r1, #0x1d4           @ 0239A7BC 751f81e2 | HW: WiFi hardware
loc_0239A7C0:
    ldrh     r2, [r3]                 @ 0239A7C0 b020d3e1
    ldrh     r0, [r1]                 @ 0239A7C4 b000d1e1 | HW: WiFi hardware
    asr      r2, r2, #8               @ 0239A7C8 4224a0e1
    cmp      r2, #2                   @ 0239A7CC 020052e3
    bne      loc_0239A7C0             @ 0239A7D0 faffff1a
    cmp      r0, #0                   @ 0239A7D4 000050e3
    beq      loc_0239A7E4             @ 0239A7D8 0100000a
    cmp      r0, #9                   @ 0239A7DC 090050e3
    bne      loc_0239A7C0             @ 0239A7E0 f6ffff1a
loc_0239A7E4:
    ldr      r0, [r7]                 @ 0239A7E4 000097e5
    add      r0, r0, #0x300           @ 0239A7E8 030c80e2
    strh     r5, [r0, #0xbe]          @ 0239A7EC be5bc0e1
    ldr      r1, [r7]                 @ 0239A7F0 001097e5
    add      r0, r1, #0x500           @ 0239A7F4 050c81e2
    ldrh     r0, [r0, #0xfc]          @ 0239A7F8 bc0fd0e1
    cmp      r0, #2                   @ 0239A7FC 020050e3
    beq      loc_0239A814             @ 0239A800 0300000a
    cmp      r0, #3                   @ 0239A804 030050e3
    beq      loc_0239A8D8             @ 0239A808 3200000a
    cmp      r0, #5                   @ 0239A80C 050050e3
    bne      loc_0239A9B0             @ 0239A810 6600001a
loc_0239A814:
    sub      r5, r5, #1               @ 0239A814 015045e2
    mov      r0, #6                   @ 0239A818 0600a0e3
    mul      sl, r5, r0               @ 0239A81C 95000ae0
    mov      sb, #3                   @ 0239A820 0390a0e3
    str      r6, [sp, #4]             @ 0239A824 04608de5
    mov      r1, sb                   @ 0239A828 0910a0e1
    add      r2, sp, #4               @ 0239A82C 04208de2
    add      r0, sl, #0xf2            @ 0239A830 f2008ae2
    mov      lr, pc                   @ 0239A834 0fe0a0e1
    bx       r4                       @ 0239A838 14ff2fe1
    .word    0xE59D0004          @ 0239A83C
    .word    0xEB000302          @ 0239A840
    .word    0xE28A00F5          @ 0239A844
    .word    0xE1A01009          @ 0239A848
    .word    0xE28D2004          @ 0239A84C
    .word    0xE1A0E00F          @ 0239A850
    .word    0xE12FFF14          @ 0239A854
    .word    0xE59D0004          @ 0239A858
    .word    0xEB0002FB          @ 0239A85C
    .word    0xE58D6004          @ 0239A860
    .word    0xE5970000          @ 0239A864
    .word    0xE5900608          @ 0239A868
    .word    0xE3100801          @ 0239A86C
    .word    0x0A00000E          @ 0239A870
    .word    0xE3100902          @ 0239A874
    .word    0x1A00004C          @ 0239A878
    .word    0xE28D2004          @ 0239A87C
    .word    0xE2850F55          @ 0239A880
    .word    0xE3A01001          @ 0239A884
    .word    0xE1A0E00F          @ 0239A888
    .word    0xE12FFF14          @ 0239A88C
    .word    0xE5971000          @ 0239A890
    .word    0xE59D0004          @ 0239A894
    .word    0xE5911608          @ 0239A898
    .word    0xE1A00D80          @ 0239A89C
    .word    0xE18108A0          @ 0239A8A0
    .word    0xE58D0004          @ 0239A8A4
    .word    0xEB0002E8          @ 0239A8A8
    .word    0xEA00003F          @ 0239A8AC
    .word    0xE2850046          @ 0239A8B0
    .word    0xE28D2004          @ 0239A8B4
    .word    0xE2800C01          @ 0239A8B8
    .word    0xE3A01001          @ 0239A8BC
    .word    0xE1A0E00F          @ 0239A8C0
    .word    0xE12FFF14          @ 0239A8C4
    .word    0xE59D1004          @ 0239A8C8
    .word    0xE3A0001E          @ 0239A8CC
    .word    0xEB0002D2          @ 0239A8D0
    .word    0xEA000035          @ 0239A8D4
loc_0239A8D8:
    add      r0, r1, #0x600           @ 0239A8D8 060c81e2
    ldrh     r0, [r0]                 @ 0239A8DC b000d0e1
    mov      sl, #0                   @ 0239A8E0 00a0a0e3
    add      sb, r0, #0xcf            @ 0239A8E4 cf9080e2
    b        loc_0239A930             @ 0239A8E8 100000ea

@ ======================================================================
@ wifi_hw_0239A8EC  [arm]  addr=0x0239A8EC size=0x60  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239A8EC
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239A8EC:
    .arm
    mov      r0, sb                   @ 0239A8EC 0900a0e1
    mov      r1, fp                   @ 0239A8F0 0b10a0e1
    add      r2, sp, #0               @ 0239A8F4 00208de2
    str      r6, [sp, #4]             @ 0239A8F8 04608de5
    str      r6, [sp]                 @ 0239A8FC 00608de5
    mov      lr, pc                   @ 0239A900 0fe0a0e1
    bx       r4                       @ 0239A904 14ff2fe1
    .word    0xE0890005          @ 0239A908
    .word    0xE1A0100B          @ 0239A90C
    .word    0xE28D2004          @ 0239A910
    .word    0xE1A0E00F          @ 0239A914
    .word    0xE12FFF14          @ 0239A918
    .word    0xE59D0000          @ 0239A91C
    .word    0xE59D1004          @ 0239A920
    .word    0xEB0002BD          @ 0239A924
    .word    0xE289900F          @ 0239A928
    .word    0xE28AA001          @ 0239A92C
loc_0239A930:
    ldr      r0, [r7]                 @ 0239A930 000097e5
    add      r0, r0, #0x600           @ 0239A934 060c80e2
    ldrh     r0, [r0, #4]             @ 0239A938 b400d0e1
    cmp      sl, r0                   @ 0239A93C 00005ae1
    blo      wifi_hw_0239A8EC         @ 0239A940 e9ffff3a
    mov      sl, #0                   @ 0239A944 00a0a0e3
    b        loc_0239A99C             @ 0239A948 130000ea

@ ======================================================================
@ wifi_hw_0239A94C  [arm]  addr=0x0239A94C size=0x90  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239A94C
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239A94C:
    .arm
    str      r6, [sp, #4]             @ 0239A94C 04608de5
    mov      r0, sb                   @ 0239A950 0900a0e1
    mov      r1, fp                   @ 0239A954 0b10a0e1
    add      r2, sp, #4               @ 0239A958 04208de2
    mov      lr, pc                   @ 0239A95C 0fe0a0e1
    bx       r4                       @ 0239A960 14ff2fe1
    .word    0xE59D0004          @ 0239A964
    .word    0xE1A0100B          @ 0239A968
    .word    0xE1A00400          @ 0239A96C
    .word    0xE58D0004          @ 0239A970
    .word    0xE28D2004          @ 0239A974
    .word    0xE0890005          @ 0239A978
    .word    0xE1A0E00F          @ 0239A97C
    .word    0xE12FFF14          @ 0239A980
    .word    0xE59D0004          @ 0239A984
    .word    0xE3800805          @ 0239A988
    .word    0xE58D0004          @ 0239A98C
    .word    0xEB0002AE          @ 0239A990
    .word    0xE289900F          @ 0239A994
    .word    0xE28AA001          @ 0239A998
loc_0239A99C:
    ldr      r0, [r7]                 @ 0239A99C 000097e5
    add      r0, r0, #0x600           @ 0239A9A0 060c80e2
    ldrh     r0, [r0, #2]             @ 0239A9A4 b200d0e1
    cmp      sl, r0                   @ 0239A9A8 00005ae1
    blo      wifi_hw_0239A94C         @ 0239A9AC e6ffff3a
loc_0239A9B0:
    ldr      r1, [pc, #0x20]          @ 0239A9B0 20109fe5 | HW: WiFi hardware
    mov      r0, #3                   @ 0239A9B4 0300a0e3
    strh     r8, [r1]                 @ 0239A9B8 b080c1e1 | HW: WiFi hardware
    strh     r0, [r1, #8]             @ 0239A9BC b800c1e1 | HW: WiFi hardware
    mov      r0, #0                   @ 0239A9C0 0000a0e3
loc_0239A9C4:
    pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0239A9C4 fe4fbde8
    bx       lr                       @ 0239A9C8 1eff2fe1
    .word    0x0380FFF4          @ 0239A9CC
    .word    0x027F5C60          @ 0239A9D0
    .word    0x027F5C00          @ 0239A9D4
    .word    0x04808040          @ 0239A9D8 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239A9DC  [arm]  addr=0x0239A9DC size=0x40  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239AA1C
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_0239A9DC:
    .arm
    push     {r3, lr}                 @ 0239A9DC 08402de9
    ldr      r1, [pc, #0x30]          @ 0239A9E0 30109fe5
    ldrh     r2, [r0]                 @ 0239A9E4 b020d0e1
    ldr      r3, [r1]                 @ 0239A9E8 003091e5
    add      r1, r3, #0x300           @ 0239A9EC 031c83e2
    strh     r2, [r1, #0xa4]          @ 0239A9F0 b42ac1e1
    ldrh     r1, [r0, #2]             @ 0239A9F4 b210d0e1
    ldrh     r0, [r0]                 @ 0239A9F8 b000d0e1
    add      r2, r3, #0x3a4           @ 0239A9FC e92f83e2
    orr      r0, r1, r0               @ 0239AA00 000081e1
    strh     r0, [r2, #2]             @ 0239AA04 b200c2e1
    bl       wifi_hw_0239AA1C         @ 0239AA08 030000eb
    mov      r0, #0                   @ 0239AA0C 0000a0e3
    pop      {r3, lr}                 @ 0239AA10 0840bde8
    bx       lr                       @ 0239AA14 1eff2fe1
    .word    0x0380FFF4          @ 0239AA18

@ ======================================================================
@ wifi_hw_0239AA1C  [arm]  addr=0x0239AA1C size=0x80  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_023A5AD0, sub_0239B3B0
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_0239AA1C:
    .arm
    push     {r3, lr}                 @ 0239AA1C 08402de9
    ldr      r0, [pc, #0x68]          @ 0239AA20 68009fe5
    add      r2, sp, #0               @ 0239AA24 00208de2
    str      r0, [sp]                 @ 0239AA28 00008de5
    mov      r0, #0x58                @ 0239AA2C 5800a0e3
    mov      r1, #2                   @ 0239AA30 0210a0e3
    bl       sub_023A5AD0             @ 0239AA34 252c00eb
    ldr      r0, [sp]                 @ 0239AA38 00009de5
    add      r0, r0, #2               @ 0239AA3C 020080e2
    add      r0, r0, #0x200           @ 0239AA40 020c80e2
    str      r0, [sp]                 @ 0239AA44 00008de5
    bl       sub_0239B3B0             @ 0239AA48 580200eb
    cmp      r0, #0x14                @ 0239AA4C 140050e3
    bne      loc_0239AA7C             @ 0239AA50 0900001a
    ldr      r1, [sp]                 @ 0239AA54 00109de5
    ldr      r0, [pc, #0x34]          @ 0239AA58 34009fe5 | HW: WiFi hardware
    sub      r1, r1, #0x61            @ 0239AA5C 611041e2
    sub      r1, r1, #0x6100          @ 0239AA60 611c41e2
    str      r1, [sp]                 @ 0239AA64 00108de5
    ldrh     r0, [r0]                 @ 0239AA68 b000d0e1
    tst      r0, #2                   @ 0239AA6C 020010e3
    subne    r0, r1, #0x60            @ 0239AA70 60004112
    subne    r0, r0, #0x6000          @ 0239AA74 060a4012
    strne    r0, [sp]                 @ 0239AA78 00008d15
loc_0239AA7C:
    ldr      r1, [sp]                 @ 0239AA7C 00109de5
    ldr      r0, [pc, #0x10]          @ 0239AA80 10009fe5 | HW: WiFi hardware
    strh     r1, [r0]                 @ 0239AA84 b010c0e1 | HW: WiFi hardware
    pop      {r3, lr}                 @ 0239AA88 0840bde8
    bx       lr                       @ 0239AA8C 1eff2fe1
    .word    0x0000E2E2          @ 0239AA90
    .word    0x048080BC          @ 0239AA94 | HW: WiFi hardware
    .word    0x04808140          @ 0239AA98 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239AA9C  [arm]  addr=0x0239AA9C size=0x70  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_02399FBC
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239AA9C:
    .arm
    push     {r3, lr}                 @ 0239AA9C 08402de9
    ldr      r1, [pc, #0x58]          @ 0239AAA0 58109fe5
    cmp      r0, #0                   @ 0239AAA4 000050e3
    ldr      r2, [r1]                 @ 0239AAA8 002091e5
    add      r1, r2, #0x300           @ 0239AAAC 031c82e2
    add      ip, r2, #0x31c           @ 0239AAB0 c7cf82e2
    strh     r0, [r1, #0x52]          @ 0239AAB4 b205c1e1
    ldrhne   r0, [ip, #0x12]          @ 0239AAB8 b201dc11
    cmpne    r0, #1                   @ 0239AABC 01005013
    ldrne    r1, [pc, #0x3c]          @ 0239AAC0 3c109f15 | HW: WiFi hardware
    ldrhne   r0, [r1]                 @ 0239AAC4 b000d111 | HW: WiFi hardware
    orrne    r0, r0, #0x40            @ 0239AAC8 40008013
    strhne   r0, [r1]                 @ 0239AACC b000c111 | HW: WiFi hardware
    bne      loc_0239AAF4             @ 0239AAD0 0700001a
    ldr      r3, [pc, #0x28]          @ 0239AAD4 28309fe5 | HW: WiFi hardware
    ldr      r0, [pc, #0x28]          @ 0239AAD8 28009fe5
    ldrh     r2, [r3]                 @ 0239AADC b020d3e1 | HW: WiFi hardware
    mov      r1, #0                   @ 0239AAE0 0010a0e3
    and      r0, r2, r0               @ 0239AAE4 000002e0
    strh     r0, [r3]                 @ 0239AAE8 b000c3e1 | HW: WiFi hardware
    ldrh     r0, [ip, #0x20]          @ 0239AAEC b002dce1
    bl       wifi_hw_02399FBC         @ 0239AAF0 31fdffeb
loc_0239AAF4:
    mov      r0, #0                   @ 0239AAF4 0000a0e3
    pop      {r3, lr}                 @ 0239AAF8 0840bde8
    bx       lr                       @ 0239AAFC 1eff2fe1
    .word    0x0380FFF4          @ 0239AB00
    .word    0x04808006          @ 0239AB04 | HW: WiFi hardware
    .word    0x0000FFBF          @ 0239AB08

@ ======================================================================
@ wifi_hw_0239AB0C  [arm]  addr=0x0239AB0C size=0x2C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
wifi_hw_0239AB0C:
    .arm
    ldr      r1, [pc, #0x1c]          @ 0239AB0C 1c109fe5
    ldr      r2, [pc, #0x1c]          @ 0239AB10 1c209fe5 | HW: WiFi hardware
    ldr      r1, [r1]                 @ 0239AB14 001091e5
    lsr      r3, r0, #1               @ 0239AB18 a030a0e1
    add      r1, r1, #0x300           @ 0239AB1C 031c81e2
    strh     r3, [r1, #0x54]          @ 0239AB20 b435c1e1
    strh     r0, [r2]                 @ 0239AB24 b000c2e1 | HW: WiFi hardware
    mov      r0, #0                   @ 0239AB28 0000a0e3
    bx       lr                       @ 0239AB2C 1eff2fe1
    .word    0x0380FFF4          @ 0239AB30
    .word    0x0480803C          @ 0239AB34 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239AB38  [arm]  addr=0x0239AB38 size=0x14  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239AB38:
    .arm
    ldr      r1, [pc, #8]             @ 0239AB38 08109fe5 | HW: WiFi hardware
    strh     r0, [r1]                 @ 0239AB3C b000c1e1 | HW: WiFi hardware
    mov      r0, #0                   @ 0239AB40 0000a0e3
    bx       lr                       @ 0239AB44 1eff2fe1
    .word    0x04808040          @ 0239AB48 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239AB4C  [arm]  addr=0x0239AB4C size=0x78  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239B450, wifi_hw_0239B420
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_0239AB4C:
    .arm
    push     {r4, lr}                 @ 0239AB4C 10402de9
    ldr      r0, [pc, #0x54]          @ 0239AB50 54009fe5
    ldr      r0, [r0]                 @ 0239AB54 000090e5
    add      r0, r0, #0x500           @ 0239AB58 050c80e2
    ldrh     r0, [r0, #0xfc]          @ 0239AB5C bc0fd0e1
    cmp      r0, #2                   @ 0239AB60 020050e3
    bne      loc_0239AB70             @ 0239AB64 0100001a
    ldr      r0, [pc, #0x40]          @ 0239AB68 40009fe5
    bl       wifi_hw_0239B450         @ 0239AB6C 370200eb
loc_0239AB70:
    ldr      r0, [pc, #0x3c]          @ 0239AB70 3c009fe5
    ldr      r4, [pc, #0x3c]          @ 0239AB74 3c409fe5 | HW: WiFi hardware
    strh     r0, [r4]                 @ 0239AB78 b000c4e1 | HW: WiFi hardware
    bl       #0x33ab124               @ 0239AB7C 684140eb
    ldrh     r1, [r4, #4]             @ 0239AB80 b410d4e1 | HW: WiFi hardware
    mov      r0, #0x1e                @ 0239AB84 1e00a0e3
    orr      r1, r1, #0x3f            @ 0239AB88 3f1081e3
    bl       wifi_hw_0239B420         @ 0239AB8C 230200eb
    ldr      r1, [pc, #0x24]          @ 0239AB90 24109fe5
    ldr      r0, [pc, #0x24]          @ 0239AB94 24009fe5 | HW: WiFi hardware
    strh     r1, [r4, #0x10]          @ 0239AB98 b011c4e1 | HW: WiFi hardware
    mov      r1, #1                   @ 0239AB9C 0110a0e3
    strh     r1, [r0]                 @ 0239ABA0 b010c0e1 | HW: WiFi hardware
    pop      {r4, lr}                 @ 0239ABA4 1040bde8
    bx       lr                       @ 0239ABA8 1eff2fe1
    .word    0x0380FFF4          @ 0239ABAC
    .word    0x0000C008          @ 0239ABB0
    .word    0x0000601E          @ 0239ABB4
    .word    0x04808158          @ 0239ABB8 | HW: WiFi hardware
    .word    0x0000800D          @ 0239ABBC
    .word    0x04808036          @ 0239ABC0 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239ABC4  [arm]  addr=0x0239ABC4 size=0xAC  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239B420, wifi_hw_0239B5EC
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239ABC4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239ABC4 f8402de9
    ldr      r5, [pc, #0x8c]          @ 0239ABC8 8c509fe5
    mov      r6, #0x1f40              @ 0239ABCC 7d6da0e3
    ldr      r2, [pc, #0x88]          @ 0239ABD0 88209fe5 | HW: WiFi hardware
    mov      r7, #0                   @ 0239ABD4 0070a0e3
    mov      r0, r6                   @ 0239ABD8 0600a0e1
    mov      r1, r5                   @ 0239ABDC 0510a0e1
    strh     r7, [r2]                 @ 0239ABE0 b070c2e1 | HW: WiFi hardware
    bl       #0x33ab044               @ 0239ABE4 164140eb
    ldr      r4, [pc, #0x74]          @ 0239ABE8 74409fe5 | HW: WiFi hardware
    ldr      r0, [pc, #0x74]          @ 0239ABEC 74009fe5
    strh     r7, [r4]                 @ 0239ABF0 b070c4e1 | HW: WiFi hardware
    ldr      r0, [r0]                 @ 0239ABF4 000090e5
    add      r0, r0, #0x500           @ 0239ABF8 050c80e2
    ldrh     r0, [r0, #0xfc]          @ 0239ABFC bc0fd0e1
    cmp      r0, #2                   @ 0239AC00 020050e3
    beq      loc_0239AC14             @ 0239AC04 0200000a
    cmp      r0, #3                   @ 0239AC08 030050e3
    beq      loc_0239AC50             @ 0239AC0C 0f00000a
    b        loc_0239AC54             @ 0239AC10 0f0000ea
loc_0239AC14:
    ldr      r0, [pc, #0x50]          @ 0239AC14 50009fe5
    strh     r0, [r4, #-0x10]         @ 0239AC18 b00144e1 | HW: WiFi hardware
    bl       #0x33ab124               @ 0239AC1C 404140eb
    ldrh     r7, [r4, #-0xc]          @ 0239AC20 bc7054e1 | HW: WiFi hardware
    mov      r4, #1                   @ 0239AC24 0140a0e3
    mov      r0, r4                   @ 0239AC28 0400a0e1
    and      r1, r7, #0x7f            @ 0239AC2C 7f1007e2
    bl       wifi_hw_0239B420         @ 0239AC30 fa0100eb
    mov      r0, r4                   @ 0239AC34 0400a0e1
    mov      r1, r7                   @ 0239AC38 0710a0e1
    bl       wifi_hw_0239B420         @ 0239AC3C f70100eb
    mov      r1, r5                   @ 0239AC40 0510a0e1
    add      r0, r6, #0x7d00          @ 0239AC44 7d0c86e2
    bl       #0x33ab044               @ 0239AC48 fd4040eb
    b        loc_0239AC50             @ 0239AC4C ffffffea
loc_0239AC50:
    bl       wifi_hw_0239B5EC         @ 0239AC50 650200eb
loc_0239AC54:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239AC54 f840bde8
    bx       lr                       @ 0239AC58 1eff2fe1
    .word    0x027EB8F0          @ 0239AC5C
    .word    0x04808036          @ 0239AC60 | HW: WiFi hardware
    .word    0x04808168          @ 0239AC64 | HW: WiFi hardware
    .word    0x0380FFF4          @ 0239AC68
    .word    0x00006001          @ 0239AC6C

@ ======================================================================
@ wifi_hw_0239AC70  [arm]  addr=0x0239AC70 size=0x64  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_0239AC70:
    .arm
    push     {r4, r5, r6, lr}         @ 0239AC70 70402de9
    ldr      r2, [pc, #0x50]          @ 0239AC74 50209fe5
    ldr      r1, [pc, #0x50]          @ 0239AC78 50109fe5
    ldr      r2, [r2]                 @ 0239AC7C 002092e5
    mov      r6, r0                   @ 0239AC80 0060a0e1
    add      r5, r2, #0x31c           @ 0239AC84 c75f82e2
    cmp      r6, r1                   @ 0239AC88 010056e1
    strheq   r1, [r5, #0x1c]          @ 0239AC8C bc11c501
    add      r4, r2, #0x344           @ 0239AC90 d14f82e2
    strheq   r1, [r4, #0x8c]          @ 0239AC94 bc18c401
    beq      loc_0239ACC0             @ 0239AC98 0800000a
    ldrh     r0, [r4, #0x6e]          @ 0239AC9C be06d4e1
    mov      r1, #0x64                @ 0239ACA0 6410a0e3
    mul      r0, r6, r0               @ 0239ACA4 960000e0
    bl       #0x33ab638               @ 0239ACA8 624240eb
    cmp      r0, #0x10000             @ 0239ACAC 010850e3
    movhi    r0, #5                   @ 0239ACB0 0500a083
    bhi      loc_0239ACC4             @ 0239ACB4 0200008a
    strh     r6, [r5, #0x1c]          @ 0239ACB8 bc61c5e1
    strh     r0, [r4, #0x8c]          @ 0239ACBC bc08c4e1
loc_0239ACC0:
    mov      r0, #0                   @ 0239ACC0 0000a0e3
loc_0239ACC4:
    pop      {r4, r5, r6, lr}         @ 0239ACC4 7040bde8
    bx       lr                       @ 0239ACC8 1eff2fe1
    .word    0x0380FFF4          @ 0239ACCC
    .word    0x0000FFFF          @ 0239ACD0

@ ======================================================================
@ wifi_hw_0239ACD4  [arm]  addr=0x0239ACD4 size=0x50  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239ACD4:
    .arm
    ldr      r1, [pc, #0x3c]          @ 0239ACD4 3c109fe5
    mov      r2, #1                   @ 0239ACD8 0120a0e3
    ldr      r0, [r1]                 @ 0239ACDC 000091e5
    add      r0, r0, #0x300           @ 0239ACE0 030c80e2
    strh     r2, [r0, #0xea]          @ 0239ACE4 ba2ec0e1
    ldr      r0, [r1]                 @ 0239ACE8 000091e5
    add      r0, r0, #0x400           @ 0239ACEC 010b80e2
    ldrh     r0, [r0, #0x68]          @ 0239ACF0 b806d0e1
    cmp      r0, #0                   @ 0239ACF4 000050e3
    ldreq    r3, [pc, #0x1c]          @ 0239ACF8 1c309f05 | HW: WiFi hardware
    ldreq    r0, [pc, #0x1c]          @ 0239ACFC 1c009f05
    ldrheq   r2, [r3]                 @ 0239AD00 b020d301 | HW: WiFi hardware
    moveq    r1, #0                   @ 0239AD04 0010a003
    andeq    r0, r2, r0               @ 0239AD08 00000200
    strheq   r0, [r3]                 @ 0239AD0C b000c301 | HW: WiFi hardware
    strheq   r1, [r3, #0x10]          @ 0239AD10 b011c301 | HW: WiFi hardware
    bx       lr                       @ 0239AD14 1eff2fe1
    .word    0x0380FFF4          @ 0239AD18
    .word    0x04808038          @ 0239AD1C | HW: WiFi hardware
    .word    0x0000FFFD          @ 0239AD20

@ ======================================================================
@ wifi_hw_0239AD24  [arm]  addr=0x0239AD24 size=0x30  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239AD24:
    .arm
    ldr      r0, [pc, #0x20]          @ 0239AD24 20009fe5
    ldr      r1, [pc, #0x20]          @ 0239AD28 20109fe5 | HW: WiFi hardware
    ldr      r0, [r0]                 @ 0239AD2C 000090e5
    mov      r2, #0                   @ 0239AD30 0020a0e3
    add      r0, r0, #0x300           @ 0239AD34 030c80e2
    strh     r2, [r0, #0xea]          @ 0239AD38 ba2ec0e1
    ldrh     r0, [r1]                 @ 0239AD3C b000d1e1 | HW: WiFi hardware
    orr      r0, r0, #2               @ 0239AD40 020080e3
    strh     r0, [r1]                 @ 0239AD44 b000c1e1 | HW: WiFi hardware
    bx       lr                       @ 0239AD48 1eff2fe1
    .word    0x0380FFF4          @ 0239AD4C
    .word    0x04808038          @ 0239AD50 | HW: WiFi hardware

@ ======================================================================
@ sub_0239AD54  [arm]  addr=0x0239AD54 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239AD54:
    .arm
    push     {r3, r4, r5, lr}         @ 0239AD54 38402de9
    ldr      r2, [pc, #0x34]          @ 0239AD58 34209fe5
    mov      r5, r0                   @ 0239AD5C 0050a0e1
    ldr      r0, [r2]                 @ 0239AD60 000092e5
    cmp      r5, #0x80                @ 0239AD64 800055e3
    add      r4, r0, #0x344           @ 0239AD68 d14f80e2
    movhi    r0, #4                   @ 0239AD6C 0400a083
    bhi      loc_0239AD8C             @ 0239AD70 0500008a
    mov      r0, r1                   @ 0239AD74 0100a0e1
    ldr      r1, [r4, #0x9c]          @ 0239AD78 9c1094e5
    add      r2, r5, #1               @ 0239AD7C 012085e2
    bl       #0x33ae620               @ 0239AD80 264e40eb
    strh     r5, [r4, #0xa0]          @ 0239AD84 b05ac4e1
    mov      r0, #0                   @ 0239AD88 0000a0e3
loc_0239AD8C:
    pop      {r3, r4, r5, lr}         @ 0239AD8C 3840bde8
    bx       lr                       @ 0239AD90 1eff2fe1
    .word    0x0380FFF4          @ 0239AD94

@ ======================================================================
@ sub_0239AD98  [arm]  addr=0x0239AD98 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_write8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239AD98:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0239AD98 f0412de9
    ldr      r2, [pc, #0x9c]          @ 0239AD9C 9c209fe5
    mov      r4, r0                   @ 0239ADA0 0040a0e1
    ldr      r0, [r2]                 @ 0239ADA4 000092e5
    mov      r8, r1                   @ 0239ADA8 0180a0e1
    cmp      r4, #0x80                @ 0239ADAC 800054e3
    add      r5, r0, #0x344           @ 0239ADB0 d15f80e2
    movhi    r0, #4                   @ 0239ADB4 0400a083
    bhi      loc_0239AE38             @ 0239ADB8 1e00008a
    cmp      r4, #0                   @ 0239ADBC 000054e3
    beq      loc_0239AE28             @ 0239ADC0 1800000a
    ldrh     r0, [r5, #0xa2]          @ 0239ADC4 b20ad5e1
    tst      r0, #1                   @ 0239ADC8 010010e3
    beq      loc_0239AE18             @ 0239ADCC 1100000a
    ldr      r6, [r5, #0x9c]          @ 0239ADD0 9c6095e5
    mov      r1, #0xff                @ 0239ADD4 ff10a0e3
    mov      r0, r6                   @ 0239ADD8 0600a0e1
    bl       wifi_ram_write8          @ 0239ADDC 4f0300eb
    add      r6, r6, #1               @ 0239ADE0 016086e2
    mov      r7, #0                   @ 0239ADE4 0070a0e3
    b        loc_0239AE0C             @ 0239ADE8 070000ea

@ ======================================================================
@ sub_0239ADEC  [arm]  addr=0x0239ADEC size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_0239ADEC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239ADEC:
    .arm
    mov      r0, r8                   @ 0239ADEC 0800a0e1
    bl       wifi_ram_read8           @ 0239ADF0 550300eb
    mov      r1, r0                   @ 0239ADF4 0010a0e1
    mov      r0, r6                   @ 0239ADF8 0600a0e1
    bl       wifi_ram_write8          @ 0239ADFC 470300eb
    add      r6, r6, #1               @ 0239AE00 016086e2
    add      r8, r8, #1               @ 0239AE04 018088e2
    add      r7, r7, #1               @ 0239AE08 017087e2
loc_0239AE0C:
    cmp      r7, r4                   @ 0239AE0C 040057e1
    blo      sub_0239ADEC             @ 0239AE10 f5ffff3a
    b        loc_0239AE28             @ 0239AE14 030000ea
loc_0239AE18:
    ldr      r1, [r5, #0x9c]          @ 0239AE18 9c1095e5
    mov      r0, r8                   @ 0239AE1C 0800a0e1
    add      r2, r4, #1               @ 0239AE20 012084e2
    bl       #0x33ae620               @ 0239AE24 fd4d40eb
loc_0239AE28:
    strh     r4, [r5, #0xa0]          @ 0239AE28 b04ac5e1
    mov      r0, #1                   @ 0239AE2C 0100a0e3
    strh     r0, [r5, #0xa4]          @ 0239AE30 b40ac5e1
    mov      r0, #0                   @ 0239AE34 0000a0e3
loc_0239AE38:
    pop      {r4, r5, r6, r7, r8, lr} @ 0239AE38 f041bde8
    bx       lr                       @ 0239AE3C 1eff2fe1
    .word    0x0380FFF4          @ 0239AE40
    .word    0xE59F302C          @ 0239AE44
    .word    0xE59F202C          @ 0239AE48
    .word    0xE5931000          @ 0239AE4C
    .word    0xE2811C03          @ 0239AE50
    .word    0xE1C10ABE          @ 0239AE54
    .word    0xE1C200B0          @ 0239AE58
    .word    0xE5931000          @ 0239AE5C
    .word    0xE2811C03          @ 0239AE60
    .word    0xE1D113BA          @ 0239AE64
    .word    0xE1A01C01          @ 0239AE68
    .word    0xE1B01FA1          @ 0239AE6C
    .word    0x114200B2          @ 0239AE70
    .word    0xE12FFF1E          @ 0239AE74
    .word    0x0380FFF4          @ 0239AE78
    .word    0x0480802A          @ 0239AE7C | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239AE80  [arm]  addr=0x0239AE80 size=0x54  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_023A1A94, wifi_hw_0239CA18
@   - Called from 6 known site(s)
@ ======================================================================
wifi_hw_0239AE80:
    .arm
    push     {r3, r4, r5, lr}         @ 0239AE80 38402de9
    ldr      r0, [pc, #0x40]          @ 0239AE84 40009fe5
    mov      r4, #0                   @ 0239AE88 0040a0e3
    ldr      r0, [r0]                 @ 0239AE8C 000090e5
    add      r5, r0, #0x344           @ 0239AE90 d15f80e2
    strh     r4, [r5, #0x6a]          @ 0239AE94 ba46c5e1
    bl       #0x33ab0b8               @ 0239AE98 864040eb
    ldr      r0, [pc, #0x2c]          @ 0239AE9C 2c009fe5 | HW: WiFi hardware
    strh     r4, [r0]                 @ 0239AEA0 b040c0e1 | HW: WiFi hardware
    ldrh     r0, [r5, #0x88]          @ 0239AEA4 b808d5e1
    cmp      r0, #0                   @ 0239AEA8 000050e3
    beq      loc_0239AEC4             @ 0239AEAC 0400000a
    bl       wifi_hw_023A1A94         @ 0239AEB0 f71a00eb
    ldrh     r0, [r5, #0x88]          @ 0239AEB4 b808d5e1
    mov      r1, #0x20                @ 0239AEB8 2010a0e3
    bl       wifi_hw_0239CA18         @ 0239AEBC d50600eb
    strh     r4, [r5, #0x88]          @ 0239AEC0 b848c5e1
loc_0239AEC4:
    pop      {r3, r4, r5, lr}         @ 0239AEC4 3840bde8
    bx       lr                       @ 0239AEC8 1eff2fe1
    .word    0x0380FFF4          @ 0239AECC
    .word    0x0480802A          @ 0239AED0 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239AED4  [arm]  addr=0x0239AED4 size=0x24  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239AED4:
    .arm
    ldr      r0, [pc, #0x14]          @ 0239AED4 14009fe5
    ldr      r1, [pc, #0x14]          @ 0239AED8 14109fe5 | HW: WiFi hardware
    ldr      r0, [r0]                 @ 0239AEDC 000090e5
    add      r0, r0, #0x300           @ 0239AEE0 030c80e2
    ldrh     r0, [r0, #0xae]          @ 0239AEE4 be0ad0e1
    strh     r0, [r1]                 @ 0239AEE8 b000c1e1 | HW: WiFi hardware
    bx       lr                       @ 0239AEEC 1eff2fe1
    .word    0x0380FFF4          @ 0239AEF0
    .word    0x04808028          @ 0239AEF4 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239AEF8  [arm]  addr=0x0239AEF8 size=0x24  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239AEF8:
    .arm
    push     {r3, lr}                 @ 0239AEF8 08402de9
    ldr      r0, [pc, #0x14]          @ 0239AEFC 14009fe5 | HW: WiFi hardware
    ldrh     r0, [r0]                 @ 0239AF00 b000d0e1
    tst      r0, #0x8000              @ 0239AF04 020910e3
    bne      loc_0239AF10             @ 0239AF08 0000001a
    bl       #0x33ab0b8               @ 0239AF0C 694040eb
loc_0239AF10:
    pop      {r3, lr}                 @ 0239AF10 0840bde8
    bx       lr                       @ 0239AF14 1eff2fe1
    .word    0x04808094          @ 0239AF18 | HW: WiFi hardware

@ ======================================================================
@ sub_0239AF1C  [arm]  addr=0x0239AF1C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 23 known site(s)
@ ======================================================================
sub_0239AF1C:
    .arm
    ldrh     r2, [r1]                 @ 0239AF1C b020d1e1
    strh     r2, [r0]                 @ 0239AF20 b020c0e1
    ldrh     r2, [r1, #2]             @ 0239AF24 b220d1e1
    strh     r2, [r0, #2]             @ 0239AF28 b220c0e1
    ldrh     r1, [r1, #4]             @ 0239AF2C b410d1e1
    strh     r1, [r0, #4]             @ 0239AF30 b410c0e1
    bx       lr                       @ 0239AF34 1eff2fe1

@ ======================================================================
@ sub_0239AF38  [arm]  addr=0x0239AF38 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239AF38:
    .arm
    ldrh     r3, [r1]                 @ 0239AF38 b030d1e1
    strh     r3, [r0]                 @ 0239AF3C b030c0e1
    ldrh     r3, [r1, #2]             @ 0239AF40 b230d1e1
    strh     r3, [r0, #2]             @ 0239AF44 b230c0e1
    ldrh     r1, [r1, #4]             @ 0239AF48 b410d1e1
    strh     r1, [r0, #4]             @ 0239AF4C b410c0e1
    ldrh     r1, [r2]                 @ 0239AF50 b010d2e1
    strh     r1, [r0, #6]             @ 0239AF54 b610c0e1
    ldrh     r1, [r2, #2]             @ 0239AF58 b210d2e1
    strh     r1, [r0, #8]             @ 0239AF5C b810c0e1
    ldrh     r1, [r2, #4]             @ 0239AF60 b410d2e1
    strh     r1, [r0, #0xa]           @ 0239AF64 ba10c0e1
    bx       lr                       @ 0239AF68 1eff2fe1

@ ======================================================================
@ sub_0239AF6C  [arm]  addr=0x0239AF6C size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0239AF6C:
    .arm
    ldrh     ip, [r1]                 @ 0239AF6C b0c0d1e1
    strh     ip, [r0]                 @ 0239AF70 b0c0c0e1
    ldrh     ip, [r1, #2]             @ 0239AF74 b2c0d1e1
    strh     ip, [r0, #2]             @ 0239AF78 b2c0c0e1
    ldrh     r1, [r1, #4]             @ 0239AF7C b410d1e1
    strh     r1, [r0, #4]             @ 0239AF80 b410c0e1
    ldrh     r1, [r2]                 @ 0239AF84 b010d2e1
    strh     r1, [r0, #6]             @ 0239AF88 b610c0e1
    ldrh     r1, [r2, #2]             @ 0239AF8C b210d2e1
    strh     r1, [r0, #8]             @ 0239AF90 b810c0e1
    ldrh     r1, [r2, #4]             @ 0239AF94 b410d2e1
    strh     r1, [r0, #0xa]           @ 0239AF98 ba10c0e1
    ldrh     r1, [r3]                 @ 0239AF9C b010d3e1
    strh     r1, [r0, #0xc]           @ 0239AFA0 bc10c0e1
    ldrh     r1, [r3, #2]             @ 0239AFA4 b210d3e1
    strh     r1, [r0, #0xe]           @ 0239AFA8 be10c0e1
    ldrh     r1, [r3, #4]             @ 0239AFAC b410d3e1
    strh     r1, [r0, #0x10]          @ 0239AFB0 b011c0e1
    bx       lr                       @ 0239AFB4 1eff2fe1

@ ======================================================================
@ wifi_hw_0239AFB8  [arm]  addr=0x0239AFB8 size=0x2C  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239AFE4
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239AFB8:
    .arm
    push     {r3, lr}                 @ 0239AFB8 08402de9
    bl       wifi_hw_0239AFE4         @ 0239AFBC 080000eb
    ldr      r1, [pc, #0x18]          @ 0239AFC0 18109fe5
    mov      r0, #0                   @ 0239AFC4 0000a0e3
    ldr      r1, [r1]                 @ 0239AFC8 001091e5
    mov      r2, #0xb4                @ 0239AFCC b420a0e3
    add      r1, r1, #0x540           @ 0239AFD0 151d81e2
    bl       #0x33ae63c               @ 0239AFD4 984d40eb
    pop      {r3, lr}                 @ 0239AFD8 0840bde8
    bx       lr                       @ 0239AFDC 1eff2fe1
    .word    0x0380FFF4          @ 0239AFE0

@ ======================================================================
@ wifi_hw_0239AFE4  [arm]  addr=0x0239AFE4 size=0x1F8  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
wifi_hw_0239AFE4:
    .arm
    ldr      r1, [pc, #0x1e8]         @ 0239AFE4 e8119fe5
    ldr      r0, [pc, #0x1e8]         @ 0239AFE8 e8019fe5 | HW: WiFi hardware
    ldr      r1, [r1]                 @ 0239AFEC 001091e5
    ldrh     r2, [r0]                 @ 0239AFF0 b020d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x590]         @ 0239AFF4 903591e5
    and      r2, r2, #0xff            @ 0239AFF8 ff2002e2
    add      r2, r3, r2               @ 0239AFFC 022083e0
    str      r2, [r1, #0x590]         @ 0239B000 902581e5
    ldrh     ip, [r0, #2]             @ 0239B004 b2c0d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x58c]         @ 0239B008 8c3591e5
    and      r2, ip, #0xff            @ 0239B00C ff200ce2
    add      r3, r3, ip, asr #8       @ 0239B010 4c3483e0
    str      r3, [r1, #0x58c]         @ 0239B014 8c3581e5
    ldr      r3, [r1, #0x59c]         @ 0239B018 9c3591e5
    add      r2, r3, r2               @ 0239B01C 022083e0
    str      r2, [r1, #0x59c]         @ 0239B020 9c2581e5
    ldrh     ip, [r0, #4]             @ 0239B024 b4c0d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x598]         @ 0239B028 983591e5
    and      r2, ip, #0xff            @ 0239B02C ff200ce2
    add      r3, r3, ip, asr #8       @ 0239B030 4c3483e0
    str      r3, [r1, #0x598]         @ 0239B034 983581e5
    ldr      r3, [r1, #0x594]         @ 0239B038 943591e5
    add      r2, r3, r2               @ 0239B03C 022083e0
    str      r2, [r1, #0x594]         @ 0239B040 942581e5
    ldrh     ip, [r0, #6]             @ 0239B044 b6c0d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x5a0]         @ 0239B048 a03591e5
    and      r2, ip, #0xff            @ 0239B04C ff200ce2
    add      r3, r3, ip, asr #8       @ 0239B050 4c3483e0
    str      r3, [r1, #0x5a0]         @ 0239B054 a03581e5
    ldr      r3, [r1, #0x578]         @ 0239B058 783591e5
    add      r2, r3, r2               @ 0239B05C 022083e0
    str      r2, [r1, #0x578]         @ 0239B060 782581e5
    ldrh     r2, [r0, #8]             @ 0239B064 b820d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x588]         @ 0239B068 883591e5
    and      r2, r2, #0xff            @ 0239B06C ff2002e2
    add      r2, r3, r2               @ 0239B070 022083e0
    str      r2, [r1, #0x588]         @ 0239B074 882581e5
    ldrh     r2, [r0, #0xa]           @ 0239B078 ba20d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x560]         @ 0239B07C 603591e5
    and      r2, r2, #0xff            @ 0239B080 ff2002e2
    add      r2, r3, r2               @ 0239B084 022083e0
    str      r2, [r1, #0x560]         @ 0239B088 602581e5
    ldrh     ip, [r0, #0xc]           @ 0239B08C bcc0d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x570]         @ 0239B090 703591e5
    and      r2, ip, #0xff            @ 0239B094 ff200ce2
    add      r3, r3, ip, asr #8       @ 0239B098 4c3483e0
    str      r3, [r1, #0x570]         @ 0239B09C 703581e5
    ldr      r3, [r1, #0x584]         @ 0239B0A0 843591e5
    add      r2, r3, r2               @ 0239B0A4 022083e0
    str      r2, [r1, #0x584]         @ 0239B0A8 842581e5
    ldrh     ip, [r0, #0xe]           @ 0239B0AC bec0d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x57c]         @ 0239B0B0 7c3591e5
    and      r2, ip, #0xff            @ 0239B0B4 ff200ce2
    add      r2, r3, r2               @ 0239B0B8 022083e0
    str      r2, [r1, #0x57c]         @ 0239B0BC 7c2581e5
    ldr      r2, [r1, #0x580]         @ 0239B0C0 802591e5
    add      r2, r2, ip, asr #8       @ 0239B0C4 4c2482e0
    str      r2, [r1, #0x580]         @ 0239B0C8 802581e5
    ldrh     r2, [r0, #0x10]          @ 0239B0CC b021d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x54c]         @ 0239B0D0 4c3591e5
    and      r2, r2, #0xff            @ 0239B0D4 ff2002e2
    add      r2, r3, r2               @ 0239B0D8 022083e0
    str      r2, [r1, #0x54c]         @ 0239B0DC 4c2581e5
    ldrh     r3, [r0, #0x20]          @ 0239B0E0 b032d0e1 | HW: WiFi hardware
    ldr      r2, [r1, #0x5b8]         @ 0239B0E4 b82591e5
    add      r2, r2, r3, asr #8       @ 0239B0E8 432482e0
    str      r2, [r1, #0x5b8]         @ 0239B0EC b82581e5
    ldrh     ip, [r0, #0x22]          @ 0239B0F0 b2c2d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x5bc]         @ 0239B0F4 bc3591e5
    and      r2, ip, #0xff            @ 0239B0F8 ff200ce2
    add      r2, r3, r2               @ 0239B0FC 022083e0
    str      r2, [r1, #0x5bc]         @ 0239B100 bc2581e5
    ldr      r2, [r1, #0x5c0]         @ 0239B104 c02591e5
    add      r2, r2, ip, asr #8       @ 0239B108 4c2482e0
    str      r2, [r1, #0x5c0]         @ 0239B10C c02581e5
    ldrh     ip, [r0, #0x24]          @ 0239B110 b4c2d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x5c4]         @ 0239B114 c43591e5
    and      r2, ip, #0xff            @ 0239B118 ff200ce2
    add      r2, r3, r2               @ 0239B11C 022083e0
    str      r2, [r1, #0x5c4]         @ 0239B120 c42581e5
    ldr      r2, [r1, #0x5c8]         @ 0239B124 c82591e5
    add      r2, r2, ip, asr #8       @ 0239B128 4c2482e0
    str      r2, [r1, #0x5c8]         @ 0239B12C c82581e5
    ldrh     ip, [r0, #0x26]          @ 0239B130 b6c2d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x5cc]         @ 0239B134 cc3591e5
    and      r2, ip, #0xff            @ 0239B138 ff200ce2
    add      r2, r3, r2               @ 0239B13C 022083e0
    str      r2, [r1, #0x5cc]         @ 0239B140 cc2581e5
    ldr      r2, [r1, #0x5d0]         @ 0239B144 d02591e5
    add      r2, r2, ip, asr #8       @ 0239B148 4c2482e0
    str      r2, [r1, #0x5d0]         @ 0239B14C d02581e5
    ldrh     ip, [r0, #0x28]          @ 0239B150 b8c2d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x5d4]         @ 0239B154 d43591e5
    and      r2, ip, #0xff            @ 0239B158 ff200ce2
    add      r2, r3, r2               @ 0239B15C 022083e0
    str      r2, [r1, #0x5d4]         @ 0239B160 d42581e5
    ldr      r2, [r1, #0x5d8]         @ 0239B164 d82591e5
    add      r2, r2, ip, asr #8       @ 0239B168 4c2482e0
    str      r2, [r1, #0x5d8]         @ 0239B16C d82581e5
    ldrh     ip, [r0, #0x2a]          @ 0239B170 bac2d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x5dc]         @ 0239B174 dc3591e5
    and      r2, ip, #0xff            @ 0239B178 ff200ce2
    add      r2, r3, r2               @ 0239B17C 022083e0
    str      r2, [r1, #0x5dc]         @ 0239B180 dc2581e5
    ldr      r2, [r1, #0x5e0]         @ 0239B184 e02591e5
    add      r2, r2, ip, asr #8       @ 0239B188 4c2482e0
    str      r2, [r1, #0x5e0]         @ 0239B18C e02581e5
    ldrh     ip, [r0, #0x2c]          @ 0239B190 bcc2d0e1 | HW: WiFi hardware
    ldr      r3, [r1, #0x5e4]         @ 0239B194 e43591e5
    and      r2, ip, #0xff            @ 0239B198 ff200ce2
    add      r2, r3, r2               @ 0239B19C 022083e0
    str      r2, [r1, #0x5e4]         @ 0239B1A0 e42581e5
    ldr      r2, [r1, #0x5e8]         @ 0239B1A4 e82591e5
    add      r2, r2, ip, asr #8       @ 0239B1A8 4c2482e0
    str      r2, [r1, #0x5e8]         @ 0239B1AC e82581e5
    ldrh     r3, [r0, #0x2e]          @ 0239B1B0 be32d0e1 | HW: WiFi hardware
    ldr      r2, [r1, #0x5ec]         @ 0239B1B4 ec2591e5
    and      r0, r3, #0xff            @ 0239B1B8 ff0003e2
    add      r0, r2, r0               @ 0239B1BC 000082e0
    str      r0, [r1, #0x5ec]         @ 0239B1C0 ec0581e5
    ldr      r0, [r1, #0x5f0]         @ 0239B1C4 f00591e5
    add      r0, r0, r3, asr #8       @ 0239B1C8 430480e0
    str      r0, [r1, #0x5f0]         @ 0239B1CC f00581e5
    bx       lr                       @ 0239B1D0 1eff2fe1
    .word    0x0380FFF4          @ 0239B1D4
    .word    0x048081B0          @ 0239B1D8 | HW: WiFi hardware

@ ======================================================================
@ sub_0239B1DC  [arm]  addr=0x0239B1DC size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0239B2A0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239B1DC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0239B1DC f0472de9
    ldr      r2, [pc, #0xc0]          @ 0239B1E0 c0209fe5
    mov      sb, r0                   @ 0239B1E4 0090a0e1
    ldr      r0, [r2]                 @ 0239B1E8 000092e5
    mov      r8, r1                   @ 0239B1EC 0180a0e1
    cmp      sb, #0x20                @ 0239B1F0 200059e3
    add      r2, r0, #0x344           @ 0239B1F4 d12f80e2
    movhi    r0, #0                   @ 0239B1F8 0000a083
    bhi      thunk_0239B2A0           @ 0239B1FC 2700008a
    ldrh     r1, [r2, #0x1e]          @ 0239B200 be11d2e1
    cmp      r1, #0                   @ 0239B204 000051e3
    moveq    r0, #1                   @ 0239B208 0100a003
    beq      thunk_0239B2A0           @ 0239B20C 2300000a
    add      r0, r0, #0x400           @ 0239B210 010b80e2
    ldrh     r0, [r0, #4]             @ 0239B214 b400d0e1
    cmp      r0, #0x13                @ 0239B218 130050e3
    bne      loc_0239B234             @ 0239B21C 0400001a
    cmp      sb, r1                   @ 0239B220 010059e1
    movlo    r0, #0                   @ 0239B224 0000a033
    blo      thunk_0239B2A0           @ 0239B228 1c00003a
    mov      sb, r1                   @ 0239B22C 0190a0e1
    b        loc_0239B240             @ 0239B230 020000ea
loc_0239B234:
    cmp      sb, r1                   @ 0239B234 010059e1
    movne    r0, #0                   @ 0239B238 0000a013
    bne      thunk_0239B2A0           @ 0239B23C 1700001a
loc_0239B240:
    add      r5, r2, #0x20            @ 0239B240 205082e2
    add      r6, r2, #0x40            @ 0239B244 406082e2
    mov      r7, #0                   @ 0239B248 0070a0e3
    b        loc_0239B294             @ 0239B24C 100000ea

@ ======================================================================
@ sub_0239B250  [arm]  addr=0x0239B250 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, sub_0239B250
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239B250:
    .arm
    mov      r0, r6                   @ 0239B250 0600a0e1
    bl       wifi_ram_read8           @ 0239B254 3c0200eb
    mov      r4, r0                   @ 0239B258 0040a0e1
    mov      r0, r8                   @ 0239B25C 0800a0e1
    add      r6, r6, #1               @ 0239B260 016086e2
    bl       wifi_ram_read8           @ 0239B264 380200eb
    mov      sl, r0                   @ 0239B268 00a0a0e1
    mov      r0, r5                   @ 0239B26C 0500a0e1
    add      r8, r8, #1               @ 0239B270 018088e2
    bl       wifi_ram_read8           @ 0239B274 340200eb
    orr      r1, sl, r4               @ 0239B278 04108ae1
    orr      r0, r0, r4               @ 0239B27C 040080e1
    cmp      r1, r0                   @ 0239B280 000051e1
    add      r5, r5, #1               @ 0239B284 015085e2
    movne    r0, #0                   @ 0239B288 0000a013
    bne      thunk_0239B2A0           @ 0239B28C 0300001a
    add      r7, r7, #1               @ 0239B290 017087e2
loc_0239B294:
    cmp      r7, sb                   @ 0239B294 090057e1
    blo      sub_0239B250             @ 0239B298 ecffff3a
    mov      r0, #1                   @ 0239B29C 0100a0e3

@ ======================================================================
@ thunk_0239B2A0  [arm]  addr=0x0239B2A0 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239B2A0:
    .arm
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 0239B2A0 f047bde8
    bx       lr                       @ 0239B2A4 1eff2fe1
    .word    0x0380FFF4          @ 0239B2A8

@ ======================================================================
@ sub_0239B2AC  [arm]  addr=0x0239B2AC size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 15 known site(s)
@ ======================================================================
sub_0239B2AC:
    .arm
    ldrh     r3, [r0, #4]             @ 0239B2AC b430d0e1
    ldrh     r2, [r1, #4]             @ 0239B2B0 b420d1e1
    cmp      r3, r2                   @ 0239B2B4 020053e1
    ldrheq   r3, [r0, #2]             @ 0239B2B8 b230d001
    ldrheq   r2, [r1, #2]             @ 0239B2BC b220d101
    cmpeq    r3, r2                   @ 0239B2C0 02005301
    ldrheq   r2, [r0]                 @ 0239B2C4 b020d001
    ldrheq   r0, [r1]                 @ 0239B2C8 b000d101
    cmpeq    r2, r0                   @ 0239B2CC 00005201
    moveq    r0, #1                   @ 0239B2D0 0100a003
    movne    r0, #0                   @ 0239B2D4 0000a013
    bx       lr                       @ 0239B2D8 1eff2fe1

@ ======================================================================
@ sub_0239B2DC  [arm]  addr=0x0239B2DC size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0239B2DC:
    .arm
    ldr      r1, [pc, #0x14]          @ 0239B2DC 14109fe5
    mov      r2, #1                   @ 0239B2E0 0120a0e3
    ldr      r1, [r1]                 @ 0239B2E4 001091e5
    add      r1, r1, #0x300           @ 0239B2E8 031c81e2
    ldrh     r1, [r1, #0x2c]          @ 0239B2EC bc12d1e1
    and      r0, r1, r2, lsl r0       @ 0239B2F0 120001e0
    bx       lr                       @ 0239B2F4 1eff2fe1
    .word    0x0380FFF4          @ 0239B2F8

@ ======================================================================
@ sub_0239B2FC  [arm]  addr=0x0239B2FC size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239B2FC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0239B2FC f8432de9
    mov      r4, r0                   @ 0239B300 0040a0e1
    mov      sb, r1                   @ 0239B304 0190a0e1
    mov      r7, #0                   @ 0239B308 0070a0e3
    add      r0, r4, #1               @ 0239B30C 010084e2
    strh     r7, [sb]                 @ 0239B310 b070c9e1
    strh     r7, [sb, #2]             @ 0239B314 b270c9e1
    bl       wifi_ram_read8           @ 0239B318 0b0200eb
    add      r6, r4, #2               @ 0239B31C 026084e2
    ldr      r5, [pc, #0x84]          @ 0239B320 84509fe5
    mov      r8, r0                   @ 0239B324 0080a0e1
    mov      r4, #1                   @ 0239B328 0140a0e3
    b        loc_0239B39C             @ 0239B32C 1a0000ea

@ ======================================================================
@ sub_0239B330  [arm]  addr=0x0239B330 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, sub_0239B330
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239B330:
    .arm
    add      r0, r6, r7               @ 0239B330 070086e0
    bl       wifi_ram_read8           @ 0239B334 040200eb
    and      r1, r0, #0x7f            @ 0239B338 7f1000e2
    sub      r1, r1, #1               @ 0239B33C 011041e2
    cmp      r1, #0x78                @ 0239B340 780051e3
    bhs      loc_0239B37C             @ 0239B344 0c00002a
    lsl      r1, r1, #1               @ 0239B348 8110a0e1
    ldrh     r1, [r5, r1]             @ 0239B34C b11095e1
    cmp      r1, #0xff                @ 0239B350 ff0051e3
    beq      loc_0239B37C             @ 0239B354 0800000a
    ldrh     r2, [sb, #2]             @ 0239B358 b220d9e1
    lsl      r1, r4, r1               @ 0239B35C 1411a0e1
    tst      r0, #0x80                @ 0239B360 800010e3
    lsl      r1, r1, #0x10            @ 0239B364 0118a0e1
    ldrhne   r0, [sb]                 @ 0239B368 b000d911
    orr      r2, r2, r1, lsr #16      @ 0239B36C 212882e1
    strh     r2, [sb, #2]             @ 0239B370 b220c9e1
    orrne    r0, r0, r1, lsr #16      @ 0239B374 21088011
    b        loc_0239B394             @ 0239B378 050000ea
loc_0239B37C:
    ldrh     r1, [sb, #2]             @ 0239B37C b210d9e1
    tst      r0, #0x80                @ 0239B380 800010e3
    orr      r0, r1, #0x8000          @ 0239B384 020981e3
    strh     r0, [sb, #2]             @ 0239B388 b200c9e1
    ldrhne   r0, [sb]                 @ 0239B38C b000d911
    orrne    r0, r0, #0x8000          @ 0239B390 02098013
loc_0239B394:
    strhne   r0, [sb]                 @ 0239B394 b000c911
    add      r7, r7, #1               @ 0239B398 017087e2
loc_0239B39C:
    cmp      r7, r8                   @ 0239B39C 080057e1
    blo      sub_0239B330             @ 0239B3A0 e2ffff3a
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 0239B3A4 f843bde8
    bx       lr                       @ 0239B3A8 1eff2fe1
    .word    0x027F5FF4          @ 0239B3AC

@ ======================================================================
@ sub_0239B3B0  [arm]  addr=0x0239B3B0 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0239B3B0:
    .arm
    ldr      r0, [pc, #0x40]          @ 0239B3B0 40009fe5
    ldr      r0, [r0]                 @ 0239B3B4 000090e5
    add      r0, r0, #0x300           @ 0239B3B8 030c80e2
    ldrh     r1, [r0, #0x30]          @ 0239B3BC b013d0e1
    cmp      r1, #0                   @ 0239B3C0 000051e3
    beq      loc_0239B3D4             @ 0239B3C4 0200000a
    cmp      r1, #1                   @ 0239B3C8 010051e3
    beq      loc_0239B3E8             @ 0239B3CC 0500000a
    b        loc_0239B3F0             @ 0239B3D0 060000ea
loc_0239B3D4:
    ldrh     r0, [r0, #0xa4]          @ 0239B3D4 b40ad0e1
    tst      r0, #1                   @ 0239B3D8 010010e3
    beq      loc_0239B3F0             @ 0239B3DC 0300000a
    mov      r0, #0xa                 @ 0239B3E0 0a00a0e3
    bx       lr                       @ 0239B3E4 1eff2fe1
loc_0239B3E8:
    mov      r0, #0xa                 @ 0239B3E8 0a00a0e3
    bx       lr                       @ 0239B3EC 1eff2fe1
loc_0239B3F0:
    mov      r0, #0x14                @ 0239B3F0 1400a0e3
    bx       lr                       @ 0239B3F4 1eff2fe1
    .word    0x0380FFF4          @ 0239B3F8

@ ======================================================================
@ wifi_hw_0239B3FC  [arm]  addr=0x0239B3FC size=0x24  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 8 known site(s)
@ ======================================================================
wifi_hw_0239B3FC:
    .arm
    push     {r4, lr}                 @ 0239B3FC 10402de9
    ldr      r4, [pc, #0x14]          @ 0239B400 14409fe5 | HW: WiFi hardware
    orr      r0, r0, #0x6000          @ 0239B404 060a80e3
    strh     r0, [r4]                 @ 0239B408 b000c4e1 | HW: WiFi hardware
    bl       #0x33ab124               @ 0239B40C 443f40eb
    ldrh     r0, [r4, #4]             @ 0239B410 b400d4e1 | HW: WiFi hardware
    pop      {r4, lr}                 @ 0239B414 1040bde8
    bx       lr                       @ 0239B418 1eff2fe1
    .word    0x04808158          @ 0239B41C | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239B420  [arm]  addr=0x0239B420 size=0x30  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 11 known site(s)
@ ======================================================================
wifi_hw_0239B420:
    .arm
    push     {r3, lr}                 @ 0239B420 08402de9
    ldr      r2, [pc, #0x20]          @ 0239B424 20209fe5 | HW: WiFi hardware
    orr      r0, r0, #0x5000          @ 0239B428 050a80e3
    strh     r1, [r2]                 @ 0239B42C b010c2e1 | HW: WiFi hardware
    strh     r0, [r2, #-2]            @ 0239B430 b20042e1 | HW: WiFi hardware
    bl       #0x33ab124               @ 0239B434 3a3f40eb
    cmp      r0, #0                   @ 0239B438 000050e3
    mvnne    r0, #0                   @ 0239B43C 0000e013
    moveq    r0, #0                   @ 0239B440 0000a003
    pop      {r3, lr}                 @ 0239B444 0840bde8
    bx       lr                       @ 0239B448 1eff2fe1
    .word    0x0480815A          @ 0239B44C | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239B450  [arm]  addr=0x0239B450 size=0x20  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239B450:
    .arm
    ldr      r2, [pc, #0x10]          @ 0239B450 10209fe5 | HW: WiFi hardware
    ldr      ip, [pc, #0x10]          @ 0239B454 10c09fe5
    strh     r0, [r2]                 @ 0239B458 b000c2e1 | HW: WiFi hardware
    lsr      r1, r0, #0x10            @ 0239B45C 2018a0e1
    strh     r1, [r2, #-2]            @ 0239B460 b21042e1 | HW: WiFi hardware
    bx       ip                       @ 0239B464 1cff2fe1
    .word    0x0480817E          @ 0239B468 | HW: WiFi hardware
    .word    0x037FB288          @ 0239B46C

@ ======================================================================
@ sub_0239B470  [arm]  addr=0x0239B470 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239B470:
    .arm
    push     {r2, r3, r4, r5, r6, r7, r8, lr} @ 0239B470 fc412de9
    mov      r8, #0                   @ 0239B474 0080a0e3
    str      r8, [sp]                 @ 0239B478 00808de5
    mov      r7, r8                   @ 0239B47C 0870a0e1
    mov      r6, #0x64                @ 0239B480 6460a0e3
    add      r4, sp, #0               @ 0239B484 00408de2
    mov      r5, #1                   @ 0239B488 0150a0e3

@ ======================================================================
@ sub_0239B48C  [arm]  addr=0x0239B48C size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023A5AD0, sub_0239BBEC, sub_0239B48C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239B48C:
    .arm
    mov      r0, r6                   @ 0239B48C 0600a0e1
    mov      r1, r5                   @ 0239B490 0510a0e1
    mov      r2, r4                   @ 0239B494 0420a0e1
    bl       sub_023A5AD0             @ 0239B498 8c2900eb
    cmp      r7, #1                   @ 0239B49C 010057e3
    ldreq    r0, [sp]                 @ 0239B4A0 00009d05
    mov      r1, r8                   @ 0239B4A4 0810a0e1
    andeq    r0, r0, #0x80            @ 0239B4A8 80000002
    streq    r0, [sp]                 @ 0239B4AC 00008d05
    ldr      r0, [sp]                 @ 0239B4B0 00009de5
    and      r0, r0, #0xff            @ 0239B4B4 ff0000e2
    bl       sub_0239BBEC             @ 0239B4B8 cb0100eb
    add      r7, r7, #1               @ 0239B4BC 017087e2
    mov      r8, r0                   @ 0239B4C0 0080a0e1
    cmp      r7, #0x69                @ 0239B4C4 690057e3
    add      r6, r6, #1               @ 0239B4C8 016086e2
    blo      sub_0239B48C             @ 0239B4CC eeffff3a
    pop      {r2, r3, r4, r5, r6, r7, r8, lr} @ 0239B4D0 fc41bde8
    bx       lr                       @ 0239B4D4 1eff2fe1

@ ======================================================================
@ sub_0239B4D8  [arm]  addr=0x0239B4D8 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023A5AD0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239B4D8:
    .arm
    push     {r3, r4, r5, lr}         @ 0239B4D8 38402de9
    ldr      r1, [pc, #0x64]          @ 0239B4DC 64109fe5
    mov      r0, #0                   @ 0239B4E0 0000a0e3
    ldr      r1, [r1]                 @ 0239B4E4 001091e5
    mov      r2, #0x10                @ 0239B4E8 1020a0e3
    add      r1, r1, #0x1fc           @ 0239B4EC 7f1f81e2
    add      r5, r1, #0x400           @ 0239B4F0 015b81e2
    mov      r1, r5                   @ 0239B4F4 0510a0e1
    bl       #0x33ae608               @ 0239B4F8 424c40eb
    mov      r4, #1                   @ 0239B4FC 0140a0e3
    mov      r1, r4                   @ 0239B500 0410a0e1
    mov      r2, r5                   @ 0239B504 0520a0e1
    mov      r0, #0x40                @ 0239B508 4000a0e3
    bl       sub_023A5AD0             @ 0239B50C 6f2900eb
    mov      r1, r4                   @ 0239B510 0410a0e1
    add      r2, r5, #2               @ 0239B514 022085e2
    mov      r0, #0x41                @ 0239B518 4100a0e3
    bl       sub_023A5AD0             @ 0239B51C 6b2900eb
    mov      r1, r4                   @ 0239B520 0410a0e1
    add      r2, r5, #4               @ 0239B524 042085e2
    mov      r0, #0x42                @ 0239B528 4200a0e3
    bl       sub_023A5AD0             @ 0239B52C 672900eb
    mov      r1, r4                   @ 0239B530 0410a0e1
    add      r2, r5, #6               @ 0239B534 062085e2
    mov      r0, #0x43                @ 0239B538 4300a0e3
    bl       sub_023A5AD0             @ 0239B53C 632900eb
    pop      {r3, r4, r5, lr}         @ 0239B540 3840bde8
    bx       lr                       @ 0239B544 1eff2fe1
    .word    0x0380FFF4          @ 0239B548

@ ======================================================================
@ sub_0239B54C  [arm]  addr=0x0239B54C size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239B54C:
    .arm
    ldr      r2, [pc, #0x2c]          @ 0239B54C 2c209fe5
    mov      r3, #0                   @ 0239B550 0030a0e3

@ ======================================================================
@ sub_0239B554  [arm]  addr=0x0239B554 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239B554
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239B554:
    .arm
    lsl      r0, r3, #2               @ 0239B554 0301a0e1
    ldrh     r0, [r2, r0]             @ 0239B558 b00092e1
    add      r1, r2, r3, lsl #2       @ 0239B55C 031182e0
    add      r0, r0, #0x4800000       @ 0239B560 120580e2
    add      r3, r3, #1               @ 0239B564 013083e2
    ldrh     r1, [r1, #2]             @ 0239B568 b210d1e1
    add      r0, r0, #0x8000          @ 0239B56C 020980e2
    strh     r1, [r0]                 @ 0239B570 b010c0e1
    cmp      r3, #0x19                @ 0239B574 190053e3
    blo      sub_0239B554             @ 0239B578 f5ffff3a
    bx       lr                       @ 0239B57C 1eff2fe1
    .word    0x027F5F90          @ 0239B580

@ ======================================================================
@ wifi_hw_0239B584  [arm]  addr=0x0239B584 size=0x24  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239B584:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239B584 f8402de9
    ldr      r0, [pc, #0x58]          @ 0239B588 58009fe5 | HW: WiFi hardware
    mov      r1, #0x100               @ 0239B58C 011ca0e3
    strh     r1, [r0]                 @ 0239B590 b010c0e1 | HW: WiFi hardware
    mov      r6, #0                   @ 0239B594 0060a0e3
    str      r6, [sp]                 @ 0239B598 00608de5
    mov      r7, #0x64                @ 0239B59C 6470a0e3
    add      r4, sp, #0               @ 0239B5A0 00408de2
    mov      r5, #1                   @ 0239B5A4 0150a0e3

@ ======================================================================
@ wifi_hw_0239B5A8  [arm]  addr=0x0239B5A8 size=0x44  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_023A5AD0, wifi_hw_0239B420, wifi_hw_0239B5A8
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239B5A8:
    .arm
    mov      r0, r7                   @ 0239B5A8 0700a0e1
    mov      r1, r5                   @ 0239B5AC 0510a0e1
    mov      r2, r4                   @ 0239B5B0 0420a0e1
    bl       sub_023A5AD0             @ 0239B5B4 452900eb
    ldr      r1, [sp]                 @ 0239B5B8 00109de5
    mov      r0, r6                   @ 0239B5BC 0600a0e1
    bl       wifi_hw_0239B420         @ 0239B5C0 96ffffeb
    add      r6, r6, #1               @ 0239B5C4 016086e2
    cmp      r6, #0x69                @ 0239B5C8 690056e3
    add      r7, r7, #1               @ 0239B5CC 017087e2
    blo      wifi_hw_0239B5A8         @ 0239B5D0 f4ffff3a
    mov      r0, #0x5a                @ 0239B5D4 5a00a0e3
    mov      r1, #2                   @ 0239B5D8 0210a0e3
    bl       wifi_hw_0239B420         @ 0239B5DC 8fffffeb
    pop      {r3, r4, r5, r6, r7, lr} @ 0239B5E0 f840bde8
    bx       lr                       @ 0239B5E4 1eff2fe1
    .word    0x04808160          @ 0239B5E8 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239B5EC  [arm]  addr=0x0239B5EC size=0x2C  category=wifi_hw (inferred)
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239B5EC:
    .arm
    push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr} @ 0239B5EC fe432de9
    ldr      r0, [pc, #0x164]         @ 0239B5F0 64019fe5
    mov      sb, #0                   @ 0239B5F4 0090a0e3
    ldr      r0, [r0]                 @ 0239B5F8 000090e5
    ldr      r5, [pc, #0x15c]         @ 0239B5FC 5c519fe5
    add      r0, r0, #0x1fc           @ 0239B600 7f0f80e2
    str      sb, [sp]                 @ 0239B604 00908de5
    mov      r6, sb                   @ 0239B608 0960a0e1
    add      r4, r0, #0x400           @ 0239B60C 014b80e2
    add      r7, sp, #0               @ 0239B610 00708de2
    mov      r8, #2                   @ 0239B614 0280a0e3

@ ======================================================================
@ wifi_hw_0239B618  [arm]  addr=0x0239B618 size=0xAC  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_023A5AD0, wifi_hw_0239B618
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239B618:
    .arm
    lsl      r0, sb, #1               @ 0239B618 8900a0e1
    mov      r1, r8                   @ 0239B61C 0810a0e1
    mov      r2, r7                   @ 0239B620 0720a0e1
    add      r0, r0, #0x44            @ 0239B624 440080e2
    bl       sub_023A5AD0             @ 0239B628 282900eb
    lsl      r0, sb, #1               @ 0239B62C 8900a0e1
    ldrh     r0, [r5, r0]             @ 0239B630 b00095e1
    add      sb, sb, #1               @ 0239B634 019089e2
    add      r0, r0, #0x4800000       @ 0239B638 120580e2
    ldr      r1, [sp]                 @ 0239B63C 00109de5
    add      r0, r0, #0x8000          @ 0239B640 020980e2
    strh     r1, [r0]                 @ 0239B644 b010c0e1
    cmp      sb, #0x10                @ 0239B648 100059e3
    blo      wifi_hw_0239B618         @ 0239B64C f1ffff3a
    ldrh     r1, [r4, #2]             @ 0239B650 b210d4e1
    ldr      r0, [pc, #0x108]         @ 0239B654 08019fe5 | HW: WiFi hardware
    lsr      r2, r1, #7               @ 0239B658 a123a0e1
    lsl      r1, r2, #8               @ 0239B65C 0214a0e1
    str      r1, [sp, #4]             @ 0239B660 04108de5
    ldrh     r1, [r4, #2]             @ 0239B664 b210d4e1
    mov      r7, #0xce                @ 0239B668 ce70a0e3
    and      r1, r1, #0x7f            @ 0239B66C 7f1001e2
    orr      r1, r1, r2, lsl #8       @ 0239B670 021481e1
    str      r1, [sp, #4]             @ 0239B674 04108de5
    strh     r1, [r0]                 @ 0239B678 b010c0e1 | HW: WiFi hardware
    ldrh     r0, [r4, #2]             @ 0239B67C b200d4e1
    ldrh     r1, [r4]                 @ 0239B680 b010d4e1
    and      r0, r0, #0x7f            @ 0239B684 7f0000e2
    add      r2, r0, #7               @ 0239B688 072080e2
    asr      r0, r2, #2               @ 0239B68C 4201a0e1
    add      r0, r2, r0, lsr #29      @ 0239B690 a00e82e0
    ldrh     r8, [r4, #4]             @ 0239B694 b480d4e1
    cmp      r1, #3                   @ 0239B698 030051e3
    asr      sb, r0, #3               @ 0239B69C c091a0e1
    bne      loc_0239B704             @ 0239B6A0 1700001a
    add      r0, r8, #0xce            @ 0239B6A4 ce0088e2
    add      r2, r4, #8               @ 0239B6A8 082084e2
    mov      r1, #1                   @ 0239B6AC 0110a0e3
    bl       sub_023A5AD0             @ 0239B6B0 062900eb
    mov      sb, #0                   @ 0239B6B4 0090a0e3
    add      r4, sp, #4               @ 0239B6B8 04408de2
    mov      r5, #1                   @ 0239B6BC 0150a0e3
    b        loc_0239B6F8             @ 0239B6C0 0c0000ea

@ ======================================================================
@ wifi_hw_0239B6C4  [arm]  addr=0x0239B6C4 size=0xA4  category=wifi_hw (inferred)
@   - Contains a loop
@   - Calls: sub_023A5AD0, wifi_hw_0239B450, wifi_hw_0239B6C4
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239B6C4:
    .arm
    str      r6, [sp, #4]             @ 0239B6C4 04608de5
    mov      r0, r7                   @ 0239B6C8 0700a0e1
    mov      r1, r5                   @ 0239B6CC 0510a0e1
    mov      r2, r4                   @ 0239B6D0 0420a0e1
    bl       sub_023A5AD0             @ 0239B6D4 fd2800eb
    lsl      r0, sb, #8               @ 0239B6D8 0904a0e1
    ldr      r1, [sp, #4]             @ 0239B6DC 04109de5
    add      r0, r0, #0x50000         @ 0239B6E0 050880e2
    orr      r0, r1, r0               @ 0239B6E4 000081e1
    str      r0, [sp, #4]             @ 0239B6E8 04008de5
    bl       wifi_hw_0239B450         @ 0239B6EC 57ffffeb
    add      sb, sb, #1               @ 0239B6F0 019089e2
    add      r7, r7, #1               @ 0239B6F4 017087e2
loc_0239B6F8:
    cmp      sb, r8                   @ 0239B6F8 080059e1
    blo      wifi_hw_0239B6C4         @ 0239B6FC f0ffff3a
    b        loc_0239B754             @ 0239B700 130000ea
loc_0239B704:
    str      r6, [sp, #4]             @ 0239B704 04608de5
    add      r5, sp, #4               @ 0239B708 04508de2
    b        loc_0239B74C             @ 0239B70C 0e0000ea
loc_0239B710:
    mov      r0, r7                   @ 0239B710 0700a0e1
    mov      r1, sb                   @ 0239B714 0910a0e1
    mov      r2, r5                   @ 0239B718 0520a0e1
    bl       sub_023A5AD0             @ 0239B71C eb2800eb
    ldr      r0, [sp, #4]             @ 0239B720 04009de5
    bl       wifi_hw_0239B450         @ 0239B724 49ffffeb
    ldrh     r0, [r4]                 @ 0239B728 b000d4e1
    sub      r8, r8, #1               @ 0239B72C 018048e2
    cmp      r0, #2                   @ 0239B730 020050e3
    ldreq    r1, [sp, #4]             @ 0239B734 04109d05
    add      r7, r7, sb               @ 0239B738 097087e0
    lsreq    r0, r1, #0x12            @ 0239B73C 2109a001
    cmpeq    r0, #9                   @ 0239B740 09005003
    biceq    r0, r1, #0x7c00          @ 0239B744 1f0bc103
    streq    r0, [r4, #0xc]           @ 0239B748 0c008405
loc_0239B74C:
    cmp      r8, #0                   @ 0239B74C 000058e3
    bne      loc_0239B710             @ 0239B750 eeffff1a
loc_0239B754:
    pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr} @ 0239B754 fe43bde8
    bx       lr                       @ 0239B758 1eff2fe1
    .word    0x0380FFF4          @ 0239B75C
    .word    0x027F5EE0          @ 0239B760
    .word    0x04808184          @ 0239B764 | HW: WiFi hardware

@ ======================================================================
@ sub_0239B768  [arm]  addr=0x0239B768 size=0x64  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239B768:
    .arm
    push     {r4, lr}                 @ 0239B768 10402de9
    ldr      r0, [pc, #0x48]          @ 0239B76C 48009fe5
    ldr      r4, [r0]                 @ 0239B770 004090e5
    bl       #0x33adaa4               @ 0239B774 ca4840eb
    cmp      r0, #0                   @ 0239B778 000050e3
    addeq    r0, r4, #0x300           @ 0239B77C 030c8402
    ldrheq   r1, [r0, #0x3e]          @ 0239B780 be13d001
    orreq    r1, r1, #0x40            @ 0239B784 40108103
    strheq   r1, [r0, #0x3e]          @ 0239B788 be13c001
    beq      loc_0239B7B4             @ 0239B78C 0800000a
    add      r0, r4, #0x20c           @ 0239B790 830f84e2
    add      r0, r0, #0x400           @ 0239B794 010b80e2
    bl       #0x33adab4               @ 0239B798 c54840eb
    add      r0, r4, #0x238           @ 0239B79C 8e0f84e2
    add      r0, r0, #0x400           @ 0239B7A0 010b80e2
    bl       #0x33adab4               @ 0239B7A4 c24840eb
    add      r0, r4, #0x264           @ 0239B7A8 990f84e2
    add      r0, r0, #0x400           @ 0239B7AC 010b80e2
    bl       #0x33adab4               @ 0239B7B0 bf4840eb
loc_0239B7B4:
    pop      {r4, lr}                 @ 0239B7B4 1040bde8
    bx       lr                       @ 0239B7B8 1eff2fe1
    .word    0x0380FFF4          @ 0239B7BC
    .word    0xE3A01000          @ 0239B7C0
    .word    0xE5801000          @ 0239B7C4
    .word    0xE12FFF1E          @ 0239B7C8

@ ======================================================================
@ thunk_0239B7CC  [arm]  addr=0x0239B7CC size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239B7CC:
    .arm
    ldr      r1, [pc, #4]             @ 0239B7CC 04109fe5
    ldr      ip, [pc, #4]             @ 0239B7D0 04c09fe5
    bx       ip                       @ 0239B7D4 1cff2fe1
    .word    0x027EB8F0          @ 0239B7D8
    .word    0x037FB174          @ 0239B7DC

@ ======================================================================
@ sub_0239B7E0  [arm]  addr=0x0239B7E0 size=0x7C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239B7E0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 0239B7E0 f8412de9
    sub      sp, sp, #0xc             @ 0239B7E4 0cd04de2
    ldr      r5, [pc, #0x64]          @ 0239B7E8 64509fe5
    mov      r4, r0                   @ 0239B7EC 0040a0e1
    ldr      r0, [r5]                 @ 0239B7F0 000095e5
    mov      r6, r1                   @ 0239B7F4 0160a0e1
    add      r0, r0, #0x20c           @ 0239B7F8 830f80e2
    add      r0, r0, #0x400           @ 0239B7FC 010b80e2
    bl       #0x33adcc8               @ 0239B800 304940eb
    ldr      r0, [pc, #0x4c]          @ 0239B804 4c009fe5
    mov      r8, #0                   @ 0239B808 0080a0e3
    umull    r1, r0, r4, r0           @ 0239B80C 941080e0
    lsr      r4, r1, #6               @ 0239B810 2143a0e1
    mov      r7, r8                   @ 0239B814 0870a0e1
    orr      r4, r4, r0, lsl #26      @ 0239B818 004d84e1
    bl       #0x33ad924               @ 0239B81C 404840eb
    stmib    sp, {r6, r7}             @ 0239B820 c0008de9
    str      r8, [sp]                 @ 0239B824 00808de5
    ldr      r2, [r5]                 @ 0239B828 002095e5
    adds     r5, r4, r0               @ 0239B82C 005094e0
    add      r0, r2, #0x20c           @ 0239B830 830f82e2
    adc      r2, r1, #0               @ 0239B834 0020a1e2
    mov      r3, r4                   @ 0239B838 0430a0e1
    add      r0, r0, #0x400           @ 0239B83C 010b80e2
    mov      r1, r5                   @ 0239B840 0510a0e1
    bl       #0x33adc54               @ 0239B844 024940eb
    add      sp, sp, #0xc             @ 0239B848 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, lr} @ 0239B84C f841bde8
    bx       lr                       @ 0239B850 1eff2fe1
    .word    0x0380FFF4          @ 0239B854
    .word    0x000082EA          @ 0239B858

@ ======================================================================
@ sub_0239B85C  [arm]  addr=0x0239B85C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239B85C:
    .arm
    ldr      r0, [pc, #0x10]          @ 0239B85C 10009fe5
    ldr      ip, [pc, #0x10]          @ 0239B860 10c09fe5
    ldr      r0, [r0]                 @ 0239B864 000090e5
    add      r0, r0, #0x20c           @ 0239B868 830f80e2
    add      r0, r0, #0x400           @ 0239B86C 010b80e2
    bx       ip                       @ 0239B870 1cff2fe1
    .word    0x0380FFF4          @ 0239B874
    .word    0x037FDDF8          @ 0239B878

@ ======================================================================
@ sub_0239B87C  [arm]  addr=0x0239B87C size=0x88  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239B87C:
    .arm
    push     {r4, r5, r6, lr}         @ 0239B87C 70402de9
    ldr      r0, [pc, #0x78]          @ 0239B880 78009fe5
    mov      r5, #1                   @ 0239B884 0150a0e3
    ldr      r6, [r0]                 @ 0239B888 006090e5
    mov      r0, r5                   @ 0239B88C 0500a0e1
    ldr      r2, [r6, #0x3ec]         @ 0239B890 ec2396e5
    mov      r1, #0xa                 @ 0239B894 0a10a0e3
    add      r2, r2, #1               @ 0239B898 012082e2
    str      r2, [r6, #0x3ec]         @ 0239B89C ec2386e5
    bl       #0x33a83f4               @ 0239B8A0 d33240eb
    mov      r4, #2                   @ 0239B8A4 0240a0e3
    mov      r0, r4                   @ 0239B8A8 0400a0e1
    mov      r1, #0x12                @ 0239B8AC 1210a0e3
    bl       #0x33a83f4               @ 0239B8B0 cf3240eb
    mov      r0, r5                   @ 0239B8B4 0500a0e1
    mov      r1, #0x11                @ 0239B8B8 1110a0e3
    bl       #0x33a83f4               @ 0239B8BC cc3240eb
    add      r0, r6, #0x100           @ 0239B8C0 010c86e2
    ldrh     r0, [r0, #0xfc]          @ 0239B8C4 bc0fd0e1
    cmp      r0, #0                   @ 0239B8C8 000050e3
    beq      loc_0239B8DC             @ 0239B8CC 0200000a
    mov      r0, r4                   @ 0239B8D0 0400a0e1
    mov      r1, #0x13                @ 0239B8D4 1310a0e3
    bl       #0x33a83f4               @ 0239B8D8 c53240eb
loc_0239B8DC:
    add      r0, r6, #0x300           @ 0239B8DC 030c86e2
    ldrh     r0, [r0, #0xf4]          @ 0239B8E0 b40fd0e1
    cmp      r0, #0                   @ 0239B8E4 000050e3
    beq      loc_0239B8F8             @ 0239B8E8 0200000a
    mov      r0, #2                   @ 0239B8EC 0200a0e3
    mov      r1, #0x15                @ 0239B8F0 1510a0e3
    bl       #0x33a83f4               @ 0239B8F4 be3240eb
loc_0239B8F8:
    pop      {r4, r5, r6, lr}         @ 0239B8F8 7040bde8
    bx       lr                       @ 0239B8FC 1eff2fe1
    .word    0x0380FFF4          @ 0239B900

@ ======================================================================
@ sub_0239B904  [arm]  addr=0x0239B904 size=0x60  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0239B904:
    .arm
    push     {r2, r3, r4, r5, r6, lr} @ 0239B904 7c402de9
    ldr      r4, [pc, #0x4c]          @ 0239B908 4c409fe5
    mov      r6, r0                   @ 0239B90C 0060a0e1
    ldr      r0, [r4]                 @ 0239B910 000094e5
    mov      r5, r1                   @ 0239B914 0150a0e1
    add      r0, r0, #0x238           @ 0239B918 8e0f80e2
    add      r0, r0, #0x400           @ 0239B91C 010b80e2
    bl       #0x33adcc8               @ 0239B920 e84840eb
    ldr      r0, [pc, #0x34]          @ 0239B924 34009fe5
    mov      r1, #0                   @ 0239B928 0010a0e3
    umull    r0, ip, r6, r0           @ 0239B92C 96008ce0
    str      r1, [sp]                 @ 0239B930 00108de5
    ldr      r2, [r4]                 @ 0239B934 002094e5
    lsr      r1, r0, #6               @ 0239B938 2013a0e1
    add      r0, r2, #0x238           @ 0239B93C 8e0f82e2
    mov      r3, r5                   @ 0239B940 0530a0e1
    add      r0, r0, #0x400           @ 0239B944 010b80e2
    lsr      r2, ip, #6               @ 0239B948 2c23a0e1
    orr      r1, r1, ip, lsl #26      @ 0239B94C 0c1d81e1
    bl       #0x33adbe4               @ 0239B950 a34840eb
    pop      {r2, r3, r4, r5, r6, lr} @ 0239B954 7c40bde8
    bx       lr                       @ 0239B958 1eff2fe1
    .word    0x0380FFF4          @ 0239B95C
    .word    0x000082EA          @ 0239B960

@ ======================================================================
@ sub_0239B964  [arm]  addr=0x0239B964 size=0x78  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239B964:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239B964 f8402de9
    ldr      r4, [pc, #0x64]          @ 0239B968 64409fe5
    mov      r6, r0                   @ 0239B96C 0060a0e1
    ldr      r0, [r4]                 @ 0239B970 000094e5
    mov      r5, r1                   @ 0239B974 0150a0e1
    add      r0, r0, #0x238           @ 0239B978 8e0f80e2
    add      r0, r0, #0x400           @ 0239B97C 010b80e2
    bl       #0x33adcc8               @ 0239B980 d04840eb
    ldr      r0, [pc, #0x4c]          @ 0239B984 4c009fe5
    mov      r7, #0                   @ 0239B988 0070a0e3
    umull    r0, r2, r6, r0           @ 0239B98C 960082e0
    lsr      r0, r0, #6               @ 0239B990 2003a0e1
    mov      r3, r7                   @ 0239B994 0730a0e1
    lsr      r1, r2, #6               @ 0239B998 2213a0e1
    orr      r0, r0, r2, lsl #26      @ 0239B99C 020d80e1
    mov      r2, #0x3e8               @ 0239B9A0 fa2fa0e3
    bl       #0x33ab3e4               @ 0239B9A4 8e3e40eb
    str      r7, [sp]                 @ 0239B9A8 00708de5
    ldr      r2, [r4]                 @ 0239B9AC 002094e5
    mov      r4, r0                   @ 0239B9B0 0040a0e1
    add      r0, r2, #0x238           @ 0239B9B4 8e0f82e2
    add      r0, r0, #0x400           @ 0239B9B8 010b80e2
    mov      r3, r5                   @ 0239B9BC 0530a0e1
    mov      r2, r1                   @ 0239B9C0 0120a0e1
    mov      r1, r4                   @ 0239B9C4 0410a0e1
    bl       #0x33adbe4               @ 0239B9C8 854840eb
    pop      {r3, r4, r5, r6, r7, lr} @ 0239B9CC f840bde8
    bx       lr                       @ 0239B9D0 1eff2fe1
    .word    0x0380FFF4          @ 0239B9D4
    .word    0x000082EA          @ 0239B9D8

@ ======================================================================
@ sub_0239B9DC  [arm]  addr=0x0239B9DC size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_0239B9DC:
    .arm
    ldr      r0, [pc, #0x10]          @ 0239B9DC 10009fe5
    ldr      ip, [pc, #0x10]          @ 0239B9E0 10c09fe5
    ldr      r0, [r0]                 @ 0239B9E4 000090e5
    add      r0, r0, #0x238           @ 0239B9E8 8e0f80e2
    add      r0, r0, #0x400           @ 0239B9EC 010b80e2
    bx       ip                       @ 0239B9F0 1cff2fe1
    .word    0x0380FFF4          @ 0239B9F4
    .word    0x037FDDF8          @ 0239B9F8

@ ======================================================================
@ wifi_hw_0239B9FC  [arm]  addr=0x0239B9FC size=0x7C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239B9FC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239B9FC f8402de9
    ldr      r3, [pc, #0x68]          @ 0239BA00 68309fe5 | HW: WiFi hardware
    add      r2, r2, #1               @ 0239BA04 012082e2
    mov      r5, r1                   @ 0239BA08 0150a0e1
    bic      r2, r2, #1               @ 0239BA0C 0120c2e3
    add      r1, r5, r2               @ 0239BA10 021085e0
    cmp      r1, r3                   @ 0239BA14 030051e1
    mov      r6, r0                   @ 0239BA18 0060a0e1
    subhi    r4, r3, r5               @ 0239BA1C 05404380
    subhi    r7, r2, r4               @ 0239BA20 04704280
    movls    r4, r2                   @ 0239BA24 0240a091
    movls    r7, #0                   @ 0239BA28 0070a093
    mov      r0, r5                   @ 0239BA2C 0500a0e1
    mov      r1, r6                   @ 0239BA30 0610a0e1
    mov      r2, r4                   @ 0239BA34 0420a0e1
    bl       #0x33ae620               @ 0239BA38 f84a40eb
    cmp      r7, #0                   @ 0239BA3C 000057e3
    beq      loc_0239BA68             @ 0239BA40 0800000a
    ldr      r0, [pc, #0x28]          @ 0239BA44 28009fe5
    add      r3, r5, r4               @ 0239BA48 043085e0
    ldr      r0, [r0]                 @ 0239BA4C 000090e5
    mov      r2, r7                   @ 0239BA50 0720a0e1
    add      r0, r0, #0x300           @ 0239BA54 030c80e2
    ldrh     r0, [r0, #0xde]          @ 0239BA58 be0dd0e1
    add      r1, r6, r4               @ 0239BA5C 041086e0
    sub      r0, r3, r0               @ 0239BA60 000043e0
    bl       #0x33ae620               @ 0239BA64 ed4a40eb
loc_0239BA68:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239BA68 f840bde8
    bx       lr                       @ 0239BA6C 1eff2fe1
    .word    0x04805F60          @ 0239BA70 | HW: WiFi hardware
    .word    0x0380FFF4          @ 0239BA74

@ ======================================================================
@ sub_0239BA78  [arm]  addr=0x0239BA78 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0239BA78:
    .arm
    ldr      ip, [pc, #0x14]          @ 0239BA78 14c09fe5
    mov      r3, r0                   @ 0239BA7C 0030a0e1
    add      r2, r2, #1               @ 0239BA80 012082e2
    mov      r0, r1                   @ 0239BA84 0100a0e1
    mov      r1, r3                   @ 0239BA88 0310a0e1
    bic      r2, r2, #1               @ 0239BA8C 0120c2e3
    bx       ip                       @ 0239BA90 1cff2fe1
    .word    0x037FE750          @ 0239BA94

@ ======================================================================
@ sub_0239BA98  [arm]  addr=0x0239BA98 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239BA98:
    .arm
    push     {r4, r5, r6, lr}         @ 0239BA98 70402de9
    mov      r6, r0                   @ 0239BA9C 0060a0e1
    mov      r5, r2                   @ 0239BAA0 0250a0e1
    mov      r0, r1                   @ 0239BAA4 0100a0e1
    mov      r4, r3                   @ 0239BAA8 0340a0e1
    mov      r1, r6                   @ 0239BAAC 0610a0e1
    mov      r2, #0x24                @ 0239BAB0 2420a0e3
    bl       #0x33ae620               @ 0239BAB4 d94a40eb
    cmp      r4, #0                   @ 0239BAB8 000054e3
    beq      loc_0239BAD4             @ 0239BABC 0400000a
    add      r2, r4, #1               @ 0239BAC0 012084e2
    mov      r0, r5                   @ 0239BAC4 0500a0e1
    add      r1, r6, #0x24            @ 0239BAC8 241086e2
    bic      r2, r2, #1               @ 0239BACC 0120c2e3
    bl       #0x33ae620               @ 0239BAD0 d24a40eb
loc_0239BAD4:
    pop      {r4, r5, r6, lr}         @ 0239BAD4 7040bde8
    bx       lr                       @ 0239BAD8 1eff2fe1

@ ======================================================================
@ sub_0239BADC  [arm]  addr=0x0239BADC size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239BADC:
    .arm
    push     {r4, r5, r6, lr}         @ 0239BADC 70402de9
    mov      r6, r0                   @ 0239BAE0 0060a0e1
    mov      r5, r2                   @ 0239BAE4 0250a0e1
    mov      r0, r1                   @ 0239BAE8 0100a0e1
    mov      r4, r3                   @ 0239BAEC 0340a0e1
    mov      r1, r6                   @ 0239BAF0 0610a0e1
    mov      r2, #0x24                @ 0239BAF4 2420a0e3
    bl       #0x33ae620               @ 0239BAF8 c84a40eb
    cmp      r4, #0                   @ 0239BAFC 000054e3
    beq      loc_0239BB18             @ 0239BB00 0400000a
    add      r2, r4, #1               @ 0239BB04 012084e2
    mov      r0, r5                   @ 0239BB08 0500a0e1
    add      r1, r6, #0x28            @ 0239BB0C 281086e2
    bic      r2, r2, #1               @ 0239BB10 0120c2e3
    bl       #0x33ae620               @ 0239BB14 c14a40eb
loc_0239BB18:
    pop      {r4, r5, r6, lr}         @ 0239BB18 7040bde8
    bx       lr                       @ 0239BB1C 1eff2fe1

@ ======================================================================
@ wifi_ram_write8  [arm]  addr=0x0239BB20 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 38 known site(s)
@ ======================================================================
wifi_ram_write8:
    .arm
    tst      r0, #1                   @ 0239BB20 010010e3
    ldrhne   r2, [r0, #-1]            @ 0239BB24 b1205011
    andne    r2, r2, #0xff            @ 0239BB28 ff200212
    orrne    r1, r2, r1, lsl #8       @ 0239BB2C 01148211
    strhne   r1, [r0, #-1]            @ 0239BB30 b1104011
    ldrheq   r2, [r0]                 @ 0239BB34 b020d001
    andeq    r1, r1, #0xff            @ 0239BB38 ff100102
    andeq    r2, r2, #0xff00          @ 0239BB3C ff2c0202
    orreq    r1, r2, r1               @ 0239BB40 01108201
    strheq   r1, [r0]                 @ 0239BB44 b010c001
    bx       lr                       @ 0239BB48 1eff2fe1

@ ======================================================================
@ wifi_ram_read8  [arm]  addr=0x0239BB4C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 43 known site(s)
@ ======================================================================
wifi_ram_read8:
    .arm
    tst      r0, #1                   @ 0239BB4C 010010e3
    ldrhne   r0, [r0, #-1]            @ 0239BB50 b1005011
    asrne    r0, r0, #8               @ 0239BB54 4004a011
    ldrheq   r0, [r0]                 @ 0239BB58 b000d001
    and      r0, r0, #0xff            @ 0239BB5C ff0000e2
    mov      r0, r0                   @ 0239BB60 0000a0e1
    bx       lr                       @ 0239BB64 1eff2fe1

@ ======================================================================
@ sub_0239BB68  [arm]  addr=0x0239BB68 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239BB68:
    .arm
    ldr      r3, [pc, #0x28]          @ 0239BB68 28309fe5
    ldr      r2, [pc, #0x28]          @ 0239BB6C 28209fe5
    ldr      ip, [r3]                 @ 0239BB70 00c093e5
    and      r2, r0, r2               @ 0239BB74 022000e0
    add      r0, ip, #0x1f4           @ 0239BB78 7d0f8ce2
    add      r3, r2, #5               @ 0239BB7C 053082e2
    add      r2, ip, #0x500           @ 0239BB80 052c8ce2
    strh     r3, [r2, #0xf4]          @ 0239BB84 b43fc2e1
    add      r2, r0, #0x400           @ 0239BB88 012b80e2
    orr      r0, r1, #1               @ 0239BB8C 010081e3
    strh     r0, [r2, #2]             @ 0239BB90 b200c2e1
    bx       lr                       @ 0239BB94 1eff2fe1
    .word    0x0380FFF4          @ 0239BB98
    .word    0x0000FFF8          @ 0239BB9C

@ ======================================================================
@ sub_0239BBA0  [arm]  addr=0x0239BBA0 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239BBA0:
    .arm
    ldr      r1, [pc, #0xc]           @ 0239BBA0 0c109fe5
    ldr      r1, [r1]                 @ 0239BBA4 001091e5
    add      r1, r1, #0x500           @ 0239BBA8 051c81e2
    strh     r0, [r1, #0xf8]          @ 0239BBAC b80fc1e1
    bx       lr                       @ 0239BBB0 1eff2fe1
    .word    0x0380FFF4          @ 0239BBB4

@ ======================================================================
@ sub_0239BBB8  [arm]  addr=0x0239BBB8 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239BBB8:
    .arm
    ldr      r0, [pc, #0x28]          @ 0239BBB8 28009fe5
    ldr      r1, [r0]                 @ 0239BBBC 001090e5
    add      r0, r1, #0x1f4           @ 0239BBC0 7d0f81e2
    add      r3, r0, #0x400           @ 0239BBC4 013b80e2
    add      r0, r1, #0x500           @ 0239BBC8 050c81e2
    ldrh     r2, [r3, #2]             @ 0239BBCC b220d3e1
    ldrh     r1, [r3, #4]             @ 0239BBD0 b410d3e1
    ldrh     r0, [r0, #0xf4]          @ 0239BBD4 b40fd0e1
    mla      r0, r1, r0, r2           @ 0239BBD8 912020e0
    strh     r0, [r3, #4]             @ 0239BBDC b400c3e1
    ldrh     r0, [r3, #4]             @ 0239BBE0 b400d3e1
    bx       lr                       @ 0239BBE4 1eff2fe1
    .word    0x0380FFF4          @ 0239BBE8

@ ======================================================================
@ sub_0239BBEC  [arm]  addr=0x0239BBEC size=0x80  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239BBEC:
    .arm
    push     {r4, lr}                 @ 0239BBEC 10402de9
    ldr      r2, [pc, #0x6c]          @ 0239BBF0 6c209fe5
    lsl      r4, r1, #0x1c            @ 0239BBF4 014ea0e1
    ldr      r3, [pc, #0x68]          @ 0239BBF8 68309fe5
    lsr      r4, r4, #0x1b            @ 0239BBFC a44da0e1
    lsl      ip, r0, #0x1c            @ 0239BC00 00cea0e1
    lsr      lr, ip, #0x1b            @ 0239BC04 aceda0e1
    and      r1, r3, r1, asr #4       @ 0239BC08 411203e0
    ldrh     r4, [r2, r4]             @ 0239BC0C b44092e1
    lsl      r1, r1, #0x10            @ 0239BC10 0118a0e1
    asr      r0, r0, #4               @ 0239BC14 4002a0e1
    lsl      r0, r0, #0x1c            @ 0239BC18 000ea0e1
    lsr      ip, r0, #0x1b            @ 0239BC1C a0cda0e1
    ldrh     r0, [r2, lr]             @ 0239BC20 be0092e1
    eor      r1, r4, r1, lsr #16      @ 0239BC24 211824e0
    eor      r0, r1, r0               @ 0239BC28 000021e0
    lsl      r0, r0, #0x10            @ 0239BC2C 0008a0e1
    lsr      r1, r0, #0x10            @ 0239BC30 2018a0e1
    lsl      r0, r1, #0x1c            @ 0239BC34 010ea0e1
    lsr      r0, r0, #0x1b            @ 0239BC38 a00da0e1
    and      r1, r3, r1, asr #4       @ 0239BC3C 411203e0
    ldrh     r3, [r2, r0]             @ 0239BC40 b03092e1
    lsl      r0, r1, #0x10            @ 0239BC44 0108a0e1
    ldrh     r1, [r2, ip]             @ 0239BC48 bc1092e1
    eor      r0, r3, r0, lsr #16      @ 0239BC4C 200823e0
    eor      r0, r0, r1               @ 0239BC50 010020e0
    lsl      r0, r0, #0x10            @ 0239BC54 0008a0e1
    lsr      r0, r0, #0x10            @ 0239BC58 2008a0e1
    pop      {r4, lr}                 @ 0239BC5C 1040bde8
    bx       lr                       @ 0239BC60 1eff2fe1
    .word    0x027F5EC0          @ 0239BC64
    .word    0x00000FFF          @ 0239BC68

@ ======================================================================
@ sub_0239BC6C  [arm]  addr=0x0239BC6C size=0x80  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239BC6C:
    .arm
    push     {r4, lr}                 @ 0239BC6C 10402de9
    ldr      r4, [r0, #8]             @ 0239BC70 084090e5
    ldr      r1, [pc, #0x64]          @ 0239BC74 64109fe5
    ldrh     r2, [r4, #-4]            @ 0239BC78 b42054e1
    sub      lr, r4, #4               @ 0239BC7C 04e044e2
    cmp      r2, r1                   @ 0239BC80 010052e1
    ldrheq   r2, [lr, #2]             @ 0239BC84 b220de01
    ldreq    r1, [pc, #0x54]          @ 0239BC88 54109f05
    cmpeq    r2, r1                   @ 0239BC8C 01005201
    moveq    r0, #0                   @ 0239BC90 0000a003
    beq      loc_0239BCD8             @ 0239BC94 0f00000a
    ldr      r3, [pc, #0x40]          @ 0239BC98 40309fe5
    mov      ip, #1                   @ 0239BC9C 01c0a0e3
    strh     ip, [r4, #0xa]           @ 0239BCA0 bac0c4e1
    ldr      r2, [pc, #0x38]          @ 0239BCA4 38209fe5
    strh     r3, [lr]                 @ 0239BCA8 b030cee1
    strh     r2, [lr, #2]             @ 0239BCAC b220cee1
    ldr      r1, [r0, #8]             @ 0239BCB0 081090e5
    ldr      r0, [pc, #0x2c]          @ 0239BCB4 2c009fe5
    strh     r3, [r1, #0xc]           @ 0239BCB8 bc30c1e1
    strh     r2, [r1, #0xe]           @ 0239BCBC be20c1e1
    ldr      r1, [r0]                 @ 0239BCC0 001090e5
    mov      r0, ip                   @ 0239BCC4 0c00a0e1
    add      r1, r1, #0x300           @ 0239BCC8 031c81e2
    ldrh     r2, [r1, #0xfa]          @ 0239BCCC ba2fd1e1
    add      r2, r2, #1               @ 0239BCD0 012082e2
    strh     r2, [r1, #0xfa]          @ 0239BCD4 ba2fc1e1
loc_0239BCD8:
    pop      {r4, lr}                 @ 0239BCD8 1040bde8
    bx       lr                       @ 0239BCDC 1eff2fe1
    .word    0x0000B6B8          @ 0239BCE0
    .word    0x00001D46          @ 0239BCE4
    .word    0x0380FFF4          @ 0239BCE8

@ ======================================================================
@ wifi_hw_0239BCEC  [arm]  addr=0x0239BCEC size=0x3C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239BCEC:
    .arm
    ldr      r0, [pc, #0x30]          @ 0239BCEC 30009fe5 | HW: WiFi hardware
    mov      r1, #0                   @ 0239BCF0 0010a0e3
    strh     r1, [r0]                 @ 0239BCF4 b010c0e1 | HW: WiFi hardware
    mov      r2, #0x10                @ 0239BCF8 1020a0e3
    add      r1, r0, #0x210           @ 0239BCFC 211e80e2 | HW: WiFi hardware
    b        loc_0239BD18             @ 0239BD00 040000ea
loc_0239BD04:
    ldrh     r0, [r1]                 @ 0239BD04 b000d1e1 | HW: WiFi hardware
    cmp      r0, #0                   @ 0239BD08 000050e3
    cmpne    r0, #9                   @ 0239BD0C 09005013
    bxeq     lr                       @ 0239BD10 1eff2f01
    sub      r2, r2, #1               @ 0239BD14 012042e2
loc_0239BD18:
    cmp      r2, #0                   @ 0239BD18 000052e3
    bne      loc_0239BD04             @ 0239BD1C f8ffff1a
    bx       lr                       @ 0239BD20 1eff2fe1
    .word    0x04808004          @ 0239BD24 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239BD28  [arm]  addr=0x0239BD28 size=0x4C  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239BCEC, wifi_hw_023A0EA8
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239BD28:
    .arm
    push     {r4, lr}                 @ 0239BD28 10402de9
    mov      r4, r0                   @ 0239BD2C 0040a0e1
    ldrh     r0, [r4]                 @ 0239BD30 b000d4e1
    cmp      r0, #0                   @ 0239BD34 000050e3
    beq      loc_0239BD68             @ 0239BD38 0a00000a
    bl       wifi_hw_0239BCEC         @ 0239BD3C eaffffeb
    ldr      r1, [r4, #0xc]           @ 0239BD40 0c1094e5
    ldr      r0, [r4, #8]             @ 0239BD44 080094e5
    sub      r1, r1, #0x10            @ 0239BD48 101041e2
    bl       wifi_hw_023A0EA8         @ 0239BD4C 551400eb
    ldr      r0, [pc, #0x18]          @ 0239BD50 18009fe5
    ldr      r0, [r0]                 @ 0239BD54 000090e5
    add      r0, r0, #0x300           @ 0239BD58 030c80e2
    ldrh     r1, [r0, #0xfc]          @ 0239BD5C bc1fd0e1
    add      r1, r1, #1               @ 0239BD60 011081e2
    strh     r1, [r0, #0xfc]          @ 0239BD64 bc1fc0e1
loc_0239BD68:
    pop      {r4, lr}                 @ 0239BD68 1040bde8
    bx       lr                       @ 0239BD6C 1eff2fe1
    .word    0x0380FFF4          @ 0239BD70

@ ======================================================================
@ wifi_hw_0239BD74  [arm]  addr=0x0239BD74 size=0xF8  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_0239BC6C, wifi_hw_0239BCEC, wifi_hw_023A1F24, wifi_hw_0239BD28, sub_023A2C44
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239BD74:
    .arm
    push     {r3, r4, r5, lr}         @ 0239BD74 38402de9
    ldr      r0, [pc, #0xe4]          @ 0239BD78 e4009fe5
    ldr      r2, [r0]                 @ 0239BD7C 002090e5
    add      r0, r2, #0x300           @ 0239BD80 030c82e2
    ldrh     r1, [r0, #0x50]          @ 0239BD84 b015d0e1
    add      r0, r2, #0x2c            @ 0239BD88 2c0082e2
    cmp      r1, #1                   @ 0239BD8C 010051e3
    add      r4, r2, #0x344           @ 0239BD90 d14f82e2
    add      r5, r0, #0x400           @ 0239BD94 015b80e2
    beq      loc_0239BDA8             @ 0239BD98 0200000a
    cmp      r1, #2                   @ 0239BD9C 020051e3
    beq      loc_0239BDDC             @ 0239BDA0 0d00000a
    b        loc_0239BE18             @ 0239BDA4 1b0000ea
loc_0239BDA8:
    add      r0, r5, #0x78            @ 0239BDA8 780085e2
    bl       sub_0239BC6C             @ 0239BDAC aeffffeb
    cmp      r0, #0                   @ 0239BDB0 000050e3
    beq      loc_0239BDC0             @ 0239BDB4 0100000a
    bl       wifi_hw_0239BCEC         @ 0239BDB8 cbffffeb
    bl       wifi_hw_023A1F24         @ 0239BDBC 581800eb
loc_0239BDC0:
    add      r0, r5, #0x28            @ 0239BDC0 280085e2
    bl       sub_0239BC6C             @ 0239BDC4 a8ffffeb
    cmp      r0, #0                   @ 0239BDC8 000050e3
    beq      loc_0239BE18             @ 0239BDCC 1100000a
    add      r0, r5, #0x28            @ 0239BDD0 280085e2
    bl       wifi_hw_0239BD28         @ 0239BDD4 d3ffffeb
    b        loc_0239BE18             @ 0239BDD8 0e0000ea
loc_0239BDDC:
    add      r0, r5, #0x64            @ 0239BDDC 640085e2
    bl       sub_0239BC6C             @ 0239BDE0 a1ffffeb
    add      r0, r5, #0x28            @ 0239BDE4 280085e2
    bl       sub_0239BC6C             @ 0239BDE8 9fffffeb
    cmp      r0, #0                   @ 0239BDEC 000050e3
    beq      loc_0239BE18             @ 0239BDF0 0800000a
    ldrh     r0, [r5, #0x28]          @ 0239BDF4 b802d5e1
    cmp      r0, #0                   @ 0239BDF8 000050e3
    beq      loc_0239BE04             @ 0239BDFC 0000000a
    bl       wifi_hw_0239BCEC         @ 0239BE00 b9ffffeb
loc_0239BE04:
    ldrh     r0, [r4, #0x6a]          @ 0239BE04 ba06d4e1
    bl       sub_023A2C44             @ 0239BE08 8d1b00eb
    ldrh     r0, [r4, #0xb8]          @ 0239BE0C b80bd4e1
    add      r0, r0, #1               @ 0239BE10 010080e2
    strh     r0, [r4, #0xb8]          @ 0239BE14 b80bc4e1
loc_0239BE18:
    add      r0, r5, #0x14            @ 0239BE18 140085e2
    bl       sub_0239BC6C             @ 0239BE1C 92ffffeb
    cmp      r0, #0                   @ 0239BE20 000050e3
    beq      loc_0239BE30             @ 0239BE24 0100000a
    add      r0, r5, #0x14            @ 0239BE28 140085e2
    bl       wifi_hw_0239BD28         @ 0239BE2C bdffffeb
loc_0239BE30:
    mov      r0, r5                   @ 0239BE30 0500a0e1
    bl       sub_0239BC6C             @ 0239BE34 8cffffeb
    cmp      r0, #0                   @ 0239BE38 000050e3
    beq      loc_0239BE48             @ 0239BE3C 0100000a
    mov      r0, r5                   @ 0239BE40 0500a0e1
    bl       wifi_hw_0239BD28         @ 0239BE44 b7ffffeb
loc_0239BE48:
    ldr      r1, [pc, #0x18]          @ 0239BE48 18109fe5 | HW: WiFi hardware
    ldrh     r0, [r1]                 @ 0239BE4C b000d1e1 | HW: WiFi hardware
    cmp      r0, #0                   @ 0239BE50 000050e3
    moveq    r0, #1                   @ 0239BE54 0100a003
    strheq   r0, [r1]                 @ 0239BE58 b000c101 | HW: WiFi hardware
    pop      {r3, r4, r5, lr}         @ 0239BE5C 3840bde8
    bx       lr                       @ 0239BE60 1eff2fe1
    .word    0x0380FFF4          @ 0239BE64
    .word    0x04808004          @ 0239BE68 | HW: WiFi hardware

@ ======================================================================
@ sub_0239BE6C  [arm]  addr=0x0239BE6C size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 18 known site(s)
@ ======================================================================
sub_0239BE6C:
    .arm
    push     {r4, lr}                 @ 0239BE6C 10402de9
    mov      r4, r0                   @ 0239BE70 0040a0e1
    mov      r0, #0x1000000           @ 0239BE74 0104a0e3
    bl       #0x33abc84               @ 0239BE78 813f40eb
    ldr      r2, [pc, #0x2c]          @ 0239BE7C 2c209fe5
    lsl      r1, r4, #0x10            @ 0239BE80 0418a0e1
    ldr      r2, [r2]                 @ 0239BE84 002092e5
    add      r2, r2, #0x300           @ 0239BE88 032c82e2
    ldrh     r3, [r2, #0xf4]          @ 0239BE8C b43fd2e1
    orr      r1, r3, r1, lsr #16      @ 0239BE90 211883e1
    strh     r1, [r2, #0xf4]          @ 0239BE94 b41fc2e1
    bl       #0x33abc4c               @ 0239BE98 6b3f40eb
    mov      r0, #2                   @ 0239BE9C 0200a0e3
    mov      r1, #0x15                @ 0239BEA0 1510a0e3
    bl       #0x33a83f4               @ 0239BEA4 523140eb
    pop      {r4, lr}                 @ 0239BEA8 1040bde8
    bx       lr                       @ 0239BEAC 1eff2fe1
    .word    0x0380FFF4          @ 0239BEB0

@ ======================================================================
@ sub_0239BEB4  [arm]  addr=0x0239BEB4 size=0x7C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239BEB4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239BEB4 f8402de9
    ldr      r5, [pc, #0x6c]          @ 0239BEB8 6c509fe5
    ldr      r2, [r5]                 @ 0239BEBC 002095e5
    add      r6, r2, #0x344           @ 0239BEC0 d16f82e2
    ldrh     r0, [r6, #0xb0]          @ 0239BEC4 b00bd6e1
    cmp      r0, #0                   @ 0239BEC8 000050e3
    beq      loc_0239BF24             @ 0239BECC 1400000a
    mov      r7, #0x12                @ 0239BED0 1270a0e3
    mov      r1, r7                   @ 0239BED4 0710a0e1
    add      r0, r2, #0x188           @ 0239BED8 620f82e2
    bl       #0x33a86c8               @ 0239BEDC f93140eb
    movs     r4, r0                   @ 0239BEE0 0040b0e1
    beq      loc_0239BF24             @ 0239BEE4 0e00000a
    add      r0, r7, #0x174           @ 0239BEE8 5d0f87e2
    strh     r0, [r4, #0xc]           @ 0239BEEC bc00c4e1
    mov      r0, #1                   @ 0239BEF0 0100a0e3
    strh     r0, [r4, #0xe]           @ 0239BEF4 be00c4e1
    mov      r0, #0x1000000           @ 0239BEF8 0104a0e3
    bl       #0x33abc84               @ 0239BEFC 603f40eb
    ldrh     r2, [r6, #0xb0]          @ 0239BF00 b02bd6e1
    mov      r1, #0                   @ 0239BF04 0010a0e3
    strh     r2, [r4, #0x10]          @ 0239BF08 b021c4e1
    strh     r1, [r6, #0xb0]          @ 0239BF0C b01bc6e1
    bl       #0x33abc4c               @ 0239BF10 4d3f40eb
    ldr      r0, [r5]                 @ 0239BF14 000095e5
    mov      r1, r4                   @ 0239BF18 0410a0e1
    add      r0, r0, #0x188           @ 0239BF1C 620f80e2
    bl       #0x33a8ba0               @ 0239BF20 1e3340eb
loc_0239BF24:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239BF24 f840bde8
    bx       lr                       @ 0239BF28 1eff2fe1
    .word    0x0380FFF4          @ 0239BF2C

@ ======================================================================
@ wifi_hw_0239BF30  [arm]  addr=0x0239BF30 size=0x9C  category=wifi_hw (inferred)
@   - Contains a loop
@   - Calls: sub_0239E890, wifi_hw_0239AB4C
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239BF30:
    .arm
    push     {r3, r4, r5, lr}         @ 0239BF30 38402de9
    ldr      r4, [pc, #0x88]          @ 0239BF34 88409fe5
    ldr      r0, [r4]                 @ 0239BF38 000094e5
    add      r0, r0, #0x300           @ 0239BF3C 030c80e2
    ldrh     r1, [r0, #0x3e]          @ 0239BF40 be13d0e1
    orr      r1, r1, #0x8000          @ 0239BF44 021981e3
    strh     r1, [r0, #0x3e]          @ 0239BF48 be13c0e1
    ldr      r0, [r4]                 @ 0239BF4C 000094e5
    add      r0, r0, #0x300           @ 0239BF50 030c80e2
    ldrh     r0, [r0, #0x4c]          @ 0239BF54 bc04d0e1
    cmp      r0, #0                   @ 0239BF58 000050e3
    beq      loc_0239BF98             @ 0239BF5C 0d00000a
    bl       #0x33a8f68               @ 0239BF60 003440eb
    ldr      r0, [r4]                 @ 0239BF64 000094e5
    add      r0, r0, #0x400           @ 0239BF68 010b80e2
    ldrh     r1, [r0, #4]             @ 0239BF6C b410d0e1
    cmp      r1, #0                   @ 0239BF70 000051e3
    beq      loc_0239BF94             @ 0239BF74 0600000a
    mov      r1, #0                   @ 0239BF78 0010a0e3
    strh     r1, [r0, #4]             @ 0239BF7C b410c0e1
    ldr      r0, [r4]                 @ 0239BF80 000094e5
    mov      r1, #6                   @ 0239BF84 0610a0e3
    ldr      r0, [r0, #0x420]         @ 0239BF88 200490e5
    strh     r1, [r0, #4]             @ 0239BF8C b410c0e1
    bl       sub_0239E890             @ 0239BF90 3e0a00eb
loc_0239BF94:
    bl       wifi_hw_0239AB4C         @ 0239BF94 ecfaffeb
loc_0239BF98:
    ldr      r4, [pc, #0x28]          @ 0239BF98 28409fe5
    mov      r5, #3                   @ 0239BF9C 0350a0e3
loc_0239BFA0:
    mov      r0, r5                   @ 0239BFA0 0500a0e1
    bl       #0x33a84ac               @ 0239BFA4 403140eb
    cmp      r0, r4                   @ 0239BFA8 040050e1
    bne      loc_0239BFA0             @ 0239BFAC fbffff1a
    mov      r0, r5                   @ 0239BFB0 0500a0e1
    mov      r1, #0x17                @ 0239BFB4 1710a0e3
    bl       #0x33a83f4               @ 0239BFB8 0d3140eb
    pop      {r3, r4, r5, lr}         @ 0239BFBC 3840bde8
    bx       lr                       @ 0239BFC0 1eff2fe1
    .word    0x0380FFF4          @ 0239BFC4
    .word    0x0000FFFF          @ 0239BFC8

@ ======================================================================
@ sub_0239BFCC  [arm]  addr=0x0239BFCC size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239C6B8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239BFCC:
    .arm
    push     {r3, r4, r5, lr}         @ 0239BFCC 38402de9
    ldr      r5, [pc, #0x38]          @ 0239BFD0 38509fe5
    ldr      r4, [r5]                 @ 0239BFD4 004095e5
    bl       sub_0239C6B8             @ 0239BFD8 b60100eb
    ldr      r1, [r5]                 @ 0239BFDC 001095e5
    add      r0, r4, #0x188           @ 0239BFE0 620f84e2
    ldr      r1, [r1, #0x318]         @ 0239BFE4 181391e5
    sub      r1, r1, #0xc             @ 0239BFE8 0c1041e2
    bl       #0x33a8760               @ 0239BFEC db3140eb
    ldr      r1, [r5]                 @ 0239BFF0 001095e5
    add      r0, r4, #0x188           @ 0239BFF4 620f84e2
    ldr      r1, [r1, #0x3e0]         @ 0239BFF8 e01391e5
    sub      r1, r1, #0xc             @ 0239BFFC 0c1041e2
    bl       #0x33a8760               @ 0239C000 d63140eb
    bl       #0x33ac59c               @ 0239C004 644140eb
    pop      {r3, r4, r5, lr}         @ 0239C008 3840bde8
    bx       lr                       @ 0239C00C 1eff2fe1
    .word    0x0380FFF4          @ 0239C010

@ ======================================================================
@ sub_0239C014  [arm]  addr=0x0239C014 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239C014:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239C014 f8402de9
    mov      ip, #0                   @ 0239C018 00c0a0e3
    ldr      r0, [pc, #0x170]         @ 0239C01C 70019fe5
    ldr      r6, [pc, #0x170]         @ 0239C020 70619fe5
    mov      r3, ip                   @ 0239C024 0c30a0e1
    mov      r1, ip                   @ 0239C028 0c10a0e1
    b        loc_0239C088             @ 0239C02C 150000ea

@ ======================================================================
@ sub_0239C030  [arm]  addr=0x0239C030 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239C030:
    .arm
    lsl      r4, r3, #1               @ 0239C030 8340a0e1
    ldrh     r5, [r6, r4]             @ 0239C034 b45096e1
    mov      r2, r1                   @ 0239C038 0120a0e1
    b        loc_0239C07C             @ 0239C03C 0e0000ea

@ ======================================================================
@ sub_0239C040  [arm]  addr=0x0239C040 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239C040, sub_0239C030
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239C040:
    .arm
    lsl      r7, r2, #2               @ 0239C040 0271a0e1
    add      r4, r0, r2, lsl #2       @ 0239C044 024180e0
    ldrh     r7, [r0, r7]             @ 0239C048 b77090e1
    ldrh     r4, [r4, #2]             @ 0239C04C b240d4e1
    add      lr, r7, #0x4800000       @ 0239C050 12e587e2
    and      r7, r5, r4               @ 0239C054 047005e0
    add      lr, lr, #0x8000          @ 0239C058 02e98ee2
    strh     r7, [lr]                 @ 0239C05C b070cee1
    ldrh     r4, [lr]                 @ 0239C060 b040dee1
    cmp      r4, r7                   @ 0239C064 070054e1
    beq      loc_0239C078             @ 0239C068 0200000a
    cmp      ip, #0x20                @ 0239C06C 20005ce3
    add      ip, ip, #1               @ 0239C070 01c08ce2
    bhi      loc_0239C170             @ 0239C074 3d00008a
loc_0239C078:
    add      r2, r2, #1               @ 0239C078 012082e2
loc_0239C07C:
    cmp      r2, #0x1b                @ 0239C07C 1b0052e3
    blo      sub_0239C040             @ 0239C080 eeffff3a
    add      r3, r3, #1               @ 0239C084 013083e2
loc_0239C088:
    cmp      r3, #3                   @ 0239C088 030053e3
    blo      sub_0239C030             @ 0239C08C e7ffff3a
    ldr      r6, [pc, #0x104]         @ 0239C090 04619fe5
    mov      r2, #0                   @ 0239C094 0020a0e3

@ ======================================================================
@ sub_0239C098  [arm]  addr=0x0239C098 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239C098
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239C098:
    .arm
    lsl      r3, r2, #2               @ 0239C098 0231a0e1
    add      r4, r0, r2, lsl #2       @ 0239C09C 024180e0
    ldrh     r3, [r0, r3]             @ 0239C0A0 b33090e1
    ldrh     r5, [r4, #2]             @ 0239C0A4 b250d4e1
    add      lr, r6, #0x234           @ 0239C0A8 8def86e2
    add      r3, r3, #0x4800000       @ 0239C0AC 123583e2
    add      r4, lr, #0x1000          @ 0239C0B0 014a8ee2
    add      r2, r2, #1               @ 0239C0B4 012082e2
    and      r5, r6, r5               @ 0239C0B8 055006e0
    add      r3, r3, #0x8000          @ 0239C0BC 023983e2
    lsl      lr, r4, #0x10            @ 0239C0C0 04e8a0e1
    strh     r5, [r3]                 @ 0239C0C4 b050c3e1
    cmp      r2, #0x1b                @ 0239C0C8 1b0052e3
    lsr      r6, lr, #0x10            @ 0239C0CC 2e68a0e1
    blo      sub_0239C098             @ 0239C0D0 f0ffff3a
    ldr      r5, [pc, #0xc0]          @ 0239C0D4 c0509fe5
    mov      r2, #0                   @ 0239C0D8 0020a0e3
    b        loc_0239C128             @ 0239C0DC 110000ea

@ ======================================================================
@ sub_0239C0E0  [arm]  addr=0x0239C0E0 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239C0E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239C0E0:
    .arm
    lsl      r3, r2, #2               @ 0239C0E0 0231a0e1
    ldrh     r3, [r0, r3]             @ 0239C0E4 b33090e1
    add      lr, r0, r2, lsl #2       @ 0239C0E8 02e180e0
    add      r3, r3, #0x4800000       @ 0239C0EC 123583e2
    add      r3, r3, #0x8000          @ 0239C0F0 023983e2
    ldrh     lr, [lr, #2]             @ 0239C0F4 b2e0dee1
    ldrh     r4, [r3]                 @ 0239C0F8 b040d3e1
    and      r3, r5, lr               @ 0239C0FC 0e3005e0
    cmp      r4, r3                   @ 0239C100 030054e1
    beq      loc_0239C114             @ 0239C104 0200000a
    cmp      ip, #0x20                @ 0239C108 20005ce3
    add      ip, ip, #1               @ 0239C10C 01c08ce2
    bhi      loc_0239C170             @ 0239C110 1600008a
loc_0239C114:
    add      r3, r5, #0x234           @ 0239C114 8d3f85e2
    add      r3, r3, #0x1000          @ 0239C118 013a83e2
    lsl      r3, r3, #0x10            @ 0239C11C 0338a0e1
    lsr      r5, r3, #0x10            @ 0239C120 2358a0e1
    add      r2, r2, #1               @ 0239C124 012082e2
loc_0239C128:
    cmp      r2, #0x1b                @ 0239C128 1b0052e3
    blo      sub_0239C0E0             @ 0239C12C ebffff3a
    mov      r3, #0                   @ 0239C130 0030a0e3
    b        loc_0239C168             @ 0239C134 0b0000ea

@ ======================================================================
@ sub_0239C138  [arm]  addr=0x0239C138 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239C138
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239C138:
    .arm
    lsl      r2, r3, #2               @ 0239C138 0321a0e1
    ldrh     r2, [r0, r2]             @ 0239C13C b22090e1
    add      r2, r2, #0x4800000       @ 0239C140 122582e2
    add      r2, r2, #0x8000          @ 0239C144 022982e2
    strh     r1, [r2]                 @ 0239C148 b010c2e1
    ldrh     r2, [r2]                 @ 0239C14C b020d2e1
    cmp      r2, #0                   @ 0239C150 000052e3
    beq      loc_0239C164             @ 0239C154 0200000a
    cmp      ip, #0x20                @ 0239C158 20005ce3
    add      ip, ip, #1               @ 0239C15C 01c08ce2
    bhi      loc_0239C170             @ 0239C160 0200008a
loc_0239C164:
    add      r3, r3, #1               @ 0239C164 013083e2
loc_0239C168:
    cmp      r3, #0x1b                @ 0239C168 1b0053e3
    blo      sub_0239C138             @ 0239C16C f1ffff3a
loc_0239C170:
    cmp      ip, #0                   @ 0239C170 00005ce3
    ldrne    r0, [pc, #0x24]          @ 0239C174 24009f15
    ldrne    r0, [r0]                 @ 0239C178 00009015
    addne    r0, r0, #0x300           @ 0239C17C 030c8012
    ldrhne   r1, [r0, #0x3e]          @ 0239C180 be13d011
    orrne    r1, r1, #1               @ 0239C184 01108113
    strhne   r1, [r0, #0x3e]          @ 0239C188 be13c011
    pop      {r3, r4, r5, r6, r7, lr} @ 0239C18C f840bde8
    bx       lr                       @ 0239C190 1eff2fe1
    .word    0x027F6154          @ 0239C194
    .word    0x027F60E4          @ 0239C198
    .word    0x00001234          @ 0239C19C
    .word    0x0380FFF4          @ 0239C1A0

@ ======================================================================
@ wifi_hw_0239C1A4  [arm]  addr=0x0239C1A4 size=0x14  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C1A4:
    .arm
    push     {r3, lr}                 @ 0239C1A4 08402de9
    ldr      lr, [pc, #0x168]         @ 0239C1A8 68e19fe5 | HW: WiFi hardware
    mov      r0, #0                   @ 0239C1AC 0000a0e3
    ldr      r3, [pc, #0x164]         @ 0239C1B0 64319fe5
    mov      r2, r0                   @ 0239C1B4 0020a0e1

@ ======================================================================
@ wifi_hw_0239C1B8  [arm]  addr=0x0239C1B8 size=0x30  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239C1B8
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C1B8:
    .arm
    sub      r1, r3, #1               @ 0239C1B8 011043e2
    mov      ip, r3                   @ 0239C1BC 03c0a0e1
    lsl      r1, r1, #0x10            @ 0239C1C0 0118a0e1
    add      r2, r2, #2               @ 0239C1C4 022082e2
    cmp      r2, #0x2000              @ 0239C1C8 020a52e3
    lsr      r3, r1, #0x10            @ 0239C1CC 2138a0e1
    strh     ip, [lr], #2             @ 0239C1D0 b2c0cee0
    blo      wifi_hw_0239C1B8         @ 0239C1D4 f7ffff3a
    ldr      r2, [pc, #0x138]         @ 0239C1D8 38219fe5 | HW: WiFi hardware
    ldr      r3, [pc, #0x138]         @ 0239C1DC 38319fe5
    mov      ip, #0                   @ 0239C1E0 00c0a0e3
    b        loc_0239C214             @ 0239C1E4 0a0000ea

@ ======================================================================
@ wifi_hw_0239C1E8  [arm]  addr=0x0239C1E8 size=0x40  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239C1E8
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C1E8:
    .arm
    ldrh     r1, [r2]                 @ 0239C1E8 b010d2e1
    cmp      r1, r3                   @ 0239C1EC 030051e1
    beq      loc_0239C200             @ 0239C1F0 0200000a
    cmp      r0, #0x20                @ 0239C1F4 200050e3
    add      r0, r0, #1               @ 0239C1F8 010080e2
    bhi      loc_0239C2F4             @ 0239C1FC 3c00008a
loc_0239C200:
    sub      r1, r3, #1               @ 0239C200 011043e2
    lsl      r1, r1, #0x10            @ 0239C204 0118a0e1
    add      ip, ip, #2               @ 0239C208 02c08ce2
    add      r2, r2, #2               @ 0239C20C 022082e2
    lsr      r3, r1, #0x10            @ 0239C210 2138a0e1
loc_0239C214:
    cmp      ip, #0x2000              @ 0239C214 020a5ce3
    blo      wifi_hw_0239C1E8         @ 0239C218 f2ffff3a
    ldr      r2, [pc, #0xf4]          @ 0239C21C f4209fe5 | HW: WiFi hardware
    ldr      r3, [pc, #0xf8]          @ 0239C220 f8309fe5
    mov      ip, #0                   @ 0239C224 00c0a0e3

@ ======================================================================
@ wifi_hw_0239C228  [arm]  addr=0x0239C228 size=0x2C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239C228
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C228:
    .arm
    mvn      r1, r3                   @ 0239C228 0310e0e1
    add      ip, ip, #2               @ 0239C22C 02c08ce2
    lsl      r1, r1, #0x10            @ 0239C230 0118a0e1
    strh     r3, [r2], #2             @ 0239C234 b230c2e0
    cmp      ip, #0x2000              @ 0239C238 020a5ce3
    lsr      r3, r1, #0x10            @ 0239C23C 2138a0e1
    blo      wifi_hw_0239C228         @ 0239C240 f8ffff3a
    ldr      r2, [pc, #0xcc]          @ 0239C244 cc209fe5 | HW: WiFi hardware
    ldr      r3, [pc, #0xd0]          @ 0239C248 d0309fe5
    mov      ip, #0                   @ 0239C24C 00c0a0e3
    b        loc_0239C280             @ 0239C250 0a0000ea

@ ======================================================================
@ wifi_hw_0239C254  [arm]  addr=0x0239C254 size=0x40  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239C254
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C254:
    .arm
    ldrh     r1, [r2]                 @ 0239C254 b010d2e1
    cmp      r1, r3                   @ 0239C258 030051e1
    beq      loc_0239C26C             @ 0239C25C 0200000a
    cmp      r0, #0x20                @ 0239C260 200050e3
    add      r0, r0, #1               @ 0239C264 010080e2
    bhi      loc_0239C2F4             @ 0239C268 2100008a
loc_0239C26C:
    mvn      r1, r3                   @ 0239C26C 0310e0e1
    lsl      r1, r1, #0x10            @ 0239C270 0118a0e1
    add      ip, ip, #2               @ 0239C274 02c08ce2
    add      r2, r2, #2               @ 0239C278 022082e2
    lsr      r3, r1, #0x10            @ 0239C27C 2138a0e1
loc_0239C280:
    cmp      ip, #0x2000              @ 0239C280 020a5ce3
    blo      wifi_hw_0239C254         @ 0239C284 f2ffff3a
    ldr      r2, [pc, #0x88]          @ 0239C288 88209fe5 | HW: WiFi hardware
    ldr      r3, [pc, #0x90]          @ 0239C28C 90309fe5
    mov      ip, #0                   @ 0239C290 00c0a0e3

@ ======================================================================
@ wifi_hw_0239C294  [arm]  addr=0x0239C294 size=0x2C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239C294
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C294:
    .arm
    mvn      r1, r3                   @ 0239C294 0310e0e1
    add      ip, ip, #2               @ 0239C298 02c08ce2
    lsl      r1, r1, #0x10            @ 0239C29C 0118a0e1
    strh     r3, [r2], #2             @ 0239C2A0 b230c2e0
    cmp      ip, #0x2000              @ 0239C2A4 020a5ce3
    lsr      r3, r1, #0x10            @ 0239C2A8 2138a0e1
    blo      wifi_hw_0239C294         @ 0239C2AC f8ffff3a
    ldr      r2, [pc, #0x60]          @ 0239C2B0 60209fe5 | HW: WiFi hardware
    ldr      r3, [pc, #0x68]          @ 0239C2B4 68309fe5
    mov      ip, #0                   @ 0239C2B8 00c0a0e3
    b        loc_0239C2EC             @ 0239C2BC 0a0000ea

@ ======================================================================
@ sub_0239C2C0  [arm]  addr=0x0239C2C0 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239C2C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239C2C0:
    .arm
    ldrh     r1, [r2]                 @ 0239C2C0 b010d2e1
    cmp      r1, r3                   @ 0239C2C4 030051e1
    beq      loc_0239C2D8             @ 0239C2C8 0200000a
    cmp      r0, #0x20                @ 0239C2CC 200050e3
    add      r0, r0, #1               @ 0239C2D0 010080e2
    bhi      loc_0239C2F4             @ 0239C2D4 0600008a
loc_0239C2D8:
    mvn      r1, r3                   @ 0239C2D8 0310e0e1
    lsl      r1, r1, #0x10            @ 0239C2DC 0118a0e1
    add      ip, ip, #2               @ 0239C2E0 02c08ce2
    add      r2, r2, #2               @ 0239C2E4 022082e2
    lsr      r3, r1, #0x10            @ 0239C2E8 2138a0e1
loc_0239C2EC:
    cmp      ip, #0x2000              @ 0239C2EC 020a5ce3
    blo      sub_0239C2C0             @ 0239C2F0 f2ffff3a
loc_0239C2F4:
    cmp      r0, #0                   @ 0239C2F4 000050e3
    ldrne    r0, [pc, #0x28]          @ 0239C2F8 28009f15
    ldrne    r0, [r0]                 @ 0239C2FC 00009015
    addne    r0, r0, #0x300           @ 0239C300 030c8012
    ldrhne   r1, [r0, #0x3e]          @ 0239C304 be13d011
    orrne    r1, r1, #2               @ 0239C308 02108113
    strhne   r1, [r0, #0x3e]          @ 0239C30C be13c011
    pop      {r3, lr}                 @ 0239C310 0840bde8
    bx       lr                       @ 0239C314 1eff2fe1
    .word    0x04804000          @ 0239C318 | HW: WiFi hardware
    .word    0x0000FFFF          @ 0239C31C
    .word    0x00005A5A          @ 0239C320
    .word    0x0000A5A5          @ 0239C324
    .word    0x0380FFF4          @ 0239C328

@ ======================================================================
@ sub_0239C32C  [arm]  addr=0x0239C32C size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239C32C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0239C32C f84f2de9
    ldr      r0, [pc, #0x2c0]         @ 0239C330 c0029fe5
    mov      fp, #0                   @ 0239C334 00b0a0e3
    ldr      r0, [r0]                 @ 0239C338 000090e5
    ldr      sl, [pc, #0x2b8]         @ 0239C33C b8a29fe5
    add      r0, r0, #0x500           @ 0239C340 050c80e2
    ldrh     r0, [r0, #0xfc]          @ 0239C344 bc0fd0e1
    mov      r5, #0xff                @ 0239C348 ff50a0e3
    cmp      r0, #5                   @ 0239C34C 050050e3
    ldrne    sl, [pc, #0x2a8]         @ 0239C350 a8a29f15
    mov      r7, fp                   @ 0239C354 0b70a0e1
    mov      r6, #0                   @ 0239C358 0060a0e3
    mvn      r4, #0                   @ 0239C35C 0040e0e3
    b        loc_0239C380             @ 0239C360 060000ea

@ ======================================================================
@ wifi_hw_0239C364  [arm]  addr=0x0239C364 size=0x30  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239B420, wifi_hw_0239C364
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C364:
    .arm
    mov      r0, r6                   @ 0239C364 0600a0e1
    mov      r1, r5                   @ 0239C368 0510a0e1
    bl       wifi_hw_0239B420         @ 0239C36C 2bfcffeb
    cmp      r0, r4                   @ 0239C370 040050e1
    moveq    r7, #1                   @ 0239C374 0170a003
    beq      loc_0239C5D4             @ 0239C378 9500000a
    add      r6, r6, #1               @ 0239C37C 016086e2
loc_0239C380:
    cmp      r6, #0x69                @ 0239C380 690056e3
    blo      wifi_hw_0239C364         @ 0239C384 f6ffff3a
    mov      r5, #0                   @ 0239C388 0050a0e3
    mov      r4, r5                   @ 0239C38C 0540a0e1
    b        loc_0239C3D0             @ 0239C390 0e0000ea

@ ======================================================================
@ wifi_hw_0239C394  [arm]  addr=0x0239C394 size=0x4C  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239B3FC, wifi_hw_0239C394
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C394:
    .arm
    lsl      r0, r4, #1               @ 0239C394 8400a0e1
    ldrh     r0, [sl, r0]             @ 0239C398 b0009ae1
    cmp      r5, r0                   @ 0239C39C 000055e1
    addeq    r4, r4, #1               @ 0239C3A0 01408402
    beq      loc_0239C3CC             @ 0239C3A4 0800000a
    mov      r0, r5                   @ 0239C3A8 0500a0e1
    bl       wifi_hw_0239B3FC         @ 0239C3AC 12fcffeb
    lsl      r0, r0, #0x10            @ 0239C3B0 0008a0e1
    lsr      r0, r0, #0x10            @ 0239C3B4 2008a0e1
    cmp      r0, #0xff                @ 0239C3B8 ff0050e3
    beq      loc_0239C3CC             @ 0239C3BC 0200000a
    cmp      r7, #0x20                @ 0239C3C0 200057e3
    add      r7, r7, #1               @ 0239C3C4 017087e2
    bhi      loc_0239C5D4             @ 0239C3C8 8100008a
loc_0239C3CC:
    add      r5, r5, #1               @ 0239C3CC 015085e2
loc_0239C3D0:
    cmp      r5, #0x69                @ 0239C3D0 690055e3
    blo      wifi_hw_0239C394         @ 0239C3D4 eeffff3a
    mov      r5, #0                   @ 0239C3D8 0050a0e3
    mov      r4, r5                   @ 0239C3DC 0540a0e1

@ ======================================================================
@ wifi_hw_0239C3E0  [arm]  addr=0x0239C3E0 size=0x20  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239B420, wifi_hw_0239C3E0
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C3E0:
    .arm
    mov      r0, r5                   @ 0239C3E0 0500a0e1
    mov      r1, r4                   @ 0239C3E4 0410a0e1
    bl       wifi_hw_0239B420         @ 0239C3E8 0cfcffeb
    add      r5, r5, #1               @ 0239C3EC 015085e2
    cmp      r5, #0x69                @ 0239C3F0 690055e3
    blo      wifi_hw_0239C3E0         @ 0239C3F4 f9ffff3a
    mov      r5, r4                   @ 0239C3F8 0450a0e1
    b        loc_0239C438             @ 0239C3FC 0d0000ea

@ ======================================================================
@ wifi_hw_0239C400  [arm]  addr=0x0239C400 size=0x48  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239B3FC, wifi_hw_0239C400
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C400:
    .arm
    lsl      r0, r5, #1               @ 0239C400 8500a0e1
    ldrh     r0, [sl, r0]             @ 0239C404 b0009ae1
    cmp      r4, r0                   @ 0239C408 000054e1
    addeq    r5, r5, #1               @ 0239C40C 01508502
    beq      loc_0239C434             @ 0239C410 0700000a
    mov      r0, r4                   @ 0239C414 0400a0e1
    bl       wifi_hw_0239B3FC         @ 0239C418 f7fbffeb
    lsl      r0, r0, #0x10            @ 0239C41C 0008a0e1
    lsrs     r0, r0, #0x10            @ 0239C420 2008b0e1
    beq      loc_0239C434             @ 0239C424 0200000a
    cmp      r7, #0x20                @ 0239C428 200057e3
    add      r7, r7, #1               @ 0239C42C 017087e2
    bhi      loc_0239C5D4             @ 0239C430 6700008a
loc_0239C434:
    add      r4, r4, #1               @ 0239C434 014084e2
loc_0239C438:
    cmp      r4, #0x69                @ 0239C438 690054e3
    blo      wifi_hw_0239C400         @ 0239C43C efffff3a
    mov      r4, #0x55                @ 0239C440 5540a0e3
    mov      r5, #0                   @ 0239C444 0050a0e3

@ ======================================================================
@ wifi_hw_0239C448  [arm]  addr=0x0239C448 size=0x34  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239B420, wifi_hw_0239C448
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C448:
    .arm
    mov      r0, r5                   @ 0239C448 0500a0e1
    mov      r1, r4                   @ 0239C44C 0410a0e1
    bl       wifi_hw_0239B420         @ 0239C450 f2fbffeb
    mvn      r0, r4                   @ 0239C454 0400e0e1
    add      r5, r5, #1               @ 0239C458 015085e2
    lsl      r0, r0, #0x10            @ 0239C45C 0008a0e1
    cmp      r5, #0x69                @ 0239C460 690055e3
    lsr      r4, r0, #0x10            @ 0239C464 2048a0e1
    blo      wifi_hw_0239C448         @ 0239C468 f6ffff3a
    mov      r4, #0                   @ 0239C46C 0040a0e3
    mov      r6, r4                   @ 0239C470 0460a0e1
    mov      r5, #0x55                @ 0239C474 5550a0e3
    b        loc_0239C4C0             @ 0239C478 100000ea

@ ======================================================================
@ wifi_hw_0239C47C  [arm]  addr=0x0239C47C size=0x54  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239B3FC, wifi_hw_0239C47C
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C47C:
    .arm
    lsl      r0, r6, #1               @ 0239C47C 8600a0e1
    ldrh     r0, [sl, r0]             @ 0239C480 b0009ae1
    cmp      r4, r0                   @ 0239C484 000054e1
    addeq    r6, r6, #1               @ 0239C488 01608602
    beq      loc_0239C4B4             @ 0239C48C 0800000a
    mov      r0, r4                   @ 0239C490 0400a0e1
    bl       wifi_hw_0239B3FC         @ 0239C494 d8fbffeb
    lsl      r0, r0, #0x10            @ 0239C498 0008a0e1
    lsr      r0, r0, #0x10            @ 0239C49C 2008a0e1
    cmp      r0, r5                   @ 0239C4A0 050050e1
    beq      loc_0239C4B4             @ 0239C4A4 0200000a
    cmp      r7, #0x20                @ 0239C4A8 200057e3
    add      r7, r7, #1               @ 0239C4AC 017087e2
    bhi      loc_0239C5D4             @ 0239C4B0 4700008a
loc_0239C4B4:
    mvn      r0, r5                   @ 0239C4B4 0500e0e1
    and      r5, r0, #0xff            @ 0239C4B8 ff5000e2
    add      r4, r4, #1               @ 0239C4BC 014084e2
loc_0239C4C0:
    cmp      r4, #0x69                @ 0239C4C0 690054e3
    blo      wifi_hw_0239C47C         @ 0239C4C4 ecffff3a
    mov      r5, #0xff                @ 0239C4C8 ff50a0e3
    mov      r4, #0                   @ 0239C4CC 0040a0e3

@ ======================================================================
@ wifi_hw_0239C4D0  [arm]  addr=0x0239C4D0 size=0x34  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239B420, wifi_hw_0239C4D0
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C4D0:
    .arm
    mov      r0, r4                   @ 0239C4D0 0400a0e1
    mov      r1, r5                   @ 0239C4D4 0510a0e1
    bl       wifi_hw_0239B420         @ 0239C4D8 d0fbffeb
    sub      r0, r5, #1               @ 0239C4DC 010045e2
    add      r4, r4, #1               @ 0239C4E0 014084e2
    lsl      r0, r0, #0x10            @ 0239C4E4 0008a0e1
    cmp      r4, #0x69                @ 0239C4E8 690054e3
    lsr      r5, r0, #0x10            @ 0239C4EC 2058a0e1
    blo      wifi_hw_0239C4D0         @ 0239C4F0 f6ffff3a
    mov      r4, #0                   @ 0239C4F4 0040a0e3
    mov      r6, r4                   @ 0239C4F8 0460a0e1
    mov      r5, #0xff                @ 0239C4FC ff50a0e3
    b        loc_0239C54C             @ 0239C500 110000ea

@ ======================================================================
@ wifi_hw_0239C504  [arm]  addr=0x0239C504 size=0x60  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239B3FC, wifi_hw_0239C504
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C504:
    .arm
    lsl      r0, r6, #1               @ 0239C504 8600a0e1
    ldrh     r0, [sl, r0]             @ 0239C508 b0009ae1
    cmp      r4, r0                   @ 0239C50C 000054e1
    addeq    r6, r6, #1               @ 0239C510 01608602
    beq      loc_0239C53C             @ 0239C514 0800000a
    mov      r0, r4                   @ 0239C518 0400a0e1
    bl       wifi_hw_0239B3FC         @ 0239C51C b6fbffeb
    lsl      r0, r0, #0x10            @ 0239C520 0008a0e1
    lsr      r0, r0, #0x10            @ 0239C524 2008a0e1
    cmp      r0, r5                   @ 0239C528 050050e1
    beq      loc_0239C53C             @ 0239C52C 0200000a
    cmp      r7, #0x20                @ 0239C530 200057e3
    add      r7, r7, #1               @ 0239C534 017087e2
    bhi      loc_0239C5D4             @ 0239C538 2500008a
loc_0239C53C:
    sub      r0, r5, #1               @ 0239C53C 010045e2
    lsl      r0, r0, #0x10            @ 0239C540 0008a0e1
    add      r4, r4, #1               @ 0239C544 014084e2
    lsr      r5, r0, #0x10            @ 0239C548 2058a0e1
loc_0239C54C:
    cmp      r4, #0x69                @ 0239C54C 690054e3
    blo      wifi_hw_0239C504         @ 0239C550 ebffff3a
    mov      r8, #0                   @ 0239C554 0080a0e3
    mov      sb, r8                   @ 0239C558 0890a0e1
    mov      r4, #1                   @ 0239C55C 0140a0e3
    b        loc_0239C5CC             @ 0239C560 190000ea

@ ======================================================================
@ wifi_hw_0239C564  [arm]  addr=0x0239C564 size=0x20  category=wifi_hw (inferred)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C564:
    .arm
    lsl      r0, sb, #1               @ 0239C564 8900a0e1
    ldrh     r0, [sl, r0]             @ 0239C568 b0009ae1
    cmp      r8, r0                   @ 0239C56C 000058e1
    addeq    sb, sb, #1               @ 0239C570 01908902
    beq      loc_0239C5C8             @ 0239C574 1300000a
    mov      r6, r4                   @ 0239C578 0460a0e1
    mov      r5, fp                   @ 0239C57C 0b50a0e1
    b        loc_0239C5C0             @ 0239C580 0e0000ea

@ ======================================================================
@ wifi_hw_0239C584  [arm]  addr=0x0239C584 size=0x94  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239B420, wifi_hw_0239B3FC, wifi_hw_0239C584, wifi_hw_0239C564
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C584:
    .arm
    mov      r0, r8                   @ 0239C584 0800a0e1
    mov      r1, r6                   @ 0239C588 0610a0e1
    bl       wifi_hw_0239B420         @ 0239C58C a3fbffeb
    mov      r0, r8                   @ 0239C590 0800a0e1
    bl       wifi_hw_0239B3FC         @ 0239C594 98fbffeb
    lsl      r0, r0, #0x10            @ 0239C598 0008a0e1
    lsr      r0, r0, #0x10            @ 0239C59C 2008a0e1
    cmp      r0, r6                   @ 0239C5A0 060050e1
    beq      loc_0239C5B4             @ 0239C5A4 0200000a
    cmp      r7, #0x20                @ 0239C5A8 200057e3
    add      r7, r7, #1               @ 0239C5AC 017087e2
    bhi      loc_0239C5D4             @ 0239C5B0 0700008a
loc_0239C5B4:
    lsl      r0, r6, #1               @ 0239C5B4 8600a0e1
    and      r6, r0, #0xff            @ 0239C5B8 ff6000e2
    add      r5, r5, #1               @ 0239C5BC 015085e2
loc_0239C5C0:
    cmp      r5, #9                   @ 0239C5C0 090055e3
    blo      wifi_hw_0239C584         @ 0239C5C4 eeffff3a
loc_0239C5C8:
    add      r8, r8, #1               @ 0239C5C8 018088e2
loc_0239C5CC:
    cmp      r8, #0x69                @ 0239C5CC 690058e3
    blo      wifi_hw_0239C564         @ 0239C5D0 e3ffff3a
loc_0239C5D4:
    cmp      r7, #0                   @ 0239C5D4 000057e3
    ldrne    r0, [pc, #0x18]          @ 0239C5D8 18009f15
    ldrne    r0, [r0]                 @ 0239C5DC 00009015
    addne    r0, r0, #0x300           @ 0239C5E0 030c8012
    ldrhne   r1, [r0, #0x3e]          @ 0239C5E4 be13d011
    orrne    r1, r1, #8               @ 0239C5E8 08108113
    strhne   r1, [r0, #0x3e]          @ 0239C5EC be13c011
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0239C5F0 f84fbde8
    bx       lr                       @ 0239C5F4 1eff2fe1
    .word    0x0380FFF4          @ 0239C5F8
    .word    0x027F60EA          @ 0239C5FC
    .word    0x027F611C          @ 0239C600
    .word    0xE59F0008          @ 0239C604
    .word    0xE3A01B02          @ 0239C608
    .word    0xE1C010B0          @ 0239C60C
    .word    0xE12FFF1E          @ 0239C610
    .word    0x04808010          @ 0239C614 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239C618  [arm]  addr=0x0239C618 size=0x78  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_023A17F4
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239C618:
    .arm
    push     {r4, lr}                 @ 0239C618 10402de9
    ldrh     r1, [r0]                 @ 0239C61C b010d0e1
    mov      r4, #0                   @ 0239C620 0040a0e3
    cmp      r1, #2                   @ 0239C624 020051e3
    bne      loc_0239C658             @ 0239C628 0a00001a
    ldr      r2, [pc, #0x54]          @ 0239C62C 54209fe5 | HW: WiFi hardware
    ldr      r3, [r0, #8]             @ 0239C630 083090e5
    ldr      r1, [pc, #0x50]          @ 0239C634 50109fe5
    ldrh     r2, [r2]                 @ 0239C638 b020d2e1
    and      r1, r3, r1               @ 0239C63C 011003e0
    lsr      r1, r1, #1               @ 0239C640 a110a0e1
    orr      r1, r1, #0x8000          @ 0239C644 021981e3
    cmp      r1, r2                   @ 0239C648 020051e1
    movne    r1, #1                   @ 0239C64C 0110a013
    strhne   r1, [r0]                 @ 0239C650 b010c011
    orrne    r4, r4, #1               @ 0239C654 01408413
loc_0239C658:
    ldrh     r1, [r0]                 @ 0239C658 b010d0e1
    cmp      r1, #1                   @ 0239C65C 010051e3
    bne      loc_0239C67C             @ 0239C660 0500001a
    ldr      r1, [r0, #8]             @ 0239C664 081090e5
    ldrh     r1, [r1]                 @ 0239C668 b010d1e1
    tst      r1, #1                   @ 0239C66C 010011e3
    beq      loc_0239C67C             @ 0239C670 0100000a
    bl       wifi_hw_023A17F4         @ 0239C674 5e1400eb
    orr      r4, r4, #2               @ 0239C678 024084e3
loc_0239C67C:
    mov      r0, r4                   @ 0239C67C 0400a0e1
    pop      {r4, lr}                 @ 0239C680 1040bde8
    bx       lr                       @ 0239C684 1eff2fe1
    .word    0x04808094          @ 0239C688 | HW: WiFi hardware
    .word    0x00003FFF          @ 0239C68C

@ ======================================================================
@ sub_0239C690  [arm]  addr=0x0239C690 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239C690:
    .arm
    push     {r4, lr}                 @ 0239C690 10402de9
    ldr      r1, [pc, #0x18]          @ 0239C694 18109fe5
    mov      r4, #0x1000000           @ 0239C698 0144a0e3
    mov      r0, r4                   @ 0239C69C 0400a0e1
    bl       #0x33abb1c               @ 0239C6A0 1d3d40eb
    mov      r0, r4                   @ 0239C6A4 0400a0e1
    bl       #0x33abc4c               @ 0239C6A8 673d40eb
    pop      {r4, lr}                 @ 0239C6AC 1040bde8
    bx       lr                       @ 0239C6B0 1eff2fe1
    .word    0x037F91D8          @ 0239C6B4

@ ======================================================================
@ sub_0239C6B8  [arm]  addr=0x0239C6B8 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239C6B8:
    .arm
    push     {r4, lr}                 @ 0239C6B8 10402de9
    mov      r4, #0x1000000           @ 0239C6BC 0144a0e3
    mov      r0, r4                   @ 0239C6C0 0400a0e1
    bl       #0x33abc84               @ 0239C6C4 6e3d40eb
    mov      r0, r4                   @ 0239C6C8 0400a0e1
    mov      r1, #0                   @ 0239C6CC 0010a0e3
    bl       #0x33abb1c               @ 0239C6D0 113d40eb
    pop      {r4, lr}                 @ 0239C6D4 1040bde8
    bx       lr                       @ 0239C6D8 1eff2fe1

@ ======================================================================
@ sub_0239C6DC  [arm]  addr=0x0239C6DC size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0239C774
@   - Called from 5 known site(s)
@ ======================================================================
sub_0239C6DC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0239C6DC f0412de9
    mov      r8, r0                   @ 0239C6E0 0080a0e1
    ldrh     r0, [r8]                 @ 0239C6E4 b000d8e1
    tst      r0, #1                   @ 0239C6E8 010010e3
    movne    r0, #0                   @ 0239C6EC 0000a013
    bne      loc_0239C778             @ 0239C6F0 2000001a
    ldr      r4, [pc, #0x84]          @ 0239C6F4 84409fe5
    ldr      r0, [r4]                 @ 0239C6F8 000094e5
    add      r1, r0, #0x500           @ 0239C6FC 051c80e2
    ldrh     r1, [r1, #0x30]          @ 0239C700 b013d1e1
    cmp      r1, #1                   @ 0239C704 010051e3
    bls      thunk_0239C774           @ 0239C708 1900009a
    ldr      r1, [r0, #0x31c]         @ 0239C70C 1c1390e5
    mov      r7, #0                   @ 0239C710 0070a0e3
    add      r5, r1, #0x1c            @ 0239C714 1c5081e2
    mov      r6, #1                   @ 0239C718 0160a0e3
    b        loc_0239C764             @ 0239C71C 100000ea

@ ======================================================================
@ sub_0239C720  [arm]  addr=0x0239C720 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239B2AC, sub_0239C720
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239C720:
    .arm
    ldrh     r1, [r5]                 @ 0239C720 b010d5e1
    cmp      r1, #0                   @ 0239C724 000051e3
    beq      loc_0239C75C             @ 0239C728 0b00000a
    mov      r1, r8                   @ 0239C72C 0810a0e1
    add      r0, r5, #4               @ 0239C730 040085e2
    bl       sub_0239B2AC             @ 0239C734 dcfaffeb
    cmp      r0, #0                   @ 0239C738 000050e3
    movne    r0, r6                   @ 0239C73C 0600a011
    bne      loc_0239C778             @ 0239C740 0c00001a
    ldr      r0, [r4]                 @ 0239C744 000094e5
    add      r7, r7, #1               @ 0239C748 017087e2
    add      r1, r0, #0x500           @ 0239C74C 051c80e2
    ldrh     r1, [r1, #0x30]          @ 0239C750 b013d1e1
    cmp      r7, r1                   @ 0239C754 010057e1
    bhs      thunk_0239C774           @ 0239C758 0500002a
loc_0239C75C:
    add      r6, r6, #1               @ 0239C75C 016086e2
    add      r5, r5, #0x1c            @ 0239C760 1c5085e2
loc_0239C764:
    add      r1, r0, #0x300           @ 0239C764 031c80e2
    ldrh     r1, [r1, #0x22]          @ 0239C768 b212d1e1
    cmp      r6, r1                   @ 0239C76C 010056e1
    blo      sub_0239C720             @ 0239C770 eaffff3a

@ ======================================================================
@ thunk_0239C774  [arm]  addr=0x0239C774 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239C774:
    .arm
    mov      r0, #0xff                @ 0239C774 ff00a0e3
loc_0239C778:
    pop      {r4, r5, r6, r7, r8, lr} @ 0239C778 f041bde8
    bx       lr                       @ 0239C77C 1eff2fe1
    .word    0x0380FFF4          @ 0239C780

@ ======================================================================
@ sub_0239C784  [arm]  addr=0x0239C784 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239C834
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239C784:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0239C784 f0472de9
    ldr      r5, [pc, #0x130]         @ 0239C788 30519fe5
    mov      r4, r0                   @ 0239C78C 0040a0e1
    ldr      r0, [r5]                 @ 0239C790 000095e5
    ldrh     r1, [r4]                 @ 0239C794 b010d4e1
    add      r6, r0, #0x31c           @ 0239C798 c76f80e2
    tst      r1, #1                   @ 0239C79C 010011e3
    movne    r0, #0                   @ 0239C7A0 0000a013
    bne      loc_0239C8B8             @ 0239C7A4 4300001a
    add      r1, r0, #0x500           @ 0239C7A8 051c80e2
    ldrh     r1, [r1, #0x30]          @ 0239C7AC b013d1e1
    mov      r8, #1                   @ 0239C7B0 0180a0e3
    cmp      r1, #1                   @ 0239C7B4 010051e3
    bls      wifi_hw_0239C834         @ 0239C7B8 1d00009a
    ldr      r1, [r6]                 @ 0239C7BC 001096e5
    mov      sl, #0                   @ 0239C7C0 00a0a0e3
    mov      sb, sl                   @ 0239C7C4 0a90a0e1
    add      r7, r1, #0x1c            @ 0239C7C8 1c7081e2
    b        loc_0239C820             @ 0239C7CC 130000ea

@ ======================================================================
@ sub_0239C7D0  [arm]  addr=0x0239C7D0 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239B2AC, sub_0239C7D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239C7D0:
    .arm
    ldrh     r1, [r7]                 @ 0239C7D0 b010d7e1
    cmp      r1, #0                   @ 0239C7D4 000051e3
    beq      loc_0239C810             @ 0239C7D8 0c00000a
    mov      r1, r4                   @ 0239C7DC 0410a0e1
    add      r0, r7, #4               @ 0239C7E0 040087e2
    bl       sub_0239B2AC             @ 0239C7E4 b0faffeb
    cmp      r0, #0                   @ 0239C7E8 000050e3
    movne    r0, r8                   @ 0239C7EC 0800a011
    bne      loc_0239C8B8             @ 0239C7F0 3000001a
    ldr      r0, [r5]                 @ 0239C7F4 000095e5
    add      sb, sb, #1               @ 0239C7F8 019089e2
    add      r1, r0, #0x500           @ 0239C7FC 051c80e2
    ldrh     r1, [r1, #0x30]          @ 0239C800 b013d1e1
    cmp      sb, r1                   @ 0239C804 010059e1
    bhs      loc_0239C82C             @ 0239C808 0700002a
    b        loc_0239C818             @ 0239C80C 010000ea
loc_0239C810:
    cmp      sl, #0                   @ 0239C810 00005ae3
    moveq    sl, r8                   @ 0239C814 08a0a001
loc_0239C818:
    add      r8, r8, #1               @ 0239C818 018088e2
    add      r7, r7, #0x1c            @ 0239C81C 1c7087e2
loc_0239C820:
    ldrh     r1, [r6, #6]             @ 0239C820 b610d6e1
    cmp      r8, r1                   @ 0239C824 010058e1
    blo      sub_0239C7D0             @ 0239C828 e8ffff3a
loc_0239C82C:
    cmp      sl, #0                   @ 0239C82C 00005ae3
    movne    r8, sl                   @ 0239C830 0a80a011

@ ======================================================================
@ wifi_hw_0239C834  [arm]  addr=0x0239C834 size=0x2C  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239C8A8
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C834:
    .arm
    add      r0, r0, #0x300           @ 0239C834 030c80e2
    ldrh     r0, [r0, #0x22]          @ 0239C838 b202d0e1
    cmp      r8, r0                   @ 0239C83C 000058e1
    blo      wifi_hw_0239C8A8         @ 0239C840 1800003a
    ldr      r7, [r6]                 @ 0239C844 007096e5
    ldrh     r5, [r6, #6]             @ 0239C848 b650d6e1
    mov      r3, #0x10000             @ 0239C84C 0138a0e3
    mov      r6, #1                   @ 0239C850 0160a0e3
    mov      r8, #0                   @ 0239C854 0080a0e3
    mov      r0, #0x1c                @ 0239C858 1c00a0e3
    b        loc_0239C894             @ 0239C85C 0c0000ea

@ ======================================================================
@ wifi_hw_0239C860  [arm]  addr=0x0239C860 size=0x48  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Calls: wifi_hw_0239C860
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C860:
    .arm
    mul      r2, r6, r0               @ 0239C860 960002e0
    ldrh     r1, [r7, r2]             @ 0239C864 b21097e1
    add      r2, r7, r2               @ 0239C868 022087e0
    cmp      r1, #0x30                @ 0239C86C 300051e3
    bhs      loc_0239C890             @ 0239C870 0600002a
    ldrh     r1, [r2, #0x16]          @ 0239C874 b611d2e1
    cmp      r1, #0                   @ 0239C878 000051e3
    bne      loc_0239C890             @ 0239C87C 0300001a
    ldrh     r1, [r2, #0x18]          @ 0239C880 b811d2e1
    cmp      r3, r1                   @ 0239C884 010053e1
    movhi    r3, r1                   @ 0239C888 0130a081
    movhi    r8, r6                   @ 0239C88C 0680a081
loc_0239C890:
    add      r6, r6, #1               @ 0239C890 016086e2
loc_0239C894:
    cmp      r6, r5                   @ 0239C894 050056e1
    blo      wifi_hw_0239C860         @ 0239C898 f0ffff3a
    cmp      r8, #0                   @ 0239C89C 000058e3
    moveq    r0, #0xff                @ 0239C8A0 ff00a003
    beq      loc_0239C8B8             @ 0239C8A4 0300000a

@ ======================================================================
@ wifi_hw_0239C8A8  [arm]  addr=0x0239C8A8 size=0x1C  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239D34C
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239C8A8:
    .arm
    mov      r0, r8                   @ 0239C8A8 0800a0e1
    mov      r1, r4                   @ 0239C8AC 0410a0e1
    bl       wifi_hw_0239D34C         @ 0239C8B0 a50200eb
    mov      r0, r8                   @ 0239C8B4 0800a0e1
loc_0239C8B8:
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 0239C8B8 f047bde8
    bx       lr                       @ 0239C8BC 1eff2fe1
    .word    0x0380FFF4          @ 0239C8C0

@ ======================================================================
@ wifi_hw_0239C8C4  [arm]  addr=0x0239C8C4 size=0x5C  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239CEE4
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_0239C8C4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239C8C4 f8402de9
    ldr      r2, [pc, #0x4c]          @ 0239C8C8 4c209fe5
    mov      r7, r0                   @ 0239C8CC 0070a0e1
    ldr      r2, [r2]                 @ 0239C8D0 002092e5
    mov      r0, #0x1000000           @ 0239C8D4 0104a0e3
    add      r4, r2, #0x1ac           @ 0239C8D8 6b4f82e2
    mov      r6, r1                   @ 0239C8DC 0160a0e1
    bl       #0x33abc84               @ 0239C8E0 e73c40eb
    ldrh     r1, [r4, #8]             @ 0239C8E4 b810d4e1
    mov      r5, r0                   @ 0239C8E8 0050a0e1
    cmp      r1, #0                   @ 0239C8EC 000051e3
    bne      loc_0239C8FC             @ 0239C8F0 0100001a
    mov      r0, #0                   @ 0239C8F4 0000a0e3
    bl       wifi_hw_0239CEE4         @ 0239C8F8 790100eb
loc_0239C8FC:
    mov      r0, r7                   @ 0239C8FC 0700a0e1
    mov      r1, r4                   @ 0239C900 0410a0e1
    mov      r2, r6                   @ 0239C904 0620a0e1
    bl       #0x33a87e0               @ 0239C908 b42f40eb
    mov      r0, r5                   @ 0239C90C 0500a0e1
    bl       #0x33abc4c               @ 0239C910 cd3c40eb
    pop      {r3, r4, r5, r6, r7, lr} @ 0239C914 f840bde8
    bx       lr                       @ 0239C918 1eff2fe1
    .word    0x0380FFF4          @ 0239C91C

@ ======================================================================
@ wifi_hw_0239C920  [arm]  addr=0x0239C920 size=0x8C  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Calls: wifi_hw_0239CEE4
@   - Called from 5 known site(s)
@ ======================================================================
wifi_hw_0239C920:
    .arm
    push     {r4, r5, r6, lr}         @ 0239C920 70402de9
    ldr      r4, [pc, #0x7c]          @ 0239C924 7c409fe5
    ldrh     r5, [r0, #2]             @ 0239C928 b250d0e1
    ldr      r0, [r4]                 @ 0239C92C 000094e5
    mov      r1, #0x1c                @ 0239C930 1c10a0e3
    ldr      r2, [r0, #0x31c]         @ 0239C934 1c2390e5
    mov      r0, #0x1000000           @ 0239C938 0104a0e3
    mla      r6, r5, r1, r2           @ 0239C93C 952126e0
    bl       #0x33abc84               @ 0239C940 cf3c40eb
    ldr      r1, [r4]                 @ 0239C944 001094e5
    mov      r4, r0                   @ 0239C948 0040a0e1
    add      r0, r1, #0x300           @ 0239C94C 030c81e2
    ldrh     r0, [r0, #0x50]          @ 0239C950 b005d0e1
    cmp      r0, #1                   @ 0239C954 010050e3
    ldrheq   r0, [r6, #0x16]          @ 0239C958 b601d601
    cmpeq    r0, #0                   @ 0239C95C 00005003
    bne      loc_0239C96C             @ 0239C960 0100001a
    mov      r0, r5                   @ 0239C964 0500a0e1
    bl       wifi_hw_0239CEE4         @ 0239C968 5d0100eb
loc_0239C96C:
    ldrh     r1, [r6, #0x16]          @ 0239C96C b611d6e1
    mov      r0, r4                   @ 0239C970 0400a0e1
    add      r1, r1, #1               @ 0239C974 011081e2
    strh     r1, [r6, #0x16]          @ 0239C978 b611c6e1
    bl       #0x33abc4c               @ 0239C97C b23c40eb
    ldr      r0, [pc, #0x20]          @ 0239C980 20009fe5
    mov      r1, #1                   @ 0239C984 0110a0e3
    ldr      r0, [r0]                 @ 0239C988 000090e5
    add      r0, r0, #0x500           @ 0239C98C 050c80e2
    ldrh     r0, [r0, #0x38]          @ 0239C990 b803d0e1
    tst      r0, r1, lsl r5           @ 0239C994 110510e1
    ldrheq   r0, [r6, #0x1a]          @ 0239C998 ba01d601
    strheq   r0, [r6, #0x18]          @ 0239C99C b801c601
    pop      {r4, r5, r6, lr}         @ 0239C9A0 7040bde8
    bx       lr                       @ 0239C9A4 1eff2fe1
    .word    0x0380FFF4          @ 0239C9A8

@ ======================================================================
@ wifi_hw_0239C9AC  [arm]  addr=0x0239C9AC size=0x6C  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Calls: wifi_hw_0239CF94
@   - Called from 5 known site(s)
@ ======================================================================
wifi_hw_0239C9AC:
    .arm
    push     {r4, r5, r6, lr}         @ 0239C9AC 70402de9
    ldr      r4, [pc, #0x5c]          @ 0239C9B0 5c409fe5
    ldrh     r5, [r0, #2]             @ 0239C9B4 b250d0e1
    ldr      r0, [r4]                 @ 0239C9B8 000094e5
    mov      r1, #0x1c                @ 0239C9BC 1c10a0e3
    ldr      r2, [r0, #0x31c]         @ 0239C9C0 1c2390e5
    mov      r0, #0x1000000           @ 0239C9C4 0104a0e3
    mla      r6, r5, r1, r2           @ 0239C9C8 952126e0
    bl       #0x33abc84               @ 0239C9CC ac3c40eb
    ldr      r1, [r4]                 @ 0239C9D0 001094e5
    mov      r4, r0                   @ 0239C9D4 0040a0e1
    add      r0, r1, #0x300           @ 0239C9D8 030c81e2
    ldrh     r0, [r0, #0x50]          @ 0239C9DC b005d0e1
    cmp      r0, #1                   @ 0239C9E0 010050e3
    ldrheq   r0, [r6, #0x16]          @ 0239C9E4 b601d601
    cmpeq    r0, #1                   @ 0239C9E8 01005003
    bne      loc_0239C9F8             @ 0239C9EC 0100001a
    mov      r0, r5                   @ 0239C9F0 0500a0e1
    bl       wifi_hw_0239CF94         @ 0239C9F4 660100eb
loc_0239C9F8:
    ldrh     r1, [r6, #0x16]          @ 0239C9F8 b611d6e1
    mov      r0, r4                   @ 0239C9FC 0400a0e1
    sub      r1, r1, #1               @ 0239CA00 011041e2
    strh     r1, [r6, #0x16]          @ 0239CA04 b611c6e1
    bl       #0x33abc4c               @ 0239CA08 8f3c40eb
    pop      {r4, r5, r6, lr}         @ 0239CA0C 7040bde8
    bx       lr                       @ 0239CA10 1eff2fe1
    .word    0x0380FFF4          @ 0239CA14

@ ======================================================================
@ wifi_hw_0239CA18  [arm]  addr=0x0239CA18 size=0xE4  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Calls: sub_0239CEA4, wifi_hw_0239CD38, sub_0239CB74
@   - Called from 14 known site(s)
@ ======================================================================
wifi_hw_0239CA18:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239CA18 f8402de9
    ldr      r4, [pc, #0xd4]          @ 0239CA1C d4409fe5
    mov      r7, r0                   @ 0239CA20 0070a0e1
    mov      r0, #0x1000000           @ 0239CA24 0104a0e3
    mov      r6, r1                   @ 0239CA28 0160a0e1
    bl       #0x33abc84               @ 0239CA2C 943c40eb
    ldr      r1, [r4]                 @ 0239CA30 001094e5
    mov      r5, r0                   @ 0239CA34 0050a0e1
    cmp      r6, #0x40                @ 0239CA38 400056e3
    mov      r0, #1                   @ 0239CA3C 0100a0e3
    add      r1, r1, #0x500           @ 0239CA40 051c81e2
    bhs      loc_0239CAA0             @ 0239CA44 1500002a
    ldrh     r2, [r1, #0x34]          @ 0239CA48 b423d1e1
    lsl      r0, r0, r7               @ 0239CA4C 1007a0e1
    lsl      r0, r0, #0x10            @ 0239CA50 0008a0e1
    orr      r2, r2, r0, lsr #16      @ 0239CA54 202882e1
    strh     r2, [r1, #0x34]          @ 0239CA58 b423c1e1
    ldr      r1, [r4]                 @ 0239CA5C 001094e5
    add      r1, r1, #0x500           @ 0239CA60 051c81e2
    ldrh     r2, [r1, #0x36]          @ 0239CA64 b623d1e1
    orr      r0, r2, r0, lsr #16      @ 0239CA68 200882e1
    strh     r0, [r1, #0x36]          @ 0239CA6C b603c1e1
    ldr      r0, [r4]                 @ 0239CA70 000094e5
    add      r0, r0, #0x300           @ 0239CA74 030c80e2
    ldrh     r0, [r0, #0x50]          @ 0239CA78 b005d0e1
    cmp      r0, #1                   @ 0239CA7C 010050e3
    bne      loc_0239CAD4             @ 0239CA80 1300001a
    mov      r0, r7                   @ 0239CA84 0700a0e1
    bl       sub_0239CEA4             @ 0239CA88 050100eb
    cmp      r0, #0                   @ 0239CA8C 000050e3
    beq      loc_0239CAD4             @ 0239CA90 0f00000a
    mov      r0, r7                   @ 0239CA94 0700a0e1
    bl       wifi_hw_0239CD38         @ 0239CA98 a60000eb
    b        loc_0239CAD4             @ 0239CA9C 0c0000ea
loc_0239CAA0:
    ldrh     r2, [r1, #0x36]          @ 0239CAA0 b623d1e1
    mvn      r0, r0, lsl r7           @ 0239CAA4 1007e0e1
    lsl      r0, r0, #0x10            @ 0239CAA8 0008a0e1
    and      r0, r2, r0, lsr #16      @ 0239CAAC 200802e0
    strh     r0, [r1, #0x36]          @ 0239CAB0 b603c1e1
    ldr      r0, [r4]                 @ 0239CAB4 000094e5
    add      r0, r0, #0x500           @ 0239CAB8 050c80e2
    ldrh     r0, [r0, #0x32]          @ 0239CABC b203d0e1
    asr      r0, r0, r7               @ 0239CAC0 5007a0e1
    tst      r0, #1                   @ 0239CAC4 010010e3
    beq      loc_0239CAD4             @ 0239CAC8 0100000a
    mov      r0, r7                   @ 0239CACC 0700a0e1
    bl       sub_0239CB74             @ 0239CAD0 270000eb
loc_0239CAD4:
    ldr      r2, [r4]                 @ 0239CAD4 002094e5
    mov      r0, #0x1c                @ 0239CAD8 1c00a0e3
    mul      r1, r7, r0               @ 0239CADC 970001e0
    ldr      r2, [r2, #0x31c]         @ 0239CAE0 1c2392e5
    mov      r0, r5                   @ 0239CAE4 0500a0e1
    strh     r6, [r2, r1]             @ 0239CAE8 b16082e1
    bl       #0x33abc4c               @ 0239CAEC 563c40eb
    pop      {r3, r4, r5, r6, r7, lr} @ 0239CAF0 f840bde8
    bx       lr                       @ 0239CAF4 1eff2fe1
    .word    0x0380FFF4          @ 0239CAF8

@ ======================================================================
@ wifi_hw_0239CAFC  [arm]  addr=0x0239CAFC size=0x20  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_0239CAFC:
    .arm
    ldr      r3, [pc, #0x14]          @ 0239CAFC 14309fe5
    mov      r2, #0x1c                @ 0239CB00 1c20a0e3
    ldr      r3, [r3]                 @ 0239CB04 003093e5
    ldr      r3, [r3, #0x31c]         @ 0239CB08 1c3393e5
    mla      r2, r0, r2, r3           @ 0239CB0C 903222e0
    strh     r1, [r2, #0xa]           @ 0239CB10 ba10c2e1
    bx       lr                       @ 0239CB14 1eff2fe1
    .word    0x0380FFF4          @ 0239CB18

@ ======================================================================
@ wifi_hw_0239CB1C  [arm]  addr=0x0239CB1C size=0x58  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
wifi_hw_0239CB1C:
    .arm
    ldr      r3, [pc, #0x44]          @ 0239CB1C 44309fe5
    mov      r2, #1                   @ 0239CB20 0120a0e3
    ldr      r3, [r3]                 @ 0239CB24 003093e5
    mvn      r2, r2, lsl r0           @ 0239CB28 1220e0e1
    add      ip, r3, #0x530           @ 0239CB2C 53ce83e2
    ldrh     r3, [ip, #2]             @ 0239CB30 b230dce1
    and      r2, r3, r2               @ 0239CB34 022003e0
    orr      r0, r2, r1, lsl r0       @ 0239CB38 110082e1
    strh     r0, [ip, #2]             @ 0239CB3C b200cce1
    ldrh     r0, [ip, #6]             @ 0239CB40 b600dce1
    ldrh     r1, [ip, #2]             @ 0239CB44 b210dce1
    mvn      r0, r0                   @ 0239CB48 0000e0e1
    tst      r1, r0                   @ 0239CB4C 000011e1
    ldrne    r0, [pc, #0x14]          @ 0239CB50 14009f15 | HW: WiFi hardware
    mov      r1, #8                   @ 0239CB54 0810a0e3
    strhne   r1, [r0]                 @ 0239CB58 b010c011 | HW: WiFi hardware
    ldreq    r0, [pc, #0xc]           @ 0239CB5C 0c009f05 | HW: WiFi hardware
    strheq   r1, [r0]                 @ 0239CB60 b010c001 | HW: WiFi hardware
    bx       lr                       @ 0239CB64 1eff2fe1
    .word    0x0380FFF4          @ 0239CB68
    .word    0x048080AC          @ 0239CB6C | HW: WiFi hardware
    .word    0x048080AE          @ 0239CB70 | HW: WiFi hardware

@ ======================================================================
@ sub_0239CB74  [arm]  addr=0x0239CB74 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239CDB8
@   - Called from 3 known site(s)
@ ======================================================================
sub_0239CB74:
    .arm
    push     {r4, lr}                 @ 0239CB74 10402de9
    mov      r4, r0                   @ 0239CB78 0040a0e1
    bl       sub_0239CDB8             @ 0239CB7C 8d0000eb
    cmp      r0, #0x40                @ 0239CB80 400050e3
    bne      loc_0239CBAC             @ 0239CB84 0800001a
    ldr      r1, [pc, #0x24]          @ 0239CB88 24109fe5
    mov      r0, #1                   @ 0239CB8C 0100a0e3
    ldr      r1, [r1]                 @ 0239CB90 001091e5
    mvn      r0, r0, lsl r4           @ 0239CB94 1004e0e1
    add      r1, r1, #0x500           @ 0239CB98 051c81e2
    ldrh     r2, [r1, #0x34]          @ 0239CB9C b423d1e1
    lsl      r0, r0, #0x10            @ 0239CBA0 0008a0e1
    and      r0, r2, r0, lsr #16      @ 0239CBA4 200802e0
    strh     r0, [r1, #0x34]          @ 0239CBA8 b403c1e1
loc_0239CBAC:
    pop      {r4, lr}                 @ 0239CBAC 1040bde8
    bx       lr                       @ 0239CBB0 1eff2fe1
    .word    0x0380FFF4          @ 0239CBB4

@ ======================================================================
@ sub_0239CBB8  [arm]  addr=0x0239CBB8 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239CBB8:
    .arm
    ldr      r2, [pc, #0x20]          @ 0239CBB8 20209fe5
    mov      r1, #1                   @ 0239CBBC 0110a0e3
    ldr      r2, [r2]                 @ 0239CBC0 002092e5
    lsl      r0, r1, r0               @ 0239CBC4 1100a0e1
    add      r1, r2, #0x500           @ 0239CBC8 051c82e2
    ldrh     r2, [r1, #0x34]          @ 0239CBCC b423d1e1
    lsl      r0, r0, #0x10            @ 0239CBD0 0008a0e1
    orr      r0, r2, r0, lsr #16      @ 0239CBD4 200882e1
    strh     r0, [r1, #0x34]          @ 0239CBD8 b403c1e1
    bx       lr                       @ 0239CBDC 1eff2fe1
    .word    0x0380FFF4          @ 0239CBE0

@ ======================================================================
@ sub_0239CBE4  [arm]  addr=0x0239CBE4 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239CBE4:
    .arm
    ldr      r3, [pc, #0x14]          @ 0239CBE4 14309fe5
    mov      r2, #0x1c                @ 0239CBE8 1c20a0e3
    ldr      r3, [r3]                 @ 0239CBEC 003093e5
    ldr      r3, [r3, #0x31c]         @ 0239CBF0 1c3393e5
    mla      r2, r0, r2, r3           @ 0239CBF4 903222e0
    strh     r1, [r2, #0xc]           @ 0239CBF8 bc10c2e1
    bx       lr                       @ 0239CBFC 1eff2fe1
    .word    0x0380FFF4          @ 0239CC00

@ ======================================================================
@ sub_0239CC04  [arm]  addr=0x0239CC04 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239CC04:
    .arm
    ldr      r3, [pc, #0x14]          @ 0239CC04 14309fe5
    mov      r2, #0x1c                @ 0239CC08 1c20a0e3
    ldr      r3, [r3]                 @ 0239CC0C 003093e5
    ldr      r3, [r3, #0x31c]         @ 0239CC10 1c3393e5
    mla      r2, r0, r2, r3           @ 0239CC14 903222e0
    strh     r1, [r2, #0x10]          @ 0239CC18 b011c2e1
    bx       lr                       @ 0239CC1C 1eff2fe1
    .word    0x0380FFF4          @ 0239CC20

@ ======================================================================
@ sub_0239CC24  [arm]  addr=0x0239CC24 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239CC24:
    .arm
    ldr      r3, [pc, #0x14]          @ 0239CC24 14309fe5
    mov      r2, #0x1c                @ 0239CC28 1c20a0e3
    ldr      r3, [r3]                 @ 0239CC2C 003093e5
    ldr      r3, [r3, #0x31c]         @ 0239CC30 1c3393e5
    mla      r2, r0, r2, r3           @ 0239CC34 903222e0
    strh     r1, [r2, #0x14]          @ 0239CC38 b411c2e1
    bx       lr                       @ 0239CC3C 1eff2fe1
    .word    0x0380FFF4          @ 0239CC40

@ ======================================================================
@ sub_0239CC44  [arm]  addr=0x0239CC44 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239CC44:
    .arm
    ldr      r3, [pc, #0x14]          @ 0239CC44 14309fe5
    mov      r2, #0x1c                @ 0239CC48 1c20a0e3
    ldr      r3, [r3]                 @ 0239CC4C 003093e5
    ldr      r3, [r3, #0x31c]         @ 0239CC50 1c3393e5
    mla      r2, r0, r2, r3           @ 0239CC54 903222e0
    strh     r1, [r2, #0xe]           @ 0239CC58 be10c2e1
    bx       lr                       @ 0239CC5C 1eff2fe1
    .word    0x0380FFF4          @ 0239CC60

@ ======================================================================
@ sub_0239CC64  [arm]  addr=0x0239CC64 size=0x24  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_0239CC64:
    .arm
    ldr      r2, [pc, #0x18]          @ 0239CC64 18209fe5
    mov      r1, #0x1c                @ 0239CC68 1c10a0e3
    ldr      r2, [r2]                 @ 0239CC6C 002092e5
    ldr      r2, [r2, #0x31c]         @ 0239CC70 1c2392e5
    mla      r1, r0, r1, r2           @ 0239CC74 902121e0
    ldrh     r0, [r1, #0x1a]          @ 0239CC78 ba01d1e1
    strh     r0, [r1, #0x18]          @ 0239CC7C b801c1e1
    bx       lr                       @ 0239CC80 1eff2fe1
    .word    0x0380FFF4          @ 0239CC84

@ ======================================================================
@ sub_0239CC88  [arm]  addr=0x0239CC88 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239CC88:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239CC88 f8402de9
    ldr      r1, [pc, #0xa0]          @ 0239CC8C a0109fe5
    mov      r7, r0                   @ 0239CC90 0070a0e1
    ldr      r1, [r1]                 @ 0239CC94 001091e5
    mov      r0, #0x1000000           @ 0239CC98 0104a0e3
    add      r4, r1, #0x530           @ 0239CC9C 534e81e2
    bl       #0x33abc84               @ 0239CCA0 f73b40eb
    mov      r6, r0                   @ 0239CCA4 0060a0e1
    mov      r5, #1                   @ 0239CCA8 0150a0e3
    mov      r0, #2                   @ 0239CCAC 0200a0e3
    b        loc_0239CD18             @ 0239CCB0 180000ea

@ ======================================================================
@ wifi_hw_0239CCB4  [arm]  addr=0x0239CCB4 size=0x84  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Calls: wifi_hw_0239AD24, wifi_hw_0239CCB4
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239CCB4:
    .arm
    ldrh     r1, [r4, #0xe]           @ 0239CCB4 be10d4e1
    tst      r1, r0                   @ 0239CCB8 000011e1
    bne      loc_0239CD10             @ 0239CCBC 1300001a
    lsl      r0, r0, #0x10            @ 0239CCC0 0008a0e1
    orr      r0, r1, r0, lsr #16      @ 0239CCC4 200881e1
    strh     r0, [r4, #0xe]           @ 0239CCC8 be00c4e1
    ldrh     r0, [r4, #0xc]           @ 0239CCCC bc00d4e1
    add      r0, r0, #1               @ 0239CCD0 010080e2
    strh     r0, [r4, #0xc]           @ 0239CCD4 bc00c4e1
    ldrh     r0, [r4, #0xc]           @ 0239CCD8 bc00d4e1
    cmp      r0, #1                   @ 0239CCDC 010050e3
    bne      loc_0239CCE8             @ 0239CCE0 0000001a
    bl       wifi_hw_0239AD24         @ 0239CCE4 0ef8ffeb
loc_0239CCE8:
    ldr      r0, [pc, #0x44]          @ 0239CCE8 44009fe5
    mov      r1, #0x1c                @ 0239CCEC 1c10a0e3
    ldr      r2, [r0]                 @ 0239CCF0 002090e5
    mov      r0, r6                   @ 0239CCF4 0600a0e1
    ldr      r2, [r2, #0x31c]         @ 0239CCF8 1c2392e5
    mla      r1, r7, r1, r2           @ 0239CCFC 972121e0
    strh     r5, [r1, #2]             @ 0239CD00 b250c1e1
    bl       #0x33abc4c               @ 0239CD04 d03b40eb
    mov      r0, r5                   @ 0239CD08 0500a0e1
    b        loc_0239CD2C             @ 0239CD0C 060000ea
loc_0239CD10:
    add      r5, r5, #1               @ 0239CD10 015085e2
    lsl      r0, r0, #1               @ 0239CD14 8000a0e1
loc_0239CD18:
    cmp      r5, #0x10                @ 0239CD18 100055e3
    blo      wifi_hw_0239CCB4         @ 0239CD1C e4ffff3a
    mov      r0, r6                   @ 0239CD20 0600a0e1
    bl       #0x33abc4c               @ 0239CD24 c83b40eb
    mov      r0, #0                   @ 0239CD28 0000a0e3
loc_0239CD2C:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239CD2C f840bde8
    bx       lr                       @ 0239CD30 1eff2fe1
    .word    0x0380FFF4          @ 0239CD34

@ ======================================================================
@ wifi_hw_0239CD38  [arm]  addr=0x0239CD38 size=0x80  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Calls: wifi_hw_0239CF94, sub_0239CEA4, wifi_hw_0239ACD4
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239CD38:
    .arm
    push     {r4, r5, r6, lr}         @ 0239CD38 70402de9
    ldr      r6, [pc, #0x70]          @ 0239CD3C 70609fe5
    mov      r5, r0                   @ 0239CD40 0050a0e1
    ldr      r4, [r6]                 @ 0239CD44 004096e5
    bl       wifi_hw_0239CF94         @ 0239CD48 910000eb
    mov      r0, r5                   @ 0239CD4C 0500a0e1
    bl       sub_0239CEA4             @ 0239CD50 530000eb
    cmp      r0, #0                   @ 0239CD54 000050e3
    beq      loc_0239CDAC             @ 0239CD58 1300000a
    ldr      r1, [r6]                 @ 0239CD5C 001096e5
    mov      r2, #1                   @ 0239CD60 0120a0e3
    ldr      r3, [r1, #0x31c]         @ 0239CD64 1c3391e5
    mov      r1, #0x1c                @ 0239CD68 1c10a0e3
    mla      r1, r5, r1, r3           @ 0239CD6C 953121e0
    mov      r3, #0                   @ 0239CD70 0030a0e3
    strh     r3, [r1, #2]             @ 0239CD74 b230c1e1
    add      r1, r4, #0x500           @ 0239CD78 051c84e2
    mvn      r0, r2, lsl r0           @ 0239CD7C 1200e0e1
    ldrh     r2, [r1, #0x3e]          @ 0239CD80 be23d1e1
    lsl      r0, r0, #0x10            @ 0239CD84 0008a0e1
    and      r0, r2, r0, lsr #16      @ 0239CD88 200802e0
    strh     r0, [r1, #0x3e]          @ 0239CD8C be03c1e1
    ldrh     r0, [r1, #0x3c]          @ 0239CD90 bc03d1e1
    sub      r0, r0, #1               @ 0239CD94 010040e2
    strh     r0, [r1, #0x3c]          @ 0239CD98 bc03c1e1
    ldrh     r0, [r1, #0x3c]          @ 0239CD9C bc03d1e1
    cmp      r0, #0                   @ 0239CDA0 000050e3
    bne      loc_0239CDAC             @ 0239CDA4 0000001a
    bl       wifi_hw_0239ACD4         @ 0239CDA8 c9f7ffeb
loc_0239CDAC:
    pop      {r4, r5, r6, lr}         @ 0239CDAC 7040bde8
    bx       lr                       @ 0239CDB0 1eff2fe1
    .word    0x0380FFF4          @ 0239CDB4

@ ======================================================================
@ sub_0239CDB8  [arm]  addr=0x0239CDB8 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 19 known site(s)
@ ======================================================================
sub_0239CDB8:
    .arm
    ldr      r2, [pc, #0x14]          @ 0239CDB8 14209fe5
    mov      r1, #0x1c                @ 0239CDBC 1c10a0e3
    ldr      r2, [r2]                 @ 0239CDC0 002092e5
    mul      r1, r0, r1               @ 0239CDC4 900101e0
    ldr      r0, [r2, #0x31c]         @ 0239CDC8 1c0392e5
    ldrh     r0, [r0, r1]             @ 0239CDCC b10090e1
    bx       lr                       @ 0239CDD0 1eff2fe1
    .word    0x0380FFF4          @ 0239CDD4

@ ======================================================================
@ sub_0239CDD8  [arm]  addr=0x0239CDD8 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239CDD8:
    .arm
    ldr      r1, [pc, #0x14]          @ 0239CDD8 14109fe5
    ldr      r1, [r1]                 @ 0239CDDC 001091e5
    add      r1, r1, #0x500           @ 0239CDE0 051c81e2
    ldrh     r1, [r1, #0x34]          @ 0239CDE4 b413d1e1
    asr      r0, r1, r0               @ 0239CDE8 5100a0e1
    and      r0, r0, #1               @ 0239CDEC 010000e2
    bx       lr                       @ 0239CDF0 1eff2fe1
    .word    0x0380FFF4          @ 0239CDF4

@ ======================================================================
@ sub_0239CDF8  [arm]  addr=0x0239CDF8 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239CDF8:
    .arm
    ldr      r1, [pc, #0x14]          @ 0239CDF8 14109fe5
    ldr      r1, [r1]                 @ 0239CDFC 001091e5
    add      r1, r1, #0x500           @ 0239CE00 051c81e2
    ldrh     r1, [r1, #0x32]          @ 0239CE04 b213d1e1
    asr      r0, r1, r0               @ 0239CE08 5100a0e1
    and      r0, r0, #1               @ 0239CE0C 010000e2
    bx       lr                       @ 0239CE10 1eff2fe1
    .word    0x0380FFF4          @ 0239CE14

@ ======================================================================
@ sub_0239CE18  [arm]  addr=0x0239CE18 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239CE18:
    .arm
    ldr      r2, [pc, #0x14]          @ 0239CE18 14209fe5
    mov      r1, #0x1c                @ 0239CE1C 1c10a0e3
    ldr      r2, [r2]                 @ 0239CE20 002092e5
    ldr      r2, [r2, #0x31c]         @ 0239CE24 1c2392e5
    mla      r1, r0, r1, r2           @ 0239CE28 902121e0
    add      r0, r1, #4               @ 0239CE2C 040081e2
    bx       lr                       @ 0239CE30 1eff2fe1
    .word    0x0380FFF4          @ 0239CE34

@ ======================================================================
@ sub_0239CE38  [arm]  addr=0x0239CE38 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239CE38:
    .arm
    ldr      r2, [pc, #0x14]          @ 0239CE38 14209fe5
    mov      r1, #0x1c                @ 0239CE3C 1c10a0e3
    ldr      r2, [r2]                 @ 0239CE40 002092e5
    ldr      r2, [r2, #0x31c]         @ 0239CE44 1c2392e5
    mla      r1, r0, r1, r2           @ 0239CE48 902121e0
    ldrh     r0, [r1, #0xe]           @ 0239CE4C be00d1e1
    bx       lr                       @ 0239CE50 1eff2fe1
    .word    0x0380FFF4          @ 0239CE54

@ ======================================================================
@ sub_0239CE58  [arm]  addr=0x0239CE58 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239CE58:
    .arm
    ldr      r2, [pc, #0x14]          @ 0239CE58 14209fe5
    mov      r1, #0x1c                @ 0239CE5C 1c10a0e3
    ldr      r2, [r2]                 @ 0239CE60 002092e5
    ldr      r2, [r2, #0x31c]         @ 0239CE64 1c2392e5
    mla      r1, r0, r1, r2           @ 0239CE68 902121e0
    ldrh     r0, [r1, #0x14]          @ 0239CE6C b401d1e1
    bx       lr                       @ 0239CE70 1eff2fe1
    .word    0x0380FFF4          @ 0239CE74

@ ======================================================================
@ sub_0239CE78  [arm]  addr=0x0239CE78 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239CE78:
    .arm
    ldr      r2, [pc, #0x20]          @ 0239CE78 20209fe5
    mov      r1, #0x1c                @ 0239CE7C 1c10a0e3
    ldr      r2, [r2]                 @ 0239CE80 002092e5
    ldr      r2, [r2, #0x31c]         @ 0239CE84 1c2392e5
    mla      r1, r0, r1, r2           @ 0239CE88 902121e0
    ldrh     r0, [r1, #0x10]          @ 0239CE8C b001d1e1
    tst      r0, #2                   @ 0239CE90 020010e3
    movne    r0, #0x14                @ 0239CE94 1400a013
    moveq    r0, #0xa                 @ 0239CE98 0a00a003
    bx       lr                       @ 0239CE9C 1eff2fe1
    .word    0x0380FFF4          @ 0239CEA0

@ ======================================================================
@ sub_0239CEA4  [arm]  addr=0x0239CEA4 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_0239CEA4:
    .arm
    ldr      r2, [pc, #0x14]          @ 0239CEA4 14209fe5
    mov      r1, #0x1c                @ 0239CEA8 1c10a0e3
    ldr      r2, [r2]                 @ 0239CEAC 002092e5
    ldr      r2, [r2, #0x31c]         @ 0239CEB0 1c2392e5
    mla      r1, r0, r1, r2           @ 0239CEB4 902121e0
    ldrh     r0, [r1, #2]             @ 0239CEB8 b200d1e1
    bx       lr                       @ 0239CEBC 1eff2fe1
    .word    0x0380FFF4          @ 0239CEC0

@ ======================================================================
@ sub_0239CEC4  [arm]  addr=0x0239CEC4 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0239CEC4:
    .arm
    ldr      r2, [pc, #0x14]          @ 0239CEC4 14209fe5
    mov      r1, #0x1c                @ 0239CEC8 1c10a0e3
    ldr      r2, [r2]                 @ 0239CECC 002092e5
    ldr      r2, [r2, #0x31c]         @ 0239CED0 1c2392e5
    mla      r1, r0, r1, r2           @ 0239CED4 902121e0
    ldrh     r0, [r1, #0x16]          @ 0239CED8 b601d1e1
    bx       lr                       @ 0239CEDC 1eff2fe1
    .word    0x0380FFF4          @ 0239CEE0

@ ======================================================================
@ wifi_hw_0239CEE4  [arm]  addr=0x0239CEE4 size=0xB0  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_0239CDB8, wifi_ram_read8, sub_0239CEA4, wifi_ram_write8
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239CEE4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239CEE4 f8402de9
    mov      r6, r0                   @ 0239CEE8 0060a0e1
    bl       sub_0239CDB8             @ 0239CEEC b1ffffeb
    cmp      r0, #0x40                @ 0239CEF0 400050e3
    bne      loc_0239CF84             @ 0239CEF4 2200001a
    ldr      r0, [pc, #0x8c]          @ 0239CEF8 8c009fe5
    mov      r4, #1                   @ 0239CEFC 0140a0e3
    ldr      r1, [r0]                 @ 0239CF00 001090e5
    add      r0, r1, #0x500           @ 0239CF04 050c81e2
    ldrh     r0, [r0, #0x38]          @ 0239CF08 b803d0e1
    tst      r0, r4, lsl r6           @ 0239CF0C 140610e1
    bne      loc_0239CF84             @ 0239CF10 1b00001a
    add      r0, r1, #0x300           @ 0239CF14 030c81e2
    ldrh     r2, [r0, #0xd8]          @ 0239CF18 b82dd0e1
    ldr      r1, [pc, #0x6c]          @ 0239CF1C 6c109fe5 | HW: WiFi hardware
    mov      r0, #0x1000000           @ 0239CF20 0104a0e3
    add      r7, r2, r1               @ 0239CF24 017082e0
    bl       #0x33abc84               @ 0239CF28 553b40eb
    mov      r5, r0                   @ 0239CF2C 0050a0e1
    cmp      r6, #0                   @ 0239CF30 000056e3
    bne      loc_0239CF4C             @ 0239CF34 0400001a
    add      r0, r7, #4               @ 0239CF38 040087e2
    bl       wifi_ram_read8           @ 0239CF3C 02fbffeb
    orr      r1, r0, #1               @ 0239CF40 011080e3
    add      r0, r7, #4               @ 0239CF44 040087e2
    b        loc_0239CF74             @ 0239CF48 090000ea
loc_0239CF4C:
    mov      r0, r6                   @ 0239CF4C 0600a0e1
    bl       sub_0239CEA4             @ 0239CF50 d3ffffeb
    mov      r6, r0                   @ 0239CF54 0060a0e1
    add      r0, r7, #5               @ 0239CF58 050087e2
    add      r7, r0, r6, lsr #3       @ 0239CF5C a67180e0
    mov      r0, r7                   @ 0239CF60 0700a0e1
    bl       wifi_ram_read8           @ 0239CF64 f8faffeb
    and      r1, r6, #7               @ 0239CF68 071006e2
    orr      r1, r0, r4, lsl r1       @ 0239CF6C 141180e1
    mov      r0, r7                   @ 0239CF70 0700a0e1
loc_0239CF74:
    and      r1, r1, #0xff            @ 0239CF74 ff1001e2
    bl       wifi_ram_write8          @ 0239CF78 e8faffeb
    mov      r0, r5                   @ 0239CF7C 0500a0e1
    bl       #0x33abc4c               @ 0239CF80 313b40eb
loc_0239CF84:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239CF84 f840bde8
    bx       lr                       @ 0239CF88 1eff2fe1
    .word    0x0380FFF4          @ 0239CF8C
    .word    0x0480425C          @ 0239CF90 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239CF94  [arm]  addr=0x0239CF94 size=0xA4  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_0239CDB8, wifi_ram_read8, sub_0239CEA4, wifi_ram_write8
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_0239CF94:
    .arm
    push     {r4, r5, r6, lr}         @ 0239CF94 70402de9
    mov      r5, r0                   @ 0239CF98 0050a0e1
    bl       sub_0239CDB8             @ 0239CF9C 85ffffeb
    cmp      r0, #0x40                @ 0239CFA0 400050e3
    bne      loc_0239D028             @ 0239CFA4 1f00001a
    ldr      r0, [pc, #0x80]          @ 0239CFA8 80009fe5
    ldr      r2, [pc, #0x80]          @ 0239CFAC 80209fe5 | HW: WiFi hardware
    ldr      r1, [r0]                 @ 0239CFB0 001090e5
    mov      r0, #0x1000000           @ 0239CFB4 0104a0e3
    add      r1, r1, #0x300           @ 0239CFB8 031c81e2
    ldrh     r1, [r1, #0xd8]          @ 0239CFBC b81dd1e1
    add      r6, r1, r2               @ 0239CFC0 026081e0
    bl       #0x33abc84               @ 0239CFC4 2e3b40eb
    mov      r4, r0                   @ 0239CFC8 0040a0e1
    cmp      r5, #0                   @ 0239CFCC 000055e3
    bne      loc_0239CFE8             @ 0239CFD0 0400001a
    add      r0, r6, #4               @ 0239CFD4 040086e2
    bl       wifi_ram_read8           @ 0239CFD8 dbfaffeb
    and      r1, r0, #0xfe            @ 0239CFDC fe1000e2
    add      r0, r6, #4               @ 0239CFE0 040086e2
    b        loc_0239D018             @ 0239CFE4 0b0000ea
loc_0239CFE8:
    mov      r0, r5                   @ 0239CFE8 0500a0e1
    bl       sub_0239CEA4             @ 0239CFEC acffffeb
    mov      r5, r0                   @ 0239CFF0 0050a0e1
    add      r0, r6, #5               @ 0239CFF4 050086e2
    add      r6, r0, r5, lsr #3       @ 0239CFF8 a56180e0
    mov      r0, r6                   @ 0239CFFC 0600a0e1
    bl       wifi_ram_read8           @ 0239D000 d1faffeb
    and      r1, r5, #7               @ 0239D004 071005e2
    mov      r2, #1                   @ 0239D008 0120a0e3
    mvn      r1, r2, lsl r1           @ 0239D00C 1211e0e1
    and      r1, r1, r0               @ 0239D010 001001e0
    mov      r0, r6                   @ 0239D014 0600a0e1
loc_0239D018:
    and      r1, r1, #0xff            @ 0239D018 ff1001e2
    bl       wifi_ram_write8          @ 0239D01C bffaffeb
    mov      r0, r4                   @ 0239D020 0400a0e1
    bl       #0x33abc4c               @ 0239D024 083b40eb
loc_0239D028:
    pop      {r4, r5, r6, lr}         @ 0239D028 7040bde8
    bx       lr                       @ 0239D02C 1eff2fe1
    .word    0x0380FFF4          @ 0239D030
    .word    0x0480425C          @ 0239D034 | HW: WiFi hardware

@ ======================================================================
@ sub_0239D038  [arm]  addr=0x0239D038 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239D038:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0239D038 f84f2de9
    ldr      fp, [pc, #0x198]         @ 0239D03C 98b19fe5
    mov      sb, #0                   @ 0239D040 0090a0e3
    ldr      r2, [fp]                 @ 0239D044 00209be5
    mov      r8, #1                   @ 0239D048 0180a0e3
    ldr      r1, [r2, #0x31c]         @ 0239D04C 1c1392e5
    add      r0, r2, #0x500           @ 0239D050 050c82e2
    ldrh     sl, [r0, #0x30]          @ 0239D054 b0a3d0e1
    add      r7, r1, #0x1c            @ 0239D058 1c7081e2
    add      r5, r2, #0x530           @ 0239D05C 535e82e2
    add      r4, r2, #0x300           @ 0239D060 034c82e2
    b        loc_0239D1C8             @ 0239D064 570000ea

@ ======================================================================
@ sub_0239D068  [arm]  addr=0x0239D068 size=0x138  category=unknown
@   - Contains a loop
@   - Calls: sub_0239D1A0, sub_0239CDB8, wifi_hw_0239CA18, wifi_hw_023A1A94, wifi_hw_0239CB1C, sub_023A2BB0, wifi_hw_023A1DA0, wifi_hw_0239AE80 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239D068:
    .arm
    ldrh     r0, [r7]                 @ 0239D068 b000d7e1
    cmp      r0, #0                   @ 0239D06C 000050e3
    beq      loc_0239D1B8             @ 0239D070 5000000a
    ldrh     r1, [r7, #0x18]          @ 0239D074 b811d7e1
    cmp      r1, #0                   @ 0239D078 000051e3
    ldrne    r0, [pc, #0x15c]         @ 0239D07C 5c019f15
    cmpne    r1, r0                   @ 0239D080 00005111
    beq      loc_0239D1B4             @ 0239D084 4a00000a
    sub      r0, r1, #1               @ 0239D088 010041e2
    strh     r0, [r7, #0x18]          @ 0239D08C b801c7e1
    ldrh     r0, [r7, #0x18]          @ 0239D090 b801d7e1
    cmp      r0, #0                   @ 0239D094 000050e3
    bne      loc_0239D1B4             @ 0239D098 4500001a
    ldrh     r0, [r7]                 @ 0239D09C b000d7e1
    cmp      r0, #0x20                @ 0239D0A0 200050e3
    blo      sub_0239D1A0             @ 0239D0A4 3d00003a
    mov      r0, r8                   @ 0239D0A8 0800a0e1
    bl       sub_0239CDB8             @ 0239D0AC 41ffffeb
    mov      r6, r0                   @ 0239D0B0 0060a0e1
    lsl      r0, r8, #0x10            @ 0239D0B4 0808a0e1
    lsr      r0, r0, #0x10            @ 0239D0B8 2008a0e1
    mov      r1, #0x20                @ 0239D0BC 2010a0e3
    bl       wifi_hw_0239CA18         @ 0239D0C0 54feffeb
    mov      r0, r8                   @ 0239D0C4 0800a0e1
    bl       wifi_hw_023A1A94         @ 0239D0C8 711200eb
    ldrh     r0, [r4, #0x50]          @ 0239D0CC b005d4e1
    cmp      r0, #1                   @ 0239D0D0 010050e3
    bne      loc_0239D15C             @ 0239D0D4 2000001a
    cmp      r6, #0x20                @ 0239D0D8 200056e3
    bls      sub_0239D1A0             @ 0239D0DC 2f00009a
    ldr      r1, [fp]                 @ 0239D0E0 00109be5
    mov      r0, #1                   @ 0239D0E4 0100a0e3
    add      r1, r1, #0x500           @ 0239D0E8 051c81e2
    ldrh     r3, [r1, #0x38]          @ 0239D0EC b833d1e1
    lsl      r6, r0, r8               @ 0239D0F0 1068a0e1
    lsl      r0, r6, #0x10            @ 0239D0F4 0608a0e1
    orr      r0, r3, r0, lsr #16      @ 0239D0F8 200883e1
    strh     r0, [r1, #0x38]          @ 0239D0FC b803c1e1
    lsl      r2, r8, #0x10            @ 0239D100 0828a0e1
    lsr      r0, r2, #0x10            @ 0239D104 2208a0e1
    mov      r1, #0                   @ 0239D108 0010a0e3
    bl       wifi_hw_0239CB1C         @ 0239D10C 82feffeb
    ldr      r1, [fp]                 @ 0239D110 00109be5
    lsl      r2, r6, #0x10            @ 0239D114 0628a0e1
    add      r3, r1, #0x500           @ 0239D118 053c81e2
    ldrh     r6, [r3, #0x34]          @ 0239D11C b463d3e1
    add      r0, r7, #4               @ 0239D120 040087e2
    orr      r2, r6, r2, lsr #16      @ 0239D124 222886e1
    strh     r2, [r3, #0x34]          @ 0239D128 b423c3e1
    mov      r1, #1                   @ 0239D12C 0110a0e3
    mov      r2, #0                   @ 0239D130 0020a0e3
    bl       sub_023A2BB0             @ 0239D134 9d1600eb
    cmp      r0, #0                   @ 0239D138 000050e3
    mov      r1, #1                   @ 0239D13C 0110a0e3
    beq      loc_0239D154             @ 0239D140 0300000a
loc_0239D144:
    strh     r1, [r0]                 @ 0239D144 b010c0e1
    bl       wifi_hw_023A1DA0         @ 0239D148 141300eb
    add      sb, sb, #1               @ 0239D14C 019089e2
    b        loc_0239D1C0             @ 0239D150 1a0000ea
loc_0239D154:
    add      r0, r7, #4               @ 0239D154 040087e2
    b        loc_0239D19C             @ 0239D158 0f0000ea
loc_0239D15C:
    ldrh     r0, [r4, #0xcc]          @ 0239D15C bc0cd4e1
    cmp      r8, r0                   @ 0239D160 000058e1
    bne      sub_0239D1A0             @ 0239D164 0d00001a
    add      r0, r7, #4               @ 0239D168 040087e2
    mov      r1, #1                   @ 0239D16C 0110a0e3
    mov      r2, #0                   @ 0239D170 0020a0e3
    bl       sub_023A2BB0             @ 0239D174 8d1600eb
    cmp      r0, #0                   @ 0239D178 000050e3
    beq      loc_0239D188             @ 0239D17C 0100000a
    mov      r1, #1                   @ 0239D180 0110a0e3
    b        loc_0239D144             @ 0239D184 eeffffea
loc_0239D188:
    mov      r0, #0x20                @ 0239D188 2000a0e3
    bl       #0x33a9004               @ 0239D18C 9c2f40eb
    bl       wifi_hw_0239AE80         @ 0239D190 3af7ffeb
    add      r0, r7, #4               @ 0239D194 040087e2
    mov      r1, #1                   @ 0239D198 0110a0e3
loc_0239D19C:
    bl       sub_0239E964             @ 0239D19C f00500eb

@ ======================================================================
@ sub_0239D1A0  [arm]  addr=0x0239D1A0 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239D068
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239D1A0:
    .arm
    mov      r0, #0                   @ 0239D1A0 0000a0e3
    strh     r0, [r7]                 @ 0239D1A4 b000c7e1
    ldrh     r0, [r5]                 @ 0239D1A8 b000d5e1
    sub      r0, r0, #1               @ 0239D1AC 010040e2
    strh     r0, [r5]                 @ 0239D1B0 b000c5e1
loc_0239D1B4:
    add      sb, sb, #1               @ 0239D1B4 019089e2
loc_0239D1B8:
    cmp      sb, sl                   @ 0239D1B8 0a0059e1
    bhs      loc_0239D1D4             @ 0239D1BC 0400002a
loc_0239D1C0:
    add      r8, r8, #1               @ 0239D1C0 018088e2
    add      r7, r7, #0x1c            @ 0239D1C4 1c7087e2
loc_0239D1C8:
    ldrh     r0, [r4, #0x22]          @ 0239D1C8 b202d4e1
    cmp      r8, r0                   @ 0239D1CC 000058e1
    blo      sub_0239D068             @ 0239D1D0 a4ffff3a
loc_0239D1D4:
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0239D1D4 f84fbde8
    bx       lr                       @ 0239D1D8 1eff2fe1
    .word    0x0380FFF4          @ 0239D1DC
    .word    0x0000FFFF          @ 0239D1E0

@ ======================================================================
@ sub_0239D1E4  [arm]  addr=0x0239D1E4 size=0x48  category=unknown
@   - Uses multiply instructions
@   - Calls: wifi_hw_023A1A94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239D1E4:
    .arm
    push     {r4, lr}                 @ 0239D1E4 10402de9
    mov      r4, r0                   @ 0239D1E8 0040a0e1
    bl       wifi_hw_023A1A94         @ 0239D1EC 281200eb
    ldr      r2, [pc, #0x30]          @ 0239D1F0 30209fe5
    mov      r0, #0x1c                @ 0239D1F4 1c00a0e3
    ldr      r1, [r2]                 @ 0239D1F8 001092e5
    mul      r0, r4, r0               @ 0239D1FC 940000e0
    ldr      r1, [r1, #0x31c]         @ 0239D200 1c1391e5
    mov      r3, #0                   @ 0239D204 0030a0e3
    strh     r3, [r1, r0]             @ 0239D208 b03081e1
    ldr      r0, [r2]                 @ 0239D20C 000092e5
    add      r0, r0, #0x500           @ 0239D210 050c80e2
    ldrh     r1, [r0, #0x30]          @ 0239D214 b013d0e1
    sub      r1, r1, #1               @ 0239D218 011041e2
    strh     r1, [r0, #0x30]          @ 0239D21C b013c0e1
    pop      {r4, lr}                 @ 0239D220 1040bde8
    bx       lr                       @ 0239D224 1eff2fe1
    .word    0x0380FFF4          @ 0239D228

@ ======================================================================
@ sub_0239D22C  [arm]  addr=0x0239D22C size=0x58  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239D22C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239D22C f8402de9
    ldr      r7, [pc, #0x84]          @ 0239D230 84709fe5
    mov      r1, #0x1c                @ 0239D234 1c10a0e3
    ldr      r2, [r7]                 @ 0239D238 002097e5
    mov      r6, #0                   @ 0239D23C 0060a0e3
    add      r0, r2, #0x300           @ 0239D240 030c82e2
    ldrh     r5, [r0, #0x22]          @ 0239D244 b252d0e1
    ldr      r4, [r2, #0x31c]         @ 0239D248 1c4392e5
    mul      r2, r5, r1               @ 0239D24C 950102e0
    mov      r0, r6                   @ 0239D250 0600a0e1
    mov      r1, r4                   @ 0239D254 0410a0e1
    bl       #0x33ae608               @ 0239D258 ea4440eb
    ldr      r1, [r7]                 @ 0239D25C 001097e5
    mov      r0, r6                   @ 0239D260 0600a0e1
    add      r1, r1, #0x530           @ 0239D264 531e81e2
    mov      r2, #0x10                @ 0239D268 1020a0e3
    bl       #0x33ae608               @ 0239D26C e54440eb
    ldr      r2, [pc, #0x48]          @ 0239D270 48209fe5
    mov      r3, #1                   @ 0239D274 0130a0e3
    strh     r2, [r4, #0x1a]          @ 0239D278 ba21c4e1
    mov      r0, #0x1c                @ 0239D27C 1c00a0e3
    b        loc_0239D290             @ 0239D280 020000ea

@ ======================================================================
@ wifi_hw_0239D284  [arm]  addr=0x0239D284 size=0x44  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Calls: wifi_hw_0239D284, wifi_hw_0239D34C, wifi_hw_0239CA18
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239D284:
    .arm
    mla      r1, r3, r0, r4           @ 0239D284 934021e0
    strh     r2, [r1, #0x1a]          @ 0239D288 ba21c1e1
    add      r3, r3, #1               @ 0239D28C 013083e2
loc_0239D290:
    cmp      r3, r5                   @ 0239D290 050053e1
    blo      wifi_hw_0239D284         @ 0239D294 faffff3a
    ldr      r1, [pc, #0x24]          @ 0239D298 24109fe5
    mov      r4, #0                   @ 0239D29C 0040a0e3
    mov      r0, r4                   @ 0239D2A0 0400a0e1
    bl       wifi_hw_0239D34C         @ 0239D2A4 280000eb
    mov      r0, r4                   @ 0239D2A8 0400a0e1
    mov      r1, #0x40                @ 0239D2AC 4010a0e3
    bl       wifi_hw_0239CA18         @ 0239D2B0 d8fdffeb
    pop      {r3, r4, r5, r6, r7, lr} @ 0239D2B4 f840bde8
    bx       lr                       @ 0239D2B8 1eff2fe1
    .word    0x0380FFF4          @ 0239D2BC
    .word    0x0000FFFF          @ 0239D2C0
    .word    0x027F5F00          @ 0239D2C4

@ ======================================================================
@ sub_0239D2C8  [arm]  addr=0x0239D2C8 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239D2C8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0239D2C8 f0472de9
    ldr      r0, [pc, #0x70]          @ 0239D2CC 70009fe5
    mov      r6, #1                   @ 0239D2D0 0160a0e3
    ldr      r1, [r0]                 @ 0239D2D4 001090e5
    mov      sl, #0                   @ 0239D2D8 00a0a0e3
    add      r0, r1, #0x300           @ 0239D2DC 030c81e2
    ldr      r4, [r1, #0x31c]         @ 0239D2E0 1c4391e5
    ldrh     r7, [r0, #0x22]          @ 0239D2E4 b272d0e1
    add      r5, r1, #0x530           @ 0239D2E8 535e81e2
    mov      sb, #0x1a                @ 0239D2EC 1a90a0e3
    mov      r8, #0x1c                @ 0239D2F0 1c80a0e3
    b        loc_0239D30C             @ 0239D2F4 040000ea

@ ======================================================================
@ sub_0239D2F8  [arm]  addr=0x0239D2F8 size=0x54  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0239D2F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239D2F8:
    .arm
    mla      r1, r6, r8, r4           @ 0239D2F8 964821e0
    mov      r0, sl                   @ 0239D2FC 0a00a0e1
    mov      r2, sb                   @ 0239D300 0920a0e1
    bl       #0x33ae608               @ 0239D304 bf4440eb
    add      r6, r6, #1               @ 0239D308 016086e2
loc_0239D30C:
    cmp      r6, r7                   @ 0239D30C 070056e1
    blo      sub_0239D2F8             @ 0239D310 f8ffff3a
    mov      r2, #1                   @ 0239D314 0120a0e3
    strh     r2, [r5]                 @ 0239D318 b020c5e1
    mov      r1, #0                   @ 0239D31C 0010a0e3
    strh     r1, [r5, #2]             @ 0239D320 b210c5e1
    ldr      r0, [pc, #0x1c]          @ 0239D324 1c009fe5
    strh     r2, [r5, #4]             @ 0239D328 b420c5e1
    strh     r0, [r5, #6]             @ 0239D32C b600c5e1
    strh     r1, [r5, #0xc]           @ 0239D330 bc10c5e1
    strh     r1, [r5, #8]             @ 0239D334 b810c5e1
    strh     r2, [r5, #0xe]           @ 0239D338 be20c5e1
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 0239D33C f047bde8
    bx       lr                       @ 0239D340 1eff2fe1
    .word    0x0380FFF4          @ 0239D344
    .word    0x0000FFFE          @ 0239D348

@ ======================================================================
@ wifi_hw_0239D34C  [arm]  addr=0x0239D34C size=0xF0  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Calls: wifi_hw_0239CB1C, sub_0239AF1C, wifi_hw_0239CA18
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239D34C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0239D34C f8432de9
    ldr      r2, [pc, #0xd8]          @ 0239D350 d8209fe5
    mov      sb, r0                   @ 0239D354 0090a0e1
    ldr      r4, [r2]                 @ 0239D358 004092e5
    mov      r0, #0x1c                @ 0239D35C 1c00a0e3
    mul      r2, sb, r0               @ 0239D360 990002e0
    ldr      r3, [r4, #0x31c]         @ 0239D364 1c3394e5
    mov      r8, r1                   @ 0239D368 0180a0e1
    ldrh     r0, [r3, r2]             @ 0239D36C b20093e1
    add      r7, r3, r2               @ 0239D370 027083e0
    cmp      r0, #0                   @ 0239D374 000050e3
    addeq    r0, r4, #0x500           @ 0239D378 050c8402
    ldrheq   r1, [r0, #0x30]          @ 0239D37C b013d001
    mov      r6, #0                   @ 0239D380 0060a0e3
    addeq    r1, r1, #1               @ 0239D384 01108102
    strheq   r1, [r0, #0x30]          @ 0239D388 b013c001
    mov      r0, r6                   @ 0239D38C 0600a0e1
    mov      r1, r7                   @ 0239D390 0710a0e1
    mov      r2, #0x1a                @ 0239D394 1a20a0e3
    bl       #0x33ae608               @ 0239D398 9a4440eb
    ldr      r4, [pc, #0x8c]          @ 0239D39C 8c409fe5
    mov      r5, #1                   @ 0239D3A0 0150a0e3
    ldr      r1, [r4]                 @ 0239D3A4 001094e5
    mvn      r0, r5, lsl sb           @ 0239D3A8 1509e0e1
    add      r1, r1, #0x500           @ 0239D3AC 051c81e2
    ldrh     r3, [r1, #0x38]          @ 0239D3B0 b833d1e1
    lsl      r0, r0, #0x10            @ 0239D3B4 0008a0e1
    and      r0, r3, r0, lsr #16      @ 0239D3B8 200803e0
    strh     r0, [r1, #0x38]          @ 0239D3BC b803c1e1
    lsl      r2, sb, #0x10            @ 0239D3C0 0928a0e1
    mov      r1, r6                   @ 0239D3C4 0610a0e1
    lsr      r0, r2, #0x10            @ 0239D3C8 2208a0e1
    lsl      r6, r5, sb               @ 0239D3CC 1569a0e1
    bl       wifi_hw_0239CB1C         @ 0239D3D0 d1fdffeb
    ldr      r1, [r4]                 @ 0239D3D4 001094e5
    lsl      r0, r6, #0x10            @ 0239D3D8 0608a0e1
    add      r2, r1, #0x500           @ 0239D3DC 052c81e2
    ldrh     r3, [r2, #0x34]          @ 0239D3E0 b433d2e1
    mov      r1, r8                   @ 0239D3E4 0810a0e1
    orr      r0, r3, r0, lsr #16      @ 0239D3E8 200883e1
    strh     r0, [r2, #0x34]          @ 0239D3EC b403c2e1
    add      r0, r7, #4               @ 0239D3F0 040087e2
    bl       sub_0239AF1C             @ 0239D3F4 c8f6ffeb
    rsb      r0, r5, #0x10000         @ 0239D3F8 010865e2
    strh     r0, [r7, #0x14]          @ 0239D3FC b401c7e1
    ldr      r0, [r4]                 @ 0239D400 000094e5
    lsl      r1, sb, #0x10            @ 0239D404 0918a0e1
    add      r0, r0, #0x300           @ 0239D408 030c80e2
    ldrh     r2, [r0, #0xa6]          @ 0239D40C b62ad0e1
    lsr      r0, r1, #0x10            @ 0239D410 2108a0e1
    strh     r2, [r7, #0x10]          @ 0239D414 b021c7e1
    ldrh     r2, [r7, #0x1a]          @ 0239D418 ba21d7e1
    mov      r1, #0x20                @ 0239D41C 2010a0e3
    strh     r2, [r7, #0x18]          @ 0239D420 b821c7e1
    bl       wifi_hw_0239CA18         @ 0239D424 7bfdffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 0239D428 f843bde8
    bx       lr                       @ 0239D42C 1eff2fe1
    .word    0x0380FFF4          @ 0239D430
    .word    0xE3A00003          @ 0239D434
    .word    0xE12FFF1E          @ 0239D438

@ ======================================================================
@ memcpy_0239D43C  [arm]  addr=0x0239D43C size=0x60  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memcpy_0239D43C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239D43C f8402de9
    ldr      r6, [pc, #0x50]          @ 0239D440 50609fe5
    mov      r5, #0                   @ 0239D444 0050a0e3
    ldr      r0, [r6]                 @ 0239D448 000096e5
    mvn      r4, #0                   @ 0239D44C 0040e0e3
    ldr      r7, [r0, #0x1f4]         @ 0239D450 f47190e5
    b        loc_0239D488             @ 0239D454 0b0000ea
loc_0239D458:
    ldr      r0, [r0, #0x304]         @ 0239D458 040390e5
    mov      r1, r7                   @ 0239D45C 0710a0e1
    mov      r2, r5                   @ 0239D460 0520a0e1
    bl       #0x33acb00               @ 0239D464 a53d40eb
    cmp      r0, #0                   @ 0239D468 000050e3
    beq      loc_0239D490             @ 0239D46C 0700000a
    ldr      r0, [r6]                 @ 0239D470 000096e5
    mov      r1, r7                   @ 0239D474 0710a0e1
    add      r0, r0, #0x1f4           @ 0239D478 7d0f80e2
    bl       #0x33a860c               @ 0239D47C 622c40eb
    ldr      r0, [r6]                 @ 0239D480 000096e5
    ldr      r7, [r0, #0x1f4]         @ 0239D484 f47190e5
loc_0239D488:
    cmp      r7, r4                   @ 0239D488 040057e1
    bne      loc_0239D458             @ 0239D48C f1ffff1a
loc_0239D490:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239D490 f840bde8
    bx       lr                       @ 0239D494 1eff2fe1
    .word    0x0380FFF4          @ 0239D498

@ ======================================================================
@ sub_0239D49C  [arm]  addr=0x0239D49C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239D49C:
    .arm
    ldr      r0, [pc, #0x10]          @ 0239D49C 10009fe5
    mov      r1, #0                   @ 0239D4A0 0010a0e3
    ldr      r0, [r0]                 @ 0239D4A4 000090e5
    add      r0, r0, #0x400           @ 0239D4A8 010b80e2
    strh     r1, [r0, #0x28]          @ 0239D4AC b812c0e1
    bx       lr                       @ 0239D4B0 1eff2fe1
    .word    0x0380FFF4          @ 0239D4B4

@ ======================================================================
@ wifi_hw_0239D4B8  [arm]  addr=0x0239D4B8 size=0x40  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239AFB8
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239D4B8:
    .arm
    push     {r4, lr}                 @ 0239D4B8 10402de9
    mov      r2, #1                   @ 0239D4BC 0120a0e3
    strh     r2, [r1, #2]             @ 0239D4C0 b220c1e1
    mov      r4, r0                   @ 0239D4C4 0040a0e1
    ldrh     r0, [r4, #0x10]          @ 0239D4C8 b001d4e1
    cmp      r0, #1                   @ 0239D4CC 010050e3
    movhi    r0, #5                   @ 0239D4D0 0500a083
    bhi      loc_0239D4F0             @ 0239D4D4 0500008a
    bl       #0x33a8f68               @ 0239D4D8 a22e40eb
    ldrh     r0, [r4, #0x10]          @ 0239D4DC b001d4e1
    cmp      r0, #1                   @ 0239D4E0 010050e3
    bne      loc_0239D4EC             @ 0239D4E4 0000001a
    bl       wifi_hw_0239AFB8         @ 0239D4E8 b2f6ffeb
loc_0239D4EC:
    mov      r0, #0                   @ 0239D4EC 0000a0e3
loc_0239D4F0:
    pop      {r4, lr}                 @ 0239D4F0 1040bde8
    bx       lr                       @ 0239D4F4 1eff2fe1

@ ======================================================================
@ wifi_hw_0239D4F8  [arm]  addr=0x0239D4F8 size=0xA8  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239AA9C, wifi_hw_0239AB38, wifi_hw_0239AB0C
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239D4F8:
    .arm
    push     {r4, lr}                 @ 0239D4F8 10402de9
    mov      r2, #9                   @ 0239D4FC 0920a0e3
    strh     r2, [r1, #2]             @ 0239D500 b220c1e1
    mov      r4, r0                   @ 0239D504 0040a0e1
    ldrh     r0, [r4, #0x10]          @ 0239D508 b001d4e1
    cmp      r0, #1                   @ 0239D50C 010050e3
    movhi    r0, #5                   @ 0239D510 0500a083
    bhi      loc_0239D590             @ 0239D514 1d00008a
    ldrh     r1, [r4, #0x12]          @ 0239D518 b211d4e1
    cmp      r1, #1                   @ 0239D51C 010051e3
    movhi    r0, #5                   @ 0239D520 0500a083
    bhi      loc_0239D590             @ 0239D524 1900008a
    ldrh     r1, [r4, #0x14]          @ 0239D528 b411d4e1
    cmp      r1, #1                   @ 0239D52C 010051e3
    movhi    r0, #5                   @ 0239D530 0500a083
    bhi      loc_0239D590             @ 0239D534 1500008a
    bl       wifi_hw_0239AA9C         @ 0239D538 57f5ffeb
    ldrh     r0, [r4, #0x10]          @ 0239D53C b001d4e1
    cmp      r0, #1                   @ 0239D540 010050e3
    bne      loc_0239D57C             @ 0239D544 0c00001a
    ldrh     r0, [r4, #0x12]          @ 0239D548 b201d4e1
    cmp      r0, #1                   @ 0239D54C 010050e3
    bne      loc_0239D55C             @ 0239D550 0100001a
    ldr      r0, [pc, #0x3c]          @ 0239D554 3c009fe5
    b        loc_0239D560             @ 0239D558 000000ea
loc_0239D55C:
    mov      r0, #0                   @ 0239D55C 0000a0e3
loc_0239D560:
    bl       wifi_hw_0239AB38         @ 0239D560 74f5ffeb
    ldr      r0, [pc, #0x30]          @ 0239D564 30009fe5
    ldrh     r1, [r4, #0x14]          @ 0239D568 b411d4e1
    ldr      r0, [r0]                 @ 0239D56C 000090e5
    add      r0, r0, #0x300           @ 0239D570 030c80e2
    strh     r1, [r0, #0x58]          @ 0239D574 b815c0e1
    b        loc_0239D58C             @ 0239D578 030000ea
loc_0239D57C:
    mov      r0, #0x8000              @ 0239D57C 0209a0e3
    bl       wifi_hw_0239AB38         @ 0239D580 6cf5ffeb
    mov      r0, #2                   @ 0239D584 0200a0e3
    bl       wifi_hw_0239AB0C         @ 0239D588 5ff5ffeb
loc_0239D58C:
    mov      r0, #0                   @ 0239D58C 0000a0e3
loc_0239D590:
    pop      {r4, lr}                 @ 0239D590 1040bde8
    bx       lr                       @ 0239D594 1eff2fe1
    .word    0x00008001          @ 0239D598
    .word    0x0380FFF4          @ 0239D59C

@ ======================================================================
@ sub_0239D5A0  [arm]  addr=0x0239D5A0 size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0239D6D4, wifi_ram_read8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239D5A0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0239D5A0 f0412de9
    ldr      r2, [pc, #0x130]         @ 0239D5A4 30219fe5
    mov      r5, r1                   @ 0239D5A8 0150a0e1
    ldr      r3, [r2]                 @ 0239D5AC 003092e5
    ldrh     r2, [r5, #2]             @ 0239D5B0 b220d5e1
    add      r1, r3, #4               @ 0239D5B4 041083e2
    add      r4, r1, #0x400           @ 0239D5B8 014b81e2
    sub      r1, r2, #3               @ 0239D5BC 031042e2
    strh     r1, [r4, #4]             @ 0239D5C0 b410c4e1
    mov      r1, #3                   @ 0239D5C4 0310a0e3
    strh     r1, [r5, #2]             @ 0239D5C8 b210c5e1
    add      r1, r3, #0x300           @ 0239D5CC 031c83e2
    ldrh     r1, [r1, #0x2e]          @ 0239D5D0 be12d1e1
    mov      r6, r0                   @ 0239D5D4 0060a0e1
    cmp      r1, #1                   @ 0239D5D8 010051e3
    cmpne    r1, #3                   @ 0239D5DC 03005113
    cmpne    r1, #2                   @ 0239D5E0 02005113
    movne    r0, #0xb                 @ 0239D5E4 0b00a013
    bne      thunk_0239D6D4           @ 0239D5E8 3900001a
    ldr      r0, [pc, #0xe8]          @ 0239D5EC e8009fe5
    ldr      r0, [r0]                 @ 0239D5F0 000090e5
    add      r0, r0, #0x300           @ 0239D5F4 030c80e2
    ldrh     r0, [r0, #0x4c]          @ 0239D5F8 bc04d0e1
    cmp      r0, #0x20                @ 0239D5FC 200050e3
    movlo    r0, #1                   @ 0239D600 0100a033
    blo      thunk_0239D6D4           @ 0239D604 3200003a
    ldrh     r0, [r6, #0x16]          @ 0239D608 b601d6e1
    cmp      r0, #0x20                @ 0239D60C 200050e3
    movhi    r0, #5                   @ 0239D610 0500a083
    bhi      thunk_0239D6D4           @ 0239D614 2e00008a
    ldrh     r0, [r6, #0x38]          @ 0239D618 b803d6e1
    cmp      r0, #1                   @ 0239D61C 010050e3
    movhi    r0, #5                   @ 0239D620 0500a083
    bhi      thunk_0239D6D4           @ 0239D624 2a00008a
    add      r0, r6, #0x3a            @ 0239D628 3a0086e2
    bl       wifi_ram_read8           @ 0239D62C 46f9ffeb
    cmp      r0, #0                   @ 0239D630 000050e3
    moveq    r0, #5                   @ 0239D634 0500a003
    beq      thunk_0239D6D4           @ 0239D638 2500000a
    ldrh     r0, [r6, #0x4a]          @ 0239D63C ba04d6e1
    cmp      r0, #0x3e8               @ 0239D640 fa0f50e3
    movhi    r0, #5                   @ 0239D644 0500a083
    bhi      thunk_0239D6D4           @ 0239D648 2100008a
    cmp      r0, #0xa                 @ 0239D64C 0a0050e3
    movlo    r0, #5                   @ 0239D650 0500a033
    blo      thunk_0239D6D4           @ 0239D654 1e00003a
    ldrh     r0, [r6, #0x4c]          @ 0239D658 bc04d6e1
    cmp      r0, #0x10                @ 0239D65C 100050e3
    movhi    r0, #5                   @ 0239D660 0500a083
    bhi      thunk_0239D6D4           @ 0239D664 1a00008a
    mov      r8, #0                   @ 0239D668 0080a0e3
    add      r7, r6, #0x3a            @ 0239D66C 3a7086e2
    b        loc_0239D698             @ 0239D670 080000ea

@ ======================================================================
@ sub_0239D674  [arm]  addr=0x0239D674 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, sub_0239B2DC, sub_0239D674, wifi_hw_0239A3D0, sub_0239A438
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239D674:
    .arm
    add      r0, r7, r8               @ 0239D674 080087e0
    bl       wifi_ram_read8           @ 0239D678 33f9ffeb
    cmp      r0, #0                   @ 0239D67C 000050e3
    beq      loc_0239D6A0             @ 0239D680 0600000a
    bl       sub_0239B2DC             @ 0239D684 14f7ffeb
    cmp      r0, #0                   @ 0239D688 000050e3
    moveq    r0, #5                   @ 0239D68C 0500a003
    beq      thunk_0239D6D4           @ 0239D690 0f00000a
    add      r8, r8, #1               @ 0239D694 018088e2
loc_0239D698:
    cmp      r8, #0x10                @ 0239D698 100058e3
    blo      sub_0239D674             @ 0239D69C f4ffff3a
loc_0239D6A0:
    add      r0, r6, #0x10            @ 0239D6A0 100086e2
    bl       wifi_hw_0239A3D0         @ 0239D6A4 49f3ffeb
    ldrh     r0, [r6, #0x16]          @ 0239D6A8 b601d6e1
    add      r1, r6, #0x18            @ 0239D6AC 181086e2
    bl       sub_0239A438             @ 0239D6B0 60f3ffeb
    str      r6, [r4, #0x18]          @ 0239D6B4 186084e5
    str      r5, [r4, #0x1c]          @ 0239D6B8 1c5084e5
    mov      r2, #0x10                @ 0239D6BC 1020a0e3
    mov      r0, #2                   @ 0239D6C0 0200a0e3
    mov      r1, #0                   @ 0239D6C4 0010a0e3
    strh     r2, [r4]                 @ 0239D6C8 b020c4e1
    bl       #0x33a83f4               @ 0239D6CC 482b40eb
    mov      r0, #0x80                @ 0239D6D0 8000a0e3

@ ======================================================================
@ thunk_0239D6D4  [arm]  addr=0x0239D6D4 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239D6D4:
    .arm
    pop      {r4, r5, r6, r7, r8, lr} @ 0239D6D4 f041bde8
    bx       lr                       @ 0239D6D8 1eff2fe1
    .word    0x0380FFF4          @ 0239D6DC

@ ======================================================================
@ sub_0239D6E0  [arm]  addr=0x0239D6E0 size=0x1A8  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0239D888, sub_0239B2DC, sub_023A59F4, wifi_hw_0239A0A4, wifi_hw_0239A3D0, sub_0239A438, wifi_hw_0239A548, wifi_hw_0239A770 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239D6E0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239D6E0 f8402de9
    ldr      r2, [pc, #0x1a4]         @ 0239D6E4 a4219fe5
    mov      r5, r1                   @ 0239D6E8 0150a0e1
    ldr      r3, [r2]                 @ 0239D6EC 003092e5
    mov      r1, #5                   @ 0239D6F0 0510a0e3
    strh     r1, [r5, #2]             @ 0239D6F4 b210c5e1
    add      r1, r3, #0x300           @ 0239D6F8 031c83e2
    ldrh     r2, [r1, #0x2e]          @ 0239D6FC be22d1e1
    add      r1, r3, #4               @ 0239D700 041083e2
    mov      r6, r0                   @ 0239D704 0060a0e1
    cmp      r2, #3                   @ 0239D708 030052e3
    add      r0, r3, #0x344           @ 0239D70C d10f83e2
    cmpne    r2, #2                   @ 0239D710 02005213
    add      r4, r1, #0x400           @ 0239D714 014b81e2
    movne    r0, #0xb                 @ 0239D718 0b00a013
    bne      thunk_0239D888           @ 0239D71C 5900001a
    ldrh     r0, [r0, #8]             @ 0239D720 b800d0e1
    cmp      r0, #0x20                @ 0239D724 200050e3
    movlo    r0, #1                   @ 0239D728 0100a033
    blo      thunk_0239D888           @ 0239D72C 5500003a
    mov      r0, #0x20                @ 0239D730 2000a0e3
    bl       #0x33a9004               @ 0239D734 322e40eb
    ldrh     r0, [r6, #0x18]          @ 0239D738 b801d6e1
    tst      r0, #1                   @ 0239D73C 010010e3
    movne    r0, #5                   @ 0239D740 0500a013
    bne      thunk_0239D888           @ 0239D744 4f00001a
    ldrh     r0, [r6, #0x1e]          @ 0239D748 be01d6e1
    cmp      r0, #0                   @ 0239D74C 000050e3
    moveq    r0, #5                   @ 0239D750 0500a003
    beq      thunk_0239D888           @ 0239D754 4b00000a
    cmp      r0, #0x20                @ 0239D758 200050e3
    movhi    r0, #5                   @ 0239D75C 0500a083
    bhi      thunk_0239D888           @ 0239D760 4800008a
    ldrh     r0, [r6, #0x46]          @ 0239D764 b604d6e1
    cmp      r0, #0xa                 @ 0239D768 0a0050e3
    movlo    r0, #5                   @ 0239D76C 0500a033
    blo      thunk_0239D888           @ 0239D770 4400003a
    cmp      r0, #0x3e8               @ 0239D774 fa0f50e3
    movhi    r0, #5                   @ 0239D778 0500a083
    bhi      thunk_0239D888           @ 0239D77C 4100008a
    ldrh     r0, [r6, #0x48]          @ 0239D780 b804d6e1
    cmp      r0, #0xff                @ 0239D784 ff0050e3
    movhi    r0, #5                   @ 0239D788 0500a083
    bhi      thunk_0239D888           @ 0239D78C 3d00008a
    ldrh     r0, [r6, #0x4a]          @ 0239D790 ba04d6e1
    ldr      r1, [pc, #0xf8]          @ 0239D794 f8109fe5
    tst      r0, r1                   @ 0239D798 010010e1
    movne    r0, #5                   @ 0239D79C 0500a013
    bne      thunk_0239D888           @ 0239D7A0 3800001a
    bl       sub_0239B2DC             @ 0239D7A4 ccf6ffeb
    cmp      r0, #0                   @ 0239D7A8 000050e3
    moveq    r0, #5                   @ 0239D7AC 0500a003
    beq      thunk_0239D888           @ 0239D7B0 3400000a
    ldrh     r2, [r6, #0x42]          @ 0239D7B4 b224d6e1
    mov      r0, #0x1000              @ 0239D7B8 010aa0e3
    rsb      r0, r0, #0               @ 0239D7BC 000060e2
    tst      r2, r0                   @ 0239D7C0 000012e1
    movne    r0, #5                   @ 0239D7C4 0500a013
    bne      thunk_0239D888           @ 0239D7C8 2e00001a
    ldrh     r1, [r6, #0x44]          @ 0239D7CC b414d6e1
    tst      r1, r0                   @ 0239D7D0 000011e1
    movne    r0, #5                   @ 0239D7D4 0500a013
    bne      thunk_0239D888           @ 0239D7D8 2a00001a
    cmp      r2, #0                   @ 0239D7DC 000052e3
    moveq    r0, #5                   @ 0239D7E0 0500a003
    beq      thunk_0239D888           @ 0239D7E4 2700000a
    orrs     r0, r1, r2               @ 0239D7E8 020091e1
    moveq    r0, #5                   @ 0239D7EC 0500a003
    beq      thunk_0239D888           @ 0239D7F0 2400000a
    ldrh     r0, [r6, #0x10]          @ 0239D7F4 b001d6e1
    cmp      r0, #0x7d0               @ 0239D7F8 7d0e50e3
    movhi    r0, #5                   @ 0239D7FC 0500a083
    bhi      thunk_0239D888           @ 0239D800 2000008a
    mov      r7, #0                   @ 0239D804 0070a0e3
    mov      r0, r7                   @ 0239D808 0700a0e1
    bl       sub_023A59F4             @ 0239D80C 782000eb
    cmp      r0, #0                   @ 0239D810 000050e3
    movne    r0, #0xe                 @ 0239D814 0e00a013
    bne      thunk_0239D888           @ 0239D818 1a00001a
    ldrh     r0, [r6, #0x40]          @ 0239D81C b004d6e1
    tst      r0, #0x20                @ 0239D820 200010e3
    beq      loc_0239D830             @ 0239D824 0100000a
    mov      r0, #1                   @ 0239D828 0100a0e3
    b        loc_0239D834             @ 0239D82C 000000ea
loc_0239D830:
    mov      r0, r7                   @ 0239D830 0700a0e1
loc_0239D834:
    bl       wifi_hw_0239A0A4         @ 0239D834 1af2ffeb
    add      r0, r6, #0x18            @ 0239D838 180086e2
    bl       wifi_hw_0239A3D0         @ 0239D83C e3f2ffeb
    ldrh     r0, [r6, #0x1e]          @ 0239D840 be01d6e1
    add      r1, r6, #0x20            @ 0239D844 201086e2
    bl       sub_0239A438             @ 0239D848 faf2ffeb
    ldrh     r0, [r6, #0x46]          @ 0239D84C b604d6e1
    bl       wifi_hw_0239A548         @ 0239D850 3cf3ffeb
    ldrh     r0, [r6, #0x4a]          @ 0239D854 ba04d6e1
    mov      r1, #0                   @ 0239D858 0010a0e3
    bl       wifi_hw_0239A770         @ 0239D85C c3f3ffeb
    add      r0, r6, #0x42            @ 0239D860 420086e2
    bl       wifi_hw_0239A9DC         @ 0239D864 5cf4ffeb
    str      r6, [r4, #0x18]          @ 0239D868 186084e5
    str      r5, [r4, #0x1c]          @ 0239D86C 1c5084e5
    mov      r2, #0x20                @ 0239D870 2020a0e3
    mov      r0, #2                   @ 0239D874 0200a0e3
    mov      r1, #1                   @ 0239D878 0110a0e3
    strh     r2, [r4]                 @ 0239D87C b020c4e1
    bl       #0x33a83f4               @ 0239D880 db2a40eb
    mov      r0, #0x80                @ 0239D884 8000a0e3

@ ======================================================================
@ thunk_0239D888  [arm]  addr=0x0239D888 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239D888:
    .arm
    pop      {r3, r4, r5, r6, r7, lr} @ 0239D888 f840bde8
    bx       lr                       @ 0239D88C 1eff2fe1
    .word    0x0380FFF4          @ 0239D890
    .word    0x0000FFF0          @ 0239D894

@ ======================================================================
@ sub_0239D898  [arm]  addr=0x0239D898 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0239D95C, sub_0239AF1C, sub_0239E2CC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239D898:
    .arm
    push     {r4, r5, r6, lr}         @ 0239D898 70402de9
    ldr      r2, [pc, #0xc0]          @ 0239D89C c0209fe5
    mov      r5, r1                   @ 0239D8A0 0150a0e1
    ldr      r3, [r2]                 @ 0239D8A4 003092e5
    mov      r1, #6                   @ 0239D8A8 0610a0e3
    strh     r1, [r5, #2]             @ 0239D8AC b210c5e1
    add      r1, r3, #0x300           @ 0239D8B0 031c83e2
    ldrh     r2, [r1, #0x2e]          @ 0239D8B4 be22d1e1
    add      r1, r3, #4               @ 0239D8B8 041083e2
    mov      r6, r0                   @ 0239D8BC 0060a0e1
    cmp      r2, #3                   @ 0239D8C0 030052e3
    add      r0, r3, #0x344           @ 0239D8C4 d10f83e2
    cmpne    r2, #2                   @ 0239D8C8 02005213
    add      r4, r1, #0x400           @ 0239D8CC 014b81e2
    movne    r0, #0xb                 @ 0239D8D0 0b00a013
    bne      thunk_0239D95C           @ 0239D8D4 2000001a
    ldrh     r0, [r0, #8]             @ 0239D8D8 b800d0e1
    cmp      r0, #0x20                @ 0239D8DC 200050e3
    movlo    r0, #1                   @ 0239D8E0 0100a033
    blo      thunk_0239D95C           @ 0239D8E4 1c00003a
    ldrh     r0, [r6, #0x10]          @ 0239D8E8 b001d6e1
    tst      r0, #1                   @ 0239D8EC 010010e3
    movne    r0, #5                   @ 0239D8F0 0500a013
    bne      thunk_0239D95C           @ 0239D8F4 1800001a
    ldrh     r0, [r6, #0x16]          @ 0239D8F8 b601d6e1
    cmp      r0, #1                   @ 0239D8FC 010050e3
    movhi    r0, #5                   @ 0239D900 0500a083
    bhi      thunk_0239D95C           @ 0239D904 1400008a
    ldrh     r0, [r6, #0x18]          @ 0239D908 b801d6e1
    cmp      r0, #0x7d0               @ 0239D90C 7d0e50e3
    movhi    r0, #5                   @ 0239D910 0500a083
    bhi      thunk_0239D95C           @ 0239D914 1000008a
    cmp      r0, #0xa                 @ 0239D918 0a0050e3
    movlo    r0, #5                   @ 0239D91C 0500a033
    blo      thunk_0239D95C           @ 0239D920 0d00003a
    mov      r0, #0x20                @ 0239D924 2000a0e3
    bl       #0x33a9004               @ 0239D928 b52d40eb
    str      r6, [r4, #0x18]          @ 0239D92C 186084e5
    str      r5, [r4, #0x1c]          @ 0239D930 1c5084e5
    mov      r0, #0x30                @ 0239D934 3000a0e3
    strh     r0, [r4]                 @ 0239D938 b000c4e1
    ldrh     r1, [r6, #0x16]          @ 0239D93C b611d6e1
    add      r0, r5, #8               @ 0239D940 080085e2
    strh     r1, [r5, #0xe]           @ 0239D944 be10c5e1
    ldr      r1, [r4, #0x18]          @ 0239D948 181094e5
    add      r1, r1, #0x10            @ 0239D94C 101081e2
    bl       sub_0239AF1C             @ 0239D950 71f5ffeb
    bl       sub_0239E2CC             @ 0239D954 5c0200eb
    mov      r0, #0x80                @ 0239D958 8000a0e3

@ ======================================================================
@ thunk_0239D95C  [arm]  addr=0x0239D95C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239D95C:
    .arm
    pop      {r4, r5, r6, lr}         @ 0239D95C 7040bde8
    bx       lr                       @ 0239D960 1eff2fe1
    .word    0x0380FFF4          @ 0239D964

@ ======================================================================
@ sub_0239D968  [arm]  addr=0x0239D968 size=0x124  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0239DA8C, sub_0239AF1C, sub_023A2BB0, wifi_hw_0239C8C4, sub_023A0C80, sub_023A1B8C, wifi_hw_023A1DA0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239D968:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239D968 f8402de9
    ldr      r3, [pc, #0x120]         @ 0239D96C 20319fe5
    mov      r6, r1                   @ 0239D970 0160a0e1
    ldr      r2, [r3]                 @ 0239D974 002093e5
    mov      r1, #4                   @ 0239D978 0410a0e3
    strh     r1, [r6, #2]             @ 0239D97C b210c6e1
    ldr      r3, [r3]                 @ 0239D980 003093e5
    add      r1, r2, #4               @ 0239D984 041082e2
    add      r2, r3, #0x300           @ 0239D988 032c83e2
    ldrh     r2, [r2, #0x2e]          @ 0239D98C be22d2e1
    mov      r7, r0                   @ 0239D990 0070a0e1
    cmp      r2, #3                   @ 0239D994 030052e3
    cmpne    r2, #2                   @ 0239D998 02005213
    cmpne    r2, #1                   @ 0239D99C 01005213
    add      r5, r1, #0x400           @ 0239D9A0 015b81e2
    movne    r0, #0xb                 @ 0239D9A4 0b00a013
    bne      thunk_0239DA8C           @ 0239D9A8 3700001a
    add      r0, r3, #0x300           @ 0239D9AC 030c83e2
    ldrh     r0, [r0, #0x4c]          @ 0239D9B0 bc04d0e1
    cmp      r0, #0x30                @ 0239D9B4 300050e3
    movlo    r0, #1                   @ 0239D9B8 0100a033
    blo      thunk_0239DA8C           @ 0239D9BC 3200003a
    add      r0, r2, #0xfe            @ 0239D9C0 fe0082e2
    add      r0, r0, #0xff00          @ 0239D9C4 ff0c80e2
    lsl      r0, r0, #0x10            @ 0239D9C8 0008a0e1
    lsr      r0, r0, #0x10            @ 0239D9CC 2008a0e1
    cmp      r0, #1                   @ 0239D9D0 010050e3
    bhi      loc_0239D9E8             @ 0239D9D4 0300008a
    ldrh     r0, [r7, #0x10]          @ 0239D9D8 b001d7e1
    tst      r0, #1                   @ 0239D9DC 010010e3
    movne    r0, #5                   @ 0239D9E0 0500a013
    bne      thunk_0239DA8C           @ 0239D9E4 2800001a
loc_0239D9E8:
    add      r0, r6, #6               @ 0239D9E8 060086e2
    add      r1, r7, #0x10            @ 0239D9EC 101087e2
    bl       sub_0239AF1C             @ 0239D9F0 49f5ffeb
    ldrh     r1, [r7, #0x16]          @ 0239D9F4 b611d7e1
    add      r0, r6, #6               @ 0239D9F8 060086e2
    mov      r2, #0                   @ 0239D9FC 0020a0e3
    bl       sub_023A2BB0             @ 0239DA00 6a1400eb
    movs     r4, r0                   @ 0239DA04 0040b0e1
    moveq    r0, #8                   @ 0239DA08 0800a003
    beq      thunk_0239DA8C           @ 0239DA0C 1e00000a
    str      r7, [r5, #0x18]          @ 0239DA10 187085e5
    str      r6, [r5, #0x1c]          @ 0239DA14 1c6085e5
    str      r4, [r5, #4]             @ 0239DA18 044085e5
    mov      r0, #0x41                @ 0239DA1C 4100a0e3
    strh     r0, [r5]                 @ 0239DA20 b000c5e1
    ldrh     r0, [r7, #0x10]          @ 0239DA24 b001d7e1
    tst      r0, #1                   @ 0239DA28 010010e3
    beq      loc_0239DA78             @ 0239DA2C 1100000a
    ldr      r5, [pc, #0x5c]          @ 0239DA30 5c509fe5
    sub      r1, r4, #0x10            @ 0239DA34 101044e2
    ldr      r0, [r5]                 @ 0239DA38 000095e5
    ldr      r0, [r0, #0x3ec]         @ 0239DA3C ec0390e5
    strh     r0, [r4, #4]             @ 0239DA40 b400c4e1
    ldr      r0, [r5]                 @ 0239DA44 000095e5
    add      r0, r0, #0x188           @ 0239DA48 620f80e2
    bl       wifi_hw_0239C8C4         @ 0239DA4C 9cfbffeb
    ldr      r0, [r5]                 @ 0239DA50 000095e5
    add      r0, r0, #0x500           @ 0239DA54 050c80e2
    ldrh     r1, [r0, #0x36]          @ 0239DA58 b613d0e1
    ldrh     r2, [r0, #0x32]          @ 0239DA5C b223d0e1
    mvn      r0, r1                   @ 0239DA60 0100e0e1
    tst      r2, r0                   @ 0239DA64 000012e1
    bne      loc_0239DA88             @ 0239DA68 0600001a
    mov      r0, #2                   @ 0239DA6C 0200a0e3
    bl       sub_023A0C80             @ 0239DA70 820c00eb
    b        loc_0239DA88             @ 0239DA74 030000ea
loc_0239DA78:
    add      r0, r7, #0x10            @ 0239DA78 100087e2
    bl       sub_023A1B8C             @ 0239DA7C 421000eb
    mov      r0, r4                   @ 0239DA80 0400a0e1
    bl       wifi_hw_023A1DA0         @ 0239DA84 c51000eb
loc_0239DA88:
    mov      r0, #0x80                @ 0239DA88 8000a0e3

@ ======================================================================
@ thunk_0239DA8C  [arm]  addr=0x0239DA8C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239DA8C:
    .arm
    pop      {r3, r4, r5, r6, r7, lr} @ 0239DA8C f840bde8
    bx       lr                       @ 0239DA90 1eff2fe1
    .word    0x0380FFF4          @ 0239DA94

@ ======================================================================
@ wifi_hw_0239DA98  [arm]  addr=0x0239DA98 size=0xCC  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0239DB64, wifi_hw_0239AE80, sub_0239E3F4
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239DA98:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239DA98 f8402de9
    ldr      r2, [pc, #0xc8]          @ 0239DA9C c8209fe5
    mov      r6, r1                   @ 0239DAA0 0160a0e1
    ldr      r3, [r2]                 @ 0239DAA4 003092e5
    mov      r1, #3                   @ 0239DAA8 0310a0e3
    strh     r1, [r6, #2]             @ 0239DAAC b210c6e1
    add      r1, r3, #0x300           @ 0239DAB0 031c83e2
    ldrh     r2, [r1, #0x2e]          @ 0239DAB4 be22d1e1
    add      r1, r3, #4               @ 0239DAB8 041083e2
    cmp      r2, #3                   @ 0239DABC 030052e3
    mov      r7, r0                   @ 0239DAC0 0070a0e1
    cmpne    r2, #2                   @ 0239DAC4 02005213
    add      r4, r3, #0x344           @ 0239DAC8 d14f83e2
    add      r5, r1, #0x400           @ 0239DACC 015b81e2
    movne    r0, #0xb                 @ 0239DAD0 0b00a013
    bne      thunk_0239DB64           @ 0239DAD4 2200001a
    ldrh     r0, [r4, #8]             @ 0239DAD8 b800d4e1
    cmp      r0, #0x30                @ 0239DADC 300050e3
    movlo    r0, #1                   @ 0239DAE0 0100a033
    blo      thunk_0239DB64           @ 0239DAE4 1e00003a
    ldrh     r0, [r7, #0x10]          @ 0239DAE8 b001d7e1
    tst      r0, #1                   @ 0239DAEC 010010e3
    movne    r0, #5                   @ 0239DAF0 0500a013
    bne      thunk_0239DB64           @ 0239DAF4 1a00001a
    ldrh     r0, [r7, #0x16]          @ 0239DAF8 b601d7e1
    cmp      r0, #0                   @ 0239DAFC 000050e3
    moveq    r0, #5                   @ 0239DB00 0500a003
    beq      thunk_0239DB64           @ 0239DB04 1600000a
    cmp      r0, #0xff                @ 0239DB08 ff0050e3
    movhi    r0, #5                   @ 0239DB0C 0500a083
    bhi      thunk_0239DB64           @ 0239DB10 1300008a
    ldrh     r0, [r7, #0x18]          @ 0239DB14 b801d7e1
    cmp      r0, #0x7d0               @ 0239DB18 7d0e50e3
    movhi    r0, #5                   @ 0239DB1C 0500a083
    bhi      thunk_0239DB64           @ 0239DB20 0f00008a
    cmp      r0, #0xa                 @ 0239DB24 0a0050e3
    movlo    r0, #5                   @ 0239DB28 0500a033
    blo      thunk_0239DB64           @ 0239DB2C 0c00003a
    mov      r0, #0x30                @ 0239DB30 3000a0e3
    bl       #0x33a9004               @ 0239DB34 322d40eb
    bl       wifi_hw_0239AE80         @ 0239DB38 d0f4ffeb
    ldrh     r1, [r7, #0x16]          @ 0239DB3C b611d7e1
    mov      r0, #0x50                @ 0239DB40 5000a0e3
    strh     r1, [r4, #0x70]          @ 0239DB44 b017c4e1
    ldrh     r1, [r7, #0x16]          @ 0239DB48 b611d7e1
    strh     r1, [r4, #0x72]          @ 0239DB4C b217c4e1
    str      r7, [r5, #0x18]          @ 0239DB50 187085e5
    str      r6, [r5, #0x1c]          @ 0239DB54 1c6085e5
    strh     r0, [r5]                 @ 0239DB58 b000c5e1
    bl       sub_0239E3F4             @ 0239DB5C 240200eb
    mov      r0, #0x80                @ 0239DB60 8000a0e3

@ ======================================================================
@ thunk_0239DB64  [arm]  addr=0x0239DB64 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239DB64:
    .arm
    pop      {r3, r4, r5, r6, r7, lr} @ 0239DB64 f840bde8
    bx       lr                       @ 0239DB68 1eff2fe1
    .word    0x0380FFF4          @ 0239DB6C

@ ======================================================================
@ sub_0239DB70  [arm]  addr=0x0239DB70 size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0239DC24, sub_0239E4F4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239DB70:
    .arm
    push     {r3, lr}                 @ 0239DB70 08402de9
    ldr      r3, [pc, #0xb0]          @ 0239DB74 b0309fe5
    mov      r2, #3                   @ 0239DB78 0320a0e3
    ldr      ip, [r3]                 @ 0239DB7C 00c093e5
    strh     r2, [r1, #2]             @ 0239DB80 b220c1e1
    add      r2, ip, #0x300           @ 0239DB84 032c8ce2
    ldrh     r3, [r2, #0x2e]          @ 0239DB88 be32d2e1
    add      r2, ip, #4               @ 0239DB8C 04208ce2
    cmp      r3, #3                   @ 0239DB90 030053e3
    cmpne    r3, #2                   @ 0239DB94 02005313
    add      ip, ip, #0x344           @ 0239DB98 d1cf8ce2
    add      lr, r2, #0x400           @ 0239DB9C 01eb82e2
    movne    r0, #0xb                 @ 0239DBA0 0b00a013
    bne      thunk_0239DC24           @ 0239DBA4 1e00001a
    ldrh     r2, [ip, #8]             @ 0239DBA8 b820dce1
    cmp      r2, #0x30                @ 0239DBAC 300052e3
    movlo    r0, #1                   @ 0239DBB0 0100a033
    blo      thunk_0239DC24           @ 0239DBB4 1a00003a
    ldrh     r2, [r0, #0x10]          @ 0239DBB8 b021d0e1
    tst      r2, #1                   @ 0239DBBC 010012e3
    movne    r0, #5                   @ 0239DBC0 0500a013
    bne      thunk_0239DC24           @ 0239DBC4 1600001a
    ldrh     r3, [r0, #0x16]          @ 0239DBC8 b631d0e1
    cmp      r3, #1                   @ 0239DBCC 010053e3
    movlo    r0, #5                   @ 0239DBD0 0500a033
    blo      thunk_0239DC24           @ 0239DBD4 1200003a
    cmp      r3, #0xff                @ 0239DBD8 ff0053e3
    movhi    r0, #5                   @ 0239DBDC 0500a083
    bhi      thunk_0239DC24           @ 0239DBE0 0f00008a
    ldrh     r2, [r0, #0x18]          @ 0239DBE4 b821d0e1
    cmp      r2, #0x7d0               @ 0239DBE8 7d0e52e3
    movhi    r0, #5                   @ 0239DBEC 0500a083
    bhi      thunk_0239DC24           @ 0239DBF0 0b00008a
    cmp      r2, #0xa                 @ 0239DBF4 0a0052e3
    movlo    r0, #5                   @ 0239DBF8 0500a033
    blo      thunk_0239DC24           @ 0239DBFC 0800003a
    strh     r3, [ip, #0x70]          @ 0239DC00 b037cce1
    ldrh     r3, [r0, #0x16]          @ 0239DC04 b631d0e1
    mov      r2, #0x60                @ 0239DC08 6020a0e3
    strh     r3, [ip, #0x72]          @ 0239DC0C b237cce1
    str      r0, [lr, #0x18]          @ 0239DC10 18008ee5
    str      r1, [lr, #0x1c]          @ 0239DC14 1c108ee5
    strh     r2, [lr]                 @ 0239DC18 b020cee1
    bl       sub_0239E4F4             @ 0239DC1C 340200eb
    mov      r0, #0x80                @ 0239DC20 8000a0e3

@ ======================================================================
@ thunk_0239DC24  [arm]  addr=0x0239DC24 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239DC24:
    .arm
    pop      {r3, lr}                 @ 0239DC24 0840bde8
    bx       lr                       @ 0239DC28 1eff2fe1
    .word    0x0380FFF4          @ 0239DC2C

@ ======================================================================
@ sub_0239DC30  [arm]  addr=0x0239DC30 size=0x108  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023A23A8, wifi_hw_0239C8C4, sub_023A0C80, sub_023A1B8C, wifi_hw_023A1DA0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239DC30:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239DC30 f8402de9
    ldr      r3, [pc, #0xf8]          @ 0239DC34 f8309fe5
    mov      r6, r1                   @ 0239DC38 0160a0e1
    ldr      r2, [r3]                 @ 0239DC3C 002093e5
    mov      r1, #1                   @ 0239DC40 0110a0e3
    strh     r1, [r6, #2]             @ 0239DC44 b210c6e1
    ldr      r3, [r3]                 @ 0239DC48 003093e5
    add      r1, r2, #4               @ 0239DC4C 041082e2
    add      r2, r3, #0x300           @ 0239DC50 032c83e2
    ldrh     r2, [r2, #0x2e]          @ 0239DC54 be22d2e1
    mov      r7, r0                   @ 0239DC58 0070a0e1
    cmp      r2, #0                   @ 0239DC5C 000052e3
    add      r5, r1, #0x400           @ 0239DC60 015b81e2
    moveq    r0, #0xb                 @ 0239DC64 0b00a003
    beq      loc_0239DD2C             @ 0239DC68 2f00000a
    cmp      r2, #1                   @ 0239DC6C 010052e3
    beq      loc_0239DC84             @ 0239DC70 0300000a
    ldrh     r0, [r7, #0x10]          @ 0239DC74 b001d7e1
    tst      r0, #1                   @ 0239DC78 010010e3
    movne    r0, #5                   @ 0239DC7C 0500a013
    bne      loc_0239DD2C             @ 0239DC80 2900001a
loc_0239DC84:
    add      r0, r3, #0x300           @ 0239DC84 030c83e2
    ldrh     r0, [r0, #0x4c]          @ 0239DC88 bc04d0e1
    cmp      r0, #0x40                @ 0239DC8C 400050e3
    movne    r0, #1                   @ 0239DC90 0100a013
    bne      loc_0239DD2C             @ 0239DC94 2400001a
    ldrh     r1, [r7, #0x16]          @ 0239DC98 b611d7e1
    add      r0, r7, #0x10            @ 0239DC9C 100087e2
    bl       sub_023A23A8             @ 0239DCA0 c01100eb
    movs     r4, r0                   @ 0239DCA4 0040b0e1
    moveq    r0, #8                   @ 0239DCA8 0800a003
    beq      loc_0239DD2C             @ 0239DCAC 1e00000a
    str      r7, [r5, #0x18]          @ 0239DCB0 187085e5
    str      r6, [r5, #0x1c]          @ 0239DCB4 1c6085e5
    str      r4, [r5, #4]             @ 0239DCB8 044085e5
    mov      r0, #0x71                @ 0239DCBC 7100a0e3
    strh     r0, [r5]                 @ 0239DCC0 b000c5e1
    ldrh     r0, [r7, #0x10]          @ 0239DCC4 b001d7e1
    tst      r0, #1                   @ 0239DCC8 010010e3
    beq      loc_0239DD18             @ 0239DCCC 1100000a
    ldr      r5, [pc, #0x5c]          @ 0239DCD0 5c509fe5
    sub      r1, r4, #0x10            @ 0239DCD4 101044e2
    ldr      r0, [r5]                 @ 0239DCD8 000095e5
    ldr      r0, [r0, #0x3ec]         @ 0239DCDC ec0390e5
    strh     r0, [r4, #4]             @ 0239DCE0 b400c4e1
    ldr      r0, [r5]                 @ 0239DCE4 000095e5
    add      r0, r0, #0x188           @ 0239DCE8 620f80e2
    bl       wifi_hw_0239C8C4         @ 0239DCEC f4faffeb
    ldr      r0, [r5]                 @ 0239DCF0 000095e5
    add      r0, r0, #0x500           @ 0239DCF4 050c80e2
    ldrh     r1, [r0, #0x36]          @ 0239DCF8 b613d0e1
    ldrh     r2, [r0, #0x32]          @ 0239DCFC b223d0e1
    mvn      r0, r1                   @ 0239DD00 0100e0e1
    tst      r2, r0                   @ 0239DD04 000012e1
    bne      loc_0239DD28             @ 0239DD08 0600001a
    mov      r0, #2                   @ 0239DD0C 0200a0e3
    bl       sub_023A0C80             @ 0239DD10 da0b00eb
    b        loc_0239DD28             @ 0239DD14 030000ea
loc_0239DD18:
    add      r0, r7, #0x10            @ 0239DD18 100087e2
    bl       sub_023A1B8C             @ 0239DD1C 9a0f00eb
    mov      r0, r4                   @ 0239DD20 0400a0e1
    bl       wifi_hw_023A1DA0         @ 0239DD24 1d1000eb
loc_0239DD28:
    mov      r0, #0x80                @ 0239DD28 8000a0e3
loc_0239DD2C:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239DD2C f840bde8
    bx       lr                       @ 0239DD30 1eff2fe1
    .word    0x0380FFF4          @ 0239DD34

@ ======================================================================
@ sub_0239DD38  [arm]  addr=0x0239DD38 size=0x188  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0239DEC0, sub_0239B2DC, sub_023A59F4, wifi_hw_0239A3D0, sub_0239A438, wifi_hw_0239A548, wifi_hw_0239A5A0, wifi_hw_0239A770 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239DD38:
    .arm
    push     {r4, r5, r6, lr}         @ 0239DD38 70402de9
    ldr      r3, [pc, #0x184]         @ 0239DD3C 84319fe5
    mov      r2, #1                   @ 0239DD40 0120a0e3
    ldr      r3, [r3]                 @ 0239DD44 003093e5
    mov      r6, r0                   @ 0239DD48 0060a0e1
    strh     r2, [r1, #2]             @ 0239DD4C b220c1e1
    add      r5, r3, #0x31c           @ 0239DD50 c75f83e2
    ldrh     r0, [r5, #0x12]          @ 0239DD54 b201d5e1
    add      r4, r3, #0x344           @ 0239DD58 d14f83e2
    cmp      r0, #1                   @ 0239DD5C 010050e3
    cmpne    r0, #0                   @ 0239DD60 00005013
    movne    r0, #0xb                 @ 0239DD64 0b00a013
    bne      thunk_0239DEC0           @ 0239DD68 5400001a
    ldrh     r0, [r4, #8]             @ 0239DD6C b800d4e1
    cmp      r0, #0x20                @ 0239DD70 200050e3
    movne    r0, #1                   @ 0239DD74 0100a013
    bne      thunk_0239DEC0           @ 0239DD78 5000001a
    ldrh     r0, [r6, #0x10]          @ 0239DD7C b001d6e1
    cmp      r0, #0x20                @ 0239DD80 200050e3
    movhi    r0, #5                   @ 0239DD84 0500a083
    bhi      thunk_0239DEC0           @ 0239DD88 4c00008a
    cmp      r0, #0                   @ 0239DD8C 000050e3
    moveq    r0, #5                   @ 0239DD90 0500a003
    beq      thunk_0239DEC0           @ 0239DD94 4900000a
    ldrh     r0, [r6, #0x32]          @ 0239DD98 b203d6e1
    cmp      r0, #0xa                 @ 0239DD9C 0a0050e3
    movlo    r0, #5                   @ 0239DDA0 0500a033
    blo      thunk_0239DEC0           @ 0239DDA4 4500003a
    cmp      r0, #0x3e8               @ 0239DDA8 fa0f50e3
    movhi    r0, #5                   @ 0239DDAC 0500a083
    bhi      thunk_0239DEC0           @ 0239DDB0 4200008a
    ldrh     r0, [r6, #0x34]          @ 0239DDB4 b403d6e1
    cmp      r0, #0                   @ 0239DDB8 000050e3
    moveq    r0, #5                   @ 0239DDBC 0500a003
    beq      thunk_0239DEC0           @ 0239DDC0 3e00000a
    cmp      r0, #0xff                @ 0239DDC4 ff0050e3
    movhi    r0, #5                   @ 0239DDC8 0500a083
    bhi      thunk_0239DEC0           @ 0239DDCC 3b00008a
    ldrh     r0, [r6, #0x36]          @ 0239DDD0 b603d6e1
    ldr      r1, [pc, #0xf0]          @ 0239DDD4 f0109fe5
    tst      r0, r1                   @ 0239DDD8 010010e1
    movne    r0, #5                   @ 0239DDDC 0500a013
    bne      thunk_0239DEC0           @ 0239DDE0 3600001a
    bl       sub_0239B2DC             @ 0239DDE4 3cf5ffeb
    cmp      r0, #0                   @ 0239DDE8 000050e3
    moveq    r0, #5                   @ 0239DDEC 0500a003
    beq      thunk_0239DEC0           @ 0239DDF0 3200000a
    ldrh     r1, [r6, #0x38]          @ 0239DDF4 b813d6e1
    cmp      r1, #0                   @ 0239DDF8 000051e3
    moveq    r0, #5                   @ 0239DDFC 0500a003
    beq      thunk_0239DEC0           @ 0239DE00 2e00000a
    mov      r0, #0x1000              @ 0239DE04 010aa0e3
    rsb      r0, r0, #0               @ 0239DE08 000060e2
    tst      r1, r0                   @ 0239DE0C 000011e1
    movne    r0, #5                   @ 0239DE10 0500a013
    bne      thunk_0239DEC0           @ 0239DE14 2900001a
    ldrh     r1, [r6, #0x3a]          @ 0239DE18 ba13d6e1
    cmp      r1, #0                   @ 0239DE1C 000051e3
    moveq    r0, #5                   @ 0239DE20 0500a003
    beq      thunk_0239DEC0           @ 0239DE24 2500000a
    tst      r1, r0                   @ 0239DE28 000011e1
    movne    r0, #5                   @ 0239DE2C 0500a013
    bne      thunk_0239DEC0           @ 0239DE30 2200001a
    ldrh     r0, [r6, #0x3c]          @ 0239DE34 bc03d6e1
    cmp      r0, #0x80                @ 0239DE38 800050e3
    movhi    r0, #5                   @ 0239DE3C 0500a083
    bhi      thunk_0239DEC0           @ 0239DE40 1e00008a
    mov      r0, #0                   @ 0239DE44 0000a0e3
    bl       sub_023A59F4             @ 0239DE48 e91e00eb
    cmp      r0, #0                   @ 0239DE4C 000050e3
    movne    r0, #0xe                 @ 0239DE50 0e00a013
    bne      thunk_0239DEC0           @ 0239DE54 1900001a
    ldrh     r0, [r5, #0x12]          @ 0239DE58 b201d5e1
    cmp      r0, #0                   @ 0239DE5C 000050e3
    bne      loc_0239DE6C             @ 0239DE60 0100001a
    ldr      r0, [pc, #0x64]          @ 0239DE64 64009fe5
    b        loc_0239DE70             @ 0239DE68 000000ea
loc_0239DE6C:
    add      r0, r5, #8               @ 0239DE6C 080085e2
loc_0239DE70:
    bl       wifi_hw_0239A3D0         @ 0239DE70 56f1ffeb
    ldrh     r0, [r6, #0x10]          @ 0239DE74 b001d6e1
    add      r1, r6, #0x12            @ 0239DE78 121086e2
    bl       sub_0239A438             @ 0239DE7C 6df1ffeb
    ldrh     r0, [r6, #0x32]          @ 0239DE80 b203d6e1
    bl       wifi_hw_0239A548         @ 0239DE84 aff1ffeb
    ldrh     r0, [r6, #0x34]          @ 0239DE88 b403d6e1
    bl       wifi_hw_0239A5A0         @ 0239DE8C c3f1ffeb
    mov      r5, #0                   @ 0239DE90 0050a0e3
    ldrh     r0, [r6, #0x36]          @ 0239DE94 b603d6e1
    mov      r1, r5                   @ 0239DE98 0510a0e1
    bl       wifi_hw_0239A770         @ 0239DE9C 33f2ffeb
    add      r0, r6, #0x38            @ 0239DEA0 380086e2
    bl       wifi_hw_0239A9DC         @ 0239DEA4 ccf2ffeb
    ldrh     r0, [r6, #0x3c]          @ 0239DEA8 bc03d6e1
    add      r1, r6, #0x3e            @ 0239DEAC 3e1086e2
    bl       sub_0239AD54             @ 0239DEB0 a7f3ffeb
    strh     r5, [r4, #0xa4]          @ 0239DEB4 b45ac4e1
    bl       #0x33a8c24               @ 0239DEB8 592b40eb
    mov      r0, r5                   @ 0239DEBC 0500a0e1

@ ======================================================================
@ thunk_0239DEC0  [arm]  addr=0x0239DEC0 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239DEC0:
    .arm
    pop      {r4, r5, r6, lr}         @ 0239DEC0 7040bde8
    bx       lr                       @ 0239DEC4 1eff2fe1
    .word    0x0380FFF4          @ 0239DEC8
    .word    0x0000FFF0          @ 0239DECC
    .word    0x027F5F00          @ 0239DED0

@ ======================================================================
@ sub_0239DED4  [arm]  addr=0x0239DED4 size=0x84  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239DED4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0239DED4 f0412de9
    ldr      r2, [pc, #0xd4]          @ 0239DED8 d4209fe5
    mov      r5, r1                   @ 0239DEDC 0150a0e1
    ldr      r3, [r2]                 @ 0239DEE0 003092e5
    mov      r1, #0x12                @ 0239DEE4 1210a0e3
    strh     r1, [r5, #2]             @ 0239DEE8 b210c5e1
    ldr      r2, [r2]                 @ 0239DEEC 002092e5
    add      r1, r3, #4               @ 0239DEF0 041083e2
    add      r2, r2, #0x300           @ 0239DEF4 032c82e2
    ldrh     r2, [r2, #0x4c]          @ 0239DEF8 bc24d2e1
    mov      r6, r0                   @ 0239DEFC 0060a0e1
    cmp      r2, #0x20                @ 0239DF00 200052e3
    add      r4, r1, #0x400           @ 0239DF04 014b81e2
    movne    r0, #1                   @ 0239DF08 0100a013
    bne      loc_0239DFAC             @ 0239DF0C 2600001a
    ldrh     r0, [r6, #0x12]          @ 0239DF10 b201d6e1
    cmp      r0, #3                   @ 0239DF14 030050e3
    movhi    r0, #5                   @ 0239DF18 0500a083
    bhi      loc_0239DFAC             @ 0239DF1C 2200008a
    ldrh     r0, [r6, #0x14]          @ 0239DF20 b401d6e1
    cmp      r0, #0x3f                @ 0239DF24 3f0050e3
    movhi    r0, #5                   @ 0239DF28 0500a083
    bhi      loc_0239DFAC             @ 0239DF2C 1e00008a
    ldrh     r0, [r6, #0x16]          @ 0239DF30 b601d6e1
    cmp      r0, #0                   @ 0239DF34 000050e3
    moveq    r0, #5                   @ 0239DF38 0500a003
    beq      loc_0239DFAC             @ 0239DF3C 1a00000a
    cmp      r0, #0x3e8               @ 0239DF40 fa0f50e3
    movhi    r0, #5                   @ 0239DF44 0500a083
    bhi      loc_0239DFAC             @ 0239DF48 1700008a
    mov      r8, #0                   @ 0239DF4C 0080a0e3
    add      r7, r6, #0x18            @ 0239DF50 187086e2
    b        loc_0239DF7C             @ 0239DF54 080000ea

@ ======================================================================
@ sub_0239DF58  [arm]  addr=0x0239DF58 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, sub_0239B2DC, sub_0239DF58, sub_0239E5EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239DF58:
    .arm
    add      r0, r7, r8               @ 0239DF58 080087e0
    bl       wifi_ram_read8           @ 0239DF5C faf6ffeb
    cmp      r0, #0                   @ 0239DF60 000050e3
    beq      loc_0239DF84             @ 0239DF64 0600000a
    bl       sub_0239B2DC             @ 0239DF68 dbf4ffeb
    cmp      r0, #0                   @ 0239DF6C 000050e3
    moveq    r0, #5                   @ 0239DF70 0500a003
    beq      loc_0239DFAC             @ 0239DF74 0c00000a
    add      r8, r8, #1               @ 0239DF78 018088e2
loc_0239DF7C:
    cmp      r8, #0x10                @ 0239DF7C 100058e3
    blo      sub_0239DF58             @ 0239DF80 f4ffff3a
loc_0239DF84:
    cmp      r8, #0                   @ 0239DF84 000058e3
    moveq    r0, #5                   @ 0239DF88 0500a003
    beq      loc_0239DFAC             @ 0239DF8C 0600000a
    str      r6, [r4, #0x18]          @ 0239DF90 186084e5
    str      r5, [r4, #0x1c]          @ 0239DF94 1c5084e5
    mov      r6, #0x80                @ 0239DF98 8060a0e3
    strh     r6, [r4]                 @ 0239DF9C b060c4e1
    strh     r6, [r5, #4]             @ 0239DFA0 b460c5e1
    bl       sub_0239E5EC             @ 0239DFA4 900100eb
    mov      r0, r6                   @ 0239DFA8 0600a0e1
loc_0239DFAC:
    pop      {r4, r5, r6, r7, r8, lr} @ 0239DFAC f041bde8
    bx       lr                       @ 0239DFB0 1eff2fe1
    .word    0x0380FFF4          @ 0239DFB4

@ ======================================================================
@ sub_0239DFB8  [arm]  addr=0x0239DFB8 size=0x238  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239DFB8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0239DFB8 f8432de9
    ldr      r6, [pc, #0x1c0]         @ 0239DFBC c0619fe5
    mov      r7, #0                   @ 0239DFC0 0070a0e3
    ldr      r2, [r6]                 @ 0239DFC4 002096e5
    mov      r5, #0x15                @ 0239DFC8 1550a0e3
    add      r0, r2, #0x400           @ 0239DFCC 010b82e2
    ldrh     r1, [r0, #4]             @ 0239DFD0 b410d0e1
    add      r0, r2, #4               @ 0239DFD4 040082e2
    sub      r1, r1, #0x10            @ 0239DFD8 101041e2
    cmp      r1, #5                   @ 0239DFDC 050051e3
    add      r8, r0, #0x400           @ 0239DFE0 018b80e2
    add      sb, r2, #0x344           @ 0239DFE4 d19f82e2
    mov      r4, r7                   @ 0239DFE8 0740a0e1
    bhi      loc_0239E168             @ 0239DFEC 5d00008a
    add      r0, pc, r1, lsl #1       @ 0239DFF0 81008fe0
    ldrh     r0, [r0, #4]             @ 0239DFF4 b400d0e1
    add      pc, pc, r0               @ 0239DFF8 00f08fe0
    .word    0x00780008          @ 0239DFFC
    .word    0x00FC00FC          @ 0239E000
    .word    0x014C0168          @ 0239E004
    .word    0xE3A00020          @ 0239E008
    .word    0xEB402BFC          @ 0239E00C
    .word    0xE3A00002          @ 0239E010
    .word    0xE1C900BC          @ 0239E014
    .word    0xE598001C          @ 0239E018
    .word    0xE1C040B8          @ 0239E01C
    .word    0xE598001C          @ 0239E020
    .word    0xE1C040B6          @ 0239E024
    .word    0xE1C840B6          @ 0239E028
    .word    0xE1C840B8          @ 0239E02C
    .word    0xE5981018          @ 0239E030
    .word    0xE1D103B8          @ 0239E034
    .word    0xE3500000          @ 0239E038
    .word    0xE1D104BA          @ 0239E03C
    .word    0x1A000009          @ 0239E040
    .word    0xE2801003          @ 0239E044
    .word    0xE1A000C1          @ 0239E048
    .word    0xE0810F20          @ 0239E04C
    .word    0xE1A00140          @ 0239E050
    .word    0xE1C800BC          @ 0239E054
    .word    0xE1D800BC          @ 0239E058
    .word    0xE350000A          @ 0239E05C
    .word    0x33A0000A          @ 0239E060
    .word    0x31C800BC          @ 0239E064
    .word    0xEA000000          @ 0239E068
    .word    0xE1C800BC          @ 0239E06C
    .word    0xE598001C          @ 0239E070
    .word    0xE1C070B4          @ 0239E074
    .word    0xE5981018          @ 0239E078
    .word    0xE1D800B6          @ 0239E07C
    .word    0xE281103A          @ 0239E080
    .word    0xE0810000          @ 0239E084
    .word    0xEBFFF6AF          @ 0239E088
    .word    0xE1B06000          @ 0239E08C
    .word    0x01C850B0          @ 0239E090
    .word    0x03A04001          @ 0239E094
    .word    0x0A000032          @ 0239E098
    .word    0xE1D800B6          @ 0239E09C
    .word    0xE2800001          @ 0239E0A0
    .word    0xE1C800B6          @ 0239E0A4
    .word    0xE1C870BA          @ 0239E0A8
    .word    0xE1A00007          @ 0239E0AC
    .word    0xEB001E4F          @ 0239E0B0
    .word    0xE3500000          @ 0239E0B4
    .word    0x1598001C          @ 0239E0B8
    .word    0x13A0100E          @ 0239E0BC
    .word    0x11C010B4          @ 0239E0C0
    .word    0x11C850B0          @ 0239E0C4
    .word    0x13A04001          @ 0239E0C8
    .word    0x1A000025          @ 0239E0CC
    .word    0xE1D800B0          @ 0239E0D0
    .word    0xE1A01007          @ 0239E0D4
    .word    0xE3500010          @ 0239E0D8
    .word    0xE1A00006          @ 0239E0DC
    .word    0x1A000002          @ 0239E0E0
    .word    0xEBFFF1A1          @ 0239E0E4
    .word    0xEB402ACD          @ 0239E0E8
    .word    0xEA000000          @ 0239E0EC
    .word    0xEBFFF19E          @ 0239E0F0
    .word    0xE3A00012          @ 0239E0F4
    .word    0xE1C800B0          @ 0239E0F8
    .word    0xE3A00013          @ 0239E0FC
    .word    0xE1C800B0          @ 0239E100
    .word    0xE5981018          @ 0239E104
    .word    0xE1D103B8          @ 0239E108
    .word    0xE3500000          @ 0239E10C
    .word    0x1A000009          @ 0239E110
    .word    0xE2810010          @ 0239E114
    .word    0xEB0011CF          @ 0239E118
    .word    0xE3500000          @ 0239E11C
    .word    0x0598001C          @ 0239E120
    .word    0x03A01008          @ 0239E124
    .word    0x01C010B4          @ 0239E128
    .word    0x01C850B0          @ 0239E12C
    .word    0x03A04001          @ 0239E130
    .word    0x0A00000B          @ 0239E134
    .word    0xEB000F18          @ 0239E138
    .word    0xE1D800BC          @ 0239E13C
    .word    0xE59F1040          @ 0239E140
    .word    0xEBFFF5EE          @ 0239E144
    .word    0xEA000006          @ 0239E148
    .word    0xE1C840B0          @ 0239E14C
    .word    0xEB402B84          @ 0239E150
    .word    0xE5960000          @ 0239E154
    .word    0xE2800C03          @ 0239E158
    .word    0xE1D002BE          @ 0239E15C
    .word    0xE1C900BC          @ 0239E160
    .word    0xEB0001C9          @ 0239E164
loc_0239E168:
    cmp      r4, #0                   @ 0239E168 000054e3
    beq      loc_0239E17C             @ 0239E16C 0200000a
    mov      r0, #2                   @ 0239E170 0200a0e3
    mov      r1, #0                   @ 0239E174 0010a0e3
    bl       #0x33a83f4               @ 0239E178 9d2840eb
loc_0239E17C:
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 0239E17C f843bde8
    bx       lr                       @ 0239E180 1eff2fe1
    .word    0x0380FFF4          @ 0239E184
    .word    0x027EE2BC          @ 0239E188
    .word    0xE59F0054          @ 0239E18C
    .word    0xE5900000          @ 0239E190
    .word    0xE2800004          @ 0239E194
    .word    0xE2802B01          @ 0239E198
    .word    0xE1D210BA          @ 0239E19C
    .word    0xE1D200BC          @ 0239E1A0
    .word    0xE0810000          @ 0239E1A4
    .word    0xE1C200BA          @ 0239E1A8
    .word    0xE5920018          @ 0239E1AC
    .word    0xE1D210BA          @ 0239E1B0
    .word    0xE1D004BA          @ 0239E1B4
    .word    0xE1510000          @ 0239E1B8
    .word    0x3A000005          @ 0239E1BC
    .word    0xE1D200B6          @ 0239E1C0
    .word    0xE3500010          @ 0239E1C4
    .word    0x33A00011          @ 0239E1C8
    .word    0x31C200B0          @ 0239E1CC
    .word    0x23A00015          @ 0239E1D0
    .word    0x21C200B0          @ 0239E1D4
    .word    0xE59FC00C          @ 0239E1D8
    .word    0xE3A00002          @ 0239E1DC
    .word    0xE3A01000          @ 0239E1E0
    .word    0xE12FFF1C          @ 0239E1E4
    .word    0x0380FFF4          @ 0239E1E8
    .word    0x037F8524          @ 0239E1EC

@ ======================================================================
@ sub_0239E1F0  [arm]  addr=0x0239E1F0 size=0xDC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239B904, sub_0239E890
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239E1F0:
    .arm
    push     {r4, lr}                 @ 0239E1F0 10402de9
    ldr      r0, [pc, #0x8c]          @ 0239E1F4 8c009fe5
    ldr      r2, [r0]                 @ 0239E1F8 002090e5
    add      r0, r2, #0x400           @ 0239E1FC 010b82e2
    ldrh     r1, [r0, #4]             @ 0239E200 b410d0e1
    add      r0, r2, #4               @ 0239E204 040082e2
    cmp      r1, #0x20                @ 0239E208 200051e3
    add      r4, r0, #0x400           @ 0239E20C 014b80e2
    beq      loc_0239E220             @ 0239E210 0200000a
    cmp      r1, #0x25                @ 0239E214 250051e3
    beq      loc_0239E24C             @ 0239E218 0b00000a
    b        loc_0239E280             @ 0239E21C 170000ea
loc_0239E220:
    bl       #0x33a8c24               @ 0239E220 7f2a40eb
    mov      r0, #0                   @ 0239E224 0000a0e3
    strh     r0, [r4, #4]             @ 0239E228 b400c4e1
    strh     r0, [r4, #6]             @ 0239E22C b600c4e1
    mov      r0, #0x21                @ 0239E230 2100a0e3
    strh     r0, [r4]                 @ 0239E234 b000c4e1
    ldr      r0, [r4, #0x18]          @ 0239E238 180094e5
    ldr      r1, [pc, #0x48]          @ 0239E23C 48109fe5
    ldrh     r0, [r0, #0x10]          @ 0239E240 b001d0e1
    bl       sub_0239B904             @ 0239E244 aef5ffeb
    b        loc_0239E280             @ 0239E248 0c0000ea
loc_0239E24C:
    ldrh     r1, [r4, #4]             @ 0239E24C b410d4e1
    ldr      r0, [r4, #0x1c]          @ 0239E250 1c0094e5
    strh     r1, [r0, #4]             @ 0239E254 b410c0e1
    ldrh     r1, [r4, #6]             @ 0239E258 b610d4e1
    ldr      r0, [r4, #0x1c]          @ 0239E25C 1c0094e5
    strh     r1, [r0, #6]             @ 0239E260 b610c0e1
    ldrh     r0, [r4, #4]             @ 0239E264 b400d4e1
    cmp      r0, #0                   @ 0239E268 000050e3
    beq      loc_0239E274             @ 0239E26C 0000000a
    bl       #0x33a8f68               @ 0239E270 3c2b40eb
loc_0239E274:
    mov      r0, #0                   @ 0239E274 0000a0e3
    strh     r0, [r4]                 @ 0239E278 b000c4e1
    bl       sub_0239E890             @ 0239E27C 830100eb
loc_0239E280:
    pop      {r4, lr}                 @ 0239E280 1040bde8
    bx       lr                       @ 0239E284 1eff2fe1
    .word    0x0380FFF4          @ 0239E288
    .word    0x027EE3C0          @ 0239E28C
    .word    0xE59F002C          @ 0239E290
    .word    0xE59FC02C          @ 0239E294
    .word    0xE5902000          @ 0239E298
    .word    0xE3A01007          @ 0239E29C
    .word    0xE2820004          @ 0239E2A0
    .word    0xE2800B01          @ 0239E2A4
    .word    0xE1C010B4          @ 0239E2A8
    .word    0xE3A03025          @ 0239E2AC
    .word    0xE2822B01          @ 0239E2B0
    .word    0xE3A00002          @ 0239E2B4
    .word    0xE3A01001          @ 0239E2B8
    .word    0xE1C230B4          @ 0239E2BC
    .word    0xE12FFF1C          @ 0239E2C0
    .word    0x0380FFF4          @ 0239E2C4
    .word    0x037F8524          @ 0239E2C8

@ ======================================================================
@ sub_0239E2CC  [arm]  addr=0x0239E2CC size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023A2AF0, wifi_hw_023A1DA0, sub_0239B904, wifi_hw_023A1A08, wifi_hw_023A19A4, wifi_hw_023A1D14, sub_0239E890
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239E2CC:
    .arm
    push     {r4, r5, r6, lr}         @ 0239E2CC 70402de9
    ldr      r0, [pc, #0xd4]          @ 0239E2D0 d4009fe5
    ldr      r2, [r0]                 @ 0239E2D4 002090e5
    add      r0, r2, #0x400           @ 0239E2D8 010b82e2
    ldrh     r1, [r0, #4]             @ 0239E2DC b410d0e1
    add      r0, r2, #4               @ 0239E2E0 040082e2
    cmp      r1, #0x30                @ 0239E2E4 300051e3
    add      r4, r0, #0x400           @ 0239E2E8 014b80e2
    beq      loc_0239E2FC             @ 0239E2EC 0200000a
    cmp      r1, #0x35                @ 0239E2F0 350051e3
    beq      loc_0239E378             @ 0239E2F4 1f00000a
    b        loc_0239E3A4             @ 0239E2F8 290000ea
loc_0239E2FC:
    ldr      r0, [r4, #0x18]          @ 0239E2FC 180094e5
    mov      r5, #0                   @ 0239E300 0050a0e3
    mov      r1, r5                   @ 0239E304 0510a0e1
    mov      r2, r5                   @ 0239E308 0520a0e1
    add      r0, r0, #0x10            @ 0239E30C 100080e2
    bl       sub_023A2AF0             @ 0239E310 f61100eb
    cmp      r0, #0                   @ 0239E314 000050e3
    bne      loc_0239E340             @ 0239E318 0800001a
    ldr      r1, [r4, #0x1c]          @ 0239E31C 1c1094e5
    mov      r2, #8                   @ 0239E320 0820a0e3
    mov      r0, #2                   @ 0239E324 0200a0e3
    strh     r2, [r1, #4]             @ 0239E328 b420c1e1
    mov      r2, #0x35                @ 0239E32C 3520a0e3
    mov      r1, r0                   @ 0239E330 0010a0e1
    strh     r2, [r4]                 @ 0239E334 b020c4e1
    bl       #0x33a83f4               @ 0239E338 2d2840eb
    b        loc_0239E3A4             @ 0239E33C 180000ea
loc_0239E340:
    ldr      r1, [r4, #0x18]          @ 0239E340 181094e5
    mov      r2, #1                   @ 0239E344 0120a0e3
    ldrh     r3, [r1, #0x16]          @ 0239E348 b631d1e1
    mov      r1, #0x31                @ 0239E34C 3110a0e3
    strh     r3, [r0, #0x2c]          @ 0239E350 bc32c0e1
    strh     r2, [r0, #0x2e]          @ 0239E354 be22c0e1
    strh     r5, [r0, #0x30]          @ 0239E358 b053c0e1
    strh     r1, [r4]                 @ 0239E35C b010c4e1
    bl       wifi_hw_023A1DA0         @ 0239E360 8e0e00eb
    ldr      r0, [r4, #0x18]          @ 0239E364 180094e5
    ldr      r1, [pc, #0x40]          @ 0239E368 40109fe5
    ldrh     r0, [r0, #0x18]          @ 0239E36C b801d0e1
    bl       sub_0239B904             @ 0239E370 63f5ffeb
    b        loc_0239E3A4             @ 0239E374 0a0000ea
loc_0239E378:
    mov      r6, #1                   @ 0239E378 0160a0e3
    mov      r0, r6                   @ 0239E37C 0600a0e1
    bl       wifi_hw_023A1A08         @ 0239E380 a00d00eb
    mov      r0, r6                   @ 0239E384 0600a0e1
    bl       wifi_hw_023A19A4         @ 0239E388 850d00eb
    mov      r5, #0                   @ 0239E38C 0050a0e3
    mov      r0, r6                   @ 0239E390 0600a0e1
    mov      r1, r5                   @ 0239E394 0510a0e1
    bl       wifi_hw_023A1D14         @ 0239E398 5d0e00eb
    strh     r5, [r4]                 @ 0239E39C b050c4e1
    bl       sub_0239E890             @ 0239E3A0 3a0100eb
loc_0239E3A4:
    pop      {r4, r5, r6, lr}         @ 0239E3A4 7040bde8
    bx       lr                       @ 0239E3A8 1eff2fe1
    .word    0x0380FFF4          @ 0239E3AC
    .word    0x027EE4E4          @ 0239E3B0

@ ======================================================================
@ sub_0239E3B4  [arm]  addr=0x0239E3B4 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239E3B4:
    .arm
    push     {r3, lr}                 @ 0239E3B4 08402de9
    ldr      r1, [pc, #0x30]          @ 0239E3B8 30109fe5
    mov      r0, #2                   @ 0239E3BC 0200a0e3
    ldr      ip, [r1]                 @ 0239E3C0 00c091e5
    mov      r3, #7                   @ 0239E3C4 0730a0e3
    add      r1, ip, #4               @ 0239E3C8 04108ce2
    ldr      r2, [r1, #0x41c]         @ 0239E3CC 1c2491e5
    mov      r1, r0                   @ 0239E3D0 0010a0e1
    strh     r3, [r2, #4]             @ 0239E3D4 b430c2e1
    add      r2, ip, #0x400           @ 0239E3D8 012b8ce2
    mov      r3, #0x35                @ 0239E3DC 3530a0e3
    strh     r3, [r2, #4]             @ 0239E3E0 b430c2e1
    bl       #0x33a83f4               @ 0239E3E4 022840eb
    pop      {r3, lr}                 @ 0239E3E8 0840bde8
    bx       lr                       @ 0239E3EC 1eff2fe1
    .word    0x0380FFF4          @ 0239E3F0

@ ======================================================================
@ sub_0239E3F4  [arm]  addr=0x0239E3F4 size=0x100  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023A2424, wifi_hw_023A1DA0, sub_0239B904, wifi_hw_023A1A08, wifi_hw_023A19A4, wifi_hw_023A1D14, sub_0239E890
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239E3F4:
    .arm
    push     {r4, r5, r6, lr}         @ 0239E3F4 70402de9
    ldr      r0, [pc, #0xb0]          @ 0239E3F8 b0009fe5
    ldr      r2, [r0]                 @ 0239E3FC 002090e5
    add      r0, r2, #0x400           @ 0239E400 010b82e2
    ldrh     r1, [r0, #4]             @ 0239E404 b410d0e1
    add      r0, r2, #4               @ 0239E408 040082e2
    cmp      r1, #0x50                @ 0239E40C 500051e3
    add      r4, r0, #0x400           @ 0239E410 014b80e2
    beq      loc_0239E424             @ 0239E414 0200000a
    cmp      r1, #0x53                @ 0239E418 530051e3
    beq      loc_0239E47C             @ 0239E41C 1600000a
    b        loc_0239E4A8             @ 0239E420 200000ea
loc_0239E424:
    ldr      r0, [r4, #0x18]          @ 0239E424 180094e5
    add      r0, r0, #0x10            @ 0239E428 100080e2
    bl       sub_023A2424             @ 0239E42C fc0f00eb
    cmp      r0, #0                   @ 0239E430 000050e3
    bne      loc_0239E45C             @ 0239E434 0800001a
    ldr      r0, [r4, #0x1c]          @ 0239E438 1c0094e5
    mov      r1, #8                   @ 0239E43C 0810a0e3
    strh     r1, [r0, #4]             @ 0239E440 b410c0e1
    mov      r2, #0x53                @ 0239E444 5320a0e3
    mov      r0, #2                   @ 0239E448 0200a0e3
    mov      r1, #3                   @ 0239E44C 0310a0e3
    strh     r2, [r4]                 @ 0239E450 b020c4e1
    bl       #0x33a83f4               @ 0239E454 e62740eb
    b        loc_0239E4A8             @ 0239E458 120000ea
loc_0239E45C:
    mov      r1, #0x51                @ 0239E45C 5110a0e3
    strh     r1, [r4]                 @ 0239E460 b010c4e1
    bl       wifi_hw_023A1DA0         @ 0239E464 4d0e00eb
    ldr      r0, [r4, #0x18]          @ 0239E468 180094e5
    ldr      r1, [pc, #0x40]          @ 0239E46C 40109fe5
    ldrh     r0, [r0, #0x18]          @ 0239E470 b801d0e1
    bl       sub_0239B904             @ 0239E474 22f5ffeb
    b        loc_0239E4A8             @ 0239E478 0a0000ea
loc_0239E47C:
    mov      r6, #1                   @ 0239E47C 0160a0e3
    mov      r0, r6                   @ 0239E480 0600a0e1
    bl       wifi_hw_023A1A08         @ 0239E484 5f0d00eb
    mov      r0, r6                   @ 0239E488 0600a0e1
    bl       wifi_hw_023A19A4         @ 0239E48C 440d00eb
    mov      r5, #0                   @ 0239E490 0050a0e3
    mov      r0, r6                   @ 0239E494 0600a0e1
    mov      r1, r5                   @ 0239E498 0510a0e1
    bl       wifi_hw_023A1D14         @ 0239E49C 1c0e00eb
    strh     r5, [r4]                 @ 0239E4A0 b050c4e1
    bl       sub_0239E890             @ 0239E4A4 f90000eb
loc_0239E4A8:
    pop      {r4, r5, r6, lr}         @ 0239E4A8 7040bde8
    bx       lr                       @ 0239E4AC 1eff2fe1
    .word    0x0380FFF4          @ 0239E4B0
    .word    0x027EE5E8          @ 0239E4B4
    .word    0xE59F002C          @ 0239E4B8
    .word    0xE59FC02C          @ 0239E4BC
    .word    0xE5902000          @ 0239E4C0
    .word    0xE3A01007          @ 0239E4C4
    .word    0xE2820004          @ 0239E4C8
    .word    0xE590041C          @ 0239E4CC
    .word    0xE3A03053          @ 0239E4D0
    .word    0xE1C010B4          @ 0239E4D4
    .word    0xE2822B01          @ 0239E4D8
    .word    0xE3A00002          @ 0239E4DC
    .word    0xE3A01003          @ 0239E4E0
    .word    0xE1C230B4          @ 0239E4E4
    .word    0xE12FFF1C          @ 0239E4E8
    .word    0x0380FFF4          @ 0239E4EC
    .word    0x037F8524          @ 0239E4F0

@ ======================================================================
@ sub_0239E4F4  [arm]  addr=0x0239E4F4 size=0xF8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023A24CC, wifi_hw_023A1DA0, sub_0239B904, wifi_hw_023A19A4, wifi_hw_023A1D14, sub_0239E890
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239E4F4:
    .arm
    push     {r4, r5, r6, lr}         @ 0239E4F4 70402de9
    ldr      r0, [pc, #0xa8]          @ 0239E4F8 a8009fe5
    ldr      r2, [r0]                 @ 0239E4FC 002090e5
    add      r0, r2, #0x400           @ 0239E500 010b82e2
    ldrh     r1, [r0, #4]             @ 0239E504 b410d0e1
    add      r0, r2, #4               @ 0239E508 040082e2
    cmp      r1, #0x60                @ 0239E50C 600051e3
    add      r4, r0, #0x400           @ 0239E510 014b80e2
    beq      loc_0239E524             @ 0239E514 0200000a
    cmp      r1, #0x63                @ 0239E518 630051e3
    beq      loc_0239E57C             @ 0239E51C 1600000a
    b        loc_0239E5A0             @ 0239E520 1e0000ea
loc_0239E524:
    ldr      r0, [r4, #0x18]          @ 0239E524 180094e5
    add      r0, r0, #0x10            @ 0239E528 100080e2
    bl       sub_023A24CC             @ 0239E52C e60f00eb
    cmp      r0, #0                   @ 0239E530 000050e3
    bne      loc_0239E55C             @ 0239E534 0800001a
    ldr      r0, [r4, #0x1c]          @ 0239E538 1c0094e5
    mov      r1, #8                   @ 0239E53C 0810a0e3
    strh     r1, [r0, #4]             @ 0239E540 b410c0e1
    mov      r2, #0x63                @ 0239E544 6320a0e3
    mov      r0, #2                   @ 0239E548 0200a0e3
    mov      r1, #4                   @ 0239E54C 0410a0e3
    strh     r2, [r4]                 @ 0239E550 b020c4e1
    bl       #0x33a83f4               @ 0239E554 a62740eb
    b        loc_0239E5A0             @ 0239E558 100000ea
loc_0239E55C:
    mov      r1, #0x61                @ 0239E55C 6110a0e3
    strh     r1, [r4]                 @ 0239E560 b010c4e1
    bl       wifi_hw_023A1DA0         @ 0239E564 0d0e00eb
    ldr      r0, [r4, #0x18]          @ 0239E568 180094e5
    ldr      r1, [pc, #0x38]          @ 0239E56C 38109fe5
    ldrh     r0, [r0, #0x18]          @ 0239E570 b801d0e1
    bl       sub_0239B904             @ 0239E574 e2f4ffeb
    b        loc_0239E5A0             @ 0239E578 080000ea
loc_0239E57C:
    mov      r6, #1                   @ 0239E57C 0160a0e3
    mov      r0, r6                   @ 0239E580 0600a0e1
    bl       wifi_hw_023A19A4         @ 0239E584 060d00eb
    mov      r5, #0                   @ 0239E588 0050a0e3
    mov      r0, r6                   @ 0239E58C 0600a0e1
    mov      r1, r5                   @ 0239E590 0510a0e1
    bl       wifi_hw_023A1D14         @ 0239E594 de0d00eb
    strh     r5, [r4]                 @ 0239E598 b050c4e1
    bl       sub_0239E890             @ 0239E59C bb0000eb
loc_0239E5A0:
    pop      {r4, r5, r6, lr}         @ 0239E5A0 7040bde8
    bx       lr                       @ 0239E5A4 1eff2fe1
    .word    0x0380FFF4          @ 0239E5A8
    .word    0x027EE6E0          @ 0239E5AC
    .word    0xE59F002C          @ 0239E5B0
    .word    0xE59FC02C          @ 0239E5B4
    .word    0xE5902000          @ 0239E5B8
    .word    0xE3A01007          @ 0239E5BC
    .word    0xE2820004          @ 0239E5C0
    .word    0xE590041C          @ 0239E5C4
    .word    0xE3A03063          @ 0239E5C8
    .word    0xE1C010B4          @ 0239E5CC
    .word    0xE2822B01          @ 0239E5D0
    .word    0xE3A00002          @ 0239E5D4
    .word    0xE3A01004          @ 0239E5D8
    .word    0xE1C230B4          @ 0239E5DC
    .word    0xE12FFF1C          @ 0239E5E0
    .word    0x0380FFF4          @ 0239E5E4
    .word    0x037F8524          @ 0239E5E8

@ ======================================================================
@ sub_0239E5EC  [arm]  addr=0x0239E5EC size=0x2A4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239E5EC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239E5EC f8402de9
    ldr      r5, [pc, #0x23c]         @ 0239E5F0 3c529fe5
    mov      r4, #0                   @ 0239E5F4 0040a0e3
    ldr      r2, [r5]                 @ 0239E5F8 002095e5
    add      r0, r2, #0x400           @ 0239E5FC 010b82e2
    ldrh     r1, [r0, #4]             @ 0239E600 b410d0e1
    add      r0, r2, #4               @ 0239E604 040082e2
    sub      r1, r1, #0x80            @ 0239E608 801041e2
    cmp      r1, #4                   @ 0239E60C 040051e3
    add      r6, r2, #0x344           @ 0239E610 d16f82e2
    add      r7, r0, #0x400           @ 0239E614 017b80e2
    bhi      loc_0239E814             @ 0239E618 7d00008a
    add      r0, pc, r1, lsl #1       @ 0239E61C 81008fe0
    ldrh     r0, [r0, #4]             @ 0239E620 b400d0e1
    add      pc, pc, r0               @ 0239E624 00f08fe0
    .word    0x00400008          @ 0239E628
    .word    0x011800F0          @ 0239E62C
    .word    0x017E0180          @ 0239E630
    .word    0xE1C741B4          @ 0239E634
    .word    0xE3A00013          @ 0239E638
    .word    0xEBFFF36E          @ 0239E63C
    .word    0xE1C700BE          @ 0239E640
    .word    0xE3A00035          @ 0239E644
    .word    0xEBFFF36B          @ 0239E648
    .word    0xE1C701B0          @ 0239E64C
    .word    0xE5971018          @ 0239E650
    .word    0xE1D101B2          @ 0239E654
    .word    0xE1D111B4          @ 0239E658
    .word    0xEBFFEEC9          @ 0239E65C
    .word    0xE3A00004          @ 0239E660
    .word    0xE1C600BC          @ 0239E664
    .word    0xE1C741B6          @ 0239E668
    .word    0xE5874004          @ 0239E66C
    .word    0xE5874008          @ 0239E670
    .word    0xE5971018          @ 0239E674
    .word    0xE1D701B4          @ 0239E678
    .word    0xE2811018          @ 0239E67C
    .word    0xE0810000          @ 0239E680
    .word    0xEBFFF530          @ 0239E684
    .word    0xE1B05000          @ 0239E688
    .word    0x0A000002          @ 0239E68C
    .word    0xE1D701B4          @ 0239E690
    .word    0xE3500010          @ 0239E694
    .word    0x3A000002          @ 0239E698
    .word    0xE3A00084          @ 0239E69C
    .word    0xE1C700B0          @ 0239E6A0
    .word    0xEA00005A          @ 0239E6A4
    .word    0xE1A00004          @ 0239E6A8
    .word    0xEB001CD0          @ 0239E6AC
    .word    0xE3500000          @ 0239E6B0
    .word    0x13A0000E          @ 0239E6B4
    .word    0x11C701B6          @ 0239E6B8
    .word    0x13A00084          @ 0239E6BC
    .word    0x11C700B0          @ 0239E6C0
    .word    0x1A000052          @ 0239E6C4
    .word    0xE1D700B0          @ 0239E6C8
    .word    0xE1A01004          @ 0239E6CC
    .word    0xE3500080          @ 0239E6D0
    .word    0xE1A00805          @ 0239E6D4
    .word    0xE1A00820          @ 0239E6D8
    .word    0x1A000007          @ 0239E6DC
    .word    0xEBFFF022          @ 0239E6E0
    .word    0xEB40294E          @ 0239E6E4
    .word    0xE59F1148          @ 0239E6E8
    .word    0xE3A00902          @ 0239E6EC
    .word    0xE1D110B0          @ 0239E6F0
    .word    0xE1C710BC          @ 0239E6F4
    .word    0xEBFFF10E          @ 0239E6F8
    .word    0xEA000000          @ 0239E6FC
    .word    0xEBFFF01A          @ 0239E700
    .word    0xE3A00082          @ 0239E704
    .word    0xE1C700B0          @ 0239E708
    .word    0xE5970018          @ 0239E70C
    .word    0xE59F1124          @ 0239E710
    .word    0xE1D001B6          @ 0239E714
    .word    0xEBFFF479          @ 0239E718
    .word    0xE5971004          @ 0239E71C
    .word    0xE59F0118          @ 0239E720
    .word    0xE2811001          @ 0239E724
    .word    0xE5871004          @ 0239E728
    .word    0xE1D000B0          @ 0239E72C
    .word    0xE3100001          @ 0239E730
    .word    0x15970008          @ 0239E734
    .word    0x12800064          @ 0239E738
    .word    0x15870008          @ 0239E73C
    .word    0xEA000033          @ 0239E740
    .word    0xE5971018          @ 0239E744
    .word    0xE1D701B4          @ 0239E748
    .word    0xE2811018          @ 0239E74C
    .word    0xE0810000          @ 0239E750
    .word    0xEBFFF4FC          @ 0239E754
    .word    0xE5971004          @ 0239E758
    .word    0xE1A04000          @ 0239E75C
    .word    0xE3510000          @ 0239E760
    .word    0x15970008          @ 0239E764
    .word    0xE3A02000          @ 0239E768
    .word    0x13500000          @ 0239E76C
    .word    0x0A000003          @ 0239E770
    .word    0xEB4033AF          @ 0239E774
    .word    0xE2802001          @ 0239E778
    .word    0xE3520064          @ 0239E77C
    .word    0x83A02064          @ 0239E780
    .word    0xE597101C          @ 0239E784
    .word    0xE1D701B4          @ 0239E788
    .word    0xE1842402          @ 0239E78C
    .word    0xE0810080          @ 0239E790
    .word    0xE1C020B8          @ 0239E794
    .word    0xE1D711B4          @ 0239E798
    .word    0xE3A00081          @ 0239E79C
    .word    0xE2811001          @ 0239E7A0
    .word    0xE1C711B4          @ 0239E7A4
    .word    0xEAFFFFBC          @ 0239E7A8
    .word    0xEB4029ED          @ 0239E7AC
    .word    0xE5951000          @ 0239E7B0
    .word    0xE3A00013          @ 0239E7B4
    .word    0xE2811C03          @ 0239E7B8
    .word    0xE1D112BE          @ 0239E7BC
    .word    0xE1C610BC          @ 0239E7C0
    .word    0xE1D710BE          @ 0239E7C4
    .word    0xEBFFF314          @ 0239E7C8
    .word    0xE1D711B0          @ 0239E7CC
    .word    0xE3A00035          @ 0239E7D0
    .word    0xEBFFF311          @ 0239E7D4
    .word    0xE1D700BC          @ 0239E7D8
    .word    0xEBFFF0D5          @ 0239E7DC
    .word    0xE1D711B6          @ 0239E7E0
    .word    0xE597001C          @ 0239E7E4
    .word    0xE1C010B4          @ 0239E7E8
    .word    0xE1C740B0          @ 0239E7EC
    .word    0xE1D711B4          @ 0239E7F0
    .word    0xEA000003          @ 0239E7F4
    .word    0xE597001C          @ 0239E7F8
    .word    0xE0800081          @ 0239E7FC
    .word    0xE1C040B8          @ 0239E800
    .word    0xE2811001          @ 0239E804
    .word    0xE3510010          @ 0239E808
    .word    0x3AFFFFF9          @ 0239E80C
    .word    0xEB00001E          @ 0239E810
loc_0239E814:
    ldrh     r0, [r7]                 @ 0239E814 b000d7e1
    cmp      r0, #0                   @ 0239E818 000050e3
    beq      loc_0239E82C             @ 0239E81C 0200000a
    mov      r0, #2                   @ 0239E820 0200a0e3
    mov      r1, #5                   @ 0239E824 0510a0e3
    bl       #0x33a83f4               @ 0239E828 f12640eb
loc_0239E82C:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239E82C f840bde8
    bx       lr                       @ 0239E830 1eff2fe1
    .word    0x0380FFF4          @ 0239E834
    .word    0x04808040          @ 0239E838 | HW: WiFi hardware
    .word    0x027EE974          @ 0239E83C
    .word    0x0480819C          @ 0239E840 | HW: WiFi hardware
    .word    0xE59F001C          @ 0239E844
    .word    0xE59FC01C          @ 0239E848
    .word    0xE5901000          @ 0239E84C
    .word    0xE3A03083          @ 0239E850
    .word    0xE2812B01          @ 0239E854
    .word    0xE3A00002          @ 0239E858
    .word    0xE3A01005          @ 0239E85C
    .word    0xE1C230B4          @ 0239E860
    .word    0xE12FFF1C          @ 0239E864
    .word    0x0380FFF4          @ 0239E868
    .word    0x037F8524          @ 0239E86C
    .word    0xE59F0010          @ 0239E870
    .word    0xE59FC010          @ 0239E874
    .word    0xE5900000          @ 0239E878
    .word    0xE28000C6          @ 0239E87C
    .word    0xE2800C03          @ 0239E880
    .word    0xE12FFF1C          @ 0239E884
    .word    0x0380FFF4          @ 0239E888
    .word    0x027EED68          @ 0239E88C

@ ======================================================================
@ sub_0239E890  [arm]  addr=0x0239E890 size=0x5C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 7 known site(s)
@ ======================================================================
sub_0239E890:
    .arm
    push     {r4, lr}                 @ 0239E890 10402de9
    ldr      r0, [pc, #0x48]          @ 0239E894 48009fe5
    ldr      r1, [pc, #0x48]          @ 0239E898 48109fe5
    ldr      r3, [r0]                 @ 0239E89C 003090e5
    add      r0, r3, #0x24            @ 0239E8A0 240083e2
    add      r2, r0, #0x400           @ 0239E8A4 012b80e2
    ldrh     r0, [r2, #4]             @ 0239E8A8 b400d2e1
    add      r4, r3, #0x17c           @ 0239E8AC 5f4f83e2
    and      r0, r0, r1               @ 0239E8B0 010000e0
    strh     r0, [r2, #4]             @ 0239E8B4 b400c2e1
    ldr      r1, [r3, #0x424]         @ 0239E8B8 241493e5
    add      r0, r4, #0x84            @ 0239E8BC 840084e2
    bl       #0x33a8ba0               @ 0239E8C0 b62840eb
    ldrh     r0, [r4, #0x8c]          @ 0239E8C4 bc08d4e1
    cmp      r0, #0                   @ 0239E8C8 000050e3
    beq      loc_0239E8DC             @ 0239E8CC 0200000a
    mov      r0, #2                   @ 0239E8D0 0200a0e3
    mov      r1, #0xb                 @ 0239E8D4 0b10a0e3
    bl       #0x33a83f4               @ 0239E8D8 c52640eb
loc_0239E8DC:
    pop      {r4, lr}                 @ 0239E8DC 1040bde8
    bx       lr                       @ 0239E8E0 1eff2fe1
    .word    0x0380FFF4          @ 0239E8E4
    .word    0x0000FFFE          @ 0239E8E8

@ ======================================================================
@ sub_0239E8EC  [arm]  addr=0x0239E8EC size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, sub_0239AF1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239E8EC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239E8EC f8402de9
    ldr      r5, [pc, #0x68]          @ 0239E8F0 68509fe5
    mov      r6, r1                   @ 0239E8F4 0160a0e1
    ldr      r1, [r5]                 @ 0239E8F8 001095e5
    mov      r7, r0                   @ 0239E8FC 0070a0e1
    add      r0, r1, #0x188           @ 0239E900 620f81e2
    mov      r1, #0x18                @ 0239E904 1810a0e3
    bl       #0x33a86c8               @ 0239E908 6e2740eb
    movs     r4, r0                   @ 0239E90C 0040b0e1
    bne      loc_0239E924             @ 0239E910 0300001a
    mov      r0, #1                   @ 0239E914 0100a0e3
    bl       sub_0239BE6C             @ 0239E918 53f5ffeb
    mov      r0, #0                   @ 0239E91C 0000a0e3
    b        loc_0239E958             @ 0239E920 0c0000ea
loc_0239E924:
    mov      r0, #0x84                @ 0239E924 8400a0e3
    strh     r0, [r4, #0xc]           @ 0239E928 bc00c4e1
    mov      r0, #4                   @ 0239E92C 0400a0e3
    strh     r0, [r4, #0xe]           @ 0239E930 be00c4e1
    mov      r1, r7                   @ 0239E934 0710a0e1
    add      r0, r4, #0x10            @ 0239E938 100084e2
    bl       sub_0239AF1C             @ 0239E93C 76f1ffeb
    strh     r6, [r4, #0x16]          @ 0239E940 b661c4e1
    ldr      r0, [r5]                 @ 0239E944 000095e5
    mov      r1, r4                   @ 0239E948 0410a0e1
    add      r0, r0, #0x188           @ 0239E94C 620f80e2
    bl       #0x33a8ba0               @ 0239E950 922840eb
    mov      r0, #1                   @ 0239E954 0100a0e3
loc_0239E958:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239E958 f840bde8
    bx       lr                       @ 0239E95C 1eff2fe1
    .word    0x0380FFF4          @ 0239E960

@ ======================================================================
@ sub_0239E964  [arm]  addr=0x0239E964 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, sub_0239AF1C
@   - Called from 4 known site(s)
@ ======================================================================
sub_0239E964:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239E964 f8402de9
    ldr      r5, [pc, #0x68]          @ 0239E968 68509fe5
    mov      r6, r1                   @ 0239E96C 0160a0e1
    ldr      r1, [r5]                 @ 0239E970 001095e5
    mov      r7, r0                   @ 0239E974 0070a0e1
    add      r0, r1, #0x188           @ 0239E978 620f81e2
    mov      r1, #0x18                @ 0239E97C 1810a0e3
    bl       #0x33a86c8               @ 0239E980 502740eb
    movs     r4, r0                   @ 0239E984 0040b0e1
    bne      loc_0239E99C             @ 0239E988 0300001a
    mov      r0, #1                   @ 0239E98C 0100a0e3
    bl       sub_0239BE6C             @ 0239E990 35f5ffeb
    mov      r0, #0                   @ 0239E994 0000a0e3
    b        loc_0239E9D0             @ 0239E998 0c0000ea
loc_0239E99C:
    mov      r0, #0x85                @ 0239E99C 8500a0e3
    strh     r0, [r4, #0xc]           @ 0239E9A0 bc00c4e1
    mov      r0, #4                   @ 0239E9A4 0400a0e3
    strh     r0, [r4, #0xe]           @ 0239E9A8 be00c4e1
    mov      r1, r7                   @ 0239E9AC 0710a0e1
    add      r0, r4, #0x10            @ 0239E9B0 100084e2
    bl       sub_0239AF1C             @ 0239E9B4 58f1ffeb
    strh     r6, [r4, #0x16]          @ 0239E9B8 b661c4e1
    ldr      r0, [r5]                 @ 0239E9BC 000095e5
    mov      r1, r4                   @ 0239E9C0 0410a0e1
    add      r0, r0, #0x188           @ 0239E9C4 620f80e2
    bl       #0x33a8ba0               @ 0239E9C8 742840eb
    mov      r0, #1                   @ 0239E9CC 0100a0e3
loc_0239E9D0:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239E9D0 f840bde8
    bx       lr                       @ 0239E9D4 1eff2fe1
    .word    0x0380FFF4          @ 0239E9D8

@ ======================================================================
@ sub_0239E9DC  [arm]  addr=0x0239E9DC size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, sub_0239AF1C, wifi_ram_read8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239E9DC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0239E9DC f0412de9
    ldr      r3, [pc, #0xe4]          @ 0239E9E0 e4309fe5
    mov      r5, r1                   @ 0239E9E4 0150a0e1
    ldr      r1, [r3]                 @ 0239E9E8 001093e5
    mov      r7, r0                   @ 0239E9EC 0070a0e1
    add      r0, r1, #0x188           @ 0239E9F0 620f81e2
    mov      r1, #0x3a                @ 0239E9F4 3a10a0e3
    mov      r6, r2                   @ 0239E9F8 0260a0e1
    mov      r8, #0                   @ 0239E9FC 0080a0e3
    bl       #0x33a86c8               @ 0239EA00 302740eb
    movs     r4, r0                   @ 0239EA04 0040b0e1
    bne      loc_0239EA1C             @ 0239EA08 0300001a
    mov      r0, #1                   @ 0239EA0C 0100a0e3
    bl       sub_0239BE6C             @ 0239EA10 15f5ffeb
    mov      r0, r8                   @ 0239EA14 0800a0e1
    b        loc_0239EAC4             @ 0239EA18 290000ea
loc_0239EA1C:
    mov      r0, #0x86                @ 0239EA1C 8600a0e3
    strh     r0, [r4, #0xc]           @ 0239EA20 bc00c4e1
    mov      r2, #0x15                @ 0239EA24 1520a0e3
    mov      r1, r7                   @ 0239EA28 0710a0e1
    add      r0, r4, #0x10            @ 0239EA2C 100084e2
    strh     r2, [r4, #0xe]           @ 0239EA30 be20c4e1
    bl       sub_0239AF1C             @ 0239EA34 38f1ffeb
    ldr      r1, [pc, #0x90]          @ 0239EA38 90109fe5
    add      r0, r6, #1               @ 0239EA3C 010086e2
    and      r1, r5, r1               @ 0239EA40 011005e0
    strh     r1, [r4, #0x16]          @ 0239EA44 b611c4e1
    bl       wifi_ram_read8           @ 0239EA48 3ff4ffeb
    add      r7, r6, #2               @ 0239EA4C 027086e2
    strh     r0, [r4, #0x18]          @ 0239EA50 b801c4e1
    mov      r5, r8                   @ 0239EA54 0850a0e1
    add      r6, r4, #0x1a            @ 0239EA58 1a6084e2
    b        loc_0239EA80             @ 0239EA5C 070000ea

@ ======================================================================
@ sub_0239EA60  [arm]  addr=0x0239EA60 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_0239EA60
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239EA60:
    .arm
    cmp      r5, #0x20                @ 0239EA60 200055e3
    bhs      loc_0239EA8C             @ 0239EA64 0800002a
    add      r0, r7, r5               @ 0239EA68 050087e0
    bl       wifi_ram_read8           @ 0239EA6C 36f4ffeb
    mov      r1, r0                   @ 0239EA70 0010a0e1
    add      r0, r6, r5               @ 0239EA74 050086e0
    bl       wifi_ram_write8          @ 0239EA78 28f4ffeb
    add      r5, r5, #1               @ 0239EA7C 015085e2
loc_0239EA80:
    ldrh     r0, [r4, #0x18]          @ 0239EA80 b801d4e1
    cmp      r5, r0                   @ 0239EA84 000055e1
    blo      sub_0239EA60             @ 0239EA88 f4ffff3a
loc_0239EA8C:
    add      r6, r4, #0x1a            @ 0239EA8C 1a6084e2
    b        loc_0239EAA4             @ 0239EA90 030000ea

@ ======================================================================
@ sub_0239EA94  [arm]  addr=0x0239EA94 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_write8, sub_0239EA94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239EA94:
    .arm
    mov      r1, r8                   @ 0239EA94 0810a0e1
    add      r0, r6, r5               @ 0239EA98 050086e0
    bl       wifi_ram_write8          @ 0239EA9C 1ff4ffeb
    add      r5, r5, #1               @ 0239EAA0 015085e2
loc_0239EAA4:
    cmp      r5, #0x20                @ 0239EAA4 200055e3
    blo      sub_0239EA94             @ 0239EAA8 f9ffff3a
    ldr      r0, [pc, #0x18]          @ 0239EAAC 18009fe5
    mov      r1, r4                   @ 0239EAB0 0410a0e1
    ldr      r0, [r0]                 @ 0239EAB4 000090e5
    add      r0, r0, #0x188           @ 0239EAB8 620f80e2
    bl       #0x33a8ba0               @ 0239EABC 372840eb
    mov      r0, #1                   @ 0239EAC0 0100a0e3
loc_0239EAC4:
    pop      {r4, r5, r6, r7, r8, lr} @ 0239EAC4 f041bde8
    bx       lr                       @ 0239EAC8 1eff2fe1
    .word    0x0380FFF4          @ 0239EACC
    .word    0x00000FFF          @ 0239EAD0

@ ======================================================================
@ sub_0239EAD4  [arm]  addr=0x0239EAD4 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, sub_0239AF1C, wifi_ram_read8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239EAD4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0239EAD4 f0412de9
    ldr      r3, [pc, #0xdc]          @ 0239EAD8 dc309fe5
    mov      r5, r1                   @ 0239EADC 0150a0e1
    ldr      r1, [r3]                 @ 0239EAE0 001093e5
    mov      r7, r0                   @ 0239EAE4 0070a0e1
    add      r0, r1, #0x188           @ 0239EAE8 620f81e2
    mov      r1, #0x3a                @ 0239EAEC 3a10a0e3
    mov      r6, r2                   @ 0239EAF0 0260a0e1
    mov      r8, #0                   @ 0239EAF4 0080a0e3
    bl       #0x33a86c8               @ 0239EAF8 f22640eb
    movs     r4, r0                   @ 0239EAFC 0040b0e1
    bne      loc_0239EB14             @ 0239EB00 0300001a
    mov      r0, #1                   @ 0239EB04 0100a0e3
    bl       sub_0239BE6C             @ 0239EB08 d7f4ffeb
    mov      r0, r8                   @ 0239EB0C 0800a0e1
    b        loc_0239EBB4             @ 0239EB10 270000ea
loc_0239EB14:
    mov      r0, #0x87                @ 0239EB14 8700a0e3
    strh     r0, [r4, #0xc]           @ 0239EB18 bc00c4e1
    mov      r0, #0x15                @ 0239EB1C 1500a0e3
    strh     r0, [r4, #0xe]           @ 0239EB20 be00c4e1
    mov      r1, r7                   @ 0239EB24 0710a0e1
    add      r0, r4, #0x10            @ 0239EB28 100084e2
    bl       sub_0239AF1C             @ 0239EB2C faf0ffeb
    strh     r5, [r4, #0x16]          @ 0239EB30 b651c4e1
    add      r0, r6, #1               @ 0239EB34 010086e2
    bl       wifi_ram_read8           @ 0239EB38 03f4ffeb
    add      r7, r6, #2               @ 0239EB3C 027086e2
    strh     r0, [r4, #0x18]          @ 0239EB40 b801c4e1
    mov      r5, r8                   @ 0239EB44 0850a0e1
    add      r6, r4, #0x1a            @ 0239EB48 1a6084e2
    b        loc_0239EB70             @ 0239EB4C 070000ea

@ ======================================================================
@ sub_0239EB50  [arm]  addr=0x0239EB50 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_0239EB50
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239EB50:
    .arm
    cmp      r5, #0x20                @ 0239EB50 200055e3
    bhs      loc_0239EB7C             @ 0239EB54 0800002a
    add      r0, r7, r5               @ 0239EB58 050087e0
    bl       wifi_ram_read8           @ 0239EB5C faf3ffeb
    mov      r1, r0                   @ 0239EB60 0010a0e1
    add      r0, r6, r5               @ 0239EB64 050086e0
    bl       wifi_ram_write8          @ 0239EB68 ecf3ffeb
    add      r5, r5, #1               @ 0239EB6C 015085e2
loc_0239EB70:
    ldrh     r0, [r4, #0x18]          @ 0239EB70 b801d4e1
    cmp      r5, r0                   @ 0239EB74 000055e1
    blo      sub_0239EB50             @ 0239EB78 f4ffff3a
loc_0239EB7C:
    add      r6, r4, #0x1a            @ 0239EB7C 1a6084e2
    b        loc_0239EB94             @ 0239EB80 030000ea

@ ======================================================================
@ sub_0239EB84  [arm]  addr=0x0239EB84 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_write8, sub_0239EB84
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239EB84:
    .arm
    mov      r1, r8                   @ 0239EB84 0810a0e1
    add      r0, r6, r5               @ 0239EB88 050086e0
    bl       wifi_ram_write8          @ 0239EB8C e3f3ffeb
    add      r5, r5, #1               @ 0239EB90 015085e2
loc_0239EB94:
    cmp      r5, #0x20                @ 0239EB94 200055e3
    blo      sub_0239EB84             @ 0239EB98 f9ffff3a
    ldr      r0, [pc, #0x18]          @ 0239EB9C 18009fe5
    mov      r1, r4                   @ 0239EBA0 0410a0e1
    ldr      r0, [r0]                 @ 0239EBA4 000090e5
    add      r0, r0, #0x188           @ 0239EBA8 620f80e2
    bl       #0x33a8ba0               @ 0239EBAC fb2740eb
    mov      r0, #1                   @ 0239EBB0 0100a0e3
loc_0239EBB4:
    pop      {r4, r5, r6, r7, r8, lr} @ 0239EBB4 f041bde8
    bx       lr                       @ 0239EBB8 1eff2fe1
    .word    0x0380FFF4          @ 0239EBBC

@ ======================================================================
@ sub_0239EBC0  [arm]  addr=0x0239EBC0 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, sub_0239AF1C
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239EBC0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239EBC0 f8402de9
    ldr      r5, [pc, #0x68]          @ 0239EBC4 68509fe5
    mov      r6, r1                   @ 0239EBC8 0160a0e1
    ldr      r1, [r5]                 @ 0239EBCC 001095e5
    mov      r7, r0                   @ 0239EBD0 0070a0e1
    add      r0, r1, #0x188           @ 0239EBD4 620f81e2
    mov      r1, #0x18                @ 0239EBD8 1810a0e3
    bl       #0x33a86c8               @ 0239EBDC b92640eb
    movs     r4, r0                   @ 0239EBE0 0040b0e1
    bne      loc_0239EBF8             @ 0239EBE4 0300001a
    mov      r0, #1                   @ 0239EBE8 0100a0e3
    bl       sub_0239BE6C             @ 0239EBEC 9ef4ffeb
    mov      r0, #0                   @ 0239EBF0 0000a0e3
    b        loc_0239EC2C             @ 0239EBF4 0c0000ea
loc_0239EBF8:
    mov      r0, #0x88                @ 0239EBF8 8800a0e3
    strh     r0, [r4, #0xc]           @ 0239EBFC bc00c4e1
    mov      r0, #4                   @ 0239EC00 0400a0e3
    strh     r0, [r4, #0xe]           @ 0239EC04 be00c4e1
    mov      r1, r7                   @ 0239EC08 0710a0e1
    add      r0, r4, #0x10            @ 0239EC0C 100084e2
    bl       sub_0239AF1C             @ 0239EC10 c1f0ffeb
    strh     r6, [r4, #0x16]          @ 0239EC14 b661c4e1
    ldr      r0, [r5]                 @ 0239EC18 000095e5
    mov      r1, r4                   @ 0239EC1C 0410a0e1
    add      r0, r0, #0x188           @ 0239EC20 620f80e2
    bl       #0x33a8ba0               @ 0239EC24 dd2740eb
    mov      r0, #1                   @ 0239EC28 0100a0e3
loc_0239EC2C:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239EC2C f840bde8
    bx       lr                       @ 0239EC30 1eff2fe1
    .word    0x0380FFF4          @ 0239EC34

@ ======================================================================
@ sub_0239EC38  [arm]  addr=0x0239EC38 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, sub_0239AF1C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239EC38:
    .arm
    push     {r4, r5, r6, lr}         @ 0239EC38 70402de9
    ldr      r5, [pc, #0x60]          @ 0239EC3C 60509fe5
    mov      r6, r0                   @ 0239EC40 0060a0e1
    ldr      r0, [r5]                 @ 0239EC44 000095e5
    mov      r1, #0x16                @ 0239EC48 1610a0e3
    add      r0, r0, #0x188           @ 0239EC4C 620f80e2
    bl       #0x33a86c8               @ 0239EC50 9c2640eb
    movs     r4, r0                   @ 0239EC54 0040b0e1
    bne      loc_0239EC6C             @ 0239EC58 0300001a
    mov      r0, #1                   @ 0239EC5C 0100a0e3
    bl       sub_0239BE6C             @ 0239EC60 81f4ffeb
    mov      r0, #0                   @ 0239EC64 0000a0e3
    b        loc_0239EC9C             @ 0239EC68 0b0000ea
loc_0239EC6C:
    mov      r0, #0x8b                @ 0239EC6C 8b00a0e3
    strh     r0, [r4, #0xc]           @ 0239EC70 bc00c4e1
    mov      r0, #3                   @ 0239EC74 0300a0e3
    strh     r0, [r4, #0xe]           @ 0239EC78 be00c4e1
    mov      r1, r6                   @ 0239EC7C 0610a0e1
    add      r0, r4, #0x10            @ 0239EC80 100084e2
    bl       sub_0239AF1C             @ 0239EC84 a4f0ffeb
    ldr      r0, [r5]                 @ 0239EC88 000095e5
    mov      r1, r4                   @ 0239EC8C 0410a0e1
    add      r0, r0, #0x188           @ 0239EC90 620f80e2
    bl       #0x33a8ba0               @ 0239EC94 c12740eb
    mov      r0, #1                   @ 0239EC98 0100a0e3
loc_0239EC9C:
    pop      {r4, r5, r6, lr}         @ 0239EC9C 7040bde8
    bx       lr                       @ 0239ECA0 1eff2fe1
    .word    0x0380FFF4          @ 0239ECA4

@ ======================================================================
@ sub_0239ECA8  [arm]  addr=0x0239ECA8 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239ECA8:
    .arm
    push     {r4, lr}                 @ 0239ECA8 10402de9
    ldr      r4, [pc, #0x4c]          @ 0239ECAC 4c409fe5
    mov      r1, #0x10                @ 0239ECB0 1010a0e3
    ldr      r0, [r4]                 @ 0239ECB4 000094e5
    add      r0, r0, #0x188           @ 0239ECB8 620f80e2
    bl       #0x33a86c8               @ 0239ECBC 812640eb
    movs     r1, r0                   @ 0239ECC0 0010b0e1
    bne      loc_0239ECD8             @ 0239ECC4 0300001a
    mov      r0, #1                   @ 0239ECC8 0100a0e3
    bl       sub_0239BE6C             @ 0239ECCC 66f4ffeb
    mov      r0, #0                   @ 0239ECD0 0000a0e3
    b        loc_0239ECF8             @ 0239ECD4 070000ea
loc_0239ECD8:
    mov      r0, #0x8c                @ 0239ECD8 8c00a0e3
    strh     r0, [r1, #0xc]           @ 0239ECDC bc00c1e1
    mov      r0, #0                   @ 0239ECE0 0000a0e3
    strh     r0, [r1, #0xe]           @ 0239ECE4 be00c1e1
    ldr      r0, [r4]                 @ 0239ECE8 000094e5
    add      r0, r0, #0x188           @ 0239ECEC 620f80e2
    bl       #0x33a8ba0               @ 0239ECF0 aa2740eb
    mov      r0, #1                   @ 0239ECF4 0100a0e3
loc_0239ECF8:
    pop      {r4, lr}                 @ 0239ECF8 1040bde8
    bx       lr                       @ 0239ECFC 1eff2fe1
    .word    0x0380FFF4          @ 0239ED00

@ ======================================================================
@ sub_0239ED04  [arm]  addr=0x0239ED04 size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, wifi_ram_write8, sub_0239AF1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239ED04:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239ED04 f8402de9
    ldr      r1, [pc, #0x10c]         @ 0239ED08 0c119fe5
    mov      r6, r0                   @ 0239ED0C 0060a0e1
    ldr      r2, [r1]                 @ 0239ED10 002091e5
    add      r0, r2, #0x300           @ 0239ED14 030c82e2
    ldrh     r1, [r0, #0xe4]          @ 0239ED18 b41ed0e1
    add      r0, r2, #0x188           @ 0239ED1C 620f82e2
    add      r1, r1, #0x3e            @ 0239ED20 3e1081e2
    add      r4, r2, #0x344           @ 0239ED24 d14f82e2
    bl       #0x33a86c8               @ 0239ED28 662640eb
    movs     r5, r0                   @ 0239ED2C 0050b0e1
    bne      loc_0239ED44             @ 0239ED30 0300001a
    mov      r0, #1                   @ 0239ED34 0100a0e3
    bl       sub_0239BE6C             @ 0239ED38 4bf4ffeb
    mov      r0, #0                   @ 0239ED3C 0000a0e3
    b        loc_0239EE14             @ 0239ED40 330000ea
loc_0239ED44:
    mov      r0, #0x8d                @ 0239ED44 8d00a0e3
    strh     r0, [r5, #0xc]           @ 0239ED48 bc00c5e1
    ldrh     r1, [r4, #0xa0]          @ 0239ED4C b01ad4e1
    add      r0, r5, #0x1f            @ 0239ED50 1f0085e2
    add      r1, r1, #1               @ 0239ED54 011081e2
    add      r1, r1, r1, lsr #31      @ 0239ED58 a11f81e0
    asr      r1, r1, #1               @ 0239ED5C c110a0e1
    add      r1, r1, #0x16            @ 0239ED60 161081e2
    strh     r1, [r5, #0xe]           @ 0239ED64 be10c5e1
    ldrh     r1, [r6, #0x12]          @ 0239ED68 b211d6e1
    and      r1, r1, #0xff            @ 0239ED6C ff1001e2
    bl       wifi_ram_write8          @ 0239ED70 6af3ffeb
    ldrh     r1, [r6, #0xe]           @ 0239ED74 be10d6e1
    add      r0, r5, #0x1e            @ 0239ED78 1e0085e2
    and      r1, r1, #0xff            @ 0239ED7C ff1001e2
    bl       wifi_ram_write8          @ 0239ED80 66f3ffeb
    add      r0, r5, #0x2e            @ 0239ED84 2e0085e2
    add      r1, r6, #0x1e            @ 0239ED88 1e1086e2
    bl       sub_0239AF1C             @ 0239ED8C 62f0ffeb
    ldrh     r2, [r4, #0xa0]          @ 0239ED90 b02ad4e1
    strh     r2, [r5, #0x16]          @ 0239ED94 b621c5e1
    cmp      r2, #0                   @ 0239ED98 000052e3
    beq      loc_0239EDFC             @ 0239ED9C 1600000a
    ldrh     r0, [r4, #0xa2]          @ 0239EDA0 b20ad4e1
    tst      r0, #1                   @ 0239EDA4 010010e3
    ldr      r0, [r4, #0x9c]          @ 0239EDA8 9c0094e5
    beq      loc_0239EDF0             @ 0239EDAC 0f00000a
    add      r7, r5, #0x3c            @ 0239EDB0 3c7085e2
    add      r6, r0, #1               @ 0239EDB4 016080e2
    mov      r4, #0                   @ 0239EDB8 0040a0e3
    b        loc_0239EDE0             @ 0239EDBC 070000ea

@ ======================================================================
@ sub_0239EDC0  [arm]  addr=0x0239EDC0 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_0239EDC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239EDC0:
    .arm
    mov      r0, r6                   @ 0239EDC0 0600a0e1
    bl       wifi_ram_read8           @ 0239EDC4 60f3ffeb
    mov      r1, r0                   @ 0239EDC8 0010a0e1
    mov      r0, r7                   @ 0239EDCC 0700a0e1
    bl       wifi_ram_write8          @ 0239EDD0 52f3ffeb
    add      r6, r6, #1               @ 0239EDD4 016086e2
    add      r7, r7, #1               @ 0239EDD8 017087e2
    add      r4, r4, #1               @ 0239EDDC 014084e2
loc_0239EDE0:
    ldrh     r0, [r5, #0x16]          @ 0239EDE0 b601d5e1
    cmp      r4, r0                   @ 0239EDE4 000054e1
    blo      sub_0239EDC0             @ 0239EDE8 f4ffff3a
    b        loc_0239EDFC             @ 0239EDEC 020000ea
loc_0239EDF0:
    add      r1, r5, #0x3c            @ 0239EDF0 3c1085e2
    add      r2, r2, #1               @ 0239EDF4 012082e2
    bl       #0x33ae620               @ 0239EDF8 083e40eb
loc_0239EDFC:
    ldr      r0, [pc, #0x18]          @ 0239EDFC 18009fe5
    mov      r1, r5                   @ 0239EE00 0510a0e1
    ldr      r0, [r0]                 @ 0239EE04 000090e5
    add      r0, r0, #0x188           @ 0239EE08 620f80e2
    bl       #0x33a8ba0               @ 0239EE0C 632740eb
    mov      r0, #1                   @ 0239EE10 0100a0e3
loc_0239EE14:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239EE14 f840bde8
    bx       lr                       @ 0239EE18 1eff2fe1
    .word    0x0380FFF4          @ 0239EE1C

@ ======================================================================
@ sub_0239EE20  [arm]  addr=0x0239EE20 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239EE20:
    .arm
    ldr      r1, [pc, #0x18]          @ 0239EE20 18109fe5
    ldr      ip, [pc, #0x18]          @ 0239EE24 18c09fe5
    ldr      r1, [r1]                 @ 0239EE28 001091e5
    mov      r0, #0                   @ 0239EE2C 0000a0e3
    add      r1, r1, #4               @ 0239EE30 041081e2
    mov      r2, #0x20                @ 0239EE34 2020a0e3
    add      r1, r1, #0x400           @ 0239EE38 011b81e2
    bx       ip                       @ 0239EE3C 1cff2fe1
    .word    0x0380FFF4          @ 0239EE40
    .word    0x037FE738          @ 0239EE44

@ ======================================================================
@ sub_0239EE48  [arm]  addr=0x0239EE48 size=0xEC  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_hw_02399C64, wifi_hw_02399CC0, wifi_hw_02399CF0, wifi_hw_02399D30, wifi_hw_02399DAC, wifi_hw_02399DE0, wifi_hw_02399E94, wifi_hw_02399EB8 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239EE48:
    .arm
    push     {r3, r4, r5, lr}         @ 0239EE48 38402de9
    ldr      r2, [pc, #0xdc]          @ 0239EE4C dc209fe5
    mov      r5, r0                   @ 0239EE50 0050a0e1
    mov      r0, #1                   @ 0239EE54 0100a0e3
    strh     r0, [r1, #2]             @ 0239EE58 b200c1e1
    ldr      r1, [r2]                 @ 0239EE5C 001092e5
    add      r1, r1, #0x300           @ 0239EE60 031c81e2
    ldrh     r1, [r1, #0x4c]          @ 0239EE64 bc14d1e1
    cmp      r1, #0x10                @ 0239EE68 100051e3
    bne      loc_0239EF28             @ 0239EE6C 2d00001a
    add      r0, r5, #0x10            @ 0239EE70 100085e2
    bl       wifi_hw_02399C64         @ 0239EE74 7aebffeb
    mov      r4, r0                   @ 0239EE78 0040a0e1
    ldrh     r0, [r5, #0x16]          @ 0239EE7C b601d5e1
    bl       wifi_hw_02399CC0         @ 0239EE80 8eebffeb
    orr      r4, r4, r0               @ 0239EE84 004084e1
    ldrh     r0, [r5, #0x18]          @ 0239EE88 b801d5e1
    bl       wifi_hw_02399CF0         @ 0239EE8C 97ebffeb
    orr      r4, r4, r0               @ 0239EE90 004084e1
    ldrh     r0, [r5, #0x1c]          @ 0239EE94 bc01d5e1
    bl       wifi_hw_02399D30         @ 0239EE98 a4ebffeb
    orr      r4, r4, r0               @ 0239EE9C 004084e1
    ldrh     r0, [r5, #0x1e]          @ 0239EEA0 be01d5e1
    bl       wifi_hw_02399DAC         @ 0239EEA4 c0ebffeb
    orr      r4, r4, r0               @ 0239EEA8 004084e1
    ldrh     r0, [r5, #0x20]          @ 0239EEAC b002d5e1
    bl       wifi_hw_02399DE0         @ 0239EEB0 caebffeb
    orr      r4, r4, r0               @ 0239EEB4 004084e1
    ldrh     r0, [r5, #0x22]          @ 0239EEB8 b202d5e1
    bl       wifi_hw_02399E94         @ 0239EEBC f4ebffeb
    orr      r4, r4, r0               @ 0239EEC0 004084e1
    add      r0, r5, #0x24            @ 0239EEC4 240085e2
    bl       wifi_hw_02399EB8         @ 0239EEC8 faebffeb
    orr      r4, r4, r0               @ 0239EECC 004084e1
    ldrh     r0, [r5, #0x74]          @ 0239EED0 b407d5e1
    bl       sub_02399F14             @ 0239EED4 0eecffeb
    orr      r4, r4, r0               @ 0239EED8 004084e1
    ldrh     r0, [r5, #0x76]          @ 0239EEDC b607d5e1
    bl       sub_02399F4C             @ 0239EEE0 19ecffeb
    orr      r4, r4, r0               @ 0239EEE4 004084e1
    ldrh     r0, [r5, #0x78]          @ 0239EEE8 b807d5e1
    bl       sub_02399F84             @ 0239EEEC 24ecffeb
    orr      r4, r4, r0               @ 0239EEF0 004084e1
    ldrh     r0, [r5, #0x7a]          @ 0239EEF4 ba07d5e1
    mov      r1, #0                   @ 0239EEF8 0010a0e3
    bl       wifi_hw_02399FBC         @ 0239EEFC 2eecffeb
    orr      r4, r4, r0               @ 0239EF00 004084e1
    add      r0, r5, #0x7c            @ 0239EF04 7c0085e2
    bl       sub_0239A074             @ 0239EF08 59ecffeb
    orr      r4, r4, r0               @ 0239EF0C 004084e1
    ldrh     r0, [r5, #0x9c]          @ 0239EF10 bc09d5e1
    bl       wifi_hw_0239A0A4         @ 0239EF14 62ecffeb
    orr      r4, r4, r0               @ 0239EF18 004084e1
    ldrh     r0, [r5, #0x9e]          @ 0239EF1C be09d5e1
    bl       wifi_hw_0239A164         @ 0239EF20 8fecffeb
    orr      r0, r4, r0               @ 0239EF24 000084e1
loc_0239EF28:
    pop      {r3, r4, r5, lr}         @ 0239EF28 3840bde8
    bx       lr                       @ 0239EF2C 1eff2fe1
    .word    0x0380FFF4          @ 0239EF30

@ ======================================================================
@ wifi_hw_0239EF34  [arm]  addr=0x0239EF34 size=0x58  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_02399C64
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239EF34:
    .arm
    push     {r3, lr}                 @ 0239EF34 08402de9
    ldr      r2, [pc, #0x30]          @ 0239EF38 30209fe5
    mov      r3, #1                   @ 0239EF3C 0130a0e3
    strh     r3, [r1, #2]             @ 0239EF40 b230c1e1
    ldr      r1, [r2]                 @ 0239EF44 001092e5
    add      r1, r1, #0x300           @ 0239EF48 031c81e2
    ldrh     r1, [r1, #0x4c]          @ 0239EF4C bc14d1e1
    cmp      r1, #0x10                @ 0239EF50 100051e3
    bne      loc_0239EF64             @ 0239EF54 0200001a
    add      r0, r0, #0x10            @ 0239EF58 100080e2
    bl       wifi_hw_02399C64         @ 0239EF5C 40ebffeb
    mov      r3, r0                   @ 0239EF60 0030a0e1
loc_0239EF64:
    mov      r0, r3                   @ 0239EF64 0300a0e1
    pop      {r3, lr}                 @ 0239EF68 0840bde8
    bx       lr                       @ 0239EF6C 1eff2fe1
    .word    0x0380FFF4          @ 0239EF70
    .word    0xE3A02001          @ 0239EF74
    .word    0xE1C120B2          @ 0239EF78
    .word    0xE1D001B0          @ 0239EF7C
    .word    0xE59FC000          @ 0239EF80
    .word    0xE12FFF1C          @ 0239EF84
    .word    0x027E9DF0          @ 0239EF88

@ ======================================================================
@ wifi_hw_0239EF8C  [arm]  addr=0x0239EF8C size=0x40  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_02399CF0
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239EF8C:
    .arm
    push     {r3, lr}                 @ 0239EF8C 08402de9
    ldr      r2, [pc, #0x30]          @ 0239EF90 30209fe5
    mov      r3, #1                   @ 0239EF94 0130a0e3
    strh     r3, [r1, #2]             @ 0239EF98 b230c1e1
    ldr      r1, [r2]                 @ 0239EF9C 001092e5
    add      r1, r1, #0x300           @ 0239EFA0 031c81e2
    ldrh     r1, [r1, #0x4c]          @ 0239EFA4 bc14d1e1
    cmp      r1, #0x10                @ 0239EFA8 100051e3
    bne      loc_0239EFBC             @ 0239EFAC 0200001a
    ldrh     r0, [r0, #0x10]          @ 0239EFB0 b001d0e1
    bl       wifi_hw_02399CF0         @ 0239EFB4 4debffeb
    mov      r3, r0                   @ 0239EFB8 0030a0e1
loc_0239EFBC:
    mov      r0, r3                   @ 0239EFBC 0300a0e1
    pop      {r3, lr}                 @ 0239EFC0 0840bde8
    bx       lr                       @ 0239EFC4 1eff2fe1
    .word    0x0380FFF4          @ 0239EFC8

@ ======================================================================
@ wifi_hw_0239EFCC  [arm]  addr=0x0239EFCC size=0xB0  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_02399D30
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239EFCC:
    .arm
    push     {r3, lr}                 @ 0239EFCC 08402de9
    ldr      r2, [pc, #0x40]          @ 0239EFD0 40209fe5
    mov      r3, #1                   @ 0239EFD4 0130a0e3
    strh     r3, [r1, #2]             @ 0239EFD8 b230c1e1
    ldr      r1, [r2]                 @ 0239EFDC 001092e5
    add      r1, r1, #0x300           @ 0239EFE0 031c81e2
    ldrh     r2, [r1, #0x4c]          @ 0239EFE4 bc24d1e1
    cmp      r2, #0x20                @ 0239EFE8 200052e3
    movhi    r0, r3                   @ 0239EFEC 0300a081
    bhi      loc_0239F010             @ 0239EFF0 0600008a
    bne      loc_0239F008             @ 0239EFF4 0300001a
    ldrh     r1, [r1, #0x56]          @ 0239EFF8 b615d1e1
    cmp      r1, #0                   @ 0239EFFC 000051e3
    movne    r0, r3                   @ 0239F000 0300a011
    bne      loc_0239F010             @ 0239F004 0100001a
loc_0239F008:
    ldrh     r0, [r0, #0x10]          @ 0239F008 b001d0e1
    bl       wifi_hw_02399D30         @ 0239F00C 47ebffeb
loc_0239F010:
    pop      {r3, lr}                 @ 0239F010 0840bde8
    bx       lr                       @ 0239F014 1eff2fe1
    .word    0x0380FFF4          @ 0239F018
    .word    0xE3A02001          @ 0239F01C
    .word    0xE1C120B2          @ 0239F020
    .word    0xE1D001B0          @ 0239F024
    .word    0xE59FC000          @ 0239F028
    .word    0xE12FFF1C          @ 0239F02C
    .word    0x027E9EDC          @ 0239F030
    .word    0xE3A02001          @ 0239F034
    .word    0xE1C120B2          @ 0239F038
    .word    0xE1D001B0          @ 0239F03C
    .word    0xE59FC000          @ 0239F040
    .word    0xE12FFF1C          @ 0239F044
    .word    0x027E9F10          @ 0239F048
    .word    0xE3A02001          @ 0239F04C
    .word    0xE1C120B2          @ 0239F050
    .word    0xE1D001B0          @ 0239F054
    .word    0xE59FC000          @ 0239F058
    .word    0xE12FFF1C          @ 0239F05C
    .word    0x027E9FC4          @ 0239F060
    .word    0xE59FC00C          @ 0239F064
    .word    0xE3A02001          @ 0239F068
    .word    0xE2800010          @ 0239F06C
    .word    0xE1C120B2          @ 0239F070
    .word    0xE12FFF1C          @ 0239F074
    .word    0x027E9FE8          @ 0239F078

@ ======================================================================
@ wifi_hw_0239F07C  [arm]  addr=0x0239F07C size=0xD4  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02399F14
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239F07C:
    .arm
    push     {r3, lr}                 @ 0239F07C 08402de9
    ldr      r2, [pc, #0x30]          @ 0239F080 30209fe5
    mov      r3, #1                   @ 0239F084 0130a0e3
    strh     r3, [r1, #2]             @ 0239F088 b230c1e1
    ldr      r1, [r2]                 @ 0239F08C 001092e5
    add      r1, r1, #0x300           @ 0239F090 031c81e2
    ldrh     r1, [r1, #0x4c]          @ 0239F094 bc14d1e1
    cmp      r1, #0x20                @ 0239F098 200051e3
    bhi      loc_0239F0AC             @ 0239F09C 0200008a
    ldrh     r0, [r0, #0x10]          @ 0239F0A0 b001d0e1
    bl       sub_02399F14             @ 0239F0A4 9aebffeb
    mov      r3, r0                   @ 0239F0A8 0030a0e1
loc_0239F0AC:
    mov      r0, r3                   @ 0239F0AC 0300a0e1
    pop      {r3, lr}                 @ 0239F0B0 0840bde8
    bx       lr                       @ 0239F0B4 1eff2fe1
    .word    0x0380FFF4          @ 0239F0B8
    .word    0xE3A02001          @ 0239F0BC
    .word    0xE1C120B2          @ 0239F0C0
    .word    0xE1D001B0          @ 0239F0C4
    .word    0xE59FC000          @ 0239F0C8
    .word    0xE12FFF1C          @ 0239F0CC
    .word    0x027EA07C          @ 0239F0D0
    .word    0xE3A02001          @ 0239F0D4
    .word    0xE1C120B2          @ 0239F0D8
    .word    0xE1D001B0          @ 0239F0DC
    .word    0xE59FC000          @ 0239F0E0
    .word    0xE12FFF1C          @ 0239F0E4
    .word    0x027EA0B4          @ 0239F0E8
    .word    0xE3A02001          @ 0239F0EC
    .word    0xE1C120B2          @ 0239F0F0
    .word    0xE1D001B0          @ 0239F0F4
    .word    0xE59FC004          @ 0239F0F8
    .word    0xE3A01000          @ 0239F0FC
    .word    0xE12FFF1C          @ 0239F100
    .word    0x027EA0EC          @ 0239F104
    .word    0xE59FC00C          @ 0239F108
    .word    0xE3A02001          @ 0239F10C
    .word    0xE2800010          @ 0239F110
    .word    0xE1C120B2          @ 0239F114
    .word    0xE12FFF1C          @ 0239F118
    .word    0x027EA1A4          @ 0239F11C
    .word    0xE3A02001          @ 0239F120
    .word    0xE1C120B2          @ 0239F124
    .word    0xE1D001B0          @ 0239F128
    .word    0xE59FC000          @ 0239F12C
    .word    0xE12FFF1C          @ 0239F130
    .word    0x027EA1D4          @ 0239F134
    .word    0xE3A02001          @ 0239F138
    .word    0xE1C120B2          @ 0239F13C
    .word    0xE1D001B0          @ 0239F140
    .word    0xE59FC000          @ 0239F144
    .word    0xE12FFF1C          @ 0239F148
    .word    0x027EA294          @ 0239F14C

@ ======================================================================
@ wifi_hw_0239F150  [arm]  addr=0x0239F150 size=0x4C  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239A188, wifi_hw_0239B420
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239F150:
    .arm
    push     {r3, r4, r5, lr}         @ 0239F150 38402de9
    mov      r2, #1                   @ 0239F154 0120a0e3
    strh     r2, [r1, #2]             @ 0239F158 b220c1e1
    mov      r5, r0                   @ 0239F15C 0050a0e1
    ldrh     r0, [r5, #0x14]          @ 0239F160 b401d5e1
    cmp      r0, #0x3f                @ 0239F164 3f0050e3
    movhi    r0, #5                   @ 0239F168 0500a083
    bhi      loc_0239F194             @ 0239F16C 0800008a
    ldrh     r0, [r5, #0x10]          @ 0239F170 b001d5e1
    ldrh     r1, [r5, #0x12]          @ 0239F174 b211d5e1
    bl       wifi_hw_0239A188         @ 0239F178 02ecffeb
    movs     r4, r0                   @ 0239F17C 0040b0e1
    bne      loc_0239F190             @ 0239F180 0200001a
    ldrh     r1, [r5, #0x14]          @ 0239F184 b411d5e1
    mov      r0, #0x2e                @ 0239F188 2e00a0e3
    bl       wifi_hw_0239B420         @ 0239F18C a3f0ffeb
loc_0239F190:
    mov      r0, r4                   @ 0239F190 0400a0e1
loc_0239F194:
    pop      {r3, r4, r5, lr}         @ 0239F194 3840bde8
    bx       lr                       @ 0239F198 1eff2fe1

@ ======================================================================
@ sub_0239F19C  [arm]  addr=0x0239F19C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239F1DC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239F19C:
    .arm
    push     {r4, lr}                 @ 0239F19C 10402de9
    ldr      ip, [pc, #0xf4]          @ 0239F1A0 f4c09fe5
    mov      r3, #1                   @ 0239F1A4 0130a0e3
    ldr      r2, [ip]                 @ 0239F1A8 00209ce5
    ldr      r2, [r2, #0x31c]         @ 0239F1AC 1c2392e5
    strh     r3, [r1, #2]             @ 0239F1B0 b230c1e1
    ldr      r1, [ip]                 @ 0239F1B4 00109ce5
    ldrh     r4, [r0, #0x10]          @ 0239F1B8 b041d0e1
    add      r1, r1, #0x300           @ 0239F1BC 031c81e2
    ldrh     r1, [r1, #0x22]          @ 0239F1C0 b212d1e1
    cmp      r4, r1                   @ 0239F1C4 010054e1
    blo      sub_0239F1DC             @ 0239F1C8 0300003a
    rsb      r1, r3, #0x10000         @ 0239F1CC 011863e2
    cmp      r4, r1                   @ 0239F1D0 010054e1
    movne    r0, #5                   @ 0239F1D4 0500a013
    bne      loc_0239F294             @ 0239F1D8 2d00001a

@ ======================================================================
@ sub_0239F1DC  [arm]  addr=0x0239F1DC size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239F1F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239F1DC:
    .arm
    ldrh     r3, [r0, #0x14]          @ 0239F1DC b431d0e1
    cmp      r3, #0x3f                @ 0239F1E0 3f0053e3
    bls      sub_0239F1F8             @ 0239F1E4 0300009a
    ldr      r1, [pc, #0xb0]          @ 0239F1E8 b0109fe5
    cmp      r3, r1                   @ 0239F1EC 010053e1
    movne    r0, #5                   @ 0239F1F0 0500a013
    bne      loc_0239F294             @ 0239F1F4 2600001a

@ ======================================================================
@ sub_0239F1F8  [arm]  addr=0x0239F1F8 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239F1F8:
    .arm
    ldr      r1, [pc, #0xa0]          @ 0239F1F8 a0109fe5
    cmp      r4, r1                   @ 0239F1FC 010054e1
    bne      loc_0239F24C             @ 0239F200 1100001a
    ldr      ip, [pc, #0x90]          @ 0239F204 90c09fe5
    mov      r4, #1                   @ 0239F208 0140a0e3
    mov      r3, #0x1c                @ 0239F20C 1c30a0e3
    b        loc_0239F234             @ 0239F210 070000ea

@ ======================================================================
@ sub_0239F214  [arm]  addr=0x0239F214 size=0xE8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0239F214, wifi_hw_0239AC70
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239F214:
    .arm
    mla      lr, r4, r3, r2           @ 0239F214 94232ee0
    ldrh     r1, [r0, #0x12]          @ 0239F218 b211d0e1
    add      r4, r4, #1               @ 0239F21C 014084e2
    strh     r1, [lr, #0x1a]          @ 0239F220 ba11cee1
    ldrh     r1, [lr, #0x18]          @ 0239F224 b811dee1
    cmp      r1, #0                   @ 0239F228 000051e3
    ldrhne   r1, [r0, #0x12]          @ 0239F22C b211d011
    strhne   r1, [lr, #0x18]          @ 0239F230 b811ce11
loc_0239F234:
    ldr      r1, [ip]                 @ 0239F234 00109ce5
    add      r1, r1, #0x300           @ 0239F238 031c81e2
    ldrh     r1, [r1, #0x22]          @ 0239F23C b212d1e1
    cmp      r4, r1                   @ 0239F240 010054e1
    blo      sub_0239F214             @ 0239F244 f2ffff3a
    b        loc_0239F280             @ 0239F248 0c0000ea
loc_0239F24C:
    cmp      r4, #0                   @ 0239F24C 000054e3
    beq      loc_0239F280             @ 0239F250 0a00000a
    mov      r1, #0x1c                @ 0239F254 1c10a0e3
    mla      r3, r4, r1, r2           @ 0239F258 942123e0
    ldrh     lr, [r0, #0x12]          @ 0239F25C b2e1d0e1
    add      ip, r2, #0x18            @ 0239F260 18c082e2
    strh     lr, [r3, #0x1a]          @ 0239F264 bae1c3e1
    ldrh     r2, [r0, #0x10]          @ 0239F268 b021d0e1
    mul      r3, r2, r1               @ 0239F26C 920103e0
    ldrh     r1, [ip, r3]             @ 0239F270 b3109ce1
    cmp      r1, #0                   @ 0239F274 000051e3
    ldrhne   r1, [r0, #0x12]          @ 0239F278 b211d011
    strhne   r1, [ip, r3]             @ 0239F27C b3108c11
loc_0239F280:
    ldrh     r0, [r0, #0x14]          @ 0239F280 b401d0e1
    cmp      r0, #0                   @ 0239F284 000050e3
    beq      loc_0239F290             @ 0239F288 0000000a
    bl       wifi_hw_0239AC70         @ 0239F28C 77eeffeb
loc_0239F290:
    mov      r0, #0                   @ 0239F290 0000a0e3
loc_0239F294:
    pop      {r4, lr}                 @ 0239F294 1040bde8
    bx       lr                       @ 0239F298 1eff2fe1
    .word    0x0380FFF4          @ 0239F29C
    .word    0x0000FFFF          @ 0239F2A0
    .word    0xE59F204C          @ 0239F2A4
    .word    0xE3A03001          @ 0239F2A8
    .word    0xE1C130B2          @ 0239F2AC
    .word    0xE5921000          @ 0239F2B0
    .word    0xE2811C03          @ 0239F2B4
    .word    0xE1D114BC          @ 0239F2B8
    .word    0xE3510020          @ 0239F2BC
    .word    0x81A00003          @ 0239F2C0
    .word    0x812FFF1E          @ 0239F2C4
    .word    0xE1D011B0          @ 0239F2C8
    .word    0xE2811001          @ 0239F2CC
    .word    0xE1C011B0          @ 0239F2D0
    .word    0xE5921000          @ 0239F2D4
    .word    0xE1D021B0          @ 0239F2D8
    .word    0xE2810C03          @ 0239F2DC
    .word    0xE1D012B0          @ 0239F2E0
    .word    0xE1520001          @ 0239F2E4
    .word    0x83A00005          @ 0239F2E8
    .word    0x91C022B2          @ 0239F2EC
    .word    0x93A00000          @ 0239F2F0
    .word    0xE12FFF1E          @ 0239F2F4
    .word    0x0380FFF4          @ 0239F2F8

@ ======================================================================
@ wifi_hw_0239F2FC  [arm]  addr=0x0239F2FC size=0x30  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0239F32C, wifi_hw_0239A1CC
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239F2FC:
    .arm
    push     {r3, lr}                 @ 0239F2FC 08402de9
    ldr      r2, [pc, #0x30]          @ 0239F300 30209fe5
    mov      r3, #1                   @ 0239F304 0130a0e3
    strh     r3, [r1, #2]             @ 0239F308 b230c1e1
    ldr      r1, [r2]                 @ 0239F30C 001092e5
    add      r1, r1, #0x300           @ 0239F310 031c81e2
    ldrh     r1, [r1, #0x4c]          @ 0239F314 bc14d1e1
    cmp      r1, #0x10                @ 0239F318 100051e3
    blo      thunk_0239F32C           @ 0239F31C 0200003a
    ldrh     r0, [r0, #0x10]          @ 0239F320 b001d0e1
    bl       wifi_hw_0239A1CC         @ 0239F324 a8ebffeb
    mov      r3, r0                   @ 0239F328 0030a0e1

@ ======================================================================
@ thunk_0239F32C  [arm]  addr=0x0239F32C size=0x10  category=wifi_hw (inferred)
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239F32C:
    .arm
    mov      r0, r3                   @ 0239F32C 0300a0e1
    pop      {r3, lr}                 @ 0239F330 0840bde8
    bx       lr                       @ 0239F334 1eff2fe1
    .word    0x0380FFF4          @ 0239F338

@ ======================================================================
@ wifi_hw_0239F33C  [arm]  addr=0x0239F33C size=0x34  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0239F370, wifi_hw_0239A234
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239F33C:
    .arm
    push     {r3, lr}                 @ 0239F33C 08402de9
    ldr      r2, [pc, #0x30]          @ 0239F340 30209fe5
    mov      r3, r0                   @ 0239F344 0030a0e1
    mov      r0, #1                   @ 0239F348 0100a0e3
    strh     r0, [r1, #2]             @ 0239F34C b200c1e1
    ldr      r1, [r2]                 @ 0239F350 001092e5
    add      r1, r1, #0x300           @ 0239F354 031c81e2
    ldrh     r1, [r1, #0x4c]          @ 0239F358 bc14d1e1
    cmp      r1, #0x10                @ 0239F35C 100051e3
    blo      thunk_0239F370           @ 0239F360 0200003a
    ldrh     r0, [r3, #0x10]          @ 0239F364 b001d3e1
    ldrh     r1, [r3, #0x12]          @ 0239F368 b211d3e1
    bl       wifi_hw_0239A234         @ 0239F36C b0ebffeb

@ ======================================================================
@ thunk_0239F370  [arm]  addr=0x0239F370 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239F370:
    .arm
    pop      {r3, lr}                 @ 0239F370 0840bde8
    bx       lr                       @ 0239F374 1eff2fe1
    .word    0x0380FFF4          @ 0239F378

@ ======================================================================
@ sub_0239F37C  [arm]  addr=0x0239F37C size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0239F3AC, wifi_hw_0239A300
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239F37C:
    .arm
    push     {r3, lr}                 @ 0239F37C 08402de9
    ldr      r2, [pc, #0x30]          @ 0239F380 30209fe5
    mov      r3, #1                   @ 0239F384 0130a0e3
    strh     r3, [r1, #2]             @ 0239F388 b230c1e1
    ldr      r1, [r2]                 @ 0239F38C 001092e5
    add      r1, r1, #0x300           @ 0239F390 031c81e2
    ldrh     r1, [r1, #0x4c]          @ 0239F394 bc14d1e1
    cmp      r1, #0x10                @ 0239F398 100051e3
    blo      thunk_0239F3AC           @ 0239F39C 0200003a
    ldrh     r0, [r0, #0x10]          @ 0239F3A0 b001d0e1
    bl       wifi_hw_0239A300         @ 0239F3A4 d5ebffeb
    mov      r3, r0                   @ 0239F3A8 0030a0e1

@ ======================================================================
@ thunk_0239F3AC  [arm]  addr=0x0239F3AC size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239F3AC:
    .arm
    mov      r0, r3                   @ 0239F3AC 0300a0e1
    pop      {r3, lr}                 @ 0239F3B0 0840bde8
    bx       lr                       @ 0239F3B4 1eff2fe1
    .word    0x0380FFF4          @ 0239F3B8

@ ======================================================================
@ wifi_hw_0239F3BC  [arm]  addr=0x0239F3BC size=0x30  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0239F3EC, wifi_hw_0239A340
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239F3BC:
    .arm
    push     {r3, lr}                 @ 0239F3BC 08402de9
    ldr      r2, [pc, #0x30]          @ 0239F3C0 30209fe5
    mov      r3, #1                   @ 0239F3C4 0130a0e3
    strh     r3, [r1, #2]             @ 0239F3C8 b230c1e1
    ldr      r1, [r2]                 @ 0239F3CC 001092e5
    add      r1, r1, #0x300           @ 0239F3D0 031c81e2
    ldrh     r1, [r1, #0x4c]          @ 0239F3D4 bc14d1e1
    cmp      r1, #0x10                @ 0239F3D8 100051e3
    blo      thunk_0239F3EC           @ 0239F3DC 0200003a
    ldrh     r0, [r0, #0x10]          @ 0239F3E0 b001d0e1
    bl       wifi_hw_0239A340         @ 0239F3E4 d5ebffeb
    mov      r3, r0                   @ 0239F3E8 0030a0e1

@ ======================================================================
@ thunk_0239F3EC  [arm]  addr=0x0239F3EC size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239F3EC:
    .arm
    mov      r0, r3                   @ 0239F3EC 0300a0e1
    pop      {r3, lr}                 @ 0239F3F0 0840bde8
    bx       lr                       @ 0239F3F4 1eff2fe1
    .word    0x0380FFF4          @ 0239F3F8

@ ======================================================================
@ sub_0239F3FC  [arm]  addr=0x0239F3FC size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0239F42C, wifi_hw_0239A390
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239F3FC:
    .arm
    push     {r3, lr}                 @ 0239F3FC 08402de9
    ldr      r2, [pc, #0x30]          @ 0239F400 30209fe5
    mov      r3, #1                   @ 0239F404 0130a0e3
    strh     r3, [r1, #2]             @ 0239F408 b230c1e1
    ldr      r1, [r2]                 @ 0239F40C 001092e5
    add      r1, r1, #0x300           @ 0239F410 031c81e2
    ldrh     r1, [r1, #0x4c]          @ 0239F414 bc14d1e1
    cmp      r1, #0x10                @ 0239F418 100051e3
    blo      thunk_0239F42C           @ 0239F41C 0200003a
    ldrh     r0, [r0, #0x10]          @ 0239F420 b001d0e1
    bl       wifi_hw_0239A390         @ 0239F424 d9ebffeb
    mov      r3, r0                   @ 0239F428 0030a0e1

@ ======================================================================
@ thunk_0239F42C  [arm]  addr=0x0239F42C size=0x48  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239F42C:
    .arm
    mov      r0, r3                   @ 0239F42C 0300a0e1
    pop      {r3, lr}                 @ 0239F430 0840bde8
    bx       lr                       @ 0239F434 1eff2fe1
    .word    0x0380FFF4          @ 0239F438
    .word    0xE59FC00C          @ 0239F43C
    .word    0xE3A02001          @ 0239F440
    .word    0xE2800010          @ 0239F444
    .word    0xE1C120B2          @ 0239F448
    .word    0xE12FFF1C          @ 0239F44C
    .word    0x027EA500          @ 0239F450
    .word    0xE3A02001          @ 0239F454
    .word    0xE1C120B2          @ 0239F458
    .word    0xE1A01000          @ 0239F45C
    .word    0xE1D101B0          @ 0239F460
    .word    0xE59FC004          @ 0239F464
    .word    0xE2811012          @ 0239F468
    .word    0xE12FFF1C          @ 0239F46C
    .word    0x027EA568          @ 0239F470

@ ======================================================================
@ wifi_hw_0239F474  [arm]  addr=0x0239F474 size=0x3C  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239A548
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239F474:
    .arm
    push     {r3, lr}                 @ 0239F474 08402de9
    ldr      r2, [pc, #0x2c]          @ 0239F478 2c209fe5
    mov      r3, #1                   @ 0239F47C 0130a0e3
    strh     r3, [r1, #2]             @ 0239F480 b230c1e1
    ldr      r1, [r2]                 @ 0239F484 001092e5
    add      r1, r1, #0x300           @ 0239F488 031c81e2
    ldrh     r1, [r1, #0x2e]          @ 0239F48C be12d1e1
    cmp      r1, #1                   @ 0239F490 010051e3
    movne    r0, #0xb                 @ 0239F494 0b00a013
    bne      loc_0239F4A4             @ 0239F498 0100001a
    ldrh     r0, [r0, #0x10]          @ 0239F49C b001d0e1
    bl       wifi_hw_0239A548         @ 0239F4A0 28ecffeb
loc_0239F4A4:
    pop      {r3, lr}                 @ 0239F4A4 0840bde8
    bx       lr                       @ 0239F4A8 1eff2fe1
    .word    0x0380FFF4          @ 0239F4AC

@ ======================================================================
@ wifi_hw_0239F4B0  [arm]  addr=0x0239F4B0 size=0x3C  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239A5A0
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239F4B0:
    .arm
    push     {r3, lr}                 @ 0239F4B0 08402de9
    ldr      r2, [pc, #0x2c]          @ 0239F4B4 2c209fe5
    mov      r3, #1                   @ 0239F4B8 0130a0e3
    strh     r3, [r1, #2]             @ 0239F4BC b230c1e1
    ldr      r1, [r2]                 @ 0239F4C0 001092e5
    add      r1, r1, #0x300           @ 0239F4C4 031c81e2
    ldrh     r1, [r1, #0x2e]          @ 0239F4C8 be12d1e1
    cmp      r1, #1                   @ 0239F4CC 010051e3
    movne    r0, #0xb                 @ 0239F4D0 0b00a013
    bne      loc_0239F4E0             @ 0239F4D4 0100001a
    ldrh     r0, [r0, #0x10]          @ 0239F4D8 b001d0e1
    bl       wifi_hw_0239A5A0         @ 0239F4DC 2fecffeb
loc_0239F4E0:
    pop      {r3, lr}                 @ 0239F4E0 0840bde8
    bx       lr                       @ 0239F4E4 1eff2fe1
    .word    0x0380FFF4          @ 0239F4E8

@ ======================================================================
@ sub_0239F4EC  [arm]  addr=0x0239F4EC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239A5E4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239F4EC:
    .arm
    push     {r3, lr}                 @ 0239F4EC 08402de9
    ldr      r2, [pc, #0x30]          @ 0239F4F0 30209fe5
    mov      r3, #1                   @ 0239F4F4 0130a0e3
    strh     r3, [r1, #2]             @ 0239F4F8 b230c1e1
    ldr      r1, [r2]                 @ 0239F4FC 001092e5
    add      r1, r1, #0x300           @ 0239F500 031c81e2
    ldrh     r1, [r1, #0x2e]          @ 0239F504 be12d1e1
    cmp      r1, #2                   @ 0239F508 020051e3
    cmpne    r1, #3                   @ 0239F50C 03005113
    movne    r0, #0xb                 @ 0239F510 0b00a013
    bne      loc_0239F520             @ 0239F514 0100001a
    ldrh     r0, [r0, #0x10]          @ 0239F518 b001d0e1
    bl       sub_0239A5E4             @ 0239F51C 30ecffeb
loc_0239F520:
    pop      {r3, lr}                 @ 0239F520 0840bde8
    bx       lr                       @ 0239F524 1eff2fe1
    .word    0x0380FFF4          @ 0239F528

@ ======================================================================
@ sub_0239F52C  [arm]  addr=0x0239F52C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0239F584, sub_0239AD98
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239F52C:
    .arm
    push     {r3, lr}                 @ 0239F52C 08402de9
    ldr      r2, [pc, #0x54]          @ 0239F530 54209fe5
    mov      r3, #1                   @ 0239F534 0130a0e3
    strh     r3, [r1, #2]             @ 0239F538 b230c1e1
    ldr      r1, [r2]                 @ 0239F53C 001092e5
    mov      r3, r0                   @ 0239F540 0030a0e1
    add      r0, r1, #0x300           @ 0239F544 030c81e2
    ldrh     r0, [r0, #0x2e]          @ 0239F548 be02d0e1
    cmp      r0, #1                   @ 0239F54C 010050e3
    movne    r0, #0xb                 @ 0239F550 0b00a013
    bne      thunk_0239F584           @ 0239F554 0a00001a
    ldrh     r0, [r3, #0x10]          @ 0239F558 b001d3e1
    ldrh     r2, [r3, #0xe]           @ 0239F55C be20d3e1
    add      r1, r0, #1               @ 0239F560 011080e2
    add      r1, r1, r1, lsr #31      @ 0239F564 a11f81e0
    asr      r1, r1, #1               @ 0239F568 c110a0e1
    add      r1, r1, #1               @ 0239F56C 011081e2
    cmp      r2, r1                   @ 0239F570 010052e1
    movlt    r0, #4                   @ 0239F574 0400a0b3
    blt      thunk_0239F584           @ 0239F578 010000ba
    add      r1, r3, #0x12            @ 0239F57C 121083e2
    bl       sub_0239AD98             @ 0239F580 04eeffeb

@ ======================================================================
@ thunk_0239F584  [arm]  addr=0x0239F584 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239F584:
    .arm
    pop      {r3, lr}                 @ 0239F584 0840bde8
    bx       lr                       @ 0239F588 1eff2fe1
    .word    0x0380FFF4          @ 0239F58C

@ ======================================================================
@ sub_0239F590  [arm]  addr=0x0239F590 size=0x130  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239AF1C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239F590:
    .arm
    push     {r3, r4, r5, lr}         @ 0239F590 38402de9
    ldr      r4, [pc, #0x120]         @ 0239F594 20419fe5
    mov      r5, r1                   @ 0239F598 0150a0e1
    mov      r0, #0x21                @ 0239F59C 2100a0e3
    strh     r0, [r5, #2]             @ 0239F5A0 b200c5e1
    ldr      r1, [r4]                 @ 0239F5A4 001094e5
    add      r0, r5, #6               @ 0239F5A8 060085e2
    add      r1, r1, #0x324           @ 0239F5AC c91f81e2
    bl       sub_0239AF1C             @ 0239F5B0 59eeffeb
    ldr      r0, [r4]                 @ 0239F5B4 000094e5
    add      r1, r5, #0x22            @ 0239F5B8 221085e2
    add      r0, r0, #0x300           @ 0239F5BC 030c80e2
    ldrh     r0, [r0, #0x2a]          @ 0239F5C0 ba02d0e1
    mov      r2, #0x20                @ 0239F5C4 2020a0e3
    strh     r0, [r5, #0xc]           @ 0239F5C8 bc00c5e1
    ldr      r0, [r4]                 @ 0239F5CC 000094e5
    add      r0, r0, #0x300           @ 0239F5D0 030c80e2
    ldrh     r0, [r0, #0x2c]          @ 0239F5D4 bc02d0e1
    strh     r0, [r5, #0xe]           @ 0239F5D8 be00c5e1
    ldr      r0, [r4]                 @ 0239F5DC 000094e5
    add      r0, r0, #0x300           @ 0239F5E0 030c80e2
    ldrh     r0, [r0, #0xbe]          @ 0239F5E4 be0bd0e1
    strh     r0, [r5, #0x10]          @ 0239F5E8 b001c5e1
    ldr      r0, [r4]                 @ 0239F5EC 000094e5
    add      r0, r0, #0x300           @ 0239F5F0 030c80e2
    ldrh     r0, [r0, #0x2e]          @ 0239F5F4 be02d0e1
    strh     r0, [r5, #0x12]          @ 0239F5F8 b201c5e1
    ldr      r0, [r4]                 @ 0239F5FC 000094e5
    add      r0, r0, #0x300           @ 0239F600 030c80e2
    ldrh     r0, [r0, #0x30]          @ 0239F604 b003d0e1
    strh     r0, [r5, #0x14]          @ 0239F608 b401c5e1
    ldr      r0, [r4]                 @ 0239F60C 000094e5
    add      r0, r0, #0x300           @ 0239F610 030c80e2
    ldrh     r0, [r0, #0x34]          @ 0239F614 b403d0e1
    strh     r0, [r5, #0x16]          @ 0239F618 b601c5e1
    ldr      r0, [r4]                 @ 0239F61C 000094e5
    add      r0, r0, #0x300           @ 0239F620 030c80e2
    ldrh     r0, [r0, #0x36]          @ 0239F624 b603d0e1
    strh     r0, [r5, #0x18]          @ 0239F628 b801c5e1
    ldr      r0, [r4]                 @ 0239F62C 000094e5
    add      r0, r0, #0x300           @ 0239F630 030c80e2
    ldrh     r0, [r0, #0x3a]          @ 0239F634 ba03d0e1
    lsl      r0, r0, #0x1f            @ 0239F638 800fa0e1
    lsr      r0, r0, #0x1f            @ 0239F63C a00fa0e1
    strh     r0, [r5, #0x1a]          @ 0239F640 ba01c5e1
    ldr      r0, [r4]                 @ 0239F644 000094e5
    add      r0, r0, #0x300           @ 0239F648 030c80e2
    ldrh     r0, [r0, #0x3a]          @ 0239F64C ba03d0e1
    lsl      r0, r0, #0x1e            @ 0239F650 000fa0e1
    lsr      r0, r0, #0x1f            @ 0239F654 a00fa0e1
    strh     r0, [r5, #0x1c]          @ 0239F658 bc01c5e1
    ldr      r0, [r4]                 @ 0239F65C 000094e5
    add      r0, r0, #0x300           @ 0239F660 030c80e2
    ldrh     r0, [r0, #0xc2]          @ 0239F664 b20cd0e1
    strh     r0, [r5, #0x1e]          @ 0239F668 be01c5e1
    ldr      r0, [r4]                 @ 0239F66C 000094e5
    add      r0, r0, #0x300           @ 0239F670 030c80e2
    ldrh     r0, [r0, #0x3c]          @ 0239F674 bc03d0e1
    strh     r0, [r5, #0x20]          @ 0239F678 b002c5e1
    ldr      r0, [r4]                 @ 0239F67C 000094e5
    add      r0, r0, #0x384           @ 0239F680 e10f80e2
    bl       #0x33ae620               @ 0239F684 e53b40eb
    ldr      r1, [r4]                 @ 0239F688 001094e5
    mov      r0, #0                   @ 0239F68C 0000a0e3
    add      r1, r1, #0x300           @ 0239F690 031c81e2
    ldrh     r1, [r1, #0x3a]          @ 0239F694 ba13d1e1
    lsl      r1, r1, #0x1d            @ 0239F698 811ea0e1
    lsr      r1, r1, #0x1f            @ 0239F69C a11fa0e1
    strh     r1, [r5, #0x42]          @ 0239F6A0 b214c5e1
    ldr      r1, [r4]                 @ 0239F6A4 001094e5
    add      r1, r1, #0x300           @ 0239F6A8 031c81e2
    ldrh     r1, [r1, #0x32]          @ 0239F6AC b213d1e1
    strh     r1, [r5, #0x44]          @ 0239F6B0 b414c5e1
    pop      {r3, r4, r5, lr}         @ 0239F6B4 3840bde8
    bx       lr                       @ 0239F6B8 1eff2fe1
    .word    0x0380FFF4          @ 0239F6BC

@ ======================================================================
@ sub_0239F6C0  [arm]  addr=0x0239F6C0 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239AF1C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239F6C0:
    .arm
    push     {r3, lr}                 @ 0239F6C0 08402de9
    ldr      r0, [pc, #0x20]          @ 0239F6C4 20009fe5
    mov      r2, #4                   @ 0239F6C8 0420a0e3
    strh     r2, [r1, #2]             @ 0239F6CC b220c1e1
    ldr      r2, [r0]                 @ 0239F6D0 002090e5
    add      r0, r1, #6               @ 0239F6D4 060081e2
    add      r1, r2, #0x324           @ 0239F6D8 c91f82e2
    bl       sub_0239AF1C             @ 0239F6DC 0eeeffeb
    mov      r0, #0                   @ 0239F6E0 0000a0e3
    pop      {r3, lr}                 @ 0239F6E4 0840bde8
    bx       lr                       @ 0239F6E8 1eff2fe1
    .word    0x0380FFF4          @ 0239F6EC

