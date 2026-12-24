@ FILE 013_wifi_hw_02397D74.s  addr=0x02397D74-0x0239A618  category=wifi_hw
@ Mostly: WiFi hardware access. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ wifi_hw_02397D74  [arm]  addr=0x02397D74 size=0x3C0  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Contains a loop
@   - Calls: wifi_hw_02397D74, display_02398AD8, sub_02393508
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_02397D74:
    .arm
    ldr      r0, [pc, #0x3ac]         @ 02397D74 ac039fe5
    add      fp, sb, #0x600           @ 02397D78 06bc89e2
    str      r0, [sp, #0x38]          @ 02397D7C 38008de5
    add      r0, sb, #0x2fc           @ 02397D80 bf0f89e2
    add      r1, r0, #0x400           @ 02397D84 011b80e2
    lsl      r0, sl, #2               @ 02397D88 0a01a0e1
    ldrh     r5, [r1, r0]             @ 02397D8C b05091e1
    ldr      r0, [sp, #0x38]          @ 02397D90 38009de5
    add      r6, r1, sl, lsl #2       @ 02397D94 0a6181e0
    str      r0, [sp, #0x34]          @ 02397D98 34008de5
    ldr      r0, [sp, #0x38]          @ 02397D9C 38009de5
    str      r0, [sp, #0x7c]          @ 02397DA0 7c008de5
    str      r0, [sp, #0x80]          @ 02397DA4 80008de5
    ldr      r0, [sp, #0x3c]          @ 02397DA8 3c009de5
    lsl      r0, r0, #0x10            @ 02397DAC 0008a0e1
    str      r0, [sp, #0xac]          @ 02397DB0 ac008de5
    ldr      r0, [sp, #0x38]          @ 02397DB4 38009de5
    str      r0, [sp, #0x84]          @ 02397DB8 84008de5
    str      r0, [sp, #0x88]          @ 02397DBC 88008de5
    str      r0, [sp, #0xb0]          @ 02397DC0 b0008de5
    str      r0, [sp, #0xb4]          @ 02397DC4 b4008de5
    add      r0, sb, #0x100           @ 02397DC8 010c89e2
    str      r0, [sp, #0xb8]          @ 02397DCC b8008de5
    ldr      r0, [sp, #0x38]          @ 02397DD0 38009de5
    str      r0, [sp, #0xbc]          @ 02397DD4 bc008de5
    str      r0, [sp, #0xc0]          @ 02397DD8 c0008de5
    str      r0, [sp, #0xc4]          @ 02397DDC c4008de5
    b        loc_02397FAC             @ 02397DE0 710000ea
loc_02397DE4:
    add      r4, r7, r5, lsl #5       @ 02397DE4 854287e0
    ldrh     r1, [r4, #0xa]           @ 02397DE8 ba10d4e1
    ldr      r0, [sp, #0x30]          @ 02397DEC 30009de5
    ldrh     r2, [r4, #8]             @ 02397DF0 b820d4e1
    and      r0, r1, r0               @ 02397DF4 000001e0
    lsl      r0, r0, #0x10            @ 02397DF8 0008a0e1
    orr      r0, r2, r0, lsr #16      @ 02397DFC 200882e1
    strh     r0, [r4, #8]             @ 02397E00 b800c4e1
    ldrh     r0, [r4, #8]             @ 02397E04 b800d4e1
    ldrh     r1, [r4, #6]             @ 02397E08 b610d4e1
    mvn      r0, r0                   @ 02397E0C 0000e0e1
    lsl      r0, r0, #0x10            @ 02397E10 0008a0e1
    and      r0, r1, r0, lsr #16      @ 02397E14 200801e0
    strh     r0, [r4, #6]             @ 02397E18 b600c4e1
    ldrh     r1, [r4, #6]             @ 02397E1C b610d4e1
    ldr      r0, [sp, #0xac]          @ 02397E20 ac009de5
    and      r0, r1, r0, lsr #16      @ 02397E24 200801e0
    strh     r0, [r4, #6]             @ 02397E28 b600c4e1
    mov      r0, #0                   @ 02397E2C 0000a0e3
    strh     r0, [r4, #0xa]           @ 02397E30 ba00c4e1
    ldrh     r0, [r4, #6]             @ 02397E34 b600d4e1
    cmp      r0, #0                   @ 02397E38 000050e3
    beq      loc_02397EC0             @ 02397E3C 1f00000a
    ldrh     r0, [r4, #2]             @ 02397E40 b200d4e1
    tst      r0, #8                   @ 02397E44 080010e3
    bne      loc_02397E58             @ 02397E48 0200001a
    ldrh     r0, [r4, #0x12]          @ 02397E4C b201d4e1
    cmp      r0, #0                   @ 02397E50 000050e3
    beq      loc_02397EC0             @ 02397E54 1900000a
loc_02397E58:
    ldrh     r0, [r4, #0x12]          @ 02397E58 b201d4e1
    cmp      r0, #0                   @ 02397E5C 000050e3
    subne    r0, r0, #1               @ 02397E60 01004012
    strhne   r0, [r4, #0x12]          @ 02397E64 b201c411
    ldrh     r1, [r4]                 @ 02397E68 b010d4e1
    ldr      r0, [sp, #0xb0]          @ 02397E6C b0009de5
    cmp      r1, r0                   @ 02397E70 000051e1
    ldreq    r0, [sp, #0x7c]          @ 02397E74 7c009d05
    strheq   r0, [r6, #2]             @ 02397E78 b200c601
    ldr      r1, [sp, #0x38]          @ 02397E7C 38109de5
    ldr      r0, [sp, #0xb4]          @ 02397E80 b4009de5
    cmp      r1, r0                   @ 02397E84 000051e1
    ldrh     r0, [r4]                 @ 02397E88 b000d4e1
    strh     r0, [r6]                 @ 02397E8C b000c6e1
    ldr      r0, [sp, #0x80]          @ 02397E90 80009de5
    strh     r0, [r4]                 @ 02397E94 b000c4e1
    lsleq    r0, r5, #0x10            @ 02397E98 0508a001
    lsreq    r0, r0, #0x10            @ 02397E9C 2008a001
    streq    r0, [sp, #0x34]          @ 02397EA0 34008d05
    ldrne    r0, [sp, #0x38]          @ 02397EA4 38009d15
    lslne    r0, r0, #5               @ 02397EA8 8002a011
    strhne   r5, [r7, r0]             @ 02397EAC b0508711
    lsl      r0, r5, #0x10            @ 02397EB0 0508a0e1
    lsr      r0, r0, #0x10            @ 02397EB4 2008a0e1
    str      r0, [sp, #0x38]          @ 02397EB8 38008de5
    b        loc_02397FA8             @ 02397EBC 390000ea
loc_02397EC0:
    bl       #0x33b7854               @ 02397EC0 637e40eb
    mov      r1, #0x81                @ 02397EC4 8110a0e3
    strh     r1, [r0]                 @ 02397EC8 b010c0e1
    ldrh     r1, [r4, #6]             @ 02397ECC b610d4e1
    ldr      r3, [sp, #0xb8]          @ 02397ED0 b8309de5
    cmp      r1, #0                   @ 02397ED4 000051e3
    moveq    r1, #0                   @ 02397ED8 0010a003
    movne    r1, #0xf                 @ 02397EDC 0f10a013
    strh     r1, [r0, #2]             @ 02397EE0 b210c0e1
    mov      r1, #0x14                @ 02397EE4 1410a0e3
    strh     r1, [r0, #8]             @ 02397EE8 b810c0e1
    ldrh     r1, [r4, #2]             @ 02397EEC b210d4e1
    strh     r1, [r0, #0xa]           @ 02397EF0 ba10c0e1
    ldrh     r1, [r4, #4]             @ 02397EF4 b410d4e1
    strh     r1, [r0, #0xc]           @ 02397EF8 bc10c0e1
    ldrh     r1, [r4, #6]             @ 02397EFC b610d4e1
    strh     r1, [r0, #0xe]           @ 02397F00 be10c0e1
    ldrh     r1, [r4, #8]             @ 02397F04 b810d4e1
    strh     r1, [r0, #0x10]          @ 02397F08 b011c0e1
    ldrh     r1, [r4, #0xe]           @ 02397F0C be10d4e1
    strh     r1, [r0, #0x18]          @ 02397F10 b811c0e1
    ldr      r1, [r4, #0x14]          @ 02397F14 141094e5
    str      r1, [r0, #0x14]          @ 02397F18 141080e5
    ldr      r1, [r4, #0x18]          @ 02397F1C 181094e5
    str      r1, [r0, #0x1c]          @ 02397F20 1c1080e5
    ldr      r1, [r4, #0x1c]          @ 02397F24 1c1094e5
    str      r1, [r0, #0x20]          @ 02397F28 201080e5
    ldrh     r1, [r4, #0x10]          @ 02397F2C b011d4e1
    strh     r1, [r0, #0x1a]          @ 02397F30 ba11c0e1
    ldrh     r3, [r3, #0x88]          @ 02397F34 b838d3e1
    ldrh     r1, [sb, #0x30]          @ 02397F38 b013d9e1
    cmp      r3, #0                   @ 02397F3C 000053e3
    ldrh     r2, [sb, #0x32]          @ 02397F40 b223d9e1
    moveq    r3, r1                   @ 02397F44 0130a001
    movne    r3, r2                   @ 02397F48 0230a011
    strh     r3, [r0, #0x24]          @ 02397F4C b432c0e1
    ldr      r3, [sp, #0xb8]          @ 02397F50 b8309de5
    ldrh     r3, [r3, #0x88]          @ 02397F54 b838d3e1
    cmp      r3, #0                   @ 02397F58 000053e3
    movne    r2, r1                   @ 02397F5C 0120a011
    strh     r2, [r0, #0x26]          @ 02397F60 b622c0e1
    bl       #0x33b7808               @ 02397F64 277e40eb
    ldrh     r1, [r4]                 @ 02397F68 b010d4e1
    ldr      r0, [sp, #0xbc]          @ 02397F6C bc009de5
    cmp      r1, r0                   @ 02397F70 000051e1
    ldreq    r0, [sp, #0x84]          @ 02397F74 84009d05
    strheq   r0, [r6, #2]             @ 02397F78 b200c601
    ldrh     r0, [r4]                 @ 02397F7C b000d4e1
    strh     r0, [r6]                 @ 02397F80 b000c6e1
    ldr      r0, [sp, #0x88]          @ 02397F84 88009de5
    strh     r0, [r4]                 @ 02397F88 b000c4e1
    ldrh     r1, [fp, #0xfa]          @ 02397F8C ba1fdbe1
    ldr      r0, [sp, #0xc0]          @ 02397F90 c0009de5
    cmp      r1, r0                   @ 02397F94 000051e1
    strheq   r5, [fp, #0xf8]          @ 02397F98 b85fcb01
    lslne    r0, r1, #5               @ 02397F9C 8102a011
    strhne   r5, [r7, r0]             @ 02397FA0 b0508711
    strh     r5, [fp, #0xfa]          @ 02397FA4 ba5fcbe1
loc_02397FA8:
    ldrh     r5, [r6]                 @ 02397FA8 b050d6e1
loc_02397FAC:
    ldr      r0, [sp, #0xc4]          @ 02397FAC c4009de5
    cmp      r5, r0                   @ 02397FB0 000055e1
    bne      loc_02397DE4             @ 02397FB4 8affff1a
    ldr      r3, [pc, #0x168]         @ 02397FB8 68319fe5
    ldr      r0, [sp, #0x38]          @ 02397FBC 38009de5
    mov      r1, #0                   @ 02397FC0 0010a0e3
    cmp      r0, r3                   @ 02397FC4 030050e1
    beq      loc_02398004             @ 02397FC8 0d00000a
    add      r0, sb, sl, lsl #2       @ 02397FCC 0a0189e0
    add      r2, r0, #0x700           @ 02397FD0 072c80e2
    ldr      r0, [sp, #0x38]          @ 02397FD4 38009de5
    ldrh     r4, [r2, #0xc]           @ 02397FD8 bc40d2e1
    lsl      r0, r0, #5               @ 02397FDC 8002a0e1
    strh     r4, [r7, r0]             @ 02397FE0 b04087e1
    ldrh     r0, [r2, #0xe]           @ 02397FE4 be00d2e1
    cmp      r0, r3                   @ 02397FE8 030050e1
    ldreq    r0, [sp, #0x38]          @ 02397FEC 38009d05
    strheq   r0, [r2, #0xe]           @ 02397FF0 be00c201
    add      r0, sb, sl, lsl #2       @ 02397FF4 0a0189e0
    add      r2, r0, #0x700           @ 02397FF8 072c80e2
    ldr      r0, [sp, #0x34]          @ 02397FFC 34009de5
    strh     r0, [r2, #0xc]           @ 02398000 bc00c2e1
loc_02398004:
    add      sl, sl, #1               @ 02398004 01a08ae2
    cmp      sl, #4                   @ 02398008 04005ae3
    blt      wifi_hw_02397D74         @ 0239800C 58ffffba
    add      r0, sb, #0x31c           @ 02398010 c70f89e2
    str      r1, [sb, #0x734]         @ 02398014 341789e5
    add      r0, r0, #0x400           @ 02398018 010b80e2
loc_0239801C:
    bl       #0x33acd14               @ 0239801C 3c5340eb
loc_02398020:
    mov      r0, #0                   @ 02398020 0000a0e3
    strh     r0, [r8, #0x62]          @ 02398024 b206c8e1
    strh     r0, [r8, #0x64]          @ 02398028 b406c8e1
    b        loc_02398118             @ 0239802C 390000ea
loc_02398030:
    ldrsh    r0, [r8, #0x62]          @ 02398030 f206d8e1
    cmp      r0, #1                   @ 02398034 010050e3
    ldrshne  r0, [r8, #0x64]          @ 02398038 f406d811
    cmpne    r0, #1                   @ 0239803C 01005013
    movne    r5, #0                   @ 02398040 0050a013
    bne      loc_023980B4             @ 02398044 1a00001a
    ldrh     r3, [r8, #0x40]          @ 02398048 b034d8e1
    mov      r0, r4                   @ 0239804C 0400a0e1
    mov      r1, r7                   @ 02398050 0710a0e1
    mov      r2, r6                   @ 02398054 0620a0e1
    bl       display_02398AD8         @ 02398058 9e0200eb
    ldrh     r1, [sp, #0xc8]          @ 0239805C b81cdde1
    mov      r5, r0                   @ 02398060 0050a0e1
    orr      r0, r1, #0x8000          @ 02398064 020981e3
    strh     r0, [sp, #0xc8]          @ 02398068 b80ccde1
    b        loc_023980B4             @ 0239806C 100000ea
loc_02398070:
    mov      r5, #0                   @ 02398070 0050a0e3
    strh     r5, [r8, #0x9e]          @ 02398074 be59c8e1
    ldr      r7, [pc, #0xac]          @ 02398078 ac709fe5
    ldrh     r1, [sp, #0xc8]          @ 0239807C b81cdde1
    sub      r0, r7, #0xd7            @ 02398080 d70047e2
    and      r0, r1, r0               @ 02398084 000001e0
    strh     r0, [sp, #0xc8]          @ 02398088 b80ccde1
    ldr      r6, [sp, #0x74]          @ 0239808C 74609de5
    mov      r4, r5                   @ 02398090 0540a0e1
    bl       #0x33ae3cc               @ 02398094 cc5840eb
    ldrsh    r1, [r8, #0x62]          @ 02398098 f216d8e1
    add      r1, r1, #1               @ 0239809C 011081e2
    strh     r1, [r8, #0x62]          @ 023980A0 b216c8e1
    ldrsh    r1, [r8, #0x64]          @ 023980A4 f416d8e1
    add      r1, r1, #1               @ 023980A8 011081e2
    strh     r1, [r8, #0x64]          @ 023980AC b416c8e1
    bl       #0x33ae3e0               @ 023980B0 ca5840eb
loc_023980B4:
    lsl      r0, r6, #0x10            @ 023980B4 0608a0e1
    lsr      r0, r0, #0x10            @ 023980B8 2008a0e1
    str      r0, [sp]                 @ 023980BC 00008de5
    ldr      r0, [pc, #0x68]          @ 023980C0 68009fe5 | HW: WiFi hardware
    str      r5, [sp, #4]             @ 023980C4 04508de5
    ldrh     r1, [r0]                 @ 023980C8 b010d0e1 | HW: WiFi hardware
    lsl      r0, r4, #0x10            @ 023980CC 0408a0e1
    str      r1, [sp, #8]             @ 023980D0 08108de5
    lsr      r0, r0, #0x10            @ 023980D4 2008a0e1
    str      r0, [sp, #0xc]           @ 023980D8 0c008de5
    ldrh     r0, [sp, #0xc8]          @ 023980DC b80cdde1
    lsl      r3, r7, #0x10            @ 023980E0 0738a0e1
    str      r0, [sp, #0x10]          @ 023980E4 10008de5
    ldr      r2, [r8, #0x7c]          @ 023980E8 7c2098e5
    mov      r1, #0                   @ 023980EC 0010a0e3
    str      r2, [sp, #0x14]          @ 023980F0 14208de5
    add      r0, sp, #0xcc            @ 023980F4 cc008de2
    mov      r2, r1                   @ 023980F8 0120a0e1
    lsr      r3, r3, #0x10            @ 023980FC 2338a0e1
    bl       sub_02393508             @ 02398100 00edffeb
    strh     r6, [r8, #0x68]          @ 02398104 b866c8e1
    ldrh     r0, [sp, #0xc8]          @ 02398108 b80cdde1
    strh     r0, [r8, #0x6a]          @ 0239810C ba06c8e1
    strh     r7, [r8, #0x6c]          @ 02398110 bc76c8e1
    strh     r4, [r8, #0x6e]          @ 02398114 be46c8e1
loc_02398118:
    add      sp, sp, #0x2cc           @ 02398118 b3df8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0239811C f04fbde8
    bx       lr                       @ 02398120 1eff2fe1
    .word    0x027F87B4          @ 02398124
    .word    0x0000FFFF          @ 02398128
    .word    0x000080D6          @ 0239812C
    .word    0x048080F8          @ 02398130 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_02398134  [arm]  addr=0x02398134 size=0xF0  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Uses multiply instructions
@   - Calls: sub_02392C60, display_02398AD8, sub_02393508
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_02398134:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02398134 f0412de9
    sub      sp, sp, #0x218           @ 02398138 86df4de2
    ldr      r1, [pc, #0xd4]          @ 0239813C d4109fe5
    mov      r4, r0                   @ 02398140 0040a0e1
    ldr      r7, [r1, #0x550]         @ 02398144 507591e5
    bl       #0x33ae3cc               @ 02398148 9f5840eb
    bl       #0x33ae3e0               @ 0239814C a35840eb
    add      r0, r7, #0x100           @ 02398150 010c87e2
    ldrh     r0, [r0, #0x82]          @ 02398154 b208d0e1
    ldr      r1, [pc, #0xbc]          @ 02398158 bc109fe5 | HW: WiFi hardware
    and      r4, r4, r0               @ 0239815C 004004e0
    ldrh     r8, [r7, #0x3a]          @ 02398160 ba83d7e1
    mov      r0, r4                   @ 02398164 0400a0e1
    ldrh     r5, [r1]                 @ 02398168 b050d1e1 | HW: WiFi hardware
    ldrh     r6, [r7, #0x6a]          @ 0239816C ba66d7e1
    bl       #0x33aec14               @ 02398170 a75a40eb
    add      r1, r8, #0xc             @ 02398174 0c1088e2
    mul      r0, r1, r0               @ 02398178 910000e0
    add      r0, r0, #0x29            @ 0239817C 290080e2
    ldrh     r1, [r7, #0x72]          @ 02398180 b217d7e1
    bic      r0, r0, #0x1f            @ 02398184 1f00c0e3
    cmp      r1, r0                   @ 02398188 000051e1
    bge      loc_023981A0             @ 0239818C 030000aa
    mov      r0, #2                   @ 02398190 0200a0e3
    bl       #0x33ac8a8               @ 02398194 c35140eb
    bl       sub_02392C60             @ 02398198 b0eaffeb
    b        loc_0239820C             @ 0239819C 1a0000ea
loc_023981A0:
    ldrsh    r0, [r7, #0x62]          @ 023981A0 f206d7e1
    cmp      r0, #1                   @ 023981A4 010050e3
    ldrshne  r0, [r7, #0x64]          @ 023981A8 f406d711
    cmpne    r0, #1                   @ 023981AC 01005013
    bicne    r6, r6, #0x8000          @ 023981B0 0269c613
    movne    r0, #0                   @ 023981B4 0000a013
    bne      loc_023981D4             @ 023981B8 0500001a
    ldrh     r0, [r7, #0x6e]          @ 023981BC be06d7e1
    ldrh     r1, [r7, #0x6c]          @ 023981C0 bc16d7e1
    ldrh     r3, [r7, #0x40]          @ 023981C4 b034d7e1
    mov      r2, r4                   @ 023981C8 0420a0e1
    bl       display_02398AD8         @ 023981CC 410200eb
    orr      r6, r6, #0x8000          @ 023981D0 026986e3
loc_023981D4:
    lsl      r1, r4, #0x10            @ 023981D4 0418a0e1
    lsr      r1, r1, #0x10            @ 023981D8 2118a0e1
    str      r1, [sp]                 @ 023981DC 00108de5
    stmib    sp, {r0, r5}             @ 023981E0 21008de9
    mov      r2, #0                   @ 023981E4 0020a0e3
    lsl      r0, r6, #0x10            @ 023981E8 0608a0e1
    str      r2, [sp, #0xc]           @ 023981EC 0c208de5
    lsr      r0, r0, #0x10            @ 023981F0 2008a0e1
    str      r0, [sp, #0x10]          @ 023981F4 10008de5
    ldr      r1, [pc, #0x20]          @ 023981F8 20109fe5
    add      r0, sp, #0x18            @ 023981FC 18008de2
    mov      r3, r2                   @ 02398200 0230a0e1
    str      r2, [sp, #0x14]          @ 02398204 14208de5
    bl       sub_02393508             @ 02398208 beecffeb
loc_0239820C:
    add      sp, sp, #0x218           @ 0239820C 86df8de2
    pop      {r4, r5, r6, r7, r8, lr} @ 02398210 f041bde8
    bx       lr                       @ 02398214 1eff2fe1
    .word    0x027F87B4          @ 02398218
    .word    0x048080F8          @ 0239821C | HW: WiFi hardware
    .word    0x0000800C          @ 02398220

@ ======================================================================
@ sub_02398224  [arm]  addr=0x02398224 size=0x154  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02398224:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02398224 f8432de9
    ldr      r4, [pc, #0x140]         @ 02398228 40419fe5
    ldrh     r8, [sp, #0x24]          @ 0239822C b482dde1
    ldr      r4, [r4, #0x550]         @ 02398230 504594e5
    mov      r7, r0                   @ 02398234 0070a0e1
    add      r0, r4, #0x30c           @ 02398238 c30f84e2
    add      r0, r0, #0x400           @ 0239823C 010b80e2
    cmp      r8, #0                   @ 02398240 000058e3
    add      sb, r0, r1, lsl #2       @ 02398244 019180e0
    mov      r6, r2                   @ 02398248 0260a0e1
    mov      r5, r3                   @ 0239824C 0350a0e1
    add      r8, r4, #0x2f8           @ 02398250 be8f84e2
    moveq    r0, #6                   @ 02398254 0600a003
    beq      loc_02398368             @ 02398258 4200000a
    ldrh     r0, [sp, #0x24]          @ 0239825C b402dde1
    tst      r6, #8                   @ 02398260 080016e3
    movne    r1, #2                   @ 02398264 0210a013
    moveq    r1, #0                   @ 02398268 0010a003
    add      r0, r0, r1               @ 0239826C 010080e0
    cmp      r0, #0x204               @ 02398270 810f50e3
    movgt    r0, #6                   @ 02398274 0600a0c3
    bgt      loc_02398368             @ 02398278 3a0000ca
    add      r0, r4, #0x31c           @ 0239827C c70f84e2
    add      r0, r0, #0x400           @ 02398280 010b80e2
    bl       #0x33accc0               @ 02398284 8d5240eb
    ldr      r0, [r4, #0xc]           @ 02398288 0c0094e5
    add      r2, r4, #0x600           @ 0239828C 062c84e2
    ldrh     r1, [r2, #0xf8]          @ 02398290 b81fd2e1
    cmp      r0, #0                   @ 02398294 000050e3
    bne      loc_023982B0             @ 02398298 0400001a
    add      r0, r4, #0x31c           @ 0239829C c70f84e2
    add      r0, r0, #0x400           @ 023982A0 010b80e2
    bl       #0x33acd14               @ 023982A4 9a5240eb
    mov      r0, #0xf                 @ 023982A8 0f00a0e3
    b        loc_02398368             @ 023982AC 2d0000ea
loc_023982B0:
    ldr      r3, [pc, #0xbc]          @ 023982B0 bc309fe5
    cmp      r1, r3                   @ 023982B4 030051e1
    bne      loc_023982D0             @ 023982B8 0400001a
    add      r0, r4, #0x31c           @ 023982BC c70f84e2
    add      r0, r0, #0x400           @ 023982C0 010b80e2
    bl       #0x33acd14               @ 023982C4 925240eb
    mov      r0, #0xa                 @ 023982C8 0a00a0e3
    b        loc_02398368             @ 023982CC 250000ea
loc_023982D0:
    lsl      r0, r1, #5               @ 023982D0 8102a0e1
    ldrh     ip, [r8, r0]             @ 023982D4 b0c098e1
    add      r0, r8, r1, lsl #5       @ 023982D8 810288e0
    strh     ip, [r2, #0xf8]          @ 023982DC b8cfc2e1
    ldrh     ip, [r2, #0xfa]          @ 023982E0 bacfd2e1
    cmp      ip, r1                   @ 023982E4 01005ce1
    strheq   r3, [r2, #0xfa]          @ 023982E8 ba3fc201
    strh     r6, [r0, #2]             @ 023982EC b260c0e1
    strh     r5, [r0, #4]             @ 023982F0 b450c0e1
    and      r2, r5, r7               @ 023982F4 072005e0
    strh     r2, [r0, #6]             @ 023982F8 b620c0e1
    mov      r2, #0                   @ 023982FC 0020a0e3
    strh     r2, [r0, #8]             @ 02398300 b820c0e1
    strh     r2, [r0, #0xa]           @ 02398304 ba20c0e1
    ldr      r3, [sp, #0x20]          @ 02398308 20309de5
    ldrh     r2, [sp, #0x24]          @ 0239830C b422dde1
    str      r3, [r0, #0x14]          @ 02398310 143080e5
    strh     r2, [r0, #0xe]           @ 02398314 be20c0e1
    ldr      r3, [sp, #0x28]          @ 02398318 28309de5
    ldr      r2, [sp, #0x2c]          @ 0239831C 2c209de5
    str      r3, [r0, #0x18]          @ 02398320 183080e5
    str      r2, [r0, #0x1c]          @ 02398324 1c2080e5
    ldr      r3, [pc, #0x44]          @ 02398328 44309fe5
    add      r2, r4, #0x700           @ 0239832C 072c84e2
    strh     r3, [r0]                 @ 02398330 b030c0e1
    strh     r3, [r0, #0x10]          @ 02398334 b031c0e1
    ldrh     r2, [r2, #0xca]          @ 02398338 ba2cd2e1
    strh     r2, [r0, #0x12]          @ 0239833C b221c0e1
    ldrh     r0, [sb, #2]             @ 02398340 b200d9e1
    cmp      r0, r3                   @ 02398344 030050e1
    strheq   r1, [sb]                 @ 02398348 b010c901
    lslne    r0, r0, #5               @ 0239834C 8002a011
    strhne   r1, [r8, r0]             @ 02398350 b0108811
    add      r0, r4, #0x31c           @ 02398354 c70f84e2
    add      r0, r0, #0x400           @ 02398358 010b80e2
    strh     r1, [sb, #2]             @ 0239835C b210c9e1
    bl       #0x33acd14               @ 02398360 6b5240eb
    mov      r0, #2                   @ 02398364 0200a0e3
loc_02398368:
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 02398368 f843bde8
    bx       lr                       @ 0239836C 1eff2fe1
    .word    0x027F87B4          @ 02398370
    .word    0x0000FFFF          @ 02398374

@ ======================================================================
@ sub_02398378  [arm]  addr=0x02398378 size=0x9C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_02398378:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02398378 f84f2de9
    sub      sp, sp, #0x40            @ 0239837C 40d04de2
    ldr      r2, [pc, #0x330]         @ 02398380 30239fe5
    str      r0, [sp]                 @ 02398384 00008de5
    ldr      r8, [r2, #0x550]         @ 02398388 508592e5
    mov      r5, r1                   @ 0239838C 0150a0e1
    ldrh     r1, [r8]                 @ 02398390 b010d8e1
    mov      r0, #0                   @ 02398394 0000a0e3
    cmp      r1, #9                   @ 02398398 090051e3
    add      r4, r8, #0x2f8           @ 0239839C be4f88e2
    str      r0, [sp, #0xc]           @ 023983A0 0c008de5
    moveq    r6, #1                   @ 023983A4 0160a003
    beq      loc_023983B8             @ 023983A8 0200000a
    cmp      r1, #0xa                 @ 023983AC 0a0051e3
    bne      loc_023986AC             @ 023983B0 bd00001a
    mov      r6, r0                   @ 023983B4 0060a0e1
loc_023983B8:
    add      r0, r8, #0x31c           @ 023983B8 c70f88e2
    add      r0, r0, #0x400           @ 023983BC 010b80e2
    bl       #0x33accc0               @ 023983C0 3e5240eb
    ldr      r0, [r8, #0x734]         @ 023983C4 340798e5
    cmp      r0, #0                   @ 023983C8 000050e3
    bne      loc_023983E4             @ 023983CC 0400001a
    add      r0, r8, #0x31c           @ 023983D0 c70f88e2
    add      r0, r0, #0x400           @ 023983D4 010b80e2
    bl       #0x33acd14               @ 023983D8 4d5240eb
    mov      r0, #0                   @ 023983DC 0000a0e3
    b        loc_023986AC             @ 023983E0 b10000ea
loc_023983E4:
    cmp      r6, #0                   @ 023983E4 000056e3
    moveq    r0, #1                   @ 023983E8 0100a003
    streq    r0, [sp, #0x10]          @ 023983EC 10008d05
    beq      loc_02398408             @ 023983F0 0400000a
    bl       #0x33ae3cc               @ 023983F4 f45740eb
    add      r1, r8, #0x100           @ 023983F8 011c88e2
    ldrh     r1, [r1, #0x82]          @ 023983FC b218d1e1
    str      r1, [sp, #0x10]          @ 02398400 10108de5
    bl       #0x33ae3e0               @ 02398404 f55740eb
loc_02398408:
    mvn      r0, r5                   @ 02398408 0500e0e1
    str      r0, [sp, #4]             @ 0239840C 04008de5
    mov      sl, #0                   @ 02398410 00a0a0e3

@ ======================================================================
@ sub_02398414  [arm]  addr=0x02398414 size=0x2AC  category=unknown
@   - Contains a loop
@   - Calls: sub_02398414
@   - Called from 1 known site(s)
@ ======================================================================
sub_02398414:
    .arm
    add      r0, r8, #0x2fc           @ 02398414 bf0f88e2
    add      r1, r0, #0x400           @ 02398418 011b80e2
    lsl      r0, sl, #2               @ 0239841C 0a01a0e1
    ldrh     r5, [r1, r0]             @ 02398420 b05091e1
    ldr      sb, [pc, #0x290]         @ 02398424 90929fe5
    ldr      r0, [sp, #0x10]          @ 02398428 10009de5
    add      r6, r1, sl, lsl #2       @ 0239842C 0a6181e0
    lsl      r0, r0, #0x10            @ 02398430 0008a0e1
    str      r0, [sp, #0x24]          @ 02398434 24008de5
    add      r0, r8, #0x100           @ 02398438 010c88e2
    str      sb, [sp, #8]             @ 0239843C 08908de5
    str      sb, [sp, #0x14]          @ 02398440 14908de5
    str      sb, [sp, #0x18]          @ 02398444 18908de5
    str      sb, [sp, #0x1c]          @ 02398448 1c908de5
    str      sb, [sp, #0x20]          @ 0239844C 20908de5
    str      sb, [sp, #0x28]          @ 02398450 28908de5
    str      sb, [sp, #0x2c]          @ 02398454 2c908de5
    str      r0, [sp, #0x30]          @ 02398458 30008de5
    str      sb, [sp, #0x34]          @ 0239845C 34908de5
    add      fp, r8, #0x600           @ 02398460 06bc88e2
    str      sb, [sp, #0x38]          @ 02398464 38908de5
    str      sb, [sp, #0x3c]          @ 02398468 3c908de5
    b        loc_02398640             @ 0239846C 730000ea
loc_02398470:
    ldr      r0, [sp]                 @ 02398470 00009de5
    add      r7, r4, r5, lsl #5       @ 02398474 857284e0
    cmp      r0, #0                   @ 02398478 000050e3
    bne      loc_023984B4             @ 0239847C 0c00001a
    ldrh     r1, [r7, #0xa]           @ 02398480 ba10d7e1
    ldr      r0, [sp, #4]             @ 02398484 04009de5
    ldrh     r2, [r7, #8]             @ 02398488 b820d7e1
    and      r0, r1, r0               @ 0239848C 000001e0
    lsl      r0, r0, #0x10            @ 02398490 0008a0e1
    orr      r0, r2, r0, lsr #16      @ 02398494 200882e1
    strh     r0, [r7, #8]             @ 02398498 b800c7e1
    ldrh     r0, [r7, #8]             @ 0239849C b800d7e1
    ldrh     r1, [r7, #6]             @ 023984A0 b610d7e1
    mvn      r0, r0                   @ 023984A4 0000e0e1
    lsl      r0, r0, #0x10            @ 023984A8 0008a0e1
    and      r0, r1, r0, lsr #16      @ 023984AC 200801e0
    strh     r0, [r7, #6]             @ 023984B0 b600c7e1
loc_023984B4:
    ldrh     r1, [r7, #6]             @ 023984B4 b610d7e1
    ldr      r0, [sp, #0x24]          @ 023984B8 24009de5
    and      r0, r1, r0, lsr #16      @ 023984BC 200801e0
    strh     r0, [r7, #6]             @ 023984C0 b600c7e1
    mov      r0, #0                   @ 023984C4 0000a0e3
    strh     r0, [r7, #0xa]           @ 023984C8 ba00c7e1
    ldrh     r0, [r7, #6]             @ 023984CC b600d7e1
    cmp      r0, #0                   @ 023984D0 000050e3
    beq      loc_02398554             @ 023984D4 1e00000a
    ldrh     r0, [r7, #2]             @ 023984D8 b200d7e1
    tst      r0, #8                   @ 023984DC 080010e3
    bne      loc_023984F0             @ 023984E0 0200001a
    ldrh     r0, [r7, #0x12]          @ 023984E4 b201d7e1
    cmp      r0, #0                   @ 023984E8 000050e3
    beq      loc_02398554             @ 023984EC 1800000a
loc_023984F0:
    mov      r0, #1                   @ 023984F0 0100a0e3
    str      r0, [sp, #0xc]           @ 023984F4 0c008de5
    ldrh     r0, [r7, #0x12]          @ 023984F8 b201d7e1
    cmp      r0, #0                   @ 023984FC 000050e3
    subne    r0, r0, #1               @ 02398500 01004012
    strhne   r0, [r7, #0x12]          @ 02398504 b201c711
    ldrh     r1, [r7]                 @ 02398508 b010d7e1
    ldr      r0, [sp, #0x28]          @ 0239850C 28009de5
    cmp      r1, r0                   @ 02398510 000051e1
    ldreq    r0, [sp, #0x14]          @ 02398514 14009d05
    strheq   r0, [r6, #2]             @ 02398518 b200c601
    ldr      r0, [sp, #0x2c]          @ 0239851C 2c009de5
    cmp      sb, r0                   @ 02398520 000059e1
    ldrh     r0, [r7]                 @ 02398524 b000d7e1
    strh     r0, [r6]                 @ 02398528 b000c6e1
    ldr      r0, [sp, #0x18]          @ 0239852C 18009de5
    strh     r0, [r7]                 @ 02398530 b000c7e1
    lsleq    r0, r5, #0x10            @ 02398534 0508a001
    lsreq    r0, r0, #0x10            @ 02398538 2008a001
    streq    r0, [sp, #8]             @ 0239853C 08008d05
    lslne    r0, sb, #5               @ 02398540 8902a011
    strhne   r5, [r4, r0]             @ 02398544 b0508411
    lsl      r0, r5, #0x10            @ 02398548 0508a0e1
    lsr      sb, r0, #0x10            @ 0239854C 2098a0e1
    b        loc_0239863C             @ 02398550 390000ea
loc_02398554:
    bl       #0x33b7854               @ 02398554 be7c40eb
    mov      r1, #0x81                @ 02398558 8110a0e3
    strh     r1, [r0]                 @ 0239855C b010c0e1
    ldrh     r1, [r7, #6]             @ 02398560 b610d7e1
    ldr      r3, [sp, #0x30]          @ 02398564 30309de5
    cmp      r1, #0                   @ 02398568 000051e3
    moveq    r1, #0                   @ 0239856C 0010a003
    movne    r1, #0xf                 @ 02398570 0f10a013
    strh     r1, [r0, #2]             @ 02398574 b210c0e1
    mov      r1, #0x14                @ 02398578 1410a0e3
    strh     r1, [r0, #8]             @ 0239857C b810c0e1
    ldrh     r1, [r7, #2]             @ 02398580 b210d7e1
    strh     r1, [r0, #0xa]           @ 02398584 ba10c0e1
    ldrh     r1, [r7, #4]             @ 02398588 b410d7e1
    strh     r1, [r0, #0xc]           @ 0239858C bc10c0e1
    ldrh     r1, [r7, #6]             @ 02398590 b610d7e1
    strh     r1, [r0, #0xe]           @ 02398594 be10c0e1
    ldrh     r1, [r7, #8]             @ 02398598 b810d7e1
    strh     r1, [r0, #0x10]          @ 0239859C b011c0e1
    ldrh     r1, [r7, #0xe]           @ 023985A0 be10d7e1
    strh     r1, [r0, #0x18]          @ 023985A4 b811c0e1
    ldr      r1, [r7, #0x14]          @ 023985A8 141097e5
    str      r1, [r0, #0x14]          @ 023985AC 141080e5
    ldr      r1, [r7, #0x18]          @ 023985B0 181097e5
    str      r1, [r0, #0x1c]          @ 023985B4 1c1080e5
    ldr      r1, [r7, #0x1c]          @ 023985B8 1c1097e5
    str      r1, [r0, #0x20]          @ 023985BC 201080e5
    ldrh     r1, [r7, #0x10]          @ 023985C0 b011d7e1
    strh     r1, [r0, #0x1a]          @ 023985C4 ba11c0e1
    ldrh     r3, [r3, #0x88]          @ 023985C8 b838d3e1
    ldrh     r1, [r8, #0x30]          @ 023985CC b013d8e1
    cmp      r3, #0                   @ 023985D0 000053e3
    ldrh     r2, [r8, #0x32]          @ 023985D4 b223d8e1
    moveq    r3, r1                   @ 023985D8 0130a001
    movne    r3, r2                   @ 023985DC 0230a011
    strh     r3, [r0, #0x24]          @ 023985E0 b432c0e1
    ldr      r3, [sp, #0x30]          @ 023985E4 30309de5
    ldrh     r3, [r3, #0x88]          @ 023985E8 b838d3e1
    cmp      r3, #0                   @ 023985EC 000053e3
    movne    r2, r1                   @ 023985F0 0120a011
    strh     r2, [r0, #0x26]          @ 023985F4 b622c0e1
    bl       #0x33b7808               @ 023985F8 827c40eb
    ldrh     r1, [r7]                 @ 023985FC b010d7e1
    ldr      r0, [sp, #0x34]          @ 02398600 34009de5
    cmp      r1, r0                   @ 02398604 000051e1
    ldreq    r0, [sp, #0x1c]          @ 02398608 1c009d05
    strheq   r0, [r6, #2]             @ 0239860C b200c601
    ldrh     r0, [r7]                 @ 02398610 b000d7e1
    strh     r0, [r6]                 @ 02398614 b000c6e1
    ldr      r0, [sp, #0x20]          @ 02398618 20009de5
    strh     r0, [r7]                 @ 0239861C b000c7e1
    ldrh     r1, [fp, #0xfa]          @ 02398620 ba1fdbe1
    ldr      r0, [sp, #0x38]          @ 02398624 38009de5
    cmp      r1, r0                   @ 02398628 000051e1
    strheq   r5, [fp, #0xf8]          @ 0239862C b85fcb01
    lslne    r0, r1, #5               @ 02398630 8102a011
    strhne   r5, [r4, r0]             @ 02398634 b0508411
    strh     r5, [fp, #0xfa]          @ 02398638 ba5fcbe1
loc_0239863C:
    ldrh     r5, [r6]                 @ 0239863C b050d6e1
loc_02398640:
    ldr      r0, [sp, #0x3c]          @ 02398640 3c009de5
    cmp      r5, r0                   @ 02398644 000055e1
    bne      loc_02398470             @ 02398648 88ffff1a
    ldr      r1, [pc, #0x68]          @ 0239864C 68109fe5
    mov      r2, #0                   @ 02398650 0020a0e3
    cmp      sb, r1                   @ 02398654 010059e1
    beq      loc_0239868C             @ 02398658 0b00000a
    add      r0, r8, sl, lsl #2       @ 0239865C 0a0188e0
    add      r0, r0, #0x700           @ 02398660 070c80e2
    ldrh     r5, [r0, #0xc]           @ 02398664 bc50d0e1
    lsl      r3, sb, #5               @ 02398668 8932a0e1
    strh     r5, [r4, r3]             @ 0239866C b35084e1
    ldrh     r3, [r0, #0xe]           @ 02398670 be30d0e1
    cmp      r3, r1                   @ 02398674 010053e1
    strheq   sb, [r0, #0xe]           @ 02398678 be90c001
    add      r0, r8, sl, lsl #2       @ 0239867C 0a0188e0
    add      r1, r0, #0x700           @ 02398680 071c80e2
    ldr      r0, [sp, #8]             @ 02398684 08009de5
    strh     r0, [r1, #0xc]           @ 02398688 bc00c1e1
loc_0239868C:
    add      sl, sl, #1               @ 0239868C 01a08ae2
    cmp      sl, #4                   @ 02398690 04005ae3
    blt      sub_02398414             @ 02398694 5effffba
    add      r0, r8, #0x31c           @ 02398698 c70f88e2
    add      r0, r0, #0x400           @ 0239869C 010b80e2
    str      r2, [r8, #0x734]         @ 023986A0 342788e5
    bl       #0x33acd14               @ 023986A4 9a5140eb
    ldr      r0, [sp, #0xc]           @ 023986A8 0c009de5
loc_023986AC:
    add      sp, sp, #0x40            @ 023986AC 40d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023986B0 f84fbde8
    bx       lr                       @ 023986B4 1eff2fe1
    .word    0x027F87B4          @ 023986B8
    .word    0x0000FFFF          @ 023986BC

@ ======================================================================
@ sub_023986C0  [arm]  addr=0x023986C0 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_023986C0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023986C0 f84f2de9
    sub      sp, sp, #0x18            @ 023986C4 18d04de2
    ldr      r1, [pc, #0x1ec]         @ 023986C8 ec119fe5
    mvn      r2, r0                   @ 023986CC 0020e0e1
    ldr      sb, [r1, #0x550]         @ 023986D0 509591e5
    add      r0, sb, #0x100           @ 023986D4 010c89e2
    ldrh     r1, [r0, #0x82]          @ 023986D8 b218d0e1
    add      r0, sb, #0x31c           @ 023986DC c70f89e2
    and      r1, r2, r1               @ 023986E0 011002e0
    add      r0, r0, #0x400           @ 023986E4 010b80e2
    add      r5, sb, #0x2f8           @ 023986E8 be5f89e2
    str      r1, [sp, #8]             @ 023986EC 08108de5
    bl       #0x33accc0               @ 023986F0 725140eb
    add      r0, sb, #0x30c           @ 023986F4 c30f89e2
    add      fp, r0, #0x400           @ 023986F8 01bb80e2
    mov      r0, #0                   @ 023986FC 0000a0e3
    str      r0, [sp, #0xc]           @ 02398700 0c008de5

@ ======================================================================
@ sub_02398704  [arm]  addr=0x02398704 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02398704:
    .arm
    ldr      r0, [sp, #8]             @ 02398704 08009de5
    mov      r6, #0                   @ 02398708 0060a0e3
    lsl      r0, r0, #0x10            @ 0239870C 0008a0e1
    str      r0, [sp, #0x10]          @ 02398710 10008de5
    add      r0, sb, #0x100           @ 02398714 010c89e2
    str      r0, [sp, #0x14]          @ 02398718 14008de5
    add      r4, sb, #0x600           @ 0239871C 064c89e2

@ ======================================================================
@ sub_02398720  [arm]  addr=0x02398720 size=0x1A4  category=unknown
@   - Contains a loop
@   - Calls: sub_02398720, sub_02398704
@   - Called from 1 known site(s)
@ ======================================================================
sub_02398720:
    .arm
    lsl      r0, r6, #2               @ 02398720 0601a0e1
    ldrh     sl, [fp, r0]             @ 02398724 b0a09be1
    ldr      r0, [pc, #0x190]         @ 02398728 90019fe5
    add      r7, fp, r6, lsl #2       @ 0239872C 06718be0
    str      r7, [sp, #4]             @ 02398730 04708de5
    str      r0, [sp]                 @ 02398734 00008de5
    b        loc_02398878             @ 02398738 4e0000ea
loc_0239873C:
    add      r8, r5, sl, lsl #5       @ 0239873C 8a8285e0
    ldrh     r1, [r8, #6]             @ 02398740 b610d8e1
    ldr      r0, [sp, #0x10]          @ 02398744 10009de5
    and      r0, r1, r0, lsr #16      @ 02398748 200801e0
    strh     r0, [r8, #6]             @ 0239874C b600c8e1
    ldrh     r1, [r8, #0xa]           @ 02398750 ba10d8e1
    ldr      r0, [sp, #0x10]          @ 02398754 10009de5
    and      r0, r1, r0, lsr #16      @ 02398758 200801e0
    strh     r0, [r8, #0xa]           @ 0239875C ba00c8e1
    ldrh     r0, [r8, #6]             @ 02398760 b600d8e1
    cmp      r0, #0                   @ 02398764 000050e3
    bne      loc_0239884C             @ 02398768 3700001a
    bl       #0x33b7854               @ 0239876C 387c40eb
    mov      r1, #0x81                @ 02398770 8110a0e3
    strh     r1, [r0]                 @ 02398774 b010c0e1
    mov      r1, #0                   @ 02398778 0010a0e3
    strh     r1, [r0, #2]             @ 0239877C b210c0e1
    mov      r1, #0x14                @ 02398780 1410a0e3
    strh     r1, [r0, #8]             @ 02398784 b810c0e1
    ldrh     r1, [r8, #2]             @ 02398788 b210d8e1
    ldr      r3, [sp, #0x14]          @ 0239878C 14309de5
    strh     r1, [r0, #0xa]           @ 02398790 ba10c0e1
    ldrh     r1, [r8, #4]             @ 02398794 b410d8e1
    strh     r1, [r0, #0xc]           @ 02398798 bc10c0e1
    ldrh     r1, [r8, #6]             @ 0239879C b610d8e1
    strh     r1, [r0, #0xe]           @ 023987A0 be10c0e1
    ldrh     r1, [r8, #8]             @ 023987A4 b810d8e1
    strh     r1, [r0, #0x10]          @ 023987A8 b011c0e1
    ldrh     r1, [r8, #0xe]           @ 023987AC be10d8e1
    strh     r1, [r0, #0x18]          @ 023987B0 b811c0e1
    ldr      r1, [r8, #0x14]          @ 023987B4 141098e5
    str      r1, [r0, #0x14]          @ 023987B8 141080e5
    ldr      r1, [r8, #0x18]          @ 023987BC 181098e5
    str      r1, [r0, #0x1c]          @ 023987C0 1c1080e5
    ldr      r1, [r8, #0x1c]          @ 023987C4 1c1098e5
    str      r1, [r0, #0x20]          @ 023987C8 201080e5
    ldrh     r1, [r8, #0x10]          @ 023987CC b011d8e1
    strh     r1, [r0, #0x1a]          @ 023987D0 ba11c0e1
    ldrh     r3, [r3, #0x88]          @ 023987D4 b838d3e1
    ldrh     r1, [sb, #0x30]          @ 023987D8 b013d9e1
    cmp      r3, #0                   @ 023987DC 000053e3
    ldrh     r2, [sb, #0x32]          @ 023987E0 b223d9e1
    moveq    r3, r1                   @ 023987E4 0130a001
    movne    r3, r2                   @ 023987E8 0230a011
    strh     r3, [r0, #0x24]          @ 023987EC b432c0e1
    ldr      r3, [sp, #0x14]          @ 023987F0 14309de5
    ldrh     r3, [r3, #0x88]          @ 023987F4 b838d3e1
    cmp      r3, #0                   @ 023987F8 000053e3
    movne    r2, r1                   @ 023987FC 0120a011
    strh     r2, [r0, #0x26]          @ 02398800 b622c0e1
    bl       #0x33b7808               @ 02398804 ff7b40eb
    ldrh     r1, [r8]                 @ 02398808 b010d8e1
    ldr      r0, [pc, #0xac]          @ 0239880C ac009fe5
    cmp      r1, r0                   @ 02398810 000051e1
    ldreq    r0, [sp]                 @ 02398814 00009d05
    strheq   r0, [r7, #2]             @ 02398818 b200c701
    ldrh     r1, [r8]                 @ 0239881C b010d8e1
    ldr      r0, [sp, #4]             @ 02398820 04009de5
    strh     r1, [r0]                 @ 02398824 b010c0e1
    ldr      r0, [pc, #0x90]          @ 02398828 90009fe5
    strh     r0, [r8]                 @ 0239882C b000c8e1
    ldrh     r1, [r4, #0xfa]          @ 02398830 ba1fd4e1
    cmp      r1, r0                   @ 02398834 000051e1
    strheq   sl, [r4, #0xf8]          @ 02398838 b8afc401
    lslne    r0, r1, #5               @ 0239883C 8102a011
    strhne   sl, [r5, r0]             @ 02398840 b0a08511
    strh     sl, [r4, #0xfa]          @ 02398844 baafc4e1
    ldr      sl, [sp]                 @ 02398848 00a09de5
loc_0239884C:
    ldr      r0, [pc, #0x6c]          @ 0239884C 6c009fe5
    str      sl, [sp]                 @ 02398850 00a08de5
    cmp      sl, r0                   @ 02398854 00005ae1
    addne    r0, r5, sl, lsl #5       @ 02398858 8a028510
    strne    r0, [sp, #4]             @ 0239885C 04008d15
    ldr      r0, [pc, #0x58]          @ 02398860 58009fe5
    streq    r7, [sp, #4]             @ 02398864 04708d05
    cmp      sl, r0                   @ 02398868 00005ae1
    lslne    r0, sl, #5               @ 0239886C 8a02a011
    ldrhne   sl, [r5, r0]             @ 02398870 b0a09511
    ldrheq   sl, [r7]                 @ 02398874 b0a0d701
loc_02398878:
    ldr      r0, [pc, #0x40]          @ 02398878 40009fe5
    cmp      sl, r0                   @ 0239887C 00005ae1
    bne      loc_0239873C             @ 02398880 adffff1a
    add      r6, r6, #1               @ 02398884 016086e2
    cmp      r6, #4                   @ 02398888 040056e3
    blt      sub_02398720             @ 0239888C a3ffffba
    ldr      r0, [sp, #0xc]           @ 02398890 0c009de5
    add      r0, r0, #1               @ 02398894 010080e2
    str      r0, [sp, #0xc]           @ 02398898 0c008de5
    cmp      r0, #2                   @ 0239889C 020050e3
    blt      sub_02398704             @ 023988A0 97ffffba
    add      r0, sb, #0x31c           @ 023988A4 c70f89e2
    add      r0, r0, #0x400           @ 023988A8 010b80e2
    bl       #0x33acd14               @ 023988AC 185140eb
    add      sp, sp, #0x18            @ 023988B0 18d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023988B4 f84fbde8
    bx       lr                       @ 023988B8 1eff2fe1
    .word    0x027F87B4          @ 023988BC
    .word    0x0000FFFF          @ 023988C0

@ ======================================================================
@ sub_023988C4  [arm]  addr=0x023988C4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
sub_023988C4:
    .arm
    push     {r0, r1, r2, r3}         @ 023988C4 0f002de9

@ ======================================================================
@ sub_023988C8  [arm]  addr=0x023988C8 size=0x1F0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02398AB8
@   - Called from 0 known site(s)
@ ======================================================================
sub_023988C8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023988C8 f84f2de9
    sub      sp, sp, #0x10            @ 023988CC 10d04de2
    ldr      r4, [pc, #0x1f8]         @ 023988D0 f8419fe5
    ldrh     r6, [sp, #0x48]          @ 023988D4 b864dde1
    ldr      r1, [sp, #0x4c]          @ 023988D8 4c109de5
    ldr      r5, [r4, #0x550]         @ 023988DC 505594e5
    str      r1, [sp, #0x4c]          @ 023988E0 4c108de5
    mov      sl, r0                   @ 023988E4 00a0a0e1
    str      r2, [sp]                 @ 023988E8 00208de5
    str      r3, [sp, #4]             @ 023988EC 04308de5
    cmp      r6, #0                   @ 023988F0 000056e3
    beq      loc_02398AC0             @ 023988F4 7100000a
    cmp      r6, #0x204               @ 023988F8 810f56e3
    bhi      loc_02398AC0             @ 023988FC 6f00008a
    add      r4, r5, #0x100           @ 02398900 014c85e2
    ldrh     r0, [r4, #0x88]          @ 02398904 b808d4e1
    cmp      sl, r0                   @ 02398908 00005ae1
    beq      loc_02398AC0             @ 0239890C 6b00000a
    cmp      sl, #0x10                @ 02398910 10005ae3
    bhs      loc_02398AC0             @ 02398914 6900002a
    tst      r6, #1                   @ 02398918 010016e3
    bne      loc_02398AC0             @ 0239891C 6700001a
    add      r0, r5, #0x1f8           @ 02398920 7e0f85e2
    add      sb, r0, sl, lsl #4       @ 02398924 0a9280e0
    mov      r0, #1                   @ 02398928 0100a0e3
    str      r0, [sp, #0xc]           @ 0239892C 0c008de5
    b        sub_02398AB8             @ 02398930 600000ea
loc_02398934:
    ldr      r0, [sp, #0xc]           @ 02398934 0c009de5
    mov      fp, #2                   @ 02398938 02b0a0e3
    cmp      r0, #1                   @ 0239893C 010050e3
    addeq    r1, sp, #0x3c            @ 02398940 3c108d02
    ldrne    r1, [sp]                 @ 02398944 00109d15
    moveq    r0, #0                   @ 02398948 0000a003
    streq    r0, [sp, #0xc]           @ 0239894C 0c008d05
    movne    r0, r1                   @ 02398950 0100a011
    addne    r0, r0, #2               @ 02398954 02008012
    ldrh     r1, [r1]                 @ 02398958 b010d1e1
    strne    r0, [sp]                 @ 0239895C 00008d15
    lsl      r0, r1, #0x18            @ 02398960 010ca0e1
    subne    r6, r6, #2               @ 02398964 02604612
    lsrs     r7, r0, #0x17            @ 02398968 a07bb0e1
    moveq    r7, #0x200               @ 0239896C 027ca003
    tst      r1, #0x1000              @ 02398970 010a11e3
    movne    r2, #1                   @ 02398974 0120a013
    moveq    r2, #0                   @ 02398978 0020a003
    tst      r1, #0x800               @ 0239897C 020b11e3
    movne    r3, #1                   @ 02398980 0130a013
    moveq    r3, #0                   @ 02398984 0030a003
    cmp      r2, #0                   @ 02398988 000052e3
    moveq    fp, #0                   @ 0239898C 00b0a003
    mov      r0, #2                   @ 02398990 0200a0e3
    cmp      r3, #0                   @ 02398994 000053e3
    moveq    r0, #0                   @ 02398998 0000a003
    add      r0, r7, r0               @ 0239899C 000087e0
    add      r0, r0, fp               @ 023989A0 0b0080e0
    ldr      r8, [pc, #0x128]         @ 023989A4 28819fe5
    subs     r6, r6, r0               @ 023989A8 006056e0
    bmi      loc_02398AC0             @ 023989AC 4300004a
    and      r1, r1, #0xf00           @ 023989B0 0f1c01e2
    cmp      r3, #1                   @ 023989B4 010053e3
    lsl      r1, r1, #8               @ 023989B8 0114a0e1
    ldr      r3, [sp]                 @ 023989BC 00309de5
    lsr      fp, r1, #0x10            @ 023989C0 21b8a0e1
    ldr      r1, [sp]                 @ 023989C4 00109de5
    add      r0, r3, r0               @ 023989C8 000083e0
    str      r1, [sp, #8]             @ 023989CC 08108de5
    add      r1, r1, r7               @ 023989D0 071081e0
    str      r0, [sp]                 @ 023989D4 00008de5
    bne      loc_02398A18             @ 023989D8 0e00001a
    lsl      r0, fp, #0x1d            @ 023989DC 8b0ea0e1
    lsr      r0, r0, #0x1c            @ 023989E0 200ea0e1
    ldrh     r3, [sb, r0]             @ 023989E4 b03099e1
    ldrh     r8, [r1], #2             @ 023989E8 b280d1e0
    tst      r3, #1                   @ 023989EC 010013e3
    lslne    r3, r8, #1               @ 023989F0 8830a011
    strhne   r3, [sb, r0]             @ 023989F4 b0308911
    bne      loc_02398A18             @ 023989F8 0600001a
    lsl      r8, r8, #1               @ 023989FC 8880a0e1
    sub      r3, r3, r8               @ 02398A00 083043e0
    lsl      r3, r3, #0x10            @ 02398A04 0338a0e1
    lsr      r3, r3, #0x10            @ 02398A08 2338a0e1
    cmp      r3, #0x100               @ 02398A0C 010c53e3
    blo      sub_02398AB8             @ 02398A10 2800003a
    strh     r8, [sb, r0]             @ 02398A14 b08089e1
loc_02398A18:
    cmp      r2, #1                   @ 02398A18 010052e3
    bne      loc_02398A34             @ 02398A1C 0400001a
    ldrh     r2, [r1]                 @ 02398A20 b020d1e1
    ldrh     r1, [r4, #0x88]          @ 02398A24 b818d4e1
    mov      r0, #1                   @ 02398A28 0100a0e3
    tst      r2, r0, lsl r1           @ 02398A2C 100112e1
    beq      sub_02398AB8             @ 02398A30 2000000a
loc_02398A34:
    cmp      r7, #0                   @ 02398A34 000057e3
    ble      sub_02398AB8             @ 02398A38 1e0000da
    bl       #0x33b7854               @ 02398A3C 847b40eb
    mov      r1, #0x82                @ 02398A40 8210a0e3
    strh     r1, [r0]                 @ 02398A44 b010c0e1
    mov      r1, #0                   @ 02398A48 0010a0e3
    strh     r1, [r0, #2]             @ 02398A4C b210c0e1
    mov      r1, #0x15                @ 02398A50 1510a0e3
    strh     r1, [r0, #4]             @ 02398A54 b410c0e1
    ldr      r1, [sp, #0x4c]          @ 02398A58 4c109de5
    strh     fp, [r0, #6]             @ 02398A5C b6b0c0e1
    str      r1, [r0, #8]             @ 02398A60 081080e5
    ldr      r1, [sp, #8]             @ 02398A64 08109de5
    str      r1, [r0, #0xc]           @ 02398A68 0c1080e5
    strh     r7, [r0, #0x10]          @ 02398A6C b071c0e1
    strh     sl, [r0, #0x12]          @ 02398A70 b2a1c0e1
    ldr      r1, [sp, #4]             @ 02398A74 04109de5
    strh     r1, [r0, #0x3e]          @ 02398A78 be13c0e1
    ldrh     r1, [r4, #0x88]          @ 02398A7C b818d4e1
    strh     r1, [r0, #0x20]          @ 02398A80 b012c0e1
    strh     r8, [r0, #0x1a]          @ 02398A84 ba81c0e1
    ldrh     r1, [r4, #0x88]          @ 02398A88 b818d4e1
    ldrh     r2, [r5, #0x30]          @ 02398A8C b023d5e1
    cmp      r1, #0                   @ 02398A90 000051e3
    ldrh     r3, [r5, #0x32]          @ 02398A94 b233d5e1
    moveq    r1, r2                   @ 02398A98 0210a001
    movne    r1, r3                   @ 02398A9C 0310a011
    strh     r1, [r0, #0x40]          @ 02398AA0 b014c0e1
    ldrh     r1, [r4, #0x88]          @ 02398AA4 b818d4e1
    cmp      r1, #0                   @ 02398AA8 000051e3
    movne    r3, r2                   @ 02398AAC 0230a011
    strh     r3, [r0, #0x42]          @ 02398AB0 b234c0e1
    bl       #0x33b7808               @ 02398AB4 537b40eb

@ ======================================================================
@ sub_02398AB8  [arm]  addr=0x02398AB8 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02398AB8:
    .arm
    cmp      r6, #0                   @ 02398AB8 000056e3
    bgt      loc_02398934             @ 02398ABC 9cffffca
loc_02398AC0:
    add      sp, sp, #0x10            @ 02398AC0 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02398AC4 f84fbde8
    add      sp, sp, #0x10            @ 02398AC8 10d08de2
    bx       lr                       @ 02398ACC 1eff2fe1
    .word    0x027F87B4          @ 02398AD0
    .word    0x0000FFFF          @ 02398AD4

@ ======================================================================
@ display_02398AD8  [arm]  addr=0x02398AD8 size=0xA8  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
display_02398AD8:
    .arm
    push     {r4, r5, r6, lr}         @ 02398AD8 70402de9
    mov      r6, r1                   @ 02398ADC 0160a0e1
    mov      r5, r0                   @ 02398AE0 0050a0e1
    tst      r6, #0x8000              @ 02398AE4 020916e3
    ldrne    r0, [pc, #0x84]          @ 02398AE8 84009f15
    mov      r4, r3                   @ 02398AEC 0340a0e1
    andne    r6, r6, r0               @ 02398AF0 00600610
    addeq    r0, r6, #0x1c            @ 02398AF4 1c008602
    lsleq    r0, r0, #2               @ 02398AF8 0001a001
    addeq    r6, r0, #0x66            @ 02398AFC 66608002
    mov      r0, r2                   @ 02398B00 0200a0e1
    bl       #0x33aec14               @ 02398B04 425840eb
    mul      r2, r6, r0               @ 02398B08 960002e0
    ldr      r1, [pc, #0x64]          @ 02398B0C 64109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r0, r5, #0x22            @ 02398B10 220085e2
    lsl      r3, r0, #2               @ 02398B14 0031a0e1
    ldrh     r1, [r1]                 @ 02398B18 b010d1e1
    sub      r0, r4, #2               @ 02398B1C 020044e2
    add      r3, r3, #0x60            @ 02398B20 603083e2
    add      r2, r2, #0x388           @ 02398B24 e22f82e2
    add      r4, r3, r2               @ 02398B28 024083e0
    subs     r3, r0, r1               @ 02398B2C 013050e0
    bpl      loc_02398B40             @ 02398B30 0200005a
loc_02398B34:
    add      r0, r3, #7               @ 02398B34 070083e2
    adds     r3, r0, #0x100           @ 02398B38 013c90e2
    bmi      loc_02398B34             @ 02398B3C fcffff4a
loc_02398B40:
    ldr      r2, [pc, #0x34]          @ 02398B40 34209fe5
    rsb      r1, r3, r3, lsl #7       @ 02398B44 831363e0
    lsr      r0, r1, #0x1f            @ 02398B48 a10fa0e1
    smull    r1, r3, r2, r1           @ 02398B4C 9211c3e0
    add      r3, r0, r3, asr #3       @ 02398B50 c33180e0
    mov      r0, #0xa                 @ 02398B54 0a00a0e3
    mul      r0, r3, r0               @ 02398B58 930000e0
    cmp      r0, r4                   @ 02398B5C 040050e1
    movlo    r3, #0                   @ 02398B60 0030a033
    lsl      r0, r3, #0x10            @ 02398B64 0308a0e1
    lsr      r0, r0, #0x10            @ 02398B68 2008a0e1
    pop      {r4, r5, r6, lr}         @ 02398B6C 7040bde8
    bx       lr                       @ 02398B70 1eff2fe1
    .word    0x00007FFF          @ 02398B74
    .word    0x04000006          @ 02398B78 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0x66666667          @ 02398B7C

@ ======================================================================
@ sub_02398B80  [arm]  addr=0x02398B80 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023915BC, sub_02393984
@   - Called from 0 known site(s)
@ ======================================================================
sub_02398B80:
    .arm
    push     {r3, r4, r5, lr}         @ 02398B80 38402de9
    sub      sp, sp, #0x280           @ 02398B84 0add4de2
    ldr      r1, [pc, #0x7c]          @ 02398B88 7c109fe5
    ldr      r0, [r0, #4]             @ 02398B8C 040090e5
    ldr      r5, [r1, #0x550]         @ 02398B90 505591e5
    add      r4, sp, #0               @ 02398B94 00408de2
    strh     r0, [r5, #0xf6]          @ 02398B98 b60fc5e1
    mov      r0, r4                   @ 02398B9C 0400a0e1
    add      r1, r5, #0xe8            @ 02398BA0 e81085e2
    bl       sub_023915BC             @ 02398BA4 84e2ffeb
    ldrh     r1, [r5, #0xec]          @ 02398BA8 bc1ed5e1
    add      r0, sp, #0x80            @ 02398BAC 80008de2
    add      r1, r1, #0x10            @ 02398BB0 101081e2
    lsl      r1, r1, #0x10            @ 02398BB4 0118a0e1
    mov      r2, r4                   @ 02398BB8 0420a0e1
    lsr      r1, r1, #0x10            @ 02398BBC 2118a0e1
    bl       sub_02393984             @ 02398BC0 6febffeb
    mov      r4, r0                   @ 02398BC4 0040a0e1
    bl       #0x33b7854               @ 02398BC8 217b40eb
    mov      r1, #0x21                @ 02398BCC 2110a0e3
    strh     r1, [r0]                 @ 02398BD0 b010c0e1
    ldrh     r1, [r4, #4]             @ 02398BD4 b410d4e1
    cmp      r1, #0                   @ 02398BD8 000051e3
    moveq    r1, #0                   @ 02398BDC 0010a003
    strheq   r1, [r0, #2]             @ 02398BE0 b210c001
    movne    r1, #1                   @ 02398BE4 0110a013
    strhne   r1, [r0, #2]             @ 02398BE8 b210c011
    addne    r1, r1, #0x244           @ 02398BEC 911f8112
    strhne   r1, [r0, #4]             @ 02398BF0 b410c011
    ldrhne   r1, [r4, #4]             @ 02398BF4 b410d411
    strhne   r1, [r0, #6]             @ 02398BF8 b610c011
    bl       #0x33b7808               @ 02398BFC 017b40eb
    add      sp, sp, #0x280           @ 02398C00 0add8de2
    pop      {r3, r4, r5, lr}         @ 02398C04 3840bde8
    bx       lr                       @ 02398C08 1eff2fe1
    .word    0x027F87B4          @ 02398C0C

@ ======================================================================
@ sub_02398C10  [arm]  addr=0x02398C10 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02398C10:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02398C10 f0412de9
    sub      sp, sp, #0x208           @ 02398C14 82df4de2
    add      r7, sp, #0               @ 02398C18 00708de2
    add      r0, r0, #4               @ 02398C1C 040080e2
    mov      r1, r7                   @ 02398C20 0710a0e1
    mov      r2, #6                   @ 02398C24 0620a0e3
    bl       #0x33ae748               @ 02398C28 c65640eb
    mov      r8, #0                   @ 02398C2C 0080a0e3
    add      r6, sp, #8               @ 02398C30 08608de2
    mov      r5, #0x13                @ 02398C34 1350a0e3
    b        loc_02398C70             @ 02398C38 0c0000ea

@ ======================================================================
@ sub_02398C3C  [arm]  addr=0x02398C3C size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023931CC, sub_02398C3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02398C3C:
    .arm
    mov      r0, r6                   @ 02398C3C 0600a0e1
    mov      r1, r7                   @ 02398C40 0710a0e1
    mov      r2, r5                   @ 02398C44 0520a0e1
    bl       sub_023931CC             @ 02398C48 5fe9ffeb
    mov      r4, r0                   @ 02398C4C 0040a0e1
    ldrh     r0, [r4, #4]             @ 02398C50 b400d4e1
    cmp      r0, #0                   @ 02398C54 000050e3
    beq      loc_02398C78             @ 02398C58 0600000a
    cmp      r0, #7                   @ 02398C5C 070050e3
    beq      loc_02398C6C             @ 02398C60 0100000a
    cmp      r0, #0xc                 @ 02398C64 0c0050e3
    bne      loc_02398C78             @ 02398C68 0200001a
loc_02398C6C:
    add      r8, r8, #1               @ 02398C6C 018088e2
loc_02398C70:
    cmp      r8, #2                   @ 02398C70 020058e3
    blt      sub_02398C3C             @ 02398C74 f0ffffba
loc_02398C78:
    bl       #0x33b7854               @ 02398C78 f57a40eb
    mov      r1, #0x22                @ 02398C7C 2210a0e3
    strh     r1, [r0]                 @ 02398C80 b010c0e1
    ldrh     r1, [r4, #4]             @ 02398C84 b410d4e1
    cmp      r1, #0                   @ 02398C88 000051e3
    moveq    r1, #0                   @ 02398C8C 0010a003
    strheq   r1, [r0, #2]             @ 02398C90 b210c001
    movne    r1, #1                   @ 02398C94 0110a013
    strhne   r1, [r0, #2]             @ 02398C98 b210c011
    movne    r1, #5                   @ 02398C9C 0510a013
    strhne   r1, [r0, #4]             @ 02398CA0 b410c011
    ldrhne   r1, [r4, #4]             @ 02398CA4 b410d411
    strhne   r1, [r0, #6]             @ 02398CA8 b610c011
    bl       #0x33b7808               @ 02398CAC d57a40eb
    add      sp, sp, #0x208           @ 02398CB0 82df8de2
    pop      {r4, r5, r6, r7, r8, lr} @ 02398CB4 f041bde8
    bx       lr                       @ 02398CB8 1eff2fe1

@ ======================================================================
@ sub_02398CBC  [arm]  addr=0x02398CBC size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02398D0C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02398CBC:
    .arm
    push     {r3, lr}                 @ 02398CBC 08402de9
    ldr      r3, [r0, #4]             @ 02398CC0 043090e5
    ldr      r1, [pc, #0x3c]          @ 02398CC4 3c109fe5
    str      r3, [r1, #0x54c]         @ 02398CC8 4c3581e5
    ldr      r2, [r0, #8]             @ 02398CCC 082090e5
    str      r2, [r1, #0x550]         @ 02398CD0 502581e5
    str      r2, [r3]                 @ 02398CD4 002083e5
    ldr      r1, [r0, #0xc]           @ 02398CD8 0c1090e5
    str      r1, [r3, #8]             @ 02398CDC 081083e5
    ldr      r0, [r0, #0x10]          @ 02398CE0 100090e5
    bl       sub_02398D0C             @ 02398CE4 080000eb
    bl       #0x33b7854               @ 02398CE8 d97a40eb
    mov      r1, #3                   @ 02398CEC 0310a0e3
    strh     r1, [r0]                 @ 02398CF0 b010c0e1
    mov      r1, #0                   @ 02398CF4 0010a0e3
    strh     r1, [r0, #2]             @ 02398CF8 b210c0e1
    bl       #0x33b7808               @ 02398CFC c17a40eb
    pop      {r3, lr}                 @ 02398D00 0840bde8
    bx       lr                       @ 02398D04 1eff2fe1
    .word    0x027F87B4          @ 02398D08

@ ======================================================================
@ sub_02398D0C  [arm]  addr=0x02398D0C size=0x140  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02396A50, sub_023918E4, sub_023919FC, sub_023986C0
@   - Called from 2 known site(s)
@ ======================================================================
sub_02398D0C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02398D0C f0472de9
    ldr      r1, [pc, #0x188]         @ 02398D10 88119fe5
    mov      r5, #0                   @ 02398D14 0050a0e3
    ldr      sb, [r1, #0x550]         @ 02398D18 509591e5
    mov      sl, r0                   @ 02398D1C 00a0a0e1
    ldr      r6, [r1, #0x54c]         @ 02398D20 4c6591e5
    mov      r4, #1                   @ 02398D24 0140a0e3
    mov      r7, r5                   @ 02398D28 0570a0e1
    bl       #0x33ae3cc               @ 02398D2C a65540eb
    ldr      r1, [sb, #0xc]           @ 02398D30 0c1099e5
    mov      r8, r0                   @ 02398D34 0080a0e1
    cmp      r1, #1                   @ 02398D38 010051e3
    bne      loc_02398D50             @ 02398D3C 0300001a
    str      r7, [sb, #0xc]           @ 02398D40 0c7089e5
    mov      r7, r4                   @ 02398D44 0470a0e1
    bl       thunk_02396A50           @ 02398D48 40f7ffeb
    bl       sub_023918E4             @ 02398D4C e4e2ffeb
loc_02398D50:
    add      ip, sb, #0x100           @ 02398D50 01cc89e2
    strh     r5, [ip, #0x82]          @ 02398D54 b258cce1
    strh     r5, [sb, #0x86]          @ 02398D58 b658c9e1
    str      r5, [sb, #0x14]          @ 02398D5C 145089e5
    str      r5, [sb, #0x10]          @ 02398D60 105089e5
    str      r5, [sb, #0x1c]          @ 02398D64 1c5089e5
    strh     r5, [sb, #0xce]          @ 02398D68 be5cc9e1
    strh     r5, [sb, #0xc2]          @ 02398D6C b25cc9e1
    strh     r4, [sb, #0x58]          @ 02398D70 b845c9e1
    strh     r4, [sb, #0x5a]          @ 02398D74 ba45c9e1
    mov      r0, #6                   @ 02398D78 0600a0e3
    strh     r0, [sb, #0x5c]          @ 02398D7C bc05c9e1
    strh     r5, [sb, #0x98]          @ 02398D80 b859c9e1
    strh     r5, [sb, #0x92]          @ 02398D84 b259c9e1
    strh     r5, [sb, #0x94]          @ 02398D88 b459c9e1
    strh     r5, [sb, #0x9a]          @ 02398D8C ba59c9e1
    strh     r5, [sb, #0x9c]          @ 02398D90 bc59c9e1
    ldrh     r0, [sb, #0x58]          @ 02398D94 b805d9e1
    add      r3, sb, #0x700           @ 02398D98 073c89e2
    strh     r0, [r3, #0xc0]          @ 02398D9C b00cc3e1
    ldrh     r0, [sb, #0x5a]          @ 02398DA0 ba05d9e1
    mov      r1, r5                   @ 02398DA4 0510a0e1
    strh     r0, [r3, #0xc2]          @ 02398DA8 b20cc3e1
    ldrh     r2, [sb, #0x5c]          @ 02398DAC bc25d9e1
    add      r0, sb, #0x19c           @ 02398DB0 670f89e2
    strh     r2, [r3, #0xc4]          @ 02398DB4 b42cc3e1
    ldrh     lr, [sb, #0x98]          @ 02398DB8 b8e9d9e1
    mov      r2, #0x50                @ 02398DBC 5020a0e3
    strh     lr, [r3, #0xca]          @ 02398DC0 baecc3e1
    ldrh     lr, [sb, #0x92]          @ 02398DC4 b2e9d9e1
    strh     lr, [r3, #0xc6]          @ 02398DC8 b6ecc3e1
    ldrh     lr, [sb, #0x94]          @ 02398DCC b4e9d9e1
    strh     lr, [r3, #0xc8]          @ 02398DD0 b8ecc3e1
    ldrh     lr, [sb, #0x9a]          @ 02398DD4 bae9d9e1
    strh     lr, [r3, #0xcc]          @ 02398DD8 bcecc3e1
    str      r5, [sb, #0x198]         @ 02398DDC 985189e5
    strh     r5, [ip, #0x96]          @ 02398DE0 b659cce1
    bl       #0x33ae6b4               @ 02398DE4 325640eb
    bl       sub_023919FC             @ 02398DE8 03e3ffeb
    mov      r0, #0x104               @ 02398DEC 410fa0e3
    strh     r0, [sb, #0x40]          @ 02398DF0 b004c9e1
    mov      r0, #0xf0                @ 02398DF4 f000a0e3
    strh     r0, [sb, #0x42]          @ 02398DF8 b204c9e1
    mov      r0, #0x3e8               @ 02398DFC fa0fa0e3
    strh     r0, [sb, #0x44]          @ 02398E00 b404c9e1
    strh     r5, [sb, #0x46]          @ 02398E04 b654c9e1
    rsb      r0, r4, #0x20c           @ 02398E08 830f64e2
    str      r0, [sb, #0x48]          @ 02398E0C 480089e5
    str      r5, [sb, #0x4c]          @ 02398E10 4c5089e5
    str      r5, [sb, #0x50]          @ 02398E14 505089e5
    str      r5, [sb, #0x54]          @ 02398E18 545089e5
    strh     r5, [sb, #0xc6]          @ 02398E1C b65cc9e1
    add      r0, sb, #0x100           @ 02398E20 010c89e2
    strh     r4, [r0, #0xee]          @ 02398E24 be4ec0e1
    mov      r0, r8                   @ 02398E28 0800a0e1
    str      sl, [sb, #0xc8]          @ 02398E2C c8a089e5
    bl       #0x33ae3e0               @ 02398E30 6a5540eb
    cmp      r7, #0                   @ 02398E34 000057e3
    beq      loc_02398E44             @ 02398E38 0100000a
    rsb      r0, r4, #0x10000         @ 02398E3C 010864e2
    bl       sub_023986C0             @ 02398E40 1efeffeb
loc_02398E44:
    mov      r2, #0                   @ 02398E44 0020a0e3
    mov      r1, #0x8000              @ 02398E48 0219a0e3

@ ======================================================================
@ sub_02398E4C  [arm]  addr=0x02398E4C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02398E4C, sub_02392EB4, thunk_02396A3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02398E4C:
    .arm
    add      r0, r6, r2, lsl #4       @ 02398E4C 020286e0
    add      r2, r2, #1               @ 02398E50 012082e2
    str      r1, [r0, #0xd0]          @ 02398E54 d01080e5
    cmp      r2, #0x20                @ 02398E58 200052e3
    blt      sub_02398E4C             @ 02398E5C faffffba
    add      r1, sb, #0x1f8           @ 02398E60 7e1f89e2
    mov      r0, #1                   @ 02398E64 0100a0e3
    mov      r2, #0x100               @ 02398E68 012ca0e3
    bl       #0x33ae608               @ 02398E6C e55540eb
    bl       sub_02392EB4             @ 02398E70 0fe8ffeb
    add      r0, sb, #0x31c           @ 02398E74 c70f89e2
    add      r0, r0, #0x400           @ 02398E78 010b80e2
    bl       #0x33acc9c               @ 02398E7C 864f40eb
    bl       thunk_02396A3C           @ 02398E80 edf6ffeb
    tst      sl, #2                   @ 02398E84 02001ae3
    bne      loc_02398E94             @ 02398E88 0100001a
    mov      r0, #0xf                 @ 02398E8C 0f00a0e3
    bl       #0x33b38d8               @ 02398E90 906a40eb
loc_02398E94:
    strh     r4, [sb]                 @ 02398E94 b040c9e1
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 02398E98 f047bde8
    bx       lr                       @ 02398E9C 1eff2fe1
    .word    0x027F87B4          @ 02398EA0

@ ======================================================================
@ sub_02398EA4  [arm]  addr=0x02398EA4 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02398EA4:
    .arm
    push     {r3, r4, r5, lr}         @ 02398EA4 38402de9
    ldr      r0, [pc, #0x50]          @ 02398EA8 50009fe5
    ldr      r5, [r0, #0x550]         @ 02398EAC 505590e5
    ldrh     r0, [r5]                 @ 02398EB0 b000d5e1
    cmp      r0, #1                   @ 02398EB4 010050e3
    beq      loc_02398ED4             @ 02398EB8 0500000a
    bl       #0x33b7854               @ 02398EBC 647a40eb
    mov      r1, #4                   @ 02398EC0 0410a0e3
    strh     r1, [r0]                 @ 02398EC4 b010c0e1
    mov      r1, #3                   @ 02398EC8 0310a0e3
    strh     r1, [r0, #2]             @ 02398ECC b210c0e1
    b        loc_02398EF4             @ 02398ED0 070000ea
loc_02398ED4:
    mov      r0, #1                   @ 02398ED4 0100a0e3
    bl       #0x33b38d8               @ 02398ED8 7e6a40eb
    mov      r4, #0                   @ 02398EDC 0040a0e3
    strh     r4, [r5]                 @ 02398EE0 b040c5e1
    bl       #0x33b7854               @ 02398EE4 5a7a40eb
    mov      r1, #4                   @ 02398EE8 0410a0e3
    strh     r1, [r0]                 @ 02398EEC b010c0e1
    strh     r4, [r0, #2]             @ 02398EF0 b240c0e1
loc_02398EF4:
    bl       #0x33b7808               @ 02398EF4 437a40eb
    pop      {r3, r4, r5, lr}         @ 02398EF8 3840bde8
    bx       lr                       @ 02398EFC 1eff2fe1
    .word    0x027F87B4          @ 02398F00

@ ======================================================================
@ wifi_hw_02398F04  [arm]  addr=0x02398F04 size=0x8C  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_02398F90
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_02398F04:
    .arm
    push     {r3, r4, r5, lr}         @ 02398F04 38402de9
    ldr      r0, [pc, #0x7c]          @ 02398F08 7c009fe5
    mov      r4, #5                   @ 02398F0C 0540a0e3
    ldr      r5, [r0, #0x550]         @ 02398F10 505590e5
    ldrh     r0, [r5]                 @ 02398F14 b000d5e1
    cmp      r0, #1                   @ 02398F18 010050e3
    beq      loc_02398F30             @ 02398F1C 0300000a
    bl       #0x33b7854               @ 02398F20 4b7a40eb
    strh     r4, [r0]                 @ 02398F24 b040c0e1
    mov      r1, #3                   @ 02398F28 0310a0e3
    b        loc_02398F7C             @ 02398F2C 120000ea
loc_02398F30:
    add      r0, sp, #2               @ 02398F30 02008de2
    add      r1, sp, #0               @ 02398F34 00108de2
    bl       wifi_hw_02398F90         @ 02398F38 140000eb
    cmp      r0, #0                   @ 02398F3C 000050e3
    bne      loc_02398F68             @ 02398F40 0800001a
    bl       #0x33b7854               @ 02398F44 427a40eb
    strh     r4, [r0]                 @ 02398F48 b040c0e1
    mov      r1, #1                   @ 02398F4C 0110a0e3
    strh     r1, [r0, #2]             @ 02398F50 b210c0e1
    ldrh     r1, [sp, #2]             @ 02398F54 b210dde1
    strh     r1, [r0, #4]             @ 02398F58 b410c0e1
    ldrh     r1, [sp]                 @ 02398F5C b010dde1
    strh     r1, [r0, #6]             @ 02398F60 b610c0e1
    b        loc_02398F80             @ 02398F64 050000ea
loc_02398F68:
    mov      r0, #2                   @ 02398F68 0200a0e3
    strh     r0, [r5]                 @ 02398F6C b000c5e1
    bl       #0x33b7854               @ 02398F70 377a40eb
    strh     r4, [r0]                 @ 02398F74 b040c0e1
    mov      r1, #0                   @ 02398F78 0010a0e3
loc_02398F7C:
    strh     r1, [r0, #2]             @ 02398F7C b210c0e1
loc_02398F80:
    bl       #0x33b7808               @ 02398F80 207a40eb
    pop      {r3, r4, r5, lr}         @ 02398F84 3840bde8
    bx       lr                       @ 02398F88 1eff2fe1
    .word    0x027F87B4          @ 02398F8C

@ ======================================================================
@ wifi_hw_02398F90  [arm]  addr=0x02398F90 size=0x1EC  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_02393A98, sub_02393A68, sub_02393A24, sub_023937C0, sub_02393AC4, sub_02393A0C, sub_0239387C
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_02398F90:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02398F90 f84f2de9
    sub      sp, sp, #0x200           @ 02398F94 02dc4de2
    ldr      r2, [pc, #0x1c4]         @ 02398F98 c4219fe5
    add      fp, sp, #0               @ 02398F9C 00b08de2
    mov      sl, r0                   @ 02398FA0 00a0a0e1
    mov      r0, fp                   @ 02398FA4 0b00a0e1
    mov      sb, r1                   @ 02398FA8 0190a0e1
    ldr      r8, [r2, #0x550]         @ 02398FAC 508592e5
    mov      r7, #0                   @ 02398FB0 0070a0e3
    bl       sub_02393A98             @ 02398FB4 b7eaffeb
    ldrh     r1, [r0, #4]             @ 02398FB8 b410d0e1
    cmp      r1, #0                   @ 02398FBC 000051e3
    movne    r1, #0x304               @ 02398FC0 c11fa013
    strhne   r1, [sl]                 @ 02398FC4 b010ca11
    ldrhne   r1, [r0, #4]             @ 02398FC8 b410d011
    movne    r0, r7                   @ 02398FCC 0700a011
    strhne   r1, [sb]                 @ 02398FD0 b010c911
    bne      loc_02399158             @ 02398FD4 5f00001a
    mov      r0, fp                   @ 02398FD8 0b00a0e1
    bl       sub_02393A68             @ 02398FDC a1eaffeb
    ldrh     r1, [r0, #4]             @ 02398FE0 b410d0e1
    cmp      r1, #0                   @ 02398FE4 000051e3
    ldrne    r1, [pc, #0x178]         @ 02398FE8 78119f15
    strhne   r1, [sl]                 @ 02398FEC b010ca11
    ldrhne   r1, [r0, #4]             @ 02398FF0 b410d011
    movne    r0, r7                   @ 02398FF4 0700a011
    strhne   r1, [sb]                 @ 02398FF8 b010c911
    bne      loc_02399158             @ 02398FFC 5500001a
    ldr      r1, [pc, #0x164]         @ 02399000 64119fe5 | HW: WiFi hardware
    mov      r0, #0xc8                @ 02399004 c800a0e3
    strh     r0, [r1]                 @ 02399008 b000c1e1 | HW: WiFi hardware
    mov      r0, #0x7d0               @ 0239900C 7d0ea0e3
    strh     r0, [r1, #4]             @ 02399010 b400c1e1 | HW: WiFi hardware
    ldr      r4, [pc, #0x154]         @ 02399014 54419fe5
    mov      r0, fp                   @ 02399018 0b00a0e1
    strh     r4, [r1, #0x2c]          @ 0239901C bc42c1e1 | HW: WiFi hardware
    bl       sub_02393A24             @ 02399020 7feaffeb
    ldrh     r1, [r0, #4]             @ 02399024 b410d0e1
    cmp      r1, #0                   @ 02399028 000051e3
    addne    r1, r4, #0x81            @ 0239902C 81108412
    strhne   r1, [sl]                 @ 02399030 b010ca11
    ldrhne   r1, [r0, #4]             @ 02399034 b410d011
    movne    r0, r7                   @ 02399038 0700a011
    strhne   r1, [sb]                 @ 0239903C b010c911
    bne      loc_02399158             @ 02399040 4400001a
    ldrh     r2, [r0, #6]             @ 02399044 b620d0e1
    add      r1, r8, #0x100           @ 02399048 011c88e2
    lsl      r0, r2, #0xf             @ 0239904C 8207a0e1
    lsr      r0, r0, #0x10            @ 02399050 2008a0e1
    strh     r2, [r1, #0xf4]          @ 02399054 b42fc1e1
    bl       #0x33b78a8               @ 02399058 127a40eb
    add      r1, r8, #0x100           @ 0239905C 011c88e2
    strh     r0, [r1, #0xf6]          @ 02399060 b60fc1e1
    ldr      r1, [pc, #0x108]         @ 02399064 08119fe5
    mov      r0, fp                   @ 02399068 0b00a0e1
    mov      r2, #0x28                @ 0239906C 2820a0e3
    mov      r3, #5                   @ 02399070 0530a0e3
    bl       sub_023937C0             @ 02399074 d1e9ffeb
    ldr      r0, [pc, #0xf8]          @ 02399078 f8009fe5
    mov      r6, #2                   @ 0239907C 0260a0e3
    str      r0, [r8, #0x7b8]         @ 02399080 b80788e5
    str      r7, [r8, #0x7bc]         @ 02399084 bc7788e5
    add      r0, r8, #0x100           @ 02399088 010c88e2
    strh     r6, [r0, #0xec]          @ 0239908C bc6ec0e1
    mov      r5, #1                   @ 02399090 0150a0e3
    strh     r5, [r0, #0xee]          @ 02399094 be5ec0e1
    mov      r0, fp                   @ 02399098 0b00a0e1
    bl       sub_02393AC4             @ 0239909C 88eaffeb
    mov      r4, r0                   @ 023990A0 0040a0e1
    ldrh     r0, [r4, #4]             @ 023990A4 b400d4e1
    cmp      r0, #0                   @ 023990A8 000050e3
    addne    r0, r6, #0x304           @ 023990AC c10f8612
    strhne   r0, [sl]                 @ 023990B0 b000ca11
    ldrhne   r1, [r4, #4]             @ 023990B4 b410d411
    movne    r0, r7                   @ 023990B8 0700a011
    strhne   r1, [sb]                 @ 023990BC b010c911
    bne      loc_02399158             @ 023990C0 2400001a
    add      r0, r4, #6               @ 023990C4 060084e2
    add      r1, r8, #0x20            @ 023990C8 201088e2
    mov      r2, #8                   @ 023990CC 0820a0e3
    bl       #0x33ae620               @ 023990D0 525540eb
    ldrh     r1, [r4, #0xe]           @ 023990D4 be10d4e1
    mov      r0, fp                   @ 023990D8 0b00a0e1
    strh     r1, [r8, #0x28]          @ 023990DC b812c8e1
    ldrh     r1, [r4, #0x10]          @ 023990E0 b011d4e1
    strh     r1, [r8, #0x2c]          @ 023990E4 bc12c8e1
    ldrh     r1, [r4, #0x12]          @ 023990E8 b211d4e1
    strh     r1, [r8, #0x2e]          @ 023990EC be12c8e1
    ldrh     r1, [r4, #0x14]          @ 023990F0 b411d4e1
    strh     r1, [r8, #0x2a]          @ 023990F4 ba12c8e1
    bl       sub_02393A0C             @ 023990F8 43eaffeb
    ldrh     r1, [r0, #4]             @ 023990FC b410d0e1
    cmp      r1, #0                   @ 02399100 000051e3
    addne    r1, r5, #0x280           @ 02399104 0a1d8512
    strhne   r1, [sl]                 @ 02399108 b010ca11
    ldrhne   r1, [r0, #4]             @ 0239910C b410d011
    movne    r0, r7                   @ 02399110 0700a011
    strhne   r1, [sb]                 @ 02399114 b010c911
    bne      loc_02399158             @ 02399118 0e00001a
    add      r0, r0, #6               @ 0239911C 060080e2
    add      r1, r8, #0xe0            @ 02399120 e01088e2
    mov      r2, #6                   @ 02399124 0620a0e3
    bl       #0x33ae748               @ 02399128 865540eb
    mov      r0, fp                   @ 0239912C 0b00a0e1
    mov      r1, r5                   @ 02399130 0510a0e1
    bl       sub_0239387C             @ 02399134 d0e9ffeb
    ldrh     r1, [r0, #4]             @ 02399138 b410d0e1
    cmp      r1, #0                   @ 0239913C 000051e3
    addne    r1, r5, #0x214           @ 02399140 851f8512
    strhne   r1, [sl]                 @ 02399144 b010ca11
    ldrhne   r1, [r0, #4]             @ 02399148 b410d011
    movne    r0, r7                   @ 0239914C 0700a011
    strhne   r1, [sb]                 @ 02399150 b010c911
    moveq    r0, r5                   @ 02399154 0500a001
loc_02399158:
    add      sp, sp, #0x200           @ 02399158 02dc8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0239915C f84fbde8
    bx       lr                       @ 02399160 1eff2fe1
    .word    0x027F87B4          @ 02399164
    .word    0x00000302          @ 02399168
    .word    0x04808124          @ 0239916C | HW: WiFi hardware
    .word    0x00000202          @ 02399170
    .word    0x0000FFFF          @ 02399174
    .word    0x001FF621          @ 02399178

@ ======================================================================
@ sub_0239917C  [arm]  addr=0x0239917C size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02393A50
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239917C:
    .arm
    push     {r4, r5, r6, lr}         @ 0239917C 70402de9
    sub      sp, sp, #0x200           @ 02399180 02dc4de2
    ldr      r0, [pc, #0x84]          @ 02399184 84009fe5
    mov      r5, #6                   @ 02399188 0650a0e3
    ldr      r6, [r0, #0x550]         @ 0239918C 506590e5
    ldrh     r0, [r6]                 @ 02399190 b000d6e1
    cmp      r0, #2                   @ 02399194 020050e3
    beq      loc_023991AC             @ 02399198 0300000a
    bl       #0x33b7854               @ 0239919C ac7940eb
    strh     r5, [r0]                 @ 023991A0 b050c0e1
    mov      r1, #3                   @ 023991A4 0310a0e3
    b        loc_023991FC             @ 023991A8 130000ea
loc_023991AC:
    add      r0, sp, #0               @ 023991AC 00008de2
    bl       sub_02393A50             @ 023991B0 26eaffeb
    mov      r4, r0                   @ 023991B4 0040a0e1
    ldrh     r0, [r4, #4]             @ 023991B8 b400d4e1
    cmp      r0, #0                   @ 023991BC 000050e3
    beq      loc_023991E8             @ 023991C0 0800000a
    bl       #0x33b7854               @ 023991C4 a27940eb
    strh     r5, [r0]                 @ 023991C8 b050c0e1
    mov      r1, #1                   @ 023991CC 0110a0e3
    strh     r1, [r0, #2]             @ 023991D0 b210c0e1
    add      r1, r1, #0x300           @ 023991D4 031c81e2
    strh     r1, [r0, #4]             @ 023991D8 b410c0e1
    ldrh     r1, [r4, #4]             @ 023991DC b410d4e1
    strh     r1, [r0, #6]             @ 023991E0 b610c0e1
    b        loc_02399200             @ 023991E4 050000ea
loc_023991E8:
    mov      r0, #1                   @ 023991E8 0100a0e3
    strh     r0, [r6]                 @ 023991EC b000c6e1
    bl       #0x33b7854               @ 023991F0 977940eb
    strh     r5, [r0]                 @ 023991F4 b050c0e1
    mov      r1, #0                   @ 023991F8 0010a0e3
loc_023991FC:
    strh     r1, [r0, #2]             @ 023991FC b210c0e1
loc_02399200:
    bl       #0x33b7808               @ 02399200 807940eb
    add      sp, sp, #0x200           @ 02399204 02dc8de2
    pop      {r4, r5, r6, lr}         @ 02399208 7040bde8
    bx       lr                       @ 0239920C 1eff2fe1
    .word    0x027F87B4          @ 02399210

@ ======================================================================
@ sub_02399214  [arm]  addr=0x02399214 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02399274
@   - Called from 0 known site(s)
@ ======================================================================
sub_02399214:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 02399214 f0402de9
    sub      sp, sp, #0x1c            @ 02399218 1cd04de2
    add      r6, sp, #0               @ 0239921C 00608de2
    mov      r7, r0                   @ 02399220 0070a0e1
    mov      r1, r6                   @ 02399224 0610a0e1
    add      r0, r7, #4               @ 02399228 040087e2
    bl       sub_02399274             @ 0239922C 100000eb
    mov      r5, r0                   @ 02399230 0050a0e1
    bl       #0x33b7854               @ 02399234 867940eb
    mov      r4, r0                   @ 02399238 0040a0e1
    mov      r0, #0x23                @ 0239923C 2300a0e3
    strh     r0, [r4]                 @ 02399240 b000c4e1
    strh     r5, [r4, #2]             @ 02399244 b250c4e1
    ldr      r3, [r7, #4]             @ 02399248 043097e5
    mov      r0, r6                   @ 0239924C 0600a0e1
    add      r1, r4, #8               @ 02399250 081084e2
    mov      r2, #0x1c                @ 02399254 1c20a0e3
    str      r3, [r4, #4]             @ 02399258 043084e5
    bl       #0x33ae748               @ 0239925C 395540eb
    mov      r0, r4                   @ 02399260 0400a0e1
    bl       #0x33b7808               @ 02399264 677940eb
    add      sp, sp, #0x1c            @ 02399268 1cd08de2
    pop      {r4, r5, r6, r7, lr}     @ 0239926C f040bde8
    bx       lr                       @ 02399270 1eff2fe1

@ ======================================================================
@ sub_02399274  [arm]  addr=0x02399274 size=0x174  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023993E8, sub_02391AC0
@   - Called from 2 known site(s)
@ ======================================================================
sub_02399274:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02399274 f0472de9
    ldr      r2, [pc, #0x2f8]         @ 02399278 f8229fe5
    mov      r8, r0                   @ 0239927C 0080a0e1
    ldr      r7, [r2, #0x550]         @ 02399280 507592e5
    mov      sb, #0                   @ 02399284 0090a0e3
    ldrh     r0, [r7]                 @ 02399288 b000d7e1
    ldr      r6, [r8]                 @ 0239928C 006098e5
    add      r0, r0, #0xf7            @ 02399290 f70080e2
    add      r0, r0, #0xff00          @ 02399294 ff0c80e2
    lsl      r0, r0, #0x10            @ 02399298 0008a0e1
    lsr      r0, r0, #0x10            @ 0239929C 2008a0e1
    mov      sl, r1                   @ 023992A0 01a0a0e1
    cmp      r0, #1                   @ 023992A4 010050e3
    mov      r5, sb                   @ 023992A8 0950a0e1
    bhi      loc_023992BC             @ 023992AC 0200008a
    tst      r6, #0x2c00              @ 023992B0 0b0b16e3
    bicne    r6, r6, #0x2c00          @ 023992B4 0b6bc613
    movne    r5, #3                   @ 023992B8 0350a013
loc_023992BC:
    bl       #0x33ae3cc               @ 023992BC 425440eb
    mov      r4, r0                   @ 023992C0 0040a0e1
    cmp      sl, #0                   @ 023992C4 00005ae3
    beq      loc_02399344             @ 023992C8 1d00000a
    ldr      r0, [pc, #0x2a8]         @ 023992CC a8029fe5
    str      r0, [sl]                 @ 023992D0 00008ae5
    ldrh     r0, [r7, #0x58]          @ 023992D4 b805d7e1
    strh     r0, [sl, #4]             @ 023992D8 b400cae1
    ldrh     r0, [r7, #0x5a]          @ 023992DC ba05d7e1
    strh     r0, [sl, #6]             @ 023992E0 b600cae1
    ldrh     r0, [r7, #0x5c]          @ 023992E4 bc05d7e1
    strh     r0, [sl, #8]             @ 023992E8 b800cae1
    ldrh     r0, [r7, #0x30]          @ 023992EC b003d7e1
    strh     r0, [sl, #0xa]           @ 023992F0 ba00cae1
    ldrh     r0, [r7, #0x32]          @ 023992F4 b203d7e1
    strh     r0, [sl, #0xc]           @ 023992F8 bc00cae1
    ldrh     r0, [r7, #0x44]          @ 023992FC b404d7e1
    strh     r0, [sl, #0xe]           @ 02399300 be00cae1
    ldrh     r0, [r7, #0x46]          @ 02399304 b604d7e1
    strh     r0, [sl, #0x10]          @ 02399308 b001cae1
    ldrh     r0, [r7, #0x40]          @ 0239930C b004d7e1
    strh     r0, [sl, #0x12]          @ 02399310 b201cae1
    ldrh     r0, [r7, #0x42]          @ 02399314 b204d7e1
    strh     r0, [sl, #0x14]          @ 02399318 b401cae1
    ldrh     r0, [r7, #0x98]          @ 0239931C b809d7e1
    strh     r0, [sl, #0x16]          @ 02399320 b601cae1
    ldrh     r0, [r7, #0x92]          @ 02399324 b209d7e1
    strb     r0, [sl, #0x18]          @ 02399328 1800cae5
    ldrh     r0, [r7, #0x94]          @ 0239932C b409d7e1
    strb     r0, [sl, #0x19]          @ 02399330 1900cae5
    ldrh     r0, [r7, #0x9a]          @ 02399334 ba09d7e1
    strb     r0, [sl, #0x1a]          @ 02399338 1a00cae5
    ldrh     r0, [r7, #0x9c]          @ 0239933C bc09d7e1
    strb     r0, [sl, #0x1b]          @ 02399340 1b00cae5
loc_02399344:
    tst      r6, #1                   @ 02399344 010016e3
    beq      loc_02399364             @ 02399348 0500000a
    ldrh     r1, [r8, #4]             @ 0239934C b410d8e1
    add      r0, r7, #0x700           @ 02399350 070c87e2
    cmp      r1, #0                   @ 02399354 000051e3
    moveq    r1, #0x10                @ 02399358 1010a003
    strh     r1, [r7, #0x58]          @ 0239935C b815c7e1
    strh     r1, [r0, #0xc0]          @ 02399360 b01cc0e1
loc_02399364:
    tst      r6, #2                   @ 02399364 020016e3
    beq      loc_02399390             @ 02399368 0800000a
    ldrh     r1, [r8, #6]             @ 0239936C b610d8e1
    add      r0, r7, #0x700           @ 02399370 070c87e2
    cmp      r1, #0                   @ 02399374 000051e3
    moveq    r1, #0x10                @ 02399378 1010a003
    strh     r1, [r7, #0x5a]          @ 0239937C ba15c7e1
    strh     r1, [r0, #0xc2]          @ 02399380 b21cc0e1
    ldrsh    r0, [r7, #0x62]          @ 02399384 f206d7e1
    cmp      r0, r1                   @ 02399388 010050e1
    strhgt   r1, [r7, #0x62]          @ 0239938C b216c7c1
loc_02399390:
    tst      r6, #4                   @ 02399390 040016e3
    beq      loc_023993BC             @ 02399394 0800000a
    ldrh     r1, [r8, #8]             @ 02399398 b810d8e1
    add      r0, r7, #0x700           @ 0239939C 070c87e2
    cmp      r1, #0                   @ 023993A0 000051e3
    moveq    r1, #0x10                @ 023993A4 1010a003
    strh     r1, [r7, #0x5c]          @ 023993A8 bc15c7e1
    strh     r1, [r0, #0xc4]          @ 023993AC b41cc0e1
    ldrsh    r0, [r7, #0x62]          @ 023993B0 f206d7e1
    cmp      r0, r1                   @ 023993B4 010050e1
    strhgt   r1, [r7, #0x62]          @ 023993B8 b216c7c1
loc_023993BC:
    tst      r6, #8                   @ 023993BC 080016e3
    beq      sub_023993E8             @ 023993C0 0800000a
    ldrh     r0, [r8, #0xa]           @ 023993C4 ba00d8e1
    ldrh     r2, [r7, #0x34]          @ 023993C8 b423d7e1
    add      r1, r0, #1               @ 023993CC 011080e2
    bic      r1, r1, #1               @ 023993D0 0110c1e3
    lsl      r1, r1, #0x10            @ 023993D4 0118a0e1
    cmp      r2, r1, lsr #16          @ 023993D8 210852e1
    movlo    r5, #6                   @ 023993DC 0650a033
    blo      sub_023993E8             @ 023993E0 0000003a
    bl       sub_02391AC0             @ 023993E4 b5e1ffeb

@ ======================================================================
@ sub_023993E8  [arm]  addr=0x023993E8 size=0xEC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02391AEC, thunk_023994D4, sub_023994DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_023993E8:
    .arm
    tst      r6, #0x10                @ 023993E8 100016e3
    beq      loc_02399414             @ 023993EC 0800000a
    ldrh     r0, [r8, #0xc]           @ 023993F0 bc00d8e1
    add      r1, r0, #1               @ 023993F4 011080e2
    bic      r1, r1, #1               @ 023993F8 0110c1e3
    lsl      r1, r1, #0x10            @ 023993FC 0118a0e1
    lsr      r1, r1, #0x10            @ 02399400 2118a0e1
    cmp      r1, #0x200               @ 02399404 020c51e3
    movhi    r5, #6                   @ 02399408 0650a083
    bhi      loc_02399414             @ 0239940C 0000008a
    bl       sub_02391AEC             @ 02399410 b5e1ffeb
loc_02399414:
    tst      r6, #0x20                @ 02399414 200016e3
    beq      loc_02399460             @ 02399418 1000000a
    ldrh     r0, [r8, #0xe]           @ 0239941C be00d8e1
    ldr      r1, [pc, #0x158]         @ 02399420 58119fe5
    cmp      r0, r1                   @ 02399424 010050e1
    movhi    r5, #6                   @ 02399428 0650a083
    bhi      loc_02399460             @ 0239942C 0b00008a
    ldr      r1, [pc, #0x14c]         @ 02399430 4c119fe5
    strh     r0, [r7, #0x44]          @ 02399434 b404c7e1
    umull    r2, r1, r0, r1           @ 02399438 902181e0
    mla      r1, r0, sb, r1           @ 0239943C 901921e0
    lsr      r2, r2, #6               @ 02399440 2223a0e1
    orr      r2, r2, r1, lsl #26      @ 02399444 012d82e1
    lsr      r1, r1, #6               @ 02399448 2113a0e1
    lsr      r2, r2, #0xa             @ 0239944C 2225a0e1
    orr      r2, r2, r1, lsl #22      @ 02399450 012b82e1
    str      r2, [r7, #0x48]          @ 02399454 482087e5
    lsr      r0, r1, #0xa             @ 02399458 2105a0e1
    str      r0, [r7, #0x4c]          @ 0239945C 4c0087e5
loc_02399460:
    tst      r6, #0x40                @ 02399460 400016e3
    beq      loc_023994AC             @ 02399464 1000000a
    ldrh     r0, [r8, #0x10]          @ 02399468 b001d8e1
    ldr      r1, [pc, #0x10c]         @ 0239946C 0c119fe5
    cmp      r0, r1                   @ 02399470 010050e1
    movhi    r5, #6                   @ 02399474 0650a083
    bhi      loc_023994AC             @ 02399478 0b00008a
    ldr      r1, [pc, #0x100]         @ 0239947C 00119fe5
    strh     r0, [r7, #0x46]          @ 02399480 b604c7e1
    umull    r2, r1, r0, r1           @ 02399484 902181e0
    mla      r1, r0, sb, r1           @ 02399488 901921e0
    lsr      r2, r2, #6               @ 0239948C 2223a0e1
    orr      r2, r2, r1, lsl #26      @ 02399490 012d82e1
    lsr      r1, r1, #6               @ 02399494 2113a0e1
    lsr      r2, r2, #0xa             @ 02399498 2225a0e1
    orr      r2, r2, r1, lsl #22      @ 0239949C 012b82e1
    str      r2, [r7, #0x50]          @ 023994A0 502087e5
    lsr      r0, r1, #0xa             @ 023994A4 2105a0e1
    str      r0, [r7, #0x54]          @ 023994A8 540087e5
loc_023994AC:
    tst      r6, #0x80                @ 023994AC 800016e3
    beq      loc_023994E0             @ 023994B0 0a00000a
    ldrh     r1, [r8, #0x12]          @ 023994B4 b211d8e1
    cmp      r1, #0xbe                @ 023994B8 be0051e3
    bls      thunk_023994D4           @ 023994BC 0400009a
    cmp      r1, #0xdc                @ 023994C0 dc0051e3
    blo      sub_023994DC             @ 023994C4 0400003a
    ldr      r0, [pc, #0xb8]          @ 023994C8 b8009fe5
    cmp      r1, r0                   @ 023994CC 000051e1
    bhi      sub_023994DC             @ 023994D0 0100008a

@ ======================================================================
@ thunk_023994D4  [arm]  addr=0x023994D4 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023994D4:
    .arm
    strh     r1, [r7, #0x40]          @ 023994D4 b014c7e1
    b        loc_023994E0             @ 023994D8 000000ea

@ ======================================================================
@ sub_023994DC  [arm]  addr=0x023994DC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02399508, sub_02399510
@   - Called from 1 known site(s)
@ ======================================================================
sub_023994DC:
    .arm
    mov      r5, #6                   @ 023994DC 0650a0e3
loc_023994E0:
    tst      r6, #0x100               @ 023994E0 010c16e3
    beq      loc_02399514             @ 023994E4 0a00000a
    ldrh     r1, [r8, #0x14]          @ 023994E8 b411d8e1
    cmp      r1, #0xbe                @ 023994EC be0051e3
    bls      thunk_02399508           @ 023994F0 0400009a
    cmp      r1, #0xdc                @ 023994F4 dc0051e3
    blo      sub_02399510             @ 023994F8 0400003a
    ldr      r0, [pc, #0x84]          @ 023994FC 84009fe5
    cmp      r1, r0                   @ 02399500 000051e1
    bhi      sub_02399510             @ 02399504 0100008a

@ ======================================================================
@ thunk_02399508  [arm]  addr=0x02399508 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02399508:
    .arm
    strh     r1, [r7, #0x42]          @ 02399508 b214c7e1
    b        loc_02399514             @ 0239950C 000000ea

@ ======================================================================
@ sub_02399510  [arm]  addr=0x02399510 size=0x7C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02399510:
    .arm
    mov      r5, #6                   @ 02399510 0650a0e3
loc_02399514:
    tst      r6, #0x200               @ 02399514 020c16e3
    ldrhne   r1, [r8, #0x16]          @ 02399518 b611d811
    addne    r0, r7, #0x700           @ 0239951C 070c8712
    strhne   r1, [r7, #0x98]          @ 02399520 b819c711
    strhne   r1, [r0, #0xca]          @ 02399524 ba1cc011
    tst      r6, #0x400               @ 02399528 010b16e3
    ldrbne   r0, [r8, #0x18]          @ 0239952C 1800d815
    strhne   r0, [r7, #0x92]          @ 02399530 b209c711
    tst      r6, #0x800               @ 02399534 020b16e3
    ldrbne   r0, [r8, #0x19]          @ 02399538 1900d815
    strhne   r0, [r7, #0x94]          @ 0239953C b409c711
    tst      r6, #0x1000              @ 02399540 010a16e3
    ldrbne   r1, [r8, #0x1a]          @ 02399544 1a10d815
    addne    r0, r7, #0x700           @ 02399548 070c8712
    strhne   r1, [r7, #0x9a]          @ 0239954C ba19c711
    ldrhne   r1, [r7, #0x9a]          @ 02399550 ba19d711
    strhne   r1, [r0, #0xcc]          @ 02399554 bc1cc011
    tst      r6, #0x2000              @ 02399558 020a16e3
    ldrbne   r0, [r8, #0x1b]          @ 0239955C 1b00d815
    strhne   r0, [r7, #0x9c]          @ 02399560 bc09c711
    mov      r0, r4                   @ 02399564 0400a0e1
    bl       #0x33ae3e0               @ 02399568 9c5340eb
    mov      r0, r5                   @ 0239956C 0500a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 02399570 f047bde8
    bx       lr                       @ 02399574 1eff2fe1
    .word    0x027F87B4          @ 02399578
    .word    0x00003FFF          @ 0239957C
    .word    0x00002710          @ 02399580
    .word    0x000082EA          @ 02399584
    .word    0x00000106          @ 02399588

@ ======================================================================
@ sub_0239958C  [arm]  addr=0x0239958C size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239392C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239958C:
    .arm
    push     {r4, lr}                 @ 0239958C 10402de9
    sub      sp, sp, #0x200           @ 02399590 02dc4de2
    ldr      r1, [r0, #4]             @ 02399594 041090e5
    add      r0, sp, #0               @ 02399598 00008de2
    lsl      r1, r1, #0x10            @ 0239959C 0118a0e1
    lsr      r1, r1, #0x10            @ 023995A0 2118a0e1
    bl       sub_0239392C             @ 023995A4 e0e8ffeb
    ldrh     r4, [r0, #4]             @ 023995A8 b440d0e1
    cmp      r4, #0                   @ 023995AC 000054e3
    beq      loc_023995D8             @ 023995B0 0800000a
    bl       #0x33b7854               @ 023995B4 a67840eb
    mov      r1, #0x24                @ 023995B8 2410a0e3
    strh     r1, [r0]                 @ 023995BC b010c0e1
    mov      r2, #1                   @ 023995C0 0120a0e3
    ldr      r1, [pc, #0x30]          @ 023995C4 30109fe5
    strh     r2, [r0, #2]             @ 023995C8 b220c0e1
    strh     r1, [r0, #4]             @ 023995CC b410c0e1
    strh     r4, [r0, #6]             @ 023995D0 b640c0e1
    b        loc_023995EC             @ 023995D4 040000ea
loc_023995D8:
    bl       #0x33b7854               @ 023995D8 9d7840eb
    mov      r1, #0x24                @ 023995DC 2410a0e3
    strh     r1, [r0]                 @ 023995E0 b010c0e1
    mov      r1, #0                   @ 023995E4 0010a0e3
    strh     r1, [r0, #2]             @ 023995E8 b210c0e1
loc_023995EC:
    bl       #0x33b7808               @ 023995EC 857840eb
    add      sp, sp, #0x200           @ 023995F0 02dc8de2
    pop      {r4, lr}                 @ 023995F4 1040bde8
    bx       lr                       @ 023995F8 1eff2fe1
    .word    0x00000242          @ 023995FC
    .word    0xE59FC008          @ 02399600
    .word    0xE3A01001          @ 02399604
    .word    0xE3A02000          @ 02399608
    .word    0xE12FFF1C          @ 0239960C
    .word    0x027E5548          @ 02399610

@ ======================================================================
@ sub_02399614  [arm]  addr=0x02399614 size=0x15C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02392FC8, sub_023933FC
@   - Called from 0 known site(s)
@ ======================================================================
sub_02399614:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02399614 f8432de9
    sub      sp, sp, #0x230           @ 02399618 23de4de2
    ldr      r1, [pc, #0x148]         @ 0239961C 48119fe5
    mov      r8, r0                   @ 02399620 0080a0e1
    ldr      sb, [r1, #0x550]         @ 02399624 509591e5
    mov      r4, #1                   @ 02399628 0140a0e3
    mov      r5, #0                   @ 0239962C 0050a0e3
    add      r6, sp, #0x30            @ 02399630 30608de2
    bl       #0x33b7854               @ 02399634 867840eb
    mov      r7, r0                   @ 02399638 0070a0e1
    mov      r1, #0x28                @ 0239963C 2810a0e3
    strh     r1, [r7]                 @ 02399640 b010c7e1
    ldrh     r1, [sb]                 @ 02399644 b010d9e1
    cmp      r1, #0xb                 @ 02399648 0b0051e3
    beq      loc_0239965C             @ 0239964C 0200000a
    mov      r1, #3                   @ 02399650 0310a0e3
    strh     r1, [r7, #2]             @ 02399654 b210c7e1
    b        loc_0239975C             @ 02399658 3f0000ea
loc_0239965C:
    ldr      r0, [r8, #4]             @ 0239965C 040098e5
    mov      r2, r5                   @ 02399660 0520a0e1
    cmp      r0, #1                   @ 02399664 010050e3
    moveq    r0, r4                   @ 02399668 0400a001
    movne    r0, r5                   @ 0239966C 0500a011
    lsl      r1, r0, #0x10            @ 02399670 0018a0e1
    mov      r0, r6                   @ 02399674 0600a0e1
    mov      r3, r4                   @ 02399678 0430a0e1
    lsr      r1, r1, #0x10            @ 0239967C 2118a0e1
    bl       sub_02392FC8             @ 02399680 50e6ffeb
    ldrh     r1, [r0, #4]             @ 02399684 b410d0e1
    cmp      r1, #0                   @ 02399688 000051e3
    beq      loc_0239969C             @ 0239968C 0200000a
    strh     r4, [r7, #2]             @ 02399690 b240c7e1
    strh     r4, [r7, #4]             @ 02399694 b440c7e1
    b        loc_02399744             @ 02399698 290000ea
loc_0239969C:
    ldr      r0, [pc, #0xc8]          @ 0239969C c8009fe5
    mov      r2, #6                   @ 023996A0 0620a0e3
    ldr      r8, [r0, #0x550]         @ 023996A4 508590e5
    add      r0, r8, #0x8a            @ 023996A8 8a0088e2
    add      r0, r0, #0x100           @ 023996AC 010c80e2
    add      r1, r8, #0xa2            @ 023996B0 a21088e2
    bl       #0x33ae748               @ 023996B4 235440eb
    str      r6, [r8, #0xa8]          @ 023996B8 a86088e5
    strh     r5, [r8, #0xac]          @ 023996BC bc5ac8e1
    str      r4, [r8, #0x18]          @ 023996C0 184088e5
    add      r1, sp, #0               @ 023996C4 00108de2
    mov      r0, r5                   @ 023996C8 0500a0e1
    mov      r2, #0x30                @ 023996CC 3020a0e3
    bl       #0x33ae608               @ 023996D0 cc5340eb
    mov      r6, #6                   @ 023996D4 0660a0e3
    strh     r5, [sp]                 @ 023996D8 b050cde1
    strh     r5, [sp, #6]             @ 023996DC b650cde1
    add      r0, r8, #0x100           @ 023996E0 010c88e2
    ldrh     r0, [r0, #0xec]          @ 023996E4 bc0ed0e1
    mov      r3, #0x14                @ 023996E8 1430a0e3
    cmp      r0, #2                   @ 023996EC 020050e3
    add      r0, r8, #0x8a            @ 023996F0 8a0088e2
    movne    r3, #0xa                 @ 023996F4 0a30a013
    add      r1, sp, #0x18            @ 023996F8 18108de2
    mov      r2, r6                   @ 023996FC 0620a0e1
    add      r0, r0, #0x100           @ 02399700 010c80e2
    strb     r3, [sp, #0xe]           @ 02399704 0e30cde5
    bl       #0x33ae748               @ 02399708 0e5440eb
    add      r1, sp, #0x1e            @ 0239970C 1e108de2
    mov      r2, r6                   @ 02399710 0620a0e1
    add      r0, r8, #0xe0            @ 02399714 e00088e2
    bl       #0x33ae748               @ 02399718 0a5440eb
    add      r0, sp, #0x30            @ 0239971C 30008de2
    str      r0, [sp, #0x2c]          @ 02399720 2c008de5
    add      r1, sp, #0               @ 02399724 00108de2
    bl       sub_023933FC             @ 02399728 33e7ffeb
    ldrh     r1, [r0, #4]             @ 0239972C b410d0e1
    cmp      r1, #0                   @ 02399730 000051e3
    beq      loc_02399754             @ 02399734 0600000a
    strh     r4, [r7, #2]             @ 02399738 b240c7e1
    mov      r1, #0x100               @ 0239973C 011ca0e3
    strh     r1, [r7, #4]             @ 02399740 b410c7e1
loc_02399744:
    ldrh     r1, [r0, #4]             @ 02399744 b410d0e1
    mov      r0, r7                   @ 02399748 0700a0e1
    strh     r1, [r7, #6]             @ 0239974C b610c7e1
    b        loc_0239975C             @ 02399750 010000ea
loc_02399754:
    strh     r5, [r7, #2]             @ 02399754 b250c7e1
    mov      r0, r7                   @ 02399758 0700a0e1
loc_0239975C:
    bl       #0x33b7808               @ 0239975C 297840eb
    add      sp, sp, #0x230           @ 02399760 23de8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 02399764 f843bde8
    bx       lr                       @ 02399768 1eff2fe1
    .word    0x027F87B4          @ 0239976C

@ ======================================================================
@ sub_02399770  [arm]  addr=0x02399770 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02399770:
    .arm
    push     {r3, lr}                 @ 02399770 08402de9
    bl       #0x33b7854               @ 02399774 367840eb
    mov      r1, #0x29                @ 02399778 2910a0e3
    strh     r1, [r0]                 @ 0239977C b010c0e1
    mov      r1, #4                   @ 02399780 0410a0e3
    strh     r1, [r0, #2]             @ 02399784 b210c0e1
    bl       #0x33b7808               @ 02399788 1e7840eb
    pop      {r3, lr}                 @ 0239978C 0840bde8
    bx       lr                       @ 02399790 1eff2fe1

@ ======================================================================
@ sub_02399794  [arm]  addr=0x02399794 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02399794:
    .arm
    push     {r3, lr}                 @ 02399794 08402de9
    bl       #0x33b7854               @ 02399798 2d7840eb
    mov      r1, #0x2a                @ 0239979C 2a10a0e3
    strh     r1, [r0]                 @ 023997A0 b010c0e1
    mov      r1, #4                   @ 023997A4 0410a0e3
    strh     r1, [r0, #2]             @ 023997A8 b210c0e1
    bl       #0x33b7808               @ 023997AC 157840eb
    pop      {r3, lr}                 @ 023997B0 0840bde8
    bx       lr                       @ 023997B4 1eff2fe1

@ ======================================================================
@ sub_023997B8  [arm]  addr=0x023997B8 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239B9DC, wifi_hw_0239AB4C, sub_0239B54C, sub_02399B50, sub_023999D0, sub_02399BE8, sub_0239D49C, sub_0239EE20 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_023997B8:
    .arm
    push     {r3, lr}                 @ 023997B8 08402de9
    bl       sub_0239B9DC             @ 023997BC 860800eb
    bl       wifi_hw_0239AB4C         @ 023997C0 e10400eb
    bl       sub_0239B54C             @ 023997C4 600700eb
    bl       sub_02399B50             @ 023997C8 e00000eb
    bl       sub_023999D0             @ 023997CC 7f0000eb
    ldr      r0, [pc, #0x28]          @ 023997D0 28009fe5
    ldr      r0, [r0]                 @ 023997D4 000090e5
    add      r1, r0, #0x300           @ 023997D8 031c80e2
    ldr      r0, [r0, #0x31c]         @ 023997DC 1c0390e5
    ldrh     r1, [r1, #0x20]          @ 023997E0 b012d1e1
    bl       sub_02399BE8             @ 023997E4 ff0000eb
    bl       sub_0239D49C             @ 023997E8 2b0f00eb
    bl       sub_0239EE20             @ 023997EC 8b1500eb
    bl       sub_0239D22C             @ 023997F0 8d0e00eb
    bl       wifi_hw_0239A618         @ 023997F4 870300eb
    pop      {r3, lr}                 @ 023997F8 0840bde8
    bx       lr                       @ 023997FC 1eff2fe1
    .word    0x0380FFF4          @ 02399800

@ ======================================================================
@ power_02399804  [arm]  addr=0x02399804 size=0x1B8  category=power
@   - Accesses hardware: EXMEMCNT; POSTFLG/POWCNT
@   - Calls: sub_02399A78, sub_023A5B7C, sub_023A5AD0, sub_02399BE8, sub_023999D0, sub_0239D49C, sub_0239EE20, sub_0239D22C ...
@   - Called from 1 known site(s)
@ ======================================================================
power_02399804:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 02399804 78402de9
    sub      sp, sp, #0xc             @ 02399808 0cd04de2
    mov      r6, r0                   @ 0239980C 0060a0e1
    ldr      r1, [r6]                 @ 02399810 001096e5
    ldr      r5, [pc, #0x190]         @ 02399814 90519fe5
    mov      r4, #0                   @ 02399818 0040a0e3
    ldr      r2, [pc, #0x18c]         @ 0239981C 8c219fe5
    str      r1, [r5]                 @ 02399820 001085e5
    mov      r0, r4                   @ 02399824 0400a0e1
    bl       #0x33ae668               @ 02399828 8e5340eb
    bl       #0x33ac02c               @ 0239982C fe4940eb
    ldr      r1, [r5]                 @ 02399830 001095e5
    str      r0, [r1, #0x314]         @ 02399834 140381e5
    ldr      r1, [r6, #0x18]          @ 02399838 181096e5
    ldr      r0, [r5]                 @ 0239983C 000095e5
    str      r1, [r0, #0x30c]         @ 02399840 0c1380e5
    ldr      r1, [r6, #0x1c]          @ 02399844 1c1096e5
    ldr      r0, [r5]                 @ 02399848 000095e5
    lsr      r1, r1, #1               @ 0239984C a110a0e1
    str      r1, [r0, #0x310]         @ 02399850 101380e5
    ldr      r1, [r5]                 @ 02399854 001095e5
    ldr      r0, [r1, #0x310]         @ 02399858 100391e5
    cmp      r0, #0                   @ 0239985C 000050e3
    subeq    r0, r4, #1               @ 02399860 01004402
    streq    r0, [r1, #0x310]         @ 02399864 10038105
    add      r0, r6, #0x20            @ 02399868 200086e2
    bl       sub_02399A78             @ 0239986C 810000eb
    bl       sub_023A5B7C             @ 02399870 c13000eb
    ldr      r2, [pc, #0x138]         @ 02399874 38219fe5 | HW: POSTFLG/POWCNT
    mov      r0, #0x30                @ 02399878 3000a0e3
    ldrh     r1, [r2]                 @ 0239987C b010d2e1 | HW: POSTFLG/POWCNT
    mov      r4, #2                   @ 02399880 0240a0e3
    orr      r1, r1, #2               @ 02399884 021081e3
    strh     r1, [r2]                 @ 02399888 b010c2e1 | HW: POSTFLG/POWCNT
    strh     r0, [r2, #-0xfe]         @ 0239988C be0f42e1 | HW: EXMEMCNT
    ldr      r0, [r5]                 @ 02399890 000095e5
    mov      r1, #3                   @ 02399894 0310a0e3
    str      r1, [r0, #0x690]         @ 02399898 901680e5
    ldr      r0, [r5]                 @ 0239989C 000095e5
    mov      r1, r4                   @ 023998A0 0410a0e1
    add      r0, r0, #0x96            @ 023998A4 960080e2
    add      r2, r0, #0x600           @ 023998A8 062c80e2
    mov      r0, #0x3c                @ 023998AC 3c00a0e3
    bl       sub_023A5AD0             @ 023998B0 863000eb
    ldr      r0, [r5]                 @ 023998B4 000095e5
    mov      r1, r4                   @ 023998B8 0410a0e1
    add      r0, r0, #0x294           @ 023998BC a50f80e2
    add      r2, r0, #0x400           @ 023998C0 012b80e2
    mov      r0, #0x3e                @ 023998C4 3e00a0e3
    bl       sub_023A5AD0             @ 023998C8 803000eb
    ldr      r2, [r6, #0x10]          @ 023998CC 102096e5
    ldr      r0, [r5]                 @ 023998D0 000095e5
    mov      r1, #0x1c                @ 023998D4 1c10a0e3
    str      r2, [r0, #0x308]         @ 023998D8 082380e5
    ldr      r2, [r6, #0x14]          @ 023998DC 142096e5
    ldr      r0, [r5]                 @ 023998E0 000095e5
    str      r2, [r0, #0x304]         @ 023998E4 042380e5
    ldr      r0, [r6, #0x30]          @ 023998E8 300096e5
    bl       #0x33ab638               @ 023998EC 514740eb
    mov      r1, r0                   @ 023998F0 0010a0e1
    ldr      r0, [r6, #0x2c]          @ 023998F4 2c0096e5
    bl       sub_02399BE8             @ 023998F8 ba0000eb
    bl       sub_023999D0             @ 023998FC 330000eb
    bl       sub_0239D49C             @ 02399900 e50e00eb
    bl       sub_0239EE20             @ 02399904 451500eb
    bl       sub_0239D22C             @ 02399908 470e00eb
    bl       sub_0239B768             @ 0239990C 950700eb
    add      r0, sp, #8               @ 02399910 08008de2
    bl       sub_023A59F4             @ 02399914 363000eb
    cmp      r0, #0                   @ 02399918 000050e3
    ldrne    r0, [r5]                 @ 0239991C 00009515
    addne    r0, r0, #0x300           @ 02399920 030c8012
    ldrhne   r1, [r0, #0x3e]          @ 02399924 be13d011
    orrne    r1, r1, #0x80            @ 02399928 80108113
    strhne   r1, [r0, #0x3e]          @ 0239992C be13c011
    bne      loc_0239995C             @ 02399930 0900001a
    bl       sub_0239B4D8             @ 02399934 e70600eb
    bl       sub_0239C014             @ 02399938 b50900eb
    bl       wifi_hw_0239ABC4         @ 0239993C a00400eb
    bl       sub_0239B54C             @ 02399940 010700eb
    bl       wifi_hw_0239B5EC         @ 02399944 280700eb
    bl       wifi_hw_0239C1A4         @ 02399948 150a00eb
    bl       sub_0239C32C             @ 0239994C 760a00eb
    bl       wifi_hw_0239B584         @ 02399950 0b0700eb
    bl       wifi_hw_0239A618         @ 02399954 2f0300eb
    bl       wifi_hw_0239AB4C         @ 02399958 7b0400eb
loc_0239995C:
    ldr      r0, [r6, #8]             @ 0239995C 080096e5
    ldr      r1, [pc, #0x50]          @ 02399960 50109fe5
    str      r0, [sp]                 @ 02399964 00008de5
    ldr      r0, [r6, #0xc]           @ 02399968 0c0096e5
    mov      r2, #0                   @ 0239996C 0020a0e3
    str      r0, [sp, #4]             @ 02399970 04008de5
    ldr      r0, [r5]                 @ 02399974 000095e5
    ldr      r3, [r6, #4]             @ 02399978 043096e5
    add      r0, r0, #0x18            @ 0239997C 180080e2
    bl       #0x33ac4a0               @ 02399980 c64a40eb
    ldr      r0, [r5]                 @ 02399984 000095e5
    add      r0, r0, #0x18            @ 02399988 180080e2
    bl       #0x33ac79c               @ 0239998C 824b40eb
    bl       sub_0239C690             @ 02399990 3e0b00eb
    ldr      r0, [r5]                 @ 02399994 000095e5
    add      r0, r0, #0x300           @ 02399998 030c80e2
    ldrh     r0, [r0, #0x3e]          @ 0239999C be03d0e1
    add      sp, sp, #0xc             @ 023999A0 0cd08de2
    pop      {r3, r4, r5, r6, lr}     @ 023999A4 7840bde8
    bx       lr                       @ 023999A8 1eff2fe1
    .word    0x0380FFF4          @ 023999AC
    .word    0x00000698          @ 023999B0
    .word    0x04000304          @ 023999B4 | HW: POSTFLG/POWCNT
    .word    0x037F846C          @ 023999B8

@ ======================================================================
@ sub_023999BC  [arm]  addr=0x023999BC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_023999BC:
    .arm
    ldr      r0, [pc, #8]             @ 023999BC 08009fe5
    ldr      r0, [r0]                 @ 023999C0 000090e5
    add      r0, r0, #0x18            @ 023999C4 180080e2
    bx       lr                       @ 023999C8 1eff2fe1
    .word    0x0380FFF4          @ 023999CC

@ ======================================================================
@ sub_023999D0  [arm]  addr=0x023999D0 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_023999D0:
    .arm
    push     {r4, lr}                 @ 023999D0 10402de9
    ldr      r0, [pc, #0x74]          @ 023999D4 74009fe5
    mov      ip, #0                   @ 023999D8 00c0a0e3
    ldr      lr, [r0]                 @ 023999DC 00e090e5
    ldr      r3, [pc, #0x6c]          @ 023999E0 6c309fe5
    strh     ip, [lr, #0x10]          @ 023999E4 b0c1cee1
    strh     ip, [lr, #0x12]          @ 023999E8 b2c1cee1
    mov      r2, ip                   @ 023999EC 0c20a0e1

@ ======================================================================
@ sub_023999F0  [arm]  addr=0x023999F0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023999F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_023999F0:
    .arm
    add      r0, lr, ip, lsl #1       @ 023999F0 8c008ee0
    strh     r3, [r0, #8]             @ 023999F4 b830c0e1
    ldrh     r0, [r0, #8]             @ 023999F8 b800d0e1
    lsl      r1, ip, #1               @ 023999FC 8c10a0e1
    add      ip, ip, #1               @ 02399A00 01c08ce2
    strh     r0, [lr, r1]             @ 02399A04 b1008ee1
    cmp      ip, #4                   @ 02399A08 04005ce3
    blo      sub_023999F0             @ 02399A0C f7ffff3a
    ldr      ip, [pc, #0x3c]          @ 02399A10 3cc09fe5
    ldr      r1, [pc, #0x3c]          @ 02399A14 3c109fe5
    mov      r4, #0                   @ 02399A18 0040a0e3

@ ======================================================================
@ sub_02399A1C  [arm]  addr=0x02399A1C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02399A1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02399A1C:
    .arm
    add      r3, lr, r4, lsl #3       @ 02399A1C 84318ee0
    strh     ip, [r3, #0xbc]          @ 02399A20 bccbc3e1
    ldr      r0, [r1, r4, lsl #2]     @ 02399A24 040191e7
    strh     r2, [r3, #0xbe]          @ 02399A28 be2bc3e1
    add      r4, r4, #1               @ 02399A2C 014084e2
    str      r0, [r3, #0xc0]          @ 02399A30 c00083e5
    cmp      r4, #0x18                @ 02399A34 180054e3
    blo      sub_02399A1C             @ 02399A38 f7ffff3a
    mov      r0, #3                   @ 02399A3C 0300a0e3
    mov      r1, #0xc                 @ 02399A40 0c10a0e3
    bl       #0x33a83f4               @ 02399A44 6a3a40eb
    pop      {r4, lr}                 @ 02399A48 1040bde8
    bx       lr                       @ 02399A4C 1eff2fe1
    .word    0x0380FFF4          @ 02399A50
    .word    0x0000FFFF          @ 02399A54
    .word    0x027F5E3C          @ 02399A58

@ ======================================================================
@ sub_02399A5C  [arm]  addr=0x02399A5C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02399A5C:
    .arm
    mvn      r3, #0                   @ 02399A5C 0030e0e3
    mov      r2, #0                   @ 02399A60 0020a0e3
    str      r3, [r0]                 @ 02399A64 003080e5
    str      r3, [r0, #4]             @ 02399A68 043080e5
    strh     r2, [r0, #8]             @ 02399A6C b820c0e1
    strh     r1, [r0, #0xa]           @ 02399A70 ba10c0e1
    bx       lr                       @ 02399A74 1eff2fe1

@ ======================================================================
@ sub_02399A78  [arm]  addr=0x02399A78 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02399A5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02399A78:
    .arm
    push     {r3, r4, r5, lr}         @ 02399A78 38402de9
    ldr      r1, [pc, #0xc8]          @ 02399A7C c8109fe5
    ldr      r2, [r0]                 @ 02399A80 002090e5
    ldr      r4, [r1]                 @ 02399A84 004091e5
    mov      r1, #2                   @ 02399A88 0210a0e3
    str      r2, [r4, #0x17c]         @ 02399A8C 7c2184e5
    ldr      r2, [r0, #4]             @ 02399A90 042090e5
    add      r5, r4, #0x344           @ 02399A94 d15f84e2
    str      r2, [r4, #0x180]         @ 02399A98 802184e5
    ldr      r2, [r0, #8]             @ 02399A9C 082090e5
    add      r0, r4, #0x188           @ 02399AA0 620f84e2
    str      r2, [r4, #0x184]         @ 02399AA4 842184e5
    bl       sub_02399A5C             @ 02399AA8 ebffffeb
    add      r0, r4, #0x194           @ 02399AAC 650f84e2
    mov      r1, #3                   @ 02399AB0 0310a0e3
    bl       sub_02399A5C             @ 02399AB4 e8ffffeb
    add      r0, r4, #0x1a0           @ 02399AB8 1a0e84e2
    mov      r1, #4                   @ 02399ABC 0410a0e3
    bl       sub_02399A5C             @ 02399AC0 e5ffffeb
    add      r0, r4, #0x1ac           @ 02399AC4 6b0f84e2
    mov      r1, #5                   @ 02399AC8 0510a0e3
    bl       sub_02399A5C             @ 02399ACC e2ffffeb
    add      r0, r4, #0x1b8           @ 02399AD0 6e0f84e2
    mov      r1, #6                   @ 02399AD4 0610a0e3
    bl       sub_02399A5C             @ 02399AD8 dfffffeb
    add      r0, r4, #0x1c4           @ 02399ADC 710f84e2
    mov      r1, #7                   @ 02399AE0 0710a0e3
    bl       sub_02399A5C             @ 02399AE4 dcffffeb
    add      r0, r4, #0x1d0           @ 02399AE8 1d0e84e2
    mov      r1, #8                   @ 02399AEC 0810a0e3
    bl       sub_02399A5C             @ 02399AF0 d9ffffeb
    add      r0, r4, #0x1dc           @ 02399AF4 770f84e2
    mov      r1, #9                   @ 02399AF8 0910a0e3
    bl       sub_02399A5C             @ 02399AFC d6ffffeb
    add      r0, r4, #0x1e8           @ 02399B00 7a0f84e2
    mov      r1, #0xa                 @ 02399B04 0a10a0e3
    bl       sub_02399A5C             @ 02399B08 d3ffffeb
    add      r0, r4, #0x1f4           @ 02399B0C 7d0f84e2
    mov      r1, #0xb                 @ 02399B10 0b10a0e3
    bl       sub_02399A5C             @ 02399B14 d0ffffeb
    add      r0, r4, #0x200           @ 02399B18 020c84e2
    mov      r1, #0xc                 @ 02399B1C 0c10a0e3
    bl       sub_02399A5C             @ 02399B20 cdffffeb
    add      r0, r4, #0x188           @ 02399B24 620f84e2
    mov      r1, #0x81                @ 02399B28 8110a0e3
    bl       #0x33a86c8               @ 02399B2C e53a40eb
    add      r0, r0, #0xc             @ 02399B30 0c0080e2
    str      r0, [r5, #0x9c]          @ 02399B34 9c0085e5
    mov      r0, #0                   @ 02399B38 0000a0e3
    strh     r0, [r5, #0xa0]          @ 02399B3C b00ac5e1
    strh     r0, [r5, #0xa4]          @ 02399B40 b40ac5e1
    pop      {r3, r4, r5, lr}         @ 02399B44 3840bde8
    bx       lr                       @ 02399B48 1eff2fe1
    .word    0x0380FFF4          @ 02399B4C

@ ======================================================================
@ sub_02399B50  [arm]  addr=0x02399B50 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: memcpy_02399BA8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02399B50:
    .arm
    push     {r4, lr}                 @ 02399B50 10402de9
    ldr      r0, [pc, #0x48]          @ 02399B54 48009fe5
    ldr      r4, [r0]                 @ 02399B58 004090e5
    add      r0, r4, #0x194           @ 02399B5C 650f84e2
    bl       memcpy_02399BA8          @ 02399B60 100000eb
    add      r0, r4, #0x1a0           @ 02399B64 1a0e84e2
    bl       memcpy_02399BA8          @ 02399B68 0e0000eb
    add      r0, r4, #0x1ac           @ 02399B6C 6b0f84e2
    bl       memcpy_02399BA8          @ 02399B70 0c0000eb
    add      r0, r4, #0x1b8           @ 02399B74 6e0f84e2
    bl       memcpy_02399BA8          @ 02399B78 0a0000eb
    add      r0, r4, #0x1c4           @ 02399B7C 710f84e2
    bl       memcpy_02399BA8          @ 02399B80 080000eb
    add      r0, r4, #0x1d0           @ 02399B84 1d0e84e2
    bl       memcpy_02399BA8          @ 02399B88 060000eb
    add      r0, r4, #0x1dc           @ 02399B8C 770f84e2
    bl       memcpy_02399BA8          @ 02399B90 040000eb
    add      r0, r4, #0x1e8           @ 02399B94 7a0f84e2
    bl       memcpy_02399BA8          @ 02399B98 020000eb
    pop      {r4, lr}                 @ 02399B9C 1040bde8
    bx       lr                       @ 02399BA0 1eff2fe1
    .word    0x0380FFF4          @ 02399BA4

@ ======================================================================
@ memcpy_02399BA8  [arm]  addr=0x02399BA8 size=0x40  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_02399BA8:
    .arm
    push     {r4, r5, r6, lr}         @ 02399BA8 70402de9
    mov      r6, r0                   @ 02399BAC 0060a0e1
    ldrh     r0, [r6, #8]             @ 02399BB0 b800d6e1
    ldr      r1, [r6]                 @ 02399BB4 001096e5
    cmp      r0, #0                   @ 02399BB8 000050e3
    beq      loc_02399BE0             @ 02399BBC 0700000a
    mvn      r4, #0                   @ 02399BC0 0040e0e3
    b        loc_02399BD8             @ 02399BC4 030000ea
loc_02399BC8:
    ldr      r5, [r1, #4]             @ 02399BC8 045091e5
    mov      r0, r6                   @ 02399BCC 0600a0e1
    bl       #0x33a8760               @ 02399BD0 e23a40eb
    mov      r1, r5                   @ 02399BD4 0510a0e1
loc_02399BD8:
    cmp      r1, r4                   @ 02399BD8 040051e1
    bne      loc_02399BC8             @ 02399BDC f9ffff1a
loc_02399BE0:
    pop      {r4, r5, r6, lr}         @ 02399BE0 7040bde8
    bx       lr                       @ 02399BE4 1eff2fe1

@ ======================================================================
@ sub_02399BE8  [arm]  addr=0x02399BE8 size=0x7C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02399BE8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02399BE8 f0412de9
    ldr      r4, [pc, #0x6c]          @ 02399BEC 6c409fe5
    mov      r8, #0                   @ 02399BF0 0080a0e3
    ldr      r3, [r4]                 @ 02399BF4 003094e5
    mov      r7, r0                   @ 02399BF8 0070a0e1
    mov      r6, r1                   @ 02399BFC 0160a0e1
    mov      r0, r8                   @ 02399C00 0800a0e1
    add      r1, r3, #0x31c           @ 02399C04 c71f83e2
    mov      r2, #0x28                @ 02399C08 2820a0e3
    ldr      r5, [r3, #0x3e0]         @ 02399C0C e05393e5
    bl       #0x33ae608               @ 02399C10 7c5240eb
    ldr      r1, [r4]                 @ 02399C14 001094e5
    mov      r0, r8                   @ 02399C18 0800a0e1
    add      r1, r1, #0x344           @ 02399C1C d11f81e2
    mov      r2, #0xc0                @ 02399C20 c020a0e3
    bl       #0x33ae608               @ 02399C24 775240eb
    ldr      r1, [r4]                 @ 02399C28 001094e5
    lsl      r0, r6, #0x10            @ 02399C2C 0608a0e1
    str      r7, [r1, #0x31c]         @ 02399C30 1c7381e5
    ldr      r1, [r4]                 @ 02399C34 001094e5
    lsr      r2, r0, #0x10            @ 02399C38 2028a0e1
    add      r0, r1, #0x300           @ 02399C3C 030c81e2
    strh     r2, [r0, #0x20]          @ 02399C40 b022c0e1
    ldr      r0, [r4]                 @ 02399C44 000094e5
    add      r0, r0, #0x300           @ 02399C48 030c80e2
    strh     r2, [r0, #0x22]          @ 02399C4C b222c0e1
    ldr      r0, [r4]                 @ 02399C50 000094e5
    str      r5, [r0, #0x3e0]         @ 02399C54 e05380e5
    pop      {r4, r5, r6, r7, r8, lr} @ 02399C58 f041bde8
    bx       lr                       @ 02399C5C 1eff2fe1
    .word    0x0380FFF4          @ 02399C60

@ ======================================================================
@ wifi_hw_02399C64  [arm]  addr=0x02399C64 size=0x5C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_0239AF1C
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_02399C64:
    .arm
    push     {r3, r4, r5, lr}         @ 02399C64 38402de9
    mov      r5, r0                   @ 02399C68 0050a0e1
    ldrh     r0, [r5]                 @ 02399C6C b000d5e1
    tst      r0, #1                   @ 02399C70 010010e3
    movne    r0, #5                   @ 02399C74 0500a013
    bne      loc_02399CB0             @ 02399C78 0c00001a
    ldr      r4, [pc, #0x34]          @ 02399C7C 34409fe5
    mov      r1, r5                   @ 02399C80 0510a0e1
    ldr      r0, [r4]                 @ 02399C84 000094e5
    add      r0, r0, #0x324           @ 02399C88 c90f80e2
    bl       sub_0239AF1C             @ 02399C8C a20400eb
    ldr      r0, [pc, #0x24]          @ 02399C90 24009fe5 | HW: WiFi hardware
    mov      r1, r5                   @ 02399C94 0510a0e1
    bl       sub_0239AF1C             @ 02399C98 9f0400eb
    ldr      r2, [r4]                 @ 02399C9C 002094e5
    mov      r0, #0                   @ 02399CA0 0000a0e3
    ldr      r1, [r2, #0x340]         @ 02399CA4 401392e5
    orr      r1, r1, #2               @ 02399CA8 021081e3
    str      r1, [r2, #0x340]         @ 02399CAC 401382e5
loc_02399CB0:
    pop      {r3, r4, r5, lr}         @ 02399CB0 3840bde8
    bx       lr                       @ 02399CB4 1eff2fe1
    .word    0x0380FFF4          @ 02399CB8
    .word    0x04808018          @ 02399CBC | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_02399CC0  [arm]  addr=0x02399CC0 size=0x30  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_02399CC0:
    .arm
    cmp      r0, #0xff                @ 02399CC0 ff0050e3
    ldrls    r1, [pc, #0x1c]          @ 02399CC4 1c109f95
    ldrls    r2, [pc, #0x1c]          @ 02399CC8 1c209f95 | HW: WiFi hardware
    ldrls    r1, [r1]                 @ 02399CCC 00109195
    movhi    r0, #5                   @ 02399CD0 0500a083
    addls    r1, r1, #0x300           @ 02399CD4 031c8192
    strhls   r0, [r1, #0x2a]          @ 02399CD8 ba02c191
    strhls   r0, [r2]                 @ 02399CDC b000c291 | HW: WiFi hardware
    movls    r0, #0                   @ 02399CE0 0000a093
    bx       lr                       @ 02399CE4 1eff2fe1
    .word    0x0380FFF4          @ 02399CE8
    .word    0x0480802C          @ 02399CEC | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_02399CF0  [arm]  addr=0x02399CF0 size=0x40  category=wifi_hw (inferred)
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_02399CF0:
    .arm
    ldr      r1, [pc, #0x30]          @ 02399CF0 30109fe5
    tst      r0, r1                   @ 02399CF4 010010e1
    moveq    r0, #5                   @ 02399CF8 0500a003
    bxeq     lr                       @ 02399CFC 1eff2f01
    ldr      r2, [pc, #0x24]          @ 02399D00 24209fe5
    ldr      r1, [r2]                 @ 02399D04 001092e5
    add      r1, r1, #0x300           @ 02399D08 031c81e2
    strh     r0, [r1, #0x2c]          @ 02399D0C bc02c1e1
    ldr      r2, [r2]                 @ 02399D10 002092e5
    mov      r0, #0                   @ 02399D14 0000a0e3
    ldr      r1, [r2, #0x340]         @ 02399D18 401392e5
    orr      r1, r1, #4               @ 02399D1C 041081e3
    str      r1, [r2, #0x340]         @ 02399D20 401382e5
    bx       lr                       @ 02399D24 1eff2fe1
    .word    0x00007FFE          @ 02399D28
    .word    0x0380FFF4          @ 02399D2C

@ ======================================================================
@ wifi_hw_02399D30  [arm]  addr=0x02399D30 size=0x7C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239AA9C
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_02399D30:
    .arm
    push     {r4, lr}                 @ 02399D30 10402de9
    cmp      r0, #3                   @ 02399D34 030050e3
    movhi    r0, #5                   @ 02399D38 0500a083
    bhi      loc_02399D98             @ 02399D3C 1500008a
    ldr      r4, [pc, #0x58]          @ 02399D40 58409fe5
    ldr      r3, [pc, #0x58]          @ 02399D44 58309fe5 | HW: WiFi hardware
    ldr      r1, [r4]                 @ 02399D48 001094e5
    ldr      r2, [pc, #0x54]          @ 02399D4C 54209fe5
    add      r1, r1, #0x300           @ 02399D50 031c81e2
    strh     r0, [r1, #0x2e]          @ 02399D54 be02c1e1
    ldr      r1, [r4]                 @ 02399D58 001094e5
    add      r1, r1, #0x300           @ 02399D5C 031c81e2
    strh     r0, [r1, #0x50]          @ 02399D60 b005c1e1
    ldrh     r1, [r3]                 @ 02399D64 b010d3e1 | HW: WiFi hardware
    and      r1, r1, r2               @ 02399D68 021001e0
    orr      r0, r1, r0               @ 02399D6C 000081e1
    strh     r0, [r3]                 @ 02399D70 b000c3e1 | HW: WiFi hardware
    ldr      r0, [r4]                 @ 02399D74 000094e5
    add      r0, r0, #0x300           @ 02399D78 030c80e2
    ldrh     r0, [r0, #0x52]          @ 02399D7C b205d0e1
    bl       wifi_hw_0239AA9C         @ 02399D80 450300eb
    ldr      r2, [r4]                 @ 02399D84 002094e5
    mov      r0, #0                   @ 02399D88 0000a0e3
    ldr      r1, [r2, #0x340]         @ 02399D8C 401392e5
    orr      r1, r1, #8               @ 02399D90 081081e3
    str      r1, [r2, #0x340]         @ 02399D94 401382e5
loc_02399D98:
    pop      {r4, lr}                 @ 02399D98 1040bde8
    bx       lr                       @ 02399D9C 1eff2fe1
    .word    0x0380FFF4          @ 02399DA0
    .word    0x04808006          @ 02399DA4 | HW: WiFi hardware
    .word    0x0000FFF8          @ 02399DA8

@ ======================================================================
@ wifi_hw_02399DAC  [arm]  addr=0x02399DAC size=0x34  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239AA1C
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_02399DAC:
    .arm
    push     {r3, lr}                 @ 02399DAC 08402de9
    cmp      r0, #2                   @ 02399DB0 020050e3
    movhi    r0, #5                   @ 02399DB4 0500a083
    bhi      loc_02399DD4             @ 02399DB8 0500008a
    ldr      r1, [pc, #0x18]          @ 02399DBC 18109fe5
    ldr      r1, [r1]                 @ 02399DC0 001091e5
    add      r1, r1, #0x300           @ 02399DC4 031c81e2
    strh     r0, [r1, #0x30]          @ 02399DC8 b003c1e1
    bl       wifi_hw_0239AA1C         @ 02399DCC 120300eb
    mov      r0, #0                   @ 02399DD0 0000a0e3
loc_02399DD4:
    pop      {r3, lr}                 @ 02399DD4 0840bde8
    bx       lr                       @ 02399DD8 1eff2fe1
    .word    0x0380FFF4          @ 02399DDC

@ ======================================================================
@ wifi_hw_02399DE0  [arm]  addr=0x02399DE0 size=0xB4  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_02399DE0:
    .arm
    ldr      r1, [pc, #0x98]          @ 02399DE0 98109fe5
    cmp      r0, #3                   @ 02399DE4 030050e3
    ldr      r2, [r1]                 @ 02399DE8 002091e5
    movhi    r0, #5                   @ 02399DEC 0500a083
    add      r1, r2, #0x344           @ 02399DF0 d11f82e2
    bxhi     lr                       @ 02399DF4 1eff2f81
    add      r2, r2, #0x300           @ 02399DF8 032c82e2
    strh     r0, [r2, #0x34]          @ 02399DFC b403c2e1
    cmp      r0, #0                   @ 02399E00 000050e3
    ldrheq   ip, [r1, #0x7c]          @ 02399E04 bcc7d101
    ldreq    r2, [pc, #0x74]          @ 02399E08 74209f05
    ldreq    r3, [pc, #0x74]          @ 02399E0C 74309f05
    andeq    r2, ip, r2               @ 02399E10 02200c00
    strheq   r2, [r1, #0x7c]          @ 02399E14 bc27c101
    ldrheq   r2, [r1, #0x8a]          @ 02399E18 ba28d101
    andeq    r2, r2, r3               @ 02399E1C 03200200
    ldrhne   r2, [r1, #0x7c]          @ 02399E20 bc27d111
    orrne    r2, r2, #0x10            @ 02399E24 10208213
    strhne   r2, [r1, #0x7c]          @ 02399E28 bc27c111
    ldrhne   r2, [r1, #0x8a]          @ 02399E2C ba28d111
    orrne    r2, r2, #0x4000          @ 02399E30 01298213
    strh     r2, [r1, #0x8a]          @ 02399E34 ba28c1e1
    ldrh     r2, [r1, #8]             @ 02399E38 b820d1e1
    cmp      r2, #0x40                @ 02399E3C 400052e3
    cmpeq    r0, #1                   @ 02399E40 01005003
    ldreq    r2, [pc, #0x34]          @ 02399E44 34209f05
    ldrheq   r3, [r1, #0x7c]          @ 02399E48 bc37d101
    ldreq    r1, [r2]                 @ 02399E4C 00109205
    ldreq    r1, [r1, #0x4ac]         @ 02399E50 ac149105
    strheq   r3, [r1, #0x2e]          @ 02399E54 be32c101
    ldr      r3, [pc, #0x2c]          @ 02399E58 2c309fe5 | HW: WiFi hardware
    cmp      r0, #0                   @ 02399E5C 000050e3
    ldr      r1, [pc, #0x28]          @ 02399E60 28109fe5
    ldrh     r2, [r3]                 @ 02399E64 b020d3e1 | HW: WiFi hardware
    moveq    r0, #1                   @ 02399E68 0100a003
    and      r1, r2, r1               @ 02399E6C 011002e0
    orr      r0, r1, r0, lsl #3       @ 02399E70 800181e1
    strh     r0, [r3]                 @ 02399E74 b000c3e1 | HW: WiFi hardware
    mov      r0, #0                   @ 02399E78 0000a0e3
    bx       lr                       @ 02399E7C 1eff2fe1
    .word    0x0380FFF4          @ 02399E80
    .word    0x0000FFEF          @ 02399E84
    .word    0x0000BFFF          @ 02399E88
    .word    0x04808006          @ 02399E8C | HW: WiFi hardware
    .word    0x0000FFC7          @ 02399E90

@ ======================================================================
@ wifi_hw_02399E94  [arm]  addr=0x02399E94 size=0x24  category=wifi_hw (inferred)
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_02399E94:
    .arm
    cmp      r0, #3                   @ 02399E94 030050e3
    ldrls    r1, [pc, #0x14]          @ 02399E98 14109f95
    movhi    r0, #5                   @ 02399E9C 0500a083
    ldrls    r1, [r1]                 @ 02399EA0 00109195
    addls    r1, r1, #0x300           @ 02399EA4 031c8192
    strhls   r0, [r1, #0x36]          @ 02399EA8 b603c191
    movls    r0, #0                   @ 02399EAC 0000a093
    bx       lr                       @ 02399EB0 1eff2fe1
    .word    0x0380FFF4          @ 02399EB4

@ ======================================================================
@ wifi_hw_02399EB8  [arm]  addr=0x02399EB8 size=0x5C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_02399EB8:
    .arm
    push     {r4, r5, r6, lr}         @ 02399EB8 70402de9
    ldr      r5, [pc, #0x4c]          @ 02399EBC 4c509fe5 | HW: WiFi hardware
    mov      r4, #0x14                @ 02399EC0 1440a0e3
    mov      r6, r0                   @ 02399EC4 0060a0e1
    mov      r1, r5                   @ 02399EC8 0510a0e1 | HW: WiFi hardware
    mov      r2, r4                   @ 02399ECC 0420a0e1
    bl       #0x33ae620               @ 02399ED0 d25140eb
    mov      r2, r4                   @ 02399ED4 0420a0e1
    add      r0, r6, #0x14            @ 02399ED8 140086e2
    add      r1, r5, #0x20            @ 02399EDC 201085e2 | HW: WiFi hardware
    bl       #0x33ae620               @ 02399EE0 ce5140eb
    mov      r2, r4                   @ 02399EE4 0420a0e1
    add      r0, r6, #0x28            @ 02399EE8 280086e2
    add      r1, r5, #0x40            @ 02399EEC 401085e2 | HW: WiFi hardware
    bl       #0x33ae620               @ 02399EF0 ca5140eb
    mov      r2, r4                   @ 02399EF4 0420a0e1
    add      r0, r6, #0x3c            @ 02399EF8 3c0086e2
    add      r1, r5, #0x60            @ 02399EFC 601085e2 | HW: WiFi hardware
    bl       #0x33ae620               @ 02399F00 c65140eb
    mov      r0, #0                   @ 02399F04 0000a0e3
    pop      {r4, r5, r6, lr}         @ 02399F08 7040bde8
    bx       lr                       @ 02399F0C 1eff2fe1
    .word    0x04805F80          @ 02399F10 | HW: WiFi hardware

@ ======================================================================
@ sub_02399F14  [arm]  addr=0x02399F14 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02399F14:
    .arm
    cmp      r0, #1                   @ 02399F14 010050e3
    movhi    r0, #5                   @ 02399F18 0500a083
    bxhi     lr                       @ 02399F1C 1eff2f81
    ldr      r1, [pc, #0x20]          @ 02399F20 20109fe5
    and      r2, r0, #1               @ 02399F24 012000e2
    ldr      r1, [r1]                 @ 02399F28 001091e5
    mov      r0, #0                   @ 02399F2C 0000a0e3
    add      r1, r1, #0x300           @ 02399F30 031c81e2
    ldrh     r3, [r1, #0x3a]          @ 02399F34 ba33d1e1
    bic      r3, r3, #1               @ 02399F38 0130c3e3
    orr      r2, r3, r2               @ 02399F3C 022083e1
    strh     r2, [r1, #0x3a]          @ 02399F40 ba23c1e1
    bx       lr                       @ 02399F44 1eff2fe1
    .word    0x0380FFF4          @ 02399F48

@ ======================================================================
@ sub_02399F4C  [arm]  addr=0x02399F4C size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02399F4C:
    .arm
    cmp      r0, #1                   @ 02399F4C 010050e3
    movhi    r0, #5                   @ 02399F50 0500a083
    bxhi     lr                       @ 02399F54 1eff2f81
    ldr      r1, [pc, #0x20]          @ 02399F58 20109fe5
    lsl      r2, r0, #0x1f            @ 02399F5C 802fa0e1
    ldr      r1, [r1]                 @ 02399F60 001091e5
    mov      r0, #0                   @ 02399F64 0000a0e3
    add      r1, r1, #0x300           @ 02399F68 031c81e2
    ldrh     r3, [r1, #0x3a]          @ 02399F6C ba33d1e1
    bic      r3, r3, #2               @ 02399F70 0230c3e3
    orr      r2, r3, r2, lsr #30      @ 02399F74 222f83e1
    strh     r2, [r1, #0x3a]          @ 02399F78 ba23c1e1
    bx       lr                       @ 02399F7C 1eff2fe1
    .word    0x0380FFF4          @ 02399F80

@ ======================================================================
@ sub_02399F84  [arm]  addr=0x02399F84 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02399F84:
    .arm
    cmp      r0, #0xff                @ 02399F84 ff0050e3
    movhi    r0, #5                   @ 02399F88 0500a083
    bxhi     lr                       @ 02399F8C 1eff2f81
    ldr      r2, [pc, #0x20]          @ 02399F90 20209fe5
    mov      r3, #0                   @ 02399F94 0030a0e3
    ldr      r1, [r2]                 @ 02399F98 001092e5
    add      r1, r1, #0x300           @ 02399F9C 031c81e2
    strh     r3, [r1, #0xc4]          @ 02399FA0 b43cc1e1
    ldr      r1, [r2]                 @ 02399FA4 001092e5
    add      r1, r1, #0x300           @ 02399FA8 031c81e2
    strh     r0, [r1, #0xc2]          @ 02399FAC b20cc1e1
    mov      r0, r3                   @ 02399FB0 0300a0e1
    bx       lr                       @ 02399FB4 1eff2fe1
    .word    0x0380FFF4          @ 02399FB8

@ ======================================================================
@ wifi_hw_02399FBC  [arm]  addr=0x02399FBC size=0xA8  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: thunk_0239A064, wifi_ram_write8
@   - Called from 4 known site(s)
@ ======================================================================
wifi_hw_02399FBC:
    .arm
    push     {r3, r4, r5, lr}         @ 02399FBC 38402de9
    mov      r4, r0                   @ 02399FC0 0040a0e1
    cmp      r4, #0xa                 @ 02399FC4 0a0054e3
    movlo    r0, #5                   @ 02399FC8 0500a033
    blo      thunk_0239A064           @ 02399FCC 2400003a
    ldr      r0, [pc, #0x94]          @ 02399FD0 94009fe5
    cmp      r1, #0                   @ 02399FD4 000051e3
    ldr      r0, [r0]                 @ 02399FD8 000090e5
    add      r0, r0, #0x300           @ 02399FDC 030c80e2
    strh     r4, [r0, #0x3c]          @ 02399FE0 bc43c0e1
    ldrne    r0, [pc, #0x84]          @ 02399FE4 84009f15 | HW: WiFi hardware
    strhne   r4, [r0]                 @ 02399FE8 b040c011 | HW: WiFi hardware
    ldr      r0, [pc, #0x78]          @ 02399FEC 78009fe5
    ldr      r1, [r0]                 @ 02399FF0 001090e5
    add      r0, r1, #0x400           @ 02399FF4 010b81e2
    ldrh     r0, [r0, #0xa4]          @ 02399FF8 b40ad0e1
    cmp      r0, #0                   @ 02399FFC 000050e3
    beq      loc_0239A060             @ 0239A000 1600000a
    add      r0, r1, #0x300           @ 0239A004 030c81e2
    ldr      r2, [r1, #0x4ac]         @ 0239A008 ac2491e5
    ldrh     r1, [r0, #0x52]          @ 0239A00C b215d0e1
    ldrh     r0, [r0, #0xda]          @ 0239A010 ba0dd0e1
    add      r2, r2, #0x24            @ 0239A014 242082e2
    cmp      r1, #1                   @ 0239A018 010051e3
    add      r5, r2, r0               @ 0239A01C 005082e0
    bne      loc_0239A044             @ 0239A020 0700001a
    add      r0, r5, #6               @ 0239A024 060085e2
    and      r1, r4, #0xff            @ 0239A028 ff1004e2
    bl       wifi_ram_write8          @ 0239A02C bb0600eb
    asr      r1, r4, #8               @ 0239A030 4414a0e1
    add      r0, r5, #7               @ 0239A034 070085e2
    and      r1, r1, #0xff            @ 0239A038 ff1001e2
    bl       wifi_ram_write8          @ 0239A03C b70600eb
    b        loc_0239A060             @ 0239A040 060000ea
loc_0239A044:
    mov      r4, #0xff                @ 0239A044 ff40a0e3
    mov      r1, r4                   @ 0239A048 0410a0e1
    add      r0, r5, #6               @ 0239A04C 060085e2
    bl       wifi_ram_write8          @ 0239A050 b20600eb
    mov      r1, r4                   @ 0239A054 0410a0e1
    add      r0, r5, #7               @ 0239A058 070085e2
    bl       wifi_ram_write8          @ 0239A05C af0600eb
loc_0239A060:
    mov      r0, #0                   @ 0239A060 0000a0e3

@ ======================================================================
@ thunk_0239A064  [arm]  addr=0x0239A064 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239A064:
    .arm
    pop      {r3, r4, r5, lr}         @ 0239A064 3840bde8
    bx       lr                       @ 0239A068 1eff2fe1
    .word    0x0380FFF4          @ 0239A06C
    .word    0x04808134          @ 0239A070 | HW: WiFi hardware

@ ======================================================================
@ sub_0239A074  [arm]  addr=0x0239A074 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0239A074:
    .arm
    ldr      r1, [pc, #0x24]          @ 0239A074 24109fe5
    mov      r2, #0                   @ 0239A078 0020a0e3
    ldr      r1, [r1]                 @ 0239A07C 001091e5
    add      r3, r1, #0x384           @ 0239A080 e13f81e2

@ ======================================================================
@ sub_0239A084  [arm]  addr=0x0239A084 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239A084
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239A084:
    .arm
    ldrh     r1, [r0], #2             @ 0239A084 b210d0e0
    add      r2, r2, #1               @ 0239A088 012082e2
    cmp      r2, #0x10                @ 0239A08C 100052e3
    strh     r1, [r3], #2             @ 0239A090 b210c3e0
    blo      sub_0239A084             @ 0239A094 faffff3a
    mov      r0, #0                   @ 0239A098 0000a0e3
    bx       lr                       @ 0239A09C 1eff2fe1
    .word    0x0380FFF4          @ 0239A0A0

@ ======================================================================
@ wifi_hw_0239A0A4  [arm]  addr=0x0239A0A4 size=0xC0  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239AA1C
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_0239A0A4:
    .arm
    push     {r3, lr}                 @ 0239A0A4 08402de9
    ldr      r1, [pc, #0xa4]          @ 0239A0A8 a4109fe5
    cmp      r0, #1                   @ 0239A0AC 010050e3
    ldr      r2, [r1]                 @ 0239A0B0 002091e5
    movhi    r0, #5                   @ 0239A0B4 0500a083
    add      r1, r2, #0x344           @ 0239A0B8 d11f82e2
    bhi      loc_0239A14C             @ 0239A0BC 2200008a
    add      r2, r2, #0x300           @ 0239A0C0 032c82e2
    ldrh     ip, [r2, #0x3a]          @ 0239A0C4 bac3d2e1
    lsl      r3, r0, #0x1f            @ 0239A0C8 803fa0e1
    bic      ip, ip, #4               @ 0239A0CC 04c0cce3
    orr      r3, ip, r3, lsr #29      @ 0239A0D0 a33e8ce1
    strh     r3, [r2, #0x3a]          @ 0239A0D4 ba33c2e1
    cmp      r0, #0                   @ 0239A0D8 000050e3
    ldrheq   r3, [r1, #0x7c]          @ 0239A0DC bc37d101
    ldreq    r2, [pc, #0x70]          @ 0239A0E0 70209f05
    andeq    r2, r3, r2               @ 0239A0E4 02200300
    ldrhne   r2, [r1, #0x7c]          @ 0239A0E8 bc27d111
    orrne    r2, r2, #0x20            @ 0239A0EC 20208213
    strh     r2, [r1, #0x7c]          @ 0239A0F0 bc27c1e1
    ldrh     r2, [r1, #8]             @ 0239A0F4 b820d1e1
    cmp      r2, #0x40                @ 0239A0F8 400052e3
    ldreq    r2, [pc, #0x50]          @ 0239A0FC 50209f05
    ldreq    r3, [r2]                 @ 0239A100 00309205
    addeq    r2, r3, #0x300           @ 0239A104 032c8302
    ldrheq   r2, [r2, #0x2e]          @ 0239A108 be22d201
    cmpeq    r2, #1                   @ 0239A10C 01005203
    ldrheq   r2, [r1, #0x7c]          @ 0239A110 bc27d101
    ldreq    r1, [r3, #0x4ac]         @ 0239A114 ac149305
    strheq   r2, [r1, #0x2e]          @ 0239A118 be22c101
    cmp      r0, #0                   @ 0239A11C 000050e3
    ldreq    r2, [pc, #0x34]          @ 0239A120 34209f05 | HW: WiFi hardware
    ldreq    r0, [pc, #0x34]          @ 0239A124 34009f05
    ldrheq   r1, [r2]                 @ 0239A128 b010d201 | HW: WiFi hardware
    andeq    r0, r1, r0               @ 0239A12C 00000100
    ldrne    r1, [pc, #0x24]          @ 0239A130 24109f15 | HW: WiFi hardware
    strheq   r0, [r2]                 @ 0239A134 b000c201 | HW: WiFi hardware
    ldrhne   r0, [r1]                 @ 0239A138 b000d111 | HW: WiFi hardware
    orrne    r0, r0, #6               @ 0239A13C 06008013
    strhne   r0, [r1]                 @ 0239A140 b000c111 | HW: WiFi hardware
    bl       wifi_hw_0239AA1C         @ 0239A144 340200eb
    mov      r0, #0                   @ 0239A148 0000a0e3
loc_0239A14C:
    pop      {r3, lr}                 @ 0239A14C 0840bde8
    bx       lr                       @ 0239A150 1eff2fe1
    .word    0x0380FFF4          @ 0239A154
    .word    0x0000FFDF          @ 0239A158
    .word    0x048080BC          @ 0239A15C | HW: WiFi hardware
    .word    0x0000FFF9          @ 0239A160

@ ======================================================================
@ wifi_hw_0239A164  [arm]  addr=0x0239A164 size=0x24  category=wifi_hw (inferred)
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239A164:
    .arm
    cmp      r0, #1                   @ 0239A164 010050e3
    ldrls    r1, [pc, #0x14]          @ 0239A168 14109f95
    movhi    r0, #5                   @ 0239A16C 0500a083
    ldrls    r1, [r1]                 @ 0239A170 00109195
    addls    r1, r1, #0x300           @ 0239A174 031c8192
    strhls   r0, [r1, #0x32]          @ 0239A178 b203c191
    movls    r0, #0                   @ 0239A17C 0000a093
    bx       lr                       @ 0239A180 1eff2fe1
    .word    0x0380FFF4          @ 0239A184

@ ======================================================================
@ wifi_hw_0239A188  [arm]  addr=0x0239A188 size=0x44  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239B420
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239A188:
    .arm
    push     {r4, lr}                 @ 0239A188 10402de9
    cmp      r0, #3                   @ 0239A18C 030050e3
    mov      r4, r1                   @ 0239A190 0140a0e1
    movhi    r0, #5                   @ 0239A194 0500a083
    bhi      loc_0239A1C4             @ 0239A198 0900008a
    cmp      r4, #0x3f                @ 0239A19C 3f0054e3
    movhi    r0, #5                   @ 0239A1A0 0500a083
    bhi      loc_0239A1C4             @ 0239A1A4 0600008a
    mov      r1, r0                   @ 0239A1A8 0010a0e1
    mov      r0, #0x13                @ 0239A1AC 1300a0e3
    bl       wifi_hw_0239B420         @ 0239A1B0 9a0400eb
    mov      r1, r4                   @ 0239A1B4 0410a0e1
    mov      r0, #0x35                @ 0239A1B8 3500a0e3
    bl       wifi_hw_0239B420         @ 0239A1BC 970400eb
    mov      r0, #0                   @ 0239A1C0 0000a0e3
loc_0239A1C4:
    pop      {r4, lr}                 @ 0239A1C4 1040bde8
    bx       lr                       @ 0239A1C8 1eff2fe1

@ ======================================================================
@ wifi_hw_0239A1CC  [arm]  addr=0x0239A1CC size=0x68  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239A1CC:
    .arm
    cmp      r0, #1                   @ 0239A1CC 010050e3
    movhi    r0, #5                   @ 0239A1D0 0500a083
    bxhi     lr                       @ 0239A1D4 1eff2f81
    ldr      r3, [pc, #0x4c]          @ 0239A1D8 4c309fe5
    lsl      r0, r0, #0x10            @ 0239A1DC 0008a0e1
    ldr      r2, [r3]                 @ 0239A1E0 002093e5
    lsr      r1, r0, #0x10            @ 0239A1E4 2018a0e1
    add      r0, r2, #0x300           @ 0239A1E8 030c82e2
    ldrh     r2, [r0, #0x3a]          @ 0239A1EC ba23d0e1
    lsl      r1, r1, #0x1f            @ 0239A1F0 811fa0e1
    bic      r2, r2, #8               @ 0239A1F4 0820c2e3
    orr      r1, r2, r1, lsr #28      @ 0239A1F8 211e82e1
    strh     r1, [r0, #0x3a]          @ 0239A1FC ba13c0e1
    ldr      r0, [r3]                 @ 0239A200 000093e5
    ldr      r1, [pc, #0x24]          @ 0239A204 24109fe5 | HW: WiFi hardware
    add      r0, r0, #0x300           @ 0239A208 030c80e2
    ldrh     r3, [r0, #0x3a]          @ 0239A20C ba33d0e1
    mov      r0, #0                   @ 0239A210 0000a0e3
    lsl      r2, r3, #0x1c            @ 0239A214 032ea0e1
    lsl      r3, r3, #0x1a            @ 0239A218 033da0e1
    lsr      r2, r2, #0x1f            @ 0239A21C a22fa0e1
    eor      r2, r2, r3, lsr #31      @ 0239A220 a32f22e0
    strh     r2, [r1]                 @ 0239A224 b020c1e1 | HW: WiFi hardware
    bx       lr                       @ 0239A228 1eff2fe1
    .word    0x0380FFF4          @ 0239A22C
    .word    0x04808290          @ 0239A230 | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239A234  [arm]  addr=0x0239A234 size=0xCC  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239A234:
    .arm
    ldr      r2, [pc, #0xbc]          @ 0239A234 bc209fe5
    cmp      r0, #1                   @ 0239A238 010050e3
    cmpls    r1, #1                   @ 0239A23C 01005193
    movhi    r0, #5                   @ 0239A240 0500a083
    bxhi     lr                       @ 0239A244 1eff2f81
    cmp      r0, #0                   @ 0239A248 000050e3
    beq      loc_0239A25C             @ 0239A24C 0200000a
    cmp      r0, #1                   @ 0239A250 010050e3
    beq      loc_0239A284             @ 0239A254 0a00000a
    b        loc_0239A2A8             @ 0239A258 120000ea
loc_0239A25C:
    ldr      r3, [r2]                 @ 0239A25C 003092e5
    lsl      r1, r1, #0x10            @ 0239A260 0118a0e1
    add      r3, r3, #0x300           @ 0239A264 033c83e2
    ldrh     ip, [r3, #0x3a]          @ 0239A268 bac3d3e1
    lsr      r1, r1, #0x10            @ 0239A26C 2118a0e1
    bic      ip, ip, #0x20            @ 0239A270 20c0cce3
    lsl      r1, r1, #0x1f            @ 0239A274 811fa0e1
    orr      r1, ip, r1, lsr #26      @ 0239A278 211d8ce1
    strh     r1, [r3, #0x3a]          @ 0239A27C ba13c3e1
    b        loc_0239A2A8             @ 0239A280 080000ea
loc_0239A284:
    ldr      r1, [r2]                 @ 0239A284 001092e5
    add      r1, r1, #0x300           @ 0239A288 031c81e2
    ldrh     r3, [r1, #0x2e]          @ 0239A28C be32d1e1
    cmp      r3, #1                   @ 0239A290 010053e3
    movne    r0, #0xb                 @ 0239A294 0b00a013
    bxne     lr                       @ 0239A298 1eff2f11
    ldrh     r3, [r1, #0x3a]          @ 0239A29C ba33d1e1
    bic      r3, r3, #0x20            @ 0239A2A0 2030c3e3
    strh     r3, [r1, #0x3a]          @ 0239A2A4 ba33c1e1
loc_0239A2A8:
    ldr      r1, [r2]                 @ 0239A2A8 001092e5
    lsl      r0, r0, #0x10            @ 0239A2AC 0008a0e1
    add      r1, r1, #0x300           @ 0239A2B0 031c81e2
    ldrh     r3, [r1, #0x3a]          @ 0239A2B4 ba33d1e1
    lsr      r0, r0, #0x10            @ 0239A2B8 2008a0e1
    bic      r3, r3, #0x10            @ 0239A2BC 1030c3e3
    lsl      r0, r0, #0x1f            @ 0239A2C0 800fa0e1
    orr      r0, r3, r0, lsr #27      @ 0239A2C4 a00d83e1
    strh     r0, [r1, #0x3a]          @ 0239A2C8 ba03c1e1
    ldr      r0, [r2]                 @ 0239A2CC 000092e5
    ldr      r1, [pc, #0x24]          @ 0239A2D0 24109fe5 | HW: WiFi hardware
    add      r0, r0, #0x300           @ 0239A2D4 030c80e2
    ldrh     r3, [r0, #0x3a]          @ 0239A2D8 ba33d0e1
    mov      r0, #0                   @ 0239A2DC 0000a0e3
    lsl      r2, r3, #0x1c            @ 0239A2E0 032ea0e1
    lsl      r3, r3, #0x1a            @ 0239A2E4 033da0e1
    lsr      r2, r2, #0x1f            @ 0239A2E8 a22fa0e1
    eor      r2, r2, r3, lsr #31      @ 0239A2EC a32f22e0
    strh     r2, [r1]                 @ 0239A2F0 b020c1e1 | HW: WiFi hardware
    bx       lr                       @ 0239A2F4 1eff2fe1
    .word    0x0380FFF4          @ 0239A2F8
    .word    0x04808290          @ 0239A2FC | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239A300  [arm]  addr=0x0239A300 size=0x40  category=wifi_hw (inferred)
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239A300:
    .arm
    cmp      r0, #1                   @ 0239A300 010050e3
    movhi    r0, #5                   @ 0239A304 0500a083
    bxhi     lr                       @ 0239A308 1eff2f81
    ldr      r1, [pc, #0x28]          @ 0239A30C 28109fe5
    lsl      r0, r0, #0x10            @ 0239A310 0008a0e1
    ldr      r2, [r1]                 @ 0239A314 002091e5
    lsr      r1, r0, #0x10            @ 0239A318 2018a0e1
    add      r0, r2, #0x300           @ 0239A31C 030c82e2
    ldrh     r2, [r0, #0x3a]          @ 0239A320 ba23d0e1
    lsl      r1, r1, #0x1f            @ 0239A324 811fa0e1
    bic      r2, r2, #0x40            @ 0239A328 4020c2e3
    orr      r1, r2, r1, lsr #25      @ 0239A32C a11c82e1
    strh     r1, [r0, #0x3a]          @ 0239A330 ba13c0e1
    mov      r0, #0                   @ 0239A334 0000a0e3
    bx       lr                       @ 0239A338 1eff2fe1
    .word    0x0380FFF4          @ 0239A33C

@ ======================================================================
@ wifi_hw_0239A340  [arm]  addr=0x0239A340 size=0x50  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239A340:
    .arm
    cmp      r0, #1                   @ 0239A340 010050e3
    movhi    r0, #5                   @ 0239A344 0500a083
    bxhi     lr                       @ 0239A348 1eff2f81
    ldr      r2, [pc, #0x34]          @ 0239A34C 34209fe5
    lsl      r1, r0, #0x10            @ 0239A350 0018a0e1
    ldr      r3, [r2]                 @ 0239A354 003092e5
    lsr      r2, r1, #0x10            @ 0239A358 2128a0e1
    add      r1, r3, #0x300           @ 0239A35C 031c83e2
    ldrh     r3, [r1, #0x3a]          @ 0239A360 ba33d1e1
    lsl      r2, r2, #0x1f            @ 0239A364 822fa0e1
    bic      r3, r3, #0x80            @ 0239A368 8030c3e3
    orr      r2, r3, r2, lsr #24      @ 0239A36C 222c83e1
    strh     r2, [r1, #0x3a]          @ 0239A370 ba23c1e1
    ldreq    r1, [pc, #0x10]          @ 0239A374 10109f05 | HW: WiFi hardware
    ldrheq   r0, [r1]                 @ 0239A378 b000d101 | HW: WiFi hardware
    strheq   r0, [r1, #-2]            @ 0239A37C b2004101 | HW: WiFi hardware
    mov      r0, #0                   @ 0239A380 0000a0e3
    bx       lr                       @ 0239A384 1eff2fe1
    .word    0x0380FFF4          @ 0239A388
    .word    0x0480802A          @ 0239A38C | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239A390  [arm]  addr=0x0239A390 size=0x40  category=wifi_hw (inferred)
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
wifi_hw_0239A390:
    .arm
    cmp      r0, #1                   @ 0239A390 010050e3
    movhi    r0, #5                   @ 0239A394 0500a083
    bxhi     lr                       @ 0239A398 1eff2f81
    ldr      r1, [pc, #0x28]          @ 0239A39C 28109fe5
    lsl      r0, r0, #0x10            @ 0239A3A0 0008a0e1
    ldr      r2, [r1]                 @ 0239A3A4 002091e5
    lsr      r1, r0, #0x10            @ 0239A3A8 2018a0e1
    add      r0, r2, #0x300           @ 0239A3AC 030c82e2
    ldrh     r2, [r0, #0x3a]          @ 0239A3B0 ba23d0e1
    lsl      r1, r1, #0x1f            @ 0239A3B4 811fa0e1
    bic      r2, r2, #0x100           @ 0239A3B8 012cc2e3
    orr      r1, r2, r1, lsr #23      @ 0239A3BC a11b82e1
    strh     r1, [r0, #0x3a]          @ 0239A3C0 ba13c0e1
    mov      r0, #0                   @ 0239A3C4 0000a0e3
    bx       lr                       @ 0239A3C8 1eff2fe1
    .word    0x0380FFF4          @ 0239A3CC

@ ======================================================================
@ wifi_hw_0239A3D0  [arm]  addr=0x0239A3D0 size=0x68  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_0239AF1C
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_0239A3D0:
    .arm
    push     {r3, r4, r5, lr}         @ 0239A3D0 38402de9
    ldr      r1, [pc, #0x50]          @ 0239A3D4 50109fe5
    mov      r5, r0                   @ 0239A3D8 0050a0e1
    ldr      r0, [r1]                 @ 0239A3DC 000091e5
    mov      r1, r5                   @ 0239A3E0 0510a0e1
    add      r0, r0, #0x3a8           @ 0239A3E4 ea0f80e2
    bl       sub_0239AF1C             @ 0239A3E8 cb0200eb
    ldr      r4, [pc, #0x3c]          @ 0239A3EC 3c409fe5 | HW: WiFi hardware
    mov      r1, r5                   @ 0239A3F0 0510a0e1
    mov      r0, r4                   @ 0239A3F4 0400a0e1 | HW: WiFi hardware
    bl       sub_0239AF1C             @ 0239A3F8 c70200eb
    ldrh     r0, [r5]                 @ 0239A3FC b000d5e1
    tst      r0, #1                   @ 0239A400 010010e3
    ldrhne   r1, [r4, #0xb0]          @ 0239A404 b01bd411 | HW: WiFi hardware
    ldrne    r0, [pc, #0x24]          @ 0239A408 24009f15
    andne    r0, r1, r0               @ 0239A40C 00000110
    strhne   r0, [r4, #0xb0]          @ 0239A410 b00bc411 | HW: WiFi hardware
    ldrheq   r0, [r4, #0xb0]          @ 0239A414 b00bd401 | HW: WiFi hardware
    orreq    r0, r0, #0x400           @ 0239A418 010b8003
    strheq   r0, [r4, #0xb0]          @ 0239A41C b00bc401 | HW: WiFi hardware
    mov      r0, #0                   @ 0239A420 0000a0e3
    pop      {r3, r4, r5, lr}         @ 0239A424 3840bde8
    bx       lr                       @ 0239A428 1eff2fe1
    .word    0x0380FFF4          @ 0239A42C
    .word    0x04808020          @ 0239A430 | HW: WiFi hardware
    .word    0x0000FBFF          @ 0239A434

@ ======================================================================
@ sub_0239A438  [arm]  addr=0x0239A438 size=0x6C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0239A438:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0239A438 f0472de9
    ldr      r2, [pc, #0x100]         @ 0239A43C 00219fe5
    mov      r8, r0                   @ 0239A440 0080a0e1
    ldr      r2, [r2]                 @ 0239A444 002092e5
    mov      sb, #0                   @ 0239A448 0090a0e3
    cmp      r8, #0x20                @ 0239A44C 200058e3
    mov      r7, r1                   @ 0239A450 0170a0e1
    add      r4, r2, #0x344           @ 0239A454 d14f82e2
    mov      r6, sb                   @ 0239A458 0960a0e1
    movhi    r0, #5                   @ 0239A45C 0500a083
    bhi      loc_0239A53C             @ 0239A460 3500008a
    ldrh     r0, [r4, #8]             @ 0239A464 b800d4e1
    cmp      r0, #0x40                @ 0239A468 400050e3
    addeq    r0, r2, #0x300           @ 0239A46C 030c8202
    ldrheq   r0, [r0, #0x2e]          @ 0239A470 be02d001
    cmpeq    r0, #1                   @ 0239A474 01005003
    bne      loc_0239A498             @ 0239A478 0600001a
    ldrh     r0, [r4, #0x1e]          @ 0239A47C be01d4e1
    cmp      r0, r8                   @ 0239A480 080050e1
    movne    r0, #6                   @ 0239A484 0600a013
    bne      loc_0239A53C             @ 0239A488 2b00001a
    ldrh     r0, [r4, #0x92]          @ 0239A48C b209d4e1
    cmp      r0, #0                   @ 0239A490 000050e3
    movne    r6, #1                   @ 0239A494 0160a013
loc_0239A498:
    mov      r5, #0                   @ 0239A498 0050a0e3
    add      sl, r4, #0x20            @ 0239A49C 20a084e2
    b        loc_0239A4C0             @ 0239A4A0 060000ea

@ ======================================================================
@ sub_0239A4A4  [arm]  addr=0x0239A4A4 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_0239A4A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239A4A4:
    .arm
    mov      r0, r7                   @ 0239A4A4 0700a0e1
    bl       wifi_ram_read8           @ 0239A4A8 a70500eb
    mov      r1, r0                   @ 0239A4AC 0010a0e1
    add      r0, sl, r5               @ 0239A4B0 05008ae0
    bl       wifi_ram_write8          @ 0239A4B4 990500eb
    add      r7, r7, #1               @ 0239A4B8 017087e2
    add      r5, r5, #1               @ 0239A4BC 015085e2
loc_0239A4C0:
    cmp      r5, r8                   @ 0239A4C0 080055e1
    blo      sub_0239A4A4             @ 0239A4C4 f6ffff3a
    add      r7, r4, #0x20            @ 0239A4C8 207084e2
    b        loc_0239A4E0             @ 0239A4CC 030000ea

@ ======================================================================
@ sub_0239A4D0  [arm]  addr=0x0239A4D0 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_write8, sub_0239A4D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239A4D0:
    .arm
    mov      r1, sb                   @ 0239A4D0 0910a0e1
    add      r0, r7, r5               @ 0239A4D4 050087e0
    bl       wifi_ram_write8          @ 0239A4D8 900500eb
    add      r5, r5, #1               @ 0239A4DC 015085e2
loc_0239A4E0:
    cmp      r5, #0x20                @ 0239A4E0 200055e3
    blo      sub_0239A4D0             @ 0239A4E4 f9ffff3a
    strh     r8, [r4, #0x1e]          @ 0239A4E8 be81c4e1
    cmp      r6, #0                   @ 0239A4EC 000056e3
    beq      loc_0239A538             @ 0239A4F0 1000000a
    ldr      r1, [pc, #0x48]          @ 0239A4F4 48109fe5
    ldrh     r0, [r4, #0x92]          @ 0239A4F8 b209d4e1
    ldr      r1, [r1]                 @ 0239A4FC 001091e5
    mov      r5, #0                   @ 0239A500 0050a0e3
    ldr      r1, [r1, #0x4ac]         @ 0239A504 ac1491e5
    add      r4, r4, #0x20            @ 0239A508 204084e2
    add      r1, r1, #0x26            @ 0239A50C 261081e2
    add      r6, r1, r0               @ 0239A510 006081e0
    b        loc_0239A530             @ 0239A514 050000ea

@ ======================================================================
@ sub_0239A518  [arm]  addr=0x0239A518 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_0239A518
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239A518:
    .arm
    add      r0, r4, r5               @ 0239A518 050084e0
    bl       wifi_ram_read8           @ 0239A51C 8a0500eb
    mov      r1, r0                   @ 0239A520 0010a0e1
    add      r0, r6, r5               @ 0239A524 050086e0
    bl       wifi_ram_write8          @ 0239A528 7c0500eb
    add      r5, r5, #1               @ 0239A52C 015085e2
loc_0239A530:
    cmp      r5, r8                   @ 0239A530 080055e1
    blo      sub_0239A518             @ 0239A534 f7ffff3a
loc_0239A538:
    mov      r0, #0                   @ 0239A538 0000a0e3
loc_0239A53C:
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 0239A53C f047bde8
    bx       lr                       @ 0239A540 1eff2fe1
    .word    0x0380FFF4          @ 0239A544

@ ======================================================================
@ wifi_hw_0239A548  [arm]  addr=0x0239A548 size=0x14  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0239A55C, wifi_hw_0239A564
@   - Called from 5 known site(s)
@ ======================================================================
wifi_hw_0239A548:
    .arm
    push     {r3, lr}                 @ 0239A548 08402de9
    cmp      r0, #0xa                 @ 0239A54C 0a0050e3
    blo      thunk_0239A55C           @ 0239A550 0100003a
    cmp      r0, #0x3e8               @ 0239A554 fa0f50e3
    bls      wifi_hw_0239A564         @ 0239A558 0100009a

@ ======================================================================
@ thunk_0239A55C  [arm]  addr=0x0239A55C size=0x8  category=wifi_hw (inferred)
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239A55C:
    .arm
    mov      r0, #5                   @ 0239A55C 0500a0e3
    b        loc_0239A590             @ 0239A560 0a0000ea

@ ======================================================================
@ wifi_hw_0239A564  [arm]  addr=0x0239A564 size=0x3C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: wifi_hw_0239AC70
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239A564:
    .arm
    ldr      r3, [pc, #0x2c]          @ 0239A564 2c309fe5
    ldr      r2, [pc, #0x2c]          @ 0239A568 2c209fe5 | HW: WiFi hardware
    ldr      r1, [r3]                 @ 0239A56C 001093e5
    add      r1, r1, #0x300           @ 0239A570 031c81e2
    strh     r0, [r1, #0xb2]          @ 0239A574 b20bc1e1
    strh     r0, [r2]                 @ 0239A578 b000c2e1 | HW: WiFi hardware
    ldr      r0, [r3]                 @ 0239A57C 000093e5
    add      r0, r0, #0x300           @ 0239A580 030c80e2
    ldrh     r0, [r0, #0x38]          @ 0239A584 b803d0e1
    bl       wifi_hw_0239AC70         @ 0239A588 b80100eb
    mov      r0, #0                   @ 0239A58C 0000a0e3
loc_0239A590:
    pop      {r3, lr}                 @ 0239A590 0840bde8
    bx       lr                       @ 0239A594 1eff2fe1
    .word    0x0380FFF4          @ 0239A598
    .word    0x0480808C          @ 0239A59C | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_0239A5A0  [arm]  addr=0x0239A5A0 size=0x10  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0239A5B0, wifi_hw_0239A5B8
@   - Called from 3 known site(s)
@ ======================================================================
wifi_hw_0239A5A0:
    .arm
    cmp      r0, #1                   @ 0239A5A0 010050e3
    blo      thunk_0239A5B0           @ 0239A5A4 0100003a
    cmp      r0, #0xff                @ 0239A5A8 ff0050e3
    bls      wifi_hw_0239A5B8         @ 0239A5AC 0100009a

@ ======================================================================
@ thunk_0239A5B0  [arm]  addr=0x0239A5B0 size=0x8  category=wifi_hw (inferred)
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239A5B0:
    .arm
    mov      r0, #5                   @ 0239A5B0 0500a0e3
    bx       lr                       @ 0239A5B4 1eff2fe1

@ ======================================================================
@ wifi_hw_0239A5B8  [arm]  addr=0x0239A5B8 size=0x2C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_0239A5B8:
    .arm
    ldr      r1, [pc, #0x1c]          @ 0239A5B8 1c109fe5
    ldr      r2, [pc, #0x1c]          @ 0239A5BC 1c209fe5 | HW: WiFi hardware
    ldr      r1, [r1]                 @ 0239A5C0 001091e5
    add      r1, r1, #0x300           @ 0239A5C4 031c81e2
    strh     r0, [r1, #0xb8]          @ 0239A5C8 b80bc1e1
    strh     r0, [r2]                 @ 0239A5CC b000c2e1 | HW: WiFi hardware
    mov      r0, #0                   @ 0239A5D0 0000a0e3
    strh     r0, [r2, #-6]            @ 0239A5D4 b60042e1 | HW: WiFi hardware
    bx       lr                       @ 0239A5D8 1eff2fe1
    .word    0x0380FFF4          @ 0239A5DC
    .word    0x0480808E          @ 0239A5E0 | HW: WiFi hardware

@ ======================================================================
@ sub_0239A5E4  [arm]  addr=0x0239A5E4 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0239A5F4, sub_0239A5FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239A5E4:
    .arm
    cmp      r0, #1                   @ 0239A5E4 010050e3
    blo      thunk_0239A5F4           @ 0239A5E8 0100003a
    cmp      r0, #0xff                @ 0239A5EC ff0050e3
    bls      sub_0239A5FC             @ 0239A5F0 0100009a

@ ======================================================================
@ thunk_0239A5F4  [arm]  addr=0x0239A5F4 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0239A5F4:
    .arm
    mov      r0, #5                   @ 0239A5F4 0500a0e3
    bx       lr                       @ 0239A5F8 1eff2fe1

@ ======================================================================
@ sub_0239A5FC  [arm]  addr=0x0239A5FC size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239A5FC:
    .arm
    ldr      r1, [pc, #0x10]          @ 0239A5FC 10109fe5
    ldr      r1, [r1]                 @ 0239A600 001091e5
    add      r1, r1, #0x300           @ 0239A604 031c81e2
    strh     r0, [r1, #0xb4]          @ 0239A608 b40bc1e1
    mov      r0, #0                   @ 0239A60C 0000a0e3
    bx       lr                       @ 0239A610 1eff2fe1
    .word    0x0380FFF4          @ 0239A614

