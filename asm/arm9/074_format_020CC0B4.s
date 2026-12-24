@ FILE 074_format_020CC0B4.s  addr=0x020CC0B4-0x020CF544  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ msg_copy_string_pack1_page5_slot0  [arm]  addr=0x020CC0B4 size=0x48  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: msg_load_pack, msg_get_string, strcpy, msg_free_slot
@   - Called from 5 known site(s)
@ ======================================================================
msg_copy_string_pack1_page5_slot0:
    .arm
    push     {r4, r5, r6, lr}         @ 020CC0B4 70402de9
    mov      r4, #0                   @ 020CC0B8 0040a0e3
    mov      r6, r0                   @ 020CC0BC 0060a0e1
    mov      r5, r1                   @ 020CC0C0 0150a0e1
    mov      r0, r4                   @ 020CC0C4 0400a0e1
    mov      r3, r4                   @ 020CC0C8 0430a0e1
    mov      r1, #1                   @ 020CC0CC 0110a0e3
    mov      r2, #5                   @ 020CC0D0 0520a0e3
    bl       msg_load_pack            @ 020CC0D4 5f65ffeb
    mov      r0, r4                   @ 020CC0D8 0400a0e1
    mov      r1, r6                   @ 020CC0DC 0610a0e1
    bl       msg_get_string           @ 020CC0E0 e165ffeb
    mov      r1, r0                   @ 020CC0E4 0010a0e1
    mov      r0, r5                   @ 020CC0E8 0500a0e1
    bl       strcpy                   @ 020CC0EC d23afdeb
    mov      r0, r4                   @ 020CC0F0 0400a0e1
    bl       msg_free_slot            @ 020CC0F4 c765ffeb
    pop      {r4, r5, r6, pc}         @ 020CC0F8 7080bde8

@ ======================================================================
@ msg_copy_string_pack1_page12_slot1  [arm]  addr=0x020CC0FC size=0x48  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: msg_load_pack, msg_get_string, strcpy, msg_free_slot
@   - Called from 3 known site(s)
@ ======================================================================
msg_copy_string_pack1_page12_slot1:
    .arm
    push     {r4, r5, r6, lr}         @ 020CC0FC 70402de9
    mov      r4, #1                   @ 020CC100 0140a0e3
    mov      r6, r0                   @ 020CC104 0060a0e1
    mov      r5, r1                   @ 020CC108 0150a0e1
    mov      r0, r4                   @ 020CC10C 0400a0e1
    mov      r1, r4                   @ 020CC110 0410a0e1
    mov      r2, #0xc                 @ 020CC114 0c20a0e3
    mov      r3, #0                   @ 020CC118 0030a0e3
    bl       msg_load_pack            @ 020CC11C 4d65ffeb
    mov      r0, r4                   @ 020CC120 0400a0e1
    mov      r1, r6                   @ 020CC124 0610a0e1
    bl       msg_get_string           @ 020CC128 cf65ffeb
    mov      r1, r0                   @ 020CC12C 0010a0e1
    mov      r0, r5                   @ 020CC130 0500a0e1
    bl       strcpy                   @ 020CC134 c03afdeb
    mov      r0, r4                   @ 020CC138 0400a0e1
    bl       msg_free_slot            @ 020CC13C b565ffeb
    pop      {r4, r5, r6, pc}         @ 020CC140 7080bde8

@ ======================================================================
@ sub_020CC144  [arm]  addr=0x020CC144 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC144:
    .arm
    ldr      r1, [pc, #0x44]          @ 020CC144 44109fe5
    ldr      r0, [r1]                 @ 020CC148 000091e5
    add      r0, r0, #0x300           @ 020CC14C 030c80e2
    ldrsh    r2, [r0, #0x88]          @ 020CC150 f828d0e1
    cmp      r2, #0                   @ 020CC154 000052e3
    bxne     lr                       @ 020CC158 1eff2f11
    mov      r2, #0x64                @ 020CC15C 6420a0e3
    strh     r2, [r0, #0x88]          @ 020CC160 b828c0e1
    ldr      r0, [r1]                 @ 020CC164 000091e5
    mov      r2, #0                   @ 020CC168 0020a0e3
    add      r0, r0, #0x300           @ 020CC16C 030c80e2
    strh     r2, [r0, #0x8c]          @ 020CC170 bc28c0e1
    ldr      r0, [r1]                 @ 020CC174 000091e5
    add      r0, r0, #0x300           @ 020CC178 030c80e2
    strh     r2, [r0, #0x90]          @ 020CC17C b029c0e1
    ldr      r0, [r1]                 @ 020CC180 000091e5
    add      r0, r0, #0x300           @ 020CC184 030c80e2
    strh     r2, [r0, #0x8e]          @ 020CC188 be28c0e1
    bx       lr                       @ 020CC18C 1eff2fe1
    .word    0x0223AFF0          @ 020CC190

@ ======================================================================
@ sub_020CC194  [arm]  addr=0x020CC194 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_02089218, gfx_draw_clipped
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC194:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020CC194 78402de9
    sub      sp, sp, #0xc             @ 020CC198 0cd04de2
    ldr      r5, [pc, #0xb0]          @ 020CC19C b0509fe5
    ldr      r0, [r5]                 @ 020CC1A0 000095e5
    add      r0, r0, #0x300           @ 020CC1A4 030c80e2
    ldrsh    r1, [r0, #0x88]          @ 020CC1A8 f818d0e1
    cmp      r1, #0                   @ 020CC1AC 000051e3
    addeq    sp, sp, #0xc             @ 020CC1B0 0cd08d02
    popeq    {r3, r4, r5, r6, pc}     @ 020CC1B4 7880bd08
    mov      r4, #0                   @ 020CC1B8 0040a0e3
    strh     r4, [r0, #0x88]          @ 020CC1BC b848c0e1
    ldr      r0, [r5]                 @ 020CC1C0 000095e5
    add      r0, r0, #0x300           @ 020CC1C4 030c80e2
    strh     r4, [r0, #0x8c]          @ 020CC1C8 bc48c0e1
    ldr      r1, [r5]                 @ 020CC1CC 001095e5
    add      r0, r1, #0x300           @ 020CC1D0 030c81e2
    ldrsh    r0, [r0, #0x8a]          @ 020CC1D4 fa08d0e1
    cmp      r0, #0                   @ 020CC1D8 000050e3
    beq      loc_020CC200             @ 020CC1DC 0700000a
    add      r0, r1, #0x338           @ 020CC1E0 ce0f81e2
    bl       sub_020892D0             @ 020CC1E4 39f4feeb
    ldr      r0, [r5]                 @ 020CC1E8 000095e5
    add      r0, r0, #0x338           @ 020CC1EC ce0f80e2
    bl       sub_02089218             @ 020CC1F0 08f4feeb
    ldr      r0, [r5]                 @ 020CC1F4 000095e5
    add      r0, r0, #0x300           @ 020CC1F8 030c80e2
    strh     r4, [r0, #0x8a]          @ 020CC1FC ba48c0e1
loc_020CC200:
    mov      r6, #0x20                @ 020CC200 2060a0e3
    str      r6, [sp]                 @ 020CC204 00608de5
    mov      r4, #0                   @ 020CC208 0040a0e3
    mov      r5, #0x18                @ 020CC20C 1850a0e3
    str      r5, [sp, #4]             @ 020CC210 04508de5
    mov      r0, r4                   @ 020CC214 0400a0e1
    mov      r2, r4                   @ 020CC218 0420a0e1
    mov      r3, r4                   @ 020CC21C 0430a0e1
    str      r4, [sp, #8]             @ 020CC220 08408de5
    mov      r1, #1                   @ 020CC224 0110a0e3
    bl       gfx_draw_clipped         @ 020CC228 b1c4feeb
    str      r6, [sp]                 @ 020CC22C 00608de5
    str      r5, [sp, #4]             @ 020CC230 04508de5
    mov      r0, r4                   @ 020CC234 0400a0e1
    mov      r1, r4                   @ 020CC238 0410a0e1
    mov      r2, r4                   @ 020CC23C 0420a0e1
    mov      r3, r4                   @ 020CC240 0430a0e1
    str      r4, [sp, #8]             @ 020CC244 08408de5
    bl       gfx_draw_clipped         @ 020CC248 a9c4feeb
    add      sp, sp, #0xc             @ 020CC24C 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020CC250 7880bde8
    .word    0x0223AFF0          @ 020CC254

@ ======================================================================
@ sub_020CC258  [arm]  addr=0x020CC258 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC258:
    .arm
    ldr      r0, [pc, #0xc]           @ 020CC258 0c009fe5
    ldr      r0, [r0]                 @ 020CC25C 000090e5
    add      r0, r0, #0x300           @ 020CC260 030c80e2
    ldrsh    r0, [r0, #0x90]          @ 020CC264 f009d0e1
    bx       lr                       @ 020CC268 1eff2fe1
    .word    0x0223AFF0          @ 020CC26C

@ ======================================================================
@ sub_020CC270  [arm]  addr=0x020CC270 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC270:
    .arm
    ldr      r0, [pc, #0xc]           @ 020CC270 0c009fe5
    ldr      r0, [r0]                 @ 020CC274 000090e5
    add      r0, r0, #0x300           @ 020CC278 030c80e2
    ldrsh    r0, [r0, #0x8e]          @ 020CC27C fe08d0e1
    bx       lr                       @ 020CC280 1eff2fe1
    .word    0x0223AFF0          @ 020CC284

@ ======================================================================
@ sub_020CC288  [arm]  addr=0x020CC288 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC288:
    .arm
    ldr      r1, [pc, #0x34]          @ 020CC288 34109fe5
    mov      r2, #0                   @ 020CC28C 0020a0e3
    ldr      r0, [r1]                 @ 020CC290 000091e5
    add      r0, r0, #0x300           @ 020CC294 030c80e2
    strh     r2, [r0, #0x88]          @ 020CC298 b828c0e1
    ldr      r0, [r1]                 @ 020CC29C 000091e5
    add      r0, r0, #0x300           @ 020CC2A0 030c80e2
    strh     r2, [r0, #0x8a]          @ 020CC2A4 ba28c0e1
    ldr      r0, [r1]                 @ 020CC2A8 000091e5
    add      r0, r0, #0x300           @ 020CC2AC 030c80e2
    strh     r2, [r0, #0x8c]          @ 020CC2B0 bc28c0e1
    ldr      r0, [r1]                 @ 020CC2B4 000091e5
    add      r0, r0, #0x300           @ 020CC2B8 030c80e2
    strh     r2, [r0, #0x8e]          @ 020CC2BC be28c0e1
    bx       lr                       @ 020CC2C0 1eff2fe1
    .word    0x0223AFF0          @ 020CC2C4

@ ======================================================================
@ sub_020CC2C8  [arm]  addr=0x020CC2C8 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_02089218
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC2C8:
    .arm
    push     {r4, lr}                 @ 020CC2C8 10402de9
    ldr      r4, [pc, #0x38]          @ 020CC2CC 38409fe5
    ldr      r1, [r4]                 @ 020CC2D0 001094e5
    add      r0, r1, #0x300           @ 020CC2D4 030c81e2
    ldrsh    r0, [r0, #0x8a]          @ 020CC2D8 fa08d0e1
    cmp      r0, #0                   @ 020CC2DC 000050e3
    popeq    {r4, pc}                 @ 020CC2E0 1080bd08
    add      r0, r1, #0x338           @ 020CC2E4 ce0f81e2
    bl       sub_020892D0             @ 020CC2E8 f8f3feeb
    ldr      r0, [r4]                 @ 020CC2EC 000094e5
    add      r0, r0, #0x338           @ 020CC2F0 ce0f80e2
    bl       sub_02089218             @ 020CC2F4 c7f3feeb
    ldr      r0, [r4]                 @ 020CC2F8 000094e5
    mov      r1, #0                   @ 020CC2FC 0010a0e3
    add      r0, r0, #0x300           @ 020CC300 030c80e2
    strh     r1, [r0, #0x8a]          @ 020CC304 ba18c0e1
    pop      {r4, pc}                 @ 020CC308 1080bde8
    .word    0x0223AFF0          @ 020CC30C

@ ======================================================================
@ sub_020CC310  [arm]  addr=0x020CC310 size=0x158  category=unknown
@   - Contains a loop
@   - Calls: thunk_02088128, sub_02087A48, sub_020881FC, thunk_02088E5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC310:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CC310 f84f2de9
    sub      sp, sp, #0x70            @ 020CC314 70d04de2
    ldr      r4, [pc, #0x4c4]         @ 020CC318 c4449fe5
    ldr      r5, [pc, #0x4c4]         @ 020CC31C c4549fe5 | ptr 0x02140BF4
    add      r3, sp, #0x18            @ 020CC320 18308de2
    mov      r8, #1                   @ 020CC324 0180a0e3
    mov      r7, #0                   @ 020CC328 0070a0e3
    mov      r2, #0xa                 @ 020CC32C 0a20a0e3
loc_020CC330:
    ldrh     r0, [r5, #2]             @ 020CC330 b200d5e1
    ldrh     r1, [r5], #4             @ 020CC334 b410d5e0
    subs     r2, r2, #1               @ 020CC338 012052e2
    strh     r0, [r3, #2]             @ 020CC33C b200c3e1
    strh     r1, [r3], #4             @ 020CC340 b410c3e0
    bne      loc_020CC330             @ 020CC344 f9ffff1a
    ldr      r0, [r4]                 @ 020CC348 000094e5
    mov      r6, #0                   @ 020CC34C 0060a0e3
    add      r0, r0, #0x300           @ 020CC350 030c80e2
    ldrsh    r1, [r0, #0x88]          @ 020CC354 f818d0e1
    mov      sb, r6                   @ 020CC358 0690a0e1
    mov      fp, r6                   @ 020CC35C 06b0a0e1
    cmp      r1, #0x64                @ 020CC360 640051e3
    beq      loc_020CC380             @ 020CC364 0500000a
    cmp      r1, #0xc8                @ 020CC368 c80051e3
    beq      loc_020CC4F8             @ 020CC36C 6100000a
    cmp      r1, #0xc9                @ 020CC370 c90051e3
    beq      loc_020CC738             @ 020CC374 ef00000a
    add      sp, sp, #0x70            @ 020CC378 70d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CC37C f88fbde8
loc_020CC380:
    mov      sb, #0x3d                @ 020CC380 3d90a0e3
    mov      r0, sb                   @ 020CC384 0900a0e1
    bl       thunk_02088128           @ 020CC388 66effeeb
    mov      r3, #0x1f                @ 020CC38C 1f30a0e3
    mov      r2, #0x1a                @ 020CC390 1a20a0e3
    mov      r1, #0xa                 @ 020CC394 0a10a0e3
    mov      r5, #2                   @ 020CC398 0250a0e3
    mov      r0, #6                   @ 020CC39C 0600a0e3
    strh     r3, [sp, #0x12]          @ 020CC3A0 b231cde1
    strh     r2, [sp, #0x14]          @ 020CC3A4 b421cde1
    strh     r1, [sp, #0x16]          @ 020CC3A8 b611cde1
    strh     r0, [sp, #0xe]           @ 020CC3AC be00cde1
    strh     r6, [sp, #0x10]          @ 020CC3B0 b061cde1
    strh     r5, [sp, #0xc]           @ 020CC3B4 bc50cde1
    add      r0, sp, #0x10            @ 020CC3B8 10008de2
    str      r5, [sp]                 @ 020CC3BC 00508de5
    str      r0, [sp, #4]             @ 020CC3C0 04008de5
    add      r3, sp, #0xc             @ 020CC3C4 0c308de2
    str      r3, [sp, #8]             @ 020CC3C8 08308de5
    mov      r0, r6                   @ 020CC3CC 0600a0e1
    mov      r1, r8                   @ 020CC3D0 0810a0e1
    mov      r2, sb                   @ 020CC3D4 0920a0e1
    mov      r3, r6                   @ 020CC3D8 0630a0e1
    bl       sub_02087A48             @ 020CC3DC 99edfeeb
    mov      r0, sb                   @ 020CC3E0 0900a0e1
    bl       sub_020881FC             @ 020CC3E4 84effeeb
    ldr      fp, [r4]                 @ 020CC3E8 00b094e5
    add      r0, fp, #0x300           @ 020CC3EC 030c8be2
    ldrsh    r0, [r0, #0x8a]          @ 020CC3F0 fa08d0e1
    cmp      r0, #0                   @ 020CC3F4 000050e3
    bne      loc_020CC458             @ 020CC3F8 1600001a
    mov      sl, #3                   @ 020CC3FC 03a0a0e3
    mov      sb, #0x18                @ 020CC400 1890a0e3
    mov      r3, #8                   @ 020CC404 0830a0e3
    mov      r2, #7                   @ 020CC408 0720a0e3
    add      r1, sp, #0x40            @ 020CC40C 40108de2
    add      r0, fp, #0x338           @ 020CC410 ce0f8be2
    str      r6, [sp, #0x40]          @ 020CC414 40608de5
    str      r6, [sp, #0x44]          @ 020CC418 44608de5
    str      r6, [sp, #0x48]          @ 020CC41C 48608de5
    str      r8, [sp, #0x4c]          @ 020CC420 4c808de5
    str      r8, [sp, #0x50]          @ 020CC424 50808de5
    str      sl, [sp, #0x54]          @ 020CC428 54a08de5
    str      r8, [sp, #0x5c]          @ 020CC42C 5c808de5
    str      r6, [sp, #0x58]          @ 020CC430 58608de5
    strh     sb, [sp, #0x60]          @ 020CC434 b096cde1
    strh     r3, [sp, #0x62]          @ 020CC438 b236cde1
    strh     sl, [sp, #0x64]          @ 020CC43C b4a6cde1
    strh     r2, [sp, #0x66]          @ 020CC440 b626cde1
    strh     r5, [sp, #0x68]          @ 020CC444 b856cde1
    bl       thunk_02088E5C           @ 020CC448 83f2feeb
    ldr      r0, [r4]                 @ 020CC44C 000094e5
    add      r0, r0, #0x300           @ 020CC450 030c80e2
    strh     r8, [r0, #0x8a]          @ 020CC454 ba88c0e1
loc_020CC458:
    ldr      r4, [pc, #0x384]         @ 020CC458 84439fe5
    mov      r8, #0                   @ 020CC45C 0080a0e3
    mvn      r5, #0                   @ 020CC460 0050e0e3
    mov      sl, #0x32                @ 020CC464 32a0a0e3

@ ======================================================================
@ sub_020CC468  [arm]  addr=0x020CC468 size=0x1FC  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: msg_copy_string_pack1_page5_slot0, sub_0208927C, sub_020892A4, sub_020CC468, sub_020CA4BC, thunk_0207A3E0, sub_0208C1D4, thunk_0207A3C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC468:
    .arm
    ldr      r0, [r4]                 @ 020CC468 000094e5
    smulbb   sb, r8, sl               @ 020CC46C 880a69e1
    add      r1, r0, #0x398           @ 020CC470 e61f80e2
    add      r0, r8, #6               @ 020CC474 060088e2
    add      r1, r1, sb               @ 020CC478 091081e0
    bl       msg_copy_string_pack1_page5_slot0 @ 020CC47C 0cffffeb
    ldr      r6, [r4]                 @ 020CC480 006094e5
    mov      r1, r7                   @ 020CC484 0710a0e1
    add      r0, r6, #0x398           @ 020CC488 e60f86e2
    mov      r3, r7                   @ 020CC48C 0730a0e1
    add      r2, r0, sb               @ 020CC490 092080e0
    str      r5, [sp]                 @ 020CC494 00508de5
    add      r0, r6, #0x338           @ 020CC498 ce0f86e2
    str      r2, [sp, #4]             @ 020CC49C 04208de5
    lsl      r2, r8, #4               @ 020CC4A0 0822a0e1
    bl       sub_0208927C             @ 020CC4A4 74f3feeb
    add      r0, r6, #0x338           @ 020CC4A8 ce0f86e2
    bl       sub_020892A4             @ 020CC4AC 7cf3feeb
    add      r0, r8, #1               @ 020CC4B0 010088e2
    lsl      r0, r0, #0x10            @ 020CC4B4 0008a0e1
    asr      r8, r0, #0x10            @ 020CC4B8 4088a0e1
    cmp      r8, #4                   @ 020CC4BC 040058e3
    blt      sub_020CC468             @ 020CC4C0 e8ffffba
    ldr      r1, [pc, #0x318]         @ 020CC4C4 18139fe5
    mov      r2, #0xc8                @ 020CC4C8 c820a0e3
    ldr      r0, [r1]                 @ 020CC4CC 000091e5
    add      sp, sp, #0x70            @ 020CC4D0 70d08de2
    add      r0, r0, #0x300           @ 020CC4D4 030c80e2
    strh     r2, [r0, #0x88]          @ 020CC4D8 b828c0e1
    ldr      r0, [r1]                 @ 020CC4DC 000091e5
    add      r0, r0, #0x300           @ 020CC4E0 030c80e2
    strh     r7, [r0, #0x8c]          @ 020CC4E4 bc78c0e1
    ldr      r0, [r1]                 @ 020CC4E8 000091e5
    add      r0, r0, #0x300           @ 020CC4EC 030c80e2
    strh     r7, [r0, #0x96]          @ 020CC4F0 b679c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CC4F4 f88fbde8
loc_020CC4F8:
    strh     r6, [r0, #0x90]          @ 020CC4F8 b069c0e1
    ldr      r0, [r4]                 @ 020CC4FC 000094e5
    add      sl, sp, #0x18            @ 020CC500 18a08de2
    add      r0, r0, #0x300           @ 020CC504 030c80e2
    strh     r6, [r0, #0x92]          @ 020CC508 b269c0e1
    ldr      r1, [r4]                 @ 020CC50C 001094e5
    mov      r0, sl                   @ 020CC510 0a00a0e1
    add      r2, r1, #0x300           @ 020CC514 032c81e2
    mov      r1, #2                   @ 020CC518 0210a0e3
    strh     r6, [r2, #0x94]          @ 020CC51C b469c2e1
    bl       sub_020CA4BC             @ 020CC520 e5f7ffeb
    mov      r5, r0                   @ 020CC524 0050a0e1
    mov      r0, sl                   @ 020CC528 0a00a0e1
    mov      r1, #3                   @ 020CC52C 0310a0e3
    bl       sub_020CA4BC             @ 020CC530 e1f7ffeb
    ldr      r1, [r4]                 @ 020CC534 001094e5
    add      r2, r1, #0x300           @ 020CC538 032c81e2
    ldrsh    r2, [r2, #0x8e]          @ 020CC53C fe28d2e1
    cmp      r0, r2                   @ 020CC540 020050e1
    addeq    r0, r6, #1               @ 020CC544 01008602
    lsleq    r0, r0, #0x10            @ 020CC548 0008a001
    asreq    r6, r0, #0x10            @ 020CC54C 4068a001
    moveq    fp, r6                   @ 020CC550 06b0a001
    cmn      r5, #1                   @ 020CC554 010075e3
    cmpne    r2, r5                   @ 020CC558 05005211
    addne    r0, r1, #0x300           @ 020CC55C 030c8112
    addne    r2, r6, #1               @ 020CC560 01208612
    lslne    r1, r2, #0x10            @ 020CC564 0218a011
    asrne    r6, r1, #0x10            @ 020CC568 4168a011
    strhne   r5, [r0, #0x8e]          @ 020CC56C be58c011
    cmp      r6, #0                   @ 020CC570 000056e3
    ldreq    r0, [r4]                 @ 020CC574 00009405
    addeq    r0, r0, #0x300           @ 020CC578 030c8002
    ldrsheq  r0, [r0, #0x8c]          @ 020CC57C fc08d001
    cmpeq    r0, #0                   @ 020CC580 00005003
    bne      loc_020CC610             @ 020CC584 2100001a
    bl       thunk_0207A3E0           @ 020CC588 94b7feeb
    tst      r0, #0x40                @ 020CC58C 400010e3
    beq      loc_020CC5BC             @ 020CC590 0900000a
    ldr      r0, [r4]                 @ 020CC594 000094e5
    add      r1, r0, #0x300           @ 020CC598 031c80e2
    ldrsh    r0, [r1, #0x8e]          @ 020CC59C fe08d1e1
    cmp      r0, #0                   @ 020CC5A0 000050e3
    beq      loc_020CC610             @ 020CC5A4 1900000a
    sub      r2, r0, #1               @ 020CC5A8 012040e2
loc_020CC5AC:
    mov      r0, #0                   @ 020CC5AC 0000a0e3
    strh     r2, [r1, #0x8e]          @ 020CC5B0 be28c1e1
    bl       sub_0208C1D4             @ 020CC5B4 06fffeeb
    b        loc_020CC610             @ 020CC5B8 140000ea
loc_020CC5BC:
    bl       thunk_0207A3E0           @ 020CC5BC 87b7feeb
    tst      r0, #0x80                @ 020CC5C0 800010e3
    beq      loc_020CC5E4             @ 020CC5C4 0600000a
    ldr      r0, [r4]                 @ 020CC5C8 000094e5
    add      r1, r0, #0x300           @ 020CC5CC 031c80e2
    ldrsh    r0, [r1, #0x8e]          @ 020CC5D0 fe08d1e1
    cmp      r0, #3                   @ 020CC5D4 030050e3
    bge      loc_020CC610             @ 020CC5D8 0c0000aa
    add      r2, r0, #1               @ 020CC5DC 012080e2
    b        loc_020CC5AC             @ 020CC5E0 f1ffffea
loc_020CC5E4:
    bl       thunk_0207A3C0           @ 020CC5E4 75b7feeb
    tst      r0, #1                   @ 020CC5E8 010010e3
    addne    r0, fp, #1               @ 020CC5EC 01008b12
    lslne    r0, r0, #0x10            @ 020CC5F0 0008a011
    asrne    fp, r0, #0x10            @ 020CC5F4 40b8a011
    bne      loc_020CC610             @ 020CC5F8 0400001a
    bl       thunk_0207A3C0           @ 020CC5FC 6fb7feeb
    tst      r0, #2                   @ 020CC600 020010e3
    addne    r0, sb, #1               @ 020CC604 01008912
    lslne    r0, r0, #0x10            @ 020CC608 0008a011
    asrne    sb, r0, #0x10            @ 020CC60C 4098a011
loc_020CC610:
    ldr      r0, [r4]                 @ 020CC610 000094e5
    ldr      r5, [pc, #0x1d0]         @ 020CC614 d0519fe5
    add      r0, r0, #0x300           @ 020CC618 030c80e2
    ldrsh    r1, [r0, #0x96]          @ 020CC61C f619d0e1
    mov      sl, #0                   @ 020CC620 00a0a0e3
    add      r1, r1, #1               @ 020CC624 011081e2
    strh     r1, [r0, #0x96]          @ 020CC628 b619c0e1
    ldr      r0, [r4]                 @ 020CC62C 000094e5
    add      r0, r0, #0x300           @ 020CC630 030c80e2
    ldrsh    r0, [r0, #0x96]          @ 020CC634 f609d0e1
    asr      r0, r0, #1               @ 020CC638 c000a0e1
    and      r1, r0, #0xf             @ 020CC63C 0f1000e2
    tst      r0, #0x10                @ 020CC640 100010e3
    rsbne    r0, r1, #0xf             @ 020CC644 0f006112
    lslne    r0, r0, #0x10            @ 020CC648 0008a011
    asrne    r1, r0, #0x10            @ 020CC64C 4018a011
    add      r0, r1, #0xf             @ 020CC650 0f0081e2
    orr      r0, r0, r0, lsl #5       @ 020CC654 800280e1
    orr      r0, r0, #0x7c00          @ 020CC658 1f0b80e3
    lsl      r0, r0, #0x10            @ 020CC65C 0008a0e1
    lsr      r6, r0, #0x10            @ 020CC660 2068a0e1

@ ======================================================================
@ sub_020CC664  [arm]  addr=0x020CC664 size=0x110  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207EF80, sub_020CC664, sub_0208C1D4, sub_020CC774
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC664:
    .arm
    ldr      r0, [r4]                 @ 020CC664 000094e5
    mov      r2, r8                   @ 020CC668 0820a0e1
    add      r0, r0, #0x300           @ 020CC66C 030c80e2
    ldrsh    r0, [r0, #0x8e]          @ 020CC670 fe08d0e1
    cmp      sl, r0                   @ 020CC674 00005ae1
    mov      r0, r7                   @ 020CC678 0700a0e1
    bne      loc_020CC688             @ 020CC67C 0100001a
    mov      r3, r6                   @ 020CC680 0630a0e1
    b        loc_020CC68C             @ 020CC684 000000ea
loc_020CC688:
    mov      r3, r5                   @ 020CC688 0530a0e1
loc_020CC68C:
    add      r1, sl, #0x31            @ 020CC68C 31108ae2
    bl       sub_0207EF80             @ 020CC690 3acafeeb
    add      r0, sl, #1               @ 020CC694 01008ae2
    lsl      r0, r0, #0x10            @ 020CC698 0008a0e1
    asr      sl, r0, #0x10            @ 020CC69C 40a8a0e1
    cmp      sl, #4                   @ 020CC6A0 04005ae3
    blt      sub_020CC664             @ 020CC6A4 eeffffba
    cmp      sb, #0                   @ 020CC6A8 000059e3
    ldr      r4, [pc, #0x130]         @ 020CC6AC 30419fe5
    beq      loc_020CC6F8             @ 020CC6B0 1000000a
    ldr      r0, [r4]                 @ 020CC6B4 000094e5
    mvn      r1, #0                   @ 020CC6B8 0010e0e3
    add      r0, r0, #0x300           @ 020CC6BC 030c80e2
    strh     r1, [r0, #0x92]          @ 020CC6C0 b219c0e1
    ldr      r0, [r4]                 @ 020CC6C4 000094e5
    mov      r1, #3                   @ 020CC6C8 0310a0e3
    add      r0, r0, #0x300           @ 020CC6CC 030c80e2
    strh     r1, [r0, #0x8e]          @ 020CC6D0 be18c0e1
    mov      r0, #2                   @ 020CC6D4 0200a0e3
    bl       sub_0208C1D4             @ 020CC6D8 bdfefeeb
    ldr      r0, [r4]                 @ 020CC6DC 000094e5
    add      sp, sp, #0x70            @ 020CC6E0 70d08de2
    add      r0, r0, #0x300           @ 020CC6E4 030c80e2
    ldrsh    r1, [r0, #0x88]          @ 020CC6E8 f818d0e1
    add      r1, r1, #1               @ 020CC6EC 011081e2
    strh     r1, [r0, #0x88]          @ 020CC6F0 b818c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CC6F4 f88fbde8
loc_020CC6F8:
    cmp      fp, #0                   @ 020CC6F8 00005be3
    addeq    sp, sp, #0x70            @ 020CC6FC 70d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CC700 f88fbd08
    ldr      r0, [r4]                 @ 020CC704 000094e5
    mvn      r1, #1                   @ 020CC708 0110e0e3
    add      r0, r0, #0x300           @ 020CC70C 030c80e2
    strh     r1, [r0, #0x92]          @ 020CC710 b219c0e1
    ldr      r1, [r4]                 @ 020CC714 001094e5
    mov      r0, #1                   @ 020CC718 0100a0e3
    add      r1, r1, #0x300           @ 020CC71C 031c81e2
    ldrsh    r2, [r1, #0x88]          @ 020CC720 f828d1e1
    add      r2, r2, #1               @ 020CC724 012082e2
    strh     r2, [r1, #0x88]          @ 020CC728 b828c1e1
    bl       sub_0208C1D4             @ 020CC72C a8fefeeb
    add      sp, sp, #0x70            @ 020CC730 70d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CC734 f88fbde8
loc_020CC738:
    ldrsh    r1, [r0, #0x94]          @ 020CC738 f419d0e1
    add      r1, r1, #1               @ 020CC73C 011081e2
    strh     r1, [r0, #0x94]          @ 020CC740 b419c0e1
    ldr      r0, [r4]                 @ 020CC744 000094e5
    add      r0, r0, #0x300           @ 020CC748 030c80e2
    ldrsh    r1, [r0, #0x94]          @ 020CC74C f419d0e1
    cmp      r1, #0x10                @ 020CC750 100051e3
    ble      sub_020CC774             @ 020CC754 060000da
    ldrsh    r1, [r0, #0x92]          @ 020CC758 f219d0e1
    strh     r1, [r0, #0x90]          @ 020CC75C b019c0e1
    ldr      r0, [r4]                 @ 020CC760 000094e5
    add      r0, r0, #0x300           @ 020CC764 030c80e2
    ldrsh    r1, [r0, #0x88]          @ 020CC768 f818d0e1
    add      r1, r1, #1               @ 020CC76C 011081e2
    strh     r1, [r0, #0x88]          @ 020CC770 b818c0e1

@ ======================================================================
@ sub_020CC774  [arm]  addr=0x020CC774 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC774:
    .arm
    ldr      r5, [pc, #0x70]          @ 020CC774 70509fe5
    ldr      r6, [pc, #0x70]          @ 020CC778 70609fe5
    mov      sb, #0                   @ 020CC77C 0090a0e3

@ ======================================================================
@ sub_020CC780  [arm]  addr=0x020CC780 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207EF80, sub_020CC780
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC780:
    .arm
    ldr      r0, [r4]                 @ 020CC780 000094e5
    add      r0, r0, #0x300           @ 020CC784 030c80e2
    ldrsh    r1, [r0, #0x8e]          @ 020CC788 fe18d0e1
    cmp      sb, r1                   @ 020CC78C 010059e1
    bne      loc_020CC7B4             @ 020CC790 0700001a
    ldrsh    r0, [r0, #0x94]          @ 020CC794 f409d0e1
    asr      r0, r0, #2               @ 020CC798 4001a0e1
    tst      r0, #1                   @ 020CC79C 010010e3
    beq      loc_020CC7B4             @ 020CC7A0 0300000a
    mov      r0, r7                   @ 020CC7A4 0700a0e1
    mov      r2, r8                   @ 020CC7A8 0820a0e1
    mov      r3, r6                   @ 020CC7AC 0630a0e1
    b        loc_020CC7C0             @ 020CC7B0 020000ea
loc_020CC7B4:
    mov      r0, r7                   @ 020CC7B4 0700a0e1
    mov      r2, r8                   @ 020CC7B8 0820a0e1
    mov      r3, r5                   @ 020CC7BC 0530a0e1
loc_020CC7C0:
    add      r1, sb, #0x31            @ 020CC7C0 311089e2
    bl       sub_0207EF80             @ 020CC7C4 edc9feeb
    add      r0, sb, #1               @ 020CC7C8 010089e2
    lsl      r0, r0, #0x10            @ 020CC7CC 0008a0e1
    asr      sb, r0, #0x10            @ 020CC7D0 4098a0e1
    cmp      sb, #4                   @ 020CC7D4 040059e3
    blt      sub_020CC780             @ 020CC7D8 e8ffffba
    add      sp, sp, #0x70            @ 020CC7DC 70d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CC7E0 f88fbde8
    .word    0x0223AFF0          @ 020CC7E4
    .word    0x02140BF4          @ 020CC7E8
    .word    0x00006920          @ 020CC7EC
    .word    0x00007FFF          @ 020CC7F0

@ ======================================================================
@ sub_020CC7F4  [arm]  addr=0x020CC7F4 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC7F4:
    .arm
    push     {r3, lr}                 @ 020CC7F4 08402de9
    ldr      r3, [pc, #0x58]          @ 020CC7F8 58309fe5
    mov      ip, #0                   @ 020CC7FC 00c0a0e3
    ldr      r0, [r3]                 @ 020CC800 000093e5
    add      r0, r0, #0x300           @ 020CC804 030c80e2
    strh     ip, [r0, #0x28]          @ 020CC808 b8c2c0e1
    ldr      r0, [r3]                 @ 020CC80C 000093e5
    add      r0, r0, #0x300           @ 020CC810 030c80e2
    strh     ip, [r0, #0x2a]          @ 020CC814 bac2c0e1
    mov      r0, ip                   @ 020CC818 0c00a0e1

@ ======================================================================
@ sub_020CC81C  [arm]  addr=0x020CC81C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CC81C, sub_020CA784
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC81C:
    .arm
    ldr      r2, [r3]                 @ 020CC81C 002093e5
    add      r1, ip, #1               @ 020CC820 01108ce2
    add      ip, r2, ip, lsl #1       @ 020CC824 8cc082e0
    lsl      r2, r1, #0x10            @ 020CC828 0128a0e1
    add      r1, ip, #0x300           @ 020CC82C 031c8ce2
    asr      ip, r2, #0x10            @ 020CC830 42c8a0e1
    strh     r0, [r1, #0x18]          @ 020CC834 b801c1e1
    cmp      ip, #8                   @ 020CC838 08005ce3
    blt      sub_020CC81C             @ 020CC83C f6ffffba
    ldr      r2, [pc, #0x10]          @ 020CC840 10209fe5
    mov      r1, #0xa                 @ 020CC844 0a10a0e3
    ldr      r2, [r2]                 @ 020CC848 002092e5
    add      r2, r2, #0x6c            @ 020CC84C 6c2082e2
    bl       sub_020CA784             @ 020CC850 cbf7ffeb
    pop      {r3, pc}                 @ 020CC854 0880bde8
    .word    0x0223AFF0          @ 020CC858

@ ======================================================================
@ thunk_020CC85C  [arm]  addr=0x020CC85C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CC85C:
    .arm
    ldr      ip, [pc]                 @ 020CC85C 00c09fe5 | func pointer
    bx       ip                       @ 020CC860 1cff2fe1
    .word    0x020CC868          @ 020CC864 | func pointer -> sub_020CC868

@ ======================================================================
@ sub_020CC868  [arm]  addr=0x020CC868 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA888
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CC868:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020CC868 f0412de9
    ldr      r4, [pc, #0x8c]          @ 020CC86C 8c409fe5
    mov      r7, #0                   @ 020CC870 0070a0e3
    ldr      r1, [r4]                 @ 020CC874 001094e5
    mov      r0, r7                   @ 020CC878 0700a0e1
    add      r2, r1, #0x6c            @ 020CC87C 6c2081e2
    mov      r1, #0xa                 @ 020CC880 0a10a0e3
    bl       sub_020CA888             @ 020CC884 fff7ffeb
    mov      r5, r7                   @ 020CC888 0750a0e1
    mov      r8, #0x50                @ 020CC88C 5080a0e3

@ ======================================================================
@ sub_020CC890  [arm]  addr=0x020CC890 size=0x74  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020892D0, sub_02089218, sub_020CC890
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC890:
    .arm
    ldr      r1, [r4]                 @ 020CC890 001094e5
    add      r0, r1, r7, lsl #1       @ 020CC894 870081e0
    add      r0, r0, #0x300           @ 020CC898 030c80e2
    ldrsh    r0, [r0, #0x18]          @ 020CC89C f801d0e1
    cmp      r0, #0                   @ 020CC8A0 000050e3
    beq      loc_020CC8C8             @ 020CC8A4 0700000a
    mul      r6, r7, r8               @ 020CC8A8 970806e0
    add      r0, r1, #0x98            @ 020CC8AC 980081e2
    add      r0, r0, r6               @ 020CC8B0 060080e0
    bl       sub_020892D0             @ 020CC8B4 85f2feeb
    ldr      r0, [r4]                 @ 020CC8B8 000094e5
    add      r0, r0, #0x98            @ 020CC8BC 980080e2
    add      r0, r0, r6               @ 020CC8C0 060080e0
    bl       sub_02089218             @ 020CC8C4 53f2feeb
loc_020CC8C8:
    ldr      r1, [r4]                 @ 020CC8C8 001094e5
    add      r0, r7, #1               @ 020CC8CC 010087e2
    add      r2, r1, r7, lsl #1       @ 020CC8D0 872081e0
    lsl      r1, r0, #0x10            @ 020CC8D4 0018a0e1
    add      r0, r2, #0x300           @ 020CC8D8 030c82e2
    asr      r7, r1, #0x10            @ 020CC8DC 4178a0e1
    strh     r5, [r0, #0x18]          @ 020CC8E0 b851c0e1
    cmp      r7, #8                   @ 020CC8E4 080057e3
    blt      sub_020CC890             @ 020CC8E8 e8ffffba
    ldr      r0, [pc, #0xc]           @ 020CC8EC 0c009fe5
    ldr      r0, [r0]                 @ 020CC8F0 000090e5
    add      r0, r0, #0x300           @ 020CC8F4 030c80e2
    strh     r5, [r0, #0x28]          @ 020CC8F8 b852c0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020CC8FC f081bde8
    .word    0x0223AFF0          @ 020CC900

@ ======================================================================
@ sub_020CC904  [arm]  addr=0x020CC904 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC904:
    .arm
    ldr      r0, [pc, #0x18]          @ 020CC904 18009fe5
    ldr      r0, [r0]                 @ 020CC908 000090e5
    add      r0, r0, #0x300           @ 020CC90C 030c80e2
    ldrsh    r1, [r0, #0x28]          @ 020CC910 f812d0e1
    cmp      r1, #0                   @ 020CC914 000051e3
    moveq    r1, #0x64                @ 020CC918 6410a003
    strheq   r1, [r0, #0x28]          @ 020CC91C b812c001
    bx       lr                       @ 020CC920 1eff2fe1
    .word    0x0223AFF0          @ 020CC924

@ ======================================================================
@ sub_020CC928  [arm]  addr=0x020CC928 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC928:
    .arm
    ldr      r0, [pc, #0xc]           @ 020CC928 0c009fe5
    ldr      r0, [r0]                 @ 020CC92C 000090e5
    add      r0, r0, #0x300           @ 020CC930 030c80e2
    ldrsh    r0, [r0, #0x32]          @ 020CC934 f203d0e1
    bx       lr                       @ 020CC938 1eff2fe1
    .word    0x0223AFF0          @ 020CC93C

@ ======================================================================
@ sub_020CC940  [arm]  addr=0x020CC940 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC940:
    .arm
    ldr      r0, [pc, #0x1c]          @ 020CC940 1c009fe5
    ldr      r0, [r0]                 @ 020CC944 000090e5
    add      r0, r0, #0x300           @ 020CC948 030c80e2
    ldrsh    r1, [r0, #0x2c]          @ 020CC94C fc12d0e1
    ldrsh    r0, [r0, #0x2e]          @ 020CC950 fe02d0e1
    add      r0, r1, r0               @ 020CC954 000081e0
    lsl      r0, r0, #0x10            @ 020CC958 0008a0e1
    asr      r0, r0, #0x10            @ 020CC95C 4008a0e1
    bx       lr                       @ 020CC960 1eff2fe1
    .word    0x0223AFF0          @ 020CC964

@ ======================================================================
@ sub_020CC968  [arm]  addr=0x020CC968 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC968:
    .arm
    ldr      r1, [pc, #0xc]           @ 020CC968 0c109fe5
    ldr      r1, [r1]                 @ 020CC96C 001091e5
    add      r1, r1, #0x300           @ 020CC970 031c81e2
    strh     r0, [r1, #0x34]          @ 020CC974 b403c1e1
    bx       lr                       @ 020CC978 1eff2fe1
    .word    0x0223AFF0          @ 020CC97C
    .word    0xE59F0010          @ 020CC980
    .word    0xE3A01001          @ 020CC984
    .word    0xE5900000          @ 020CC988
    .word    0xE2800C03          @ 020CC98C
    .word    0xE1C012BA          @ 020CC990
    .word    0xE12FFF1E          @ 020CC994
    .word    0x0223AFF0          @ 020CC998

@ ======================================================================
@ sub_020CC99C  [arm]  addr=0x020CC99C size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CC99C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CC99C f84f2de9
    sub      sp, sp, #0x48            @ 020CC9A0 48d04de2
    ldr      r4, [pc, #0x4c8]         @ 020CC9A4 c8449fe5
    mov      sb, #0                   @ 020CC9A8 0090a0e3
    ldr      r0, [r4]                 @ 020CC9AC 000094e5
    mov      fp, #0x50                @ 020CC9B0 50b0a0e3
    add      r0, r0, #0x300           @ 020CC9B4 030c80e2
    ldrsh    r7, [r0, #0x30]          @ 020CC9B8 f073d0e1
    mov      r8, #2                   @ 020CC9BC 0280a0e3
    mov      r5, #0                   @ 020CC9C0 0050a0e3
    cmp      r7, #4                   @ 020CC9C4 040057e3
    movgt    r7, #4                   @ 020CC9C8 0470a0c3
    mov      sl, sb                   @ 020CC9CC 09a0a0e1

@ ======================================================================
@ sub_020CC9D0  [arm]  addr=0x020CC9D0 size=0x120  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020892D0, sub_02089218, sub_020CC9D0, thunk_02088128, sub_020CCAF0, sub_020CBF94, sub_020D6324, sub_020D6118 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CC9D0:
    .arm
    ldr      r1, [r4]                 @ 020CC9D0 001094e5
    add      r0, r1, sb, lsl #1       @ 020CC9D4 890081e0
    add      r0, r0, #0x300           @ 020CC9D8 030c80e2
    ldrsh    r0, [r0, #0x18]          @ 020CC9DC f801d0e1
    cmp      r0, #0                   @ 020CC9E0 000050e3
    beq      loc_020CCA08             @ 020CC9E4 0700000a
    mul      r6, sb, fp               @ 020CC9E8 990b06e0
    add      r0, r1, #0x98            @ 020CC9EC 980081e2
    add      r0, r0, r6               @ 020CC9F0 060080e0
    bl       sub_020892D0             @ 020CC9F4 35f2feeb
    ldr      r0, [r4]                 @ 020CC9F8 000094e5
    add      r0, r0, #0x98            @ 020CC9FC 980080e2
    add      r0, r0, r6               @ 020CCA00 060080e0
    bl       sub_02089218             @ 020CCA04 03f2feeb
loc_020CCA08:
    ldr      r1, [r4]                 @ 020CCA08 001094e5
    add      r0, sb, #1               @ 020CCA0C 010089e2
    add      r2, r1, sb, lsl #1       @ 020CCA10 892081e0
    lsl      r1, r0, #0x10            @ 020CCA14 0018a0e1
    add      r0, r2, #0x300           @ 020CCA18 030c82e2
    asr      sb, r1, #0x10            @ 020CCA1C 4198a0e1
    strh     sl, [r0, #0x18]          @ 020CCA20 b8a1c0e1
    cmp      sb, #8                   @ 020CCA24 080059e3
    blt      sub_020CC9D0             @ 020CCA28 e8ffffba
    mov      r0, #0x3d                @ 020CCA2C 3d00a0e3
    bl       thunk_02088128           @ 020CCA30 bcedfeeb
    cmp      r7, #0                   @ 020CCA34 000057e3
    ble      sub_020CCAF0             @ 020CCA38 2c0000da
    add      r6, sp, #0x10            @ 020CCA3C 10608de2
    add      fp, sp, #0xc             @ 020CCA40 0cb08de2
loc_020CCA44:
    ldr      r0, [r4]                 @ 020CCA44 000094e5
    add      r0, r0, #0x300           @ 020CCA48 030c80e2
    ldrsh    r0, [r0, #0x2e]          @ 020CCA4C fe02d0e1
    add      r0, r0, sl               @ 020CCA50 0a0080e0
    lsl      r0, r0, #0x10            @ 020CCA54 0008a0e1
    asr      r0, r0, #0x10            @ 020CCA58 4008a0e1
    bl       sub_020CBF94             @ 020CCA5C 4cfdffeb
    movs     sb, r0                   @ 020CCA60 0090b0e1
    bmi      loc_020CCADC             @ 020CCA64 1c00004a
    strh     r8, [sp, #0xc]           @ 020CCA68 bc80cde1
    add      r1, sl, sl, lsl #2       @ 020CCA6C 0a118ae0
    add      r1, r1, #1               @ 020CCA70 011081e2
    strh     r1, [sp, #0xe]           @ 020CCA74 be10cde1
    bl       sub_020D6324             @ 020CCA78 292600eb
    cmp      r0, #1                   @ 020CCA7C 010050e3
    beq      loc_020CCA94             @ 020CCA80 0300000a
    mov      r0, sb                   @ 020CCA84 0900a0e1
    bl       sub_020D6118             @ 020CCA88 a22500eb
    cmp      r0, #0                   @ 020CCA8C 000050e3
    beq      loc_020CCAA4             @ 020CCA90 0300000a
loc_020CCA94:
    mov      r0, #1                   @ 020CCA94 0100a0e3
    strh     r0, [sp, #0x10]          @ 020CCA98 b001cde1
    mov      r0, #0xb                 @ 020CCA9C 0b00a0e3
    b        loc_020CCAAC             @ 020CCAA0 010000ea
loc_020CCAA4:
    strh     r5, [sp, #0x10]          @ 020CCAA4 b051cde1
    mov      r0, #0x29                @ 020CCAA8 2900a0e3
loc_020CCAAC:
    strh     r0, [sp, #0x12]          @ 020CCAAC b201cde1
    mov      r0, #0x1b                @ 020CCAB0 1b00a0e3
    strh     r0, [sp, #0x14]          @ 020CCAB4 b401cde1
    mov      r0, #4                   @ 020CCAB8 0400a0e3
    strh     r0, [sp, #0x16]          @ 020CCABC b601cde1
    str      r8, [sp]                 @ 020CCAC0 00808de5
    mov      r0, r5                   @ 020CCAC4 0500a0e1
    mov      r1, r8                   @ 020CCAC8 0810a0e1
    mov      r2, #0x3d                @ 020CCACC 3d20a0e3
    mov      r3, r5                   @ 020CCAD0 0530a0e1
    stmib    sp, {r6, fp}             @ 020CCAD4 40088de9
    bl       sub_02087A48             @ 020CCAD8 daebfeeb
loc_020CCADC:
    add      r0, sl, #1               @ 020CCADC 01008ae2
    lsl      r0, r0, #0x10            @ 020CCAE0 0008a0e1
    cmp      r7, r0, asr #16          @ 020CCAE4 400857e1
    asr      sl, r0, #0x10            @ 020CCAE8 40a8a0e1
    bgt      loc_020CCA44             @ 020CCAEC d4ffffca

@ ======================================================================
@ sub_020CCAF0  [arm]  addr=0x020CCAF0 size=0x130  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020881FC, sub_020CCC20, sub_020CBF94, sub_020D6324, sub_020D6118, thunk_02088E5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CCAF0:
    .arm
    mov      r0, #0x3d                @ 020CCAF0 3d00a0e3
    mov      fp, #0                   @ 020CCAF4 00b0a0e3
    mov      r6, #2                   @ 020CCAF8 0260a0e3
    ldr      r4, [pc, #0x370]         @ 020CCAFC 70439fe5
    bl       sub_020881FC             @ 020CCB00 bdedfeeb
    cmp      r7, #0                   @ 020CCB04 000057e3
    mov      sb, #0x80                @ 020CCB08 8090a0e3
    mov      sl, fp                   @ 020CCB0C 0ba0a0e1
    ble      sub_020CCC20             @ 020CCB10 420000da
    mvn      r5, #0                   @ 020CCB14 0050e0e3
loc_020CCB18:
    ldr      r1, [r4]                 @ 020CCB18 001094e5
    add      r0, r1, sl, lsl #1       @ 020CCB1C 8a0081e0
    add      r0, r0, #0x300           @ 020CCB20 030c80e2
    ldrsh    r0, [r0, #0x18]          @ 020CCB24 f801d0e1
    cmp      r0, #0                   @ 020CCB28 000050e3
    bne      loc_020CCC0C             @ 020CCB2C 3600001a
    add      r0, r1, #0x300           @ 020CCB30 030c81e2
    ldrsh    r0, [r0, #0x2e]          @ 020CCB34 fe02d0e1
    add      r0, r0, sl               @ 020CCB38 0a0080e0
    lsl      r0, r0, #0x10            @ 020CCB3C 0008a0e1
    asr      r0, r0, #0x10            @ 020CCB40 4008a0e1
    bl       sub_020CBF94             @ 020CCB44 12fdffeb
    movs     r8, r0                   @ 020CCB48 0080b0e1
    bmi      loc_020CCC0C             @ 020CCB4C 2e00004a
    str      fp, [sp, #0x18]          @ 020CCB50 18b08de5
    str      r6, [sp, #0x1c]          @ 020CCB54 1c608de5
    str      fp, [sp, #0x20]          @ 020CCB58 20b08de5
    str      r5, [sp, #0x24]          @ 020CCB5C 24508de5
    bl       sub_020D6324             @ 020CCB60 ef2500eb
    cmp      r0, #1                   @ 020CCB64 010050e3
    beq      loc_020CCB7C             @ 020CCB68 0300000a
    mov      r0, r8                   @ 020CCB6C 0800a0e1
    bl       sub_020D6118             @ 020CCB70 682500eb
    cmp      r0, #0                   @ 020CCB74 000050e3
    beq      loc_020CCB84             @ 020CCB78 0100000a
loc_020CCB7C:
    mov      r0, #6                   @ 020CCB7C 0600a0e3
    b        loc_020CCB88             @ 020CCB80 000000ea
loc_020CCB84:
    mov      r0, #5                   @ 020CCB84 0500a0e3
loc_020CCB88:
    str      r0, [sp, #0x28]          @ 020CCB88 28008de5
    mov      r0, #7                   @ 020CCB8C 0700a0e3
    str      r0, [sp, #0x2c]          @ 020CCB90 2c008de5
    mov      r0, #0xf                 @ 020CCB94 0f00a0e3
    str      r0, [sp, #0x30]          @ 020CCB98 30008de5
    mov      r0, #0xc                 @ 020CCB9C 0c00a0e3
    strh     r0, [sp, #0x38]          @ 020CCBA0 b803cde1
    mov      r0, #0                   @ 020CCBA4 0000a0e3
    strh     r0, [sp, #0x40]          @ 020CCBA8 b004cde1
    add      r0, sl, sl, lsl #2       @ 020CCBAC 0a018ae0
    add      r0, r0, #1               @ 020CCBB0 010080e2
    strh     r0, [sp, #0x3e]          @ 020CCBB4 be03cde1
    ldr      r0, [r4]                 @ 020CCBB8 000094e5
    strh     r6, [sp, #0x3a]          @ 020CCBBC ba63cde1
    add      r2, r0, #0x98            @ 020CCBC0 982080e2
    mov      r0, #0x50                @ 020CCBC4 5000a0e3
    mla      r0, sl, r0, r2           @ 020CCBC8 9a2020e0
    add      r1, sp, #0x18            @ 020CCBCC 18108de2
    str      sb, [sp, #0x34]          @ 020CCBD0 34908de5
    strh     r6, [sp, #0x3c]          @ 020CCBD4 bc63cde1
    bl       thunk_02088E5C           @ 020CCBD8 9ff0feeb
    ldrsh    r2, [sp, #0x38]          @ 020CCBDC f823dde1
    ldrsh    r0, [sp, #0x3a]          @ 020CCBE0 fa03dde1
    ldr      r1, [r4]                 @ 020CCBE4 001094e5
    smulbb   r0, r2, r0               @ 020CCBE8 820060e1
    lsl      r0, r0, #0x10            @ 020CCBEC 0008a0e1
    add      r0, sb, r0, asr #16      @ 020CCBF0 400889e0
    lsl      r0, r0, #0x10            @ 020CCBF4 0008a0e1
    asr      sb, r0, #0x10            @ 020CCBF8 4098a0e1
    add      r0, r1, sl, lsl #1       @ 020CCBFC 8a0081e0
    add      r1, r0, #0x300           @ 020CCC00 031c80e2
    mov      r0, #1                   @ 020CCC04 0100a0e3
    strh     r0, [r1, #0x18]          @ 020CCC08 b801c1e1
loc_020CCC0C:
    add      r0, sl, #1               @ 020CCC0C 01008ae2
    lsl      r0, r0, #0x10            @ 020CCC10 0008a0e1
    cmp      r7, r0, asr #16          @ 020CCC14 400857e1
    asr      sl, r0, #0x10            @ 020CCC18 40a8a0e1
    bgt      loc_020CCB18             @ 020CCC1C bdffffca

@ ======================================================================
@ sub_020CCC20  [arm]  addr=0x020CCC20 size=0x12C  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020CCD4C, sub_020CBF94, sub_020D6324, sub_020D6118, thunk_02088E5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CCC20:
    .arm
    mov      r6, #0                   @ 020CCC20 0060a0e3
    cmp      r7, #0                   @ 020CCC24 000057e3
    mov      fp, #2                   @ 020CCC28 02b0a0e3
    ldr      r4, [pc, #0x240]         @ 020CCC2C 40429fe5
    mov      sl, r6                   @ 020CCC30 06a0a0e1
    ble      sub_020CCD4C             @ 020CCC34 440000da
    mvn      r5, #0                   @ 020CCC38 0050e0e3
loc_020CCC3C:
    ldr      r1, [r4]                 @ 020CCC3C 001094e5
    add      r0, r1, sl, lsl #1       @ 020CCC40 8a0081e0
    add      r0, r0, #0x300           @ 020CCC44 030c80e2
    ldrsh    r0, [r0, #0x20]          @ 020CCC48 f002d0e1
    cmp      r0, #0                   @ 020CCC4C 000050e3
    bne      loc_020CCD38             @ 020CCC50 3800001a
    add      r0, r1, #0x300           @ 020CCC54 030c81e2
    ldrsh    r0, [r0, #0x2e]          @ 020CCC58 fe02d0e1
    add      r0, r0, sl               @ 020CCC5C 0a0080e0
    lsl      r0, r0, #0x10            @ 020CCC60 0008a0e1
    asr      r0, r0, #0x10            @ 020CCC64 4008a0e1
    bl       sub_020CBF94             @ 020CCC68 c9fcffeb
    movs     r8, r0                   @ 020CCC6C 0080b0e1
    bmi      loc_020CCD38             @ 020CCC70 3000004a
    str      r6, [sp, #0x18]          @ 020CCC74 18608de5
    str      fp, [sp, #0x1c]          @ 020CCC78 1cb08de5
    str      r6, [sp, #0x20]          @ 020CCC7C 20608de5
    str      r5, [sp, #0x24]          @ 020CCC80 24508de5
    bl       sub_020D6324             @ 020CCC84 a62500eb
    cmp      r0, #1                   @ 020CCC88 010050e3
    beq      loc_020CCCA0             @ 020CCC8C 0300000a
    mov      r0, r8                   @ 020CCC90 0800a0e1
    bl       sub_020D6118             @ 020CCC94 1f2500eb
    cmp      r0, #0                   @ 020CCC98 000050e3
    beq      loc_020CCCA8             @ 020CCC9C 0100000a
loc_020CCCA0:
    mov      r0, #6                   @ 020CCCA0 0600a0e3
    b        loc_020CCCAC             @ 020CCCA4 000000ea
loc_020CCCA8:
    mov      r0, #5                   @ 020CCCA8 0500a0e3
loc_020CCCAC:
    str      r0, [sp, #0x28]          @ 020CCCAC 28008de5
    mov      r0, #7                   @ 020CCCB0 0700a0e3
    str      r0, [sp, #0x2c]          @ 020CCCB4 2c008de5
    mov      r0, #0xb                 @ 020CCCB8 0b00a0e3
    str      r0, [sp, #0x30]          @ 020CCCBC 30008de5
    mov      r0, #4                   @ 020CCCC0 0400a0e3
    strh     r0, [sp, #0x3a]          @ 020CCCC4 ba03cde1
    mov      r0, #0xe                 @ 020CCCC8 0e00a0e3
    strh     r0, [sp, #0x38]          @ 020CCCCC b803cde1
    strh     r0, [sp, #0x3c]          @ 020CCCD0 bc03cde1
    mov      r0, #0                   @ 020CCCD4 0000a0e3
    strh     r0, [sp, #0x40]          @ 020CCCD8 b004cde1
    add      r0, sl, sl, lsl #2       @ 020CCCDC 0a018ae0
    add      r0, r0, #1               @ 020CCCE0 010080e2
    strh     r0, [sp, #0x3e]          @ 020CCCE4 be03cde1
    ldr      r0, [r4]                 @ 020CCCE8 000094e5
    add      r1, sl, #4               @ 020CCCEC 04108ae2
    add      r2, r0, #0x98            @ 020CCCF0 982080e2
    mov      r0, #0x50                @ 020CCCF4 5000a0e3
    mla      r0, r1, r0, r2           @ 020CCCF8 912020e0
    add      r1, sp, #0x18            @ 020CCCFC 18108de2
    str      sb, [sp, #0x34]          @ 020CCD00 34908de5
    bl       thunk_02088E5C           @ 020CCD04 54f0feeb
    ldrsh    r2, [sp, #0x38]          @ 020CCD08 f823dde1
    ldrsh    r0, [sp, #0x3a]          @ 020CCD0C fa03dde1
    ldr      r1, [r4]                 @ 020CCD10 001094e5
    smulbb   r0, r2, r0               @ 020CCD14 820060e1
    lsl      r0, r0, #0x10            @ 020CCD18 0008a0e1
    add      r0, sb, r0, asr #16      @ 020CCD1C 400889e0
    lsl      r0, r0, #0x10            @ 020CCD20 0008a0e1
    asr      sb, r0, #0x10            @ 020CCD24 4098a0e1
    add      r0, r1, sl, lsl #1       @ 020CCD28 8a0081e0
    add      r1, r0, #0x300           @ 020CCD2C 031c80e2
    mov      r0, #1                   @ 020CCD30 0100a0e3
    strh     r0, [r1, #0x20]          @ 020CCD34 b002c1e1
loc_020CCD38:
    add      r0, sl, #1               @ 020CCD38 01008ae2
    lsl      r0, r0, #0x10            @ 020CCD3C 0008a0e1
    cmp      r7, r0, asr #16          @ 020CCD40 400857e1
    asr      sl, r0, #0x10            @ 020CCD44 40a8a0e1
    bgt      loc_020CCC3C             @ 020CCD48 bbffffca

@ ======================================================================
@ sub_020CCD4C  [arm]  addr=0x020CCD4C size=0x10C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CBF94, sub_020CCE58, sub_020892D0, sub_020CBEC0, sub_0208927C, sub_020892A4, format_020CBE34
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CCD4C:
    .arm
    mov      fp, #0                   @ 020CCD4C 00b0a0e3
    cmp      r7, #0                   @ 020CCD50 000057e3
    ldr      r4, [pc, #0x118]         @ 020CCD54 18419fe5
    mov      sl, fp                   @ 020CCD58 0ba0a0e1
    addle    sp, sp, #0x48            @ 020CCD5C 48d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CCD60 f88fbdd8
    mvn      r5, #0                   @ 020CCD64 0050e0e3
loc_020CCD68:
    ldr      r0, [r4]                 @ 020CCD68 000094e5
    add      r0, r0, #0x300           @ 020CCD6C 030c80e2
    ldrsh    r0, [r0, #0x2e]          @ 020CCD70 fe02d0e1
    add      r0, r0, sl               @ 020CCD74 0a0080e0
    lsl      r0, r0, #0x10            @ 020CCD78 0008a0e1
    asr      r0, r0, #0x10            @ 020CCD7C 4008a0e1
    bl       sub_020CBF94             @ 020CCD80 83fcffeb
    cmp      r0, #0                   @ 020CCD84 000050e3
    blt      sub_020CCE58             @ 020CCD88 320000ba
    mov      r0, #0x50                @ 020CCD8C 5000a0e3
    ldr      r1, [r4]                 @ 020CCD90 001094e5
    smulbb   r8, sl, r0               @ 020CCD94 8a0068e1
    add      r0, r1, #0x98            @ 020CCD98 980081e2
    add      r0, r0, r8               @ 020CCD9C 080080e0
    bl       sub_020892D0             @ 020CCDA0 4af1feeb
    add      r2, sl, #4               @ 020CCDA4 04208ae2
    mov      r0, #0x50                @ 020CCDA8 5000a0e3
    mul      sb, r2, r0               @ 020CCDAC 920009e0
    ldr      r1, [r4]                 @ 020CCDB0 001094e5
    add      r0, r1, #0x98            @ 020CCDB4 980081e2
    add      r0, r0, sb               @ 020CCDB8 090080e0
    bl       sub_020892D0             @ 020CCDBC 43f1feeb
    ldr      r0, [r4]                 @ 020CCDC0 000094e5
    add      r0, r0, #0x300           @ 020CCDC4 030c80e2
    ldrsh    r0, [r0, #0x2e]          @ 020CCDC8 fe02d0e1
    add      r0, r0, sl               @ 020CCDCC 0a0080e0
    lsl      r0, r0, #0x10            @ 020CCDD0 0008a0e1
    asr      r0, r0, #0x10            @ 020CCDD4 4008a0e1
    bl       sub_020CBF94             @ 020CCDD8 6dfcffeb
    bl       sub_020CBEC0             @ 020CCDDC 37fcffeb
    ldr      r2, [r4]                 @ 020CCDE0 002094e5
    mov      r1, fp                   @ 020CCDE4 0b10a0e1
    add      r6, r2, #0x98            @ 020CCDE8 986082e2
    str      r5, [sp]                 @ 020CCDEC 00508de5
    str      r0, [sp, #4]             @ 020CCDF0 04008de5
    add      r0, r6, r8               @ 020CCDF4 080086e0
    mov      r2, fp                   @ 020CCDF8 0b20a0e1
    mov      r3, fp                   @ 020CCDFC 0b30a0e1
    bl       sub_0208927C             @ 020CCE00 1df1feeb
    add      r0, r6, r8               @ 020CCE04 080086e0
    bl       sub_020892A4             @ 020CCE08 25f1feeb
    ldr      r0, [r4]                 @ 020CCE0C 000094e5
    add      r0, r0, #0x300           @ 020CCE10 030c80e2
    ldrsh    r0, [r0, #0x2e]          @ 020CCE14 fe02d0e1
    add      r0, r0, sl               @ 020CCE18 0a0080e0
    lsl      r0, r0, #0x10            @ 020CCE1C 0008a0e1
    asr      r0, r0, #0x10            @ 020CCE20 4008a0e1
    bl       sub_020CBF94             @ 020CCE24 5afcffeb
    bl       format_020CBE34          @ 020CCE28 01fcffeb
    ldr      r2, [r4]                 @ 020CCE2C 002094e5
    mov      r1, fp                   @ 020CCE30 0b10a0e1
    add      r6, r2, #0x98            @ 020CCE34 986082e2
    str      r5, [sp]                 @ 020CCE38 00508de5
    str      r0, [sp, #4]             @ 020CCE3C 04008de5
    add      r0, r6, sb               @ 020CCE40 090086e0
    mov      r2, fp                   @ 020CCE44 0b20a0e1
    mov      r3, fp                   @ 020CCE48 0b30a0e1
    bl       sub_0208927C             @ 020CCE4C 0af1feeb
    add      r0, r6, sb               @ 020CCE50 090086e0
    bl       sub_020892A4             @ 020CCE54 12f1feeb

@ ======================================================================
@ sub_020CCE58  [arm]  addr=0x020CCE58 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CCE58:
    .arm
    add      r0, sl, #1               @ 020CCE58 01008ae2
    lsl      r0, r0, #0x10            @ 020CCE5C 0008a0e1
    cmp      r7, r0, asr #16          @ 020CCE60 400857e1
    asr      sl, r0, #0x10            @ 020CCE64 40a8a0e1
    bgt      loc_020CCD68             @ 020CCE68 beffffca
    add      sp, sp, #0x48            @ 020CCE6C 48d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CCE70 f88fbde8
    .word    0x0223AFF0          @ 020CCE74

@ ======================================================================
@ sub_020CCE78  [arm]  addr=0x020CCE78 size=0x258  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020CBF7C, thunk_02088128, sub_02087A48, sub_020881FC, sub_020CC99C, sub_020CD0E4, sub_020CBF94, sub_020CD0D0 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CCE78:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CCE78 f04f2de9
    sub      sp, sp, #0x6c            @ 020CCE7C 6cd04de2
    ldr      sb, [pc, #0x9d8]         @ 020CCE80 d8999fe5
    ldr      r6, [pc, #0x9d8]         @ 020CCE84 d8699fe5 | ptr 0x02140C1C
    add      r3, sp, #0x18            @ 020CCE88 18308de2
    mov      r5, #1                   @ 020CCE8C 0150a0e3
    mov      r4, #0                   @ 020CCE90 0040a0e3
    mov      r2, #0xc                 @ 020CCE94 0c20a0e3
loc_020CCE98:
    ldrh     r0, [r6, #2]             @ 020CCE98 b200d6e1
    ldrh     r1, [r6], #4             @ 020CCE9C b410d6e0
    subs     r2, r2, #1               @ 020CCEA0 012052e2
    strh     r0, [r3, #2]             @ 020CCEA4 b200c3e1
    strh     r1, [r3], #4             @ 020CCEA8 b410c3e0
    bne      loc_020CCE98             @ 020CCEAC f9ffff1a
    ldr      r0, [sb]                 @ 020CCEB0 000099e5
    mov      r6, #0                   @ 020CCEB4 0060a0e3
    add      r0, r0, #0x300           @ 020CCEB8 030c80e2
    ldrsh    r1, [r0, #0x28]          @ 020CCEBC f812d0e1
    mov      fp, r6                   @ 020CCEC0 06b0a0e1
    cmp      r1, #0x64                @ 020CCEC4 640051e3
    beq      loc_020CCEDC             @ 020CCEC8 0300000a
    cmp      r1, #0xc8                @ 020CCECC c80051e3
    beq      loc_020CD254             @ 020CCED0 df00000a
    add      sp, sp, #0x6c            @ 020CCED4 6cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CCED8 f08fbde8
loc_020CCEDC:
    strh     r6, [r0, #0x2c]          @ 020CCEDC bc62c0e1
    ldr      r0, [sb]                 @ 020CCEE0 000099e5
    add      r0, r0, #0x300           @ 020CCEE4 030c80e2
    strh     r6, [r0, #0x2e]          @ 020CCEE8 be62c0e1
    bl       sub_020CBF7C             @ 020CCEEC 22fcffeb
    ldr      r1, [sb]                 @ 020CCEF0 001099e5
    mov      r7, #0x3f                @ 020CCEF4 3f70a0e3
    add      r1, r1, #0x300           @ 020CCEF8 031c81e2
    strh     r0, [r1, #0x30]          @ 020CCEFC b003c1e1
    mov      r0, r7                   @ 020CCF00 0700a0e1
    bl       thunk_02088128           @ 020CCF04 87ecfeeb
    str      r6, [sp]                 @ 020CCF08 00608de5
    str      r6, [sp, #4]             @ 020CCF0C 04608de5
    mov      r0, r6                   @ 020CCF10 0600a0e1
    mov      r1, #3                   @ 020CCF14 0310a0e3
    mov      r2, r7                   @ 020CCF18 0720a0e1
    mov      r3, r6                   @ 020CCF1C 0630a0e1
    str      r6, [sp, #8]             @ 020CCF20 08608de5
    bl       sub_02087A48             @ 020CCF24 c7eafeeb
    mov      r0, r7                   @ 020CCF28 0700a0e1
    bl       sub_020881FC             @ 020CCF2C b2ecfeeb
    mov      r8, #0x3d                @ 020CCF30 3d80a0e3
    mov      r0, r8                   @ 020CCF34 0800a0e1
    bl       thunk_02088128           @ 020CCF38 7aecfeeb
    mov      r0, #0xa                 @ 020CCF3C 0a00a0e3
    strh     r0, [sp, #0x12]          @ 020CCF40 b201cde1
    mov      r7, #0x20                @ 020CCF44 2070a0e3
    mov      r0, #0x15                @ 020CCF48 1500a0e3
    strh     r5, [sp, #0xc]           @ 020CCF4C bc50cde1
    strh     r0, [sp, #0x16]          @ 020CCF50 b601cde1
    strh     r6, [sp, #0x10]          @ 020CCF54 b061cde1
    strh     r6, [sp, #0xe]           @ 020CCF58 be60cde1
    strh     r7, [sp, #0x14]          @ 020CCF5C b471cde1
    mov      r5, #2                   @ 020CCF60 0250a0e3
    str      r5, [sp]                 @ 020CCF64 00508de5
    add      r1, sp, #0x10            @ 020CCF68 10108de2
    str      r1, [sp, #4]             @ 020CCF6C 04108de5
    add      r0, sp, #0xc             @ 020CCF70 0c008de2
    str      r0, [sp, #8]             @ 020CCF74 08008de5
    mov      r0, r6                   @ 020CCF78 0600a0e1
    mov      r3, r6                   @ 020CCF7C 0630a0e1
    mov      r1, r5                   @ 020CCF80 0510a0e1
    mov      r2, r8                   @ 020CCF84 0820a0e1
    bl       sub_02087A48             @ 020CCF88 aeeafeeb
    mov      r0, r8                   @ 020CCF8C 0800a0e1
    bl       sub_020881FC             @ 020CCF90 99ecfeeb
    bl       sub_020CC99C             @ 020CCF94 80feffeb
    ldr      r0, [sb]                 @ 020CCF98 000099e5
    mov      r1, #0x61                @ 020CCF9C 6110a0e3
    str      r1, [sp, #0x48]          @ 020CCFA0 48108de5
    mov      r1, #0xd0                @ 020CCFA4 d010a0e3
    strb     r5, [sp, #0x61]          @ 020CCFA8 6150cde5
    add      r0, r0, #0x300           @ 020CCFAC 030c80e2
    str      r1, [sp, #0x4c]          @ 020CCFB0 4c108de5
    strb     r7, [sp, #0x60]          @ 020CCFB4 6070cde5
    ldrsh    r7, [r0, #0x30]          @ 020CCFB8 f073d0e1
    mov      sl, #1                   @ 020CCFBC 01a0a0e3
    mov      r6, #0                   @ 020CCFC0 0060a0e3
    cmp      r7, #4                   @ 020CCFC4 040057e3
    movgt    r7, #4                   @ 020CCFC8 0470a0c3
    cmp      r7, #0                   @ 020CCFCC 000057e3
    ble      sub_020CD0E4             @ 020CCFD0 430000da
    add      r5, sp, #0x48            @ 020CCFD4 48508de2
    mov      fp, #0x28                @ 020CCFD8 28b0a0e3
loc_020CCFDC:
    ldr      r0, [sb]                 @ 020CCFDC 000099e5
    add      r0, r0, #0x300           @ 020CCFE0 030c80e2
    ldrsh    r0, [r0, #0x2e]          @ 020CCFE4 fe02d0e1
    add      r0, r0, r6               @ 020CCFE8 060080e0
    lsl      r0, r0, #0x10            @ 020CCFEC 0008a0e1
    asr      r0, r0, #0x10            @ 020CCFF0 4008a0e1
    bl       sub_020CBF94             @ 020CCFF4 e6fbffeb
    cmp      r0, #0                   @ 020CCFF8 000050e3
    blt      sub_020CD0D0             @ 020CCFFC 330000ba
    mul      r0, r6, fp               @ 020CD000 960b00e0
    add      r0, r0, #0x18            @ 020CD004 180080e2
    str      r0, [sp, #0x50]          @ 020CD008 50008de5
    stm      sp, {r4, r5}             @ 020CD00C 30008de8
    ldr      r0, [sb]                 @ 020CD010 000099e5
    add      r8, r6, #4               @ 020CD014 048086e2
    add      r0, r0, #0x6c            @ 020CD018 6c0080e2
    ldr      r1, [pc, #0x844]         @ 020CD01C 44189fe5
    mov      r2, r4                   @ 020CD020 0420a0e1
    mov      r3, r4                   @ 020CD024 0430a0e1
    add      r0, r0, r8, lsl #2       @ 020CD028 080180e0
    bl       sub_020CA7D4             @ 020CD02C e8f5ffeb
    ldr      r0, [sb]                 @ 020CD030 000099e5
    add      r0, r0, #0x300           @ 020CD034 030c80e2
    ldrsh    r0, [r0, #0x2e]          @ 020CD038 fe02d0e1
    add      r0, r0, r6               @ 020CD03C 060080e0
    lsl      r0, r0, #0x10            @ 020CD040 0008a0e1
    asr      r0, r0, #0x10            @ 020CD044 4008a0e1
    bl       sub_020CBFC8             @ 020CD048 defbffeb
    cmp      r0, #0                   @ 020CD04C 000050e3
    ldr      r0, [sb]                 @ 020CD050 000099e5
    beq      loc_020CD080             @ 020CD054 0900000a
    add      r0, r0, #0x6c            @ 020CD058 6c0080e2
    mov      r1, sl                   @ 020CD05C 0a10a0e1
    add      r0, r0, r8, lsl #2       @ 020CD060 080180e0
    bl       sub_020CA964             @ 020CD064 3ef6ffeb
    ldr      r0, [sb]                 @ 020CD068 000099e5
    mov      r1, sl                   @ 020CD06C 0a10a0e1
loc_020CD070:
    add      r0, r0, #0x6c            @ 020CD070 6c0080e2
    add      r0, r0, r8, lsl #2       @ 020CD074 080180e0
    bl       sub_020CA930             @ 020CD078 2cf6ffeb
    b        sub_020CD0D0             @ 020CD07C 130000ea
loc_020CD080:
    add      r0, r0, #0x300           @ 020CD080 030c80e2
    ldrsh    r0, [r0, #0x2e]          @ 020CD084 fe02d0e1
    add      r0, r0, r6               @ 020CD088 060080e0
    lsl      r0, r0, #0x10            @ 020CD08C 0008a0e1
    asr      r0, r0, #0x10            @ 020CD090 4008a0e1
    bl       sub_020CBFF4             @ 020CD094 d6fbffeb
    cmp      r0, #0                   @ 020CD098 000050e3
    ldr      r0, [sb]                 @ 020CD09C 000099e5
    beq      loc_020CD0C0             @ 020CD0A0 0600000a
    add      r0, r0, #0x6c            @ 020CD0A4 6c0080e2
    mov      r1, sl                   @ 020CD0A8 0a10a0e1
    add      r0, r0, r8, lsl #2       @ 020CD0AC 080180e0
    bl       sub_020CA964             @ 020CD0B0 2bf6ffeb
    ldr      r0, [sb]                 @ 020CD0B4 000099e5
    mov      r1, r4                   @ 020CD0B8 0410a0e1
    b        loc_020CD070             @ 020CD0BC ebffffea
loc_020CD0C0:
    add      r0, r0, #0x6c            @ 020CD0C0 6c0080e2
    mov      r1, r4                   @ 020CD0C4 0410a0e1
    add      r0, r0, r8, lsl #2       @ 020CD0C8 080180e0
    bl       sub_020CA964             @ 020CD0CC 24f6ffeb

@ ======================================================================
@ sub_020CD0D0  [arm]  addr=0x020CD0D0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD0D0:
    .arm
    add      r0, r6, #1               @ 020CD0D0 010086e2
    lsl      r0, r0, #0x10            @ 020CD0D4 0008a0e1
    cmp      r7, r0, asr #16          @ 020CD0D8 400857e1
    asr      r6, r0, #0x10            @ 020CD0DC 4068a0e1
    bgt      loc_020CCFDC             @ 020CD0E0 bdffffca

@ ======================================================================
@ sub_020CD0E4  [arm]  addr=0x020CD0E4 size=0xA8  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020CD18C, sub_020CA7D4, sub_020CBF94, sub_020CBEF0, sub_020CA930
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD0E4:
    .arm
    mov      r0, #0x10                @ 020CD0E4 1000a0e3
    mov      sb, #0                   @ 020CD0E8 0090a0e3
    str      r0, [sp, #0x4c]          @ 020CD0EC 4c008de5
    cmp      r7, #0                   @ 020CD0F0 000057e3
    mov      fp, #1                   @ 020CD0F4 01b0a0e3
    ldr      r5, [pc, #0x760]         @ 020CD0F8 60579fe5
    mov      sl, sb                   @ 020CD0FC 09a0a0e1
    ble      sub_020CD18C             @ 020CD100 210000da
    ldr      r6, [pc, #0x760]         @ 020CD104 60679fe5
    add      r8, sp, #0x48            @ 020CD108 48808de2
    mov      r4, #0x28                @ 020CD10C 2840a0e3
loc_020CD110:
    mul      r0, sl, r4               @ 020CD110 9a0400e0
    add      r0, r0, #0x18            @ 020CD114 180080e2
    str      r0, [sp, #0x50]          @ 020CD118 50008de5
    str      sb, [sp]                 @ 020CD11C 00908de5
    str      r8, [sp, #4]             @ 020CD120 04808de5
    ldr      r0, [r5]                 @ 020CD124 000095e5
    mov      r1, r6                   @ 020CD128 0610a0e1
    add      r0, r0, #0x6c            @ 020CD12C 6c0080e2
    mov      r2, sb                   @ 020CD130 0920a0e1
    mov      r3, fp                   @ 020CD134 0b30a0e1
    add      r0, r0, sl, lsl #2       @ 020CD138 0a0180e0
    bl       sub_020CA7D4             @ 020CD13C a4f5ffeb
    ldr      r0, [r5]                 @ 020CD140 000095e5
    add      r0, r0, #0x300           @ 020CD144 030c80e2
    ldrsh    r0, [r0, #0x2e]          @ 020CD148 fe02d0e1
    add      r0, r0, sl               @ 020CD14C 0a0080e0
    lsl      r0, r0, #0x10            @ 020CD150 0008a0e1
    asr      r0, r0, #0x10            @ 020CD154 4008a0e1
    bl       sub_020CBF94             @ 020CD158 8dfbffeb
    bl       sub_020CBEF0             @ 020CD15C 63fbffeb
    ldr      r1, [r5]                 @ 020CD160 001095e5
    mov      r2, r0                   @ 020CD164 0020a0e1
    add      r0, r1, #0x6c            @ 020CD168 6c0081e2
    add      r0, r0, sl, lsl #2       @ 020CD16C 0a0180e0
    sub      r1, r2, #1               @ 020CD170 011042e2
    bl       sub_020CA930             @ 020CD174 edf5ffeb
    add      r0, sl, #1               @ 020CD178 01008ae2
    lsl      r0, r0, #0x10            @ 020CD17C 0008a0e1
    cmp      r7, r0, asr #16          @ 020CD180 400857e1
    asr      sl, r0, #0x10            @ 020CD184 40a8a0e1
    bgt      loc_020CD110             @ 020CD188 e0ffffca

@ ======================================================================
@ sub_020CD18C  [arm]  addr=0x020CD18C size=0x164  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA7D4, sub_020CA964, sub_020CA4BC, sub_020CD2F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD18C:
    .arm
    mov      r1, #0x18                @ 020CD18C 1810a0e3
    mov      r0, #0x74                @ 020CD190 7400a0e3
    mov      r6, #0                   @ 020CD194 0060a0e3
    strb     r1, [sp, #0x60]          @ 020CD198 6010cde5
    str      r1, [sp, #0x50]          @ 020CD19C 50108de5
    str      r0, [sp, #0x4c]          @ 020CD1A0 4c008de5
    mov      r4, #1                   @ 020CD1A4 0140a0e3
    add      r5, sp, #0x48            @ 020CD1A8 48508de2
    str      r6, [sp]                 @ 020CD1AC 00608de5
    ldr      r7, [pc, #0x6a8]         @ 020CD1B0 a8769fe5
    str      r5, [sp, #4]             @ 020CD1B4 04508de5
    ldr      r0, [r7]                 @ 020CD1B8 000097e5
    ldr      r1, [pc, #0x6ac]         @ 020CD1BC ac169fe5
    mov      r2, r6                   @ 020CD1C0 0620a0e1
    mov      r3, r4                   @ 020CD1C4 0430a0e1
    add      r0, r0, #0x8c            @ 020CD1C8 8c0080e2
    bl       sub_020CA7D4             @ 020CD1CC 80f5ffeb
    mov      r1, #0xe3                @ 020CD1D0 e310a0e3
    mov      r0, #4                   @ 020CD1D4 0400a0e3
    str      r1, [sp, #0x4c]          @ 020CD1D8 4c108de5
    str      r0, [sp, #0x50]          @ 020CD1DC 50008de5
    str      r6, [sp]                 @ 020CD1E0 00608de5
    str      r5, [sp, #4]             @ 020CD1E4 04508de5
    ldr      r0, [r7]                 @ 020CD1E8 000097e5
    mov      r2, r6                   @ 020CD1EC 0620a0e1
    add      r0, r0, #0x90            @ 020CD1F0 900080e2
    mov      r1, #0xb40               @ 020CD1F4 2d1da0e3
    mov      r3, #3                   @ 020CD1F8 0330a0e3
    bl       sub_020CA7D4             @ 020CD1FC 74f5ffeb
    mov      r1, #8                   @ 020CD200 0810a0e3
    mov      r0, #0xa8                @ 020CD204 a800a0e3
    str      r1, [sp, #0x4c]          @ 020CD208 4c108de5
    str      r0, [sp, #0x50]          @ 020CD20C 50008de5
    str      r6, [sp]                 @ 020CD210 00608de5
    str      r5, [sp, #4]             @ 020CD214 04508de5
    ldr      r0, [r7]                 @ 020CD218 000097e5
    mov      r2, r6                   @ 020CD21C 0620a0e1
    add      r0, r0, #0x94            @ 020CD220 940080e2
    rsb      r1, r4, #0x710           @ 020CD224 711e64e2
    mov      r3, #5                   @ 020CD228 0530a0e3
    bl       sub_020CA7D4             @ 020CD22C 68f5ffeb
    ldr      r0, [r7]                 @ 020CD230 000097e5
    mov      r1, #0xc8                @ 020CD234 c810a0e3
    add      r0, r0, #0x300           @ 020CD238 030c80e2
    strh     r1, [r0, #0x28]          @ 020CD23C b812c0e1
    ldr      r0, [r7]                 @ 020CD240 000097e5
    add      sp, sp, #0x6c            @ 020CD244 6cd08de2
    add      r0, r0, #0x300           @ 020CD248 030c80e2
    strh     r6, [r0, #0x34]          @ 020CD24C b463c0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CD250 f08fbde8
loc_020CD254:
    strh     r6, [r0, #0x32]          @ 020CD254 b263c0e1
    ldr      r2, [sb]                 @ 020CD258 002099e5
    add      r0, r2, #0x300           @ 020CD25C 030c82e2
    ldrsh    r0, [r0, #0x30]          @ 020CD260 f003d0e1
    cmp      r0, #4                   @ 020CD264 040050e3
    bgt      loc_020CD278             @ 020CD268 020000ca
    mov      r1, r6                   @ 020CD26C 0610a0e1
    add      r0, r2, #0x90            @ 020CD270 900082e2
    b        loc_020CD280             @ 020CD274 010000ea
loc_020CD278:
    add      r0, r2, #0x90            @ 020CD278 900082e2
    mov      r1, #1                   @ 020CD27C 0110a0e3
loc_020CD280:
    bl       sub_020CA964             @ 020CD280 b7f5ffeb
    ldr      r1, [sb]                 @ 020CD284 001099e5
    add      r0, r1, #0x300           @ 020CD288 030c81e2
    ldrsh    sl, [r0, #0x30]          @ 020CD28C f0a3d0e1
    add      r0, r1, #0x300           @ 020CD290 030c81e2
    ldrsh    r0, [r0, #0x34]          @ 020CD294 f403d0e1
    cmp      sl, #4                   @ 020CD298 04005ae3
    movgt    sl, #4                   @ 020CD29C 04a0a0c3
    cmp      r0, #0                   @ 020CD2A0 000050e3
    bne      loc_020CD61C             @ 020CD2A4 dc00001a
    add      r0, sp, #0x18            @ 020CD2A8 18008de2
    mov      r1, #3                   @ 020CD2AC 0310a0e3
    mov      r7, #0                   @ 020CD2B0 0070a0e3
    bl       sub_020CA4BC             @ 020CD2B4 80f4ffeb
    cmp      sl, r0                   @ 020CD2B8 00005ae1
    ble      sub_020CD2F0             @ 020CD2BC 0b0000da
    cmp      r0, #0                   @ 020CD2C0 000050e3
    ldrge    r1, [sb]                 @ 020CD2C4 001099a5
    addge    r1, r1, #0x300           @ 020CD2C8 031c81a2
    ldrshge  r1, [r1, #0x2c]          @ 020CD2CC fc12d1a1
    cmpge    r0, r1                   @ 020CD2D0 010050a1
    bne      sub_020CD2F0             @ 020CD2D4 0500001a
    add      r0, r7, #1               @ 020CD2D8 010087e2
    add      r1, fp, #1               @ 020CD2DC 01108be2
    lsl      r0, r0, #0x10            @ 020CD2E0 0008a0e1
    lsl      r1, r1, #0x10            @ 020CD2E4 0118a0e1
    asr      r7, r0, #0x10            @ 020CD2E8 4078a0e1
    asr      fp, r1, #0x10            @ 020CD2EC 41b8a0e1

@ ======================================================================
@ sub_020CD2F0  [arm]  addr=0x020CD2F0 size=0x154  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA4BC, sub_020CD444, sub_020CA5C0, thunk_0207B390, touch_get_y, sub_0208C2DC, sub_0208C1D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD2F0:
    .arm
    mov      r8, #2                   @ 020CD2F0 0280a0e3
    add      r0, sp, #0x18            @ 020CD2F4 18008de2
    mov      r1, r8                   @ 020CD2F8 0810a0e1
    bl       sub_020CA4BC             @ 020CD2FC 6ef4ffeb
    sub      r1, r8, #3               @ 020CD300 031048e2
    cmp      r0, r1                   @ 020CD304 010050e1
    beq      loc_020CD368             @ 020CD308 1600000a
    cmp      r0, #4                   @ 020CD30C 040050e3
    bne      loc_020CD330             @ 020CD310 0600001a
    add      r0, r6, #1               @ 020CD314 010086e2
    add      r1, r7, #1               @ 020CD318 011087e2
    lsl      r0, r0, #0x10            @ 020CD31C 0008a0e1
    lsl      r1, r1, #0x10            @ 020CD320 0118a0e1
    asr      r6, r0, #0x10            @ 020CD324 4068a0e1
    asr      r7, r1, #0x10            @ 020CD328 4178a0e1
    b        loc_020CD368             @ 020CD32C 0d0000ea
loc_020CD330:
    ldr      r1, [sb]                 @ 020CD330 001099e5
    add      r2, r1, #0x300           @ 020CD334 032c81e2
    ldrsh    r1, [r2, #0x2c]          @ 020CD338 fc12d2e1
    cmp      r0, r1                   @ 020CD33C 010050e1
    beq      loc_020CD368             @ 020CD340 0800000a
    ldrsh    r3, [r2, #0x2a]          @ 020CD344 fa32d2e1
    add      r1, r7, #1               @ 020CD348 011087e2
    lsl      r1, r1, #0x10            @ 020CD34C 0118a0e1
    asr      r7, r1, #0x10            @ 020CD350 4178a0e1
    add      r1, r3, #1               @ 020CD354 011083e2
    strh     r1, [r2, #0x2a]          @ 020CD358 ba12c2e1
    ldr      r1, [sb]                 @ 020CD35C 001099e5
    add      r1, r1, #0x300           @ 020CD360 031c81e2
    strh     r0, [r1, #0x2c]          @ 020CD364 bc02c1e1
loc_020CD368:
    cmp      r7, #0                   @ 020CD368 000057e3
    bne      sub_020CD444             @ 020CD36C 3400001a
    ldr      r0, [sb]                 @ 020CD370 000099e5
    add      r0, r0, #0x300           @ 020CD374 030c80e2
    ldrsh    r0, [r0, #0x30]          @ 020CD378 f003d0e1
    cmp      r0, #4                   @ 020CD37C 040050e3
    ble      sub_020CD444             @ 020CD380 2f0000da
    sub      r0, r0, #4               @ 020CD384 040040e2
    lsl      r0, r0, #0x10            @ 020CD388 0008a0e1
    asr      r1, r0, #0x10            @ 020CD38C 4018a0e1
    str      r1, [sp]                 @ 020CD390 00108de5
    mov      r3, #0x97                @ 020CD394 9730a0e3
    mov      r0, #0xe8                @ 020CD398 e800a0e3
    mov      r1, #8                   @ 020CD39C 0810a0e3
    mov      r2, #0x10                @ 020CD3A0 1020a0e3
    bl       sub_020CA5C0             @ 020CD3A4 85f4ffeb
    mov      r8, r0                   @ 020CD3A8 0080a0e1
    bl       thunk_0207B390           @ 020CD3AC f7b7feeb
    cmp      r0, #0                   @ 020CD3B0 000050e3
    beq      loc_020CD3C8             @ 020CD3B4 0300000a
    bl       touch_get_y              @ 020CD3B8 00b8feeb
    cmp      r0, #0xa0                @ 020CD3BC a00050e3
    movhi    r0, #0x97                @ 020CD3C0 9700a083
    subhi    r8, r0, #0x98            @ 020CD3C4 98804082
loc_020CD3C8:
    cmp      r8, #0                   @ 020CD3C8 000058e3
    blt      sub_020CD444             @ 020CD3CC 1c0000ba
    ldr      r0, [sb]                 @ 020CD3D0 000099e5
    add      r1, r0, #0x300           @ 020CD3D4 031c80e2
    ldrsh    r2, [r1, #0x2e]          @ 020CD3D8 fe22d1e1
    cmp      r2, r8                   @ 020CD3DC 080052e1
    beq      sub_020CD444             @ 020CD3E0 1700000a
    bge      loc_020CD400             @ 020CD3E4 050000aa
    ldrsh    r0, [r1, #0x30]          @ 020CD3E8 f003d1e1
    sub      r0, r0, #4               @ 020CD3EC 040040e2
    cmp      r2, r0                   @ 020CD3F0 000052e1
    bge      sub_020CD444             @ 020CD3F4 120000aa
    add      r2, r2, #1               @ 020CD3F8 012082e2
    b        loc_020CD410             @ 020CD3FC 030000ea
loc_020CD400:
    ble      sub_020CD444             @ 020CD400 0f0000da
    cmp      r2, #0                   @ 020CD404 000052e3
    beq      sub_020CD444             @ 020CD408 0d00000a
    sub      r2, r2, #1               @ 020CD40C 012042e2
loc_020CD410:
    mov      r0, #0                   @ 020CD410 0000a0e3
    strh     r2, [r1, #0x2e]          @ 020CD414 be22c1e1
    bl       sub_0208C2DC             @ 020CD418 affbfeeb
    mov      r0, #0                   @ 020CD41C 0000a0e3
    bl       sub_0208C1D4             @ 020CD420 6bfbfeeb
    ldr      r0, [sb]                 @ 020CD424 000099e5
    add      r1, r7, #1               @ 020CD428 011087e2
    add      r0, r0, #0x300           @ 020CD42C 030c80e2
    lsl      r1, r1, #0x10            @ 020CD430 0118a0e1
    ldrsh    r2, [r0, #0x2a]          @ 020CD434 fa22d0e1
    asr      r7, r1, #0x10            @ 020CD438 4178a0e1
    add      r1, r2, #1               @ 020CD43C 011082e2
    strh     r1, [r0, #0x2a]          @ 020CD440 ba12c0e1

@ ======================================================================
@ sub_020CD444  [arm]  addr=0x020CD444 size=0x1A8  category=unknown
@   - Contains a loop
@   - Calls: thunk_0207A3E0, sub_0208C2DC, sub_0208C1D4, sub_020CD5EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD444:
    .arm
    cmp      r7, #0                   @ 020CD444 000057e3
    bne      loc_020CD61C             @ 020CD448 7300001a
    bl       thunk_0207A3E0           @ 020CD44C e3b3feeb
    tst      r0, #0x40                @ 020CD450 400010e3
    beq      loc_020CD4B8             @ 020CD454 1700000a
    ldr      r0, [sb]                 @ 020CD458 000099e5
    add      r1, r0, #0x300           @ 020CD45C 031c80e2
    ldrsh    r0, [r1, #0x2c]          @ 020CD460 fc02d1e1
    cmp      r0, #0                   @ 020CD464 000050e3
    beq      loc_020CD47C             @ 020CD468 0300000a
    sub      r2, r0, #1               @ 020CD46C 012040e2
loc_020CD470:
    mov      r0, r4                   @ 020CD470 0400a0e1
    strh     r2, [r1, #0x2c]          @ 020CD474 bc22c1e1
    b        loc_020CD494             @ 020CD478 050000ea
loc_020CD47C:
    ldrsh    r0, [r1, #0x2e]          @ 020CD47C fe02d1e1
    cmp      r0, #0                   @ 020CD480 000050e3
    beq      loc_020CD61C             @ 020CD484 6400000a
    sub      r2, r0, #1               @ 020CD488 012040e2
loc_020CD48C:
    mov      r0, r4                   @ 020CD48C 0400a0e1
    strh     r2, [r1, #0x2e]          @ 020CD490 be22c1e1
loc_020CD494:
    bl       sub_0208C2DC             @ 020CD494 90fbfeeb
    mov      r0, r4                   @ 020CD498 0400a0e1
    bl       sub_0208C1D4             @ 020CD49C 4cfbfeeb
    ldr      r0, [sb]                 @ 020CD4A0 000099e5
    add      r0, r0, #0x300           @ 020CD4A4 030c80e2
    ldrsh    r1, [r0, #0x2a]          @ 020CD4A8 fa12d0e1
    add      r1, r1, #1               @ 020CD4AC 011081e2
    strh     r1, [r0, #0x2a]          @ 020CD4B0 ba12c0e1
    b        loc_020CD61C             @ 020CD4B4 580000ea
loc_020CD4B8:
    bl       thunk_0207A3E0           @ 020CD4B8 c8b3feeb
    tst      r0, #0x80                @ 020CD4BC 800010e3
    beq      loc_020CD500             @ 020CD4C0 0e00000a
    ldr      r1, [sb]                 @ 020CD4C4 001099e5
    sub      r0, sl, #1               @ 020CD4C8 01004ae2
    add      r1, r1, #0x300           @ 020CD4CC 031c81e2
    ldrsh    r2, [r1, #0x2c]          @ 020CD4D0 fc22d1e1
    cmp      r2, r0                   @ 020CD4D4 000052e1
    bge      loc_020CD4E4             @ 020CD4D8 010000aa
    add      r2, r2, #1               @ 020CD4DC 012082e2
    b        loc_020CD470             @ 020CD4E0 e2ffffea
loc_020CD4E4:
    ldrsh    r0, [r1, #0x30]          @ 020CD4E4 f003d1e1
    ldrsh    r2, [r1, #0x2e]          @ 020CD4E8 fe22d1e1
    sub      r0, r0, #4               @ 020CD4EC 040040e2
    cmp      r2, r0                   @ 020CD4F0 000052e1
    bge      loc_020CD61C             @ 020CD4F4 480000aa
    add      r2, r2, #1               @ 020CD4F8 012082e2
    b        loc_020CD48C             @ 020CD4FC e2ffffea
loc_020CD500:
    bl       thunk_0207A3E0           @ 020CD500 b6b3feeb
    tst      r0, #0x20                @ 020CD504 200010e3
    beq      loc_020CD578             @ 020CD508 1a00000a
    ldr      r0, [sb]                 @ 020CD50C 000099e5
    add      r0, r0, #0x300           @ 020CD510 030c80e2
    ldrsh    r2, [r0, #0x2c]          @ 020CD514 fc22d0e1
    ldrsh    r1, [r0, #0x2e]          @ 020CD518 fe12d0e1
    adds     r1, r2, r1               @ 020CD51C 011092e0
    beq      loc_020CD61C             @ 020CD520 3d00000a
    strh     r4, [r0, #0x2c]          @ 020CD524 bc42c0e1
    ldr      r0, [sb]                 @ 020CD528 000099e5
    add      r0, r0, #0x300           @ 020CD52C 030c80e2
    ldrsh    r1, [r0, #0x2e]          @ 020CD530 fe12d0e1
    sub      r1, r1, #4               @ 020CD534 041041e2
    strh     r1, [r0, #0x2e]          @ 020CD538 be12c0e1
    ldr      r0, [sb]                 @ 020CD53C 000099e5
    add      r0, r0, #0x300           @ 020CD540 030c80e2
    ldrsh    r1, [r0, #0x2e]          @ 020CD544 fe12d0e1
    cmp      r1, #0                   @ 020CD548 000051e3
    strhlt   r4, [r0, #0x2e]          @ 020CD54C be42c0b1
loc_020CD550:
    ldr      r0, [sb]                 @ 020CD550 000099e5
    add      r1, r0, #0x300           @ 020CD554 031c80e2
    ldrsh    r2, [r1, #0x2a]          @ 020CD558 fa22d1e1
    mov      r0, r4                   @ 020CD55C 0400a0e1
    add      r2, r2, #1               @ 020CD560 012082e2
    strh     r2, [r1, #0x2a]          @ 020CD564 ba22c1e1
    bl       sub_0208C2DC             @ 020CD568 5bfbfeeb
    mov      r0, r4                   @ 020CD56C 0400a0e1
    bl       sub_0208C1D4             @ 020CD570 17fbfeeb
    b        loc_020CD61C             @ 020CD574 280000ea
loc_020CD578:
    bl       thunk_0207A3E0           @ 020CD578 98b3feeb
    tst      r0, #0x10                @ 020CD57C 100010e3
    beq      loc_020CD5F0             @ 020CD580 1a00000a
    ldr      r0, [sb]                 @ 020CD584 000099e5
    add      r0, r0, #0x300           @ 020CD588 030c80e2
    ldrsh    r1, [r0, #0x30]          @ 020CD58C f013d0e1
    ldrsh    r3, [r0, #0x2c]          @ 020CD590 fc32d0e1
    ldrsh    r2, [r0, #0x2e]          @ 020CD594 fe22d0e1
    sub      r1, r1, #1               @ 020CD598 011041e2
    add      r2, r3, r2               @ 020CD59C 022083e0
    cmp      r2, r1                   @ 020CD5A0 010052e1
    bge      loc_020CD61C             @ 020CD5A4 1c0000aa
    sub      r1, sl, #1               @ 020CD5A8 01104ae2
    strh     r1, [r0, #0x2c]          @ 020CD5AC bc12c0e1
    ldr      r0, [sb]                 @ 020CD5B0 000099e5
    add      r0, r0, #0x300           @ 020CD5B4 030c80e2
    ldrsh    r1, [r0, #0x30]          @ 020CD5B8 f013d0e1
    cmp      r1, #4                   @ 020CD5BC 040051e3
    ble      sub_020CD5EC             @ 020CD5C0 090000da
    ldrsh    r1, [r0, #0x2e]          @ 020CD5C4 fe12d0e1
    add      r1, r1, #4               @ 020CD5C8 041081e2
    strh     r1, [r0, #0x2e]          @ 020CD5CC be12c0e1
    ldr      r0, [sb]                 @ 020CD5D0 000099e5
    add      r0, r0, #0x300           @ 020CD5D4 030c80e2
    ldrsh    r2, [r0, #0x30]          @ 020CD5D8 f023d0e1
    ldrsh    r1, [r0, #0x2e]          @ 020CD5DC fe12d0e1
    sub      r2, r2, #4               @ 020CD5E0 042042e2
    cmp      r1, r2                   @ 020CD5E4 020051e1
    strhge   r2, [r0, #0x2e]          @ 020CD5E8 be22c0a1

@ ======================================================================
@ sub_020CD5EC  [arm]  addr=0x020CD5EC size=0x90  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0207A3C0, sub_020CA8EC, sub_020CD67C, sub_02023F68
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD5EC:
    .arm
    b        loc_020CD550             @ 020CD5EC d7ffffea
loc_020CD5F0:
    bl       thunk_0207A3C0           @ 020CD5F0 72b3feeb
    tst      r0, #1                   @ 020CD5F4 010010e3
    addne    r0, fp, #1               @ 020CD5F8 01008b12
    lslne    r0, r0, #0x10            @ 020CD5FC 0008a011
    asrne    fp, r0, #0x10            @ 020CD600 40b8a011
    bne      loc_020CD61C             @ 020CD604 0400001a
    bl       thunk_0207A3C0           @ 020CD608 6cb3feeb
    tst      r0, #2                   @ 020CD60C 020010e3
    addne    r0, r6, #1               @ 020CD610 01008612
    lslne    r0, r0, #0x10            @ 020CD614 0008a011
    asrne    r6, r0, #0x10            @ 020CD618 4068a011
loc_020CD61C:
    ldr      r1, [sb]                 @ 020CD61C 001099e5
    mov      r2, #0x28                @ 020CD620 2820a0e3
    add      r0, r1, #0x300           @ 020CD624 030c81e2
    ldrsh    r3, [r0, #0x2c]          @ 020CD628 fc32d0e1
    add      r0, r1, #0x8c            @ 020CD62C 8c0081e2
    mov      r1, #0x7c                @ 020CD630 7c10a0e3
    smulbb   r2, r3, r2               @ 020CD634 830262e1
    add      r2, r2, #0x18            @ 020CD638 182082e2
    bl       sub_020CA8EC             @ 020CD63C aaf4ffeb
    ldr      r7, [sb]                 @ 020CD640 007099e5
    add      r0, r7, #0x300           @ 020CD644 030c87e2
    ldrsh    r1, [r0, #0x30]          @ 020CD648 f013d0e1
    cmp      r1, #4                   @ 020CD64C 040051e3
    ble      sub_020CD67C             @ 020CD650 090000da
    ldrsh    r2, [r0, #0x2e]          @ 020CD654 fe22d0e1
    mov      r0, #0x8f                @ 020CD658 8f00a0e3
    sub      r1, r1, #4               @ 020CD65C 041041e2
    smulbb   r0, r2, r0               @ 020CD660 820060e1
    bl       sub_02023F68             @ 020CD664 3f5afdeb
    mov      r1, r0                   @ 020CD668 0010a0e1
    add      r0, r7, #0x90            @ 020CD66C 900087e2
    add      r2, r1, #4               @ 020CD670 042081e2
    mov      r1, #0xeb                @ 020CD674 eb10a0e3
    bl       sub_020CA8EC             @ 020CD678 9bf4ffeb

@ ======================================================================
@ sub_020CD67C  [arm]  addr=0x020CD67C size=0x16C  category=unknown
@   - Contains a loop
@   - Calls: sub_020CA964, sub_0208C2DC, sub_0208C1D4, sub_020CC99C, sub_020CD7E8, sub_020CBFC8, sub_020CA930, sub_020CBFF4 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD67C:
    .arm
    ldr      r1, [sb]                 @ 020CD67C 001099e5
    add      r0, r1, #0x300           @ 020CD680 030c81e2
    ldrsh    r0, [r0, #0x34]          @ 020CD684 f403d0e1
    cmp      r0, #0                   @ 020CD688 000050e3
    add      r0, r1, #0x94            @ 020CD68C 940081e2
    beq      loc_020CD69C             @ 020CD690 0100000a
    mov      r1, #0                   @ 020CD694 0010a0e3
    b        loc_020CD6A0             @ 020CD698 000000ea
loc_020CD69C:
    mov      r1, #1                   @ 020CD69C 0110a0e3
loc_020CD6A0:
    bl       sub_020CA964             @ 020CD6A0 aff4ffeb
    ldr      r0, [sb]                 @ 020CD6A4 000099e5
    add      r0, r0, #0x300           @ 020CD6A8 030c80e2
    ldrsh    r0, [r0, #0x2a]          @ 020CD6AC fa02d0e1
    cmp      r0, #0                   @ 020CD6B0 000050e3
    beq      loc_020CD80C             @ 020CD6B4 5400000a
    mov      r0, r4                   @ 020CD6B8 0400a0e1
    bl       sub_0208C2DC             @ 020CD6BC 06fbfeeb
    mov      r0, r4                   @ 020CD6C0 0400a0e1
    bl       sub_0208C1D4             @ 020CD6C4 c2fafeeb
    bl       sub_020CC99C             @ 020CD6C8 b3fcffeb
    ldr      r0, [sb]                 @ 020CD6CC 000099e5
    mov      r8, #0                   @ 020CD6D0 0080a0e3
    add      r0, r0, #0x300           @ 020CD6D4 030c80e2
    ldrsh    r7, [r0, #0x30]          @ 020CD6D8 f073d0e1
    cmp      r7, #4                   @ 020CD6DC 040057e3
    movgt    r7, #4                   @ 020CD6E0 0470a0c3
    cmp      r7, #0                   @ 020CD6E4 000057e3
    ble      sub_020CD7E8             @ 020CD6E8 3e0000da
loc_020CD6EC:
    ldr      r0, [sb]                 @ 020CD6EC 000099e5
    add      r0, r0, #0x300           @ 020CD6F0 030c80e2
    ldrsh    r0, [r0, #0x2e]          @ 020CD6F4 fe02d0e1
    add      r0, r0, r8               @ 020CD6F8 080080e0
    lsl      r0, r0, #0x10            @ 020CD6FC 0008a0e1
    asr      r0, r0, #0x10            @ 020CD700 4008a0e1
    bl       sub_020CBFC8             @ 020CD704 2ffaffeb
    cmp      r0, #0                   @ 020CD708 000050e3
    ldr      r0, [sb]                 @ 020CD70C 000099e5
    beq      loc_020CD740             @ 020CD710 0a00000a
    add      sl, r8, #4               @ 020CD714 04a088e2
    add      r0, r0, #0x6c            @ 020CD718 6c0080e2
    mov      r1, r5                   @ 020CD71C 0510a0e1
    add      r0, r0, sl, lsl #2       @ 020CD720 0a0180e0
    bl       sub_020CA964             @ 020CD724 8ef4ffeb
    ldr      r0, [sb]                 @ 020CD728 000099e5
    mov      r1, r5                   @ 020CD72C 0510a0e1
loc_020CD730:
    add      r0, r0, #0x6c            @ 020CD730 6c0080e2
    add      r0, r0, sl, lsl #2       @ 020CD734 0a0180e0
    bl       sub_020CA930             @ 020CD738 7cf4ffeb
    b        loc_020CD79C             @ 020CD73C 160000ea
loc_020CD740:
    add      r0, r0, #0x300           @ 020CD740 030c80e2
    ldrsh    r0, [r0, #0x2e]          @ 020CD744 fe02d0e1
    add      r0, r0, r8               @ 020CD748 080080e0
    lsl      r0, r0, #0x10            @ 020CD74C 0008a0e1
    asr      r0, r0, #0x10            @ 020CD750 4008a0e1
    bl       sub_020CBFF4             @ 020CD754 26faffeb
    cmp      r0, #0                   @ 020CD758 000050e3
    beq      loc_020CD784             @ 020CD75C 0800000a
    ldr      r0, [sb]                 @ 020CD760 000099e5
    add      sl, r8, #4               @ 020CD764 04a088e2
    add      r0, r0, #0x6c            @ 020CD768 6c0080e2
    mov      r1, r5                   @ 020CD76C 0510a0e1
    add      r0, r0, sl, lsl #2       @ 020CD770 0a0180e0
    bl       sub_020CA964             @ 020CD774 7af4ffeb
    ldr      r0, [sb]                 @ 020CD778 000099e5
    mov      r1, r4                   @ 020CD77C 0410a0e1
    b        loc_020CD730             @ 020CD780 eaffffea
loc_020CD784:
    ldr      r1, [sb]                 @ 020CD784 001099e5
    add      r0, r8, #4               @ 020CD788 040088e2
    add      r2, r1, #0x6c            @ 020CD78C 6c2081e2
    mov      r1, r4                   @ 020CD790 0410a0e1
    add      r0, r2, r0, lsl #2       @ 020CD794 000182e0
    bl       sub_020CA964             @ 020CD798 71f4ffeb
loc_020CD79C:
    ldr      r0, [sb]                 @ 020CD79C 000099e5
    add      r0, r0, #0x300           @ 020CD7A0 030c80e2
    ldrsh    r0, [r0, #0x2e]          @ 020CD7A4 fe02d0e1
    add      r0, r0, r8               @ 020CD7A8 080080e0
    lsl      r0, r0, #0x10            @ 020CD7AC 0008a0e1
    asr      r0, r0, #0x10            @ 020CD7B0 4008a0e1
    bl       sub_020CBF94             @ 020CD7B4 f6f9ffeb
    bl       sub_020CBEF0             @ 020CD7B8 ccf9ffeb
    ldr      r1, [sb]                 @ 020CD7BC 001099e5
    mov      r2, r0                   @ 020CD7C0 0020a0e1
    add      r0, r1, #0x6c            @ 020CD7C4 6c0081e2
    add      r0, r0, r8, lsl #2       @ 020CD7C8 080180e0
    sub      r1, r2, #1               @ 020CD7CC 011042e2
    bl       sub_020CA930             @ 020CD7D0 56f4ffeb
    add      r0, r8, #1               @ 020CD7D4 010088e2
    lsl      r0, r0, #0x10            @ 020CD7D8 0008a0e1
    cmp      r7, r0, asr #16          @ 020CD7DC 400857e1
    asr      r8, r0, #0x10            @ 020CD7E0 4088a0e1
    bgt      loc_020CD6EC             @ 020CD7E4 c0ffffca

@ ======================================================================
@ sub_020CD7E8  [arm]  addr=0x020CD7E8 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208C1D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD7E8:
    .arm
    ldr      r1, [pc, #0x70]          @ 020CD7E8 70109fe5
    mov      r3, #0                   @ 020CD7EC 0030a0e3
    ldr      r0, [r1]                 @ 020CD7F0 000091e5
    sub      r2, r3, #3               @ 020CD7F4 032043e2
    add      r0, r0, #0x300           @ 020CD7F8 030c80e2
    strh     r3, [r0, #0x2a]          @ 020CD7FC ba32c0e1
    ldr      r0, [r1]                 @ 020CD800 000091e5
    add      r0, r0, #0x300           @ 020CD804 030c80e2
    strh     r2, [r0, #0x32]          @ 020CD808 b223c0e1
loc_020CD80C:
    cmp      r6, #0                   @ 020CD80C 000056e3
    beq      loc_020CD834             @ 020CD810 0700000a
    ldr      r0, [sb]                 @ 020CD814 000099e5
    mvn      r2, #0                   @ 020CD818 0020e0e3
    add      r1, r0, #0x300           @ 020CD81C 031c80e2
    mov      r0, #2                   @ 020CD820 0200a0e3
    strh     r2, [r1, #0x32]          @ 020CD824 b223c1e1
    bl       sub_0208C1D4             @ 020CD828 69fafeeb
    add      sp, sp, #0x6c            @ 020CD82C 6cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CD830 f08fbde8
loc_020CD834:
    cmp      fp, #0                   @ 020CD834 00005be3
    addeq    sp, sp, #0x6c            @ 020CD838 6cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CD83C f08fbd08
    ldr      r0, [sb]                 @ 020CD840 000099e5
    mvn      r2, #1                   @ 020CD844 0120e0e3
    add      r1, r0, #0x300           @ 020CD848 031c80e2
    mov      r0, #1                   @ 020CD84C 0100a0e3
    strh     r2, [r1, #0x32]          @ 020CD850 b223c1e1
    bl       sub_0208C1D4             @ 020CD854 5efafeeb
    add      sp, sp, #0x6c            @ 020CD858 6cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CD85C f08fbde8
    .word    0x0223AFF0          @ 020CD860
    .word    0x02140C1C          @ 020CD864
    .word    0x00000BA4          @ 020CD868
    .word    0x00000BA5          @ 020CD86C
    .word    0x00000BA6          @ 020CD870

@ ======================================================================
@ sub_020CD874  [arm]  addr=0x020CD874 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD874:
    .arm
    ldr      r2, [pc, #0x28]          @ 020CD874 28209fe5
    mov      r0, #0                   @ 020CD878 0000a0e3
    ldr      r3, [r2]                 @ 020CD87C 003092e5
    ldr      ip, [pc, #0x20]          @ 020CD880 20c09fe5 | func pointer
    strh     r0, [r3, #0x66]          @ 020CD884 b606c3e1
    ldr      r3, [r2]                 @ 020CD888 003092e5
    mov      r1, #4                   @ 020CD88C 0410a0e3
    strh     r0, [r3, #0x64]          @ 020CD890 b406c3e1
    ldr      r3, [r2]                 @ 020CD894 003092e5
    strh     r0, [r3, #0x68]          @ 020CD898 b806c3e1
    ldr      r2, [r2]                 @ 020CD89C 002092e5
    bx       ip                       @ 020CD8A0 1cff2fe1
    .word    0x0223AFF0          @ 020CD8A4
    .word    0x020CA784          @ 020CD8A8 | func pointer -> sub_020CA784

@ ======================================================================
@ sub_020CD8AC  [arm]  addr=0x020CD8AC size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_02089218, sub_020CA888
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD8AC:
    .arm
    push     {r4, lr}                 @ 020CD8AC 10402de9
    ldr      r4, [pc, #0x44]          @ 020CD8B0 44409fe5
    ldr      r1, [r4]                 @ 020CD8B4 001094e5
    ldrsh    r0, [r1, #0x64]          @ 020CD8B8 f406d1e1
    cmp      r0, #0                   @ 020CD8BC 000050e3
    beq      loc_020CD8E4             @ 020CD8C0 0700000a
    add      r0, r1, #0x14            @ 020CD8C4 140081e2
    bl       sub_020892D0             @ 020CD8C8 80eefeeb
    ldr      r0, [r4]                 @ 020CD8CC 000094e5
    add      r0, r0, #0x14            @ 020CD8D0 140080e2
    bl       sub_02089218             @ 020CD8D4 4feefeeb
    ldr      r0, [r4]                 @ 020CD8D8 000094e5
    mov      r1, #0                   @ 020CD8DC 0010a0e3
    strh     r1, [r0, #0x64]          @ 020CD8E0 b416c0e1
loc_020CD8E4:
    ldr      r1, [pc, #0x10]          @ 020CD8E4 10109fe5
    mov      r0, #0                   @ 020CD8E8 0000a0e3
    ldr      r2, [r1]                 @ 020CD8EC 002091e5
    mov      r1, #4                   @ 020CD8F0 0410a0e3
    bl       sub_020CA888             @ 020CD8F4 e3f3ffeb
    pop      {r4, pc}                 @ 020CD8F8 1080bde8
    .word    0x0223AFF0          @ 020CD8FC

@ ======================================================================
@ sub_020CD900  [arm]  addr=0x020CD900 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD900:
    .arm
    ldr      r1, [pc, #0x14]          @ 020CD900 14109fe5
    mov      r3, #0x64                @ 020CD904 6430a0e3
    ldr      r2, [r1]                 @ 020CD908 002091e5
    strh     r3, [r2, #0x66]          @ 020CD90C b636c2e1
    ldr      r1, [r1]                 @ 020CD910 001091e5
    strh     r0, [r1, #0x6a]          @ 020CD914 ba06c1e1
    bx       lr                       @ 020CD918 1eff2fe1
    .word    0x0223AFF0          @ 020CD91C

@ ======================================================================
@ sub_020CD920  [arm]  addr=0x020CD920 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CBF94
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD920:
    .arm
    push     {r3, lr}                 @ 020CD920 08402de9
    bl       sub_020CBF94             @ 020CD924 9af9ffeb
    ldr      r1, [pc, #0x14]          @ 020CD928 14109fe5
    mov      r2, #1                   @ 020CD92C 0120a0e3
    ldr      r3, [r1]                 @ 020CD930 003091e5
    strh     r0, [r3, #0x6a]          @ 020CD934 ba06c3e1
    ldr      r0, [r1]                 @ 020CD938 000091e5
    strh     r2, [r0, #0x68]          @ 020CD93C b826c0e1
    pop      {r3, pc}                 @ 020CD940 0880bde8
    .word    0x0223AFF0          @ 020CD944

@ ======================================================================
@ format_020CD948  [arm]  addr=0x020CD948 size=0x60  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, format_020CBE58, sub_0208927C, sub_020892A4
@   - Called from 1 known site(s)
@ ======================================================================
format_020CD948:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CD948 f04f2de9
    sub      sp, sp, #0x4c            @ 020CD94C 4cd04de2
    ldr      r6, [pc, #0x438]         @ 020CD950 38649fe5
    add      fp, sp, #0x2c            @ 020CD954 2cb08de2
    ldr      r0, [r6]                 @ 020CD958 000096e5
    mov      r5, #0                   @ 020CD95C 0050a0e3
    add      r0, r0, #0x14            @ 020CD960 140080e2
    bl       sub_020892D0             @ 020CD964 59eefeeb
    ldr      r0, [r6]                 @ 020CD968 000096e5
    ldrsh    r0, [r0, #0x6a]          @ 020CD96C fa06d0e1
    bl       format_020CBE58          @ 020CD970 38f9ffeb
    mov      r4, r5                   @ 020CD974 0540a0e1
    ldr      r7, [r6]                 @ 020CD978 007096e5
    mvn      r1, #0                   @ 020CD97C 0010e0e3
    str      r1, [sp]                 @ 020CD980 00108de5
    str      r0, [sp, #4]             @ 020CD984 04008de5
    add      r0, r7, #0x14            @ 020CD988 140087e2
    mov      r1, #0x48                @ 020CD98C 4810a0e3
    mov      r2, #8                   @ 020CD990 0820a0e3
    mov      r3, r4                   @ 020CD994 0430a0e1
    bl       sub_0208927C             @ 020CD998 37eefeeb
    add      r0, r7, #0x14            @ 020CD99C 140087e2
    bl       sub_020892A4             @ 020CD9A0 3feefeeb
    mov      sl, r5                   @ 020CD9A4 05a0a0e1

@ ======================================================================
@ sub_020CD9A8  [arm]  addr=0x020CD9A8 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA964, sub_020CD9A8, sub_020D6118
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD9A8:
    .arm
    ldr      r0, [r6]                 @ 020CD9A8 000096e5
    mov      r1, sl                   @ 020CD9AC 0a10a0e1
    add      r0, r0, r4, lsl #2       @ 020CD9B0 040180e0
    bl       sub_020CA964             @ 020CD9B4 eaf3ffeb
    add      r0, r4, #1               @ 020CD9B8 010084e2
    lsl      r0, r0, #0x10            @ 020CD9BC 0008a0e1
    asr      r4, r0, #0x10            @ 020CD9C0 4048a0e1
    cmp      r4, #4                   @ 020CD9C4 040054e3
    blt      sub_020CD9A8             @ 020CD9C8 f6ffffba
    ldr      r4, [pc, #0x3bc]         @ 020CD9CC bc439fe5
    ldr      r0, [r4]                 @ 020CD9D0 000094e5
    ldrsh    r0, [r0, #0x6a]          @ 020CD9D4 fa06d0e1
    bl       sub_020D6118             @ 020CD9D8 ce2100eb
    cmp      r0, #0                   @ 020CD9DC 000050e3
    beq      loc_020CDAF0             @ 020CD9E0 4200000a
    mov      r7, sl                   @ 020CD9E4 0a70a0e1
    add      r6, sp, #0x3c            @ 020CD9E8 3c608de2

@ ======================================================================
@ sub_020CD9EC  [arm]  addr=0x020CD9EC size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CBFB0, sub_020CD9EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CD9EC:
    .arm
    ldr      r0, [r4]                 @ 020CD9EC 000094e5
    mov      r1, r7                   @ 020CD9F0 0710a0e1
    ldrsh    r0, [r0, #0x6a]          @ 020CD9F4 fa06d0e1
    bl       sub_020CBFB0             @ 020CD9F8 6cf9ffeb
    lsl      r1, r7, #1               @ 020CD9FC 8710a0e1
    strh     r0, [r6, r1]             @ 020CDA00 b10086e1
    ldrsh    r0, [r6, r1]             @ 020CDA04 f10096e1
    cmp      r0, #0                   @ 020CDA08 000050e3
    addge    r0, sl, #1               @ 020CDA0C 01008aa2
    lslge    r0, r0, #0x10            @ 020CDA10 0008a0a1
    asrge    sl, r0, #0x10            @ 020CDA14 40a8a0a1
    add      r0, r7, #1               @ 020CDA18 010087e2
    lsl      r0, r0, #0x10            @ 020CDA1C 0008a0e1
    asr      r7, r0, #0x10            @ 020CDA20 4078a0e1
    cmp      r7, #8                   @ 020CDA24 080057e3
    blt      sub_020CD9EC             @ 020CDA28 efffffba
    sub      r0, sl, #4               @ 020CDA2C 04004ae2
    lsl      r0, r0, #0x10            @ 020CDA30 0008a0e1
    asrs     sl, r0, #0x10            @ 020CDA34 40a8b0e1
    movmi    sl, #0                   @ 020CDA38 00a0a043
    add      r0, sp, #0x3c            @ 020CDA3C 3c008de2
    ldr      r4, [pc, #0x348]         @ 020CDA40 48439fe5
    mov      sb, #0                   @ 020CDA44 0090a0e3
    add      r8, r0, sl, lsl #1       @ 020CDA48 8a8080e0
    mvn      r6, #0                   @ 020CDA4C 0060e0e3
    mov      fp, #0x40                @ 020CDA50 40b0a0e3

@ ======================================================================
@ sub_020CDA54  [arm]  addr=0x020CDA54 size=0xD0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CBE7C, sub_0208927C, sub_020892A4, sub_020CA964, sub_020CA930, sub_020CDA54, sub_020D63D4, sub_020D5EC8 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CDA54:
    .arm
    lsl      r0, sb, #1               @ 020CDA54 8900a0e1
    ldrsh    r0, [r0, r8]             @ 020CDA58 f80090e1
    cmp      r0, #0                   @ 020CDA5C 000050e3
    bge      loc_020CDA6C             @ 020CDA60 010000aa
    cmp      sb, #0                   @ 020CDA64 000059e3
    bne      loc_020CDAD4             @ 020CDA68 1900001a
loc_020CDA6C:
    ldr      r0, [r4]                 @ 020CDA6C 000094e5
    add      r1, sl, sb               @ 020CDA70 09108ae0
    ldrsh    r0, [r0, #0x6a]          @ 020CDA74 fa06d0e1
    lsl      r2, r1, #0x10            @ 020CDA78 0128a0e1
    mov      r1, sb                   @ 020CDA7C 0910a0e1
    asr      r2, r2, #0x10            @ 020CDA80 4228a0e1
    bl       sub_020CBE7C             @ 020CDA84 fcf8ffeb
    ldr      r7, [r4]                 @ 020CDA88 007094e5
    lsl      r2, sb, #5               @ 020CDA8C 8922a0e1
    str      r6, [sp]                 @ 020CDA90 00608de5
    str      r0, [sp, #4]             @ 020CDA94 04008de5
    mov      r1, fp                   @ 020CDA98 0b10a0e1
    add      r0, r7, #0x14            @ 020CDA9C 140087e2
    add      r2, r2, #0x38            @ 020CDAA0 382082e2
    mov      r3, r5                   @ 020CDAA4 0530a0e1
    bl       sub_0208927C             @ 020CDAA8 f3edfeeb
    add      r0, r7, #0x14            @ 020CDAAC 140087e2
    bl       sub_020892A4             @ 020CDAB0 fbedfeeb
    ldr      r0, [r4]                 @ 020CDAB4 000094e5
    mov      r1, #1                   @ 020CDAB8 0110a0e3
    add      r0, r0, sb, lsl #2       @ 020CDABC 090180e0
    bl       sub_020CA964             @ 020CDAC0 a7f3ffeb
    ldr      r0, [r4]                 @ 020CDAC4 000094e5
    mov      r1, #3                   @ 020CDAC8 0310a0e3
    add      r0, r0, sb, lsl #2       @ 020CDACC 090180e0
    bl       sub_020CA930             @ 020CDAD0 96f3ffeb
loc_020CDAD4:
    add      r0, sb, #1               @ 020CDAD4 010089e2
    lsl      r0, r0, #0x10            @ 020CDAD8 0008a0e1
    asr      sb, r0, #0x10            @ 020CDADC 4098a0e1
    cmp      sb, #4                   @ 020CDAE0 040059e3
    blt      sub_020CDA54             @ 020CDAE4 daffffba
    add      sp, sp, #0x4c            @ 020CDAE8 4cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CDAEC f08fbde8
loc_020CDAF0:
    ldr      r0, [r4]                 @ 020CDAF0 000094e5
    mov      r1, sl                   @ 020CDAF4 0a10a0e1
    ldrsh    r0, [r0, #0x6a]          @ 020CDAF8 fa06d0e1
    bl       sub_020D63D4             @ 020CDAFC 342200eb
    mov      r8, r0                   @ 020CDB00 0080a0e1
    bl       sub_020D5EC8             @ 020CDB04 ef2000eb
    ldr      r0, [r4]                 @ 020CDB08 000094e5
    ldrsh    r0, [r0, #0x6a]          @ 020CDB0C fa06d0e1
    bl       sub_020D5F58             @ 020CDB10 102100eb
    mov      r6, r0                   @ 020CDB14 0060a0e1
    str      sl, [sp, #8]             @ 020CDB18 08a08de5
    mov      sb, sl                   @ 020CDB1C 0a90a0e1
    add      r4, sp, #0x1c            @ 020CDB20 1c408de2

@ ======================================================================
@ sub_020CDB24  [arm]  addr=0x020CDB24 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CDB54, event_flag_test
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CDB24:
    .arm
    add      r7, r6, sb               @ 020CDB24 097086e0
    add      r0, r6, sb, lsl #2       @ 020CDB28 090186e0
    ldr      r0, [r0, #0xe8]          @ 020CDB2C e80090e5
    ldrsb    r2, [r7, #0xc0]          @ 020CDB30 d02cd7e1
    lsl      r1, sb, #1               @ 020CDB34 8910a0e1
    cmp      r0, #0                   @ 020CDB38 000050e3
    strh     r2, [fp, r1]             @ 020CDB3C b1208be1
    strhlt   r5, [r4, r1]             @ 020CDB40 b15084b1
    blt      sub_020CDB54             @ 020CDB44 020000ba
    bl       event_flag_test          @ 020CDB48 637dffeb
    lsl      r1, sb, #1               @ 020CDB4C 8910a0e1
    strh     r0, [r4, r1]             @ 020CDB50 b10084e1

@ ======================================================================
@ sub_020CDB54  [arm]  addr=0x020CDB54 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CDB24, sub_020D5F04
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CDB54:
    .arm
    ldrsb    r0, [r7, #0xc0]          @ 020CDB54 d00cd7e1
    add      r7, sp, #0x2c            @ 020CDB58 2c708de2
    cmp      r0, #0                   @ 020CDB5C 000050e3
    addge    r0, sl, #1               @ 020CDB60 01008aa2
    lslge    r0, r0, #0x10            @ 020CDB64 0008a0a1
    asrge    sl, r0, #0x10            @ 020CDB68 40a8a0a1
    add      r0, sb, #1               @ 020CDB6C 010089e2
    lsl      r0, r0, #0x10            @ 020CDB70 0008a0e1
    asr      sb, r0, #0x10            @ 020CDB74 4098a0e1
    cmp      sb, #8                   @ 020CDB78 080059e3
    blt      sub_020CDB24             @ 020CDB7C e8ffffba
    bl       sub_020D5F04             @ 020CDB80 df2000eb
    mov      sb, #1                   @ 020CDB84 0190a0e3
    mov      r3, #0                   @ 020CDB88 0030a0e3
    add      r1, sp, #0x1c            @ 020CDB8C 1c108de2

@ ======================================================================
@ sub_020CDB90  [arm]  addr=0x020CDB90 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CDBC4, sub_020CDB90
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CDB90:
    .arm
    lsl      r2, r3, #1               @ 020CDB90 8320a0e1
    ldrsh    r0, [r7, r2]             @ 020CDB94 f20097e1
    cmp      r0, #0                   @ 020CDB98 000050e3
    blt      sub_020CDBC4             @ 020CDB9C 080000ba
    cmp      r0, r8                   @ 020CDBA0 080050e1
    ldrshle  r0, [r1, r2]             @ 020CDBA4 f20091d1
    cmple    r0, #0                   @ 020CDBA8 000050d3
    add      r0, r3, #1               @ 020CDBAC 010083e2
    lsl      r0, r0, #0x10            @ 020CDBB0 0008a0e1
    asr      r3, r0, #0x10            @ 020CDBB4 4038a0e1
    moveq    sb, #0                   @ 020CDBB8 0090a003
    cmp      r3, #8                   @ 020CDBBC 080053e3
    blt      sub_020CDB90             @ 020CDBC0 f2ffffba

@ ======================================================================
@ sub_020CDBC4  [arm]  addr=0x020CDBC4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CDBC4:
    .arm
    cmp      sb, #0                   @ 020CDBC4 000059e3
    add      r2, sp, #0x2c            @ 020CDBC8 2c208de2
    mov      r1, #0                   @ 020CDBCC 0010a0e3
    bne      loc_020CDC00             @ 020CDBD0 0a00001a
    mov      r3, r1                   @ 020CDBD4 0130a0e1

@ ======================================================================
@ sub_020CDBD8  [arm]  addr=0x020CDBD8 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CDBD8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CDBD8:
    .arm
    lsl      r0, r3, #1               @ 020CDBD8 8300a0e1
    ldrsh    r0, [r2, r0]             @ 020CDBDC f00092e1
    cmp      r8, r0                   @ 020CDBE0 000058e1
    add      r0, r3, #1               @ 020CDBE4 010083e2
    lsl      r0, r0, #0x10            @ 020CDBE8 0008a0e1
    moveq    r1, r3                   @ 020CDBEC 0310a001
    asr      r3, r0, #0x10            @ 020CDBF0 4038a0e1
    cmp      r3, #8                   @ 020CDBF4 080053e3
    blt      sub_020CDBD8             @ 020CDBF8 f6ffffba
    b        loc_020CDC2C             @ 020CDBFC 0a0000ea
loc_020CDC00:
    mov      r4, r1                   @ 020CDC00 0140a0e1
    add      r3, r8, #1               @ 020CDC04 013088e2

@ ======================================================================
@ sub_020CDC08  [arm]  addr=0x020CDC08 size=0x18C  category=unknown
@   - Contains a loop
@   - Calls: sub_020CDC08, sub_020CBE7C, sub_0208927C, sub_020892A4, sub_020CA964, sub_020D5F70, sub_020CA930
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CDC08:
    .arm
    lsl      r0, r4, #1               @ 020CDC08 8400a0e1
    ldrsh    r0, [r2, r0]             @ 020CDC0C f00092e1
    cmp      r3, r0                   @ 020CDC10 000053e1
    add      r0, r4, #1               @ 020CDC14 010084e2
    lsl      r0, r0, #0x10            @ 020CDC18 0008a0e1
    moveq    r1, r4                   @ 020CDC1C 0410a001
    asr      r4, r0, #0x10            @ 020CDC20 4048a0e1
    cmp      r4, #8                   @ 020CDC24 080054e3
    blt      sub_020CDC08             @ 020CDC28 f6ffffba
loc_020CDC2C:
    cmp      sl, #4                   @ 020CDC2C 04005ae3
    movgt    sl, #4                   @ 020CDC30 04a0a0c3
    cmp      r1, #3                   @ 020CDC34 030051e3
    subge    r1, r1, #3               @ 020CDC38 031041a2
    lslge    r1, r1, #0x10            @ 020CDC3C 0118a0a1
    asrge    r1, r1, #0x10            @ 020CDC40 4118a0a1
    strge    r1, [sp, #8]             @ 020CDC44 08108da5
    add      r0, sp, #0x2c            @ 020CDC48 2c008de2
    cmp      sl, #0                   @ 020CDC4C 00005ae3
    mov      r5, #0                   @ 020CDC50 0050a0e3
    addle    sp, sp, #0x4c            @ 020CDC54 4cd08dd2
    pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CDC58 f08fbdd8
    add      r1, r8, sb               @ 020CDC5C 091088e0
    str      r1, [sp, #0xc]           @ 020CDC60 0c108de5
    ldr      r1, [sp, #8]             @ 020CDC64 08109de5
    add      r2, sp, #0x1c            @ 020CDC68 1c208de2
    add      r1, r2, r1, lsl #1       @ 020CDC6C 811082e0
    str      r1, [sp, #0x18]          @ 020CDC70 18108de5
    ldr      r1, [sp, #8]             @ 020CDC74 08109de5
    ldr      r6, [pc, #0x110]         @ 020CDC78 10619fe5
    add      r0, r0, r1, lsl #1       @ 020CDC7C 810080e0
    str      r0, [sp, #0x10]          @ 020CDC80 10008de5
    mvn      r0, #0                   @ 020CDC84 0000e0e3
    add      fp, r8, #1               @ 020CDC88 01b088e2
    str      r0, [sp, #0x14]          @ 020CDC8C 14008de5
loc_020CDC90:
    ldr      r0, [sp, #0x10]          @ 020CDC90 10009de5
    lsl      r1, r5, #1               @ 020CDC94 8510a0e1
    ldrsh    r4, [r1, r0]             @ 020CDC98 f04091e1
    ldr      r0, [sp, #0xc]           @ 020CDC9C 0c009de5
    cmp      r4, r0                   @ 020CDCA0 000054e1
    bgt      loc_020CDCF8             @ 020CDCA4 130000ca
    ldr      r0, [r6]                 @ 020CDCA8 000096e5
    ldr      r2, [sp, #8]             @ 020CDCAC 08209de5
    ldrsh    r0, [r0, #0x6a]          @ 020CDCB0 fa06d0e1
    add      r2, r2, r5               @ 020CDCB4 052082e0
    lsl      r2, r2, #0x10            @ 020CDCB8 0228a0e1
    mov      r1, r5                   @ 020CDCBC 0510a0e1
    asr      r2, r2, #0x10            @ 020CDCC0 4228a0e1
    bl       sub_020CBE7C             @ 020CDCC4 6cf8ffeb
    ldr      r7, [r6]                 @ 020CDCC8 007096e5
    ldr      r2, [sp, #0x14]          @ 020CDCCC 14209de5
    mov      r1, #0x40                @ 020CDCD0 4010a0e3
    str      r2, [sp]                 @ 020CDCD4 00208de5
    lsl      r2, r5, #5               @ 020CDCD8 8522a0e1
    str      r0, [sp, #4]             @ 020CDCDC 04008de5
    add      r0, r7, #0x14            @ 020CDCE0 140087e2
    add      r2, r2, #0x38            @ 020CDCE4 382082e2
    mov      r3, #0                   @ 020CDCE8 0030a0e3
    bl       sub_0208927C             @ 020CDCEC 62edfeeb
    add      r0, r7, #0x14            @ 020CDCF0 140087e2
    bl       sub_020892A4             @ 020CDCF4 6aedfeeb
loc_020CDCF8:
    ldr      r0, [sp, #0x18]          @ 020CDCF8 18009de5
    lsl      r1, r5, #1               @ 020CDCFC 8510a0e1
    ldrsh    r0, [r1, r0]             @ 020CDD00 f00091e1
    cmp      r0, #0                   @ 020CDD04 000050e3
    beq      loc_020CDD28             @ 020CDD08 0600000a
    ldr      r0, [r6]                 @ 020CDD0C 000096e5
    mov      r1, #1                   @ 020CDD10 0110a0e3
    add      r0, r0, r5, lsl #2       @ 020CDD14 050180e0
    bl       sub_020CA964             @ 020CDD18 11f3ffeb
    ldr      r0, [r6]                 @ 020CDD1C 000096e5
    mov      r1, #3                   @ 020CDD20 0310a0e3
    b        loc_020CDD6C             @ 020CDD24 100000ea
loc_020CDD28:
    ldr      r7, [r6]                 @ 020CDD28 007096e5
    bl       sub_020D5F70             @ 020CDD2C 8f2000eb
    ldrsh    r1, [r7, #0x6a]          @ 020CDD30 fa16d7e1
    cmp      r1, r0                   @ 020CDD34 000051e1
    bne      loc_020CDD74             @ 020CDD38 0d00001a
    cmp      sb, #0                   @ 020CDD3C 000059e3
    bne      loc_020CDD50             @ 020CDD40 0200001a
    cmp      r8, r4                   @ 020CDD44 040058e1
    bne      loc_020CDD74             @ 020CDD48 0900001a
    b        loc_020CDD58             @ 020CDD4C 010000ea
loc_020CDD50:
    cmp      fp, r4                   @ 020CDD50 04005be1
    bne      loc_020CDD74             @ 020CDD54 0600001a
loc_020CDD58:
    add      r0, r7, r5, lsl #2       @ 020CDD58 050187e0
    mov      r1, #1                   @ 020CDD5C 0110a0e3
    bl       sub_020CA964             @ 020CDD60 fff2ffeb
    ldr      r0, [r6]                 @ 020CDD64 000096e5
    mov      r1, #4                   @ 020CDD68 0410a0e3
loc_020CDD6C:
    add      r0, r0, r5, lsl #2       @ 020CDD6C 050180e0
    bl       sub_020CA930             @ 020CDD70 eef2ffeb
loc_020CDD74:
    add      r0, r5, #1               @ 020CDD74 010085e2
    lsl      r0, r0, #0x10            @ 020CDD78 0008a0e1
    cmp      sl, r0, asr #16          @ 020CDD7C 40085ae1
    asr      r5, r0, #0x10            @ 020CDD80 4058a0e1
    bgt      loc_020CDC90             @ 020CDD84 c1ffffca
    add      sp, sp, #0x4c            @ 020CDD88 4cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CDD8C f08fbde8
    .word    0x0223AFF0          @ 020CDD90

@ ======================================================================
@ sub_020CDD94  [arm]  addr=0x020CDD94 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02088128, sub_02087A48, sub_020881FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CDD94:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020CDD94 f8432de9
    sub      sp, sp, #0x60            @ 020CDD98 60d04de2
    ldr      sb, [pc, #0x16c]         @ 020CDD9C 6c919fe5
    ldr      r1, [sb]                 @ 020CDDA0 001099e5
    ldrsh    r0, [r1, #0x66]          @ 020CDDA4 f606d1e1
    cmp      r0, #0x64                @ 020CDDA8 640050e3
    beq      loc_020CDDC0             @ 020CDDAC 0300000a
    cmp      r0, #0xc8                @ 020CDDB0 c80050e3
    beq      loc_020CDEE8             @ 020CDDB4 4b00000a
    add      sp, sp, #0x60            @ 020CDDB8 60d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020CDDBC f883bde8
loc_020CDDC0:
    mov      r5, #0x3e                @ 020CDDC0 3e50a0e3
    mov      r0, r5                   @ 020CDDC4 0500a0e1
    bl       thunk_02088128           @ 020CDDC8 d6e8feeb
    mov      r8, #0                   @ 020CDDCC 0080a0e3
    str      r8, [sp]                 @ 020CDDD0 00808de5
    mov      r4, #1                   @ 020CDDD4 0140a0e3
    str      r8, [sp, #4]             @ 020CDDD8 04808de5
    mov      r0, r4                   @ 020CDDDC 0400a0e1
    mov      r2, r5                   @ 020CDDE0 0520a0e1
    mov      r3, r8                   @ 020CDDE4 0830a0e1
    mov      r1, #3                   @ 020CDDE8 0310a0e3
    str      r8, [sp, #8]             @ 020CDDEC 08808de5
    bl       sub_02087A48             @ 020CDDF0 14e7feeb
    mov      r0, r5                   @ 020CDDF4 0500a0e1
    bl       sub_020881FC             @ 020CDDF8 ffe8feeb
    mov      r2, #0x61                @ 020CDDFC 6120a0e3
    mov      r1, #0x20                @ 020CDE00 2010a0e3
    mov      r0, #0x30                @ 020CDE04 3000a0e3
    ldr      r5, [pc, #0x104]         @ 020CDE08 04519fe5
    str      r2, [sp, #0xc]           @ 020CDE0C 0c208de5
    strb     r4, [sp, #0x25]          @ 020CDE10 2540cde5
    strb     r1, [sp, #0x24]          @ 020CDE14 2410cde5
    str      r0, [sp, #0x10]          @ 020CDE18 10008de5
    mov      r7, r8                   @ 020CDE1C 0870a0e1
    add      r6, sp, #0xc             @ 020CDE20 0c608de2

@ ======================================================================
@ format_020CDE24  [arm]  addr=0x020CDE24 size=0xF4  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020CA7D4, format_020CDE24, thunk_02088E5C, format_020CD948
@   - Called from 1 known site(s)
@ ======================================================================
format_020CDE24:
    .arm
    lsl      r0, r8, #5               @ 020CDE24 8802a0e1
    add      r0, r0, #0x48            @ 020CDE28 480080e2
    str      r0, [sp, #0x14]          @ 020CDE2C 14008de5
    str      r7, [sp]                 @ 020CDE30 00708de5
    str      r6, [sp, #4]             @ 020CDE34 04608de5
    ldr      r0, [sb]                 @ 020CDE38 000099e5
    mov      r1, r5                   @ 020CDE3C 0510a0e1
    mov      r2, r4                   @ 020CDE40 0420a0e1
    mov      r3, r4                   @ 020CDE44 0430a0e1
    add      r0, r0, r8, lsl #2       @ 020CDE48 080180e0
    bl       sub_020CA7D4             @ 020CDE4C 60f2ffeb
    add      r0, r8, #1               @ 020CDE50 010088e2
    lsl      r0, r0, #0x10            @ 020CDE54 0008a0e1
    asr      r8, r0, #0x10            @ 020CDE58 4088a0e1
    cmp      r8, #4                   @ 020CDE5C 040058e3
    blt      format_020CDE24          @ 020CDE60 efffffba
    ldr      r5, [pc, #0xa4]          @ 020CDE64 a4509fe5
    ldr      r8, [r5]                 @ 020CDE68 008095e5
    ldrsh    r0, [r8, #0x64]          @ 020CDE6C f406d8e1
    cmp      r0, #0                   @ 020CDE70 000050e3
    bne      loc_020CDECC             @ 020CDE74 1400001a
    mov      r6, #3                   @ 020CDE78 0360a0e3
    mov      r3, #0x20                @ 020CDE7C 2030a0e3
    mov      r2, #0x18                @ 020CDE80 1820a0e3
    add      r1, sp, #0x30            @ 020CDE84 30108de2
    add      r0, r8, #0x14            @ 020CDE88 140088e2
    str      r4, [sp, #0x30]          @ 020CDE8C 30408de5
    str      r4, [sp, #0x34]          @ 020CDE90 34408de5
    str      r7, [sp, #0x38]          @ 020CDE94 38708de5
    str      r4, [sp, #0x3c]          @ 020CDE98 3c408de5
    str      r4, [sp, #0x40]          @ 020CDE9C 40408de5
    str      r6, [sp, #0x44]          @ 020CDEA0 44608de5
    str      r4, [sp, #0x4c]          @ 020CDEA4 4c408de5
    str      r7, [sp, #0x48]          @ 020CDEA8 48708de5
    strh     r3, [sp, #0x50]          @ 020CDEAC b035cde1
    strh     r2, [sp, #0x52]          @ 020CDEB0 b225cde1
    strh     r7, [sp, #0x54]          @ 020CDEB4 b475cde1
    strh     r7, [sp, #0x56]          @ 020CDEB8 b675cde1
    strh     r7, [sp, #0x58]          @ 020CDEBC b875cde1
    bl       thunk_02088E5C           @ 020CDEC0 e5ebfeeb
    ldr      r0, [r5]                 @ 020CDEC4 000095e5
    strh     r4, [r0, #0x64]          @ 020CDEC8 b446c0e1
loc_020CDECC:
    bl       format_020CD948          @ 020CDECC 9dfeffeb
    ldr      r0, [pc, #0x38]          @ 020CDED0 38009fe5
    mov      r1, #0xc8                @ 020CDED4 c810a0e3
    ldr      r0, [r0]                 @ 020CDED8 000090e5
    add      sp, sp, #0x60            @ 020CDEDC 60d08de2
    strh     r1, [r0, #0x66]          @ 020CDEE0 b616c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020CDEE4 f883bde8
loc_020CDEE8:
    ldrsh    r0, [r1, #0x68]          @ 020CDEE8 f806d1e1
    cmp      r0, #0                   @ 020CDEEC 000050e3
    addeq    sp, sp, #0x60            @ 020CDEF0 60d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020CDEF4 f883bd08
    bl       format_020CD948          @ 020CDEF8 92feffeb
    ldr      r0, [sb]                 @ 020CDEFC 000099e5
    mov      r1, #0                   @ 020CDF00 0010a0e3
    strh     r1, [r0, #0x68]          @ 020CDF04 b816c0e1
    add      sp, sp, #0x60            @ 020CDF08 60d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020CDF0C f883bde8
    .word    0x0223AFF0          @ 020CDF10
    .word    0x00000BA4          @ 020CDF14

@ ======================================================================
@ display_020CDF18  [arm]  addr=0x020CDF18 size=0x40  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: task_create, mode_change, sub_020CDF68
@   - Called from 1 known site(s)
@ ======================================================================
display_020CDF18:
    .arm
    push     {r3, lr}                 @ 020CDF18 08402de9
    ldr      r0, [pc, #0x24]          @ 020CDF1C 24009fe5 | func pointer
    ldr      r1, [pc, #0x24]          @ 020CDF20 24109fe5
    bl       task_create              @ 020CDF24 40acfeeb
    ldr      r1, [pc, #0x20]          @ 020CDF28 20109fe5
    ldr      r2, [pc, #0x20]          @ 020CDF2C 20209fe5 | func pointer
    str      r0, [r1, #4]             @ 020CDF30 040081e5
    str      r2, [r0, #0x10]          @ 020CDF34 102080e5
    mov      r0, #0xf                 @ 020CDF38 0f00a0e3
    bl       mode_change              @ 020CDF3C f2d6feeb
    bl       sub_020CDF68             @ 020CDF40 080000eb
    pop      {r3, pc}                 @ 020CDF44 0880bde8
    .word    0x020CE08C          @ 020CDF48 | func pointer -> sub_020CE08C
    .word    0x00000203          @ 020CDF4C
    .word    0x0223B2F4          @ 020CDF50
    .word    0x020CE024          @ 020CDF54 | func pointer -> sub_020CE024

@ ======================================================================
@ thunk_020CDF58  [arm]  addr=0x020CDF58 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CDF58:
    .arm
    ldr      r0, [pc, #4]             @ 020CDF58 04009fe5
    ldr      r0, [r0]                 @ 020CDF5C 000090e5
    bx       lr                       @ 020CDF60 1eff2fe1
    .word    0x0223B2F4          @ 020CDF64

@ ======================================================================
@ sub_020CDF68  [arm]  addr=0x020CDF68 size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207EC24, heap_alloc, alloc_count_inc, mi_cpu_fill8, event_flag_set, resource_ref_acquire, sub_0208BFE0, sub_020CBD74 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CDF68:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020CDF68 f8402de9
    ldr      r4, [pc, #0xa4]          @ 020CDF6C a4409fe5
    mov      r0, #0                   @ 020CDF70 0000a0e3
    mov      r1, r4                   @ 020CDF74 0410a0e1
    bl       sub_0207EC24             @ 020CDF78 29c3feeb
    mov      r1, r4                   @ 020CDF7C 0410a0e1
    mov      r0, #1                   @ 020CDF80 0100a0e3
    bl       sub_0207EC24             @ 020CDF84 26c3feeb
    ldr      r0, [pc, #0x8c]          @ 020CDF88 8c009fe5
    mov      r1, #0x1f0               @ 020CDF8C 1f1ea0e3
    ldr      r0, [r0]                 @ 020CDF90 000090e5
    mov      r2, #4                   @ 020CDF94 0420a0e3
    bl       heap_alloc               @ 020CDF98 cb69fdeb
    movs     r7, r0                   @ 020CDF9C 0070b0e1
    beq      loc_020CDFA8             @ 020CDFA0 0000000a
    bl       alloc_count_inc          @ 020CDFA4 5bb0feeb
loc_020CDFA8:
    ldr      r4, [pc, #0x70]          @ 020CDFA8 70409fe5
    mov      r6, #0                   @ 020CDFAC 0060a0e3
    ldr      r0, [r4, #4]             @ 020CDFB0 040094e5
    mov      r5, #0x1f0               @ 020CDFB4 1f5ea0e3
    str      r7, [r0, #0x1c]          @ 020CDFB8 1c7080e5
    ldr      r0, [r4, #4]             @ 020CDFBC 040094e5
    mov      r1, r6                   @ 020CDFC0 0610a0e1
    ldr      r0, [r0, #0x1c]          @ 020CDFC4 1c0090e5
    mov      r2, r5                   @ 020CDFC8 0520a0e1
    bl       mi_cpu_fill8             @ 020CDFCC ede7fceb
    ldr      r1, [r4, #4]             @ 020CDFD0 041094e5
    add      r0, r5, #0x2d8           @ 020CDFD4 b60f85e2
    ldr      r1, [r1, #0x1c]          @ 020CDFD8 1c1091e5
    mov      r2, #0x64                @ 020CDFDC 6420a0e3
    add      r1, r1, #0x100           @ 020CDFE0 011c81e2
    strh     r2, [r1, #0xe8]          @ 020CDFE4 b82ec1e1
    bl       event_flag_set           @ 020CDFE8 1b7cffeb
    mov      r0, r6                   @ 020CDFEC 0600a0e1
    bl       resource_ref_acquire     @ 020CDFF0 4debfeeb
    mov      r0, #6                   @ 020CDFF4 0600a0e3
    bl       resource_ref_acquire     @ 020CDFF8 4bebfeeb
    mov      r0, r6                   @ 020CDFFC 0600a0e1
    bl       sub_0208BFE0             @ 020CE000 f6f7feeb
    bl       sub_020CBD74             @ 020CE004 5af7ffeb
    mov      r0, #1                   @ 020CE008 0100a0e3
    str      r0, [r4]                 @ 020CE00C 000084e5
    bl       sub_020D5EC8             @ 020CE010 ac1f00eb
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE014 f880bde8
    .word    0x00007FFF          @ 020CE018
    .word    0x02173614          @ 020CE01C
    .word    0x0223B2F4          @ 020CE020

@ ======================================================================
@ sub_020CE024  [arm]  addr=0x020CE024 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CBDC4, sub_020D5F04, sub_0208C0D0, alloc_count_dec, heap_free, display_02083B54, resource_ref_release
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CE024:
    .arm
    push     {r4, lr}                 @ 020CE024 10402de9
    bl       sub_020CBDC4             @ 020CE028 65f7ffeb
    bl       sub_020D5F04             @ 020CE02C b41f00eb
    mvn      r0, #0                   @ 020CE030 0000e0e3
    bl       sub_0208C0D0             @ 020CE034 25f8feeb
    ldr      r0, [pc, #0x44]          @ 020CE038 44009fe5
    ldr      r0, [r0, #4]             @ 020CE03C 040090e5
    ldr      r4, [r0, #0x1c]          @ 020CE040 1c4090e5
    cmp      r4, #0                   @ 020CE044 000054e3
    beq      loc_020CE050             @ 020CE048 0000000a
    bl       alloc_count_dec          @ 020CE04C 37b0feeb
loc_020CE050:
    ldr      r0, [pc, #0x30]          @ 020CE050 30009fe5
    mov      r1, r4                   @ 020CE054 0410a0e1
    ldr      r0, [r0]                 @ 020CE058 000090e5
    bl       heap_free                @ 020CE05C a669fdeb
    bl       display_02083B54         @ 020CE060 bbd6feeb
    mov      r0, #6                   @ 020CE064 0600a0e3
    bl       resource_ref_release     @ 020CE068 4debfeeb
    mov      r4, #0                   @ 020CE06C 0040a0e3
    mov      r0, r4                   @ 020CE070 0400a0e1
    bl       resource_ref_release     @ 020CE074 4aebfeeb
    ldr      r0, [pc, #4]             @ 020CE078 04009fe5
    str      r4, [r0]                 @ 020CE07C 004080e5
    pop      {r4, pc}                 @ 020CE080 1080bde8
    .word    0x0223B2F4          @ 020CE084
    .word    0x02173614          @ 020CE088

@ ======================================================================
@ sub_020CE08C  [arm]  addr=0x020CE08C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CE1D0, sub_020CBE18, task_get_current, sub_02079118
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CE08C:
    .arm
    push     {r3, lr}                 @ 020CE08C 08402de9
    bl       sub_020CE1D0             @ 020CE090 4e0000eb
    bl       sub_020CBE18             @ 020CE094 5ff7ffeb
    ldr      r0, [pc, #0x20]          @ 020CE098 20009fe5
    ldr      r0, [r0, #4]             @ 020CE09C 040090e5
    ldr      r0, [r0, #0x1c]          @ 020CE0A0 1c0090e5
    add      r0, r0, #0x100           @ 020CE0A4 010c80e2
    ldrsh    r0, [r0, #0xe8]          @ 020CE0A8 f80ed0e1
    cmp      r0, #0                   @ 020CE0AC 000050e3
    popne    {r3, pc}                 @ 020CE0B0 0880bd18
    bl       task_get_current         @ 020CE0B4 21acfeeb
    bl       sub_02079118             @ 020CE0B8 16acfeeb
    pop      {r3, pc}                 @ 020CE0BC 0880bde8
    .word    0x0223B2F4          @ 020CE0C0

@ ======================================================================
@ format_020CE0C4  [arm]  addr=0x020CE0C4 size=0xC8  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: msg_copy_string_pack1_page5_slot0, sub_02098EC0
@   - Called from 1 known site(s)
@ ======================================================================
format_020CE0C4:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 020CE0C4 f0402de9
    sub      sp, sp, #0x54            @ 020CE0C8 54d04de2
    ldr      r4, [pc, #0xb4]          @ 020CE0CC b4409fe5
    mov      r7, r1                   @ 020CE0D0 0170a0e1
    ldr      r1, [r4, #4]             @ 020CE0D4 041094e5
    mov      r6, r2                   @ 020CE0D8 0260a0e1
    ldr      r1, [r1, #0x1c]          @ 020CE0DC 1c1091e5
    mov      r5, r3                   @ 020CE0E0 0350a0e1
    bl       msg_copy_string_pack1_page5_slot0 @ 020CE0E4 f2f7ffeb
    ldr      r1, [r4, #4]             @ 020CE0E8 041094e5
    mov      r0, r7                   @ 020CE0EC 0700a0e1
    ldr      r1, [r1, #0x1c]          @ 020CE0F0 1c1091e5
    add      r1, r1, #0xf0            @ 020CE0F4 f01081e2
    bl       msg_copy_string_pack1_page5_slot0 @ 020CE0F8 edf7ffeb
    ldr      r1, [r4, #4]             @ 020CE0FC 041094e5
    mov      r0, r6                   @ 020CE100 0600a0e1
    ldr      r1, [r1, #0x1c]          @ 020CE104 1c1091e5
    add      r1, r1, #0x12c           @ 020CE108 4b1f81e2
    bl       msg_copy_string_pack1_page5_slot0 @ 020CE10C e8f7ffeb
    mov      r1, #0                   @ 020CE110 0010a0e3
    sub      r0, r1, #1               @ 020CE114 010041e2
    str      r0, [sp, #0x10]          @ 020CE118 10008de5
    mov      r0, #7                   @ 020CE11C 0700a0e3
    strb     r0, [sp, #0x14]          @ 020CE120 1400cde5
    mov      r0, #8                   @ 020CE124 0800a0e3
    strb     r0, [sp, #0x15]          @ 020CE128 1500cde5
    mov      r0, #9                   @ 020CE12C 0900a0e3
    strb     r0, [sp, #0x16]          @ 020CE130 1600cde5
    ldr      r3, [r4, #4]             @ 020CE134 043094e5
    str      r5, [sp, #0x1c]          @ 020CE138 1c508de5
    str      r1, [sp, #8]             @ 020CE13C 08108de5
    str      r1, [sp, #0xc]           @ 020CE140 0c108de5
    ldr      r1, [r3, #0x1c]          @ 020CE144 1c1093e5
    mov      r0, #1                   @ 020CE148 0100a0e3
    str      r0, [sp, #0x30]          @ 020CE14C 30008de5
    add      r0, r1, #0x1ec           @ 020CE150 7b0f81e2
    str      r0, [sp, #0x2c]          @ 020CE154 2c008de5
    ldr      r1, [r3, #0x1c]          @ 020CE158 1c1093e5
    add      r0, sp, #8               @ 020CE15C 08008de2
    add      r1, r1, #0xf0            @ 020CE160 f01081e2
    str      r1, [sp]                 @ 020CE164 00108de5
    ldr      r1, [r3, #0x1c]          @ 020CE168 1c1093e5
    add      r2, sp, #0               @ 020CE16C 00208de2
    add      r1, r1, #0x12c           @ 020CE170 4b1f81e2
    str      r1, [sp, #4]             @ 020CE174 04108de5
    ldr      r1, [r3, #0x1c]          @ 020CE178 1c1093e5
    bl       sub_02098EC0             @ 020CE17C 4f2bffeb
    add      sp, sp, #0x54            @ 020CE180 54d08de2
    pop      {r4, r5, r6, r7, pc}     @ 020CE184 f080bde8
    .word    0x0223B2F4          @ 020CE188

@ ======================================================================
@ format_020CE18C  [arm]  addr=0x020CE18C size=0x44  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: msg_copy_string_pack1_page5_slot0, sub_0209AB84
@   - Called from 0 known site(s)
@ ======================================================================
format_020CE18C:
    .arm
    push     {r3, r4, lr}             @ 020CE18C 18402de9
    sub      sp, sp, #4               @ 020CE190 04d04de2
    ldr      r4, [pc, #0x30]          @ 020CE194 30409fe5
    ldr      r1, [r4, #4]             @ 020CE198 041094e5
    ldr      r1, [r1, #0x1c]          @ 020CE19C 1c1091e5
    bl       msg_copy_string_pack1_page5_slot0 @ 020CE1A0 c3f7ffeb
    ldr      r1, [r4, #4]             @ 020CE1A4 041094e5
    mov      r0, #0                   @ 020CE1A8 0000a0e3
    ldr      r4, [r1, #0x1c]          @ 020CE1AC 1c4091e5
    mov      r1, r0                   @ 020CE1B0 0010a0e1
    mov      r2, #7                   @ 020CE1B4 0720a0e3
    mov      r3, #8                   @ 020CE1B8 0830a0e3
    str      r4, [sp]                 @ 020CE1BC 00408de5
    bl       sub_0209AB84             @ 020CE1C0 6f32ffeb
    add      sp, sp, #4               @ 020CE1C4 04d08de2
    pop      {r3, r4, pc}             @ 020CE1C8 1880bde8
    .word    0x0223B2F4          @ 020CE1CC

@ ======================================================================
@ sub_020CE1D0  [arm]  addr=0x020CE1D0 size=0x6F8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CBF00, sub_020CBF7C, sub_020CD900, sub_020CC904, sub_020797EC, sub_02079920, format_020CE0C4, sub_0209AB68 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CE1D0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020CE1D0 f8402de9
    ldr      r4, [pc, #0x6cc]         @ 020CE1D4 cc469fe5
    mov      r5, #0xdd                @ 020CE1D8 dd50a0e3
    ldr      r0, [r4, #4]             @ 020CE1DC 040094e5
    mov      r7, #0                   @ 020CE1E0 0070a0e3
    ldr      r0, [r0, #0x1c]          @ 020CE1E4 1c0090e5
    mov      r6, #0xd2                @ 020CE1E8 d260a0e3
    add      r0, r0, #0x100           @ 020CE1EC 010c80e2
    ldrsh    r1, [r0, #0xe8]          @ 020CE1F0 f81ed0e1
    cmp      r1, #0xd2                @ 020CE1F4 d20051e3
    bgt      loc_020CE250             @ 020CE1F8 140000ca
    bge      loc_020CE478             @ 020CE1FC 9d0000aa
    cmp      r1, #0x64                @ 020CE200 640051e3
    bgt      loc_020CE234             @ 020CE204 0a0000ca
    bge      loc_020CE2BC             @ 020CE208 2b0000aa
    cmp      r1, #0x34                @ 020CE20C 340051e3
    popgt    {r3, r4, r5, r6, r7, pc} @ 020CE210 f880bdc8
    cmp      r1, #0x32                @ 020CE214 320051e3
    poplt    {r3, r4, r5, r6, r7, pc} @ 020CE218 f880bdb8
    beq      loc_020CE340             @ 020CE21C 4700000a
    cmp      r1, #0x33                @ 020CE220 330051e3
    beq      loc_020CE370             @ 020CE224 5100000a
    cmp      r1, #0x34                @ 020CE228 340051e3
    beq      loc_020CE3E0             @ 020CE22C 6b00000a
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE230 f880bde8
loc_020CE234:
    cmp      r1, #0x65                @ 020CE234 650051e3
    bgt      loc_020CE244             @ 020CE238 010000ca
    beq      loc_020CE318             @ 020CE23C 3500000a
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE240 f880bde8
loc_020CE244:
    cmp      r1, #0xc8                @ 020CE244 c80051e3
    beq      loc_020CE400             @ 020CE248 6c00000a
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE24C f880bde8
loc_020CE250:
    cmp      r1, #0xe7                @ 020CE250 e70051e3
    bgt      loc_020CE2A0             @ 020CE254 110000ca
    subs     r0, r1, #0xdc            @ 020CE258 dc0051e2
    addpl    pc, pc, r0, lsl #2       @ 020CE25C 00f18f50
    b        loc_020CE294             @ 020CE260 0b0000ea
    .word    0xEA000101          @ 020CE264
    .word    0xEA00010E          @ 020CE268
    .word    0xEA000114          @ 020CE26C
    .word    0xEA000128          @ 020CE270
    .word    0xEA00013A          @ 020CE274
    .word    0xEA00014E          @ 020CE278
    .word    0xE8BD80F8          @ 020CE27C
    .word    0xE8BD80F8          @ 020CE280
    .word    0xE8BD80F8          @ 020CE284
    .word    0xE8BD80F8          @ 020CE288
    .word    0xEA00015F          @ 020CE28C
    .word    0xEA000166          @ 020CE290
loc_020CE294:
    cmp      r1, #0xd3                @ 020CE294 d30051e3
    beq      loc_020CE4A4             @ 020CE298 8100000a
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE29C f880bde8
loc_020CE2A0:
    cmp      r1, #0xf0                @ 020CE2A0 f00051e3
    bgt      loc_020CE2B0             @ 020CE2A4 010000ca
    beq      loc_020CE85C             @ 020CE2A8 6b01000a
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE2AC f880bde8
loc_020CE2B0:
    cmp      r1, #0xf1                @ 020CE2B0 f10051e3
    beq      loc_020CE87C             @ 020CE2B4 7001000a
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE2B8 f880bde8
loc_020CE2BC:
    bl       sub_020CBF00             @ 020CE2BC 0ff7ffeb
    bl       sub_020CBF7C             @ 020CE2C0 2df7ffeb
    cmp      r0, #0                   @ 020CE2C4 000050e3
    ldreq    r0, [r4, #4]             @ 020CE2C8 04009405
    ldreq    r0, [r0, #0x1c]          @ 020CE2CC 1c009005
    addeq    r0, r0, #0x100           @ 020CE2D0 010c8002
    strheq   r7, [r0, #0xe8]          @ 020CE2D4 b87ec001
    popeq    {r3, r4, r5, r6, r7, pc} @ 020CE2D8 f880bd08
    mov      r0, r7                   @ 020CE2DC 0700a0e1
    bl       sub_020CD900             @ 020CE2E0 86fdffeb
    bl       sub_020CC904             @ 020CE2E4 86f9ffeb
    mov      r1, r7                   @ 020CE2E8 0710a0e1
    mov      r2, r7                   @ 020CE2EC 0720a0e1
    mov      r0, #3                   @ 020CE2F0 0300a0e3
    mov      r3, #0x14                @ 020CE2F4 1430a0e3
    bl       sub_020797EC             @ 020CE2F8 3badfeeb
    ldr      r0, [r4, #4]             @ 020CE2FC 040094e5
    ldr      r0, [r0, #0x1c]          @ 020CE300 1c0090e5
    add      r0, r0, #0x100           @ 020CE304 010c80e2
    ldrsh    r1, [r0, #0xe8]          @ 020CE308 f81ed0e1
    add      r1, r1, #1               @ 020CE30C 011081e2
    strh     r1, [r0, #0xe8]          @ 020CE310 b81ec0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE314 f880bde8
loc_020CE318:
    mov      r0, r7                   @ 020CE318 0700a0e1
    bl       sub_02079920             @ 020CE31C 7fadfeeb
    cmp      r0, #0                   @ 020CE320 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 020CE324 f880bd08
    ldr      r0, [r4, #4]             @ 020CE328 040094e5
    mov      r1, #0xc8                @ 020CE32C c810a0e3
    ldr      r0, [r0, #0x1c]          @ 020CE330 1c0090e5
    add      r0, r0, #0x100           @ 020CE334 010c80e2
    strh     r1, [r0, #0xe8]          @ 020CE338 b81ec0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE33C f880bde8
loc_020CE340:
    mov      r0, #3                   @ 020CE340 0300a0e3
    mov      r1, #4                   @ 020CE344 0410a0e3
    mov      r2, #5                   @ 020CE348 0520a0e3
    mov      r3, #1                   @ 020CE34C 0130a0e3
    bl       format_020CE0C4          @ 020CE350 5bffffeb
    ldr      r0, [r4, #4]             @ 020CE354 040094e5
    ldr      r0, [r0, #0x1c]          @ 020CE358 1c0090e5
    add      r0, r0, #0x100           @ 020CE35C 010c80e2
    ldrsh    r1, [r0, #0xe8]          @ 020CE360 f81ed0e1
    add      r1, r1, #1               @ 020CE364 011081e2
    strh     r1, [r0, #0xe8]          @ 020CE368 b81ec0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE36C f880bde8
loc_020CE370:
    bl       sub_0209AB68             @ 020CE370 fc31ffeb
    cmp      r0, #0                   @ 020CE374 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 020CE378 f880bd08
    ldr      r0, [r4, #4]             @ 020CE37C 040094e5
    ldr      r1, [r0, #0x1c]          @ 020CE380 1c1090e5
    ldr      r0, [r1, #0x1ec]         @ 020CE384 ec0191e5
    cmp      r0, #0                   @ 020CE388 000050e3
    bne      loc_020CE3C0             @ 020CE38C 0b00001a
    mov      r0, #3                   @ 020CE390 0300a0e3
    mov      r1, #1                   @ 020CE394 0110a0e3
    mov      r2, r7                   @ 020CE398 0720a0e1
    mov      r3, #0x14                @ 020CE39C 1430a0e3
    bl       sub_020797EC             @ 020CE3A0 11adfeeb
    ldr      r0, [r4, #4]             @ 020CE3A4 040094e5
    ldr      r0, [r0, #0x1c]          @ 020CE3A8 1c0090e5
    add      r0, r0, #0x100           @ 020CE3AC 010c80e2
    ldrsh    r1, [r0, #0xe8]          @ 020CE3B0 f81ed0e1
    add      r1, r1, #1               @ 020CE3B4 011081e2
    strh     r1, [r0, #0xe8]          @ 020CE3B8 b81ec0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE3BC f880bde8
loc_020CE3C0:
    cmp      r0, #1                   @ 020CE3C0 010050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 020CE3C4 f880bd18
    add      r1, r1, #0x100           @ 020CE3C8 011c81e2
    mov      r2, #0xc8                @ 020CE3CC c820a0e3
    mov      r0, r7                   @ 020CE3D0 0700a0e1
    strh     r2, [r1, #0xe8]          @ 020CE3D4 b82ec1e1
    bl       sub_020CC968             @ 020CE3D8 62f9ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE3DC f880bde8
loc_020CE3E0:
    mov      r0, r7                   @ 020CE3E0 0700a0e1
    bl       sub_02079920             @ 020CE3E4 4dadfeeb
    cmp      r0, #0                   @ 020CE3E8 000050e3
    ldrne    r0, [r4, #4]             @ 020CE3EC 04009415
    ldrne    r0, [r0, #0x1c]          @ 020CE3F0 1c009015
    addne    r0, r0, #0x100           @ 020CE3F4 010c8012
    strhne   r7, [r0, #0xe8]          @ 020CE3F8 b87ec011
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE3FC f880bde8
loc_020CE400:
    mov      r0, r7                   @ 020CE400 0700a0e1
    bl       sub_020CC968             @ 020CE404 57f9ffeb
    bl       sub_020CC928             @ 020CE408 46f9ffeb
    sub      r1, r7, #3               @ 020CE40C 031047e2
    cmp      r0, r1                   @ 020CE410 010050e1
    beq      loc_020CE46C             @ 020CE414 1400000a
    sub      r1, r7, #2               @ 020CE418 021047e2
    cmp      r0, r1                   @ 020CE41C 010050e1
    beq      loc_020CE450             @ 020CE420 0a00000a
    sub      r1, r7, #1               @ 020CE424 011047e2
    cmp      r0, r1                   @ 020CE428 010050e1
    popne    {r3, r4, r5, r6, r7, pc} @ 020CE42C f880bd18
    ldr      r0, [r4, #4]             @ 020CE430 040094e5
    mov      r2, #0x32                @ 020CE434 3220a0e3
    ldr      r1, [r0, #0x1c]          @ 020CE438 1c1090e5
    mov      r0, #1                   @ 020CE43C 0100a0e3
    add      r1, r1, #0x100           @ 020CE440 011c81e2
    strh     r2, [r1, #0xe8]          @ 020CE444 b82ec1e1
    bl       sub_020CC968             @ 020CE448 46f9ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE44C f880bde8
loc_020CE450:
    ldr      r0, [r4, #4]             @ 020CE450 040094e5
    ldr      r1, [r0, #0x1c]          @ 020CE454 1c1090e5
    mov      r0, #1                   @ 020CE458 0100a0e3
    add      r1, r1, #0x100           @ 020CE45C 011c81e2
    strh     r6, [r1, #0xe8]          @ 020CE460 b86ec1e1
    bl       sub_020CC968             @ 020CE464 3ff9ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE468 f880bde8
loc_020CE46C:
    bl       sub_020CC940             @ 020CE46C 33f9ffeb
    bl       sub_020CD920             @ 020CE470 2afdffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE474 f880bde8
loc_020CE478:
    bl       touch_get_flag           @ 020CE478 b8b3feeb
    cmp      r0, #0                   @ 020CE47C 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 020CE480 f880bd18
    ldr      r0, [r4, #4]             @ 020CE484 040094e5
    ldr      r0, [r0, #0x1c]          @ 020CE488 1c0090e5
    add      r0, r0, #0x100           @ 020CE48C 010c80e2
    ldrsh    r1, [r0, #0xe8]          @ 020CE490 f81ed0e1
    add      r1, r1, #1               @ 020CE494 011081e2
    strh     r1, [r0, #0xe8]          @ 020CE498 b81ec0e1
    bl       sub_020CC144             @ 020CE49C 28f7ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE4A0 f880bde8
loc_020CE4A4:
    bl       sub_020CC258             @ 020CE4A4 6bf7ffeb
    mvn      r1, #1                   @ 020CE4A8 0110e0e3
    cmp      r0, r1                   @ 020CE4AC 010050e1
    beq      loc_020CE4DC             @ 020CE4B0 0900000a
    add      r1, r1, #1               @ 020CE4B4 011081e2
    cmp      r0, r1                   @ 020CE4B8 010050e1
    popne    {r3, r4, r5, r6, r7, pc} @ 020CE4BC f880bd18
    bl       sub_020CC194             @ 020CE4C0 33f7ffeb
    ldr      r0, [r4, #4]             @ 020CE4C4 040094e5
    mov      r1, #0xc8                @ 020CE4C8 c810a0e3
    ldr      r0, [r0, #0x1c]          @ 020CE4CC 1c0090e5
    add      r0, r0, #0x100           @ 020CE4D0 010c80e2
    strh     r1, [r0, #0xe8]          @ 020CE4D4 b81ec0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE4D8 f880bde8
loc_020CE4DC:
    bl       sub_020CC194             @ 020CE4DC 2cf7ffeb
    bl       sub_020CC270             @ 020CE4E0 62f7ffeb
    cmp      r0, #3                   @ 020CE4E4 030050e3
    addls    pc, pc, r0, lsl #2       @ 020CE4E8 00f18f90
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE4EC f880bde8
    .word    0xEA000002          @ 020CE4F0
    .word    0xEA00004B          @ 020CE4F4
    .word    0xEA000050          @ 020CE4F8
    .word    0xEA000055          @ 020CE4FC
    .word    0xEBFFF90E          @ 020CE500
    .word    0xE1A06000          @ 020CE504
    .word    0xEBFFF6AE          @ 020CE508
    .word    0xE3500000          @ 020CE50C
    .word    0x0A000006          @ 020CE510
    .word    0xE3A00019          @ 020CE514
    .word    0xEBFFFF1B          @ 020CE518
    .word    0xE5940004          @ 020CE51C
    .word    0xE590001C          @ 020CE520
    .word    0xE2800C01          @ 020CE524
    .word    0xE1C05EB8          @ 020CE528
    .word    0xE8BD80F8          @ 020CE52C
    .word    0xE1A00006          @ 020CE530
    .word    0xEBFFF696          @ 020CE534
    .word    0xEB001F79          @ 020CE538
    .word    0xE3500000          @ 020CE53C
    .word    0x1A000006          @ 020CE540
    .word    0xE3A0001A          @ 020CE544
    .word    0xEBFFFF0F          @ 020CE548
    .word    0xE5940004          @ 020CE54C
    .word    0xE590001C          @ 020CE550
    .word    0xE2800C01          @ 020CE554
    .word    0xE1C05EB8          @ 020CE558
    .word    0xE8BD80F8          @ 020CE55C
    .word    0xE1A00006          @ 020CE560
    .word    0xEBFFF6A2          @ 020CE564
    .word    0xE3500000          @ 020CE568
    .word    0x0A00000A          @ 020CE56C
    .word    0xE3A00012          @ 020CE570
    .word    0xE3A01013          @ 020CE574
    .word    0xE3A02014          @ 020CE578
    .word    0xE3A03001          @ 020CE57C
    .word    0xEBFFFECF          @ 020CE580
    .word    0xE5940004          @ 020CE584
    .word    0xE3A010DE          @ 020CE588
    .word    0xE590001C          @ 020CE58C
    .word    0xE2800C01          @ 020CE590
    .word    0xE1C01EB8          @ 020CE594
    .word    0xE8BD80F8          @ 020CE598
    .word    0xE1A00006          @ 020CE59C
    .word    0xEBFFF6A2          @ 020CE5A0
    .word    0xE3500000          @ 020CE5A4
    .word    0x0A00000A          @ 020CE5A8
    .word    0xE3A0000A          @ 020CE5AC
    .word    0xE3A0100B          @ 020CE5B0
    .word    0xE3A0200C          @ 020CE5B4
    .word    0xE3A03001          @ 020CE5B8
    .word    0xEBFFFEC0          @ 020CE5BC
    .word    0xE5940004          @ 020CE5C0
    .word    0xE3A010E0          @ 020CE5C4
    .word    0xE590001C          @ 020CE5C8
    .word    0xE2800C01          @ 020CE5CC
    .word    0xE1C01EB8          @ 020CE5D0
    .word    0xE8BD80F8          @ 020CE5D4
    .word    0xE1A00006          @ 020CE5D8
    .word    0xEBFFF66C          @ 020CE5DC
    .word    0xEB001FA4          @ 020CE5E0
    .word    0xE3500000          @ 020CE5E4
    .word    0x1A000006          @ 020CE5E8
    .word    0xE3A00024          @ 020CE5EC
    .word    0xEBFFFEE5          @ 020CE5F0
    .word    0xE5940004          @ 020CE5F4
    .word    0xE590001C          @ 020CE5F8
    .word    0xE2800C01          @ 020CE5FC
    .word    0xE1C05EB8          @ 020CE600
    .word    0xE8BD80F8          @ 020CE604
    .word    0xE3A00010          @ 020CE608
    .word    0xEBFFFEDE          @ 020CE60C
    .word    0xE5940004          @ 020CE610
    .word    0xE3A010DC          @ 020CE614
    .word    0xE590001C          @ 020CE618
    .word    0xE2800C01          @ 020CE61C
    .word    0xE1C01EB8          @ 020CE620
    .word    0xE8BD80F8          @ 020CE624
    .word    0xE5940004          @ 020CE628
    .word    0xE3A010E6          @ 020CE62C
    .word    0xE590001C          @ 020CE630
    .word    0xE2800C01          @ 020CE634
    .word    0xE1C01EB8          @ 020CE638
    .word    0xE8BD80F8          @ 020CE63C
    .word    0xE5940004          @ 020CE640
    .word    0xE3A010F0          @ 020CE644
    .word    0xE590001C          @ 020CE648
    .word    0xE2800C01          @ 020CE64C
    .word    0xE1C01EB8          @ 020CE650
    .word    0xE8BD80F8          @ 020CE654
    .word    0xE5940004          @ 020CE658
    .word    0xE3A010C8          @ 020CE65C
    .word    0xE590001C          @ 020CE660
    .word    0xE2800C01          @ 020CE664
    .word    0xE1C01EB8          @ 020CE668
    .word    0xE8BD80F8          @ 020CE66C
    .word    0xEBFF313C          @ 020CE670
    .word    0xE3500000          @ 020CE674
    .word    0x08BD80F8          @ 020CE678
    .word    0xE5940004          @ 020CE67C
    .word    0xE590001C          @ 020CE680
    .word    0xE2800C01          @ 020CE684
    .word    0xE1C06EB8          @ 020CE688
    .word    0xEBFFF8AB          @ 020CE68C
    .word    0xE1A04000          @ 020CE690
    .word    0xEBFFF677          @ 020CE694
    .word    0xEBFFF8B8          @ 020CE698
    .word    0xE1A00004          @ 020CE69C
    .word    0xEBFFFC9E          @ 020CE6A0
    .word    0xE8BD80F8          @ 020CE6A4
    .word    0xEBFF312E          @ 020CE6A8
    .word    0xE3500000          @ 020CE6AC
    .word    0x15940004          @ 020CE6B0
    .word    0x1590001C          @ 020CE6B4
    .word    0x12800C01          @ 020CE6B8
    .word    0x11C06EB8          @ 020CE6BC
    .word    0xE8BD80F8          @ 020CE6C0
    .word    0xEBFF3127          @ 020CE6C4
    .word    0xE3500000          @ 020CE6C8
    .word    0x08BD80F8          @ 020CE6CC
    .word    0xE5940004          @ 020CE6D0
    .word    0xE590101C          @ 020CE6D4
    .word    0xE59101EC          @ 020CE6D8
    .word    0xE3500000          @ 020CE6DC
    .word    0x12810C01          @ 020CE6E0
    .word    0x11C06EB8          @ 020CE6E4
    .word    0x18BD80F8          @ 020CE6E8
    .word    0xE3A00015          @ 020CE6EC
    .word    0xE3A01016          @ 020CE6F0
    .word    0xE3A02017          @ 020CE6F4
    .word    0xE3A03001          @ 020CE6F8
    .word    0xEBFFFE70          @ 020CE6FC
    .word    0xE5940004          @ 020CE700
    .word    0xE3A010DF          @ 020CE704
    .word    0xE590001C          @ 020CE708
    .word    0xE2800C01          @ 020CE70C
    .word    0xE1C01EB8          @ 020CE710
    .word    0xE8BD80F8          @ 020CE714
    .word    0xEBFF3112          @ 020CE718
    .word    0xE3500000          @ 020CE71C
    .word    0x08BD80F8          @ 020CE720
    .word    0xE5940004          @ 020CE724
    .word    0xE590101C          @ 020CE728
    .word    0xE59101EC          @ 020CE72C
    .word    0xE3500000          @ 020CE730
    .word    0x12810C01          @ 020CE734
    .word    0x11C06EB8          @ 020CE738
    .word    0x18BD80F8          @ 020CE73C
    .word    0xE2811C01          @ 020CE740
    .word    0xE3A00018          @ 020CE744
    .word    0xE1C15EB8          @ 020CE748
    .word    0xEBFFFE8E          @ 020CE74C
    .word    0xEBFFF651          @ 020CE750
    .word    0xEBFFF889          @ 020CE754
    .word    0xEBFFF878          @ 020CE758
    .word    0xEBFFFC6F          @ 020CE75C
    .word    0xE8BD80F8          @ 020CE760
    .word    0xEBFF30FF          @ 020CE764
    .word    0xE3500000          @ 020CE768
    .word    0x08BD80F8          @ 020CE76C
    .word    0xE5940004          @ 020CE770
    .word    0xE590101C          @ 020CE774
    .word    0xE59101EC          @ 020CE778
    .word    0xE3500000          @ 020CE77C
    .word    0x12810C01          @ 020CE780
    .word    0x11C06EB8          @ 020CE784
    .word    0x18BD80F8          @ 020CE788
    .word    0xE3A0000D          @ 020CE78C
    .word    0xE3A0100E          @ 020CE790
    .word    0xE3A0200F          @ 020CE794
    .word    0xE3A03001          @ 020CE798
    .word    0xEBFFFE48          @ 020CE79C
    .word    0xE5940004          @ 020CE7A0
    .word    0xE3A010E1          @ 020CE7A4
    .word    0xE590001C          @ 020CE7A8
    .word    0xE2800C01          @ 020CE7AC
    .word    0xE1C01EB8          @ 020CE7B0
    .word    0xE8BD80F8          @ 020CE7B4
    .word    0xEBFF30EA          @ 020CE7B8
    .word    0xE3500000          @ 020CE7BC
    .word    0x08BD80F8          @ 020CE7C0
    .word    0xE5940004          @ 020CE7C4
    .word    0xE590101C          @ 020CE7C8
    .word    0xE59101EC          @ 020CE7CC
    .word    0xE3500000          @ 020CE7D0
    .word    0x12810C01          @ 020CE7D4
    .word    0x11C06EB8          @ 020CE7D8
    .word    0x18BD80F8          @ 020CE7DC
    .word    0xE2811C01          @ 020CE7E0
    .word    0xE3A00010          @ 020CE7E4
    .word    0xE1C15EB8          @ 020CE7E8
    .word    0xEBFFFE66          @ 020CE7EC
    .word    0xEBFFF629          @ 020CE7F0
    .word    0xEBFFF851          @ 020CE7F4
    .word    0xE1A04000          @ 020CE7F8
    .word    0xEBFFF61D          @ 020CE7FC
    .word    0xEBFFF85E          @ 020CE800
    .word    0xE1A00004          @ 020CE804
    .word    0xEBFFFC44          @ 020CE808
    .word    0xE8BD80F8          @ 020CE80C
    .word    0xEB000025          @ 020CE810
    .word    0xE5940004          @ 020CE814
    .word    0xE590001C          @ 020CE818
    .word    0xE2800C01          @ 020CE81C
    .word    0xE1D01EF8          @ 020CE820
    .word    0xE2811001          @ 020CE824
    .word    0xE1C01EB8          @ 020CE828
    .word    0xE8BD80F8          @ 020CE82C
    .word    0xEB000059          @ 020CE830
    .word    0xE3500000          @ 020CE834
    .word    0x08BD80F8          @ 020CE838
    .word    0xEB000021          @ 020CE83C
    .word    0xE5940004          @ 020CE840
    .word    0xE590101C          @ 020CE844
    .word    0xE3A00002          @ 020CE848
    .word    0xE2811C01          @ 020CE84C
    .word    0xE1C16EB8          @ 020CE850
    .word    0xEBFEF65E          @ 020CE854
    .word    0xE8BD80F8          @ 020CE858
loc_020CE85C:
    bl       sub_020CF0A4             @ 020CE85C 100200eb
    ldr      r0, [r4, #4]             @ 020CE860 040094e5
    ldr      r0, [r0, #0x1c]          @ 020CE864 1c0090e5
    add      r0, r0, #0x100           @ 020CE868 010c80e2
    ldrsh    r1, [r0, #0xe8]          @ 020CE86C f81ed0e1
    add      r1, r1, #1               @ 020CE870 011081e2
    strh     r1, [r0, #0xe8]          @ 020CE874 b81ec0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE878 f880bde8
loc_020CE87C:
    bl       sub_020CF198             @ 020CE87C 450200eb
    cmp      r0, #0                   @ 020CE880 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 020CE884 f880bd08
    bl       sub_020CF0C0             @ 020CE888 0c0200eb
    ldr      r0, [r4, #4]             @ 020CE88C 040094e5
    ldr      r1, [r0, #0x1c]          @ 020CE890 1c1090e5
    mov      r0, #2                   @ 020CE894 0200a0e3
    add      r1, r1, #0x100           @ 020CE898 011c81e2
    strh     r6, [r1, #0xe8]          @ 020CE89C b86ec1e1
    bl       sub_0208C1D4             @ 020CE8A0 4bf6feeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020CE8A4 f880bde8
    .word    0x0223B2F4          @ 020CE8A8
    .word    0xE59F0010          @ 020CE8AC
    .word    0xE3A01001          @ 020CE8B0
    .word    0xE5900000          @ 020CE8B4
    .word    0xE2800B01          @ 020CE8B8
    .word    0xE1C01CB4          @ 020CE8BC
    .word    0xE12FFF1E          @ 020CE8C0
    .word    0x0223AFF0          @ 020CE8C4

@ ======================================================================
@ sub_020CE8C8  [arm]  addr=0x020CE8C8 size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA888, sub_020892D0, sub_02089218, gfx_draw_clipped
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CE8C8:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020CE8C8 78402de9
    sub      sp, sp, #0xc             @ 020CE8CC 0cd04de2
    ldr      r5, [pc, #0xc0]          @ 020CE8D0 c0509fe5
    ldr      r1, [r5]                 @ 020CE8D4 001095e5
    add      r0, r1, #0x400           @ 020CE8D8 010b81e2
    ldrsh    r0, [r0, #0xc4]          @ 020CE8DC f40cd0e1
    cmp      r0, #0                   @ 020CE8E0 000050e3
    addeq    sp, sp, #0xc             @ 020CE8E4 0cd08d02
    popeq    {r3, r4, r5, r6, pc}     @ 020CE8E8 7880bd08
    mov      r4, #0                   @ 020CE8EC 0040a0e3
    mov      r0, r4                   @ 020CE8F0 0400a0e1
    add      r2, r1, #0x460           @ 020CE8F4 462e81e2
    mov      r1, #4                   @ 020CE8F8 0410a0e3
    bl       sub_020CA888             @ 020CE8FC e1efffeb
    ldr      r1, [r5]                 @ 020CE900 001095e5
    add      r0, r1, #0x400           @ 020CE904 010b81e2
    ldrsh    r0, [r0, #0xc6]          @ 020CE908 f60cd0e1
    cmp      r0, #0                   @ 020CE90C 000050e3
    beq      loc_020CE93C             @ 020CE910 0900000a
    add      r0, r1, #0x74            @ 020CE914 740081e2
    add      r0, r0, #0x400           @ 020CE918 010b80e2
    bl       sub_020892D0             @ 020CE91C 6beafeeb
    ldr      r0, [r5]                 @ 020CE920 000095e5
    add      r0, r0, #0x74            @ 020CE924 740080e2
    add      r0, r0, #0x400           @ 020CE928 010b80e2
    bl       sub_02089218             @ 020CE92C 39eafeeb
    ldr      r0, [r5]                 @ 020CE930 000095e5
    add      r0, r0, #0x400           @ 020CE934 010b80e2
    strh     r4, [r0, #0xc6]          @ 020CE938 b64cc0e1
loc_020CE93C:
    ldr      r0, [pc, #0x54]          @ 020CE93C 54009fe5
    mov      r6, #0                   @ 020CE940 0060a0e3
    ldr      r0, [r0]                 @ 020CE944 000090e5
    mov      r5, #0x20                @ 020CE948 2050a0e3
    add      r0, r0, #0x400           @ 020CE94C 010b80e2
    strh     r6, [r0, #0xc4]          @ 020CE950 b46cc0e1
    str      r5, [sp]                 @ 020CE954 00508de5
    mov      r4, #0x18                @ 020CE958 1840a0e3
    stmib    sp, {r4, r6}             @ 020CE95C 50008de9
    mov      r0, r6                   @ 020CE960 0600a0e1
    mov      r2, r6                   @ 020CE964 0620a0e1
    mov      r3, r6                   @ 020CE968 0630a0e1
    mov      r1, #1                   @ 020CE96C 0110a0e3
    bl       gfx_draw_clipped         @ 020CE970 dfbafeeb
    str      r5, [sp]                 @ 020CE974 00508de5
    mov      r0, r6                   @ 020CE978 0600a0e1
    mov      r1, r6                   @ 020CE97C 0610a0e1
    mov      r2, r6                   @ 020CE980 0620a0e1
    mov      r3, r6                   @ 020CE984 0630a0e1
    stmib    sp, {r4, r6}             @ 020CE988 50008de9
    bl       gfx_draw_clipped         @ 020CE98C d8bafeeb
    add      sp, sp, #0xc             @ 020CE990 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020CE994 7880bde8
    .word    0x0223AFF0          @ 020CE998

@ ======================================================================
@ sub_020CE99C  [arm]  addr=0x020CE99C size=0x6C  category=unknown
@   - Contains a loop
@   - Calls: sub_020CA4BC, thunk_0207A3C0
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CE99C:
    .arm
    push     {r4, lr}                 @ 020CE99C 10402de9
    sub      sp, sp, #0x10            @ 020CE9A0 10d04de2
    ldr      ip, [pc, #0x58]          @ 020CE9A4 58c09fe5 | ptr 0x02140C4C
    add      r3, sp, #0               @ 020CE9A8 00308de2
    mov      r2, #4                   @ 020CE9AC 0420a0e3
loc_020CE9B0:
    ldrh     r0, [ip, #2]             @ 020CE9B0 b200dce1
    ldrh     r1, [ip], #4             @ 020CE9B4 b410dce0
    subs     r2, r2, #1               @ 020CE9B8 012052e2
    strh     r0, [r3, #2]             @ 020CE9BC b200c3e1
    strh     r1, [r3], #4             @ 020CE9C0 b410c3e0
    bne      loc_020CE9B0             @ 020CE9C4 f9ffff1a
    mov      r4, #1                   @ 020CE9C8 0140a0e3
    add      r0, sp, #0               @ 020CE9CC 00008de2
    mov      r1, r4                   @ 020CE9D0 0410a0e1
    bl       sub_020CA4BC             @ 020CE9D4 b8eeffeb
    cmp      r0, #0                   @ 020CE9D8 000050e3
    addeq    sp, sp, #0x10            @ 020CE9DC 10d08d02
    moveq    r0, r4                   @ 020CE9E0 0400a001
    popeq    {r4, pc}                 @ 020CE9E4 1080bd08
    bl       thunk_0207A3C0           @ 020CE9E8 74aefeeb
    tst      r0, #2                   @ 020CE9EC 020010e3
    moveq    r4, #0                   @ 020CE9F0 0040a003
    lsl      r0, r4, #0x10            @ 020CE9F4 0408a0e1
    asr      r0, r0, #0x10            @ 020CE9F8 4008a0e1
    add      sp, sp, #0x10            @ 020CE9FC 10d08de2
    pop      {r4, pc}                 @ 020CEA00 1080bde8
    .word    0x02140C4C          @ 020CEA04

@ ======================================================================
@ sub_020CEA08  [arm]  addr=0x020CEA08 size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CEA08:
    .arm
    ldr      r3, [pc, #0x2c]          @ 020CEA08 2c309fe5
    mov      r0, #0                   @ 020CEA0C 0000a0e3
    ldr      r2, [r3]                 @ 020CEA10 002093e5
    ldr      ip, [pc, #0x24]          @ 020CEA14 24c09fe5 | func pointer
    add      r2, r2, #0x400           @ 020CEA18 012b82e2
    strh     r0, [r2, #0xc4]          @ 020CEA1C b40cc2e1
    ldr      r2, [r3]                 @ 020CEA20 002093e5
    mov      r1, #4                   @ 020CEA24 0410a0e3
    add      r2, r2, #0x400           @ 020CEA28 012b82e2
    strh     r0, [r2, #0xc6]          @ 020CEA2C b60cc2e1
    ldr      r2, [r3]                 @ 020CEA30 002093e5
    add      r2, r2, #0x460           @ 020CEA34 462e82e2
    bx       ip                       @ 020CEA38 1cff2fe1
    .word    0x0223AFF0          @ 020CEA3C
    .word    0x020CA784          @ 020CEA40 | func pointer -> sub_020CA784

@ ======================================================================
@ sub_020CEA44  [arm]  addr=0x020CEA44 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA888, sub_020892D0, sub_02089218
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CEA44:
    .arm
    push     {r3, r4, r5, lr}         @ 020CEA44 38402de9
    ldr      r5, [pc, #0x54]          @ 020CEA48 54509fe5
    mov      r4, #0                   @ 020CEA4C 0040a0e3
    ldr      r1, [r5]                 @ 020CEA50 001095e5
    mov      r0, r4                   @ 020CEA54 0400a0e1
    add      r2, r1, #0x460           @ 020CEA58 462e81e2
    mov      r1, #4                   @ 020CEA5C 0410a0e3
    bl       sub_020CA888             @ 020CEA60 88efffeb
    ldr      r1, [r5]                 @ 020CEA64 001095e5
    add      r0, r1, #0x400           @ 020CEA68 010b81e2
    ldrsh    r0, [r0, #0xc6]          @ 020CEA6C f60cd0e1
    cmp      r0, #0                   @ 020CEA70 000050e3
    popeq    {r3, r4, r5, pc}         @ 020CEA74 3880bd08
    add      r0, r1, #0x74            @ 020CEA78 740081e2
    add      r0, r0, #0x400           @ 020CEA7C 010b80e2
    bl       sub_020892D0             @ 020CEA80 12eafeeb
    ldr      r0, [r5]                 @ 020CEA84 000095e5
    add      r0, r0, #0x74            @ 020CEA88 740080e2
    add      r0, r0, #0x400           @ 020CEA8C 010b80e2
    bl       sub_02089218             @ 020CEA90 e0e9feeb
    ldr      r0, [r5]                 @ 020CEA94 000095e5
    add      r0, r0, #0x400           @ 020CEA98 010b80e2
    strh     r4, [r0, #0xc6]          @ 020CEA9C b64cc0e1
    pop      {r3, r4, r5, pc}         @ 020CEAA0 3880bde8
    .word    0x0223AFF0          @ 020CEAA4

@ ======================================================================
@ sub_020CEAA8  [arm]  addr=0x020CEAA8 size=0x19C  category=unknown
@   - General logic (not yet identified)
@   - Calls: gfx_draw_clipped, thunk_02088128, sub_02087A48, sub_020881FC, thunk_02088E5C, sub_020D5F58
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CEAA8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CEAA8 f04f2de9
    sub      sp, sp, #0x84            @ 020CEAAC 84d04de2
    ldr      r4, [pc, #0x5d4]         @ 020CEAB0 d4459fe5
    mov      sb, #0x20                @ 020CEAB4 2090a0e3
    ldr      r0, [r4]                 @ 020CEAB8 000094e5
    mov      r8, #0                   @ 020CEABC 0080a0e3
    add      r0, r0, #0x400           @ 020CEAC0 010b80e2
    ldrsh    r0, [r0, #0xc4]          @ 020CEAC4 f40cd0e1
    cmp      r0, #1                   @ 020CEAC8 010050e3
    addne    sp, sp, #0x84            @ 020CEACC 84d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CEAD0 f08fbd18
    str      sb, [sp]                 @ 020CEAD4 00908de5
    mov      r5, #0x18                @ 020CEAD8 1850a0e3
    mov      r7, #1                   @ 020CEADC 0170a0e3
    stmib    sp, {r5, r8}             @ 020CEAE0 20018de9
    mov      r0, r8                   @ 020CEAE4 0800a0e1
    mov      r1, r7                   @ 020CEAE8 0710a0e1
    mov      r2, r8                   @ 020CEAEC 0820a0e1
    mov      r3, r8                   @ 020CEAF0 0830a0e1
    bl       gfx_draw_clipped         @ 020CEAF4 7ebafeeb
    str      sb, [sp]                 @ 020CEAF8 00908de5
    mov      r0, r8                   @ 020CEAFC 0800a0e1
    mov      r1, r8                   @ 020CEB00 0810a0e1
    mov      r2, r8                   @ 020CEB04 0820a0e1
    mov      r3, r8                   @ 020CEB08 0830a0e1
    stmib    sp, {r5, r8}             @ 020CEB0C 20018de9
    bl       gfx_draw_clipped         @ 020CEB10 77bafeeb
    mov      r6, #0x3d                @ 020CEB14 3d60a0e3
    mov      r0, r6                   @ 020CEB18 0600a0e1
    bl       thunk_02088128           @ 020CEB1C 81e5feeb
    mov      r0, #0x1a                @ 020CEB20 1a00a0e3
    strh     r0, [sp, #0x2c]          @ 020CEB24 bc02cde1
    mov      r0, #0x15                @ 020CEB28 1500a0e3
    mov      r5, #3                   @ 020CEB2C 0350a0e3
    strh     r0, [sp, #0x2e]          @ 020CEB30 be02cde1
    strh     sb, [sp, #0x28]          @ 020CEB34 b892cde1
    strh     r8, [sp, #0x2a]          @ 020CEB38 ba82cde1
    strh     r8, [sp, #0x26]          @ 020CEB3C b682cde1
    strh     r5, [sp, #0x24]          @ 020CEB40 b452cde1
    mov      r0, #2                   @ 020CEB44 0200a0e3
    str      r0, [sp]                 @ 020CEB48 00008de5
    add      r1, sp, #0x28            @ 020CEB4C 28108de2
    str      r1, [sp, #4]             @ 020CEB50 04108de5
    add      r0, sp, #0x24            @ 020CEB54 24008de2
    str      r0, [sp, #8]             @ 020CEB58 08008de5
    mov      r0, r8                   @ 020CEB5C 0800a0e1
    mov      r1, r7                   @ 020CEB60 0710a0e1
    mov      r2, r6                   @ 020CEB64 0620a0e1
    mov      r3, r8                   @ 020CEB68 0830a0e1
    bl       sub_02087A48             @ 020CEB6C b5e3feeb
    mov      r0, r6                   @ 020CEB70 0600a0e1
    bl       sub_020881FC             @ 020CEB74 a0e5feeb
    ldr      r1, [r4]                 @ 020CEB78 001094e5
    add      r0, r1, #0x400           @ 020CEB7C 010b81e2
    ldrsh    r0, [r0, #0xc6]          @ 020CEB80 f60cd0e1
    cmp      r0, #0                   @ 020CEB84 000050e3
    bne      loc_020CEBE0             @ 020CEB88 1400001a
    add      r0, r1, #0x74            @ 020CEB8C 740081e2
    mov      r2, #0x16                @ 020CEB90 1620a0e3
    add      r1, sp, #0x54            @ 020CEB94 54108de2
    add      r0, r0, #0x400           @ 020CEB98 010b80e2
    str      r8, [sp, #0x54]          @ 020CEB9C 54808de5
    str      r8, [sp, #0x58]          @ 020CEBA0 58808de5
    str      r8, [sp, #0x5c]          @ 020CEBA4 5c808de5
    str      r7, [sp, #0x60]          @ 020CEBA8 60708de5
    str      r7, [sp, #0x64]          @ 020CEBAC 64708de5
    str      r5, [sp, #0x68]          @ 020CEBB0 68508de5
    str      r7, [sp, #0x70]          @ 020CEBB4 70708de5
    str      r8, [sp, #0x6c]          @ 020CEBB8 6c808de5
    strh     sb, [sp, #0x74]          @ 020CEBBC b497cde1
    strh     r2, [sp, #0x76]          @ 020CEBC0 b627cde1
    strh     r8, [sp, #0x78]          @ 020CEBC4 b887cde1
    strh     r8, [sp, #0x7a]          @ 020CEBC8 ba87cde1
    strh     r8, [sp, #0x7c]          @ 020CEBCC bc87cde1
    bl       thunk_02088E5C           @ 020CEBD0 a1e8feeb
    ldr      r0, [r4]                 @ 020CEBD4 000094e5
    add      r0, r0, #0x400           @ 020CEBD8 010b80e2
    strh     r7, [r0, #0xc6]          @ 020CEBDC b67cc0e1
loc_020CEBE0:
    ldr      r6, [pc, #0x4a4]         @ 020CEBE0 a4649fe5
    mov      fp, #0                   @ 020CEBE4 00b0a0e3
    ldr      r2, [r6]                 @ 020CEBE8 002096e5
    add      r0, r2, #0x300           @ 020CEBEC 030c82e2
    ldrsh    r1, [r0, #0x2c]          @ 020CEBF0 fc12d0e1
    ldrsh    r0, [r0, #0x2e]          @ 020CEBF4 fe02d0e1
    add      r0, r1, r0               @ 020CEBF8 000081e0
    add      r0, r2, r0, lsl #1       @ 020CEBFC 800082e0
    add      r0, r0, #0x500           @ 020CEC00 050c80e2
    ldrsh    r0, [r0, #0x30]          @ 020CEC04 f003d0e1
    bl       sub_020D5F58             @ 020CEC08 d21c00eb
    mov      sb, r0                   @ 020CEC0C 0090a0e1
    ldr      r0, [pc, #0x478]         @ 020CEC10 78049fe5
    mvn      r8, #0                   @ 020CEC14 0080e0e3
    sub      r0, r0, #1               @ 020CEC18 010040e2
    str      r0, [sp, #0xc]           @ 020CEC1C 0c008de5
    rsb      r0, r8, #0x11c           @ 020CEC20 470f68e2
    str      r0, [sp, #0x18]          @ 020CEC24 18008de5
    add      r0, r8, #0x318           @ 020CEC28 c60f88e2
    str      r0, [sp, #0x20]          @ 020CEC2C 20008de5
    ldr      r0, [pc, #0x458]         @ 020CEC30 58049fe5
    mov      r4, fp                   @ 020CEC34 0b40a0e1
    sub      r0, r0, #0x930           @ 020CEC38 930e40e2
    add      r7, sp, #0x30            @ 020CEC3C 30708de2
    str      r0, [sp, #0x1c]          @ 020CEC40 1c008de5

@ ======================================================================
@ sub_020CEC44  [arm]  addr=0x020CEC44 size=0x150  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CEEB4, sub_020AC8E4, msg_copy_string_pack1_page5_slot0, sub_0208927C, sub_020892A4, sub_02106474, sub_020CA9F8, sub_020CED94 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CEC44:
    .arm
    add      r0, sb, r4, lsl #1       @ 020CEC44 840089e0
    ldrsh    r0, [r0, #0x1c]          @ 020CEC48 fc01d0e1
    cmp      r0, #0                   @ 020CEC4C 000050e3
    blt      sub_020CEEB4             @ 020CEC50 970000ba
    bl       sub_020AC8E4             @ 020CEC54 2277ffeb
    ldrsb    r0, [r0]                 @ 020CEC58 d000d0e1
    ldr      r1, [pc, #0x430]         @ 020CEC5C 30149fe5
    add      r0, r0, #0x1d            @ 020CEC60 1d0080e2
    bl       msg_copy_string_pack1_page5_slot0 @ 020CEC64 12f5ffeb
    ldr      r0, [r6]                 @ 020CEC68 000096e5
    lsl      sl, r4, #5               @ 020CEC6C 84a2a0e1
    add      r5, r0, #0x74            @ 020CEC70 745080e2
    ldr      r0, [pc, #0x418]         @ 020CEC74 18049fe5
    str      r8, [sp]                 @ 020CEC78 00808de5
    str      r0, [sp, #4]             @ 020CEC7C 04008de5
    add      r0, r5, #0x400           @ 020CEC80 010b85e2
    mov      r1, #0x26                @ 020CEC84 2610a0e3
    add      r2, sl, #0x18            @ 020CEC88 18208ae2
    mov      r3, fp                   @ 020CEC8C 0b30a0e1
    bl       sub_0208927C             @ 020CEC90 79e9feeb
    add      r0, r5, #0x400           @ 020CEC94 010b85e2
    bl       sub_020892A4             @ 020CEC98 81e9feeb
    add      r0, sb, r4, lsl #1       @ 020CEC9C 840089e0
    ldrsh    r0, [r0, #0x1c]          @ 020CECA0 fc01d0e1
    bl       sub_020AC8E4             @ 020CECA4 0e77ffeb
    ldrsh    r0, [r0, #4]             @ 020CECA8 f400d0e1
    bl       sub_02106474             @ 020CECAC f0dd00eb
    ldr      r1, [r6]                 @ 020CECB0 001096e5
    add      r5, sl, #0x28            @ 020CECB4 28508ae2
    add      r1, r1, #0x74            @ 020CECB8 741081e2
    str      r8, [sp]                 @ 020CECBC 00808de5
    str      r0, [sp, #4]             @ 020CECC0 04008de5
    mov      r0, r1                   @ 020CECC4 0100a0e1
    str      r1, [sp, #0x14]          @ 020CECC8 14108de5
    add      r0, r0, #0x400           @ 020CECCC 010b80e2
    mov      r1, #0x66                @ 020CECD0 6610a0e3
    mov      r2, r5                   @ 020CECD4 0520a0e1
    mov      r3, fp                   @ 020CECD8 0b30a0e1
    bl       sub_0208927C             @ 020CECDC 66e9feeb
    ldr      r0, [sp, #0x14]          @ 020CECE0 14009de5
    add      r0, r0, #0x400           @ 020CECE4 010b80e2
    bl       sub_020892A4             @ 020CECE8 6de9feeb
    add      r0, sb, r4, lsl #1       @ 020CECEC 840089e0
    ldrsh    r0, [r0, #0x22]          @ 020CECF0 f202d0e1
    ldr      r1, [pc, #0x39c]         @ 020CECF4 9c139fe5
    bl       sub_020CA9F8             @ 020CECF8 3eefffeb
    ldr      r0, [r6]                 @ 020CECFC 000096e5
    mov      r1, #0xc8                @ 020CED00 c810a0e3
    add      r0, r0, #0x74            @ 020CED04 740080e2
    str      r0, [sp, #0x10]          @ 020CED08 10008de5
    ldr      r0, [pc, #0x384]         @ 020CED0C 84039fe5
    str      r8, [sp]                 @ 020CED10 00808de5
    str      r0, [sp, #4]             @ 020CED14 04008de5
    ldr      r0, [sp, #0x10]          @ 020CED18 10009de5
    add      r2, sl, #0x20            @ 020CED1C 20208ae2
    add      r0, r0, #0x400           @ 020CED20 010b80e2
    mov      r3, fp                   @ 020CED24 0b30a0e1
    bl       sub_0208927C             @ 020CED28 53e9feeb
    ldr      r0, [sp, #0x10]          @ 020CED2C 10009de5
    add      r0, r0, #0x400           @ 020CED30 010b80e2
    bl       sub_020892A4             @ 020CED34 5ae9feeb
    add      r0, sb, r4, lsl #1       @ 020CED38 840089e0
    ldrsh    r0, [r0, #0x1c]          @ 020CED3C fc01d0e1
    cmp      r0, #0                   @ 020CED40 000050e3
    blt      sub_020CED94             @ 020CED44 120000ba
    cmp      r0, #0x17                @ 020CED48 170050e3
    bgt      sub_020CED94             @ 020CED4C 100000ca
    mov      r0, #0x56                @ 020CED50 5600a0e3
    stm      sp, {r0, r5}             @ 020CED54 21008de8
    mov      r0, r7                   @ 020CED58 0700a0e1
    mov      r1, #0x20                @ 020CED5C 2010a0e3
    mov      r2, fp                   @ 020CED60 0b20a0e1
    mov      r3, #0xb                 @ 020CED64 0b30a0e3
    bl       sub_020CA7AC             @ 020CED68 8feeffeb
    str      fp, [sp]                 @ 020CED6C 00b08de5
    str      r7, [sp, #4]             @ 020CED70 04708de5
    ldr      r1, [r6]                 @ 020CED74 001096e5
    add      r0, r4, #2               @ 020CED78 020084e2
    add      r1, r1, #0x460           @ 020CED7C 461e81e2
    add      r0, r1, r0, lsl #2       @ 020CED80 000181e0
    ldr      r1, [sp, #0xc]           @ 020CED84 0c109de5
    mov      r2, fp                   @ 020CED88 0b20a0e1
loc_020CED8C:
    mov      r3, #6                   @ 020CED8C 0630a0e3
    b        loc_020CEEB0             @ 020CED90 460000ea

@ ======================================================================
@ sub_020CED94  [arm]  addr=0x020CED94 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CEDEC, sub_020AC8E4, sub_020CA7AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CED94:
    .arm
    cmp      r0, #0x18                @ 020CED94 180050e3
    blt      sub_020CEDEC             @ 020CED98 130000ba
    cmp      r0, #0xe1                @ 020CED9C e10050e3
    bgt      sub_020CEDEC             @ 020CEDA0 110000ca
    bl       sub_020AC8E4             @ 020CEDA4 ce76ffeb
    mov      r1, #0x56                @ 020CEDA8 5610a0e3
    stm      sp, {r1, r5}             @ 020CEDAC 22008de8
    ldr      r1, [r0, #0xc]           @ 020CEDB0 0c1090e5
    mov      r0, r7                   @ 020CEDB4 0700a0e1
    ldrh     r3, [r1]                 @ 020CEDB8 b030d1e1
    mov      r1, #0x20                @ 020CEDBC 2010a0e3
    mov      r2, #0                   @ 020CEDC0 0020a0e3
    bl       sub_020CA7AC             @ 020CEDC4 78eeffeb
    mov      r0, #0                   @ 020CEDC8 0000a0e3
    stm      sp, {r0, r7}             @ 020CEDCC 81008de8
    ldr      r1, [r6]                 @ 020CEDD0 001096e5
    add      r0, r4, #2               @ 020CEDD4 020084e2
    add      r1, r1, #0x460           @ 020CEDD8 461e81e2
    add      r0, r1, r0, lsl #2       @ 020CEDDC 000181e0
    ldr      r1, [sp, #0xc]           @ 020CEDE0 0c109de5
    mov      r2, #0                   @ 020CEDE4 0020a0e3
    b        loc_020CED8C             @ 020CEDE8 e7ffffea

@ ======================================================================
@ sub_020CEDEC  [arm]  addr=0x020CEDEC size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CEE04
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CEDEC:
    .arm
    cmp      r0, #0xe2                @ 020CEDEC e20050e3
    blt      sub_020CEE04             @ 020CEDF0 030000ba
    ldr      r1, [sp, #0x18]          @ 020CEDF4 18109de5
    cmp      r0, r1                   @ 020CEDF8 010050e1
    bgt      sub_020CEE04             @ 020CEDFC 000000ca
    b        sub_020CEE70             @ 020CEE00 1a0000ea

@ ======================================================================
@ sub_020CEE04  [arm]  addr=0x020CEE04 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CEE70, sub_0210CF30, sub_020CA7AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CEE04:
    .arm
    ldr      r1, [sp, #0x1c]          @ 020CEE04 1c109de5
    cmp      r0, r1                   @ 020CEE08 010050e1
    blt      sub_020CEE70             @ 020CEE0C 170000ba
    ldr      r1, [sp, #0x20]          @ 020CEE10 20109de5
    cmp      r0, r1                   @ 020CEE14 010050e1
    bgt      sub_020CEE70             @ 020CEE18 140000ca
    bl       sub_0210CF30             @ 020CEE1C 43f800eb
    lsl      r0, r0, #0x18            @ 020CEE20 000ca0e1
    asrs     r3, r0, #0x18            @ 020CEE24 403cb0e1
    add      r1, sl, #0x37            @ 020CEE28 37108ae2
    mov      r0, #0x56                @ 020CEE2C 5600a0e3
    stm      sp, {r0, r1}             @ 020CEE30 03008de8
    movmi    r3, #9                   @ 020CEE34 0930a043
    mov      r0, r7                   @ 020CEE38 0700a0e1
    mov      r1, #0x20                @ 020CEE3C 2010a0e3
    mov      r2, #0                   @ 020CEE40 0020a0e3
    bl       sub_020CA7AC             @ 020CEE44 58eeffeb
    mov      r0, #0                   @ 020CEE48 0000a0e3
    stm      sp, {r0, r7}             @ 020CEE4C 81008de8
    ldr      r1, [r6]                 @ 020CEE50 001096e5
    add      r0, r4, #2               @ 020CEE54 020084e2
    add      r1, r1, #0x460           @ 020CEE58 461e81e2
    add      r0, r1, r0, lsl #2       @ 020CEE5C 000181e0
    mov      r1, #0x37                @ 020CEE60 3710a0e3
    mov      r2, #0                   @ 020CEE64 0020a0e3
    mov      r3, #8                   @ 020CEE68 0830a0e3
    b        loc_020CEEB0             @ 020CEE6C 0f0000ea

@ ======================================================================
@ sub_020CEE70  [arm]  addr=0x020CEE70 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA7AC, sub_020CA7D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CEE70:
    .arm
    mov      r0, #0x56                @ 020CEE70 5600a0e3
    mov      r2, #0                   @ 020CEE74 0020a0e3
    stm      sp, {r0, r5}             @ 020CEE78 21008de8
    mov      r0, r7                   @ 020CEE7C 0700a0e1
    mov      r1, #0x20                @ 020CEE80 2010a0e3
    mov      r3, r2                   @ 020CEE84 0230a0e1
    bl       sub_020CA7AC             @ 020CEE88 47eeffeb
    mov      r0, #0                   @ 020CEE8C 0000a0e3
    stm      sp, {r0, r7}             @ 020CEE90 81008de8
    ldr      r1, [r6]                 @ 020CEE94 001096e5
    add      r0, r4, #2               @ 020CEE98 020084e2
    add      r1, r1, #0x460           @ 020CEE9C 461e81e2
    add      r0, r1, r0, lsl #2       @ 020CEEA0 000181e0
    ldr      r1, [pc, #0x1e4]         @ 020CEEA4 e4119fe5
    mov      r2, #0                   @ 020CEEA8 0020a0e3
    mov      r3, #7                   @ 020CEEAC 0730a0e3
loc_020CEEB0:
    bl       sub_020CA7D4             @ 020CEEB0 47eeffeb

@ ======================================================================
@ sub_020CEEB4  [arm]  addr=0x020CEEB4 size=0x1F0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CEC44, msg_copy_string_pack1_page5_slot0, sub_0208927C, sub_020892A4, sub_020A51B8, sub_020CA7AC, sub_020CA7D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CEEB4:
    .arm
    add      r0, r4, #1               @ 020CEEB4 010084e2
    lsl      r0, r0, #0x10            @ 020CEEB8 0008a0e1
    asr      r4, r0, #0x10            @ 020CEEBC 4048a0e1
    cmp      r4, #3                   @ 020CEEC0 030054e3
    blt      sub_020CEC44             @ 020CEEC4 5effffba
    ldr      sl, [pc, #0x1cc]         @ 020CEEC8 cca19fe5
    mov      r4, #0x1b                @ 020CEECC 1b40a0e3
    mov      r0, r4                   @ 020CEED0 0400a0e1
    mov      r1, sl                   @ 020CEED4 0a10a0e1
    bl       msg_copy_string_pack1_page5_slot0 @ 020CEED8 75f4ffeb
    ldr      r5, [pc, #0x1a8]         @ 020CEEDC a8519fe5
    mov      r6, #0x26                @ 020CEEE0 2660a0e3
    mov      fp, #0x78                @ 020CEEE4 78b0a0e3
    mov      r7, #0                   @ 020CEEE8 0070a0e3
    ldr      r0, [r5]                 @ 020CEEEC 000095e5
    sub      r8, r4, #0x1c            @ 020CEEF0 1c8044e2
    add      r4, r0, #0x74            @ 020CEEF4 744080e2
    mov      r1, r6                   @ 020CEEF8 0610a0e1
    mov      r2, fp                   @ 020CEEFC 0b20a0e1
    stm      sp, {r8, sl}             @ 020CEF00 00058de8
    add      r0, r4, #0x400           @ 020CEF04 010b84e2
    mov      r3, r7                   @ 020CEF08 0730a0e1
    bl       sub_0208927C             @ 020CEF0C dae8feeb
    add      r0, r4, #0x400           @ 020CEF10 010b84e2
    bl       sub_020892A4             @ 020CEF14 e2e8feeb
    str      r7, [sp]                 @ 020CEF18 00708de5
    ldr      r0, [sb, #0x28]          @ 020CEF1C 280099e5
    ldr      r3, [pc, #0x16c]         @ 020CEF20 6c319fe5
    asr      r1, r0, #0x1f            @ 020CEF24 c01fa0e1
    mov      r2, #6                   @ 020CEF28 0620a0e3
    bl       sub_020A51B8             @ 020CEF2C a158ffeb
    ldr      r0, [r5]                 @ 020CEF30 000095e5
    mov      r2, fp                   @ 020CEF34 0b20a0e1
    add      r4, r0, #0x74            @ 020CEF38 744080e2
    mov      fp, #0xac                @ 020CEF3C acb0a0e3
    ldr      r0, [pc, #0x14c]         @ 020CEF40 4c019fe5
    str      r8, [sp]                 @ 020CEF44 00808de5
    str      r0, [sp, #4]             @ 020CEF48 04008de5
    add      r0, r4, #0x400           @ 020CEF4C 010b84e2
    mov      r1, fp                   @ 020CEF50 0b10a0e1
    mov      r3, r7                   @ 020CEF54 0730a0e1
    bl       sub_0208927C             @ 020CEF58 c7e8feeb
    add      r0, r4, #0x400           @ 020CEF5C 010b84e2
    bl       sub_020892A4             @ 020CEF60 cfe8feeb
    mov      r0, #0x1c                @ 020CEF64 1c00a0e3
    mov      r1, sl                   @ 020CEF68 0a10a0e1
    bl       msg_copy_string_pack1_page5_slot0 @ 020CEF6C 50f4ffeb
    ldr      r0, [r5]                 @ 020CEF70 000095e5
    mov      r1, r6                   @ 020CEF74 0610a0e1
    mov      r6, #0x89                @ 020CEF78 8960a0e3
    add      r4, r0, #0x74            @ 020CEF7C 744080e2
    stm      sp, {r8, sl}             @ 020CEF80 00058de8
    add      r0, r4, #0x400           @ 020CEF84 010b84e2
    mov      r2, r6                   @ 020CEF88 0620a0e1
    mov      r3, r7                   @ 020CEF8C 0730a0e1
    bl       sub_0208927C             @ 020CEF90 b9e8feeb
    add      r0, r4, #0x400           @ 020CEF94 010b84e2
    bl       sub_020892A4             @ 020CEF98 c1e8feeb
    str      r7, [sp]                 @ 020CEF9C 00708de5
    ldr      r0, [sb, #0x2c]          @ 020CEFA0 2c0099e5
    mov      r2, #6                   @ 020CEFA4 0620a0e3
    mov      r3, sl                   @ 020CEFA8 0a30a0e1
    asr      r1, r0, #0x1f            @ 020CEFAC c01fa0e1
    bl       sub_020A51B8             @ 020CEFB0 8058ffeb
    ldr      r0, [r5]                 @ 020CEFB4 000095e5
    mov      r1, fp                   @ 020CEFB8 0b10a0e1
    add      r4, r0, #0x74            @ 020CEFBC 744080e2
    mov      r2, r6                   @ 020CEFC0 0620a0e1
    add      r0, r4, #0x400           @ 020CEFC4 010b84e2
    mov      r3, r7                   @ 020CEFC8 0730a0e1
    stm      sp, {r8, sl}             @ 020CEFCC 00058de8
    bl       sub_0208927C             @ 020CEFD0 a9e8feeb
    add      r0, r4, #0x400           @ 020CEFD4 010b84e2
    bl       sub_020892A4             @ 020CEFD8 b1e8feeb
    mov      r0, #0x80                @ 020CEFDC 8000a0e3
    str      r0, [sp]                 @ 020CEFE0 00008de5
    mov      r0, #0x10                @ 020CEFE4 1000a0e3
    mov      r8, #0x20                @ 020CEFE8 2080a0e3
    add      r4, sp, #0x30            @ 020CEFEC 30408de2
    str      r0, [sp, #4]             @ 020CEFF0 04008de5
    mov      r0, r4                   @ 020CEFF4 0400a0e1
    mov      r1, r8                   @ 020CEFF8 0810a0e1
    mov      r2, r7                   @ 020CEFFC 0720a0e1
    mov      r3, r7                   @ 020CF000 0730a0e1
    bl       sub_020CA7AC             @ 020CF004 e8edffeb
    str      r7, [sp]                 @ 020CF008 00708de5
    str      r4, [sp, #4]             @ 020CF00C 04408de5
    ldr      r0, [r5]                 @ 020CF010 000095e5
    rsb      r1, r6, #0xc30           @ 020CF014 c31e66e2
    mov      r2, r7                   @ 020CF018 0720a0e1
    add      r0, r0, #0x460           @ 020CF01C 460e80e2
    mov      r3, #4                   @ 020CF020 0430a0e3
    bl       sub_020CA7D4             @ 020CF024 eaedffeb
    mov      r0, #8                   @ 020CF028 0800a0e3
    str      r0, [sp]                 @ 020CF02C 00008de5
    mov      r0, #0xa8                @ 020CF030 a800a0e3
    str      r0, [sp, #4]             @ 020CF034 04008de5
    mov      r1, r8                   @ 020CF038 0810a0e1
    mov      r0, r4                   @ 020CF03C 0400a0e1
    mov      r2, r7                   @ 020CF040 0720a0e1
    mov      r3, r7                   @ 020CF044 0730a0e1
    bl       sub_020CA7AC             @ 020CF048 d7edffeb
    str      r7, [sp]                 @ 020CF04C 00708de5
    str      r4, [sp, #4]             @ 020CF050 04408de5
    ldr      r0, [r5]                 @ 020CF054 000095e5
    ldr      r1, [pc, #0x40]          @ 020CF058 40109fe5
    add      r0, r0, #0x64            @ 020CF05C 640080e2
    mov      r2, r7                   @ 020CF060 0720a0e1
    add      r0, r0, #0x400           @ 020CF064 010b80e2
    mov      r3, #5                   @ 020CF068 0530a0e3
    bl       sub_020CA7D4             @ 020CF06C d8edffeb
    ldr      r0, [r5]                 @ 020CF070 000095e5
    add      r0, r0, #0x400           @ 020CF074 010b80e2
    ldrsh    r1, [r0, #0xc4]          @ 020CF078 f41cd0e1
    add      r1, r1, #1               @ 020CF07C 011081e2
    strh     r1, [r0, #0xc4]          @ 020CF080 b41cc0e1
    add      sp, sp, #0x84            @ 020CF084 84d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CF088 f08fbde8
    .word    0x0223AFF0          @ 020CF08C
    .word    0x00000B4B          @ 020CF090
    .word    0x0223B30C          @ 020CF094
    .word    0x0223B2FC          @ 020CF098
    .word    0x0223B32C          @ 020CF09C
    .word    0x0000070F          @ 020CF0A0

@ ======================================================================
@ sub_020CF0A4  [arm]  addr=0x020CF0A4 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF0A4:
    .arm
    ldr      r0, [pc, #0x10]          @ 020CF0A4 10009fe5
    mov      r1, #1                   @ 020CF0A8 0110a0e3
    ldr      r0, [r0]                 @ 020CF0AC 000090e5
    add      r0, r0, #0x500           @ 020CF0B0 050c80e2
    strh     r1, [r0, #0x2c]          @ 020CF0B4 bc12c0e1
    bx       lr                       @ 020CF0B8 1eff2fe1
    .word    0x0223AFF0          @ 020CF0BC

@ ======================================================================
@ sub_020CF0C0  [arm]  addr=0x020CF0C0 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA888, sub_020892D0, sub_02089218, gfx_draw_clipped
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF0C0:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020CF0C0 78402de9
    sub      sp, sp, #0xc             @ 020CF0C4 0cd04de2
    ldr      r5, [pc, #0xc4]          @ 020CF0C8 c4509fe5
    ldr      r1, [r5]                 @ 020CF0CC 001095e5
    add      r0, r1, #0x500           @ 020CF0D0 050c81e2
    ldrsh    r0, [r0, #0x2c]          @ 020CF0D4 fc02d0e1
    cmp      r0, #0                   @ 020CF0D8 000050e3
    addeq    sp, sp, #0xc             @ 020CF0DC 0cd08d02
    popeq    {r3, r4, r5, r6, pc}     @ 020CF0E0 7880bd08
    add      r1, r1, #0xc8            @ 020CF0E4 c81081e2
    mov      r4, #0                   @ 020CF0E8 0040a0e3
    mov      r0, r4                   @ 020CF0EC 0400a0e1
    add      r2, r1, #0x400           @ 020CF0F0 012b81e2
    mov      r1, #4                   @ 020CF0F4 0410a0e3
    bl       sub_020CA888             @ 020CF0F8 e2edffeb
    ldr      r1, [r5]                 @ 020CF0FC 001095e5
    add      r0, r1, #0x500           @ 020CF100 050c81e2
    ldrsh    r0, [r0, #0x2e]          @ 020CF104 fe02d0e1
    cmp      r0, #0                   @ 020CF108 000050e3
    beq      loc_020CF138             @ 020CF10C 0900000a
    add      r0, r1, #0xdc            @ 020CF110 dc0081e2
    add      r0, r0, #0x400           @ 020CF114 010b80e2
    bl       sub_020892D0             @ 020CF118 6ce8feeb
    ldr      r0, [r5]                 @ 020CF11C 000095e5
    add      r0, r0, #0xdc            @ 020CF120 dc0080e2
    add      r0, r0, #0x400           @ 020CF124 010b80e2
    bl       sub_02089218             @ 020CF128 3ae8feeb
    ldr      r0, [r5]                 @ 020CF12C 000095e5
    add      r0, r0, #0x500           @ 020CF130 050c80e2
    strh     r4, [r0, #0x2e]          @ 020CF134 be42c0e1
loc_020CF138:
    ldr      r0, [pc, #0x54]          @ 020CF138 54009fe5
    mov      r6, #0                   @ 020CF13C 0060a0e3
    ldr      r0, [r0]                 @ 020CF140 000090e5
    mov      r5, #0x20                @ 020CF144 2050a0e3
    add      r0, r0, #0x500           @ 020CF148 050c80e2
    strh     r6, [r0, #0x2c]          @ 020CF14C bc62c0e1
    str      r5, [sp]                 @ 020CF150 00508de5
    mov      r4, #0x18                @ 020CF154 1840a0e3
    stmib    sp, {r4, r6}             @ 020CF158 50008de9
    mov      r0, r6                   @ 020CF15C 0600a0e1
    mov      r2, r6                   @ 020CF160 0620a0e1
    mov      r3, r6                   @ 020CF164 0630a0e1
    mov      r1, #1                   @ 020CF168 0110a0e3
    bl       gfx_draw_clipped         @ 020CF16C e0b8feeb
    str      r5, [sp]                 @ 020CF170 00508de5
    mov      r0, r6                   @ 020CF174 0600a0e1
    mov      r1, r6                   @ 020CF178 0610a0e1
    mov      r2, r6                   @ 020CF17C 0620a0e1
    mov      r3, r6                   @ 020CF180 0630a0e1
    stmib    sp, {r4, r6}             @ 020CF184 50008de9
    bl       gfx_draw_clipped         @ 020CF188 d9b8feeb
    add      sp, sp, #0xc             @ 020CF18C 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020CF190 7880bde8
    .word    0x0223AFF0          @ 020CF194

@ ======================================================================
@ sub_020CF198  [arm]  addr=0x020CF198 size=0x6C  category=unknown
@   - Contains a loop
@   - Calls: sub_020CA4BC, thunk_0207A3C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF198:
    .arm
    push     {r4, lr}                 @ 020CF198 10402de9
    sub      sp, sp, #0x10            @ 020CF19C 10d04de2
    ldr      ip, [pc, #0x58]          @ 020CF1A0 58c09fe5 | ptr 0x02140C5C
    add      r3, sp, #0               @ 020CF1A4 00308de2
    mov      r2, #4                   @ 020CF1A8 0420a0e3
loc_020CF1AC:
    ldrh     r0, [ip, #2]             @ 020CF1AC b200dce1
    ldrh     r1, [ip], #4             @ 020CF1B0 b410dce0
    subs     r2, r2, #1               @ 020CF1B4 012052e2
    strh     r0, [r3, #2]             @ 020CF1B8 b200c3e1
    strh     r1, [r3], #4             @ 020CF1BC b410c3e0
    bne      loc_020CF1AC             @ 020CF1C0 f9ffff1a
    mov      r4, #1                   @ 020CF1C4 0140a0e3
    add      r0, sp, #0               @ 020CF1C8 00008de2
    mov      r1, r4                   @ 020CF1CC 0410a0e1
    bl       sub_020CA4BC             @ 020CF1D0 b9ecffeb
    cmp      r0, #0                   @ 020CF1D4 000050e3
    addeq    sp, sp, #0x10            @ 020CF1D8 10d08d02
    moveq    r0, r4                   @ 020CF1DC 0400a001
    popeq    {r4, pc}                 @ 020CF1E0 1080bd08
    bl       thunk_0207A3C0           @ 020CF1E4 75acfeeb
    tst      r0, #2                   @ 020CF1E8 020010e3
    moveq    r4, #0                   @ 020CF1EC 0040a003
    lsl      r0, r4, #0x10            @ 020CF1F0 0408a0e1
    asr      r0, r0, #0x10            @ 020CF1F4 4008a0e1
    add      sp, sp, #0x10            @ 020CF1F8 10d08de2
    pop      {r4, pc}                 @ 020CF1FC 1080bde8
    .word    0x02140C5C          @ 020CF200

@ ======================================================================
@ sub_020CF204  [arm]  addr=0x020CF204 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF204:
    .arm
    ldr      r3, [pc, #0x30]          @ 020CF204 30309fe5
    mov      r0, #0                   @ 020CF208 0000a0e3
    ldr      r2, [r3]                 @ 020CF20C 002093e5
    ldr      ip, [pc, #0x28]          @ 020CF210 28c09fe5 | func pointer
    add      r2, r2, #0x500           @ 020CF214 052c82e2
    strh     r0, [r2, #0x2c]          @ 020CF218 bc02c2e1
    ldr      r2, [r3]                 @ 020CF21C 002093e5
    mov      r1, #4                   @ 020CF220 0410a0e3
    add      r2, r2, #0x500           @ 020CF224 052c82e2
    strh     r0, [r2, #0x2e]          @ 020CF228 be02c2e1
    ldr      r2, [r3]                 @ 020CF22C 002093e5
    add      r2, r2, #0xc8            @ 020CF230 c82082e2
    add      r2, r2, #0x400           @ 020CF234 012b82e2
    bx       ip                       @ 020CF238 1cff2fe1
    .word    0x0223AFF0          @ 020CF23C
    .word    0x020CA784          @ 020CF240 | func pointer -> sub_020CA784

@ ======================================================================
@ sub_020CF244  [arm]  addr=0x020CF244 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA888, sub_020892D0, sub_02089218
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF244:
    .arm
    push     {r3, r4, r5, lr}         @ 020CF244 38402de9
    ldr      r5, [pc, #0x58]          @ 020CF248 58509fe5
    mov      r4, #0                   @ 020CF24C 0040a0e3
    ldr      r1, [r5]                 @ 020CF250 001095e5
    mov      r0, r4                   @ 020CF254 0400a0e1
    add      r1, r1, #0xc8            @ 020CF258 c81081e2
    add      r2, r1, #0x400           @ 020CF25C 012b81e2
    mov      r1, #4                   @ 020CF260 0410a0e3
    bl       sub_020CA888             @ 020CF264 87edffeb
    ldr      r1, [r5]                 @ 020CF268 001095e5
    add      r0, r1, #0x500           @ 020CF26C 050c81e2
    ldrsh    r0, [r0, #0x2e]          @ 020CF270 fe02d0e1
    cmp      r0, #0                   @ 020CF274 000050e3
    popeq    {r3, r4, r5, pc}         @ 020CF278 3880bd08
    add      r0, r1, #0xdc            @ 020CF27C dc0081e2
    add      r0, r0, #0x400           @ 020CF280 010b80e2
    bl       sub_020892D0             @ 020CF284 11e8feeb
    ldr      r0, [r5]                 @ 020CF288 000095e5
    add      r0, r0, #0xdc            @ 020CF28C dc0080e2
    add      r0, r0, #0x400           @ 020CF290 010b80e2
    bl       sub_02089218             @ 020CF294 dfe7feeb
    ldr      r0, [r5]                 @ 020CF298 000095e5
    add      r0, r0, #0x500           @ 020CF29C 050c80e2
    strh     r4, [r0, #0x2e]          @ 020CF2A0 be42c0e1
    pop      {r3, r4, r5, pc}         @ 020CF2A4 3880bde8
    .word    0x0223AFF0          @ 020CF2A8

@ ======================================================================
@ sub_020CF2AC  [arm]  addr=0x020CF2AC size=0x178  category=unknown
@   - General logic (not yet identified)
@   - Calls: gfx_draw_clipped, thunk_02088128, sub_02087A48, sub_020881FC, thunk_02088E5C, sub_020D5F58
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF2AC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CF2AC f04f2de9
    sub      sp, sp, #0x6c            @ 020CF2B0 6cd04de2
    ldr      r4, [pc, #0x27c]         @ 020CF2B4 7c429fe5
    ldr      r0, [r4]                 @ 020CF2B8 000094e5
    add      r0, r0, #0x500           @ 020CF2BC 050c80e2
    ldrsh    r0, [r0, #0x2c]          @ 020CF2C0 fc02d0e1
    cmp      r0, #1                   @ 020CF2C4 010050e3
    addne    sp, sp, #0x6c            @ 020CF2C8 6cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CF2CC f08fbd18
    mov      sb, #0x20                @ 020CF2D0 2090a0e3
    mov      r8, #0                   @ 020CF2D4 0080a0e3
    mov      r7, #1                   @ 020CF2D8 0170a0e3
    str      sb, [sp]                 @ 020CF2DC 00908de5
    mov      r5, #0x18                @ 020CF2E0 1850a0e3
    stmib    sp, {r5, r8}             @ 020CF2E4 20018de9
    mov      r0, r8                   @ 020CF2E8 0800a0e1
    mov      r1, r7                   @ 020CF2EC 0710a0e1
    mov      r2, r8                   @ 020CF2F0 0820a0e1
    mov      r3, r8                   @ 020CF2F4 0830a0e1
    bl       gfx_draw_clipped         @ 020CF2F8 7db8feeb
    str      sb, [sp]                 @ 020CF2FC 00908de5
    mov      r0, r8                   @ 020CF300 0800a0e1
    mov      r1, r8                   @ 020CF304 0810a0e1
    mov      r2, r8                   @ 020CF308 0820a0e1
    mov      r3, r8                   @ 020CF30C 0830a0e1
    stmib    sp, {r5, r8}             @ 020CF310 20018de9
    bl       gfx_draw_clipped         @ 020CF314 76b8feeb
    mov      r6, #0x3d                @ 020CF318 3d60a0e3
    mov      r0, r6                   @ 020CF31C 0600a0e1
    bl       thunk_02088128           @ 020CF320 80e3feeb
    mov      r0, #0x15                @ 020CF324 1500a0e3
    mov      r5, #3                   @ 020CF328 0350a0e3
    strh     r0, [sp, #0x12]          @ 020CF32C b201cde1
    strh     r0, [sp, #0x16]          @ 020CF330 b601cde1
    mov      r0, #0x1a                @ 020CF334 1a00a0e3
    strh     r0, [sp, #0x14]          @ 020CF338 b401cde1
    strh     sb, [sp, #0x10]          @ 020CF33C b091cde1
    strh     r8, [sp, #0xe]           @ 020CF340 be80cde1
    strh     r5, [sp, #0xc]           @ 020CF344 bc50cde1
    mov      r0, #2                   @ 020CF348 0200a0e3
    str      r0, [sp]                 @ 020CF34C 00008de5
    add      r1, sp, #0x10            @ 020CF350 10108de2
    str      r1, [sp, #4]             @ 020CF354 04108de5
    add      r0, sp, #0xc             @ 020CF358 0c008de2
    str      r0, [sp, #8]             @ 020CF35C 08008de5
    mov      r0, r8                   @ 020CF360 0800a0e1
    mov      r1, r7                   @ 020CF364 0710a0e1
    mov      r2, r6                   @ 020CF368 0620a0e1
    mov      r3, r8                   @ 020CF36C 0830a0e1
    bl       sub_02087A48             @ 020CF370 b4e1feeb
    mov      r0, r6                   @ 020CF374 0600a0e1
    bl       sub_020881FC             @ 020CF378 9fe3feeb
    ldr      r1, [r4]                 @ 020CF37C 001094e5
    add      r0, r1, #0x500           @ 020CF380 050c81e2
    ldrsh    r0, [r0, #0x2e]          @ 020CF384 fe02d0e1
    cmp      r0, #0                   @ 020CF388 000050e3
    bne      loc_020CF3E4             @ 020CF38C 1400001a
    add      r0, r1, #0xdc            @ 020CF390 dc0081e2
    mov      r2, #0x16                @ 020CF394 1620a0e3
    add      r1, sp, #0x3c            @ 020CF398 3c108de2
    add      r0, r0, #0x400           @ 020CF39C 010b80e2
    str      r8, [sp, #0x3c]          @ 020CF3A0 3c808de5
    str      r8, [sp, #0x40]          @ 020CF3A4 40808de5
    str      r8, [sp, #0x44]          @ 020CF3A8 44808de5
    str      r7, [sp, #0x48]          @ 020CF3AC 48708de5
    str      r7, [sp, #0x4c]          @ 020CF3B0 4c708de5
    str      r5, [sp, #0x50]          @ 020CF3B4 50508de5
    str      r7, [sp, #0x58]          @ 020CF3B8 58708de5
    str      r8, [sp, #0x54]          @ 020CF3BC 54808de5
    strh     sb, [sp, #0x5c]          @ 020CF3C0 bc95cde1
    strh     r2, [sp, #0x5e]          @ 020CF3C4 be25cde1
    strh     r8, [sp, #0x60]          @ 020CF3C8 b086cde1
    strh     r8, [sp, #0x62]          @ 020CF3CC b286cde1
    strh     r8, [sp, #0x64]          @ 020CF3D0 b486cde1
    bl       thunk_02088E5C           @ 020CF3D4 a0e6feeb
    ldr      r0, [r4]                 @ 020CF3D8 000094e5
    add      r0, r0, #0x500           @ 020CF3DC 050c80e2
    strh     r7, [r0, #0x2e]          @ 020CF3E0 be72c0e1
loc_020CF3E4:
    ldr      r5, [pc, #0x14c]         @ 020CF3E4 4c519fe5
    ldr      r2, [r5]                 @ 020CF3E8 002095e5
    add      r0, r2, #0x300           @ 020CF3EC 030c82e2
    ldrsh    r1, [r0, #0x2c]          @ 020CF3F0 fc12d0e1
    ldrsh    r0, [r0, #0x2e]          @ 020CF3F4 fe02d0e1
    add      r0, r1, r0               @ 020CF3F8 000081e0
    add      r0, r2, r0, lsl #1       @ 020CF3FC 800082e0
    add      r0, r0, #0x500           @ 020CF400 050c80e2
    ldrsh    r0, [r0, #0x30]          @ 020CF404 f003d0e1
    bl       sub_020D5F58             @ 020CF408 d21a00eb
    mov      sl, #0                   @ 020CF40C 00a0a0e3
    ldr      r8, [pc, #0x124]         @ 020CF410 24819fe5
    mov      sb, r0                   @ 020CF414 0090a0e1
    mvn      r7, #0                   @ 020CF418 0070e0e3
    mov      r6, #0x26                @ 020CF41C 2660a0e3
    mov      fp, sl                   @ 020CF420 0ab0a0e1

@ ======================================================================
@ format_020CF424  [arm]  addr=0x020CF424 size=0x44  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_020CF468, msg_copy_string_pack1_page12_slot1, sub_0208927C, sub_020892A4
@   - Called from 1 known site(s)
@ ======================================================================
format_020CF424:
    .arm
    add      r0, sb, sl, lsl #2       @ 020CF424 0a0189e0
    ldr      r0, [r0, #8]             @ 020CF428 080090e5
    cmp      r0, #0                   @ 020CF42C 000050e3
    blt      format_020CF468          @ 020CF430 0c0000ba
    mov      r1, r8                   @ 020CF434 0810a0e1
    bl       msg_copy_string_pack1_page12_slot1 @ 020CF438 2ff3ffeb
    ldr      r1, [r5]                 @ 020CF43C 001095e5
    lsl      r0, sl, #5               @ 020CF440 8a02a0e1
    add      r4, r1, #0xdc            @ 020CF444 dc4081e2
    add      r2, r0, #0x18            @ 020CF448 182080e2
    mov      r1, r6                   @ 020CF44C 0610a0e1
    add      r0, r4, #0x400           @ 020CF450 010b84e2
    mov      r3, fp                   @ 020CF454 0b30a0e1
    stm      sp, {r7, r8}             @ 020CF458 80018de8
    bl       sub_0208927C             @ 020CF45C 86e7feeb
    add      r0, r4, #0x400           @ 020CF460 010b84e2
    bl       sub_020892A4             @ 020CF464 8ee7feeb

@ ======================================================================
@ format_020CF468  [arm]  addr=0x020CF468 size=0xDC  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_020CF424, sub_020CA7D4, sub_020CA930
@   - Called from 1 known site(s)
@ ======================================================================
format_020CF468:
    .arm
    add      r0, sl, #1               @ 020CF468 01008ae2
    lsl      r0, r0, #0x10            @ 020CF46C 0008a0e1
    asr      sl, r0, #0x10            @ 020CF470 40a8a0e1
    cmp      sl, #4                   @ 020CF474 04005ae3
    blt      format_020CF424          @ 020CF478 e9ffffba
    mov      r6, #0                   @ 020CF47C 0060a0e3
    mov      r3, #0x61                @ 020CF480 6130a0e3
    mov      r2, #0x20                @ 020CF484 2020a0e3
    mov      r1, #0x80                @ 020CF488 8010a0e3
    mov      r0, #0x10                @ 020CF48C 1000a0e3
    str      r3, [sp, #0x18]          @ 020CF490 18308de5
    strb     r2, [sp, #0x30]          @ 020CF494 3020cde5
    str      r1, [sp, #0x1c]          @ 020CF498 1c108de5
    strb     r6, [sp, #0x31]          @ 020CF49C 3160cde5
    str      r0, [sp, #0x20]          @ 020CF4A0 20008de5
    add      r5, sp, #0x18            @ 020CF4A4 18508de2
    str      r6, [sp]                 @ 020CF4A8 00608de5
    ldr      r7, [pc, #0x84]          @ 020CF4AC 84709fe5
    str      r5, [sp, #4]             @ 020CF4B0 04508de5
    ldr      r0, [r7]                 @ 020CF4B4 000097e5
    ldr      r1, [pc, #0x80]          @ 020CF4B8 80109fe5
    add      r0, r0, #0xc8            @ 020CF4BC c80080e2
    mov      r2, r6                   @ 020CF4C0 0620a0e1
    add      r0, r0, #0x400           @ 020CF4C4 010b80e2
    mov      r3, #4                   @ 020CF4C8 0430a0e3
    bl       sub_020CA7D4             @ 020CF4CC c0ecffeb
    ldr      r0, [r7]                 @ 020CF4D0 000097e5
    mov      r4, #1                   @ 020CF4D4 0140a0e3
    add      r0, r0, #0xc8            @ 020CF4D8 c80080e2
    mov      r1, r4                   @ 020CF4DC 0410a0e1
    add      r0, r0, #0x400           @ 020CF4E0 010b80e2
    bl       sub_020CA930             @ 020CF4E4 11edffeb
    mov      r1, #8                   @ 020CF4E8 0810a0e3
    mov      r0, #0xa8                @ 020CF4EC a800a0e3
    str      r1, [sp, #0x1c]          @ 020CF4F0 1c108de5
    str      r0, [sp, #0x20]          @ 020CF4F4 20008de5
    str      r6, [sp]                 @ 020CF4F8 00608de5
    str      r5, [sp, #4]             @ 020CF4FC 04508de5
    ldr      r0, [r7]                 @ 020CF500 000097e5
    mov      r2, r6                   @ 020CF504 0620a0e1
    add      r0, r0, #0xcc            @ 020CF508 cc0080e2
    add      r0, r0, #0x400           @ 020CF50C 010b80e2
    rsb      r1, r4, #0x710           @ 020CF510 711e64e2
    mov      r3, #5                   @ 020CF514 0530a0e3
    bl       sub_020CA7D4             @ 020CF518 adecffeb
    ldr      r0, [r7]                 @ 020CF51C 000097e5
    add      r0, r0, #0x500           @ 020CF520 050c80e2
    ldrsh    r1, [r0, #0x2c]          @ 020CF524 fc12d0e1
    add      r1, r1, #1               @ 020CF528 011081e2
    strh     r1, [r0, #0x2c]          @ 020CF52C bc12c0e1
    add      sp, sp, #0x6c            @ 020CF530 6cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CF534 f08fbde8
    .word    0x0223AFF0          @ 020CF538
    .word    0x0223B35C          @ 020CF53C
    .word    0x00000BA7          @ 020CF540

