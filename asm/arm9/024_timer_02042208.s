@ FILE 024_timer_02042208.s  addr=0x02042208-0x02042A48  category=timer
@ Mostly: Hardware timers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ timer_02042208  [arm]  addr=0x02042208 size=0x90  category=timer (inferred)
@   - References strings: "The search timed out"
@   - Calls: timer_020358B4, sub_02042298, sub_02044AC8, sub_0203B9A8
@   - Called from 1 known site(s)
@ ======================================================================
timer_02042208:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02042208 f84f2de9
    sub      sp, sp, #0xc8            @ 0204220C c8d04de2
    sub      sp, sp, #0x400           @ 02042210 01db4de2
    mov      r5, r0                   @ 02042214 0050a0e1
    ldr      r0, [r5]                 @ 02042218 000095e5
    str      r1, [sp, #0x1c]          @ 0204221C 1c108de5
    ldr      r1, [r1, #8]             @ 02042220 081091e5
    str      r0, [sp, #0x2c]          @ 02042224 2c008de5
    ldr      r0, [sp, #0x1c]          @ 02042228 1c009de5
    mov      r7, #1                   @ 0204222C 0170a0e3
    cmp      r1, #0                   @ 02042230 000051e3
    movne    r8, r7                   @ 02042234 0780a011
    moveq    r8, #0                   @ 02042238 0080a003
    ldr      r4, [r0, #4]             @ 0204223C 044090e5
    mov      r6, #3                   @ 02042240 0360a0e3
    cmp      r1, #0                   @ 02042244 000051e3
    bne      sub_02042298             @ 02042248 1200001a
    bl       timer_020358B4           @ 0204224C 98cdffeb
    ldr      r2, [r4, #0x148]         @ 02042250 482194e5
    ldr      r1, [pc, #0xcb0]         @ 02042254 b01c9fe5
    sub      r0, r0, r2               @ 02042258 020040e0
    cmp      r0, r1                   @ 0204225C 010050e1
    bls      sub_02042298             @ 02042260 0c00009a
    ldr      r1, [pc, #0xca4]         @ 02042264 a41c9fe5
    ldr      r2, [pc, #0xca4]         @ 02042268 a42c9fe5 | string "The search timed out"
    mov      r0, r5                   @ 0204226C 0500a0e1
    str      r7, [r4, #0x144]         @ 02042270 447184e5
    bl       sub_02044AC8             @ 02042274 130a00eb
    mov      r0, r5                   @ 02042278 0500a0e1
    mov      r1, r6                   @ 0204227C 0610a0e1
    mov      r2, #0                   @ 02042280 0020a0e3
    bl       sub_0203B9A8             @ 02042284 c7e5ffeb
    add      sp, sp, #0xc8            @ 02042288 c8d08de2
    add      sp, sp, #0x400           @ 0204228C 01db8de2
    mov      r0, r6                   @ 02042290 0600a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02042294 f88fbde8

@ ======================================================================
@ sub_02042298  [arm]  addr=0x02042298 size=0x704  category=unknown
@   - References strings: "Could not connect to the search manager." | "\search\" | "\sesskey\"
@   - Contains a loop
@   - Calls: format_0203B5BC, sub_02044840, sub_02044AC8, sub_0203B9A8, text_draw_cstr, sub_0203B0CC, filesys_02042A48, sub_02044B00 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02042298:
    .arm
    mov      sb, #1                   @ 02042298 0190a0e3
    ldr      r7, [pc, #0xc74]         @ 0204229C 747c9fe5 | ptr 0x0214DC9C
    str      sb, [sp]                 @ 020422A0 00908de5
    str      r7, [sp, #4]             @ 020422A4 04708de5
    add      r6, sp, #0x70            @ 020422A8 70608de2
    ldr      r1, [r4, #4]             @ 020422AC 041094e5
    mov      r0, r5                   @ 020422B0 0500a0e1
    mov      r3, r6                   @ 020422B4 0630a0e1
    add      r2, r4, #0x18            @ 020422B8 182084e2
    bl       format_0203B5BC          @ 020422BC bee4ffeb
    cmp      r0, #0                   @ 020422C0 000050e3
    addne    sp, sp, #0xc8            @ 020422C4 c8d08d12
    addne    sp, sp, #0x400           @ 020422C8 01db8d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020422CC f88fbd18
    ldr      r0, [sp, #0x1c]          @ 020422D0 1c009de5
    ldr      r0, [r0, #0x14]          @ 020422D4 140090e5
    cmp      r0, #1                   @ 020422D8 010050e3
    bne      loc_02042A88             @ 020422DC e901001a
    ldr      r1, [r4, #4]             @ 020422E0 041094e5
    add      r2, sp, #0x84            @ 020422E4 84208de2
    mov      r0, r5                   @ 020422E8 0500a0e1
    bl       sub_02044840             @ 020422EC 530900eb
    cmp      r0, #0                   @ 020422F0 000050e3
    addne    sp, sp, #0xc8            @ 020422F4 c8d08d12
    addne    sp, sp, #0x400           @ 020422F8 01db8d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020422FC f88fbd18
    ldr      r0, [sp, #0x84]          @ 02042300 84009de5
    cmp      r0, #4                   @ 02042304 040050e3
    bne      loc_02042340             @ 02042308 0c00001a
    ldr      r2, [pc, #0xc08]         @ 0204230C 082c9fe5 | string "Could not connect to the search manager."
    mov      r0, r5                   @ 02042310 0500a0e1
    add      r1, sb, #0xd00           @ 02042314 0d1c89e2
    bl       sub_02044AC8             @ 02042318 ea0900eb
    mov      r4, #4                   @ 0204231C 0440a0e3
    mov      r0, r5                   @ 02042320 0500a0e1
    mov      r1, r4                   @ 02042324 0410a0e1
    mov      r2, #0                   @ 02042328 0020a0e3
    bl       sub_0203B9A8             @ 0204232C 9de5ffeb
    add      sp, sp, #0xc8            @ 02042330 c8d08de2
    add      sp, sp, #0x400           @ 02042334 01db8de2
    mov      r0, r4                   @ 02042338 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204233C f88fbde8
loc_02042340:
    cmp      r0, #3                   @ 02042340 030050e3
    bne      loc_020441EC             @ 02042344 a807001a
    ldr      r0, [r4]                 @ 02042348 000094e5
    cmp      r0, #1                   @ 0204234C 010050e3
    bne      loc_02042528             @ 02042350 7400001a
    ldr      r2, [pc, #0xbc4]         @ 02042354 c42b9fe5 | string "\search\"
    mov      r0, r5                   @ 02042358 0500a0e1
    add      r1, r4, #0x18            @ 0204235C 181084e2
    bl       text_draw_cstr           @ 02042360 4de3ffeb
    ldr      r2, [pc, #0xbb8]         @ 02042364 b82b9fe5 | string "\sesskey\"
    mov      r0, r5                   @ 02042368 0500a0e1
    add      r1, r4, #0x18            @ 0204236C 181084e2
    bl       text_draw_cstr           @ 02042370 49e3ffeb
    ldr      r0, [sp, #0x2c]          @ 02042374 2c009de5
    add      r1, r4, #0x18            @ 02042378 181084e2
    ldr      r2, [r0, #0x198]         @ 0204237C 982190e5
    mov      r0, r5                   @ 02042380 0500a0e1
    bl       sub_0203B0CC             @ 02042384 50e3ffeb
    ldr      r2, [pc, #0xb98]         @ 02042388 982b9fe5 | string "\profileid\"
    mov      r0, r5                   @ 0204238C 0500a0e1
    add      r1, r4, #0x18            @ 02042390 181084e2
    bl       text_draw_cstr           @ 02042394 40e3ffeb
    ldr      r2, [sp, #0x2c]          @ 02042398 2c209de5
    mov      r0, r5                   @ 0204239C 0500a0e1
    ldr      r2, [r2, #0x1a0]         @ 020423A0 a02192e5
    add      r1, r4, #0x18            @ 020423A4 181084e2
    bl       sub_0203B0CC             @ 020423A8 47e3ffeb
    ldr      r2, [pc, #0xb78]         @ 020423AC 782b9fe5 | string "\namespaceid\"
    mov      r0, r5                   @ 020423B0 0500a0e1
    add      r1, r4, #0x18            @ 020423B4 181084e2
    bl       text_draw_cstr           @ 020423B8 37e3ffeb
    ldr      r2, [sp, #0x2c]          @ 020423BC 2c209de5
    mov      r0, r5                   @ 020423C0 0500a0e1
    ldr      r2, [r2, #0x60c]         @ 020423C4 0c2692e5
    add      r1, r4, #0x18            @ 020423C8 181084e2
    bl       sub_0203B0CC             @ 020423CC 3ee3ffeb
    ldr      r2, [pc, #0xb58]         @ 020423D0 582b9fe5 | string "\partnerid\"
    mov      r0, r5                   @ 020423D4 0500a0e1
    add      r1, r4, #0x18            @ 020423D8 181084e2
    bl       text_draw_cstr           @ 020423DC 2ee3ffeb
    ldr      r2, [sp, #0x2c]          @ 020423E0 2c209de5
    mov      r0, r5                   @ 020423E4 0500a0e1
    ldr      r2, [r2, #0x1a4]         @ 020423E8 a42192e5
    add      r1, r4, #0x18            @ 020423EC 181084e2
    bl       sub_0203B0CC             @ 020423F0 35e3ffeb
    ldrsb    r0, [r4, #0x28]          @ 020423F4 d802d4e1
    cmp      r0, #0                   @ 020423F8 000050e3
    beq      loc_02042420             @ 020423FC 0700000a
    ldr      r2, [pc, #0xb2c]         @ 02042400 2c2b9fe5 | string "\nick\"
    mov      r0, r5                   @ 02042404 0500a0e1
    add      r1, r4, #0x18            @ 02042408 181084e2
    bl       text_draw_cstr           @ 0204240C 22e3ffeb
    mov      r0, r5                   @ 02042410 0500a0e1
    add      r1, r4, #0x18            @ 02042414 181084e2
    add      r2, r4, #0x28            @ 02042418 282084e2
    bl       text_draw_cstr           @ 0204241C 1ee3ffeb
loc_02042420:
    ldrsb    r0, [r4, #0x47]          @ 02042420 d704d4e1
    cmp      r0, #0                   @ 02042424 000050e3
    beq      loc_0204244C             @ 02042428 0700000a
    ldr      r2, [pc, #0xb04]         @ 0204242C 042b9fe5 | string "\uniquenick\"
    mov      r0, r5                   @ 02042430 0500a0e1
    add      r1, r4, #0x18            @ 02042434 181084e2
    bl       text_draw_cstr           @ 02042438 17e3ffeb
    mov      r0, r5                   @ 0204243C 0500a0e1
    add      r1, r4, #0x18            @ 02042440 181084e2
    add      r2, r4, #0x47            @ 02042444 472084e2
    bl       text_draw_cstr           @ 02042448 13e3ffeb
loc_0204244C:
    ldrsb    r0, [r4, #0x5c]          @ 0204244C dc05d4e1
    cmp      r0, #0                   @ 02042450 000050e3
    beq      loc_02042478             @ 02042454 0700000a
    ldr      r2, [pc, #0xadc]         @ 02042458 dc2a9fe5 | string "\email\"
    mov      r0, r5                   @ 0204245C 0500a0e1
    add      r1, r4, #0x18            @ 02042460 181084e2
    bl       text_draw_cstr           @ 02042464 0ce3ffeb
    mov      r0, r5                   @ 02042468 0500a0e1
    add      r1, r4, #0x18            @ 0204246C 181084e2
    add      r2, r4, #0x5c            @ 02042470 5c2084e2
    bl       text_draw_cstr           @ 02042474 08e3ffeb
loc_02042478:
    ldrsb    r0, [r4, #0x8f]          @ 02042478 df08d4e1
    cmp      r0, #0                   @ 0204247C 000050e3
    beq      loc_020424A4             @ 02042480 0700000a
    ldr      r2, [pc, #0xab4]         @ 02042484 b42a9fe5 | string "\firstname\"
    mov      r0, r5                   @ 02042488 0500a0e1
    add      r1, r4, #0x18            @ 0204248C 181084e2
    bl       text_draw_cstr           @ 02042490 01e3ffeb
    mov      r0, r5                   @ 02042494 0500a0e1
    add      r1, r4, #0x18            @ 02042498 181084e2
    add      r2, r4, #0x8f            @ 0204249C 8f2084e2
    bl       text_draw_cstr           @ 020424A0 fde2ffeb
loc_020424A4:
    ldrsb    r0, [r4, #0xae]          @ 020424A4 de0ad4e1
    cmp      r0, #0                   @ 020424A8 000050e3
    beq      loc_020424D0             @ 020424AC 0700000a
    ldr      r2, [pc, #0xa8c]         @ 020424B0 8c2a9fe5 | string "\lastname\"
    mov      r0, r5                   @ 020424B4 0500a0e1
    add      r1, r4, #0x18            @ 020424B8 181084e2
    bl       text_draw_cstr           @ 020424BC f6e2ffeb
    mov      r0, r5                   @ 020424C0 0500a0e1
    add      r1, r4, #0x18            @ 020424C4 181084e2
    add      r2, r4, #0xae            @ 020424C8 ae2084e2
    bl       text_draw_cstr           @ 020424CC f2e2ffeb
loc_020424D0:
    ldr      r0, [r4, #0x134]         @ 020424D0 340194e5
    cmp      r0, #0                   @ 020424D4 000050e3
    beq      loc_020424FC             @ 020424D8 0700000a
    ldr      r2, [pc, #0xa64]         @ 020424DC 642a9fe5 | string "\icquin\"
    mov      r0, r5                   @ 020424E0 0500a0e1
    add      r1, r4, #0x18            @ 020424E4 181084e2
    bl       text_draw_cstr           @ 020424E8 ebe2ffeb
    ldr      r2, [r4, #0x134]         @ 020424EC 342194e5
    mov      r0, r5                   @ 020424F0 0500a0e1
    add      r1, r4, #0x18            @ 020424F4 181084e2
    bl       sub_0203B0CC             @ 020424F8 f3e2ffeb
loc_020424FC:
    ldr      r0, [r4, #0x138]         @ 020424FC 380194e5
    cmp      r0, #0                   @ 02042500 000050e3
    ble      filesys_02042A48         @ 02042504 4f0100da
    ldr      r2, [pc, #0xa3c]         @ 02042508 3c2a9fe5 | string "\skip\"
    mov      r0, r5                   @ 0204250C 0500a0e1
    add      r1, r4, #0x18            @ 02042510 181084e2
    bl       text_draw_cstr           @ 02042514 e0e2ffeb
    ldr      r2, [r4, #0x138]         @ 02042518 382194e5
loc_0204251C:
    mov      r0, r5                   @ 0204251C 0500a0e1
    add      r1, r4, #0x18            @ 02042520 181084e2
    b        loc_02042A44             @ 02042524 460100ea
loc_02042528:
    cmp      r0, #2                   @ 02042528 020050e3
    bne      loc_02042584             @ 0204252C 1400001a
    ldr      r2, [pc, #0xa18]         @ 02042530 182a9fe5 | string "\valid\"
    mov      r0, r5                   @ 02042534 0500a0e1
    add      r1, r4, #0x18            @ 02042538 181084e2
    bl       text_draw_cstr           @ 0204253C d6e2ffeb
    ldr      r2, [pc, #0x9f4]         @ 02042540 f4299fe5 | string "\email\"
    mov      r0, r5                   @ 02042544 0500a0e1
    add      r1, r4, #0x18            @ 02042548 181084e2
    bl       text_draw_cstr           @ 0204254C d2e2ffeb
    mov      r0, r5                   @ 02042550 0500a0e1
    add      r1, r4, #0x18            @ 02042554 181084e2
    add      r2, r4, #0x5c            @ 02042558 5c2084e2
    bl       text_draw_cstr           @ 0204255C cee2ffeb
loc_02042560:
    ldr      r2, [pc, #0x9c8]         @ 02042560 c8299fe5 | string "\partnerid\"
    mov      r0, r5                   @ 02042564 0500a0e1
    add      r1, r4, #0x18            @ 02042568 181084e2
    bl       text_draw_cstr           @ 0204256C cae2ffeb
    ldr      r2, [sp, #0x2c]          @ 02042570 2c209de5
    mov      r0, r5                   @ 02042574 0500a0e1
    ldr      r2, [r2, #0x1a4]         @ 02042578 a42192e5
    add      r1, r4, #0x18            @ 0204257C 181084e2
loc_02042580:
    b        loc_02042A44             @ 02042580 2f0100ea
loc_02042584:
    cmp      r0, #3                   @ 02042584 030050e3
    bne      loc_02042614             @ 02042588 2100001a
    ldr      r2, [pc, #0x9c0]         @ 0204258C c0299fe5 | string "\nicks\"
    mov      r0, r5                   @ 02042590 0500a0e1
    add      r1, r4, #0x18            @ 02042594 181084e2
    bl       text_draw_cstr           @ 02042598 bfe2ffeb
    ldr      r2, [pc, #0x998]         @ 0204259C 98299fe5 | string "\email\"
    mov      r0, r5                   @ 020425A0 0500a0e1
    add      r1, r4, #0x18            @ 020425A4 181084e2
    bl       text_draw_cstr           @ 020425A8 bbe2ffeb
    mov      r0, r5                   @ 020425AC 0500a0e1
    add      r1, r4, #0x18            @ 020425B0 181084e2
    add      r2, r4, #0x5c            @ 020425B4 5c2084e2
    bl       text_draw_cstr           @ 020425B8 b7e2ffeb
    add      r6, sp, #0x98            @ 020425BC 98608de2
    add      r0, r4, #0xcd            @ 020425C0 cd0084e2
    mov      r1, r6                   @ 020425C4 0610a0e1
    bl       sub_02044B00             @ 020425C8 4c0900eb
    ldr      r2, [pc, #0x984]         @ 020425CC 84299fe5 | string "\passenc\"
    mov      r0, r5                   @ 020425D0 0500a0e1
    add      r1, r4, #0x18            @ 020425D4 181084e2
    bl       text_draw_cstr           @ 020425D8 afe2ffeb
    mov      r2, r6                   @ 020425DC 0620a0e1
    mov      r0, r5                   @ 020425E0 0500a0e1
    add      r1, r4, #0x18            @ 020425E4 181084e2
    bl       text_draw_cstr           @ 020425E8 abe2ffeb
    ldr      r2, [pc, #0x938]         @ 020425EC 38299fe5 | string "\namespaceid\"
    mov      r0, r5                   @ 020425F0 0500a0e1
    add      r1, r4, #0x18            @ 020425F4 181084e2
    bl       text_draw_cstr           @ 020425F8 a7e2ffeb
    ldr      r2, [sp, #0x2c]          @ 020425FC 2c209de5
    mov      r0, r5                   @ 02042600 0500a0e1
    ldr      r2, [r2, #0x60c]         @ 02042604 0c2692e5
    add      r1, r4, #0x18            @ 02042608 181084e2
    bl       sub_0203B0CC             @ 0204260C aee2ffeb
    b        loc_02042560             @ 02042610 d2ffffea
loc_02042614:
    cmp      r0, #4                   @ 02042614 040050e3
    bne      loc_02042694             @ 02042618 1d00001a
    ldr      r2, [pc, #0x938]         @ 0204261C 38299fe5 | string "\pmatch\"
    mov      r0, r5                   @ 02042620 0500a0e1
    add      r1, r4, #0x18            @ 02042624 181084e2
    bl       text_draw_cstr           @ 02042628 9be2ffeb
    ldr      r2, [pc, #0x8f0]         @ 0204262C f0289fe5 | string "\sesskey\"
    mov      r0, r5                   @ 02042630 0500a0e1
    add      r1, r4, #0x18            @ 02042634 181084e2
    bl       text_draw_cstr           @ 02042638 97e2ffeb
    ldr      r0, [sp, #0x2c]          @ 0204263C 2c009de5
    add      r1, r4, #0x18            @ 02042640 181084e2
    ldr      r2, [r0, #0x198]         @ 02042644 982190e5
    mov      r0, r5                   @ 02042648 0500a0e1
    bl       sub_0203B0CC             @ 0204264C 9ee2ffeb
    ldr      r2, [pc, #0x8d0]         @ 02042650 d0289fe5 | string "\profileid\"
    mov      r0, r5                   @ 02042654 0500a0e1
    add      r1, r4, #0x18            @ 02042658 181084e2
    bl       text_draw_cstr           @ 0204265C 8ee2ffeb
    ldr      r2, [sp, #0x2c]          @ 02042660 2c209de5
    mov      r0, r5                   @ 02042664 0500a0e1
    ldr      r2, [r2, #0x1a0]         @ 02042668 a02192e5
    add      r1, r4, #0x18            @ 0204266C 181084e2
    bl       sub_0203B0CC             @ 02042670 95e2ffeb
    ldr      r2, [pc, #0x8e4]         @ 02042674 e4289fe5 | string "\productid\"
    mov      r0, r5                   @ 02042678 0500a0e1
    add      r1, r4, #0x18            @ 0204267C 181084e2
    bl       text_draw_cstr           @ 02042680 85e2ffeb
    mov      r0, r5                   @ 02042684 0500a0e1
    add      r1, r4, #0x18            @ 02042688 181084e2
    ldr      r2, [r4, #0x13c]         @ 0204268C 3c2194e5
    b        loc_02042580             @ 02042690 baffffea
loc_02042694:
    cmp      r0, #5                   @ 02042694 050050e3
    bne      loc_02042744             @ 02042698 2900001a
    ldr      r2, [pc, #0x8c0]         @ 0204269C c0289fe5 | string "\check\"
    mov      r0, r5                   @ 020426A0 0500a0e1
    add      r1, r4, #0x18            @ 020426A4 181084e2
    bl       text_draw_cstr           @ 020426A8 7be2ffeb
    ldr      r2, [pc, #0x880]         @ 020426AC 80289fe5 | string "\nick\"
    mov      r0, r5                   @ 020426B0 0500a0e1
    add      r1, r4, #0x18            @ 020426B4 181084e2
    bl       text_draw_cstr           @ 020426B8 77e2ffeb
    mov      r0, r5                   @ 020426BC 0500a0e1
    add      r1, r4, #0x18            @ 020426C0 181084e2
    add      r2, r4, #0x28            @ 020426C4 282084e2
    bl       text_draw_cstr           @ 020426C8 73e2ffeb
    ldr      r2, [pc, #0x868]         @ 020426CC 68289fe5 | string "\email\"
    mov      r0, r5                   @ 020426D0 0500a0e1
    add      r1, r4, #0x18            @ 020426D4 181084e2
    bl       text_draw_cstr           @ 020426D8 6fe2ffeb
    mov      r0, r5                   @ 020426DC 0500a0e1
    add      r1, r4, #0x18            @ 020426E0 181084e2
    add      r2, r4, #0x5c            @ 020426E4 5c2084e2
    bl       text_draw_cstr           @ 020426E8 6be2ffeb
    ldr      r2, [pc, #0x83c]         @ 020426EC 3c289fe5 | string "\partnerid\"
    mov      r0, r5                   @ 020426F0 0500a0e1
    add      r1, r4, #0x18            @ 020426F4 181084e2
    bl       text_draw_cstr           @ 020426F8 67e2ffeb
    ldr      r2, [sp, #0x2c]          @ 020426FC 2c209de5
    mov      r0, r5                   @ 02042700 0500a0e1
    ldr      r2, [r2, #0x1a4]         @ 02042704 a42192e5
    add      r1, r4, #0x18            @ 02042708 181084e2
    bl       sub_0203B0CC             @ 0204270C 6ee2ffeb
    add      r6, sp, #0x98            @ 02042710 98608de2
    add      r0, r4, #0xcd            @ 02042714 cd0084e2
    mov      r1, r6                   @ 02042718 0610a0e1
    bl       sub_02044B00             @ 0204271C f70800eb
    ldr      r2, [pc, #0x830]         @ 02042720 30289fe5 | string "\passenc\"
    mov      r0, r5                   @ 02042724 0500a0e1
    add      r1, r4, #0x18            @ 02042728 181084e2
    bl       text_draw_cstr           @ 0204272C 5ae2ffeb
    mov      r2, r6                   @ 02042730 0620a0e1
    mov      r0, r5                   @ 02042734 0500a0e1
    add      r1, r4, #0x18            @ 02042738 181084e2
    bl       text_draw_cstr           @ 0204273C 56e2ffeb
    b        filesys_02042A48         @ 02042740 c00000ea
loc_02042744:
    cmp      r0, #6                   @ 02042744 060050e3
    bne      loc_0204287C             @ 02042748 4b00001a
    ldr      r2, [pc, #0x814]         @ 0204274C 14289fe5 | string "\newuser\"
    mov      r0, r5                   @ 02042750 0500a0e1
    add      r1, r4, #0x18            @ 02042754 181084e2
    bl       text_draw_cstr           @ 02042758 4fe2ffeb
    ldr      r2, [pc, #0x7d0]         @ 0204275C d0279fe5 | string "\nick\"
    mov      r0, r5                   @ 02042760 0500a0e1
    add      r1, r4, #0x18            @ 02042764 181084e2
    bl       text_draw_cstr           @ 02042768 4be2ffeb
    mov      r0, r5                   @ 0204276C 0500a0e1
    add      r1, r4, #0x18            @ 02042770 181084e2
    add      r2, r4, #0x28            @ 02042774 282084e2
    bl       text_draw_cstr           @ 02042778 47e2ffeb
    ldr      r2, [pc, #0x7b8]         @ 0204277C b8279fe5 | string "\email\"
    mov      r0, r5                   @ 02042780 0500a0e1
    add      r1, r4, #0x18            @ 02042784 181084e2
    bl       text_draw_cstr           @ 02042788 43e2ffeb
    mov      r0, r5                   @ 0204278C 0500a0e1
    add      r1, r4, #0x18            @ 02042790 181084e2
    add      r2, r4, #0x5c            @ 02042794 5c2084e2
    bl       text_draw_cstr           @ 02042798 3fe2ffeb
    add      r6, sp, #0x98            @ 0204279C 98608de2
    add      r0, r4, #0xcd            @ 020427A0 cd0084e2
    mov      r1, r6                   @ 020427A4 0610a0e1
    bl       sub_02044B00             @ 020427A8 d40800eb
    ldr      r2, [pc, #0x7a4]         @ 020427AC a4279fe5 | string "\passenc\"
    mov      r0, r5                   @ 020427B0 0500a0e1
    add      r1, r4, #0x18            @ 020427B4 181084e2
    bl       text_draw_cstr           @ 020427B8 37e2ffeb
    mov      r2, r6                   @ 020427BC 0620a0e1
    mov      r0, r5                   @ 020427C0 0500a0e1
    add      r1, r4, #0x18            @ 020427C4 181084e2
    bl       text_draw_cstr           @ 020427C8 33e2ffeb
    ldr      r2, [pc, #0x798]         @ 020427CC 98279fe5 | string "\productID\"
    mov      r0, r5                   @ 020427D0 0500a0e1
    add      r1, r4, #0x18            @ 020427D4 181084e2
    bl       text_draw_cstr           @ 020427D8 2fe2ffeb
    ldr      r2, [sp, #0x2c]          @ 020427DC 2c209de5
    mov      r0, r5                   @ 020427E0 0500a0e1
    ldr      r2, [r2, #0x608]         @ 020427E4 082692e5
    add      r1, r4, #0x18            @ 020427E8 181084e2
    bl       sub_0203B0CC             @ 020427EC 36e2ffeb
    ldr      r2, [pc, #0x734]         @ 020427F0 34279fe5 | string "\namespaceid\"
    mov      r0, r5                   @ 020427F4 0500a0e1
    add      r1, r4, #0x18            @ 020427F8 181084e2
    bl       text_draw_cstr           @ 020427FC 26e2ffeb
    ldr      r2, [sp, #0x2c]          @ 02042800 2c209de5
    mov      r0, r5                   @ 02042804 0500a0e1
    ldr      r2, [r2, #0x60c]         @ 02042808 0c2692e5
    add      r1, r4, #0x18            @ 0204280C 181084e2
    bl       sub_0203B0CC             @ 02042810 2de2ffeb
    ldr      r2, [pc, #0x71c]         @ 02042814 1c279fe5 | string "\uniquenick\"
    mov      r0, r5                   @ 02042818 0500a0e1
    add      r1, r4, #0x18            @ 0204281C 181084e2
    bl       text_draw_cstr           @ 02042820 1de2ffeb
    mov      r0, r5                   @ 02042824 0500a0e1
    add      r1, r4, #0x18            @ 02042828 181084e2
    add      r2, r4, #0x47            @ 0204282C 472084e2
    bl       text_draw_cstr           @ 02042830 19e2ffeb
    ldrsb    r0, [r4, #0xec]          @ 02042834 dc0ed4e1
    cmp      r0, #0                   @ 02042838 000050e3
    beq      loc_02042860             @ 0204283C 0700000a
    ldr      r2, [pc, #0x728]         @ 02042840 28279fe5 | string "\cdkey\"
    mov      r0, r5                   @ 02042844 0500a0e1
    add      r1, r4, #0x18            @ 02042848 181084e2
    bl       text_draw_cstr           @ 0204284C 12e2ffeb
    mov      r0, r5                   @ 02042850 0500a0e1
    add      r1, r4, #0x18            @ 02042854 181084e2
    add      r2, r4, #0xec            @ 02042858 ec2084e2
    bl       text_draw_cstr           @ 0204285C 0ee2ffeb
loc_02042860:
    ldr      r2, [pc, #0x6c8]         @ 02042860 c8269fe5 | string "\partnerid\"
    mov      r0, r5                   @ 02042864 0500a0e1
    add      r1, r4, #0x18            @ 02042868 181084e2
    bl       text_draw_cstr           @ 0204286C 0ae2ffeb
    ldr      r0, [sp, #0x2c]          @ 02042870 2c009de5
    ldr      r2, [r0, #0x1a4]         @ 02042874 a42190e5
    b        loc_0204251C             @ 02042878 27ffffea
loc_0204287C:
    cmp      r0, #7                   @ 0204287C 070050e3
    bne      loc_020428E0             @ 02042880 1600001a
    ldr      r2, [pc, #0x6e8]         @ 02042884 e8269fe5 | string "\others\"
    mov      r0, r5                   @ 02042888 0500a0e1
    add      r1, r4, #0x18            @ 0204288C 181084e2
    bl       text_draw_cstr           @ 02042890 01e2ffeb
    ldr      r2, [pc, #0x688]         @ 02042894 88269fe5 | string "\sesskey\"
    mov      r0, r5                   @ 02042898 0500a0e1
    add      r1, r4, #0x18            @ 0204289C 181084e2
    bl       text_draw_cstr           @ 020428A0 fde1ffeb
    ldr      r0, [sp, #0x2c]          @ 020428A4 2c009de5
    add      r1, r4, #0x18            @ 020428A8 181084e2
    ldr      r2, [r0, #0x198]         @ 020428AC 982190e5
    mov      r0, r5                   @ 020428B0 0500a0e1
    bl       sub_0203B0CC             @ 020428B4 04e2ffeb
    ldr      r2, [pc, #0x668]         @ 020428B8 68269fe5 | string "\profileid\"
    mov      r0, r5                   @ 020428BC 0500a0e1
    add      r1, r4, #0x18            @ 020428C0 181084e2
    bl       text_draw_cstr           @ 020428C4 f4e1ffeb
    ldr      r2, [sp, #0x2c]          @ 020428C8 2c209de5
    mov      r0, r5                   @ 020428CC 0500a0e1
    ldr      r2, [r2, #0x1a0]         @ 020428D0 a02192e5
    add      r1, r4, #0x18            @ 020428D4 181084e2
    bl       sub_0203B0CC             @ 020428D8 fbe1ffeb
    b        loc_02042A24             @ 020428DC 500000ea
loc_020428E0:
    cmp      r0, #9                   @ 020428E0 090050e3
    bne      loc_020429EC             @ 020428E4 4000001a
    ldr      r2, [pc, #0x688]         @ 020428E8 88269fe5 | string "\otherslist\"
    mov      r0, r5                   @ 020428EC 0500a0e1
    add      r1, r4, #0x18            @ 020428F0 181084e2
    bl       text_draw_cstr           @ 020428F4 e8e1ffeb
    ldr      r2, [pc, #0x624]         @ 020428F8 24269fe5 | string "\sesskey\"
    mov      r0, r5                   @ 020428FC 0500a0e1
    add      r1, r4, #0x18            @ 02042900 181084e2
    bl       text_draw_cstr           @ 02042904 e4e1ffeb
    ldr      r0, [sp, #0x2c]          @ 02042908 2c009de5
    add      r1, r4, #0x18            @ 0204290C 181084e2
    ldr      r2, [r0, #0x198]         @ 02042910 982190e5
    mov      r0, r5                   @ 02042914 0500a0e1
    bl       sub_0203B0CC             @ 02042918 ebe1ffeb
    ldr      r2, [pc, #0x604]         @ 0204291C 04269fe5 | string "\profileid\"
    mov      r0, r5                   @ 02042920 0500a0e1
    add      r1, r4, #0x18            @ 02042924 181084e2
    bl       text_draw_cstr           @ 02042928 dbe1ffeb
    ldr      r2, [sp, #0x2c]          @ 0204292C 2c209de5
    mov      r0, r5                   @ 02042930 0500a0e1
    ldr      r2, [r2, #0x1a0]         @ 02042934 a02192e5
    add      r1, r4, #0x18            @ 02042938 181084e2
    bl       sub_0203B0CC             @ 0204293C e2e1ffeb
    ldr      r2, [pc, #0x634]         @ 02042940 34269fe5 | string "\numopids\"
    mov      r0, r5                   @ 02042944 0500a0e1
    add      r1, r4, #0x18            @ 02042948 181084e2
    bl       text_draw_cstr           @ 0204294C d2e1ffeb
    ldr      r2, [r4, #0x150]         @ 02042950 502194e5
    mov      r0, r5                   @ 02042954 0500a0e1
    add      r1, r4, #0x18            @ 02042958 181084e2
    bl       sub_0203B0CC             @ 0204295C dae1ffeb
    ldr      r2, [pc, #0x618]         @ 02042960 18269fe5 | string "\opids\"
    mov      r0, r5                   @ 02042964 0500a0e1
    add      r1, r4, #0x18            @ 02042968 181084e2
    bl       text_draw_cstr           @ 0204296C cae1ffeb
    ldr      r0, [r4, #0x14c]         @ 02042970 4c0194e5
    cmp      r0, #0                   @ 02042974 000050e3
    beq      sub_020429D0             @ 02042978 1400000a
    ldr      r2, [r0]                 @ 0204297C 002090e5
    mov      r0, r5                   @ 02042980 0500a0e1
    add      r1, r4, #0x18            @ 02042984 181084e2
    bl       sub_0203B0CC             @ 02042988 cfe1ffeb
    ldr      r0, [r4, #0x150]         @ 0204298C 500194e5
    cmp      r0, #1                   @ 02042990 010050e3
    ble      sub_020429D0             @ 02042994 0d0000da
    ldr      r6, [pc, #0x5e4]         @ 02042998 e4659fe5 | ptr 0x0214DDE4

@ ======================================================================
@ sub_0204299C  [arm]  addr=0x0204299C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: text_draw_cstr, sub_0203B0CC, sub_0204299C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204299C:
    .arm
    mov      r0, r5                   @ 0204299C 0500a0e1
    mov      r2, r6                   @ 020429A0 0620a0e1
    add      r1, r4, #0x18            @ 020429A4 181084e2
    bl       text_draw_cstr           @ 020429A8 bbe1ffeb
    ldr      r1, [r4, #0x14c]         @ 020429AC 4c1194e5
    mov      r0, r5                   @ 020429B0 0500a0e1
    ldr      r2, [r1, sb, lsl #2]     @ 020429B4 092191e7
    add      r1, r4, #0x18            @ 020429B8 181084e2
    bl       sub_0203B0CC             @ 020429BC c2e1ffeb
    ldr      r0, [r4, #0x150]         @ 020429C0 500194e5
    add      sb, sb, #1               @ 020429C4 019089e2
    cmp      sb, r0                   @ 020429C8 000059e1
    blt      sub_0204299C             @ 020429CC f2ffffba

@ ======================================================================
@ sub_020429D0  [arm]  addr=0x020429D0 size=0x78  category=unknown
@   - References strings: "\namespaceid\" | "\uniquesearch\" | "\preferrednick\"
@   - Calls: text_draw_cstr, sub_0203B0CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020429D0:
    .arm
    ldr      r2, [pc, #0x554]         @ 020429D0 54259fe5 | string "\namespaceid\"
    mov      r0, r5                   @ 020429D4 0500a0e1
    add      r1, r4, #0x18            @ 020429D8 181084e2
    bl       text_draw_cstr           @ 020429DC aee1ffeb
    ldr      r0, [sp, #0x2c]          @ 020429E0 2c009de5
    ldr      r2, [r0, #0x60c]         @ 020429E4 0c2690e5
    b        loc_0204251C             @ 020429E8 cbfeffea
loc_020429EC:
    cmp      r0, #8                   @ 020429EC 080050e3
    bne      filesys_02042A48         @ 020429F0 1400001a
    ldr      r2, [pc, #0x58c]         @ 020429F4 8c259fe5 | string "\uniquesearch\"
    mov      r0, r5                   @ 020429F8 0500a0e1
    add      r1, r4, #0x18            @ 020429FC 181084e2
    bl       text_draw_cstr           @ 02042A00 a5e1ffeb
    ldr      r2, [pc, #0x580]         @ 02042A04 80259fe5 | string "\preferrednick\"
    mov      r0, r5                   @ 02042A08 0500a0e1
    add      r1, r4, #0x18            @ 02042A0C 181084e2
    bl       text_draw_cstr           @ 02042A10 a1e1ffeb
    mov      r0, r5                   @ 02042A14 0500a0e1
    add      r1, r4, #0x18            @ 02042A18 181084e2
    add      r2, r4, #0x47            @ 02042A1C 472084e2
    bl       text_draw_cstr           @ 02042A20 9de1ffeb
loc_02042A24:
    ldr      r2, [pc, #0x500]         @ 02042A24 00259fe5 | string "\namespaceid\"
    mov      r0, r5                   @ 02042A28 0500a0e1
    add      r1, r4, #0x18            @ 02042A2C 181084e2
    bl       text_draw_cstr           @ 02042A30 99e1ffeb
    ldr      r2, [sp, #0x2c]          @ 02042A34 2c209de5
    mov      r0, r5                   @ 02042A38 0500a0e1
    ldr      r2, [r2, #0x60c]         @ 02042A3C 0c2692e5
    add      r1, r4, #0x18            @ 02042A40 181084e2
loc_02042A44:
    bl       sub_0203B0CC             @ 02042A44 a0e1ffeb

