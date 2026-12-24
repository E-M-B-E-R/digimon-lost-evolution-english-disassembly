@ FILE 100_unknown_0210F7D0.s  addr=0x0210F7D0-0x02112658  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_0210F7D0  [arm]  addr=0x0210F7D0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210F7FC, sub_02079118
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F7D0:
    .arm
    push     {r4, lr}                 @ 0210F7D0 10402de9
    mov      r4, r0                   @ 0210F7D4 0040a0e1
    ldr      r1, [r4, #0x44]          @ 0210F7D8 441094e5
    tst      r1, #0x80000000          @ 0210F7DC 020111e3
    moveq    r0, #1                   @ 0210F7E0 0100a003
    popeq    {r4, pc}                 @ 0210F7E4 1080bd08
    bl       sub_0210F7FC             @ 0210F7E8 030000eb
    mov      r0, r4                   @ 0210F7EC 0400a0e1
    bl       sub_02079118             @ 0210F7F0 48a6fdeb
    mov      r0, #1                   @ 0210F7F4 0100a0e3
    pop      {r4, pc}                 @ 0210F7F8 1080bde8

@ ======================================================================
@ sub_0210F7FC  [arm]  addr=0x0210F7FC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F7FC:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0210F7FC f0402de9
    sub      sp, sp, #0xc             @ 0210F800 0cd04de2
    mov      r5, r0                   @ 0210F804 0050a0e1
    ldr      r4, [r5, #0x48]          @ 0210F808 484095e5
    mov      r7, #0                   @ 0210F80C 0070a0e3
    mvn      r6, #0                   @ 0210F810 0060e0e3

@ ======================================================================
@ sub_0210F814  [arm]  addr=0x0210F814 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_0210F814, sub_020F8F1C, msg_free_slot
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F814:
    .arm
    add      r0, r4, r7, lsl #2       @ 0210F814 070184e0
    ldr      r0, [r0, #0xb4]          @ 0210F818 b40090e5
    cmp      r0, r6                   @ 0210F81C 060050e1
    beq      loc_0210F830             @ 0210F820 0200000a
    bl       obj_destroy              @ 0210F824 5ed5fdeb
    add      r0, r4, r7, lsl #2       @ 0210F828 070184e0
    str      r6, [r0, #0xb4]          @ 0210F82C b46080e5
loc_0210F830:
    add      r7, r7, #1               @ 0210F830 017087e2
    cmp      r7, #6                   @ 0210F834 060057e3
    blt      sub_0210F814             @ 0210F838 f5ffffba
    ldr      r0, [r4, #0xcc]          @ 0210F83C cc0094e5
    mvn      r6, #0                   @ 0210F840 0060e0e3
    cmp      r0, r6                   @ 0210F844 060050e1
    beq      loc_0210F854             @ 0210F848 0100000a
    bl       obj_destroy              @ 0210F84C 54d5fdeb
    str      r6, [r4, #0xcc]          @ 0210F850 cc6084e5
loc_0210F854:
    add      r0, r4, #0xc             @ 0210F854 0c0084e2
    bl       sub_020F8F1C             @ 0210F858 afa5ffeb
    ldr      r0, [r5, #0x44]          @ 0210F85C 440095e5
    tst      r0, #8                   @ 0210F860 080010e3
    beq      loc_0210F870             @ 0210F864 0100000a
    ldr      r0, [r4]                 @ 0210F868 000094e5
    bl       msg_free_slot            @ 0210F86C e957feeb
loc_0210F870:
    mov      r7, #0                   @ 0210F870 0070a0e3
    mov      r6, #0x50                @ 0210F874 5060a0e3

@ ======================================================================
@ sub_0210F878  [arm]  addr=0x0210F878 size=0x90  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02089218, sub_0210F878, alloc_count_dec, heap_free, sub_0207B7B0, gfx_draw_clipped, resource_ref_release
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F878:
    .arm
    ldr      r0, [r4, #4]             @ 0210F878 040094e5
    mla      r0, r7, r6, r0           @ 0210F87C 970620e0
    bl       sub_02089218             @ 0210F880 64e6fdeb
    add      r7, r7, #1               @ 0210F884 017087e2
    cmp      r7, #6                   @ 0210F888 060057e3
    blt      sub_0210F878             @ 0210F88C f9ffffba
    ldr      r4, [r4, #4]             @ 0210F890 044094e5
    cmp      r4, #0                   @ 0210F894 000054e3
    beq      loc_0210F8A0             @ 0210F898 0000000a
    bl       alloc_count_dec          @ 0210F89C 23aafdeb
loc_0210F8A0:
    ldr      r0, [pc, #0x5c]          @ 0210F8A0 5c009fe5
    mov      r1, r4                   @ 0210F8A4 0410a0e1
    ldr      r0, [r0]                 @ 0210F8A8 000090e5
    bl       heap_free                @ 0210F8AC 9263fceb
    mov      r4, #0                   @ 0210F8B0 0040a0e3
    mov      r6, #0x20                @ 0210F8B4 2060a0e3
    str      r6, [sp]                 @ 0210F8B8 00608de5
    ldr      r0, [r5, #0x1c]          @ 0210F8BC 1c0095e5
    ldr      r1, [r5, #0x20]          @ 0210F8C0 201095e5
    mov      r2, r4                   @ 0210F8C4 0420a0e1
    mov      r3, r4                   @ 0210F8C8 0430a0e1
    bl       sub_0207B7B0             @ 0210F8CC b7affdeb
    str      r6, [sp]                 @ 0210F8D0 00608de5
    mov      r0, #0x18                @ 0210F8D4 1800a0e3
    stmib    sp, {r0, r4}             @ 0210F8D8 11008de9
    ldr      r0, [r5, #0x1c]          @ 0210F8DC 1c0095e5
    ldr      r1, [r5, #0x20]          @ 0210F8E0 201095e5
    mov      r2, r4                   @ 0210F8E4 0420a0e1
    mov      r3, r4                   @ 0210F8E8 0430a0e1
    bl       gfx_draw_clipped         @ 0210F8EC 00b7fdeb
    mov      r0, r4                   @ 0210F8F0 0400a0e1
    bl       resource_ref_release     @ 0210F8F4 2ae5fdeb
    mov      r0, #1                   @ 0210F8F8 0100a0e3
    add      sp, sp, #0xc             @ 0210F8FC 0cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 0210F900 f080bde8
    .word    0x02173614          @ 0210F904

@ ======================================================================
@ sub_0210F908  [arm]  addr=0x0210F908 size=0x4FC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02089268, msg_get_string
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210F908:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210F908 f84f2de9
    sub      sp, sp, #0x40            @ 0210F90C 40d04de2
    ldr      r1, [pc, #0x4b0]         @ 0210F910 b0149fe5 | ptr 0x02145868
    mov      sb, r0                   @ 0210F914 0090a0e1
    ldrh     r6, [r1]                 @ 0210F918 b060d1e1
    ldrh     r5, [r1, #2]             @ 0210F91C b250d1e1
    ldrh     r4, [r1, #4]             @ 0210F920 b440d1e1
    ldrh     r3, [r1, #6]             @ 0210F924 b630d1e1
    ldrh     r2, [r1, #8]             @ 0210F928 b820d1e1
    ldrh     r0, [r1, #0xa]           @ 0210F92C ba00d1e1
    strh     r6, [sp, #0x34]          @ 0210F930 b463cde1
    mov      r6, #0                   @ 0210F934 0060a0e3
    strh     r4, [sp, #0x38]          @ 0210F938 b843cde1
    ldr      r7, [sb, #0x48]          @ 0210F93C 487099e5
    add      fp, sp, #0x34            @ 0210F940 34b08de2
    strh     r5, [sp, #0x36]          @ 0210F944 b653cde1
    strh     r3, [sp, #0x3a]          @ 0210F948 ba33cde1
    strh     r2, [sp, #0x3c]          @ 0210F94C bc23cde1
    strh     r0, [sp, #0x3e]          @ 0210F950 be03cde1
    mvn      r4, #0                   @ 0210F954 0040e0e3
    mov      r8, r6                   @ 0210F958 0680a0e1
    mov      r0, #0x50                @ 0210F95C 5000a0e3
    mul      sl, r6, r0               @ 0210F960 96000ae0
    ldr      r0, [r7, #4]             @ 0210F964 040097e5
    mov      r1, #9                   @ 0210F968 0910a0e3
    add      r0, r0, sl               @ 0210F96C 0a0080e0
    bl       sub_02089268             @ 0210F970 3ce6fdeb
    lsl      r0, r6, #1               @ 0210F974 8600a0e1
    ldrh     r1, [fp, r0]             @ 0210F978 b0109be1
    ldr      r0, [r7]                 @ 0210F97C 000097e5
    bl       msg_get_string           @ 0210F980 b957feeb
    ldr      r5, [r7, #4]             @ 0210F984 045097e5
    mov      r1, r8                   @ 0210F988 0810a0e1
    str      r4, [sp]                 @ 0210F98C 00408de5
    .thumb
loc_0210F990:
    movs     r4, r0                   @ 0210F990 0400
    b        loc_0210F4B0             @ 0210F992 8de5
    .word    0xE085000A          @ 0210F994
    .word    0xE1A02008          @ 0210F998
    .word    0xE1A03008          @ 0210F99C
    .word    0xEBFDE635          @ 0210F9A0
    .word    0xE085000A          @ 0210F9A4
    .word    0xEBFDE63D          @ 0210F9A8
    .word    0xE2866001          @ 0210F9AC
    .word    0xE3560006          @ 0210F9B0
    .word    0xBAFFFFE8          @ 0210F9B4
    .word    0xE28750D8          @ 0210F9B8
    .word    0xE3E0B000          @ 0210F9BC
    .word    0xE3A0A000          @ 0210F9C0
    .word    0xE3A00050          @ 0210F9C4
    .word    0xE0060098          @ 0210F9C8
    .word    0xE5970004          @ 0210F9CC
    .word    0xE3A01001          @ 0210F9D0
    .word    0xE0800006          @ 0210F9D4
    .word    0xEBFDE622          @ 0210F9D8
    .word    0xE3580000          @ 0210F9DC
    .word    0x1A000006          @ 0210F9E0
    .word    0xE599103C          @ 0210F9E4
    .word    0xE59F23DC          @ 0210F9E8
    .word    0xE1D132FA          @ 0210F9EC
    .word    0xE28700D0          @ 0210F9F0
    .word    0xE3A01008          @ 0210F9F4
    .word    0xE1CD32B6          @ 0210F9F8
    .word    0xEBFC2F7B          @ 0210F9FC
    .word    0xE3580001          @ 0210FA00
    .word    0x1A000006          @ 0210FA04
    .word    0xE599103C          @ 0210FA08
    .word    0xE59F23BC          @ 0210FA0C
    .word    0xE1D132FE          @ 0210FA10
    .word    0xE28700D0          @ 0210FA14
    .word    0xE3A01008          @ 0210FA18
    .word    0xE1CD32B8          @ 0210FA1C
    .word    0xEBFC2F72          @ 0210FA20
    .word    0xE3580002          @ 0210FA24
    .word    0x1A000006          @ 0210FA28
    .word    0xE599103C          @ 0210FA2C
    .word    0xE59F239C          @ 0210FA30
    .word    0xE1D133F0          @ 0210FA34
    .word    0xE28700D0          @ 0210FA38
    .word    0xE3A01008          @ 0210FA3C
    .word    0xE1CD32BA          @ 0210FA40
    .word    0xEBFC2F69          @ 0210FA44
    .word    0xE3580003          @ 0210FA48
    .word    0x1A000006          @ 0210FA4C
    .word    0xE599103C          @ 0210FA50
    .word    0xE59F237C          @ 0210FA54
    .word    0xE1D133F2          @ 0210FA58
    .word    0xE28700D0          @ 0210FA5C
    .word    0xE3A01008          @ 0210FA60
    .word    0xE1CD32BC          @ 0210FA64
    .word    0xEBFC2F60          @ 0210FA68
    .word    0xE3580004          @ 0210FA6C
    .word    0x1A000006          @ 0210FA70
    .word    0xE599103C          @ 0210FA74
    .word    0xE59F235C          @ 0210FA78
    .word    0xE1D133F4          @ 0210FA7C
    .word    0xE28700D0          @ 0210FA80
    .word    0xE3A01008          @ 0210FA84
    .word    0xE1CD32BE          @ 0210FA88
    .word    0xEBFC2F57          @ 0210FA8C
    .word    0xE3580005          @ 0210FA90
    .word    0x1A000009          @ 0210FA94
    .word    0xE599103C          @ 0210FA98
    .word    0xE28700D0          @ 0210FA9C
    .word    0xE1D133F6          @ 0210FAA0
    .word    0xE1D123F8          @ 0210FAA4
    .word    0xE3A01008          @ 0210FAA8
    .word    0xE1CD33B0          @ 0210FAAC
    .word    0xE1CD23B2          @ 0210FAB0
    .word    0xE58D2000          @ 0210FAB4
    .word    0xE59F2320          @ 0210FAB8
    .word    0xEBFC2F4B          @ 0210FABC
    .word    0xE3A00001          @ 0210FAC0
    .word    0xE28710D0          @ 0210FAC4
    .word    0xE1A02005          @ 0210FAC8
    .word    0xE3A03010          @ 0210FACC
    .word    0xEBFF6827          @ 0210FAD0
    .word    0xE5974004          @ 0210FAD4
    .word    0xE3A01048          @ 0210FAD8
    .word    0xE58DB000          @ 0210FADC
    .word    0xE0840006          @ 0210FAE0
    .word    0xE1A0200A          @ 0210FAE4
    .word    0xE1A0300A          @ 0210FAE8
    .word    0xE58D5004          @ 0210FAEC
    .word    0xEBFDE5E1          @ 0210FAF0
    .word    0xE0840006          @ 0210FAF4
    .word    0xEBFDE5E9          @ 0210FAF8
    .word    0xE2888001          @ 0210FAFC
    .word    0xE3580006          @ 0210FB00
    .word    0xBAFFFFAE          @ 0210FB04
    .word    0xE1DD03F0          @ 0210FB08
    .word    0xE3A06001          @ 0210FB0C
    .word    0xE3A0B008          @ 0210FB10
    .word    0xE58D000C          @ 0210FB14
    .word    0xE1DD03F2          @ 0210FB18
    .word    0xE28750D8          @ 0210FB1C
    .word    0xE3E04000          @ 0210FB20
    .word    0xE58D0008          @ 0210FB24
    .word    0xE3A00050          @ 0210FB28
    .word    0xE008009A          @ 0210FB2C
    .word    0xE5970004          @ 0210FB30
    .word    0xE1A01006          @ 0210FB34
    .word    0xE0800008          @ 0210FB38
    .word    0xEBFDE5C9          @ 0210FB3C
    .word    0xE35A0000          @ 0210FB40
    .word    0x1A000005          @ 0210FB44
    .word    0xE1D736F6          @ 0210FB48
    .word    0xE59F2290          @ 0210FB4C
    .word    0xE28700D0          @ 0210FB50
    .word    0xE1A0100B          @ 0210FB54
    .word    0xE1CD31B8          @ 0210FB58
    .word    0xEBFC2F23          @ 0210FB5C
    .word    0xE35A0001          @ 0210FB60
    .word    0x1A000005          @ 0210FB64
    .word    0xE1D736FA          @ 0210FB68
    .word    0xE59F2274          @ 0210FB6C
    .word    0xE28700D0          @ 0210FB70
    .word    0xE1A0100B          @ 0210FB74
    .word    0xE1CD31BA          @ 0210FB78
    .word    0xEBFC2F1B          @ 0210FB7C
    .word    0xE35A0002          @ 0210FB80
    .word    0x1A000005          @ 0210FB84
    .word    0xE1D736FC          @ 0210FB88
    .word    0xE59F2258          @ 0210FB8C
    .word    0xE28700D0          @ 0210FB90
    .word    0xE1A0100B          @ 0210FB94
    .word    0xE1CD31BC          @ 0210FB98
    .word    0xEBFC2F13          @ 0210FB9C
    .word    0xE35A0003          @ 0210FBA0
    .word    0x1A000005          @ 0210FBA4
    .word    0xE1D736FE          @ 0210FBA8
    .word    0xE59F223C          @ 0210FBAC
    .word    0xE28700D0          @ 0210FBB0
    .word    0xE1A0100B          @ 0210FBB4
    .word    0xE1CD31BE          @ 0210FBB8
    .word    0xEBFC2F0B          @ 0210FBBC
    .word    0xE35A0004          @ 0210FBC0
    .word    0x1A000005          @ 0210FBC4
    .word    0xE1D737F0          @ 0210FBC8
    .word    0xE59F2220          @ 0210FBCC
    .word    0xE28700D0          @ 0210FBD0
    .word    0xE1A0100B          @ 0210FBD4
    .word    0xE1CD32B0          @ 0210FBD8
    .word    0xEBFC2F03          @ 0210FBDC
    .word    0xE35A0005          @ 0210FBE0
    .word    0x1A000056          @ 0210FBE4
    .word    0xE1D707F4          @ 0210FBE8
    .word    0xE1D727F2          @ 0210FBEC
    .word    0xE1A01006          @ 0210FBF0
    .word    0xE1CD02B4          @ 0210FBF4
    .word    0xE59D000C          @ 0210FBF8
    .word    0xE1CD22B2          @ 0210FBFC
    .word    0xE1500002          @ 0210FC00
    .word    0xE59D000C          @ 0210FC04
    .word    0xB3A01007          @ 0210FC08
    .word    0xE1500002          @ 0210FC0C
    .word    0xE3A00050          @ 0210FC10
    .word    0xE009009A          @ 0210FC14
    .word    0xE5970004          @ 0210FC18
    .word    0xC3A01005          @ 0210FC1C
    .word    0xE20110FF          @ 0210FC20
    .word    0xE0800009          @ 0210FC24
    .word    0xEBFDE58E          @ 0210FC28
    .word    0xE1D737F2          @ 0210FC2C
    .word    0xE59F21C0          @ 0210FC30
    .word    0xE28700D0          @ 0210FC34
    .word    0xE1A0100B          @ 0210FC38
    .word    0xEBFC2EEB          @ 0210FC3C
    .word    0xE1A00006          @ 0210FC40
    .word    0xE28710D0          @ 0210FC44
    .word    0xE1A02005          @ 0210FC48
    .word    0xE3A03010          @ 0210FC4C
    .word    0xEBFF67C7          @ 0210FC50
    .word    0xE5970004          @ 0210FC54
    .word    0xE3A02000          @ 0210FC58
    .word    0xE58D0010          @ 0210FC5C
    .word    0xE3A010A8          @ 0210FC60
    .word    0xE0800009          @ 0210FC64
    .word    0xE1A03002          @ 0210FC68
    .word    0xE88D0030          @ 0210FC6C
    .word    0xEBFDE581          @ 0210FC70
    .word    0xE59D0010          @ 0210FC74
    .word    0xE0800009          @ 0210FC78
    .word    0xEBFDE588          @ 0210FC7C
    .word    0xE5970004          @ 0210FC80
    .word    0xE1A01006          @ 0210FC84
    .word    0xE0800009          @ 0210FC88
    .word    0xEBFDE575          @ 0210FC8C
    .word    0xE59F2164          @ 0210FC90
    .word    0xE28700D0          @ 0210FC94
    .word    0xE1A0100B          @ 0210FC98
    .word    0xEBFC2ED3          @ 0210FC9C
    .word    0xE1A00006          @ 0210FCA0
    .word    0xE28710D0          @ 0210FCA4
    .word    0xE1A02005          @ 0210FCA8
    .word    0xE3A03010          @ 0210FCAC
    .word    0xEBFF67AF          @ 0210FCB0
    .word    0xE5970004          @ 0210FCB4
    .word    0xE3A02000          @ 0210FCB8
    .word    0xE58D0014          @ 0210FCBC
    .word    0xE3A010C0          @ 0210FCC0
    .word    0xE0800009          @ 0210FCC4
    .word    0xE1A03002          @ 0210FCC8
    .word    0xE88D0030          @ 0210FCCC
    .word    0xEBFDE569          @ 0210FCD0
    .word    0xE59D0014          @ 0210FCD4
    .word    0xE0800009          @ 0210FCD8
    .word    0xEBFDE570          @ 0210FCDC
    .word    0xE1DD12F4          @ 0210FCE0
    .word    0xE59D0008          @ 0210FCE4
    .word    0xE1A02006          @ 0210FCE8
    .word    0xE1500001          @ 0210FCEC
    .word    0xE59D0008          @ 0210FCF0
    .word    0xB3A02007          @ 0210FCF4
    .word    0xE1500001          @ 0210FCF8
    .word    0xE5970004          @ 0210FCFC
    .word    0xC3A02005          @ 0210FD00
    .word    0xE20210FF          @ 0210FD04
    .word    0xE0800008          @ 0210FD08
    .word    0xEBFDE555          @ 0210FD0C
    .word    0xE1D737F4          @ 0210FD10
    .word    0xE59F20E4          @ 0210FD14
    .word    0xE28700D0          @ 0210FD18
    .word    0xE1A0100B          @ 0210FD1C
    .word    0xEBFC2EB2          @ 0210FD20
    .word    0xE1A00006          @ 0210FD24
    .word    0xE28710D0          @ 0210FD28
    .word    0xE1A02005          @ 0210FD2C
    .word    0xE3A03010          @ 0210FD30
    .word    0xEBFF678E          @ 0210FD34
    .word    0xE5979004          @ 0210FD38
    .word    0xE3A010C8          @ 0210FD3C
    .word    0xEA000014          @ 0210FD40
    .word    0xE1A0108A          @ 0210FD44
    .word    0xE28D0018          @ 0210FD48
    .word    0xE19020F1          @ 0210FD4C
    .word    0xE28D0026          @ 0210FD50
    .word    0xE19000F1          @ 0210FD54
    .word    0xE1A09006          @ 0210FD58
    .word    0xE28710D0          @ 0210FD5C
    .word    0xE1500002          @ 0210FD60
    .word    0xB3A09007          @ 0210FD64
    .word    0xE1500002          @ 0210FD68
    .word    0xE1A00006          @ 0210FD6C
    .word    0xE1A02005          @ 0210FD70
    .word    0xE3A03010          @ 0210FD74
    .word    0xC3A09005          @ 0210FD78
    .word    0xEBFF677C          @ 0210FD7C
    .word    0xE5970004          @ 0210FD80
    .word    0xE20910FF          @ 0210FD84
    .word    0xE0800008          @ 0210FD88
    .word    0xEBFDE535          @ 0210FD8C
    .word    0xE5979004          @ 0210FD90
    .word    0xE3A010A8          @ 0210FD94
    .word    0xE3A02000          @ 0210FD98
    .word    0xE0890008          @ 0210FD9C
    .word    0xE1A03002          @ 0210FDA0
    .word    0xE88D0030          @ 0210FDA4
    .word    0xEBFDE533          @ 0210FDA8
    .word    0xE0890008          @ 0210FDAC
    .word    0xEBFDE53B          @ 0210FDB0
    .word    0xE28AA001          @ 0210FDB4
    .word    0xE35A0006          @ 0210FDB8
    .word    0xBAFFFF59          @ 0210FDBC
    .word    0xE28DD040          @ 0210FDC0
    .word    0xE8BD8FF8          @ 0210FDC4
    .word    0x02145868          @ 0210FDC8
    .word    0x0215B42C          @ 0210FDCC
    .word    0x0215B430          @ 0210FDD0
    .word    0x0215B434          @ 0210FDD4
    .word    0x0215B438          @ 0210FDD8
    .word    0x0215B43C          @ 0210FDDC
    .word    0x0215B440          @ 0210FDE0 | ptr to string "%3d/%3d"
    .word    0x0215B448          @ 0210FDE4
    .word    0x0215B44C          @ 0210FDE8
    .word    0x0215B450          @ 0210FDEC
    .word    0x0215B454          @ 0210FDF0
    .word    0x0215B458          @ 0210FDF4
    .word    0x0215B45C          @ 0210FDF8
    .word    0x0215B460          @ 0210FDFC
    .word    0x0215B464          @ 0210FE00

@ ======================================================================
@ sub_0210FE04  [arm]  addr=0x0210FE04 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0210FE04:
    .arm
    push     {r3, lr}                 @ 0210FE04 08402de9
    ldr      ip, [pc, #0x2c]          @ 0210FE08 2cc09fe5 | ptr 0x0215B478
    mov      lr, #0                   @ 0210FE0C 00e0a0e3
    mov      r1, #0x68                @ 0210FE10 6810a0e3

@ ======================================================================
@ sub_0210FE14  [arm]  addr=0x0210FE14 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0210FE14
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210FE14:
    .arm
    mul      r3, lr, r1               @ 0210FE14 9e0103e0
    ldr      r2, [ip, r3]             @ 0210FE18 03209ce7
    cmp      r0, r2                   @ 0210FE1C 020050e1
    addeq    r0, ip, r3               @ 0210FE20 03008c00
    popeq    {r3, pc}                 @ 0210FE24 0880bd08
    add      lr, lr, #1               @ 0210FE28 01e08ee2
    cmp      lr, #0xa                 @ 0210FE2C 0a005ee3
    blt      sub_0210FE14             @ 0210FE30 f7ffffba
    mov      r0, #0                   @ 0210FE34 0000a0e3
    pop      {r3, pc}                 @ 0210FE38 0880bde8
    .word    0x0215B478          @ 0210FE3C

@ ======================================================================
@ sub_0210FE40  [arm]  addr=0x0210FE40 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0210FE40:
    .arm
    push     {r3, lr}                 @ 0210FE40 08402de9
    ldr      ip, [pc, #0x2c]          @ 0210FE44 2cc09fe5 | ptr 0x0215B888
    mov      lr, #0                   @ 0210FE48 00e0a0e3
    mov      r1, #0x28                @ 0210FE4C 2810a0e3

@ ======================================================================
@ sub_0210FE50  [arm]  addr=0x0210FE50 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0210FE50
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210FE50:
    .arm
    mul      r3, lr, r1               @ 0210FE50 9e0103e0
    ldr      r2, [ip, r3]             @ 0210FE54 03209ce7
    cmp      r0, r2                   @ 0210FE58 020050e1
    addeq    r0, ip, r3               @ 0210FE5C 03008c00
    popeq    {r3, pc}                 @ 0210FE60 0880bd08
    add      lr, lr, #1               @ 0210FE64 01e08ee2
    cmp      lr, #0x1e                @ 0210FE68 1e005ee3
    blt      sub_0210FE50             @ 0210FE6C f7ffffba
    mov      r0, #0                   @ 0210FE70 0000a0e3
    pop      {r3, pc}                 @ 0210FE74 0880bde8
    .word    0x0215B888          @ 0210FE78

@ ======================================================================
@ thunk_0210FE7C  [arm]  addr=0x0210FE7C size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0210FE7C:
    .arm
    ldr      r1, [pc, #4]             @ 0210FE7C 04109fe5 | ptr 0x0215B467
    ldrsb    r0, [r1, r0]             @ 0210FE80 d00091e1
    bx       lr                       @ 0210FE84 1eff2fe1
    .word    0x0215B467          @ 0210FE88

@ ======================================================================
@ sub_0210FE8C  [arm]  addr=0x0210FE8C size=0x24  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210FE8C:
    .arm
    ldr      r2, [pc, #0x14]          @ 0210FE8C 14209fe5
    lsr      r1, r0, #0x1f            @ 0210FE90 a01fa0e1
    smull    r0, r3, r2, r0           @ 0210FE94 9200c3e0
    ldr      r0, [pc, #0xc]           @ 0210FE98 0c009fe5 | ptr 0x0215B46E
    add      r3, r1, r3, asr #2       @ 0210FE9C 433181e0
    ldrsb    r0, [r0, r3]             @ 0210FEA0 d30090e1
    bx       lr                       @ 0210FEA4 1eff2fe1
    .word    0x66666667          @ 0210FEA8
    .word    0x0215B46E          @ 0210FEAC

@ ======================================================================
@ sub_0210FEB0  [arm]  addr=0x0210FEB0 size=0x10C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210FEB0:
    .arm
    push     {r4, lr}                 @ 0210FEB0 10402de9
    mov      r4, r2                   @ 0210FEB4 0240a0e1
    cmp      r1, #8                   @ 0210FEB8 080051e3
    addls    pc, pc, r1, lsl #2       @ 0210FEBC 01f18f90
    b        loc_0210FFB0             @ 0210FEC0 3a0000ea
    .word    0xEA000007          @ 0210FEC4
    .word    0xEA000008          @ 0210FEC8
    .word    0xEA00000C          @ 0210FECC
    .word    0xEA000010          @ 0210FED0
    .word    0xEA000014          @ 0210FED4
    .word    0xEA000018          @ 0210FED8
    .word    0xEA00001C          @ 0210FEDC
    .word    0xEA000020          @ 0210FEE0
    .word    0xEA000024          @ 0210FEE4
    .word    0xE3A00001          @ 0210FEE8
    .word    0xE8BD8010          @ 0210FEEC
    .word    0xE1D002FA          @ 0210FEF0
    .word    0xE1500004          @ 0210FEF4
    .word    0xBA00002C          @ 0210FEF8
    .word    0xE3A00001          @ 0210FEFC
    .word    0xE8BD8010          @ 0210FF00
    .word    0xE1D002FE          @ 0210FF04
    .word    0xE1500004          @ 0210FF08
    .word    0xBA000027          @ 0210FF0C
    .word    0xE3A00001          @ 0210FF10
    .word    0xE8BD8010          @ 0210FF14
    .word    0xE1D003F0          @ 0210FF18
    .word    0xE1500004          @ 0210FF1C
    .word    0xBA000022          @ 0210FF20
    .word    0xE3A00001          @ 0210FF24
    .word    0xE8BD8010          @ 0210FF28
    .word    0xE1D003F2          @ 0210FF2C
    .word    0xE1500004          @ 0210FF30
    .word    0xBA00001D          @ 0210FF34
    .hword   0x0001              @ 0210FF38
    .thumb
loc_0210FF3A:
    b        loc_0211067E             @ 0210FF3A a0e3
    .word    0xE8BD8010          @ 0210FF3C
    .word    0xE1D003F4          @ 0210FF40
    .word    0xE1500004          @ 0210FF44
    .word    0xBA000018          @ 0210FF48
    .word    0xE3A00001          @ 0210FF4C
    .word    0xE8BD8010          @ 0210FF50
    .word    0xE1D003DA          @ 0210FF54
    .word    0xE1500004          @ 0210FF58
    .word    0xBA000013          @ 0210FF5C
    .word    0xE3A00001          @ 0210FF60
    .word    0xE8BD8010          @ 0210FF64
    .word    0xE1D003DC          @ 0210FF68
    .word    0xE1500004          @ 0210FF6C
    .word    0xBA00000E          @ 0210FF70
    .word    0xE3A00001          @ 0210FF74
    .word    0xE8BD8010          @ 0210FF78
    .word    0xE3A00F4B          @ 0210FF7C
    .word    0xEBFDA49B          @ 0210FF80
    .word    0xE59F302C          @ 0210FF84
    .word    0xE1A01FA0          @ 0210FF88
    .word    0xE0CC2093          @ 0210FF8C
    .word    0xE081C2CC          @ 0210FF90
    .word    0xE3A03064          @ 0210FF94
    .word    0xE0C21C93          @ 0210FF98
    .word    0xE040C001          @ 0210FF9C
    .word    0xE1A0080C          @ 0210FFA0
    .word    0xE1540840          @ 0210FFA4
    .word    0xB3A00001          @ 0210FFA8
    .word    0xB8BD8010          @ 0210FFAC
    .arm
loc_0210FFB0:
    mov      r0, #0                   @ 0210FFB0 0000a0e3
    pop      {r4, pc}                 @ 0210FFB4 1080bde8
    .word    0x51EB851F          @ 0210FFB8

@ ======================================================================
@ sub_0210FFBC  [arm]  addr=0x0210FFBC size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: save_digimon_find_slot, save_digimon_get, species_get_info, sub_0210FE04, sub_0210FE8C, thunk_0210FE7C, sub_020791F4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210FFBC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0210FFBC f8432de9
    mov      r4, r2                   @ 0210FFC0 0240a0e1
    mvn      sb, #0                   @ 0210FFC4 0090e0e3
    bl       save_digimon_find_slot   @ 0210FFC8 8c77feeb
    bl       save_digimon_get         @ 0210FFCC a477feeb
    movs     r5, r0                   @ 0210FFD0 0050b0e1
    moveq    r0, sb                   @ 0210FFD4 0900a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0210FFD8 f883bd08
    ldrsh    r0, [r5, #0xc]           @ 0210FFDC fc00d5e1
    bl       species_get_info         @ 0210FFE0 fc71feeb
    movs     r6, r0                   @ 0210FFE4 0060b0e1
    moveq    r0, sb                   @ 0210FFE8 0900a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0210FFEC f883bd08
    mov      r0, r4                   @ 0210FFF0 0400a0e1
    bl       sub_0210FE04             @ 0210FFF4 82ffffeb
    movs     r4, r0                   @ 0210FFF8 0040b0e1
    moveq    r0, sb                   @ 0210FFFC 0900a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02110000 f883bd08
    ldrsb    r0, [r5, #0x3c]          @ 02110004 dc03d5e1
    bl       sub_0210FE8C             @ 02110008 9fffffeb
    ldr      r1, [r6]                 @ 0211000C 001096e5
    mov      r6, r0                   @ 02110010 0060a0e1
    ldrsb    r0, [r1, #2]             @ 02110014 d200d1e1
    bl       thunk_0210FE7C           @ 02110018 97ffffeb
    add      r1, r6, r0               @ 0211001C 001086e0
    ldrsb    r2, [r4, #0x14]          @ 02110020 d421d4e1
    mov      r6, #0x64                @ 02110024 6460a0e3
    mov      r0, r6                   @ 02110028 0600a0e1
    add      r7, r2, r1               @ 0211002C 017082e0
    bl       sub_020791F4             @ 02110030 6fa4fdeb
    cmp      r0, r7                   @ 02110034 070050e1
    bgt      loc_021100A0             @ 02110038 180000ca
    sub      r6, r6, #0x65            @ 0211003C 656046e2
    mov      r7, #0                   @ 02110040 0070a0e3

@ ======================================================================
@ sub_02110044  [arm]  addr=0x02110044 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210FEB0, sub_02110044
@   - Called from 1 known site(s)
@ ======================================================================
sub_02110044:
    .arm
    add      r8, r4, r7               @ 02110044 078084e0
    add      r0, r4, r7, lsl #1       @ 02110048 870084e0
    ldrsh    r2, [r0, #0x24]          @ 0211004C f422d0e1
    ldrsb    r1, [r8, #0x1e]          @ 02110050 de11d8e1
    mov      r0, r5                   @ 02110054 0500a0e1
    bl       sub_0210FEB0             @ 02110058 94ffffeb
    cmp      r0, #0                   @ 0211005C 000050e3
    beq      loc_02110084             @ 02110060 0700000a
    add      r0, r4, r7, lsl #1       @ 02110064 870084e0
    ldrsh    r2, [r0, #0x2a]          @ 02110068 fa22d0e1
    ldrsb    r1, [r8, #0x21]          @ 0211006C d112d8e1
    mov      r0, r5                   @ 02110070 0500a0e1
    bl       sub_0210FEB0             @ 02110074 8dffffeb
    cmp      r0, #0                   @ 02110078 000050e3
    movne    r6, r7                   @ 0211007C 0760a011
    bne      loc_02110090             @ 02110080 0200001a
loc_02110084:
    add      r7, r7, #1               @ 02110084 017087e2
    cmp      r7, #3                   @ 02110088 030057e3
    blt      sub_02110044             @ 0211008C ecffffba
loc_02110090:
    cmp      r6, sb                   @ 02110090 090056e1
    lslne    r0, r6, #0x10            @ 02110094 0608a011
    asrne    r0, r0, #0x10            @ 02110098 4008a011
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0211009C f883bd18
loc_021100A0:
    mvn      r0, #0                   @ 021100A0 0000e0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 021100A4 f883bde8

@ ======================================================================
@ sub_021100A8  [arm]  addr=0x021100A8 size=0x198  category=unknown
@   - Uses multiply instructions
@   - Calls: save_digimon_find_slot, save_digimon_get, species_get_info, sub_0210FE04, inventory_add_item
@   - Called from 1 known site(s)
@ ======================================================================
sub_021100A8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 021100A8 f0412de9
    ldr      r6, [sp, #0x20]          @ 021100AC 20609de5
    mov      r8, r2                   @ 021100B0 0280a0e1
    mov      r7, r3                   @ 021100B4 0370a0e1
    bl       save_digimon_find_slot   @ 021100B8 5077feeb
    bl       save_digimon_get         @ 021100BC 6877feeb
    movs     r4, r0                   @ 021100C0 0040b0e1
    popeq    {r4, r5, r6, r7, r8, pc} @ 021100C4 f081bd08
    ldrsh    r0, [r4, #0xc]           @ 021100C8 fc00d4e1
    bl       species_get_info         @ 021100CC c171feeb
    movs     r5, r0                   @ 021100D0 0050b0e1
    popeq    {r4, r5, r6, r7, r8, pc} @ 021100D4 f081bd08
    mov      r0, r8                   @ 021100D8 0800a0e1
    bl       sub_0210FE04             @ 021100DC 48ffffeb
    cmp      r0, #0                   @ 021100E0 000050e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 021100E4 f081bd08
    ldrsb    r3, [r0, #0x15]          @ 021100E8 d531d0e1
    ldr      r2, [sp, #0x18]          @ 021100EC 18209de5
    add      r1, r0, r7, lsl #1       @ 021100F0 871080e0
    strh     r3, [r2]                 @ 021100F4 b030c2e1
    ldrsh    r3, [r1, #0x16]          @ 021100F8 f631d1e1
    ldr      r2, [sp, #0x1c]          @ 021100FC 1c209de5
    strh     r3, [r2]                 @ 02110100 b030c2e1
    ldrsb    r2, [r0, #0x15]          @ 02110104 d521d0e1
    cmp      r2, #5                   @ 02110108 050052e3
    addls    pc, pc, r2, lsl #2       @ 0211010C 02f18f90
    b        loc_02110218             @ 02110110 400000ea
    .word    0xEA00003F          @ 02110114
    .word    0xEA000003          @ 02110118
    .word    0xEA00000E          @ 0211011C
    .word    0xEA000019          @ 02110120
    .word    0xEA000024          @ 02110124
    .word    0xEA00002F          @ 02110128
    .word    0xE1D432FA          @ 0211012C
    .word    0xE1D021FC          @ 02110130
    .word    0xE1530002          @ 02110134
    .word    0xAA000036          @ 02110138
    .word    0xE1D111F6          @ 0211013C
    .word    0xE0831001          @ 02110140
    .word    0xE1C412BA          @ 02110144
    .word    0xE1D021FC          @ 02110148
    .word    0xE1D412FA          @ 0211014C
    .word    0xE1510002          @ 02110150
    .word    0xA1C422BA          @ 02110154
    .word    0xEA00002E          @ 02110158
    .word    0xE1D432FE          @ 0211015C
    .word    0xE1D021FC          @ 02110160
    .word    0xE1530002          @ 02110164
    .word    0xAA00002A          @ 02110168
    .word    0xE1D111F6          @ 0211016C
    .word    0xE0831001          @ 02110170
    .word    0xE1C412BE          @ 02110174
    .word    0xE1D021FC          @ 02110178
    .word    0xE1D412FE          @ 0211017C
    .word    0xE1510002          @ 02110180
    .word    0xA1C422BE          @ 02110184
    .word    0xEA000022          @ 02110188
    .word    0xE1D433F0          @ 0211018C
    .word    0xE1D021FC          @ 02110190
    .word    0xE1530002          @ 02110194
    .word    0xAA00001E          @ 02110198
    .thumb
loc_0211019C:
    asrs     r6, r6, #7               @ 0211019C f611
    b        loc_02110544             @ 0211019E d1e1
    .word    0xE0831001          @ 021101A0
    .word    0xE1C413B0          @ 021101A4
    .word    0xE1D021FC          @ 021101A8
    .word    0xE1D413F0          @ 021101AC
    .word    0xE1510002          @ 021101B0
    .word    0xA1C423B0          @ 021101B4
    .word    0xEA000016          @ 021101B8
    .word    0xE1D433F2          @ 021101BC
    .word    0xE1D021FC          @ 021101C0
    .word    0xE1530002          @ 021101C4
    .word    0xAA000012          @ 021101C8
    .word    0xE1D111F6          @ 021101CC
    .word    0xE0831001          @ 021101D0
    .word    0xE1C413B2          @ 021101D4
    .word    0xE1D021FC          @ 021101D8
    .word    0xE1D413F2          @ 021101DC
    .word    0xE1510002          @ 021101E0
    .word    0xA1C423B2          @ 021101E4
    .word    0xEA00000A          @ 021101E8
    .word    0xE1D433F4          @ 021101EC
    .word    0xE1D021FC          @ 021101F0
    .word    0xE1530002          @ 021101F4
    .word    0xAA000006          @ 021101F8
    .word    0xE1D111F6          @ 021101FC
    .word    0xE0831001          @ 02110200
    .word    0xE1C413B4          @ 02110204
    .word    0xE1D021FC          @ 02110208
    .word    0xE1D413F4          @ 0211020C
    .word    0xE1510002          @ 02110210
    .word    0xA1C423B4          @ 02110214
    .arm
loc_02110218:
    mov      r1, #0x12                @ 02110218 1210a0e3
    mla      r2, r7, r1, r0           @ 0211021C 970122e0
    ldr      r0, [r5]                 @ 02110220 000095e5
    mov      r1, #1                   @ 02110224 0110a0e3
    ldrsb    r0, [r0, #3]             @ 02110228 d300d0e1
    add      r0, r2, r0, lsl #1       @ 0211022C 800082e0
    ldrsh    r0, [r0, #0x30]          @ 02110230 f003d0e1
    strh     r0, [r6]                 @ 02110234 b000c6e1
    bl       inventory_add_item       @ 02110238 7a74feeb
    pop      {r4, r5, r6, r7, r8, pc} @ 0211023C f081bde8

@ ======================================================================
@ sub_02110240  [arm]  addr=0x02110240 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02110240:
    .arm
    ldr      r2, [pc, #8]             @ 02110240 08209fe5 | ptr 0x0215BD38
    mov      r1, #0x1c                @ 02110244 1c10a0e3
    mla      r0, r1, r0, r2           @ 02110248 912020e0
    bx       lr                       @ 0211024C 1eff2fe1
    .word    0x0215BD38          @ 02110250

@ ======================================================================
@ sub_02110254  [arm]  addr=0x02110254 size=0xB4  category=unknown
@   - Uses multiply instructions
@   - Calls: save_digimon_find_slot, save_digimon_get, species_get_info, sub_020791F4, sub_02110308
@   - Called from 1 known site(s)
@ ======================================================================
sub_02110254:
    .arm
    push     {r3, r4, r5, lr}         @ 02110254 38402de9
    bl       save_digimon_find_slot   @ 02110258 e876feeb
    bl       save_digimon_get         @ 0211025C 0077feeb
    mov      r4, r0                   @ 02110260 0040a0e1
    ldrsh    r0, [r4, #0xc]           @ 02110264 fc00d4e1
    bl       species_get_info         @ 02110268 5a71feeb
    ldr      r0, [r0]                 @ 0211026C 000090e5
    ldrsb    r0, [r0, #2]             @ 02110270 d200d0e1
    cmp      r0, #1                   @ 02110274 010050e3
    mvnlt    r0, #0                   @ 02110278 0000e0b3
    poplt    {r3, r4, r5, pc}         @ 0211027C 3880bdb8
    ldrsb    r5, [r4, #0x3a]          @ 02110280 da53d4e1
    mov      r0, #0x3e8               @ 02110284 fa0fa0e3
    cmp      r5, #0xa                 @ 02110288 0a0055e3
    movlt    r5, #0xa                 @ 0211028C 0a50a0b3
    bl       sub_020791F4             @ 02110290 d7a3fdeb
    ldr      r3, [pc, #0x74]          @ 02110294 74309fe5
    lsr      r1, r0, #0x1f            @ 02110298 a01fa0e1
    smull    r2, ip, r3, r0           @ 0211029C 9320cce0
    add      ip, r0, ip               @ 021102A0 0cc080e0
    add      ip, r1, ip, asr #6       @ 021102A4 4cc381e0
    mov      r3, #0x78                @ 021102A8 7830a0e3
    smull    r1, r2, r3, ip           @ 021102AC 931cc2e0
    sub      ip, r0, r1               @ 021102B0 01c040e0
    lsl      r0, ip, #0x10            @ 021102B4 0c08a0e1
    cmp      r5, r0, asr #16          @ 021102B8 400855e1
    blt      sub_02110308             @ 021102BC 110000ba
    ldrsb    r3, [r4, #0x3c]          @ 021102C0 dc33d4e1
    ldr      r2, [pc, #0x48]          @ 021102C4 48209fe5
    mov      r0, #3                   @ 021102C8 0300a0e3
    smull    r1, r4, r2, r3           @ 021102CC 9213c4e0
    add      r4, r4, r3, lsr #31      @ 021102D0 a34f84e0
    lsl      r4, r4, #0x10            @ 021102D4 0448a0e1
    bl       sub_020791F4             @ 021102D8 c5a3fdeb
    lsl      r0, r0, #0x10            @ 021102DC 0008a0e1
    asr      r0, r0, #0x10            @ 021102E0 4008a0e1
    rsb      r0, r0, r4, asr #16      @ 021102E4 440860e0
    lsl      r0, r0, #0x10            @ 021102E8 0008a0e1
    asrs     r0, r0, #0x10            @ 021102EC 4008b0e1
    movmi    r0, #0                   @ 021102F0 0000a043
    cmp      r0, #0x18                @ 021102F4 180050e3
    movgt    r0, #0x18                @ 021102F8 1800a0c3
    lsl      r0, r0, #0x18            @ 021102FC 000ca0e1
    asr      r0, r0, #0x18            @ 02110300 400ca0e1
    pop      {r3, r4, r5, pc}         @ 02110304 3880bde8

@ ======================================================================
@ sub_02110308  [arm]  addr=0x02110308 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02110308:
    .arm
    sub      r0, r3, #0x79            @ 02110308 790043e2
    pop      {r3, r4, r5, pc}         @ 0211030C 3880bde8
    .word    0x88888889          @ 02110310
    .word    0x55555556          @ 02110314

@ ======================================================================
@ sub_02110318  [arm]  addr=0x02110318 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: save_digimon_find_slot, save_digimon_get, species_get_info, sub_02110240, inventory_add_item
@   - Called from 1 known site(s)
@ ======================================================================
sub_02110318:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02110318 f0412de9
    mov      r6, r3                   @ 0211031C 0360a0e1
    mvn      r3, #0                   @ 02110320 0030e0e3
    ldr      r5, [sp, #0x18]          @ 02110324 18509de5
    strh     r3, [r6]                 @ 02110328 b030c6e1
    mov      r8, r2                   @ 0211032C 0280a0e1
    str      r3, [r5]                 @ 02110330 003085e5
    bl       save_digimon_find_slot   @ 02110334 b176feeb
    bl       save_digimon_get         @ 02110338 c976feeb
    mov      r4, r0                   @ 0211033C 0040a0e1
    ldrsh    r0, [r4, #0xc]           @ 02110340 fc00d4e1
    bl       species_get_info         @ 02110344 2371feeb
    mov      r7, r0                   @ 02110348 0070a0e1
    mov      r0, r8                   @ 0211034C 0800a0e1
    bl       sub_02110240             @ 02110350 baffffeb
    ldr      r2, [r7]                 @ 02110354 002097e5
    mov      r1, #1                   @ 02110358 0110a0e3
    ldrsb    r2, [r2, #2]             @ 0211035C d220d2e1
    sub      r2, r2, #1               @ 02110360 012042e2
    ldr      r2, [r0, r2, lsl #2]     @ 02110364 022190e7
    strh     r2, [r6]                 @ 02110368 b020c6e1
    ldr      r0, [r0, #0x18]          @ 0211036C 180090e5
    str      r0, [r5]                 @ 02110370 000085e5
    ldrsh    r0, [r6]                 @ 02110374 f000d6e1
    bl       inventory_add_item       @ 02110378 2a74feeb
    ldr      r0, [r5]                 @ 0211037C 000095e5
    ldrh     r1, [r4, #0x44]          @ 02110380 b414d4e1
    lsl      r0, r0, #0x10            @ 02110384 0008a0e1
    add      r0, r1, r0, lsr #16      @ 02110388 200881e0
    strh     r0, [r4, #0x44]          @ 0211038C b404c4e1
    pop      {r4, r5, r6, r7, r8, pc} @ 02110390 f081bde8

@ ======================================================================
@ sub_02110394  [arm]  addr=0x02110394 size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create, heap_alloc, alloc_count_inc, mi_cpu_fill8, strcpy, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_02110394:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02110394 f8402de9
    ldr      r6, [pc, #0x94]          @ 02110398 94609fe5
    mov      r5, r0                   @ 0211039C 0050a0e1
    ldr      r0, [r6]                 @ 021103A0 000096e5
    mov      r4, r1                   @ 021103A4 0140a0e1
    cmp      r0, #0                   @ 021103A8 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 021103AC f880bd18
    ldr      r0, [pc, #0x80]          @ 021103B0 80009fe5 | func pointer
    mov      r1, #0x200               @ 021103B4 021ca0e3
    bl       task_create              @ 021103B8 1ba3fdeb
    ldr      r2, [pc, #0x78]          @ 021103BC 78209fe5 | func pointer
    str      r0, [r6]                 @ 021103C0 000086e5
    str      r2, [r0, #0x10]          @ 021103C4 102080e5
    ldr      r1, [pc, #0x70]          @ 021103C8 70109fe5
    mov      r2, #4                   @ 021103CC 0420a0e3
    ldr      r0, [r1]                 @ 021103D0 000091e5
    mov      r1, #0xe4                @ 021103D4 e410a0e3
    bl       heap_alloc               @ 021103D8 bb60fceb
    movs     r7, r0                   @ 021103DC 0070b0e1
    beq      loc_021103E8             @ 021103E0 0000000a
    bl       alloc_count_inc          @ 021103E4 4ba7fdeb
loc_021103E8:
    ldr      r6, [pc, #0x44]          @ 021103E8 44609fe5
    mov      r1, #0                   @ 021103EC 0010a0e3
    ldr      r0, [r6]                 @ 021103F0 000096e5
    mov      r2, #0xe4                @ 021103F4 e420a0e3
    str      r7, [r0, #0x1c]          @ 021103F8 1c7080e5
    ldr      r0, [r6]                 @ 021103FC 000096e5
    ldr      r0, [r0, #0x1c]          @ 02110400 1c0090e5
    bl       mi_cpu_fill8             @ 02110404 dfdefbeb
    ldr      r0, [r6]                 @ 02110408 000096e5
    mov      r1, r5                   @ 0211040C 0510a0e1
    ldr      r0, [r0, #0x1c]          @ 02110410 1c0090e5
    add      r0, r0, #0x50            @ 02110414 500080e2
    bl       strcpy                   @ 02110418 072afceb
    ldr      r1, [r6]                 @ 0211041C 001096e5
    mov      r0, #7                   @ 02110420 0700a0e3
    ldr      r1, [r1, #0x1c]          @ 02110424 1c1091e5
    strb     r4, [r1, #0xd0]          @ 02110428 d040c1e5
    bl       resource_ref_acquire     @ 0211042C 3ee2fdeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02110430 f880bde8
    .word    0x0223BB88          @ 02110434
    .word    0x021104F4          @ 02110438 | func pointer -> sub_021104F4
    .word    0x02110460          @ 0211043C | func pointer -> sub_02110460
    .word    0x02173614          @ 02110440
    .word    0xE59F0010          @ 02110444
    .word    0xE5900000          @ 02110448
    .word    0xE3500000          @ 0211044C
    .word    0x13A00001          @ 02110450
    .word    0x03A00000          @ 02110454
    .word    0xE12FFF1E          @ 02110458
    .word    0x0223BB88          @ 0211045C

@ ======================================================================
@ sub_02110460  [arm]  addr=0x02110460 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_02089218, gfx_draw_clipped, resource_ref_release, alloc_count_dec, heap_free
@   - Called from 0 known site(s)
@ ======================================================================
sub_02110460:
    .arm
    push     {r3, r4, lr}             @ 02110460 18402de9
    sub      sp, sp, #0xc             @ 02110464 0cd04de2
    ldr      r4, [pc, #0x7c]          @ 02110468 7c409fe5
    ldr      r0, [r4]                 @ 0211046C 000094e5
    ldr      r0, [r0, #0x1c]          @ 02110470 1c0090e5
    bl       sub_020892D0             @ 02110474 95e3fdeb
    ldr      r0, [r4]                 @ 02110478 000094e5
    ldr      r0, [r0, #0x1c]          @ 0211047C 1c0090e5
    bl       sub_02089218             @ 02110480 64e3fdeb
    mov      r0, #0                   @ 02110484 0000a0e3
    mov      r1, #0x20                @ 02110488 2010a0e3
    str      r1, [sp]                 @ 0211048C 00108de5
    mov      r1, #4                   @ 02110490 0410a0e3
    str      r1, [sp, #4]             @ 02110494 04108de5
    mov      r1, r0                   @ 02110498 0010a0e1
    mov      r2, r0                   @ 0211049C 0020a0e1
    mov      r3, #0x14                @ 021104A0 1430a0e3
    str      r0, [sp, #8]             @ 021104A4 08008de5
    bl       gfx_draw_clipped         @ 021104A8 11b4fdeb
    mov      r0, #7                   @ 021104AC 0700a0e3
    bl       resource_ref_release     @ 021104B0 3be2fdeb
    ldr      r0, [r4]                 @ 021104B4 000094e5
    ldr      r4, [r0, #0x1c]          @ 021104B8 1c4090e5
    cmp      r4, #0                   @ 021104BC 000054e3
    beq      loc_021104C8             @ 021104C0 0000000a
    bl       alloc_count_dec          @ 021104C4 19a7fdeb
loc_021104C8:
    ldr      r0, [pc, #0x20]          @ 021104C8 20009fe5
    mov      r1, r4                   @ 021104CC 0410a0e1
    ldr      r0, [r0]                 @ 021104D0 000090e5
    bl       heap_free                @ 021104D4 8860fceb
    ldr      r0, [pc, #0xc]           @ 021104D8 0c009fe5
    mov      r1, #0                   @ 021104DC 0010a0e3
    str      r1, [r0]                 @ 021104E0 001080e5
    add      sp, sp, #0xc             @ 021104E4 0cd08de2
    pop      {r3, r4, pc}             @ 021104E8 1880bde8
    .word    0x0223BB88          @ 021104EC
    .word    0x02173614          @ 021104F0

@ ======================================================================
@ sub_021104F4  [arm]  addr=0x021104F4 size=0x314  category=unknown
@   - Contains a loop
@   - Calls: mi_cpu_fill8, mi_cpu_copy8, sub_020892D0, memcpy_0201AD98, sub_0208927C, sub_020892A4, cache_mpu_02079258, task_get_current ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_021104F4:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 021104F4 f0402de9
    sub      sp, sp, #0x3c            @ 021104F8 3cd04de2
    ldr      r6, [pc, #0x2fc]         @ 021104FC fc629fe5
    mov      r5, #0                   @ 02110500 0050a0e3
    ldr      ip, [r6]                 @ 02110504 00c096e5
    ldr      r1, [ip, #0x1c]          @ 02110508 1c109ce5
    ldr      r0, [r1, #0xd4]          @ 0211050C d40091e5
    cmp      r0, #0                   @ 02110510 000050e3
    bne      loc_021105B8             @ 02110514 2700001a
    mov      r1, #7                   @ 02110518 0710a0e3
    mov      r0, #5                   @ 0211051C 0500a0e3
    str      r1, [sp, #0x14]          @ 02110520 14108de5
    str      r5, [sp, #0xc]           @ 02110524 0c508de5
    str      r5, [sp, #0x10]          @ 02110528 10508de5
    str      r0, [sp, #0x18]          @ 0211052C 18008de5
    ldr      r0, [ip, #0x1c]          @ 02110530 1c009ce5
    mov      r2, #1                   @ 02110534 0120a0e3
    ldrb     r3, [r0, #0xd0]          @ 02110538 d030d0e5
    mov      r4, #2                   @ 0211053C 0240a0e3
    mov      r1, #0x1c                @ 02110540 1c10a0e3
    .thumb
loc_02110544:
    movs     r5, r2                   @ 02110544 1500
    b        loc_02110C8A             @ 02110546 a0e3
    .word    0xE1CD12BC          @ 02110548
    .word    0xE58D301C          @ 0211054C
    .word    0xE58D2020          @ 02110550
    .word    0xE58D5024          @ 02110554
    .word    0xE58D2028          @ 02110558
    .word    0xE1CD42BE          @ 0211055C
    .word    0xE1CD43B0          @ 02110560
    .word    0xE1CD23B4          @ 02110564
    .word    0xE1CD03B2          @ 02110568
    .word    0xE59C001C          @ 0211056C
    .word    0xE28D100C          @ 02110570
    .word    0xEBFDE238          @ 02110574
    .word    0xE5960000          @ 02110578
    .word    0xE3A0103C          @ 0211057C
    .word    0xE590001C          @ 02110580
    .word    0xE58050DC          @ 02110584
    .word    0xE5960000          @ 02110588
    .word    0xE590001C          @ 0211058C
    .word    0xE58040D8          @ 02110590
    .word    0xE5960000          @ 02110594
    .word    0xE590201C          @ 02110598
    .word    0xE59200D4          @ 0211059C
    .word    0xE2800001          @ 021105A0
    .word    0xE58200D4          @ 021105A4
    .word    0xE5960000          @ 021105A8
    .word    0xE590001C          @ 021105AC
    .word    0xE58010E0          @ 021105B0
    .word    0xEA000070          @ 021105B4
    .arm
loc_021105B8:
    cmp      r0, #1                   @ 021105B8 010050e3
    bne      loc_021106E4             @ 021105BC 4800001a
    ldr      r0, [r1, #0xd8]          @ 021105C0 d80091e5
    sub      r0, r0, #1               @ 021105C4 010040e2
    str      r0, [r1, #0xd8]          @ 021105C8 d80081e5
    ldr      r0, [r6]                 @ 021105CC 000096e5
    ldr      r1, [r0, #0x1c]          @ 021105D0 1c1090e5
    ldr      r0, [r1, #0xd8]          @ 021105D4 d80091e5
    cmp      r0, #0                   @ 021105D8 000050e3
    bne      loc_0211077C             @ 021105DC 6600001a
    mov      r0, #5                   @ 021105E0 0500a0e3
    str      r0, [r1, #0xd8]          @ 021105E4 d80081e5
    ldr      r0, [r6]                 @ 021105E8 000096e5
    mov      r4, #0x40                @ 021105EC 4040a0e3
    ldr      r0, [r0, #0x1c]          @ 021105F0 1c0090e5
    mov      r1, r5                   @ 021105F4 0510a0e1
    mov      r2, r4                   @ 021105F8 0420a0e1
    add      r0, r0, #0x90            @ 021105FC 900080e2
    bl       mi_cpu_fill8             @ 02110600 60defbeb
    ldr      r0, [r6]                 @ 02110604 000096e5
    ldr      r1, [r0, #0x1c]          @ 02110608 1c1090e5
    ldr      r0, [r1, #0xdc]          @ 0211060C dc0091e5
    add      r0, r0, #2               @ 02110610 020080e2
    str      r0, [r1, #0xdc]          @ 02110614 dc0081e5
    ldr      r0, [r6]                 @ 02110618 000096e5
    ldr      r1, [r0, #0x1c]          @ 0211061C 1c1090e5
    ldr      r2, [r1, #0xdc]          @ 02110620 dc2091e5
    add      r0, r1, #0x50            @ 02110624 500081e2
    add      r1, r1, #0x90            @ 02110628 901081e2
    bl       mi_cpu_copy8             @ 0211062C b3defbeb
    ldr      r0, [r6]                 @ 02110630 000096e5
    ldr      r0, [r0, #0x1c]          @ 02110634 1c0090e5
    bl       sub_020892D0             @ 02110638 24e3fdeb
    ldr      r0, [r6]                 @ 0211063C 000096e5
    ldr      r7, [r0, #0x1c]          @ 02110640 1c7090e5
    add      r0, r7, #0x50            @ 02110644 500087e2
    bl       memcpy_0201AD98          @ 02110648 d229fceb
    ldr      r1, [r7, #0xdc]          @ 0211064C dc1097e5
    sub      r4, r4, #0x41            @ 02110650 414044e2
    cmp      r0, r1                   @ 02110654 010050e1
    ldr      r0, [r6]                 @ 02110658 000096e5
    bgt      loc_021106B4             @ 0211065C 140000ca
    ldr      r7, [r0, #0x1c]          @ 02110660 1c7090e5
    mov      r1, r5                   @ 02110664 0510a0e1
    str      r4, [sp]                 @ 02110668 00408de5
    add      r4, r7, #0x50            @ 0211066C 504087e2
    mov      r0, r7                   @ 02110670 0700a0e1
    mov      r2, r5                   @ 02110674 0520a0e1
    mov      r3, r5                   @ 02110678 0530a0e1
    str      r4, [sp, #4]             @ 0211067C 04408de5
    bl       sub_0208927C             @ 02110680 fde2fdeb
    mov      r0, r7                   @ 02110684 0700a0e1
    bl       sub_020892A4             @ 02110688 05e3fdeb
    ldr      r0, [r6]                 @ 0211068C 000096e5
    mov      r1, #0x3c                @ 02110690 3c10a0e3
    ldr      r2, [r0, #0x1c]          @ 02110694 1c2090e5
    ldr      r0, [r2, #0xd4]          @ 02110698 d40092e5
loc_0211069C:
    add      r0, r0, #1               @ 0211069C 010080e2
    str      r0, [r2, #0xd4]          @ 021106A0 d40082e5
    ldr      r0, [r6]                 @ 021106A4 000096e5
    ldr      r0, [r0, #0x1c]          @ 021106A8 1c0090e5
    str      r1, [r0, #0xd8]          @ 021106AC d81080e5
    b        loc_0211077C             @ 021106B0 310000ea
loc_021106B4:
    ldr      r6, [r0, #0x1c]          @ 021106B4 1c6090e5
    mov      r1, r5                   @ 021106B8 0510a0e1
    str      r4, [sp]                 @ 021106BC 00408de5
    add      r4, r6, #0x90            @ 021106C0 904086e2
    mov      r0, r6                   @ 021106C4 0600a0e1
    mov      r2, r5                   @ 021106C8 0520a0e1
    mov      r3, r5                   @ 021106CC 0530a0e1
    str      r4, [sp, #4]             @ 021106D0 04408de5
    bl       sub_0208927C             @ 021106D4 e8e2fdeb
    mov      r0, r6                   @ 021106D8 0600a0e1
    bl       sub_020892A4             @ 021106DC f0e2fdeb
    b        loc_0211077C             @ 021106E0 250000ea
loc_021106E4:
    cmp      r0, #2                   @ 021106E4 020050e3
    bne      loc_02110718             @ 021106E8 0a00001a
    ldr      r0, [r1, #0xd8]          @ 021106EC d80091e5
    sub      r0, r0, #1               @ 021106F0 010040e2
    str      r0, [r1, #0xd8]          @ 021106F4 d80081e5
    ldr      r0, [r6]                 @ 021106F8 000096e5
    ldr      r2, [r0, #0x1c]          @ 021106FC 1c2090e5
    ldr      r0, [r2, #0xd8]          @ 02110700 d80092e5
    cmp      r0, #0                   @ 02110704 000050e3
    bne      loc_0211077C             @ 02110708 1b00001a
    ldr      r0, [r2, #0xd4]          @ 0211070C d40092e5
    mov      r1, #0x3c                @ 02110710 3c10a0e3
    b        loc_0211069C             @ 02110714 e0ffffea
loc_02110718:
    cmp      r0, #3                   @ 02110718 030050e3
    bne      loc_02110760             @ 0211071C 0f00001a
    ldr      r0, [pc, #0xdc]          @ 02110720 dc009fe5 | func pointer
    add      r1, sp, #8               @ 02110724 08108de2
    bl       cache_mpu_02079258       @ 02110728 caa2fdeb
    ldr      r0, [r6]                 @ 0211072C 000096e5
    ldr      r1, [r0, #0x1c]          @ 02110730 1c1090e5
    ldr      r0, [r1, #0xd8]          @ 02110734 d80091e5
    sub      r0, r0, #1               @ 02110738 010040e2
    str      r0, [r1, #0xd8]          @ 0211073C d80081e5
    ldr      r0, [r6]                 @ 02110740 000096e5
    ldr      r1, [r0, #0x1c]          @ 02110744 1c1090e5
    ldr      r0, [r1, #0xd8]          @ 02110748 d80091e5
    cmp      r0, #0                   @ 0211074C 000050e3
    ldreq    r0, [r1, #0xd4]          @ 02110750 d4009105
    addeq    r0, r0, #1               @ 02110754 01008002
    streq    r0, [r1, #0xd4]          @ 02110758 d4008105
    b        loc_0211077C             @ 0211075C 060000ea
loc_02110760:
    cmp      r0, #4                   @ 02110760 040050e3
    bne      loc_0211077C             @ 02110764 0400001a
    bl       task_get_current         @ 02110768 74a2fdeb
    bl       sub_02079118             @ 0211076C 69a2fdeb
    add      r0, r5, #1               @ 02110770 010085e2
    lsl      r0, r0, #0x10            @ 02110774 0008a0e1
    asr      r5, r0, #0x10            @ 02110778 4058a0e1
loc_0211077C:
    ldr      r0, [pc, #0x7c]          @ 0211077C 7c009fe5
    ldr      r0, [r0]                 @ 02110780 000090e5
    ldr      r1, [r0, #0x1c]          @ 02110784 1c1090e5
    ldr      r0, [r1, #0xe0]          @ 02110788 e00091e5
    cmp      r0, #0                   @ 0211078C 000050e3
    subne    r0, r0, #1               @ 02110790 01004012
    strne    r0, [r1, #0xe0]          @ 02110794 e0008115
    cmp      r5, #0                   @ 02110798 000055e3
    addne    sp, sp, #0x3c            @ 0211079C 3cd08d12
    popne    {r4, r5, r6, r7, pc}     @ 021107A0 f080bd18
    bl       thunk_0207A3B0           @ 021107A4 01a7fdeb
    tst      r0, #0x40                @ 021107A8 400010e3
    bne      loc_021107F0             @ 021107AC 0f00001a
    bl       thunk_0207A3B0           @ 021107B0 fea6fdeb
    tst      r0, #0x80                @ 021107B4 800010e3
    bne      loc_021107F0             @ 021107B8 0c00001a
    bl       thunk_0207A3B0           @ 021107BC fba6fdeb
    tst      r0, #0x20                @ 021107C0 200010e3
    bne      loc_021107F0             @ 021107C4 0900001a
    bl       thunk_0207A3B0           @ 021107C8 f8a6fdeb
    tst      r0, #0x10                @ 021107CC 100010e3
    bne      loc_021107F0             @ 021107D0 0600001a
    bl       thunk_0207A3B0           @ 021107D4 f5a6fdeb
    tst      r0, #1                   @ 021107D8 010010e3
    bne      loc_021107F0             @ 021107DC 0300001a
    bl       thunk_0207A3B0           @ 021107E0 f2a6fdeb
    tst      r0, #2                   @ 021107E4 020010e3
    addeq    sp, sp, #0x3c            @ 021107E8 3cd08d02
    popeq    {r4, r5, r6, r7, pc}     @ 021107EC f080bd08
loc_021107F0:
    bl       task_get_current         @ 021107F0 52a2fdeb
    bl       sub_02079118             @ 021107F4 47a2fdeb
    add      sp, sp, #0x3c            @ 021107F8 3cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 021107FC f080bde8
    .word    0x0223BB88          @ 02110800
    .word    0x02110808          @ 02110804 | func pointer -> sub_02110808

@ ======================================================================
@ sub_02110808  [arm]  addr=0x02110808 size=0xAC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02110808:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02110808 f84f2de9
    sub      sp, sp, #8               @ 0211080C 08d04de2
    ldr      r0, [pc, #0x94]          @ 02110810 94009fe5 | ptr 0x02145874
    add      r7, sp, #0               @ 02110814 00708de2
    ldrh     r3, [r0]                 @ 02110818 b030d0e1
    ldrh     r2, [r0, #2]             @ 0211081C b220d0e1
    ldrh     r1, [r0, #4]             @ 02110820 b410d0e1
    ldrh     r0, [r0, #6]             @ 02110824 b600d0e1
    .thumb
loc_02110828:
    adds     r0, #0xb0                @ 02110828 b030
    b        loc_02110BC8             @ 0211082A cde1
    .word    0xE1CD20B2          @ 0211082C
    .word    0xE1CD10B4          @ 02110830
    .word    0xE1CD00B6          @ 02110834
    .word    0xEBFBC68A          @ 02110838
    .word    0xE59F506C          @ 0211083C
    .word    0xE1A08000          @ 02110840
    .word    0xE3A0A000          @ 02110844
    .word    0xE3A06B02          @ 02110848
    .word    0xE3A0BC01          @ 0211084C
    .word    0xE3A04D0E          @ 02110850
    .word    0xE1A00006          @ 02110854
    .word    0xEBFDA265          @ 02110858
    .word    0xE0C91095          @ 0211085C
    .word    0xE0809009          @ 02110860
    .word    0xE1A01FA0          @ 02110864
    .word    0xE08194C9          @ 02110868
    .word    0xE0C21994          @ 0211086C
    .word    0xE0409001          @ 02110870
    .word    0xE1A0000B          @ 02110874
    .word    0xEBFDA25D          @ 02110878
    .word    0xE1A00F00          @ 0211087C
    .word    0xE0882089          @ 02110880
    .word    0xE1A00EA0          @ 02110884
    .word    0xE28AA001          @ 02110888
    .word    0xE19700B0          @ 0211088C
    .word    0xE35A0080          @ 02110890
    .word    0xE1D212B0          @ 02110894
    .word    0xE0010000          @ 02110898
    .word    0xE1C202B0          @ 0211089C
    .word    0xBAFFFFEB          @ 021108A0
    .word    0xE28DD008          @ 021108A4
    .word    0xE8BD8FF8          @ 021108A8
    .word    0x02145874          @ 021108AC
    .word    0x92492493          @ 021108B0

@ ======================================================================
@ thunk_021108B4  [arm]  addr=0x021108B4 size=0x34  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_021108B4:
    .arm
    ldr      r1, [pc, #4]             @ 021108B4 04109fe5 | ptr 0x021458B4
    add      r0, r1, r0, lsl #4       @ 021108B8 000281e0
    bx       lr                       @ 021108BC 1eff2fe1
    .word    0x021458B4          @ 021108C0
    .word    0xE59F1004          @ 021108C4
    .word    0xE0810200          @ 021108C8
    .word    0xE12FFF1E          @ 021108CC
    .word    0x021458A4          @ 021108D0
    .word    0xE59F2008          @ 021108D4
    .word    0xE3A0100E          @ 021108D8
    .word    0xE0202091          @ 021108DC
    .word    0xE12FFF1E          @ 021108E0
    .word    0x02145896          @ 021108E4

@ ======================================================================
@ sub_021108E8  [arm]  addr=0x021108E8 size=0x20C  category=unknown
@   - Uses multiply instructions
@   - Calls: resource_ref_acquire, heap_alloc, alloc_count_inc, thunk_02088138, sub_02087A48, sub_02088154, sub_020881FC, thunk_02088E5C
@   - Called from 3 known site(s)
@ ======================================================================
sub_021108E8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 021108E8 f84f2de9
    sub      sp, sp, #0x40            @ 021108EC 40d04de2
    ldr      r6, [sp, #0x70]          @ 021108F0 70609de5
    mov      sl, r0                   @ 021108F4 00a0a0e1
    cmp      r6, #9                   @ 021108F8 090056e3
    mov      sb, r1                   @ 021108FC 0190a0e1
    mov      r8, r2                   @ 02110900 0280a0e1
    mov      r7, r3                   @ 02110904 0370a0e1
    movgt    r6, #9                   @ 02110908 0960a0c3
    bgt      loc_02110918             @ 0211090C 010000ca
    cmp      r6, #0                   @ 02110910 000056e3
    movlt    r6, #0                   @ 02110914 0060a0b3
loc_02110918:
    mov      r0, #0                   @ 02110918 0000a0e3
    bl       resource_ref_acquire     @ 0211091C 02e1fdeb
    ldr      r0, [pc, #0x1a4]         @ 02110920 a4019fe5
    mov      r1, #0x68                @ 02110924 6810a0e3
    ldr      r0, [r0]                 @ 02110928 000090e5
    mov      r2, #4                   @ 0211092C 0420a0e3
    bl       heap_alloc               @ 02110930 655ffceb
    movs     r4, r0                   @ 02110934 0040b0e1
    beq      loc_02110940             @ 02110938 0000000a
    bl       alloc_count_inc          @ 0211093C f5a5fdeb
loc_02110940:
    mov      r0, #0x14                @ 02110940 1400a0e3
    mul      r5, r6, r0               @ 02110944 960005e0
    mov      r1, #0                   @ 02110948 0010a0e3
    ldr      r0, [pc, #0x17c]         @ 0211094C 7c019fe5 | ptr 0x0215BFFA
    strh     r1, [r4, #0x64]          @ 02110950 b416c4e1
    ldrsh    r0, [r0, r5]             @ 02110954 f50090e1
    cmp      r0, #0                   @ 02110958 000050e3
    ldrne    r0, [pc, #0x170]         @ 0211095C 70019f15 | ptr 0x0215BFFC
    ldrshne  r0, [r0, r5]             @ 02110960 f5009011
    cmpne    r0, #0                   @ 02110964 00005013
    beq      loc_021109E8             @ 02110968 1e00000a
    ldrsh    r1, [sp, #0x68]          @ 0211096C f816dde1
    ldr      r0, [pc, #0x160]         @ 02110970 60019fe5 | ptr 0x0215BFF4
    strh     r7, [sp, #0xc]           @ 02110974 bc70cde1
    strh     r1, [sp, #0xe]           @ 02110978 be10cde1
    ldr      r1, [pc, #0x154]         @ 0211097C 54119fe5 | ptr 0x0215BFF4
    ldrsh    r0, [r0, r5]             @ 02110980 f50090e1
    add      fp, r1, r5               @ 02110984 05b081e0
    bl       thunk_02088138           @ 02110988 eaddfdeb
    ldrb     r2, [sp, #0x6c]          @ 0211098C 6c20dde5
    add      r1, fp, #2               @ 02110990 02108be2
    add      r0, sp, #0xc             @ 02110994 0c008de2
    add      r2, r2, #1               @ 02110998 012082e2
    and      r2, r2, #0xff            @ 0211099C ff2002e2
    str      r2, [sp]                 @ 021109A0 00208de5
    str      r1, [sp, #4]             @ 021109A4 04108de5
    str      r0, [sp, #8]             @ 021109A8 08008de5
    ldr      r0, [pc, #0x124]         @ 021109AC 24019fe5 | ptr 0x0215BFF4
    mov      r1, sb                   @ 021109B0 0910a0e1
    ldrsh    r2, [r0, r5]             @ 021109B4 f52090e1
    mov      r0, sl                   @ 021109B8 0a00a0e1
    mov      r3, r8                   @ 021109BC 0830a0e1
    bl       sub_02087A48             @ 021109C0 20dcfdeb
    ldr      r0, [pc, #0x10c]         @ 021109C4 0c019fe5 | ptr 0x0215BFF4
    ldrsh    r0, [r0, r5]             @ 021109C8 f50090e1
    bl       sub_02088154             @ 021109CC e0ddfdeb
    ldrh     r1, [r4, #0x64]          @ 021109D0 b416d4e1
    add      r0, r1, r0               @ 021109D4 000081e0
    strh     r0, [r4, #0x64]          @ 021109D8 b406c4e1
    ldr      r0, [pc, #0xf4]          @ 021109DC f4009fe5 | ptr 0x0215BFF4
    ldrsh    r0, [r0, r5]             @ 021109E0 f50090e1
    bl       sub_020881FC             @ 021109E4 04defdeb
loc_021109E8:
    ldr      r1, [pc, #0xec]          @ 021109E8 ec109fe5 | ptr 0x0215C006
    ldr      r0, [pc, #0xec]          @ 021109EC ec009fe5 | ptr 0x0215C007
    ldrb     ip, [r1, r5]             @ 021109F0 05c0d1e7
    ldrb     r1, [r0, r5]             @ 021109F4 0510d0e7
    ldrb     r3, [sp, #0x6c]          @ 021109F8 6c30dde5
    mov      fp, #0                   @ 021109FC 00b0a0e3
    mov      r2, #9                   @ 02110A00 0920a0e3
    str      r2, [sp, #0x1c]          @ 02110A04 1c208de5
    str      r3, [sp, #0x20]          @ 02110A08 20308de5
    ldr      r2, [pc, #0xd0]          @ 02110A0C d0209fe5 | ptr 0x0215C002
    str      ip, [sp, #0x24]          @ 02110A10 24c08de5
    ldr      r0, [pc, #0xcc]          @ 02110A14 cc009fe5 | ptr 0x0215BFFE
    str      sl, [sp, #0x10]          @ 02110A18 10a08de5
    ldrsh    ip, [r0, r5]             @ 02110A1C f5c090e1
    ldr      r3, [pc, #0xc4]          @ 02110A20 c4309fe5 | ptr 0x0215C004
    str      sb, [sp, #0x14]          @ 02110A24 14908de5
    str      fp, [sp, #0x18]          @ 02110A28 18b08de5
    str      r1, [sp, #0x28]          @ 02110A2C 28108de5
    ldrh     r1, [r4, #0x64]          @ 02110A30 b416d4e1
    ldrsh    r0, [r3, r5]             @ 02110A34 f50093e1
    ldrsh    r2, [r2, r5]             @ 02110A38 f52092e1
    add      r3, r8, r1               @ 02110A3C 013088e0
    ldr      lr, [pc, #0xa8]          @ 02110A40 a8e09fe5 | ptr 0x0215C000
    add      ip, r7, ip               @ 02110A44 0cc087e0
    strh     r0, [sp, #0x32]          @ 02110A48 b203cde1
    ldrsh    r8, [sp, #0x68]          @ 02110A4C f886dde1
    ldrsh    r5, [lr, r5]             @ 02110A50 f5509ee1
    str      r3, [sp, #0x2c]          @ 02110A54 2c308de5
    add      r1, sp, #0x10            @ 02110A58 10108de2
    add      r3, r8, r5               @ 02110A5C 053088e0
    strh     r2, [sp, #0x30]          @ 02110A60 b023cde1
    strh     ip, [sp, #0x34]          @ 02110A64 b4c3cde1
    strh     r3, [sp, #0x36]          @ 02110A68 b633cde1
    strh     fp, [sp, #0x38]          @ 02110A6C b8b3cde1
    add      r0, r4, #0x14            @ 02110A70 140084e2
    bl       thunk_02088E5C           @ 02110A74 f8e0fdeb
    ldrh     r2, [r4, #0x64]          @ 02110A78 b426d4e1
    ldrsh    r1, [sp, #0x68]          @ 02110A7C f816dde1
    add      r0, r2, r0               @ 02110A80 000082e0
    strh     r0, [r4, #0x64]          @ 02110A84 b406c4e1
    str      sl, [r4]                 @ 02110A88 00a084e5
    str      sb, [r4, #4]             @ 02110A8C 049084e5
    strh     r7, [r4, #0xa]           @ 02110A90 ba70c4e1
    strh     r1, [r4, #0xc]           @ 02110A94 bc10c4e1
    strh     r6, [r4, #8]             @ 02110A98 b860c4e1
    strh     fp, [r4, #0xe]           @ 02110A9C beb0c4e1
    strh     fp, [r4, #0x10]          @ 02110AA0 b0b1c4e1
    strh     fp, [r4, #0x12]          @ 02110AA4 b2b1c4e1
    ldrsh    r1, [sp, #0x30]          @ 02110AA8 f013dde1
    ldrsh    r2, [sp, #0x32]          @ 02110AAC f223dde1
    mov      r0, r4                   @ 02110AB0 0400a0e1
    lsl      r1, r1, #1               @ 02110AB4 8110a0e1
    mul      r1, r2, r1               @ 02110AB8 920101e0
    lsr      r1, r1, #1               @ 02110ABC a110a0e1
    strh     r1, [r4, #0x66]          @ 02110AC0 b616c4e1
    add      sp, sp, #0x40            @ 02110AC4 40d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02110AC8 f88fbde8
    .word    0x02173614          @ 02110ACC
    .word    0x0215BFFA          @ 02110AD0
    .word    0x0215BFFC          @ 02110AD4
    .word    0x0215BFF4          @ 02110AD8
    .word    0x0215C006          @ 02110ADC
    .word    0x0215C007          @ 02110AE0
    .word    0x0215C002          @ 02110AE4
    .word    0x0215BFFE          @ 02110AE8
    .word    0x0215C004          @ 02110AEC
    .word    0x0215C000          @ 02110AF0

@ ======================================================================
@ sub_02110AF4  [arm]  addr=0x02110AF4 size=0xAC  category=unknown
@   - Uses multiply instructions
@   - Calls: gfx_draw_clipped, sub_02089218, alloc_count_dec, heap_free, resource_ref_release
@   - Called from 2 known site(s)
@ ======================================================================
sub_02110AF4:
    .arm
    push     {r3, r4, lr}             @ 02110AF4 18402de9
    sub      sp, sp, #0xc             @ 02110AF8 0cd04de2
    mov      r4, r0                   @ 02110AFC 0040a0e1
    ldrsh    r2, [r4, #8]             @ 02110B00 f820d4e1
    mov      r0, #0x14                @ 02110B04 1400a0e3
    ldr      r1, [pc, #0x7c]          @ 02110B08 7c109fe5 | ptr 0x0215BFFA
    smulbb   ip, r2, r0               @ 02110B0C 82006ce1
    ldr      r0, [pc, #0x78]          @ 02110B10 78009fe5 | ptr 0x0215BFFC
    ldrsh    r1, [r1, ip]             @ 02110B14 fc1091e1
    ldrsh    r0, [r0, ip]             @ 02110B18 fc0090e1
    ldrsh    r2, [r4, #0xa]           @ 02110B1C fa20d4e1
    cmp      r1, #0                   @ 02110B20 000051e3
    cmpne    r0, #0                   @ 02110B24 00005013
    ldreq    r1, [pc, #0x64]          @ 02110B28 64109f05 | ptr 0x0215C002
    ldreq    r0, [pc, #0x64]          @ 02110B2C 64009f05 | ptr 0x0215C004
    ldrsh    r3, [r4, #0xc]           @ 02110B30 fc30d4e1
    ldrsheq  r1, [r1, ip]             @ 02110B34 fc109101
    ldrsheq  r0, [r0, ip]             @ 02110B38 fc009001
    str      r1, [sp]                 @ 02110B3C 00108de5
    str      r0, [sp, #4]             @ 02110B40 04008de5
    mov      r0, #0                   @ 02110B44 0000a0e3
    str      r0, [sp, #8]             @ 02110B48 08008de5
    ldm      r4, {r0, r1}             @ 02110B4C 030094e8
    bl       gfx_draw_clipped         @ 02110B50 67b2fdeb
    add      r0, r4, #0x14            @ 02110B54 140084e2
    bl       sub_02089218             @ 02110B58 aee1fdeb
    cmp      r4, #0                   @ 02110B5C 000054e3
    beq      loc_02110B68             @ 02110B60 0000000a
    bl       alloc_count_dec          @ 02110B64 71a5fdeb
loc_02110B68:
    ldr      r0, [pc, #0x2c]          @ 02110B68 2c009fe5
    mov      r1, r4                   @ 02110B6C 0410a0e1
    ldr      r0, [r0]                 @ 02110B70 000090e5
    bl       heap_free                @ 02110B74 e05efceb
    mov      r0, #0                   @ 02110B78 0000a0e3
    bl       resource_ref_release     @ 02110B7C 88e0fdeb
    mov      r0, #1                   @ 02110B80 0100a0e3
    add      sp, sp, #0xc             @ 02110B84 0cd08de2
    pop      {r3, r4, pc}             @ 02110B88 1880bde8
    .word    0x0215BFFA          @ 02110B8C
    .word    0x0215BFFC          @ 02110B90
    .word    0x0215C002          @ 02110B94
    .word    0x0215C004          @ 02110B98
    .word    0x02173614          @ 02110B9C

@ ======================================================================
@ sub_02110BA0  [arm]  addr=0x02110BA0 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_020892A4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02110BA0:
    .arm
    push     {r4, lr}                 @ 02110BA0 10402de9
    mov      r4, r0                   @ 02110BA4 0040a0e1
    add      r0, r4, #0x14            @ 02110BA8 140084e2
    bl       sub_020892D0             @ 02110BAC c7e1fdeb
    add      r0, r4, #0x14            @ 02110BB0 140084e2
    bl       sub_020892A4             @ 02110BB4 bae1fdeb
    pop      {r4, pc}                 @ 02110BB8 1080bde8

@ ======================================================================
@ sub_02110BBC  [arm]  addr=0x02110BBC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02110BBC:
    .arm
    push     {r0, r1, r2, r3}         @ 02110BBC 0f002de9

@ ======================================================================
@ sub_02110BC0  [arm]  addr=0x02110BC0 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02110BC0:
    .arm
    push     {r3, lr}                 @ 02110BC0 08402de9
    add      r2, sp, #0xc             @ 02110BC4 0c208de2
    .thumb
loc_02110BC8:
    movs     r0, #3                   @ 02110BC8 0320
    b        loc_02111352             @ 02110BCA c2e3
    .word    0xE59D100C          @ 02110BCC
    .word    0xE2822004          @ 02110BD0
    .word    0xEB000002          @ 02110BD4
loc_02110BD8:
    ands     r0, r1                   @ 02110BD8 0840
    pop.w    {r4, ip, lr, pc}         @ 02110BDA bde810d0
    .hword   0xE28D              @ 02110BDE
    .word    0xE12FFF1E          @ 02110BE0

@ ======================================================================
@ sub_02110BE4  [arm]  addr=0x02110BE4 size=0xE4  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, sub_020E9FF0, sub_020892D0, sub_0208927C, sub_020892A4, alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_02110BE4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02110BE4 f8402de9
    sub      sp, sp, #8               @ 02110BE8 08d04de2
    mov      r5, r0                   @ 02110BEC 0050a0e1
    ldr      r0, [pc, #0xc4]          @ 02110BF0 c4009fe5
    mov      r7, r1                   @ 02110BF4 0170a0e1
    mov      r6, r2                   @ 02110BF8 0260a0e1
    ldrh     r1, [r5, #0x66]          @ 02110BFC b616d5e1
    ldr      r0, [r0]                 @ 02110C00 000090e5
    mvn      r2, #3                   @ 02110C04 0320e0e3
    bl       heap_alloc               @ 02110C08 af5efceb
    movs     r4, r0                   @ 02110C0C 0040b0e1
    beq      loc_02110C18             @ 02110C10 0000000a
    bl       alloc_count_inc          @ 02110C14 3fa5fdeb
loc_02110C18:
    ldrh     r1, [r5, #0x66]          @ 02110C18 b616d5e1
    mov      r0, r4                   @ 02110C1C 0400a0e1
    mov      r2, r7                   @ 02110C20 0720a0e1
    mov      r3, r6                   @ 02110C24 0630a0e1
    bl       sub_020E9FF0             @ 02110C28 f064ffeb
    add      r0, r5, #0x14            @ 02110C2C 140085e2
    bl       sub_020892D0             @ 02110C30 a6e1fdeb
    ldrh     r0, [r5, #0x12]          @ 02110C34 b201d5e1
    mov      r3, #0                   @ 02110C38 0030a0e3
    tst      r0, #1                   @ 02110C3C 010010e3
    ldrhne   r0, [r5, #0x24]          @ 02110C40 b402d511
    ldrheq   r1, [r5, #0x24]          @ 02110C44 b412d501
    orrne    r0, r0, #2               @ 02110C48 02008013
    ldreq    r0, [pc, #0x6c]          @ 02110C4C 6c009f05
    andeq    r0, r1, r0               @ 02110C50 00000100
    strh     r0, [r5, #0x24]          @ 02110C54 b402c5e1
    ldrh     r0, [r5, #0x12]          @ 02110C58 b201d5e1
    tst      r0, #2                   @ 02110C5C 020010e3
    ldrhne   r0, [r5, #0x24]          @ 02110C60 b402d511
    ldrheq   r1, [r5, #0x24]          @ 02110C64 b412d501
    orrne    r0, r0, #8               @ 02110C68 08008013
    ldreq    r0, [pc, #0x50]          @ 02110C6C 50009f05
    andeq    r0, r1, r0               @ 02110C70 00000100
    strh     r0, [r5, #0x24]          @ 02110C74 b402c5e1
    mvn      r0, #0                   @ 02110C78 0000e0e3
    stm      sp, {r0, r4}             @ 02110C7C 11008de8
    ldrsh    r1, [r5, #0xe]           @ 02110C80 fe10d5e1
    ldrsh    r2, [r5, #0x10]          @ 02110C84 f021d5e1
    add      r0, r5, #0x14            @ 02110C88 140085e2
    bl       sub_0208927C             @ 02110C8C 7ae1fdeb
    add      r0, r5, #0x14            @ 02110C90 140085e2
    bl       sub_020892A4             @ 02110C94 82e1fdeb
    cmp      r4, #0                   @ 02110C98 000054e3
    beq      loc_02110CA4             @ 02110C9C 0000000a
    bl       alloc_count_dec          @ 02110CA0 22a5fdeb
loc_02110CA4:
    ldr      r0, [pc, #0x10]          @ 02110CA4 10009fe5
    mov      r1, r4                   @ 02110CA8 0410a0e1
    ldr      r0, [r0]                 @ 02110CAC 000090e5
    bl       heap_free                @ 02110CB0 915efceb
    add      sp, sp, #8               @ 02110CB4 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02110CB8 f880bde8
    .word    0x02173614          @ 02110CBC
    .word    0x0000FFFD          @ 02110CC0
    .word    0x0000FFF7          @ 02110CC4

@ ======================================================================
@ thunk_02110CC8  [arm]  addr=0x02110CC8 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02110CC8:
    .arm
    strh     r1, [r0, #0x12]          @ 02110CC8 b211c0e1
    bx       lr                       @ 02110CCC 1eff2fe1

@ ======================================================================
@ sub_02110CD0  [arm]  addr=0x02110CD0 size=0xC4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 7 known site(s)
@ ======================================================================
sub_02110CD0:
    .arm
    push     {r4, r5, r6, lr}         @ 02110CD0 70402de9
    mov      r6, r0                   @ 02110CD4 0060a0e1
    mov      r4, r1                   @ 02110CD8 0140a0e1
    mov      r5, r2                   @ 02110CDC 0250a0e1
    ldr      r0, [pc, #0xa0]          @ 02110CE0 a0009fe5 | func pointer
    .thumb
loc_02110CE4:
    asrs     r0, r4, #2               @ 02110CE4 a010
    b        loc_02110828             @ 02110CE6 9fe5
    .word    0xE3A02C02          @ 02110CE8
    .word    0xEBFDA0D3          @ 02110CEC
    .word    0xE1A03000          @ 02110CF0
    .word    0xE583501C          @ 02110CF4
    .word    0xE5836020          @ 02110CF8
    .word    0xE283C02C          @ 02110CFC
    .word    0xE8940007          @ 02110D00
    .word    0xE88C0007          @ 02110D04
    .word    0xE3A0E000          @ 02110D08
    .word    0xE583E040          @ 02110D0C
    .word    0xE5931020          @ 02110D10
    .word    0xE24E0001          @ 02110D14
    .word    0xE581E000          @ 02110D18
    .word    0xE583E024          @ 02110D1C
    .word    0xE583004C          @ 02110D20
    .word    0xE593002C          @ 02110D24
    .word    0xE5D41009          @ 02110D28
    .word    0xE3500000          @ 02110D2C
    .word    0x13A0E001          @ 02110D30
    .word    0xE5D40008          @ 02110D34
    .word    0xE583E050          @ 02110D38
    .word    0xE5C30038          @ 02110D3C
    .word    0xE5C31039          @ 02110D40
    .word    0xE5D4000A          @ 02110D44
    .word    0xE5D4100B          @ 02110D48
    .word    0xE5C3003A          @ 02110D4C
    .word    0xE59F0038          @ 02110D50
    .word    0xE5C3103B          @ 02110D54
    .word    0xE5901000          @ 02110D58
    .word    0xE583103C          @ 02110D5C
    .word    0xE5900000          @ 02110D60
    .word    0xE3100004          @ 02110D64
    .word    0x0A000000          @ 02110D68
    .word    0xEBFDEE47          @ 02110D6C
    .word    0xE59F0018          @ 02110D70
    .word    0xE5900000          @ 02110D74
    .word    0xE3100002          @ 02110D78
    .word    0x08BD8070          @ 02110D7C
    .word    0xEBFDEE36          @ 02110D80
    .word    0xE8BD8070          @ 02110D84
    .word    0x02110E78          @ 02110D88 | func pointer -> sub_02110E78
    .word    0x02111058          @ 02110D8C | func pointer -> sub_02111058
    .word    0x02231274          @ 02110D90

@ ======================================================================
@ sub_02110D94  [arm]  addr=0x02110D94 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02111110, sub_02111140, sub_02106474, sub_021111B0, thunk_021111A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02110D94:
    .arm
    push     {r3, r4, r5, lr}         @ 02110D94 38402de9
    mov      r5, r0                   @ 02110D98 0050a0e1
    cmp      r1, #0                   @ 02110D9C 000051e3
    bne      loc_02110DE0             @ 02110DA0 0e00001a
    ldr      r0, [r5, #0x1c]          @ 02110DA4 1c0095e5
    tst      r0, #1                   @ 02110DA8 010010e3
    popne    {r3, r4, r5, pc}         @ 02110DAC 3880bd18
    bl       sub_02111110             @ 02110DB0 d60000eb
    add      r0, r5, #0x38            @ 02110DB4 380085e2
    bl       sub_02111140             @ 02110DB8 e00000eb
    mov      r0, #0x28                @ 02110DBC 2800a0e3
    bl       sub_02106474             @ 02110DC0 abd5ffeb
    str      r0, [sp]                 @ 02110DC4 00008de5
    ldr      r0, [r5, #0x2c]          @ 02110DC8 2c0095e5
    ldr      r1, [r5, #0x30]          @ 02110DCC 301095e5
    mov      r2, #0                   @ 02110DD0 0020a0e3
    mov      r3, #2                   @ 02110DD4 0230a0e3
    bl       sub_021111B0             @ 02110DD8 f40000eb
    pop      {r3, r4, r5, pc}         @ 02110DDC 3880bde8
loc_02110DE0:
    cmp      r1, #1                   @ 02110DE0 010051e3
    bne      loc_02110E28             @ 02110DE4 0f00001a
    ldr      r0, [r5, #0x1c]          @ 02110DE8 1c0095e5
    tst      r0, #2                   @ 02110DEC 020010e3
    popne    {r3, r4, r5, pc}         @ 02110DF0 3880bd18
    bl       sub_02111110             @ 02110DF4 c50000eb
    add      r0, r5, #0x38            @ 02110DF8 380085e2
    bl       sub_02111140             @ 02110DFC cf0000eb
    mov      r4, #0x29                @ 02110E00 2940a0e3
    mov      r0, r4                   @ 02110E04 0400a0e1
    bl       sub_02106474             @ 02110E08 99d5ffeb
    str      r0, [sp]                 @ 02110E0C 00008de5
    ldr      r0, [r5, #0x2c]          @ 02110E10 2c0095e5
    ldr      r1, [r5, #0x30]          @ 02110E14 301095e5
    add      r3, r4, #0x3d8           @ 02110E18 f63f84e2
    mov      r2, #0                   @ 02110E1C 0020a0e3
    bl       sub_021111B0             @ 02110E20 e20000eb
    pop      {r3, r4, r5, pc}         @ 02110E24 3880bde8
loc_02110E28:
    cmp      r1, #2                   @ 02110E28 020051e3
    popne    {r3, r4, r5, pc}         @ 02110E2C 3880bd18
    bl       sub_02111110             @ 02110E30 b60000eb
    add      r0, r5, #0x38            @ 02110E34 380085e2
    bl       sub_02111140             @ 02110E38 c00000eb
    mov      r4, #0                   @ 02110E3C 0040a0e3
    mov      r0, r4                   @ 02110E40 0400a0e1
    bl       thunk_021111A0           @ 02110E44 d50000eb
    mov      r0, #0x2a                @ 02110E48 2a00a0e3
    bl       sub_02106474             @ 02110E4C 88d5ffeb
    str      r0, [sp]                 @ 02110E50 00008de5
    ldr      r0, [r5, #0x2c]          @ 02110E54 2c0095e5
    ldr      r1, [r5, #0x30]          @ 02110E58 301095e5
    mov      r2, r4                   @ 02110E5C 0420a0e1
    mov      r3, #0x100               @ 02110E60 013ca0e3
    bl       sub_021111B0             @ 02110E64 d10000eb
    pop      {r3, r4, r5, pc}         @ 02110E68 3880bde8

@ ======================================================================
@ thunk_02110E6C  [arm]  addr=0x02110E6C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02110E6C:
    .arm
    ldr      ip, [pc]                 @ 02110E6C 00c09fe5 | func pointer
    bx       ip                       @ 02110E70 1cff2fe1
    .word    0x0211129C          @ 02110E74 | func pointer -> sub_0211129C

@ ======================================================================
@ sub_02110E78  [arm]  addr=0x02110E78 size=0x1E0  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_02110D94, sub_02111320, sub_020F93E0, thunk_02110E6C, sub_0208C678, sub_0208C648, sub_02111304 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_02110E78:
    .arm
    push     {r4, lr}                 @ 02110E78 10402de9
    sub      sp, sp, #8               @ 02110E7C 08d04de2
    bl       task_get_current         @ 02110E80 aea0fdeb
    mov      r4, r0                   @ 02110E84 0040a0e1
    ldr      r1, [r4, #0x40]          @ 02110E88 401094e5
    cmp      r1, #0x3e8               @ 02110E8C fa0f51e3
    bgt      loc_02110EC4             @ 02110E90 0b0000ca
    bge      loc_02110FBC             @ 02110E94 480000aa
    cmp      r1, #0x64                @ 02110E98 640051e3
    bgt      loc_02110EB4             @ 02110E9C 040000ca
    bge      loc_02110F20             @ 02110EA0 1e0000aa
    cmp      r1, #0                   @ 02110EA4 000051e3
    beq      loc_02110F08             @ 02110EA8 1600000a
    add      sp, sp, #8               @ 02110EAC 08d08de2
    pop      {r4, pc}                 @ 02110EB0 1080bde8
loc_02110EB4:
    cmp      r1, #0xc8                @ 02110EB4 c80051e3
    beq      loc_02110F5C             @ 02110EB8 2700000a
    add      sp, sp, #8               @ 02110EBC 08d08de2
    pop      {r4, pc}                 @ 02110EC0 1080bde8
loc_02110EC4:
    cmp      r1, #0x7d0               @ 02110EC4 7d0e51e3
    bgt      loc_02110EE4             @ 02110EC8 050000ca
    bge      loc_02111034             @ 02110ECC 580000aa
    ldr      r0, [pc, #0x174]         @ 02110ED0 74019fe5
    cmp      r1, r0                   @ 02110ED4 000051e1
    beq      loc_02110FF8             @ 02110ED8 4600000a
    add      sp, sp, #8               @ 02110EDC 08d08de2
    pop      {r4, pc}                 @ 02110EE0 1080bde8
loc_02110EE4:
    ldr      r0, [pc, #0x164]         @ 02110EE4 64019fe5
    cmp      r1, r0                   @ 02110EE8 000051e1
    addle    sp, sp, #8               @ 02110EEC 08d08dd2
    pople    {r4, pc}                 @ 02110EF0 1080bdd8
    add      r0, r0, #0x384           @ 02110EF4 e10f80e2
    cmp      r1, r0                   @ 02110EF8 000051e1
    beq      loc_0211101C             @ 02110EFC 4600000a
    add      sp, sp, #8               @ 02110F00 08d08de2
    pop      {r4, pc}                 @ 02110F04 1080bde8
loc_02110F08:
    mov      r1, #0                   @ 02110F08 0010a0e3
    bl       sub_02110D94             @ 02110F0C a0ffffeb
    mov      r0, #0x64                @ 02110F10 6400a0e3
    add      sp, sp, #8               @ 02110F14 08d08de2
    str      r0, [r4, #0x40]          @ 02110F18 400084e5
    pop      {r4, pc}                 @ 02110F1C 1080bde8
loc_02110F20:
    bl       sub_02111320             @ 02110F20 fe0000eb
    cmp      r0, #0                   @ 02110F24 000050e3
    addne    sp, sp, #8               @ 02110F28 08d08d12
    popne    {r4, pc}                 @ 02110F2C 1080bd18
    mov      r2, #0                   @ 02110F30 0020a0e3
    add      r1, r4, #0x48            @ 02110F34 481084e2
    add      r0, sp, #0               @ 02110F38 00008de2
    str      r2, [sp]                 @ 02110F3C 00208de5
    str      r1, [sp, #4]             @ 02110F40 04108de5
    ldm      r0, {r0, r1}             @ 02110F44 030090e8
    bl       sub_020F93E0             @ 02110F48 24a1ffeb
    mov      r0, #0xc8                @ 02110F4C c800a0e3
    add      sp, sp, #8               @ 02110F50 08d08de2
    str      r0, [r4, #0x40]          @ 02110F54 400084e5
    pop      {r4, pc}                 @ 02110F58 1080bde8
loc_02110F5C:
    ldr      r0, [r4, #0x48]          @ 02110F5C 480094e5
    cmn      r0, #1                   @ 02110F60 010070e3
    addeq    sp, sp, #8               @ 02110F64 08d08d02
    popeq    {r4, pc}                 @ 02110F68 1080bd08
    bl       thunk_02110E6C           @ 02110F6C beffffeb
    ldr      r0, [r4, #0x48]          @ 02110F70 480094e5
    cmp      r0, #1                   @ 02110F74 010050e3
    bne      loc_02110FAC             @ 02110F78 0b00001a
    ldr      r0, [r4, #0x1c]          @ 02110F7C 1c0094e5
    tst      r0, #4                   @ 02110F80 040010e3
    moveq    r0, #0x7d0               @ 02110F84 7d0ea003
    addeq    sp, sp, #8               @ 02110F88 08d08d02
    streq    r0, [r4, #0x40]          @ 02110F8C 40008405
    popeq    {r4, pc}                 @ 02110F90 1080bd08
    .thumb
loc_02110F94:
    movs     r2, r0                   @ 02110F94 0200
    b        loc_021116DA             @ 02110F96 a0e3
    .hword   0x0024              @ 02110F98
loc_02110F9A:
    b        loc_02110AA6             @ 02110F9A 84e5
    .word    0xEBFDA067          @ 02110F9C
    .word    0xEBFDA05C          @ 02110FA0
    .word    0xE28DD008          @ 02110FA4
    .word    0xE8BD8010          @ 02110FA8
    .arm
loc_02110FAC:
    mov      r0, #0x3e8               @ 02110FAC fa0fa0e3
    add      sp, sp, #8               @ 02110FB0 08d08de2
    str      r0, [r4, #0x40]          @ 02110FB4 400084e5
    pop      {r4, pc}                 @ 02110FB8 1080bde8
loc_02110FBC:
    ldr      r0, [r4, #0x3c]          @ 02110FBC 3c0094e5
    tst      r0, #4                   @ 02110FC0 040010e3
    beq      loc_02110FCC             @ 02110FC4 0000000a
    bl       sub_0208C678             @ 02110FC8 aaedfdeb
loc_02110FCC:
    ldr      r0, [r4, #0x3c]          @ 02110FCC 3c0094e5
    tst      r0, #2                   @ 02110FD0 020010e3
    beq      loc_02110FDC             @ 02110FD4 0000000a
    bl       sub_0208C648             @ 02110FD8 9aedfdeb
loc_02110FDC:
    mov      r0, r4                   @ 02110FDC 0400a0e1
    mov      r1, #1                   @ 02110FE0 0110a0e3
    bl       sub_02110D94             @ 02110FE4 6affffeb
    ldr      r0, [pc, #0x5c]          @ 02110FE8 5c009fe5
    add      sp, sp, #8               @ 02110FEC 08d08de2
    str      r0, [r4, #0x40]          @ 02110FF0 400084e5
    pop      {r4, pc}                 @ 02110FF4 1080bde8
loc_02110FF8:
    bl       sub_02111304             @ 02110FF8 c10000eb
    cmp      r0, #0                   @ 02110FFC 000050e3
    addeq    sp, sp, #8               @ 02111000 08d08d02
    popeq    {r4, pc}                 @ 02111004 1080bd08
    bl       thunk_02110E6C           @ 02111008 97ffffeb
    ldr      r0, [pc, #0x40]          @ 0211100C 40009fe5
    add      sp, sp, #8               @ 02111010 08d08de2
    str      r0, [r4, #0x40]          @ 02111014 400084e5
    pop      {r4, pc}                 @ 02111018 1080bde8
loc_0211101C:
    mov      r0, #1                   @ 0211101C 0100a0e3
    str      r0, [r4, #0x24]          @ 02111020 240084e5
    bl       task_get_current         @ 02111024 45a0fdeb
    bl       sub_02079118             @ 02111028 3aa0fdeb
    add      sp, sp, #8               @ 0211102C 08d08de2
    pop      {r4, pc}                 @ 02111030 1080bde8
loc_02111034:
    mov      r1, #2                   @ 02111034 0210a0e3
    bl       sub_02110D94             @ 02111038 55ffffeb
    ldr      r0, [pc, #0xc]           @ 0211103C 0c009fe5
    str      r0, [r4, #0x40]          @ 02111040 400084e5
    add      sp, sp, #8               @ 02111044 08d08de2
    pop      {r4, pc}                 @ 02111048 1080bde8
    .word    0x0000044C          @ 0211104C
    .word    0x00000834          @ 02111050
    .word    0x00000BB8          @ 02111054

@ ======================================================================
@ sub_02111058  [arm]  addr=0x02111058 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_02111058:
    .arm
    push     {r3, lr}                 @ 02111058 08402de9
    bl       task_get_current         @ 0211105C 37a0fdeb
    ldr      r1, [r0, #0x24]          @ 02111060 241090e5
    ldr      r0, [r0, #0x20]          @ 02111064 200090e5
    str      r1, [r0]                 @ 02111068 001080e5
    pop      {r3, pc}                 @ 0211106C 0880bde8

@ ======================================================================
@ sub_02111070  [arm]  addr=0x02111070 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02111070:
    .arm
    ldr      r2, [pc, #8]             @ 02111070 08209fe5 | ptr 0x0214593A
    mov      r1, #0xa                 @ 02111074 0a10a0e3
    mla      r0, r1, r0, r2           @ 02111078 912020e0
    bx       lr                       @ 0211107C 1eff2fe1
    .word    0x0214593A          @ 02111080

@ ======================================================================
@ thunk_02111084  [arm]  addr=0x02111084 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 5 known site(s)
@ ======================================================================
thunk_02111084:
    .arm
    ldr      r1, [pc, #4]             @ 02111084 04109fe5 | ptr 0x02145964
    add      r0, r1, r0, lsl #4       @ 02111088 000281e0
    bx       lr                       @ 0211108C 1eff2fe1
    .word    0x02145964          @ 02111090

@ ======================================================================
@ sub_02111094  [arm]  addr=0x02111094 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02111094:
    .arm
    ldr      r1, [pc, #8]             @ 02111094 08109fe5 | ptr 0x02145916
    lsl      r0, r0, #1               @ 02111098 8000a0e1
    ldrsh    r0, [r1, r0]             @ 0211109C f00091e1
    bx       lr                       @ 021110A0 1eff2fe1
    .word    0x02145916          @ 021110A4

@ ======================================================================
@ thunk_021110A8  [arm]  addr=0x021110A8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_021110A8:
    .arm
    ldr      r1, [pc, #4]             @ 021110A8 04109fe5 | ptr 0x02145906
    .thumb
loc_021110AC:
    lsls     r0, r0, #8               @ 021110AC 0002
    b        loc_021111B4             @ 021110AE 81e0
    .word    0xE12FFF1E          @ 021110B0
    .word    0x02145906          @ 021110B4

@ ======================================================================
@ thunk_021110B8  [arm]  addr=0x021110B8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_021110B8:
    .arm
    ldr      r1, [pc, #4]             @ 021110B8 04109fe5 | ptr 0x021458E6
    add      r0, r1, r0, lsl #1       @ 021110BC 800081e0
    bx       lr                       @ 021110C0 1eff2fe1
    .word    0x021458E6          @ 021110C4

@ ======================================================================
@ sub_021110C8  [arm]  addr=0x021110C8 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 4 known site(s)
@ ======================================================================
sub_021110C8:
    .arm
    push     {r3, lr}                 @ 021110C8 08402de9
    ldr      r0, [pc, #0x1c]          @ 021110CC 1c009fe5
    ldr      r0, [r0, #8]             @ 021110D0 080090e5
    cmp      r0, #0                   @ 021110D4 000050e3
    moveq    r0, #0                   @ 021110D8 0000a003
    popeq    {r3, pc}                 @ 021110DC 0880bd08
    bl       task_find_by_id          @ 021110E0 1da0fdeb
    cmp      r0, #0                   @ 021110E4 000050e3
    moveq    r0, #0                   @ 021110E8 0000a003
    pop      {r3, pc}                 @ 021110EC 0880bde8
    .word    0x0223BB8C          @ 021110F0
    .word    0xE3100C01          @ 021110F4
    .word    0x13A00003          @ 021110F8
    .word    0x112FFF1E          @ 021110FC
    .word    0xE3100C02          @ 02111100
    .word    0x13A0001B          @ 02111104
    .word    0x03A00004          @ 02111108
    .word    0xE12FFF1E          @ 0211110C

@ ======================================================================
@ sub_02111110  [arm]  addr=0x02111110 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02111140
@   - Called from 8 known site(s)
@ ======================================================================
sub_02111110:
    .arm
    push     {r4, lr}                 @ 02111110 10402de9
    mov      r4, #0                   @ 02111114 0040a0e3
    mov      r0, r4                   @ 02111118 0400a0e1
    bl       sub_02111140             @ 0211111C 070000eb
    ldr      r1, [pc, #0x10]          @ 02111120 10109fe5
    ldr      r0, [pc, #0x10]          @ 02111124 10009fe5 | ptr 0x0215C0A8
    sub      r2, r4, #1               @ 02111128 012044e2
    str      r4, [r1, #4]             @ 0211112C 044081e5
    str      r2, [r0]                 @ 02111130 002080e5
    pop      {r4, pc}                 @ 02111134 1080bde8
    .word    0x0223BB8C          @ 02111138
    .word    0x0215C0A8          @ 0211113C

@ ======================================================================
@ sub_02111140  [arm]  addr=0x02111140 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 9 known site(s)
@ ======================================================================
sub_02111140:
    .arm
    cmp      r0, #0                   @ 02111140 000050e3
    bne      loc_02111164             @ 02111144 0600001a
    ldr      r0, [pc, #0x3c]          @ 02111148 3c009fe5
    mov      r1, #0                   @ 0211114C 0010a0e3
    strb     r1, [r0]                 @ 02111150 0010c0e5
    strb     r1, [r0, #1]             @ 02111154 0110c0e5
    strb     r1, [r0, #3]             @ 02111158 0310c0e5
    strb     r1, [r0, #2]             @ 0211115C 0210c0e5
    bx       lr                       @ 02111160 1eff2fe1
loc_02111164:
    ldrb     r2, [r0]                 @ 02111164 0020d0e5
    ldr      r1, [pc, #0x1c]          @ 02111168 1c109fe5
    ldrb     r3, [r0, #1]             @ 0211116C 0130d0e5
    strb     r2, [r1]                 @ 02111170 0020c1e5
    ldrb     r2, [r0, #2]             @ 02111174 0220d0e5
    strb     r3, [r1, #1]             @ 02111178 0130c1e5
    ldrb     r0, [r0, #3]             @ 0211117C 0300d0e5
    strb     r2, [r1, #2]             @ 02111180 0220c1e5
    strb     r0, [r1, #3]             @ 02111184 0300c1e5
    bx       lr                       @ 02111188 1eff2fe1
    .word    0x0223BB8C          @ 0211118C
    .word    0xE59F1004          @ 02111190
    .word    0xE5810004          @ 02111194
    .thumb
loc_02111198:
    vrhadd.u16 d14, d14, d31            @ 02111198 1eff2fe1
    cbnz     r4, #0x2111202           @ 0211119C 8cbb
    lsls     r3, r4, #8               @ 0211119E 2302

@ ======================================================================
@ thunk_021111A0  [thumb]  addr=0x021111A0 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_021111A0:
    .thumb
    asrs     r4, r0, #0x20            @ 021111A0 0410
    b        loc_02110CE4             @ 021111A2 9fe5
    .word    0xE5810000          @ 021111A4
    .word    0xE12FFF1E          @ 021111A8
    .word    0x0215C0A8          @ 021111AC

@ ======================================================================
@ sub_021111B0  [arm]  addr=0x021111B0 size=0xEC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 8 known site(s)
@ ======================================================================
sub_021111B0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 021111B0 f8412de9
    .thumb
loc_021111B4:
    beq      loc_021111D0             @ 021111B4 0cd0
    b        loc_02111654             @ 021111B6 4de2
    .word    0xE59F40D0          @ 021111B8
    .word    0xE1A08000          @ 021111BC
    .word    0xE5940008          @ 021111C0
    .word    0xE1A07001          @ 021111C4
    .word    0xE1A06002          @ 021111C8
    .word    0xE1A05003          @ 021111CC
loc_021111D0:
    movs     r0, r0                   @ 021111D0 0000
    b        loc_02111876             @ 021111D2 50e3
    .word    0x0A000000          @ 021111D4
    .word    0xEB00002F          @ 021111D8
    .word    0xE59F00B0          @ 021111DC
    .word    0xE3A01C02          @ 021111E0
    .word    0xEBFD9F90          @ 021111E4
    .word    0xE1A04000          @ 021111E8
    .word    0xE584801C          @ 021111EC
    .word    0xE5847020          @ 021111F0
    .word    0xE59F009C          @ 021111F4
    .word    0xE5846024          @ 021111F8
    .word    0xE5845028          @ 021111FC
    .word    0xE0800286          @ 02111200
    .word    0xE584002C          @ 02111204
    .word    0xE3A03000          @ 02111208
    .word    0xE5843030          @ 0211120C
    .word    0xE59F0078          @ 02111210
    .word    0xE58D3000          @ 02111214
    .word    0xE5D00000          @ 02111218
    .word    0xE3A02001          @ 0211121C
    .word    0xE58D0004          @ 02111220
    .word    0xE594002C          @ 02111224
    .word    0xE1D000F0          @ 02111228
    .word    0xE58D0008          @ 0211122C
    .word    0xE594001C          @ 02111230
    .word    0xE5941020          @ 02111234
    .word    0xEBFFFDAA          @ 02111238
    .word    0xE3A01003          @ 0211123C
    .word    0xE5840034          @ 02111240
    .word    0xEBFFFE9F          @ 02111244
    .word    0xE59D1028          @ 02111248
    .word    0xE3510000          @ 0211124C
    .word    0x0A000001          @ 02111250
    .word    0xE5940034          @ 02111254
    .word    0xEBFFFE57          @ 02111258
    .word    0xE594302C          @ 0211125C
    .word    0xE594001C          @ 02111260
    .word    0xE5941020          @ 02111264
    .word    0xE993000C          @ 02111268
    .word    0xEBFDBA37          @ 0211126C
    .word    0xE3E00000          @ 02111270
    .word    0xE5840074          @ 02111274
    .word    0xE5942014          @ 02111278
    .word    0xE59F100C          @ 0211127C
    .word    0xE3A00001          @ 02111280
    .word    0xE5812008          @ 02111284
    .word    0xE28DD00C          @ 02111288
    .word    0xE8BD81F8          @ 0211128C
    .word    0x0223BB8C          @ 02111290
    .word    0x021113E4          @ 02111294 | func pointer -> sub_021113E4
    .word    0x021459C4          @ 02111298

@ ======================================================================
@ sub_0211129C  [arm]  addr=0x0211129C size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_021110C8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211129C:
    .arm
    push     {r3, r4, r5, lr}         @ 0211129C 38402de9
    bl       sub_021110C8             @ 021112A0 88ffffeb
    .thumb
loc_021112A4:
    str      r0, [r0, r0]             @ 021112A4 0050
    b        loc_0211160A             @ 021112A6 b0e1
    .word    0x03A00000          @ 021112A8
    .word    0x08BD8038          @ 021112AC
    .word    0xE5950074          @ 021112B0
    .word    0xE3E04000          @ 021112B4
    .word    0xE1500004          @ 021112B8
    .word    0x0A000001          @ 021112BC
    .word    0xEBFDCEB7          @ 021112C0
    .word    0xE5854074          @ 021112C4
    .word    0xE5950034          @ 021112C8
    .word    0xEBFFFE08          @ 021112CC
    .word    0xE3A04000          @ 021112D0
    .word    0xE595001C          @ 021112D4
    .word    0xE5951020          @ 021112D8
    .word    0xE1A02004          @ 021112DC
    .word    0xE1A03004          @ 021112E0
    .word    0xEBFDBA19          @ 021112E4
    .word    0xE59F1010          @ 021112E8
    .word    0xE1A00005          @ 021112EC
    .word    0xE5814008          @ 021112F0
    .word    0xEBFD9F87          @ 021112F4
    .word    0xE3A00001          @ 021112F8
    .word    0xE8BD8038          @ 021112FC
    .word    0x0223BB8C          @ 02111300

@ ======================================================================
@ sub_02111304  [arm]  addr=0x02111304 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 7 known site(s)
@ ======================================================================
sub_02111304:
    .arm
    ldr      r0, [pc, #0x10]          @ 02111304 10009fe5
    ldr      r0, [r0, #8]             @ 02111308 080090e5
    cmp      r0, #0                   @ 0211130C 000050e3
    moveq    r0, #1                   @ 02111310 0100a003
    movne    r0, #0                   @ 02111314 0000a013
    bx       lr                       @ 02111318 1eff2fe1
    .word    0x0223BB8C          @ 0211131C

@ ======================================================================
@ sub_02111320  [arm]  addr=0x02111320 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_021110C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02111320:
    .arm
    push     {r3, lr}                 @ 02111320 08402de9
    bl       sub_021110C8             @ 02111324 67ffffeb
    cmp      r0, #0                   @ 02111328 000050e3
    moveq    r0, #0                   @ 0211132C 0000a003
    popeq    {r3, pc}                 @ 02111330 0880bd08
    ldr      r0, [r0, #0x30]          @ 02111334 300090e5
    cmp      r0, #3                   @ 02111338 030050e3
    movlt    r0, #1                   @ 0211133C 0100a0b3
    movge    r0, #0                   @ 02111340 0000a0a3
    .thumb
loc_02111344:
    strh     r0, [r1]                 @ 02111344 0880
    pop.w    {r3, lr}                 @ 02111346 bde80840
    .byte    0x2D                @ 0211134A
    .byte    0xE9                @ 0211134B
    .arm
    bl       sub_021110C8             @ 0211134C 5dffffeb
    cmp      r0, #0                   @ 02111350 000050e3
    moveq    r0, #0                   @ 02111354 0000a003
    popeq    {r3, pc}                 @ 02111358 0880bd08
    ldr      r0, [r0, #0x30]          @ 0211135C 300090e5
    cmp      r0, #5                   @ 02111360 050050e3
    movge    r0, #1                   @ 02111364 0100a0a3
    movlt    r0, #0                   @ 02111368 0000a0b3
    pop      {r3, pc}                 @ 0211136C 0880bde8
    .word    0xE92D000F          @ 02111370

@ ======================================================================
@ sub_02111374  [arm]  addr=0x02111374 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_021110C8, sub_02110BE4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02111374:
    .arm
    push     {r3, lr}                 @ 02111374 08402de9
    bl       sub_021110C8             @ 02111378 52ffffeb
    cmp      r0, #0                   @ 0211137C 000050e3
    popeq    {r3, lr}                 @ 02111380 0840bd08
    addeq    sp, sp, #0x10            @ 02111384 10d08d02
    bxeq     lr                       @ 02111388 1eff2f01
    add      r1, sp, #8               @ 0211138C 08108de2
    bic      r2, r1, #3               @ 02111390 0320c1e3
    ldr      r0, [r0, #0x34]          @ 02111394 340090e5
    ldr      r1, [sp, #8]             @ 02111398 08109de5
    add      r2, r2, #4               @ 0211139C 042082e2
    bl       sub_02110BE4             @ 021113A0 0ffeffeb
    pop      {r3, lr}                 @ 021113A4 0840bde8
    add      sp, sp, #0x10            @ 021113A8 10d08de2
    bx       lr                       @ 021113AC 1eff2fe1

@ ======================================================================
@ sub_021113B0  [arm]  addr=0x021113B0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_021110C8, obj_destroy
@   - Called from 0 known site(s)
@ ======================================================================
sub_021113B0:
    .arm
    push     {r3, r4, r5, lr}         @ 021113B0 38402de9
    bl       sub_021110C8             @ 021113B4 43ffffeb
    movs     r5, r0                   @ 021113B8 0050b0e1
    popeq    {r3, r4, r5, pc}         @ 021113BC 3880bd08
    ldr      r0, [r5, #0x74]          @ 021113C0 740095e5
    mvn      r4, #0                   @ 021113C4 0040e0e3
    cmp      r0, r4                   @ 021113C8 040050e1
    beq      loc_021113D8             @ 021113CC 0100000a
    bl       obj_destroy              @ 021113D0 73cefdeb
    str      r4, [r5, #0x74]          @ 021113D4 744085e5
loc_021113D8:
    mov      r0, #0                   @ 021113D8 0000a0e3
    str      r0, [r5, #0x30]          @ 021113DC 300085e5
    pop      {r3, r4, r5, pc}         @ 021113E0 3880bde8

@ ======================================================================
@ sub_021113E4  [arm]  addr=0x021113E4 size=0x4E  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_021113E4:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 021113E4 f0402de9
    sub      sp, sp, #0x34            @ 021113E8 34d04de2
    mov      r5, #1                   @ 021113EC 0150a0e3
    mov      r4, #0                   @ 021113F0 0040a0e3
    bl       task_get_current         @ 021113F4 519ffdeb
    mov      r6, r0                   @ 021113F8 0060a0e1
    ldr      r0, [r6, #0x30]          @ 021113FC 300096e5
    cmp      r0, #5                   @ 02111400 050050e3
    addls    pc, pc, r0, lsl #2       @ 02111404 00f18f90
    b        loc_02111628             @ 02111408 860000ea
    .word    0xEA000004          @ 0211140C
    .word    0xEA000034          @ 02111410
    .word    0xEA000083          @ 02111414
    .word    0xEA000042          @ 02111418
    .word    0xEA00004D          @ 0211141C
    .word    0xEA00006F          @ 02111420
    .word    0xE59F0204          @ 02111424
    .word    0xE5901004          @ 02111428
    .word    0xE3510000          @ 0211142C
    .hword   0x5040              @ 02111430

@ ======================================================================
@ sub_02111432  [thumb]  addr=0x02111432 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02111432:
    .thumb
    push     {r1, r2, r7, lr}         @ 02111432 86b5
    ands     r4, r7                   @ 02111434 3c40

@ ======================================================================
@ sub_02111436  [thumb]  addr=0x02111436 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02111436:
    .thumb
    push     {r1, r2, r7, lr}         @ 02111436 86b5
    movs     r4, r0                   @ 02111438 0400
    rev      r0, r0                   @ 0211143A 00ba
    eors     r0, r0                   @ 0211143C 4040
    b        loc_02110F4E             @ 0211143E 86e5
    .word    0xE5900004          @ 02111440
    .word    0xE586003C          @ 02111444
    .word    0xE3500000          @ 02111448
    .hword   0x403C              @ 0211144C

@ ======================================================================
@ thunk_0211144E  [thumb]  addr=0x0211144E size=0x18  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_0211144E:
    .thumb
    push     {r1, r2, r7, lr}         @ 0211144E 86b5
    lsls     r4, r3, #7               @ 02111450 dc01
    b        loc_02110F94             @ 02111452 9fe5
    .word    0xE5900000          @ 02111454
    .word    0xE5860038          @ 02111458
    .word    0xE3500000          @ 0211145C
    .word    0xB3A00014          @ 02111460
    .hword   0x0038              @ 02111464

@ ======================================================================
@ sub_02111466  [thumb]  addr=0x02111466 size=0x1D6  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02111466:
    .thumb
    push     {r1, r2, r7, lr}         @ 02111466 86b5
    strb     r0, [r7]                 @ 02111468 3870
loc_0211146A:
    b        loc_02110F9A             @ 0211146A 96e5
    .word    0xE3570000          @ 0211146C
    .word    0x1A00000C          @ 02111470
    .word    0xE5960028          @ 02111474
    .word    0xEBFFFF1D          @ 02111478
    .word    0xEBFDEB54          @ 0211147C
    .word    0xE596302C          @ 02111480
    .word    0xE596001C          @ 02111484
    .word    0xE5932014          @ 02111488
    .word    0xE5961020          @ 0211148C
    .word    0xE5933018          @ 02111490
    .word    0xEBFDB9AD          @ 02111494
    .word    0xE3A00003          @ 02111498
    .word    0xE28DD034          @ 0211149C
    .word    0xE5860030          @ 021114A0
    .word    0xE8BD80F0          @ 021114A4
    .word    0xE2860044          @ 021114A8
    .word    0xE58D000C          @ 021114AC
    .word    0xE596002C          @ 021114B0
    .word    0xE24DE00C          @ 021114B4
    .word    0xE280C004          @ 021114B8
    .word    0xE1A0400E          @ 021114BC
    .word    0xE8BC000F          @ 021114C0
    .word    0xE8A4000F          @ 021114C4
    .word    0xE89C0003          @ 021114C8
    .word    0xE8840003          @ 021114CC
    .word    0xE89E000E          @ 021114D0
    .word    0xE1A00007          @ 021114D4
    .word    0xEBFE1914          @ 021114D8
    .word    0xE28DD034          @ 021114DC
    .word    0xE5865030          @ 021114E0
    .word    0xE8BD80F0          @ 021114E4
    .word    0xE2860044          @ 021114E8
    .word    0xEBFE194C          @ 021114EC
    .word    0xE3500000          @ 021114F0
    .word    0x0A000006          @ 021114F4
    .word    0xE596001C          @ 021114F8
    .word    0xE5961020          @ 021114FC
    .word    0xE5962064          @ 02111500
    .word    0xE5963068          @ 02111504
    .word    0xEBFDB990          @ 02111508
    .word    0xE28DD034          @ 0211150C
    .word    0xE8BD80F0          @ 02111510
loc_02111514:
    movs     r0, r5                   @ 02111514 2800
    b        loc_02111046             @ 02111516 96e5
    .word    0xEBFFFEF5          @ 02111518
    .word    0xEBFDEB2C          @ 0211151C
    .word    0xE3A00003          @ 02111520
    .word    0xE5860030          @ 02111524
    .word    0xE5960040          @ 02111528
    .word    0xE3500000          @ 0211152C
    .word    0x128DD034          @ 02111530
    .word    0x18BD80F0          @ 02111534
    .word    0xE596003C          @ 02111538
    .word    0xE2400001          @ 0211153C
    .word    0xE3500000          @ 02111540
    .word    0xC28DD034          @ 02111544
    .word    0xE586003C          @ 02111548
    .word    0xC8BD80F0          @ 0211154C
    .word    0xE3A00004          @ 02111550
    .word    0xE5860030          @ 02111554
    .word    0xE5960028          @ 02111558
    .word    0xE3100003          @ 0211155C
    .word    0x0A00001D          @ 02111560
loc_02111564:
    movs     r4, r3                   @ 02111564 1c00
    b        loc_02111096             @ 02111566 96e5
loc_02111568:
    movs     r0, #0xc0                @ 02111568 c020
    b        loc_021110AC             @ 0211156A 9fe5
    .word    0xE3500000          @ 0211156C
    .word    0xE59F00C0          @ 02111570
    .word    0xE3A01000          @ 02111574
    .word    0xE58D0010          @ 02111578
    .word    0xE596002C          @ 0211157C
    .word    0x13A01001          @ 02111580
    .word    0xE1D031FC          @ 02111584
    .word    0xE3A00010          @ 02111588
    .word    0xE58D3014          @ 0211158C
    .word    0xE596302C          @ 02111590
    .word    0xE1D331FE          @ 02111594
    .word    0xE58D3018          @ 02111598
    .word    0xE5D23002          @ 0211159C
    .word    0xE5CD3029          @ 021115A0
    .word    0xE5D22003          @ 021115A4
    .word    0xE28D3010          @ 021115A8
    .word    0xE58D4020          @ 021115AC
    .word    0xE5CD2028          @ 021115B0
    .word    0xE5962028          @ 021115B4
    .word    0xE3120002          @ 021115B8
    .word    0x158D5020          @ 021115BC
    .word    0xE58D3000          @ 021115C0
    .word    0xE59F2064          @ 021115C4
    .word    0x13A000BD          @ 021115C8
    .word    0xE5D22001          @ 021115CC
    .word    0xE3A03000          @ 021115D0
    .word    0xEBFDCCF4          @ 021115D4
    .word    0xE5860074          @ 021115D8
    .word    0xE3A00005          @ 021115DC
    .word    0xE5860030          @ 021115E0
    .word    0xE5960028          @ 021115E4
    .word    0xE3100B01          @ 021115E8
    .word    0x028DD034          @ 021115EC
    .word    0x08BD80F0          @ 021115F0
    .word    0xEBFDA371          @ 021115F4
    .word    0xE3100001          @ 021115F8
    .word    0x1A000006          @ 021115FC
    .word    0xEBFDA75A          @ 02111600
    .word    0xE3500000          @ 02111604
    .hword   0x0003              @ 02111608
loc_0211160A:
    subs     r0, r0, r0               @ 0211160A 001a
    adr      r3, #0x1ac               @ 0211160C 6ba3
    .hword   0xEBFD              @ 0211160E
    .word    0xE3100002          @ 02111610
    .word    0x028DD034          @ 02111614
    .word    0x08BD80F0          @ 02111618
    .word    0xE3A00001          @ 0211161C
    .word    0xEBFDEAEB          @ 02111620
    .word    0xEBFFFF1C          @ 02111624
    .arm
loc_02111628:
    add      sp, sp, #0x34            @ 02111628 34d08de2
    pop      {r4, r5, r6, r7, pc}     @ 0211162C f080bde8
    .word    0x0223BB8C          @ 02111630
    .word    0x0215C0A8          @ 02111634
    .word    0x00020065          @ 02111638

@ ======================================================================
@ sub_0211163C  [arm]  addr=0x0211163C size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0211163C:
    .arm
    ldr      r2, [pc, #8]             @ 0211163C 08209fe5 | ptr 0x02145A12
    mov      r1, #0xa                 @ 02111640 0a10a0e3
    mla      r0, r1, r0, r2           @ 02111644 912020e0
    bx       lr                       @ 02111648 1eff2fe1
    .word    0x02145A12          @ 0211164C

@ ======================================================================
@ thunk_02111650  [arm]  addr=0x02111650 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_02111650:
    .arm
    ldr      r1, [pc, #4]             @ 02111650 04109fe5 | ptr 0x02145A88
    .thumb
loc_02111654:
    lsls     r0, r0, #8               @ 02111654 0002
    b        loc_0211175C             @ 02111656 81e0
    .word    0xE12FFF1E          @ 02111658
    .word    0x02145A88          @ 0211165C

@ ======================================================================
@ sub_02111660  [arm]  addr=0x02111660 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02111660:
    .arm
    ldr      r1, [pc, #8]             @ 02111660 08109fe5 | ptr 0x02145A2A
    lsl      r0, r0, #1               @ 02111664 8000a0e1
    ldrsh    r0, [r1, r0]             @ 02111668 f00091e1
    bx       lr                       @ 0211166C 1eff2fe1
    .word    0x02145A2A          @ 02111670

@ ======================================================================
@ thunk_02111674  [arm]  addr=0x02111674 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02111674:
    .arm
    ldr      r1, [pc, #4]             @ 02111674 04109fe5 | ptr 0x02145A48
    add      r0, r1, r0, lsl #4       @ 02111678 000281e0
    bx       lr                       @ 0211167C 1eff2fe1
    .word    0x02145A48          @ 02111680

@ ======================================================================
@ sub_02111684  [arm]  addr=0x02111684 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02111684:
    .arm
    ldr      r2, [pc, #8]             @ 02111684 08209fe5 | ptr 0x02145A1C
    mov      r1, #0xe                 @ 02111688 0e10a0e3
    mla      r0, r1, r0, r2           @ 0211168C 912020e0
    bx       lr                       @ 02111690 1eff2fe1
    .word    0x02145A1C          @ 02111694

@ ======================================================================
@ thunk_02111698  [arm]  addr=0x02111698 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02111698:
    .arm
    ldr      r1, [pc, #4]             @ 02111698 04109fe5 | ptr 0x02145A0A
    add      r0, r1, r0, lsl #1       @ 0211169C 800081e0
    bx       lr                       @ 021116A0 1eff2fe1
    .word    0x02145A0A          @ 021116A4

@ ======================================================================
@ sub_021116A8  [arm]  addr=0x021116A8 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_021116A8:
    .arm
    ldr      r2, [pc, #8]             @ 021116A8 08209fe5 | ptr 0x02145A04
    mov      r1, #6                   @ 021116AC 0610a0e3
    mla      r0, r1, r0, r2           @ 021116B0 912020e0
    bx       lr                       @ 021116B4 1eff2fe1
    .word    0x02145A04          @ 021116B8

@ ======================================================================
@ sub_021116BC  [arm]  addr=0x021116BC size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_021116BC:
    .arm
    ldr      r2, [pc, #8]             @ 021116BC 08209fe5 | ptr 0x02145BD8
    mov      r1, #0xa                 @ 021116C0 0a10a0e3
    mla      r0, r1, r0, r2           @ 021116C4 912020e0
    bx       lr                       @ 021116C8 1eff2fe1
    .word    0x02145BD8          @ 021116CC

@ ======================================================================
@ thunk_021116D0  [arm]  addr=0x021116D0 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_021116D0:
    .arm
    ldr      r1, [pc, #4]             @ 021116D0 04109fe5 | ptr 0x02145BF0
    add      r0, r1, r0, lsl #4       @ 021116D4 000281e0
    bx       lr                       @ 021116D8 1eff2fe1
    .word    0x02145BF0          @ 021116DC

@ ======================================================================
@ sub_021116E0  [arm]  addr=0x021116E0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_021116E0:
    .arm
    ldr      r1, [pc, #8]             @ 021116E0 08109fe5 | ptr 0x02145C38
    lsl      r0, r0, #1               @ 021116E4 8000a0e1
    ldrsh    r0, [r1, r0]             @ 021116E8 f00091e1
    bx       lr                       @ 021116EC 1eff2fe1
    .word    0x02145C38          @ 021116F0

@ ======================================================================
@ thunk_021116F4  [arm]  addr=0x021116F4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_021116F4:
    .arm
    ldr      r1, [pc, #4]             @ 021116F4 04109fe5 | ptr 0x02145C00
    add      r0, r1, r0, lsl #1       @ 021116F8 800081e0
    bx       lr                       @ 021116FC 1eff2fe1
    .word    0x02145C00          @ 02111700

@ ======================================================================
@ sub_02111704  [arm]  addr=0x02111704 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02111704:
    .arm
    ldr      r2, [pc, #8]             @ 02111704 08209fe5 | ptr 0x02145C84
    mov      r1, #0xa                 @ 02111708 0a10a0e3
    mla      r0, r1, r0, r2           @ 0211170C 912020e0
    bx       lr                       @ 02111710 1eff2fe1
    .word    0x02145C84          @ 02111714

@ ======================================================================
@ thunk_02111718  [arm]  addr=0x02111718 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02111718:
    .arm
    ldr      r1, [pc, #4]             @ 02111718 04109fe5 | ptr 0x02145D5C
    add      r0, r1, r0, lsl #4       @ 0211171C 000281e0
    bx       lr                       @ 02111720 1eff2fe1
    .word    0x02145D5C          @ 02111724

@ ======================================================================
@ sub_02111728  [arm]  addr=0x02111728 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02111728:
    .arm
    ldr      r1, [pc, #8]             @ 02111728 08109fe5 | ptr 0x02145C9A
    lsl      r0, r0, #1               @ 0211172C 8000a0e1
    ldrsh    r0, [r1, r0]             @ 02111730 f00091e1
    bx       lr                       @ 02111734 1eff2fe1
    .word    0x02145C9A          @ 02111738

@ ======================================================================
@ thunk_0211173C  [arm]  addr=0x0211173C size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0211173C:
    .arm
    ldr      r1, [pc, #4]             @ 0211173C 04109fe5 | ptr 0x02145D0C
    add      r0, r1, r0, lsl #4       @ 02111740 000281e0
    bx       lr                       @ 02111744 1eff2fe1
    .word    0x02145D0C          @ 02111748

@ ======================================================================
@ sub_0211174C  [arm]  addr=0x0211174C size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0211174C:
    .arm
    ldr      r2, [pc, #8]             @ 0211174C 08209fe5 | ptr 0x02145CD2
    mov      r1, #0xe                 @ 02111750 0e10a0e3
    mla      r0, r1, r0, r2           @ 02111754 912020e0
    bx       lr                       @ 02111758 1eff2fe1
    .thumb
loc_0211175C:
    ldrb     r2, [r2, r3]             @ 0211175C d25c
    lsls     r4, r2, #8               @ 0211175E 1402

@ ======================================================================
@ thunk_02111760  [thumb]  addr=0x02111760 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02111760:
    .thumb
    asrs     r4, r0, #0x20            @ 02111760 0410
    b        loc_021112A4             @ 02111762 9fe5
    .word    0xE0810080          @ 02111764
    .word    0xE12FFF1E          @ 02111768
    .word    0x02145CB2          @ 0211176C

@ ======================================================================
@ sub_02111770  [arm]  addr=0x02111770 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02111770:
    .arm
    ldr      r2, [pc, #8]             @ 02111770 08209fe5 | ptr 0x02145C8E
    mov      r1, #6                   @ 02111774 0610a0e3
    mla      r0, r1, r0, r2           @ 02111778 912020e0
    bx       lr                       @ 0211177C 1eff2fe1
    .word    0x02145C8E          @ 02111780

@ ======================================================================
@ sub_02111784  [arm]  addr=0x02111784 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02111784:
    .arm
    ldr      r2, [pc, #8]             @ 02111784 08209fe5 | ptr 0x02145DFA
    mov      r1, #0xa                 @ 02111788 0a10a0e3
    mla      r0, r1, r0, r2           @ 0211178C 912020e0
    bx       lr                       @ 02111790 1eff2fe1
    .word    0x02145DFA          @ 02111794

@ ======================================================================
@ thunk_02111798  [arm]  addr=0x02111798 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02111798:
    .arm
    ldr      r1, [pc, #4]             @ 02111798 04109fe5 | ptr 0x02145E22
    add      r0, r1, r0, lsl #4       @ 0211179C 000281e0
    bx       lr                       @ 021117A0 1eff2fe1
    .word    0x02145E22          @ 021117A4

@ ======================================================================
@ sub_021117A8  [arm]  addr=0x021117A8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_021117A8:
    .arm
    ldr      r1, [pc, #8]             @ 021117A8 08109fe5 | ptr 0x02145E42
    lsl      r0, r0, #1               @ 021117AC 8000a0e1
    ldrsh    r0, [r1, r0]             @ 021117B0 f00091e1
    bx       lr                       @ 021117B4 1eff2fe1
    .word    0x02145E42          @ 021117B8

@ ======================================================================
@ sub_021117BC  [arm]  addr=0x021117BC size=0x15C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create, heap_alloc, alloc_count_inc, mi_cpu_fill8, sub_020CA784
@   - Called from 1 known site(s)
@ ======================================================================
sub_021117BC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 021117BC f0472de9
    ldr      r4, [pc, #0x140]         @ 021117C0 40419fe5
    mov      sb, r0                   @ 021117C4 0090a0e1
    ldr      r0, [r4]                 @ 021117C8 000094e5
    mov      r8, r1                   @ 021117CC 0180a0e1
    mov      r7, r2                   @ 021117D0 0270a0e1
    mov      r6, r3                   @ 021117D4 0360a0e1
    cmp      r0, #0                   @ 021117D8 000050e3
    bne      loc_02111850             @ 021117DC 1b00001a
    ldr      r0, [pc, #0x124]         @ 021117E0 24019fe5 | func pointer
    mov      r1, #0x200               @ 021117E4 021ca0e3
    bl       task_create              @ 021117E8 0f9efdeb
    ldr      r2, [pc, #0x11c]         @ 021117EC 1c219fe5 | func pointer
    ldr      r1, [pc, #0x11c]         @ 021117F0 1c119fe5
    str      r2, [r0, #0x10]          @ 021117F4 102080e5
    str      r0, [r4]                 @ 021117F8 000084e5
    ldr      r0, [r1]                 @ 021117FC 000091e5
    mov      r1, #0x98                @ 02111800 9810a0e3
    mov      r2, #4                   @ 02111804 0420a0e3
    bl       heap_alloc               @ 02111808 af5bfceb
    movs     r5, r0                   @ 0211180C 0050b0e1
    beq      loc_02111818             @ 02111810 0000000a
    bl       alloc_count_inc          @ 02111814 3fa2fdeb
loc_02111818:
    ldr      sl, [pc, #0xe8]          @ 02111818 e8a09fe5
    mov      r4, #0                   @ 0211181C 0040a0e3
    ldr      r0, [sl]                 @ 02111820 00009ae5
    mov      r1, r4                   @ 02111824 0410a0e1
    str      r5, [r0, #0x1c]          @ 02111828 1c5080e5
    ldr      r0, [sl]                 @ 0211182C 00009ae5
    mov      r2, #0x98                @ 02111830 9820a0e3
    ldr      r0, [r0, #0x1c]          @ 02111834 1c0090e5
    bl       mi_cpu_fill8             @ 02111838 d2d9fbeb
    ldr      r1, [sl]                 @ 0211183C 00109ae5
    mov      r0, r4                   @ 02111840 0400a0e1
    ldr      r2, [r1, #0x1c]          @ 02111844 1c2091e5
    mov      r1, #0x13                @ 02111848 1310a0e3
    bl       sub_020CA784             @ 0211184C cce3feeb
loc_02111850:
    ldr      r1, [pc, #0xb0]          @ 02111850 b0109fe5
    mov      r0, #0                   @ 02111854 0000a0e3
    ldr      r3, [r1]                 @ 02111858 003091e5
    ldr      r2, [r3, #0x1c]          @ 0211185C 1c2093e5
    add      r1, r2, r0, lsl #1       @ 02111860 801082e0
    ldrsh    r1, [r1, #0x6e]          @ 02111864 fe16d1e1
    cmp      r1, #0                   @ 02111868 000051e3
    bne      loc_021118F0             @ 0211186C 1f00001a
    ldr      r1, [r3, #0x1c]          @ 02111870 1c1093e5
    mov      r3, #1                   @ 02111874 0130a0e3
    add      r2, r1, r0, lsl #1       @ 02111878 802081e0
    ldr      r1, [pc, #0x84]          @ 0211187C 84109fe5
    strh     r3, [r2, #0x6e]          @ 02111880 be36c2e1
    ldr      r2, [r1]                 @ 02111884 002091e5
    ldr      r4, [sp, #0x20]          @ 02111888 20409de5
    ldr      r2, [r2, #0x1c]          @ 0211188C 1c2092e5
    mov      r3, #0                   @ 02111890 0030a0e3
    add      r2, r2, r0, lsl #1       @ 02111894 802082e0
    strh     r7, [r2, #0x50]          @ 02111898 b075c2e1
    ldr      r2, [r1]                 @ 0211189C 002091e5
    ldr      r2, [r2, #0x1c]          @ 021118A0 1c2092e5
    add      r2, r2, r0, lsl #1       @ 021118A4 802082e0
    strh     r6, [r2, #0x5a]          @ 021118A8 ba65c2e1
    ldr      r2, [r1]                 @ 021118AC 002091e5
    ldr      r2, [r2, #0x1c]          @ 021118B0 1c2092e5
    add      r2, r2, r0, lsl #1       @ 021118B4 802082e0
    strh     r4, [r2, #0x64]          @ 021118B8 b446c2e1
    ldr      r2, [r1]                 @ 021118BC 002091e5
    ldr      r2, [r2, #0x1c]          @ 021118C0 1c2092e5
    add      r2, r2, r0               @ 021118C4 002082e0
    strb     r8, [r2, #0x7d]          @ 021118C8 7d80c2e5
    ldr      r2, [r1]                 @ 021118CC 002091e5
    ldr      r2, [r2, #0x1c]          @ 021118D0 1c2092e5
    add      r2, r2, r0               @ 021118D4 002082e0
    strb     r3, [r2, #0x78]          @ 021118D8 7830c2e5
    ldr      r1, [r1]                 @ 021118DC 001091e5
    ldr      r1, [r1, #0x1c]          @ 021118E0 1c1091e5
    add      r0, r1, r0, lsl #2       @ 021118E4 000181e0
    str      sb, [r0, #0x84]          @ 021118E8 849080e5
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 021118EC f087bde8
loc_021118F0:
    add      r0, r0, #1               @ 021118F0 010080e2
    .thumb
loc_021118F4:
    lsrs     r0, r0, #0x20            @ 021118F4 0008
    b        loc_02111C3A             @ 021118F6 a0e1
    .word    0xE1A00840          @ 021118F8
    .word    0xE3500005          @ 021118FC
    .word    0xBAFFFFD6          @ 02111900
    .word    0xE8BD87F0          @ 02111904
    .word    0x0223BB98          @ 02111908
    .word    0x02111994          @ 0211190C | func pointer -> memcpy_02111994
    .word    0x02111934          @ 02111910 | func pointer -> sub_02111934
    .word    0x02173614          @ 02111914

@ ======================================================================
@ sub_02111918  [arm]  addr=0x02111918 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02111918:
    .arm
    ldr      r0, [pc, #0x10]          @ 02111918 10009fe5
    ldr      r0, [r0]                 @ 0211191C 000090e5
    cmp      r0, #0                   @ 02111920 000050e3
    movne    r0, #1                   @ 02111924 0100a013
    moveq    r0, #0                   @ 02111928 0000a003
    bx       lr                       @ 0211192C 1eff2fe1
    .word    0x0223BB98          @ 02111930

@ ======================================================================
@ sub_02111934  [arm]  addr=0x02111934 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02111934:
    .arm
    push     {r4, lr}                 @ 02111934 10402de9
    ldr      r4, [pc, #0x4c]          @ 02111938 4c409fe5
    .thumb
loc_0211193C:
    movs     r0, r0                   @ 0211193C 0000
    b        loc_0211146A             @ 0211193E 94e5
    .word    0xE3500000          @ 02111940
    .word    0x08BD8010          @ 02111944
    .word    0xE590201C          @ 02111948
    .word    0xE3A00000          @ 0211194C
    .word    0xE3A01013          @ 02111950
    .word    0xEBFEE3CB          @ 02111954
    .word    0xE5940000          @ 02111958
    .word    0xE590401C          @ 0211195C
    .word    0xE3540000          @ 02111960
    .word    0x0A000000          @ 02111964
    .word    0xEBFDA1F0          @ 02111968
    .word    0xE59F001C          @ 0211196C
    .word    0xE1A01004          @ 02111970
    .word    0xE5900000          @ 02111974
    .word    0xEBFC5B5F          @ 02111978
    .word    0xE59F0008          @ 0211197C
    .word    0xE3A01000          @ 02111980
    .word    0xE5801000          @ 02111984
    .word    0xE8BD8010          @ 02111988
    .word    0x0223BB98          @ 0211198C
    .word    0x02173614          @ 02111990

@ ======================================================================
@ memcpy_02111994  [arm]  addr=0x02111994 size=0x64  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memcpy_02111994:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02111994 f04f2de9
    sub      sp, sp, #0x64            @ 02111998 64d04de2
    ldr      r4, [pc, #0x47c]         @ 0211199C 7c449fe5 | ptr 0x02145E80
    add      r3, sp, #0x38            @ 021119A0 38308de2
    mov      r6, #0                   @ 021119A4 0060a0e3
    mov      r2, #0xa                 @ 021119A8 0a20a0e3
loc_021119AC:
    ldrh     r0, [r4, #2]             @ 021119AC b200d4e1
    ldrh     r1, [r4], #4             @ 021119B0 b410d4e0
    subs     r2, r2, #1               @ 021119B4 012052e2
    strh     r0, [r3, #2]             @ 021119B8 b200c3e1
    strh     r1, [r3], #4             @ 021119BC b410c3e0
    bne      loc_021119AC             @ 021119C0 f9ffff1a
    ldrh     r0, [r4]                 @ 021119C4 b000d4e1
    ldr      r5, [pc, #0x454]         @ 021119C8 54549fe5
    mov      r4, #0                   @ 021119CC 0040a0e3
    strh     r0, [r3]                 @ 021119D0 b000c3e1
    mvn      r0, #0                   @ 021119D4 0000e0e3
    str      r0, [sp, #0xc]           @ 021119D8 0c008de5
    ldr      r0, [pc, #0x444]         @ 021119DC 44049fe5
    add      fp, sp, #0x14            @ 021119E0 14b08de2
    sub      r0, r0, #1               @ 021119E4 010040e2
    str      r0, [sp, #8]             @ 021119E8 08008de5
    ldr      r0, [sp, #0xc]           @ 021119EC 0c009de5
    add      r0, r0, #0x3e8           @ 021119F0 fa0f80e2
    str      r0, [sp, #0x10]          @ 021119F4 10008de5

@ ======================================================================
@ sub_021119F8  [arm]  addr=0x021119F8 size=0x42  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_021119F8:
    .arm
    ldr      r0, [r5]                 @ 021119F8 000095e5
    ldr      r0, [r0, #0x1c]          @ 021119FC 1c0090e5
    add      r2, r0, r4, lsl #1       @ 02111A00 842080e0
    ldrsh    r1, [r2, #0x6e]          @ 02111A04 fe16d2e1
    cmp      r1, #1                   @ 02111A08 010051e3
    bne      loc_02111C28             @ 02111A0C 8500001a
    ldrsh    sb, [r2, #0x64]          @ 02111A10 f496d2e1
    add      r0, r0, r4, lsl #2       @ 02111A14 040180e0
    ldr      r0, [r0, #0x84]          @ 02111A18 840090e5
    cmp      sb, #0                   @ 02111A1C 000059e3
    ldrlt    r1, [sp, #0xc]           @ 02111A20 0c109db5
    .thumb
    adr      r4, #0                   @ 02111A24 00a4
    b        loc_02111568             @ 02111A26 9fe5
    .word    0xB1690189          @ 02111A28
    .word    0xE0C3C99A          @ 02111A2C
    .word    0xE59D7008          @ 02111A30
    .word    0xE1A0AFA9          @ 02111A34
    .hword   0x73E8              @ 02111A38

@ ======================================================================
@ sub_02111A3A  [thumb]  addr=0x02111A3A size=0x3A2  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA888, sub_021119F8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02111A3A:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 02111A3A 9fb5
    movs     r1, r0                   @ 02111A3C 0100
    b        loc_021120E2             @ 02111A3E 50e3
    .word    0xE1A08006          @ 02111A40
    .word    0xE58D6000          @ 02111A44
    .word    0xE3A00C01          @ 02111A48
    .word    0xE58D0004          @ 02111A4C
    .word    0xE1A0000B          @ 02111A50
    .word    0xE1A01006          @ 02111A54
    .word    0xE1A02006          @ 02111A58
    .word    0xE08A3343          @ 02111A5C
    .word    0x03A08001          @ 02111A60
    .word    0xEBFEE350          @ 02111A64
    .word    0xE59D0010          @ 02111A68
    .word    0xE1590000          @ 02111A6C
    .word    0xDA000008          @ 02111A70
    .word    0xE5950000          @ 02111A74
    .word    0xE1A01007          @ 02111A78
    .word    0xE590301C          @ 02111A7C
    .word    0xE1A02008          @ 02111A80
    .word    0xE88D0840          @ 02111A84
    .word    0xE0830204          @ 02111A88
    .word    0xE0833004          @ 02111A8C
    .word    0xE5D3307D          @ 02111A90
    .word    0xEBFEE34E          @ 02111A94
    .word    0xE58D6000          @ 02111A98
    .word    0xE3A00C01          @ 02111A9C
    .word    0xE58D0004          @ 02111AA0
    .word    0xE59F0380          @ 02111AA4
    .word    0xE59FC380          @ 02111AA8
    .word    0xE0C21990          @ 02111AAC
    .word    0xE1A00FA9          @ 02111AB0
    .word    0xE0802342          @ 02111AB4
    .word    0xE3A00FFA          @ 02111AB8
    .word    0xE0C21290          @ 02111ABC
    .word    0xE0492001          @ 02111AC0
    .word    0xE1A00802          @ 02111AC4
    .word    0xE1A0A840          @ 02111AC8
    .word    0xE0C3EA9C          @ 02111ACC
    .word    0xE1A0CFAA          @ 02111AD0
    .word    0xE1A0000B          @ 02111AD4
    .word    0xE1A01006          @ 02111AD8
    .word    0xE1A02006          @ 02111ADC
    .word    0xE08C32C3          @ 02111AE0
    .word    0xEBFEE330          @ 02111AE4
    .word    0xE3590063          @ 02111AE8
    .word    0xDA00000A          @ 02111AEC
    .word    0xE5951000          @ 02111AF0
    .word    0xE1A00104          @ 02111AF4
    .word    0xE591101C          @ 02111AF8
    .word    0xE2800001          @ 02111AFC
    .word    0xE88D0840          @ 02111B00
    .word    0xE0810100          @ 02111B04
    .word    0xE0811004          @ 02111B08
    .word    0xE5D1307D          @ 02111B0C
    .word    0xE1A01007          @ 02111B10
    .word    0xE1A02008          @ 02111B14
    .word    0xEBFEE32D          @ 02111B18
    .word    0xE58D6000          @ 02111B1C
loc_02111B20:
    lsrs     r1, r0, #0x10            @ 02111B20 010c
    b        loc_02112266             @ 02111B22 a0e3
    .word    0xE58D0004          @ 02111B24
    .word    0xE59F0300          @ 02111B28
    .word    0xE59FC300          @ 02111B2C
    .word    0xE0C21A90          @ 02111B30
    .word    0xE1A00FAA          @ 02111B34
    .word    0xE08022C2          @ 02111B38
    .word    0xE3A00064          @ 02111B3C
    .word    0xE0C21290          @ 02111B40
    .word    0xE04A2001          @ 02111B44
    .word    0xE1A00802          @ 02111B48
    .word    0xE1A0A840          @ 02111B4C
    .word    0xE0C3EA9C          @ 02111B50
    .word    0xE1A0CFAA          @ 02111B54
    .word    0xE1A0000B          @ 02111B58
    .word    0xE1A01006          @ 02111B5C
    .word    0xE1A02006          @ 02111B60
    .word    0xE08C3143          @ 02111B64
    .word    0xEBFEE30F          @ 02111B68
    .word    0xE3590009          @ 02111B6C
    .word    0xDA00000A          @ 02111B70
    .word    0xE5951000          @ 02111B74
    .word    0xE1A00104          @ 02111B78
    .word    0xE591101C          @ 02111B7C
    .word    0xE2800002          @ 02111B80
    .word    0xE88D0840          @ 02111B84
    .word    0xE0810100          @ 02111B88
    .word    0xE0811004          @ 02111B8C
    .word    0xE5D1307D          @ 02111B90
    .word    0xE1A01007          @ 02111B94
    .word    0xE1A02008          @ 02111B98
    .word    0xEBFEE30C          @ 02111B9C
    .word    0xE59F928C          @ 02111BA0
    .word    0xE58D6000          @ 02111BA4
    .word    0xE0C3CA99          @ 02111BA8
    .word    0xE1A09FAA          @ 02111BAC
    .word    0xE0893143          @ 02111BB0
    .word    0xE3A0900A          @ 02111BB4
    .word    0xE0CC3399          @ 02111BB8
    .word    0xE04A3003          @ 02111BBC
    .word    0xE3A00C01          @ 02111BC0
    .word    0xE1A03803          @ 02111BC4
    .word    0xE58D0004          @ 02111BC8
    .word    0xE1A0000B          @ 02111BCC
    .word    0xE1A01006          @ 02111BD0
    .word    0xE1A02006          @ 02111BD4
    .word    0xE1A03843          @ 02111BD8
    .word    0xEBFEE2F2          @ 02111BDC
    .word    0xE5953000          @ 02111BE0
    .word    0xE1A00104          @ 02111BE4
    .word    0xE593301C          @ 02111BE8
    .word    0xE2800003          @ 02111BEC
    .word    0xE0830100          @ 02111BF0
    .word    0xE88D0840          @ 02111BF4
    .word    0xE0833004          @ 02111BF8
    .word    0xE5D3307D          @ 02111BFC
    .word    0xE1A01007          @ 02111C00
    .word    0xE1A02008          @ 02111C04
    .word    0xEBFEE2F1          @ 02111C08
    .word    0xE5950000          @ 02111C0C
    .word    0xE590001C          @ 02111C10
    .word    0xE0801084          @ 02111C14
    .word    0xE1D106FE          @ 02111C18
    .word    0xE2800001          @ 02111C1C
    .word    0xE1C106BE          @ 02111C20
    .word    0xEA000062          @ 02111C24
    .arm
loc_02111C28:
    cmp      r1, #2                   @ 02111C28 020051e3
    bne      loc_02111D68             @ 02111C2C 4d00001a
    ldrsh    r8, [r2, #0x50]          @ 02111C30 f085d2e1
    ldrsh    sb, [r2, #0x5a]          @ 02111C34 fa95d2e1
    ldrsh    r2, [r2, #0x64]          @ 02111C38 f426d2e1
    cmp      r2, #0                   @ 02111C3C 000052e3
    ldrlt    r1, [sp, #0xc]           @ 02111C40 0c109db5
    .thumb
    lsls     r2, r0, #6               @ 02111C44 8201
    cbz      r2, #0x2111c62           @ 02111C46 62b1
    movs     r2, r1                   @ 02111C48 0a00
    b        loc_021122F2             @ 02111C4A 52e3
    .word    0xB248800F          @ 02111C4C
    .word    0xBA000004          @ 02111C50
    .word    0xE3520064          @ 02111C54
    .word    0xB248800A          @ 02111C58
    .word    0xBA000001          @ 02111C5C
    .word    0xE3520FFA          @ 02111C60
    .word    0xB2488005          @ 02111C64
    .word    0xE0801004          @ 02111C68
    .word    0xE1D117D8          @ 02111C6C
    .word    0xE1A0A104          @ 02111C70
    .word    0xE28D2038          @ 02111C74
    .word    0xE1A070C1          @ 02111C78
    .word    0xE1A03087          @ 02111C7C
    .word    0xE19220F3          @ 02111C80
    .word    0xE080010A          @ 02111C84
    .word    0xE1A01008          @ 02111C88
    .word    0xE0492082          @ 02111C8C
    .word    0xEBFEE315          @ 02111C90
    .word    0xE5951000          @ 02111C94
    .word    0xE28A0001          @ 02111C98
    .word    0xE591201C          @ 02111C9C
    .word    0xE288100A          @ 02111CA0
    .word    0xE0820100          @ 02111CA4
    .word    0xE28D2038          @ 02111CA8
    .word    0xE0822087          @ 02111CAC
    .word    0xE1D220F2          @ 02111CB0
    .word    0xE0492082          @ 02111CB4
    .word    0xEBFEE30B          @ 02111CB8
    .word    0xE5951000          @ 02111CBC
    .word    0xE28A0002          @ 02111CC0
    .word    0xE591201C          @ 02111CC4
    .word    0xE2881014          @ 02111CC8
    .word    0xE0820100          @ 02111CCC
    .word    0xE28D2038          @ 02111CD0
    .word    0xE0822087          @ 02111CD4
    .word    0xE1D220F4          @ 02111CD8
    .word    0xE0492082          @ 02111CDC
    .word    0xEBFEE301          @ 02111CE0
    .word    0xE28D0038          @ 02111CE4
    .word    0xE0800087          @ 02111CE8
    .word    0xE1D000F6          @ 02111CEC
    .word    0xE5957000          @ 02111CF0
    .word    0xE28A3003          @ 02111CF4
    .word    0xE0492080          @ 02111CF8
    .word    0xE597001C          @ 02111CFC
    .word    0xE288101E          @ 02111D00
    .word    0xE0800103          @ 02111D04
    .word    0xEBFEE2F7          @ 02111D08
    .word    0xE5950000          @ 02111D0C
    .word    0xE590001C          @ 02111D10
    .word    0xE0801004          @ 02111D14
    .word    0xE1D107D8          @ 02111D18
    .word    0xE2800001          @ 02111D1C
    .word    0xE5C10078          @ 02111D20
    .word    0xE5950000          @ 02111D24
    .word    0xE590101C          @ 02111D28
    .word    0xE0810004          @ 02111D2C
    .word    0xE1D007D8          @ 02111D30
    .word    0xE1A000C0          @ 02111D34
    .word    0xE3500010          @ 02111D38
    .word    0xDA00001C          @ 02111D3C
    .word    0xE0811084          @ 02111D40
    .word    0xE1D106FE          @ 02111D44
    .word    0xE2800001          @ 02111D48
    .word    0xE1C106BE          @ 02111D4C
    .word    0xE5950000          @ 02111D50
    .word    0xE590001C          @ 02111D54
    .word    0xE0801004          @ 02111D58
    .word    0xE3A0001E          @ 02111D5C
    .word    0xE5C10078          @ 02111D60
    .word    0xEA000012          @ 02111D64
    .arm
loc_02111D68:
    cmp      r1, #3                   @ 02111D68 030051e3
    bne      loc_02111DB4             @ 02111D6C 1000001a
    add      r1, r0, r4               @ 02111D70 041080e0
    ldrsb    r0, [r1, #0x78]          @ 02111D74 d807d1e1
    sub      r0, r0, #1               @ 02111D78 010040e2
    strb     r0, [r1, #0x78]          @ 02111D7C 7800c1e5
    ldr      r0, [r5]                 @ 02111D80 000095e5
    ldr      r2, [r0, #0x1c]          @ 02111D84 1c2090e5
    add      r0, r2, r4               @ 02111D88 040082e0
    ldrsb    r0, [r0, #0x78]          @ 02111D8C d807d0e1
    cmp      r0, #0                   @ 02111D90 000050e3
    bne      loc_02111DB4             @ 02111D94 0600001a
    lsl      r0, r4, #2               @ 02111D98 0401a0e1
    add      r1, r0, #3               @ 02111D9C 031080e2
    bl       sub_020CA888             @ 02111DA0 b8e2feeb
    ldr      r0, [r5]                 @ 02111DA4 000095e5
    ldr      r0, [r0, #0x1c]          @ 02111DA8 1c0090e5
    add      r0, r0, r4, lsl #1       @ 02111DAC 840080e0
    strh     r6, [r0, #0x6e]          @ 02111DB0 be66c0e1
loc_02111DB4:
    add      r0, r4, #1               @ 02111DB4 010084e2
    lsl      r0, r0, #0x10            @ 02111DB8 0008a0e1
    asr      r4, r0, #0x10            @ 02111DBC 4048a0e1
    cmp      r4, #5                   @ 02111DC0 050054e3
    blt      sub_021119F8             @ 02111DC4 0bffffba
    ldr      r0, [pc, #0x54]          @ 02111DC8 54009fe5
    mov      r4, #0                   @ 02111DCC 0040a0e3
    ldr      r0, [r0]                 @ 02111DD0 000090e5
    mov      r3, r4                   @ 02111DD4 0430a0e1
    ldr      r2, [r0, #0x1c]          @ 02111DD8 1c2090e5

@ ======================================================================
@ sub_02111DDC  [arm]  addr=0x02111DDC size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02111DDC, sub_02079118
@   - Called from 1 known site(s)
@ ======================================================================
sub_02111DDC:
    .arm
    add      r1, r2, r3, lsl #1       @ 02111DDC 831082e0
    ldrsh    r1, [r1, #0x6e]          @ 02111DE0 fe16d1e1
    cmp      r1, #0                   @ 02111DE4 000051e3
    addne    r1, r4, #1               @ 02111DE8 01108412
    lslne    r1, r1, #0x10            @ 02111DEC 0118a011
    asrne    r4, r1, #0x10            @ 02111DF0 4148a011
    add      r1, r3, #1               @ 02111DF4 011083e2
    lsl      r1, r1, #0x10            @ 02111DF8 0118a0e1
    asr      r3, r1, #0x10            @ 02111DFC 4138a0e1
    cmp      r3, #5                   @ 02111E00 050053e3
    blt      sub_02111DDC             @ 02111E04 f4ffffba
    cmp      r4, #0                   @ 02111E08 000054e3
    addne    sp, sp, #0x64            @ 02111E0C 64d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02111E10 f08fbd18
    bl       sub_02079118             @ 02111E14 bf9cfdeb
    add      sp, sp, #0x64            @ 02111E18 64d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02111E1C f08fbde8
    .word    0x02145E80          @ 02111E20
    .word    0x0223BB98          @ 02111E24
    .word    0x00000695          @ 02111E28
    .word    0x10624DD3          @ 02111E2C
    .word    0x51EB851F          @ 02111E30
    .word    0x66666667          @ 02111E34

@ ======================================================================
@ sub_02111E38  [arm]  addr=0x02111E38 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create
@   - Called from 1 known site(s)
@ ======================================================================
sub_02111E38:
    .arm
    push     {r3, r4, r5, lr}         @ 02111E38 38402de9
    ldr      r4, [pc, #0x40]          @ 02111E3C 40409fe5
    ldr      r0, [r4]                 @ 02111E40 000094e5
    cmp      r0, #0                   @ 02111E44 000050e3
    popne    {r3, r4, r5, pc}         @ 02111E48 3880bd18
    ldr      r5, [pc, #0x34]          @ 02111E4C 34509fe5
    ldr      r0, [pc, #0x34]          @ 02111E50 34009fe5 | func pointer
    mov      r1, r5                   @ 02111E54 0510a0e1
    bl       task_create              @ 02111E58 739cfdeb
    ldr      r2, [pc, #0x2c]          @ 02111E5C 2c209fe5 | ptr 0x02112080
    ldr      r1, [pc, #0x2c]          @ 02111E60 2c109fe5
    str      r2, [r0, #0x10]          @ 02111E64 102080e5
    str      r1, [r0, #0x20]          @ 02111E68 201080e5
    rsb      r1, r5, #0x204           @ 02111E6C 811f65e2
    str      r1, [r0, #0x24]          @ 02111E70 241080e5
    mov      r1, #1                   @ 02111E74 0110a0e3
    str      r1, [r0, #0x1c]          @ 02111E78 1c1080e5
    str      r0, [r4]                 @ 02111E7C 000084e5
    pop      {r3, r4, r5, pc}         @ 02111E80 3880bde8
    .word    0x0223BB9C          @ 02111E84
    .word    0x00000205          @ 02111E88
    .word    0x02111E98          @ 02111E8C | func pointer -> sub_02111E98
    .word    0x02112080          @ 02111E90
    .word    0x0000270F          @ 02111E94

@ ======================================================================
@ sub_02111E98  [arm]  addr=0x02111E98 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_021124A4, sub_02111F00
@   - Called from 0 known site(s)
@ ======================================================================
sub_02111E98:
    .arm
    push     {r4, r5, lr}             @ 02111E98 30402de9
    sub      sp, sp, #0x1c            @ 02111E9C 1cd04de2
    bl       task_get_current         @ 02111EA0 a69cfdeb
    mov      r4, r0                   @ 02111EA4 0040a0e1
    bl       sub_021124A4             @ 02111EA8 7d0100eb
    ldr      r1, [r4, #0x24]          @ 02111EAC 241094e5
    mvn      r0, #0                   @ 02111EB0 0000e0e3
    cmp      r1, r0                   @ 02111EB4 000051e1
    strne    r1, [r4, #0x20]          @ 02111EB8 20108415
    strne    r0, [r4, #0x24]          @ 02111EBC 24008415
    ldr      r1, [r4, #0x20]          @ 02111EC0 201094e5
    cmp      r1, #0x320               @ 02111EC4 320e51e3
    bgt      loc_02111F10             @ 02111EC8 100000ca
    addge    sp, sp, #0x1c            @ 02111ECC 1cd08da2
    popge    {r4, r5, pc}             @ 02111ED0 3080bda8
    ldr      r0, [pc, #0x19c]         @ 02111ED4 9c019fe5
    cmp      r1, r0                   @ 02111ED8 000051e1
    addgt    sp, sp, #0x1c            @ 02111EDC 1cd08dc2
    popgt    {r4, r5, pc}             @ 02111EE0 3080bdc8
    cmp      r1, #0x190               @ 02111EE4 190e51e3
    blt      sub_02111F00             @ 02111EE8 040000ba
    beq      loc_02111F6C             @ 02111EEC 1e00000a
    cmp      r1, r0                   @ 02111EF0 000051e1
    beq      loc_0211203C             @ 02111EF4 5000000a
    add      sp, sp, #0x1c            @ 02111EF8 1cd08de2
    pop      {r4, r5, pc}             @ 02111EFC 3080bde8

@ ======================================================================
@ sub_02111F00  [arm]  addr=0x02111F00 size=0x194  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AF010, sub_02114674, sub_02112094, sub_021145E8, sub_020AC8E4, sub_02113D00, filesys_0209CBFC, sub_020AECC4 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02111F00:
    .arm
    cmp      r1, #0xc8                @ 02111F00 c80051e3
    beq      loc_02111F48             @ 02111F04 0f00000a
    add      sp, sp, #0x1c            @ 02111F08 1cd08de2
    pop      {r4, r5, pc}             @ 02111F0C 3080bde8
loc_02111F10:
    ldr      r0, [pc, #0x164]         @ 02111F10 64019fe5
    cmp      r1, r0                   @ 02111F14 000051e1
    bgt      loc_02111F34             @ 02111F18 050000ca
    addge    sp, sp, #0x1c            @ 02111F1C 1cd08da2
    popge    {r4, r5, pc}             @ 02111F20 3080bda8
    cmp      r1, #0x3e8               @ 02111F24 fa0f51e3
    beq      loc_0211204C             @ 02111F28 4700000a
    add      sp, sp, #0x1c            @ 02111F2C 1cd08de2
    pop      {r4, r5, pc}             @ 02111F30 3080bde8
loc_02111F34:
    add      r0, r0, #1               @ 02111F34 010080e2
    cmp      r1, r0                   @ 02111F38 000051e1
    beq      loc_02112068             @ 02111F3C 4900000a
    add      sp, sp, #0x1c            @ 02111F40 1cd08de2
    pop      {r4, r5, pc}             @ 02111F44 3080bde8
loc_02111F48:
    bl       sub_020AF010             @ 02111F48 3074feeb
    cmp      r0, #0                   @ 02111F4C 000050e3
    ldrne    r0, [r4, #0x1c]          @ 02111F50 1c009415
    orrne    r0, r0, #0x10            @ 02111F54 10008013
    strne    r0, [r4, #0x1c]          @ 02111F58 1c008415
    mvn      r0, #0                   @ 02111F5C 0000e0e3
    bl       sub_02114674             @ 02111F60 c30900eb
    add      sp, sp, #0x1c            @ 02111F64 1cd08de2
    pop      {r4, r5, pc}             @ 02111F68 3080bde8
loc_02111F6C:
    add      r5, sp, #8               @ 02111F6C 08508de2
    add      r0, sp, #0x18            @ 02111F70 18008de2
    add      r1, sp, #0x14            @ 02111F74 14108de2
    add      r2, sp, #0xc             @ 02111F78 0c208de2
    add      r3, sp, #4               @ 02111F7C 04308de2
    str      r5, [sp]                 @ 02111F80 00508de5
    bl       sub_02112094             @ 02111F84 420000eb
    cmp      r0, #0                   @ 02111F88 000050e3
    beq      loc_02112028             @ 02111F8C 2500000a
    bl       sub_021145E8             @ 02111F90 940900eb
    ldr      r1, [sp, #0x18]          @ 02111F94 18109de5
    cmp      r1, r0                   @ 02111F98 000051e1
    bne      loc_02111FE0             @ 02111F9C 0f00001a
    ldr      r0, [sp, #0x14]          @ 02111FA0 14009de5
    bl       sub_020AC8E4             @ 02111FA4 4e6afeeb
    mov      r5, r0                   @ 02111FA8 0050a0e1
    ldr      r0, [sp, #0xc]           @ 02111FAC 0c009de5
    ldr      r1, [sp, #0x10]          @ 02111FB0 10109de5
    bl       #0x223ed2c               @ 02111FB4 5cb304eb
    ldrsh    r0, [sp, #4]             @ 02111FB8 f400dde1
    bl       #0x223ed74               @ 02111FBC 6cb304eb
    bl       sub_02113D00             @ 02111FC0 4e0700eb
    cmp      r0, #0                   @ 02111FC4 000050e3
    beq      loc_02111FE0             @ 02111FC8 0400000a
    ldr      r0, [r5, #0xc]           @ 02111FCC 0c0095e5
    mov      r1, #0                   @ 02111FD0 0010a0e3
    ldrsh    r0, [r0, #0x14]          @ 02111FD4 f401d0e1
    mov      r2, #0x30000000          @ 02111FD8 0322a0e3
    bl       filesys_0209CBFC         @ 02111FDC 062bfeeb
loc_02111FE0:
    ldr      r3, [sp, #0xc]           @ 02111FE0 0c309de5
    ldr      ip, [sp, #0x10]          @ 02111FE4 10c09de5
    str      ip, [sp]                 @ 02111FE8 00c08de5
    ldr      r1, [sp, #0x14]          @ 02111FEC 14109de5
    ldr      r0, [sp, #8]             @ 02111FF0 08009de5
    lsl      r1, r1, #0x10            @ 02111FF4 0118a0e1
    lsl      r2, r0, #0x18            @ 02111FF8 002ca0e1
    ldr      r0, [sp, #0x18]          @ 02111FFC 18009de5
    asr      r1, r1, #0x10            @ 02112000 4118a0e1
    asr      r2, r2, #0x18            @ 02112004 422ca0e1
    bl       sub_020AECC4             @ 02112008 2d73feeb
    ldr      r0, [sp, #8]             @ 0211200C 08009de5
    str      r0, [sp]                 @ 02112010 00008de5
    ldr      r0, [sp, #0x18]          @ 02112014 18009de5
    ldr      r1, [sp, #0xc]           @ 02112018 0c109de5
    ldr      r2, [sp, #0x10]          @ 0211201C 10209de5
    ldr      r3, [sp, #0x14]          @ 02112020 14309de5
    bl       sub_021125D8             @ 02112024 6b0100eb
loc_02112028:
    ldr      r0, [r4, #0x20]          @ 02112028 200094e5
    add      sp, sp, #0x1c            @ 0211202C 1cd08de2
    add      r0, r0, #1               @ 02112030 010080e2
    str      r0, [r4, #0x24]          @ 02112034 240084e5
    pop      {r4, r5, pc}             @ 02112038 3080bde8
loc_0211203C:
    mov      r0, r4                   @ 0211203C 0400a0e1
    bl       sub_021129E8             @ 02112040 680200eb
    add      sp, sp, #0x1c            @ 02112044 1cd08de2
    pop      {r4, r5, pc}             @ 02112048 3080bde8
loc_0211204C:
    mov      r0, #0xbe                @ 0211204C be00a0e3
    bl       event_flag_test          @ 02112050 216cfeeb
    cmp      r0, #0                   @ 02112054 000050e3
    moveq    r0, #0xc8                @ 02112058 c800a003
    add      sp, sp, #0x1c            @ 0211205C 1cd08de2
    streq    r0, [r4, #0x24]          @ 02112060 24008405
    pop      {r4, r5, pc}             @ 02112064 3080bde8
loc_02112068:
    mov      r0, r4                   @ 02112068 0400a0e1
    bl       sub_02079118             @ 0211206C 299cfdeb
    add      sp, sp, #0x1c            @ 02112070 1cd08de2
    pop      {r4, r5, pc}             @ 02112074 3080bde8
    .word    0x00000191          @ 02112078
    .word    0x0000270F          @ 0211207C
    .word    0xE59F0008          @ 02112080
    .word    0xE3A01000          @ 02112084
    .word    0xE5801000          @ 02112088
    .word    0xE12FFF1E          @ 0211208C
    .word    0x0223BB9C          @ 02112090

@ ======================================================================
@ sub_02112094  [arm]  addr=0x02112094 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE81C, sub_02112114
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112094:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02112094 f04f2de9
    sub      sp, sp, #0xc             @ 02112098 0cd04de2
    mov      r8, #0                   @ 0211209C 0080a0e3
    mov      r5, r0                   @ 021120A0 0050a0e1
    sub      r6, r8, #1               @ 021120A4 016048e2
    ldr      r0, [sp, #0x30]          @ 021120A8 30009de5
    mov      fp, r1                   @ 021120AC 01b0a0e1
    str      r6, [r5]                 @ 021120B0 006085e5
    str      r0, [sp, #0x30]          @ 021120B4 30008de5
    mov      r4, r2                   @ 021120B8 0240a0e1
    str      r6, [fp]                 @ 021120BC 00608be5
    str      r8, [r4]                 @ 021120C0 008084e5
    str      r8, [r4, #4]             @ 021120C4 048084e5
    mov      r0, r3                   @ 021120C8 0300a0e1
    strh     r6, [r0]                 @ 021120CC b060c0e1
    ldr      r0, [sp, #0x30]          @ 021120D0 30009de5
    str      r3, [sp]                 @ 021120D4 00308de5
    str      r6, [r0]                 @ 021120D8 006080e5
    bl       sub_020AE81C             @ 021120DC ce71feeb
    movs     r6, r0                   @ 021120E0 0060b0e1
    beq      loc_021121AC             @ 021120E4 3000000a
    mov      sl, r8                   @ 021120E8 08a0a0e1
    mov      r7, r8                   @ 021120EC 0870a0e1
    cmp      r6, #0                   @ 021120F0 000056e3
    ble      sub_02112114             @ 021120F4 060000da

@ ======================================================================
@ sub_021120F8  [arm]  addr=0x021120F8 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE97C, sub_021120F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_021120F8:
    .arm
    mov      r0, sl                   @ 021120F8 0a00a0e1
loc_021120FC:
    bl       sub_020AE97C             @ 021120FC 1e72feeb
    cmp      r0, #0                   @ 02112100 000050e3
    add      r7, r7, #1               @ 02112104 017087e2
    addne    sl, sl, #1               @ 02112108 01a08a12
    cmp      r7, r6                   @ 0211210C 060057e1
    blt      sub_021120F8             @ 02112110 f8ffffba

@ ======================================================================
@ sub_02112114  [arm]  addr=0x02112114 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0211212C, sub_020791F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112114:
    .arm
    cmp      sl, #0                   @ 02112114 00005ae3
    ble      sub_0211212C             @ 02112118 030000da
    lsl      r0, sl, #0x10            @ 0211211C 0a08a0e1
    lsr      r0, r0, #0x10            @ 02112120 2008a0e1
    bl       sub_020791F4             @ 02112124 329cfdeb
    mov      sb, r0                   @ 02112128 0090a0e1

@ ======================================================================
@ sub_0211212C  [arm]  addr=0x0211212C size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_021122A0, sub_021121B8, sub_021123F8, sub_02112254
@   - Called from 1 known site(s)
@ ======================================================================
sub_0211212C:
    .arm
    mvn      r0, #0                   @ 0211212C 0000e0e3
    str      r0, [sp, #8]             @ 02112130 08008de5
    cmp      sb, r0                   @ 02112134 000059e1
    beq      loc_021121AC             @ 02112138 1b00000a
    mov      r0, sb                   @ 0211213C 0900a0e1
    bl       sub_021122A0             @ 02112140 560000eb
    mov      r7, r0                   @ 02112144 0070a0e1
    bl       sub_021121B8             @ 02112148 1a0000eb
    str      r0, [sp, #4]             @ 0211214C 04008de5
    mov      r0, sb                   @ 02112150 0900a0e1
    bl       sub_021123F8             @ 02112154 a70000eb
    mov      r6, r0                   @ 02112158 0060a0e1
    mov      sl, r1                   @ 0211215C 01a0a0e1
    mov      r0, sb                   @ 02112160 0900a0e1
    mov      r1, r7                   @ 02112164 0710a0e1
    bl       sub_02112254             @ 02112168 390000eb
    lsl      r0, r0, #0x10            @ 0211216C 0008a0e1
    cmp      sl, #0                   @ 02112170 00005ae3
    asr      r1, r0, #0x10            @ 02112174 4018a0e1
    cmpeq    r6, #0                   @ 02112178 00005603
    ldrne    r0, [sp, #8]             @ 0211217C 08009d15
    cmpne    r7, r0                   @ 02112180 00005711
    beq      loc_021121AC             @ 02112184 0800000a
    ldr      r0, [sp]                 @ 02112188 00009de5
    str      sb, [r5]                 @ 0211218C 009085e5
    strh     r1, [r0]                 @ 02112190 b010c0e1
    str      r7, [fp]                 @ 02112194 00708be5
    stm      r4, {r6, sl}             @ 02112198 400484e8
    ldr      r1, [sp, #4]             @ 0211219C 04109de5
    ldr      r0, [sp, #0x30]          @ 021121A0 30009de5
    mov      r8, #1                   @ 021121A4 0180a0e3
    str      r1, [r0]                 @ 021121A8 001080e5
loc_021121AC:
    mov      r0, r8                   @ 021121AC 0800a0e1
    add      sp, sp, #0xc             @ 021121B0 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 021121B4 f08fbde8

@ ======================================================================
@ sub_021121B8  [arm]  addr=0x021121B8 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: event_flag_clear, sub_020AC8E4, sub_020791F4, event_flag_set
@   - Called from 1 known site(s)
@ ======================================================================
sub_021121B8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 021121B8 f8402de9
    mov      r6, r0                   @ 021121BC 0060a0e1
    mvn      r0, #0                   @ 021121C0 0000e0e3
    cmp      r6, r0                   @ 021121C4 000056e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 021121C8 f880bd08
    mov      r5, #0x7a                @ 021121CC 7a50a0e3
    mov      r0, r5                   @ 021121D0 0500a0e1
    bl       event_flag_clear         @ 021121D4 b06bfeeb
    mov      r4, #0x7b                @ 021121D8 7b40a0e3
    mov      r0, r4                   @ 021121DC 0400a0e1
    bl       event_flag_clear         @ 021121E0 ad6bfeeb
    mov      r7, #0x7c                @ 021121E4 7c70a0e3
    mov      r0, r7                   @ 021121E8 0700a0e1
    bl       event_flag_clear         @ 021121EC aa6bfeeb
    mov      r0, r6                   @ 021121F0 0600a0e1
    bl       sub_020AC8E4             @ 021121F4 ba69feeb
    mov      r6, r0                   @ 021121F8 0060a0e1
    mov      r0, #0x64                @ 021121FC 6400a0e3
    bl       sub_020791F4             @ 02112200 fb9bfdeb
    ldr      r1, [r6, #0xc]           @ 02112204 0c1096e5
    ldrsb    r2, [r1, #5]             @ 02112208 d520d1e1
    cmp      r0, r2                   @ 0211220C 020050e1
    bge      loc_02112224             @ 02112210 030000aa
    mov      r0, r7                   @ 02112214 0700a0e1
    bl       event_flag_set           @ 02112218 8f6bfeeb
    mov      r0, #0                   @ 0211221C 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02112220 f880bde8
loc_02112224:
    ldrsb    r1, [r1, #6]             @ 02112224 d610d1e1
    add      r1, r2, r1               @ 02112228 011082e0
    cmp      r0, r1                   @ 0211222C 010050e1
    bge      loc_02112244             @ 02112230 030000aa
    mov      r0, r4                   @ 02112234 0400a0e1
    bl       event_flag_set           @ 02112238 876bfeeb
    mov      r0, #1                   @ 0211223C 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02112240 f880bde8
loc_02112244:
    mov      r0, r5                   @ 02112244 0500a0e1
    bl       event_flag_set           @ 02112248 836bfeeb
    mov      r0, #2                   @ 0211224C 0200a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02112250 f880bde8

@ ======================================================================
@ sub_02112254  [arm]  addr=0x02112254 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AED78, sub_02112298
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112254:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02112254 f8402de9
    mov      r7, r0                   @ 02112258 0070a0e1
    mov      r6, r1                   @ 0211225C 0160a0e1
    bl       sub_020AED78             @ 02112260 c472feeb
    mov      r5, r0                   @ 02112264 0050a0e1
    cmp      r5, #0                   @ 02112268 000055e3
    mov      r4, #0                   @ 0211226C 0040a0e3
    ble      sub_02112298             @ 02112270 080000da

@ ======================================================================
@ sub_02112274  [arm]  addr=0x02112274 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AEDD8, sub_02112274
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112274:
    .arm
    mov      r0, r7                   @ 02112274 0700a0e1
    mov      r1, r4                   @ 02112278 0410a0e1
    bl       sub_020AEDD8             @ 0211227C d572feeb
    cmp      r6, r0                   @ 02112280 000056e1
    addeq    r0, r4, #0xc8            @ 02112284 c8008402
    popeq    {r3, r4, r5, r6, r7, pc} @ 02112288 f880bd08
    add      r4, r4, #1               @ 0211228C 014084e2
    cmp      r4, r5                   @ 02112290 050054e1
    blt      sub_02112274             @ 02112294 f6ffffba

@ ======================================================================
@ sub_02112298  [arm]  addr=0x02112298 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112298:
    .arm
    mov      r0, #0                   @ 02112298 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0211229C f880bde8

@ ======================================================================
@ sub_021122A0  [arm]  addr=0x021122A0 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AED78, sub_020791F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_021122A0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 021122A0 f0472de9
    sub      sp, sp, #0x18            @ 021122A4 18d04de2
    mov      sb, r0                   @ 021122A8 0090a0e1
    mvn      r6, #0                   @ 021122AC 0060e0e3
    cmp      sb, r6                   @ 021122B0 060059e1
    addeq    sp, sp, #0x18            @ 021122B4 18d08d02
    moveq    r0, r6                   @ 021122B8 0600a001
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 021122BC f087bd08
    bl       sub_020AED78             @ 021122C0 ac72feeb
    mov      r5, r0                   @ 021122C4 0050a0e1
    mov      r0, #0x64                @ 021122C8 6400a0e3
    bl       sub_020791F4             @ 021122CC c89bfdeb
    ldr      r1, [pc, #0x11c]         @ 021122D0 1c119fe5 | ptr 0x0215C0AC
    mov      r2, #0                   @ 021122D4 0020a0e3
    mov      r3, r2                   @ 021122D8 0230a0e1
    add      r4, r1, r5               @ 021122DC 054081e0

@ ======================================================================
@ sub_021122E0  [arm]  addr=0x021122E0 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02112300, sub_021122E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_021122E0:
    .arm
    rsb      r1, r3, r3, lsl #3       @ 021122E0 831163e0
    ldrsb    r1, [r4, r1]             @ 021122E4 d11094e1
    add      r2, r2, r1               @ 021122E8 012082e0
    cmp      r0, r2                   @ 021122EC 020050e1
    blt      sub_02112300             @ 021122F0 020000ba
    add      r3, r3, #1               @ 021122F4 013083e2
    cmp      r3, #4                   @ 021122F8 040053e3
    blt      sub_021122E0             @ 021122FC f7ffffba

@ ======================================================================
@ sub_02112300  [arm]  addr=0x02112300 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02112364
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112300:
    .arm
    cmp      r3, #0                   @ 02112300 000053e3
    beq      loc_0211231C             @ 02112304 0400000a
    cmp      r3, #1                   @ 02112308 010053e3
    beq      loc_021123A8             @ 0211230C 2500000a
    cmp      r3, #2                   @ 02112310 020053e3
    beq      loc_021123C4             @ 02112314 2a00000a
    b        sub_021123E8             @ 02112318 320000ea
loc_0211231C:
    mov      r8, #0                   @ 0211231C 0080a0e3
    mov      r7, r8                   @ 02112320 0870a0e1
    cmp      r5, #0                   @ 02112324 000055e3
    ble      sub_02112364             @ 02112328 0d0000da
    add      sl, sp, #0               @ 0211232C 00a08de2

@ ======================================================================
@ sub_02112330  [arm]  addr=0x02112330 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AEDD8, sub_020AC8E4, sub_02112330
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112330:
    .arm
    mov      r0, sb                   @ 02112330 0900a0e1
    mov      r1, r7                   @ 02112334 0710a0e1
    bl       sub_020AEDD8             @ 02112338 a672feeb
    mov      r4, r0                   @ 0211233C 0040a0e1
    bl       sub_020AC8E4             @ 02112340 6769feeb
    ldr      r0, [r0, #0xc]           @ 02112344 0c0090e5
    add      r7, r7, #1               @ 02112348 017087e2
    ldrsh    r0, [r0]                 @ 0211234C f000d0e1
    cmp      r0, #0                   @ 02112350 000050e3
    streq    r4, [sl, r8, lsl #2]     @ 02112354 08418a07
    addeq    r8, r8, #1               @ 02112358 01808802
    cmp      r7, r5                   @ 0211235C 050057e1
    blt      sub_02112330             @ 02112360 f2ffffba

@ ======================================================================
@ sub_02112364  [arm]  addr=0x02112364 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_021123E8, sub_020791F4, sub_020AC8E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112364:
    .arm
    cmp      r8, #0                   @ 02112364 000058e3
    ble      sub_021123E8             @ 02112368 1e0000da
    lsl      r0, r8, #0x10            @ 0211236C 0808a0e1
    lsr      r0, r0, #0x10            @ 02112370 2008a0e1
    bl       sub_020791F4             @ 02112374 9e9bfdeb
loc_02112378:
    add      r1, sp, #0               @ 02112378 00108de2
    ldr      r5, [r1, r0, lsl #2]     @ 0211237C 005191e7
    mov      r0, r5                   @ 02112380 0500a0e1
    bl       sub_020AC8E4             @ 02112384 5669feeb
    mov      r4, r0                   @ 02112388 0040a0e1
    mov      r0, #0x64                @ 0211238C 6400a0e3
    bl       sub_020791F4             @ 02112390 979bfdeb
    ldr      r1, [r4, #0xc]           @ 02112394 0c1094e5
    ldrsb    r1, [r1, #4]             @ 02112398 d410d1e1
    cmp      r0, r1                   @ 0211239C 010050e1
    movlt    r6, r5                   @ 021123A0 0560a0b1
    b        sub_021123E8             @ 021123A4 0f0000ea
loc_021123A8:
    mov      r4, #0x64                @ 021123A8 6440a0e3
    mov      r0, r4                   @ 021123AC 0400a0e1
    bl       sub_020791F4             @ 021123B0 8f9bfdeb
    cmp      r0, #0x46                @ 021123B4 460050e3
    addlt    r6, r4, #0xb5            @ 021123B8 b56084b2
    addge    r6, r4, #0xb6            @ 021123BC b66084a2
    b        sub_021123E8             @ 021123C0 080000ea
loc_021123C4:
    mov      r4, #0x64                @ 021123C4 6440a0e3
    mov      r0, r4                   @ 021123C8 0400a0e1
    bl       sub_020791F4             @ 021123CC 889bfdeb
    cmp      r0, #0x3c                @ 021123D0 3c0050e3
    addlt    r6, r4, #0xb7            @ 021123D4 b76084b2
    blt      sub_021123E8             @ 021123D8 020000ba
    mov      r6, #0x11c               @ 021123DC 476fa0e3
    cmp      r0, #0x5a                @ 021123E0 5a0050e3
    addge    r6, r4, #0xb9            @ 021123E4 b96084a2

@ ======================================================================
@ sub_021123E8  [arm]  addr=0x021123E8 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_021123E8:
    .arm
    mov      r0, r6                   @ 021123E8 0600a0e1
    add      sp, sp, #0x18            @ 021123EC 18d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 021123F0 f087bde8
    .word    0x0215C0AC          @ 021123F4

@ ======================================================================
@ sub_021123F8  [arm]  addr=0x021123F8 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE97C, sub_02112474
@   - Called from 1 known site(s)
@ ======================================================================
sub_021123F8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 021123F8 f0412de9
    sub      sp, sp, #0x40            @ 021123FC 40d04de2
    mov      r7, r0                   @ 02112400 0070a0e1
    cmn      r7, #1                   @ 02112404 010077e3
    moveq    r0, #0                   @ 02112408 0000a003
    addeq    sp, sp, #0x40            @ 0211240C 40d08d02
    moveq    r1, r0                   @ 02112410 0010a001
    popeq    {r4, r5, r6, r7, r8, pc} @ 02112414 f081bd08
    bl       sub_020AE97C             @ 02112418 5771feeb
    mov      r5, r0                   @ 0211241C 0050a0e1
    mov      r6, #0                   @ 02112420 0060a0e3
    mov      r4, r6                   @ 02112424 0640a0e1
    cmp      r5, #0                   @ 02112428 000055e3
    ble      sub_02112474             @ 0211242C 100000da
loc_02112430:
    add      r8, sp, #0               @ 02112430 00808de2

@ ======================================================================
@ sub_02112434  [arm]  addr=0x02112434 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE948, digimon_find_by_uid, sub_02112434
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112434:
    .arm
    mov      r0, r7                   @ 02112434 0700a0e1
    mov      r1, r4                   @ 02112438 0410a0e1
    bl       sub_020AE948             @ 0211243C 4171feeb
    bl       digimon_find_by_uid      @ 02112440 996efeeb
    ldr      r1, [r0, #0x24]          @ 02112444 241090e5
    tst      r1, #0x15                @ 02112448 150011e3
    bne      loc_02112468             @ 0211244C 0500001a
    add      r1, r6, #1               @ 02112450 011086e2
    add      r6, r8, r6, lsl #3       @ 02112454 866188e0
    ldm      r0, {r2, r3}             @ 02112458 0c0090e8
    lsl      r1, r1, #0x10            @ 0211245C 0118a0e1
    stm      r6, {r2, r3}             @ 02112460 0c0086e8
    lsr      r6, r1, #0x10            @ 02112464 2168a0e1
loc_02112468:
    add      r4, r4, #1               @ 02112468 014084e2
    cmp      r4, r5                   @ 0211246C 050054e1
    blt      sub_02112434             @ 02112470 efffffba

@ ======================================================================
@ sub_02112474  [arm]  addr=0x02112474 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020791F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112474:
    .arm
    cmp      r6, #0                   @ 02112474 000056e3
    moveq    r0, #0                   @ 02112478 0000a003
    addeq    sp, sp, #0x40            @ 0211247C 40d08d02
    moveq    r1, r0                   @ 02112480 0010a001
    popeq    {r4, r5, r6, r7, r8, pc} @ 02112484 f081bd08
    mov      r0, r6                   @ 02112488 0600a0e1
loc_0211248C:
    bl       sub_020791F4             @ 0211248C 589bfdeb
    add      r1, sp, #0               @ 02112490 00108de2
    add      r1, r1, r0, lsl #3       @ 02112494 801181e0
    ldm      r1, {r0, r1}             @ 02112498 030091e8
    add      sp, sp, #0x40            @ 0211249C 40d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 021124A0 f081bde8

@ ======================================================================
@ sub_021124A4  [arm]  addr=0x021124A4 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE81C, sub_02112530, sub_021129E8, event_flag_test
@   - Called from 1 known site(s)
@ ======================================================================
sub_021124A4:
    .arm
    push     {r4, lr}                 @ 021124A4 10402de9
    mov      r4, r0                   @ 021124A8 0040a0e1
    ldr      r0, [r4, #0x1c]          @ 021124AC 1c0094e5
    tst      r0, #2                   @ 021124B0 020010e3
    ldrne    r1, [pc, #0xb4]          @ 021124B4 b4109f15
    bicne    r0, r0, #2               @ 021124B8 0200c013
    strne    r1, [r4, #0x24]          @ 021124BC 24108415
    strne    r0, [r4, #0x1c]          @ 021124C0 1c008415
    popne    {r4, pc}                 @ 021124C4 1080bd18
    tst      r0, #4                   @ 021124C8 040010e3
    beq      loc_021124E8             @ 021124CC 0500000a
    orr      r0, r0, #1               @ 021124D0 010080e3
    ldr      r1, [pc, #0x98]          @ 021124D4 98109fe5
    bic      r0, r0, #4               @ 021124D8 0400c0e3
    str      r1, [r4, #0x24]          @ 021124DC 241084e5
    str      r0, [r4, #0x1c]          @ 021124E0 1c0084e5
    pop      {r4, pc}                 @ 021124E4 1080bde8
loc_021124E8:
    tst      r0, #8                   @ 021124E8 080010e3
    beq      loc_02112540             @ 021124EC 1300000a
    tst      r0, #1                   @ 021124F0 010010e3
    beq      sub_02112530             @ 021124F4 0d00000a
    bl       sub_020AE81C             @ 021124F8 c770feeb
    cmp      r0, #0                   @ 021124FC 000050e3
    ble      sub_02112530             @ 02112500 0a0000da
    mov      r0, r4                   @ 02112504 0400a0e1
    bl       sub_021129E8             @ 02112508 360100eb
    mov      r0, #0xbe                @ 0211250C be00a0e3
    bl       event_flag_test          @ 02112510 f16afeeb
    cmp      r0, #0                   @ 02112514 000050e3
    movne    r0, #0x3e8               @ 02112518 fa0fa013
    moveq    r0, #0xc8                @ 0211251C c800a003
    str      r0, [r4, #0x24]          @ 02112520 240084e5
    ldr      r0, [r4, #0x1c]          @ 02112524 1c0094e5
    bic      r0, r0, #1               @ 02112528 0100c0e3
    str      r0, [r4, #0x1c]          @ 0211252C 1c0084e5

@ ======================================================================
@ sub_02112530  [arm]  addr=0x02112530 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112530:
    .arm
    ldr      r0, [r4, #0x1c]          @ 02112530 1c0094e5
    bic      r0, r0, #8               @ 02112534 0800c0e3
    str      r0, [r4, #0x1c]          @ 02112538 1c0084e5
    pop      {r4, pc}                 @ 0211253C 1080bde8
loc_02112540:
    tst      r0, #0x10                @ 02112540 100010e3
    bicne    r0, r0, #0x10            @ 02112544 1000c013
    movne    r1, #0x190               @ 02112548 191ea013
    strne    r1, [r4, #0x24]          @ 0211254C 24108415
    strne    r0, [r4, #0x1c]          @ 02112550 1c008415
    popne    {r4, pc}                 @ 02112554 1080bd18
    tst      r0, #0x20                @ 02112558 200010e3
    bicne    r0, r0, #0x20            @ 0211255C 2000c013
    movne    r1, #0x3e8               @ 02112560 fa1fa013
    strne    r1, [r4, #0x24]          @ 02112564 24108415
    strne    r0, [r4, #0x1c]          @ 02112568 1c008415
    pop      {r4, pc}                 @ 0211256C 1080bde8
    .word    0x00002710          @ 02112570
    .word    0x0000270F          @ 02112574

@ ======================================================================
@ sub_02112578  [arm]  addr=0x02112578 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112578:
    .arm
    ldr      r0, [pc, #0x14]          @ 02112578 14009fe5
    ldr      r1, [r0]                 @ 0211257C 001090e5
    cmp      r1, #0                   @ 02112580 000051e3
    ldrne    r0, [r1, #0x1c]          @ 02112584 1c009115
    orrne    r0, r0, #2               @ 02112588 02008013
    strne    r0, [r1, #0x1c]          @ 0211258C 1c008115
    bx       lr                       @ 02112590 1eff2fe1
    .word    0x0223BB9C          @ 02112594

@ ======================================================================
@ sub_02112598  [arm]  addr=0x02112598 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02112598:
    .arm
    ldr      r0, [pc, #0x14]          @ 02112598 14009fe5
    ldr      r1, [r0]                 @ 0211259C 001090e5
    cmp      r1, #0                   @ 021125A0 000051e3
    ldrne    r0, [r1, #0x1c]          @ 021125A4 1c009115
    orrne    r0, r0, #4               @ 021125A8 04008013
    .thumb
    movs     r4, r3                   @ 021125AC 1c00
    asrs     r1, r0, #0x16            @ 021125AE 8115
    vrhadd.u16 d14, d14, d31            @ 021125B0 1eff2fe1
    cbnz     r4, #0x211261e           @ 021125B4 9cbb
    lsls     r3, r4, #8               @ 021125B6 2302

@ ======================================================================
@ thunk_021125B8  [thumb]  addr=0x021125B8 size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_021125B8:
    .thumb
    movs     r4, r2                   @ 021125B8 1400
    b        loc_021120FC             @ 021125BA 9fe5
    .word    0xE5901000          @ 021125BC
    .word    0xE3510000          @ 021125C0
    .word    0x1591001C          @ 021125C4
    .word    0x13800008          @ 021125C8
    .word    0x1581001C          @ 021125CC
    .word    0xE12FFF1E          @ 021125D0
    .word    0x0223BB9C          @ 021125D4

@ ======================================================================
@ sub_021125D8  [arm]  addr=0x021125D8 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE8B8, sub_020AC8E4, digimon_find_by_uid, species_get_info
@   - Called from 1 known site(s)
@ ======================================================================
sub_021125D8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 021125D8 f8412de9
    sub      sp, sp, #4               @ 021125DC 04d04de2
    mov      r5, r3                   @ 021125E0 0350a0e1
    mov      r7, r1                   @ 021125E4 0170a0e1
    mov      r6, r2                   @ 021125E8 0260a0e1
    mvn      r8, #0                   @ 021125EC 0080e0e3
    mov      r4, #0                   @ 021125F0 0040a0e3
    bl       sub_020AE8B8             @ 021125F4 af70feeb
    mov      r0, r5                   @ 021125F8 0500a0e1
    bl       sub_020AC8E4             @ 021125FC b868feeb
    mov      r5, r0                   @ 02112600 0050a0e1
    mov      r0, r7                   @ 02112604 0700a0e1
    mov      r1, r6                   @ 02112608 0610a0e1
    bl       digimon_find_by_uid      @ 0211260C 266efeeb
    mov      r6, r0                   @ 02112610 0060a0e1
    ldrsh    r0, [r6, #0xc]           @ 02112614 fc00d6e1
    bl       species_get_info         @ 02112618 6e68feeb
    ldr      r1, [sp, #0x20]          @ 0211261C 20109de5
    cmp      r1, #2                   @ 02112620 020051e3
    ldreq    r1, [r5, #0xc]           @ 02112624 0c109505
    ldrsheq  r7, [r1, #0xc]           @ 02112628 fc70d101
    beq      loc_02112640             @ 0211262C 0300000a
    cmp      r1, #1                   @ 02112630 010051e3
    ldreq    r1, [r5, #0xc]           @ 02112634 0c109505
    ldrsheq  r7, [r1, #0xa]           @ 02112638 fa70d101
    movne    r7, r4                   @ 0211263C 0470a011
loc_02112640:
    ldr      r2, [r5, #0xc]           @ 02112640 0c2095e5
    ldrsb    r1, [r2, #8]             @ 02112644 d810d2e1
    ldrsh    r5, [r2, #0xe]           @ 02112648 fe50d2e1
    cmp      r1, #0x10                @ 0211264C 100051e3
    addls    pc, pc, r1, lsl #2       @ 02112650 01f18f90
    b        loc_021129C8             @ 02112654 db0000ea

