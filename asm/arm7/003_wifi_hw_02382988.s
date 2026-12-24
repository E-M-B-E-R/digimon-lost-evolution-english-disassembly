@ FILE 003_wifi_hw_02382988.s  addr=0x02382988-0x0238414C  category=wifi_hw
@ Mostly: WiFi hardware access. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ wifi_hw_02382988  [arm]  addr=0x02382988 size=0x1C4  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_02382988:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02382988 f84f2de9
    ldr      fp, [pc, #0x1b0]         @ 0238298C b0b19fe5
    mov      sl, #2                   @ 02382990 02a0a0e3
    ldr      r1, [fp]                 @ 02382994 00109be5
    mov      r5, #0                   @ 02382998 0050a0e3
    add      r0, r1, #0x2c            @ 0238299C 2c0081e2
    add      r8, r0, #0x400           @ 023829A0 018b80e2
    ldr      r0, [pc, #0x19c]         @ 023829A4 9c019fe5 | HW: WiFi hardware
    add      r7, r1, #0x344           @ 023829A8 d17f81e2
    add      r4, r0, #0x6e            @ 023829AC 6e4080e2 | HW: WiFi hardware
loc_023829B0:
    mov      r0, #0x14                @ 023829B0 1400a0e3
    lsl      r6, sl, #2               @ 023829B4 0a61a0e1
    mla      sb, sl, r0, r8           @ 023829B8 9a8029e0
    add      r0, r6, #0x4800000       @ 023829BC 120586e2
    add      r0, r0, #0x8000          @ 023829C0 020980e2
    ldrh     r0, [r0, #0xa0]          @ 023829C4 b00ad0e1
    tst      r0, #0x8000              @ 023829C8 020910e3
    bne      loc_02382B34             @ 023829CC 5800001a
    ldrh     r0, [sb]                 @ 023829D0 b000d9e1
    cmp      r0, #0                   @ 023829D4 000050e3
    beq      loc_02382B34             @ 023829D8 5500000a
    ldr      r1, [sb, #0xc]           @ 023829DC 0c1099e5
    cmp      r1, #0                   @ 023829E0 000051e3
    beq      loc_02382B14             @ 023829E4 4a00000a
    ldr      r0, [sb, #8]             @ 023829E8 080099e5
    ldrh     r0, [r0]                 @ 023829EC b000d0e1
    strh     r0, [r1, #8]             @ 023829F0 b800c1e1
    ldr      r1, [sb, #8]             @ 023829F4 081099e5
    ldr      r0, [sb, #0xc]           @ 023829F8 0c0099e5
    ldrh     r1, [r1, #0xc]           @ 023829FC bc10d1e1
    strh     r1, [r0, #0x14]          @ 02382A00 b411c0e1
    ldr      r0, [sb, #8]             @ 02382A04 080099e5
    ldrh     r1, [r0, #0xc]           @ 02382A08 bc10d0e1
    tst      r1, #0x4000              @ 02382A0C 010911e3
    beq      loc_02382AEC             @ 02382A10 3500000a
    ldr      r1, [fp]                 @ 02382A14 00109be5
    add      r1, r1, #0x600           @ 02382A18 061c81e2
    ldrh     r1, [r1, #0x94]          @ 02382A1C b419d1e1
    tst      r1, #8                   @ 02382A20 080011e3
    beq      loc_02382ACC             @ 02382A24 2800000a
    ldrh     r1, [r0, #0xa]           @ 02382A28 ba10d0e1
    add      r2, r0, #0xc             @ 02382A2C 0c2080e2
    add      r1, r2, r1               @ 02382A30 011082e0
    sub      r1, r1, #7               @ 02382A34 071041e2
    bic      r2, r1, #1               @ 02382A38 0120c1e3
    ldrh     r1, [r2]                 @ 02382A3C b010d2e1
    cmp      r1, #0                   @ 02382A40 000051e3
    ldrheq   r1, [r2, #2]             @ 02382A44 b210d201
    cmpeq    r1, #0                   @ 02382A48 00005103
    bne      loc_02382ACC             @ 02382A4C 1e00001a
    ldr      r0, [pc, #0xf0]          @ 02382A50 f0009fe5 | HW: WiFi hardware
    mov      r1, #0x8000              @ 02382A54 0219a0e3
    strh     r5, [r0]                 @ 02382A58 b050c0e1 | HW: WiFi hardware
    strh     r1, [r0]                 @ 02382A5C b010c0e1 | HW: WiFi hardware
    ldrh     r0, [r7, #0xba]          @ 02382A60 ba0bd7e1
    add      r0, r0, #1               @ 02382A64 010080e2
    strh     r0, [r7, #0xba]          @ 02382A68 ba0bc7e1
    ldr      r0, [sb, #0xc]           @ 02382A6C 0c0099e5
    bl       #0x1379418               @ 02382A70 68dabfeb
    cmp      r0, #0                   @ 02382A74 000050e3
    ldreq    r0, [sb, #0xc]           @ 02382A78 0c009905
    strheq   r5, [r0, #0xc]           @ 02382A7C bc50c001
    ldrheq   r0, [r6, r4]             @ 02382A80 b4009601
    orreq    r0, r0, #0x8000          @ 02382A84 02098003
    strheq   r0, [r6, r4]             @ 02382A88 b4008601
    beq      loc_02382B34             @ 02382A8C 2800000a
    ldr      r2, [sb, #0xc]           @ 02382A90 0c2099e5
    mov      r0, #2                   @ 02382A94 0200a0e3
    strh     r0, [r2, #8]             @ 02382A98 b800c2e1
    ldrh     r0, [sb, #4]             @ 02382A9C b400d9e1
    mov      r1, #1                   @ 02382AA0 0110a0e3
    add      r0, r0, #1               @ 02382AA4 010080e2
    strh     r0, [sb, #4]             @ 02382AA8 b400c9e1
    ldrh     r0, [r8, #0xae]          @ 02382AAC be0ad8e1
    add      r0, r0, #1               @ 02382AB0 010080e2
    strh     r0, [r8, #0xae]          @ 02382AB4 be0ac8e1
    ldr      r0, [sb, #0xc]           @ 02382AB8 0c0099e5
    ldr      r2, [sb, #0x10]          @ 02382ABC 102099e5
    mov      lr, pc                   @ 02382AC0 0fe0a0e1
    bx       r2                       @ 02382AC4 12ff2fe1
    .word    0xEA000019          @ 02382AC8
loc_02382ACC:
    ldrh     r0, [r0, #4]             @ 02382ACC b400d0e1
    ldr      r2, [sb, #0xc]           @ 02382AD0 0c2099e5
    and      r0, r0, #0xff            @ 02382AD4 ff0000e2
    lsl      r0, r0, #0x10            @ 02382AD8 0008a0e1
    ldrh     r1, [r2, #0xc]           @ 02382ADC bc10d2e1
    add      r0, r1, r0, lsr #16      @ 02382AE0 200881e0
    strh     r0, [r2, #0xc]           @ 02382AE4 bc00c2e1
    b        loc_02382AFC             @ 02382AE8 030000ea
loc_02382AEC:
    ldrh     r1, [r0, #4]             @ 02382AEC b410d0e1
    ldr      r0, [sb, #0xc]           @ 02382AF0 0c0099e5
    and      r1, r1, #0xff            @ 02382AF4 ff1001e2
    strh     r1, [r0, #0xc]           @ 02382AF8 bc10c0e1
loc_02382AFC:
    ldrh     r0, [sb, #4]             @ 02382AFC b400d9e1
    mov      r1, #2                   @ 02382B00 0210a0e3
    add      r0, r0, #1               @ 02382B04 010080e2
    strh     r0, [sb, #4]             @ 02382B08 b400c9e1
    ldr      r0, [sb, #0xc]           @ 02382B0C 0c0099e5
    b        loc_02382B28             @ 02382B10 040000ea
loc_02382B14:
    ldrh     r0, [sb, #4]             @ 02382B14 b400d9e1
    mov      r1, #3                   @ 02382B18 0310a0e3
    add      r0, r0, #1               @ 02382B1C 010080e2
    strh     r0, [sb, #4]             @ 02382B20 b400c9e1
    ldr      r0, [sb, #8]             @ 02382B24 080099e5
loc_02382B28:
    ldr      r2, [sb, #0x10]          @ 02382B28 102099e5
    mov      lr, pc                   @ 02382B2C 0fe0a0e1
    bx       r2                       @ 02382B30 12ff2fe1
loc_02382B34:
    subs     sl, sl, #1               @ 02382B34 01a05ae2
    bpl      loc_023829B0             @ 02382B38 9cffff5a
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02382B3C f84fbde8
    bx       lr                       @ 02382B40 1eff2fe1
    .word    0x0380FFF4          @ 02382B44
    .word    0x04808032          @ 02382B48 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_02382B4C  [arm]  addr=0x02382B4C size=0x38  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_02382B84
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_02382B4C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02382B4C f84f2de9
    ldr      r5, [pc, #0x2e4]         @ 02382B50 e4529fe5
    ldr      fp, [pc, #0x2e4]         @ 02382B54 e4b29fe5 | HW: WiFi hardware
    ldr      r4, [r5]                 @ 02382B58 004095e5
    add      r0, r4, #0xdc            @ 02382B5C dc0084e2
    add      r6, r0, #0x400           @ 02382B60 016b80e2
loc_02382B64:
    ldrh     r7, [fp]                 @ 02382B64 b070dbe1 | HW: WiFi hardware
    ldrh     r0, [r6, #4]             @ 02382B68 b400d6e1
    cmp      r7, r0                   @ 02382B6C 000057e1
    beq      loc_02382E34             @ 02382B70 af00000a
    ldr      r0, [pc, #0x2c8]         @ 02382B74 c8029fe5
    cmp      r7, r0                   @ 02382B78 000057e1
    blo      wifi_hw_02382B84         @ 02382B7C 0000003a
    bl       #0x13733f8               @ 02382B80 1cc2bfeb

@ ======================================================================
@ wifi_hw_02382B84  [arm]  addr=0x02382B84 size=0x288  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_023828B4, irq_02382FDC, irq_02380BF4, irq_02380808, irq_02380B74
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_02382B84:
    .arm
    lsl      r7, r7, #1               @ 02382B84 8770a0e1
    add      r0, r7, #0x4000          @ 02382B88 010987e2
    add      r8, r0, #0x4800000       @ 02382B8C 128580e2
    add      r0, r8, #2               @ 02382B90 020088e2
    bl       wifi_hw_023828B4         @ 02382B94 46ffffeb
    add      r1, r7, #0x4800000       @ 02382B98 121587e2
    add      r1, r1, #0x4000          @ 02382B9C 011981e2
    ldrh     r2, [r1]                 @ 02382BA0 b020d1e1
    ldr      r1, [pc, #0x29c]         @ 02382BA4 9c129fe5
    ldrh     r7, [r0]                 @ 02382BA8 b070d0e1
    cmp      r2, r1                   @ 02382BAC 010052e1
    strheq   r7, [fp]                 @ 02382BB0 b070cb01
    beq      loc_02382B64             @ 02382BB4 eaffff0a
    add      r0, r8, #8               @ 02382BB8 080088e2
    bl       wifi_hw_023828B4         @ 02382BBC 3cffffeb
    ldrh     r1, [r0]                 @ 02382BC0 b010d0e1
    mov      r0, r8                   @ 02382BC4 0800a0e1
    bl       irq_02382FDC             @ 02382BC8 030100eb
    movs     sb, r0                   @ 02382BCC 0090b0e1
    strh     r7, [fp]                 @ 02382BD0 b070cbe1
    bne      loc_02382BFC             @ 02382BD4 0800001a
    ldrh     r0, [r8]                 @ 02382BD8 b000d8e1
    and      r0, r0, #0xf             @ 02382BDC 0f0000e2
    cmp      r0, #0xc                 @ 02382BE0 0c0050e3
    bne      loc_02382BF0             @ 02382BE4 0100001a
    mov      r0, #0x10                @ 02382BE8 1000a0e3
    b        loc_02382BF4             @ 02382BEC 000000ea
loc_02382BF0:
    mov      r0, #8                   @ 02382BF0 0800a0e3
loc_02382BF4:
    bl       #0x1374280               @ 02382BF4 a1c5bfeb
    b        loc_02382B64             @ 02382BF8 d9ffffea
loc_02382BFC:
    ldr      r0, [r5]                 @ 02382BFC 000095e5
    add      r0, r0, #0x600           @ 02382C00 060c80e2
    ldrh     r0, [r0, #0x94]          @ 02382C04 b409d0e1
    tst      r0, #8                   @ 02382C08 080010e3
    beq      loc_02382C20             @ 02382C0C 0300000a
    ldrh     r0, [sb, #0x14]          @ 02382C10 b401d9e1
    tst      r0, #0x4000              @ 02382C14 010910e3
    movne    r0, #0                   @ 02382C18 0000a013
    strhne   r0, [r6, #2]             @ 02382C1C b200c611
loc_02382C20:
    ldrh     r0, [sb, #8]             @ 02382C20 b800d9e1
    mov      sl, #1                   @ 02382C24 01a0a0e3
    mov      r7, sl                   @ 02382C28 0a70a0e1
    tst      r0, #0x200               @ 02382C2C 020c10e3
    beq      loc_02382C78             @ 02382C30 1000000a
    ldrh     r0, [sb, #0x14]          @ 02382C34 b401d9e1
    lsl      r0, r0, #0x15            @ 02382C38 800aa0e1
    lsr      r0, r0, #0x1f            @ 02382C3C a00fa0e1
    cmp      r0, #1                   @ 02382C40 010050e3
    beq      loc_02382C58             @ 02382C44 0300000a
    ldrh     r0, [sb, #0x2a]          @ 02382C48 ba02d9e1
    lsl      r0, r0, #0x1c            @ 02382C4C 000ea0e1
    lsrs     r0, r0, #0x1c            @ 02382C50 200eb0e1
    beq      loc_02382DD8             @ 02382C54 5f00000a
loc_02382C58:
    add      r0, r4, #0x188           @ 02382C58 620f84e2
    add      r1, r4, #0x1e8           @ 02382C5C 7a1f84e2
    sub      r2, sb, #0x10            @ 02382C60 102049e2
    mov      r7, #0                   @ 02382C64 0070a0e3
    bl       irq_02380BF4             @ 02382C68 e1f7ffeb
    mov      r0, #2                   @ 02382C6C 0200a0e3
    mov      r1, #9                   @ 02382C70 0910a0e3
    b        loc_02382D20             @ 02382C74 290000ea
loc_02382C78:
    and      r0, r0, #0xf             @ 02382C78 0f0000e2
    cmp      r0, #0xf                 @ 02382C7C 0f0050e3
    bhi      loc_02382DD8             @ 02382C80 5400008a
    add      r0, pc, r0, lsl #1       @ 02382C84 80008fe0
    ldrh     r0, [r0, #4]             @ 02382C88 b400d0e1
    add      pc, pc, r0               @ 02382C8C 00f08fe0
    .word    0x004C0064          @ 02382C90
    .word    0x01440144          @ 02382C94
    .word    0x00940144          @ 02382C98
    .word    0x01440144          @ 02382C9C
    .word    0x0144001C          @ 02382CA0
    .word    0x01440144          @ 02382CA4
    .word    0x011400CC          @ 02382CA8
    .word    0x00AC00AC          @ 02382CAC
    .word    0xE1D901B4          @ 02382CB0
    .word    0xE200000F          @ 02382CB4
    .word    0xE3500008          @ 02382CB8
    .word    0x1A000045          @ 02382CBC
    .word    0xE2840F62          @ 02382CC0
    .word    0xE2841F71          @ 02382CC4
    .word    0xE2492010          @ 02382CC8
    .word    0xE3A07000          @ 02382CCC
    .word    0xEBFFF7C7          @ 02382CD0
    .word    0xE3A00002          @ 02382CD4
    .word    0xE3A01006          @ 02382CD8
    .word    0xEAFFFFE4          @ 02382CDC
    .word    0xE1D901B4          @ 02382CE0
    .word    0xE3500080          @ 02382CE4
    .word    0x1A00003A          @ 02382CE8
    .word    0xE1A00009          @ 02382CEC
    .word    0xEBBFE327          @ 02382CF0
    .word    0xEA000037          @ 02382CF4
    .word    0xE1D901B4          @ 02382CF8
    .word    0xE310000F          @ 02382CFC
    .word    0x1A000034          @ 02382D00
    .word    0xE2840F62          @ 02382D04
    .word    0xE2841F77          @ 02382D08
    .word    0xE2492010          @ 02382D0C
    .word    0xE3A07000          @ 02382D10
    .word    0xEBFFF7B6          @ 02382D14
    .word    0xE1A0000A          @ 02382D18
    .word    0xE3A01007          @ 02382D1C
loc_02382D20:
    bl       irq_02380808             @ 02382D20 b8f6ffeb
    b        loc_02382DD8             @ 02382D24 2b0000ea
    .word    0xE1D911B4          @ 02382D28
    .word    0xE26A0B3A          @ 02382D2C
    .word    0xE0010000          @ 02382D30
    .word    0xE35000A4          @ 02382D34
    .word    0x1A000026          @ 02382D38
    .word    0xEAFFFFF0          @ 02382D3C
    .word    0xE1D911B4          @ 02382D40
    .word    0xE59F0100          @ 02382D44
    .word    0xE0010000          @ 02382D48
    .word    0xE3500F46          @ 02382D4C
    .word    0x1A000020          @ 02382D50
    .word    0xE1A00009          @ 02382D54
    .word    0xEBBFE26D          @ 02382D58
    .word    0xEA00001D          @ 02382D5C
    .word    0xE1D911B4          @ 02382D60
    .word    0xE26A0B3A          @ 02382D64
    .word    0xE0010000          @ 02382D68
    .word    0xE3500F8A          @ 02382D6C
    .word    0x1A000018          @ 02382D70
    .word    0xE5950000          @ 02382D74
    .word    0xE2800C03          @ 02382D78
    .word    0xE1D005B4          @ 02382D7C
    .word    0xE3500000          @ 02382D80
    .word    0x059F00C4          @ 02382D84
    .word    0x01C0A0B0          @ 02382D88
    .word    0xE5952000          @ 02382D8C
    .word    0xE1A00009          @ 02382D90
    .word    0xE59215B0          @ 02382D94
    .word    0xE2811001          @ 02382D98
    .word    0xE58215B0          @ 02382D9C
    .word    0xEBBFE1F7          @ 02382DA0
    .word    0xEA00000A          @ 02382DA4
    .word    0xE1D911B4          @ 02382DA8
    .word    0xE26A0B3A          @ 02382DAC
    .word    0xE0010000          @ 02382DB0
    .word    0xE3500F86          @ 02382DB4
    .word    0x1A000006          @ 02382DB8
    .word    0xE5952000          @ 02382DBC
    .word    0xE1A00009          @ 02382DC0
    .word    0xE59215B4          @ 02382DC4
    .word    0xE2811001          @ 02382DC8
    .word    0xE58215B4          @ 02382DCC
    .word    0xEBBFE2BA          @ 02382DD0
    .word    0xE1A07000          @ 02382DD4
loc_02382DD8:
    cmp      r7, #0                   @ 02382DD8 000057e3
    beq      loc_02382DEC             @ 02382DDC 0200000a
    add      r0, r4, #0x188           @ 02382DE0 620f84e2
    sub      r1, sb, #0x10            @ 02382DE4 101049e2
    bl       irq_02380B74             @ 02382DE8 61f7ffeb
loc_02382DEC:
    ldr      r0, [r5]                 @ 02382DEC 000095e5
    add      r0, r0, #0x600           @ 02382DF0 060c80e2
    ldrh     r0, [r0, #0x94]          @ 02382DF4 b409d0e1
    tst      r0, #1                   @ 02382DF8 010010e3
    beq      loc_02382B64             @ 02382DFC 58ffff0a
    ldr      r2, [pc, #0x40]          @ 02382E00 40209fe5
    ldr      r1, [pc, #0x48]          @ 02382E04 48109fe5 | HW: WiFi hardware
    mov      r3, #0                   @ 02382E08 0030a0e3

@ ======================================================================
@ sub_02382E0C  [arm]  addr=0x02382E0C size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02382E0C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02382E0C:
    .arm
    cmp      r8, r1                   @ 02382E0C 010058e1
    ldrhs    r0, [r5]                 @ 02382E10 00009525
    add      r3, r3, #1               @ 02382E14 013083e2
    addhs    r0, r0, #0x300           @ 02382E18 030c8022
    ldrhhs   r0, [r0, #0xde]          @ 02382E1C be0dd021
    subhs    r8, r8, r0               @ 02382E20 00804820
    cmp      r3, #7                   @ 02382E24 070053e3
    strh     r2, [r8], #2             @ 02382E28 b220c8e0
    blo      sub_02382E0C             @ 02382E2C f6ffff3a
    b        loc_02382B64             @ 02382E30 4bffffea
loc_02382E34:
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02382E34 f84fbde8
    bx       lr                       @ 02382E38 1eff2fe1
    .word    0x0380FFF4          @ 02382E3C
    .word    0x0480805A          @ 02382E40 | HW: WiFi hardware
    .word    0x000008C6          @ 02382E44
    .word    0x0000FFFF          @ 02382E48
    .word    0x0000E7BF          @ 02382E4C
    .word    0x0480803C          @ 02382E50 | HW: WiFi hardware
    .word    0x04805F60          @ 02382E54 | HW: WiFi hardware

@ ======================================================================
@ sub_02382E58  [arm]  addr=0x02382E58 size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_hw_02382B4C, irq_02380FB4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02382E58:
    .arm
    push     {r3, r4, r5, lr}         @ 02382E58 38402de9
    ldr      r4, [pc, #0xb8]          @ 02382E5C b8409fe5
    ldr      r0, [r4]                 @ 02382E60 000094e5
    add      r0, r0, #0x2c            @ 02382E64 2c0080e2
    add      r5, r0, #0x400           @ 02382E68 015b80e2
    ldrh     r0, [r5, #0x3c]          @ 02382E6C bc03d5e1
    cmp      r0, #0                   @ 02382E70 000050e3
    beq      loc_02382F14             @ 02382E74 2600000a
    ldr      r1, [r5, #0x90]          @ 02382E78 901095e5
    ldr      r0, [r5, #0x44]          @ 02382E7C 440095e5
    ldrh     r1, [r1, #0x10]          @ 02382E80 b011d1e1
    ldrh     r0, [r0, #2]             @ 02382E84 b200d0e1
    cmp      r1, r0                   @ 02382E88 000051e1
    beq      loc_02382E94             @ 02382E8C 0000000a
    bl       wifi_hw_02382B4C         @ 02382E90 2dffffeb
loc_02382E94:
    ldr      r0, [r5, #0x44]          @ 02382E94 440095e5
    ldr      r1, [r4]                 @ 02382E98 001094e5
    ldrh     r0, [r0, #4]             @ 02382E9C b400d0e1
    ands     r2, r0, #0xff            @ 02382EA0 ff2010e2
    ldr      r0, [r1, #0x5a4]         @ 02382EA4 a40591e5
    addne    r0, r0, r2               @ 02382EA8 02008010
    addeq    r0, r0, #1               @ 02382EAC 01008002
    str      r0, [r1, #0x5a4]         @ 02382EB0 a40581e5
    ldrh     r1, [r5, #0x40]          @ 02382EB4 b014d5e1
    mov      r0, #0                   @ 02382EB8 0000a0e3
    add      r1, r1, #1               @ 02382EBC 011081e2
    strh     r1, [r5, #0x40]          @ 02382EC0 b014c5e1
    ldr      r3, [r5, #0x90]          @ 02382EC4 903095e5
    ldr      r1, [r5, #0x44]          @ 02382EC8 441095e5
    ldrh     r2, [r3, #0x10]          @ 02382ECC b021d3e1
    ldrh     r1, [r1, #2]             @ 02382ED0 b210d1e1
    eor      r1, r2, r1               @ 02382ED4 011022e0
    strh     r1, [r3, #0x12]          @ 02382ED8 b211c3e1
    ldr      r1, [r5, #0x90]          @ 02382EDC 901095e5
    ldrh     r1, [r1, #0x10]          @ 02382EE0 b011d1e1
    strh     r1, [r5, #0xa0]          @ 02382EE4 b01ac5e1
    strh     r0, [r5, #0x3c]          @ 02382EE8 bc03c5e1
    ldr      r0, [r4]                 @ 02382EEC 000094e5
    add      r0, r0, #0x300           @ 02382EF0 030c80e2
    ldrh     r0, [r0, #0xea]          @ 02382EF4 ba0ed0e1
    cmp      r0, #0                   @ 02382EF8 000050e3
    beq      loc_02382F04             @ 02382EFC 0000000a
    bl       #0x13730e8               @ 02382F00 78c0bfeb
loc_02382F04:
    ldr      r0, [r4]                 @ 02382F04 000094e5
    ldr      r1, [r5, #0x90]          @ 02382F08 901095e5
    add      r0, r0, #0x188           @ 02382F0C 620f80e2
    bl       irq_02380FB4             @ 02382F10 27f8ffeb
loc_02382F14:
    pop      {r3, r4, r5, lr}         @ 02382F14 3840bde8
    bx       lr                       @ 02382F18 1eff2fe1
    .word    0x0380FFF4          @ 02382F1C

@ ======================================================================
@ wifi_hw_02382F20  [arm]  addr=0x02382F20 size=0xBC  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_02382F20:
    .arm
    push     {r4, lr}                 @ 02382F20 10402de9
    ldr      r0, [pc, #0xa4]          @ 02382F24 a4009fe5
    ldr      r2, [pc, #0xa4]          @ 02382F28 a4209fe5 | HW: WiFi hardware
    ldr      r1, [r0]                 @ 02382F2C 001090e5
    ldrh     r0, [r2]                 @ 02382F30 b000d2e1 | HW: WiFi hardware
    add      r4, r1, #0x17c           @ 02382F34 5f4f81e2
    cmp      r0, #0                   @ 02382F38 000050e3
    bne      loc_02382F5C             @ 02382F3C 0600001a
    ldrh     r0, [r4, #0x38]          @ 02382F40 b803d4e1
    cmp      r0, #0                   @ 02382F44 000050e3
    beq      loc_02382F5C             @ 02382F48 0300000a
    mov      r1, #8                   @ 02382F4C 0810a0e3
    mov      r0, #2                   @ 02382F50 0200a0e3
    strh     r1, [r2, #0x26]          @ 02382F54 b612c2e1 | HW: WiFi hardware
    b        loc_02382FC4             @ 02382F58 190000ea
loc_02382F5C:
    add      r0, r1, #0x500           @ 02382F5C 050c81e2
    ldrh     r1, [r0, #0x36]          @ 02382F60 b613d0e1
    ldrh     r2, [r0, #0x32]          @ 02382F64 b223d0e1
    mvn      r0, r1                   @ 02382F68 0100e0e1
    tst      r2, r0                   @ 02382F6C 000012e1
    bne      loc_02382F94             @ 02382F70 0700001a
    ldr      r0, [pc, #0x5c]          @ 02382F74 5c009fe5 | HW: WiFi hardware
    mov      r1, #8                   @ 02382F78 0810a0e3
    strh     r1, [r0]                 @ 02382F7C b010c0e1 | HW: WiFi hardware
    ldrh     r0, [r4, #0x38]          @ 02382F80 b803d4e1
    cmp      r0, #0                   @ 02382F84 000050e3
    beq      loc_02382F94             @ 02382F88 0100000a
    mov      r0, #2                   @ 02382F8C 0200a0e3
    bl       #0x1379094               @ 02382F90 3fd8bfeb
loc_02382F94:
    ldr      r0, [pc, #0x3c]          @ 02382F94 3c009fe5 | HW: WiFi hardware
    mov      r1, #5                   @ 02382F98 0510a0e3
    strh     r1, [r0]                 @ 02382F9C b010c0e1 | HW: WiFi hardware
    ldrh     r0, [r4, #0x2c]          @ 02382FA0 bc02d4e1
    cmp      r0, #0                   @ 02382FA4 000050e3
    beq      loc_02382FB4             @ 02382FA8 0100000a
    mov      r0, #1                   @ 02382FAC 0100a0e3
    bl       #0x1379094               @ 02382FB0 37d8bfeb
loc_02382FB4:
    ldrh     r0, [r4, #0x20]          @ 02382FB4 b002d4e1
    cmp      r0, #0                   @ 02382FB8 000050e3
    beq      loc_02382FC8             @ 02382FBC 0100000a
    mov      r0, #0                   @ 02382FC0 0000a0e3
loc_02382FC4:
    bl       #0x1379094               @ 02382FC4 32d8bfeb
loc_02382FC8:
    pop      {r4, lr}                 @ 02382FC8 1040bde8
    bx       lr                       @ 02382FCC 1eff2fe1
    .word    0x0380FFF4          @ 02382FD0
    .word    0x04808088          @ 02382FD4 | HW: WiFi hardware
    .word    0x048080AE          @ 02382FD8 | HW: WiFi hardware

@ ======================================================================
@ irq_02382FDC  [arm]  addr=0x02382FDC size=0x70  category=irq (inferred)
@   - General logic (not yet identified)
@   - Calls: irq_02380ADC
@   - Called from 1 known site(s)
@ ======================================================================
irq_02382FDC:
    .arm
    push     {r4, r5, r6, lr}         @ 02382FDC 70402de9
    ldr      r2, [pc, #0x60]          @ 02382FE0 60209fe5
    mov      r5, r1                   @ 02382FE4 0150a0e1
    ldr      r1, [r2]                 @ 02382FE8 001092e5
    mov      r6, r0                   @ 02382FEC 0060a0e1
    add      r0, r1, #0x188           @ 02382FF0 620f81e2
    add      r1, r5, #0x22            @ 02382FF4 221085e2
    bl       irq_02380ADC             @ 02382FF8 b7f6ffeb
    movs     r4, r0                   @ 02382FFC 0040b0e1
    moveq    r0, #0                   @ 02383000 0000a003
    beq      loc_02383040             @ 02383004 0d00000a
    mov      r1, r6                   @ 02383008 0610a0e1
    add      r0, r4, #0x18            @ 0238300C 180084e2
    add      r2, r5, #0xc             @ 02383010 0c2085e2
    bl       #0x1373e10               @ 02383014 7dc3bfeb
    sub      r0, r5, #0x18            @ 02383018 180045e2
    strh     r0, [r4, #0x16]          @ 0238301C b601c4e1
    ldrh     r0, [r4, #0x22]          @ 02383020 b202d4e1
    ldrh     r1, [r4, #0x1e]          @ 02383024 be11d4e1
    and      r0, r0, #0xff            @ 02383028 ff0000e2
    and      r1, r1, #0xff            @ 0238302C ff1001e2
    lsl      r0, r0, #0x10            @ 02383030 0008a0e1
    orr      r0, r1, r0, lsr #8       @ 02383034 200481e1
    strh     r0, [r4, #0x1e]          @ 02383038 be01c4e1
    add      r0, r4, #0x10            @ 0238303C 100084e2
loc_02383040:
    pop      {r4, r5, r6, lr}         @ 02383040 7040bde8
    bx       lr                       @ 02383044 1eff2fe1
    .word    0x0380FFF4          @ 02383048

@ ======================================================================
@ sub_0238304C  [arm]  addr=0x0238304C size=0x2CC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02386A50
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238304C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0238304C f84f2de9
    ldr      r0, [pc, #0x270]         @ 02383050 70029fe5
    mov      r2, #0xb0                @ 02383054 b020a0e3
    ldr      r6, [r0]                 @ 02383058 006090e5
    mov      r0, #0                   @ 0238305C 0000a0e3
    add      r1, r6, #0x2c            @ 02383060 2c1086e2
    add      r7, r1, #0x400           @ 02383064 017b81e2
    mov      r1, r7                   @ 02383068 0710a0e1
    add      r8, r6, #0x344           @ 0238306C d18f86e2
    add      sb, r6, #0x31c           @ 02383070 c79f86e2
    ldr      sl, [pc, #0x250]         @ 02383074 50a29fe5
    ldr      r5, [pc, #0x250]         @ 02383078 50529fe5
    ldr      fp, [pc, #0x250]         @ 0238307C 50b29fe5
    ldr      r4, [pc, #0x250]         @ 02383080 50429fe5
    bl       sub_02386A50             @ 02383084 710e00eb
    add      r1, r6, #0x400           @ 02383088 011b86e2
    mov      r0, #0                   @ 0238308C 0000a0e3
    strh     r0, [r1, #0x2c]          @ 02383090 bc02c1e1
    str      r0, [r7, #0xc]           @ 02383094 0c0087e5
    strh     r0, [r7, #0x14]          @ 02383098 b401c7e1
    str      r0, [r7, #0x20]          @ 0238309C 200087e5
    strh     r0, [r7, #0x28]          @ 023830A0 b802c7e1
    ldr      r1, [pc, #0x230]         @ 023830A4 30129fe5
    str      r0, [r7, #0x34]          @ 023830A8 340087e5
    strh     r1, [r7, #0xa2]          @ 023830AC b21ac7e1
    strh     r1, [r7, #0xa4]          @ 023830B0 b41ac7e1
    ldrh     r0, [r8, #0xc]           @ 023830B4 bc00d8e1
    cmp      r0, #3                   @ 023830B8 030050e3
    bhi      loc_023832AC             @ 023830BC 7a00008a
    add      r0, pc, r0, lsl #1       @ 023830C0 80008fe0
    ldrh     r0, [r0, #4]             @ 023830C4 b400d0e1
    add      pc, pc, r0               @ 023830C8 00f08fe0
    .word    0x00680004          @ 023830CC
    .word    0x017400F4          @ 023830D0
    .word    0xE59F2204          @ 023830D4
    .word    0xE59F1204          @ 023830D8
    .word    0xE5872008          @ 023830DC
    .word    0xE2420F52          @ 023830E0
    .word    0xE587001C          @ 023830E4
    .word    0xE2420E17          @ 023830E8
    .word    0xE5870030          @ 023830EC
    .word    0xE587A010          @ 023830F0
    .word    0xE59F01EC          @ 023830F4
    .word    0xE587B024          @ 023830F8
    .word    0xE5870038          @ 023830FC
    .word    0xE2420F53          @ 02383100
    .word    0xE1C050B0          @ 02383104
    .word    0xE1C140B0          @ 02383108
    .word    0xE2810F52          @ 0238310C
    .word    0xE14250B4          @ 02383110
    .word    0xE1C040B0          @ 02383114
    .word    0xE2821E62          @ 02383118
    .word    0xE1C150B0          @ 0238311C
    .word    0xE59F01C4          @ 02383120
    .word    0xE3A01001          @ 02383124
    .word    0xE1C040B0          @ 02383128
    .word    0xE3A00008          @ 0238312C
    .word    0xE1C808BA          @ 02383130
    .word    0xEA00005A          @ 02383134
    .word    0xE59F21B0          @ 02383138
    .word    0xE59F11B0          @ 0238313C
    .word    0xE5872008          @ 02383140
    .word    0xE2420F52          @ 02383144
    .word    0xE587001C          @ 02383148
    .word    0xE5871030          @ 0238314C
    .word    0xE587A010          @ 02383150
    .word    0xE59F019C          @ 02383154
    .word    0xE587B024          @ 02383158
    .word    0xE5870038          @ 0238315C
    .word    0xE24100FC          @ 02383160
    .word    0xE5870080          @ 02383164
    .word    0xE2416FCD          @ 02383168
    .word    0xE5876044          @ 0238316C
    .word    0xE2416C01          @ 02383170
    .word    0xE1C650B0          @ 02383174
    .word    0xE1414FBE          @ 02383178
    .word    0xE14150B4          @ 0238317C
    .word    0xE14140B2          @ 02383180
    .word    0xE2811E62          @ 02383184
    .word    0xE59F316C          @ 02383188
    .word    0xE1C150B0          @ 0238318C
    .word    0xE1C340B0          @ 02383190
    .word    0xE14250B4          @ 02383194
    .word    0xE2831F52          @ 02383198
    .word    0xE1C140B0          @ 0238319C
    .word    0xE2822E62          @ 023831A0
    .word    0xE59F1154          @ 023831A4
    .word    0xE1C250B0          @ 023831A8
    .word    0xE1C140B0          @ 023831AC
    .word    0xE3A01F82          @ 023831B0
    .word    0xE1C818BA          @ 023831B4
    .word    0xE5870080          @ 023831B8
    .word    0xEBBFDC5D          @ 023831BC
    .word    0xEA000039          @ 023831C0
    .word    0xE59F0138          @ 023831C4
    .word    0xE59F3138          @ 023831C8
    .word    0xE5870008          @ 023831CC
    .word    0xE2401F52          @ 023831D0
    .word    0xE587101C          @ 023831D4
    .word    0xE2401E17          @ 023831D8
    .word    0xE5871030          @ 023831DC
    .word    0xE587A010          @ 023831E0
    .word    0xE59F10FC          @ 023831E4
    .word    0xE587B024          @ 023831E8
    .word    0xE5871038          @ 023831EC
    .word    0xE5873058          @ 023831F0
    .word    0xE2831F8D          @ 023831F4
    .word    0xE587106C          @ 023831F8
    .word    0xE2831E23          @ 023831FC
    .word    0xE1C150B0          @ 02383200
    .word    0xE59F2100          @ 02383204
    .word    0xE2401F5D          @ 02383208
    .word    0xE1C240B0          @ 0238320C
    .word    0xE1C150B0          @ 02383210
    .word    0xE2821F8D          @ 02383214
    .word    0xE1C140B0          @ 02383218
    .word    0xE2401F53          @ 0238321C
    .word    0xE1C150B0          @ 02383220
    .word    0xE2821F97          @ 02383224
    .word    0xE1C140B0          @ 02383228
    .word    0xE14050B4          @ 0238322C
    .word    0xE2821FE9          @ 02383230
    .word    0xE1C140B0          @ 02383234
    .word    0xE2801E62          @ 02383238
    .word    0xE59F00CC          @ 0238323C
    .word    0xEA000012          @ 02383240
    .word    0xE59F2094          @ 02383244
    .word    0xE59F1094          @ 02383248
    .word    0xE5872008          @ 0238324C
    .word    0xE2420F52          @ 02383250
    .word    0xE587001C          @ 02383254
    .word    0xE2420E17          @ 02383258
    .word    0xE5870030          @ 0238325C
    .word    0xE587A010          @ 02383260
    .word    0xE59F007C          @ 02383264
    .word    0xE587B024          @ 02383268
    .word    0xE5870038          @ 0238326C
    .word    0xE2420F53          @ 02383270
    .word    0xE1C050B0          @ 02383274
    .word    0xE1C140B0          @ 02383278
    .word    0xE2810F52          @ 0238327C
    .word    0xE14250B4          @ 02383280
    .word    0xE1C040B0          @ 02383284
    .word    0xE59F005C          @ 02383288
    .word    0xE2821E62          @ 0238328C
    .word    0xE1C150B0          @ 02383290
    .word    0xE1C040B0          @ 02383294
    .word    0xE3A00F42          @ 02383298
    .word    0xE1C808BA          @ 0238329C
    .word    0xE3A0100D          @ 023832A0
    .word    0xE59F0068          @ 023832A4
    .word    0xE1C010B0          @ 023832A8
loc_023832AC:
    ldrh     r0, [sb, #0x18]          @ 023832AC b801d9e1
    cmp      r0, #0                   @ 023832B0 000050e3
    ldrhne   r0, [r8, #0x8a]          @ 023832B4 ba08d811
    orrne    r0, r0, #0x4000          @ 023832B8 01098013
    strhne   r0, [r8, #0x8a]          @ 023832BC ba08c811
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023832C0 f84fbde8
    bx       lr                       @ 023832C4 1eff2fe1
    .word    0x0380FFF4          @ 023832C8
    .word    0x027F11B4          @ 023832CC
    .word    0x0000B6B8          @ 023832D0
    .word    0x027F1314          @ 023832D4
    .word    0x00001D46          @ 023832D8
    .word    0x0000FFFF          @ 023832DC
    .word    0x04804170          @ 023832E0 | HW: WiFi hardware
    .word    0x04804026          @ 023832E4 | HW: WiFi hardware
    .word    0x027F17B4          @ 023832E8
    .word    0x04804792          @ 023832EC | HW: WiFi hardware
    .word    0x04804AA0          @ 023832F0 | HW: WiFi hardware
    .word    0x04804334          @ 023832F4 | HW: WiFi hardware
    .word    0x027F1818          @ 023832F8
    .word    0x04804956          @ 023832FC | HW: WiFi hardware
    .word    0x048050C2          @ 02383300 | HW: WiFi hardware
    .word    0x048045D8          @ 02383304 | HW: WiFi hardware
    .word    0x04804000          @ 02383308 | HW: WiFi hardware
    .word    0x04804232          @ 0238330C | HW: WiFi hardware
    .word    0x04804BFA          @ 02383310 | HW: WiFi hardware
    .word    0x048080AE          @ 02383314 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_02383318  [arm]  addr=0x02383318 size=0x114  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_02386A50
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_02383318:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02383318 f0412de9
    ldr      r5, [pc, #0xe8]          @ 0238331C e8509fe5
    mov      r4, #0x54                @ 02383320 5440a0e3
    ldr      r3, [r5]                 @ 02383324 003095e5
    mov      r2, r4                   @ 02383328 0420a0e1
    add      r0, r3, #0xdc            @ 0238332C dc0083e2
    add      r7, r0, #0x400           @ 02383330 017b80e2
    mov      r1, r7                   @ 02383334 0710a0e1
    mov      r0, #0                   @ 02383338 0000a0e3
    add      r6, r3, #0x344           @ 0238333C d16f83e2
    bl       sub_02386A50             @ 02383340 c20d00eb
    ldr      r0, [pc, #0xc4]          @ 02383344 c4009fe5 | HW: WiFi hardware
    mov      r1, #0x8000              @ 02383348 0219a0e3
    strh     r1, [r0]                 @ 0238334C b010c0e1 | HW: WiFi hardware
    ldr      r0, [r5]                 @ 02383350 000095e5
    add      r0, r0, #0x300           @ 02383354 030c80e2
    ldrh     r0, [r0, #0x50]          @ 02383358 b005d0e1
    cmp      r0, #3                   @ 0238335C 030050e3
    bhi      loc_02383390             @ 02383360 0a00008a
    add      r0, pc, r0, lsl #1       @ 02383364 80008fe0
    ldrh     r0, [r0, #4]             @ 02383368 b400d0e1
    add      pc, pc, r0               @ 0238336C 00f08fe0
    .word    0x00080004          @ 02383370
    .word    0x00180010          @ 02383374
    .word    0xEA000003          @ 02383378
    .word    0xE59F8090          @ 0238337C
    .word    0xEA000002          @ 02383380
    .word    0xE2648EC5          @ 02383384
    .word    0xEA000000          @ 02383388
    .word    0xE2848D1D          @ 0238338C
loc_02383390:
    ldr      r3, [pc, #0x80]          @ 02383390 80309fe5 | HW: WiFi hardware
    add      r0, r8, #0x4000          @ 02383394 010988e2
    ldr      r1, [pc, #0x7c]          @ 02383398 7c109fe5
    add      r2, r0, #0x4800000       @ 0238339C 122580e2
    lsl      r0, r8, #0xf             @ 023833A0 8807a0e1
    strh     r2, [r3]                 @ 023833A4 b020c3e1 | HW: WiFi hardware
    lsr      r0, r0, #0x10            @ 023833A8 2008a0e1
    strh     r0, [r3, #6]             @ 023833AC b600c3e1 | HW: WiFi hardware
    strh     r1, [r3, #2]             @ 023833B0 b210c3e1 | HW: WiFi hardware
    strh     r0, [r3, #0xa]           @ 023833B4 ba00c3e1 | HW: WiFi hardware
    ldr      r2, [pc, #0x60]          @ 023833B8 60209fe5
    strh     r0, [r7, #4]             @ 023833BC b400c7e1
    sub      r0, r1, #0x4000          @ 023833C0 010941e2
    strh     r2, [r7]                 @ 023833C4 b020c7e1
    sub      r0, r0, r8               @ 023833C8 080040e0
    strh     r0, [r6, #0x9a]          @ 023833CC ba09c6e1
    sub      r0, r1, #2               @ 023833D0 020041e2
    strh     r0, [r3, #0x12]          @ 023833D4 b201c3e1 | HW: WiFi hardware
    rsb      r0, r2, #0x18000         @ 023833D8 060962e2
    strh     r0, [r3, #-0x20]         @ 023833DC b00243e1 | HW: WiFi hardware
    add      r0, r3, #0x1fc           @ 023833E0 7f0f83e2 | HW: WiFi hardware
    ldr      r1, [pc, #0x38]          @ 023833E4 38109fe5 | HW: WiFi hardware
    strh     r2, [r0]                 @ 023833E8 b020c0e1 | HW: WiFi hardware
    ldr      r0, [pc, #0x34]          @ 023833EC 34009fe5 | HW: WiFi hardware
    strh     r2, [r1]                 @ 023833F0 b020c1e1 | HW: WiFi hardware
    strh     r2, [r0]                 @ 023833F4 b020c0e1 | HW: WiFi hardware
    strh     r2, [r0, #2]             @ 023833F8 b220c0e1 | HW: WiFi hardware
    strh     r2, [r0, #0xe]           @ 023833FC be20c0e1 | HW: WiFi hardware
    strh     r2, [r0, #6]             @ 02383400 b620c0e1 | HW: WiFi hardware
    pop      {r4, r5, r6, r7, r8, lr} @ 02383404 f041bde8
    bx       lr                       @ 02383408 1eff2fe1
    .word    0x0380FFF4          @ 0238340C
    .word    0x04808030          @ 02383410 | HW: WiFi hardware
    .word    0x000010C4          @ 02383414
    .word    0x04808050          @ 02383418 | HW: WiFi hardware
    .word    0x00005F60          @ 0238341C
    .word    0x0000FFFF          @ 02383420
    .word    0x0480824E          @ 02383424 | HW: WiFi hardware
    .word    0x04805F70          @ 02383428 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0238342C  [arm]  addr=0x0238342C size=0x2C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0238342C:
    .arm
    ldr      r1, [pc, #0x20]          @ 0238342C 20109fe5 | HW: WiFi hardware
    mov      r2, #0xfa0               @ 02383430 fa2ea0e3
    b        loc_02383448             @ 02383434 030000ea
loc_02383438:
    ldrh     r0, [r1]                 @ 02383438 b000d1e1 | HW: WiFi hardware
    tst      r0, #0x80                @ 0238343C 800010e3
    bxne     lr                       @ 02383440 1eff2f11
    sub      r2, r2, #1               @ 02383444 012042e2
loc_02383448:
    cmp      r2, #0                   @ 02383448 000052e3
    bne      loc_02383438             @ 0238344C f9ffff1a
    bx       lr                       @ 02383450 1eff2fe1
    .word    0x0480819C          @ 02383454 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_02383458  [arm]  addr=0x02383458 size=0x74  category=wifi_hw (inferred)
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: thunk_023837F8, timer_02385FF8
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_02383458:
    .arm
    push     {r2, r3, r4, lr}         @ 02383458 1c402de9
    ldr      r2, [pc, #0x60]          @ 0238345C 60209fe5
    mov      ip, #1                   @ 02383460 01c0a0e3
    umull    r3, r2, r0, r2           @ 02383464 903282e0
    lsr      r0, r3, #6               @ 02383468 2303a0e1
    mov      r4, r1                   @ 0238346C 0140a0e1
    lsr      r1, r2, #6               @ 02383470 2213a0e1
    orr      r0, r0, r2, lsl #26      @ 02383474 020d80e1
    mov      r3, #0                   @ 02383478 0030a0e3
    mov      r2, #0x3e8               @ 0238347C fa2fa0e3
    str      ip, [sp, #4]             @ 02383480 04c08de5
    bl       thunk_023837F8           @ 02383484 db0000eb
    add      r3, sp, #4               @ 02383488 04308de2
    str      r3, [sp]                 @ 0238348C 00308de5
    ldr      r2, [pc, #0x30]          @ 02383490 30209fe5
    mov      r3, r4                   @ 02383494 0430a0e1
    ldr      r2, [r2]                 @ 02383498 002092e5
    add      ip, r2, #0x238           @ 0238349C 8ecf82e2
    mov      r2, r1                   @ 023834A0 0120a0e1
    mov      r1, r0                   @ 023834A4 0010a0e1
    add      r0, ip, #0x400           @ 023834A8 010b8ce2
    bl       timer_02385FF8           @ 023834AC d10a00eb
loc_023834B0:
    ldr      r0, [sp, #4]             @ 023834B0 04009de5
    cmp      r0, #0                   @ 023834B4 000050e3
    bne      loc_023834B0             @ 023834B8 fcffff1a
    pop      {r2, r3, r4, lr}         @ 023834BC 1c40bde8
    bx       lr                       @ 023834C0 1eff2fe1
    .word    0x000082EA          @ 023834C4
    .word    0x0380FFF4          @ 023834C8

@ ======================================================================
@ wifi_hw_023834CC  [arm]  addr=0x023834CC size=0x16C  category=wifi_hw
@   - Accesses hardware: IME/IE/IF interrupt regs; WiFi hardware
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_023834CC:
    .arm
    push     {r3, r4, r5, lr}         @ 023834CC 38402de9
    ldr      r1, [pc, #0x58]          @ 023834D0 58109fe5 | HW: WiFi hardware
    ldr      lr, [pc, #0x58]          @ 023834D4 58e09fe5 | HW: IME/IE/IF interrupt regs
    mov      r5, #1                   @ 023834D8 0150a0e3
    add      r2, r1, #0x1ec           @ 023834DC 7b2f81e2 | HW: WiFi hardware
    add      r3, r1, #0x174           @ 023834E0 5d3f81e2 | HW: WiFi hardware
    mov      ip, #0                   @ 023834E4 00c0a0e3
    b        loc_02383520             @ 023834E8 0c0000ea
loc_023834EC:
    ldrh     r4, [lr]                 @ 023834EC b040dee1 | HW: IME/IE/IF interrupt regs
    strh     ip, [lr]                 @ 023834F0 b0c0cee1 | HW: IME/IE/IF interrupt regs
    ldrh     r0, [r3]                 @ 023834F4 b000d3e1 | HW: WiFi hardware
    and      r0, r0, #3               @ 023834F8 030000e2
    cmp      r0, #3                   @ 023834FC 030050e3
    ldrhne   r0, [r2]                 @ 02383500 b000d211 | HW: WiFi hardware
    cmpne    r0, #5                   @ 02383504 05005013
    cmpne    r0, #7                   @ 02383508 07005013
    cmpne    r0, #8                   @ 0238350C 08005013
    strhne   ip, [r1]                 @ 02383510 b0c0c111 | HW: WiFi hardware
    ldrh     r0, [lr]                 @ 02383514 b000dee1 | HW: IME/IE/IF interrupt regs
    movne    r5, ip                   @ 02383518 0c50a011
    strh     r4, [lr]                 @ 0238351C b040cee1 | HW: IME/IE/IF interrupt regs
loc_02383520:
    cmp      r5, #0                   @ 02383520 000055e3
    bne      loc_023834EC             @ 02383524 f0ffff1a
    pop      {r3, r4, r5, lr}         @ 02383528 3840bde8
    bx       lr                       @ 0238352C 1eff2fe1
    .word    0x04808028          @ 02383530 | HW: WiFi hardware
    .word    0x04000208          @ 02383534 | HW: IME/IE/IF interrupt regs
    .word    0xE59F1028          @ 02383538
    .word    0xE3A02000          @ 0238353C
    .word    0xEA000004          @ 02383540
    .word    0xE1D100B0          @ 02383544
    .word    0xE3100001          @ 02383548
    .word    0x03A00000          @ 0238354C
    .word    0x012FFF1E          @ 02383550
    .word    0xE2822001          @ 02383554
    .word    0xE3520B0A          @ 02383558
    .word    0x3AFFFFF8          @ 0238355C
    .word    0xE3A00001          @ 02383560
    .word    0xE12FFF1E          @ 02383564
    .word    0x0480815E          @ 02383568 | HW: WiFi hardware
    .word    0xE59F1028          @ 0238356C
    .word    0xE3A02000          @ 02383570
    .word    0xEA000004          @ 02383574
    .word    0xE1D100B0          @ 02383578
    .word    0xE3100001          @ 0238357C
    .word    0x03A00000          @ 02383580
    .word    0x012FFF1E          @ 02383584
    .word    0xE2822001          @ 02383588
    .word    0xE3520B0A          @ 0238358C
    .word    0x3AFFFFF8          @ 02383590
    .word    0xE3A00001          @ 02383594
    .word    0xE12FFF1E          @ 02383598
    .word    0x04808180          @ 0238359C | HW: WiFi hardware
    .word    0x4770DF00          @ 023835A0
    .word    0x4770DF03          @ 023835A4
    .word    0x46944A02          @ 023835A8
    .word    0xDF042200          @ 023835AC
    .word    0x00004770          @ 023835B0
    .word    0x04000000          @ 023835B4 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0xDF052200          @ 023835B8
    .word    0xDF064770          @ 023835BC
    .word    0xDF074770          @ 023835C0
    .word    0xDF084770          @ 023835C4
    .word    0x1C014770          @ 023835C8
    .word    0xDF082001          @ 023835CC
    .word    0x1C014770          @ 023835D0
    .word    0xDF082000          @ 023835D4
    .word    0xDF094770          @ 023835D8
    .word    0xDF094770          @ 023835DC
    .word    0x47701C08          @ 023835E0
    .word    0x4770DF0B          @ 023835E4
    .word    0x4770DF0C          @ 023835E8
    .word    0x4770DF0D          @ 023835EC
    .word    0x4770DF0E          @ 023835F0
    .word    0x4770DF0F          @ 023835F4
    .word    0x4770DF10          @ 023835F8
    .word    0x4770DF11          @ 023835FC
    .word    0x4770DF12          @ 02383600
    .word    0x4770DF13          @ 02383604
    .word    0x4770DF14          @ 02383608
    .word    0x4770DF15          @ 0238360C
    .word    0x4770DF1A          @ 02383610
    .word    0x781A4B06          @ 02383614
    .word    0xD3030791          @ 02383618
    .word    0xD20106D1          @ 0238361C
    .word    0x1A404904          @ 02383620
    .word    0x0400DF1B          @ 02383624
    .word    0x47700C00          @ 02383628
    .word    0x4770DF1C          @ 0238362C
    .word    0x03FFFFC8          @ 02383630
    .word    0x0000046A          @ 02383634

@ ======================================================================
@ sub_02383638  [arm]  addr=0x02383638 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02383638:
    .arm
    push     {r4, r5, r6, r7, fp, ip, lr} @ 02383638 f0582de9
    mov      r4, r1                   @ 0238363C 0140a0e1
    orr      r4, r4, #1               @ 02383640 014084e3
    b        loc_02383658             @ 02383644 030000ea

@ ======================================================================
@ sub_02383648  [arm]  addr=0x02383648 size=0xC0  category=unknown
@   - Contains a loop
@   - Calls: sub_02383840, sub_02383708
@   - Called from 1 known site(s)
@ ======================================================================
sub_02383648:
    .arm
    push     {r4, r5, r6, r7, fp, ip, lr} @ 02383648 f0582de9
    eor      r4, r1, r3               @ 0238364C 034021e0
    asr      r4, r4, #1               @ 02383650 c440a0e1
    lsl      r4, r4, #1               @ 02383654 8440a0e1
loc_02383658:
    orrs     r5, r3, r2               @ 02383658 025093e1
    bne      loc_02383668             @ 0238365C 0100001a
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 02383660 f058bde8
    bx       lr                       @ 02383664 1eff2fe1
loc_02383668:
    lsr      r5, r0, #0x1f            @ 02383668 a05fa0e1
    add      r5, r5, r1               @ 0238366C 015085e0
    lsr      r6, r2, #0x1f            @ 02383670 a26fa0e1
    add      r6, r6, r3               @ 02383674 036086e0
    orrs     r6, r5, r6               @ 02383678 066095e1
    bne      loc_0238369C             @ 0238367C 0600001a
    mov      r1, r2                   @ 02383680 0210a0e1
    bl       sub_02383840             @ 02383684 6d0000eb
    ands     r4, r4, #1               @ 02383688 014014e2
    movne    r0, r1                   @ 0238368C 0100a011
    asr      r1, r0, #0x1f            @ 02383690 c01fa0e1
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 02383694 f058bde8
    bx       lr                       @ 02383698 1eff2fe1
loc_0238369C:
    cmp      r1, #0                   @ 0238369C 000051e3
    bge      loc_023836AC             @ 023836A0 010000aa
    rsbs     r0, r0, #0               @ 023836A4 000070e2
    rsc      r1, r1, #0               @ 023836A8 0010e1e2
loc_023836AC:
    cmp      r3, #0                   @ 023836AC 000053e3
    bge      loc_023836BC             @ 023836B0 010000aa
    rsbs     r2, r2, #0               @ 023836B4 002072e2
    rsc      r3, r3, #0               @ 023836B8 0030e3e2
loc_023836BC:
    orrs     r5, r1, r0               @ 023836BC 005091e1
    beq      loc_023837E0             @ 023836C0 4600000a
    mov      r5, #0                   @ 023836C4 0050a0e3
    mov      r6, #1                   @ 023836C8 0160a0e3
    cmp      r3, #0                   @ 023836CC 000053e3
    bmi      loc_023836E8             @ 023836D0 0400004a
loc_023836D4:
    add      r5, r5, #1               @ 023836D4 015085e2
    adds     r2, r2, r2               @ 023836D8 022092e0
    adcs     r3, r3, r3               @ 023836DC 0330b3e0
    bpl      loc_023836D4             @ 023836E0 fbffff5a
    add      r6, r6, r5               @ 023836E4 056086e0
loc_023836E8:
    cmp      r1, #0                   @ 023836E8 000051e3
    blt      sub_02383708             @ 023836EC 050000ba
loc_023836F0:
    cmp      r6, #1                   @ 023836F0 010056e3
    beq      sub_02383708             @ 023836F4 0300000a
    sub      r6, r6, #1               @ 023836F8 016046e2
    adds     r0, r0, r0               @ 023836FC 000090e0
    adcs     r1, r1, r1               @ 02383700 0110b1e0
    bpl      loc_023836F0             @ 02383704 f9ffff5a

@ ======================================================================
@ sub_02383708  [arm]  addr=0x02383708 size=0xC8  category=unknown
@   - Contains a loop
@   - Calls: sub_023837D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02383708:
    .arm
    mov      r7, #0                   @ 02383708 0070a0e3
    mov      ip, #0                   @ 0238370C 00c0a0e3
    mov      fp, #0                   @ 02383710 00b0a0e3
    b        loc_02383730             @ 02383714 050000ea
loc_02383718:
    orr      ip, ip, #1               @ 02383718 01c08ce3
    subs     r6, r6, #1               @ 0238371C 016056e2
    beq      loc_02383788             @ 02383720 1800000a
    adds     r0, r0, r0               @ 02383724 000090e0
    adcs     r1, r1, r1               @ 02383728 0110b1e0
    adcs     r7, r7, r7               @ 0238372C 0770b7e0
loc_02383730:
    subs     r0, r0, r2               @ 02383730 020050e0
    sbcs     r1, r1, r3               @ 02383734 0310d1e0
    sbcs     r7, r7, #0               @ 02383738 0070d7e2
    adds     ip, ip, ip               @ 0238373C 0cc09ce0
    adc      fp, fp, fp               @ 02383740 0bb0abe0
    cmp      r7, #0                   @ 02383744 000057e3
    bge      loc_02383718             @ 02383748 f2ffffaa
loc_0238374C:
    subs     r6, r6, #1               @ 0238374C 016056e2
    beq      loc_02383780             @ 02383750 0a00000a
    adds     r0, r0, r0               @ 02383754 000090e0
    adcs     r1, r1, r1               @ 02383758 0110b1e0
    adc      r7, r7, r7               @ 0238375C 0770a7e0
    adds     r0, r0, r2               @ 02383760 020090e0
    adcs     r1, r1, r3               @ 02383764 0310b1e0
    adc      r7, r7, #0               @ 02383768 0070a7e2
    adds     ip, ip, ip               @ 0238376C 0cc09ce0
    adc      fp, fp, fp               @ 02383770 0bb0abe0
    cmp      r7, #0                   @ 02383774 000057e3
    bge      loc_02383718             @ 02383778 e6ffffaa
    b        loc_0238374C             @ 0238377C f2ffffea
loc_02383780:
    adds     r0, r0, r2               @ 02383780 020090e0
    adc      r1, r1, r3               @ 02383784 0310a1e0
loc_02383788:
    ands     r7, r4, #1               @ 02383788 017014e2
    moveq    r0, ip                   @ 0238378C 0c00a001
    moveq    r1, fp                   @ 02383790 0b10a001
    beq      loc_023837C0             @ 02383794 0900000a
    subs     r7, r5, #0x20            @ 02383798 207055e2
    lsrge    r0, r1, r7               @ 0238379C 3107a0a1
    bge      loc_023837E4             @ 023837A0 0f0000aa
    rsb      r7, r5, #0x20            @ 023837A4 207065e2
    lsr      r0, r0, r5               @ 023837A8 3005a0e1
    orr      r0, r0, r1, lsl r7       @ 023837AC 110780e1
    lsr      r1, r1, r5               @ 023837B0 3115a0e1
    b        loc_023837C0             @ 023837B4 010000ea
    .word    0xE1A00731          @ 023837B8
    .word    0xE3A01000          @ 023837BC
loc_023837C0:
    cmp      r4, #0                   @ 023837C0 000054e3
    blt      sub_023837D0             @ 023837C4 010000ba
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 023837C8 f058bde8
    bx       lr                       @ 023837CC 1eff2fe1

@ ======================================================================
@ sub_023837D0  [arm]  addr=0x023837D0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023837D0
@   - Called from 2 known site(s)
@ ======================================================================
sub_023837D0:
    .arm
    rsbs     r0, r0, #0               @ 023837D0 000070e2
    rsc      r1, r1, #0               @ 023837D4 0010e1e2
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 023837D8 f058bde8
    bx       lr                       @ 023837DC 1eff2fe1
loc_023837E0:
    mov      r0, #0                   @ 023837E0 0000a0e3
loc_023837E4:
    mov      r1, #0                   @ 023837E4 0010a0e3
    cmp      r4, #0                   @ 023837E8 000054e3
    blt      sub_023837D0             @ 023837EC f7ffffba
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 023837F0 f058bde8
    bx       lr                       @ 023837F4 1eff2fe1

@ ======================================================================
@ thunk_023837F8  [arm]  addr=0x023837F8 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 4 known site(s)
@ ======================================================================
thunk_023837F8:
    .arm
    push     {r4, r5, r6, r7, fp, ip, lr} @ 023837F8 f0582de9
    mov      r4, #0                   @ 023837FC 0040a0e3
    b        loc_0238380C             @ 02383800 010000ea

@ ======================================================================
@ sub_02383804  [arm]  addr=0x02383804 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02383A54
@   - Called from 0 known site(s)
@ ======================================================================
sub_02383804:
    .arm
    push     {r4, r5, r6, r7, fp, ip, lr} @ 02383804 f0582de9
    mov      r4, #1                   @ 02383808 0140a0e3
loc_0238380C:
    orrs     r5, r3, r2               @ 0238380C 025093e1
    bne      loc_0238381C             @ 02383810 0100001a
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 02383814 f058bde8
    bx       lr                       @ 02383818 1eff2fe1
loc_0238381C:
    orrs     r5, r1, r3               @ 0238381C 035091e1
    bne      loc_023836BC             @ 02383820 a5ffff1a
    mov      r1, r2                   @ 02383824 0210a0e1
    bl       sub_02383A54             @ 02383828 890000eb
    cmp      r4, #0                   @ 0238382C 000054e3
    movne    r0, r1                   @ 02383830 0100a011
    mov      r1, #0                   @ 02383834 0010a0e3
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 02383838 f058bde8
    bx       lr                       @ 0238383C 1eff2fe1

@ ======================================================================
@ sub_02383840  [arm]  addr=0x02383840 size=0x1F8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02383A38
@   - Called from 4 known site(s)
@ ======================================================================
sub_02383840:
    .arm
    eor      ip, r0, r1               @ 02383840 01c020e0
    and      ip, ip, #0x80000000      @ 02383844 02c10ce2
    cmp      r0, #0                   @ 02383848 000050e3
    rsblt    r0, r0, #0               @ 0238384C 000060b2
    addlt    ip, ip, #1               @ 02383850 01c08cb2
    cmp      r1, #0                   @ 02383854 000051e3
    rsblt    r1, r1, #0               @ 02383858 001061b2
    beq      sub_02383A38             @ 0238385C 7500000a
    cmp      r0, r1                   @ 02383860 010050e1
    movlo    r1, r0                   @ 02383864 0010a031
    movlo    r0, #0                   @ 02383868 0000a033
    blo      sub_02383A38             @ 0238386C 7100003a
    mov      r2, #0x1c                @ 02383870 1c20a0e3
    lsr      r3, r0, #4               @ 02383874 2032a0e1
    cmp      r1, r3, lsr #12          @ 02383878 230651e1
    suble    r2, r2, #0x10            @ 0238387C 102042d2
    lsrle    r3, r3, #0x10            @ 02383880 2338a0d1
    cmp      r1, r3, lsr #4           @ 02383884 230251e1
    suble    r2, r2, #8               @ 02383888 082042d2
    lsrle    r3, r3, #8               @ 0238388C 2334a0d1
    cmp      r1, r3                   @ 02383890 030051e1
    suble    r2, r2, #4               @ 02383894 042042d2
    lsrle    r3, r3, #4               @ 02383898 2332a0d1
    lsl      r0, r0, r2               @ 0238389C 1002a0e1
    rsb      r1, r1, #0               @ 023838A0 001061e2
    adds     r0, r0, r0               @ 023838A4 000090e0
    add      r2, r2, r2, lsl #1       @ 023838A8 822082e0
    add      pc, pc, r2, lsl #2       @ 023838AC 02f18fe0
    .word    0xE1A00000          @ 023838B0
    .word    0xE0B13083          @ 023838B4
    .word    0x30433001          @ 023838B8
    .word    0xE0B00000          @ 023838BC
    .word    0xE0B13083          @ 023838C0
    .word    0x30433001          @ 023838C4
    .word    0xE0B00000          @ 023838C8
    .word    0xE0B13083          @ 023838CC
    .word    0x30433001          @ 023838D0
    .word    0xE0B00000          @ 023838D4
    .word    0xE0B13083          @ 023838D8
    .word    0x30433001          @ 023838DC
    .word    0xE0B00000          @ 023838E0
    .word    0xE0B13083          @ 023838E4
    .word    0x30433001          @ 023838E8
    .word    0xE0B00000          @ 023838EC
    .word    0xE0B13083          @ 023838F0
    .word    0x30433001          @ 023838F4
    .word    0xE0B00000          @ 023838F8
    .word    0xE0B13083          @ 023838FC
    .word    0x30433001          @ 02383900
    .word    0xE0B00000          @ 02383904
    .word    0xE0B13083          @ 02383908
    .word    0x30433001          @ 0238390C
    .word    0xE0B00000          @ 02383910
    .word    0xE0B13083          @ 02383914
    .word    0x30433001          @ 02383918
    .word    0xE0B00000          @ 0238391C
    .word    0xE0B13083          @ 02383920
    .word    0x30433001          @ 02383924
    .word    0xE0B00000          @ 02383928
    .word    0xE0B13083          @ 0238392C
    .word    0x30433001          @ 02383930
    .word    0xE0B00000          @ 02383934
    .word    0xE0B13083          @ 02383938
    .word    0x30433001          @ 0238393C
    .word    0xE0B00000          @ 02383940
    .word    0xE0B13083          @ 02383944
    .word    0x30433001          @ 02383948
    .word    0xE0B00000          @ 0238394C
    .word    0xE0B13083          @ 02383950
    .word    0x30433001          @ 02383954
    .word    0xE0B00000          @ 02383958
    .word    0xE0B13083          @ 0238395C
    .word    0x30433001          @ 02383960
    .word    0xE0B00000          @ 02383964
    .word    0xE0B13083          @ 02383968
    .word    0x30433001          @ 0238396C
    .word    0xE0B00000          @ 02383970
    .word    0xE0B13083          @ 02383974
    .word    0x30433001          @ 02383978
    .word    0xE0B00000          @ 0238397C
    .word    0xE0B13083          @ 02383980
    .word    0x30433001          @ 02383984
    .word    0xE0B00000          @ 02383988
    .word    0xE0B13083          @ 0238398C
    .word    0x30433001          @ 02383990
    .word    0xE0B00000          @ 02383994
    .word    0xE0B13083          @ 02383998
    .word    0x30433001          @ 0238399C
    .word    0xE0B00000          @ 023839A0
    .word    0xE0B13083          @ 023839A4
    .word    0x30433001          @ 023839A8
    .word    0xE0B00000          @ 023839AC
    .word    0xE0B13083          @ 023839B0
    .word    0x30433001          @ 023839B4
    .word    0xE0B00000          @ 023839B8
    .word    0xE0B13083          @ 023839BC
    .word    0x30433001          @ 023839C0
    .word    0xE0B00000          @ 023839C4
    .word    0xE0B13083          @ 023839C8
    .word    0x30433001          @ 023839CC
    .word    0xE0B00000          @ 023839D0
    .word    0xE0B13083          @ 023839D4
    .word    0x30433001          @ 023839D8
    .word    0xE0B00000          @ 023839DC
    .word    0xE0B13083          @ 023839E0
    .word    0x30433001          @ 023839E4
    .word    0xE0B00000          @ 023839E8
    .word    0xE0B13083          @ 023839EC
    .word    0x30433001          @ 023839F0
    .word    0xE0B00000          @ 023839F4
    .word    0xE0B13083          @ 023839F8
    .word    0x30433001          @ 023839FC
    .word    0xE0B00000          @ 02383A00
    .word    0xE0B13083          @ 02383A04
    .word    0x30433001          @ 02383A08
    .word    0xE0B00000          @ 02383A0C
    .word    0xE0B13083          @ 02383A10
    .word    0x30433001          @ 02383A14
    .word    0xE0B00000          @ 02383A18
    .word    0xE0B13083          @ 02383A1C
    .word    0x30433001          @ 02383A20
    .word    0xE0B00000          @ 02383A24
    .word    0xE0B13083          @ 02383A28
    .word    0x30433001          @ 02383A2C
    .word    0xE0B00000          @ 02383A30
    .word    0xE1A01003          @ 02383A34

@ ======================================================================
@ sub_02383A38  [arm]  addr=0x02383A38 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02383A38:
    .arm
    ands     r3, ip, #0x80000000      @ 02383A38 02311ce2
    rsbne    r0, r0, #0               @ 02383A3C 00006012
    ands     r3, ip, #1               @ 02383A40 01301ce2
    rsbne    r1, r1, #0               @ 02383A44 00106112
    bx       lr                       @ 02383A48 1eff2fe1

@ ======================================================================
@ sub_02383A4C  [arm]  addr=0x02383A4C size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02383A4C:
    .arm
    cmp      r1, #0                   @ 02383A4C 000051e3
    bxeq     lr                       @ 02383A50 1eff2f01

@ ======================================================================
@ sub_02383A54  [arm]  addr=0x02383A54 size=0x1DC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02383A54:
    .arm
    cmp      r0, r1                   @ 02383A54 010050e1
    movlo    r1, r0                   @ 02383A58 0010a031
    movlo    r0, #0                   @ 02383A5C 0000a033
    bxlo     lr                       @ 02383A60 1eff2f31
    mov      r2, #0x1c                @ 02383A64 1c20a0e3
    lsr      r3, r0, #4               @ 02383A68 2032a0e1
    cmp      r1, r3, lsr #12          @ 02383A6C 230651e1
    suble    r2, r2, #0x10            @ 02383A70 102042d2
    lsrle    r3, r3, #0x10            @ 02383A74 2338a0d1
    cmp      r1, r3, lsr #4           @ 02383A78 230251e1
    suble    r2, r2, #8               @ 02383A7C 082042d2
    lsrle    r3, r3, #8               @ 02383A80 2334a0d1
    cmp      r1, r3                   @ 02383A84 030051e1
    suble    r2, r2, #4               @ 02383A88 042042d2
    lsrle    r3, r3, #4               @ 02383A8C 2332a0d1
    lsl      r0, r0, r2               @ 02383A90 1002a0e1
    rsb      r1, r1, #0               @ 02383A94 001061e2
    adds     r0, r0, r0               @ 02383A98 000090e0
    add      r2, r2, r2, lsl #1       @ 02383A9C 822082e0
    add      pc, pc, r2, lsl #2       @ 02383AA0 02f18fe0
    .word    0xE1A00000          @ 02383AA4
    .word    0xE0B13083          @ 02383AA8
    .word    0x30433001          @ 02383AAC
    .word    0xE0B00000          @ 02383AB0
    .word    0xE0B13083          @ 02383AB4
    .word    0x30433001          @ 02383AB8
    .word    0xE0B00000          @ 02383ABC
    .word    0xE0B13083          @ 02383AC0
    .word    0x30433001          @ 02383AC4
    .word    0xE0B00000          @ 02383AC8
    .word    0xE0B13083          @ 02383ACC
    .word    0x30433001          @ 02383AD0
    .word    0xE0B00000          @ 02383AD4
    .word    0xE0B13083          @ 02383AD8
    .word    0x30433001          @ 02383ADC
    .word    0xE0B00000          @ 02383AE0
    .word    0xE0B13083          @ 02383AE4
    .word    0x30433001          @ 02383AE8
    .word    0xE0B00000          @ 02383AEC
    .word    0xE0B13083          @ 02383AF0
    .word    0x30433001          @ 02383AF4
    .word    0xE0B00000          @ 02383AF8
    .word    0xE0B13083          @ 02383AFC
    .word    0x30433001          @ 02383B00
    .word    0xE0B00000          @ 02383B04
    .word    0xE0B13083          @ 02383B08
    .word    0x30433001          @ 02383B0C
    .word    0xE0B00000          @ 02383B10
    .word    0xE0B13083          @ 02383B14
    .word    0x30433001          @ 02383B18
    .word    0xE0B00000          @ 02383B1C
    .word    0xE0B13083          @ 02383B20
    .word    0x30433001          @ 02383B24
    .word    0xE0B00000          @ 02383B28
    .word    0xE0B13083          @ 02383B2C
    .word    0x30433001          @ 02383B30
    .word    0xE0B00000          @ 02383B34
    .word    0xE0B13083          @ 02383B38
    .word    0x30433001          @ 02383B3C
    .word    0xE0B00000          @ 02383B40
    .word    0xE0B13083          @ 02383B44
    .word    0x30433001          @ 02383B48
    .word    0xE0B00000          @ 02383B4C
    .word    0xE0B13083          @ 02383B50
    .word    0x30433001          @ 02383B54
    .word    0xE0B00000          @ 02383B58
    .word    0xE0B13083          @ 02383B5C
    .word    0x30433001          @ 02383B60
    .word    0xE0B00000          @ 02383B64
    .word    0xE0B13083          @ 02383B68
    .word    0x30433001          @ 02383B6C
    .word    0xE0B00000          @ 02383B70
    .word    0xE0B13083          @ 02383B74
    .word    0x30433001          @ 02383B78
    .word    0xE0B00000          @ 02383B7C
    .word    0xE0B13083          @ 02383B80
    .word    0x30433001          @ 02383B84
    .word    0xE0B00000          @ 02383B88
    .word    0xE0B13083          @ 02383B8C
    .word    0x30433001          @ 02383B90
    .word    0xE0B00000          @ 02383B94
    .word    0xE0B13083          @ 02383B98
    .word    0x30433001          @ 02383B9C
    .word    0xE0B00000          @ 02383BA0
    .word    0xE0B13083          @ 02383BA4
    .word    0x30433001          @ 02383BA8
    .word    0xE0B00000          @ 02383BAC
    .word    0xE0B13083          @ 02383BB0
    .word    0x30433001          @ 02383BB4
    .word    0xE0B00000          @ 02383BB8
    .word    0xE0B13083          @ 02383BBC
    .word    0x30433001          @ 02383BC0
    .word    0xE0B00000          @ 02383BC4
    .word    0xE0B13083          @ 02383BC8
    .word    0x30433001          @ 02383BCC
    .word    0xE0B00000          @ 02383BD0
    .word    0xE0B13083          @ 02383BD4
    .word    0x30433001          @ 02383BD8
    .word    0xE0B00000          @ 02383BDC
    .word    0xE0B13083          @ 02383BE0
    .word    0x30433001          @ 02383BE4
    .word    0xE0B00000          @ 02383BE8
    .word    0xE0B13083          @ 02383BEC
    .word    0x30433001          @ 02383BF0
    .word    0xE0B00000          @ 02383BF4
    .word    0xE0B13083          @ 02383BF8
    .word    0x30433001          @ 02383BFC
    .word    0xE0B00000          @ 02383C00
    .word    0xE0B13083          @ 02383C04
    .word    0x30433001          @ 02383C08
    .word    0xE0B00000          @ 02383C0C
    .word    0xE0B13083          @ 02383C10
    .word    0x30433001          @ 02383C14
    .word    0xE0B00000          @ 02383C18
    .word    0xE0B13083          @ 02383C1C
    .word    0x30433001          @ 02383C20
    .word    0xE0B00000          @ 02383C24
    .word    0xE1A01003          @ 02383C28
    .word    0xE12FFF1E          @ 02383C2C

@ ======================================================================
@ irq_02383C30  [arm]  addr=0x02383C30 size=0x180  category=irq
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
irq_02383C30:
    .arm
    stmdb    sp!, {lr}                @ 02383C30 00402de9
    mov      ip, #0x4000000           @ 02383C34 01c3a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      ip, ip, #0x210           @ 02383C38 21ce8ce2 | HW: IME/IE/IF interrupt regs
    ldr      r1, [ip, #-8]            @ 02383C3C 08101ce5 | HW: IME/IE/IF interrupt regs
    cmp      r1, #0                   @ 02383C40 000051e3
    ldmeq    sp!, {pc}                @ 02383C44 0080bd08
    ldm      ip, {r1, r2}             @ 02383C48 06009ce8
    ands     r1, r1, r2               @ 02383C4C 021011e0
    ldmeq    sp!, {pc}                @ 02383C50 0080bd08
    mov      r3, #1                   @ 02383C54 0130a0e3
    mov      r0, #0                   @ 02383C58 0000a0e3
loc_02383C5C:
    ands     r2, r1, r3, lsl r0       @ 02383C5C 132011e0
    addeq    r0, r0, #1               @ 02383C60 01008002
    beq      loc_02383C5C             @ 02383C64 fcffff0a
    str      r2, [ip, #4]             @ 02383C68 04208ce5
    ldr      r1, [pc, #8]             @ 02383C6C 08109fe5
    ldr      r0, [r1, r0, lsl #2]     @ 02383C70 000191e7
    ldr      lr, [pc, #4]             @ 02383C74 04e09fe5
    bx       r0                       @ 02383C78 10ff2fe1
    .word    0x03807AD8          @ 02383C7C
    .word    0x037FB9A0          @ 02383C80
    .word    0xE59FC118          @ 02383C84
    .word    0xE3A03000          @ 02383C88
    .word    0xE59CC000          @ 02383C8C
    .word    0xE3A02001          @ 02383C90
    .word    0xE35C0000          @ 02383C94
    .word    0x0A00000D          @ 02383C98
    .word    0xE58C2048          @ 02383C9C
    .word    0xE58C305C          @ 02383CA0
    .word    0xE58C3060          @ 02383CA4
    .word    0xE59C0064          @ 02383CA8
    .word    0xE58C3064          @ 02383CAC
    .word    0xE1A0C000          @ 02383CB0
    .word    0xE35C0000          @ 02383CB4
    .word    0x1AFFFFF7          @ 02383CB8
    .word    0xE59FC0E0          @ 02383CBC
    .word    0xE58C3000          @ 02383CC0
    .word    0xE58C3004          @ 02383CC4
    .word    0xE59FC0D8          @ 02383CC8
    .word    0xE3A01001          @ 02383CCC
    .word    0xE1CC10B0          @ 02383CD0
    .word    0xE59FC0CC          @ 02383CD4
    .word    0xE1DC10B0          @ 02383CD8
    .word    0xE3510000          @ 02383CDC
    .word    0x049DF004          @ 02383CE0
    .word    0xE3A01000          @ 02383CE4
    .word    0xE1CC10B0          @ 02383CE8
    .word    0xE3A030D2          @ 02383CEC
    .word    0xE121F003          @ 02383CF0
    .word    0xE28C2008          @ 02383CF4
    .word    0xE5921000          @ 02383CF8
    .word    0xE3510000          @ 02383CFC
    .word    0x11D104B8          @ 02383D00
    .word    0x13500001          @ 02383D04
    .word    0x1591104C          @ 02383D08
    .word    0x1AFFFFFA          @ 02383D0C
    .word    0xE3510000          @ 02383D10
    .word    0x1A000002          @ 02383D14
    .word    0xE3A03092          @ 02383D18
    .word    0xE121F003          @ 02383D1C
    .word    0xE49DF004          @ 02383D20
    .word    0xE59C0004          @ 02383D24
    .word    0xE1510000          @ 02383D28
    .word    0x0AFFFFF9          @ 02383D2C
    .word    0xE59C300C          @ 02383D30
    .word    0xE3530000          @ 02383D34
    .word    0x0A000003          @ 02383D38
    .word    0xE92D1003          @ 02383D3C
    .word    0xE1A0E00F          @ 02383D40
    .word    0xE12FFF13          @ 02383D44
    .word    0xE8BD1003          @ 02383D48
    .word    0xE58C1004          @ 02383D4C
    .word    0xE14F2000          @ 02383D50
    .word    0xE5A02000          @ 02383D54
    .word    0xE9BD000C          @ 02383D58
    .word    0xE9A0000C          @ 02383D5C
    .word    0xE9BD500C          @ 02383D60
    .word    0xE9C07FFC          @ 02383D64
    .word    0xE2800034          @ 02383D68
    .word    0xE9A04000          @ 02383D6C
    .word    0xE3A030D3          @ 02383D70
    .word    0xE121F003          @ 02383D74
    .word    0xE9A02000          @ 02383D78
    .word    0xE591D044          @ 02383D7C
    .word    0xE3A030D2          @ 02383D80
    .word    0xE121F003          @ 02383D84
    .word    0xE5B12000          @ 02383D88
    .word    0xE169F002          @ 02383D8C
    .word    0xE591E040          @ 02383D90
    .word    0xE9D17FFF          @ 02383D94
    .word    0xE1A00000          @ 02383D98
    .word    0xE82D500F          @ 02383D9C
    .word    0xE8BD8000          @ 02383DA0
    .word    0x03807BEC          @ 02383DA4
    .word    0x03807C84          @ 02383DA8
    .word    0xE12FFF1E          @ 02383DAC

@ ======================================================================
@ irq_02383DB0  [arm]  addr=0x02383DB0 size=0x10C  category=irq (inferred)
@   - Uses multiply instructions
@   - Calls: irq_disable_mask
@   - Called from 0 known site(s)
@ ======================================================================
irq_02383DB0:
    .arm
    push     {r3, r4, r5, lr}         @ 02383DB0 38402de9
    mov      r1, #0xc                 @ 02383DB4 0c10a0e3
    mul      r5, r0, r1               @ 02383DB8 900105e0
    ldr      r2, [pc, #0x64]          @ 02383DBC 64209fe5
    ldr      r3, [pc, #0x64]          @ 02383DC0 64309fe5
    lsl      r4, r0, #1               @ 02383DC4 8040a0e1
    ldr      r1, [r2, r5]             @ 02383DC8 051092e7
    mov      r0, #0                   @ 02383DCC 0000a0e3
    ldrh     r3, [r3, r4]             @ 02383DD0 b43093e1
    mov      r4, #1                   @ 02383DD4 0140a0e3
    str      r0, [r2, r5]             @ 02383DD8 050082e7
    cmp      r1, #0                   @ 02383DDC 000051e3
    lsl      r4, r4, r3               @ 02383DE0 1443a0e1
    beq      loc_02383DF8             @ 02383DE4 0300000a
    ldr      r0, [pc, #0x40]          @ 02383DE8 40009fe5
    ldr      r0, [r0, r5]             @ 02383DEC 050090e7
    mov      lr, pc                   @ 02383DF0 0fe0a0e1
    bx       r1                       @ 02383DF4 11ff2fe1
loc_02383DF8:
    ldr      r2, [pc, #0x34]          @ 02383DF8 34209fe5
    ldr      r0, [pc, #0x34]          @ 02383DFC 34009fe5
    ldr      r1, [r2]                 @ 02383E00 001092e5
    orr      r1, r1, r4               @ 02383E04 041081e1
    str      r1, [r2]                 @ 02383E08 001082e5
    ldr      r0, [r0, r5]             @ 02383E0C 050090e7
    cmp      r0, #0                   @ 02383E10 000050e3
    bne      loc_02383E20             @ 02383E14 0100001a
    mov      r0, r4                   @ 02383E18 0400a0e1
    bl       irq_disable_mask         @ 02383E1C 9d0000eb
loc_02383E20:
    pop      {r3, r4, r5, lr}         @ 02383E20 3840bde8
    bx       lr                       @ 02383E24 1eff2fe1
    .word    0x03807BF4          @ 02383E28
    .word    0x03807AC4          @ 02383E2C
    .word    0x03807BFC          @ 02383E30
    .word    0x0380FFF8          @ 02383E34
    .word    0x03807BF8          @ 02383E38
    .word    0xE59FC004          @ 02383E3C
    .word    0xE3A00000          @ 02383E40
    .word    0xE12FFF1C          @ 02383E44
    .word    0x037FBACC          @ 02383E48
    .word    0xE59FC004          @ 02383E4C
    .word    0xE3A00001          @ 02383E50
    .word    0xE12FFF1C          @ 02383E54
    .word    0x037FBACC          @ 02383E58
    .word    0xE59FC004          @ 02383E5C
    .word    0xE3A00002          @ 02383E60
    .word    0xE12FFF1C          @ 02383E64
    .word    0x037FBACC          @ 02383E68
    .word    0xE59FC004          @ 02383E6C
    .word    0xE3A00003          @ 02383E70
    .word    0xE12FFF1C          @ 02383E74
    .word    0x037FBACC          @ 02383E78
    .word    0xE59FC004          @ 02383E7C
    .word    0xE3A00004          @ 02383E80
    .word    0xE12FFF1C          @ 02383E84
    .word    0x037FBACC          @ 02383E88
    .word    0xE59FC004          @ 02383E8C
    .word    0xE3A00005          @ 02383E90
    .word    0xE12FFF1C          @ 02383E94
    .word    0x037FBACC          @ 02383E98
    .word    0xE59FC004          @ 02383E9C
    .word    0xE3A00006          @ 02383EA0
    .word    0xE12FFF1C          @ 02383EA4
    .word    0x037FBACC          @ 02383EA8
    .word    0xE59FC004          @ 02383EAC
    .word    0xE3A00007          @ 02383EB0
    .word    0xE12FFF1C          @ 02383EB4
    .word    0x037FBACC          @ 02383EB8

@ ======================================================================
@ sub_02383EBC  [arm]  addr=0x02383EBC size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02383EBC:
    .arm
    push     {r3, lr}                 @ 02383EBC 08402de9
    ldr      r2, [pc, #0x38]          @ 02383EC0 38209fe5
    ldr      r0, [pc, #0x38]          @ 02383EC4 38009fe5
    ldr      r1, [r2]                 @ 02383EC8 001092e5
    ldr      r3, [r0, #0x60]          @ 02383ECC 603090e5
    add      r0, r1, #1               @ 02383ED0 010081e2
    str      r0, [r2]                 @ 02383ED4 000082e5
    cmp      r3, #0                   @ 02383ED8 000053e3
    beq      loc_02383EE8             @ 02383EDC 0100000a
    mov      lr, pc                   @ 02383EE0 0fe0a0e1
    bx       r3                       @ 02383EE4 13ff2fe1
loc_02383EE8:
    ldr      r1, [pc, #0x18]          @ 02383EE8 18109fe5
    ldr      r0, [r1]                 @ 02383EEC 000091e5
    orr      r0, r0, #1               @ 02383EF0 010080e3
    str      r0, [r1]                 @ 02383EF4 000081e5
    pop      {r3, lr}                 @ 02383EF8 0840bde8
    bx       lr                       @ 02383EFC 1eff2fe1
    .word    0x02FFFC3C          @ 02383F00
    .word    0x03807BF4          @ 02383F04
    .word    0x0380FFF8          @ 02383F08

@ ======================================================================
@ sub_02383F0C  [arm]  addr=0x02383F0C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02383F0C:
    .arm
    ldr      r0, [pc, #0x14]          @ 02383F0C 14009fe5
    mov      r2, #0                   @ 02383F10 0020a0e3
    str      r2, [r0, #4]             @ 02383F14 042080e5
    ldr      r1, [pc, #0xc]           @ 02383F18 0c109fe5
    str      r2, [r0]                 @ 02383F1C 002080e5
    str      r2, [r1]                 @ 02383F20 002081e5
    bx       lr                       @ 02383F24 1eff2fe1
    .word    0x03807BEC          @ 02383F28
    .word    0x02FFFC3C          @ 02383F2C

@ ======================================================================
@ sub_02383F30  [arm]  addr=0x02383F30 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02383F30:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02383F30 f0472de9
    ldr      r4, [pc, #0x84]          @ 02383F34 84409fe5
    mov      r8, #0                   @ 02383F38 0080a0e3
    mov      r2, #0xc                 @ 02383F3C 0c20a0e3
    ldr      r5, [pc, #0x7c]          @ 02383F40 7c509fe5
    ldr      r7, [pc, #0x7c]          @ 02383F44 7c709fe5
    mov      lr, r8                   @ 02383F48 08e0a0e1
    mov      sb, r8                   @ 02383F4C 0890a0e1
    mov      ip, #1                   @ 02383F50 01c0a0e3
    mov      r3, r2                   @ 02383F54 0230a0e1

@ ======================================================================
@ sub_02383F58  [arm]  addr=0x02383F58 size=0x24  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02383F7C, sub_02383FA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02383F58:
    .arm
    tst      r0, #1                   @ 02383F58 010010e3
    beq      loc_02383FA8             @ 02383F5C 1100000a
    mov      sl, r8                   @ 02383F60 08a0a0e1
    cmp      sb, #8                   @ 02383F64 080059e3
    blt      sub_02383F7C             @ 02383F68 030000ba
    cmp      sb, #0xb                 @ 02383F6C 0b0059e3
    suble    r6, sb, #8               @ 02383F70 086049d2
    mlale    sl, r6, r3, r7           @ 02383F74 96732ad0
    ble      sub_02383FA0             @ 02383F78 080000da

@ ======================================================================
@ sub_02383F7C  [arm]  addr=0x02383F7C size=0x18  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02383F94, sub_02383FA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02383F7C:
    .arm
    cmp      sb, #3                   @ 02383F7C 030059e3
    blt      sub_02383F94             @ 02383F80 030000ba
    cmp      sb, #6                   @ 02383F84 060059e3
    addle    r6, sb, #1               @ 02383F88 016089d2
    mlale    sl, r6, r2, r7           @ 02383F8C 96722ad0
    ble      sub_02383FA0             @ 02383F90 020000da

@ ======================================================================
@ sub_02383F94  [arm]  addr=0x02383F94 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02383F94:
    .arm
    cmp      sb, #0                   @ 02383F94 000059e3
    strne    r1, [r4, sb, lsl #2]     @ 02383F98 09118417
    moveq    sl, r5                   @ 02383F9C 05a0a001

@ ======================================================================
@ sub_02383FA0  [arm]  addr=0x02383FA0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02383F58
@   - Called from 2 known site(s)
@ ======================================================================
sub_02383FA0:
    .arm
    cmp      sl, #0                   @ 02383FA0 00005ae3
    stmne    sl, {r1, ip, lr}         @ 02383FA4 02508a18
loc_02383FA8:
    add      sb, sb, #1               @ 02383FA8 019089e2
    cmp      sb, #0x19                @ 02383FAC 190059e3
    lsr      r0, r0, #1               @ 02383FB0 a000a0e1
    blt      sub_02383F58             @ 02383FB4 e7ffffba
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 02383FB8 f047bde8
    bx       lr                       @ 02383FBC 1eff2fe1
    .word    0x03807AD8          @ 02383FC0
    .word    0x03807C54          @ 02383FC4
    .word    0x03807BF4          @ 02383FC8

@ ======================================================================
@ irq_02383FCC  [arm]  addr=0x02383FCC size=0x48  category=irq (inferred)
@   - Uses multiply instructions
@   - Calls: irq_enable_mask
@   - Called from 1 known site(s)
@ ======================================================================
irq_02383FCC:
    .arm
    push     {r3, r4, r5, lr}         @ 02383FCC 38402de9
    mov      r3, #0xc                 @ 02383FD0 0c30a0e3
    mul      r5, r0, r3               @ 02383FD4 900305e0
    ldr      r4, [pc, #0x28]          @ 02383FD8 28409fe5
    ldr      r3, [pc, #0x28]          @ 02383FDC 28309fe5
    str      r1, [r4, r5]             @ 02383FE0 051084e7
    add      r0, r0, #3               @ 02383FE4 030080e2
    mov      r4, #1                   @ 02383FE8 0140a0e3
    lsl      r0, r4, r0               @ 02383FEC 1400a0e1
    str      r2, [r3, r5]             @ 02383FF0 052083e7
    bl       irq_enable_mask          @ 02383FF4 190000eb
    ldr      r0, [pc, #0x10]          @ 02383FF8 10009fe5
    str      r4, [r0, r5]             @ 02383FFC 054080e7
    pop      {r3, r4, r5, lr}         @ 02384000 3840bde8
    bx       lr                       @ 02384004 1eff2fe1
    .word    0x03807C24          @ 02384008
    .word    0x03807C2C          @ 0238400C
    .word    0x03807C28          @ 02384010

@ ======================================================================
@ irq_02384014  [arm]  addr=0x02384014 size=0x34  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Calls: irq_02384048
@   - Called from 4 known site(s)
@ ======================================================================
irq_02384014:
    .arm
    push     {r4, lr}                 @ 02384014 10402de9
    mov      r4, r0                   @ 02384018 0040a0e1
    bl       irq_02384048             @ 0238401C 090000eb
    ldr      r1, [pc, #0x1c]          @ 02384020 1c109fe5 | HW: IME/IE/IF interrupt regs
    ldr      r3, [r1]                 @ 02384024 003091e5 | HW: IME/IE/IF interrupt regs
    sub      r2, r1, #8               @ 02384028 082041e2
    str      r4, [r1]                 @ 0238402C 004081e5 | HW: IME/IE/IF interrupt regs
    ldrh     r1, [r2]                 @ 02384030 b010d2e1
    strh     r0, [r2]                 @ 02384034 b000c2e1
    mov      r0, r3                   @ 02384038 0300a0e1
    pop      {r4, lr}                 @ 0238403C 1040bde8
    bx       lr                       @ 02384040 1eff2fe1
    .word    0x04000210          @ 02384044 | HW: IME/IE/IF interrupt regs

@ ======================================================================
@ irq_02384048  [arm]  addr=0x02384048 size=0x18  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
irq_02384048:
    .arm
    ldr      r2, [pc, #0xc]           @ 02384048 0c209fe5 | HW: IME/IE/IF interrupt regs
    mov      r1, #0                   @ 0238404C 0010a0e3
    ldrh     r0, [r2]                 @ 02384050 b000d2e1 | HW: IME/IE/IF interrupt regs
    strh     r1, [r2]                 @ 02384054 b010c2e1 | HW: IME/IE/IF interrupt regs
    bx       lr                       @ 02384058 1eff2fe1
    .word    0x04000208          @ 0238405C | HW: IME/IE/IF interrupt regs

@ ======================================================================
@ irq_enable_mask  [arm]  addr=0x02384060 size=0x38  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Calls: irq_02384048
@   - Called from 16 known site(s)
@ ======================================================================
irq_enable_mask:
    .arm
    push     {r4, lr}                 @ 02384060 10402de9
    mov      r4, r0                   @ 02384064 0040a0e1
    bl       irq_02384048             @ 02384068 f6ffffeb
    ldr      ip, [pc, #0x20]          @ 0238406C 20c09fe5 | HW: IME/IE/IF interrupt regs
    ldr      r3, [ip]                 @ 02384070 00309ce5 | HW: IME/IE/IF interrupt regs
    sub      r2, ip, #8               @ 02384074 08204ce2
    orr      r1, r3, r4               @ 02384078 041083e1
    str      r1, [ip]                 @ 0238407C 00108ce5 | HW: IME/IE/IF interrupt regs
    ldrh     r1, [r2]                 @ 02384080 b010d2e1
    strh     r0, [r2]                 @ 02384084 b000c2e1
    mov      r0, r3                   @ 02384088 0300a0e1
    pop      {r4, lr}                 @ 0238408C 1040bde8
    bx       lr                       @ 02384090 1eff2fe1
    .word    0x04000210          @ 02384094 | HW: IME/IE/IF interrupt regs

@ ======================================================================
@ irq_disable_mask  [arm]  addr=0x02384098 size=0x3C  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Calls: irq_02384048
@   - Called from 14 known site(s)
@ ======================================================================
irq_disable_mask:
    .arm
    push     {r4, lr}                 @ 02384098 10402de9
    mov      r4, r0                   @ 0238409C 0040a0e1
    bl       irq_02384048             @ 023840A0 e8ffffeb
    ldr      ip, [pc, #0x24]          @ 023840A4 24c09fe5 | HW: IME/IE/IF interrupt regs
    mvn      r1, r4                   @ 023840A8 0410e0e1
    ldr      r3, [ip]                 @ 023840AC 00309ce5 | HW: IME/IE/IF interrupt regs
    sub      r2, ip, #8               @ 023840B0 08204ce2
    and      r1, r3, r1               @ 023840B4 011003e0
    str      r1, [ip]                 @ 023840B8 00108ce5 | HW: IME/IE/IF interrupt regs
    ldrh     r1, [r2]                 @ 023840BC b010d2e1
    strh     r0, [r2]                 @ 023840C0 b000c2e1
    mov      r0, r3                   @ 023840C4 0300a0e1
    pop      {r4, lr}                 @ 023840C8 1040bde8
    bx       lr                       @ 023840CC 1eff2fe1
    .word    0x04000210          @ 023840D0 | HW: IME/IE/IF interrupt regs

@ ======================================================================
@ irq_023840D4  [arm]  addr=0x023840D4 size=0x34  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Calls: irq_02384048
@   - Called from 3 known site(s)
@ ======================================================================
irq_023840D4:
    .arm
    push     {r4, lr}                 @ 023840D4 10402de9
    mov      r4, r0                   @ 023840D8 0040a0e1
    bl       irq_02384048             @ 023840DC d9ffffeb
    ldr      r1, [pc, #0x1c]          @ 023840E0 1c109fe5 | HW: IME/IE/IF interrupt regs
    ldr      r3, [r1]                 @ 023840E4 003091e5 | HW: IME/IE/IF interrupt regs
    sub      r2, r1, #0xc             @ 023840E8 0c2041e2
    str      r4, [r1]                 @ 023840EC 004081e5 | HW: IME/IE/IF interrupt regs
    ldrh     r1, [r2]                 @ 023840F0 b010d2e1
    strh     r0, [r2]                 @ 023840F4 b000c2e1
    mov      r0, r3                   @ 023840F8 0300a0e1
    pop      {r4, lr}                 @ 023840FC 1040bde8
    bx       lr                       @ 02384100 1eff2fe1
    .word    0x04000214          @ 02384104 | HW: IME/IE/IF interrupt regs

@ ======================================================================
@ thunk_02384108  [arm]  addr=0x02384108 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02384108:
    .arm
    ldr      r0, [pc, #4]             @ 02384108 04009fe5
    ldrh     r0, [r0]                 @ 0238410C b000d0e1
    bx       lr                       @ 02384110 1eff2fe1
    .word    0x03807C60          @ 02384114

@ ======================================================================
@ sub_02384118  [arm]  addr=0x02384118 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_halt_forever
@   - Called from 0 known site(s)
@ ======================================================================
sub_02384118:
    .arm
    push     {r3, lr}                 @ 02384118 08402de9
    and      r0, r1, #0x7f00          @ 0238411C 7f0c01e2
    lsl      r0, r0, #8               @ 02384120 0004a0e1
    lsr      r0, r0, #0x10            @ 02384124 2008a0e1
    cmp      r0, #0x10                @ 02384128 100050e3
    ldreq    r0, [pc, #0x14]          @ 0238412C 14009f05
    moveq    r1, #1                   @ 02384130 0110a003
    strheq   r1, [r0]                 @ 02384134 b010c001
    beq      loc_02384140             @ 02384138 0000000a
    bl       os_halt_forever          @ 0238413C e90900eb
loc_02384140:
    pop      {r3, lr}                 @ 02384140 0840bde8
    bx       lr                       @ 02384144 1eff2fe1
    .word    0x03807C60          @ 02384148

