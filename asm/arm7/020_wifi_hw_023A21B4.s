@ FILE 020_wifi_hw_023A21B4.s  addr=0x023A21B4-0x023A5C50  category=wifi_hw
@ Mostly: WiFi hardware access. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_023A21B4  [arm]  addr=0x023A21B4 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_023A21B4, sub_023A2230
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A21B4:
    .arm
    mov      r0, r4                   @ 023A21B4 0400a0e1
    bl       wifi_ram_read8           @ 023A21B8 63e6ffeb
    mov      r1, r0                   @ 023A21BC 0010a0e1
    mov      r0, sb                   @ 023A21C0 0900a0e1
    bl       wifi_ram_write8          @ 023A21C4 55e6ffeb
    add      sb, sb, #1               @ 023A21C8 019089e2
    add      r4, r4, #1               @ 023A21CC 014084e2
    add      r5, r5, #1               @ 023A21D0 015085e2
loc_023A21D4:
    ldrh     r1, [r6, #0xa0]          @ 023A21D4 b01ad6e1
    cmp      r5, r1                   @ 023A21D8 010055e1
    blo      sub_023A21B4             @ 023A21DC f4ffff3a
    ldrh     r0, [r6, #0xa2]          @ 023A21E0 b20ad6e1
    cmp      r0, #0                   @ 023A21E4 000050e3
    beq      sub_023A2230             @ 023A21E8 1000000a
    ldr      r0, [r6, #0x9c]          @ 023A21EC 9c0096e5
    cmp      r1, #0                   @ 023A21F0 000051e3
    add      r0, r0, r1               @ 023A21F4 010080e0
    sub      r5, r0, #1               @ 023A21F8 015040e2
    mov      r4, #0                   @ 023A21FC 0040a0e3
    bls      sub_023A2230             @ 023A2200 0a00009a
    b        loc_023A2224             @ 023A2204 060000ea

@ ======================================================================
@ sub_023A2208  [arm]  addr=0x023A2208 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_023A2208
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A2208:
    .arm
    mov      r0, r5                   @ 023A2208 0500a0e1
    bl       wifi_ram_read8           @ 023A220C 4ee6ffeb
    mov      r1, r0                   @ 023A2210 0010a0e1
    add      r0, r5, #1               @ 023A2214 010085e2
    bl       wifi_ram_write8          @ 023A2218 40e6ffeb
    add      r4, r4, #1               @ 023A221C 014084e2
    sub      r5, r5, #1               @ 023A2220 015045e2
loc_023A2224:
    ldrh     r0, [r6, #0xa0]          @ 023A2224 b00ad6e1
    cmp      r4, r0                   @ 023A2228 000054e1
    blo      sub_023A2208             @ 023A222C f5ffff3a

@ ======================================================================
@ sub_023A2230  [arm]  addr=0x023A2230 size=0x5C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A2230:
    .arm
    ldr      r0, [pc, #0x3c]          @ 023A2230 3c009fe5
    ldr      r0, [r0]                 @ 023A2234 000090e5
    add      r0, r0, #0x600           @ 023A2238 060c80e2
    ldrh     r0, [r0, #0x94]          @ 023A223C b409d0e1
    tst      r0, #4                   @ 023A2240 040010e3
    addne    r0, sb, #3               @ 023A2244 03008912
    bicne    r2, r0, #3               @ 023A2248 0320c013
    ldrne    r1, [pc, #0x30]          @ 023A224C 30109f15
    ldrne    r0, [pc, #0x30]          @ 023A2250 30009f15
    strhne   r1, [r2]                 @ 023A2254 b010c211
    strhne   r0, [r2, #2]             @ 023A2258 b200c211
    add      r0, sb, #0x1c            @ 023A225C 1c0089e2
    strh     fp, [r6, #0xa4]          @ 023A2260 b4bac6e1
    sub      r0, r0, sl               @ 023A2264 0a0040e0
    strh     r0, [r8, #0xa]           @ 023A2268 ba00c8e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A226C f84fbde8
    bx       lr                       @ 023A2270 1eff2fe1
    .word    0x0380FFF4          @ 023A2274
    .word    0x027F5F00          @ 023A2278
    .word    0x04808084          @ 023A227C | HW: WiFi hardware
    .word    0x0380FFF0          @ 023A2280
    .word    0x0000B6B8          @ 023A2284
    .word    0x00001D46          @ 023A2288

@ ======================================================================
@ sub_023A228C  [arm]  addr=0x023A228C size=0xEC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BA78, wifi_ram_write8
@   - Called from 0 known site(s)
@ ======================================================================
sub_023A228C:
    .arm
    push     {r4, r5, r6, lr}         @ 023A228C 70402de9
    ldr      r4, [pc, #0xd4]          @ 023A2290 d4409fe5
    ldr      r0, [r4]                 @ 023A2294 000094e5
    add      r5, r0, #0x344           @ 023A2298 d15f80e2
    ldr      r1, [r0, #0x4ac]         @ 023A229C ac1490e5
    ldrh     r2, [r5, #0xa0]          @ 023A22A0 b02ad5e1
    ldrh     r0, [r5, #0x96]          @ 023A22A4 b609d5e1
    add      r1, r1, #0x24            @ 023A22A8 241081e2
    cmp      r2, #0                   @ 023A22AC 000052e3
    add      r6, r1, r0               @ 023A22B0 006081e0
    beq      loc_023A22F8             @ 023A22B4 0f00000a
    ldrh     r0, [r5, #0xa2]          @ 023A22B8 b20ad5e1
    ldr      r1, [r5, #0x9c]          @ 023A22BC 9c1095e5
    tst      r0, #1                   @ 023A22C0 010010e3
    add      r0, r6, #0xa             @ 023A22C4 0a0086e2
    beq      loc_023A22F0             @ 023A22C8 0800000a
    sub      r0, r0, #1               @ 023A22CC 010040e2
    add      r2, r2, #2               @ 023A22D0 022082e2
    bl       sub_0239BA78             @ 023A22D4 e7e5ffeb
    ldrh     r1, [r4, #-4]            @ 023A22D8 b41054e1
    add      r0, r6, #9               @ 023A22DC 090086e2
    asr      r1, r1, #8               @ 023A22E0 4114a0e1
    and      r1, r1, #0xff            @ 023A22E4 ff1001e2
    bl       wifi_ram_write8          @ 023A22E8 0ce6ffeb
    b        loc_023A22F8             @ 023A22EC 010000ea
loc_023A22F0:
    add      r2, r2, #1               @ 023A22F0 012082e2
    bl       sub_0239BA78             @ 023A22F4 dfe5ffeb
loc_023A22F8:
    ldr      r4, [pc, #0x6c]          @ 023A22F8 6c409fe5
    ldrh     r2, [r5, #0x96]          @ 023A22FC b629d5e1
    ldr      r0, [r4]                 @ 023A2300 000094e5
    ldrh     r1, [r5, #0xa0]          @ 023A2304 b01ad5e1
    add      r2, r2, #0x26            @ 023A2308 262082e2
    ldr      r0, [r0, #0x4ac]         @ 023A230C ac0490e5
    add      r1, r2, r1               @ 023A2310 011082e0
    strh     r1, [r0, #0xa]           @ 023A2314 ba10c0e1
    ldrh     r1, [r5, #0xa0]          @ 023A2318 b01ad5e1
    add      r0, r6, #1               @ 023A231C 010086e2
    add      r1, r1, #8               @ 023A2320 081081e2
    and      r1, r1, #0xff            @ 023A2324 ff1001e2
    bl       wifi_ram_write8          @ 023A2328 fce5ffeb
    ldr      r0, [r4]                 @ 023A232C 000094e5
    add      r0, r0, #0x600           @ 023A2330 060c80e2
    ldrh     r0, [r0, #0x94]          @ 023A2334 b409d0e1
    tst      r0, #4                   @ 023A2338 040010e3
    ldrhne   r0, [r5, #0xa0]          @ 023A233C b00ad511
    addne    r1, r6, #0xd             @ 023A2340 0d108612
    addne    r0, r1, r0               @ 023A2344 00008110
    bicne    r2, r0, #3               @ 023A2348 0320c013
    ldrne    r1, [pc, #0x1c]          @ 023A234C 1c109f15
    ldrne    r0, [pc, #0x1c]          @ 023A2350 1c009f15
    strhne   r1, [r2]                 @ 023A2354 b010c211
    strhne   r0, [r2, #2]             @ 023A2358 b200c211
    mov      r0, #0                   @ 023A235C 0000a0e3
    strh     r0, [r5, #0xa4]          @ 023A2360 b40ac5e1
    pop      {r4, r5, r6, lr}         @ 023A2364 7040bde8
    bx       lr                       @ 023A2368 1eff2fe1
    .word    0x0380FFF4          @ 023A236C
    .word    0x0000B6B8          @ 023A2370
    .word    0x00001D46          @ 023A2374

@ ======================================================================
@ sub_023A2378  [arm]  addr=0x023A2378 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_023A2378:
    .arm
    ldr      r0, [pc, #0x24]          @ 023A2378 24009fe5
    ldr      r0, [r0]                 @ 023A237C 000090e5
    add      r1, r0, #0x500           @ 023A2380 051c80e2
    add      r0, r0, #0x100           @ 023A2384 010c80e2
    ldrh     r1, [r1, #0x3c]          @ 023A2388 bc13d1e1
    ldrh     r2, [r0, #0xa8]          @ 023A238C b82ad0e1
    rsb      r0, r1, #0x18            @ 023A2390 180061e2
    cmp      r2, r0                   @ 023A2394 000052e1
    movlt    r0, #1                   @ 023A2398 0100a0b3
    movge    r0, #0                   @ 023A239C 0000a0a3
    bx       lr                       @ 023A23A0 1eff2fe1
    .word    0x0380FFF4          @ 023A23A4

@ ======================================================================
@ sub_023A23A8  [arm]  addr=0x023A23A8 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, sub_023A2C9C
@   - Called from 3 known site(s)
@ ======================================================================
sub_023A23A8:
    .arm
    push     {r4, r5, r6, lr}         @ 023A23A8 70402de9
    ldr      r2, [pc, #0x68]          @ 023A23AC 68209fe5
    mov      r5, r1                   @ 023A23B0 0150a0e1
    ldr      r1, [r2]                 @ 023A23B4 001092e5
    mov      r6, r0                   @ 023A23B8 0060a0e1
    add      r0, r1, #0x188           @ 023A23BC 620f81e2
    mov      r1, #0x36                @ 023A23C0 3610a0e3
    bl       #0x33a86c8               @ 023A23C4 bf1840eb
    movs     r4, r0                   @ 023A23C8 0040b0e1
    bne      loc_023A23E0             @ 023A23CC 0300001a
    mov      r0, #2                   @ 023A23D0 0200a0e3
    bl       sub_0239BE6C             @ 023A23D4 a4e6ffeb
    mov      r0, r4                   @ 023A23D8 0400a0e1
    b        loc_023A2414             @ 023A23DC 0c0000ea
loc_023A23E0:
    ldr      r0, [pc, #0x38]          @ 023A23E0 38009fe5
    mov      r1, r6                   @ 023A23E4 0610a0e1
    strh     r0, [r4, #0xc]           @ 023A23E8 bc00c4e1
    add      r0, r4, #0x10            @ 023A23EC 100084e2
    bl       sub_023A2C9C             @ 023A23F0 290200eb
    strh     r5, [r4, #0x3c]          @ 023A23F4 bc53c4e1
    mov      r0, #2                   @ 023A23F8 0200a0e3
    strh     r0, [r4, #0x16]          @ 023A23FC b601c4e1
    add      r0, r0, #0x1c            @ 023A2400 1c0080e2
    strh     r0, [r4, #0x22]          @ 023A2404 b202c4e1
    mov      r0, #0xa0                @ 023A2408 a000a0e3
    strh     r0, [r4, #0x24]          @ 023A240C b402c4e1
    add      r0, r4, #0x10            @ 023A2410 100084e2
loc_023A2414:
    pop      {r4, r5, r6, lr}         @ 023A2414 7040bde8
    bx       lr                       @ 023A2418 1eff2fe1
    .word    0x0380FFF4          @ 023A241C
    .word    0x0000FFFF          @ 023A2420

@ ======================================================================
@ sub_023A2424  [arm]  addr=0x023A2424 size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, sub_023A2C9C, sub_023A2D50, sub_023A2DC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A2424:
    .arm
    push     {r4, r5, r6, lr}         @ 023A2424 70402de9
    ldr      r1, [pc, #0x94]          @ 023A2428 94109fe5
    mov      r6, r0                   @ 023A242C 0060a0e1
    ldr      r2, [r1]                 @ 023A2430 002091e5
    mov      r1, #0x5e                @ 023A2434 5e10a0e3
    add      r0, r2, #0x188           @ 023A2438 620f82e2
    add      r5, r2, #0x344           @ 023A243C d15f82e2
    bl       #0x33a86c8               @ 023A2440 a01840eb
    movs     r4, r0                   @ 023A2444 0040b0e1
    bne      loc_023A245C             @ 023A2448 0300001a
    mov      r0, #2                   @ 023A244C 0200a0e3
    bl       sub_0239BE6C             @ 023A2450 85e6ffeb
    mov      r0, r4                   @ 023A2454 0400a0e1
    b        loc_023A24BC             @ 023A2458 170000ea
loc_023A245C:
    ldr      r0, [pc, #0x64]          @ 023A245C 64009fe5
    mov      r1, r6                   @ 023A2460 0610a0e1
    strh     r0, [r4, #0xc]           @ 023A2464 bc00c4e1
    add      r0, r4, #0x10            @ 023A2468 100084e2
    bl       sub_023A2C9C             @ 023A246C 0a0200eb
    ldrh     r1, [r5, #0x7c]          @ 023A2470 bc17d5e1
    add      r0, r4, #0x40            @ 023A2474 400084e2
    strh     r1, [r4, #0x3c]          @ 023A2478 bc13c4e1
    ldrh     r1, [r5, #0x70]          @ 023A247C b017d5e1
    strh     r1, [r4, #0x3e]          @ 023A2480 be13c4e1
    bl       sub_023A2D50             @ 023A2484 310200eb
    mov      r5, r0                   @ 023A2488 0050a0e1
    add      r0, r4, #0x40            @ 023A248C 400084e2
    add      r0, r0, r5               @ 023A2490 050080e0
    bl       sub_023A2DC0             @ 023A2494 490200eb
    add      r0, r5, r0               @ 023A2498 000085e0
    add      r0, r0, #4               @ 023A249C 040080e2
    strh     r0, [r4, #0x16]          @ 023A24A0 b601c4e1
    ldrh     r1, [r4, #0x16]          @ 023A24A4 b611d4e1
    mov      r0, #0                   @ 023A24A8 0000a0e3
    add      r1, r1, #0x1c            @ 023A24AC 1c1081e2
    strh     r1, [r4, #0x22]          @ 023A24B0 b212c4e1
    strh     r0, [r4, #0x24]          @ 023A24B4 b402c4e1
    add      r0, r4, #0x10            @ 023A24B8 100084e2
loc_023A24BC:
    pop      {r4, r5, r6, lr}         @ 023A24BC 7040bde8
    bx       lr                       @ 023A24C0 1eff2fe1
    .word    0x0380FFF4          @ 023A24C4
    .word    0x0000FFFF          @ 023A24C8

@ ======================================================================
@ sub_023A24CC  [arm]  addr=0x023A24CC size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, sub_023A2C9C, sub_0239AF1C, sub_023A2D50, sub_023A2DC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A24CC:
    .arm
    push     {r4, r5, r6, lr}         @ 023A24CC 70402de9
    ldr      r1, [pc, #0xa0]          @ 023A24D0 a0109fe5
    mov      r6, r0                   @ 023A24D4 0060a0e1
    ldr      r2, [r1]                 @ 023A24D8 002091e5
    mov      r1, #0x64                @ 023A24DC 6410a0e3
    add      r0, r2, #0x188           @ 023A24E0 620f82e2
    add      r5, r2, #0x344           @ 023A24E4 d15f82e2
    bl       #0x33a86c8               @ 023A24E8 761840eb
    movs     r4, r0                   @ 023A24EC 0040b0e1
    bne      loc_023A2504             @ 023A24F0 0300001a
    mov      r0, #2                   @ 023A24F4 0200a0e3
    bl       sub_0239BE6C             @ 023A24F8 5be6ffeb
    mov      r0, r4                   @ 023A24FC 0400a0e1
    b        loc_023A2570             @ 023A2500 1a0000ea
loc_023A2504:
    ldr      r0, [pc, #0x70]          @ 023A2504 70009fe5
    mov      r1, r6                   @ 023A2508 0610a0e1
    strh     r0, [r4, #0xc]           @ 023A250C bc00c4e1
    add      r0, r4, #0x10            @ 023A2510 100084e2
    bl       sub_023A2C9C             @ 023A2514 e00100eb
    ldrh     r1, [r5, #0x7c]          @ 023A2518 bc17d5e1
    add      r0, r4, #0x40            @ 023A251C 400084e2
    strh     r1, [r4, #0x3c]          @ 023A2520 bc13c4e1
    ldrh     r2, [r5, #0x70]          @ 023A2524 b027d5e1
    add      r1, r5, #0x82            @ 023A2528 821085e2
    strh     r2, [r4, #0x3e]          @ 023A252C be23c4e1
    bl       sub_0239AF1C             @ 023A2530 79e2ffeb
    add      r0, r4, #0x46            @ 023A2534 460084e2
    bl       sub_023A2D50             @ 023A2538 040200eb
    mov      r5, r0                   @ 023A253C 0050a0e1
    add      r0, r4, #0x46            @ 023A2540 460084e2
    add      r0, r0, r5               @ 023A2544 050080e0
    bl       sub_023A2DC0             @ 023A2548 1c0200eb
    add      r0, r5, r0               @ 023A254C 000085e0
    add      r0, r0, #0xa             @ 023A2550 0a0080e2
    strh     r0, [r4, #0x16]          @ 023A2554 b601c4e1
    ldrh     r1, [r4, #0x16]          @ 023A2558 b611d4e1
    mov      r0, #0x20                @ 023A255C 2000a0e3
    add      r1, r1, #0x1c            @ 023A2560 1c1081e2
    strh     r1, [r4, #0x22]          @ 023A2564 b212c4e1
    strh     r0, [r4, #0x24]          @ 023A2568 b402c4e1
    add      r0, r4, #0x10            @ 023A256C 100084e2
loc_023A2570:
    pop      {r4, r5, r6, lr}         @ 023A2570 7040bde8
    bx       lr                       @ 023A2574 1eff2fe1
    .word    0x0380FFF4          @ 023A2578
    .word    0x0000FFFF          @ 023A257C

@ ======================================================================
@ sub_023A2580  [arm]  addr=0x023A2580 size=0x124  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, sub_0239CC88, sub_0239CE18, sub_023A2C9C, sub_023A2DC0, wifi_ram_read8, wifi_ram_write8, thunk_023A26E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A2580:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 023A2580 f8432de9
    ldr      r3, [pc, #0x164]         @ 023A2584 64319fe5
    mov      r7, r1                   @ 023A2588 0170a0e1
    ldr      r1, [r3]                 @ 023A258C 001093e5
    mov      r8, r0                   @ 023A2590 0080a0e1
    add      r0, r1, #0x188           @ 023A2594 620f81e2
    mov      r1, #0x60                @ 023A2598 6010a0e3
    mov      r6, r2                   @ 023A259C 0260a0e1
    mov      sb, #0                   @ 023A25A0 0090a0e3
    bl       #0x33a86c8               @ 023A25A4 471840eb
    movs     r4, r0                   @ 023A25A8 0040b0e1
    bne      loc_023A25C0             @ 023A25AC 0300001a
    mov      r0, #2                   @ 023A25B0 0200a0e3
    bl       sub_0239BE6C             @ 023A25B4 2ce6ffeb
    mov      r0, r4                   @ 023A25B8 0400a0e1
    b        loc_023A26E8             @ 023A25BC 490000ea
loc_023A25C0:
    ldr      r0, [pc, #0x12c]         @ 023A25C0 2c019fe5
    cmp      r7, #0                   @ 023A25C4 000057e3
    strh     r0, [r4, #0xc]           @ 023A25C8 bc00c4e1
    bne      loc_023A25E4             @ 023A25CC 0400001a
    mov      r0, r8                   @ 023A25D0 0800a0e1
    bl       sub_0239CC88             @ 023A25D4 abe9ffeb
    movs     r5, r0                   @ 023A25D8 0050b0e1
    moveq    r7, #0x13                @ 023A25DC 1370a003
    b        loc_023A25E8             @ 023A25E0 000000ea
loc_023A25E4:
    mov      r5, sb                   @ 023A25E4 0950a0e1
loc_023A25E8:
    mov      r0, r8                   @ 023A25E8 0800a0e1
    bl       sub_0239CE18             @ 023A25EC 09eaffeb
    mov      r1, r0                   @ 023A25F0 0010a0e1
    add      r0, r4, #0x10            @ 023A25F4 100084e2
    bl       sub_023A2C9C             @ 023A25F8 a70100eb
    ldr      r0, [pc, #0xec]          @ 023A25FC ec009fe5
    cmp      r5, #0                   @ 023A2600 000055e3
    ldr      r0, [r0]                 @ 023A2604 000090e5
    add      r0, r0, #0x300           @ 023A2608 030c80e2
    ldrh     r0, [r0, #0xc0]          @ 023A260C b00cd0e1
    strh     r0, [r4, #0x3c]          @ 023A2610 bc03c4e1
    strh     r7, [r4, #0x3e]          @ 023A2614 be73c4e1
    strh     r5, [r4, #0x40]          @ 023A2618 b054c4e1
    ldrhne   r0, [r4, #0x40]          @ 023A261C b004d411
    orrne    r0, r0, #0xc000          @ 023A2620 03098013
    strhne   r0, [r4, #0x40]          @ 023A2624 b004c411
    add      r0, r4, #0x42            @ 023A2628 420084e2
    bl       sub_023A2DC0             @ 023A262C e30100eb
    add      r0, r0, #6               @ 023A2630 060080e2
    strh     r0, [r4, #0x16]          @ 023A2634 b601c4e1
    ldrh     r1, [r4, #0x16]          @ 023A2638 b611d4e1
    mov      r0, #0x10                @ 023A263C 1000a0e3
    add      r1, r1, #0x1c            @ 023A2640 1c1081e2
    strh     r1, [r4, #0x22]          @ 023A2644 b212c4e1
    strh     r0, [r4, #0x24]          @ 023A2648 b402c4e1
    ldrh     r0, [r4, #0x22]          @ 023A264C b202d4e1
    add      r1, r4, #0x24            @ 023A2650 241084e2
    cmp      r6, #0                   @ 023A2654 000056e3
    add      r8, r1, r0               @ 023A2658 008081e0
    beq      loc_023A26CC             @ 023A265C 1a00000a
    add      r0, r6, #1               @ 023A2660 010086e2
    bl       wifi_ram_read8           @ 023A2664 38e5ffeb
    mov      sb, r0                   @ 023A2668 0090a0e1
    mov      r0, r6                   @ 023A266C 0600a0e1
    bl       wifi_ram_read8           @ 023A2670 35e5ffeb
    mov      r1, r0                   @ 023A2674 0010a0e1
    mov      r0, r8                   @ 023A2678 0800a0e1
    bl       wifi_ram_write8          @ 023A267C 27e5ffeb
    add      r0, r8, #1               @ 023A2680 010088e2
    and      r1, sb, #0xff            @ 023A2684 ff1009e2
    add      r8, r8, #2               @ 023A2688 028088e2
    bl       wifi_ram_write8          @ 023A268C 23e5ffeb
    cmp      sb, #0                   @ 023A2690 000059e3
    mov      r7, #0                   @ 023A2694 0070a0e3
    bls      thunk_023A26E4           @ 023A2698 1100009a
    add      r5, r6, #2               @ 023A269C 025086e2
    b        loc_023A26C0             @ 023A26A0 060000ea

@ ======================================================================
@ sub_023A26A4  [arm]  addr=0x023A26A4 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_023A26A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A26A4:
    .arm
    add      r0, r5, r7               @ 023A26A4 070085e0
    bl       wifi_ram_read8           @ 023A26A8 27e5ffeb
    mov      r1, r0                   @ 023A26AC 0010a0e1
    mov      r0, r8                   @ 023A26B0 0800a0e1
    bl       wifi_ram_write8          @ 023A26B4 19e5ffeb
    add      r7, r7, #1               @ 023A26B8 017087e2
    add      r8, r8, #1               @ 023A26BC 018088e2
loc_023A26C0:
    cmp      r7, sb                   @ 023A26C0 090057e1
    blo      sub_023A26A4             @ 023A26C4 f6ffff3a
    b        thunk_023A26E4           @ 023A26C8 050000ea
loc_023A26CC:
    mov      r0, r8                   @ 023A26CC 0800a0e1
    mov      r1, sb                   @ 023A26D0 0910a0e1
    bl       wifi_ram_write8          @ 023A26D4 11e5ffeb
    mov      r1, sb                   @ 023A26D8 0910a0e1
    add      r0, r8, #1               @ 023A26DC 010088e2
    bl       wifi_ram_write8          @ 023A26E0 0ee5ffeb

@ ======================================================================
@ thunk_023A26E4  [arm]  addr=0x023A26E4 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023A26E4:
    .arm
    add      r0, r4, #0x10            @ 023A26E4 100084e2
loc_023A26E8:
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 023A26E8 f843bde8
    bx       lr                       @ 023A26EC 1eff2fe1
    .word    0x0380FFF4          @ 023A26F0
    .word    0x0000FFFF          @ 023A26F4

@ ======================================================================
@ sub_023A26F8  [arm]  addr=0x023A26F8 size=0x110  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, sub_0239CC88, sub_0239CE18, sub_023A2C9C, sub_023A2DC0, wifi_ram_read8, wifi_ram_write8
@   - Called from 0 known site(s)
@ ======================================================================
sub_023A26F8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 023A26F8 f8432de9
    ldr      r3, [pc, #0x150]         @ 023A26FC 50319fe5
    mov      r6, r1                   @ 023A2700 0160a0e1
    ldr      r1, [r3]                 @ 023A2704 001093e5
    mov      r7, r0                   @ 023A2708 0070a0e1
    add      r0, r1, #0x188           @ 023A270C 620f81e2
    mov      r1, #0x60                @ 023A2710 6010a0e3
    mov      r5, r2                   @ 023A2714 0250a0e1
    mov      r8, #0                   @ 023A2718 0080a0e3
    bl       #0x33a86c8               @ 023A271C e91740eb
    movs     r4, r0                   @ 023A2720 0040b0e1
    bne      loc_023A2738             @ 023A2724 0300001a
    mov      r0, #2                   @ 023A2728 0200a0e3
    bl       sub_0239BE6C             @ 023A272C cee5ffeb
    mov      r0, r4                   @ 023A2730 0400a0e1
    b        loc_023A284C             @ 023A2734 440000ea
loc_023A2738:
    ldr      r0, [pc, #0x118]         @ 023A2738 18019fe5
    cmp      r6, #0                   @ 023A273C 000056e3
    strh     r0, [r4, #0xc]           @ 023A2740 bc00c4e1
    bne      loc_023A275C             @ 023A2744 0400001a
    mov      r0, r7                   @ 023A2748 0700a0e1
    bl       sub_0239CC88             @ 023A274C 4de9ffeb
    movs     sb, r0                   @ 023A2750 0090b0e1
    moveq    r6, #0x13                @ 023A2754 1360a003
    b        loc_023A2760             @ 023A2758 000000ea
loc_023A275C:
    mov      sb, r8                   @ 023A275C 0890a0e1
loc_023A2760:
    mov      r0, r7                   @ 023A2760 0700a0e1
    bl       sub_0239CE18             @ 023A2764 abe9ffeb
    mov      r1, r0                   @ 023A2768 0010a0e1
    add      r0, r4, #0x10            @ 023A276C 100084e2
    bl       sub_023A2C9C             @ 023A2770 490100eb
    ldr      r0, [pc, #0xd8]          @ 023A2774 d8009fe5
    orr      r2, sb, #0xc000          @ 023A2778 032989e3
    ldr      r1, [r0]                 @ 023A277C 001090e5
    add      r0, r4, #0x42            @ 023A2780 420084e2
    add      r1, r1, #0x300           @ 023A2784 031c81e2
    ldrh     r1, [r1, #0xc0]          @ 023A2788 b01cd1e1
    strh     r1, [r4, #0x3c]          @ 023A278C bc13c4e1
    strh     r6, [r4, #0x3e]          @ 023A2790 be63c4e1
    strh     r2, [r4, #0x40]          @ 023A2794 b024c4e1
    bl       sub_023A2DC0             @ 023A2798 880100eb
    add      r0, r0, #6               @ 023A279C 060080e2
    strh     r0, [r4, #0x16]          @ 023A27A0 b601c4e1
    ldrh     r1, [r4, #0x16]          @ 023A27A4 b611d4e1
    mov      r0, #0x30                @ 023A27A8 3000a0e3
    add      r1, r1, #0x1c            @ 023A27AC 1c1081e2
    strh     r1, [r4, #0x22]          @ 023A27B0 b212c4e1
    strh     r0, [r4, #0x24]          @ 023A27B4 b402c4e1
    ldrh     r0, [r4, #0x22]          @ 023A27B8 b202d4e1
    add      r1, r4, #0x24            @ 023A27BC 241084e2
    cmp      r5, #0                   @ 023A27C0 000055e3
    add      r7, r1, r0               @ 023A27C4 007081e0
    beq      loc_023A2830             @ 023A27C8 1800000a
    add      r0, r5, #1               @ 023A27CC 010085e2
    bl       wifi_ram_read8           @ 023A27D0 dde4ffeb
    mov      r8, r0                   @ 023A27D4 0080a0e1
    mov      r0, r5                   @ 023A27D8 0500a0e1
    bl       wifi_ram_read8           @ 023A27DC dae4ffeb
    mov      r1, r0                   @ 023A27E0 0010a0e1
    mov      r0, r7                   @ 023A27E4 0700a0e1
    bl       wifi_ram_write8          @ 023A27E8 cce4ffeb
    add      r0, r7, #1               @ 023A27EC 010087e2
    and      r1, r8, #0xff            @ 023A27F0 ff1008e2
    bl       wifi_ram_write8          @ 023A27F4 c9e4ffeb
    add      r7, r7, #2               @ 023A27F8 027087e2
    mov      r6, #0                   @ 023A27FC 0060a0e3
    add      r5, r5, #2               @ 023A2800 025085e2
    b        loc_023A2824             @ 023A2804 060000ea

@ ======================================================================
@ sub_023A2808  [arm]  addr=0x023A2808 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_023A2808
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A2808:
    .arm
    add      r0, r5, r6               @ 023A2808 060085e0
    bl       wifi_ram_read8           @ 023A280C cee4ffeb
    mov      r1, r0                   @ 023A2810 0010a0e1
    mov      r0, r7                   @ 023A2814 0700a0e1
    bl       wifi_ram_write8          @ 023A2818 c0e4ffeb
    add      r7, r7, #1               @ 023A281C 017087e2
    add      r6, r6, #1               @ 023A2820 016086e2
loc_023A2824:
    cmp      r6, r8                   @ 023A2824 080056e1
    blo      sub_023A2808             @ 023A2828 f6ffff3a
    b        loc_023A2848             @ 023A282C 050000ea
loc_023A2830:
    mov      r0, r7                   @ 023A2830 0700a0e1
    mov      r1, r8                   @ 023A2834 0810a0e1
    bl       wifi_ram_write8          @ 023A2838 b8e4ffeb
    mov      r1, r8                   @ 023A283C 0810a0e1
    add      r0, r7, #1               @ 023A2840 010087e2
    bl       wifi_ram_write8          @ 023A2844 b5e4ffeb
loc_023A2848:
    add      r0, r4, #0x10            @ 023A2848 100084e2
loc_023A284C:
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 023A284C f843bde8
    bx       lr                       @ 023A2850 1eff2fe1
    .word    0x0380FFF4          @ 023A2854
    .word    0x0000FFFF          @ 023A2858

@ ======================================================================
@ sub_023A285C  [arm]  addr=0x023A285C size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BE6C, sub_023A2C9C, sub_023A2D50, sub_023A2DC0
@   - Called from 0 known site(s)
@ ======================================================================
sub_023A285C:
    .arm
    push     {r3, r4, r5, lr}         @ 023A285C 38402de9
    ldr      r1, [pc, #0x78]          @ 023A2860 78109fe5
    mov      r4, r0                   @ 023A2864 0040a0e1
    ldr      r0, [r1]                 @ 023A2868 000091e5
    mov      r1, #0x5a                @ 023A286C 5a10a0e3
    add      r0, r0, #0x188           @ 023A2870 620f80e2
    bl       #0x33a86c8               @ 023A2874 931740eb
    movs     r5, r0                   @ 023A2878 0050b0e1
    bne      loc_023A2890             @ 023A287C 0300001a
    mov      r0, #2                   @ 023A2880 0200a0e3
    bl       sub_0239BE6C             @ 023A2884 78e5ffeb
    mov      r0, r5                   @ 023A2888 0500a0e1
    b        loc_023A28D8             @ 023A288C 110000ea
loc_023A2890:
    ldr      r2, [pc, #0x4c]          @ 023A2890 4c209fe5
    mov      r1, r4                   @ 023A2894 0410a0e1
    add      r0, r5, #0x10            @ 023A2898 100085e2
    strh     r2, [r5, #0xc]           @ 023A289C bc20c5e1
    bl       sub_023A2C9C             @ 023A28A0 fd0000eb
    add      r0, r5, #0x3c            @ 023A28A4 3c0085e2
    bl       sub_023A2D50             @ 023A28A8 280100eb
    mov      r4, r0                   @ 023A28AC 0040a0e1
    add      r0, r5, #0x3c            @ 023A28B0 3c0085e2
    add      r0, r0, r4               @ 023A28B4 040080e0
    bl       sub_023A2DC0             @ 023A28B8 400100eb
    add      r0, r4, r0               @ 023A28BC 000084e0
    strh     r0, [r5, #0x16]          @ 023A28C0 b601c5e1
    add      r0, r0, #0x1c            @ 023A28C4 1c0080e2
    strh     r0, [r5, #0x22]          @ 023A28C8 b202c5e1
    mov      r0, #0x40                @ 023A28CC 4000a0e3
    strh     r0, [r5, #0x24]          @ 023A28D0 b402c5e1
    add      r0, r5, #0x10            @ 023A28D4 100085e2
loc_023A28D8:
    pop      {r3, r4, r5, lr}         @ 023A28D8 3840bde8
    bx       lr                       @ 023A28DC 1eff2fe1
    .word    0x0380FFF4          @ 023A28E0
    .word    0x0000FFFF          @ 023A28E4

@ ======================================================================
@ sub_023A28E8  [arm]  addr=0x023A28E8 size=0x1A8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023A2378, sub_0239BE6C, sub_023A2C9C, sub_023A2D50, sub_023A2DC0, wifi_ram_write8
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A28E8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 023A28E8 f0472de9
    ldr      r8, [pc, #0x1f4]         @ 023A28EC f4819fe5
    mov      r5, r0                   @ 023A28F0 0050a0e1
    ldr      r0, [r8]                 @ 023A28F4 000098e5
    mov      r6, #0                   @ 023A28F8 0060a0e3
    add      r4, r0, #0x344           @ 023A28FC d14f80e2
    bl       sub_023A2378             @ 023A2900 9cfeffeb
    cmp      r0, #0                   @ 023A2904 000050e3
    moveq    r0, r6                   @ 023A2908 0600a001
    beq      loc_023A2AE0             @ 023A290C 7300000a
    ldr      r0, [r8]                 @ 023A2910 000098e5
    ldrh     r1, [r4, #0xa0]          @ 023A2914 b01ad4e1
    add      r0, r0, #0x188           @ 023A2918 620f80e2
    add      r1, r1, #0x78            @ 023A291C 781081e2
    bl       #0x33a86c8               @ 023A2920 681740eb
    movs     r7, r0                   @ 023A2924 0070b0e1
    bne      loc_023A293C             @ 023A2928 0300001a
    mov      r0, #2                   @ 023A292C 0200a0e3
    bl       sub_0239BE6C             @ 023A2930 4de5ffeb
    mov      r0, r7                   @ 023A2934 0700a0e1
    b        loc_023A2AE0             @ 023A2938 680000ea
loc_023A293C:
    ldr      r0, [pc, #0x1a8]         @ 023A293C a8019fe5
    mov      r1, r5                   @ 023A2940 0510a0e1
    strh     r0, [r7, #0xc]           @ 023A2944 bc00c7e1
    add      r0, r7, #0x10            @ 023A2948 100087e2
    bl       sub_023A2C9C             @ 023A294C d20000eb
    ldrh     r1, [r4, #0x6e]          @ 023A2950 be16d4e1
    add      r0, r7, #0x48            @ 023A2954 480087e2
    strh     r1, [r7, #0x44]          @ 023A2958 b414c7e1
    ldrh     r1, [r4, #0x7c]          @ 023A295C bc17d4e1
    strh     r1, [r7, #0x46]          @ 023A2960 b614c7e1
    bl       sub_023A2D50             @ 023A2964 f90000eb
    mov      r4, r0                   @ 023A2968 0040a0e1
    add      r0, r7, #0x48            @ 023A296C 480087e2
    add      r0, r0, r4               @ 023A2970 040080e0
    bl       sub_023A2DC0             @ 023A2974 110100eb
    add      sb, r4, r0               @ 023A2978 009084e0
    add      r0, r7, #0x48            @ 023A297C 480087e2
    add      r4, r0, sb               @ 023A2980 094080e0
    mov      r0, r4                   @ 023A2984 0400a0e1
    mov      r1, #3                   @ 023A2988 0310a0e3
    bl       wifi_ram_write8          @ 023A298C 63e4ffeb
    add      r0, r4, #1               @ 023A2990 010084e2
    mov      r1, #1                   @ 023A2994 0110a0e3
    bl       wifi_ram_write8          @ 023A2998 60e4ffeb
    ldr      r1, [r8]                 @ 023A299C 001098e5
    add      r0, r4, #2               @ 023A29A0 020084e2
    add      r1, r1, #0x300           @ 023A29A4 031c81e2
    ldrh     r1, [r1, #0xbe]          @ 023A29A8 be1bd1e1
    and      r1, r1, #0xff            @ 023A29AC ff1001e2
    bl       wifi_ram_write8          @ 023A29B0 5ae4ffeb
    ldr      r1, [r8]                 @ 023A29B4 001098e5
    add      sb, sb, #3               @ 023A29B8 039089e2
    add      r0, r7, #0x48            @ 023A29BC 480087e2
    add      r5, r0, sb               @ 023A29C0 095080e0
    add      r4, r1, #0x344           @ 023A29C4 d14f81e2
    add      sl, r1, #0x31c           @ 023A29C8 c7af81e2
    mov      r0, r5                   @ 023A29CC 0500a0e1
    mov      r1, #0xdd                @ 023A29D0 dd10a0e3
    bl       wifi_ram_write8          @ 023A29D4 51e4ffeb
    ldr      r1, [r8]                 @ 023A29D8 001098e5
    add      r0, r5, #1               @ 023A29DC 010085e2
    add      r1, r1, #0x300           @ 023A29E0 031c81e2
    ldrh     r1, [r1, #0xe4]          @ 023A29E4 b41ed1e1
    add      r1, r1, #8               @ 023A29E8 081081e2
    and      r1, r1, #0xff            @ 023A29EC ff1001e2
    bl       wifi_ram_write8          @ 023A29F0 4ae4ffeb
    add      r0, r5, #2               @ 023A29F4 020085e2
    mov      r1, r6                   @ 023A29F8 0610a0e1
    bl       wifi_ram_write8          @ 023A29FC 47e4ffeb
    add      r0, r5, #3               @ 023A2A00 030085e2
    mov      r1, #9                   @ 023A2A04 0910a0e3
    bl       wifi_ram_write8          @ 023A2A08 44e4ffeb
    add      r0, r5, #4               @ 023A2A0C 040085e2
    mov      r1, #0xbf                @ 023A2A10 bf10a0e3
    bl       wifi_ram_write8          @ 023A2A14 41e4ffeb
    add      r0, r5, #5               @ 023A2A18 050085e2
    mov      r1, r6                   @ 023A2A1C 0610a0e1
    bl       wifi_ram_write8          @ 023A2A20 3ee4ffeb
    ldrh     r1, [sl, #0x20]          @ 023A2A24 b012dae1
    add      r0, r5, #6               @ 023A2A28 060085e2
    and      r1, r1, #0xff            @ 023A2A2C ff1001e2
    bl       wifi_ram_write8          @ 023A2A30 3ae4ffeb
    ldrh     r1, [sl, #0x20]          @ 023A2A34 b012dae1
    add      r0, r5, #7               @ 023A2A38 070085e2
    asr      r1, r1, #8               @ 023A2A3C 4114a0e1
    and      r1, r1, #0xff            @ 023A2A40 ff1001e2
    bl       wifi_ram_write8          @ 023A2A44 35e4ffeb
    ldrh     r8, [r8, #-4]            @ 023A2A48 b48058e1
    add      r0, r5, #8               @ 023A2A4C 080085e2
    and      r1, r8, #0xff            @ 023A2A50 ff1008e2
    bl       wifi_ram_write8          @ 023A2A54 31e4ffeb
    lsr      r1, r8, #8               @ 023A2A58 2814a0e1
    add      r0, r5, #9               @ 023A2A5C 090085e2
    and      r1, r1, #0xff            @ 023A2A60 ff1001e2
    bl       wifi_ram_write8          @ 023A2A64 2de4ffeb
    ldrh     r0, [r4, #0xa0]          @ 023A2A68 b00ad4e1
    add      sl, r6, #0xa             @ 023A2A6C 0aa086e2
    cmp      r0, #0                   @ 023A2A70 000050e3
    beq      loc_023A2ABC             @ 023A2A74 1000000a
    ldrh     r0, [r4, #0xa2]          @ 023A2A78 b20ad4e1
    ldr      r6, [r4, #0x9c]          @ 023A2A7C 9c6094e5
    tst      r0, #1                   @ 023A2A80 010010e3
    addne    r6, r6, #1               @ 023A2A84 01608612
    mov      r8, #0                   @ 023A2A88 0080a0e3
    b        loc_023A2AB0             @ 023A2A8C 070000ea

@ ======================================================================
@ sub_023A2A90  [arm]  addr=0x023A2A90 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_023A2A90
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A2A90:
    .arm
    mov      r0, r6                   @ 023A2A90 0600a0e1
    bl       wifi_ram_read8           @ 023A2A94 2ce4ffeb
    mov      r1, r0                   @ 023A2A98 0010a0e1
    add      r0, r5, sl               @ 023A2A9C 0a0085e0
    bl       wifi_ram_write8          @ 023A2AA0 1ee4ffeb
    add      sl, sl, #1               @ 023A2AA4 01a08ae2
    add      r6, r6, #1               @ 023A2AA8 016086e2
    add      r8, r8, #1               @ 023A2AAC 018088e2
loc_023A2AB0:
    ldrh     r0, [r4, #0xa0]          @ 023A2AB0 b00ad4e1
    cmp      r8, r0                   @ 023A2AB4 000058e1
    blo      sub_023A2A90             @ 023A2AB8 f4ffff3a
loc_023A2ABC:
    add      r0, sb, sl               @ 023A2ABC 0a0089e0
    add      r0, r0, #0xc             @ 023A2AC0 0c0080e2
    strh     r0, [r7, #0x16]          @ 023A2AC4 b601c7e1
    ldrh     r1, [r7, #0x16]          @ 023A2AC8 b611d7e1
    mov      r0, #0x50                @ 023A2ACC 5000a0e3
    add      r1, r1, #0x1c            @ 023A2AD0 1c1081e2
    strh     r1, [r7, #0x22]          @ 023A2AD4 b212c7e1
    strh     r0, [r7, #0x24]          @ 023A2AD8 b402c7e1
    add      r0, r7, #0x10            @ 023A2ADC 100087e2
loc_023A2AE0:
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 023A2AE0 f047bde8
    bx       lr                       @ 023A2AE4 1eff2fe1
    .word    0x0380FFF4          @ 023A2AE8
    .word    0x0000FFFF          @ 023A2AEC

@ ======================================================================
@ sub_023A2AF0  [arm]  addr=0x023A2AF0 size=0xC0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023A2378, sub_0239BE6C, sub_023A2C9C, wifi_ram_write8
@   - Called from 3 known site(s)
@ ======================================================================
sub_023A2AF0:
    .arm
    push     {r4, r5, r6, lr}         @ 023A2AF0 70402de9
    mov      r6, r0                   @ 023A2AF4 0060a0e1
    mov      r5, r1                   @ 023A2AF8 0150a0e1
    cmp      r2, #0                   @ 023A2AFC 000052e3
    beq      loc_023A2B14             @ 023A2B00 0300000a
    bl       sub_023A2378             @ 023A2B04 1bfeffeb
    cmp      r0, #0                   @ 023A2B08 000050e3
    moveq    r0, #0                   @ 023A2B0C 0000a003
    beq      loc_023A2BA0             @ 023A2B10 2200000a
loc_023A2B14:
    ldr      r0, [pc, #0x8c]          @ 023A2B14 8c009fe5
    add      r1, r5, #0x3d            @ 023A2B18 3d1085e2
    ldr      r0, [r0]                 @ 023A2B1C 000090e5
    add      r0, r0, #0x188           @ 023A2B20 620f80e2
    bl       #0x33a86c8               @ 023A2B24 e71640eb
    movs     r4, r0                   @ 023A2B28 0040b0e1
    bne      loc_023A2B40             @ 023A2B2C 0300001a
    mov      r0, #2                   @ 023A2B30 0200a0e3
    bl       sub_0239BE6C             @ 023A2B34 cce4ffeb
    mov      r0, r4                   @ 023A2B38 0400a0e1
    b        loc_023A2BA0             @ 023A2B3C 170000ea
loc_023A2B40:
    ldr      r2, [pc, #0x64]          @ 023A2B40 64209fe5
    mov      r1, r6                   @ 023A2B44 0610a0e1
    add      r0, r4, #0x10            @ 023A2B48 100084e2
    strh     r2, [r4, #0xc]           @ 023A2B4C bc20c4e1
    bl       sub_023A2C9C             @ 023A2B50 510000eb
    cmp      r5, #0                   @ 023A2B54 000055e3
    beq      loc_023A2B80             @ 023A2B58 0800000a
    add      r0, r4, #0x42            @ 023A2B5C 420084e2
    mov      r1, #0x10                @ 023A2B60 1010a0e3
    bl       wifi_ram_write8          @ 023A2B64 ede3ffeb
    add      r0, r4, #0x43            @ 023A2B68 430084e2
    and      r1, r5, #0xff            @ 023A2B6C ff1005e2
    bl       wifi_ram_write8          @ 023A2B70 eae3ffeb
    add      r0, r5, #2               @ 023A2B74 020085e2
    lsl      r0, r0, #0x10            @ 023A2B78 0008a0e1
    lsr      r5, r0, #0x10            @ 023A2B7C 2058a0e1
loc_023A2B80:
    add      r0, r5, #6               @ 023A2B80 060085e2
    strh     r0, [r4, #0x16]          @ 023A2B84 b601c4e1
    ldrh     r1, [r4, #0x16]          @ 023A2B88 b611d4e1
    mov      r0, #0xb0                @ 023A2B8C b000a0e3
    add      r1, r1, #0x1c            @ 023A2B90 1c1081e2
    strh     r1, [r4, #0x22]          @ 023A2B94 b212c4e1
    strh     r0, [r4, #0x24]          @ 023A2B98 b402c4e1
    add      r0, r4, #0x10            @ 023A2B9C 100084e2
loc_023A2BA0:
    pop      {r4, r5, r6, lr}         @ 023A2BA0 7040bde8
    bx       lr                       @ 023A2BA4 1eff2fe1
    .word    0x0380FFF4          @ 023A2BA8
    .word    0x0000FFFF          @ 023A2BAC

@ ======================================================================
@ sub_023A2BB0  [arm]  addr=0x023A2BB0 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023A2378, sub_0239BE6C, sub_023A2C9C
@   - Called from 7 known site(s)
@ ======================================================================
sub_023A2BB0:
    .arm
    push     {r4, r5, r6, lr}         @ 023A2BB0 70402de9
    mov      r6, r0                   @ 023A2BB4 0060a0e1
    mov      r5, r1                   @ 023A2BB8 0150a0e1
    cmp      r2, #0                   @ 023A2BBC 000052e3
    beq      loc_023A2BD4             @ 023A2BC0 0300000a
    bl       sub_023A2378             @ 023A2BC4 ebfdffeb
    cmp      r0, #0                   @ 023A2BC8 000050e3
    moveq    r0, #0                   @ 023A2BCC 0000a003
    beq      loc_023A2C34             @ 023A2BD0 1700000a
loc_023A2BD4:
    ldr      r0, [pc, #0x60]          @ 023A2BD4 60009fe5
    mov      r1, #0x36                @ 023A2BD8 3610a0e3
    ldr      r0, [r0]                 @ 023A2BDC 000090e5
    add      r0, r0, #0x188           @ 023A2BE0 620f80e2
    bl       #0x33a86c8               @ 023A2BE4 b71640eb
    movs     r4, r0                   @ 023A2BE8 0040b0e1
    bne      loc_023A2C00             @ 023A2BEC 0300001a
    mov      r0, #2                   @ 023A2BF0 0200a0e3
    bl       sub_0239BE6C             @ 023A2BF4 9ce4ffeb
    mov      r0, r4                   @ 023A2BF8 0400a0e1
    b        loc_023A2C34             @ 023A2BFC 0c0000ea
loc_023A2C00:
    ldr      r0, [pc, #0x38]          @ 023A2C00 38009fe5
    mov      r1, r6                   @ 023A2C04 0610a0e1
    strh     r0, [r4, #0xc]           @ 023A2C08 bc00c4e1
    add      r0, r4, #0x10            @ 023A2C0C 100084e2
    bl       sub_023A2C9C             @ 023A2C10 210000eb
    strh     r5, [r4, #0x3c]          @ 023A2C14 bc53c4e1
    mov      r0, #2                   @ 023A2C18 0200a0e3
    strh     r0, [r4, #0x16]          @ 023A2C1C b601c4e1
    add      r0, r0, #0x1c            @ 023A2C20 1c0080e2
    strh     r0, [r4, #0x22]          @ 023A2C24 b202c4e1
    mov      r0, #0xc0                @ 023A2C28 c000a0e3
    strh     r0, [r4, #0x24]          @ 023A2C2C b402c4e1
    add      r0, r4, #0x10            @ 023A2C30 100084e2
loc_023A2C34:
    pop      {r4, r5, r6, lr}         @ 023A2C34 7040bde8
    bx       lr                       @ 023A2C38 1eff2fe1
    .word    0x0380FFF4          @ 023A2C3C
    .word    0x0000FFFF          @ 023A2C40

@ ======================================================================
@ sub_023A2C44  [arm]  addr=0x023A2C44 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239AF38
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A2C44:
    .arm
    push     {r3, lr}                 @ 023A2C44 08402de9
    ldr      ip, [pc, #0x48]          @ 023A2C48 48c09fe5
    mov      r2, #0                   @ 023A2C4C 0020a0e3
    ldr      r3, [ip]                 @ 023A2C50 00309ce5
    mov      r1, #0x14                @ 023A2C54 1410a0e3
    ldr      r3, [r3, #0x45c]         @ 023A2C58 5c3493e5
    orr      r0, r0, #0xc000          @ 023A2C5C 030980e3
    strh     r2, [r3]                 @ 023A2C60 b020c3e1
    strh     r2, [r3, #2]             @ 023A2C64 b220c3e1
    strh     r2, [r3, #4]             @ 023A2C68 b420c3e1
    strh     r1, [r3, #0xa]           @ 023A2C6C ba10c3e1
    mov      r1, #0xa4                @ 023A2C70 a410a0e3
    strh     r1, [r3, #0xc]           @ 023A2C74 bc10c3e1
    strh     r0, [r3, #0xe]           @ 023A2C78 be00c3e1
    ldr      r2, [ip]                 @ 023A2C7C 00209ce5
    add      r0, r3, #0x10            @ 023A2C80 100083e2
    add      r1, r2, #0x3a8           @ 023A2C84 ea1f82e2
    add      r2, r2, #0x324           @ 023A2C88 c92f82e2
    bl       sub_0239AF38             @ 023A2C8C a9e0ffeb
    pop      {r3, lr}                 @ 023A2C90 0840bde8
    bx       lr                       @ 023A2C94 1eff2fe1
    .word    0x0380FFF4          @ 023A2C98

@ ======================================================================
@ sub_023A2C9C  [arm]  addr=0x023A2C9C size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239B3B0, sub_0239AF6C
@   - Called from 9 known site(s)
@ ======================================================================
sub_023A2C9C:
    .arm
    push     {r3, r4, r5, lr}         @ 023A2C9C 38402de9
    mov      r5, r0                   @ 023A2CA0 0050a0e1
    mov      r4, r1                   @ 023A2CA4 0140a0e1
    mov      r1, r5                   @ 023A2CA8 0510a0e1
    mov      r0, #0                   @ 023A2CAC 0000a0e3
    mov      r2, #0x2c                @ 023A2CB0 2c20a0e3
    bl       #0x33ae608               @ 023A2CB4 532e40eb
    bl       sub_0239B3B0             @ 023A2CB8 bce1ffeb
    strh     r0, [r5, #0x10]          @ 023A2CBC b001c5e1
    ldr      r0, [pc, #0x1c]          @ 023A2CC0 1c009fe5
    mov      r1, r4                   @ 023A2CC4 0410a0e1
    ldr      r3, [r0]                 @ 023A2CC8 003090e5
    add      r0, r5, #0x18            @ 023A2CCC 180085e2
    add      r2, r3, #0x324           @ 023A2CD0 c92f83e2
    add      r3, r3, #0x3a8           @ 023A2CD4 ea3f83e2
    bl       sub_0239AF6C             @ 023A2CD8 a3e0ffeb
    pop      {r3, r4, r5, lr}         @ 023A2CDC 3840bde8
    bx       lr                       @ 023A2CE0 1eff2fe1
    .word    0x0380FFF4          @ 023A2CE4

@ ======================================================================
@ sub_023A2CE8  [arm]  addr=0x023A2CE8 size=0x68  category=unknown
@   - Contains a loop
@   - Calls: sub_0239B2AC
@   - Called from 5 known site(s)
@ ======================================================================
sub_023A2CE8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023A2CE8 f8402de9
    ldr      r2, [pc, #0x58]          @ 023A2CEC 58209fe5
    mov      r7, r0                   @ 023A2CF0 0070a0e1
    ldr      r0, [r2]                 @ 023A2CF4 000092e5
    mov      r6, r1                   @ 023A2CF8 0160a0e1
    ldr      r5, [r0, #0x1a0]         @ 023A2CFC a05190e5
    mvn      r4, #0                   @ 023A2D00 0040e0e3
    b        loc_023A2D38             @ 023A2D04 0b0000ea
loc_023A2D08:
    ldrh     r0, [r5, #0x24]          @ 023A2D08 b402d5e1
    cmp      r0, r6                   @ 023A2D0C 060050e1
    bne      loc_023A2D2C             @ 023A2D10 0500001a
    mov      r1, r7                   @ 023A2D14 0710a0e1
    add      r0, r5, #0x28            @ 023A2D18 280085e2
    bl       sub_0239B2AC             @ 023A2D1C 62e1ffeb
    cmp      r0, #0                   @ 023A2D20 000050e3
    movne    r0, #1                   @ 023A2D24 0100a013
    bne      loc_023A2D44             @ 023A2D28 0500001a
loc_023A2D2C:
    mov      r0, r5                   @ 023A2D2C 0500a0e1
    bl       #0x33a88d8               @ 023A2D30 e81640eb
    mov      r5, r0                   @ 023A2D34 0050a0e1
loc_023A2D38:
    cmp      r5, r4                   @ 023A2D38 040055e1
    bne      loc_023A2D08             @ 023A2D3C f1ffff1a
    mov      r0, #0                   @ 023A2D40 0000a0e3
loc_023A2D44:
    pop      {r3, r4, r5, r6, r7, lr} @ 023A2D44 f840bde8
    bx       lr                       @ 023A2D48 1eff2fe1
    .word    0x0380FFF4          @ 023A2D4C

@ ======================================================================
@ sub_023A2D50  [arm]  addr=0x023A2D50 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_write8
@   - Called from 4 known site(s)
@ ======================================================================
sub_023A2D50:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 023A2D50 f0412de9
    ldr      r1, [pc, #0x60]          @ 023A2D54 60109fe5
    mov      r7, #0                   @ 023A2D58 0070a0e3
    ldr      r1, [r1]                 @ 023A2D5C 001091e5
    mov      r8, r0                   @ 023A2D60 0080a0e1
    add      r4, r1, #0x344           @ 023A2D64 d14f81e2
    ldrh     r6, [r4, #0x1e]          @ 023A2D68 be61d4e1
    mov      r1, r7                   @ 023A2D6C 0710a0e1
    bl       wifi_ram_write8          @ 023A2D70 6ae3ffeb
    add      r0, r8, #1               @ 023A2D74 010088e2
    and      r1, r6, #0xff            @ 023A2D78 ff1006e2
    bl       wifi_ram_write8          @ 023A2D7C 67e3ffeb
    add      r5, r7, #2               @ 023A2D80 025087e2
    add      r4, r4, #0x20            @ 023A2D84 204084e2
    b        loc_023A2DA8             @ 023A2D88 060000ea

@ ======================================================================
@ sub_023A2D8C  [arm]  addr=0x023A2D8C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_023A2D8C
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A2D8C:
    .arm
    add      r0, r4, r7               @ 023A2D8C 070084e0
    bl       wifi_ram_read8           @ 023A2D90 6de3ffeb
    mov      r1, r0                   @ 023A2D94 0010a0e1
    add      r0, r8, r5               @ 023A2D98 050088e0
    bl       wifi_ram_write8          @ 023A2D9C 5fe3ffeb
    add      r5, r5, #1               @ 023A2DA0 015085e2
    add      r7, r7, #1               @ 023A2DA4 017087e2
loc_023A2DA8:
    cmp      r7, r6                   @ 023A2DA8 060057e1
    blo      sub_023A2D8C             @ 023A2DAC f6ffff3a
    mov      r0, r5                   @ 023A2DB0 0500a0e1
    pop      {r4, r5, r6, r7, r8, lr} @ 023A2DB4 f041bde8
    bx       lr                       @ 023A2DB8 1eff2fe1
    .word    0x0380FFF4          @ 023A2DBC

@ ======================================================================
@ sub_023A2DC0  [arm]  addr=0x023A2DC0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_write8
@   - Called from 7 known site(s)
@ ======================================================================
sub_023A2DC0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 023A2DC0 f8432de9
    ldr      r2, [pc, #0x80]          @ 023A2DC4 80209fe5
    mov      r1, #1                   @ 023A2DC8 0110a0e3
    ldr      r2, [r2]                 @ 023A2DCC 002092e5
    mov      sb, r0                   @ 023A2DD0 0090a0e1
    add      r6, r2, #0x344           @ 023A2DD4 d16f82e2
    mov      r8, #0                   @ 023A2DD8 0080a0e3
    bl       wifi_ram_write8          @ 023A2DDC 4fe3ffeb
    ldr      r4, [pc, #0x68]          @ 023A2DE0 68409fe5
    add      r7, r8, #2               @ 023A2DE4 027088e2
    mov      r5, #1                   @ 023A2DE8 0150a0e3

@ ======================================================================
@ sub_023A2DEC  [arm]  addr=0x023A2DEC size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_write8, sub_023A2DEC
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A2DEC:
    .arm
    ldrh     r0, [r6, #0x62]          @ 023A2DEC b206d6e1
    tst      r0, r5, lsl r8           @ 023A2DF0 150810e1
    beq      loc_023A2E24             @ 023A2DF4 0a00000a
    ldrh     r0, [r6, #0x60]          @ 023A2DF8 b006d6e1
    tst      r0, r5, lsl r8           @ 023A2DFC 150810e1
    lsl      r0, r8, #1               @ 023A2E00 8800a0e1
    ldrh     r1, [r4, r0]             @ 023A2E04 b01094e1
    add      r0, sb, r7               @ 023A2E08 070089e0
    beq      loc_023A2E18             @ 023A2E0C 0100000a
    orr      r1, r1, #0x80            @ 023A2E10 801081e3
    b        loc_023A2E18             @ 023A2E14 ffffffea
loc_023A2E18:
    and      r1, r1, #0xff            @ 023A2E18 ff1001e2
    bl       wifi_ram_write8          @ 023A2E1C 3fe3ffeb
    add      r7, r7, #1               @ 023A2E20 017087e2
loc_023A2E24:
    add      r8, r8, #1               @ 023A2E24 018088e2
    cmp      r8, #0x10                @ 023A2E28 100058e3
    blo      sub_023A2DEC             @ 023A2E2C eeffff3a
    sub      r1, r7, #2               @ 023A2E30 021047e2
    add      r0, sb, #1               @ 023A2E34 010089e2
    and      r1, r1, #0xff            @ 023A2E38 ff1001e2
    bl       wifi_ram_write8          @ 023A2E3C 37e3ffeb
    mov      r0, r7                   @ 023A2E40 0700a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 023A2E44 f843bde8
    bx       lr                       @ 023A2E48 1eff2fe1
    .word    0x0380FFF4          @ 023A2E4C
    .word    0x027F5F20          @ 023A2E50

@ ======================================================================
@ sub_023A2E54  [arm]  addr=0x023A2E54 size=0x31C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239C6DC, sub_0239CDB8, sub_023A2CE8, sub_023A23A8, sub_023A2BB0, wifi_hw_023A1DA0, wifi_hw_0239CB1C, sub_0239CE58 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_023A2E54:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 023A2E54 f8432de9
    ldr      r0, [pc, #0x304]         @ 023A2E58 04039fe5
    ldr      r4, [r0]                 @ 023A2E5C 004090e5
    add      r7, r4, #0x17c           @ 023A2E60 5f7f84e2
    ldr      r5, [r7, #0x48]          @ 023A2E64 485097e5
    add      r1, r4, #4               @ 023A2E68 041084e2
    cmn      r5, #1                   @ 023A2E6C 010075e3
    add      r0, r4, #0x31c           @ 023A2E70 c70f84e2
    add      r6, r4, #0x344           @ 023A2E74 d16f84e2
    add      r1, r1, #0x400           @ 023A2E78 011b81e2
    beq      loc_023A315C             @ 023A2E7C b600000a
    ldrh     r3, [r5, #0x24]          @ 023A2E80 b432d5e1
    mov      r2, #0                   @ 023A2E84 0020a0e3
    lsl      r3, r3, #0x17            @ 023A2E88 833ba0e1
    lsrs     r3, r3, #0x1f            @ 023A2E8C a33fb0e1
    beq      loc_023A2E9C             @ 023A2E90 0100000a
    ldrh     r3, [r5, #0x34]          @ 023A2E94 b433d5e1
    b        loc_023A2EA0             @ 023A2E98 000000ea
loc_023A2E9C:
    ldrh     r3, [r5, #0x28]          @ 023A2E9C b832d5e1
loc_023A2EA0:
    tst      r3, #1                   @ 023A2EA0 010013e3
    ldrh     r3, [r6, #8]             @ 023A2EA4 b830d6e1
    movne    r2, #1                   @ 023A2EA8 0120a013
    cmp      r3, #0x40                @ 023A2EAC 400053e3
    beq      loc_023A2EF8             @ 023A2EB0 1000000a
    ldrh     r0, [r0, #0x1e]          @ 023A2EB4 be01d0e1
    lsl      r0, r0, #0x17            @ 023A2EB8 800ba0e1
    lsrs     r0, r0, #0x1f            @ 023A2EBC a00fb0e1
    cmpne    r2, #0                   @ 023A2EC0 00005213
    beq      loc_023A2EE8             @ 023A2EC4 0700000a
    cmp      r3, #0x20                @ 023A2EC8 200053e3
    ldrheq   r0, [r6, #0x12]          @ 023A2ECC b201d601
    cmpeq    r0, #1                   @ 023A2ED0 01005003
    bne      loc_023A2EE8             @ 023A2ED4 0300001a
    ldrh     r0, [r1]                 @ 023A2ED8 b000d1e1
    and      r0, r0, #0xf0            @ 023A2EDC f00000e2
    cmp      r0, #0x30                @ 023A2EE0 300050e3
    bne      loc_023A2EF8             @ 023A2EE4 0300001a
loc_023A2EE8:
    mov      r1, r5                   @ 023A2EE8 0510a0e1
    add      r0, r7, #0x48            @ 023A2EEC 480087e2
    bl       #0x33a8760               @ 023A2EF0 1a1640eb
    b        loc_023A315C             @ 023A2EF4 980000ea
loc_023A2EF8:
    cmp      r2, #0                   @ 023A2EF8 000052e3
    ldrne    r0, [r4, #0x56c]         @ 023A2EFC 6c059415
    mov      sb, #1                   @ 023A2F00 0190a0e3
    addne    r0, r0, #1               @ 023A2F04 01008012
    strne    r0, [r4, #0x56c]         @ 023A2F08 6c058415
    ldreq    r0, [r4, #0x568]         @ 023A2F0C 68059405
    addeq    r0, r0, #1               @ 023A2F10 01008002
    streq    r0, [r4, #0x568]         @ 023A2F14 68058405
    ldrh     r0, [r5, #0x18]          @ 023A2F18 b801d5e1
    ldr      r2, [r4, #0x564]         @ 023A2F1C 642594e5
    and      r1, r0, #0xf0            @ 023A2F20 f01000e2
    asr      r0, r1, #3               @ 023A2F24 c101a0e1
    add      r0, r1, r0, lsr #28      @ 023A2F28 200e81e0
    asr      r0, r0, #4               @ 023A2F2C 4002a0e1
    sub      r0, r0, #1               @ 023A2F30 010040e2
    add      r0, r2, r0               @ 023A2F34 000082e0
    str      r0, [r4, #0x564]         @ 023A2F38 640584e5
    ldrh     r2, [r6, #0xc]           @ 023A2F3C bc20d6e1
    cmp      r2, #1                   @ 023A2F40 010052e3
    beq      loc_023A2F58             @ 023A2F44 0300000a
    cmp      r2, #2                   @ 023A2F48 020052e3
    cmpne    r2, #3                   @ 023A2F4C 03005213
    beq      loc_023A3028             @ 023A2F50 3400000a
    b        loc_023A30D0             @ 023A2F54 5d0000ea
loc_023A2F58:
    ldrh     r0, [r5, #0x24]          @ 023A2F58 b402d5e1
    tst      r0, #1                   @ 023A2F5C 010010e3
    bne      loc_023A30D0             @ 023A2F60 5a00001a
    add      r0, r5, #0x2e            @ 023A2F64 2e0085e2
    bl       sub_0239C6DC             @ 023A2F68 dbe5ffeb
    mov      r8, r0                   @ 023A2F6C 0080a0e1
    cmp      r8, #0xff                @ 023A2F70 ff0058e3
    beq      loc_023A2F84             @ 023A2F74 0200000a
    bl       sub_0239CDB8             @ 023A2F78 8ee7ffeb
    cmp      r0, #0x40                @ 023A2F7C 400050e3
    beq      loc_023A2FE8             @ 023A2F80 1800000a
loc_023A2F84:
    mov      r0, r8                   @ 023A2F84 0800a0e1
    bl       sub_0239CDB8             @ 023A2F88 8ae7ffeb
    cmp      r0, #0x30                @ 023A2F8C 300050e3
    add      r0, r5, #0x2e            @ 023A2F90 2e0085e2
    bne      loc_023A2FB8             @ 023A2F94 0700001a
    mov      r1, #0xa0                @ 023A2F98 a010a0e3
    bl       sub_023A2CE8             @ 023A2F9C 51ffffeb
    cmp      r0, #0                   @ 023A2FA0 000050e3
    bne      loc_023A30D0             @ 023A2FA4 4900001a
    add      r0, r5, #0x2e            @ 023A2FA8 2e0085e2
    mov      r1, #7                   @ 023A2FAC 0710a0e3
    bl       sub_023A23A8             @ 023A2FB0 fcfcffeb
    b        loc_023A2FD8             @ 023A2FB4 070000ea
loc_023A2FB8:
    mov      r1, #0xc0                @ 023A2FB8 c010a0e3
    bl       sub_023A2CE8             @ 023A2FBC 49ffffeb
    cmp      r0, #0                   @ 023A2FC0 000050e3
    bne      loc_023A30D0             @ 023A2FC4 4100001a
    add      r0, r5, #0x2e            @ 023A2FC8 2e0085e2
    mov      r1, #7                   @ 023A2FCC 0710a0e3
    mov      r2, #1                   @ 023A2FD0 0120a0e3
    bl       sub_023A2BB0             @ 023A2FD4 f5feffeb
loc_023A2FD8:
    cmp      r0, #0                   @ 023A2FD8 000050e3
    beq      loc_023A30D0             @ 023A2FDC 3b00000a
    bl       wifi_hw_023A1DA0         @ 023A2FE0 6efbffeb
    b        loc_023A30D0             @ 023A2FE4 390000ea
loc_023A2FE8:
    ldrh     r1, [r5, #0x24]          @ 023A2FE8 b412d5e1
    lsl      r0, r8, #0x10            @ 023A2FEC 0808a0e1
    lsl      r1, r1, #0x13            @ 023A2FF0 8119a0e1
    lsr      r0, r0, #0x10            @ 023A2FF4 2008a0e1
    lsr      r1, r1, #0x1f            @ 023A2FF8 a11fa0e1
    bl       wifi_hw_0239CB1C         @ 023A2FFC c6e6ffeb
    mov      r0, r8                   @ 023A3000 0800a0e1
    bl       sub_0239CE58             @ 023A3004 93e7ffeb
    ldrh     r1, [r5, #0x3a]          @ 023A3008 ba13d5e1
    cmp      r1, r0                   @ 023A300C 000051e1
    ldreq    r0, [r4, #0x57c]         @ 023A3010 7c059405
    addeq    r0, r0, #1               @ 023A3014 01008002
    streq    r0, [r4, #0x57c]         @ 023A3018 7c058405
    beq      loc_023A30D0             @ 023A301C 2b00000a
    add      r0, r5, #0x28            @ 023A3020 280085e2
    b        loc_023A30C4             @ 023A3024 260000ea
loc_023A3028:
    ldrh     r1, [r5, #0x24]          @ 023A3028 b412d5e1
    tst      r1, #1                   @ 023A302C 010011e3
    bne      loc_023A30D0             @ 023A3030 2600001a
    ldrh     r0, [r6, #0xe]           @ 023A3034 be00d6e1
    cmp      r0, #0                   @ 023A3038 000050e3
    beq      loc_023A309C             @ 023A303C 1600000a
    tst      r1, #0x2000              @ 023A3040 020a11e3
    bne      loc_023A309C             @ 023A3044 1400001a
    ldrh     r0, [r5, #0x28]          @ 023A3048 b802d5e1
    tst      r0, #1                   @ 023A304C 010010e3
    ldrhne   r1, [r6, #0x8e]          @ 023A3050 be18d611
    ldrne    r0, [pc, #0x10c]         @ 023A3054 0c019f15
    andne    r0, r1, r0               @ 023A3058 00000110
    strhne   r0, [r6, #0x8e]          @ 023A305C be08c611
    bne      loc_023A3078             @ 023A3060 0400001a
    cmp      r2, #3                   @ 023A3064 030052e3
    ldrhne   r1, [r6, #0x8e]          @ 023A3068 be18d611
    ldrne    r0, [pc, #0xf8]          @ 023A306C f8009f15
    andne    r0, r1, r0               @ 023A3070 00000110
    strhne   r0, [r6, #0x8e]          @ 023A3074 be08c611
loc_023A3078:
    ldrh     r0, [r6, #0x8e]          @ 023A3078 be08d6e1
    cmp      r0, #0                   @ 023A307C 000050e3
    ldrheq   r0, [r7, #0x20]          @ 023A3080 b002d701
    cmpeq    r0, #0                   @ 023A3084 00005003
    ldrheq   r0, [r7, #0x2c]          @ 023A3088 bc02d701
    cmpeq    r0, #0                   @ 023A308C 00005003
    bne      loc_023A309C             @ 023A3090 0100001a
    mov      r0, #1                   @ 023A3094 0100a0e3
    bl       wifi_hw_0239AB0C         @ 023A3098 9bdeffeb
loc_023A309C:
    ldrh     r8, [r6, #0x88]          @ 023A309C b888d6e1
    mov      r0, r8                   @ 023A30A0 0800a0e1
    bl       sub_0239CE58             @ 023A30A4 6be7ffeb
    ldrh     r1, [r5, #0x3a]          @ 023A30A8 ba13d5e1
    cmp      r1, r0                   @ 023A30AC 000051e1
    ldreq    r0, [r4, #0x57c]         @ 023A30B0 7c059405
    addeq    r0, r0, #1               @ 023A30B4 01008002
    streq    r0, [r4, #0x57c]         @ 023A30B8 7c058405
    beq      loc_023A30D0             @ 023A30BC 0300000a
    add      r0, r5, #0x2e            @ 023A30C0 2e0085e2
loc_023A30C4:
    add      r1, r5, #0x34            @ 023A30C4 341085e2
    bl       sub_0239AF1C             @ 023A30C8 93dfffeb
    mov      sb, #0                   @ 023A30CC 0090a0e3
loc_023A30D0:
    cmp      sb, #0                   @ 023A30D0 000059e3
    bne      loc_023A3138             @ 023A30D4 1700001a
    lsl      r0, r8, #0x10            @ 023A30D8 0808a0e1
    lsr      r0, r0, #0x10            @ 023A30DC 2008a0e1
    strh     r0, [r5, #0x12]          @ 023A30E0 b201c5e1
    ldrh     r1, [r5, #0x22]          @ 023A30E4 b212d5e1
    and      r1, r1, #0xff            @ 023A30E8 ff1001e2
    bl       wifi_hw_0239CAFC         @ 023A30EC 82e6ffeb
    ldrh     r1, [r5, #0x3a]          @ 023A30F0 ba13d5e1
    mov      r0, r8                   @ 023A30F4 0800a0e1
    bl       sub_0239CC24             @ 023A30F8 c9e6ffeb
    mov      r0, r8                   @ 023A30FC 0800a0e1
    bl       sub_0239CC64             @ 023A3100 d7e6ffeb
    ldrh     r1, [r5, #0x20]          @ 023A3104 b012d5e1
    mov      r0, #0x180               @ 023A3108 060da0e3
    sub      r1, r1, #0x18            @ 023A310C 181041e2
    strh     r1, [r5, #0x16]          @ 023A3110 b611c5e1
    strh     r0, [r5, #0xc]           @ 023A3114 bc00c5e1
    ldrh     r0, [r5, #0x16]          @ 023A3118 b601d5e1
    mov      r1, r5                   @ 023A311C 0510a0e1
    add      r0, r0, #0x2d            @ 023A3120 2d0080e2
    lsr      r2, r0, #1               @ 023A3124 a020a0e1
    add      r0, r7, #0x48            @ 023A3128 480087e2
    strh     r2, [r5, #0xe]           @ 023A312C be20c5e1
    bl       #0x33a8ba0               @ 023A3130 9a1640eb
    b        loc_023A3144             @ 023A3134 020000ea
loc_023A3138:
    mov      r1, r5                   @ 023A3138 0510a0e1
    add      r0, r7, #0x48            @ 023A313C 480087e2
    bl       #0x33a8760               @ 023A3140 861540eb
loc_023A3144:
    ldrh     r0, [r7, #0x50]          @ 023A3144 b005d7e1
    cmp      r0, #0                   @ 023A3148 000050e3
    beq      loc_023A315C             @ 023A314C 0200000a
    mov      r0, #2                   @ 023A3150 0200a0e3
    mov      r1, #6                   @ 023A3154 0610a0e3
    bl       #0x33a83f4               @ 023A3158 a51440eb
loc_023A315C:
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 023A315C f843bde8
    bx       lr                       @ 023A3160 1eff2fe1
    .word    0x0380FFF4          @ 023A3164
    .word    0x0000FFFE          @ 023A3168
    .word    0x0000FFFD          @ 023A316C

@ ======================================================================
@ wifi_hw_023A3170  [arm]  addr=0x023A3170 size=0x190  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0239B2AC, sub_0239CC64
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_023A3170:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 023A3170 f0412de9
    ldr      r1, [pc, #0x174]         @ 023A3174 74119fe5
    mov      r7, r0                   @ 023A3178 0070a0e1
    ldr      r0, [r1]                 @ 023A317C 000091e5
    mov      r8, #1                   @ 023A3180 0180a0e3
    add      r5, r0, #0x344           @ 023A3184 d15f80e2
    ldrh     r1, [r5, #8]             @ 023A3188 b810d5e1
    add      r0, r0, #0xdc            @ 023A318C dc0080e2
    cmp      r1, #0x40                @ 023A3190 400051e3
    add      r6, r0, #0x400           @ 023A3194 016b80e2
    mov      r4, #0                   @ 023A3198 0040a0e3
    movne    r0, r8                   @ 023A319C 0800a011
    bne      loc_023A32E8             @ 023A31A0 5000001a
    add      r0, r7, #0x1e            @ 023A31A4 1e0087e2
    add      r1, r5, #0x64            @ 023A31A8 641085e2
    bl       sub_0239B2AC             @ 023A31AC 3ee0ffeb
    cmp      r0, #0                   @ 023A31B0 000050e3
    beq      loc_023A31CC             @ 023A31B4 0400000a
    add      r0, r7, #0x24            @ 023A31B8 240087e2
    add      r1, r5, #0x82            @ 023A31BC 821085e2
    bl       sub_0239B2AC             @ 023A31C0 39e0ffeb
    cmp      r0, #0                   @ 023A31C4 000050e3
    bne      loc_023A31D4             @ 023A31C8 0100001a
loc_023A31CC:
    mov      r0, #1                   @ 023A31CC 0100a0e3
    b        loc_023A32E8             @ 023A31D0 440000ea
loc_023A31D4:
    ldrh     r0, [r5, #0x6a]          @ 023A31D4 ba06d5e1
    ldrh     r1, [r7, #0x2e]          @ 023A31D8 be12d7e1
    lsl      r0, r8, r0               @ 023A31DC 1800a0e1
    lsl      r0, r0, #0x10            @ 023A31E0 0008a0e1
    tst      r1, r0, lsr #16          @ 023A31E4 200811e1
    strheq   r4, [r6, #6]             @ 023A31E8 b640c601
    movne    r0, #0x2000              @ 023A31EC 020aa013
    strhne   r0, [r6, #6]             @ 023A31F0 b600c611
    ldr      r0, [pc, #0xf8]          @ 023A31F4 f8009fe5 | HW: WiFi hardware
    ldrh     r0, [r0]                 @ 023A31F8 b000d0e1
    tst      r0, #0x8000              @ 023A31FC 020910e3
    lslne    r0, r0, #0x11            @ 023A3200 8008a011
    lsrne    r0, r0, #0x10            @ 023A3204 2008a011
    addne    r0, r0, #0x4800000       @ 023A3208 12058012
    addne    r0, r0, #0x4000          @ 023A320C 01098012
    ldrhne   r0, [r0, #4]             @ 023A3210 b400d011
    cmpne    r0, #0                   @ 023A3214 00005013
    ldrhne   r0, [r6, #6]             @ 023A3218 b600d611
    orrne    r0, r0, #0x4000          @ 023A321C 01098013
    strhne   r0, [r6, #6]             @ 023A3220 b600c611
    ldrh     r0, [r5, #0x88]          @ 023A3224 b808d5e1
    bl       sub_0239CC64             @ 023A3228 8de6ffeb
    ldrh     r0, [r7, #0x10]          @ 023A322C b001d7e1
    sub      r5, r7, #0x10            @ 023A3230 105047e2
    sub      r0, r0, #0x1c            @ 023A3234 1c0040e2
    strh     r0, [r7, #6]             @ 023A3238 b600c7e1
    ldrh     r0, [r7, #6]             @ 023A323C b600d7e1
    ldr      r1, [pc, #0xb0]          @ 023A3240 b0109fe5
    add      r0, r0, #0x31            @ 023A3244 310080e2
    lsr      r0, r0, #1               @ 023A3248 a000a0e1
    ldrh     r2, [r5, #0x3e]          @ 023A324C be23d5e1
    strh     r1, [r5, #0xc]           @ 023A3250 bc10c5e1
    strh     r0, [r5, #0xe]           @ 023A3254 be00c5e1
    mov      r7, #0                   @ 023A3258 0070a0e3
    b        loc_023A3270             @ 023A325C 030000ea
loc_023A3260:
    lsl      r0, r2, #0xf             @ 023A3260 8207a0e1
    tst      r2, #1                   @ 023A3264 010012e3
    addne    r7, r7, #1               @ 023A3268 01708712
    lsr      r2, r0, #0x10            @ 023A326C 2028a0e1
loc_023A3270:
    cmp      r2, #0                   @ 023A3270 000052e3
    bne      loc_023A3260             @ 023A3274 f9ffff1a
    mov      r0, #0x1000000           @ 023A3278 0104a0e3
    bl       #0x33abc84               @ 023A327C 802240eb
    ldr      r1, [pc, #0x74]          @ 023A3280 74109fe5 | HW: WiFi hardware
    ldrh     r2, [r6, #8]             @ 023A3284 b820d6e1
    ldrh     ip, [r1]                 @ 023A3288 b0c0d1e1 | HW: WiFi hardware
    ldrh     r3, [r1, #4]             @ 023A328C b430d1e1 | HW: WiFi hardware
    ldrh     r1, [r6, #6]             @ 023A3290 b610d6e1
    and      r3, r3, #0x8000          @ 023A3294 023903e2
    orr      r1, r2, r1               @ 023A3298 011082e1
    and      r2, ip, #0x8000          @ 023A329C 02290ce2
    orr      r1, r1, r3, asr #4       @ 023A32A0 431281e1
    orr      r1, r1, r2, asr #3       @ 023A32A4 c21181e1
    strh     r1, [r5, #0x18]          @ 023A32A8 b811c5e1
    strh     r4, [r6, #8]             @ 023A32AC b840c6e1
    bl       #0x33abc4c               @ 023A32B0 652240eb
    ldrh     r0, [r5, #0x3c]          @ 023A32B4 bc03d5e1
    ldrh     r1, [r5, #0x1c]          @ 023A32B8 bc11d5e1
    add      r0, r0, #0xa             @ 023A32BC 0a0080e2
    mul      r0, r7, r0               @ 023A32C0 970000e0
    add      r0, r0, #0xfc            @ 023A32C4 fc0080e2
    add      r1, r1, r0, lsr #4       @ 023A32C8 201281e0
    strh     r1, [r5, #0x1a]          @ 023A32CC ba11c5e1
    ldr      r0, [pc, #0x18]          @ 023A32D0 18009fe5
    mov      r1, r5                   @ 023A32D4 0510a0e1
    ldr      r0, [r0]                 @ 023A32D8 000090e5
    add      r0, r0, #0x188           @ 023A32DC 620f80e2
    bl       #0x33a8ba0               @ 023A32E0 2e1640eb
    mov      r0, r4                   @ 023A32E4 0400a0e1
loc_023A32E8:
    pop      {r4, r5, r6, r7, r8, lr} @ 023A32E8 f041bde8
    bx       lr                       @ 023A32EC 1eff2fe1
    .word    0x0380FFF4          @ 023A32F0
    .word    0x04808098          @ 023A32F4 | HW: WiFi hardware
    .word    0x00000182          @ 023A32F8
    .word    0x04808094          @ 023A32FC | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_023A3300  [arm]  addr=0x023A3300 size=0x1AC  category=wifi_hw (inferred)
@   - Contains a loop
@   - Calls: sub_0239B2AC, sub_0239C6DC, sub_0239CDB8, sub_023A2CE8, sub_023A2BB0, wifi_hw_023A1DA0, wifi_hw_0239CB1C, sub_0239CC64 ...
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_023A3300:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023A3300 f8402de9
    ldr      r1, [pc, #0x19c]         @ 023A3304 9c119fe5
    mov      r7, r0                   @ 023A3308 0070a0e1
    ldr      r1, [r1]                 @ 023A330C 001091e5
    add      r0, r1, #0x2c            @ 023A3310 2c0081e2
    add      r5, r0, #0x400           @ 023A3314 015b80e2
    ldrh     r0, [r5, #0x3c]          @ 023A3318 bc03d5e1
    ldr      r4, [r5, #0x90]          @ 023A331C 904095e5
    cmp      r0, #0                   @ 023A3320 000050e3
    beq      loc_023A34A0             @ 023A3324 5d00000a
    add      r0, r7, #0x18            @ 023A3328 180087e2
    add      r1, r1, #0x3a8           @ 023A332C ea1f81e2
    bl       sub_0239B2AC             @ 023A3330 dddfffeb
    cmp      r0, #0                   @ 023A3334 000050e3
    beq      loc_023A34A0             @ 023A3338 5800000a
    ldrh     r1, [r7, #0x10]          @ 023A333C b011d7e1
    ldrh     r0, [r4, #0x16]          @ 023A3340 b601d4e1
    sub      r1, r1, #0x18            @ 023A3344 181041e2
    sub      r0, r0, #8               @ 023A3348 080040e2
    cmp      r1, r0                   @ 023A334C 000051e1
    bgt      loc_023A34A0             @ 023A3350 520000ca
    add      r0, r7, #0x1e            @ 023A3354 1e0087e2
    bl       sub_0239C6DC             @ 023A3358 dfe4ffeb
    mov      r6, r0                   @ 023A335C 0060a0e1
    cmp      r6, #0xff                @ 023A3360 ff0056e3
    beq      loc_023A337C             @ 023A3364 0400000a
    cmp      r6, #0                   @ 023A3368 000056e3
    beq      loc_023A33B8             @ 023A336C 1100000a
    bl       sub_0239CDB8             @ 023A3370 90e6ffeb
    cmp      r0, #0x40                @ 023A3374 400050e3
    beq      loc_023A33B8             @ 023A3378 0e00000a
loc_023A337C:
    add      r0, r7, #0x1e            @ 023A337C 1e0087e2
    mov      r1, #0xc0                @ 023A3380 c010a0e3
    bl       sub_023A2CE8             @ 023A3384 57feffeb
    cmp      r0, #0                   @ 023A3388 000050e3
    bne      loc_023A34A0             @ 023A338C 4300001a
    add      r0, r7, #0x1e            @ 023A3390 1e0087e2
    mov      r1, #7                   @ 023A3394 0710a0e3
    mov      r2, #0                   @ 023A3398 0020a0e3
    bl       sub_023A2BB0             @ 023A339C 03feffeb
    cmp      r0, #0                   @ 023A33A0 000050e3
    beq      loc_023A34A0             @ 023A33A4 3d00000a
    mov      r1, #2                   @ 023A33A8 0210a0e3
    strh     r1, [r0]                 @ 023A33AC b010c0e1
    bl       wifi_hw_023A1DA0         @ 023A33B0 7afaffeb
    b        loc_023A34A0             @ 023A33B4 390000ea
loc_023A33B8:
    cmp      r6, #0                   @ 023A33B8 000056e3
    beq      loc_023A34A0             @ 023A33BC 3700000a
    ldrh     r1, [r7, #0x14]          @ 023A33C0 b411d7e1
    lsl      r0, r6, #0x10            @ 023A33C4 0608a0e1
    lsl      r1, r1, #0x13            @ 023A33C8 8119a0e1
    lsr      r0, r0, #0x10            @ 023A33CC 2008a0e1
    lsr      r1, r1, #0x1f            @ 023A33D0 a11fa0e1
    bl       wifi_hw_0239CB1C         @ 023A33D4 d0e5ffeb
    mov      r0, r6                   @ 023A33D8 0600a0e1
    bl       sub_0239CC64             @ 023A33DC 20e6ffeb
    mov      r0, r6                   @ 023A33E0 0600a0e1
    bl       sub_0239CEA4             @ 023A33E4 aee6ffeb
    mov      r1, #1                   @ 023A33E8 0110a0e3
    lsl      r0, r1, r0               @ 023A33EC 1100a0e1
    lsl      r0, r0, #0x10            @ 023A33F0 0008a0e1
    ldrh     r1, [r5, #0x9a]          @ 023A33F4 ba19d5e1
    lsr      r2, r0, #0x10            @ 023A33F8 2028a0e1
    tst      r2, r1                   @ 023A33FC 010012e1
    bne      loc_023A34A0             @ 023A3400 2600001a
    ldrh     r0, [r5, #0x98]          @ 023A3404 b809d5e1
    tst      r2, r0                   @ 023A3408 000012e1
    beq      loc_023A34A0             @ 023A340C 2300000a
    orr      r0, r1, r2               @ 023A3410 020081e1
    strh     r0, [r5, #0x9a]          @ 023A3414 ba09c5e1
    ldrh     r1, [r4, #0x10]          @ 023A3418 b011d4e1
    mvn      r0, r2                   @ 023A341C 0200e0e1
    lsl      r0, r0, #0x10            @ 023A3420 0008a0e1
    and      r1, r1, r0, lsr #16      @ 023A3424 201801e0
    lsl      r0, r2, #0xf             @ 023A3428 8207a0e1
    strh     r1, [r4, #0x10]          @ 023A342C b011c4e1
    add      r6, r4, #0x1a            @ 023A3430 1a6084e2
    b        loc_023A344C             @ 023A3434 040000ea
loc_023A3438:
    ldrh     r0, [r5, #0x98]          @ 023A3438 b809d5e1
    tst      r1, r0                   @ 023A343C 000011e1
    ldrhne   r0, [r4, #0x16]          @ 023A3440 b601d411
    addne    r6, r6, r0               @ 023A3444 00608610
    lsl      r0, r1, #0xf             @ 023A3448 8107a0e1
loc_023A344C:
    lsr      r1, r0, #0x10            @ 023A344C 2018a0e1
    cmp      r1, #1                   @ 023A3450 010051e3
    bne      loc_023A3438             @ 023A3454 f7ffff1a
    ldrh     r1, [r7, #0x10]          @ 023A3458 b011d7e1
    add      r0, r6, #3               @ 023A345C 030086e2
    sub      r1, r1, #0x18            @ 023A3460 181041e2
    strh     r1, [r6]                 @ 023A3464 b010c6e1
    ldrh     r1, [r7, #0x12]          @ 023A3468 b211d7e1
    and      r1, r1, #0xff            @ 023A346C ff1001e2
    bl       wifi_ram_write8          @ 023A3470 aae1ffeb
    ldrh     r1, [r7, #0xe]           @ 023A3474 be10d7e1
    add      r0, r6, #2               @ 023A3478 020086e2
    and      r1, r1, #0xff            @ 023A347C ff1001e2
    bl       wifi_ram_write8          @ 023A3480 a6e1ffeb
    ldrh     r2, [r6]                 @ 023A3484 b020d6e1
    cmp      r2, #0                   @ 023A3488 000052e3
    beq      loc_023A34A0             @ 023A348C 0300000a
    add      r0, r7, #0x2c            @ 023A3490 2c0087e2
    add      r1, r6, #8               @ 023A3494 081086e2
    add      r2, r2, #1               @ 023A3498 012082e2
    bl       #0x33ae620               @ 023A349C 5f2c40eb
loc_023A34A0:
    pop      {r3, r4, r5, r6, r7, lr} @ 023A34A0 f840bde8
    bx       lr                       @ 023A34A4 1eff2fe1
    .word    0x0380FFF4          @ 023A34A8

@ ======================================================================
@ wifi_hw_023A34AC  [arm]  addr=0x023A34AC size=0xD4  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_0239B2AC
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_023A34AC:
    .arm
    push     {r4, r5, r6, lr}         @ 023A34AC 70402de9
    ldr      r4, [pc, #0xbc]          @ 023A34B0 bc409fe5
    mov      r5, r0                   @ 023A34B4 0050a0e1
    ldr      r1, [r4]                 @ 023A34B8 001094e5
    add      r0, r1, #0x300           @ 023A34BC 030c81e2
    ldrh     r0, [r0, #0x4c]          @ 023A34C0 bc04d0e1
    add      r6, r1, #0x344           @ 023A34C4 d16f81e2
    cmp      r0, #0x40                @ 023A34C8 400050e3
    movne    r0, #1                   @ 023A34CC 0100a013
    bne      loc_023A356C             @ 023A34D0 2500001a
    add      r0, r5, #0x1e            @ 023A34D4 1e0085e2
    add      r1, r6, #0x64            @ 023A34D8 641086e2
    bl       sub_0239B2AC             @ 023A34DC 72dfffeb
    cmp      r0, #0                   @ 023A34E0 000050e3
    beq      loc_023A34FC             @ 023A34E4 0400000a
    add      r0, r5, #0x24            @ 023A34E8 240085e2
    add      r1, r6, #0x82            @ 023A34EC 821086e2
    bl       sub_0239B2AC             @ 023A34F0 6ddfffeb
    cmp      r0, #0                   @ 023A34F4 000050e3
    bne      loc_023A3504             @ 023A34F8 0100001a
loc_023A34FC:
    mov      r0, #1                   @ 023A34FC 0100a0e3
    b        loc_023A356C             @ 023A3500 190000ea
loc_023A3504:
    ldrh     r0, [r5, #0x10]          @ 023A3504 b001d5e1
    ldr      r2, [pc, #0x68]          @ 023A3508 68209fe5
    sub      r1, r5, #0x10            @ 023A350C 101045e2
    sub      r3, r0, #0x1c            @ 023A3510 1c3040e2
    mov      r0, #0x18                @ 023A3514 1800a0e3
    strh     r3, [r5, #6]             @ 023A3518 b630c5e1
    strh     r2, [r1, #0xc]           @ 023A351C bc20c1e1
    strh     r0, [r1, #0xe]           @ 023A3520 be00c1e1
    ldr      r0, [r4]                 @ 023A3524 000094e5
    ldr      r2, [pc, #0x4c]          @ 023A3528 4c209fe5 | HW: WiFi hardware
    add      r0, r0, #0x400           @ 023A352C 010b80e2
    ldrh     r5, [r2]                 @ 023A3530 b050d2e1 | HW: WiFi hardware
    ldrh     r2, [r2, #4]             @ 023A3534 b420d2e1
    ldrh     r3, [r0, #0xe2]          @ 023A3538 b23ed0e1
    and      r0, r2, #0x8000          @ 023A353C 020902e2
    ldrh     ip, [r1, #0x18]          @ 023A3540 b8c1d1e1
    and      r2, r5, #0x8000          @ 023A3544 022905e2
    orr      r0, r3, r0, asr #4       @ 023A3548 400283e1
    orr      r0, r0, r2, asr #3       @ 023A354C c20180e1
    lsl      r0, r0, #0x10            @ 023A3550 0008a0e1
    orr      r0, ip, r0, lsr #16      @ 023A3554 20088ce1
    strh     r0, [r1, #0x18]          @ 023A3558 b801c1e1
    ldr      r0, [r4]                 @ 023A355C 000094e5
    add      r0, r0, #0x188           @ 023A3560 620f80e2
    bl       #0x33a8ba0               @ 023A3564 8d1540eb
    mov      r0, #0                   @ 023A3568 0000a0e3
loc_023A356C:
    pop      {r4, r5, r6, lr}         @ 023A356C 7040bde8
    bx       lr                       @ 023A3570 1eff2fe1
    .word    0x0380FFF4          @ 023A3574
    .word    0x00000185          @ 023A3578
    .word    0x04808094          @ 023A357C | HW: WiFi hardware

@ ======================================================================
@ wifi_hw_023A3580  [arm]  addr=0x023A3580 size=0x5BC  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Uses multiply instructions
@   - Calls: sub_0239C784, wifi_hw_0239CAFC, thunk_023A3B90, sub_023A4968, wifi_ram_read8, sub_023A3F28, sub_0239B9DC, wifi_hw_0239A770 ...
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_023A3580:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A3580 f04f2de9
    sub      sp, sp, #0x4c            @ 023A3584 4cd04de2
    ldr      r1, [pc, #0x60c]         @ 023A3588 0c169fe5
    mov      sl, r0                   @ 023A358C 00a0a0e1
    ldr      r3, [r1]                 @ 023A3590 003091e5
    add      r0, sl, #0x1e            @ 023A3594 1e008ae2
    ldr      r2, [r3, #0x574]         @ 023A3598 742593e5
    add      r1, r3, #4               @ 023A359C 041083e2
    add      r2, r2, #1               @ 023A35A0 012082e2
    str      r2, [r3, #0x574]         @ 023A35A4 742583e5
    add      r7, r3, #0x344           @ 023A35A8 d17f83e2
    add      r4, r1, #0x400           @ 023A35AC 014b81e2
    add      r8, r3, #0x31c           @ 023A35B0 c78f83e2
    add      sb, r3, #0x17c           @ 023A35B4 5f9f83e2
    mov      r6, #0                   @ 023A35B8 0060a0e3
    bl       sub_0239C784             @ 023A35BC 70e4ffeb
    mov      fp, r0                   @ 023A35C0 00b0a0e1
    lsl      r0, fp, #0x10            @ 023A35C4 0b08a0e1
    lsr      r0, r0, #0x10            @ 023A35C8 2008a0e1
    strh     r0, [sl, #2]             @ 023A35CC b200cae1
    cmp      fp, #0xff                @ 023A35D0 ff005be3
    beq      thunk_023A3B90           @ 023A35D4 6d01000a
    ldrh     r1, [sl, #0x12]          @ 023A35D8 b211dae1
    bl       wifi_hw_0239CAFC         @ 023A35DC 46e5ffeb
    ldrh     r5, [sl, #6]             @ 023A35E0 b650dae1
    cmp      r5, #0xc                 @ 023A35E4 0c0055e3
    bls      thunk_023A3B90           @ 023A35E8 6801009a
    add      r1, sp, #0x20            @ 023A35EC 20108de2
    mov      r0, r6                   @ 023A35F0 0600a0e1
    mov      r2, #0x2c                @ 023A35F4 2c20a0e3
    bl       #0x33ae63c               @ 023A35F8 0f2c40eb
    add      r2, sl, #0x38            @ 023A35FC 38208ae2
    sub      r1, r5, #0xc             @ 023A3600 0c1045e2
    mov      r0, #2                   @ 023A3604 0200a0e3
    str      r2, [sp, #0x20]          @ 023A3608 20208de5
    strh     r1, [sp, #0x28]          @ 023A360C b812cde1
    strh     r0, [sp, #0x2a]          @ 023A3610 ba02cde1
    ldrh     r0, [r7, #0x1e]          @ 023A3614 be01d7e1
    cmp      r0, #0                   @ 023A3618 000050e3
    ldrheq   r0, [sp, #0x2a]          @ 023A361C ba02dd01
    orreq    r0, r0, #1               @ 023A3620 01008003
    strheq   r0, [sp, #0x2a]          @ 023A3624 ba02cd01
    mov      r0, #0x38                @ 023A3628 3800a0e3
    strh     r0, [sp, #0x2c]          @ 023A362C bc02cde1
    ldrh     r1, [sl, #8]             @ 023A3630 b810dae1
    add      r0, sp, #0x20            @ 023A3634 20008de2
    strh     r1, [sp, #0x24]          @ 023A3638 b412cde1
    ldrh     r1, [sl, #0x36]          @ 023A363C b613dae1
    strh     r1, [sp, #0x26]          @ 023A3640 b612cde1
    bl       sub_023A4968             @ 023A3644 c70400eb
    ldr      r5, [sp, #0x40]          @ 023A3648 40509de5
    cmp      r5, #0                   @ 023A364C 000055e3
    beq      loc_023A3684             @ 023A3650 0b00000a
    ldrh     r0, [sl, #0x16]          @ 023A3654 b601dae1
    tst      r0, #0x8000              @ 023A3658 020910e3
    beq      loc_023A3684             @ 023A365C 0800000a
    add      r0, r5, #6               @ 023A3660 060085e2
    bl       wifi_ram_read8           @ 023A3664 38e1ffeb
    str      r0, [sp]                 @ 023A3668 00008de5
    add      r0, r5, #7               @ 023A366C 070085e2
    bl       wifi_ram_read8           @ 023A3670 35e1ffeb
    ldr      r1, [sp]                 @ 023A3674 00109de5
    ldr      r2, [pc, #0x520]         @ 023A3678 20259fe5 | HW: WiFi hardware
    add      r0, r1, r0, lsl #8       @ 023A367C 000481e0
    strh     r0, [r2]                 @ 023A3680 b000c2e1 | HW: WiFi hardware
loc_023A3684:
    ldrh     r1, [r4]                 @ 023A3684 b010d4e1
    cmp      r1, #0x13                @ 023A3688 130051e3
    ldreq    r0, [r4, #0x18]          @ 023A368C 18009405
    ldrheq   r0, [r0, #0x38]          @ 023A3690 b803d001
    cmpeq    r0, #1                   @ 023A3694 01005003
    bne      loc_023A36BC             @ 023A3698 0700001a
    ldrh     r0, [sp, #0x2a]          @ 023A369C ba02dde1
    and      r0, r0, #9               @ 023A36A0 090000e2
    cmp      r0, #9                   @ 023A36A4 090050e3
    bne      loc_023A3B78             @ 023A36A8 3201001a
    add      r1, sp, #0x20            @ 023A36AC 20108de2
    mov      r0, sl                   @ 023A36B0 0a00a0e1
    bl       sub_023A3F28             @ 023A36B4 1b0200eb
    b        loc_023A3B78             @ 023A36B8 2e0100ea
loc_023A36BC:
    ldrh     r0, [sp, #0x2a]          @ 023A36BC ba02dde1
    tst      r0, #8                   @ 023A36C0 080010e3
    beq      loc_023A3B78             @ 023A36C4 2b01000a
    cmp      r1, #0x21                @ 023A36C8 210051e3
    bne      loc_023A3844             @ 023A36CC 5c00001a
    bl       sub_0239B9DC             @ 023A36D0 c1e0ffeb
    ldrh     r0, [sp, #0x2a]          @ 023A36D4 ba02dde1
    and      r0, r0, #0x30            @ 023A36D8 300000e2
    cmp      r0, #0x30                @ 023A36DC 300050e3
    movne    r0, #0xc                 @ 023A36E0 0c00a013
    strhne   r0, [r4, #4]             @ 023A36E4 b400c411
    movne    r0, #0xa                 @ 023A36E8 0a00a013
    strhne   r0, [r4, #6]             @ 023A36EC b600c411
    bne      loc_023A3820             @ 023A36F0 4a00001a
    ldrh     r0, [sl, #0x34]          @ 023A36F4 b403dae1
    cmp      r0, #0x3e8               @ 023A36F8 fa0f50e3
    movhi    r0, #0xc                 @ 023A36FC 0c00a083
    strhhi   r0, [r4, #4]             @ 023A3700 b400c481
    movhi    r0, #1                   @ 023A3704 0100a083
    strhhi   r0, [r4, #6]             @ 023A3708 b600c481
    bhi      loc_023A3820             @ 023A370C 4300008a
    mov      r1, #0                   @ 023A3710 0010a0e3
    strh     r1, [r4, #4]             @ 023A3714 b410c4e1
    ldrh     r0, [sp, #0x2c]          @ 023A3718 bc02dde1
    tst      r0, #2                   @ 023A371C 020010e3
    beq      loc_023A3738             @ 023A3720 0400000a
    ldrh     r0, [sp, #0x2a]          @ 023A3724 ba02dde1
    tst      r0, #2                   @ 023A3728 020010e3
    bne      loc_023A3738             @ 023A372C 0100001a
    ldrh     r0, [sp, #0x32]          @ 023A3730 b203dde1
    bl       wifi_hw_0239A770         @ 023A3734 0ddcffeb
loc_023A3738:
    ldrh     r1, [sp, #0x36]          @ 023A3738 b613dde1
    mov      r0, fp                   @ 023A373C 0b00a0e1
    bl       sub_0239CC04             @ 023A3740 2fe5ffeb
    ldrh     r0, [r7, #0xc]           @ 023A3744 bc00d7e1
    cmp      r0, #2                   @ 023A3748 020050e3
    bne      loc_023A37C8             @ 023A374C 1d00001a
    ldr      r5, [sp, #0x48]          @ 023A3750 48509de5
    cmp      r5, #0                   @ 023A3754 000055e3
    beq      loc_023A37B4             @ 023A3758 1500000a
    add      r0, r5, #6               @ 023A375C 060085e2
    bl       wifi_ram_read8           @ 023A3760 f9e0ffeb
    str      r0, [sp, #4]             @ 023A3764 04008de5
    add      r0, r5, #7               @ 023A3768 070085e2
    bl       wifi_ram_read8           @ 023A376C f6e0ffeb
    ldr      r1, [sp, #4]             @ 023A3770 04109de5
    add      r0, r1, r0, lsl #8       @ 023A3774 000481e0
    lsl      r0, r0, #0x10            @ 023A3778 0008a0e1
    lsr      r0, r0, #0x10            @ 023A377C 2008a0e1
    mov      r1, #1                   @ 023A3780 0110a0e3
    bl       wifi_hw_02399FBC         @ 023A3784 0cdaffeb
    ldr      r0, [sp, #0x48]          @ 023A3788 48009de5
    add      r0, r0, #8               @ 023A378C 080080e2
    bl       wifi_ram_read8           @ 023A3790 ede0ffeb
    mov      r5, r0                   @ 023A3794 0050a0e1
    ldr      r0, [sp, #0x48]          @ 023A3798 48009de5
    add      r0, r0, #9               @ 023A379C 090080e2
    bl       wifi_ram_read8           @ 023A37A0 e9e0ffeb
    add      r1, r5, r0, lsl #8       @ 023A37A4 001485e0
    ldr      r0, [pc, #0x3f4]         @ 023A37A8 f4039fe5
    strh     r1, [r0]                 @ 023A37AC b010c0e1
    b        loc_023A37C8             @ 023A37B0 040000ea
loc_023A37B4:
    ldr      r0, [pc, #0x3ec]         @ 023A37B4 ec039fe5
    mov      r1, #1                   @ 023A37B8 0110a0e3
    bl       wifi_hw_02399FBC         @ 023A37BC fed9ffeb
    ldr      r0, [pc, #0x3dc]         @ 023A37C0 dc039fe5
    strh     r6, [r0]                 @ 023A37C4 b060c0e1
loc_023A37C8:
    ldr      r0, [sp, #0x44]          @ 023A37C8 44009de5
    add      r0, r0, #3               @ 023A37CC 030080e2
    bl       wifi_ram_read8           @ 023A37D0 dde0ffeb
    bl       wifi_hw_0239A5A0         @ 023A37D4 71dbffeb
    ldr      r0, [sp, #0x44]          @ 023A37D8 44009de5
    add      r0, r0, #2               @ 023A37DC 020080e2
    bl       wifi_ram_read8           @ 023A37E0 d9e0ffeb
    strh     r0, [r7, #0x76]          @ 023A37E4 b607c7e1
    ldrh     r0, [sl, #0x34]          @ 023A37E8 b403dae1
    bl       wifi_hw_0239A548         @ 023A37EC 55dbffeb
    mov      r0, #1                   @ 023A37F0 0100a0e3
    strh     r0, [r7, #0x12]          @ 023A37F4 b201c7e1
    strh     r0, [r7, #0x1a]          @ 023A37F8 ba01c7e1
    ldrh     r0, [r7, #0xc]           @ 023A37FC bc00d7e1
    cmp      r0, #2                   @ 023A3800 020050e3
    ldreq    r0, [pc, #0x3a0]         @ 023A3804 a0039f05 | HW: WiFi hardware
    moveq    r1, #3                   @ 023A3808 0310a003
    strheq   r1, [r0]                 @ 023A380C b010c001 | HW: WiFi hardware
    ldr      r1, [pc, #0x398]         @ 023A3810 98139fe5 | HW: WiFi hardware
    ldrh     r0, [r1]                 @ 023A3814 b000d1e1 | HW: WiFi hardware
    orr      r0, r0, #1               @ 023A3818 010080e3
    strh     r0, [r1]                 @ 023A381C b000c1e1 | HW: WiFi hardware
loc_023A3820:
    ldr      r0, [r4, #0x1c]          @ 023A3820 1c0094e5
    add      r1, sl, #0x1e            @ 023A3824 1e108ae2
    add      r0, r0, #8               @ 023A3828 080080e2
    bl       sub_0239AF1C             @ 023A382C baddffeb
    mov      r2, #0x25                @ 023A3830 2520a0e3
    mov      r0, #2                   @ 023A3834 0200a0e3
    mov      r1, #1                   @ 023A3838 0110a0e3
    strh     r2, [r4]                 @ 023A383C b020c4e1
    bl       #0x33a83f4               @ 023A3840 eb1240eb
loc_023A3844:
    ldrh     r0, [r7, #0xc]           @ 023A3844 bc00d7e1
    cmp      r0, #2                   @ 023A3848 020050e3
    beq      loc_023A385C             @ 023A384C 0200000a
    cmp      r0, #3                   @ 023A3850 030050e3
    beq      loc_023A391C             @ 023A3854 3000000a
    b        loc_023A3B60             @ 023A3858 c00000ea
loc_023A385C:
    ldr      r4, [sp, #0x48]          @ 023A385C 48409de5
    cmp      r4, #0                   @ 023A3860 000054e3
    beq      loc_023A391C             @ 023A3864 2c00000a
    add      r0, r4, #6               @ 023A3868 060084e2
    bl       wifi_ram_read8           @ 023A386C b6e0ffeb
    mov      r5, r0                   @ 023A3870 0050a0e1
    add      r0, r4, #7               @ 023A3874 070084e2
    bl       wifi_ram_read8           @ 023A3878 b3e0ffeb
    add      r0, r5, r0, lsl #8       @ 023A387C 000485e0
    lsl      r0, r0, #0x10            @ 023A3880 0008a0e1
    lsr      r0, r0, #0x10            @ 023A3884 2008a0e1
    mov      r1, r6                   @ 023A3888 0610a0e1
    bl       wifi_hw_02399FBC         @ 023A388C cad9ffeb
    ldr      r0, [sp, #0x48]          @ 023A3890 48009de5
    add      r0, r0, #8               @ 023A3894 080080e2
    bl       wifi_ram_read8           @ 023A3898 abe0ffeb
    mov      r4, r0                   @ 023A389C 0040a0e1
    ldr      r0, [sp, #0x48]          @ 023A38A0 48009de5
    add      r0, r0, #9               @ 023A38A4 090080e2
    bl       wifi_ram_read8           @ 023A38A8 a7e0ffeb
    add      r1, r4, r0, lsl #8       @ 023A38AC 001484e0
    ldr      r0, [pc, #0x2ec]         @ 023A38B0 ec029fe5
    strh     r1, [r0]                 @ 023A38B4 b010c0e1
    ldr      r0, [sp, #0x48]          @ 023A38B8 48009de5
    add      r0, r0, #1               @ 023A38BC 010080e2
    bl       wifi_ram_read8           @ 023A38C0 a1e0ffeb
    sub      r0, r0, #8               @ 023A38C4 080040e2
    strh     r0, [r7, #0xa0]          @ 023A38C8 b00ac7e1
    ldrh     r0, [r7, #0xa0]          @ 023A38CC b00ad7e1
    cmp      r0, #0x80                @ 023A38D0 800050e3
    strhhi   r6, [r7, #0xa0]          @ 023A38D4 b06ac781
    ldrh     r2, [r7, #0xa0]          @ 023A38D8 b02ad7e1
    cmp      r2, #0                   @ 023A38DC 000052e3
    beq      loc_023A391C             @ 023A38E0 0d00000a
    ldr      r0, [sp, #0x48]          @ 023A38E4 48009de5
    ldr      r1, [r7, #0x9c]          @ 023A38E8 9c1097e5
    tst      r0, #1                   @ 023A38EC 010010e3
    beq      loc_023A390C             @ 023A38F0 0500000a
    add      r0, r0, #9               @ 023A38F4 090080e2
    add      r2, r2, #2               @ 023A38F8 022082e2
    bl       #0x33ae620               @ 023A38FC 472b40eb
    mov      r0, #1                   @ 023A3900 0100a0e3
    strh     r0, [r7, #0xa2]          @ 023A3904 b20ac7e1
    b        loc_023A391C             @ 023A3908 030000ea
loc_023A390C:
    add      r0, r0, #0xa             @ 023A390C 0a0080e2
    add      r2, r2, #1               @ 023A3910 012082e2
    bl       #0x33ae620               @ 023A3914 412b40eb
    strh     r6, [r7, #0xa2]          @ 023A3918 b26ac7e1
loc_023A391C:
    mov      r0, fp                   @ 023A391C 0b00a0e1
    strh     r6, [r7, #0x80]          @ 023A3920 b068c7e1
    bl       sub_0239CC64             @ 023A3924 cee4ffeb
    add      r0, sl, #0x2c            @ 023A3928 2c008ae2
    add      fp, sp, #0x18            @ 023A392C 18b08de2
    ldm      r0, {r2, r3}             @ 023A3930 0c0090e8
    stm      fp, {r2, r3}             @ 023A3934 0c008be8
    ldrh     r0, [r7, #0x6e]          @ 023A3938 be06d7e1
    ldr      r1, [sp, #0x1c]          @ 023A393C 1c109de5
    lsl      r5, r0, #0xa             @ 023A3940 0055a0e1
    ldr      r0, [sp, #0x18]          @ 023A3944 18009de5
    mov      r2, r5                   @ 023A3948 0520a0e1
    mov      r3, #0                   @ 023A394C 0030a0e3
    bl       #0x33ab3e4               @ 023A3950 a31e40eb
    adds     r3, r0, #1               @ 023A3954 013090e2
    adc      r2, r1, r6               @ 023A3958 0620a1e0
    umull    r1, r0, r3, r5           @ 023A395C 931580e0
    mla      r0, r2, r5, r0           @ 023A3960 920520e0
    str      r0, [sp, #0x1c]          @ 023A3964 1c008de5
    ldrh     r0, [fp, #6]             @ 023A3968 b600dbe1
    ldr      r4, [pc, #0x240]         @ 023A396C 40429fe5 | HW: WiFi hardware
    str      r1, [sp, #0x18]          @ 023A3970 18108de5
    strh     r0, [r4]                 @ 023A3974 b000c4e1 | HW: WiFi hardware
    ldrh     r0, [fp, #4]             @ 023A3978 b400dbe1
    strh     r0, [r4, #-2]            @ 023A397C b20044e1 | HW: WiFi hardware
    ldrh     r0, [fp, #2]             @ 023A3980 b200dbe1
    strh     r0, [r4, #-4]            @ 023A3984 b40044e1 | HW: WiFi hardware
    ldrh     r0, [fp]                 @ 023A3988 b000dbe1
    orr      r0, r0, #1               @ 023A398C 010080e3
    strh     r0, [r4, #-6]            @ 023A3990 b60044e1 | HW: WiFi hardware
    ldrh     r0, [r7, #0xc]           @ 023A3994 bc00d7e1
    cmp      r0, #2                   @ 023A3998 020050e3
    bne      loc_023A3A6C             @ 023A399C 3200001a
    ldrh     r0, [r7, #0x1a]          @ 023A39A0 ba01d7e1
    cmp      r0, #0                   @ 023A39A4 000050e3
    beq      loc_023A3A6C             @ 023A39A8 2f00000a
    ldr      r0, [sp, #0x18]          @ 023A39AC 18009de5
    ldr      r1, [sp, #0x1c]          @ 023A39B0 1c109de5
    subs     r2, r0, r5               @ 023A39B4 052050e0
    mov      r0, #0                   @ 023A39B8 0000a0e3
    sbc      r0, r1, r0               @ 023A39BC 0000c1e0
    str      r2, [sp, #0x18]          @ 023A39C0 18208de5
    str      r0, [sp, #0x1c]          @ 023A39C4 1c008de5
    bl       #0x33ae3cc               @ 023A39C8 7f2a40eb
    ldrh     r3, [r4, #2]             @ 023A39CC b230d4e1 | HW: WiFi hardware
    ldrh     r2, [r4, #4]             @ 023A39D0 b420d4e1 | HW: WiFi hardware
    ldrh     r1, [r4, #6]             @ 023A39D4 b610d4e1 | HW: WiFi hardware
    ldrh     fp, [r4, #8]             @ 023A39D8 b8b0d4e1 | HW: WiFi hardware
    ldrh     r5, [r4, #2]             @ 023A39DC b250d4e1 | HW: WiFi hardware
    strh     r3, [sp, #0x10]          @ 023A39E0 b031cde1
    ldrh     r3, [r4, #4]             @ 023A39E4 b430d4e1 | HW: WiFi hardware
    strh     r2, [sp, #0x12]          @ 023A39E8 b221cde1
    ldrh     r2, [r4, #6]             @ 023A39EC b620d4e1 | HW: WiFi hardware
    strh     r1, [sp, #0x14]          @ 023A39F0 b411cde1
    ldrh     r1, [r4, #8]             @ 023A39F4 b810d4e1 | HW: WiFi hardware
    strh     r5, [sp, #8]             @ 023A39F8 b850cde1
    strh     fp, [sp, #0x16]          @ 023A39FC b6b1cde1
    strh     r3, [sp, #0xa]           @ 023A3A00 ba30cde1
    strh     r2, [sp, #0xc]           @ 023A3A04 bc20cde1
    strh     r1, [sp, #0xe]           @ 023A3A08 be10cde1
    bl       #0x33ae3e0               @ 023A3A0C 732a40eb
    ldrh     r1, [sp, #0x10]          @ 023A3A10 b011dde1
    ldrh     r0, [sp, #8]             @ 023A3A14 b800dde1
    cmp      r1, r0                   @ 023A3A18 000051e1
    bhs      loc_023A3A30             @ 023A3A1C 0300002a
    ldr      r1, [sp, #0x10]          @ 023A3A20 10109de5
    ldr      r0, [sp, #0x18]          @ 023A3A24 18009de5
    ldr      r2, [sp, #0x14]          @ 023A3A28 14209de5
    b        loc_023A3A3C             @ 023A3A2C 020000ea
loc_023A3A30:
    ldr      r1, [sp, #8]             @ 023A3A30 08109de5
    ldr      r0, [sp, #0x18]          @ 023A3A34 18009de5
    ldr      r2, [sp, #0xc]           @ 023A3A38 0c209de5
loc_023A3A3C:
    subs     r0, r1, r0               @ 023A3A3C 000051e0
    ldr      r1, [sp, #0x1c]          @ 023A3A40 1c109de5
    sbc      r1, r2, r1               @ 023A3A44 0110c2e0
    ldrh     r2, [r8, #0x20]          @ 023A3A48 b022d8e1
    lsr      r0, r0, #0xa             @ 023A3A4C 2005a0e1
    orr      r0, r0, r1, lsl #22      @ 023A3A50 010b80e1
    cmp      r0, r2                   @ 023A3A54 020050e1
    ldrlo    r1, [pc, #0x158]         @ 023A3A58 58119f35 | HW: WiFi hardware
    sublo    r0, r2, r0               @ 023A3A5C 00004230
    strhlo   r0, [r1]                 @ 023A3A60 b000c131 | HW: WiFi hardware
    ldrhs    r0, [pc, #0x14c]         @ 023A3A64 4c019f25 | HW: WiFi hardware
    strhhs   r6, [r0]                 @ 023A3A68 b060c021 | HW: WiFi hardware
loc_023A3A6C:
    ldrh     r0, [r7, #8]             @ 023A3A6C b800d7e1
    cmp      r0, #0x40                @ 023A3A70 400050e3
    bne      loc_023A3B60             @ 023A3A74 3900001a
    ldr      r1, [sp, #0x44]          @ 023A3A78 44109de5
    cmp      r1, #0                   @ 023A3A7C 000051e3
    beq      loc_023A3B60             @ 023A3A80 3600000a
    ldrh     r0, [r7, #0xe]           @ 023A3A84 be00d7e1
    cmp      r0, #1                   @ 023A3A88 010050e3
    bne      loc_023A3B60             @ 023A3A8C 3300001a
    add      r0, r1, #2               @ 023A3A90 020081e2
    bl       wifi_ram_read8           @ 023A3A94 2ce0ffeb
    ldrh     r1, [r7, #0x76]          @ 023A3A98 b617d7e1
    cmp      r1, r0                   @ 023A3A9C 000051e1
    strhne   r0, [r7, #0x76]          @ 023A3AA0 b607c711
    strh     r6, [r7, #0x8e]          @ 023A3AA4 be68c7e1
    cmp      r0, #0                   @ 023A3AA8 000050e3
    bne      loc_023A3ACC             @ 023A3AAC 0600001a
    ldr      r0, [sp, #0x44]          @ 023A3AB0 44009de5
    add      r0, r0, #4               @ 023A3AB4 040080e2
    bl       wifi_ram_read8           @ 023A3AB8 23e0ffeb
    tst      r0, #1                   @ 023A3ABC 010010e3
    ldrhne   r0, [r7, #0x8e]          @ 023A3AC0 be08d711
    orrne    r0, r0, #1               @ 023A3AC4 01008013
    strhne   r0, [r7, #0x8e]          @ 023A3AC8 be08c711
loc_023A3ACC:
    ldr      r0, [sp, #0x44]          @ 023A3ACC 44009de5
    add      r0, r0, #4               @ 023A3AD0 040080e2
    bl       wifi_ram_read8           @ 023A3AD4 1ce0ffeb
    ldr      r1, [sp, #0x44]          @ 023A3AD8 44109de5
    and      r5, r0, #0xfe            @ 023A3ADC fe5000e2
    add      r0, r1, #1               @ 023A3AE0 010081e2
    lsl      r4, r5, #3               @ 023A3AE4 8541a0e1
    bl       wifi_ram_read8           @ 023A3AE8 17e0ffeb
    ldrh     r1, [r7, #0x6a]          @ 023A3AEC ba16d7e1
    add      r0, r5, r0               @ 023A3AF0 000085e0
    cmp      r1, r5, lsl #3           @ 023A3AF4 850151e1
    sub      r0, r0, #3               @ 023A3AF8 030040e2
    blo      wifi_hw_023A3B3C         @ 023A3AFC 0e00003a
    cmp      r1, r0, lsl #3           @ 023A3B00 800151e1
    bhi      wifi_hw_023A3B3C         @ 023A3B04 0c00008a
    ldr      r0, [sp, #0x44]          @ 023A3B08 44009de5
    sub      r4, r1, r4               @ 023A3B0C 044041e0
    add      r0, r0, #5               @ 023A3B10 050080e2
    add      r0, r0, r4, lsr #3       @ 023A3B14 a40180e0
    bl       wifi_ram_read8           @ 023A3B18 0be0ffeb
    and      r2, r4, #7               @ 023A3B1C 072004e2
    mov      r1, #1                   @ 023A3B20 0110a0e3
    tst      r0, r1, lsl r2           @ 023A3B24 110210e1
    beq      wifi_hw_023A3B3C         @ 023A3B28 0300000a
    ldrh     r0, [r7, #0x8e]          @ 023A3B2C be08d7e1
    orr      r0, r0, #2               @ 023A3B30 020080e3
    strh     r0, [r7, #0x8e]          @ 023A3B34 be08c7e1
    bl       wifi_hw_023A1E2C         @ 023A3B38 bbf8ffeb

@ ======================================================================
@ wifi_hw_023A3B3C  [arm]  addr=0x023A3B3C size=0x54  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239AB0C, sub_0239ED04, sub_023A5844
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A3B3C:
    .arm
    ldrh     r0, [sb, #0x20]          @ 023A3B3C b002d9e1
    cmp      r0, #0                   @ 023A3B40 000050e3
    ldrheq   r0, [sb, #0x2c]          @ 023A3B44 bc02d901
    cmpeq    r0, #0                   @ 023A3B48 00005003
    ldrheq   r0, [r7, #0x8e]          @ 023A3B4C be08d701
    cmpeq    r0, #0                   @ 023A3B50 00005003
    bne      loc_023A3B60             @ 023A3B54 0100001a
    mov      r0, #1                   @ 023A3B58 0100a0e3
    bl       wifi_hw_0239AB0C         @ 023A3B5C eadbffeb
loc_023A3B60:
    ldrh     r0, [r8, #0x1e]          @ 023A3B60 be01d8e1
    lsl      r0, r0, #0x19            @ 023A3B64 800ca0e1
    lsrs     r0, r0, #0x1f            @ 023A3B68 a00fb0e1
    beq      loc_023A3B78             @ 023A3B6C 0100000a
    mov      r0, sl                   @ 023A3B70 0a00a0e1
    bl       sub_0239ED04             @ 023A3B74 62ecffeb
loc_023A3B78:
    ldr      r2, [sp, #0x3c]          @ 023A3B78 3c209de5
    cmp      r2, #0                   @ 023A3B7C 000052e3
    beq      thunk_023A3B90           @ 023A3B80 0200000a
    ldrh     r0, [sp, #0x32]          @ 023A3B84 b203dde1
    mov      r1, sl                   @ 023A3B88 0a10a0e1
    bl       sub_023A5844             @ 023A3B8C 2c0700eb

@ ======================================================================
@ thunk_023A3B90  [arm]  addr=0x023A3B90 size=0x2C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023A3B90:
    .arm
    add      sp, sp, #0x4c            @ 023A3B90 4cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A3B94 f04fbde8
    bx       lr                       @ 023A3B98 1eff2fe1
    .word    0x0380FFF4          @ 023A3B9C
    .word    0x0480810C          @ 023A3BA0 | HW: WiFi hardware
    .word    0x0380FFF0          @ 023A3BA4
    .word    0x0000FFFF          @ 023A3BA8
    .word    0x04808048          @ 023A3BAC | HW: WiFi hardware
    .word    0x04808038          @ 023A3BB0 | HW: WiFi hardware
    .word    0x048080F6          @ 023A3BB4 | HW: WiFi hardware
    .word    0x04808134          @ 023A3BB8 | HW: WiFi hardware

@ ======================================================================
@ sub_023A3BBC  [arm]  addr=0x023A3BBC size=0xE0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239CDB8, wifi_hw_0239CA18, sub_0239EBC0, wifi_hw_023A1A94, sub_023A23A8, sub_023A2BB0, wifi_hw_023A1DA0, sub_0239B2AC ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_023A3BBC:
    .arm
    push     {r3, r4, r5, lr}         @ 023A3BBC 38402de9
    ldr      r1, [pc, #0xd0]          @ 023A3BC0 d0109fe5
    mov      r4, r0                   @ 023A3BC4 0040a0e1
    ldr      r0, [r1]                 @ 023A3BC8 000091e5
    ldrh     r5, [r4, #2]             @ 023A3BCC b250d4e1
    add      r1, r0, #0x344           @ 023A3BD0 d11f80e2
    ldrh     r0, [r1, #0xc]           @ 023A3BD4 bc00d1e1
    cmp      r0, #1                   @ 023A3BD8 010050e3
    beq      loc_023A3BF0             @ 023A3BDC 0300000a
    cmp      r0, #2                   @ 023A3BE0 020050e3
    cmpne    r0, #3                   @ 023A3BE4 03005013
    beq      loc_023A3C58             @ 023A3BE8 1a00000a
    b        loc_023A3C90             @ 023A3BEC 270000ea
loc_023A3BF0:
    mov      r0, r5                   @ 023A3BF0 0500a0e1
    bl       sub_0239CDB8             @ 023A3BF4 6fe4ffeb
    cmp      r0, #0x40                @ 023A3BF8 400050e3
    bne      loc_023A3C28             @ 023A3BFC 0900001a
    lsl      r0, r5, #0x10            @ 023A3C00 0508a0e1
    lsr      r0, r0, #0x10            @ 023A3C04 2008a0e1
    mov      r1, #0x30                @ 023A3C08 3010a0e3
    bl       wifi_hw_0239CA18         @ 023A3C0C 81e3ffeb
    ldrh     r1, [r4, #0x2c]          @ 023A3C10 bc12d4e1
    add      r0, r4, #0x1e            @ 023A3C14 1e0084e2
    bl       sub_0239EBC0             @ 023A3C18 e8ebffeb
    mov      r0, r5                   @ 023A3C1C 0500a0e1
    bl       wifi_hw_023A1A94         @ 023A3C20 9bf7ffeb
    b        loc_023A3C90             @ 023A3C24 190000ea
loc_023A3C28:
    cmp      r0, #0x30                @ 023A3C28 300050e3
    add      r0, r4, #0x1e            @ 023A3C2C 1e0084e2
    mov      r1, #7                   @ 023A3C30 0710a0e3
    bne      loc_023A3C40             @ 023A3C34 0100001a
    bl       sub_023A23A8             @ 023A3C38 daf9ffeb
    b        loc_023A3C48             @ 023A3C3C 010000ea
loc_023A3C40:
    mov      r2, #1                   @ 023A3C40 0120a0e3
    bl       sub_023A2BB0             @ 023A3C44 d9fbffeb
loc_023A3C48:
    cmp      r0, #0                   @ 023A3C48 000050e3
    beq      loc_023A3C90             @ 023A3C4C 0f00000a
    bl       wifi_hw_023A1DA0         @ 023A3C50 52f8ffeb
    b        loc_023A3C90             @ 023A3C54 0d0000ea
loc_023A3C58:
    ldrh     r0, [r1, #8]             @ 023A3C58 b800d1e1
    cmp      r0, #0x40                @ 023A3C5C 400050e3
    bne      loc_023A3C90             @ 023A3C60 0a00001a
    add      r0, r4, #0x1e            @ 023A3C64 1e0084e2
    add      r1, r1, #0x82            @ 023A3C68 821081e2
    bl       sub_0239B2AC             @ 023A3C6C 8eddffeb
    cmp      r0, #0                   @ 023A3C70 000050e3
    beq      loc_023A3C90             @ 023A3C74 0500000a
    mov      r0, #0x30                @ 023A3C78 3000a0e3
    bl       #0x33a9004               @ 023A3C7C e01440eb
    bl       wifi_hw_0239AE80         @ 023A3C80 7edcffeb
    ldrh     r1, [r4, #0x2c]          @ 023A3C84 bc12d4e1
    add      r0, r4, #0x1e            @ 023A3C88 1e0084e2
    bl       sub_0239EBC0             @ 023A3C8C cbebffeb
loc_023A3C90:
    pop      {r3, r4, r5, lr}         @ 023A3C90 3840bde8
    bx       lr                       @ 023A3C94 1eff2fe1
    .word    0x0380FFF4          @ 023A3C98

@ ======================================================================
@ sub_023A3C9C  [arm]  addr=0x023A3C9C size=0x1C4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_023A3E60, sub_023A2CE8, sub_0239CDB8, sub_023A2BB0, wifi_hw_023A1DA0, wifi_hw_0239CA18, sub_0239EBC0, sub_0239CEA4 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A3C9C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 023A3C9C f8412de9
    sub      sp, sp, #0x2c            @ 023A3CA0 2cd04de2
    ldr      r1, [pc, #0x1c0]         @ 023A3CA4 c0119fe5
    mov      r7, r0                   @ 023A3CA8 0070a0e1
    ldr      r0, [r1]                 @ 023A3CAC 000091e5
    ldrh     r5, [r7, #6]             @ 023A3CB0 b650d7e1
    add      r4, r0, #0x31c           @ 023A3CB4 c74f80e2
    cmp      r5, #4                   @ 023A3CB8 040055e3
    bls      thunk_023A3E60           @ 023A3CBC 6700009a
    add      r0, r0, #0x300           @ 023A3CC0 030c80e2
    ldrh     r0, [r0, #0x50]          @ 023A3CC4 b005d0e1
    cmp      r0, #1                   @ 023A3CC8 010050e3
    bne      thunk_023A3E60           @ 023A3CCC 6300001a
    add      r0, r7, #0x1e            @ 023A3CD0 1e0087e2
    mov      r1, #0x10                @ 023A3CD4 1010a0e3
    bl       sub_023A2CE8             @ 023A3CD8 02fcffeb
    cmp      r0, #0                   @ 023A3CDC 000050e3
    bne      thunk_023A3E60           @ 023A3CE0 5e00001a
    ldrh     r6, [r7, #2]             @ 023A3CE4 b260d7e1
    cmp      r6, #0                   @ 023A3CE8 000056e3
    beq      loc_023A3D00             @ 023A3CEC 0300000a
    mov      r0, r6                   @ 023A3CF0 0600a0e1
    bl       sub_0239CDB8             @ 023A3CF4 2fe4ffeb
    cmp      r0, #0x30                @ 023A3CF8 300050e3
    bhs      loc_023A3D34             @ 023A3CFC 0c00002a
loc_023A3D00:
    add      r0, r7, #0x1e            @ 023A3D00 1e0087e2
    mov      r1, #0xc0                @ 023A3D04 c010a0e3
    bl       sub_023A2CE8             @ 023A3D08 f6fbffeb
    cmp      r0, #0                   @ 023A3D0C 000050e3
    bne      thunk_023A3E60           @ 023A3D10 5200001a
    add      r0, r7, #0x1e            @ 023A3D14 1e0087e2
    mov      r1, #6                   @ 023A3D18 0610a0e3
    mov      r2, #1                   @ 023A3D1C 0120a0e3
    bl       sub_023A2BB0             @ 023A3D20 a2fbffeb
    cmp      r0, #0                   @ 023A3D24 000050e3
    beq      thunk_023A3E60           @ 023A3D28 4c00000a
    bl       wifi_hw_023A1DA0         @ 023A3D2C 1bf8ffeb
    b        thunk_023A3E60           @ 023A3D30 4a0000ea
loc_023A3D34:
    mov      r0, r6                   @ 023A3D34 0600a0e1
    bl       sub_0239CDB8             @ 023A3D38 1ee4ffeb
    cmp      r0, #0x40                @ 023A3D3C 400050e3
    mov      r0, r6                   @ 023A3D40 0600a0e1
    bne      loc_023A3D60             @ 023A3D44 0500001a
    mov      r1, #0x30                @ 023A3D48 3010a0e3
    bl       wifi_hw_0239CA18         @ 023A3D4C 31e3ffeb
    add      r0, r7, #0x1e            @ 023A3D50 1e0087e2
    mov      r1, #1                   @ 023A3D54 0110a0e3
    bl       sub_0239EBC0             @ 023A3D58 98ebffeb
    b        loc_023A3D6C             @ 023A3D5C 020000ea
loc_023A3D60:
    bl       sub_0239CEA4             @ 023A3D60 4fe4ffeb
    cmp      r0, #0                   @ 023A3D64 000050e3
    bne      thunk_023A3E60           @ 023A3D68 3c00001a
loc_023A3D6C:
    add      r8, sp, #0               @ 023A3D6C 00808de2
    mov      r0, #0                   @ 023A3D70 0000a0e3
    mov      r1, r8                   @ 023A3D74 0810a0e1
    mov      r2, #0x2c                @ 023A3D78 2c20a0e3
    bl       #0x33ae63c               @ 023A3D7C 2e2a40eb
    add      r1, r7, #0x30            @ 023A3D80 301087e2
    sub      r0, r5, #4               @ 023A3D84 040045e2
    strh     r0, [sp, #8]             @ 023A3D88 b800cde1
    str      r1, [sp]                 @ 023A3D8C 00108de5
    mov      r0, r8                   @ 023A3D90 0800a0e1
    bl       sub_023A4968             @ 023A3D94 f30200eb
    ldrh     r1, [r7, #0x2c]          @ 023A3D98 bc12d7e1
    ldr      r0, [pc, #0xcc]          @ 023A3D9C cc009fe5
    tst      r1, r0                   @ 023A3DA0 000011e1
    bne      loc_023A3E0C             @ 023A3DA4 1800001a
    lsl      r0, r1, #0x1f            @ 023A3DA8 810fa0e1
    lsrs     r0, r0, #0x1f            @ 023A3DAC a00fb0e1
    beq      loc_023A3E0C             @ 023A3DB0 1500000a
    ldrh     r2, [r4, #0x18]          @ 023A3DB4 b821d4e1
    cmp      r2, #0                   @ 023A3DB8 000052e3
    bne      loc_023A3DD0             @ 023A3DBC 0300001a
    lsl      r0, r1, #0x1b            @ 023A3DC0 810da0e1
    lsr      r0, r0, #0x1f            @ 023A3DC4 a00fa0e1
    cmp      r0, #1                   @ 023A3DC8 010050e3
    beq      loc_023A3E0C             @ 023A3DCC 0e00000a
loc_023A3DD0:
    cmp      r2, #0                   @ 023A3DD0 000052e3
    beq      loc_023A3DE8             @ 023A3DD4 0300000a
    ldrh     r0, [r7, #0x2c]          @ 023A3DD8 bc02d7e1
    lsl      r0, r0, #0x1b            @ 023A3DDC 800da0e1
    lsrs     r0, r0, #0x1f            @ 023A3DE0 a00fb0e1
    beq      loc_023A3E0C             @ 023A3DE4 0800000a
loc_023A3DE8:
    ldrh     r0, [r4, #0x1e]          @ 023A3DE8 be01d4e1
    lsl      r0, r0, #0x1d            @ 023A3DEC 800ea0e1
    lsr      r0, r0, #0x1f            @ 023A3DF0 a00fa0e1
    cmp      r0, #1                   @ 023A3DF4 010050e3
    bne      loc_023A3E14             @ 023A3DF8 0500001a
    ldrh     r0, [r7, #0x2c]          @ 023A3DFC bc02d7e1
    lsl      r0, r0, #0x1a            @ 023A3E00 000da0e1
    lsrs     r0, r0, #0x1f            @ 023A3E04 a00fb0e1
    bne      loc_023A3E14             @ 023A3E08 0100001a
loc_023A3E0C:
    mov      r1, #0xa                 @ 023A3E0C 0a10a0e3
    b        loc_023A3E48             @ 023A3E10 0c0000ea
loc_023A3E14:
    mov      r0, r6                   @ 023A3E14 0600a0e1
    bl       sub_0239CBE4             @ 023A3E18 71e3ffeb
    ldrh     r0, [sp, #0xa]           @ 023A3E1C ba00dde1
    tst      r0, #1                   @ 023A3E20 010010e3
    moveq    r1, #1                   @ 023A3E24 0110a003
    beq      loc_023A3E48             @ 023A3E28 0600000a
    tst      r0, #4                   @ 023A3E2C 040010e3
    moveq    r1, #0x12                @ 023A3E30 1210a003
    beq      loc_023A3E48             @ 023A3E34 0300000a
    ldrh     r1, [sp, #0x16]          @ 023A3E38 b611dde1
    mov      r0, r6                   @ 023A3E3C 0600a0e1
    bl       sub_0239CC04             @ 023A3E40 6fe3ffeb
    mov      r1, #0                   @ 023A3E44 0010a0e3
loc_023A3E48:
    ldr      r2, [sp, #0x1c]          @ 023A3E48 1c209de5
    mov      r0, r6                   @ 023A3E4C 0600a0e1
    bl       sub_023A2580             @ 023A3E50 caf9ffeb
    cmp      r0, #0                   @ 023A3E54 000050e3
    beq      thunk_023A3E60           @ 023A3E58 0000000a
    bl       wifi_hw_023A1DA0         @ 023A3E5C cff7ffeb

@ ======================================================================
@ thunk_023A3E60  [arm]  addr=0x023A3E60 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023A3E60:
    .arm
    add      sp, sp, #0x2c            @ 023A3E60 2cd08de2
    pop      {r3, r4, r5, r6, r7, r8, lr} @ 023A3E64 f841bde8
    bx       lr                       @ 023A3E68 1eff2fe1
    .word    0x0380FFF4          @ 023A3E6C
    .word    0x0000FFC2          @ 023A3E70

@ ======================================================================
@ wifi_hw_023A3E74  [arm]  addr=0x023A3E74 size=0xB4  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_023A2CE8, sub_023A4968, sub_023A28E8, wifi_hw_023A1DA0
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A3E74:
    .arm
    push     {r3, r4, lr}             @ 023A3E74 18402de9
    sub      sp, sp, #0x2c            @ 023A3E78 2cd04de2
    mov      r4, r0                   @ 023A3E7C 0040a0e1
    add      r0, r4, #0x1e            @ 023A3E80 1e0084e2
    mov      r1, #0x50                @ 023A3E84 5010a0e3
    bl       sub_023A2CE8             @ 023A3E88 96fbffeb
    cmp      r0, #0                   @ 023A3E8C 000050e3
    bne      loc_023A3F18             @ 023A3E90 2000001a
    ldrh     r0, [r4, #0x24]          @ 023A3E94 b402d4e1
    tst      r0, #1                   @ 023A3E98 010010e3
    bne      loc_023A3EAC             @ 023A3E9C 0200001a
    ldrh     r0, [r4, #8]             @ 023A3EA0 b800d4e1
    tst      r0, #0x8000              @ 023A3EA4 020910e3
    beq      loc_023A3F18             @ 023A3EA8 1a00000a
loc_023A3EAC:
    add      r1, sp, #0               @ 023A3EAC 00108de2
    mov      r0, #0                   @ 023A3EB0 0000a0e3
    mov      r2, #0x2c                @ 023A3EB4 2c20a0e3
    bl       #0x33ae63c               @ 023A3EB8 df2940eb
    add      r0, r4, #0x2c            @ 023A3EBC 2c0084e2
    str      r0, [sp]                 @ 023A3EC0 00008de5
    ldrh     r1, [r4, #6]             @ 023A3EC4 b610d4e1
    ldr      r0, [pc, #0x54]          @ 023A3EC8 54009fe5
    strh     r1, [sp, #8]             @ 023A3ECC b810cde1
    ldr      r0, [r0]                 @ 023A3ED0 000090e5
    add      r0, r0, #0x300           @ 023A3ED4 030c80e2
    ldrh     r0, [r0, #0x3a]          @ 023A3ED8 ba03d0e1
    lsl      r0, r0, #0x1e            @ 023A3EDC 000fa0e1
    lsrs     r0, r0, #0x1f            @ 023A3EE0 a00fb0e1
    moveq    r0, #0x800               @ 023A3EE4 020ba003
    strheq   r0, [sp, #0xc]           @ 023A3EE8 bc00cd01
    add      r0, sp, #0               @ 023A3EEC 00008de2
    bl       sub_023A4968             @ 023A3EF0 9c0200eb
    ldrh     r0, [sp, #0xa]           @ 023A3EF4 ba00dde1
    and      r0, r0, #1               @ 023A3EF8 010000e2
    cmp      r0, #1                   @ 023A3EFC 010050e3
    bne      loc_023A3F18             @ 023A3F00 0400001a
    add      r0, r4, #0x1e            @ 023A3F04 1e0084e2
    bl       sub_023A28E8             @ 023A3F08 76faffeb
    cmp      r0, #0                   @ 023A3F0C 000050e3
    beq      loc_023A3F18             @ 023A3F10 0000000a
    bl       wifi_hw_023A1DA0         @ 023A3F14 a1f7ffeb
loc_023A3F18:
    add      sp, sp, #0x2c            @ 023A3F18 2cd08de2
    pop      {r3, r4, lr}             @ 023A3F1C 1840bde8
    bx       lr                       @ 023A3F20 1eff2fe1
    .word    0x0380FFF4          @ 023A3F24

@ ======================================================================
@ sub_023A3F28  [arm]  addr=0x023A3F28 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A3F28:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A3F28 f84f2de9
    sub      sp, sp, #0x30            @ 023A3F2C 30d04de2
    ldr      r2, [pc, #0x3bc]         @ 023A3F30 bc239fe5
    mov      r5, r0                   @ 023A3F34 0050a0e1
    ldr      r2, [r2]                 @ 023A3F38 002092e5
    mov      r4, r1                   @ 023A3F3C 0140a0e1
    add      r0, r2, #0x400           @ 023A3F40 010b82e2
    ldrh     r1, [r0, #4]             @ 023A3F44 b410d0e1
    add      r0, r2, #4               @ 023A3F48 040082e2
    cmp      r1, #0x13                @ 023A3F4C 130051e3
    add      r6, r0, #0x400           @ 023A3F50 016b80e2
    bne      thunk_023A42E8           @ 023A3F54 e300001a
    ldr      r0, [r6, #0x18]          @ 023A3F58 180096e5
    ldr      r7, [r6, #0x1c]          @ 023A3F5C 1c7096e5
    add      sb, r0, #0x4e            @ 023A3F60 4e9080e2
    mov      r8, #0                   @ 023A3F64 0080a0e3
    b        loc_023A3FA0             @ 023A3F68 0c0000ea

@ ======================================================================
@ sub_023A3F6C  [arm]  addr=0x023A3F6C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239B2AC, sub_023A3F6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A3F6C:
    .arm
    mov      r0, sb                   @ 023A3F6C 0900a0e1
    add      r1, r5, #0x24            @ 023A3F70 241085e2
    bl       sub_0239B2AC             @ 023A3F74 ccdcffeb
    cmp      r0, #0                   @ 023A3F78 000050e3
    movne    r0, #1                   @ 023A3F7C 0100a013
    lslne    r0, r0, r8               @ 023A3F80 1008a011
    ldrhne   r1, [r7, #6]             @ 023A3F84 b610d711
    lslne    r0, r0, #0x10            @ 023A3F88 0008a011
    orrne    r0, r1, r0, lsr #16      @ 023A3F8C 20088111
    strhne   r0, [r7, #6]             @ 023A3F90 b600c711
    bne      thunk_023A42E8           @ 023A3F94 d300001a
    add      sb, sb, #6               @ 023A3F98 069089e2
    add      r8, r8, #1               @ 023A3F9C 018088e2
loc_023A3FA0:
    ldr      r0, [r6, #0x18]          @ 023A3FA0 180096e5
    ldrh     r0, [r0, #0x4c]          @ 023A3FA4 bc04d0e1
    cmp      r8, r0                   @ 023A3FA8 000058e1
    blo      sub_023A3F6C             @ 023A3FAC eeffff3a
    add      r8, r7, #0xa             @ 023A3FB0 0a8087e2
    mov      sb, #0                   @ 023A3FB4 0090a0e3
    b        loc_023A3FDC             @ 023A3FB8 070000ea

@ ======================================================================
@ sub_023A3FBC  [arm]  addr=0x023A3FBC size=0x138  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239B2AC, sub_023A3FBC, thunk_023A42E8, sub_023A4968, wifi_ram_read8, sub_023A42DC, sub_0239AF1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A3FBC:
    .arm
    add      r0, r5, #0x24            @ 023A3FBC 240085e2
    add      r1, r8, #4               @ 023A3FC0 041088e2
    bl       sub_0239B2AC             @ 023A3FC4 b8dcffeb
    cmp      r0, #0                   @ 023A3FC8 000050e3
    bne      thunk_023A42E8           @ 023A3FCC c500001a
    ldrh     r0, [r8]                 @ 023A3FD0 b000d8e1
    add      sb, sb, #1               @ 023A3FD4 019089e2
    add      r8, r8, r0, lsl #1       @ 023A3FD8 808088e0
loc_023A3FDC:
    ldrh     r0, [r7, #8]             @ 023A3FDC b800d7e1
    cmp      sb, r0                   @ 023A3FE0 000059e1
    blo      sub_023A3FBC             @ 023A3FE4 f4ffff3a
    mov      r0, #0                   @ 023A3FE8 0000a0e3
    mov      r1, r8                   @ 023A3FEC 0810a0e1
    mov      r2, #0x40                @ 023A3FF0 4020a0e3
    bl       #0x33ae608               @ 023A3FF4 832940eb
    ldrh     sb, [r5, #6]             @ 023A3FF8 b690d5e1
    cmp      sb, #0xc                 @ 023A3FFC 0c0059e3
    bls      thunk_023A42E8           @ 023A4000 b800009a
    cmp      r4, #0                   @ 023A4004 000054e3
    bne      loc_023A4058             @ 023A4008 1200001a
    add      r4, sp, #4               @ 023A400C 04408de2
    mov      r0, #0                   @ 023A4010 0000a0e3
    mov      r1, r4                   @ 023A4014 0410a0e1
    mov      r2, #0x2c                @ 023A4018 2c20a0e3
    bl       #0x33ae63c               @ 023A401C 862940eb
    add      r3, r5, #0x38            @ 023A4020 383085e2
    sub      r2, sb, #0xc             @ 023A4024 0c2049e2
    mov      r0, #0x38                @ 023A4028 3800a0e3
    strh     r0, [sp, #0x10]          @ 023A402C b001cde1
    mov      r1, #3                   @ 023A4030 0310a0e3
    str      r3, [sp, #4]             @ 023A4034 04308de5
    strh     r2, [sp, #0xc]           @ 023A4038 bc20cde1
    strh     r1, [sp, #0xe]           @ 023A403C be10cde1
    ldrh     r1, [r5, #8]             @ 023A4040 b810d5e1
    mov      r0, r4                   @ 023A4044 0400a0e1
    strh     r1, [sp, #8]             @ 023A4048 b810cde1
    ldrh     r1, [r5, #0x36]          @ 023A404C b613d5e1
    strh     r1, [sp, #0xa]           @ 023A4050 ba10cde1
    bl       sub_023A4968             @ 023A4054 430200eb
loc_023A4058:
    ldr      r0, [r4, #0x28]          @ 023A4058 280094e5
    cmp      r0, #0                   @ 023A405C 000050e3
    ldrheq   r0, [r4, #0x1a]          @ 023A4060 ba01d401
    beq      loc_023A407C             @ 023A4064 0400000a
    add      r0, r0, #1               @ 023A4068 010080e2
    bl       wifi_ram_read8           @ 023A406C b6deffeb
    sub      r0, r0, #8               @ 023A4070 080040e2
    strh     r0, [r8, #0x3c]          @ 023A4074 bc03c8e1
    ldrh     r0, [r8, #0x3c]          @ 023A4078 bc03d8e1
loc_023A407C:
    add      r0, r0, #0x41            @ 023A407C 410080e2
    lsr      r0, r0, #1               @ 023A4080 a000a0e1
    strh     r0, [r8]                 @ 023A4084 b000c8e1
    ldrh     r0, [r4, #0xa]           @ 023A4088 ba00d4e1
    and      r0, r0, #1               @ 023A408C 010000e2
    cmp      r0, #1                   @ 023A4090 010050e3
    bne      sub_023A42DC             @ 023A4094 9000001a
    ldr      r0, [pc, #0x254]         @ 023A4098 54029fe5
    ldrh     r1, [r8]                 @ 023A409C b010d8e1
    ldr      r0, [r0]                 @ 023A40A0 000090e5
    add      r0, r0, #0x400           @ 023A40A4 010b80e2
    ldrh     r0, [r0, #8]             @ 023A40A8 b800d0e1
    cmp      r0, r1                   @ 023A40AC 010050e1
    blo      sub_023A42DC             @ 023A40B0 8900003a
    ldrh     r1, [r5, #0x36]          @ 023A40B4 b613d5e1
    add      r0, r8, #4               @ 023A40B8 040088e2
    strh     r1, [r8, #0x2c]          @ 023A40BC bc12c8e1
    add      r1, r5, #0x24            @ 023A40C0 241085e2
    bl       sub_0239AF1C             @ 023A40C4 94dbffeb
    ldrh     r0, [r5, #0x34]          @ 023A40C8 b403d5e1
    strh     r0, [r8, #0x32]          @ 023A40CC b203c8e1
    ldrh     r0, [r5, #0x12]          @ 023A40D0 b201d5e1
    and      r0, r0, #0xff            @ 023A40D4 ff0000e2
    strh     r0, [r8, #2]             @ 023A40D8 b200c8e1
    ldr      r0, [r4, #0x28]          @ 023A40DC 280094e5
    cmp      r0, #0                   @ 023A40E0 000050e3
    beq      loc_023A4124             @ 023A40E4 0e00000a
    mov      r5, #0                   @ 023A40E8 0050a0e3
    add      sb, r8, #0x40            @ 023A40EC 409088e2
    b        loc_023A4114             @ 023A40F0 070000ea

@ ======================================================================
@ sub_023A40F4  [arm]  addr=0x023A40F4 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_023A40F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A40F4:
    .arm
    ldr      r0, [r4, #0x28]          @ 023A40F4 280094e5
    add      r0, r0, #0xa             @ 023A40F8 0a0080e2
    add      r0, r0, r5               @ 023A40FC 050080e0
    bl       wifi_ram_read8           @ 023A4100 91deffeb
    mov      r1, r0                   @ 023A4104 0010a0e1
    add      r0, sb, r5               @ 023A4108 050089e0
    bl       wifi_ram_write8          @ 023A410C 83deffeb
    add      r5, r5, #1               @ 023A4110 015085e2
loc_023A4114:
    ldrh     r0, [r8, #0x3c]          @ 023A4114 bc03d8e1
    cmp      r5, r0                   @ 023A4118 000055e1
    blo      sub_023A40F4             @ 023A411C f4ffff3a
    b        loc_023A41C8             @ 023A4120 280000ea
loc_023A4124:
    ldrh     r0, [r4, #0x18]          @ 023A4124 b801d4e1
    strh     r0, [r8, #0x3e]          @ 023A4128 be03c8e1
    ldrh     r0, [r4, #0x18]          @ 023A412C b801d4e1
    cmp      r0, #0                   @ 023A4130 000050e3
    beq      loc_023A41C8             @ 023A4134 2300000a
    add      sb, r5, #0x38            @ 023A4138 389085e2
    add      fp, r8, #0x40            @ 023A413C 40b088e2
    mov      sl, #0                   @ 023A4140 00a0a0e3
    b        loc_023A41BC             @ 023A4144 1c0000ea

@ ======================================================================
@ sub_023A4148  [arm]  addr=0x023A4148 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, sub_023A41B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A4148:
    .arm
    mov      r0, sb                   @ 023A4148 0900a0e1
    bl       wifi_ram_read8           @ 023A414C 7edeffeb
    mov      r5, r0                   @ 023A4150 0050a0e1
    add      r0, sb, #1               @ 023A4154 010089e2
    bl       wifi_ram_read8           @ 023A4158 7bdeffeb
    cmp      r5, #6                   @ 023A415C 060055e3
    bls      sub_023A41B4             @ 023A4160 1300009a
    ldr      r1, [r4, #0x28]          @ 023A4164 281094e5
    cmp      sb, r1                   @ 023A4168 010059e1
    beq      sub_023A41B4             @ 023A416C 1000000a
    add      r0, r0, #2               @ 023A4170 020080e2
    mov      r5, #0                   @ 023A4174 0050a0e3
    str      r0, [sp]                 @ 023A4178 00008de5
    b        loc_023A41A0             @ 023A417C 070000ea

@ ======================================================================
@ sub_023A4180  [arm]  addr=0x023A4180 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_023A4180
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A4180:
    .arm
    mov      r0, sb                   @ 023A4180 0900a0e1
    bl       wifi_ram_read8           @ 023A4184 70deffeb
    mov      r1, r0                   @ 023A4188 0010a0e1
    mov      r0, fp                   @ 023A418C 0b00a0e1
    bl       wifi_ram_write8          @ 023A4190 62deffeb
    add      fp, fp, #1               @ 023A4194 01b08be2
    add      sb, sb, #1               @ 023A4198 019089e2
    add      r5, r5, #1               @ 023A419C 015085e2
loc_023A41A0:
    ldr      r0, [sp]                 @ 023A41A0 00009de5
    cmp      r5, r0                   @ 023A41A4 000055e1
    blo      sub_023A4180             @ 023A41A8 f4ffff3a
    add      sl, sl, #1               @ 023A41AC 01a08ae2
    b        loc_023A41BC             @ 023A41B0 010000ea

@ ======================================================================
@ sub_023A41B4  [arm]  addr=0x023A41B4 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023A4148, wifi_ram_read8
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A41B4:
    .arm
    add      r0, r0, #2               @ 023A41B4 020080e2
    add      sb, sb, r0               @ 023A41B8 009089e0
loc_023A41BC:
    ldrh     r0, [r4, #0x18]          @ 023A41BC b801d4e1
    cmp      sl, r0                   @ 023A41C0 00005ae1
    blo      sub_023A4148             @ 023A41C4 dfffff3a
loc_023A41C8:
    ldr      r0, [r4, #0x1c]          @ 023A41C8 1c0094e5
    cmp      r0, #0                   @ 023A41CC 000050e3
    beq      loc_023A421C             @ 023A41D0 1100000a
    add      r0, r0, #1               @ 023A41D4 010080e2
    bl       wifi_ram_read8           @ 023A41D8 5bdeffeb
    strh     r0, [r8, #0xa]           @ 023A41DC ba00c8e1
    mov      r5, #0                   @ 023A41E0 0050a0e3
    add      sb, r8, #0xc             @ 023A41E4 0c9088e2
    b        loc_023A420C             @ 023A41E8 070000ea

@ ======================================================================
@ sub_023A41EC  [arm]  addr=0x023A41EC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_023A41EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A41EC:
    .arm
    ldr      r0, [r4, #0x1c]          @ 023A41EC 1c0094e5
    add      r0, r0, #2               @ 023A41F0 020080e2
    add      r0, r0, r5               @ 023A41F4 050080e0
    bl       wifi_ram_read8           @ 023A41F8 53deffeb
    mov      r1, r0                   @ 023A41FC 0010a0e1
    add      r0, sb, r5               @ 023A4200 050089e0
    bl       wifi_ram_write8          @ 023A4204 45deffeb
    add      r5, r5, #1               @ 023A4208 015085e2
loc_023A420C:
    ldrh     r0, [r8, #0xa]           @ 023A420C ba00d8e1
    cmp      r5, r0                   @ 023A4210 000055e1
    blo      sub_023A41EC             @ 023A4214 f4ffff3a
    b        loc_023A4240             @ 023A4218 080000ea
loc_023A421C:
    mov      sb, #0                   @ 023A421C 0090a0e3
    strh     sb, [r8, #0xa]           @ 023A4220 ba90c8e1
    add      r5, r8, #0xc             @ 023A4224 0c5088e2

@ ======================================================================
@ sub_023A4228  [arm]  addr=0x023A4228 size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_write8, sub_023A4228, wifi_ram_read8, sub_0239B9DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A4228:
    .arm
    mov      r1, #0                   @ 023A4228 0010a0e3
    add      r0, r5, sb               @ 023A422C 090085e0
    bl       wifi_ram_write8          @ 023A4230 3adeffeb
    add      sb, sb, #1               @ 023A4234 019089e2
    cmp      sb, #0x20                @ 023A4238 200059e3
    blo      sub_023A4228             @ 023A423C f9ffff3a
loc_023A4240:
    ldrh     r0, [r4, #0x14]          @ 023A4240 b401d4e1
    strh     r0, [r8, #0x2e]          @ 023A4244 be02c8e1
    ldrh     r0, [r4, #0x16]          @ 023A4248 b601d4e1
    strh     r0, [r8, #0x30]          @ 023A424C b003c8e1
    ldrh     r0, [r4, #0x12]          @ 023A4250 b201d4e1
    strh     r0, [r8, #0x36]          @ 023A4254 b603c8e1
    ldr      r0, [r4, #0x20]          @ 023A4258 200094e5
    cmp      r0, #0                   @ 023A425C 000050e3
    beq      loc_023A4270             @ 023A4260 0200000a
    add      r0, r0, #3               @ 023A4264 030080e2
    bl       wifi_ram_read8           @ 023A4268 37deffeb
    strh     r0, [r8, #0x38]          @ 023A426C b803c8e1
loc_023A4270:
    ldr      r0, [r4, #0x24]          @ 023A4270 240094e5
    cmp      r0, #0                   @ 023A4274 000050e3
    beq      loc_023A4288             @ 023A4278 0200000a
    add      r0, r0, #3               @ 023A427C 030080e2
    bl       wifi_ram_read8           @ 023A4280 31deffeb
    strh     r0, [r8, #0x34]          @ 023A4284 b403c8e1
loc_023A4288:
    ldrh     r1, [r7, #2]             @ 023A4288 b210d7e1
    ldrh     r0, [r8]                 @ 023A428C b000d8e1
    add      r0, r1, r0               @ 023A4290 000081e0
    strh     r0, [r7, #2]             @ 023A4294 b200c7e1
    ldrh     r0, [r7, #8]             @ 023A4298 b800d7e1
    add      r0, r0, #1               @ 023A429C 010080e2
    strh     r0, [r7, #8]             @ 023A42A0 b800c7e1
    ldrh     r1, [r6, #4]             @ 023A42A4 b410d6e1
    ldrh     r0, [r8]                 @ 023A42A8 b000d8e1
    sub      r0, r1, r0               @ 023A42AC 000041e0
    strh     r0, [r6, #4]             @ 023A42B0 b400c6e1
    ldrh     r0, [r6, #4]             @ 023A42B4 b400d6e1
    cmp      r0, #0x20                @ 023A42B8 200050e3
    bhs      thunk_023A42E8           @ 023A42BC 0900002a
    bl       sub_0239B9DC             @ 023A42C0 c5ddffeb
    mov      r2, #0x15                @ 023A42C4 1520a0e3
    mov      r0, #2                   @ 023A42C8 0200a0e3
    mov      r1, #0                   @ 023A42CC 0010a0e3
    strh     r2, [r6]                 @ 023A42D0 b020c6e1
    bl       #0x33a83f4               @ 023A42D4 461040eb
    b        thunk_023A42E8           @ 023A42D8 020000ea

@ ======================================================================
@ sub_023A42DC  [arm]  addr=0x023A42DC size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239AF1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A42DC:
    .arm
    ldr      r1, [pc, #0x14]          @ 023A42DC 14109fe5
    add      r0, r8, #4               @ 023A42E0 040088e2
    bl       sub_0239AF1C             @ 023A42E4 0cdbffeb

@ ======================================================================
@ thunk_023A42E8  [arm]  addr=0x023A42E8 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023A42E8:
    .arm
    add      sp, sp, #0x30            @ 023A42E8 30d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A42EC f84fbde8
    bx       lr                       @ 023A42F0 1eff2fe1
    .word    0x0380FFF4          @ 023A42F4
    .word    0x027F5F10          @ 023A42F8

@ ======================================================================
@ wifi_hw_023A42FC  [arm]  addr=0x023A42FC size=0x11C  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_023A2CE8, sub_0239CDB8, wifi_hw_023A4418, wifi_hw_0239CA18, sub_0239E964
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A42FC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A42FC f84f2de9
    mov      sl, r0                   @ 023A4300 00a0a0e1
    ldr      r0, [pc, #0x598]         @ 023A4304 98059fe5
    mov      fp, #0                   @ 023A4308 00b0a0e3
    ldr      r2, [r0]                 @ 023A430C 002090e5
    add      r0, r2, #0x600           @ 023A4310 060c82e2
    ldrh     r1, [r0, #0x94]          @ 023A4314 b419d0e1
    add      r0, r2, #4               @ 023A4318 040082e2
    tst      r1, #8                   @ 023A431C 080011e3
    add      r4, r2, #0x344           @ 023A4320 d14f82e2
    add      r5, r0, #0x400           @ 023A4324 015b80e2
    beq      loc_023A43A4             @ 023A4328 1d00000a
    ldr      r1, [pc, #0x574]         @ 023A432C 74159fe5 | HW: WiFi hardware
    add      r0, r2, #0x2c            @ 023A4330 2c0082e2
    ldrh     r2, [r1]                 @ 023A4334 b020d1e1 | HW: WiFi hardware
    add      r1, r0, #0x400           @ 023A4338 011b80e2
    tst      r2, #1                   @ 023A433C 010012e3
    beq      loc_023A4350             @ 023A4340 0200000a
    ldrh     r0, [r1]                 @ 023A4344 b000d1e1
    cmp      r0, #0                   @ 023A4348 000050e3
    bne      loc_023A43A4             @ 023A434C 1400001a
loc_023A4350:
    tst      r2, #4                   @ 023A4350 040012e3
    beq      loc_023A4364             @ 023A4354 0200000a
    ldrh     r0, [r1, #0x14]          @ 023A4358 b401d1e1
    cmp      r0, #0                   @ 023A435C 000050e3
    bne      loc_023A43A4             @ 023A4360 0f00001a
loc_023A4364:
    tst      r2, #8                   @ 023A4364 080012e3
    beq      loc_023A4378             @ 023A4368 0200000a
    ldrh     r0, [r1, #0x28]          @ 023A436C b802d1e1
    cmp      r0, #0                   @ 023A4370 000050e3
    bne      loc_023A43A4             @ 023A4374 0a00001a
loc_023A4378:
    ldr      r0, [pc, #0x52c]         @ 023A4378 2c059fe5 | HW: WiFi hardware
    ldrh     r0, [r0]                 @ 023A437C b000d0e1
    tst      r0, #1                   @ 023A4380 010010e3
    ldreq    r1, [pc, #0x524]         @ 023A4384 24159f05 | HW: WiFi hardware
    moveq    r0, #0x8000              @ 023A4388 0209a003
    strheq   fp, [r1]                 @ 023A438C b0b0c101 | HW: WiFi hardware
    strheq   r0, [r1]                 @ 023A4390 b000c101 | HW: WiFi hardware
    ldreq    r0, [pc, #0x508]         @ 023A4394 08059f05
    ldreq    r0, [r0]                 @ 023A4398 00009005
    addeq    r0, r0, #0x400           @ 023A439C 010b8002
    strheq   fp, [r0, #0xde]          @ 023A43A0 bebdc001
loc_023A43A4:
    add      r0, sl, #0x1e            @ 023A43A4 1e008ae2
    mov      r1, #0xb0                @ 023A43A8 b010a0e3
    bl       sub_023A2CE8             @ 023A43AC 4dfaffeb
    cmp      r0, #0                   @ 023A43B0 000050e3
    bne      loc_023A489C             @ 023A43B4 3801001a
    ldrh     r0, [sl, #0x2e]          @ 023A43B8 be02dae1
    ldrh     r6, [sl, #2]             @ 023A43BC b260dae1
    add      r0, r0, #1               @ 023A43C0 010080e2
    lsl      r0, r0, #0x10            @ 023A43C4 0008a0e1
    cmp      r6, #0                   @ 023A43C8 000056e3
    mov      r7, #0                   @ 023A43CC 0070a0e3
    lsr      r8, r0, #0x10            @ 023A43D0 2088a0e1
    moveq    sb, #0x13                @ 023A43D4 1390a003
    moveq    r7, #1                   @ 023A43D8 0170a003
    beq      loc_023A4860             @ 023A43DC 1f01000a
    ldrh     r0, [r4, #0xc]           @ 023A43E0 bc00d4e1
    cmp      r0, #1                   @ 023A43E4 010050e3
    bne      loc_023A4454             @ 023A43E8 1900001a
    mov      r0, r6                   @ 023A43EC 0600a0e1
    bl       sub_0239CDB8             @ 023A43F0 70e2ffeb
    cmp      r0, #0x20                @ 023A43F4 200050e3
    bls      wifi_hw_023A4418         @ 023A43F8 0600009a
    lsl      r0, r6, #0x10            @ 023A43FC 0608a0e1
    lsr      r0, r0, #0x10            @ 023A4400 2008a0e1
    mov      r1, #0x20                @ 023A4404 2010a0e3
    bl       wifi_hw_0239CA18         @ 023A4408 82e1ffeb
    add      r0, sl, #0x1e            @ 023A440C 1e008ae2
    mov      r1, #1                   @ 023A4410 0110a0e3
    bl       sub_0239E964             @ 023A4414 52e9ffeb

@ ======================================================================
@ wifi_hw_023A4418  [arm]  addr=0x023A4418 size=0x1CC  category=wifi_hw
@   - Accesses hardware: WiFi hardware
@   - Calls: sub_0239CE38, sub_0239CC44, sub_0239B2AC, sub_0239B9DC, wifi_hw_0239CA18, sub_023A2AF0, sub_0239BBA0, wifi_ram_read8
@   - Called from 1 known site(s)
@ ======================================================================
wifi_hw_023A4418:
    .arm
    ldrh     r0, [sl, #8]             @ 023A4418 b800dae1
    tst      r0, #0x400               @ 023A441C 010b10e3
    beq      loc_023A4454             @ 023A4420 0b00000a
    mov      r0, r6                   @ 023A4424 0600a0e1
    bl       sub_0239CE38             @ 023A4428 82e2ffeb
    cmp      r0, #0                   @ 023A442C 000050e3
    beq      loc_023A4454             @ 023A4430 0700000a
    mov      r7, #1                   @ 023A4434 0170a0e3
    mov      r0, r6                   @ 023A4438 0600a0e1
    mov      r1, #0                   @ 023A443C 0010a0e3
    strh     r7, [sl, #0x2c]          @ 023A4440 bc72cae1
    mov      sb, #0xf                 @ 023A4444 0f90a0e3
    mov      r8, #4                   @ 023A4448 0480a0e3
loc_023A444C:
    bl       sub_0239CC44             @ 023A444C fce1ffeb
    b        loc_023A4860             @ 023A4450 020100ea
loc_023A4454:
    ldrh     r0, [sl, #0x2c]          @ 023A4454 bc02dae1
    cmp      r0, #0                   @ 023A4458 000050e3
    beq      loc_023A446C             @ 023A445C 0200000a
    cmp      r0, #1                   @ 023A4460 010050e3
    beq      loc_023A454C             @ 023A4464 3800000a
    b        loc_023A4850             @ 023A4468 f80000ea
loc_023A446C:
    ldrh     r1, [r4, #0xc]           @ 023A446C bc10d4e1
    cmp      r1, #1                   @ 023A4470 010051e3
    ldreq    r0, [pc, #0x428]         @ 023A4474 28049f05
    ldreq    r0, [r0]                 @ 023A4478 00009005
    addeq    r0, r0, #0x300           @ 023A447C 030c8002
    ldrheq   r0, [r0, #0x32]          @ 023A4480 b203d001
    cmpeq    r0, #1                   @ 023A4484 01005003
    moveq    sb, #0xd                 @ 023A4488 0d90a003
    moveq    r7, #1                   @ 023A448C 0170a003
    beq      loc_023A4860             @ 023A4490 f200000a
    cmp      r1, #1                   @ 023A4494 010051e3
    bne      loc_023A44B8             @ 023A4498 0600001a
    ldrh     r0, [sl, #0x2e]          @ 023A449C be02dae1
    mov      r7, #1                   @ 023A44A0 0170a0e3
    cmp      r0, #1                   @ 023A44A4 010050e3
    moveq    sb, #0                   @ 023A44A8 0090a003
    movne    sb, #0xe                 @ 023A44AC 0e90a013
    movne    r8, #2                   @ 023A44B0 0280a013
    b        loc_023A4860             @ 023A44B4 e90000ea
loc_023A44B8:
    beq      loc_023A4860             @ 023A44B8 e800000a
    ldrh     r0, [sl, #0x2e]          @ 023A44BC be02dae1
    cmp      r0, #2                   @ 023A44C0 020050e3
    ldreq    r1, [r5, #0x18]          @ 023A44C4 18109505
    ldrheq   r0, [r1, #0x16]          @ 023A44C8 b601d101
    cmpeq    r0, #0                   @ 023A44CC 00005003
    bne      loc_023A4860             @ 023A44D0 e200001a
    add      r0, r1, #0x10            @ 023A44D4 100081e2
    add      r1, sl, #0x1e            @ 023A44D8 1e108ae2
    bl       sub_0239B2AC             @ 023A44DC 72dbffeb
    cmp      r0, #0                   @ 023A44E0 000050e3
    beq      loc_023A4860             @ 023A44E4 dd00000a
    ldrh     r0, [r5]                 @ 023A44E8 b000d5e1
    cmp      r0, #0x31                @ 023A44EC 310050e3
    bne      loc_023A4860             @ 023A44F0 da00001a
    bl       sub_0239B9DC             @ 023A44F4 38ddffeb
    ldrh     r0, [sl, #0x30]          @ 023A44F8 b003dae1
    cmp      r0, #0                   @ 023A44FC 000050e3
    ldrne    r1, [r5, #0x1c]          @ 023A4500 1c109515
    movne    r0, #0xc                 @ 023A4504 0c00a013
    strhne   r0, [r1, #4]             @ 023A4508 b400c111
    ldrhne   r1, [sl, #0x30]          @ 023A450C b013da11
    ldrne    r0, [r5, #0x1c]          @ 023A4510 1c009515
    strhne   r1, [r0, #6]             @ 023A4514 b610c011
    bne      loc_023A4534             @ 023A4518 0500001a
    mov      r0, #0x30                @ 023A451C 3000a0e3
    bl       #0x33a9004               @ 023A4520 b71240eb
    ldr      r0, [r5, #0x1c]          @ 023A4524 1c0095e5
    strh     fp, [r0, #4]             @ 023A4528 b4b0c0e1
    ldr      r0, [r5, #0x1c]          @ 023A452C 1c0095e5
    strh     fp, [r0, #6]             @ 023A4530 b6b0c0e1
loc_023A4534:
    mov      r0, #2                   @ 023A4534 0200a0e3
    mov      r2, #0x35                @ 023A4538 3520a0e3
    mov      r1, r0                   @ 023A453C 0010a0e1
    strh     r2, [r5]                 @ 023A4540 b020c5e1
    bl       #0x33a83f4               @ 023A4544 aa0f40eb
    b        loc_023A4860             @ 023A4548 c40000ea
loc_023A454C:
    ldrh     r0, [r4, #0xc]           @ 023A454C bc00d4e1
    cmp      r0, #1                   @ 023A4550 010050e3
    bne      loc_023A46FC             @ 023A4554 6800001a
    lsl      r0, r6, #0x10            @ 023A4558 0608a0e1
    lsr      r0, r0, #0x10            @ 023A455C 2008a0e1
    mov      r1, #0x20                @ 023A4560 2010a0e3
    bl       wifi_hw_0239CA18         @ 023A4564 2be1ffeb
    ldrh     r0, [sl, #0x2e]          @ 023A4568 be02dae1
    cmp      r0, #1                   @ 023A456C 010050e3
    bne      loc_023A4604             @ 023A4570 2300001a
    mov      r2, #1                   @ 023A4574 0120a0e3
    add      r0, sl, #0x1e            @ 023A4578 1e008ae2
    mov      r1, #0x80                @ 023A457C 8010a0e3
    bl       sub_023A2AF0             @ 023A4580 5af9ffeb
    movs     r4, r0                   @ 023A4584 0040b0e1
    beq      loc_023A4860             @ 023A4588 b400000a
    ldrh     r1, [sl, #0x2c]          @ 023A458C bc12dae1
    ldr      r0, [pc, #0x31c]         @ 023A4590 1c039fe5 | HW: WiFi hardware
    strh     r1, [r4, #0x2c]          @ 023A4594 bc12c4e1
    strh     r8, [r4, #0x2e]          @ 023A4598 be82c4e1
    strh     fp, [r4, #0x30]          @ 023A459C b0b3c4e1
    ldrh     r1, [r0]                 @ 023A45A0 b010d0e1 | HW: WiFi hardware
    ldrh     r0, [r0]                 @ 023A45A4 b000d0e1
    add      r0, r1, r0, lsl #8       @ 023A45A8 000481e0
    lsl      r0, r0, #0x10            @ 023A45AC 0008a0e1
    lsrs     r5, r0, #0x10            @ 023A45B0 2058b0e1
    moveq    r5, #1                   @ 023A45B4 0150a003
    mov      r0, r5                   @ 023A45B8 0500a0e1
    bl       sub_0239BBA0             @ 023A45BC 77ddffeb
    mov      r0, r6                   @ 023A45C0 0600a0e1
    mov      r1, r5                   @ 023A45C4 0510a0e1
    bl       sub_0239CC44             @ 023A45C8 9de1ffeb
    add      r0, r4, #0x33            @ 023A45CC 330084e2
    add      r6, r4, #0x34            @ 023A45D0 346084e2
    bl       wifi_ram_read8           @ 023A45D4 5cddffeb
    mov      fp, r0                   @ 023A45D8 00b0a0e1
    mov      r5, #0                   @ 023A45DC 0050a0e3
    b        loc_023A45F0             @ 023A45E0 020000ea

@ ======================================================================
@ sub_023A45E4  [arm]  addr=0x023A45E4 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BBB8, sub_023A45E4, wifi_hw_023A1DA0, sub_0239CDB8, sub_0239CE38, wifi_ram_read8, sub_0239BBA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A45E4:
    .arm
    bl       sub_0239BBB8             @ 023A45E4 73ddffeb
    strh     r0, [r6], #2             @ 023A45E8 b200c6e0
    add      r5, r5, #2               @ 023A45EC 025085e2
loc_023A45F0:
    cmp      r5, fp                   @ 023A45F0 0b0055e1
    blo      sub_023A45E4             @ 023A45F4 faffff3a
    mov      r0, r4                   @ 023A45F8 0400a0e1
loc_023A45FC:
    bl       wifi_hw_023A1DA0         @ 023A45FC e7f5ffeb
    b        loc_023A4860             @ 023A4600 960000ea
loc_023A4604:
    cmp      r0, #3                   @ 023A4604 030050e3
    mov      r0, r6                   @ 023A4608 0600a0e1
    bne      loc_023A46E4             @ 023A460C 3400001a
    bl       sub_0239CDB8             @ 023A4610 e8e1ffeb
    cmp      r0, #0x20                @ 023A4614 200050e3
    bne      loc_023A462C             @ 023A4618 0300001a
    mov      r0, r6                   @ 023A461C 0600a0e1
    bl       sub_0239CE38             @ 023A4620 04e2ffeb
    cmp      r0, #0                   @ 023A4624 000050e3
    bne      loc_023A4638             @ 023A4628 0200001a
loc_023A462C:
    mov      sb, #1                   @ 023A462C 0190a0e3
    mov      r7, sb                   @ 023A4630 0970a0e1
    b        loc_023A4860             @ 023A4634 890000ea
loc_023A4638:
    add      r0, sl, #0x32            @ 023A4638 32008ae2
    bl       wifi_ram_read8           @ 023A463C 42ddffeb
    cmp      r0, #0x10                @ 023A4640 100050e3
    movne    r0, #0                   @ 023A4644 0000a013
    bne      loc_023A46B8             @ 023A4648 1a00001a
    ldrh     r0, [sl, #2]             @ 023A464C b200dae1
    bl       sub_0239CE38             @ 023A4650 f8e1ffeb
    bl       sub_0239BBA0             @ 023A4654 51ddffeb
    add      r0, sl, #0x33            @ 023A4658 33008ae2
    add      r7, sl, #0x34            @ 023A465C 34708ae2
    bl       wifi_ram_read8           @ 023A4660 39ddffeb
    mov      r4, r0                   @ 023A4664 0040a0e1
    mov      r5, #0                   @ 023A4668 0050a0e3
    b        loc_023A4688             @ 023A466C 050000ea

@ ======================================================================
@ sub_023A4670  [arm]  addr=0x023A4670 size=0x248  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239BBB8, sub_023A4670, sub_0239CC44, sub_0239B2AC, sub_0239B9DC, wifi_ram_read8, sub_023A2AF0, wifi_hw_023A1DA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A4670:
    .arm
    bl       sub_0239BBB8             @ 023A4670 50ddffeb
    ldrh     r1, [r7], #2             @ 023A4674 b210d7e0
    cmp      r1, r0                   @ 023A4678 000051e1
    movne    r0, #0                   @ 023A467C 0000a013
    bne      loc_023A46B8             @ 023A4680 0c00001a
    add      r5, r5, #1               @ 023A4684 015085e2
loc_023A4688:
    cmp      r5, r4, lsr #1           @ 023A4688 a40055e1
    blo      sub_023A4670             @ 023A468C f7ffff3a
    tst      r4, #1                   @ 023A4690 010014e3
    beq      loc_023A46B4             @ 023A4694 0600000a
    bl       sub_0239BBB8             @ 023A4698 46ddffeb
    ldrh     r1, [r7]                 @ 023A469C b010d7e1
    and      r0, r0, #0xff            @ 023A46A0 ff0000e2
    and      r1, r1, #0xff            @ 023A46A4 ff1001e2
    cmp      r1, r0                   @ 023A46A8 000051e1
    movne    r0, #0                   @ 023A46AC 0000a013
    bne      loc_023A46B8             @ 023A46B0 0000001a
loc_023A46B4:
    mov      r0, #1                   @ 023A46B4 0100a0e3
loc_023A46B8:
    cmp      r0, #0                   @ 023A46B8 000050e3
    mov      r7, #1                   @ 023A46BC 0170a0e3
    bne      loc_023A46D4             @ 023A46C0 0300001a
    mov      r0, r6                   @ 023A46C4 0600a0e1
    mov      r1, #0                   @ 023A46C8 0010a0e3
    mov      sb, #0xf                 @ 023A46CC 0f90a0e3
    b        loc_023A444C             @ 023A46D0 5dffffea
loc_023A46D4:
    mov      sb, #0                   @ 023A46D4 0090a0e3
    mov      r0, r6                   @ 023A46D8 0600a0e1
    mov      r1, sb                   @ 023A46DC 0910a0e1
    b        loc_023A444C             @ 023A46E0 59ffffea
loc_023A46E4:
    mov      r1, #0                   @ 023A46E4 0010a0e3
    bl       sub_0239CC44             @ 023A46E8 55e1ffeb
    mov      sb, #0xe                 @ 023A46EC 0e90a0e3
    mov      r8, #2                   @ 023A46F0 0280a0e3
    mov      r7, #1                   @ 023A46F4 0170a0e3
    b        loc_023A4860             @ 023A46F8 580000ea
loc_023A46FC:
    ldr      r1, [r5, #0x18]          @ 023A46FC 181095e5
    ldrh     r0, [r1, #0x16]          @ 023A4700 b601d1e1
    cmp      r0, #1                   @ 023A4704 010050e3
    bne      loc_023A4860             @ 023A4708 5400001a
    add      r0, r1, #0x10            @ 023A470C 100081e2
    add      r1, sl, #0x1e            @ 023A4710 1e108ae2
    bl       sub_0239B2AC             @ 023A4714 e4daffeb
    cmp      r0, #0                   @ 023A4718 000050e3
    beq      loc_023A4860             @ 023A471C 4f00000a
    ldrh     r0, [sl, #0x2e]          @ 023A4720 be02dae1
    cmp      r0, #2                   @ 023A4724 020050e3
    bne      loc_023A47FC             @ 023A4728 3300001a
    ldrh     r0, [r5]                 @ 023A472C b000d5e1
    cmp      r0, #0x31                @ 023A4730 310050e3
    bne      loc_023A4860             @ 023A4734 4900001a
    ldrh     r0, [sl, #0x30]          @ 023A4738 b003dae1
    cmp      r0, #0                   @ 023A473C 000050e3
    beq      loc_023A4780             @ 023A4740 0e00000a
    bl       sub_0239B9DC             @ 023A4744 a4dcffeb
    mov      r0, #0x35                @ 023A4748 3500a0e3
    strh     r0, [r5]                 @ 023A474C b000c5e1
    ldr      r1, [r5, #0x1c]          @ 023A4750 1c1095e5
    mov      r0, #0xc                 @ 023A4754 0c00a0e3
    strh     r0, [r1, #4]             @ 023A4758 b400c1e1
    mov      r0, #2                   @ 023A475C 0200a0e3
    ldrh     r3, [sl, #0x30]          @ 023A4760 b033dae1
    ldr      r2, [r5, #0x1c]          @ 023A4764 1c2095e5
    mov      r1, r0                   @ 023A4768 0010a0e1
    strh     r3, [r2, #6]             @ 023A476C b630c2e1
    bl       #0x33a83f4               @ 023A4770 1f0f40eb
    mov      r0, #0x20                @ 023A4774 2000a0e3
    bl       #0x33a9004               @ 023A4778 211240eb
    b        loc_023A4860             @ 023A477C 370000ea
loc_023A4780:
    mov      r1, #0x33                @ 023A4780 3310a0e3
    add      r0, sl, #0x32            @ 023A4784 32008ae2
    strh     r1, [r5]                 @ 023A4788 b010c5e1
    bl       wifi_ram_read8           @ 023A478C eedcffeb
    cmp      r0, #0x10                @ 023A4790 100050e3
    bne      loc_023A4860             @ 023A4794 3100001a
    add      r0, sl, #0x33            @ 023A4798 33008ae2
    bl       wifi_ram_read8           @ 023A479C eadcffeb
    mov      r1, r0                   @ 023A47A0 0010a0e1
    add      r0, sl, #0x1e            @ 023A47A4 1e008ae2
    mov      r2, #1                   @ 023A47A8 0120a0e3
    bl       sub_023A2AF0             @ 023A47AC cff8ffeb
    movs     r4, r0                   @ 023A47B0 0040b0e1
    beq      loc_023A4860             @ 023A47B4 2900000a
    ldrh     r1, [r4, #0x14]          @ 023A47B8 b411d4e1
    add      r0, sl, #0x33            @ 023A47BC 33008ae2
    orr      r1, r1, #0x4000          @ 023A47C0 011981e3
    strh     r1, [r4, #0x14]          @ 023A47C4 b411c4e1
    bl       wifi_ram_read8           @ 023A47C8 dfdcffeb
    mov      r2, r0                   @ 023A47CC 0020a0e1
    add      r0, sl, #0x2c            @ 023A47D0 2c008ae2
    add      r1, r4, #0x2c            @ 023A47D4 2c1084e2
    add      r2, r2, #8               @ 023A47D8 082082e2
    bl       #0x33ae620               @ 023A47DC 8f2740eb
    ldrh     r1, [sl, #0x2c]          @ 023A47E0 bc12dae1
    mov      r0, #3                   @ 023A47E4 0300a0e3
    strh     r1, [r4, #0x2c]          @ 023A47E8 bc12c4e1
    strh     r0, [r4, #0x2e]          @ 023A47EC be02c4e1
    mov      r0, r4                   @ 023A47F0 0400a0e1
    strh     fp, [r4, #0x30]          @ 023A47F4 b0b3c4e1
    b        loc_023A45FC             @ 023A47F8 7fffffea
loc_023A47FC:
    cmp      r0, #4                   @ 023A47FC 040050e3
    ldrheq   r0, [r5]                 @ 023A4800 b000d501
    cmpeq    r0, #0x33                @ 023A4804 33005003
    bne      loc_023A4860             @ 023A4808 1400001a
    bl       sub_0239B9DC             @ 023A480C 72dcffeb
    ldrh     r0, [sl, #0x30]          @ 023A4810 b003dae1
    cmp      r0, #0                   @ 023A4814 000050e3
    ldrne    r1, [r5, #0x1c]          @ 023A4818 1c109515
    movne    r0, #0xc                 @ 023A481C 0c00a013
    strhne   r0, [r1, #4]             @ 023A4820 b400c111
    ldrhne   r1, [sl, #0x30]          @ 023A4824 b013da11
    ldrne    r0, [r5, #0x1c]          @ 023A4828 1c009515
    strhne   r1, [r0, #6]             @ 023A482C b610c011
    bne      loc_023A484C             @ 023A4830 0500001a
    mov      r0, #0x30                @ 023A4834 3000a0e3
    bl       #0x33a9004               @ 023A4838 f11140eb
    ldr      r0, [r5, #0x1c]          @ 023A483C 1c0095e5
    strh     fp, [r0, #4]             @ 023A4840 b4b0c0e1
    ldr      r0, [r5, #0x1c]          @ 023A4844 1c0095e5
    strh     fp, [r0, #6]             @ 023A4848 b6b0c0e1
loc_023A484C:
    b        loc_023A4534             @ 023A484C 38ffffea
loc_023A4850:
    ldrh     r0, [r4, #0xc]           @ 023A4850 bc00d4e1
    cmp      r0, #1                   @ 023A4854 010050e3
    moveq    sb, #0xd                 @ 023A4858 0d90a003
    moveq    r7, #1                   @ 023A485C 0170a003
loc_023A4860:
    cmp      r7, #0                   @ 023A4860 000057e3
    beq      loc_023A489C             @ 023A4864 0c00000a
    mov      r2, #1                   @ 023A4868 0120a0e3
    cmp      sb, #0                   @ 023A486C 000059e3
    moveq    r2, #0                   @ 023A4870 0020a003
    add      r0, sl, #0x1e            @ 023A4874 1e008ae2
    mov      r1, #0                   @ 023A4878 0010a0e3
    bl       sub_023A2AF0             @ 023A487C 9bf8ffeb
    cmp      r0, #0                   @ 023A4880 000050e3
    beq      loc_023A489C             @ 023A4884 0400000a
    ldrh     r1, [sl, #0x2c]          @ 023A4888 bc12dae1
    strh     r1, [r0, #0x2c]          @ 023A488C bc12c0e1
    strh     r8, [r0, #0x2e]          @ 023A4890 be82c0e1
    strh     sb, [r0, #0x30]          @ 023A4894 b093c0e1
    bl       wifi_hw_023A1DA0         @ 023A4898 40f5ffeb
loc_023A489C:
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A489C f84fbde8
    bx       lr                       @ 023A48A0 1eff2fe1
    .word    0x0380FFF4          @ 023A48A4
    .word    0x048080B0          @ 023A48A8 | HW: WiFi hardware
    .word    0x0480819C          @ 023A48AC | HW: WiFi hardware
    .word    0x04808032          @ 023A48B0 | HW: WiFi hardware
    .word    0x04808044          @ 023A48B4 | HW: WiFi hardware

@ ======================================================================
@ sub_023A48B8  [arm]  addr=0x023A48B8 size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239CDB8, thunk_023A495C, wifi_hw_0239CA18, sub_0239E964, wifi_hw_023A1A94, sub_0239B2AC, wifi_hw_0239AE80
@   - Called from 0 known site(s)
@ ======================================================================
sub_023A48B8:
    .arm
    push     {r3, r4, r5, lr}         @ 023A48B8 38402de9
    ldr      r1, [pc, #0xa0]          @ 023A48BC a0109fe5
    mov      r4, r0                   @ 023A48C0 0040a0e1
    ldr      r0, [r1]                 @ 023A48C4 000091e5
    ldrh     r5, [r4, #2]             @ 023A48C8 b250d4e1
    add      r1, r0, #0x344           @ 023A48CC d11f80e2
    ldrh     r0, [r1, #0xc]           @ 023A48D0 bc00d1e1
    cmp      r0, #1                   @ 023A48D4 010050e3
    beq      loc_023A48EC             @ 023A48D8 0300000a
    cmp      r0, #2                   @ 023A48DC 020050e3
    cmpne    r0, #3                   @ 023A48E0 03005013
    beq      loc_023A4924             @ 023A48E4 0e00000a
    b        thunk_023A495C           @ 023A48E8 1b0000ea
loc_023A48EC:
    mov      r0, r5                   @ 023A48EC 0500a0e1
    bl       sub_0239CDB8             @ 023A48F0 30e1ffeb
    cmp      r0, #0x20                @ 023A48F4 200050e3
    bls      thunk_023A495C           @ 023A48F8 1700009a
    lsl      r0, r5, #0x10            @ 023A48FC 0508a0e1
    lsr      r0, r0, #0x10            @ 023A4900 2008a0e1
    mov      r1, #0x20                @ 023A4904 2010a0e3
    bl       wifi_hw_0239CA18         @ 023A4908 42e0ffeb
    ldrh     r1, [r4, #0x2c]          @ 023A490C bc12d4e1
    add      r0, r4, #0x1e            @ 023A4910 1e0084e2
    bl       sub_0239E964             @ 023A4914 12e8ffeb
    mov      r0, r5                   @ 023A4918 0500a0e1
    bl       wifi_hw_023A1A94         @ 023A491C 5cf4ffeb
    b        thunk_023A495C           @ 023A4920 0d0000ea
loc_023A4924:
    ldrh     r0, [r1, #8]             @ 023A4924 b800d1e1
    cmp      r0, #0x20                @ 023A4928 200050e3
    bls      thunk_023A495C           @ 023A492C 0a00009a
    add      r0, r4, #0x1e            @ 023A4930 1e0084e2
    add      r1, r1, #0x82            @ 023A4934 821081e2
    bl       sub_0239B2AC             @ 023A4938 5bdaffeb
    cmp      r0, #0                   @ 023A493C 000050e3
    beq      thunk_023A495C           @ 023A4940 0500000a
    mov      r0, #0x20                @ 023A4944 2000a0e3
    bl       #0x33a9004               @ 023A4948 ad1140eb
    bl       wifi_hw_0239AE80         @ 023A494C 4bd9ffeb
    ldrh     r1, [r4, #0x2c]          @ 023A4950 bc12d4e1
    add      r0, r4, #0x1e            @ 023A4954 1e0084e2
    bl       sub_0239E964             @ 023A4958 01e8ffeb

@ ======================================================================
@ thunk_023A495C  [arm]  addr=0x023A495C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023A495C:
    .arm
    pop      {r3, r4, r5, lr}         @ 023A495C 3840bde8
    bx       lr                       @ 023A4960 1eff2fe1
    .word    0x0380FFF4          @ 023A4964

@ ======================================================================
@ sub_023A4968  [arm]  addr=0x023A4968 size=0x234  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, sub_023A4B9C
@   - Called from 4 known site(s)
@ ======================================================================
sub_023A4968:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A4968 f84f2de9
    ldr      r1, [pc, #0x2fc]         @ 023A496C fc129fe5
    mov      sb, r0                   @ 023A4970 0090a0e1
    ldr      r1, [r1]                 @ 023A4974 001091e5
    ldrh     r0, [sb, #0xc]           @ 023A4978 bc00d9e1
    add      r4, r1, #0x344           @ 023A497C d14f81e2
    tst      r0, #0x800               @ 023A4980 020b10e3
    ldrhne   r0, [sb, #0xa]           @ 023A4984 ba00d911
    ldrh     r1, [r4, #0x7a]          @ 023A4988 ba17d4e1
    orrne    r0, r0, #1               @ 023A498C 01008013
    strhne   r0, [sb, #0xa]           @ 023A4990 ba00c911
    ldr      r0, [pc, #0x2d8]         @ 023A4994 d8029fe5
    ldr      r5, [sb]                 @ 023A4998 005099e5
    ldrh     r6, [sb, #8]             @ 023A499C b860d9e1
    strh     r1, [sb, #0x12]          @ 023A49A0 b211c9e1
    sub      fp, r0, #2               @ 023A49A4 02b040e2
    add      sl, r0, #1               @ 023A49A8 01a080e2
    b        loc_023A4BE4             @ 023A49AC 8c0000ea
loc_023A49B0:
    mov      r0, r5                   @ 023A49B0 0500a0e1
    bl       wifi_ram_read8           @ 023A49B4 64dcffeb
    mov      r8, r0                   @ 023A49B8 0080a0e1
    add      r0, r5, #1               @ 023A49BC 010085e2
    add      r5, r5, #2               @ 023A49C0 025085e2
    bl       wifi_ram_read8           @ 023A49C4 60dcffeb
    mov      r7, r0                   @ 023A49C8 0070a0e1
    cmp      r8, #6                   @ 023A49CC 060058e3
    bhi      loc_023A49F0             @ 023A49D0 0600008a
    add      r0, pc, r8, lsl #1       @ 023A49D4 88008fe0
    ldrh     r0, [r0, #4]             @ 023A49D8 b400d0e1
    add      pc, pc, r0               @ 023A49DC 00f08fe0
    .word    0x00800018          @ 023A49E0
    .word    0x00E001F4          @ 023A49E4
    .word    0x01380154          @ 023A49E8
    .word    0x01F201F4          @ 023A49EC
loc_023A49F0:
    cmp      r8, #0xdd                @ 023A49F0 dd0058e3
    beq      loc_023A4B54             @ 023A49F4 5600000a
    b        loc_023A4BB8             @ 023A49F8 6e0000ea
    .word    0xE3570020          @ 023A49FC
    .word    0x8A000074          @ 023A4A00
    .word    0xE1D910BC          @ 023A4A04
    .word    0xE2450002          @ 023A4A08
    .word    0xE3811001          @ 023A4A0C
    .word    0xE1C910BC          @ 023A4A10
    .word    0xE589001C          @ 023A4A14
    .word    0xE3570000          @ 023A4A18
    .word    0x1A000005          @ 023A4A1C
    .word    0xE1D900BC          @ 023A4A20
    .word    0xE3100B02          @ 023A4A24
    .word    0x11D900BA          @ 023A4A28
    .word    0x13800001          @ 023A4A2C
    .word    0x11C900BA          @ 023A4A30
    .word    0x1A000067          @ 023A4A34
    .word    0xE1D910BA          @ 023A4A38
    .word    0xE1A00807          @ 023A4A3C
    .word    0xE001200A          @ 023A4A40
    .word    0xE1C920BA          @ 023A4A44
    .word    0xE1A01005          @ 023A4A48
    .word    0xE1A00820          @ 023A4A4C
    .word    0xEBFFD9E1          @ 023A4A50
    .word    0xE3500000          @ 023A4A54
    .word    0x11D900BA          @ 023A4A58
    .word    0x13800001          @ 023A4A5C
    .word    0xEA00002B          @ 023A4A60
    .word    0xE3570001          @ 023A4A64
    .word    0x3A00005A          @ 023A4A68
    .word    0xE1D910BC          @ 023A4A6C
    .word    0xE2450002          @ 023A4A70
    .word    0xE3811004          @ 023A4A74
    .word    0xE1C910BC          @ 023A4A78
    .word    0xE2891014          @ 023A4A7C
    .word    0xEBFFDA1D          @ 023A4A80
    .word    0xE1D406B0          @ 023A4A84
    .word    0xE1D426B2          @ 023A4A88
    .word    0xE1D911B4          @ 023A4A8C
    .word    0xE1802002          @ 023A4A90
    .word    0xE1E02002          @ 023A4A94
    .word    0xE1110002          @ 023A4A98
    .word    0x01D921B6          @ 023A4A9C
    .word    0x01811002          @ 023A4AA0
    .word    0x00001001          @ 023A4AA4
    .word    0x01500001          @ 023A4AA8
    .word    0x01D900BA          @ 023A4AAC
    .word    0x03800004          @ 023A4AB0
    .word    0x01C900BA          @ 023A4AB4
    .word    0x11D900BA          @ 023A4AB8
    .word    0x1000000B          @ 023A4ABC
    .word    0xEA000013          @ 023A4AC0
    .word    0xE3570001          @ 023A4AC4
    .word    0x3A000042          @ 023A4AC8
    .word    0xE1D910BC          @ 023A4ACC
    .word    0xE1A00005          @ 023A4AD0
    .word    0xE3811002          @ 023A4AD4
    .word    0xE1C910BC          @ 023A4AD8
    .word    0xEBFFDC1A          @ 023A4ADC
    .word    0xE1C901B2          @ 023A4AE0
    .word    0xE59F0184          @ 023A4AE4
    .word    0xE1D911B2          @ 023A4AE8
    .word    0xE5900000          @ 023A4AEC
    .word    0xE590041C          @ 023A4AF0
    .word    0xE1D004BA          @ 023A4AF4
    .word    0xE1510000          @ 023A4AF8
    .word    0x01D900BA          @ 023A4AFC
    .word    0x03800002          @ 023A4B00
    .word    0x01C900BA          @ 023A4B04
    .word    0x11D910BA          @ 023A4B08
    .word    0x159F0160          @ 023A4B0C
    .word    0x10010000          @ 023A4B10
    .word    0x11C900BA          @ 023A4B14
    .word    0xEA00002E          @ 023A4B18
    .word    0xE3570003          @ 023A4B1C
    .word    0x21D910BC          @ 023A4B20
    .word    0x22450002          @ 023A4B24
    .word    0x23811C01          @ 023A4B28
    .word    0x21C910BC          @ 023A4B2C
    .word    0x25890024          @ 023A4B30
    .word    0xEA000027          @ 023A4B34
    .word    0xE3570006          @ 023A4B38
    .word    0x21D910BC          @ 023A4B3C
    .word    0x22450002          @ 023A4B40
    .word    0x23811C02          @ 023A4B44
    .word    0x21C910BC          @ 023A4B48
    .word    0x25890020          @ 023A4B4C
    .word    0xEA000020          @ 023A4B50
loc_023A4B54:
    cmp      r7, #8                   @ 023A4B54 080057e3
    blo      sub_023A4B9C             @ 023A4B58 0f00003a
    mov      r0, r5                   @ 023A4B5C 0500a0e1
    bl       wifi_ram_read8           @ 023A4B60 f9dbffeb
    cmp      r0, #0                   @ 023A4B64 000050e3
    bne      sub_023A4B9C             @ 023A4B68 0b00001a
    add      r0, r5, #1               @ 023A4B6C 010085e2
    bl       wifi_ram_read8           @ 023A4B70 f5dbffeb
    cmp      r0, #9                   @ 023A4B74 090050e3
    bne      sub_023A4B9C             @ 023A4B78 0700001a
    add      r0, r5, #2               @ 023A4B7C 020085e2
    bl       wifi_ram_read8           @ 023A4B80 f1dbffeb
    cmp      r0, #0xbf                @ 023A4B84 bf0050e3
    bne      sub_023A4B9C             @ 023A4B88 0300001a
    add      r0, r5, #3               @ 023A4B8C 030085e2
    bl       wifi_ram_read8           @ 023A4B90 eddbffeb
    cmp      r0, #0                   @ 023A4B94 000050e3
    beq      loc_023A4BA0             @ 023A4B98 0000000a

@ ======================================================================
@ sub_023A4B9C  [arm]  addr=0x023A4B9C size=0xDC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A4B9C:
    .arm
    b        loc_023A4BB8             @ 023A4B9C 050000ea
loc_023A4BA0:
    ldrh     r1, [sb, #0xc]           @ 023A4BA0 bc10d9e1
    sub      r0, r5, #2               @ 023A4BA4 020045e2
    orr      r1, r1, #0x400           @ 023A4BA8 011b81e3
    strh     r1, [sb, #0xc]           @ 023A4BAC bc10c9e1
    str      r0, [sb, #0x28]          @ 023A4BB0 280089e5
    b        loc_023A4BD8             @ 023A4BB4 070000ea
loc_023A4BB8:
    ldrh     r1, [sb, #0x18]          @ 023A4BB8 b811d9e1
    add      r0, r7, #2               @ 023A4BBC 020087e2
    add      r2, r1, #1               @ 023A4BC0 012081e2
    ldrh     r1, [sb, #0x1a]          @ 023A4BC4 ba11d9e1
    lsl      r0, r0, #0x10            @ 023A4BC8 0008a0e1
    add      r0, r1, r0, lsr #16      @ 023A4BCC 200881e0
    strh     r2, [sb, #0x18]          @ 023A4BD0 b821c9e1
    strh     r0, [sb, #0x1a]          @ 023A4BD4 ba01c9e1
loc_023A4BD8:
    add      r0, r7, #2               @ 023A4BD8 020087e2
    add      r5, r5, r7               @ 023A4BDC 075085e0
    sub      r6, r6, r0               @ 023A4BE0 006046e0
loc_023A4BE4:
    cmp      r6, #0                   @ 023A4BE4 000056e3
    bgt      loc_023A49B0             @ 023A4BE8 70ffffca
    ldrh     r0, [sb, #0xc]           @ 023A4BEC bc00d9e1
    tst      r0, #8                   @ 023A4BF0 080010e3
    beq      loc_023A4C1C             @ 023A4BF4 0800000a
    ldrh     r0, [r4, #0x64]          @ 023A4BF8 b406d4e1
    tst      r0, #1                   @ 023A4BFC 010010e3
    bne      loc_023A4C10             @ 023A4C00 0200001a
    ldrh     r0, [sb, #4]             @ 023A4C04 b400d9e1
    tst      r0, #0x8000              @ 023A4C08 020910e3
    beq      loc_023A4C1C             @ 023A4C0C 0200000a
loc_023A4C10:
    ldrh     r0, [sb, #0xa]           @ 023A4C10 ba00d9e1
    orr      r0, r0, #8               @ 023A4C14 080080e3
    strh     r0, [sb, #0xa]           @ 023A4C18 ba00c9e1
loc_023A4C1C:
    ldrh     r0, [sb, #0xc]           @ 023A4C1C bc00d9e1
    tst      r0, #0x30                @ 023A4C20 300010e3
    beq      loc_023A4C68             @ 023A4C24 0f00000a
    ldrh     r1, [sb, #6]             @ 023A4C28 b610d9e1
    ldrh     r0, [r4, #0x7c]          @ 023A4C2C bc07d4e1
    and      r1, r1, #3               @ 023A4C30 031001e2
    and      r0, r0, #3               @ 023A4C34 030000e2
    cmp      r1, r0                   @ 023A4C38 000051e1
    ldrheq   r0, [sb, #0xa]           @ 023A4C3C ba00d901
    ldrh     r1, [sb, #6]             @ 023A4C40 b610d9e1
    orreq    r0, r0, #0x10            @ 023A4C44 10008003
    strheq   r0, [sb, #0xa]           @ 023A4C48 ba00c901
    ldrh     r0, [r4, #0x7c]          @ 023A4C4C bc07d4e1
    and      r1, r1, #0x10            @ 023A4C50 101001e2
    and      r0, r0, #0x10            @ 023A4C54 100000e2
    cmp      r1, r0                   @ 023A4C58 000051e1
    ldrheq   r0, [sb, #0xa]           @ 023A4C5C ba00d901
    orreq    r0, r0, #0x20            @ 023A4C60 20008003
    strheq   r0, [sb, #0xa]           @ 023A4C64 ba00c901
loc_023A4C68:
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A4C68 f84fbde8
    bx       lr                       @ 023A4C6C 1eff2fe1
    .word    0x0380FFF4          @ 023A4C70
    .word    0x0000FFFD          @ 023A4C74

@ ======================================================================
@ sub_023A4C78  [arm]  addr=0x023A4C78 size=0x648  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239C784, wifi_hw_023A42FC, wifi_hw_023A3E74, sub_023A3C9C, sub_0239CC64, wifi_hw_0239CAFC, sub_0239CE58, sub_0239CC24 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_023A4C78:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A4C78 f84f2de9
    sub      sp, sp, #0x30            @ 023A4C7C 30d04de2
    ldr      r0, [pc, #0x62c]         @ 023A4C80 2c069fe5
    mov      fp, #0                   @ 023A4C84 00b0a0e3
    ldr      r4, [r0]                 @ 023A4C88 004090e5
    add      sl, r4, #0x17c           @ 023A4C8C 5faf84e2
    ldr      r6, [sl, #0x60]          @ 023A4C90 60609ae5
    add      r0, r4, #0x300           @ 023A4C94 030c84e2
    ldrh     r5, [r0, #0x50]          @ 023A4C98 b055d0e1
    cmn      r6, #1                   @ 023A4C9C 010076e3
    beq      loc_023A52A8             @ 023A4CA0 8001000a
    ldrh     r0, [r6, #0x28]          @ 023A4CA4 b802d6e1
    tst      r0, #1                   @ 023A4CA8 010010e3
    ldrne    r0, [r4, #0x56c]         @ 023A4CAC 6c059415
    addne    r0, r0, #1               @ 023A4CB0 01008012
    strne    r0, [r4, #0x56c]         @ 023A4CB4 6c058415
    ldreq    r0, [r4, #0x568]         @ 023A4CB8 68059405
    addeq    r0, r0, #1               @ 023A4CBC 01008002
    streq    r0, [r4, #0x568]         @ 023A4CC0 68058405
    ldrh     r0, [r6, #0x18]          @ 023A4CC4 b801d6e1
    ldr      r2, [r4, #0x564]         @ 023A4CC8 642594e5
    and      r1, r0, #0xf0            @ 023A4CCC f01000e2
    asr      r0, r1, #3               @ 023A4CD0 c101a0e1
    add      r0, r1, r0, lsr #28      @ 023A4CD4 200e81e0
    asr      r0, r0, #4               @ 023A4CD8 4002a0e1
    sub      r0, r0, #1               @ 023A4CDC 010040e2
    add      r0, r2, r0               @ 023A4CE0 000082e0
    str      r0, [r4, #0x564]         @ 023A4CE4 640584e5
    ldrh     r1, [r6, #0x24]          @ 023A4CE8 b412d6e1
    add      r0, r6, #0x2e            @ 023A4CEC 2e0086e2
    lsl      r2, r1, #0x1c            @ 023A4CF0 012ea0e1
    lsl      r1, r1, #0x18            @ 023A4CF4 011ca0e1
    lsr      r8, r2, #0x1e            @ 023A4CF8 228fa0e1
    lsr      sb, r1, #0x1c            @ 023A4CFC 219ea0e1
    bl       sub_0239C784             @ 023A4D00 9fdeffeb
    mov      r7, r0                   @ 023A4D04 0070a0e1
    strh     r7, [r6, #0x12]          @ 023A4D08 b271c6e1
    cmp      r7, #0xff                @ 023A4D0C ff0057e3
    bne      loc_023A4D60             @ 023A4D10 1200001a
    cmp      r5, #1                   @ 023A4D14 010055e3
    strh     fp, [r6, #0x12]          @ 023A4D18 b2b1c6e1
    cmpeq    r8, #0                   @ 023A4D1C 00005803
    bne      loc_023A5284             @ 023A4D20 5701001a
    cmp      sb, #0                   @ 023A4D24 000059e3
    beq      loc_023A4D54             @ 023A4D28 0900000a
    cmp      sb, #4                   @ 023A4D2C 040059e3
    beq      loc_023A4D48             @ 023A4D30 0400000a
    cmp      sb, #0xb                 @ 023A4D34 0b0059e3
    bne      loc_023A5284             @ 023A4D38 5101001a
    add      r0, r6, #0x10            @ 023A4D3C 100086e2
    bl       wifi_hw_023A42FC         @ 023A4D40 6dfdffeb
    b        loc_023A5284             @ 023A4D44 4e0100ea
loc_023A4D48:
    add      r0, r6, #0x10            @ 023A4D48 100086e2
    bl       wifi_hw_023A3E74         @ 023A4D4C 48fcffeb
    b        loc_023A5284             @ 023A4D50 4b0100ea
loc_023A4D54:
    add      r0, r6, #0x10            @ 023A4D54 100086e2
    bl       sub_023A3C9C             @ 023A4D58 cffbffeb
    b        loc_023A5284             @ 023A4D5C 480100ea
loc_023A4D60:
    bl       sub_0239CC64             @ 023A4D60 bfdfffeb
    ldrh     r1, [r6, #0x22]          @ 023A4D64 b212d6e1
    lsl      r0, r7, #0x10            @ 023A4D68 0708a0e1
    lsr      r0, r0, #0x10            @ 023A4D6C 2008a0e1
    and      r1, r1, #0xff            @ 023A4D70 ff1001e2
    bl       wifi_hw_0239CAFC         @ 023A4D74 60dfffeb
    cmp      r8, #0                   @ 023A4D78 000058e3
    bne      loc_023A4DB0             @ 023A4D7C 0b00001a
    ldrh     r0, [r6, #0x3a]          @ 023A4D80 ba03d6e1
    str      r0, [sp]                 @ 023A4D84 00008de5
    mov      r0, r7                   @ 023A4D88 0700a0e1
    bl       sub_0239CE58             @ 023A4D8C 31e0ffeb
    ldr      r1, [sp]                 @ 023A4D90 00109de5
    cmp      r1, r0                   @ 023A4D94 000051e1
    ldreq    r0, [r4, #0x57c]         @ 023A4D98 7c059405
    addeq    r0, r0, #1               @ 023A4D9C 01008002
    streq    r0, [r4, #0x57c]         @ 023A4DA0 7c058405
    beq      loc_023A5284             @ 023A4DA4 3601000a
    mov      r0, r7                   @ 023A4DA8 0700a0e1
    bl       sub_0239CC24             @ 023A4DAC 9cdfffeb
loc_023A4DB0:
    cmp      r5, #1                   @ 023A4DB0 010055e3
    beq      loc_023A4DC8             @ 023A4DB4 0300000a
    cmp      r5, #2                   @ 023A4DB8 020055e3
    cmpne    r5, #3                   @ 023A4DBC 03005513
    beq      loc_023A503C             @ 023A4DC0 9d00000a
    b        loc_023A5284             @ 023A4DC4 2e0100ea
loc_023A4DC8:
    ldrh     r1, [r6, #0x24]          @ 023A4DC8 b412d6e1
    lsl      r0, r7, #0x10            @ 023A4DCC 0708a0e1
    lsl      r1, r1, #0x13            @ 023A4DD0 8119a0e1
    lsr      r0, r0, #0x10            @ 023A4DD4 2008a0e1
    lsr      r1, r1, #0x1f            @ 023A4DD8 a11fa0e1
    bl       wifi_hw_0239CB1C         @ 023A4DDC 4edfffeb
    cmp      r8, #0                   @ 023A4DE0 000058e3
    bne      loc_023A4FDC             @ 023A4DE4 7c00001a
    cmp      sb, #0xc                 @ 023A4DE8 0c0059e3
    bhi      loc_023A5284             @ 023A4DEC 2401008a
    add      r0, pc, sb, lsl #1       @ 023A4DF0 89008fe0
    ldrh     r0, [r0, #4]             @ 023A4DF4 b400d0e1
    add      pc, pc, r0               @ 023A4DF8 00f08fe0
    .word    0x04840024          @ 023A4DFC
    .word    0x04840028          @ 023A4E00
    .word    0x01B801B4          @ 023A4E04
    .word    0x04840484          @ 023A4E08
    .word    0x04840018          @ 023A4E0C
    .word    0x01D401C8          @ 023A4E10
    .word    0x01D601D8          @ 023A4E14
    .word    0xE2860010          @ 023A4E18
    .word    0xEBFFF9D7          @ 023A4E1C
    .word    0xEA000117          @ 023A4E20
    .word    0xEAFFFFCA          @ 023A4E24
    .word    0xE59F0484          @ 023A4E28
    .word    0xE1D651B6          @ 023A4E2C
    .word    0xE5907000          @ 023A4E30
    .word    0xE355000A          @ 023A4E34
    .word    0x9A000111          @ 023A4E38
    .word    0xE2870C03          @ 023A4E3C
    .word    0xE1D005B0          @ 023A4E40
    .word    0xE3500001          @ 023A4E44
    .word    0x1A00010D          @ 023A4E48
    .word    0xE3A04030          @ 023A4E4C
    .word    0xE1A01004          @ 023A4E50
    .word    0xE286002E          @ 023A4E54
    .word    0xEBFFF7A2          @ 023A4E58
    .word    0xE3500000          @ 023A4E5C
    .word    0x1A000107          @ 023A4E60
    .word    0xE1D681B2          @ 023A4E64
    .word    0xE1A00008          @ 023A4E68
    .word    0xEBFFDFD1          @ 023A4E6C
    .word    0xE3500030          @ 023A4E70
    .word    0x2A00000C          @ 023A4E74
    .word    0xE286002E          @ 023A4E78
    .word    0xE3A010C0          @ 023A4E7C
    .word    0xEBFFF798          @ 023A4E80
    .word    0xE3500000          @ 023A4E84
    .word    0x1A0000FD          @ 023A4E88
    .word    0xE286002E          @ 023A4E8C
    .word    0xE3A01006          @ 023A4E90
    .word    0xE3A02001          @ 023A4E94
    .word    0xEBFFF744          @ 023A4E98
    .word    0xE3500000          @ 023A4E9C
    .word    0x0A0000F7          @ 023A4EA0
    .word    0xEBFFF3BD          @ 023A4EA4
    .word    0xEA0000F5          @ 023A4EA8
    .word    0xE1A00008          @ 023A4EAC
    .word    0xEBFFDFC0          @ 023A4EB0
    .word    0xE3500040          @ 023A4EB4
    .word    0xE1A00008          @ 023A4EB8
    .word    0x1A000005          @ 023A4EBC
    .word    0xE1A01004          @ 023A4EC0
    .word    0xEBFFDED3          @ 023A4EC4
    .word    0xE286002E          @ 023A4EC8
    .word    0xE3A01001          @ 023A4ECC
    .word    0xEBFFE73A          @ 023A4ED0
    .word    0xEA000002          @ 023A4ED4
    .word    0xEBFFDFF1          @ 023A4ED8
    .word    0xE3500000          @ 023A4EDC
    .word    0x1A0000E7          @ 023A4EE0
    .word    0xE28D4004          @ 023A4EE4
    .word    0xE3A00000          @ 023A4EE8
    .word    0xE1A01004          @ 023A4EEC
    .word    0xE3A0202C          @ 023A4EF0
    .word    0xEB4025D0          @ 023A4EF4
    .word    0xE2862046          @ 023A4EF8
    .word    0xE245100A          @ 023A4EFC
    .word    0xE3A00B02          @ 023A4F00
    .word    0xE1CD01B0          @ 023A4F04
    .word    0xE58D2004          @ 023A4F08
    .word    0xE1CD10BC          @ 023A4F0C
    .word    0xE1A00004          @ 023A4F10
    .word    0xEBFFFE93          @ 023A4F14
    .word    0xE1D613BC          @ 023A4F18
    .word    0xE59F0394          @ 023A4F1C
    .word    0xE1110000          @ 023A4F20
    .word    0x1A00000D          @ 023A4F24
    .word    0xE2870C03          @ 023A4F28
    .word    0xE1D023B4          @ 023A4F2C
    .word    0xE3520000          @ 023A4F30
    .word    0x1A000003          @ 023A4F34
    .word    0xE1A00D81          @ 023A4F38
    .word    0xE1A00FA0          @ 023A4F3C
    .word    0xE3500001          @ 023A4F40
    .word    0x0A000005          @ 023A4F44
    .word    0xE3520000          @ 023A4F48
    .word    0x0A000005          @ 023A4F4C
    .word    0xE1D603BC          @ 023A4F50
    .word    0xE1A00D80          @ 023A4F54
    .word    0xE1B00FA0          @ 023A4F58
    .word    0x1A000001          @ 023A4F5C
    .word    0xE3A0100A          @ 023A4F60
    .word    0xEA00000C          @ 023A4F64
    .word    0xE1A00008          @ 023A4F68
    .word    0xEBFFDF1C          @ 023A4F6C
    .word    0xE1DD00BE          @ 023A4F70
    .word    0xE3100001          @ 023A4F74
    .word    0x03A01001          @ 023A4F78
    .word    0x0A000006          @ 023A4F7C
    .word    0xE3100004          @ 023A4F80
    .word    0x03A01012          @ 023A4F84
    .word    0x0A000003          @ 023A4F88
    .word    0xE1DD11BA          @ 023A4F8C
    .word    0xE1A00008          @ 023A4F90
    .word    0xEBFFDF1A          @ 023A4F94
    .word    0xE3A01000          @ 023A4F98
    .word    0xE59D2020          @ 023A4F9C
    .word    0xE1A00008          @ 023A4FA0
    .word    0xEBFFF5D3          @ 023A4FA4
    .word    0xE3500000          @ 023A4FA8
    .word    0x0A0000B4          @ 023A4FAC
    .word    0xEAFFFFBB          @ 023A4FB0
    .word    0xEAFFFF63          @ 023A4FB4
    .word    0xE2860010          @ 023A4FB8
    .word    0xE3A01000          @ 023A4FBC
    .word    0xEBFFFBD8          @ 023A4FC0
    .word    0xEA0000AE          @ 023A4FC4
    .word    0xE2860010          @ 023A4FC8
    .word    0xEBFFFAFA          @ 023A4FCC
    .word    0xEA0000AB          @ 023A4FD0
    .word    0xEAFFFF58          @ 023A4FD4
    .word    0xEA0000A7          @ 023A4FD8
loc_023A4FDC:
    cmp      r8, #1                   @ 023A4FDC 010058e3
    cmpeq    sb, #0xa                 @ 023A4FE0 0a005903
    bne      loc_023A5284             @ 023A4FE4 a600001a
    ldr      r0, [pc, #0x2c4]         @ 023A4FE8 c4029fe5
    ldrh     r4, [r6, #0x12]          @ 023A4FEC b241d6e1
    ldr      r1, [r0]                 @ 023A4FF0 001090e5
    mov      r0, r4                   @ 023A4FF4 0400a0e1
    add      r5, r1, #0x17c           @ 023A4FF8 5f5f81e2
    bl       sub_0239CDB8             @ 023A4FFC 6ddfffeb
    cmp      r0, #0x40                @ 023A5000 400050e3
    bne      loc_023A5284             @ 023A5004 9e00001a
    mov      r0, r4                   @ 023A5008 0400a0e1
    bl       sub_0239CBB8             @ 023A500C e9deffeb
    ldrh     r0, [r5, #0x2c]          @ 023A5010 bc02d5e1
    cmp      r0, #0                   @ 023A5014 000050e3
    beq      loc_023A5024             @ 023A5018 0100000a
    mov      r0, #1                   @ 023A501C 0100a0e3
    bl       sub_023A0C80             @ 023A5020 16efffeb
loc_023A5024:
    ldrh     r0, [r5, #0x20]          @ 023A5024 b002d5e1
    cmp      r0, #0                   @ 023A5028 000050e3
    beq      loc_023A5284             @ 023A502C 9400000a
    mov      r0, #0                   @ 023A5030 0000a0e3
    bl       sub_023A0C80             @ 023A5034 11efffeb
    b        loc_023A5284             @ 023A5038 910000ea
loc_023A503C:
    cmp      r8, #0                   @ 023A503C 000058e3
    bne      loc_023A5284             @ 023A5040 8f00001a
    cmp      sb, #0xc                 @ 023A5044 0c0059e3
    bhi      loc_023A5284             @ 023A5048 8d00008a
    add      r0, pc, sb, lsl #1       @ 023A504C 89008fe0
    ldrh     r0, [r0, #4]             @ 023A5050 b400d0e1
    add      pc, pc, r0               @ 023A5054 00f08fe0
    .word    0x001C0228          @ 023A5058
    .word    0x01180228          @ 023A505C
    .word    0x02140228          @ 023A5060
    .word    0x02280228          @ 023A5064
    .word    0x02280018          @ 023A5068
    .word    0x021C0218          @ 023A506C
    .word    0x021E0220          @ 023A5070
    .word    0xEAFFFF67          @ 023A5074
    .word    0xE59F0234          @ 023A5078
    .word    0xE5900000          @ 023A507C
    .word    0xE2805FD1          @ 023A5080
    .word    0xE1D510BC          @ 023A5084
    .word    0xE2800004          @ 023A5088
    .word    0xE3510002          @ 023A508C
    .word    0xE2804B01          @ 023A5090
    .word    0x0A000001          @ 023A5094
    .word    0xE3510003          @ 023A5098
    .word    0x1A000078          @ 023A509C
    .word    0xE1D400B0          @ 023A50A0
    .word    0xE3500051          @ 023A50A4
    .word    0x1A000075          @ 023A50A8
    .word    0xE5940018          @ 023A50AC
    .word    0xE286102E          @ 023A50B0
    .word    0xE2800010          @ 023A50B4
    .word    0xEBFFD87B          @ 023A50B8
    .word    0xE3500000          @ 023A50BC
    .word    0x0A00006F          @ 023A50C0
    .word    0xEBFFDA44          @ 023A50C4
    .word    0xE1D603BE          @ 023A50C8
    .word    0xE3500000          @ 023A50CC
    .word    0x1A000010          @ 023A50D0
    .word    0xE1D614B0          @ 023A50D4
    .word    0xE59F01DC          @ 023A50D8
    .word    0xE0010000          @ 023A50DC
    .word    0xE1A00800          @ 023A50E0
    .word    0xE1A00820          @ 023A50E4
    .word    0xEBFFD755          @ 023A50E8
    .word    0xE1D506BA          @ 023A50EC
    .word    0xEBFFF6D3          @ 023A50F0
    .word    0xE2850082          @ 023A50F4
    .word    0xE286102E          @ 023A50F8
    .word    0xEBFFD786          @ 023A50FC
    .word    0xE286002E          @ 023A5100
    .word    0xEBFFDD74          @ 023A5104
    .word    0xE1C508B8          @ 023A5108
    .word    0xE1D508B8          @ 023A510C
    .word    0xE3A01040          @ 023A5110
    .word    0xEBFFDE3F          @ 023A5114
    .word    0xE1D603BE          @ 023A5118
    .word    0xE3500000          @ 023A511C
    .word    0xE594001C          @ 023A5120
    .word    0x13A0100C          @ 023A5124
    .word    0x11C010B4          @ 023A5128
    .word    0x11D613BE          @ 023A512C
    .word    0x1594001C          @ 023A5130
    .word    0x11C010B6          @ 023A5134
    .word    0x1A000004          @ 023A5138
    .word    0xE1C0B0B4          @ 023A513C
    .word    0xE594101C          @ 023A5140
    .word    0xE3A00040          @ 023A5144
    .word    0xE1C1B0B6          @ 023A5148
    .word    0xEB400FAC          @ 023A514C
    .word    0xE1D516BA          @ 023A5150
    .word    0xE594001C          @ 023A5154
    .word    0xE3A02053          @ 023A5158
    .word    0xE1C010B8          @ 023A515C
    .word    0xE3A00002          @ 023A5160
    .word    0xE3A01003          @ 023A5164
    .word    0xE1C420B0          @ 023A5168
    .word    0xEB400CA0          @ 023A516C
    .word    0xEA000043          @ 023A5170
    .word    0xE59F0138          @ 023A5174
    .word    0xE5900000          @ 023A5178
    .word    0xE2805FD1          @ 023A517C
    .word    0xE1D510BC          @ 023A5180
    .word    0xE2800004          @ 023A5184
    .word    0xE3510002          @ 023A5188
    .word    0xE2804B01          @ 023A518C
    .word    0x0A000001          @ 023A5190
    .word    0xE3510003          @ 023A5194
    .word    0x1A000039          @ 023A5198
    .word    0xE1D400B0          @ 023A519C
    .word    0xE3500061          @ 023A51A0
    .word    0x1A000036          @ 023A51A4
    .word    0xE5940018          @ 023A51A8
    .word    0xE286102E          @ 023A51AC
    .word    0xE2800010          @ 023A51B0
    .word    0xEBFFD83C          @ 023A51B4
    .word    0xE3500000          @ 023A51B8
    .word    0x0A000030          @ 023A51BC
    .word    0xEBFFDA05          @ 023A51C0
    .word    0xE1D603BE          @ 023A51C4
    .word    0xE3500000          @ 023A51C8
    .word    0x1A000012          @ 023A51CC
    .word    0xE1D614B0          @ 023A51D0
    .word    0xE59F00E0          @ 023A51D4
    .word    0xE0010000          @ 023A51D8
    .word    0xE1A00800          @ 023A51DC
    .word    0xE1A00820          @ 023A51E0
    .word    0xEBFFD716          @ 023A51E4
    .word    0xE1D506BA          @ 023A51E8
    .word    0xEBFFF694          @ 023A51EC
    .word    0xE2850082          @ 023A51F0
    .word    0xE286102E          @ 023A51F4
    .word    0xEBFFD747          @ 023A51F8
    .word    0xE286002E          @ 023A51FC
    .word    0xEBFFDD35          @ 023A5200
    .word    0xE1C508B8          @ 023A5204
    .word    0xE1D508B8          @ 023A5208
    .word    0xE3A01040          @ 023A520C
    .word    0xEBFFDE00          @ 023A5210
    .word    0xE3A00040          @ 023A5214
    .word    0xEB400F79          @ 023A5218
    .word    0xE1D603BE          @ 023A521C
    .word    0xE3500000          @ 023A5220
    .word    0xE594001C          @ 023A5224
    .word    0x13A0100C          @ 023A5228
    .word    0x11C010B4          @ 023A522C
    .word    0x11D613BE          @ 023A5230
    .word    0x1594001C          @ 023A5234
    .word    0x11C010B6          @ 023A5238
    .word    0x1A000004          @ 023A523C
    .word    0xE1C0B0B4          @ 023A5240
    .word    0xE594101C          @ 023A5244
    .word    0xE3A00040          @ 023A5248
    .word    0xE1C1B0B6          @ 023A524C
    .word    0xEB400F6B          @ 023A5250
    .word    0xE1D516BA          @ 023A5254
    .word    0xE594001C          @ 023A5258
    .word    0xE3A02063          @ 023A525C
    .word    0xE1C010B8          @ 023A5260
    .word    0xE3A00002          @ 023A5264
    .word    0xE3A01004          @ 023A5268
    .word    0xEAFFFFBD          @ 023A526C
    .word    0xEAFFFF50          @ 023A5270
    .word    0xEAFFFF53          @ 023A5274
    .word    0xEAFFFEAF          @ 023A5278
    .word    0xE2860010          @ 023A527C
    .word    0xEBFFFD8C          @ 023A5280
loc_023A5284:
    mov      r1, r6                   @ 023A5284 0610a0e1
    add      r0, sl, #0x60            @ 023A5288 60008ae2
    bl       #0x33a8760               @ 023A528C 330d40eb
    ldrh     r0, [sl, #0x68]          @ 023A5290 b806dae1
    cmp      r0, #0                   @ 023A5294 000050e3
    beq      loc_023A52A8             @ 023A5298 0200000a
    mov      r0, #1                   @ 023A529C 0100a0e3
    mov      r1, #7                   @ 023A52A0 0710a0e3
    bl       #0x33a83f4               @ 023A52A4 520c40eb
loc_023A52A8:
    add      sp, sp, #0x30            @ 023A52A8 30d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A52AC f84fbde8
    bx       lr                       @ 023A52B0 1eff2fe1
    .word    0x0380FFF4          @ 023A52B4
    .word    0x0000FFC2          @ 023A52B8
    .word    0x00000FFF          @ 023A52BC

@ ======================================================================
@ sub_023A52C0  [arm]  addr=0x023A52C0 size=0xD0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239AF1C
@   - Called from 0 known site(s)
@ ======================================================================
sub_023A52C0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A52C0 f04f2de9
    sub      sp, sp, #0x24            @ 023A52C4 24d04de2
    ldr      r7, [pc, #0x4f8]         @ 023A52C8 f8749fe5
    ldr      r1, [r7]                 @ 023A52CC 001097e5
    add      r0, r1, #0x17c           @ 023A52D0 5f0f81e2
    ldr      r8, [r0, #0x6c]          @ 023A52D4 6c8090e5
    str      r0, [sp, #0xc]           @ 023A52D8 0c008de5
    mvn      r0, #0                   @ 023A52DC 0000e0e3
    str      r0, [sp, #0x10]          @ 023A52E0 10008de5
    cmp      r8, r0                   @ 023A52E4 000058e1
    beq      loc_023A57BC             @ 023A52E8 3301000a
    add      r0, r1, #0x300           @ 023A52EC 030c81e2
    ldrh     r0, [r0, #0x4c]          @ 023A52F0 bc04d0e1
    cmp      r0, #0x40                @ 023A52F4 400050e3
    bne      loc_023A5790             @ 023A52F8 2401001a
    ldrh     r1, [r8, #0x20]          @ 023A52FC b012d8e1
    ldr      r0, [pc, #0x4c4]         @ 023A5300 c4049fe5
    cmp      r1, r0                   @ 023A5304 000051e1
    bhi      loc_023A5790             @ 023A5308 2001008a
    ldrh     r4, [r8, #0x24]          @ 023A530C b442d8e1
    add      r0, sp, #0x14            @ 023A5310 14008de2
    tst      r4, #0x100               @ 023A5314 010c14e3
    beq      loc_023A5334             @ 023A5318 0500000a
    add      r1, r8, #0x34            @ 023A531C 341088e2
    bl       sub_0239AF1C             @ 023A5320 fdd6ffeb
    tst      r4, #0x200               @ 023A5324 020c14e3
    bne      loc_023A5790             @ 023A5328 1801001a
    add      r0, sp, #0x1a            @ 023A532C 1a008de2
    b        loc_023A5350             @ 023A5330 060000ea
loc_023A5334:
    add      r1, r8, #0x28            @ 023A5334 281088e2
    bl       sub_0239AF1C             @ 023A5338 f7d6ffeb
    tst      r4, #0x200               @ 023A533C 020c14e3
    add      r0, sp, #0x1a            @ 023A5340 1a008de2
    beq      loc_023A5350             @ 023A5344 0100000a
    add      r1, r8, #0x34            @ 023A5348 341088e2
    b        loc_023A5354             @ 023A534C 000000ea
loc_023A5350:
    add      r1, r8, #0x2e            @ 023A5350 2e1088e2
loc_023A5354:
    bl       sub_0239AF1C             @ 023A5354 f0d6ffeb
    ldrh     r0, [r8, #0x3a]          @ 023A5358 ba03d8e1
    tst      r4, #0x400               @ 023A535C 010b14e3
    strh     r0, [sp, #0x20]          @ 023A5360 b002cde1
    beq      loc_023A557C             @ 023A5364 8400000a
    ldrh     r0, [r8, #0x3a]          @ 023A5368 ba03d8e1
    lsl      r0, r0, #0x1c            @ 023A536C 000ea0e1
    lsrs     r0, r0, #0x1c            @ 023A5370 200eb0e1
    bne      loc_023A557C             @ 023A5374 8000001a
    ldr      r0, [r7]                 @ 023A5378 000097e5
    mvn      sl, #0                   @ 023A537C 00a0e0e3
    add      r0, r0, #0xe8            @ 023A5380 e80080e2
    add      r5, r0, #0x400           @ 023A5384 015b80e2
    mov      r4, #0                   @ 023A5388 0040a0e3
    b        loc_023A5498             @ 023A538C 410000ea

@ ======================================================================
@ sub_023A5390  [arm]  addr=0x023A5390 size=0x20C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0239B2AC, sub_023A5390, sub_0239BE6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A5390:
    .arm
    mov      r0, #0x18                @ 023A5390 1800a0e3
    mul      r6, r4, r0               @ 023A5394 940006e0
    ldrh     r0, [r5, r6]             @ 023A5398 b60095e1
    add      sb, r5, r6               @ 023A539C 069085e0
    cmp      r0, #0                   @ 023A53A0 000050e3
    beq      loc_023A5490             @ 023A53A4 3900000a
    add      r1, sp, #0x14            @ 023A53A8 14108de2
    add      r0, sb, #4               @ 023A53AC 040089e2
    bl       sub_0239B2AC             @ 023A53B0 bdd7ffeb
    cmp      r0, #0                   @ 023A53B4 000050e3
    beq      loc_023A5494             @ 023A53B8 3500000a
    add      r1, sp, #0x1a            @ 023A53BC 1a108de2
    add      r0, sb, #0xa             @ 023A53C0 0a0089e2
    bl       sub_0239B2AC             @ 023A53C4 b8d7ffeb
    cmp      r0, #0                   @ 023A53C8 000050e3
    beq      loc_023A5494             @ 023A53CC 3000000a
    ldrh     r0, [sp, #0x20]          @ 023A53D0 b002dde1
    ldrh     r1, [sb, #0x10]          @ 023A53D4 b011d9e1
    lsl      r0, r0, #0x10            @ 023A53D8 0008a0e1
    lsr      r2, r0, #0x14            @ 023A53DC 202aa0e1
    lsl      r0, r1, #0x10            @ 023A53E0 0108a0e1
    cmp      r2, r0, lsr #20          @ 023A53E4 200a52e1
    bne      loc_023A5494             @ 023A53E8 2900001a
    ldrh     r0, [r8, #0x18]          @ 023A53EC b801d8e1
    lsl      r1, r1, #0x1c            @ 023A53F0 011ea0e1
    and      r2, r0, #0xf0            @ 023A53F4 f02000e2
    asr      r0, r2, #3               @ 023A53F8 c201a0e1
    add      r0, r2, r0, lsr #28      @ 023A53FC 200e82e0
    asr      r4, r0, #4               @ 023A5400 4042a0e1
    subs     r0, r4, r1, lsr #28      @ 023A5404 210e54e0
    beq      loc_023A5790             @ 023A5408 e000000a
    tst      r0, #0x80000000          @ 023A540C 020110e3
    bne      loc_023A5790             @ 023A5410 de00001a
    mov      r0, sb                   @ 023A5414 0900a0e1
    ldr      r5, [r0, #0x14]          @ 023A5418 145090e5
    ldrh     r0, [r8, #0x20]          @ 023A541C b002d8e1
    ldrh     r3, [r5, #0x20]          @ 023A5420 b032d5e1
    sub      r0, r0, r3               @ 023A5424 030040e0
    subs     r6, r0, #0x18            @ 023A5428 186050e2
    beq      loc_023A5790             @ 023A542C d700000a
    tst      r6, #0x80000000          @ 023A5430 020116e3
    bne      loc_023A5790             @ 023A5434 d500001a
    add      r0, r8, #0x3c            @ 023A5438 3c0088e2
    add      r1, r5, #0x3c            @ 023A543C 3c1085e2
    mov      r2, r6                   @ 023A5440 0620a0e1
    add      r0, r0, r3               @ 023A5444 030080e0
    add      r1, r1, r3               @ 023A5448 031081e0
    bl       #0x33ae620               @ 023A544C 732440eb
    ldrh     r1, [r5, #0x20]          @ 023A5450 b012d5e1
    lsl      r0, r6, #0x10            @ 023A5454 0608a0e1
    add      r0, r1, r0, lsr #16      @ 023A5458 200881e0
    strh     r0, [r5, #0x20]          @ 023A545C b002c5e1
    ldrh     r1, [sb, #0x10]          @ 023A5460 b011d9e1
    lsl      r0, r4, #0x10            @ 023A5464 0408a0e1
    lsr      r0, r0, #0x10            @ 023A5468 2008a0e1
    bic      r1, r1, #0xf             @ 023A546C 0f10c1e3
    and      r0, r0, #0xf             @ 023A5470 0f0000e2
    orr      r0, r1, r0               @ 023A5474 000081e1
    strh     r0, [sb, #0x10]          @ 023A5478 b001c9e1
    ldr      r1, [r7]                 @ 023A547C 001097e5
    ldr      r0, [r1, #0x564]         @ 023A5480 640591e5
    add      r0, r0, r4               @ 023A5484 040080e0
    str      r0, [r1, #0x564]         @ 023A5488 640581e5
    b        loc_023A5790             @ 023A548C bf0000ea
loc_023A5490:
    mov      sl, r4                   @ 023A5490 04a0a0e1
loc_023A5494:
    add      r4, r4, #1               @ 023A5494 014084e2
loc_023A5498:
    cmp      r4, #3                   @ 023A5498 030054e3
    blo      sub_023A5390             @ 023A549C bbffff3a
    ldr      r0, [sp, #0x10]          @ 023A54A0 10009de5
    cmp      sl, r0                   @ 023A54A4 00005ae1
    beq      loc_023A5790             @ 023A54A8 b800000a
    ldr      r0, [r7]                 @ 023A54AC 000097e5
    ldr      r1, [pc, #0x318]         @ 023A54B0 18139fe5
    add      r0, r0, #0x188           @ 023A54B4 620f80e2
    bl       #0x33a86c8               @ 023A54B8 820c40eb
    movs     r4, r0                   @ 023A54BC 0040b0e1
    beq      loc_023A5570             @ 023A54C0 2a00000a
    mov      r0, #0x18                @ 023A54C4 1800a0e3
    mul      r6, sl, r0               @ 023A54C8 9a0006e0
    add      sb, r5, r6               @ 023A54CC 069085e0
    add      r0, sp, #0x14            @ 023A54D0 14008de2
    add      r1, sb, #4               @ 023A54D4 041089e2
    mov      r2, #0x10                @ 023A54D8 1020a0e3
    bl       #0x33ae620               @ 023A54DC 4f2440eb
    mov      r0, #5                   @ 023A54E0 0500a0e3
    strh     r0, [r5, r6]             @ 023A54E4 b60085e1
    mov      r0, sb                   @ 023A54E8 0900a0e1
    str      r4, [r0, #0x14]          @ 023A54EC 144080e5
    ldrh     r2, [r8, #0x20]          @ 023A54F0 b022d8e1
    add      r0, r8, #0x18            @ 023A54F4 180088e2
    add      r1, r4, #0x18            @ 023A54F8 181084e2
    add      r2, r2, #0xc             @ 023A54FC 0c2082e2
    bl       #0x33ae620               @ 023A5500 462440eb
    ldr      r0, [r7]                 @ 023A5504 000097e5
    ldr      r0, [r0, #0x30c]         @ 023A5508 0c0390e5
    bl       #0x33ae518               @ 023A550C 012440eb
    ldrh     r1, [r4, #0x18]          @ 023A5510 b811d4e1
    ldrh     r0, [sb, #0x10]          @ 023A5514 b001d9e1
    and      r1, r1, #0xf0            @ 023A5518 f01001e2
    bic      r3, r0, #0xf             @ 023A551C 0f30c0e3
    asr      r0, r1, #3               @ 023A5520 c101a0e1
    add      r0, r1, r0, lsr #28      @ 023A5524 200e81e0
    asr      r1, r0, #4               @ 023A5528 4012a0e1
    lsl      r2, r1, #0x10            @ 023A552C 0128a0e1
    lsr      r2, r2, #0x10            @ 023A5530 2228a0e1
    and      r2, r2, #0xf             @ 023A5534 0f2002e2
    orr      r2, r3, r2               @ 023A5538 022083e1
    strh     r2, [sb, #0x10]          @ 023A553C b021c9e1
    ldr      r3, [r7]                 @ 023A5540 003097e5
    ldr      r2, [r3, #0x564]         @ 023A5544 642593e5
    add      r0, r2, r0, asr #4       @ 023A5548 400282e0
    str      r0, [r3, #0x564]         @ 023A554C 640583e5
    ldrh     r0, [r8, #0x20]          @ 023A5550 b002d8e1
    sub      r0, r0, #0x18            @ 023A5554 180040e2
    strh     r0, [r4, #0x20]          @ 023A5558 b002c4e1
    ldrh     r0, [r4, #0x20]          @ 023A555C b002d4e1
    bl       #0x33ab638               @ 023A5560 341840eb
    mov      r1, sb                   @ 023A5564 0910a0e1
    strh     r0, [r1, #2]             @ 023A5568 b200c1e1
    b        loc_023A5790             @ 023A556C 870000ea
loc_023A5570:
    mov      r0, #4                   @ 023A5570 0400a0e3
    bl       sub_0239BE6C             @ 023A5574 3cdaffeb
    b        loc_023A5790             @ 023A5578 840000ea
loc_023A557C:
    ldr      r6, [r7]                 @ 023A557C 006097e5
    ldrh     r1, [r8, #0x20]          @ 023A5580 b012d8e1
    add      r0, r6, #0xe8            @ 023A5584 e80086e2
    sub      r1, r1, #0x18            @ 023A5588 181041e2
    strh     r1, [r8, #0x20]          @ 023A558C b012c8e1
    add      r4, r0, #0x400           @ 023A5590 014b80e2
    mov      sl, #0                   @ 023A5594 00a0a0e3
    b        loc_023A563C             @ 023A5598 270000ea

@ ======================================================================
@ sub_023A559C  [arm]  addr=0x023A559C size=0xF4  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0239B2AC, sub_023A559C, sub_023A5690
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A559C:
    .arm
    mov      r0, #0x18                @ 023A559C 1800a0e3
    mul      r0, sl, r0               @ 023A55A0 9a0000e0
    str      r0, [sp]                 @ 023A55A4 00008de5
    add      r5, r4, r0               @ 023A55A8 005084e0
    ldrh     r0, [r4, r0]             @ 023A55AC b00094e1
    cmp      r0, #0                   @ 023A55B0 000050e3
    beq      loc_023A5638             @ 023A55B4 1f00000a
    add      r0, r5, #4               @ 023A55B8 040085e2
    add      r1, sp, #0x14            @ 023A55BC 14108de2
    bl       sub_0239B2AC             @ 023A55C0 39d7ffeb
    cmp      r0, #0                   @ 023A55C4 000050e3
    beq      loc_023A5638             @ 023A55C8 1a00000a
    add      r0, r5, #0xa             @ 023A55CC 0a0085e2
    add      r1, sp, #0x1a            @ 023A55D0 1a108de2
    bl       sub_0239B2AC             @ 023A55D4 34d7ffeb
    cmp      r0, #0                   @ 023A55D8 000050e3
    beq      loc_023A5638             @ 023A55DC 1500000a
    ldrh     r0, [r5, #0x10]          @ 023A55E0 b001d5e1
    ldrh     r2, [sp, #0x20]          @ 023A55E4 b022dde1
    lsl      r0, r0, #0x10            @ 023A55E8 0008a0e1
    lsl      r1, r2, #0x10            @ 023A55EC 0218a0e1
    lsr      r1, r1, #0x14            @ 023A55F0 211aa0e1
    cmp      r1, r0, lsr #20          @ 023A55F4 200a51e1
    bne      loc_023A5638             @ 023A55F8 0e00001a
    ldr      r0, [sp]                 @ 023A55FC 00009de5
    add      r1, r4, r0               @ 023A5600 001084e0
    ldrh     r0, [r1, #0x10]          @ 023A5604 b001d1e1
    sub      fp, r0, r2               @ 023A5608 02b040e0
    tst      fp, #0x80000000          @ 023A560C 02011be3
    bne      loc_023A5790             @ 023A5610 5e00001a
    ldrh     r0, [r1, #2]             @ 023A5614 b200d1e1
    ldrh     r1, [r8, #0x20]          @ 023A5618 b012d8e1
    mul      r0, fp, r0               @ 023A561C 9b0000e0
    str      r0, [sp, #8]             @ 023A5620 08008de5
    subs     sb, r1, r0               @ 023A5624 009051e0
    beq      loc_023A5790             @ 023A5628 5800000a
    tst      sb, #0x80000000          @ 023A562C 020119e3
    beq      loc_023A5644             @ 023A5630 0300000a
    b        loc_023A5790             @ 023A5634 550000ea
loc_023A5638:
    add      sl, sl, #1               @ 023A5638 01a08ae2
loc_023A563C:
    cmp      sl, #3                   @ 023A563C 03005ae3
    blo      sub_023A559C             @ 023A5640 d5ffff3a
loc_023A5644:
    cmp      sl, #3                   @ 023A5644 03005ae3
    beq      loc_023A5790             @ 023A5648 5000000a
    mov      r0, #0x18                @ 023A564C 1800a0e3
    mul      r5, sl, r0               @ 023A5650 9a0005e0
    add      r0, r4, r5               @ 023A5654 050084e0
    ldr      r0, [r0, #0x14]          @ 023A5658 140090e5
    ldr      r2, [pc, #0x170]         @ 023A565C 70219fe5
    add      sl, r0, #0x10            @ 023A5660 10a080e2
    ldrh     r1, [sl, #0x10]          @ 023A5664 b011dae1
    add      r0, r1, sb               @ 023A5668 090081e0
    str      r0, [sp, #4]             @ 023A566C 04008de5
    cmp      r0, r2                   @ 023A5670 020050e1
    bls      sub_023A5690             @ 023A5674 0500009a
    add      r0, r6, #0x188           @ 023A5678 620f86e2
    sub      r1, sl, #0x10            @ 023A567C 10104ae2
    bl       #0x33a8760               @ 023A5680 360c40eb
    mov      r0, #0                   @ 023A5684 0000a0e3
    strh     r0, [r4, r5]             @ 023A5688 b50084e1
    b        loc_023A5790             @ 023A568C 3f0000ea

@ ======================================================================
@ sub_023A5690  [arm]  addr=0x023A5690 size=0x148  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A5690:
    .arm
    ldr      r0, [sp, #8]             @ 023A5690 08009de5
    add      r2, r8, #0x3c            @ 023A5694 3c2088e2
    add      r0, r2, r0               @ 023A5698 000082e0
    add      r2, sl, #0x2c            @ 023A569C 2c208ae2
    add      r1, r2, r1               @ 023A56A0 011082e0
    add      r2, sb, #1               @ 023A56A4 012089e2
    bl       #0x33ae620               @ 023A56A8 dc2340eb
    ldr      r0, [sp, #4]             @ 023A56AC 04009de5
    add      r1, r4, r5               @ 023A56B0 051084e0
    strh     r0, [sl, #0x10]          @ 023A56B4 b001cae1
    ldrh     r2, [r8, #0x18]          @ 023A56B8 b821d8e1
    ldrh     r0, [r1, #0x10]          @ 023A56BC b001d1e1
    and      r3, r2, #0xf0            @ 023A56C0 f03002e2
    asr      r2, r3, #3               @ 023A56C4 c321a0e1
    add      r2, r3, r2, lsr #28      @ 023A56C8 222e83e0
    rsb      r3, fp, r2, asr #4       @ 023A56CC 42326be0
    lsl      r3, r3, #0x10            @ 023A56D0 0338a0e1
    lsl      r4, r0, #0x1c            @ 023A56D4 004ea0e1
    lsr      r3, r3, #0x10            @ 023A56D8 2338a0e1
    add      r3, r3, r4, lsr #28      @ 023A56DC 243e83e0
    lsl      r3, r3, #0x10            @ 023A56E0 0338a0e1
    lsr      r3, r3, #0x10            @ 023A56E4 2338a0e1
    bic      r4, r0, #0xf             @ 023A56E8 0f40c0e3
    and      r0, r3, #0xf             @ 023A56EC 0f0003e2
    orr      r0, r4, r0               @ 023A56F0 000084e1
    strh     r0, [r1, #0x10]          @ 023A56F4 b001c1e1
    ldr      r3, [r7]                 @ 023A56F8 003097e5
    ldr      r0, [r3, #0x564]         @ 023A56FC 640593e5
    add      r0, r0, r2, asr #4       @ 023A5700 420280e0
    str      r0, [r3, #0x564]         @ 023A5704 640583e5
    ldrh     r0, [r8, #0x18]          @ 023A5708 b801d8e1
    tst      r0, #0x100               @ 023A570C 010c10e3
    bne      loc_023A5790             @ 023A5710 1e00001a
    mov      r0, #0                   @ 023A5714 0000a0e3
    strh     r0, [r1]                 @ 023A5718 b000c1e1
    ldrh     r0, [sl, #8]             @ 023A571C b800dae1
    bic      r0, r0, #0xf0            @ 023A5720 f000c0e3
    add      r0, r0, #0x10            @ 023A5724 100080e2
    strh     r0, [sl, #8]             @ 023A5728 b800cae1
    ldrh     r0, [sl, #0x10]          @ 023A572C b001dae1
    add      r0, r0, #0x18            @ 023A5730 180080e2
    strh     r0, [sl, #0x10]          @ 023A5734 b001cae1
    ldrh     r0, [sl, #8]             @ 023A5738 b800dae1
    ands     r0, r0, #0xf             @ 023A573C 0f0010e2
    beq      loc_023A576C             @ 023A5740 0900000a
    cmp      r0, #8                   @ 023A5744 080050e3
    add      r0, r6, #0x188           @ 023A5748 620f86e2
    bne      loc_023A5788             @ 023A574C 0d00001a
    add      r1, r6, #0x1c4           @ 023A5750 711f86e2
    sub      r2, sl, #0x10            @ 023A5754 10204ae2
    bl       #0x33a87e0               @ 023A5758 200c40eb
    mov      r0, #2                   @ 023A575C 0200a0e3
    mov      r1, #6                   @ 023A5760 0610a0e3
loc_023A5764:
    bl       #0x33a83f4               @ 023A5764 220b40eb
    b        loc_023A5790             @ 023A5768 080000ea
loc_023A576C:
    add      r0, r6, #0x188           @ 023A576C 620f86e2
    add      r1, r6, #0x1dc           @ 023A5770 771f86e2
    sub      r2, sl, #0x10            @ 023A5774 10204ae2
    bl       #0x33a87e0               @ 023A5778 180c40eb
    mov      r0, #1                   @ 023A577C 0100a0e3
    mov      r1, #7                   @ 023A5780 0710a0e3
    b        loc_023A5764             @ 023A5784 f6ffffea
loc_023A5788:
    sub      r1, sl, #0x10            @ 023A5788 10104ae2
    bl       #0x33a8760               @ 023A578C f30b40eb
loc_023A5790:
    ldr      r0, [sp, #0xc]           @ 023A5790 0c009de5
    mov      r1, r8                   @ 023A5794 0810a0e1
    add      r0, r0, #0x6c            @ 023A5798 6c0080e2
    bl       #0x33a8760               @ 023A579C ef0b40eb
    ldr      r0, [sp, #0xc]           @ 023A57A0 0c009de5
    ldrh     r0, [r0, #0x74]          @ 023A57A4 b407d0e1
    cmp      r0, #0                   @ 023A57A8 000050e3
    beq      loc_023A57BC             @ 023A57AC 0200000a
    mov      r0, #2                   @ 023A57B0 0200a0e3
    mov      r1, #9                   @ 023A57B4 0910a0e3
    bl       #0x33a83f4               @ 023A57B8 0d0b40eb
loc_023A57BC:
    add      sp, sp, #0x24            @ 023A57BC 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A57C0 f04fbde8
    bx       lr                       @ 023A57C4 1eff2fe1
    .word    0x0380FFF4          @ 023A57C8
    .word    0x000005FC          @ 023A57CC
    .word    0x00000622          @ 023A57D0
    .word    0x000005E4          @ 023A57D4

@ ======================================================================
@ sub_023A57D8  [arm]  addr=0x023A57D8 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_023A57D8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023A57D8 f8402de9
    ldr      r4, [pc, #0x5c]          @ 023A57DC 5c409fe5
    mov      r6, #0                   @ 023A57E0 0060a0e3
    ldr      r0, [r4]                 @ 023A57E4 000094e5
    mov      r7, #0x18                @ 023A57E8 1870a0e3
    add      r0, r0, #0xe8            @ 023A57EC e80080e2
    add      r5, r0, #0x400           @ 023A57F0 015b80e2

@ ======================================================================
@ sub_023A57F4  [arm]  addr=0x023A57F4 size=0x50  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_023A57F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A57F4:
    .arm
    mul      r1, r6, r7               @ 023A57F4 960701e0
    ldrh     r0, [r5, r1]             @ 023A57F8 b10095e1
    add      r1, r5, r1               @ 023A57FC 011085e0
    cmp      r0, #0                   @ 023A5800 000050e3
    beq      loc_023A582C             @ 023A5804 0800000a
    sub      r0, r0, #1               @ 023A5808 010040e2
    strh     r0, [r1]                 @ 023A580C b000c1e1
    ldrh     r0, [r1]                 @ 023A5810 b000d1e1
    cmp      r0, #0                   @ 023A5814 000050e3
    bne      loc_023A582C             @ 023A5818 0300001a
    ldr      r0, [r4]                 @ 023A581C 000094e5
    ldr      r1, [r1, #0x14]          @ 023A5820 141091e5
    add      r0, r0, #0x188           @ 023A5824 620f80e2
    bl       #0x33a8760               @ 023A5828 cc0b40eb
loc_023A582C:
    add      r6, r6, #1               @ 023A582C 016086e2
    cmp      r6, #3                   @ 023A5830 030056e3
    blo      sub_023A57F4             @ 023A5834 eeffff3a
    pop      {r3, r4, r5, r6, r7, lr} @ 023A5838 f840bde8
    bx       lr                       @ 023A583C 1eff2fe1
    .word    0x0380FFF4          @ 023A5840

@ ======================================================================
@ sub_023A5844  [arm]  addr=0x023A5844 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A5844:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A5844 f84f2de9
    ldr      r3, [pc, #0x134]         @ 023A5848 34319fe5
    mov      sb, r2                   @ 023A584C 0290a0e1
    ldr      r2, [r3]                 @ 023A5850 002093e5
    mov      fp, r0                   @ 023A5854 00b0a0e1
    add      r0, sb, #1               @ 023A5858 010089e2
    mov      sl, r1                   @ 023A585C 01a0a0e1
    add      r4, r2, #0x23c           @ 023A5860 8f4f82e2
    bl       wifi_ram_read8           @ 023A5864 b8d8ffeb
    cmp      r0, #0x20                @ 023A5868 200050e3
    bhi      loc_023A597C             @ 023A586C 4200008a
    mov      r6, #4                   @ 023A5870 0460a0e3
    mov      r7, r6                   @ 023A5874 0670a0e1
    mov      r8, #0x400               @ 023A5878 018ba0e3
    mov      r5, #0                   @ 023A587C 0050a0e3
    b        loc_023A58C4             @ 023A5880 0f0000ea

@ ======================================================================
@ sub_023A5884  [arm]  addr=0x023A5884 size=0xC4  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0239B2AC, sub_023A5884, sub_0239AF1C, wifi_ram_read8
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A5884:
    .arm
    ldrh     r0, [r4]                 @ 023A5884 b000d4e1
    cmp      r0, #0                   @ 023A5888 000050e3
    beq      loc_023A58B8             @ 023A588C 0900000a
    add      r0, r4, #6               @ 023A5890 060084e2
    add      r1, sl, #0x24            @ 023A5894 24108ae2
    bl       sub_0239B2AC             @ 023A5898 83d6ffeb
    cmp      r0, #0                   @ 023A589C 000050e3
    bne      loc_023A58E4             @ 023A58A0 0f00001a
    ldrh     r0, [r4, #0x30]          @ 023A58A4 b003d4e1
    cmp      r0, r8                   @ 023A58A8 080050e1
    movlo    r8, r0                   @ 023A58AC 0080a031
    movlo    r7, r5                   @ 023A58B0 0570a031
    b        loc_023A58BC             @ 023A58B4 000000ea
loc_023A58B8:
    mov      r6, r5                   @ 023A58B8 0560a0e1
loc_023A58BC:
    add      r5, r5, #1               @ 023A58BC 015085e2
    add      r4, r4, #0x32            @ 023A58C0 324084e2
loc_023A58C4:
    cmp      r5, #4                   @ 023A58C4 040055e3
    blo      sub_023A5884             @ 023A58C8 edffff3a
    cmp      r6, #4                   @ 023A58CC 040056e3
    movne    r5, r6                   @ 023A58D0 0650a011
    bne      loc_023A58E4             @ 023A58D4 0200001a
    cmp      r7, #4                   @ 023A58D8 040057e3
    beq      loc_023A597C             @ 023A58DC 2600000a
    mov      r5, r7                   @ 023A58E0 0750a0e1
loc_023A58E4:
    ldr      r0, [pc, #0x98]          @ 023A58E4 98009fe5
    mov      r2, #0x32                @ 023A58E8 3220a0e3
    mul      r4, r5, r2               @ 023A58EC 950204e0
    ldr      r0, [r0]                 @ 023A58F0 000090e5
    mov      r6, #0                   @ 023A58F4 0060a0e3
    add      r5, r0, #0x23c           @ 023A58F8 8f5f80e2
    add      r7, r5, r4               @ 023A58FC 047085e0
    mov      r0, r6                   @ 023A5900 0600a0e1
    mov      r1, r7                   @ 023A5904 0710a0e1
    bl       #0x33ae608               @ 023A5908 3e2340eb
    mov      r0, #0x400               @ 023A590C 010ba0e3
    strh     r0, [r7, #0x30]          @ 023A5910 b003c7e1
    ldrh     r1, [sl, #0x12]          @ 023A5914 b211dae1
    add      r0, r7, #6               @ 023A5918 060087e2
    and      r1, r1, #0xff            @ 023A591C ff1001e2
    strh     r1, [r5, r4]             @ 023A5920 b41085e1
    strh     fp, [r7, #2]             @ 023A5924 b2b0c7e1
    add      r1, sl, #0x24            @ 023A5928 24108ae2
    bl       sub_0239AF1C             @ 023A592C 7ad5ffeb
    add      r0, sb, #1               @ 023A5930 010089e2
    bl       wifi_ram_read8           @ 023A5934 84d8ffeb
    strh     r0, [r7, #0xc]           @ 023A5938 bc00c7e1
    add      r5, sb, #2               @ 023A593C 025089e2
    add      r4, r7, #0xe             @ 023A5940 0e4087e2
    b        loc_023A5960             @ 023A5944 050000ea

@ ======================================================================
@ sub_023A5948  [arm]  addr=0x023A5948 size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_023A5948
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A5948:
    .arm
    add      r0, r5, r6               @ 023A5948 060085e0
    bl       wifi_ram_read8           @ 023A594C 7ed8ffeb
    mov      r1, r0                   @ 023A5950 0010a0e1
    add      r0, r4, r6               @ 023A5954 060084e0
    bl       wifi_ram_write8          @ 023A5958 70d8ffeb
    add      r6, r6, #1               @ 023A595C 016086e2
loc_023A5960:
    ldrh     r0, [r7, #0xc]           @ 023A5960 bc00d7e1
    cmp      r6, r0                   @ 023A5964 000056e1
    blo      sub_023A5948             @ 023A5968 f6ffff3a
    ldrh     r0, [sl, #0x34]          @ 023A596C b403dae1
    strh     r0, [r7, #0x2e]          @ 023A5970 be02c7e1
    ldrh     r0, [sl, #0x36]          @ 023A5974 b603dae1
    strh     r0, [r7, #4]             @ 023A5978 b400c7e1
loc_023A597C:
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023A597C f84fbde8
    bx       lr                       @ 023A5980 1eff2fe1
    .word    0x0380FFF4          @ 023A5984
    .word    0xE59F1014          @ 023A5988
    .word    0xE59FC014          @ 023A598C
    .word    0xE5911000          @ 023A5990
    .word    0xE3A00000          @ 023A5994
    .word    0xE3A020C8          @ 023A5998
    .word    0xE2811F8F          @ 023A599C
    .word    0xE12FFF1C          @ 023A59A0
    .word    0x0380FFF4          @ 023A59A4
    .word    0x037FE738          @ 023A59A8
    .word    0xE59F003C          @ 023A59AC
    .word    0xE3A03000          @ 023A59B0
    .word    0xE5900000          @ 023A59B4
    .word    0xE2802F8F          @ 023A59B8
    .word    0xE1A00003          @ 023A59BC
    .word    0xE1D213B0          @ 023A59C0
    .word    0xE3510000          @ 023A59C4
    .word    0x0A000004          @ 023A59C8
    .word    0xE2411001          @ 023A59CC
    .word    0xE1C213B0          @ 023A59D0
    .word    0xE1D213B0          @ 023A59D4
    .word    0xE3510000          @ 023A59D8
    .word    0x01C200B0          @ 023A59DC
    .word    0xE2833001          @ 023A59E0
    .word    0xE3530004          @ 023A59E4
    .word    0x3AFFFFF4          @ 023A59E8
    .word    0xE12FFF1E          @ 023A59EC
    .word    0x0380FFF4          @ 023A59F0

@ ======================================================================
@ sub_023A59F4  [arm]  addr=0x023A59F4 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_023A5A20, sub_023A5A28
@   - Called from 5 known site(s)
@ ======================================================================
sub_023A59F4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023A59F4 f8402de9
    ldr      r1, [pc, #0x90]          @ 023A59F8 90109fe5
    mov      r4, r0                   @ 023A59FC 0040a0e1
    ldr      r0, [r1]                 @ 023A5A00 000091e5
    ldr      r1, [r0, #0x318]         @ 023A5A04 181390e5
    ldrh     r6, [r1, #2]             @ 023A5A08 b260d1e1
    cmp      r6, #0xa4                @ 023A5A0C a40056e3
    blo      thunk_023A5A20           @ 023A5A10 0200003a
    ldr      r0, [pc, #0x78]          @ 023A5A14 78009fe5
    cmp      r6, r0                   @ 023A5A18 000056e1
    bls      sub_023A5A28             @ 023A5A1C 0100009a

@ ======================================================================
@ thunk_023A5A20  [arm]  addr=0x023A5A20 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023A5A20:
    .arm
    mov      r0, #2                   @ 023A5A20 0200a0e3
    b        loc_023A5A88             @ 023A5A24 170000ea

@ ======================================================================
@ sub_023A5A28  [arm]  addr=0x023A5A28 size=0x70  category=unknown
@   - Contains a loop
@   - Calls: wifi_ram_read8, sub_0239BBEC
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A5A28:
    .arm
    add      r7, r1, #2               @ 023A5A28 027081e2
    mov      r5, #0                   @ 023A5A2C 0050a0e3
    b        loc_023A5A58             @ 023A5A30 080000ea
loc_023A5A34:
    mov      r0, r7                   @ 023A5A34 0700a0e1
    bl       wifi_ram_read8           @ 023A5A38 43d8ffeb
    lsl      r1, r5, #0x10            @ 023A5A3C 0518a0e1
    and      r0, r0, #0xff            @ 023A5A40 ff0000e2
    lsr      r1, r1, #0x10            @ 023A5A44 2118a0e1
    add      r7, r7, #1               @ 023A5A48 017087e2
    bl       sub_0239BBEC             @ 023A5A4C 66d8ffeb
    mov      r5, r0                   @ 023A5A50 0050a0e1
    sub      r6, r6, #1               @ 023A5A54 016046e2
loc_023A5A58:
    cmp      r6, #0                   @ 023A5A58 000056e3
    bne      loc_023A5A34             @ 023A5A5C f4ffff1a
    ldr      r0, [pc, #0x28]          @ 023A5A60 28009fe5
    cmp      r4, #0                   @ 023A5A64 000054e3
    ldr      r0, [r0]                 @ 023A5A68 000090e5
    ldr      r0, [r0, #0x318]         @ 023A5A6C 180390e5
    ldrh     r1, [r0]                 @ 023A5A70 b010d0e1
    orrne    r0, r1, r5, lsl #16      @ 023A5A74 05088111
    strne    r0, [r4]                 @ 023A5A78 00008415
    mov      r0, #1                   @ 023A5A7C 0100a0e3
    cmp      r5, r1                   @ 023A5A80 010055e1
    moveq    r0, #0                   @ 023A5A84 0000a003
loc_023A5A88:
    pop      {r3, r4, r5, r6, r7, lr} @ 023A5A88 f840bde8
    bx       lr                       @ 023A5A8C 1eff2fe1
    .word    0x0380FFF4          @ 023A5A90
    .word    0x000001D6          @ 023A5A94

@ ======================================================================
@ memcpy_023A5A98  [arm]  addr=0x023A5A98 size=0x38  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 3 known site(s)
@ ======================================================================
memcpy_023A5A98:
    .arm
    push     {r2, r3, r4, lr}         @ 023A5A98 1c402de9
    add      r4, sp, #0               @ 023A5A9C 00408de2
loc_023A5AA0:
    mov      r0, r4                   @ 023A5AA0 0400a0e1
    bl       #0x33b3da4               @ 023A5AA4 be3840eb
    ldr      r0, [sp]                 @ 023A5AA8 00009de5
    tst      r0, #0x20                @ 023A5AAC 200010e3
    beq      loc_023A5ABC             @ 023A5AB0 0100000a
    bl       #0x33b4468               @ 023A5AB4 6b3a40eb
    b        loc_023A5AA0             @ 023A5AB8 f8ffffea
loc_023A5ABC:
    ldr      r0, [sp]                 @ 023A5ABC 00009de5
    tst      r0, #1                   @ 023A5AC0 010010e3
    bne      loc_023A5AA0             @ 023A5AC4 f5ffff1a
    pop      {r2, r3, r4, lr}         @ 023A5AC8 1c40bde8
    bx       lr                       @ 023A5ACC 1eff2fe1

@ ======================================================================
@ sub_023A5AD0  [arm]  addr=0x023A5AD0 size=0x60  category=unknown
@   - Contains a loop
@   - Calls: wifi_ram_read8, wifi_ram_write8
@   - Called from 8 known site(s)
@ ======================================================================
sub_023A5AD0:
    .arm
    push     {r4, r5, r6, lr}         @ 023A5AD0 70402de9
    ldr      r3, [pc, #0x50]          @ 023A5AD4 50309fe5
    mov      r6, r1                   @ 023A5AD8 0160a0e1
    ldr      r1, [r3]                 @ 023A5ADC 001093e5
    mov      r5, r2                   @ 023A5AE0 0250a0e1
    ldr      r1, [r1, #0x318]         @ 023A5AE4 181391e5
    cmp      r1, #0                   @ 023A5AE8 000051e3
    beq      loc_023A5B24             @ 023A5AEC 0c00000a
    add      r0, r1, r0               @ 023A5AF0 000081e0
    sub      r4, r0, #0x2a            @ 023A5AF4 2a4040e2
    b        loc_023A5B1C             @ 023A5AF8 070000ea
loc_023A5AFC:
    mov      r0, r4                   @ 023A5AFC 0400a0e1
    bl       wifi_ram_read8           @ 023A5B00 11d8ffeb
    mov      r1, r0                   @ 023A5B04 0010a0e1
    mov      r0, r5                   @ 023A5B08 0500a0e1
    add      r4, r4, #1               @ 023A5B0C 014084e2
    bl       wifi_ram_write8          @ 023A5B10 02d8ffeb
    add      r5, r5, #1               @ 023A5B14 015085e2
    sub      r6, r6, #1               @ 023A5B18 016046e2
loc_023A5B1C:
    cmp      r6, #0                   @ 023A5B1C 000056e3
    bne      loc_023A5AFC             @ 023A5B20 f5ffff1a
loc_023A5B24:
    pop      {r4, r5, r6, lr}         @ 023A5B24 7040bde8
    bx       lr                       @ 023A5B28 1eff2fe1
    .word    0x0380FFF4          @ 023A5B2C

@ ======================================================================
@ sub_023A5B30  [arm]  addr=0x023A5B30 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: memcpy_023A5A98
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A5B30:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023A5B30 f8402de9
    ldr      r4, [pc, #0x3c]          @ 023A5B34 3c409fe5
    mov      r7, r0                   @ 023A5B38 0070a0e1
    ldr      r0, [r4]                 @ 023A5B3C 000094e5
    mov      r6, r1                   @ 023A5B40 0160a0e1
    ldr      r0, [r0, #0x314]         @ 023A5B44 140390e5
    mov      r5, r2                   @ 023A5B48 0250a0e1
    bl       #0x33b2b30               @ 023A5B4C f73340eb
    bl       memcpy_023A5A98          @ 023A5B50 d0ffffeb
    mov      r0, r7                   @ 023A5B54 0700a0e1
    mov      r1, r6                   @ 023A5B58 0610a0e1
    mov      r2, r5                   @ 023A5B5C 0520a0e1
    bl       #0x33b3e0c               @ 023A5B60 a93840eb
    ldr      r0, [r4]                 @ 023A5B64 000094e5
    ldr      r0, [r0, #0x314]         @ 023A5B68 140390e5
    bl       #0x33b2b94               @ 023A5B6C 083440eb
    pop      {r3, r4, r5, r6, r7, lr} @ 023A5B70 f840bde8
    bx       lr                       @ 023A5B74 1eff2fe1
    .word    0x0380FFF4          @ 023A5B78

@ ======================================================================
@ sub_023A5B7C  [arm]  addr=0x023A5B7C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: memcpy_023A5A98, thunk_023A5BD4, sub_023A5BDC
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A5B7C:
    .arm
    push     {r2, r3, r4, r5, r6, lr} @ 023A5B7C 7c402de9
    ldr      r5, [pc, #0xc8]          @ 023A5B80 c8509fe5
    ldr      r0, [r5]                 @ 023A5B84 000095e5
    ldr      r0, [r0, #0x314]         @ 023A5B88 140390e5
    bl       #0x33b2b30               @ 023A5B8C e73340eb
    bl       memcpy_023A5A98          @ 023A5B90 c0ffffeb
    mov      r4, #0                   @ 023A5B94 0040a0e3
    mov      r6, #2                   @ 023A5B98 0260a0e3
    str      r4, [sp]                 @ 023A5B9C 00408de5
    add      r2, sp, #0               @ 023A5BA0 00208de2
    mov      r1, r6                   @ 023A5BA4 0610a0e1
    mov      r0, #0x2c                @ 023A5BA8 2c00a0e3
    bl       #0x33b3e0c               @ 023A5BAC 963840eb
    ldr      r0, [r5]                 @ 023A5BB0 000095e5
    ldr      r0, [r0, #0x314]         @ 023A5BB4 140390e5
    bl       #0x33b2b94               @ 023A5BB8 f53340eb
    ldr      r1, [sp]                 @ 023A5BBC 00109de5
    cmp      r1, #0xa4                @ 023A5BC0 a40051e3
    blo      thunk_023A5BD4           @ 023A5BC4 0200003a
    add      r0, r6, #0x1d4           @ 023A5BC8 750f86e2
    cmp      r1, r0                   @ 023A5BCC 000051e1
    bls      sub_023A5BDC             @ 023A5BD0 0100009a

@ ======================================================================
@ thunk_023A5BD4  [arm]  addr=0x023A5BD4 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023A5BD4:
    .arm
    mov      r0, #0                   @ 023A5BD4 0000a0e3
    b        loc_023A5C48             @ 023A5BD8 1a0000ea

@ ======================================================================
@ sub_023A5BDC  [arm]  addr=0x023A5BDC size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: memcpy_023A5A98
@   - Called from 1 known site(s)
@ ======================================================================
sub_023A5BDC:
    .arm
    add      r1, r1, #2               @ 023A5BDC 021081e2
    str      r1, [sp]                 @ 023A5BE0 00108de5
    ldr      r0, [r5]                 @ 023A5BE4 000095e5
    add      r0, r0, #0x188           @ 023A5BE8 620f80e2
    bl       #0x33a86c8               @ 023A5BEC b50a40eb
    ldr      r1, [r5]                 @ 023A5BF0 001095e5
    str      r0, [r1, #0x318]         @ 023A5BF4 180381e5
    ldr      r1, [r5]                 @ 023A5BF8 001095e5
    ldr      r0, [r1, #0x318]         @ 023A5BFC 180391e5
    cmp      r0, #0                   @ 023A5C00 000050e3
    moveq    r0, r4                   @ 023A5C04 0400a001
    beq      loc_023A5C48             @ 023A5C08 0e00000a
    add      r0, r0, #0xc             @ 023A5C0C 0c0080e2
    str      r0, [r1, #0x318]         @ 023A5C10 180381e5
    ldr      r0, [r5]                 @ 023A5C14 000095e5
    ldr      r0, [r0, #0x314]         @ 023A5C18 140390e5
    bl       #0x33b2b30               @ 023A5C1C c33340eb
    bl       memcpy_023A5A98          @ 023A5C20 9cffffeb
    ldr      r0, [r5]                 @ 023A5C24 000095e5
    ldr      r1, [sp]                 @ 023A5C28 00109de5
    ldr      r2, [r0, #0x318]         @ 023A5C2C 182390e5
    mov      r0, #0x2a                @ 023A5C30 2a00a0e3
    bl       #0x33b3e0c               @ 023A5C34 743840eb
    ldr      r0, [r5]                 @ 023A5C38 000095e5
    ldr      r0, [r0, #0x314]         @ 023A5C3C 140390e5
    bl       #0x33b2b94               @ 023A5C40 d33340eb
    mov      r0, #1                   @ 023A5C44 0100a0e3
loc_023A5C48:
    pop      {r2, r3, r4, r5, r6, lr} @ 023A5C48 7c40bde8
    bx       lr                       @ 023A5C4C 1eff2fe1

