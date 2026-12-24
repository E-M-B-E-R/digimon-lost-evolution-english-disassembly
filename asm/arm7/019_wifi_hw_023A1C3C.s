@ FILE 019_wifi_hw_023A1C3C.s  addr=0x023A1C3C-0x023A21B4  category=wifi_hw
@ Mostly: WiFi hardware access. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ wifi_hw_023A1C3C  [arm]  addr=0x023A1C3C size=0xD8  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_023A1D14
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_023A1C3C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023A1C3C f8402de9
    ldr      r4, [pc, #0xc8]          @ 023A1C40 c8409fe5
    mov      r6, #1                   @ 023A1C44 0160a0e3
    ldr      r2, [r4]                 @ 023A1C48 002094e5
    mov      r7, #0                   @ 023A1C4C 0070a0e3
    add      r0, r2, #0x300           @ 023A1C50 030c82e2
    ldrh     r1, [r0, #0x50]          @ 023A1C54 b015d0e1
    add      r0, r2, #0x2c            @ 023A1C58 2c0082e2
    cmp      r1, #1                   @ 023A1C5C 010051e3
    add      r5, r0, #0x400           @ 023A1C60 015b80e2
    beq      loc_023A1C78             @ 023A1C64 0300000a
    cmp      r1, #2                   @ 023A1C68 020051e3
    cmpne    r1, #3                   @ 023A1C6C 03005113
    beq      loc_023A1CCC             @ 023A1C70 1500000a
    b        loc_023A1CE4             @ 023A1C74 1a0000ea
loc_023A1C78:
    mov      r0, r7                   @ 023A1C78 0700a0e1
    mov      r1, r6                   @ 023A1C7C 0610a0e1
    bl       wifi_hw_023A1D14         @ 023A1C80 230000eb
    mov      r0, r6                   @ 023A1C84 0600a0e1
    mov      r1, r7                   @ 023A1C88 0710a0e1
    bl       wifi_hw_023A1D14         @ 023A1C8C 200000eb
    mov      r1, r6                   @ 023A1C90 0610a0e1
    mov      r0, #2                   @ 023A1C94 0200a0e3
    bl       wifi_hw_023A1D14         @ 023A1C98 1d0000eb
    ldrh     r0, [r5, #0x3c]          @ 023A1C9C bc03d5e1
    cmp      r0, #0                   @ 023A1CA0 000050e3
    beq      loc_023A1D08             @ 023A1CA4 1700000a
    strh     r7, [r5, #0x3c]          @ 023A1CA8 bc73c5e1
    ldrh     r0, [r5, #0x3e]          @ 023A1CAC be03d5e1
    sub      r0, r0, #1               @ 023A1CB0 010040e2
    strh     r0, [r5, #0x3e]          @ 023A1CB4 be03c5e1
    ldr      r0, [r4]                 @ 023A1CB8 000094e5
    ldr      r1, [r5, #0x90]          @ 023A1CBC 901095e5
    add      r0, r0, #0x188           @ 023A1CC0 620f80e2
    bl       #0x33a8760               @ 023A1CC4 a51a40eb
    b        loc_023A1D08             @ 023A1CC8 0e0000ea
loc_023A1CCC:
    mov      r0, r7                   @ 023A1CCC 0700a0e1
    mov      r1, r6                   @ 023A1CD0 0610a0e1
    bl       wifi_hw_023A1D14         @ 023A1CD4 0e0000eb
    mov      r0, r6                   @ 023A1CD8 0600a0e1
    mov      r1, r7                   @ 023A1CDC 0710a0e1
    b        loc_023A1CF8             @ 023A1CE0 040000ea
loc_023A1CE4:
    mov      r0, r7                   @ 023A1CE4 0700a0e1
    mov      r1, r7                   @ 023A1CE8 0710a0e1
    bl       wifi_hw_023A1D14         @ 023A1CEC 080000eb
    mov      r1, r7                   @ 023A1CF0 0710a0e1
    mov      r0, r6                   @ 023A1CF4 0600a0e1
loc_023A1CF8:
    bl       wifi_hw_023A1D14         @ 023A1CF8 050000eb
    mov      r1, r7                   @ 023A1CFC 0710a0e1
    mov      r0, #2                   @ 023A1D00 0200a0e3
    bl       wifi_hw_023A1D14         @ 023A1D04 020000eb
loc_023A1D08:
    pop      {r3, r4, r5, r6, r7, lr} @ 023A1D08 f840bde8
    bx       lr                       @ 023A1D0C 1eff2fe1
    .word    0x0380FFF4          @ 023A1D10

@ ======================================================================
@ wifi_hw_023A1D14  [arm]  addr=0x023A1D14 size=0x8C  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: wifi_hw_0239C9AC, sub_023A0C48
@   - Called from 5 known site(s)
@ ======================================================================
wifi_hw_023A1D14:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A1D14 f84f2de9
    ldr      r5, [pc, #0x7c]          @ 023A1D18 7c509fe5
    mov      r2, #0xc                 @ 023A1D1C 0c20a0e3
    mov      sl, r0                   @ 023A1D20 00a0a0e1
    mul      r8, sl, r2               @ 023A1D24 9a0208e0
    ldr      r3, [r5]                 @ 023A1D28 003095e5
    sub      r0, r2, #0xd             @ 023A1D2C 0d0042e2
    add      r2, r3, r8               @ 023A1D30 082083e0
    ldr      r6, [r2, #0x194]         @ 023A1D34 946192e5
    mov      sb, r1                   @ 023A1D38 0190a0e1
    cmp      r6, r0                   @ 023A1D3C 000056e1
    beq      loc_023A1D94             @ 023A1D40 1300000a
    mov      fp, #2                   @ 023A1D44 02b0a0e3
    mvn      r4, #0                   @ 023A1D48 0040e0e3
loc_023A1D4C:
    mov      r0, r6                   @ 023A1D4C 0600a0e1
    bl       #0x33a88d8               @ 023A1D50 e01a40eb
    mov      r7, r0                   @ 023A1D54 0070a0e1
    cmp      sl, #2                   @ 023A1D58 02005ae3
    beq      loc_023A1D68             @ 023A1D5C 0100000a
    add      r0, r6, #0x10            @ 023A1D60 100086e2
    bl       wifi_hw_0239C9AC         @ 023A1D64 10ebffeb
loc_023A1D68:
    strh     fp, [r6, #0x18]          @ 023A1D68 b8b1c6e1
    cmp      sb, #0                   @ 023A1D6C 000059e3
    beq      loc_023A1D88             @ 023A1D70 0400000a
    ldr      r0, [r5]                 @ 023A1D74 000095e5
    mov      r1, r6                   @ 023A1D78 0610a0e1
    add      r0, r0, #0x194           @ 023A1D7C 650f80e2
    add      r0, r0, r8               @ 023A1D80 080080e0
    bl       sub_023A0C48             @ 023A1D84 affbffeb
loc_023A1D88:
    mov      r6, r7                   @ 023A1D88 0760a0e1
    cmp      r7, r4                   @ 023A1D8C 040057e1
    bne      loc_023A1D4C             @ 023A1D90 edffff1a
loc_023A1D94:
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A1D94 f84fbde8
    bx       lr                       @ 023A1D98 1eff2fe1
    .word    0x0380FFF4          @ 023A1D9C

@ ======================================================================
@ wifi_hw_023A1DA0  [arm]  addr=0x023A1DA0 size=0x18  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_023A1DB8, sub_023A0C80
@   - Called from 13 known site(s)
@ ======================================================================
wifi_hw_023A1DA0:
    .arm
    push     {r3, lr}                 @ 023A1DA0 08402de9
    bl       wifi_hw_023A1DB8         @ 023A1DA4 030000eb
    mov      r0, #1                   @ 023A1DA8 0100a0e3
    bl       sub_023A0C80             @ 023A1DAC b3fbffeb
    pop      {r3, lr}                 @ 023A1DB0 0840bde8
    bx       lr                       @ 023A1DB4 1eff2fe1

@ ======================================================================
@ wifi_hw_023A1DB8  [arm]  addr=0x023A1DB8 size=0x74  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0239C6DC, wifi_hw_0239C920
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_023A1DB8:
    .arm
    push     {r4, lr}                 @ 023A1DB8 10402de9
    mov      r4, r0                   @ 023A1DBC 0040a0e1
    add      r0, r4, #0x18            @ 023A1DC0 180084e2
    bl       sub_0239C6DC             @ 023A1DC4 44eaffeb
    strh     r0, [r4, #2]             @ 023A1DC8 b200c4e1
    ldrh     r0, [r4, #2]             @ 023A1DCC b200d4e1
    ldr      r1, [pc, #0x50]          @ 023A1DD0 50109fe5
    cmp      r0, #0xff                @ 023A1DD4 ff0050e3
    moveq    r0, #0                   @ 023A1DD8 0000a003
    strheq   r0, [r4, #2]             @ 023A1DDC b200c401
    ldrh     r0, [r4, #0x14]          @ 023A1DE0 b401d4e1
    ldr      r1, [r1]                 @ 023A1DE4 001091e5
    tst      r0, #0x4000              @ 023A1DE8 010910e3
    ldr      r0, [r1, #0x3ec]         @ 023A1DEC ec0391e5
    strh     r0, [r4, #4]             @ 023A1DF0 b400c4e1
    ldrhne   r0, [r4, #0x12]          @ 023A1DF4 b201d411
    addne    r0, r0, #8               @ 023A1DF8 08008012
    strhne   r0, [r4, #0x12]          @ 023A1DFC b201c411
    mov      r0, r4                   @ 023A1E00 0400a0e1
    bl       wifi_hw_0239C920         @ 023A1E04 c5eaffeb
    ldr      r0, [pc, #0x18]          @ 023A1E08 18009fe5
    sub      r2, r4, #0x10            @ 023A1E0C 102044e2
    ldr      r1, [r0]                 @ 023A1E10 001090e5
    add      r0, r1, #0x188           @ 023A1E14 620f81e2
    add      r1, r1, #0x1a0           @ 023A1E18 1a1e81e2
    bl       #0x33a87e0               @ 023A1E1C 6f1a40eb
    pop      {r4, lr}                 @ 023A1E20 1040bde8
    bx       lr                       @ 023A1E24 1eff2fe1
    .word    0x0380FFF4          @ 023A1E28

@ ======================================================================
@ wifi_hw_023A1E2C  [arm]  addr=0x023A1E2C size=0xF8  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_0239B3B0
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A1E2C:
    .arm
    push     {r3, r4, r5, lr}         @ 023A1E2C 38402de9
    ldr      r0, [pc, #0x7c]          @ 023A1E30 7c009fe5
    ldr      r2, [r0]                 @ 023A1E34 002090e5
    add      r0, r2, #0x54            @ 023A1E38 540082e2
    add      r4, r0, #0x400           @ 023A1E3C 014b80e2
    ldrh     r1, [r4, #2]             @ 023A1E40 b210d4e1
    add      r0, r2, #0x400           @ 023A1E44 010b82e2
    add      r1, r1, #1               @ 023A1E48 011081e2
    strh     r1, [r4, #2]             @ 023A1E4C b210c4e1
    ldrh     r0, [r0, #0x54]          @ 023A1E50 b405d0e1
    mov      r1, #0                   @ 023A1E54 0010a0e3
    cmp      r0, #0                   @ 023A1E58 000050e3
    ldrne    r0, [r4, #8]             @ 023A1E5C 08009415
    strhne   r1, [r0, #4]             @ 023A1E60 b410c011
    bne      loc_023A1EAC             @ 023A1E64 1000001a
    mov      r5, #1                   @ 023A1E68 0150a0e3
    strh     r5, [r4]                 @ 023A1E6C b050c4e1
    ldr      r0, [r4, #8]             @ 023A1E70 080094e5
    strh     r1, [r0]                 @ 023A1E74 b010c0e1
    ldr      r0, [r4, #8]             @ 023A1E78 080094e5
    strh     r1, [r0, #4]             @ 023A1E7C b410c0e1
    bl       sub_0239B3B0             @ 023A1E80 4ae5ffeb
    ldr      r2, [r4, #8]             @ 023A1E84 082094e5
    rsb      r1, r5, #0x4000          @ 023A1E88 011965e2
    strh     r0, [r2, #8]             @ 023A1E8C b800c2e1
    ldr      r0, [r4, #8]             @ 023A1E90 080094e5
    ldr      r2, [pc, #0x1c]          @ 023A1E94 1c209fe5 | HW: WiFi hardware
    and      r0, r0, r1               @ 023A1E98 010000e0
    lsl      r0, r0, #0xf             @ 023A1E9C 8007a0e1
    lsr      r0, r0, #0x10            @ 023A1EA0 2008a0e1
    orr      r0, r0, #0x8000          @ 023A1EA4 020980e3
    strh     r0, [r2]                 @ 023A1EA8 b000c2e1 | HW: WiFi hardware
loc_023A1EAC:
    pop      {r3, r4, r5, lr}         @ 023A1EAC 3840bde8
    bx       lr                       @ 023A1EB0 1eff2fe1
    .word    0x0380FFF4          @ 023A1EB4
    .word    0x048080A8          @ 023A1EB8 | HW: WiFi hardware
    .word    0xE59F0030          @ 023A1EBC
    .word    0xE3A02001          @ 023A1EC0
    .word    0xE5903000          @ 023A1EC4
    .word    0xE2621901          @ 023A1EC8
    .word    0xE2830B01          @ 023A1ECC
    .word    0xE1C02AB4          @ 023A1ED0
    .word    0xE28300A4          @ 023A1ED4
    .word    0xE5902408          @ 023A1ED8
    .word    0xE59F0014          @ 023A1EDC
    .word    0xE0021001          @ 023A1EE0
    .word    0xE1A010A1          @ 023A1EE4
    .word    0xE3811902          @ 023A1EE8
    .word    0xE1C010B0          @ 023A1EEC
    .word    0xE12FFF1E          @ 023A1EF0
    .word    0x0380FFF4          @ 023A1EF4
    .word    0x04808080          @ 023A1EF8 | HW: WiFi hardware
    .word    0xE59F1018          @ 023A1EFC
    .word    0xE59F0018          @ 023A1F00
    .word    0xE5912000          @ 023A1F04
    .word    0xE3A01000          @ 023A1F08
    .word    0xE1C010B0          @ 023A1F0C
    .word    0xE2820B01          @ 023A1F10
    .word    0xE1C01AB4          @ 023A1F14
    .word    0xE12FFF1E          @ 023A1F18
    .word    0x0380FFF4          @ 023A1F1C
    .word    0x04808080          @ 023A1F20 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_023A1F24  [arm]  addr=0x023A1F24 size=0xBC  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0239B3B0, sub_0239AF6C, wifi_ram_write8
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A1F24:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A1F24 f84f2de9
    ldr      r0, [pc, #0x344]         @ 023A1F28 44039fe5
    mov      r7, #0                   @ 023A1F2C 0070a0e3
    ldr      r0, [r0]                 @ 023A1F30 000090e5
    mov      fp, r7                   @ 023A1F34 07b0a0e1
    ldr      r8, [r0, #0x4ac]         @ 023A1F38 ac8490e5
    add      r5, r0, #0x31c           @ 023A1F3C c75f80e2
    strh     r7, [r8]                 @ 023A1F40 b070c8e1
    strh     r7, [r8, #2]             @ 023A1F44 b270c8e1
    strh     r7, [r8, #4]             @ 023A1F48 b470c8e1
    strh     r7, [r8, #6]             @ 023A1F4C b670c8e1
    add      r6, r0, #0x344           @ 023A1F50 d16f80e2
    bl       sub_0239B3B0             @ 023A1F54 15e5ffeb
    strh     r0, [r8, #8]             @ 023A1F58 b800c8e1
    mov      r0, #0x80                @ 023A1F5C 8000a0e3
    strh     r0, [r8, #0xc]           @ 023A1F60 bc00c8e1
    add      r2, r5, #8               @ 023A1F64 082085e2
    ldr      r1, [pc, #0x308]         @ 023A1F68 08139fe5
    strh     r7, [r8, #0xe]           @ 023A1F6C be70c8e1
    add      r0, r8, #0x10            @ 023A1F70 100088e2
    mov      r3, r2                   @ 023A1F74 0230a0e1
    bl       sub_0239AF6C             @ 023A1F78 fbe3ffeb
    strh     r7, [r8, #0x22]          @ 023A1F7C b272c8e1
    add      sl, r8, #0x24            @ 023A1F80 24a088e2
    str      r7, [r8, #0x24]          @ 023A1F84 247088e5
    str      r7, [sl, #4]             @ 023A1F88 04708ae5
    ldrh     r0, [r6, #0x6e]          @ 023A1F8C be06d6e1
    add      sb, sl, #0xc             @ 023A1F90 0c908ae2
    strh     r0, [sl, #8]             @ 023A1F94 b800cae1
    ldrh     r0, [r6, #0x7c]          @ 023A1F98 bc07d6e1
    strh     r0, [sl, #0xa]           @ 023A1F9C ba00cae1
    ldrh     r0, [r5, #0x1e]          @ 023A1FA0 be01d5e1
    lsl      r0, r0, #0x1f            @ 023A1FA4 800fa0e1
    lsrs     r0, r0, #0x1f            @ 023A1FA8 a00fb0e1
    bne      loc_023A2020             @ 023A1FAC 1b00001a
    sub      r0, sb, sl               @ 023A1FB0 0a0049e0
    strh     r0, [r6, #0x92]          @ 023A1FB4 b209c6e1
    mov      r0, sb                   @ 023A1FB8 0900a0e1
    mov      r1, r7                   @ 023A1FBC 0710a0e1
    bl       wifi_ram_write8          @ 023A1FC0 d6e6ffeb
    ldrh     r1, [r6, #0x1e]          @ 023A1FC4 be11d6e1
    add      r0, sb, #1               @ 023A1FC8 010089e2
    and      r1, r1, #0xff            @ 023A1FCC ff1001e2
    add      sb, sb, #2               @ 023A1FD0 029089e2
    bl       wifi_ram_write8          @ 023A1FD4 d1e6ffeb
    add      r4, r6, #0x20            @ 023A1FD8 204086e2
    b        loc_023A1FFC             @ 023A1FDC 060000ea

@ ======================================================================
@ wifi_hw_023A1FE0  [arm]  addr=0x023A1FE0 size=0x1D4  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_ram_read8, wifi_ram_write8, wifi_hw_023A1FE0, sub_023A2DC0
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A1FE0:
    .arm
    add      r0, r4, r7               @ 023A1FE0 070084e0
    bl       wifi_ram_read8           @ 023A1FE4 d8e6ffeb
    mov      r1, r0                   @ 023A1FE8 0010a0e1
    mov      r0, sb                   @ 023A1FEC 0900a0e1
    bl       wifi_ram_write8          @ 023A1FF0 cae6ffeb
    add      sb, sb, #1               @ 023A1FF4 019089e2
    add      r7, r7, #1               @ 023A1FF8 017087e2
loc_023A1FFC:
    ldrh     r0, [r6, #0x1e]          @ 023A1FFC be01d6e1
    cmp      r7, r0                   @ 023A2000 000057e1
    blo      wifi_hw_023A1FE0         @ 023A2004 f5ffff3a
    mvn      r0, #0                   @ 023A2008 0000e0e3
    sub      r0, r0, r7               @ 023A200C 070040e0
    add      r0, sb, r0               @ 023A2010 000089e0
    and      r1, r7, #0xff            @ 023A2014 ff1007e2
    bl       wifi_ram_write8          @ 023A2018 c0e6ffeb
    b        loc_023A2024             @ 023A201C 000000ea
loc_023A2020:
    strh     r7, [r6, #0x92]          @ 023A2020 b279c6e1
loc_023A2024:
    mov      r0, sb                   @ 023A2024 0900a0e1
    bl       sub_023A2DC0             @ 023A2028 640300eb
    add      sb, sb, r0               @ 023A202C 009089e0
    mov      r0, sb                   @ 023A2030 0900a0e1
    mov      r1, #3                   @ 023A2034 0310a0e3
    bl       wifi_ram_write8          @ 023A2038 b8e6ffeb
    add      r0, sb, #1               @ 023A203C 010089e2
    mov      r1, #1                   @ 023A2040 0110a0e3
    bl       wifi_ram_write8          @ 023A2044 b5e6ffeb
    ldrh     r1, [r6, #0x7a]          @ 023A2048 ba17d6e1
    add      r0, sb, #2               @ 023A204C 020089e2
    and      r1, r1, #0xff            @ 023A2050 ff1001e2
    bl       wifi_ram_write8          @ 023A2054 b1e6ffeb
    add      r0, sb, #3               @ 023A2058 030089e2
    sub      r1, r0, sl               @ 023A205C 0a1040e0
    strh     r1, [r6, #0x94]          @ 023A2060 b419c6e1
    ldrh     r2, [r6, #0x94]          @ 023A2064 b429d6e1
    ldr      r1, [pc, #0x20c]         @ 023A2068 0c129fe5 | HW: WiFi hardware
    add      r2, r2, #2               @ 023A206C 022082e2
    mov      r4, #5                   @ 023A2070 0540a0e3
    strh     r2, [r1]                 @ 023A2074 b020c1e1 | HW: WiFi hardware
    mov      r1, r4                   @ 023A2078 0410a0e1
    bl       wifi_ram_write8          @ 023A207C a7e6ffeb
    mov      r1, r4                   @ 023A2080 0410a0e1
    add      r0, sb, #4               @ 023A2084 040089e2
    bl       wifi_ram_write8          @ 023A2088 a4e6ffeb
    add      r0, sb, #5               @ 023A208C 050089e2
    mov      r1, fp                   @ 023A2090 0b10a0e1
    bl       wifi_ram_write8          @ 023A2094 a1e6ffeb
    ldrh     r1, [r6, #0x74]          @ 023A2098 b417d6e1
    add      r0, sb, #6               @ 023A209C 060089e2
    and      r1, r1, #0xff            @ 023A20A0 ff1001e2
    bl       wifi_ram_write8          @ 023A20A4 9de6ffeb
    add      r0, sb, #7               @ 023A20A8 070089e2
    mov      r1, fp                   @ 023A20AC 0b10a0e1
    bl       wifi_ram_write8          @ 023A20B0 9ae6ffeb
    add      r0, sb, #8               @ 023A20B4 080089e2
    mov      r1, fp                   @ 023A20B8 0b10a0e1
    bl       wifi_ram_write8          @ 023A20BC 97e6ffeb
    add      r0, sb, #9               @ 023A20C0 090089e2
    mov      r1, fp                   @ 023A20C4 0b10a0e1
    bl       wifi_ram_write8          @ 023A20C8 94e6ffeb
    add      r0, sb, #0xa             @ 023A20CC 0a0089e2
    sub      r1, r0, sl               @ 023A20D0 0a1040e0
    strh     r1, [r6, #0x96]          @ 023A20D4 b619c6e1
    ldrh     r2, [r6, #0x96]          @ 023A20D8 b629d6e1
    mov      r1, #0xdd                @ 023A20DC dd10a0e3
    and      r2, r2, #1               @ 023A20E0 012002e2
    strh     r2, [r6, #0xa2]          @ 023A20E4 b22ac6e1
    bl       wifi_ram_write8          @ 023A20E8 8ce6ffeb
    ldrh     r1, [r6, #0xa0]          @ 023A20EC b01ad6e1
    add      r0, sb, #0xb             @ 023A20F0 0b0089e2
    add      r1, r1, #8               @ 023A20F4 081081e2
    and      r1, r1, #0xff            @ 023A20F8 ff1001e2
    bl       wifi_ram_write8          @ 023A20FC 87e6ffeb
    add      r0, sb, #0xc             @ 023A2100 0c0089e2
    mov      r1, fp                   @ 023A2104 0b10a0e1
    bl       wifi_ram_write8          @ 023A2108 84e6ffeb
    add      r0, sb, #0xd             @ 023A210C 0d0089e2
    mov      r1, #9                   @ 023A2110 0910a0e3
    bl       wifi_ram_write8          @ 023A2114 81e6ffeb
    add      r0, sb, #0xe             @ 023A2118 0e0089e2
    mov      r1, #0xbf                @ 023A211C bf10a0e3
    bl       wifi_ram_write8          @ 023A2120 7ee6ffeb
    mov      r1, fp                   @ 023A2124 0b10a0e1
    add      r0, sb, #0xf             @ 023A2128 0f0089e2
    bl       wifi_ram_write8          @ 023A212C 7be6ffeb
    ldrh     r0, [r6, #0xe]           @ 023A2130 be00d6e1
    cmp      r0, #1                   @ 023A2134 010050e3
    bne      loc_023A2160             @ 023A2138 0800001a
    ldrh     r1, [r5, #0x20]          @ 023A213C b012d5e1
    add      r0, sb, #0x10            @ 023A2140 100089e2
    and      r1, r1, #0xff            @ 023A2144 ff1001e2
    bl       wifi_ram_write8          @ 023A2148 74e6ffeb
    ldrh     r1, [r5, #0x20]          @ 023A214C b012d5e1
    add      r0, sb, #0x11            @ 023A2150 110089e2
    asr      r1, r1, #8               @ 023A2154 4114a0e1
    and      r1, r1, #0xff            @ 023A2158 ff1001e2
    b        loc_023A2178             @ 023A215C 050000ea
loc_023A2160:
    mov      r4, #0xff                @ 023A2160 ff40a0e3
    mov      r1, r4                   @ 023A2164 0410a0e1
    add      r0, sb, #0x10            @ 023A2168 100089e2
    bl       wifi_ram_write8          @ 023A216C 6be6ffeb
    add      r0, sb, #0x11            @ 023A2170 110089e2
    mov      r1, r4                   @ 023A2174 0410a0e1
loc_023A2178:
    add      sb, sb, #0x12            @ 023A2178 129089e2
    bl       wifi_ram_write8          @ 023A217C 67e6ffeb
    ldr      r1, [pc, #0xf8]          @ 023A2180 f8109fe5
    mov      r0, sb                   @ 023A2184 0900a0e1
    ldrh     r4, [r1]                 @ 023A2188 b040d1e1
    and      r1, r4, #0xff            @ 023A218C ff1004e2
    bl       wifi_ram_write8          @ 023A2190 62e6ffeb
    lsr      r1, r4, #8               @ 023A2194 2414a0e1
    add      r0, sb, #1               @ 023A2198 010089e2
    and      r1, r1, #0xff            @ 023A219C ff1001e2
    add      sb, sb, #2               @ 023A21A0 029089e2
    bl       wifi_ram_write8          @ 023A21A4 5de6ffeb
    ldr      r4, [r6, #0x9c]          @ 023A21A8 9c4096e5
    mov      r5, #0                   @ 023A21AC 0050a0e3
    b        loc_023A21D4             @ 023A21B0 070000ea

