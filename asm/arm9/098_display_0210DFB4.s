@ FILE 098_display_0210DFB4.s  addr=0x0210DFB4-0x0210F4B4  category=display
@ Mostly: Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ display_0210DFB4  [arm]  addr=0x0210DFB4 size=0x364  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Contains a loop
@   - Calls: task_get_current, sub_0210F2EC, sub_02079920, sub_0208C1D4, sub_02087A8C, sub_0208AEC0, sub_0208C2DC, sub_0208AF4C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_0210DFB4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0210DFB4 f8432de9
    sub      sp, sp, #0x98            @ 0210DFB8 98d04de2
    mov      r7, #1                   @ 0210DFBC 0170a0e3
    mov      r6, #0                   @ 0210DFC0 0060a0e3
    bl       task_get_current         @ 0210DFC4 5dacfdeb
    mov      r4, r0                   @ 0210DFC8 0040a0e1
    ldr      r1, [r4, #0x2c]          @ 0210DFCC 2c1094e5
    ldr      r5, [pc, #0x534]         @ 0210DFD0 34559fe5
    cmp      r1, r5                   @ 0210DFD4 050051e1
    bgt      loc_0210E02C             @ 0210DFD8 130000ca
    bge      loc_0210E214             @ 0210DFDC 8c0000aa
    sub      r0, r5, #0x7d0           @ 0210DFE0 7d0e45e2
    cmp      r1, r0                   @ 0210DFE4 000051e1
    bgt      loc_0210E00C             @ 0210DFE8 070000ca
    bge      loc_0210E100             @ 0210DFEC 430000aa
    cmp      r1, #0                   @ 0210DFF0 000051e3
    bgt      loc_0210E000             @ 0210DFF4 010000ca
    beq      loc_0210E088             @ 0210DFF8 2200000a
    b        loc_0210E484             @ 0210DFFC 200100ea
loc_0210E000:
    cmp      r1, #0x3e8               @ 0210E000 fa0f51e3
    beq      loc_0210E0E8             @ 0210E004 3700000a
    b        loc_0210E484             @ 0210E008 1d0100ea
loc_0210E00C:
    cmp      r1, #0x7d0               @ 0210E00C 7d0e51e3
    bgt      loc_0210E01C             @ 0210E010 010000ca
    beq      loc_0210E120             @ 0210E014 4100000a
    b        loc_0210E484             @ 0210E018 190100ea
loc_0210E01C:
    sub      r0, r5, #0x64            @ 0210E01C 640045e2
    cmp      r1, r0                   @ 0210E020 000051e1
    beq      loc_0210E144             @ 0210E024 4600000a
    b        loc_0210E484             @ 0210E028 150100ea
loc_0210E02C:
    cmp      r1, #0xfa0               @ 0210E02C fa0e51e3
    bgt      loc_0210E058             @ 0210E030 080000ca
    bge      loc_0210E368             @ 0210E034 cb0000aa
    add      r0, r5, #0x32            @ 0210E038 320085e2
    cmp      r1, r0                   @ 0210E03C 000051e1
    bgt      loc_0210E04C             @ 0210E040 010000ca
    beq      loc_0210E2AC             @ 0210E044 9800000a
    b        loc_0210E484             @ 0210E048 0d0100ea
loc_0210E04C:
    cmp      r1, #0xc80               @ 0210E04C 320d51e3
    beq      loc_0210E350             @ 0210E050 be00000a
    b        loc_0210E484             @ 0210E054 0a0100ea
loc_0210E058:
    ldr      r5, [pc, #0x4b0]         @ 0210E058 b0549fe5
    cmp      r1, r5                   @ 0210E05C 050051e1
    bgt      loc_0210E078             @ 0210E060 040000ca
    bge      loc_0210E434             @ 0210E064 f20000aa
    sub      r0, r5, #0x384           @ 0210E068 e10f45e2
    cmp      r1, r0                   @ 0210E06C 000051e1
    beq      loc_0210E424             @ 0210E070 eb00000a
    b        loc_0210E484             @ 0210E074 020100ea
loc_0210E078:
    add      r0, r5, #0xa             @ 0210E078 0a0085e2
    cmp      r1, r0                   @ 0210E07C 000051e1
    beq      loc_0210E450             @ 0210E080 f200000a
    b        loc_0210E484             @ 0210E084 fe0000ea
loc_0210E088:
    mov      r0, #2                   @ 0210E088 0200a0e3
    str      r0, [sp, #0x30]          @ 0210E08C 30008de5
    str      r7, [sp, #0x2c]          @ 0210E090 2c708de5
    ldr      r1, [r4, #0x3c]          @ 0210E094 3c1094e5
    add      r0, sp, #0x34            @ 0210E098 34008de2
    ldm      r1, {r2, r3}             @ 0210E09C 0c0091e8
    stm      r0, {r2, r3}             @ 0210E0A0 0c0080e8
    ldr      r1, [r4, #0x78]          @ 0210E0A4 781094e5
    add      r0, sp, #0x3c            @ 0210E0A8 3c008de2
    ldm      r1, {r2, r3}             @ 0210E0AC 0c0091e8
    stm      r0, {r2, r3}             @ 0210E0B0 0c0080e8
    add      r0, sp, #0x2c            @ 0210E0B4 2c008de2
    strb     r6, [sp, #0x44]          @ 0210E0B8 4460cde5
    strb     r7, [sp, #0x45]          @ 0210E0BC 4570cde5
    strb     r6, [sp, #0x46]          @ 0210E0C0 4660cde5
    strb     r6, [sp, #0x47]          @ 0210E0C4 4760cde5
    strb     r6, [sp, #0x48]          @ 0210E0C8 4860cde5
    strh     r7, [sp, #0x4a]          @ 0210E0CC ba74cde1
    bl       sub_0210F2EC             @ 0210E0D0 850400eb
    mov      r0, #0x3c                @ 0210E0D4 3c00a0e3
    str      r0, [r4, #0x30]          @ 0210E0D8 300084e5
    mov      r0, #0x3e8               @ 0210E0DC fa0fa0e3
loc_0210E0E0:
    str      r0, [r4, #0x2c]          @ 0210E0E0 2c0084e5
    b        loc_0210E484             @ 0210E0E4 e60000ea
loc_0210E0E8:
    mov      r0, #3                   @ 0210E0E8 0300a0e3
    bl       sub_02079920             @ 0210E0EC 0baefdeb
    cmp      r0, #0                   @ 0210E0F0 000050e3
    bne      loc_0210E484             @ 0210E0F4 e200001a
    sub      r0, r5, #0x7d0           @ 0210E0F8 7d0e45e2
    str      r0, [r4, #0x2c]          @ 0210E0FC 2c0084e5
loc_0210E100:
    ldr      r0, [r4, #0x30]          @ 0210E100 300094e5
    subs     r0, r0, #1               @ 0210E104 010050e2
    str      r0, [r4, #0x30]          @ 0210E108 300084e5
    bpl      loc_0210E484             @ 0210E10C dc00005a
    mov      r0, #0xf8                @ 0210E110 f800a0e3
    bl       sub_0208C1D4             @ 0210E114 2ef8fdeb
    mov      r0, #0x7d0               @ 0210E118 7d0ea0e3
    b        loc_0210E0E0             @ 0210E11C efffffea
loc_0210E120:
    ldr      r0, [r4, #0x38]          @ 0210E120 380094e5
    add      r0, r0, #0x800           @ 0210E124 020b80e2
    str      r0, [r4, #0x38]          @ 0210E128 380084e5
    cmp      r0, #0x64000             @ 0210E12C 190950e3
    movge    r0, #0x64000             @ 0210E130 1909a0a3
    strge    r0, [r4, #0x38]          @ 0210E134 380084a5
    subge    r0, r5, #0x64            @ 0210E138 640045a2
    strge    r0, [r4, #0x2c]          @ 0210E13C 2c0084a5
    b        loc_0210E484             @ 0210E140 cf0000ea
loc_0210E144:
    ldr      r1, [pc, #0x3c8]         @ 0210E144 c8139fe5 | ptr 0x0214583C
    ldr      r0, [pc, #0x3c8]         @ 0210E148 c8039fe5 | ptr 0x02145834
    ldrh     r3, [r1]                 @ 0210E14C b030d1e1
    ldrh     r2, [r1, #2]             @ 0210E150 b220d1e1
    mov      r6, #2                   @ 0210E154 0260a0e3
    strh     r3, [sp, #0x24]          @ 0210E158 b432cde1
    strh     r2, [sp, #0x26]          @ 0210E15C b622cde1
    ldrh     r3, [r1, #4]             @ 0210E160 b430d1e1
    ldrh     r1, [r1, #6]             @ 0210E164 b610d1e1
    ldrh     r2, [r0]                 @ 0210E168 b020d0e1
    add      r8, sp, #0x20            @ 0210E16C 20808de2
    strh     r3, [sp, #0x28]          @ 0210E170 b832cde1
    strh     r1, [sp, #0x2a]          @ 0210E174 ba12cde1
    ldrh     r0, [r0, #2]             @ 0210E178 b200d0e1
    mov      r1, #0                   @ 0210E17C 0010a0e3
    add      r3, sp, #0x24            @ 0210E180 24308de2
    strh     r2, [sp, #0x20]          @ 0210E184 b022cde1
    strh     r0, [sp, #0x22]          @ 0210E188 b202cde1
    str      r1, [sp]                 @ 0210E18C 00108de5
    stmib    sp, {r1, r3}             @ 0210E190 0a008de9
    mov      r0, r7                   @ 0210E194 0700a0e1
    mov      r2, r6                   @ 0210E198 0620a0e1
    mov      r3, #0x33                @ 0210E19C 3330a0e3
    str      r8, [sp, #0xc]           @ 0210E1A0 0c808de5
    bl       sub_02087A8C             @ 0210E1A4 38e6fdeb
    ldr      sb, [pc, #0x36c]         @ 0210E1A8 6c939fe5
    rsb      r7, r7, #0x8000          @ 0210E1AC 027967e2
    str      sb, [sp]                 @ 0210E1B0 00908de5
    mov      r8, #0x1000              @ 0210E1B4 018aa0e3
    str      r8, [sp, #4]             @ 0210E1B8 04808de5
    mov      r3, r7                   @ 0210E1BC 0730a0e1
    str      r6, [sp, #8]             @ 0210E1C0 08608de5
    mov      r0, #0x84                @ 0210E1C4 8400a0e3
    mov      r1, #0x40                @ 0210E1C8 4010a0e3
    mov      r2, #0x30                @ 0210E1CC 3020a0e3
    bl       sub_0208AEC0             @ 0210E1D0 3af3fdeb
    str      r0, [r4, #0xb4]          @ 0210E1D4 b40084e5
    str      sb, [sp]                 @ 0210E1D8 00908de5
    str      r8, [sp, #4]             @ 0210E1DC 04808de5
    mov      r3, r7                   @ 0210E1E0 0730a0e1
    str      r6, [sp, #8]             @ 0210E1E4 08608de5
    mov      r0, #0x80                @ 0210E1E8 8000a0e3
    mov      r1, #0x100               @ 0210E1EC 011ca0e3
    mov      r2, #0x20                @ 0210E1F0 2020a0e3
    bl       sub_0208AEC0             @ 0210E1F4 31f3fdeb
    str      r0, [r4, #0xb8]          @ 0210E1F8 b80084e5
    mov      r0, #0xf8                @ 0210E1FC f800a0e3
    bl       sub_0208C2DC             @ 0210E200 35f8fdeb
    mov      r0, #6                   @ 0210E204 0600a0e3
    bl       sub_0208C1D4             @ 0210E208 f1f7fdeb
    str      r5, [r4, #0x2c]          @ 0210E20C 2c5084e5
    b        loc_0210E484             @ 0210E210 9b0000ea
loc_0210E214:
    ldr      r0, [r4, #0xb4]          @ 0210E214 b40094e5
    bl       sub_0208AF4C             @ 0210E218 4bf3fdeb
    cmp      r0, #0                   @ 0210E21C 000050e3
    bne      loc_0210E484             @ 0210E220 9700001a
    ldr      r0, [r4, #0xb8]          @ 0210E224 b80094e5
    bl       sub_0208AF4C             @ 0210E228 47f3fdeb
    cmp      r0, #0                   @ 0210E22C 000050e3
    bne      loc_0210E484             @ 0210E230 9300001a
    mov      r1, r6                   @ 0210E234 0610a0e1
    str      r1, [r4, #0xb4]          @ 0210E238 b41084e5
    ldr      r2, [pc, #0x2dc]         @ 0210E23C dc229fe5 | ptr 0x02145844
    str      r1, [r4, #0xb8]          @ 0210E240 b81084e5
    ldrh     r5, [r2]                 @ 0210E244 b050d2e1
    ldrh     r3, [r2, #2]             @ 0210E248 b230d2e1
    ldr      r0, [pc, #0x2d0]         @ 0210E24C d0029fe5 | ptr 0x02145838
    strh     r5, [sp, #0x18]          @ 0210E250 b851cde1
    strh     r3, [sp, #0x1a]          @ 0210E254 ba31cde1
    ldrh     r6, [r2, #4]             @ 0210E258 b460d2e1
    ldrh     r2, [r2, #6]             @ 0210E25C b620d2e1
    ldrh     r3, [r0]                 @ 0210E260 b030d0e1
    add      r7, sp, #0x18            @ 0210E264 18708de2
    strh     r6, [sp, #0x1c]          @ 0210E268 bc61cde1
    strh     r2, [sp, #0x1e]          @ 0210E26C be21cde1
    ldrh     r2, [r0, #2]             @ 0210E270 b220d0e1
    mov      r0, #4                   @ 0210E274 0400a0e3
    mov      r5, #2                   @ 0210E278 0250a0e3
    strh     r3, [sp, #0x14]          @ 0210E27C b431cde1
    strh     r2, [sp, #0x16]          @ 0210E280 b621cde1
    str      r1, [sp]                 @ 0210E284 00108de5
    stmib    sp, {r0, r7}             @ 0210E288 81008de9
    add      r6, sp, #0x14            @ 0210E28C 14608de2
    mov      r2, r5                   @ 0210E290 0520a0e1
    mov      r0, #1                   @ 0210E294 0100a0e3
    mov      r3, #0x33                @ 0210E298 3330a0e3
    str      r6, [sp, #0xc]           @ 0210E29C 0c608de5
    bl       sub_02087A8C             @ 0210E2A0 f9e5fdeb
    rsb      r0, r5, #0xc50           @ 0210E2A4 c50e65e2
    b        loc_0210E0E0             @ 0210E2A8 8cffffea
loc_0210E2AC:
    ldr      r5, [pc, #0x274]         @ 0210E2AC 74529fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, #0xff                @ 0210E2B0 ff00a0e3
    strh     r0, [r5]                 @ 0210E2B4 b000c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, #0xbf                @ 0210E2B8 bf00a0e3
    strh     r0, [r5, #4]             @ 0210E2BC b400c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r1, [r5, #8]             @ 0210E2C0 b810d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, r6                   @ 0210E2C4 0600a0e1
    mov      r2, r6                   @ 0210E2C8 0620a0e1
    bic      r1, r1, #0x3f            @ 0210E2CC 3f10c1e3
    orr      r1, r1, #0x1f            @ 0210E2D0 1f1081e3
    strh     r1, [r5, #8]             @ 0210E2D4 b810c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r3, [r5, #0xa]           @ 0210E2D8 ba30d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r1, r6                   @ 0210E2DC 0610a0e1
    bic      r3, r3, #0x3f            @ 0210E2E0 3f30c3e3
    orr      r7, r3, #0x1f            @ 0210E2E4 1f7083e3
    mov      r3, r6                   @ 0210E2E8 0630a0e1
    strh     r7, [r5, #0xa]           @ 0210E2EC ba70c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bl       sub_0207FB50             @ 0210E2F0 16c6fdeb
    ldr      r0, [r4, #0x1c]          @ 0210E2F4 1c0094e5
    mov      r5, #0x20                @ 0210E2F8 2050a0e3
    orr      r0, r0, #4               @ 0210E2FC 040080e3
    str      r0, [r4, #0x1c]          @ 0210E300 1c0084e5
    mov      r0, r6                   @ 0210E304 0600a0e1
    mov      r1, r6                   @ 0210E308 0610a0e1
    mov      r2, r6                   @ 0210E30C 0620a0e1
    mov      r3, r6                   @ 0210E310 0630a0e1
    str      r5, [sp]                 @ 0210E314 00508de5

@ ======================================================================
@ display_0210E318  [thumb]  addr=0x0210E318 size=0x22C  category=display (inferred)
@   - Uses multiply instructions
@   - Calls: mi_cpu_fill8, sub_020A513C, msg_get_string, msg_expand_escapes, sub_02098EC0, sub_0209AB68, sub_0210F38C, sub_0210F3B0 ...
@   - Called from 0 known site(s)
@ ======================================================================
display_0210E318:
    .thumb
    push     {r2, r5, lr}             @ 0210E318 24b5
    .hword   0xEBFD              @ 0210E31A
    .word    0xE58D5000          @ 0210E31C
    .word    0xE3A00018          @ 0210E320
    .word    0xE58D0004          @ 0210E324
    .word    0xE1A00006          @ 0210E328
    .word    0xE1A01006          @ 0210E32C
    .word    0xE1A02006          @ 0210E330
    .word    0xE1A03006          @ 0210E334
    .word    0xE58D6008          @ 0210E338
    .word    0xEBFDBC6C          @ 0210E33C
    .word    0xE3A0003C          @ 0210E340
    .word    0xE5840030          @ 0210E344
    .word    0xE3A00D32          @ 0210E348
    .word    0xEAFFFF63          @ 0210E34C
    .arm
loc_0210E350:
    ldr      r0, [r4, #0x30]          @ 0210E350 300094e5
    subs     r0, r0, #1               @ 0210E354 010050e2
    str      r0, [r4, #0x30]          @ 0210E358 300084e5
    movmi    r0, #0xfa0               @ 0210E35C fa0ea043
    strmi    r0, [r4, #0x2c]          @ 0210E360 2c008445
    b        loc_0210E484             @ 0210E364 460000ea
loc_0210E368:
    add      r7, sp, #0x10            @ 0210E368 10708de2
    str      r6, [r7]                 @ 0210E36C 006087e5
    ldr      r0, [r4, #0xbc]          @ 0210E370 bc0094e5
    mov      r1, r6                   @ 0210E374 0610a0e1
    mov      r2, #0x78                @ 0210E378 7820a0e3
    bl       mi_cpu_fill8             @ 0210E37C 01e7fbeb
    ldr      r1, [r4, #0x3c]          @ 0210E380 3c1094e5
    mov      r0, r6                   @ 0210E384 0600a0e1
    add      r1, r1, #0xe             @ 0210E388 0e1081e2
    bl       sub_020A513C             @ 0210E38C 6a5bfeeb
    ldr      r1, [r4, #0x78]          @ 0210E390 781094e5
    mov      r0, #1                   @ 0210E394 0100a0e3
    add      r1, r1, #0xe             @ 0210E398 0e1081e2
    bl       sub_020A513C             @ 0210E39C 665bfeeb
    ldr      r0, [r4, #0x20]          @ 0210E3A0 200094e5
    mov      r1, #0x42                @ 0210E3A4 4210a0e3
    bl       msg_get_string           @ 0210E3A8 2f5dfeeb
    mov      r5, #0x3c                @ 0210E3AC 3c50a0e3
    ldr      r1, [r4, #0xbc]          @ 0210E3B0 bc1094e5
    mov      r2, r5                   @ 0210E3B4 0520a0e1
    bl       msg_expand_escapes       @ 0210E3B8 6059feeb
    sub      r0, r5, #0x3d            @ 0210E3BC 3d0045e2
    str      r0, [sp, #0x54]          @ 0210E3C0 54008de5
    mov      r0, #8                   @ 0210E3C4 0800a0e3
    strb     r0, [sp, #0x58]          @ 0210E3C8 5800cde5
    mov      r0, #9                   @ 0210E3CC 0900a0e3
    strb     r0, [sp, #0x59]          @ 0210E3D0 5900cde5
    mov      r0, #0xa                 @ 0210E3D4 0a00a0e3
    strb     r0, [sp, #0x5a]          @ 0210E3D8 5a00cde5
    mov      r0, #0x10                @ 0210E3DC 1000a0e3
    orr      r0, r0, #0x200000        @ 0210E3E0 020680e3
    str      r0, [sp, #0x74]          @ 0210E3E4 74008de5
    str      r6, [sp, #0x4c]          @ 0210E3E8 4c608de5
    str      r6, [sp, #0x50]          @ 0210E3EC 50608de5
    str      r6, [sp, #0x5c]          @ 0210E3F0 5c608de5
    str      r6, [sp, #0x60]          @ 0210E3F4 60608de5
    str      r6, [sp, #0x70]          @ 0210E3F8 70608de5
    str      r6, [sp, #0x78]          @ 0210E3FC 78608de5
    strb     r6, [sp, #0x80]          @ 0210E400 8060cde5
    ldr      r3, [r4, #0xbc]          @ 0210E404 bc3094e5
    mov      r2, r7                   @ 0210E408 0720a0e1
    mov      r1, r6                   @ 0210E40C 0610a0e1
    add      r0, sp, #0x4c            @ 0210E410 4c008de2
    str      r3, [sp, #0x10]          @ 0210E414 10308de5
    bl       sub_02098EC0             @ 0210E418 a82afeeb
    rsb      r0, r5, #0x1040          @ 0210E41C 410d65e2
    b        loc_0210E0E0             @ 0210E420 2effffea
loc_0210E424:
    bl       sub_0209AB68             @ 0210E424 cf31feeb
    cmp      r0, #0                   @ 0210E428 000050e3
    strne    r5, [r4, #0x2c]          @ 0210E42C 2c508415
    b        loc_0210E484             @ 0210E430 130000ea
loc_0210E434:
    str      r7, [r4, #0x24]          @ 0210E434 247084e5
    ldr      r0, [r4, #0x1c]          @ 0210E438 1c0094e5
    tst      r0, #1                   @ 0210E43C 010010e3
    beq      loc_0210E484             @ 0210E440 0f00000a
    bl       sub_0210F38C             @ 0210E444 d00300eb
    add      r0, r5, #0xa             @ 0210E448 0a0085e2
    b        loc_0210E0E0             @ 0210E44C 23ffffea
loc_0210E450:
    bl       sub_0210F3B0             @ 0210E450 d60300eb
    cmp      r0, #0                   @ 0210E454 000050e3
    beq      loc_0210E484             @ 0210E458 0900000a
    ldr      r0, [r4, #0x3c]          @ 0210E45C 3c0094e5
    ldr      r1, [r4, #0x78]          @ 0210E460 781094e5
    bl       thunk_020AE190           @ 0210E464 497ffeeb
    ldr      r1, [r4, #0x78]          @ 0210E468 781094e5
    ldm      r1, {r0, r1}             @ 0210E46C 030091e8
    bl       sub_020AE11C             @ 0210E470 297ffeeb
    mov      r0, r4                   @ 0210E474 0400a0e1
    bl       display_0210E708         @ 0210E478 a20000eb
    mov      r0, r4                   @ 0210E47C 0400a0e1
    bl       sub_02079118             @ 0210E480 24abfdeb
loc_0210E484:
    ldr      r0, [r4, #0x1c]          @ 0210E484 1c0094e5
    mov      r5, #0                   @ 0210E488 0050a0e3
    tst      r0, #4                   @ 0210E48C 040010e3
    addne    sp, sp, #0x98            @ 0210E490 98d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0210E494 f883bd18
    ldr      r0, [r4, #0x38]          @ 0210E498 380094e5
    asr      r4, r0, #0xc             @ 0210E49C 4046a0e1
    cmp      r4, #0x64                @ 0210E4A0 640054e3
    movgt    r4, #0x64                @ 0210E4A4 6440a0c3
    bgt      loc_0210E4B4             @ 0210E4A8 010000ca
    cmp      r4, #0                   @ 0210E4AC 000054e3
    movlt    r4, r5                   @ 0210E4B0 0540a0b1
loc_0210E4B4:
    mov      r0, #0xc0                @ 0210E4B4 c000a0e3
    mul      r2, r4, r0               @ 0210E4B8 940002e0
    ldr      r1, [pc, #0x68]          @ 0210E4BC 68109fe5
    mov      r3, r5                   @ 0210E4C0 0530a0e1
    smull    r0, r6, r1, r2           @ 0210E4C4 9102c6e0
    lsr      r0, r2, #0x1f            @ 0210E4C8 a20fa0e1
    add      r6, r0, r6, asr #5       @ 0210E4CC c66280e0
    mov      r0, r5                   @ 0210E4D0 0500a0e1
    mov      r1, r5                   @ 0210E4D4 0510a0e1
    rsb      r2, r6, #0xc0            @ 0210E4D8 c02066e2
    bl       sub_0207FB50             @ 0210E4DC 9bc5fdeb
    rsb      r2, r4, #0x64            @ 0210E4E0 642064e2
    cmp      r2, #0x64                @ 0210E4E4 640052e3
    movgt    r2, #0x64                @ 0210E4E8 6420a0c3
    bgt      loc_0210E4F8             @ 0210E4EC 010000ca
    cmp      r2, #0                   @ 0210E4F0 000052e3
    movlt    r2, r5                   @ 0210E4F4 0520a0b1
loc_0210E4F8:
    mov      r0, #0                   @ 0210E4F8 0000a0e3
    mov      r1, #0x10                @ 0210E4FC 1010a0e3
    bl       sub_0207FE74             @ 0210E500 5bc6fdeb
    add      sp, sp, #0x98            @ 0210E504 98d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0210E508 f883bde8
    .word    0x00000C1C          @ 0210E50C
    .word    0x00001388          @ 0210E510
    .word    0x0214583C          @ 0210E514
    .word    0x02145834          @ 0210E518
    .word    0x00002108          @ 0210E51C
    .word    0x02145844          @ 0210E520
    .word    0x02145838          @ 0210E524
    .word    0x04000040          @ 0210E528 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0x51EB851F          @ 0210E52C
    .word    0xE59F0008          @ 0210E530
    .word    0xE3A01000          @ 0210E534
    .word    0xE5801000          @ 0210E538
    .word    0xE12FFF1E          @ 0210E53C
    .word    0x0223BB7C          @ 0210E540

@ ======================================================================
@ display_0210E544  [arm]  addr=0x0210E544 size=0x1C4  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Calls: thunk_02088138, digimon_find_by_uid, obj_create, sub_02087A48, sub_0210E844, heap_alloc, alloc_count_inc
@   - Called from 1 known site(s)
@ ======================================================================
display_0210E544:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 0210E544 f8472de9
    sub      sp, sp, #0x3c            @ 0210E548 3cd04de2
    mov      r5, #0x33                @ 0210E54C 3350a0e3
    mov      r4, r0                   @ 0210E550 0040a0e1
    mov      sb, r1                   @ 0210E554 0190a0e1
    mov      r8, r2                   @ 0210E558 0280a0e1
    mov      r0, r5                   @ 0210E55C 0500a0e1
    ldr      r6, [sp, #0x60]          @ 0210E560 60609de5
    mov      r7, r3                   @ 0210E564 0370a0e1
    bl       thunk_02088138           @ 0210E568 f2e6fdeb
    mov      r0, sb                   @ 0210E56C 0900a0e1
    mov      r1, r8                   @ 0210E570 0810a0e1
    bl       digimon_find_by_uid      @ 0210E574 4c7efeeb
    str      r0, [r4, #0x3c]          @ 0210E578 3c0084e5
    mov      r1, r6                   @ 0210E57C 0610a0e1
    mov      r0, r7                   @ 0210E580 0700a0e1
    bl       digimon_find_by_uid      @ 0210E584 487efeeb
    mov      sb, #0                   @ 0210E588 0090a0e3
    str      r0, [r4, #0x78]          @ 0210E58C 780084e5
    mov      sl, #0x41                @ 0210E590 41a0a0e3
    mov      r6, #1                   @ 0210E594 0160a0e3
    str      sl, [sp, #0x18]          @ 0210E598 18a08de5
    str      sb, [sp, #0x1c]          @ 0210E59C 1c908de5
    str      sb, [sp, #0x20]          @ 0210E5A0 20908de5
    strb     r6, [sp, #0x31]          @ 0210E5A4 3160cde5
    add      r1, sp, #0x18            @ 0210E5A8 18108de2
    str      r1, [sp]                 @ 0210E5AC 00108de5
    mov      r0, #0x1c                @ 0210E5B0 1c00a0e3
    mov      r1, r6                   @ 0210E5B4 0610a0e1
    mov      r2, sb                   @ 0210E5B8 0920a0e1
    mov      r3, sb                   @ 0210E5BC 0930a0e1
    bl       obj_create               @ 0210E5C0 f9d8fdeb
    str      r0, [r4, #0x34]          @ 0210E5C4 340084e5
    mov      r0, #0x37                @ 0210E5C8 3700a0e3
    strh     r0, [sp, #0x12]          @ 0210E5CC b201cde1
    mov      r0, #0x1e                @ 0210E5D0 1e00a0e3
    strh     r0, [sp, #0x14]          @ 0210E5D4 b401cde1
    mov      r0, #0xa                 @ 0210E5D8 0a00a0e3
    mov      r8, #0x20                @ 0210E5DC 2080a0e3
    strh     r0, [sp, #0x16]          @ 0210E5E0 b601cde1
    mov      r0, #0xf                 @ 0210E5E4 0f00a0e3
    strh     r6, [sp, #0xc]           @ 0210E5E8 bc60cde1
    strh     r0, [sp, #0xe]           @ 0210E5EC be00cde1
    strh     r8, [sp, #0x10]          @ 0210E5F0 b081cde1
    str      sb, [sp]                 @ 0210E5F4 00908de5
    add      r7, sp, #0x10            @ 0210E5F8 10708de2
    add      r6, sp, #0xc             @ 0210E5FC 0c608de2
    str      r7, [sp, #4]             @ 0210E600 04708de5
    mov      r0, sb                   @ 0210E604 0900a0e1
    mov      r1, #2                   @ 0210E608 0210a0e3
    mov      r2, r5                   @ 0210E60C 0520a0e1
    mov      r3, sb                   @ 0210E610 0930a0e1
    str      r6, [sp, #8]             @ 0210E614 08608de5
    bl       sub_02087A48             @ 0210E618 0ae5fdeb
    mov      r0, #8                   @ 0210E61C 0800a0e3
    strh     r0, [sp, #0x10]          @ 0210E620 b001cde1
    mov      r0, #0x3b                @ 0210E624 3b00a0e3
    strh     r0, [sp, #0x12]          @ 0210E628 b201cde1
    mov      r0, #0x18                @ 0210E62C 1800a0e3
    strh     r0, [sp, #0x14]          @ 0210E630 b401cde1
    mov      r0, #3                   @ 0210E634 0300a0e3
    mov      r2, r5                   @ 0210E638 0520a0e1
    strh     r0, [sp, #0x16]          @ 0210E63C b601cde1
    mov      r5, #4                   @ 0210E640 0450a0e3
    mov      r0, #0x13                @ 0210E644 1300a0e3
    strh     r0, [sp, #0xe]           @ 0210E648 be00cde1
    strh     r5, [sp, #0xc]           @ 0210E64C bc50cde1
    stm      sp, {r5, r7}             @ 0210E650 a0008de8
    mov      r0, sb                   @ 0210E654 0900a0e1
    mov      r1, sb                   @ 0210E658 0910a0e1
    mov      r3, sb                   @ 0210E65C 0930a0e1
    str      r6, [sp, #8]             @ 0210E660 08608de5
    bl       sub_02087A48             @ 0210E664 f7e4fdeb
    mov      r0, r4                   @ 0210E668 0400a0e1
    bl       sub_0210E844             @ 0210E66C 740000eb
    add      r2, r8, #0x20c0          @ 0210E670 832d88e2
    sub      r0, sl, #0xfc000001      @ 0210E674 7f034ae2
    strh     r2, [r0]                 @ 0210E678 b020c0e1
    ldr      r1, [pc, #0x78]          @ 0210E67C 78109fe5
    add      r0, sl, #0x4000003       @ 0210E680 c1038ae2 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    strh     r1, [r0]                 @ 0210E684 b010c0e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r7, [pc, #0x70]          @ 0210E688 70709fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r6, #0x4000000           @ 0210E68C 0163a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r1, [r7]                 @ 0210E690 b010d7e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x68]          @ 0210E694 68009fe5
    mov      r2, r5                   @ 0210E698 0520a0e1
    bic      r1, r1, #0x3f            @ 0210E69C 3f10c1e3
    orr      r1, r1, #5               @ 0210E6A0 051081e3
    strh     r1, [r7]                 @ 0210E6A4 b010c7e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r3, [r7, #2]             @ 0210E6A8 b230d7e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r1, #0x78                @ 0210E6AC 7810a0e3
    bic      r3, r3, #0x3f            @ 0210E6B0 3f30c3e3
    orr      r3, r3, #0x1e            @ 0210E6B4 1e3083e3
    strh     r3, [r7, #2]             @ 0210E6B8 b230c7e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r6]                 @ 0210E6BC 003096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r3, r3, #0xe000          @ 0210E6C0 0e3ac3e3
    orr      r3, r3, #0x2000          @ 0210E6C4 023a83e3
    str      r3, [r6]                 @ 0210E6C8 003086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    str      sb, [r4, #0xb4]          @ 0210E6CC b49084e5
    str      sb, [r4, #0xb8]          @ 0210E6D0 b89084e5
    ldr      r0, [r0]                 @ 0210E6D4 000090e5
    bl       heap_alloc               @ 0210E6D8 fb67fceb
    movs     r5, r0                   @ 0210E6DC 0050b0e1
    beq      loc_0210E6E8             @ 0210E6E0 0000000a
    bl       alloc_count_inc          @ 0210E6E4 8baefdeb
loc_0210E6E8:
    mov      r0, #0                   @ 0210E6E8 0000a0e3
    str      r5, [r4, #0xbc]          @ 0210E6EC bc5084e5
    str      r0, [r4, #0x38]          @ 0210E6F0 380084e5
    add      sp, sp, #0x3c            @ 0210E6F4 3cd08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0210E6F8 f887bde8
    .word    0x000098B0          @ 0210E6FC
    .word    0x04000048          @ 0210E700 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0x02173614          @ 0210E704

@ ======================================================================
@ display_0210E708  [arm]  addr=0x0210E708 size=0x13C  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Calls: obj_destroy, sub_0210EA08, sub_0207B7B0, gfx_draw_clipped, alloc_count_dec, heap_free, thunk_02088148, sub_0207FB50
@   - Called from 1 known site(s)
@ ======================================================================
display_0210E708:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 0210E708 f8412de9
    sub      sp, sp, #0xc             @ 0210E70C 0cd04de2
    mov      r8, r0                   @ 0210E710 0080a0e1
    ldr      r0, [r8, #0x34]          @ 0210E714 340098e5
    mvn      r4, #0                   @ 0210E718 0040e0e3
    cmp      r0, r4                   @ 0210E71C 040050e1
    beq      loc_0210E72C             @ 0210E720 0100000a
    bl       obj_destroy              @ 0210E724 9ed9fdeb
    str      r4, [r8, #0x34]          @ 0210E728 344088e5
loc_0210E72C:
    mov      r0, r8                   @ 0210E72C 0800a0e1
    bl       sub_0210EA08             @ 0210E730 b40000eb
    mov      r6, #0                   @ 0210E734 0060a0e3
    mov      r7, #0x20                @ 0210E738 2070a0e3
    mov      r0, r6                   @ 0210E73C 0600a0e1
    mov      r1, r6                   @ 0210E740 0610a0e1
    mov      r2, r6                   @ 0210E744 0620a0e1
    mov      r3, r6                   @ 0210E748 0630a0e1
    str      r7, [sp]                 @ 0210E74C 00708de5
    bl       sub_0207B7B0             @ 0210E750 16b4fdeb
    str      r7, [sp]                 @ 0210E754 00708de5
    mov      r5, #0x18                @ 0210E758 1850a0e3
    mov      r0, r6                   @ 0210E75C 0600a0e1
    mov      r1, r6                   @ 0210E760 0610a0e1
    stmib    sp, {r5, r6}             @ 0210E764 60008de9
    mov      r2, r6                   @ 0210E768 0620a0e1
    mov      r3, r6                   @ 0210E76C 0630a0e1
    bl       gfx_draw_clipped         @ 0210E770 5fbbfdeb
    mov      r4, #1                   @ 0210E774 0140a0e3
    str      r7, [sp]                 @ 0210E778 00708de5
    mov      r0, r6                   @ 0210E77C 0600a0e1
    mov      r1, r4                   @ 0210E780 0410a0e1
    mov      r2, r6                   @ 0210E784 0620a0e1
    mov      r3, r6                   @ 0210E788 0630a0e1
    bl       sub_0207B7B0             @ 0210E78C 07b4fdeb
    str      r7, [sp]                 @ 0210E790 00708de5
    mov      r1, r4                   @ 0210E794 0410a0e1
    stmib    sp, {r5, r6}             @ 0210E798 60008de9
    mov      r0, r6                   @ 0210E79C 0600a0e1
    mov      r2, r6                   @ 0210E7A0 0620a0e1
    mov      r3, r6                   @ 0210E7A4 0630a0e1
    bl       gfx_draw_clipped         @ 0210E7A8 51bbfdeb
    mov      r4, #2                   @ 0210E7AC 0240a0e3
    str      r7, [sp]                 @ 0210E7B0 00708de5
    mov      r0, r6                   @ 0210E7B4 0600a0e1
    mov      r1, r4                   @ 0210E7B8 0410a0e1
    mov      r2, r6                   @ 0210E7BC 0620a0e1
    mov      r3, r6                   @ 0210E7C0 0630a0e1
    bl       sub_0207B7B0             @ 0210E7C4 f9b3fdeb
    str      r7, [sp]                 @ 0210E7C8 00708de5
    stmib    sp, {r5, r6}             @ 0210E7CC 60008de9
    mov      r1, r4                   @ 0210E7D0 0410a0e1
    mov      r0, r6                   @ 0210E7D4 0600a0e1
    mov      r2, r6                   @ 0210E7D8 0620a0e1
    mov      r3, r6                   @ 0210E7DC 0630a0e1
    bl       gfx_draw_clipped         @ 0210E7E0 43bbfdeb
    ldr      r4, [r8, #0xbc]          @ 0210E7E4 bc4098e5
    cmp      r4, #0                   @ 0210E7E8 000054e3
    beq      loc_0210E7F4             @ 0210E7EC 0000000a
    bl       alloc_count_dec          @ 0210E7F0 4eaefdeb
loc_0210E7F4:
    ldr      r0, [pc, #0x44]          @ 0210E7F4 44009fe5
    mov      r1, r4                   @ 0210E7F8 0410a0e1
    ldr      r0, [r0]                 @ 0210E7FC 000090e5
    bl       heap_free                @ 0210E800 bd67fceb
    mov      r0, #0x33                @ 0210E804 3300a0e3
    bl       thunk_02088148           @ 0210E808 4ee6fdeb
    mov      r4, #0                   @ 0210E80C 0040a0e3
    mov      r5, #0x4000000           @ 0210E810 0153a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r5]                 @ 0210E814 001095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, r4                   @ 0210E818 0400a0e1
    bic      r3, r1, #0xe000          @ 0210E81C 0e3ac1e3
    mov      r1, r4                   @ 0210E820 0410a0e1
    mov      r2, r4                   @ 0210E824 0420a0e1
    str      r3, [r5]                 @ 0210E828 003085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r3, r4                   @ 0210E82C 0430a0e1
    bl       sub_0207FB50             @ 0210E830 c6c4fdeb
    strh     r4, [r5, #0x50]          @ 0210E834 b045c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      sp, sp, #0xc             @ 0210E838 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0210E83C f881bde8
    .word    0x02173614          @ 0210E840

@ ======================================================================
@ sub_0210E844  [arm]  addr=0x0210E844 size=0x1C4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020ECC44, msg_get_string, sub_020ECEE0, sub_020F8B30, sub_020F8FB8, sub_020F9244, species_get_info, obj_create ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210E844:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 0210E844 f8472de9
    sub      sp, sp, #0x44            @ 0210E848 44d04de2
    mov      r6, #0                   @ 0210E84C 0060a0e3
    mov      r1, #4                   @ 0210E850 0410a0e3
    stm      sp, {r1, r6}             @ 0210E854 42008de8
    mov      r5, #1                   @ 0210E858 0150a0e3
    mov      r7, r0                   @ 0210E85C 0070a0e1
    mov      r0, r6                   @ 0210E860 0600a0e1
    mov      r1, r5                   @ 0210E864 0510a0e1
    mov      r2, r6                   @ 0210E868 0620a0e1
    mov      r3, r6                   @ 0210E86C 0630a0e1
    str      r5, [sp, #8]             @ 0210E870 08508de5
    bl       sub_020ECC44             @ 0210E874 f278ffeb
    str      r0, [r7, #0x40]          @ 0210E878 400087e5
    ldrh     r2, [r0, #0x64]          @ 0210E87C b426d0e1
    mov      r1, #0xa                 @ 0210E880 0a10a0e3
    mov      r0, r6                   @ 0210E884 0600a0e1
    stm      sp, {r1, r6}             @ 0210E888 42008de8
    add      r2, r2, #0               @ 0210E88C 002082e2
    lsl      r8, r2, #0x10            @ 0210E890 0288a0e1
    lsr      r2, r8, #0x10            @ 0210E894 2828a0e1
    mov      r1, r5                   @ 0210E898 0510a0e1
    mov      r3, r6                   @ 0210E89C 0630a0e1
    str      r5, [sp, #8]             @ 0210E8A0 08508de5
    bl       sub_020ECC44             @ 0210E8A4 e678ffeb
    str      r0, [r7, #0x7c]          @ 0210E8A8 7c0087e5
    ldr      r0, [r7, #0x20]          @ 0210E8AC 200097e5
    mov      r1, #0x48                @ 0210E8B0 4810a0e3
    bl       msg_get_string           @ 0210E8B4 ec5bfeeb
    mov      r1, r0                   @ 0210E8B8 0010a0e1
    ldr      r0, [r7, #0x40]          @ 0210E8BC 400097e5
    bl       sub_020ECEE0             @ 0210E8C0 8679ffeb
    ldr      r0, [r7, #0x20]          @ 0210E8C4 200097e5
    mov      r1, #0x49                @ 0210E8C8 4910a0e3
    bl       msg_get_string           @ 0210E8CC e65bfeeb
    mov      r1, r0                   @ 0210E8D0 0010a0e1
    ldr      r0, [r7, #0x7c]          @ 0210E8D4 7c0097e5
    bl       sub_020ECEE0             @ 0210E8D8 8079ffeb
    ldr      r1, [r7, #0x7c]          @ 0210E8DC 7c1097e5
    mov      r0, #0xc                 @ 0210E8E0 0c00a0e3
    ldrh     r1, [r1, #0x64]          @ 0210E8E4 b416d1e1
    mov      r4, #0x58                @ 0210E8E8 5840a0e3
    mov      sl, #0x28                @ 0210E8EC 28a0a0e3
    add      r1, r1, r8, lsr #16      @ 0210E8F0 281881e0
    strh     r1, [r7, #0x28]          @ 0210E8F4 b812c7e1
    add      sb, sp, #0x30            @ 0210E8F8 30908de2
    strb     r0, [sp, #0x40]          @ 0210E8FC 4000cde5
    str      r6, [sp, #0x30]          @ 0210E900 30608de5
    str      r5, [sp, #0x34]          @ 0210E904 34508de5
    strb     r5, [sp, #0x41]          @ 0210E908 4150cde5
    strb     r6, [sp, #0x42]          @ 0210E90C 4260cde5
    str      r4, [sp, #0x38]          @ 0210E910 38408de5
    str      sl, [sp, #0x3c]          @ 0210E914 3ca08de5
    add      r0, r7, #0x44            @ 0210E918 440087e2
    mov      r1, sb                   @ 0210E91C 0910a0e1
    bl       sub_020F8B30             @ 0210E920 82a8ffeb
    sub      r8, sl, #0x29            @ 0210E924 29804ae2
    ldr      r1, [r7, #0x3c]          @ 0210E928 3c1097e5
    add      r0, r7, #0x44            @ 0210E92C 440087e2
    mov      r2, r8                   @ 0210E930 0820a0e1
    bl       sub_020F8FB8             @ 0210E934 9fa9ffeb
    mov      r1, sb                   @ 0210E938 0910a0e1
    str      r4, [sp, #0x38]          @ 0210E93C 38408de5
    str      r4, [sp, #0x3c]          @ 0210E940 3c408de5
    add      r0, r7, #0x80            @ 0210E944 800087e2
    bl       sub_020F8B30             @ 0210E948 78a8ffeb
    ldr      r1, [r7, #0x78]          @ 0210E94C 781097e5
    mov      r2, r8                   @ 0210E950 0820a0e1
    add      r0, r7, #0x80            @ 0210E954 800087e2
    bl       sub_020F8FB8             @ 0210E958 96a9ffeb
    add      r0, r7, #0x80            @ 0210E95C 800087e2
    mov      r1, r5                   @ 0210E960 0510a0e1
    bl       sub_020F9244             @ 0210E964 36aaffeb
    mov      r0, #0x65                @ 0210E968 6500a0e3
    str      r0, [sp, #0xc]           @ 0210E96C 0c008de5
    mov      r0, #5                   @ 0210E970 0500a0e3
    strb     r5, [sp, #0x25]          @ 0210E974 2550cde5
    strb     r6, [sp, #0x24]          @ 0210E978 2460cde5
    str      r0, [sp, #0x1c]          @ 0210E97C 1c008de5
    ldr      r0, [r7, #0x3c]          @ 0210E980 3c0097e5
    ldrsh    r0, [r0, #0xc]           @ 0210E984 fc00d0e1
    bl       species_get_info         @ 0210E988 9277feeb
    mov      r5, #0xe8                @ 0210E98C e850a0e3
    mov      r1, #0x38                @ 0210E990 3810a0e3
    str      r1, [sp, #0x14]          @ 0210E994 14108de5
    str      r5, [sp, #0x10]          @ 0210E998 10508de5
    add      r4, sp, #0xc             @ 0210E99C 0c408de2
    str      r4, [sp]                 @ 0210E9A0 00408de5
    ldr      r0, [r0, #4]             @ 0210E9A4 040090e5
    mov      r1, r6                   @ 0210E9A8 0610a0e1
    ldrsh    r0, [r0]                 @ 0210E9AC f000d0e1
    mov      r2, r6                   @ 0210E9B0 0620a0e1
    mov      r3, r6                   @ 0210E9B4 0630a0e1
    bl       obj_create               @ 0210E9B8 fbd7fdeb
    str      r0, [r7, #0x74]          @ 0210E9BC 740087e5
    ldr      r0, [r7, #0x78]          @ 0210E9C0 780097e5
    ldrsh    r0, [r0, #0xc]           @ 0210E9C4 fc00d0e1
    bl       species_get_info         @ 0210E9C8 8277feeb
    mov      r1, #0x68                @ 0210E9CC 6810a0e3
    str      r1, [sp, #0x14]          @ 0210E9D0 14108de5
    str      r5, [sp, #0x10]          @ 0210E9D4 10508de5
    str      r4, [sp]                 @ 0210E9D8 00408de5
    ldr      r0, [r0, #4]             @ 0210E9DC 040090e5
    mov      r1, r6                   @ 0210E9E0 0610a0e1
    ldrsh    r0, [r0]                 @ 0210E9E4 f000d0e1
    mov      r2, r6                   @ 0210E9E8 0620a0e1
    mov      r3, #2                   @ 0210E9EC 0230a0e3
    bl       obj_create               @ 0210E9F0 edd7fdeb
    mov      r1, #0x10                @ 0210E9F4 1010a0e3
    str      r0, [r7, #0xb0]          @ 0210E9F8 b00087e5
    bl       obj_flags_set            @ 0210E9FC a0d9fdeb
    add      sp, sp, #0x44            @ 0210EA00 44d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0210EA04 f887bde8

@ ======================================================================
@ sub_0210EA08  [arm]  addr=0x0210EA08 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210EA08:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0210EA08 f8432de9
    mov      sb, r0                   @ 0210EA0C 0090a0e1
    mov      r6, #0                   @ 0210EA10 0060a0e3
    add      r5, sb, #0x44            @ 0210EA14 445089e2
    mov      r4, #0x3c                @ 0210EA18 3c40a0e3

@ ======================================================================
@ sub_0210EA1C  [arm]  addr=0x0210EA1C size=0x30  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020ECE34, sub_020F8F1C, obj_destroy, sub_0210EA1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210EA1C:
    .arm
    mul      r7, r6, r4               @ 0210EA1C 960407e0
    add      r8, sb, r7               @ 0210EA20 078089e0
    ldr      r0, [r8, #0x40]          @ 0210EA24 400098e5
    bl       sub_020ECE34             @ 0210EA28 0179ffeb
    add      r0, r5, r7               @ 0210EA2C 070085e0
    bl       sub_020F8F1C             @ 0210EA30 39a9ffeb
    ldr      r0, [r8, #0x74]          @ 0210EA34 740098e5
    bl       obj_destroy              @ 0210EA38 d9d8fdeb
    add      r6, r6, #1               @ 0210EA3C 016086e2
    cmp      r6, #2                   @ 0210EA40 020056e3
    blt      sub_0210EA1C             @ 0210EA44 f4ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0210EA48 f883bde8

@ ======================================================================
@ sub_0210EA4C  [arm]  addr=0x0210EA4C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210EA4C:
    .arm
    push     {r3, lr}                 @ 0210EA4C 08402de9
    ldr      r0, [pc, #0x14]          @ 0210EA50 14009fe5
    ldr      r0, [r0]                 @ 0210EA54 000090e5
    cmp      r0, #0                   @ 0210EA58 000050e3
    moveq    r0, #0                   @ 0210EA5C 0000a003
    popeq    {r3, pc}                 @ 0210EA60 0880bd08
    bl       task_find_by_id          @ 0210EA64 bca9fdeb
    pop      {r3, pc}                 @ 0210EA68 0880bde8
    .word    0x0223BB80          @ 0210EA6C

@ ======================================================================
@ sub_0210EA70  [arm]  addr=0x0210EA70 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: digimon_find_by_uid, species_get_info, sub_020AE148
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210EA70:
    .arm
    push     {r3, r4, r5, lr}         @ 0210EA70 38402de9
    mov      r4, #0                   @ 0210EA74 0040a0e3
    bl       digimon_find_by_uid      @ 0210EA78 0b7dfeeb
    mov      r5, r0                   @ 0210EA7C 0050a0e1
    ldrsh    r0, [r5, #0xc]           @ 0210EA80 fc00d5e1
    bl       species_get_info         @ 0210EA84 5377feeb
    ldr      r0, [r5, #0x24]          @ 0210EA88 240095e5
    tst      r0, #2                   @ 0210EA8C 020010e3
    orrne    r4, r4, #8               @ 0210EA90 08408413
    tst      r0, #1                   @ 0210EA94 010010e3
    orrne    r4, r4, #4               @ 0210EA98 04408413
    tst      r0, #4                   @ 0210EA9C 040010e3
    orrne    r4, r4, #0x10            @ 0210EAA0 10408413
    tst      r0, #8                   @ 0210EAA4 080010e3
    orrne    r4, r4, #0x20            @ 0210EAA8 20408413
    tst      r0, #0x10                @ 0210EAAC 100010e3
    ldrsb    r0, [r5, #0x3a]          @ 0210EAB0 da03d5e1
    orrne    r4, r4, #0x40            @ 0210EAB4 40408413
    cmp      r0, #0x64                @ 0210EAB8 640050e3
    orrlt    r4, r4, #2               @ 0210EABC 024084b3
    bl       sub_020AE148             @ 0210EAC0 a07dfeeb
    cmp      r0, #1                   @ 0210EAC4 010050e3
    orrle    r4, r4, #1               @ 0210EAC8 014084d3
    mov      r0, r4                   @ 0210EACC 0400a0e1
    pop      {r3, r4, r5, pc}         @ 0210EAD0 3880bde8
    .word    0xE3A02000          @ 0210EAD4
    .word    0xE5802000          @ 0210EAD8
    .word    0xE5802004          @ 0210EADC
    .word    0xE1C020B8          @ 0210EAE0
    .word    0xE1C020BA          @ 0210EAE4
    .word    0xE1C020BC          @ 0210EAE8
    .word    0xE1C020BE          @ 0210EAEC
    .word    0xE12FFF1E          @ 0210EAF0

@ ======================================================================
@ cache_mpu_0210EAF4  [arm]  addr=0x0210EAF4 size=0x68  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02079040
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_0210EAF4:
    .arm
    push     {r4, r5, r6, lr}         @ 0210EAF4 70402de9
    ldr      r4, [pc, #0x50]          @ 0210EAF8 50409fe5
    mov      r6, r0                   @ 0210EAFC 0060a0e1
    ldr      r0, [r4]                 @ 0210EB00 000094e5
    mov      r5, r1                   @ 0210EB04 0150a0e1
    cmp      r0, #0                   @ 0210EB08 000050e3
    movne    r0, #0                   @ 0210EB0C 0000a013
    popne    {r4, r5, r6, pc}         @ 0210EB10 7080bd18
    ldr      r0, [pc, #0x38]          @ 0210EB14 38009fe5 | func pointer
    ldr      r1, [pc, #0x38]          @ 0210EB18 38109fe5 | ptr 0x0210F020
    mov      r2, #0x200               @ 0210EB1C 022ca0e3
    bl       cache_mpu_02079040       @ 0210EB20 46a9fdeb
    ldr      r2, [r0, #0x14]          @ 0210EB24 142090e5
    mov      r1, #0                   @ 0210EB28 0010a0e3
    str      r2, [r4]                 @ 0210EB2C 002084e5
    str      r1, [r0, #0x30]          @ 0210EB30 301080e5
    str      r1, [r0, #0x34]          @ 0210EB34 341080e5
    str      r1, [r0, #0x2c]          @ 0210EB38 2c1080e5
    str      r5, [r0, #0x24]          @ 0210EB3C 245080e5
    str      r6, [r0, #0x1c]          @ 0210EB40 1c6080e5
    str      r1, [r0, #0x20]          @ 0210EB44 201080e5
    mov      r0, #1                   @ 0210EB48 0100a0e3
    pop      {r4, r5, r6, pc}         @ 0210EB4C 7080bde8
    .word    0x0223BB80          @ 0210EB50
    .word    0x0210EBB4          @ 0210EB54 | func pointer -> sub_0210EBB4
    .word    0x0210F020          @ 0210EB58

@ ======================================================================
@ sub_0210EB5C  [arm]  addr=0x0210EB5C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210EA4C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210EB5C:
    .arm
    push     {r3, lr}                 @ 0210EB5C 08402de9
    bl       sub_0210EA4C             @ 0210EB60 b9ffffeb
    cmp      r0, #0                   @ 0210EB64 000050e3
    ldrne    r0, [r0, #0x30]          @ 0210EB68 30009015
    mvneq    r0, #0                   @ 0210EB6C 0000e003
    pop      {r3, pc}                 @ 0210EB70 0880bde8

@ ======================================================================
@ sub_0210EB74  [arm]  addr=0x0210EB74 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210EA4C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210EB74:
    .arm
    push     {r3, lr}                 @ 0210EB74 08402de9
    bl       sub_0210EA4C             @ 0210EB78 b3ffffeb
    cmp      r0, #0                   @ 0210EB7C 000050e3
    moveq    r0, #0                   @ 0210EB80 0000a003
    ldrne    r1, [r0, #0x20]          @ 0210EB84 20109015
    orrne    r1, r1, #1               @ 0210EB88 01108113
    strne    r1, [r0, #0x20]          @ 0210EB8C 20108015
    movne    r0, #1                   @ 0210EB90 0100a013
    pop      {r3, pc}                 @ 0210EB94 0880bde8
    .word    0xE59F0010          @ 0210EB98
    .word    0xE5900000          @ 0210EB9C
    .word    0xE3500000          @ 0210EBA0
    .word    0x03A00001          @ 0210EBA4
    .word    0x13A00000          @ 0210EBA8
    .word    0xE12FFF1E          @ 0210EBAC
    .word    0x0223BB80          @ 0210EBB0

@ ======================================================================
@ sub_0210EBB4  [arm]  addr=0x0210EBB4 size=0x480  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_0210F034, sub_0210F1EC, sub_02079920, sub_020E2DB4, 0x020E01E0, sub_020E2DDC, thunk_020E2EF4 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210EBB4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0210EBB4 f0412de9
    sub      sp, sp, #0x50            @ 0210EBB8 50d04de2
    mov      r5, #0                   @ 0210EBBC 0050a0e3
    bl       task_get_current         @ 0210EBC0 5ea9fdeb
    mov      r6, r0                   @ 0210EBC4 0060a0e1
    ldr      r1, [r6, #0x2c]          @ 0210EBC8 2c1096e5
    ldr      r4, [pc, #0x444]         @ 0210EBCC 44449fe5
    cmp      r1, r4                   @ 0210EBD0 040051e1
    bgt      loc_0210EC00             @ 0210EBD4 090000ca
    bge      loc_0210EC8C             @ 0210EBD8 2b0000aa
    cmp      r1, #0                   @ 0210EBDC 000051e3
    bgt      loc_0210EBF0             @ 0210EBE0 020000ca
    beq      loc_0210EC34             @ 0210EBE4 1200000a
    add      sp, sp, #0x50            @ 0210EBE8 50d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210EBEC f081bde8
loc_0210EBF0:
    cmp      r1, #0x3e8               @ 0210EBF0 fa0f51e3
    beq      loc_0210EC50             @ 0210EBF4 1500000a
    add      sp, sp, #0x50            @ 0210EBF8 50d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210EBFC f081bde8
loc_0210EC00:
    ldr      r4, [pc, #0x414]         @ 0210EC00 14449fe5
    cmp      r1, r4                   @ 0210EC04 040051e1
    bgt      loc_0210EC20             @ 0210EC08 040000ca
    bge      loc_0210EFAC             @ 0210EC0C e60000aa
    cmp      r1, #0x7d0               @ 0210EC10 7d0e51e3
    beq      loc_0210EF94             @ 0210EC14 de00000a
    add      sp, sp, #0x50            @ 0210EC18 50d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210EC1C f081bde8
loc_0210EC20:
    add      r0, r4, #0x64            @ 0210EC20 640084e2
    cmp      r1, r0                   @ 0210EC24 000051e1
    beq      loc_0210EFE0             @ 0210EC28 ec00000a
    add      sp, sp, #0x50            @ 0210EC2C 50d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210EC30 f081bde8
loc_0210EC34:
    bl       sub_0210F034             @ 0210EC34 fe0000eb
    mov      r0, r6                   @ 0210EC38 0600a0e1
    bl       sub_0210F1EC             @ 0210EC3C 6a0100eb
    mov      r0, #0x3e8               @ 0210EC40 fa0fa0e3
    add      sp, sp, #0x50            @ 0210EC44 50d08de2
    str      r0, [r6, #0x2c]          @ 0210EC48 2c0086e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0210EC4C f081bde8
loc_0210EC50:
    mov      r0, #3                   @ 0210EC50 0300a0e3
    bl       sub_02079920             @ 0210EC54 31abfdeb
    cmp      r0, #0                   @ 0210EC58 000050e3
    addeq    sp, sp, #0x50            @ 0210EC5C 50d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210EC60 f081bd08
    mov      r0, r5                   @ 0210EC64 0500a0e1
    bl       sub_020E2DB4             @ 0210EC68 5150ffeb
    mov      r7, #1                   @ 0210EC6C 0170a0e3
    ldr      r0, [r6, #0x48]          @ 0210EC70 480096e5
    mov      r2, r7                   @ 0210EC74 0720a0e1
    mvn      r1, #0                   @ 0210EC78 0010e0e3
    bl       loc_020E01E0             @ 0210EC7C 5745ffeb
    mov      r0, r7                   @ 0210EC80 0700a0e1
    bl       sub_020E2DDC             @ 0210EC84 5450ffeb
    str      r4, [r6, #0x2c]          @ 0210EC88 2c4086e5
loc_0210EC8C:
    bl       thunk_020E2EF4           @ 0210EC8C 9850ffeb
    mov      r4, r0                   @ 0210EC90 0040a0e1
    ldr      r0, [r6, #0x24]          @ 0210EC94 240096e5
    ldr      r1, [r6, #0x28]          @ 0210EC98 281096e5
    bl       sub_0210F278             @ 0210EC9C 750100eb
    bl       sub_020E3354             @ 0210ECA0 ab51ffeb
    cmp      r0, #0                   @ 0210ECA4 000050e3
    ldr      r0, [r6, #0x20]          @ 0210ECA8 200096e5
    beq      loc_0210ECD4             @ 0210ECAC 0800000a
    tst      r0, #4                   @ 0210ECB0 040010e3
    bne      loc_0210ECF8             @ 0210ECB4 0f00001a
    ldr      r0, [r6, #0x48]          @ 0210ECB8 480096e5
    mvn      r1, #0                   @ 0210ECBC 0010e0e3
    mov      r2, #0                   @ 0210ECC0 0020a0e3
    bl       loc_020E01E0             @ 0210ECC4 4545ffeb
    ldr      r0, [r6, #0x20]          @ 0210ECC8 200096e5
    orr      r0, r0, #4               @ 0210ECCC 040080e3
    b        loc_0210ECF4             @ 0210ECD0 070000ea
loc_0210ECD4:
    tst      r0, #4                   @ 0210ECD4 040010e3
    beq      loc_0210ECF8             @ 0210ECD8 0600000a
    ldr      r0, [r6, #0x48]          @ 0210ECDC 480096e5
    mvn      r1, #0                   @ 0210ECE0 0010e0e3
    mov      r2, #1                   @ 0210ECE4 0120a0e3
    bl       loc_020E01E0             @ 0210ECE8 3c45ffeb
    ldr      r0, [r6, #0x20]          @ 0210ECEC 200096e5
    bic      r0, r0, #4               @ 0210ECF0 0400c0e3
loc_0210ECF4:
    str      r0, [r6, #0x20]          @ 0210ECF4 200086e5
loc_0210ECF8:
    ldr      r0, [r6, #0x20]          @ 0210ECF8 200096e5
    tst      r0, #4                   @ 0210ECFC 040010e3
    bne      loc_0210ED48             @ 0210ED00 1000001a
    bl       thunk_0207B370           @ 0210ED04 99b1fdeb
    cmp      r0, #0                   @ 0210ED08 000050e3
    beq      loc_0210ED48             @ 0210ED0C 0d00000a
    bl       touch_get_x              @ 0210ED10 a6b1fdeb
    mov      r7, r0                   @ 0210ED14 0070a0e1
    bl       touch_get_y              @ 0210ED18 a8b1fdeb
    mov      r3, r0                   @ 0210ED1C 0030a0e1
    ldr      r0, [r6, #0x48]          @ 0210ED20 480096e5
    mov      r2, r7                   @ 0210ED24 0720a0e1
    mov      r1, #0                   @ 0210ED28 0010a0e3
    bl       sub_020E00F0             @ 0210ED2C ef44ffeb
    mvn      r1, #0                   @ 0210ED30 0010e0e3
    cmp      r0, r1                   @ 0210ED34 010050e1
    beq      loc_0210ED48             @ 0210ED38 0200000a
    mov      r0, #2                   @ 0210ED3C 0200a0e3
    sub      r4, r1, #1               @ 0210ED40 014041e2
    bl       sub_0208C1D4             @ 0210ED44 22f5fdeb
loc_0210ED48:
    bl       thunk_0207A3B0           @ 0210ED48 98adfdeb
    tst      r0, #0xf0                @ 0210ED4C f00010e3
    bne      loc_0210ED78             @ 0210ED50 0800001a
    bl       sub_020936E4             @ 0210ED54 6212feeb
    cmp      r0, #0                   @ 0210ED58 000050e3
    bne      loc_0210ED78             @ 0210ED5C 0500001a
    bl       sub_020EE21C             @ 0210ED60 2d7dffeb
    cmp      r0, #0                   @ 0210ED64 000050e3
    beq      loc_0210ED78             @ 0210ED68 0200000a
    bl       sub_020ECFF8             @ 0210ED6C a178ffeb
    cmp      r0, #0                   @ 0210ED70 000050e3
    bne      loc_0210ED80             @ 0210ED74 0100001a
loc_0210ED78:
    str      r5, [r6, #0x50]          @ 0210ED78 505086e5
    b        loc_0210ED90             @ 0210ED7C 030000ea
loc_0210ED80:
    ldr      r0, [r6, #0x50]          @ 0210ED80 500096e5
    cmp      r0, #0xf                 @ 0210ED84 0f0050e3
    addlt    r0, r0, #1               @ 0210ED88 010080b2
    strlt    r0, [r6, #0x50]          @ 0210ED8C 500086b5
    .thumb
loc_0210ED90:
    movs     r3, r0                   @ 0210ED90 0300
    b        loc_0210F47E             @ 0210ED92 74e3
    .word    0x13A0000F          @ 0210ED94
    .word    0x15860050          @ 0210ED98
    .word    0xE5960028          @ 0210ED9C
    .word    0xE3500000          @ 0210EDA0
    .word    0xDA00000F          @ 0210EDA4
    .word    0xE5960050          @ 0210EDA8
    .word    0xE350000F          @ 0210EDAC
    .word    0x1A00000C          @ 0210EDB0
    .word    0xE5961024          @ 0210EDB4
    .word    0xE596803C          @ 0210EDB8
    .word    0xE5962040          @ 0210EDBC
    .word    0xE8910003          @ 0210EDC0
    .word    0xE1520001          @ 0210EDC4
    .word    0x01580000          @ 0210EDC8
    .word    0x0A000005          @ 0210EDCC
    .word    0xE586003C          @ 0210EDD0
    .word    0xE5861040          @ 0210EDD4
    .word    0xEBFF7D57          @ 0210EDD8
    .word    0xE596003C          @ 0210EDDC
    .word    0xE5961040          @ 0210EDE0
    .word    0xEBFF78B6          @ 0210EDE4
    .word    0xE3740003          @ 0210EDE8
    .word    0x028DD050          @ 0210EDEC
    .word    0x08BD81F0          @ 0210EDF0
    .word    0xE3A07001          @ 0210EDF4
    .word    0xE1A00007          @ 0210EDF8
    .word    0xEBFF4FEC          @ 0210EDFC
    .word    0xE2470003          @ 0210EE00
    .word    0xE1540000          @ 0210EE04
    .word    0x059F020C          @ 0210EE08
    .word    0x05867034          @ 0210EE0C
    .word    0x028DD050          @ 0210EE10
    .word    0x0586002C          @ 0210EE14
    .word    0x08BD81F0          @ 0210EE18
    .word    0xE5961024          @ 0210EE1C
    .word    0xE8910003          @ 0210EE20
    .word    0xEBFFFF11          @ 0210EE24
    .word    0xE1B04000          @ 0210EE28
    .word    0x03A01002          @ 0210EE2C
    .word    0x059F01E4          @ 0210EE30
    .word    0x05861034          @ 0210EE34
    .word    0x028DD050          @ 0210EE38
    .word    0x0586002C          @ 0210EE3C
    .word    0x08BD81F0          @ 0210EE40
    .word    0xE3A00000          @ 0210EE44
    .word    0xE58D0000          @ 0210EE48
    .word    0xE3140002          @ 0210EE4C
    .word    0x0A000003          @ 0210EE50
    .word    0xE596001C          @ 0210EE54
    .word    0xE3A01043          @ 0210EE58
    .word    0xEBFE5A82          @ 0210EE5C
    .word    0xE58D0000          @ 0210EE60
    .word    0xE3140004          @ 0210EE64
    .word    0x0A000003          @ 0210EE68
    .word    0xE596001C          @ 0210EE6C
    .word    0xE3A01044          @ 0210EE70
    .word    0xEBFE5A7C          @ 0210EE74
    .word    0xE58D0000          @ 0210EE78
    .word    0xE3140008          @ 0210EE7C
    .word    0x0A000003          @ 0210EE80
    .word    0xE596001C          @ 0210EE84
    .word    0xE3A01045          @ 0210EE88
    .word    0xEBFE5A76          @ 0210EE8C
    .word    0xE58D0000          @ 0210EE90
    .word    0xE3140010          @ 0210EE94
    .word    0x0A000003          @ 0210EE98
    .word    0xE596001C          @ 0210EE9C
    .word    0xE3A01046          @ 0210EEA0
    .word    0xEBFE5A70          @ 0210EEA4
    .word    0xE58D0000          @ 0210EEA8
    .word    0xE3140020          @ 0210EEAC
    .word    0x0A000003          @ 0210EEB0
    .word    0xE596001C          @ 0210EEB4
    .word    0xE3A01046          @ 0210EEB8
    .word    0xEBFE5A6A          @ 0210EEBC
    .word    0xE58D0000          @ 0210EEC0
    .word    0xE3140040          @ 0210EEC4
    .word    0x0A000003          @ 0210EEC8
    .word    0xE596001C          @ 0210EECC
    .word    0xE3A01047          @ 0210EED0
    .word    0xEBFE5A64          @ 0210EED4
    .word    0xE58D0000          @ 0210EED8
    .word    0xE3140001          @ 0210EEDC
    .word    0x0A000003          @ 0210EEE0
    .word    0xE596001C          @ 0210EEE4
    .word    0xE3A01037          @ 0210EEE8
    .word    0xEBFE5A5E          @ 0210EEEC
    .word    0xE58D0000          @ 0210EEF0
    .word    0xE3500000          @ 0210EEF4
    .word    0x1A000002          @ 0210EEF8
    .word    0xE3A00000          @ 0210EEFC
    .word    0xEBFFDD5B          @ 0210EF00
    .word    0xE58D0000          @ 0210EF04
    .word    0xE3A00010          @ 0210EF08
    .word    0xE380C602          @ 0210EF0C
    .word    0xE2454001          @ 0210EF10
    .word    0xE3A0800B          @ 0210EF14
    .word    0xE3A0700C          @ 0210EF18
    .word    0xE3A0E00D          @ 0210EF1C
    .word    0xE3A0300E          @ 0210EF20
    .word    0xE28D0004          @ 0210EF24
    .word    0xE28D2000          @ 0210EF28
    .word    0xE1A01005          @ 0210EF2C
    .word    0xE58D5004          @ 0210EF30
    .word    0xE58D5008          @ 0210EF34
    .word    0xE58D400C          @ 0210EF38
    .word    0xE5CD8010          @ 0210EF3C
    .word    0xE5CD7011          @ 0210EF40
    .word    0xE5CDE012          @ 0210EF44
    .word    0xE58D5014          @ 0210EF48
    .word    0xE58D5018          @ 0210EF4C
    .word    0xE58D5028          @ 0210EF50
    .word    0xE58D5030          @ 0210EF54
    .word    0xE58DC02C          @ 0210EF58
    .word    0xE5CD3038          @ 0210EF5C
    .word    0xEBFE27D6          @ 0210EF60
    .word    0xE3A00003          @ 0210EF64
    .word    0xEBFDF499          @ 0210EF68
    .word    0xE5960048          @ 0210EF6C
    .word    0xE1A01004          @ 0210EF70
    .word    0xE1A02005          @ 0210EF74
    .word    0xEBFF4498          @ 0210EF78
    .word    0xE1A00005          @ 0210EF7C
    .word    0xEBFF4F95          @ 0210EF80
    .word    0xE3A00E7D          @ 0210EF84
    .word    0xE28DD050          @ 0210EF88
    .word    0xE586002C          @ 0210EF8C
    .word    0xE8BD81F0          @ 0210EF90
    .arm
loc_0210EF94:
    bl       sub_0209AB68             @ 0210EF94 f32efeeb
    cmp      r0, #0                   @ 0210EF98 000050e3
    movne    r0, #0x3e8               @ 0210EF9C fa0fa013
    add      sp, sp, #0x50            @ 0210EFA0 50d08de2
    strne    r0, [r6, #0x2c]          @ 0210EFA4 2c008615
    pop      {r4, r5, r6, r7, r8, pc} @ 0210EFA8 f081bde8
loc_0210EFAC:
    ldr      r1, [r6, #0x34]          @ 0210EFAC 341096e5
    str      r1, [r6, #0x30]          @ 0210EFB0 301086e5
    ldr      r1, [r6, #0x20]          @ 0210EFB4 201096e5
    tst      r1, #1                   @ 0210EFB8 010011e3
    addeq    sp, sp, #0x50            @ 0210EFBC 50d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210EFC0 f081bd08
    bl       thunk_0210F26C           @ 0210EFC4 a80000eb
    bl       sub_020EE234             @ 0210EFC8 997cffeb
    bl       sub_020ED010             @ 0210EFCC 0f78ffeb
    add      r0, r4, #0x64            @ 0210EFD0 640084e2
    add      sp, sp, #0x50            @ 0210EFD4 50d08de2
    str      r0, [r6, #0x2c]          @ 0210EFD8 2c0086e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0210EFDC f081bde8
loc_0210EFE0:
    bl       sub_020EE258             @ 0210EFE0 9c7cffeb
    cmp      r0, #0                   @ 0210EFE4 000050e3
    addeq    sp, sp, #0x50            @ 0210EFE8 50d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210EFEC f081bd08
    bl       sub_020ED034             @ 0210EFF0 0f78ffeb
    cmp      r0, #0                   @ 0210EFF4 000050e3
    addeq    sp, sp, #0x50            @ 0210EFF8 50d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210EFFC f081bd08
    mov      r0, r6                   @ 0210F000 0600a0e1
    bl       sub_0210F198             @ 0210F004 630000eb
    mov      r0, r6                   @ 0210F008 0600a0e1
    bl       sub_02079118             @ 0210F00C 41a8fdeb
    add      sp, sp, #0x50            @ 0210F010 50d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210F014 f081bde8
    .word    0x0000044C          @ 0210F018
    .word    0x00002328          @ 0210F01C
    .word    0xE59F0008          @ 0210F020
    .word    0xE3A01000          @ 0210F024
    .word    0xE5801000          @ 0210F028
    .word    0xE12FFF1E          @ 0210F02C
    .word    0x0223BB80          @ 0210F030

@ ======================================================================
@ sub_0210F034  [arm]  addr=0x0210F034 size=0x164  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_create, thunk_020EE1D0, thunk_020ECFAC, sub_020ECC44, msg_get_string, sub_020ECEE0, sub_020DFEAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F034:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0210F034 f8432de9
    sub      sp, sp, #0x60            @ 0210F038 60d04de2
    mov      r8, #0                   @ 0210F03C 0080a0e3
    mov      r2, #0x61                @ 0210F040 6120a0e3
    mov      r1, #0x14                @ 0210F044 1410a0e3
    mov      r7, #3                   @ 0210F048 0370a0e3
    mov      sb, r0                   @ 0210F04C 0090a0e1
    str      r2, [sp, #0x3c]          @ 0210F050 3c208de5
    mov      r6, #1                   @ 0210F054 0160a0e3
    strb     r1, [sp, #0x54]          @ 0210F058 5410cde5
    add      r0, sp, #0x3c            @ 0210F05C 3c008de2
    str      r8, [sp, #0x40]          @ 0210F060 40808de5
    str      r8, [sp, #0x44]          @ 0210F064 44808de5
    strb     r7, [sp, #0x55]          @ 0210F068 5570cde5
    str      r0, [sp]                 @ 0210F06C 00008de5
    mov      r1, r6                   @ 0210F070 0610a0e1
    mov      r2, r8                   @ 0210F074 0820a0e1
    mov      r3, r8                   @ 0210F078 0830a0e1
    mov      r0, #0x1c                @ 0210F07C 1c00a0e3
    bl       obj_create               @ 0210F080 49d6fdeb
    str      r0, [sb, #0x38]          @ 0210F084 380089e5
    mov      r5, #2                   @ 0210F088 0250a0e3
    mov      r2, #6                   @ 0210F08C 0620a0e3
    mov      r0, #0xb                 @ 0210F090 0b00a0e3
    mov      r4, #0xa                 @ 0210F094 0a40a0e3
    mov      r1, #4                   @ 0210F098 0410a0e3
    strb     r0, [sp, #0x31]          @ 0210F09C 3100cde5
    add      r0, sp, #0x24            @ 0210F0A0 24008de2
    strb     r1, [sp, #0x39]          @ 0210F0A4 3910cde5
    str      r6, [sp, #0x24]          @ 0210F0A8 24608de5
    str      r5, [sp, #0x28]          @ 0210F0AC 28508de5
    strh     r6, [sp, #0x2c]          @ 0210F0B0 bc62cde1
    strh     r2, [sp, #0x2e]          @ 0210F0B4 be22cde1
    strb     r4, [sp, #0x30]          @ 0210F0B8 3040cde5
    strb     r5, [sp, #0x32]          @ 0210F0BC 3250cde5
    strb     r8, [sp, #0x33]          @ 0210F0C0 3380cde5
    strh     r6, [sp, #0x34]          @ 0210F0C4 b463cde1
    strb     r6, [sp, #0x36]          @ 0210F0C8 3660cde5
    strb     r5, [sp, #0x37]          @ 0210F0CC 3750cde5
    strb     r7, [sp, #0x38]          @ 0210F0D0 3870cde5
    strb     r2, [sp, #0x3a]          @ 0210F0D4 3a20cde5
    bl       thunk_020EE1D0           @ 0210F0D8 3c7cffeb
    mov      r0, #0xc8                @ 0210F0DC c800a0e3
    str      r0, [sp, #0x14]          @ 0210F0E0 14008de5
    strb     r4, [sp, #0x1c]          @ 0210F0E4 1c40cde5
    strb     r4, [sp, #0x21]          @ 0210F0E8 2140cde5
    mov      r4, #0x98                @ 0210F0EC 9840a0e3
    str      r5, [sp, #0x10]          @ 0210F0F0 10508de5
    str      r6, [sp, #0xc]           @ 0210F0F4 0c608de5
    str      r4, [sp, #0x18]          @ 0210F0F8 18408de5
    strb     r8, [sp, #0x1d]          @ 0210F0FC 1d80cde5
    strb     r7, [sp, #0x1e]          @ 0210F100 1e70cde5
    strb     r7, [sp, #0x1f]          @ 0210F104 1f70cde5
    add      r0, sp, #0xc             @ 0210F108 0c008de2
    strb     r8, [sp, #0x20]          @ 0210F10C 2080cde5
    bl       thunk_020ECFAC           @ 0210F110 a577ffeb
    sub      r0, r4, #0x99            @ 0210F114 990044e2
    str      r8, [sb, #0x3c]          @ 0210F118 3c8089e5
    str      r8, [sb, #0x40]          @ 0210F11C 408089e5
    str      r0, [sp]                 @ 0210F120 00008de5
    mov      r0, #7                   @ 0210F124 0700a0e3
    stmib    sp, {r0, r8}             @ 0210F128 01018de9
    mov      r0, r8                   @ 0210F12C 0800a0e1
    mov      r1, r6                   @ 0210F130 0610a0e1
    mov      r2, r6                   @ 0210F134 0620a0e1
    mov      r3, r8                   @ 0210F138 0830a0e1
    bl       sub_020ECC44             @ 0210F13C c076ffeb
    str      r0, [sb, #0x44]          @ 0210F140 440089e5
    ldrh     r2, [r0, #0x12]          @ 0210F144 b221d0e1
    mov      r1, #0x38                @ 0210F148 3810a0e3
    orr      r2, r2, #3               @ 0210F14C 032082e3
    strh     r2, [r0, #0x12]          @ 0210F150 b221c0e1
    ldr      r0, [sb, #0x1c]          @ 0210F154 1c0099e5
    bl       msg_get_string           @ 0210F158 c359feeb
    mov      r1, r0                   @ 0210F15C 0010a0e1
    ldr      r0, [sb, #0x44]          @ 0210F160 440099e5
    bl       sub_020ECEE0             @ 0210F164 5d77ffeb
    mov      r4, #0xf                 @ 0210F168 0f40a0e3
    ldr      r1, [pc, #0x20]          @ 0210F16C 20109fe5 | ptr 0x0214584C
    mov      r2, r6                   @ 0210F170 0620a0e1
    mov      r0, r8                   @ 0210F174 0800a0e1
    mov      r3, r4                   @ 0210F178 0430a0e1
    str      r8, [sp]                 @ 0210F17C 00808de5
    bl       sub_020DFEAC             @ 0210F180 4943ffeb
    str      r0, [sb, #0x48]          @ 0210F184 480089e5
    str      r4, [sb, #0x50]          @ 0210F188 504089e5
    add      sp, sp, #0x60            @ 0210F18C 60d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0210F190 f883bde8
    .word    0x0214584C          @ 0210F194

@ ======================================================================
@ sub_0210F198  [arm]  addr=0x0210F198 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_020ECE34, sub_020DFFD8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F198:
    .arm
    push     {r3, r4, r5, lr}         @ 0210F198 38402de9
    mov      r5, r0                   @ 0210F19C 0050a0e1
    ldr      r0, [r5, #0x38]          @ 0210F1A0 380095e5
    mvn      r4, #0                   @ 0210F1A4 0040e0e3
    cmp      r0, r4                   @ 0210F1A8 040050e1
    beq      loc_0210F1B8             @ 0210F1AC 0100000a
    bl       obj_destroy              @ 0210F1B0 fbd6fdeb
    str      r4, [r5, #0x38]          @ 0210F1B4 384085e5
loc_0210F1B8:
    ldr      r0, [r5, #0x44]          @ 0210F1B8 440095e5
    cmp      r0, #0                   @ 0210F1BC 000050e3
    beq      loc_0210F1D0             @ 0210F1C0 0200000a
    bl       sub_020ECE34             @ 0210F1C4 1a77ffeb
    mov      r0, #0                   @ 0210F1C8 0000a0e3
    str      r0, [r5, #0x44]          @ 0210F1CC 440085e5
loc_0210F1D0:
    ldr      r0, [r5, #0x48]          @ 0210F1D0 480095e5
    cmp      r0, #0                   @ 0210F1D4 000050e3
    poplt    {r3, r4, r5, pc}         @ 0210F1D8 3880bdb8
    bl       sub_020DFFD8             @ 0210F1DC 7d43ffeb
    mvn      r0, #0                   @ 0210F1E0 0000e0e3
    str      r0, [r5, #0x48]          @ 0210F1E4 480085e5
    pop      {r3, r4, r5, pc}         @ 0210F1E8 3880bde8

@ ======================================================================
@ sub_0210F1EC  [arm]  addr=0x0210F1EC size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E2CCC, sub_020E2DB4, sub_020AE148
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F1EC:
    .arm
    push     {r3, r4, lr}             @ 0210F1EC 18402de9
    sub      sp, sp, #0x24            @ 0210F1F0 24d04de2
    mov      r2, #0                   @ 0210F1F4 0020a0e3
    mov      r1, #2                   @ 0210F1F8 0210a0e3
    mov      r4, r0                   @ 0210F1FC 0040a0e1
    str      r1, [sp, #4]             @ 0210F200 04108de5
    str      r2, [sp]                 @ 0210F204 00208de5
    str      r2, [sp, #8]             @ 0210F208 08208de5
    strh     r2, [sp, #0xc]           @ 0210F20C bc20cde1
    strh     r2, [sp, #0xe]           @ 0210F210 be20cde1
    strh     r2, [sp, #0x10]          @ 0210F214 b021cde1
    ldr      lr, [r4, #0x24]          @ 0210F218 24e094e5
    mov      r0, #0xff                @ 0210F21C ff00a0e3
    ldrsh    r3, [lr, #0xc]           @ 0210F220 fc30dee1
    orr      r2, r0, #0xe000          @ 0210F224 0e2a80e3
    add      r1, sp, #0               @ 0210F228 00108de2
    strh     r3, [sp, #0x12]          @ 0210F22C b231cde1
    ldrsh    ip, [lr, #0xa]           @ 0210F230 fac0dee1
    mov      r3, #5                   @ 0210F234 0530a0e3
    mov      r0, #0x200               @ 0210F238 020ca0e3
    strh     ip, [sp, #0x14]          @ 0210F23C b4c1cde1
    ldrsh    ip, [lr, #8]             @ 0210F240 f8c0dee1
    strh     ip, [sp, #0x16]          @ 0210F244 b6c1cde1
    strb     r3, [sp, #0x20]          @ 0210F248 2030cde5
    str      r2, [sp, #0x1c]          @ 0210F24C 1c208de5
    bl       sub_020E2CCC             @ 0210F250 9d4effeb
    mov      r0, #1                   @ 0210F254 0100a0e3
    bl       sub_020E2DB4             @ 0210F258 d54effeb
    bl       sub_020AE148             @ 0210F25C b97bfeeb
    str      r0, [r4, #0x28]          @ 0210F260 280084e5
    add      sp, sp, #0x24            @ 0210F264 24d08de2
    pop      {r3, r4, pc}             @ 0210F268 1880bde8

@ ======================================================================
@ thunk_0210F26C  [arm]  addr=0x0210F26C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0210F26C:
    .arm
    ldr      ip, [pc]                 @ 0210F26C 00c09fe5 | func pointer
    bx       ip                       @ 0210F270 1cff2fe1
    .word    0x020E2D64          @ 0210F274 | func pointer -> sub_020E2D64

@ ======================================================================
@ sub_0210F278  [arm]  addr=0x0210F278 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E2E8C, sub_020E2F1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F278:
    .arm
    push     {r4, lr}                 @ 0210F278 10402de9
    mov      r4, r0                   @ 0210F27C 0040a0e1
    cmp      r1, #0                   @ 0210F280 000051e3
    bne      loc_0210F2A8             @ 0210F284 0700001a
    mov      r0, #0                   @ 0210F288 0000a0e3
    str      r0, [r4]                 @ 0210F28C 000084e5
    str      r0, [r4, #4]             @ 0210F290 040084e5
    strh     r0, [r4, #0xc]           @ 0210F294 bc00c4e1
    strh     r0, [r4, #8]             @ 0210F298 b800c4e1
    strh     r0, [r4, #0xa]           @ 0210F29C ba00c4e1
    strh     r0, [r4, #0xe]           @ 0210F2A0 be00c4e1
    pop      {r4, pc}                 @ 0210F2A4 1080bde8
loc_0210F2A8:
    bl       sub_020E2E8C             @ 0210F2A8 f74effeb
    stm      r4, {r0, r1}             @ 0210F2AC 030084e8
    add      r0, r4, #0xe             @ 0210F2B0 0e0084e2
    add      r1, r4, #0xc             @ 0210F2B4 0c1084e2
    add      r2, r4, #0xa             @ 0210F2B8 0a2084e2
    add      r3, r4, #8               @ 0210F2BC 083084e2
    bl       sub_020E2F1C             @ 0210F2C0 154fffeb
    pop      {r4, pc}                 @ 0210F2C4 1080bde8

@ ======================================================================
@ sub_0210F2C8  [arm]  addr=0x0210F2C8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F2C8:
    .arm
    push     {r3, lr}                 @ 0210F2C8 08402de9
    ldr      r0, [pc, #0x14]          @ 0210F2CC 14009fe5
    ldr      r0, [r0]                 @ 0210F2D0 000090e5
    cmp      r0, #0                   @ 0210F2D4 000050e3
    moveq    r0, #0                   @ 0210F2D8 0000a003
    popeq    {r3, pc}                 @ 0210F2DC 0880bd08
    bl       task_find_by_id          @ 0210F2E0 9da7fdeb
    pop      {r3, pc}                 @ 0210F2E4 0880bde8
    .word    0x0223BB84          @ 0210F2E8

@ ======================================================================
@ sub_0210F2EC  [arm]  addr=0x0210F2EC size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02079040, heap_alloc, alloc_count_inc, sub_0210F41C, sub_0210F908
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210F2EC:
    .arm
    push     {r4, r5, r6, lr}         @ 0210F2EC 70402de9
    ldr      r4, [pc, #0x6c]          @ 0210F2F0 6c409fe5
    mov      r6, r0                   @ 0210F2F4 0060a0e1
    ldr      r0, [r4]                 @ 0210F2F8 000094e5
    cmp      r0, #0                   @ 0210F2FC 000050e3
    movne    r0, #0                   @ 0210F300 0000a013
    popne    {r4, r5, r6, pc}         @ 0210F304 7080bd18
    ldr      r0, [pc, #0x58]          @ 0210F308 58009fe5 | func pointer
    ldr      r1, [pc, #0x58]          @ 0210F30C 58109fe5 | func pointer
    mov      r2, #0x200               @ 0210F310 022ca0e3
    bl       cache_mpu_02079040       @ 0210F314 49a7fdeb
    mov      r5, r0                   @ 0210F318 0050a0e1
    ldr      r0, [pc, #0x4c]          @ 0210F31C 4c009fe5
    ldr      r3, [r5, #0x14]          @ 0210F320 143095e5
    ldr      r0, [r0]                 @ 0210F324 000090e5
    mov      r1, #0xe8                @ 0210F328 e810a0e3
    mov      r2, #4                   @ 0210F32C 0420a0e3
    str      r3, [r4]                 @ 0210F330 003084e5
    bl       heap_alloc               @ 0210F334 e464fceb
    movs     r4, r0                   @ 0210F338 0040b0e1
    beq      loc_0210F344             @ 0210F33C 0000000a
    bl       alloc_count_inc          @ 0210F340 74abfdeb
loc_0210F344:
    mov      r0, r5                   @ 0210F344 0500a0e1
    mov      r1, r6                   @ 0210F348 0610a0e1
    str      r4, [r5, #0x48]          @ 0210F34C 484085e5
    bl       sub_0210F41C             @ 0210F350 310000eb
    mov      r0, r5                   @ 0210F354 0500a0e1
    bl       sub_0210F908             @ 0210F358 6a0100eb
    mov      r0, #1                   @ 0210F35C 0100a0e3
    pop      {r4, r5, r6, pc}         @ 0210F360 7080bde8
    .word    0x0223BB84          @ 0210F364
    .word    0x0210F3CC          @ 0210F368 | func pointer -> sub_0210F3CC
    .word    0x0210F3DC          @ 0210F36C | func pointer -> sub_0210F3DC
    .word    0x02173614          @ 0210F370

@ ======================================================================
@ sub_0210F374  [arm]  addr=0x0210F374 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210F3B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F374:
    .arm
    push     {r3, lr}                 @ 0210F374 08402de9
    bl       sub_0210F3B0             @ 0210F378 0c0000eb
    cmp      r0, #0                   @ 0210F37C 000050e3
    moveq    r0, #1                   @ 0210F380 0100a003
    movne    r0, #0                   @ 0210F384 0000a013
    pop      {r3, pc}                 @ 0210F388 0880bde8

@ ======================================================================
@ sub_0210F38C  [arm]  addr=0x0210F38C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210F2C8
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210F38C:
    .arm
    push     {r3, lr}                 @ 0210F38C 08402de9
    bl       sub_0210F2C8             @ 0210F390 ccffffeb
    cmp      r0, #0                   @ 0210F394 000050e3
    moveq    r0, #0                   @ 0210F398 0000a003
    ldrne    r1, [r0, #0x44]          @ 0210F39C 44109015
    orrne    r1, r1, #0x80000000      @ 0210F3A0 02118113
    strne    r1, [r0, #0x44]          @ 0210F3A4 44108015
    movne    r0, #1                   @ 0210F3A8 0100a013
    pop      {r3, pc}                 @ 0210F3AC 0880bde8

@ ======================================================================
@ sub_0210F3B0  [arm]  addr=0x0210F3B0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0210F3B0:
    .arm
    ldr      r0, [pc, #0x10]          @ 0210F3B0 10009fe5
    ldr      r0, [r0]                 @ 0210F3B4 000090e5
    cmp      r0, #0                   @ 0210F3B8 000050e3
    moveq    r0, #1                   @ 0210F3BC 0100a003
    movne    r0, #0                   @ 0210F3C0 0000a013
    bx       lr                       @ 0210F3C4 1eff2fe1
    .word    0x0223BB84          @ 0210F3C8

@ ======================================================================
@ sub_0210F3CC  [arm]  addr=0x0210F3CC size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_0210F7D0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210F3CC:
    .arm
    push     {r3, lr}                 @ 0210F3CC 08402de9
    bl       task_get_current         @ 0210F3D0 5aa7fdeb
    bl       sub_0210F7D0             @ 0210F3D4 fd0000eb
    pop      {r3, pc}                 @ 0210F3D8 0880bde8

@ ======================================================================
@ sub_0210F3DC  [arm]  addr=0x0210F3DC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, alloc_count_dec, heap_free
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210F3DC:
    .arm
    push     {r4, lr}                 @ 0210F3DC 10402de9
    bl       task_get_current         @ 0210F3E0 56a7fdeb
    ldr      r4, [r0, #0x48]          @ 0210F3E4 484090e5
    cmp      r4, #0                   @ 0210F3E8 000054e3
    beq      loc_0210F3F4             @ 0210F3EC 0000000a
    bl       alloc_count_dec          @ 0210F3F0 4eabfdeb
loc_0210F3F4:
    ldr      r0, [pc, #0x18]          @ 0210F3F4 18009fe5
    mov      r1, r4                   @ 0210F3F8 0410a0e1
    ldr      r0, [r0]                 @ 0210F3FC 000090e5
    bl       heap_free                @ 0210F400 bd64fceb
    ldr      r0, [pc, #0xc]           @ 0210F404 0c009fe5
    mov      r1, #0                   @ 0210F408 0010a0e3
    str      r1, [r0]                 @ 0210F40C 001080e5
    pop      {r4, pc}                 @ 0210F410 1080bde8
    .word    0x02173614          @ 0210F414
    .word    0x0223BB84          @ 0210F418

@ ======================================================================
@ sub_0210F41C  [arm]  addr=0x0210F41C size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: digimon_find_by_uid, mi_cpu_copy8, thunk_020AE190
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F41C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210F41C f04f2de9
    sub      sp, sp, #0xa4            @ 0210F420 a4d04de2
    mov      sl, r0                   @ 0210F424 00a0a0e1
    ldr      r7, [sl, #0x48]          @ 0210F428 48709ae5
    mov      r5, r1                   @ 0210F42C 0150a0e1
    add      r4, sl, #0x1c            @ 0210F430 1c408ae2
    ldm      r5!, {r0, r1, r2, r3}    @ 0210F434 0f00b5e8
    stm      r4!, {r0, r1, r2, r3}    @ 0210F438 0f00a4e8
    ldm      r5, {r0, r1, r2, r3}     @ 0210F43C 0f0095e8
    stm      r4, {r0, r1, r2, r3}     @ 0210F440 0f0084e8
    ldr      r0, [sl, #0x24]          @ 0210F444 24009ae5
    ldr      r1, [sl, #0x28]          @ 0210F448 28109ae5
    mov      r6, #0                   @ 0210F44C 0060a0e3
    bl       digimon_find_by_uid      @ 0210F450 957afeeb
    str      r0, [sl, #0x3c]          @ 0210F454 3c008ae5
    ldr      r0, [sl, #0x2c]          @ 0210F458 2c009ae5
    ldr      r1, [sl, #0x30]          @ 0210F45C 30109ae5
    bl       digimon_find_by_uid      @ 0210F460 917afeeb
    str      r0, [sl, #0x40]          @ 0210F464 40008ae5
    ldr      r0, [sl, #0x3c]          @ 0210F468 3c009ae5
    add      r1, r7, #0x3c            @ 0210F46C 3c1087e2
    mov      r2, #0x78                @ 0210F470 7820a0e3
    bl       mi_cpu_copy8             @ 0210F474 21e3fbeb
    ldr      r1, [sl, #0x40]          @ 0210F478 40109ae5
    add      r0, r7, #0x3c            @ 0210F47C 3c0087e2
    bl       thunk_020AE190           @ 0210F480 427bfeeb
    mov      r2, r6                   @ 0210F484 0620a0e1
    mvn      r1, #0                   @ 0210F488 0010e0e3

@ ======================================================================
@ sub_0210F48C  [arm]  addr=0x0210F48C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210F48C, resource_ref_acquire
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F48C:
    .arm
    add      r0, r7, r2, lsl #2       @ 0210F48C 020187e0
    add      r2, r2, #1               @ 0210F490 012082e2
    str      r1, [r0, #0xb4]          @ 0210F494 b41080e5
    cmp      r2, #6                   @ 0210F498 060052e3
    blt      sub_0210F48C             @ 0210F49C faffffba
    mov      r0, #0                   @ 0210F4A0 0000a0e3
    str      r1, [r7, #0xcc]          @ 0210F4A4 cc1087e5
    bl       resource_ref_acquire     @ 0210F4A8 1fe6fdeb
    mov      r4, #0x33                @ 0210F4AC 3340a0e3
    .thumb
loc_0210F4B0:
    movs     r4, r0                   @ 0210F4B0 0400
    b        loc_0210F7F6             @ 0210F4B2 a0e1

