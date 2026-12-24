@ FILE 000_unknown_0223BC00.s  addr=0x0223BC00-0x02243A6C  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_0223BC00  [arm]  addr=0x0223BC00 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223C0D0
@   - Called from 3 known site(s)
@ ======================================================================
sub_0223BC00:
    .arm
    push     {r3, r4, r5, lr}         @ 0223BC00 38402de9
    ldr      r4, [pc, #0x3c]          @ 0223BC04 3c409fe5
    mov      r5, r0                   @ 0223BC08 0050a0e1
    ldr      r0, [r4]                 @ 0223BC0C 000094e5
    add      r0, r0, #0x800           @ 0223BC10 020b80e2
    ldrsh    r0, [r0, #0x48]          @ 0223BC14 f804d0e1
    cmp      r0, r5                   @ 0223BC18 050050e1
    popeq    {r3, r4, r5, pc}         @ 0223BC1C 3880bd08
    bl       sub_0223C0D0             @ 0223BC20 2a0100eb
    ldr      r0, [r4]                 @ 0223BC24 000094e5
    add      r0, r0, #0x800           @ 0223BC28 020b80e2
    strh     r5, [r0, #0x48]          @ 0223BC2C b854c0e1
    ldr      r0, [r4]                 @ 0223BC30 000094e5
    add      r0, r0, #0x800           @ 0223BC34 020b80e2
    ldrsh    r1, [r0, #0x4a]          @ 0223BC38 fa14d0e1
    add      r1, r1, #1               @ 0223BC3C 011081e2
    strh     r1, [r0, #0x4a]          @ 0223BC40 ba14c0e1
    pop      {r3, r4, r5, pc}         @ 0223BC44 3880bde8
    .word    0x0225F900          @ 0223BC48

@ ======================================================================
@ battle_draw_hp_text_a  [arm]  addr=0x0223BC4C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
battle_draw_hp_text_a:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0223BC4C f8432de9
    ldr      r4, [pc, #0x1ac]         @ 0223BC50 ac419fe5
    ldr      r0, [r4]                 @ 0223BC54 000094e5
    add      r0, r0, #0x800           @ 0223BC58 020b80e2
    ldrsh    r0, [r0, #0x48]          @ 0223BC5C f804d0e1
    cmp      r0, #0                   @ 0223BC60 000050e3
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0223BC64 f883bd18
    mov      r6, #0                   @ 0223BC68 0060a0e3
    mov      r8, r6                   @ 0223BC6C 0680a0e1

@ ======================================================================
@ sub_0223BC70  [arm]  addr=0x0223BC70 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223BC70:
    .arm
    mov      r5, #0                   @ 0223BC70 0050a0e3
    ldr      r2, [pc, #0x18c]         @ 0223BC74 8c219fe5
    mov      r7, r5                   @ 0223BC78 0570a0e1
    mov      r1, #0x114               @ 0223BC7C 451fa0e3

@ ======================================================================
@ sub_0223BC80  [arm]  addr=0x0223BC80 size=0x80  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0223BC80, sub_0223BD00
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223BC80:
    .arm
    smlabb   r3, r7, r1, r2           @ 0223BC80 872103e1
    ldrsb    r0, [r3, #0x6e]          @ 0223BC84 de06d3e1
    cmp      r6, r0                   @ 0223BC88 000056e1
    add      r0, r7, #1               @ 0223BC8C 010087e2
    lsl      r0, r0, #0x10            @ 0223BC90 0008a0e1
    asr      r7, r0, #0x10            @ 0223BC94 4078a0e1
    moveq    r5, r3                   @ 0223BC98 0350a001
    cmp      r7, #6                   @ 0223BC9C 060057e3
    blt      sub_0223BC80             @ 0223BCA0 f6ffffba
    cmp      r5, #0                   @ 0223BCA4 000055e3
    beq      loc_0223BDEC             @ 0223BCA8 4f00000a
    ldr      r0, [r4]                 @ 0223BCAC 000094e5
    add      r0, r0, r8, lsl #5       @ 0223BCB0 880280e0
    ldr      r0, [r0, #0x800]         @ 0223BCB4 000890e5
    cmn      r0, #1                   @ 0223BCB8 010070e3
    beq      loc_0223BD28             @ 0223BCBC 1900000a
    bl       sub_0209AD9C             @ 0223BCC0 357cf9eb
    ldr      r7, [r5, #0x34]          @ 0223BCC4 347095e5
    mov      sb, r0                   @ 0223BCC8 0090a0e1
    sub      r0, sb, r7               @ 0223BCCC 070049e0
    bl       sub_02023CB0             @ 0223BCD0 f69ff7eb
    mov      r1, r0                   @ 0223BCD4 0010a0e1
    ldr      r0, [pc, #0x12c]         @ 0223BCD8 2c019fe5
    bl       sub_020246D8             @ 0223BCDC 7da2f7eb
    cmp      sb, #0                   @ 0223BCE0 000059e3
    lsl      r0, sb, #0xc             @ 0223BCE4 0906a0e1
    ble      sub_0223BD00             @ 0223BCE8 040000da
    bl       sub_02023CB0             @ 0223BCEC ef9ff7eb
    mov      r1, r0                   @ 0223BCF0 0010a0e1
    mov      r0, #0x3f000000          @ 0223BCF4 3f04a0e3
    bl       sub_020248B8             @ 0223BCF8 eea2f7eb
    b        loc_0223BD0C             @ 0223BCFC 020000ea

@ ======================================================================
@ sub_0223BD00  [arm]  addr=0x0223BD00 size=0x118  category=unknown
@   - References strings: "%4d/%4d"
@   - Calls: sub_0223E8BC, sub_0223BC70
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223BD00:
    .arm
    bl       sub_02023CB0             @ 0223BD00 ea9ff7eb
    mov      r1, #0x3f000000          @ 0223BD04 3f14a0e3
    bl       sub_02024AE8             @ 0223BD08 76a3f7eb
loc_0223BD0C:
    bl       sub_02024358             @ 0223BD0C 91a1f7eb
    ldr      r1, [r4]                 @ 0223BD10 001094e5
    mov      r2, r0                   @ 0223BD14 0020a0e1
    add      r0, r1, r8, lsl #5       @ 0223BD18 880281e0
    ldr      r0, [r0, #0x800]         @ 0223BD1C 000890e5
    mov      r1, r7                   @ 0223BD20 0710a0e1
    bl       sub_0209AC94             @ 0223BD24 da7bf9eb
loc_0223BD28:
    ldr      r0, [r4]                 @ 0223BD28 000094e5
    add      r0, r0, r8, lsl #5       @ 0223BD2C 880280e0
    ldr      r0, [r0, #0x804]         @ 0223BD30 040890e5
    cmn      r0, #1                   @ 0223BD34 010070e3
    beq      loc_0223BD70             @ 0223BD38 0c00000a
    bl       sub_0209AD9C             @ 0223BD3C 167cf9eb
    ldrsh    r7, [r5, #0x3c]          @ 0223BD40 fc73d5e1
    sub      r0, r0, r7               @ 0223BD44 070040e0
    bl       sub_02023CB0             @ 0223BD48 d89ff7eb
    mov      r1, r0                   @ 0223BD4C 0010a0e1
    ldr      r0, [pc, #0xb4]          @ 0223BD50 b4009fe5
    bl       sub_020246D8             @ 0223BD54 5fa2f7eb
    mov      r1, r7                   @ 0223BD58 0710a0e1
    ldr      r0, [r4]                 @ 0223BD5C 000094e5
    mov      r2, #0x2000              @ 0223BD60 022aa0e3
    add      r0, r0, r8, lsl #5       @ 0223BD64 880280e0
    ldr      r0, [r0, #0x804]         @ 0223BD68 040890e5
    bl       sub_0209AC94             @ 0223BD6C c87bf9eb
loc_0223BD70:
    ldr      r0, [r4]                 @ 0223BD70 000094e5
    add      r0, r0, r8, lsl #5       @ 0223BD74 880280e0
    ldr      r0, [r0, #0x7f8]         @ 0223BD78 f80790e5
    cmn      r0, #1                   @ 0223BD7C 010070e3
    beq      loc_0223BD94             @ 0223BD80 0300000a
    ldr      r2, [r5, #0x34]          @ 0223BD84 342095e5
    ldr      r3, [r5, #0x38]          @ 0223BD88 383095e5
    ldr      r1, [pc, #0x7c]          @ 0223BD8C 7c109fe5 | string "%4d/%4d"
    bl       sub_0208D8E0             @ 0223BD90 d246f9eb
loc_0223BD94:
    ldr      r0, [r4]                 @ 0223BD94 000094e5
    add      r0, r0, r8, lsl #5       @ 0223BD98 880280e0
    ldr      r0, [r0, #0x7fc]         @ 0223BD9C fc0790e5
    cmn      r0, #1                   @ 0223BDA0 010070e3
    beq      loc_0223BDB8             @ 0223BDA4 0300000a
    ldrsh    r2, [r5, #0x3c]          @ 0223BDA8 fc23d5e1
    ldrsh    r3, [r5, #0x3e]          @ 0223BDAC fe33d5e1
    ldr      r1, [pc, #0x5c]          @ 0223BDB0 5c109fe5 | string "%4d/%4d"
    bl       sub_0208D8E0             @ 0223BDB4 c946f9eb
loc_0223BDB8:
    mov      r0, r5                   @ 0223BDB8 0500a0e1
    bl       sub_0223E8BC             @ 0223BDBC be0a00eb
    ldr      r2, [r4]                 @ 0223BDC0 002094e5
    mov      r1, r0                   @ 0223BDC4 0010a0e1
    add      r0, r2, #0x3ec           @ 0223BDC8 fb0f82e2
    add      r0, r0, #0x400           @ 0223BDCC 010b80e2
    add      r0, r0, r8, lsl #5       @ 0223BDD0 880280e0
    bl       sub_020CA930             @ 0223BDD4 d53afaeb
    add      r0, r8, #1               @ 0223BDD8 010088e2
    lsl      r0, r0, #0x10            @ 0223BDDC 0008a0e1
    asr      r8, r0, #0x10            @ 0223BDE0 4088a0e1
    cmp      r8, #3                   @ 0223BDE4 030058e3
    popge    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0223BDE8 f883bda8
loc_0223BDEC:
    add      r0, r6, #1               @ 0223BDEC 010086e2
    lsl      r0, r0, #0x10            @ 0223BDF0 0008a0e1
    asr      r6, r0, #0x10            @ 0223BDF4 4068a0e1
    cmp      r6, #5                   @ 0223BDF8 050056e3
    blt      sub_0223BC70             @ 0223BDFC 9bffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0223BE00 f883bde8
    .word    0x0225F900          @ 0223BE04
    .word    0x0225FB7C          @ 0223BE08
    .word    0x3C23D70A          @ 0223BE0C
    .word    0x0225F2E0          @ 0223BE10 | ptr to string "%4d/%4d"
    .word    0x0225F2E8          @ 0223BE14 | ptr to string "%4d/%4d"

@ ======================================================================
@ sub_0223BE18  [arm]  addr=0x0223BE18 size=0x1C8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223BE18:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 0223BE18 f0432de9
    sub      sp, sp, #0x5c            @ 0223BE1C 5cd04de2
    ldr      r4, [pc, #0x1b0]         @ 0223BE20 b0419fe5
    mov      r7, r0                   @ 0223BE24 0070a0e1
    ldr      r0, [r4]                 @ 0223BE28 000094e5
    ldr      r0, [r0, #0x84c]         @ 0223BE2C 4c0890e5
    cmn      r0, #1                   @ 0223BE30 010070e3
    bne      loc_0223BE88             @ 0223BE34 1300001a
    mov      r0, #0x11c               @ 0223BE38 470fa0e3
    mov      r6, #0                   @ 0223BE3C 0060a0e3
    mov      r5, #1                   @ 0223BE40 0150a0e3
    add      r8, sp, #0x38            @ 0223BE44 38808de2
    str      r0, [sp]                 @ 0223BE48 00008de5
    mov      sb, #0x70                @ 0223BE4C 7090a0e3
    mov      r0, r8                   @ 0223BE50 0800a0e1
    mov      r1, r6                   @ 0223BE54 0610a0e1
    mov      r2, r5                   @ 0223BE58 0520a0e1
    mov      r3, r6                   @ 0223BE5C 0630a0e1
    str      sb, [sp, #4]             @ 0223BE60 04908de5
    bl       sub_020CA7AC             @ 0223BE64 503afaeb
    stm      sp, {r6, r8}             @ 0223BE68 40018de8
    ldr      r0, [r4]                 @ 0223BE6C 000094e5
    ldr      r1, [pc, #0x164]         @ 0223BE70 64119fe5
    add      r0, r0, #0x4c            @ 0223BE74 4c0080e2
    mov      r2, r5                   @ 0223BE78 0520a0e1
    add      r0, r0, #0x800           @ 0223BE7C 020b80e2
    mov      r3, #0xd                 @ 0223BE80 0d30a0e3
    bl       sub_020CA7D4             @ 0223BE84 523afaeb
loc_0223BE88:
    ldr      r8, [pc, #0x148]         @ 0223BE88 48819fe5
    ldr      r0, [r8]                 @ 0223BE8C 000098e5
    add      r0, r0, #0x800           @ 0223BE90 020b80e2
    ldrsh    r0, [r0, #0xa0]          @ 0223BE94 f00ad0e1
    cmp      r0, #0                   @ 0223BE98 000050e3
    bne      loc_0223BF20             @ 0223BE9C 1f00001a
    add      r6, sp, #8               @ 0223BEA0 08608de2
    mov      r5, #0                   @ 0223BEA4 0050a0e3
    mov      r0, r6                   @ 0223BEA8 0600a0e1
    mov      r1, r5                   @ 0223BEAC 0510a0e1
    mov      r2, #0x30                @ 0223BEB0 3020a0e3
    bl       mi_cpu_fill8             @ 0223BEB4 3330f7eb
    mov      r4, #1                   @ 0223BEB8 0140a0e3
    mov      sb, #3                   @ 0223BEBC 0390a0e3
    mov      lr, #6                   @ 0223BEC0 06e0a0e3
    ldr      r0, [r8]                 @ 0223BEC4 000098e5
    mov      ip, #0x200               @ 0223BEC8 02cca0e3
    mov      r3, #0x20                @ 0223BECC 2030a0e3
    mov      r2, #7                   @ 0223BED0 0720a0e3
    mov      r1, r6                   @ 0223BED4 0610a0e1
    add      r0, r0, #0x850           @ 0223BED8 850e80e2
    str      r4, [sp, #8]             @ 0223BEDC 08408de5
    str      sb, [sp, #0xc]           @ 0223BEE0 0c908de5
    str      r5, [sp, #0x10]          @ 0223BEE4 10508de5
    str      r4, [sp, #0x14]          @ 0223BEE8 14408de5
    str      lr, [sp, #0x18]          @ 0223BEEC 18e08de5
    str      sb, [sp, #0x1c]          @ 0223BEF0 1c908de5
    str      r5, [sp, #0x20]          @ 0223BEF4 20508de5
    str      ip, [sp, #0x24]          @ 0223BEF8 24c08de5
    strh     r3, [sp, #0x28]          @ 0223BEFC b832cde1
    strh     lr, [sp, #0x2a]          @ 0223BF00 bae2cde1
    strh     r5, [sp, #0x2c]          @ 0223BF04 bc52cde1
    strh     r2, [sp, #0x2e]          @ 0223BF08 be22cde1
    strh     r5, [sp, #0x30]          @ 0223BF0C b053cde1
    bl       thunk_02088E5C           @ 0223BF10 d133f9eb
    ldr      r0, [r8]                 @ 0223BF14 000098e5
    add      r0, r0, #0x800           @ 0223BF18 020b80e2
    strh     r4, [r0, #0xa0]          @ 0223BF1C b04ac0e1
loc_0223BF20:
    ldr      r4, [pc, #0xb0]          @ 0223BF20 b0409fe5
    ldr      r2, [r4]                 @ 0223BF24 002094e5
    add      r0, r2, #0x800           @ 0223BF28 020b82e2
    ldrsh    r1, [r0, #0xa4]          @ 0223BF2C f41ad0e1
    cmp      r1, #0                   @ 0223BF30 000051e3
    bne      loc_0223BF68             @ 0223BF34 0b00001a
    mov      r1, #0x100               @ 0223BF38 011ca0e3
    strh     r1, [r0, #0xa2]          @ 0223BF3C b21ac0e1
    ldr      r0, [r4]                 @ 0223BF40 000094e5
    mov      r1, r7                   @ 0223BF44 0710a0e1
    add      r0, r0, #0xa6            @ 0223BF48 a60080e2
    add      r0, r0, #0x800           @ 0223BF4C 020b80e2
    bl       strcpy                   @ 0223BF50 397bf7eb
    ldr      r0, [r4]                 @ 0223BF54 000094e5
    mov      r1, #1                   @ 0223BF58 0110a0e3
    add      r0, r0, #0x800           @ 0223BF5C 020b80e2
    strh     r1, [r0, #0xa4]          @ 0223BF60 b41ac0e1
    b        loc_0223BFC0             @ 0223BF64 150000ea
loc_0223BF68:
    cmp      r1, #2                   @ 0223BF68 020051e3
    bne      loc_0223BFC0             @ 0223BF6C 1300001a
    add      r0, r2, #0xa6            @ 0223BF70 a60082e2
    mov      r1, r7                   @ 0223BF74 0710a0e1
    add      r0, r0, #0x800           @ 0223BF78 020b80e2
    bl       strcpy                   @ 0223BF7C 2e7bf7eb
    ldr      r0, [r4]                 @ 0223BF80 000094e5
    add      r0, r0, #0x850           @ 0223BF84 850e80e2
    bl       sub_020892D0             @ 0223BF88 d034f9eb
    ldr      r5, [r4]                 @ 0223BF8C 005094e5
    mvn      r1, #0                   @ 0223BF90 0010e0e3
    add      r0, r5, #0xa6            @ 0223BF94 a60085e2
    mov      r2, #0                   @ 0223BF98 0020a0e3
    mov      r3, r2                   @ 0223BF9C 0230a0e1
    str      r1, [sp]                 @ 0223BFA0 00108de5
    add      r4, r0, #0x800           @ 0223BFA4 024b80e2
    add      r0, r5, #0x850           @ 0223BFA8 850e85e2
    mov      r1, #0x20                @ 0223BFAC 2010a0e3
    str      r4, [sp, #4]             @ 0223BFB0 04408de5
    bl       sub_0208927C             @ 0223BFB4 b034f9eb
    add      r0, r5, #0x850           @ 0223BFB8 850e85e2
    bl       sub_020892A4             @ 0223BFBC b834f9eb
loc_0223BFC0:
    ldr      r0, [pc, #0x10]          @ 0223BFC0 10009fe5
    mov      r1, #0                   @ 0223BFC4 0010a0e3
    ldr      r0, [r0]                 @ 0223BFC8 000090e5
    strb     r1, [r0, #0x966]         @ 0223BFCC 6619c0e5
    add      sp, sp, #0x5c            @ 0223BFD0 5cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0223BFD4 f083bde8
    .word    0x0225F900          @ 0223BFD8
    .word    0x000006E3          @ 0223BFDC

@ ======================================================================
@ sub_0223BFE0  [arm]  addr=0x0223BFE0 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0223BFE0:
    .arm
    ldr      r0, [pc, #0xc]           @ 0223BFE0 0c009fe5
    mov      r1, #1                   @ 0223BFE4 0110a0e3
    ldr      r0, [r0]                 @ 0223BFE8 000090e5
    strb     r1, [r0, #0x966]         @ 0223BFEC 6619c0e5
    bx       lr                       @ 0223BFF0 1eff2fe1
    .word    0x0225F900          @ 0223BFF4

@ ======================================================================
@ sub_0223BFF8  [arm]  addr=0x0223BFF8 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0223BFF8:
    .arm
    ldr      r3, [pc, #0xcc]          @ 0223BFF8 cc309fe5
    mvn      r0, #0                   @ 0223BFFC 0000e0e3
    ldr      r2, [r3]                 @ 0223C000 002093e5
    mov      r1, #0                   @ 0223C004 0010a0e3
    add      r2, r2, #0x800           @ 0223C008 022b82e2
    strh     r0, [r2, #0x48]          @ 0223C00C b804c2e1
    ldr      r2, [r3]                 @ 0223C010 002093e5
    add      r2, r2, #0x800           @ 0223C014 022b82e2
    strh     r1, [r2, #0x4a]          @ 0223C018 ba14c2e1

@ ======================================================================
@ sub_0223C01C  [arm]  addr=0x0223C01C size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223C01C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C01C:
    .arm
    ldr      r2, [r3]                 @ 0223C01C 002093e5
    add      r2, r2, r1, lsl #5       @ 0223C020 812282e0
    str      r0, [r2, #0x7e8]         @ 0223C024 e80782e5
    ldr      r2, [r3]                 @ 0223C028 002093e5
    add      r2, r2, r1, lsl #5       @ 0223C02C 812282e0
    str      r0, [r2, #0x7ec]         @ 0223C030 ec0782e5
    ldr      r2, [r3]                 @ 0223C034 002093e5
    add      r2, r2, r1, lsl #5       @ 0223C038 812282e0
    str      r0, [r2, #0x7f0]         @ 0223C03C f00782e5
    ldr      r2, [r3]                 @ 0223C040 002093e5
    add      r2, r2, r1, lsl #5       @ 0223C044 812282e0
    str      r0, [r2, #0x7f4]         @ 0223C048 f40782e5
    ldr      r2, [r3]                 @ 0223C04C 002093e5
    add      r2, r2, r1, lsl #5       @ 0223C050 812282e0
    str      r0, [r2, #0x7f8]         @ 0223C054 f80782e5
    ldr      r2, [r3]                 @ 0223C058 002093e5
    add      r2, r2, r1, lsl #5       @ 0223C05C 812282e0
    str      r0, [r2, #0x7fc]         @ 0223C060 fc0782e5
    ldr      r2, [r3]                 @ 0223C064 002093e5
    add      r2, r2, r1, lsl #5       @ 0223C068 812282e0
    str      r0, [r2, #0x800]         @ 0223C06C 000882e5
    ldr      r2, [r3]                 @ 0223C070 002093e5
    add      r2, r2, r1, lsl #5       @ 0223C074 812282e0
    add      r1, r1, #1               @ 0223C078 011081e2
    str      r0, [r2, #0x804]         @ 0223C07C 040882e5
    cmp      r1, #3                   @ 0223C080 030051e3
    blt      sub_0223C01C             @ 0223C084 e4ffffba
    ldr      r1, [pc, #0x3c]          @ 0223C088 3c109fe5
    mov      r3, #0                   @ 0223C08C 0030a0e3
    ldr      ip, [r1]                 @ 0223C090 00c091e5
    mov      r2, #0x100               @ 0223C094 012ca0e3
    str      r0, [ip, #0x84c]         @ 0223C098 4c088ce5
    ldr      r0, [r1]                 @ 0223C09C 000091e5
    add      r0, r0, #0x800           @ 0223C0A0 020b80e2
    strh     r3, [r0, #0xa0]          @ 0223C0A4 b03ac0e1
    ldr      r0, [r1]                 @ 0223C0A8 000091e5
    add      r0, r0, #0x800           @ 0223C0AC 020b80e2
    strh     r2, [r0, #0xa2]          @ 0223C0B0 b22ac0e1
    ldr      r0, [r1]                 @ 0223C0B4 000091e5
    add      r0, r0, #0x800           @ 0223C0B8 020b80e2
    strh     r3, [r0, #0xa4]          @ 0223C0BC b43ac0e1
    ldr      r0, [r1]                 @ 0223C0C0 000091e5
    strb     r3, [r0, #0x966]         @ 0223C0C4 6639c0e5
    bx       lr                       @ 0223C0C8 1eff2fe1
    .word    0x0225F900          @ 0223C0CC

@ ======================================================================
@ sub_0223C0D0  [arm]  addr=0x0223C0D0 size=0x74  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_0223C0D0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0223C0D0 f0412de9
    ldr      r4, [pc, #0xf0]          @ 0223C0D4 f0409fe5
    ldr      r0, [r4]                 @ 0223C0D8 000094e5
    add      r0, r0, #0x4c            @ 0223C0DC 4c0080e2
    add      r0, r0, #0x800           @ 0223C0E0 020b80e2
    bl       sub_020CA8C8             @ 0223C0E4 f739faeb
    ldr      r1, [r4]                 @ 0223C0E8 001094e5
    add      r0, r1, #0x800           @ 0223C0EC 020b81e2
    ldrsh    r0, [r0, #0xa0]          @ 0223C0F0 f00ad0e1
    cmp      r0, #0                   @ 0223C0F4 000050e3
    beq      loc_0223C120             @ 0223C0F8 0800000a
    add      r0, r1, #0x850           @ 0223C0FC 850e81e2
    bl       sub_020892D0             @ 0223C100 7234f9eb
    ldr      r0, [r4]                 @ 0223C104 000094e5
    add      r0, r0, #0x850           @ 0223C108 850e80e2
    bl       sub_02089218             @ 0223C10C 4134f9eb
    ldr      r0, [r4]                 @ 0223C110 000094e5
    mov      r1, #0                   @ 0223C114 0010a0e3
    add      r0, r0, #0x800           @ 0223C118 020b80e2
    strh     r1, [r0, #0xa0]          @ 0223C11C b01ac0e1
loc_0223C120:
    ldr      r0, [pc, #0xa4]          @ 0223C120 a4009fe5
    ldr      r0, [r0]                 @ 0223C124 000090e5
    add      r0, r0, #0x800           @ 0223C128 020b80e2
    ldrsh    r0, [r0, #0x48]          @ 0223C12C f804d0e1
    cmp      r0, #0                   @ 0223C130 000050e3
    popne    {r4, r5, r6, r7, r8, pc} @ 0223C134 f081bd18
    mov      r6, #0                   @ 0223C138 0060a0e3
    mov      r4, r6                   @ 0223C13C 0640a0e1
    mov      r5, r6                   @ 0223C140 0650a0e1

@ ======================================================================
@ sub_0223C144  [arm]  addr=0x0223C144 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C144:
    .arm
    ldr      r8, [pc, #0x80]          @ 0223C144 80809fe5
    ldr      r0, [r8]                 @ 0223C148 000098e5
    add      r0, r0, #0x3e8           @ 0223C14C fa0f80e2
    add      r0, r0, #0x400           @ 0223C150 010b80e2
    add      r0, r0, r6, lsl #5       @ 0223C154 860280e0
    bl       sub_020CA8C8             @ 0223C158 da39faeb
    ldr      r0, [r8]                 @ 0223C15C 000098e5
    add      r0, r0, #0x3ec           @ 0223C160 fb0f80e2
    add      r0, r0, #0x400           @ 0223C164 010b80e2
    add      r0, r0, r6, lsl #5       @ 0223C168 860280e0
    bl       sub_020CA8C8             @ 0223C16C d539faeb
    mov      r7, r5                   @ 0223C170 0570a0e1

@ ======================================================================
@ sub_0223C174  [arm]  addr=0x0223C174 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223C174
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C174:
    .arm
    ldr      r0, [r8]                 @ 0223C174 000098e5
    add      r0, r0, #0x7f0           @ 0223C178 7f0e80e2
    add      r0, r0, r6, lsl #5       @ 0223C17C 860280e0
    add      r0, r0, r7, lsl #2       @ 0223C180 070180e0
    bl       sub_020CA9D4             @ 0223C184 123afaeb
    add      r7, r7, #1               @ 0223C188 017087e2
    cmp      r7, #4                   @ 0223C18C 040057e3
    blt      sub_0223C174             @ 0223C190 f7ffffba
    ldr      r8, [pc, #0x30]          @ 0223C194 30809fe5
    mov      r7, r4                   @ 0223C198 0470a0e1

@ ======================================================================
@ sub_0223C19C  [arm]  addr=0x0223C19C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223C19C, sub_0223C144
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C19C:
    .arm
    ldr      r0, [r8]                 @ 0223C19C 000098e5
    add      r0, r0, #0x800           @ 0223C1A0 020b80e2
    add      r0, r0, r6, lsl #5       @ 0223C1A4 860280e0
    add      r0, r0, r7, lsl #2       @ 0223C1A8 070180e0
    bl       sub_020CA9B0             @ 0223C1AC ff39faeb
    add      r7, r7, #1               @ 0223C1B0 017087e2
    cmp      r7, #2                   @ 0223C1B4 020057e3
    blt      sub_0223C19C             @ 0223C1B8 f7ffffba
    add      r6, r6, #1               @ 0223C1BC 016086e2
    cmp      r6, #3                   @ 0223C1C0 030056e3
    blt      sub_0223C144             @ 0223C1C4 deffffba
    pop      {r4, r5, r6, r7, r8, pc} @ 0223C1C8 f081bde8
    .word    0x0225F900          @ 0223C1CC

@ ======================================================================
@ battle_draw_hp_text_b  [arm]  addr=0x0223C1D0 size=0x160  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223C330
@   - Called from 1 known site(s)
@ ======================================================================
battle_draw_hp_text_b:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0223C1D0 f84f2de9
    sub      sp, sp, #0x38            @ 0223C1D4 38d04de2
    ldr      r4, [pc, #0x554]         @ 0223C1D8 54459fe5
    mov      r6, #0                   @ 0223C1DC 0060a0e3
    ldr      r3, [r4]                 @ 0223C1E0 003094e5
    add      r0, r3, #0x800           @ 0223C1E4 020b83e2
    ldrsh    r1, [r0, #0xa4]          @ 0223C1E8 f41ad0e1
    cmp      r1, #1                   @ 0223C1EC 010051e3
    bne      loc_0223C258             @ 0223C1F0 1800001a
    ldrsh    r1, [r0, #0xa2]          @ 0223C1F4 f21ad0e1
    sub      r1, r1, #0x20            @ 0223C1F8 201041e2
    strh     r1, [r0, #0xa2]          @ 0223C1FC b21ac0e1
    ldr      r0, [r4]                 @ 0223C200 000094e5
    add      r0, r0, #0x800           @ 0223C204 020b80e2
    ldrsh    r1, [r0, #0xa2]          @ 0223C208 f21ad0e1
    cmp      r1, #0                   @ 0223C20C 000051e3
    bne      loc_0223C254             @ 0223C210 0f00001a
    ldrsh    r3, [r0, #0xa4]          @ 0223C214 f43ad0e1
    mov      r2, r6                   @ 0223C218 0620a0e1
    mvn      r1, #0                   @ 0223C21C 0010e0e3
    add      r3, r3, #1               @ 0223C220 013083e2
    strh     r3, [r0, #0xa4]          @ 0223C224 b43ac0e1
    ldr      r7, [r4]                 @ 0223C228 007094e5
    mov      r3, r2                   @ 0223C22C 0230a0e1
    add      r0, r7, #0xa6            @ 0223C230 a60087e2
    str      r1, [sp]                 @ 0223C234 00108de5
    add      r5, r0, #0x800           @ 0223C238 025b80e2
    add      r0, r7, #0x850           @ 0223C23C 850e87e2
    mov      r1, #0x20                @ 0223C240 2010a0e3
    str      r5, [sp, #4]             @ 0223C244 04508de5
    bl       sub_0208927C             @ 0223C248 0b34f9eb
    add      r0, r7, #0x850           @ 0223C24C 850e87e2
    bl       sub_020892A4             @ 0223C250 1334f9eb
loc_0223C254:
    b        sub_0223C330             @ 0223C254 350000ea
loc_0223C258:
    cmp      r1, #2                   @ 0223C258 020051e3
    bne      loc_0223C2AC             @ 0223C25C 1200001a
    add      r0, r3, #0x900           @ 0223C260 090c83e2
    ldrsb    r0, [r0, #0x66]          @ 0223C264 d606d0e1
    cmp      r0, #0                   @ 0223C268 000050e3
    beq      loc_0223C350             @ 0223C26C 3700000a
    mov      r2, r6                   @ 0223C270 0620a0e1
    strb     r2, [r3, #0x966]         @ 0223C274 6629c3e5
    ldr      r0, [r4]                 @ 0223C278 000094e5
    mov      r1, #3                   @ 0223C27C 0310a0e3
    add      r0, r0, #0x800           @ 0223C280 020b80e2
    strh     r1, [r0, #0xa4]          @ 0223C284 b41ac0e1
    mov      r0, #0x20                @ 0223C288 2000a0e3
    str      r0, [sp]                 @ 0223C28C 00008de5
    mov      r0, #6                   @ 0223C290 0600a0e3
    str      r0, [sp, #4]             @ 0223C294 04008de5
    mov      r0, #1                   @ 0223C298 0100a0e3
    mov      r3, #7                   @ 0223C29C 0730a0e3
    str      r2, [sp, #8]             @ 0223C2A0 08208de5
    bl       gfx_draw_clipped         @ 0223C2A4 9204f9eb
    b        loc_0223C350             @ 0223C2A8 280000ea
loc_0223C2AC:
    cmp      r1, #3                   @ 0223C2AC 030051e3
    bne      loc_0223C350             @ 0223C2B0 2600001a
    add      r0, r3, #0x850           @ 0223C2B4 850e83e2
    bl       sub_020892D0             @ 0223C2B8 0434f9eb
    ldr      r0, [r4]                 @ 0223C2BC 000094e5
    add      r0, r0, #0x800           @ 0223C2C0 020b80e2
    ldrsh    r1, [r0, #0xa2]          @ 0223C2C4 f21ad0e1
    add      r1, r1, #0x20            @ 0223C2C8 201081e2
    strh     r1, [r0, #0xa2]          @ 0223C2CC b21ac0e1
    ldr      r1, [r4]                 @ 0223C2D0 001094e5
    add      r0, r1, #0x800           @ 0223C2D4 020b81e2
    ldrsh    r0, [r0, #0xa2]          @ 0223C2D8 f20ad0e1
    cmp      r0, #0x100               @ 0223C2DC 010c50e3
    blt      sub_0223C330             @ 0223C2E0 120000ba
    add      r0, r1, #0x4c            @ 0223C2E4 4c0081e2
    add      r0, r0, #0x800           @ 0223C2E8 020b80e2
    bl       sub_020CA8C8             @ 0223C2EC 7539faeb
    ldr      r0, [r4]                 @ 0223C2F0 000094e5
    add      r0, r0, #0x800           @ 0223C2F4 020b80e2
    strh     r6, [r0, #0xa4]          @ 0223C2F8 b46ac0e1
    ldr      r1, [r4]                 @ 0223C2FC 001094e5
    add      r0, r1, #0x800           @ 0223C300 020b81e2
    ldrsh    r0, [r0, #0xa0]          @ 0223C304 f00ad0e1
    cmp      r0, #0                   @ 0223C308 000050e3
    beq      sub_0223C330             @ 0223C30C 0700000a
    add      r0, r1, #0x850           @ 0223C310 850e81e2
    bl       sub_020892D0             @ 0223C314 ed33f9eb
    ldr      r0, [r4]                 @ 0223C318 000094e5
    add      r0, r0, #0x850           @ 0223C31C 850e80e2
    bl       sub_02089218             @ 0223C320 bc33f9eb
    ldr      r0, [r4]                 @ 0223C324 000094e5
    add      r0, r0, #0x800           @ 0223C328 020b80e2
    strh     r6, [r0, #0xa0]          @ 0223C32C b06ac0e1

@ ======================================================================
@ sub_0223C330  [arm]  addr=0x0223C330 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C330:
    .arm
    ldr      r3, [r4]                 @ 0223C330 003094e5
    mov      r2, #0x70                @ 0223C334 7020a0e3
    add      r0, r3, #0x800           @ 0223C338 020b83e2
    ldrsh    r1, [r0, #0xa2]          @ 0223C33C f21ad0e1
    add      r0, r3, #0x4c            @ 0223C340 4c0083e2
    add      r0, r0, #0x800           @ 0223C344 020b80e2
    add      r1, r1, #0x1c            @ 0223C348 1c1081e2
    bl       sub_020CA8EC             @ 0223C34C 6639faeb
loc_0223C350:
    mov      r7, #0                   @ 0223C350 0070a0e3
    mov      r5, r7                   @ 0223C354 0750a0e1

@ ======================================================================
@ sub_0223C358  [arm]  addr=0x0223C358 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C358:
    .arm
    mov      r0, #0                   @ 0223C358 0000a0e3
    ldr      r3, [pc, #0x3d4]         @ 0223C35C d4339fe5
    mov      sb, r0                   @ 0223C360 0090a0e1
    mov      r2, #0x114               @ 0223C364 452fa0e3

@ ======================================================================
@ sub_0223C368  [arm]  addr=0x0223C368 size=0xE0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0223C368, sub_0223E8BC, sub_0223C358
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C368:
    .arm
    smlabb   r8, sb, r2, r3           @ 0223C368 893208e1
    ldrsb    r1, [r8, #0x6e]          @ 0223C36C de16d8e1
    cmp      r7, r1                   @ 0223C370 010057e1
    add      r1, sb, #1               @ 0223C374 011089e2
    lsl      r1, r1, #0x10            @ 0223C378 0118a0e1
    asr      sb, r1, #0x10            @ 0223C37C 4198a0e1
    moveq    r0, r8                   @ 0223C380 0800a001
    cmp      sb, #6                   @ 0223C384 060059e3
    blt      sub_0223C368             @ 0223C388 f6ffffba
    cmp      r0, #0                   @ 0223C38C 000050e3
    beq      loc_0223C3F8             @ 0223C390 1800000a
    ldrsb    r1, [r0, #0x78]          @ 0223C394 d817d0e1
    cmp      r1, #0                   @ 0223C398 000051e3
    beq      loc_0223C3C8             @ 0223C39C 0900000a
    ldr      r2, [r4]                 @ 0223C3A0 002094e5
    ldr      r1, [r2]                 @ 0223C3A4 001092e5
    tst      r1, #0x10                @ 0223C3A8 100011e3
    beq      loc_0223C3C4             @ 0223C3AC 0400000a
    add      r0, r2, #0x3ec           @ 0223C3B0 fb0f82e2
    add      r0, r0, #0x400           @ 0223C3B4 010b80e2
    add      r0, r0, r5, lsl #5       @ 0223C3B8 850280e0
    mov      r1, #0xb                 @ 0223C3BC 0b10a0e3
    b        loc_0223C3E0             @ 0223C3C0 060000ea
loc_0223C3C4:
    b        loc_0223C3C8             @ 0223C3C4 ffffffea
loc_0223C3C8:
    bl       sub_0223E8BC             @ 0223C3C8 3b0900eb
    ldr      r2, [r4]                 @ 0223C3CC 002094e5
    mov      r1, r0                   @ 0223C3D0 0010a0e1
    add      r0, r2, #0x3ec           @ 0223C3D4 fb0f82e2
    add      r0, r0, #0x400           @ 0223C3D8 010b80e2
    add      r0, r0, r5, lsl #5       @ 0223C3DC 850280e0
loc_0223C3E0:
    bl       sub_020CA930             @ 0223C3E0 5239faeb
    add      r0, r5, #1               @ 0223C3E4 010085e2
    lsl      r0, r0, #0x10            @ 0223C3E8 0008a0e1
    asr      r5, r0, #0x10            @ 0223C3EC 4058a0e1
    cmp      r5, #3                   @ 0223C3F0 030055e3
    bge      loc_0223C40C             @ 0223C3F4 040000aa
loc_0223C3F8:
    add      r0, r7, #1               @ 0223C3F8 010087e2
    lsl      r0, r0, #0x10            @ 0223C3FC 0008a0e1
    asr      r7, r0, #0x10            @ 0223C400 4078a0e1
    cmp      r7, #5                   @ 0223C404 050057e3
    blt      sub_0223C358             @ 0223C408 d2ffffba
loc_0223C40C:
    ldr      r0, [r4]                 @ 0223C40C 000094e5
    add      r0, r0, #0x800           @ 0223C410 020b80e2
    ldrsh    r1, [r0, #0x4a]          @ 0223C414 fa14d0e1
    cmp      r1, #0                   @ 0223C418 000051e3
    addeq    sp, sp, #0x38            @ 0223C41C 38d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223C420 f88fbd08
    mov      r8, #0                   @ 0223C424 0080a0e3
    strh     r8, [r0, #0x4a]          @ 0223C428 ba84c0e1
    ldr      r0, [r4]                 @ 0223C42C 000094e5
    add      r0, r0, #0x800           @ 0223C430 020b80e2
    ldrsh    r0, [r0, #0x48]          @ 0223C434 f804d0e1
    cmp      r0, #0                   @ 0223C438 000050e3
    addne    sp, sp, #0x38            @ 0223C43C 38d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223C440 f88fbd18
    mov      sb, r8                   @ 0223C444 0890a0e1

@ ======================================================================
@ sub_0223C448  [arm]  addr=0x0223C448 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C448:
    .arm
    mov      sl, #0                   @ 0223C448 00a0a0e3
    ldr      r2, [pc, #0x2e4]         @ 0223C44C e4229fe5
    mov      r5, sl                   @ 0223C450 0a50a0e1
    mov      r1, #0x114               @ 0223C454 451fa0e3

@ ======================================================================
@ sub_0223C458  [arm]  addr=0x0223C458 size=0x318  category=unknown
@   - References strings: "%4d/%4d"
@   - Uses multiply instructions
@   - Calls: sub_0223C458, sub_0223E8BC, sub_0223F138, sub_0223F09C, sub_0223F0E0, sub_0223C448
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C458:
    .arm
    smlabb   r3, r5, r1, r2           @ 0223C458 852103e1
    ldrsb    r0, [r3, #0x6e]          @ 0223C45C de06d3e1
    cmp      r8, r0                   @ 0223C460 000058e1
    add      r0, r5, #1               @ 0223C464 010085e2
    lsl      r0, r0, #0x10            @ 0223C468 0008a0e1
    asr      r5, r0, #0x10            @ 0223C46C 4058a0e1
    moveq    sl, r3                   @ 0223C470 03a0a001
    cmp      r5, #6                   @ 0223C474 060055e3
    blt      sub_0223C458             @ 0223C478 f6ffffba
    cmp      sl, #0                   @ 0223C47C 00005ae3
    beq      loc_0223C718             @ 0223C480 a400000a
    lsl      r7, sb, #5               @ 0223C484 8972a0e1
    mov      r0, #0x80                @ 0223C488 8000a0e3
    mov      r5, #1                   @ 0223C48C 0150a0e3
    str      r0, [sp]                 @ 0223C490 00008de5
    add      r1, r7, #8               @ 0223C494 081087e2
    mov      fp, #6                   @ 0223C498 06b0a0e3
    str      r1, [sp, #4]             @ 0223C49C 04108de5
    add      r0, sp, #0x14            @ 0223C4A0 14008de2
    mov      r1, fp                   @ 0223C4A4 0b10a0e1
    mov      r2, r5                   @ 0223C4A8 0520a0e1
    mov      r3, r6                   @ 0223C4AC 0630a0e1
    bl       sub_020CA7AC             @ 0223C4B0 bd38faeb
    str      r6, [sp]                 @ 0223C4B4 00608de5
    add      r0, sp, #0x14            @ 0223C4B8 14008de2
    str      r0, [sp, #4]             @ 0223C4BC 04008de5
    ldr      r0, [r4]                 @ 0223C4C0 000094e5
    ldr      r1, [pc, #0x270]         @ 0223C4C4 70129fe5
    add      r0, r0, #0x3e8           @ 0223C4C8 fa0f80e2
    add      r0, r0, #0x400           @ 0223C4CC 010b80e2
    mov      r3, fp                   @ 0223C4D0 0b30a0e1
    add      r0, r0, sb, lsl #5       @ 0223C4D4 890280e0
    mov      r2, r5                   @ 0223C4D8 0520a0e1
    bl       sub_020CA7D4             @ 0223C4DC bc38faeb
    mov      r0, sl                   @ 0223C4E0 0a00a0e1
    add      fp, r7, #0x20            @ 0223C4E4 20b087e2
    bl       sub_0223E8BC             @ 0223C4E8 f30800eb
    mov      r3, r0                   @ 0223C4EC 0030a0e1
    mov      r0, #0xc8                @ 0223C4F0 c800a0e3
    stm      sp, {r0, fp}             @ 0223C4F4 01088de8
    add      r0, sp, #0x14            @ 0223C4F8 14008de2
    mov      r1, #5                   @ 0223C4FC 0510a0e3
    mov      r2, r5                   @ 0223C500 0520a0e1
    bl       sub_020CA7AC             @ 0223C504 a838faeb
    ldr      r0, [pc, #0x22c]         @ 0223C508 2c029fe5
    str      r6, [sp]                 @ 0223C50C 00608de5
    sub      r1, r0, #0xb             @ 0223C510 0b1040e2
    add      r0, sp, #0x14            @ 0223C514 14008de2
    str      r0, [sp, #4]             @ 0223C518 04008de5
    ldr      r0, [r4]                 @ 0223C51C 000094e5
    mov      r2, r5                   @ 0223C520 0520a0e1
    add      r0, r0, #0x3ec           @ 0223C524 fb0f80e2
    add      r0, r0, #0x400           @ 0223C528 010b80e2
    add      r0, r0, sb, lsl #5       @ 0223C52C 890280e0
    mov      r3, r6                   @ 0223C530 0630a0e1
    bl       sub_020CA7D4             @ 0223C534 a638faeb
    mov      r0, #0x80                @ 0223C538 8000a0e3
    str      r0, [sp]                 @ 0223C53C 00008de5
    add      r0, r7, #0x10            @ 0223C540 100087e2
    str      r0, [sp, #4]             @ 0223C544 04008de5
    mov      r0, #5                   @ 0223C548 0500a0e3
    str      r0, [sp, #8]             @ 0223C54C 08008de5
    str      r5, [sp, #0xc]           @ 0223C550 0c508de5
    mov      r0, r5                   @ 0223C554 0500a0e1
    mov      r1, r6                   @ 0223C558 0610a0e1
    mov      r2, #2                   @ 0223C55C 0220a0e3
    mov      r3, #4                   @ 0223C560 0430a0e3
    bl       sub_0223F138             @ 0223C564 f30a00eb
    ldr      r1, [r4]                 @ 0223C568 001094e5
    add      r1, r1, sb, lsl #5       @ 0223C56C 891281e0
    str      r0, [r1, #0x7f0]         @ 0223C570 f00781e5
    ldrsb    r0, [sl, #0x76]          @ 0223C574 d607dae1
    bl       sub_0223F09C             @ 0223C578 c70a00eb
    mov      r1, r0                   @ 0223C57C 0010a0e1
    ldr      r0, [r4]                 @ 0223C580 000094e5
    add      r0, r0, sb, lsl #5       @ 0223C584 890280e0
    ldr      r0, [r0, #0x7f0]         @ 0223C588 f00790e5
    bl       sub_0208D950             @ 0223C58C ef44f9eb
    mov      r0, #0xce                @ 0223C590 ce00a0e3
    str      r0, [sp]                 @ 0223C594 00008de5
    add      r0, r7, #0x18            @ 0223C598 180087e2
    str      r0, [sp, #4]             @ 0223C59C 04008de5
    mov      r0, #5                   @ 0223C5A0 0500a0e3
    str      r0, [sp, #8]             @ 0223C5A4 08008de5
    str      r5, [sp, #0xc]           @ 0223C5A8 0c508de5
    mov      r0, r5                   @ 0223C5AC 0500a0e1
    mov      r1, r5                   @ 0223C5B0 0510a0e1
    mov      r2, r5                   @ 0223C5B4 0520a0e1
    mov      r3, #3                   @ 0223C5B8 0330a0e3
    bl       sub_0223F138             @ 0223C5BC dd0a00eb
    ldr      r2, [r4]                 @ 0223C5C0 002094e5
    ldr      r1, [pc, #0x174]         @ 0223C5C4 74119fe5 | ptr 0x0225F2F0
    add      r2, r2, sb, lsl #5       @ 0223C5C8 892282e0
    str      r0, [r2, #0x7f4]         @ 0223C5CC f40782e5
    ldr      r0, [r4]                 @ 0223C5D0 000094e5
    ldrb     r2, [sl, #0x70]          @ 0223C5D4 7020dae5
    add      r0, r0, sb, lsl #5       @ 0223C5D8 890280e0
    ldr      r0, [r0, #0x7f4]         @ 0223C5DC f40790e5
    bl       sub_0208D8E0             @ 0223C5E0 be44f9eb
    str      fp, [sp]                 @ 0223C5E4 00b08de5
    mov      r0, #5                   @ 0223C5E8 0500a0e3
    stmib    sp, {r0, r5}             @ 0223C5EC 21008de9
    ldr      r1, [sl, #0x34]          @ 0223C5F0 34109ae5
    mov      r0, r5                   @ 0223C5F4 0500a0e1
    str      r1, [sp, #0xc]           @ 0223C5F8 0c108de5
    ldr      r2, [sl, #0x38]          @ 0223C5FC 38209ae5
    mov      r1, r6                   @ 0223C600 0610a0e1
    str      r2, [sp, #0x10]          @ 0223C604 10208de5
    mov      r2, #4                   @ 0223C608 0420a0e3
    mov      r3, #0x90                @ 0223C60C 9030a0e3
    bl       sub_0223F0E0             @ 0223C610 b20a00eb
    ldr      ip, [r4]                 @ 0223C614 00c094e5
    mov      r2, #4                   @ 0223C618 0420a0e3
    add      ip, ip, sb, lsl #5       @ 0223C61C 89c28ce0
    str      r0, [ip, #0x800]         @ 0223C620 00088ce5
    str      fp, [sp]                 @ 0223C624 00b08de5
    mov      r0, #5                   @ 0223C628 0500a0e3
    stmib    sp, {r0, r5}             @ 0223C62C 21008de9
    ldrsh    fp, [sl, #0x3c]          @ 0223C630 fcb3dae1
    mov      r3, #0xc8                @ 0223C634 c830a0e3
    mov      r1, r5                   @ 0223C638 0510a0e1
    str      fp, [sp, #0xc]           @ 0223C63C 0cb08de5
    ldrsh    fp, [sl, #0x3e]          @ 0223C640 feb3dae1
    mov      r0, r5                   @ 0223C644 0500a0e1
    str      fp, [sp, #0x10]          @ 0223C648 10b08de5
    bl       sub_0223F0E0             @ 0223C64C a30a00eb
    ldr      r2, [r4]                 @ 0223C650 002094e5
    add      r7, r7, #0x28            @ 0223C654 287087e2
    add      r2, r2, sb, lsl #5       @ 0223C658 892282e0
    str      r0, [r2, #0x804]         @ 0223C65C 040882e5
    mov      r1, #0x8c                @ 0223C660 8c10a0e3
    stm      sp, {r1, r7}             @ 0223C664 82008de8
    mov      r0, #5                   @ 0223C668 0500a0e3
    str      r0, [sp, #8]             @ 0223C66C 08008de5
    str      r5, [sp, #0xc]           @ 0223C670 0c508de5
    mov      r0, r5                   @ 0223C674 0500a0e1
    mov      r1, r6                   @ 0223C678 0610a0e1
    mov      r2, r6                   @ 0223C67C 0620a0e1
    mov      r3, r5                   @ 0223C680 0530a0e1
    bl       sub_0223F138             @ 0223C684 ab0a00eb
    ldr      r2, [r4]                 @ 0223C688 002094e5
    ldr      r1, [pc, #0xb0]          @ 0223C68C b0109fe5 | string "%4d/%4d"
    add      r2, r2, sb, lsl #5       @ 0223C690 892282e0
    str      r0, [r2, #0x7f8]         @ 0223C694 f80782e5
    ldr      r0, [r4]                 @ 0223C698 000094e5
    ldr      r2, [sl, #0x34]          @ 0223C69C 34209ae5
    add      r0, r0, sb, lsl #5       @ 0223C6A0 890280e0
    ldr      r0, [r0, #0x7f8]         @ 0223C6A4 f80790e5
    ldr      r3, [sl, #0x38]          @ 0223C6A8 38309ae5
    bl       sub_0208D8E0             @ 0223C6AC 8b44f9eb
    mov      r0, #0xc4                @ 0223C6B0 c400a0e3
    stm      sp, {r0, r7}             @ 0223C6B4 81008de8
    mov      r0, #5                   @ 0223C6B8 0500a0e3
    str      r0, [sp, #8]             @ 0223C6BC 08008de5
    str      r5, [sp, #0xc]           @ 0223C6C0 0c508de5
    mov      r0, r5                   @ 0223C6C4 0500a0e1
    mov      r3, r5                   @ 0223C6C8 0530a0e1
    mov      r1, r6                   @ 0223C6CC 0610a0e1
    mov      r2, r6                   @ 0223C6D0 0620a0e1
    bl       sub_0223F138             @ 0223C6D4 970a00eb
    ldr      r2, [r4]                 @ 0223C6D8 002094e5
    ldr      r1, [pc, #0x64]          @ 0223C6DC 64109fe5 | string "%4d/%4d"
    add      r2, r2, sb, lsl #5       @ 0223C6E0 892282e0
    str      r0, [r2, #0x7fc]         @ 0223C6E4 fc0782e5
    ldr      r0, [r4]                 @ 0223C6E8 000094e5
    ldrsh    r2, [sl, #0x3c]          @ 0223C6EC fc23dae1
    add      r0, r0, sb, lsl #5       @ 0223C6F0 890280e0
    ldrsh    r3, [sl, #0x3e]          @ 0223C6F4 fe33dae1
    ldr      r0, [r0, #0x7fc]         @ 0223C6F8 fc0790e5
    bl       sub_0208D8E0             @ 0223C6FC 7744f9eb
    add      r0, sb, #1               @ 0223C700 010089e2
    lsl      r0, r0, #0x10            @ 0223C704 0008a0e1
    asr      sb, r0, #0x10            @ 0223C708 4098a0e1
    cmp      sb, #3                   @ 0223C70C 030059e3
    addge    sp, sp, #0x38            @ 0223C710 38d08da2
    popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223C714 f88fbda8
loc_0223C718:
    add      r0, r8, #1               @ 0223C718 010088e2
    lsl      r0, r0, #0x10            @ 0223C71C 0008a0e1
    asr      r8, r0, #0x10            @ 0223C720 4088a0e1
    cmp      r8, #5                   @ 0223C724 050058e3
    blt      sub_0223C448             @ 0223C728 46ffffba
    add      sp, sp, #0x38            @ 0223C72C 38d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223C730 f88fbde8
    .word    0x0225F900          @ 0223C734
    .word    0x0225FB7C          @ 0223C738
    .word    0x000006D2          @ 0223C73C
    .word    0x0225F2F0          @ 0223C740
    .word    0x0225F2F4          @ 0223C744 | ptr to string "%4d/%4d"
    .word    0x0225F2FC          @ 0223C748 | ptr to string "%4d/%4d"
    .word    0xE59F0018          @ 0223C74C
    .word    0xE5900000          @ 0223C750
    .word    0xE2800C0F          @ 0223C754
    .word    0xE1D013F4          @ 0223C758
    .word    0xE3510000          @ 0223C75C
    .word    0x03A01001          @ 0223C760
    .word    0x01C013B4          @ 0223C764
    .word    0xE12FFF1E          @ 0223C768
    .word    0x0225F900          @ 0223C76C

@ ======================================================================
@ sub_0223C770  [arm]  addr=0x0223C770 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C770:
    .arm
    ldr      r0, [pc, #0x18]          @ 0223C770 18009fe5
    ldr      r0, [r0]                 @ 0223C774 000090e5
    add      r0, r0, #0xf00           @ 0223C778 0f0c80e2
    ldrsh    r0, [r0, #0x34]          @ 0223C77C f403d0e1
    cmp      r0, #0                   @ 0223C780 000050e3
    movne    r0, #1                   @ 0223C784 0100a013
    moveq    r0, #0                   @ 0223C788 0000a003
    bx       lr                       @ 0223C78C 1eff2fe1
    .word    0x0225F900          @ 0223C790

@ ======================================================================
@ sub_0223C794  [arm]  addr=0x0223C794 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C794:
    .arm
    push     {r3, r4, r5, lr}         @ 0223C794 38402de9
    ldr      r5, [pc, #0x34]          @ 0223C798 34509fe5
    mov      r4, #0                   @ 0223C79C 0040a0e3
    ldr      r1, [r5]                 @ 0223C7A0 001095e5
    mov      r0, r4                   @ 0223C7A4 0400a0e1
    add      r1, r1, #0x31c           @ 0223C7A8 c71f81e2
    add      r2, r1, #0xc00           @ 0223C7AC 032b81e2
    mov      r1, #5                   @ 0223C7B0 0510a0e3
    bl       sub_020CA784             @ 0223C7B4 f237faeb
    ldr      r0, [r5]                 @ 0223C7B8 000095e5
    add      r0, r0, #0xf00           @ 0223C7BC 0f0c80e2
    strh     r4, [r0, #0x34]          @ 0223C7C0 b443c0e1
    ldr      r0, [r5]                 @ 0223C7C4 000095e5
    add      r0, r0, #0xf00           @ 0223C7C8 0f0c80e2
    strh     r4, [r0, #0x36]          @ 0223C7CC b643c0e1
    pop      {r3, r4, r5, pc}         @ 0223C7D0 3880bde8
    .word    0x0225F900          @ 0223C7D4

@ ======================================================================
@ sub_0223C7D8  [arm]  addr=0x0223C7D8 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C7D8:
    .arm
    ldr      r1, [pc, #0x18]          @ 0223C7D8 18109fe5
    ldr      ip, [pc, #0x18]          @ 0223C7DC 18c09fe5 | func pointer
    ldr      r2, [r1]                 @ 0223C7E0 002091e5
    mov      r0, #0                   @ 0223C7E4 0000a0e3
    add      r2, r2, #0x31c           @ 0223C7E8 c72f82e2
    mov      r1, #5                   @ 0223C7EC 0510a0e3
    add      r2, r2, #0xc00           @ 0223C7F0 032b82e2
    bx       ip                       @ 0223C7F4 1cff2fe1
    .word    0x0225F900          @ 0223C7F8
    .word    0x020CA888          @ 0223C7FC

@ ======================================================================
@ sub_0223C800  [arm]  addr=0x0223C800 size=0x1C0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223C800:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0223C800 78402de9
    sub      sp, sp, #0x2c            @ 0223C804 2cd04de2
    ldr      r4, [pc, #0x1a4]         @ 0223C808 a4419fe5
    ldr      r0, [r4]                 @ 0223C80C 000094e5
    add      r0, r0, #0xf00           @ 0223C810 0f0c80e2
    ldrsh    r1, [r0, #0x34]          @ 0223C814 f413d0e1
    cmp      r1, #0                   @ 0223C818 000051e3
    addeq    sp, sp, #0x2c            @ 0223C81C 2cd08d02
    popeq    {r3, r4, r5, r6, pc}     @ 0223C820 7880bd08
    cmp      r1, #1                   @ 0223C824 010051e3
    bne      loc_0223C8A4             @ 0223C828 1d00001a
    mov      r5, #0                   @ 0223C82C 0050a0e3
    add      r6, sp, #8               @ 0223C830 08608de2
    str      r5, [sp]                 @ 0223C834 00508de5
    mov      r1, #0x80                @ 0223C838 8010a0e3
    str      r1, [sp, #4]             @ 0223C83C 04108de5
    mov      r0, r6                   @ 0223C840 0600a0e1
    mov      r2, r5                   @ 0223C844 0520a0e1
    mov      r3, r5                   @ 0223C848 0530a0e1
    mov      r1, #1                   @ 0223C84C 0110a0e3
    bl       sub_020CA7AC             @ 0223C850 d537faeb
    stm      sp, {r5, r6}             @ 0223C854 60008de8
    ldr      r0, [r4]                 @ 0223C858 000094e5
    ldr      r1, [pc, #0x154]         @ 0223C85C 54119fe5
    add      r0, r0, #0x31c           @ 0223C860 c70f80e2
    mov      r2, r5                   @ 0223C864 0520a0e1
    add      r0, r0, #0xc00           @ 0223C868 030b80e2
    mov      r3, #8                   @ 0223C86C 0830a0e3
    bl       sub_020CA7D4             @ 0223C870 d737faeb
    ldr      r1, [r4]                 @ 0223C874 001094e5
    mov      r0, #0x31                @ 0223C878 3100a0e3
    add      r1, r1, #0xf00           @ 0223C87C 0f1c81e2
    ldrsh    r2, [r1, #0x34]          @ 0223C880 f423d1e1
    add      r2, r2, #1               @ 0223C884 012082e2
    strh     r2, [r1, #0x34]          @ 0223C888 b423c1e1
    ldr      r1, [r4]                 @ 0223C88C 001094e5
    add      r1, r1, #0xf00           @ 0223C890 0f1c81e2
    strh     r5, [r1, #0x36]          @ 0223C894 b653c1e1
    bl       sub_0208C1D4             @ 0223C898 4d3ef9eb
    add      sp, sp, #0x2c            @ 0223C89C 2cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 0223C8A0 7880bde8
loc_0223C8A4:
    cmp      r1, #2                   @ 0223C8A4 020051e3
    bne      loc_0223C958             @ 0223C8A8 2a00001a
    ldrsh    r1, [r0, #0x36]          @ 0223C8AC f613d0e1
    add      r1, r1, #1               @ 0223C8B0 011081e2
    strh     r1, [r0, #0x36]          @ 0223C8B4 b613c0e1
    ldr      r1, [r4]                 @ 0223C8B8 001094e5
    add      r0, r1, #0xf00           @ 0223C8BC 0f0c81e2
    ldrsh    r0, [r0, #0x36]          @ 0223C8C0 f603d0e1
    cmp      r0, #0x32                @ 0223C8C4 320050e3
    addle    sp, sp, #0x2c            @ 0223C8C8 2cd08dd2
    pople    {r3, r4, r5, r6, pc}     @ 0223C8CC 7880bdd8
    add      r0, r1, #0x31c           @ 0223C8D0 c70f81e2
    add      r0, r0, #0xc00           @ 0223C8D4 030b80e2
    bl       sub_020CA8C8             @ 0223C8D8 fa37faeb
    mov      r5, #0                   @ 0223C8DC 0050a0e3
    mov      r2, #0x65                @ 0223C8E0 6520a0e3
    mov      r1, #1                   @ 0223C8E4 0110a0e3
    mov      r0, #0x80                @ 0223C8E8 8000a0e3
    str      r2, [sp, #8]             @ 0223C8EC 08208de5
    strb     r1, [sp, #0x20]          @ 0223C8F0 2010cde5
    str      r0, [sp, #0x10]          @ 0223C8F4 10008de5
    strb     r5, [sp, #0x21]          @ 0223C8F8 2150cde5
    str      r5, [sp, #0x18]          @ 0223C8FC 18508de5
    str      r5, [sp, #0xc]           @ 0223C900 0c508de5
    add      r0, sp, #8               @ 0223C904 08008de2
    str      r5, [sp]                 @ 0223C908 00508de5
    str      r0, [sp, #4]             @ 0223C90C 04008de5
    ldr      r0, [r4]                 @ 0223C910 000094e5
    ldr      r1, [pc, #0xa0]          @ 0223C914 a0109fe5
    mov      r2, r5                   @ 0223C918 0520a0e1
    add      r0, r0, #0xf20           @ 0223C91C f20e80e2
    mov      r3, #8                   @ 0223C920 0830a0e3
    bl       sub_020CA7D4             @ 0223C924 aa37faeb
    ldr      r1, [r4]                 @ 0223C928 001094e5
    mov      r0, #0x32                @ 0223C92C 3200a0e3
    add      r1, r1, #0xf00           @ 0223C930 0f1c81e2
    ldrsh    r2, [r1, #0x34]          @ 0223C934 f423d1e1
    add      r2, r2, #1               @ 0223C938 012082e2
    strh     r2, [r1, #0x34]          @ 0223C93C b423c1e1
    ldr      r1, [r4]                 @ 0223C940 001094e5
    add      r1, r1, #0xf00           @ 0223C944 0f1c81e2
    strh     r5, [r1, #0x36]          @ 0223C948 b653c1e1
    bl       sub_0208C1D4             @ 0223C94C 203ef9eb
    add      sp, sp, #0x2c            @ 0223C950 2cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 0223C954 7880bde8
loc_0223C958:
    cmp      r1, #3                   @ 0223C958 030051e3
    addne    sp, sp, #0x2c            @ 0223C95C 2cd08d12
    popne    {r3, r4, r5, r6, pc}     @ 0223C960 7880bd18
    ldrsh    r1, [r0, #0x36]          @ 0223C964 f613d0e1
    add      r1, r1, #1               @ 0223C968 011081e2
    strh     r1, [r0, #0x36]          @ 0223C96C b613c0e1
    ldr      r1, [r4]                 @ 0223C970 001094e5
    add      r0, r1, #0xf00           @ 0223C974 0f0c81e2
    ldrsh    r0, [r0, #0x36]          @ 0223C978 f603d0e1
    cmp      r0, #0x32                @ 0223C97C 320050e3
    addle    sp, sp, #0x2c            @ 0223C980 2cd08dd2
    pople    {r3, r4, r5, r6, pc}     @ 0223C984 7880bdd8
    add      r0, r1, #0xf20           @ 0223C988 f20e81e2
    bl       sub_020CA8C8             @ 0223C98C cd37faeb
    ldr      r0, [r4]                 @ 0223C990 000094e5
    mov      r1, #0                   @ 0223C994 0010a0e3
    add      r0, r0, #0xf00           @ 0223C998 0f0c80e2
    strh     r1, [r0, #0x36]          @ 0223C99C b613c0e1
    ldr      r0, [r4]                 @ 0223C9A0 000094e5
    add      r0, r0, #0xf00           @ 0223C9A4 0f0c80e2
    strh     r1, [r0, #0x34]          @ 0223C9A8 b413c0e1
    add      sp, sp, #0x2c            @ 0223C9AC 2cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 0223C9B0 7880bde8
    .word    0x0225F900          @ 0223C9B4
    .word    0x00000709          @ 0223C9B8
    .word    0x0000070A          @ 0223C9BC

@ ======================================================================
@ sub_0223C9C0  [arm]  addr=0x0223C9C0 size=0xBC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0223CA7C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223C9C0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0223C9C0 f8402de9
    ldr      r4, [pc, #0x1ac]         @ 0223C9C4 ac419fe5
    mov      r2, #0x114               @ 0223C9C8 452fa0e3
    ldr      r1, [r4]                 @ 0223C9CC 001094e5
    mov      r3, #1                   @ 0223C9D0 0130a0e3
    add      r1, r1, #0x700           @ 0223C9D4 071c81e2
    strh     r3, [r1, #0xda]          @ 0223C9D8 ba3dc1e1
    ldr      r1, [r4]                 @ 0223C9DC 001094e5
    smulbb   r5, r0, r2               @ 0223C9E0 800265e1
    add      r1, r1, #0x700           @ 0223C9E4 071c81e2
    strh     r0, [r1, #0xdc]          @ 0223C9E8 bc0dc1e1
    ldr      r1, [pc, #0x188]         @ 0223C9EC 88119fe5
    ldr      r0, [r4]                 @ 0223C9F0 000094e5
    ldrsh    r1, [r1, r5]             @ 0223C9F4 f51091e1
    add      r0, r0, #0x700           @ 0223C9F8 070c80e2
    mov      r2, #0x100               @ 0223C9FC 012ca0e3
    strh     r1, [r0, #0xde]          @ 0223CA00 be1dc0e1
    ldr      r1, [r4]                 @ 0223CA04 001094e5
    mov      r0, #0                   @ 0223CA08 0000a0e3
    add      r1, r1, #0x700           @ 0223CA0C 071c81e2
    strh     r2, [r1, #0xd8]          @ 0223CA10 b82dc1e1
    ldr      r1, [r4]                 @ 0223CA14 001094e5
    add      r1, r1, #0x700           @ 0223CA18 071c81e2
    strh     r0, [r1, #0xe0]          @ 0223CA1C b00ec1e1
    ldr      r1, [r4]                 @ 0223CA20 001094e5
    add      r1, r1, #0x700           @ 0223CA24 071c81e2
    ldrh     r2, [r1, #0xe4]          @ 0223CA28 b42ed1e1
    strh     r2, [r1, #0xe2]          @ 0223CA2C b22ec1e1
    ldr      r3, [r4]                 @ 0223CA30 003094e5
    add      r1, r3, #0x700           @ 0223CA34 071c83e2
    ldrsh    r2, [r1, #0xde]          @ 0223CA38 fe2dd1e1
    cmp      r2, #0                   @ 0223CA3C 000052e3
    blt      sub_0223CA7C             @ 0223CA40 0d0000ba
    cmp      r2, #2                   @ 0223CA44 020052e3
    bne      loc_0223CA70             @ 0223CA48 0800001a
    ldrh     r2, [r1, #0xe2]          @ 0223CA4C b22ed1e1
    tst      r2, #8                   @ 0223CA50 080012e3
    beq      loc_0223CA70             @ 0223CA54 0500000a
    sub      r2, r0, #1               @ 0223CA58 012040e2
    strh     r2, [r1, #0xde]          @ 0223CA5C be2dc1e1
    ldr      r1, [r4]                 @ 0223CA60 001094e5
    add      r1, r1, #0x700           @ 0223CA64 071c81e2
    strh     r0, [r1, #0xe0]          @ 0223CA68 b00ec1e1
    b        sub_0223CA7C             @ 0223CA6C 020000ea
loc_0223CA70:
    add      r0, r3, #0x700           @ 0223CA70 070c83e2
    mov      r1, #7                   @ 0223CA74 0710a0e3
    strh     r1, [r0, #0xe0]          @ 0223CA78 b01ec0e1

@ ======================================================================
@ sub_0223CA7C  [arm]  addr=0x0223CA7C size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223CA7C:
    .arm
    mov      r7, #0                   @ 0223CA7C 0070a0e3
    mov      r6, r7                   @ 0223CA80 0760a0e1

@ ======================================================================
@ sub_0223CA84  [arm]  addr=0x0223CA84 size=0x104  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223CA84
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223CA84:
    .arm
    mov      r0, r6                   @ 0223CA84 0600a0e1
    bl       sub_020AD3BC             @ 0223CA88 4bc2f9eb
    cmp      r0, #0                   @ 0223CA8C 000050e3
    addne    r0, r7, #1               @ 0223CA90 01008712
    lslne    r0, r0, #0x10            @ 0223CA94 0008a011
    asrne    r7, r0, #0x10            @ 0223CA98 4078a011
    add      r0, r6, #1               @ 0223CA9C 010086e2
    lsl      r0, r0, #0x10            @ 0223CAA0 0008a0e1
    asr      r6, r0, #0x10            @ 0223CAA4 4068a0e1
    cmp      r6, #0x18                @ 0223CAA8 180056e3
    blt      sub_0223CA84             @ 0223CAAC f4ffffba
    cmp      r7, #0                   @ 0223CAB0 000057e3
    ldreq    r0, [r4]                 @ 0223CAB4 00009405
    addeq    r0, r0, #0x700           @ 0223CAB8 070c8002
    ldrsheq  r1, [r0, #0xde]          @ 0223CABC fe1dd001
    cmpeq    r1, #2                   @ 0223CAC0 02005103
    bne      loc_0223CAE0             @ 0223CAC4 0500001a
    mvn      r1, #0                   @ 0223CAC8 0010e0e3
    strh     r1, [r0, #0xde]          @ 0223CACC be1dc0e1
    ldr      r0, [r4]                 @ 0223CAD0 000094e5
    mov      r1, #0                   @ 0223CAD4 0010a0e3
    add      r0, r0, #0x700           @ 0223CAD8 070c80e2
    strh     r1, [r0, #0xe0]          @ 0223CADC b01ec0e1
loc_0223CAE0:
    ldr      r0, [pc, #0x98]          @ 0223CAE0 98009fe5
    ldrb     r0, [r0, r5]             @ 0223CAE4 0500d0e7
    cmp      r0, #1                   @ 0223CAE8 010050e3
    bne      loc_0223CB4C             @ 0223CAEC 1600001a
    ldr      r1, [r4]                 @ 0223CAF0 001094e5
    add      r0, r1, #0x700           @ 0223CAF4 070c81e2
    ldrsh    r0, [r0, #0xde]          @ 0223CAF8 fe0dd0e1
    cmp      r0, #3                   @ 0223CAFC 030050e3
    cmpne    r0, #6                   @ 0223CB00 06005013
    bne      loc_0223CB24             @ 0223CB04 0600001a
    add      r0, r1, #0x700           @ 0223CB08 070c81e2
    mvn      r1, #0                   @ 0223CB0C 0010e0e3
    strh     r1, [r0, #0xde]          @ 0223CB10 be1dc0e1
    ldr      r0, [r4]                 @ 0223CB14 000094e5
    mov      r1, #0                   @ 0223CB18 0010a0e3
    add      r0, r0, #0x700           @ 0223CB1C 070c80e2
    strh     r1, [r0, #0xe0]          @ 0223CB20 b01ec0e1
loc_0223CB24:
    ldr      r0, [r4]                 @ 0223CB24 000094e5
    add      r0, r0, #0x700           @ 0223CB28 070c80e2
    ldrh     r1, [r0, #0xe2]          @ 0223CB2C b21ed0e1
    orr      r1, r1, #4               @ 0223CB30 041081e3
    strh     r1, [r0, #0xe2]          @ 0223CB34 b21ec0e1
    ldr      r0, [r4]                 @ 0223CB38 000094e5
    add      r0, r0, #0x700           @ 0223CB3C 070c80e2
    ldrh     r1, [r0, #0xe2]          @ 0223CB40 b21ed0e1
    orr      r1, r1, #0x10            @ 0223CB44 101081e3
    strh     r1, [r0, #0xe2]          @ 0223CB48 b21ec0e1
loc_0223CB4C:
    ldr      r0, [pc, #0x30]          @ 0223CB4C 30009fe5
    ldr      r0, [r0]                 @ 0223CB50 000090e5
    cmp      r0, #0                   @ 0223CB54 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 0223CB58 f880bd08
    ldr      r0, [r4]                 @ 0223CB5C 000094e5
    add      r0, r0, #0x700           @ 0223CB60 070c80e2
    ldrsh    r1, [r0, #0xde]          @ 0223CB64 fe1dd0e1
    cmp      r1, #5                   @ 0223CB68 050051e3
    moveq    r1, #1                   @ 0223CB6C 0110a003
    strheq   r1, [r0, #0xde]          @ 0223CB70 be1dc001
    pop      {r3, r4, r5, r6, r7, pc} @ 0223CB74 f880bde8
    .word    0x0225F900          @ 0223CB78
    .word    0x0225FBDC          @ 0223CB7C
    .word    0x0225FBF0          @ 0223CB80
    .word    0x0225FB10          @ 0223CB84

@ ======================================================================
@ sub_0223CB88  [arm]  addr=0x0223CB88 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0223CB88:
    .arm
    ldr      r2, [pc, #0x18]          @ 0223CB88 18209fe5
    ldr      r1, [r2]                 @ 0223CB8C 001092e5
    add      r1, r1, #0x700           @ 0223CB90 071c81e2
    strh     r0, [r1, #0xe2]          @ 0223CB94 b20ec1e1
    ldr      r1, [r2]                 @ 0223CB98 001092e5
    add      r1, r1, #0x700           @ 0223CB9C 071c81e2
    strh     r0, [r1, #0xe4]          @ 0223CBA0 b40ec1e1
    bx       lr                       @ 0223CBA4 1eff2fe1
    .word    0x0225F900          @ 0223CBA8

@ ======================================================================
@ sub_0223CBAC  [arm]  addr=0x0223CBAC size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223CBAC:
    .arm
    ldr      r0, [pc, #0xc]           @ 0223CBAC 0c009fe5
    ldr      r0, [r0]                 @ 0223CBB0 000090e5
    add      r0, r0, #0x700           @ 0223CBB4 070c80e2
    ldrh     r0, [r0, #0xe2]          @ 0223CBB8 b20ed0e1
    bx       lr                       @ 0223CBBC 1eff2fe1
    .word    0x0225F900          @ 0223CBC0
    .word    0xE59F0018          @ 0223CBC4
    .word    0xE5900000          @ 0223CBC8
    .word    0xE2800C07          @ 0223CBCC
    .word    0xE1D00DFA          @ 0223CBD0
    .word    0xE3500000          @ 0223CBD4
    .word    0x13A00001          @ 0223CBD8
    .word    0x03A00000          @ 0223CBDC
    .word    0xE12FFF1E          @ 0223CBE0
    .word    0x0225F900          @ 0223CBE4

@ ======================================================================
@ sub_0223CBE8  [arm]  addr=0x0223CBE8 size=0xF4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223CBE8:
    .arm
    push     {r4, r5, lr}             @ 0223CBE8 30402de9
    sub      sp, sp, #0xc             @ 0223CBEC 0cd04de2
    ldr      r4, [pc, #0xa4]          @ 0223CBF0 a4409fe5
    ldr      r1, [r4]                 @ 0223CBF4 001094e5
    add      r0, r1, #0x700           @ 0223CBF8 070c81e2
    ldrsh    r0, [r0, #0xda]          @ 0223CBFC fa0dd0e1
    cmp      r0, #3                   @ 0223CC00 030050e3
    addne    sp, sp, #0xc             @ 0223CC04 0cd08d12
    movne    r0, #0                   @ 0223CC08 0000a013
    popne    {r4, r5, pc}             @ 0223CC0C 3080bd18
    add      r0, r1, #0x358           @ 0223CC10 d60f81e2
    mov      r5, #0                   @ 0223CC14 0050a0e3
    mov      r1, r5                   @ 0223CC18 0510a0e1
    add      r0, r0, #0x400           @ 0223CC1C 010b80e2
    bl       sub_020CA964             @ 0223CC20 4f37faeb
    ldr      r0, [r4]                 @ 0223CC24 000094e5
    mov      r1, r5                   @ 0223CC28 0510a0e1
    add      r0, r0, #0x35c           @ 0223CC2C d70f80e2
    add      r0, r0, #0x400           @ 0223CC30 010b80e2
    bl       sub_020CA964             @ 0223CC34 4a37faeb
    ldr      r0, [r4]                 @ 0223CC38 000094e5
    add      r0, r0, #0xb20           @ 0223CC3C b20e80e2
    bl       sub_020892D0             @ 0223CC40 a231f9eb
    mov      r0, #0x20                @ 0223CC44 2000a0e3
    str      r0, [sp]                 @ 0223CC48 00008de5
    stmib    sp, {r0, r5}             @ 0223CC4C 21008de9
    mov      r0, r5                   @ 0223CC50 0500a0e1
    mov      r1, r5                   @ 0223CC54 0510a0e1
    mov      r2, r5                   @ 0223CC58 0520a0e1
    mov      r3, r5                   @ 0223CC5C 0530a0e1
    bl       gfx_draw_clipped         @ 0223CC60 2302f9eb
    ldr      r1, [r4]                 @ 0223CC64 001094e5
    mov      r0, #1                   @ 0223CC68 0100a0e3
    add      r1, r1, #0x700           @ 0223CC6C 071c81e2
    strh     r0, [r1, #0xde]          @ 0223CC70 be0dc1e1
    ldr      r1, [r4]                 @ 0223CC74 001094e5
    mov      r2, #4                   @ 0223CC78 0420a0e3
    add      r1, r1, #0x700           @ 0223CC7C 071c81e2
    ldrsh    r3, [r1, #0xde]          @ 0223CC80 fe3dd1e1
    strh     r3, [r1, #0xe0]          @ 0223CC84 b03ec1e1
    ldr      r1, [r4]                 @ 0223CC88 001094e5
    add      r1, r1, #0x700           @ 0223CC8C 071c81e2
    strh     r2, [r1, #0xda]          @ 0223CC90 ba2dc1e1
    add      sp, sp, #0xc             @ 0223CC94 0cd08de2
    pop      {r4, r5, pc}             @ 0223CC98 3080bde8
    .word    0x0225F900          @ 0223CC9C
    .word    0xE59F0018          @ 0223CCA0
    .word    0xE5900000          @ 0223CCA4
    .word    0xE2800C07          @ 0223CCA8
    .word    0xE1D01DFA          @ 0223CCAC
    .word    0xE3510000          @ 0223CCB0
    .word    0x13E00000          @ 0223CCB4
    .word    0x01D00EF0          @ 0223CCB8
    .word    0xE12FFF1E          @ 0223CCBC
    .word    0x0225F900          @ 0223CCC0
    .word    0xE59F100C          @ 0223CCC4
    .word    0xE5911000          @ 0223CCC8
    .word    0xE2811C07          @ 0223CCCC
    .word    0xE1C10DBE          @ 0223CCD0
    .word    0xE12FFF1E          @ 0223CCD4
    .word    0x0225F900          @ 0223CCD8

@ ======================================================================
@ sub_0223CCDC  [arm]  addr=0x0223CCDC size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223CCDC:
    .arm
    push     {r3, r4, r5, lr}         @ 0223CCDC 38402de9
    ldr      r5, [pc, #0x78]          @ 0223CCE0 78509fe5
    mov      r4, #0                   @ 0223CCE4 0040a0e3
    ldr      r0, [r5]                 @ 0223CCE8 000095e5
    mov      r1, #0x100               @ 0223CCEC 011ca0e3
    add      r0, r0, #0x700           @ 0223CCF0 070c80e2
    strh     r1, [r0, #0xd8]          @ 0223CCF4 b81dc0e1
    ldr      r1, [r5]                 @ 0223CCF8 001095e5
    mov      r0, r4                   @ 0223CCFC 0400a0e1
    add      r1, r1, #0x700           @ 0223CD00 071c81e2
    strh     r4, [r1, #0xe6]          @ 0223CD04 b64ec1e1
    ldr      r2, [r5]                 @ 0223CD08 002095e5
    mov      r1, #0xe                 @ 0223CD0C 0e10a0e3
    add      r2, r2, #0x324           @ 0223CD10 c92f82e2
    add      r2, r2, #0x400           @ 0223CD14 012b82e2
    bl       sub_020CA784             @ 0223CD18 9936faeb
    ldr      r3, [pc, #0x40]          @ 0223CD1C 40309fe5 | ptr 0x0225F304

@ ======================================================================
@ sub_0223CD20  [arm]  addr=0x0223CD20 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223CD20
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223CD20:
    .arm
    lsl      r2, r4, #1               @ 0223CD20 8420a0e1
    ldr      r0, [r5]                 @ 0223CD24 000095e5
    ldr      r1, [r3, r2, lsl #2]     @ 0223CD28 021193e7
    add      r0, r0, r4, lsl #3       @ 0223CD2C 840180e0
    str      r1, [r0, #0x760]         @ 0223CD30 601780e5
    add      r2, r3, r2, lsl #2       @ 0223CD34 022183e0
    add      r0, r4, #1               @ 0223CD38 010084e2
    ldr      r1, [r5]                 @ 0223CD3C 001095e5
    lsl      r0, r0, #0x10            @ 0223CD40 0008a0e1
    add      r1, r1, r4, lsl #3       @ 0223CD44 841181e0
    ldr      r2, [r2, #4]             @ 0223CD48 042092e5
    asr      r4, r0, #0x10            @ 0223CD4C 4048a0e1
    str      r2, [r1, #0x764]         @ 0223CD50 642781e5
    cmp      r4, #0xf                 @ 0223CD54 0f0054e3
    blt      sub_0223CD20             @ 0223CD58 f0ffffba
    pop      {r3, r4, r5, pc}         @ 0223CD5C 3880bde8
    .word    0x0225F900          @ 0223CD60
    .word    0x0225F304          @ 0223CD64

@ ======================================================================
@ sub_0223CD68  [arm]  addr=0x0223CD68 size=0x84  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223CD68:
    .arm
    push     {r4, r5, lr}             @ 0223CD68 30402de9
    sub      sp, sp, #0xc             @ 0223CD6C 0cd04de2
    ldr      r5, [pc, #0xe8]          @ 0223CD70 e8509fe5
    mov      r4, #0                   @ 0223CD74 0040a0e3
    ldr      r1, [r5]                 @ 0223CD78 001095e5
    mov      r0, r4                   @ 0223CD7C 0400a0e1
    add      r1, r1, #0x324           @ 0223CD80 c91f81e2
    add      r2, r1, #0x400           @ 0223CD84 012b81e2
    mov      r1, #0xe                 @ 0223CD88 0e10a0e3
    bl       sub_020CA888             @ 0223CD8C bd36faeb
    ldr      r1, [r5]                 @ 0223CD90 001095e5
    ldrb     r0, [r1, #0xbbc]         @ 0223CD94 bc0bd1e5
    cmp      r0, #0                   @ 0223CD98 000050e3
    beq      loc_0223CDE0             @ 0223CD9C 0f00000a
    add      r0, r1, #0xb20           @ 0223CDA0 b20e81e2
    bl       sub_020892D0             @ 0223CDA4 4931f9eb
    ldr      r0, [r5]                 @ 0223CDA8 000095e5
    add      r0, r0, #0xb20           @ 0223CDAC b20e80e2
    bl       sub_02089218             @ 0223CDB0 1831f9eb
    ldr      r1, [r5]                 @ 0223CDB4 001095e5
    mov      r0, #0x20                @ 0223CDB8 2000a0e3
    strb     r4, [r1, #0xbbc]         @ 0223CDBC bc4bc1e5
    str      r0, [sp]                 @ 0223CDC0 00008de5
    str      r0, [sp, #4]             @ 0223CDC4 04008de5
    mov      r0, r4                   @ 0223CDC8 0400a0e1
    mov      r1, r4                   @ 0223CDCC 0410a0e1
    mov      r2, r4                   @ 0223CDD0 0420a0e1
    mov      r3, r4                   @ 0223CDD4 0430a0e1
    str      r4, [sp, #8]             @ 0223CDD8 08408de5
    bl       gfx_draw_clipped         @ 0223CDDC c401f9eb
loc_0223CDE0:
    ldr      r4, [pc, #0x7c]          @ 0223CDE0 7c409fe5 | ptr 0x0225F304
    ldr      r1, [pc, #0x74]          @ 0223CDE4 74109fe5
    mov      r5, #0                   @ 0223CDE8 0050a0e3

@ ======================================================================
@ sub_0223CDEC  [arm]  addr=0x0223CDEC size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223CDEC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223CDEC:
    .arm
    lsl      r3, r5, #1               @ 0223CDEC 8530a0e1
    ldr      r0, [r1]                 @ 0223CDF0 000091e5
    ldr      r2, [r4, r3, lsl #2]     @ 0223CDF4 032194e7
    add      r0, r0, r5, lsl #3       @ 0223CDF8 850180e0
    str      r2, [r0, #0x760]         @ 0223CDFC 602780e5
    add      r3, r4, r3, lsl #2       @ 0223CE00 033184e0
    add      r0, r5, #1               @ 0223CE04 010085e2
    ldr      r2, [r1]                 @ 0223CE08 002091e5
    lsl      r0, r0, #0x10            @ 0223CE0C 0008a0e1
    add      r2, r2, r5, lsl #3       @ 0223CE10 852182e0
    ldr      r3, [r3, #4]             @ 0223CE14 043093e5
    asr      r5, r0, #0x10            @ 0223CE18 4058a0e1
    str      r3, [r2, #0x764]         @ 0223CE1C 643782e5
    cmp      r5, #0xf                 @ 0223CE20 0f0055e3
    blt      sub_0223CDEC             @ 0223CE24 f0ffffba
    ldr      r1, [pc, #0x30]          @ 0223CE28 30109fe5
    mov      r3, #0x100               @ 0223CE2C 013ca0e3
    ldr      r0, [r1]                 @ 0223CE30 000091e5
    mov      r2, #0                   @ 0223CE34 0020a0e3
    add      r0, r0, #0x700           @ 0223CE38 070c80e2
    strh     r3, [r0, #0xd8]          @ 0223CE3C b83dc0e1
    ldr      r0, [r1]                 @ 0223CE40 000091e5
    add      r0, r0, #0x700           @ 0223CE44 070c80e2
    strh     r2, [r0, #0xe6]          @ 0223CE48 b62ec0e1
    ldr      r0, [r1]                 @ 0223CE4C 000091e5
    add      r0, r0, #0x700           @ 0223CE50 070c80e2
    strh     r2, [r0, #0xda]          @ 0223CE54 ba2dc0e1
    add      sp, sp, #0xc             @ 0223CE58 0cd08de2
    pop      {r4, r5, pc}             @ 0223CE5C 3080bde8
    .word    0x0225F900          @ 0223CE60
    .word    0x0225F304          @ 0223CE64

@ ======================================================================
@ sub_0223CE68  [arm]  addr=0x0223CE68 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223CEDC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223CE68:
    .arm
    push     {r4, lr}                 @ 0223CE68 10402de9
    mov      r4, r1                   @ 0223CE6C 0140a0e1
    cmp      r0, #7                   @ 0223CE70 070050e3
    bne      loc_0223CE84             @ 0223CE74 0200001a
    ldr      r2, [pc, #0x58]          @ 0223CE78 58209fe5
    mov      r1, #2                   @ 0223CE7C 0210a0e3
    b        loc_0223CE8C             @ 0223CE80 010000ea
loc_0223CE84:
    ldr      r2, [pc, #0x4c]          @ 0223CE84 4c209fe5
    mov      r1, #0                   @ 0223CE88 0010a0e3
loc_0223CE8C:
    ldr      r2, [r2]                 @ 0223CE8C 002092e5
    add      r2, r2, #0x324           @ 0223CE90 c92f82e2
    add      r2, r2, #0x400           @ 0223CE94 012b82e2
    add      r0, r2, r0, lsl #2       @ 0223CE98 000182e0
    bl       sub_020CA930             @ 0223CE9C a336faeb
    cmp      r4, #7                   @ 0223CEA0 070054e3
    bne      loc_0223CEB4             @ 0223CEA4 0200001a
    ldr      r0, [pc, #0x28]          @ 0223CEA8 28009fe5
    mov      r1, #3                   @ 0223CEAC 0310a0e3
    b        loc_0223CEBC             @ 0223CEB0 010000ea
loc_0223CEB4:
    ldr      r0, [pc, #0x1c]          @ 0223CEB4 1c009fe5
    mov      r1, #1                   @ 0223CEB8 0110a0e3
loc_0223CEBC:
    ldr      r0, [r0]                 @ 0223CEBC 000090e5
    add      r0, r0, #0x324           @ 0223CEC0 c90f80e2
    add      r0, r0, #0x400           @ 0223CEC4 010b80e2
    add      r0, r0, r4, lsl #2       @ 0223CEC8 040180e0
    bl       sub_020CA930             @ 0223CECC 9736faeb
    bl       sub_0223CEDC             @ 0223CED0 010000eb
    pop      {r4, pc}                 @ 0223CED4 1080bde8
    .word    0x0225F900          @ 0223CED8

@ ======================================================================
@ sub_0223CEDC  [arm]  addr=0x0223CEDC size=0x18C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223EEFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223CEDC:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0223CEDC f0402de9
    sub      sp, sp, #0x5c            @ 0223CEE0 5cd04de2
    ldr      ip, [pc, #0x170]         @ 0223CEE4 70c19fe5 | ptr 0x0225EE78
    add      r4, sp, #0x1c            @ 0223CEE8 1c408de2
    ldm      ip!, {r0, r1, r2, r3}    @ 0223CEEC 0f00bce8
    mov      r5, r4                   @ 0223CEF0 0450a0e1
    stm      r4!, {r0, r1, r2, r3}    @ 0223CEF4 0f00a4e8
    ldm      ip!, {r0, r1, r2, r3}    @ 0223CEF8 0f00bce8
    stm      r4!, {r0, r1, r2, r3}    @ 0223CEFC 0f00a4e8
    ldm      ip!, {r0, r1, r2, r3}    @ 0223CF00 0f00bce8
    stm      r4!, {r0, r1, r2, r3}    @ 0223CF04 0f00a4e8
    ldm      ip, {r0, r1, r2, r3}     @ 0223CF08 0f009ce8
    ldr      r6, [pc, #0x14c]         @ 0223CF0C 4c619fe5
    stm      r4, {r0, r1, r2, r3}     @ 0223CF10 0f0084e8
    ldr      r0, [r6]                 @ 0223CF14 000096e5
    add      r0, r0, #0xb20           @ 0223CF18 b20e80e2
    bl       sub_020892D0             @ 0223CF1C eb30f9eb
    ldr      r0, [r6]                 @ 0223CF20 000096e5
    add      r0, r0, #0x700           @ 0223CF24 070c80e2
    ldrsh    r1, [r0, #0xe0]          @ 0223CF28 f01ed0e1
    cmp      r1, #7                   @ 0223CF2C 070051e3
    bne      loc_0223CFB4             @ 0223CF30 1f00001a
    ldrsh    r0, [r0, #0xde]          @ 0223CF34 fe0dd0e1
    add      r0, r0, #0xa             @ 0223CF38 0a0080e2
    lsl      r0, r0, #0x10            @ 0223CF3C 0008a0e1
    asr      r0, r0, #0x10            @ 0223CF40 4008a0e1
    bl       sub_0223EEFC             @ 0223CF44 ec0700eb
    add      r4, sp, #8               @ 0223CF48 08408de2
    mov      r1, r0                   @ 0223CF4C 0010a0e1
    mov      r0, r4                   @ 0223CF50 0400a0e1
    bl       strcpy                   @ 0223CF54 3877f7eb
    ldr      r6, [r6]                 @ 0223CF58 006096e5
    mov      r0, r4                   @ 0223CF5C 0400a0e1
    add      r1, r6, #0x700           @ 0223CF60 071c86e2
    ldrsh    r1, [r1, #0xe0]          @ 0223CF64 f01ed1e1
    lsl      r1, r1, #1               @ 0223CF68 8110a0e1
    add      r1, r1, #1               @ 0223CF6C 011081e2
    ldr      r7, [r5, r1, lsl #2]     @ 0223CF70 017195e7
    bl       memcpy_0201AD98          @ 0223CF74 8777f7eb
    add      r1, r6, #0x700           @ 0223CF78 071c86e2
    ldrsh    ip, [r1, #0xe0]          @ 0223CF7C f0ced1e1
    mvn      r1, #0                   @ 0223CF80 0010e0e3
    mov      r2, r7                   @ 0223CF84 0720a0e1
    lsl      ip, ip, #1               @ 0223CF88 8cc0a0e1
    ldr      r5, [r5, ip, lsl #2]     @ 0223CF8C 0c5195e7
    mov      r3, #0                   @ 0223CF90 0030a0e3
    stm      sp, {r1, r4}             @ 0223CF94 12008de8
    sub      r1, r5, r0, lsl #1       @ 0223CF98 801045e0
    add      r0, r6, #0xb20           @ 0223CF9C b20e86e2
    bl       sub_0208927C             @ 0223CFA0 b530f9eb
    add      r0, r6, #0xb20           @ 0223CFA4 b20e86e2
    bl       sub_020892A4             @ 0223CFA8 bd30f9eb
    add      sp, sp, #0x5c            @ 0223CFAC 5cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 0223CFB0 f080bde8
loc_0223CFB4:
    ldr      r0, [pc, #0xa8]          @ 0223CFB4 a8009fe5
    ldr      r0, [r0]                 @ 0223CFB8 000090e5
    cmp      r0, #0                   @ 0223CFBC 000050e3
    beq      loc_0223CFD4             @ 0223CFC0 0300000a
    cmp      r1, #5                   @ 0223CFC4 050051e3
    bne      loc_0223CFD4             @ 0223CFC8 0100001a
    mov      r0, #0x23                @ 0223CFCC 2300a0e3
    b        loc_0223CFE0             @ 0223CFD0 020000ea
loc_0223CFD4:
    add      r0, r1, #0xa             @ 0223CFD4 0a0081e2
    lsl      r0, r0, #0x10            @ 0223CFD8 0008a0e1
    asr      r0, r0, #0x10            @ 0223CFDC 4008a0e1
loc_0223CFE0:
    bl       sub_0223EEFC             @ 0223CFE0 c50700eb
    mov      r1, r0                   @ 0223CFE4 0010a0e1
    add      r0, sp, #8               @ 0223CFE8 08008de2
    bl       strcpy                   @ 0223CFEC 1277f7eb
    ldr      r0, [pc, #0x68]          @ 0223CFF0 68009fe5
    add      r4, sp, #8               @ 0223CFF4 08408de2
    ldr      r6, [r0]                 @ 0223CFF8 006090e5
    add      r5, sp, #0x1c            @ 0223CFFC 1c508de2
    add      r0, r6, #0x700           @ 0223D000 070c86e2
    ldrsh    r1, [r0, #0xe0]          @ 0223D004 f01ed0e1
    mov      r0, r4                   @ 0223D008 0400a0e1
    lsl      r1, r1, #1               @ 0223D00C 8110a0e1
    add      r1, r1, #1               @ 0223D010 011081e2
    ldr      r7, [r5, r1, lsl #2]     @ 0223D014 017195e7
    bl       memcpy_0201AD98          @ 0223D018 5e77f7eb
    add      r1, r6, #0x700           @ 0223D01C 071c86e2
    ldrsh    r3, [r1, #0xe0]          @ 0223D020 f03ed1e1
    mvn      r1, #0                   @ 0223D024 0010e0e3
    mov      r2, r7                   @ 0223D028 0720a0e1
    lsl      r3, r3, #1               @ 0223D02C 8330a0e1
    ldr      r5, [r5, r3, lsl #2]     @ 0223D030 035195e7
    mov      r3, #0                   @ 0223D034 0030a0e3
    str      r1, [sp]                 @ 0223D038 00108de5
    sub      r1, r5, r0, lsl #1       @ 0223D03C 801045e0
    add      r0, r6, #0xb20           @ 0223D040 b20e86e2
    str      r4, [sp, #4]             @ 0223D044 04408de5
    bl       sub_0208927C             @ 0223D048 8b30f9eb
    add      r0, r6, #0xb20           @ 0223D04C b20e86e2
    bl       sub_020892A4             @ 0223D050 9330f9eb
    add      sp, sp, #0x5c            @ 0223D054 5cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 0223D058 f080bde8
    .word    0x0225EE78          @ 0223D05C
    .word    0x0225F900          @ 0223D060
    .word    0x0225FB10          @ 0223D064

@ ======================================================================
@ sub_0223D068  [arm]  addr=0x0223D068 size=0xFC6  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223D068:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0223D068 f04f2de9
    sub      sp, sp, #0x14c           @ 0223D06C 53df4de2
    ldr      r8, [pc, #0xf90]         @ 0223D070 908f9fe5 | ptr 0x0225EEB8
    add      r7, sp, #0x98            @ 0223D074 98708de2
    mov      r6, #0                   @ 0223D078 0060a0e3
    mov      r4, #0xb                 @ 0223D07C 0b40a0e3
loc_0223D080:
    ldm      r8!, {r0, r1, r2, r3}    @ 0223D080 0f00b8e8
    stm      r7!, {r0, r1, r2, r3}    @ 0223D084 0f00a7e8
    subs     r4, r4, #1               @ 0223D088 014054e2
    ldr      r5, [pc, #0xf78]         @ 0223D08C 785f9fe5
    bne      loc_0223D080             @ 0223D090 faffff1a
    ldr      r0, [r8]                 @ 0223D094 000098e5
    ldr      r4, [pc, #0xf70]         @ 0223D098 704f9fe5 | ptr 0x0225EE40
    add      r3, sp, #0xc             @ 0223D09C 0c308de2
    str      r0, [r7]                 @ 0223D0A0 000087e5
    mov      fp, #1                   @ 0223D0A4 01b0a0e3
    mov      r2, #0xe                 @ 0223D0A8 0e20a0e3
loc_0223D0AC:
    ldrh     r0, [r4, #2]             @ 0223D0AC b200d4e1
    ldrh     r1, [r4], #4             @ 0223D0B0 b410d4e0
    subs     r2, r2, #1               @ 0223D0B4 012052e2
    strh     r0, [r3, #2]             @ 0223D0B8 b200c3e1
    strh     r1, [r3], #4             @ 0223D0BC b410c3e0
    mov      r7, #0x20                @ 0223D0C0 2070a0e3
    bne      loc_0223D0AC             @ 0223D0C4 f8ffff1a
    ldr      r0, [r5]                 @ 0223D0C8 000095e5
    add      r1, r0, #0x700           @ 0223D0CC 071c80e2
    ldrsh    r2, [r1, #0xda]          @ 0223D0D0 fa2dd1e1
    cmp      r2, #0                   @ 0223D0D4 000052e3
    addeq    sp, sp, #0x14c           @ 0223D0D8 53df8d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223D0DC f08fbd08
    cmp      r2, #5                   @ 0223D0E0 050052e3
    addls    pc, pc, r2, lsl #2       @ 0223D0E4 02f18f90
    b        loc_0223E40C             @ 0223D0E8 c70400ea
    .word    0xEA0004C6          @ 0223D0EC
    .word    0xEA000003          @ 0223D0F0
    .word    0xEA000098          @ 0223D0F4
    .word    0xEA0000A4          @ 0223D0F8
    .word    0xEA000485          @ 0223D0FC
    .word    0xEA00049C          @ 0223D100
    .word    0xE2800C01          @ 0223D104
    .word    0xE1C0BAB8          @ 0223D108
    .word    0xE5950000          @ 0223D10C
    .word    0xE2800C07          @ 0223D110
    .word    0xE1D00DFE          @ 0223D114
    .word    0xE3500000          @ 0223D118
    .word    0xBA000006          @ 0223D11C
    .word    0xE28D2098          @ 0223D120
    .thumb
loc_0223D124:
    lsls     r0, r0, #2               @ 0223D124 8000
    b        loc_0223D22A             @ 0223D126 80e0
    .word    0xE7921100          @ 0223D128
    .word    0xE2800001          @ 0223D12C
    .word    0xE58D10EC          @ 0223D130
    .word    0xE7920100          @ 0223D134
    .word    0xE58D00F0          @ 0223D138
    .word    0xE3A0A000          @ 0223D13C
    .word    0xE28D8074          @ 0223D140
    .word    0xE28D7098          @ 0223D144
    .word    0xE3E04000          @ 0223D148
    .word    0xE5951000          @ 0223D14C
    .word    0xE081010A          @ 0223D150
    .word    0xE5900724          @ 0223D154
    .word    0xE1500004          @ 0223D158
    .word    0x1A000022          @ 0223D15C
    .word    0xE35A0007          @ 0223D160
    .word    0x1A000003          @ 0223D164
    .word    0xE2810C07          @ 0223D168
    .word    0xE1D00DFE          @ 0223D16C
    .word    0xE3500000          @ 0223D170
    .word    0xBA00001C          @ 0223D174
    .word    0xE5951000          @ 0223D178
    .word    0xE08A908A          @ 0223D17C
    .word    0xE2810C07          @ 0223D180
    .word    0xE081218A          @ 0223D184
    .word    0xE1D03DF8          @ 0223D188
    .word    0xE5920760          @ 0223D18C
    .word    0xE0871109          @ 0223D190
    .word    0xE0830000          @ 0223D194
    .word    0xE58D0000          @ 0223D198
    .word    0xE5922764          @ 0223D19C
    .word    0xE1A00008          @ 0223D1A0
    .word    0xE58D2004          @ 0223D1A4
    .word    0xE5911008          @ 0223D1A8
    .word    0xE1A0200B          @ 0223D1AC
    .word    0xE2811020          @ 0223D1B0
    .word    0xE1A03006          @ 0223D1B4
    .word    0xE20110FF          @ 0223D1B8
    .word    0xEBFA357A          @ 0223D1BC
    .word    0xE88D0140          @ 0223D1C0
    .word    0xE5950000          @ 0223D1C4
    .word    0xE0872109          @ 0223D1C8
    .word    0xE5923004          @ 0223D1CC
    .word    0xE2800FC9          @ 0223D1D0
    .word    0xE2800B01          @ 0223D1D4
    .word    0xE7971109          @ 0223D1D8
    .word    0xE080010A          @ 0223D1DC
    .word    0xE1A02006          @ 0223D1E0
    .word    0xE20330FF          @ 0223D1E4
    .word    0xEBFA3579          @ 0223D1E8
    .word    0xE28A0001          @ 0223D1EC
    .word    0xE1A00800          @ 0223D1F0
    .word    0xE1A0A840          @ 0223D1F4
    .word    0xE35A000F          @ 0223D1F8
    .word    0xE59F9E08          @ 0223D1FC
    .word    0xBAFFFFD1          @ 0223D200
    .word    0xE5990000          @ 0223D204
    .word    0xE3A08003          @ 0223D208
    .word    0xE2800C07          @ 0223D20C
    .word    0xE1D01DFA          @ 0223D210
    .word    0xE3A07002          @ 0223D214
    .word    0xE3A0A000          @ 0223D218
    .word    0xE2811001          @ 0223D21C
    .word    0xE1C01DBA          @ 0223D220
    .word    0xE5991000          @ 0223D224
    .hword   0x0C07              @ 0223D228
loc_0223D22A:
    b        loc_0223D730             @ 0223D22A 81e2
    .word    0xE1D00EF0          @ 0223D22C
    .word    0xE150000A          @ 0223D230
    .word    0x1A000007          @ 0223D234
    .word    0xE2810FC9          @ 0223D238
    .word    0xE35A0007          @ 0223D23C
    .word    0xE2800B01          @ 0223D240
    .word    0x1A000001          @ 0223D244
    .word    0xE1A01008          @ 0223D248
    .word    0xEA000008          @ 0223D24C
    .word    0xE3A01001          @ 0223D250
    .word    0xEA000006          @ 0223D254
    .word    0xE2810FC9          @ 0223D258
    .word    0xE35A0007          @ 0223D25C
    .word    0xE2800B01          @ 0223D260
    .word    0x1A000001          @ 0223D264
    .word    0xE1A01007          @ 0223D268
    .word    0xEA000000          @ 0223D26C
    .word    0xE1A01006          @ 0223D270
    .word    0xE080010A          @ 0223D274
    .word    0xEBFA35AC          @ 0223D278
    .word    0xE28A0001          @ 0223D27C
    .word    0xE1A00800          @ 0223D280
    .word    0xE1A0A840          @ 0223D284
    .word    0xE35A0008          @ 0223D288
    .word    0xE3A0B003          @ 0223D28C
    .word    0xE3A04001          @ 0223D290
    .word    0xBAFFFFE2          @ 0223D294
    .word    0xE5990000          @ 0223D298
    .word    0xE1A01006          @ 0223D29C
    .word    0xE2800FD6          @ 0223D2A0
    .word    0xE2800B01          @ 0223D2A4
    .word    0xEBFA35AD          @ 0223D2A8
    .word    0xE5990000          @ 0223D2AC
    .word    0xE1A01006          @ 0223D2B0
    .word    0xE2800FD7          @ 0223D2B4
    .word    0xE2800B01          @ 0223D2B8
    .word    0xEBFA35A8          @ 0223D2BC
    .word    0xE5991000          @ 0223D2C0
    .word    0xE28D7044          @ 0223D2C4
    .word    0xE5C14BBC          @ 0223D2C8
    .word    0xE1A00007          @ 0223D2CC
    .word    0xE1A01006          @ 0223D2D0
    .word    0xE3A02030          @ 0223D2D4
    .word    0xEBF72B2A          @ 0223D2D8
    .word    0xE5990000          @ 0223D2DC
    .word    0xE3A02020          @ 0223D2E0
    .word    0xE1CD26B4          @ 0223D2E4
    .word    0xE3A02018          @ 0223D2E8
    .word    0xE1A01007          @ 0223D2EC
    .word    0xE2800EB2          @ 0223D2F0
    .word    0xE58DB058          @ 0223D2F4
    .word    0xE58D6044          @ 0223D2F8
    .word    0xE58D6048          @ 0223D2FC
    .word    0xE58D604C          @ 0223D300
    .word    0xE58D4050          @ 0223D304
    .word    0xE58D4060          @ 0223D308
    .word    0xE1CD26B6          @ 0223D30C
    .word    0xE58D6054          @ 0223D310
    .word    0xE58D605C          @ 0223D314
    .word    0xE1CD66B8          @ 0223D318
    .word    0xE1CD66BA          @ 0223D31C
    .word    0xE1CD66BC          @ 0223D320
    .word    0xEBF92ECC          @ 0223D324
    .word    0xE5990000          @ 0223D328
    .word    0xE3A01C01          @ 0223D32C
    .word    0xE2800C07          @ 0223D330
    .word    0xE1C01DB8          @ 0223D334
    .word    0xEB002219          @ 0223D338
    .word    0xE3500000          @ 0223D33C
    .word    0x1A000431          @ 0223D340
    .word    0xE5990000          @ 0223D344
    .word    0xE2800C07          @ 0223D348
    .word    0xE1D01EB2          @ 0223D34C
    .word    0xE3811008          @ 0223D350
    .word    0xE1C01EB2          @ 0223D354
    .word    0xEA00042B          @ 0223D358
    .word    0xE1D10DF8          @ 0223D35C
    .word    0xE2400010          @ 0223D360
    .word    0xE1C10DB8          @ 0223D364
    .word    0xE5950000          @ 0223D368
    .word    0xE2800C07          @ 0223D36C
    .word    0xE1D01DF8          @ 0223D370
    .word    0xE3510000          @ 0223D374
    .word    0x1A000423          @ 0223D378
    .word    0xE1D01DFA          @ 0223D37C
    .word    0xE2811001          @ 0223D380
    .word    0xE1C01DBA          @ 0223D384
    .word    0xEBFFFED3          @ 0223D388
    .word    0xEA00041E          @ 0223D38C
    .word    0xE2800C01          @ 0223D390
    .word    0xE1C0BAB8          @ 0223D394
    .word    0xE5950000          @ 0223D398
    .word    0xE3A09000          @ 0223D39C
    .word    0xE2800C07          @ 0223D3A0
    .word    0xE1C09EB6          @ 0223D3A4
    .word    0xE5958000          @ 0223D3A8
    .word    0xE1A02007          @ 0223D3AC
    .word    0xE2880C07          @ 0223D3B0
    .word    0xE1D04EF0          @ 0223D3B4
    .word    0xE1A03007          @ 0223D3B8
    .word    0xE58D9000          @ 0223D3BC
    .word    0xE58D9004          @ 0223D3C0
    .word    0xE5981764          @ 0223D3C4
    .word    0xE1D00DF8          @ 0223D3C8
    .word    0xE5988760          @ 0223D3CC
    .word    0xE0411000          @ 0223D3D0
    .word    0xE1A00808          @ 0223D3D4
    .word    0xE1A01801          @ 0223D3D8
    .word    0xE1A00840          @ 0223D3DC
    .word    0xE1A01841          @ 0223D3E0
    .word    0xEB0007EE          @ 0223D3E4
    .word    0xE3500000          @ 0223D3E8
    .word    0x0A000005          @ 0223D3EC
    .word    0xE5952000          @ 0223D3F0
    .word    0xE1A01009          @ 0223D3F4
    .word    0xE2820C07          @ 0223D3F8
    .word    0xE1D00EF0          @ 0223D3FC
    .word    0xE3500000          @ 0223D400
    .word    0xEA000071          @ 0223D404
    .word    0xE5953000          @ 0223D408
    .word    0xE1A02007          @ 0223D40C
    .word    0xE58D9000          @ 0223D410
    .word    0xE58D9004          @ 0223D414
    .word    0xE2830C07          @ 0223D418
    .word    0xE1D00DF8          @ 0223D41C
    .word    0xE593176C          @ 0223D420
    .word    0xE5933768          @ 0223D424
    .word    0xE0811000          @ 0223D428
    .word    0xE1A00803          @ 0223D42C
    .word    0xE1A01801          @ 0223D430
    .word    0xE1A03007          @ 0223D434
    .word    0xE1A00840          @ 0223D438
    .word    0xE1A01841          @ 0223D43C
    .word    0xEB0007D7          @ 0223D440
    .word    0xE3500000          @ 0223D444
    .word    0x0A000005          @ 0223D448
    .word    0xE5952000          @ 0223D44C
    .word    0xE3A01001          @ 0223D450
    .word    0xE2820C07          @ 0223D454
    .word    0xE1D00EF0          @ 0223D458
    .word    0xE3500001          @ 0223D45C
    .word    0xEA00005A          @ 0223D460
    .word    0xE5951000          @ 0223D464
    .word    0xE1A02007          @ 0223D468
    .word    0xE58D9000          @ 0223D46C
    .word    0xE58D9004          @ 0223D470
    .word    0xE2810C07          @ 0223D474
    .word    0xE1D00DF8          @ 0223D478
    .word    0xE5913770          @ 0223D47C
    .word    0xE5911774          @ 0223D480
    .word    0xE0830000          @ 0223D484
    .word    0xE1A00800          @ 0223D488
    .word    0xE1A01801          @ 0223D48C
    .word    0xE1A03007          @ 0223D490
    .word    0xE1A00840          @ 0223D494
    .word    0xE1A01841          @ 0223D498
    .word    0xEB0007C0          @ 0223D49C
    .word    0xE3500000          @ 0223D4A0
    .word    0x0A000005          @ 0223D4A4
    .word    0xE5952000          @ 0223D4A8
    .word    0xE3A01002          @ 0223D4AC
    .word    0xE2820C07          @ 0223D4B0
    .word    0xE1D00EF0          @ 0223D4B4
    .word    0xE3500002          @ 0223D4B8
    .word    0xEA000043          @ 0223D4BC
    .word    0xE5951000          @ 0223D4C0
    .word    0xE1A02007          @ 0223D4C4
    .word    0xE58D9000          @ 0223D4C8
    .word    0xE58D9004          @ 0223D4CC
    .word    0xE2810C07          @ 0223D4D0
    .word    0xE1D00DF8          @ 0223D4D4
    .word    0xE5913778          @ 0223D4D8
    .word    0xE591177C          @ 0223D4DC
    .word    0xE0430000          @ 0223D4E0
    .word    0xE1A00800          @ 0223D4E4
    .word    0xE1A01801          @ 0223D4E8
    .word    0xE1A03007          @ 0223D4EC
    .word    0xE1A00840          @ 0223D4F0
    .word    0xE1A01841          @ 0223D4F4
    .word    0xEB0007A9          @ 0223D4F8
    .word    0xE3500000          @ 0223D4FC
    .word    0x0A000005          @ 0223D500
    .word    0xE5952000          @ 0223D504
    .word    0xE3A01003          @ 0223D508
    .word    0xE2820C07          @ 0223D50C
    .word    0xE1D00EF0          @ 0223D510
    .word    0xE3500003          @ 0223D514
    .word    0xEA00002C          @ 0223D518
    .word    0xE5953000          @ 0223D51C
    .word    0xE1A02007          @ 0223D520
    .word    0xE58D9000          @ 0223D524
    .word    0xE58D9004          @ 0223D528
    .word    0xE2830C07          @ 0223D52C
    .word    0xE1D00DF8          @ 0223D530
    .word    0xE5931784          @ 0223D534
    .word    0xE5933780          @ 0223D538
    .word    0xE0411000          @ 0223D53C
    .word    0xE1A00803          @ 0223D540
    .word    0xE1A01801          @ 0223D544
    .word    0xE1A03007          @ 0223D548
    .word    0xE1A00840          @ 0223D54C
    .word    0xE1A01841          @ 0223D550
    .word    0xEB000792          @ 0223D554
    .word    0xE3500000          @ 0223D558
    .word    0x0A000005          @ 0223D55C
    .word    0xE5952000          @ 0223D560
    .word    0xE3A01004          @ 0223D564
    .word    0xE2820C07          @ 0223D568
    .word    0xE1D00EF0          @ 0223D56C
    .word    0xE3500004          @ 0223D570
    .word    0xEA000015          @ 0223D574
    .word    0xE5953000          @ 0223D578
    .word    0xE1A02007          @ 0223D57C
    .word    0xE58D9000          @ 0223D580
    .word    0xE58D9004          @ 0223D584
    .word    0xE2830C07          @ 0223D588
    .word    0xE1D00DF8          @ 0223D58C
    .word    0xE593178C          @ 0223D590
    .word    0xE5933788          @ 0223D594
    .word    0xE0811000          @ 0223D598
    .word    0xE1A00803          @ 0223D59C
    .word    0xE1A01801          @ 0223D5A0
    .word    0xE1A03007          @ 0223D5A4
    .word    0xE1A00840          @ 0223D5A8
    .word    0xE1A01841          @ 0223D5AC
    .word    0xEB00077B          @ 0223D5B0
    .word    0xE3500000          @ 0223D5B4
    .word    0x0A00000A          @ 0223D5B8
    .word    0xE5952000          @ 0223D5BC
    .word    0xE3A01005          @ 0223D5C0
    .word    0xE2820C07          @ 0223D5C4
    .word    0xE1D00EF0          @ 0223D5C8
    .word    0xE3500005          @ 0223D5CC
    .word    0x02890001          @ 0223D5D0
    .word    0x01A00800          @ 0223D5D4
    .word    0x01A09840          @ 0223D5D8
    .word    0xE2820C07          @ 0223D5DC
    .word    0xE1C01EB0          @ 0223D5E0
    .word    0xEA000035          @ 0223D5E4
    .word    0xE5951000          @ 0223D5E8
    .word    0xE1A02007          @ 0223D5EC
    .word    0xE58D9000          @ 0223D5F0
    .word    0xE58D9004          @ 0223D5F4
    .word    0xE5910798          @ 0223D5F8
loc_0223D5FC:
    asrs     r4, r3, #0x1e            @ 0223D5FC 9c17
    b        loc_0223D124             @ 0223D5FE 91e5
    .word    0xE1A00800          @ 0223D600
    .word    0xE1A01801          @ 0223D604
    .word    0xE1A03007          @ 0223D608
    .word    0xE1A00840          @ 0223D60C
    .word    0xE1A01841          @ 0223D610
    .word    0xEB000762          @ 0223D614
    .word    0xE3500000          @ 0223D618
    .word    0x0A00000C          @ 0223D61C
    .word    0xE5953000          @ 0223D620
    .word    0xE3A01007          @ 0223D624
    .word    0xE2830C07          @ 0223D628
    .word    0xE1D02DFE          @ 0223D62C
    .word    0xE3520000          @ 0223D630
    .word    0xBA000021          @ 0223D634
    .word    0xE1D00EF0          @ 0223D638
    .word    0xE3500007          @ 0223D63C
    .word    0x02890001          @ 0223D640
    .word    0x01A00800          @ 0223D644
    .word    0x01A09840          @ 0223D648
    .word    0xE2830C07          @ 0223D64C
    .word    0xEAFFFFE2          @ 0223D650
    .word    0xE5951000          @ 0223D654
    .word    0xE1A02007          @ 0223D658
    .word    0xE58D9000          @ 0223D65C
    .word    0xE58D9004          @ 0223D660
    .word    0xE2810C07          @ 0223D664
    .word    0xE1D00DF8          @ 0223D668
    .word    0xE5913790          @ 0223D66C
    .word    0xE5911794          @ 0223D670
    .word    0xE0430000          @ 0223D674
    .word    0xE1A00800          @ 0223D678
    .word    0xE1A01801          @ 0223D67C
    .word    0xE1A03007          @ 0223D680
    .word    0xE1A00840          @ 0223D684
    .word    0xE1A01841          @ 0223D688
    .word    0xE3A07006          @ 0223D68C
    .word    0xEB000743          @ 0223D690
    .word    0xE3500000          @ 0223D694
    .word    0x0A000008          @ 0223D698
    .word    0xE5951000          @ 0223D69C
    .word    0xE2810C07          @ 0223D6A0
    .word    0xE1D00EF0          @ 0223D6A4
    .word    0xE3500006          @ 0223D6A8
    .word    0x02890001          @ 0223D6AC
    .word    0x01A00800          @ 0223D6B0
    .word    0x01A09840          @ 0223D6B4
    .word    0xE2810C07          @ 0223D6B8
    .word    0xE1C07EB0          @ 0223D6BC
    .word    0xE59F7944          @ 0223D6C0
    .word    0xE3A08002          @ 0223D6C4
    .word    0xE5970000          @ 0223D6C8
    .word    0xE2800C07          @ 0223D6CC
    .word    0xE1D01EF0          @ 0223D6D0
    .word    0xE1510004          @ 0223D6D4
    .word    0x0A000003          @ 0223D6D8
    .word    0xE1A00004          @ 0223D6DC
    .word    0xEBFFFDE0          @ 0223D6E0
    .word    0xE3A00000          @ 0223D6E4
loc_0223D6E8:
    subs     r2, #0xb9                @ 0223D6E8 b93a
    .hword   0xEBF9              @ 0223D6EA
    .word    0xE5972000          @ 0223D6EC
    .word    0xE88D0140          @ 0223D6F0
    .word    0xE2820C07          @ 0223D6F4
    .word    0xE5923760          @ 0223D6F8
    .word    0xE1D01DF8          @ 0223D6FC
    .word    0xE5922764          @ 0223D700
    .word    0xE1A00803          @ 0223D704
    .word    0xE0421001          @ 0223D708
    .word    0xE1A01801          @ 0223D70C
    .word    0xE3A02020          @ 0223D710
    .word    0xE1A03002          @ 0223D714
    .word    0xE1A00840          @ 0223D718
    .word    0xE1A01841          @ 0223D71C
    .word    0xEB00071F          @ 0223D720
    .word    0xE3500000          @ 0223D724
    .word    0x0A000006          @ 0223D728
    .word    0xE5970000          @ 0223D72C
loc_0223D730:
    asrs     r1, r0, #0x20            @ 0223D730 0110
    b        loc_0223DE76             @ 0223D732 a0e3
    .word    0xE2800C07          @ 0223D734
    .word    0xE1C01EB6          @ 0223D738
    .word    0xE5970000          @ 0223D73C
    .word    0xE2800C01          @ 0223D740
loc_0223D744:
    ldr      r0, [r7, #0x28]          @ 0223D744 b86a
    b        loc_0223DACA             @ 0223D746 c0e1
    .word    0xE5972000          @ 0223D748
    .word    0xE3A00002          @ 0223D74C
    .word    0xE58D6000          @ 0223D750
    .word    0xE58D0004          @ 0223D754
    .word    0xE2820C07          @ 0223D758
    .word    0xE5923768          @ 0223D75C
    .word    0xE1D01DF8          @ 0223D760
    .word    0xE592276C          @ 0223D764
    .word    0xE1A00803          @ 0223D768
    .word    0xE0821001          @ 0223D76C
    .word    0xE1A01801          @ 0223D770
    .word    0xE3A02020          @ 0223D774
    .word    0xE1A03002          @ 0223D778
    .word    0xE1A00840          @ 0223D77C
    .word    0xE1A01841          @ 0223D780
    .word    0xEB000706          @ 0223D784
    .word    0xE3500000          @ 0223D788
    .word    0x0A000006          @ 0223D78C
    .word    0xE5970000          @ 0223D790
    .word    0xE3A01001          @ 0223D794
    .word    0xE2800C07          @ 0223D798
    .word    0xE1C01EB6          @ 0223D79C
    .word    0xE5970000          @ 0223D7A0
    .word    0xE2800C01          @ 0223D7A4
    .word    0xE1C06AB8          @ 0223D7A8
    .word    0xE5972000          @ 0223D7AC
    .word    0xE3A00002          @ 0223D7B0
    .word    0xE58D6000          @ 0223D7B4
    .word    0xE58D0004          @ 0223D7B8
    .word    0xE2820C07          @ 0223D7BC
    .word    0xE5921774          @ 0223D7C0
    .word    0xE1D00DF8          @ 0223D7C4
    .word    0xE5922770          @ 0223D7C8
    .word    0xE1A01801          @ 0223D7CC
    .word    0xE0820000          @ 0223D7D0
    .word    0xE1A00800          @ 0223D7D4
    .word    0xE3A02020          @ 0223D7D8
    .word    0xE1A03002          @ 0223D7DC
    .word    0xE1A00840          @ 0223D7E0
    .word    0xE1A01841          @ 0223D7E4
    .word    0xEB0006ED          @ 0223D7E8
    .word    0xE3500000          @ 0223D7EC
    .word    0x0A000006          @ 0223D7F0
    .word    0xE5970000          @ 0223D7F4
    .word    0xE3A01001          @ 0223D7F8
    .word    0xE2800C07          @ 0223D7FC
    .word    0xE1C01EB6          @ 0223D800
    .word    0xE5970000          @ 0223D804
    .word    0xE2800C01          @ 0223D808
    .word    0xE1C06AB8          @ 0223D80C
    .word    0xE5972000          @ 0223D810
    .word    0xE3A00002          @ 0223D814
    .word    0xE58D6000          @ 0223D818
    .word    0xE58D0004          @ 0223D81C
    .word    0xE2820C07          @ 0223D820
    .word    0xE592177C          @ 0223D824
    .word    0xE1D00DF8          @ 0223D828
    .word    0xE5922778          @ 0223D82C
    .word    0xE1A01801          @ 0223D830
    .word    0xE0420000          @ 0223D834
    .word    0xE1A00800          @ 0223D838
    .word    0xE3A02020          @ 0223D83C
    .word    0xE1A03002          @ 0223D840
    .word    0xE1A00840          @ 0223D844
    .word    0xE1A01841          @ 0223D848
    .word    0xEB0006D4          @ 0223D84C
    .word    0xE3500000          @ 0223D850
    .word    0x0A000006          @ 0223D854
    .word    0xE5970000          @ 0223D858
    .word    0xE3A01001          @ 0223D85C
    .word    0xE2800C07          @ 0223D860
    .word    0xE1C01EB6          @ 0223D864
    .word    0xE5970000          @ 0223D868
    .word    0xE2800C01          @ 0223D86C
    .word    0xE1C06AB8          @ 0223D870
    .word    0xE5972000          @ 0223D874
    .word    0xE3A00002          @ 0223D878
    .word    0xE58D6000          @ 0223D87C
    .word    0xE58D0004          @ 0223D880
    .word    0xE2820C07          @ 0223D884
    .word    0xE5923780          @ 0223D888
    .word    0xE1D01DF8          @ 0223D88C
    .word    0xE5922784          @ 0223D890
    .word    0xE1A00803          @ 0223D894
    .word    0xE0421001          @ 0223D898
    .word    0xE1A01801          @ 0223D89C
    .word    0xE3A02020          @ 0223D8A0
    .word    0xE1A03002          @ 0223D8A4
    .word    0xE1A00840          @ 0223D8A8
    .word    0xE1A01841          @ 0223D8AC
    .word    0xEB0006BB          @ 0223D8B0
    .word    0xE3500000          @ 0223D8B4
    .word    0x0A000006          @ 0223D8B8
    .word    0xE5970000          @ 0223D8BC
    .word    0xE3A01001          @ 0223D8C0
    .word    0xE2800C07          @ 0223D8C4
    .word    0xE1C01EB6          @ 0223D8C8
    .word    0xE5970000          @ 0223D8CC
    .word    0xE2800C01          @ 0223D8D0
    .word    0xE1C06AB8          @ 0223D8D4
    .word    0xE5972000          @ 0223D8D8
    .word    0xE3A00002          @ 0223D8DC
    .word    0xE58D6000          @ 0223D8E0
    .word    0xE58D0004          @ 0223D8E4
    .word    0xE2820C07          @ 0223D8E8
    .word    0xE5923788          @ 0223D8EC
    .word    0xE1D01DF8          @ 0223D8F0
    .word    0xE592278C          @ 0223D8F4
    .word    0xE1A00803          @ 0223D8F8
    .word    0xE0821001          @ 0223D8FC
    .word    0xE1A01801          @ 0223D900
    .word    0xE3A02020          @ 0223D904
    .word    0xE1A03002          @ 0223D908
    .word    0xE1A00840          @ 0223D90C
    .word    0xE1A01841          @ 0223D910
    .word    0xEB0006A2          @ 0223D914
    .word    0xE3500000          @ 0223D918
    .word    0x0A000006          @ 0223D91C
    .word    0xE5970000          @ 0223D920
    .word    0xE3A01001          @ 0223D924
    .word    0xE2800C07          @ 0223D928
    .word    0xE1C01EB6          @ 0223D92C
    .word    0xE5970000          @ 0223D930
    .word    0xE2800C01          @ 0223D934
    .word    0xE1C06AB8          @ 0223D938
    .word    0xE5971000          @ 0223D93C
    .word    0xE3A02020          @ 0223D940
    .word    0xE58D6000          @ 0223D944
    .word    0xE3A00002          @ 0223D948
    .word    0xE58D0004          @ 0223D94C
    .word    0xE5910798          @ 0223D950
    .word    0xE591179C          @ 0223D954
    .word    0xE1A00800          @ 0223D958
    .word    0xE1A01801          @ 0223D95C
    .word    0xE1A03002          @ 0223D960
    .word    0xE1A00840          @ 0223D964
    .word    0xE1A01841          @ 0223D968
    .word    0xEB00068C          @ 0223D96C
    .word    0xE3500000          @ 0223D970
    .word    0x0A000006          @ 0223D974
    .word    0xE5970000          @ 0223D978
    .word    0xE3A01001          @ 0223D97C
    .word    0xE2800C07          @ 0223D980
    .word    0xE1C01EB6          @ 0223D984
    .word    0xE5970000          @ 0223D988
    .word    0xE2800C01          @ 0223D98C
    .word    0xE1C06AB8          @ 0223D990
    .word    0xE5972000          @ 0223D994
    .word    0xE3A00002          @ 0223D998
    .word    0xE58D6000          @ 0223D99C
    .word    0xE58D0004          @ 0223D9A0
    .word    0xE2820C07          @ 0223D9A4
    .word    0xE5921794          @ 0223D9A8
    .word    0xE1D00DF8          @ 0223D9AC
    .word    0xE5922790          @ 0223D9B0
    .word    0xE1A01801          @ 0223D9B4
    .word    0xE0420000          @ 0223D9B8
    .word    0xE1A00800          @ 0223D9BC
    .word    0xE3A02020          @ 0223D9C0
    .word    0xE1A03002          @ 0223D9C4
    .word    0xE1A00840          @ 0223D9C8
    .word    0xE1A01841          @ 0223D9CC
    .word    0xEB000673          @ 0223D9D0
    .word    0xE3500000          @ 0223D9D4
    .word    0x0A000006          @ 0223D9D8
    .word    0xE5970000          @ 0223D9DC
    .word    0xE3A01001          @ 0223D9E0
    .word    0xE2800C07          @ 0223D9E4
    .word    0xE1C01EB6          @ 0223D9E8
    .word    0xE5970000          @ 0223D9EC
    .word    0xE2800C01          @ 0223D9F0
    .word    0xE1C06AB8          @ 0223D9F4
    .word    0xE5970000          @ 0223D9F8
    .word    0xE59F4610          @ 0223D9FC
    .word    0xE2800C07          @ 0223DA00
    .word    0xE1D00EF0          @ 0223DA04
    .word    0xE3A08003          @ 0223DA08
    .word    0xE3A0B002          @ 0223DA0C
    .word    0xE3500007          @ 0223DA10
    .word    0xE3A0A001          @ 0223DA14
    .word    0x908FF100          @ 0223DA18
    .word    0xEA000164          @ 0223DA1C
    .word    0xEA000006          @ 0223DA20
    .word    0xEA000038          @ 0223DA24
    .word    0xEA00009E          @ 0223DA28
    .word    0xEA00006A          @ 0223DA2C
    .word    0xEA0000C9          @ 0223DA30
    .word    0xEA0000E7          @ 0223DA34
    .word    0xEA000109          @ 0223DA38
    .word    0xEA00012D          @ 0223DA3C
    .word    0xEBF8F25E          @ 0223DA40
    .word    0xE3100040          @ 0223DA44
    .word    0x0A00000A          @ 0223DA48
    .word    0xE5970000          @ 0223DA4C
    .word    0xE3A01004          @ 0223DA50
    .word    0xE2800C07          @ 0223DA54
    .word    0xE1C01EB0          @ 0223DA58
    .word    0xE5971000          @ 0223DA5C
    .word    0xE1A00006          @ 0223DA60
    .word    0xE2811C07          @ 0223DA64
    .word    0xE1D11EF0          @ 0223DA68
    .word    0xEBFFFCFD          @ 0223DA6C
    .word    0xE1A00006          @ 0223DA70
    .word    0xEA00014D          @ 0223DA74
    .word    0xEBF8F250          @ 0223DA78
    .word    0xE3100080          @ 0223DA7C
    .word    0x0A00000D          @ 0223DA80
    .word    0xE5970000          @ 0223DA84
    .word    0xE2800C07          @ 0223DA88
    .word    0xE1C0AEB0          @ 0223DA8C
    .word    0xE5970000          @ 0223DA90
    .word    0xE2801C07          @ 0223DA94
    .word    0xE1D10DFE          @ 0223DA98
    .word    0xE3500000          @ 0223DA9C
    .word    0xA3A00007          @ 0223DAA0
    .word    0xA1C10EB0          @ 0223DAA4
    .word    0xE5970000          @ 0223DAA8
    .word    0xE2800C07          @ 0223DAAC
    .word    0xE1D01EF0          @ 0223DAB0
    .word    0xE1A00006          @ 0223DAB4
    .word    0xEAFFFFEB          @ 0223DAB8
    .word    0xEBF8F23F          @ 0223DABC
    .word    0xE3100020          @ 0223DAC0
    .word    0x0A000003          @ 0223DAC4
    .hword   0x0000              @ 0223DAC8
loc_0223DACA:
    b        loc_0223D5FC             @ 0223DACA 97e5
    .word    0xE2800C07          @ 0223DACC
    .word    0xE1C08EB0          @ 0223DAD0
    .word    0xEAFFFFE0          @ 0223DAD4
    .word    0xEBF8F238          @ 0223DAD8
    .word    0xE3100010          @ 0223DADC
    .word    0x0A000003          @ 0223DAE0
    .word    0xE5970000          @ 0223DAE4
    .word    0xE2800C07          @ 0223DAE8
    .word    0xE1C0BEB0          @ 0223DAEC
    .word    0xEAFFFFD9          @ 0223DAF0
    .word    0xEBF8F231          @ 0223DAF4
    .word    0xE3100001          @ 0223DAF8
    .word    0x1A000001          @ 0223DAFC
    .word    0xE3590000          @ 0223DB00
    .word    0x0A00012A          @ 0223DB04
    .word    0xEA000122          @ 0223DB08
    .word    0xE3A0A007          @ 0223DB0C
    .word    0xEBF8F22A          @ 0223DB10
    .word    0xE3100040          @ 0223DB14
    .word    0x0A000008          @ 0223DB18
    .word    0xE5970000          @ 0223DB1C
    .word    0xE2800C07          @ 0223DB20
    .word    0xE1C06EB0          @ 0223DB24
    .word    0xE5970000          @ 0223DB28
    .word    0xE2800C07          @ 0223DB2C
    .word    0xE1D01DFE          @ 0223DB30
    .word    0xE3510000          @ 0223DB34
    .word    0xA1C0AEB0          @ 0223DB38
    .word    0xEA000014          @ 0223DB3C
    .word    0xEBF8F21E          @ 0223DB40
    .word    0xE3100080          @ 0223DB44
    .word    0x0A000004          @ 0223DB48
    .word    0xE5970000          @ 0223DB4C
    .word    0xE2801C07          @ 0223DB50
    .word    0xE3A00005          @ 0223DB54
    .word    0xE1C10EB0          @ 0223DB58
    .word    0xEA00000C          @ 0223DB5C
    .word    0xEBF8F216          @ 0223DB60
loc_0223DB64:
    movs     r0, r4                   @ 0223DB64 2000
    b        loc_0223E18A             @ 0223DB66 10e3
    .word    0x0A000003          @ 0223DB68
    .word    0xE5970000          @ 0223DB6C
    .word    0xE2800C07          @ 0223DB70
    .word    0xE1C08EB0          @ 0223DB74
    .hword   0x0005              @ 0223DB78
loc_0223DB7A:
    and.w    r2, r0, pc, lsl #28      @ 0223DB7A 00ea0ff2
    .hword   0xEBF8              @ 0223DB7E
    .word    0xE3100010          @ 0223DB80
    .word    0x0A000005          @ 0223DB84
    .word    0xE5970000          @ 0223DB88
    .word    0xE2800C07          @ 0223DB8C
    .word    0xE1C0BEB0          @ 0223DB90
    .word    0xE5971000          @ 0223DB94
    .word    0xE3A00001          @ 0223DB98
    .word    0xEA000061          @ 0223DB9C
    .word    0xEBF8F206          @ 0223DBA0
    .word    0xE3100001          @ 0223DBA4
    .word    0x1A000001          @ 0223DBA8
    .word    0xE3590000          @ 0223DBAC
loc_0223DBB0:
    lsls     r7, r7, #3               @ 0223DBB0 ff00
    lsrs     r0, r0, #8               @ 0223DBB2 000a
    movs     r0, r0                   @ 0223DBB4 0000
    b        loc_0223D6E8             @ 0223DBB6 97e5
    .word    0xE2801C07          @ 0223DBB8
    .word    0xE1D10EB2          @ 0223DBBC
    .word    0xE3100001          @ 0223DBC0
    .word    0x1A000002          @ 0223DBC4
    .word    0xE1D12DFA          @ 0223DBC8
    .word    0xE3A00001          @ 0223DBCC
    .word    0xEA0000F4          @ 0223DBD0
    .word    0xE3A00003          @ 0223DBD4
    .word    0xEA0000F4          @ 0223DBD8
    .word    0xE3A08007          @ 0223DBDC
loc_0223DBE0:
    blx      #0x24343d4               @ 0223DBE0 f6f1f8eb
    lsls     r0, r0, #1               @ 0223DBE4 4000
    b        loc_0223E20A             @ 0223DBE6 10e3
    .word    0x0A000005          @ 0223DBE8
    .word    0xE5970000          @ 0223DBEC
    .word    0xE2800C07          @ 0223DBF0
    .word    0xE1C06EB0          @ 0223DBF4
    .word    0xE5971000          @ 0223DBF8
    .word    0xE3A00003          @ 0223DBFC
    .word    0xEAFFFF97          @ 0223DC00
    .word    0xEBF8F1ED          @ 0223DC04
    .word    0xE3100080          @ 0223DC08
    .word    0x0A000003          @ 0223DC0C
loc_0223DC10:
    movs     r0, r0                   @ 0223DC10 0000
    b        loc_0223D744             @ 0223DC12 97e5
    .word    0xE2800C07          @ 0223DC14
    .word    0xE1C0AEB0          @ 0223DC18
    .word    0xEA000012          @ 0223DC1C
    .word    0xEBF8F1E6          @ 0223DC20
    .word    0xE3100010          @ 0223DC24
    .word    0x0A000008          @ 0223DC28
    .word    0xE5970000          @ 0223DC2C
    .word    0xE2800C07          @ 0223DC30
    .word    0xE1C0BEB0          @ 0223DC34
    .word    0xE5970000          @ 0223DC38
    .word    0xE2800C07          @ 0223DC3C
    .word    0xE1D01DFE          @ 0223DC40
    .word    0xE3510000          @ 0223DC44
    .word    0xA1C08EB0          @ 0223DC48
    .word    0xEA000006          @ 0223DC4C
    .word    0xEBF8F1DA          @ 0223DC50
    .word    0xE3100020          @ 0223DC54
    .word    0x0A000006          @ 0223DC58
    .word    0xE5970000          @ 0223DC5C
    .word    0xE2801C07          @ 0223DC60
    .word    0xE3A00006          @ 0223DC64
    .word    0xE1C10EB0          @ 0223DC68
    .word    0xE5971000          @ 0223DC6C
    .word    0xE3A00003          @ 0223DC70
    .word    0xEA00002B          @ 0223DC74
    .word    0xEBF8F1D0          @ 0223DC78
    .word    0xE3100001          @ 0223DC7C
    .word    0x1A000001          @ 0223DC80
    .word    0xE3590000          @ 0223DC84
    .word    0x0A0000C9          @ 0223DC88
    .word    0xE5970000          @ 0223DC8C
    .word    0xE2801C07          @ 0223DC90
    .word    0xE1D10EB2          @ 0223DC94
    .word    0xE3100004          @ 0223DC98
    .word    0x1A000000          @ 0223DC9C
    .word    0xEAFFFFC8          @ 0223DCA0
    .word    0xEAFFFFCA          @ 0223DCA4
    .word    0xEBF8F1C4          @ 0223DCA8
    .word    0xE3100040          @ 0223DCAC
    .word    0x0A000005          @ 0223DCB0
    .word    0xE5970000          @ 0223DCB4
    .word    0xE2800C07          @ 0223DCB8
    .word    0xE1C06EB0          @ 0223DCBC
    .word    0xE5971000          @ 0223DCC0
    .word    0xE1A0000B          @ 0223DCC4
    .word    0xEAFFFF65          @ 0223DCC8
    .word    0xEBF8F1BB          @ 0223DCCC
    .word    0xE3100080          @ 0223DCD0
    .word    0x0A000005          @ 0223DCD4
    .word    0xE5970000          @ 0223DCD8
    .word    0xE2800C07          @ 0223DCDC
    .word    0xE1C0AEB0          @ 0223DCE0
    .word    0xE5971000          @ 0223DCE4
    .word    0xE1A0000B          @ 0223DCE8
    .word    0xEA00000D          @ 0223DCEC
    .word    0xEBF8F1B2          @ 0223DCF0
    .word    0xE3100020          @ 0223DCF4
    .word    0x0A00000B          @ 0223DCF8
    .word    0xE5970000          @ 0223DCFC
    .word    0xE2800C07          @ 0223DD00
    .word    0xE1C08EB0          @ 0223DD04
    .word    0xE5970000          @ 0223DD08
    .word    0xE2801C07          @ 0223DD0C
    .word    0xE1D10DFE          @ 0223DD10
    .word    0xE3500000          @ 0223DD14
    .word    0xA3A00007          @ 0223DD18
    .word    0xA1C10EB0          @ 0223DD1C
    .word    0xE5971000          @ 0223DD20
    .word    0xE3A00002          @ 0223DD24
    .word    0xEA000083          @ 0223DD28
    .word    0xEBF8F1A3          @ 0223DD2C
    .word    0xE3100001          @ 0223DD30
    .word    0x1A000001          @ 0223DD34
    .word    0xE3590000          @ 0223DD38
    .word    0x0A00009C          @ 0223DD3C
    .word    0xE5970000          @ 0223DD40
    .word    0xE2801C07          @ 0223DD44
    .word    0xE1D10EB2          @ 0223DD48
    .word    0xE3100008          @ 0223DD4C
    .word    0x1A000000          @ 0223DD50
    .word    0xEAFFFF9B          @ 0223DD54
    .word    0xEAFFFF9D          @ 0223DD58
    .word    0xEBF8F197          @ 0223DD5C
    .word    0xE3100080          @ 0223DD60
    .word    0x0A000005          @ 0223DD64
    .word    0xE5970000          @ 0223DD68
    .word    0xE2800C07          @ 0223DD6C
    .word    0xE1C06EB0          @ 0223DD70
    .word    0xE5971000          @ 0223DD74
    .word    0xE3A00004          @ 0223DD78
    .word    0xEAFFFF38          @ 0223DD7C
    .word    0xEBF8F18E          @ 0223DD80
    .word    0xE3100020          @ 0223DD84
    .word    0x0A000005          @ 0223DD88
    .word    0xE5970000          @ 0223DD8C
    .word    0xE2800C07          @ 0223DD90
    .word    0xE1C08EB0          @ 0223DD94
    .word    0xE5971000          @ 0223DD98
    .word    0xE3A00004          @ 0223DD9C
    .word    0xEA000065          @ 0223DDA0
    .word    0xEBF8F185          @ 0223DDA4
    .word    0xE3100010          @ 0223DDA8
    .word    0x0A000003          @ 0223DDAC
    .word    0xE5970000          @ 0223DDB0
    .word    0xE2800C07          @ 0223DDB4
    .word    0xE1C0BEB0          @ 0223DDB8
    .word    0xEAFFFFF5          @ 0223DDBC
    .word    0xEBF8F17E          @ 0223DDC0
    .word    0xE3100001          @ 0223DDC4
    .word    0x1A000001          @ 0223DDC8
    .word    0xE3590000          @ 0223DDCC
    .word    0x0A000077          @ 0223DDD0
    .word    0xEA00006F          @ 0223DDD4
    .word    0xEBF8F178          @ 0223DDD8
    .word    0xE3100040          @ 0223DDDC
    .word    0x0A000005          @ 0223DDE0
    .word    0xE5970000          @ 0223DDE4
    .word    0xE2800C07          @ 0223DDE8
    .word    0xE1C0AEB0          @ 0223DDEC
    .word    0xE5971000          @ 0223DDF0
    .word    0xE3A00005          @ 0223DDF4
    .word    0xEA00004F          @ 0223DDF8
    .word    0xEBF8F16F          @ 0223DDFC
    .word    0xE3100020          @ 0223DE00
    .word    0x0A000003          @ 0223DE04
    .word    0xE5970000          @ 0223DE08
    .word    0xE2800C07          @ 0223DE0C
    .word    0xE1C08EB0          @ 0223DE10
    .word    0xEAFFFFF5          @ 0223DE14
    .word    0xEBF8F168          @ 0223DE18
    .word    0xE3100010          @ 0223DE1C
    .word    0x0A000003          @ 0223DE20
    .word    0xE5970000          @ 0223DE24
    .word    0xE2800C07          @ 0223DE28
    .word    0xE1C0BEB0          @ 0223DE2C
    .word    0xEAFFFFEE          @ 0223DE30
    .word    0xEBF8F161          @ 0223DE34
    .word    0xE3100001          @ 0223DE38
    .word    0x1A000001          @ 0223DE3C
    .word    0xE3590000          @ 0223DE40
    .word    0x0A00005A          @ 0223DE44
    .word    0xE5970000          @ 0223DE48
    .word    0xE2801C07          @ 0223DE4C
    .word    0xE1D10EB2          @ 0223DE50
    .word    0xE3100002          @ 0223DE54
    .word    0x1A000000          @ 0223DE58
    .word    0xEAFFFF59          @ 0223DE5C
    .word    0xEAFFFF5B          @ 0223DE60
    .word    0xEBF8F155          @ 0223DE64
    .word    0xE3100040          @ 0223DE68
    .word    0x0A000005          @ 0223DE6C
    .word    0xE5970000          @ 0223DE70
    .hword   0x0C07              @ 0223DE74
loc_0223DE76:
    b        loc_0223E37A             @ 0223DE76 80e2
    .word    0xE1C06EB0          @ 0223DE78
    .word    0xE5971000          @ 0223DE7C
    .word    0xE3A00006          @ 0223DE80
    .word    0xEAFFFEF6          @ 0223DE84
    .word    0xEBF8F14C          @ 0223DE88
    .word    0xE3100080          @ 0223DE8C
    .word    0x0A000005          @ 0223DE90
    .word    0xE5970000          @ 0223DE94
    .word    0xE2800C07          @ 0223DE98
    .word    0xE1C0AEB0          @ 0223DE9C
    .word    0xE5971000          @ 0223DEA0
    .word    0xE3A00006          @ 0223DEA4
    .word    0xEA000023          @ 0223DEA8
    .word    0xEBF8F143          @ 0223DEAC
    .word    0xE3100010          @ 0223DEB0
    .word    0x0A000003          @ 0223DEB4
    .word    0xE5970000          @ 0223DEB8
    .word    0xE2800C07          @ 0223DEBC
    .word    0xE1C08EB0          @ 0223DEC0
    .word    0xEAFFFFF5          @ 0223DEC4
    .word    0xEBF8F13C          @ 0223DEC8
    .word    0xE3100001          @ 0223DECC
    .word    0x1A000001          @ 0223DED0
    .word    0xE3590000          @ 0223DED4
    .word    0x0A000035          @ 0223DED8
    .word    0xE5970000          @ 0223DEDC
    .word    0xE2801C07          @ 0223DEE0
    .word    0xE1D10EB2          @ 0223DEE4
    .word    0xE3100010          @ 0223DEE8
    .word    0x1A000000          @ 0223DEEC
    .word    0xEAFFFF34          @ 0223DEF0
    .word    0xEAFFFF36          @ 0223DEF4
    .word    0xEBF8F130          @ 0223DEF8
    .word    0xE3100040          @ 0223DEFC
    .word    0x0A000005          @ 0223DF00
    .word    0xE5970000          @ 0223DF04
    .word    0xE2800C07          @ 0223DF08
    .word    0xE1C06EB0          @ 0223DF0C
    .word    0xE5971000          @ 0223DF10
    .word    0xE3A00007          @ 0223DF14
    .word    0xEAFFFED1          @ 0223DF18
    .word    0xEBF8F127          @ 0223DF1C
    .word    0xE3100080          @ 0223DF20
    .word    0x0A000009          @ 0223DF24
    .word    0xE5970000          @ 0223DF28
    .word    0xE2800C07          @ 0223DF2C
    .word    0xE1C0AEB0          @ 0223DF30
    .word    0xE5971000          @ 0223DF34
    .word    0xE3A00007          @ 0223DF38
    .word    0xE2811C07          @ 0223DF3C
    .word    0xE1D11EF0          @ 0223DF40
    .word    0xEBFFFBC7          @ 0223DF44
    .word    0xE3A00000          @ 0223DF48
    .word    0xEA000017          @ 0223DF4C
    .word    0xEBF8F11A          @ 0223DF50
    .word    0xE3100020          @ 0223DF54
    .word    0x0A000003          @ 0223DF58
    .word    0xE5970000          @ 0223DF5C
    .word    0xE2800C07          @ 0223DF60
    .word    0xE1C08EB0          @ 0223DF64
    .word    0xEAFFFFF1          @ 0223DF68
    .word    0xEBF8F113          @ 0223DF6C
    .word    0xE3100010          @ 0223DF70
    .word    0x0A000003          @ 0223DF74
    .word    0xE5970000          @ 0223DF78
    .word    0xE2800C07          @ 0223DF7C
    .word    0xE1C0BEB0          @ 0223DF80
    .word    0xEAFFFFEA          @ 0223DF84
    .word    0xEBF8F10C          @ 0223DF88
    .word    0xE3100001          @ 0223DF8C
    .word    0x03590000          @ 0223DF90
    .word    0x0A000006          @ 0223DF94
    .word    0xE5971000          @ 0223DF98
    .word    0xE3A00001          @ 0223DF9C
    .word    0xE2811C07          @ 0223DFA0
    .word    0xE1D12DFA          @ 0223DFA4
    .word    0xE2822001          @ 0223DFA8
    .word    0xE1C12DBA          @ 0223DFAC
    .word    0xEBF93887          @ 0223DFB0
    .word    0xE5970000          @ 0223DFB4
    .word    0xE3A08020          @ 0223DFB8
    .word    0xE2801C07          @ 0223DFBC
    .word    0xE1D11EF0          @ 0223DFC0
    .word    0xE3510006          @ 0223DFC4
    .word    0x908FF101          @ 0223DFC8
    .word    0xEA000031          @ 0223DFCC
    .word    0xEA000005          @ 0223DFD0
    .word    0xEA00000F          @ 0223DFD4
    .word    0xEA00002E          @ 0223DFD8
    .word    0xEA00001A          @ 0223DFDC
    .word    0xEA000001          @ 0223DFE0
    .word    0xEA00000B          @ 0223DFE4
    .word    0xEA000017          @ 0223DFE8
    .word    0xE5941024          @ 0223DFEC
    .word    0xE5902784          @ 0223DFF0
    .word    0xE2411020          @ 0223DFF4
    .word    0xE1520001          @ 0223DFF8
    .word    0xC2421002          @ 0223DFFC
    .word    0xC5801784          @ 0223E000
    .word    0xEA000028          @ 0223E004
    .word    0x0225EEB8          @ 0223E008
    .word    0x0225F900          @ 0223E00C
    .word    0x0225EE40          @ 0223E010
    .word    0x0225F304          @ 0223E014
    .word    0xE594102C          @ 0223E018
    .word    0xE590278C          @ 0223E01C
    .word    0xE2811020          @ 0223E020
    .word    0xE1520001          @ 0223E024
    .word    0xB2821002          @ 0223E028
    .hword   0x178C              @ 0223E02C

@ ======================================================================
@ thunk_0223E02E  [thumb]  addr=0x0223E02E size=0x18  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_0223E02E:
    .thumb
    push     {r7, lr}                 @ 0223E02E 80b5
    movs     r0, #0                   @ 0223E030 0020
    b        loc_0223DB64             @ 0223E032 97e5
    .word    0xE5940024          @ 0223E034
    .word    0xE5921784          @ 0223E038
    .word    0xE1510000          @ 0223E03C
    .word    0xB2810002          @ 0223E040
    .hword   0x0784              @ 0223E044

@ ======================================================================
@ sub_0223E046  [thumb]  addr=0x0223E046 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223E046:
    .thumb
    push     {r1, r7, lr}             @ 0223E046 82b5
    movs     r5, r3                   @ 0223E048 1d00
    and.w    r0, r0, r4, ror #4       @ 0223E04A 00ea3410
    b        loc_0223DB7A             @ 0223E04E 94e5
    .word    0xE5902790          @ 0223E050
    .word    0xE2411020          @ 0223E054
    .word    0xE1520001          @ 0223E058
    .word    0xC2421002          @ 0223E05C
    .word    0xC5801790          @ 0223E060
    .word    0xE5972000          @ 0223E064
    .word    0xE5940024          @ 0223E068
    .word    0xE5921784          @ 0223E06C
    .word    0xE1510000          @ 0223E070
    .word    0xB2810002          @ 0223E074
    .hword   0x0784              @ 0223E078

@ ======================================================================
@ thunk_0223E07A  [thumb]  addr=0x0223E07A size=0x30  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_0223E07A:
    .thumb
    push     {r1, r7, lr}             @ 0223E07A 82b5
    movs     r0, #0                   @ 0223E07C 0020
    b        loc_0223DBB0             @ 0223E07E 97e5
    .word    0xE594002C          @ 0223E080
    .word    0xE592178C          @ 0223E084
    .word    0xE1510000          @ 0223E088
    .word    0xC2410002          @ 0223E08C
    .word    0xC582078C          @ 0223E090
    .word    0xEA000010          @ 0223E094
    .word    0xE5902784          @ 0223E098
    .word    0xE5941024          @ 0223E09C
    .word    0xE1520001          @ 0223E0A0
    .word    0xB2821002          @ 0223E0A4
    .hword   0x1784              @ 0223E0A8

@ ======================================================================
@ thunk_0223E0AA  [thumb]  addr=0x0223E0AA size=0x30  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_0223E0AA:
    .thumb
    push     {r7, lr}                 @ 0223E0AA 80b5
    movs     r0, #0                   @ 0223E0AC 0020
    b        loc_0223DBE0             @ 0223E0AE 97e5
    .word    0xE594002C          @ 0223E0B0
    .word    0xE592178C          @ 0223E0B4
    .word    0xE1510000          @ 0223E0B8
    .word    0xC2410002          @ 0223E0BC
    .word    0xC582078C          @ 0223E0C0
    .word    0xE5972000          @ 0223E0C4
    .word    0xE5940034          @ 0223E0C8
    .word    0xE5921790          @ 0223E0CC
    .word    0xE1510000          @ 0223E0D0
    .word    0xB2810002          @ 0223E0D4
    .hword   0x0790              @ 0223E0D8

@ ======================================================================
@ sub_0223E0DA  [thumb]  addr=0x0223E0DA size=0x7E2  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223E0DA:
    .thumb
    push     {r1, r7, lr}             @ 0223E0DA 82b5
    movs     r0, r0                   @ 0223E0DC 0000
    b        loc_0223DC10             @ 0223E0DE 97e5
    .word    0xE2801C07          @ 0223E0E0
    .word    0xE1D11EF0          @ 0223E0E4
    .word    0xE3510007          @ 0223E0E8
    .word    0x908FF101          @ 0223E0EC
    .word    0xEA00006E          @ 0223E0F0
    .word    0xEA000006          @ 0223E0F4
    .word    0xEA000010          @ 0223E0F8
    .word    0xEA000028          @ 0223E0FC
    .word    0xEA00001B          @ 0223E100
    .word    0xEA000031          @ 0223E104
    .word    0xEA00003F          @ 0223E108
    .word    0xEA00004D          @ 0223E10C
    .word    0xEA000057          @ 0223E110
    .word    0xE2800FD6          @ 0223E114
    .word    0xE8940006          @ 0223E118
    .word    0xE2800B01          @ 0223E11C
    .word    0xE2811010          @ 0223E120
    .word    0xEBFA31F0          @ 0223E124
    .word    0xE5970000          @ 0223E128
    .word    0xE8940006          @ 0223E12C
    .word    0xE2800FD7          @ 0223E130
    .word    0xE2800B01          @ 0223E134
    .word    0xE2811010          @ 0223E138
    .word    0xEA00005A          @ 0223E13C
    .word    0xE5941008          @ 0223E140
    .word    0xE2800FD6          @ 0223E144
    .word    0xE594200C          @ 0223E148
    .word    0xE2800B01          @ 0223E14C
    .word    0xE2811010          @ 0223E150
    .word    0xEBFA31E4          @ 0223E154
    .word    0xE5970000          @ 0223E158
    .word    0xE5941008          @ 0223E15C
    .word    0xE2800FD7          @ 0223E160
    .word    0xE594200C          @ 0223E164
    .word    0xE2800B01          @ 0223E168
    .word    0xE2811010          @ 0223E16C
    .word    0xEAFFFFF1          @ 0223E170
    .word    0xE594201C          @ 0223E174
    .word    0xE2800FD6          @ 0223E178
    .word    0xE5941018          @ 0223E17C
    .word    0xE2800B01          @ 0223E180
    .word    0xE2422010          @ 0223E184
    .word    0xEBFA31D7          @ 0223E188
    .word    0xE5970000          @ 0223E18C
    .word    0xE594201C          @ 0223E190
    .word    0xE5941018          @ 0223E194
    .word    0xE2800FD7          @ 0223E198
    .word    0xE2800B01          @ 0223E19C
    .word    0xEA000040          @ 0223E1A0
    .word    0xE5942014          @ 0223E1A4
    .word    0xE2800FD6          @ 0223E1A8
    .word    0xE5941010          @ 0223E1AC
    .word    0xE2800B01          @ 0223E1B0
    .word    0xE2422010          @ 0223E1B4
    .word    0xEBFA31CB          @ 0223E1B8
    .word    0xE5970000          @ 0223E1BC
    .word    0xE5942014          @ 0223E1C0
    .word    0xE2800FD7          @ 0223E1C4
    .word    0xE5941010          @ 0223E1C8
    .word    0xEAFFFFF2          @ 0223E1CC
    .word    0xE5941020          @ 0223E1D0
    .word    0xE5942024          @ 0223E1D4
    .word    0xE2800FD6          @ 0223E1D8
    .word    0xE2800B01          @ 0223E1DC
    .word    0xE2811010          @ 0223E1E0
    .word    0xE2422020          @ 0223E1E4
    .word    0xEBFA31BF          @ 0223E1E8
    .word    0xE5970000          @ 0223E1EC
    .word    0xE5941020          @ 0223E1F0
    .word    0xE5942024          @ 0223E1F4
    .word    0xE2800FD7          @ 0223E1F8
    .word    0xE2800B01          @ 0223E1FC
    .word    0xE2811010          @ 0223E200
    .word    0xE2422020          @ 0223E204
    .word    0xEAFFFFCB          @ 0223E208
    .word    0xE5941028          @ 0223E20C
    .word    0xE594202C          @ 0223E210
    .word    0xE2800FD6          @ 0223E214
    .word    0xE2800B01          @ 0223E218
    .word    0xE2811010          @ 0223E21C
    .word    0xE2822020          @ 0223E220
    .word    0xEBFA31B0          @ 0223E224
    .word    0xE5970000          @ 0223E228
    .word    0xE5941028          @ 0223E22C
    .word    0xE594202C          @ 0223E230
    .word    0xE2800FD7          @ 0223E234
    .word    0xE2800B01          @ 0223E238
    .word    0xE2811010          @ 0223E23C
    .word    0xE2822020          @ 0223E240
    .word    0xEAFFFFBC          @ 0223E244
    .word    0xE5942034          @ 0223E248
    .word    0xE2800FD6          @ 0223E24C
    .word    0xE5941030          @ 0223E250
    .word    0xE2800B01          @ 0223E254
    .word    0xE2422010          @ 0223E258
    .word    0xEBFA31A2          @ 0223E25C
    .word    0xE5970000          @ 0223E260
    .word    0xE5942034          @ 0223E264
    .word    0xE2800FD7          @ 0223E268
    .word    0xE5941030          @ 0223E26C
    .word    0xEAFFFFC9          @ 0223E270
    .word    0xE5941038          @ 0223E274
    .word    0xE594203C          @ 0223E278
    .word    0xE2800FD6          @ 0223E27C
    .word    0xE2800B01          @ 0223E280
    .word    0xE2811010          @ 0223E284
    .word    0xE2422010          @ 0223E288
    .word    0xEBFA3196          @ 0223E28C
    .word    0xE5970000          @ 0223E290
    .word    0xE5941038          @ 0223E294
    .word    0xE2800FD7          @ 0223E298
    .word    0xE594203C          @ 0223E29C
    .word    0xE2800B01          @ 0223E2A0
    .word    0xE2811010          @ 0223E2A4
    .word    0xE2422010          @ 0223E2A8
    .word    0xEBFA318E          @ 0223E2AC
    .word    0xE5971000          @ 0223E2B0
    .word    0xE2810C07          @ 0223E2B4
    .word    0xE1D00DFA          @ 0223E2B8
    .word    0xE3500004          @ 0223E2BC
    .word    0x1A000051          @ 0223E2C0
    .word    0xE2810FD6          @ 0223E2C4
    .word    0xE1A01006          @ 0223E2C8
    .word    0xE2800B01          @ 0223E2CC
    .word    0xEBFA31A3          @ 0223E2D0
    .word    0xE5970000          @ 0223E2D4
    .word    0xE1A01006          @ 0223E2D8
    .word    0xE2800FD7          @ 0223E2DC
    .word    0xE2800B01          @ 0223E2E0
    .word    0xEBFA319E          @ 0223E2E4
    .word    0xE5970000          @ 0223E2E8
    .word    0xE2800EB2          @ 0223E2EC
    .word    0xEBF92BF6          @ 0223E2F0
    .word    0xE58D8000          @ 0223E2F4
    .word    0xE58D8004          @ 0223E2F8
    .word    0xE1A00006          @ 0223E2FC
    .word    0xE1A01006          @ 0223E300
    .word    0xE1A02006          @ 0223E304
    .word    0xE1A03006          @ 0223E308
    .word    0xE58D6008          @ 0223E30C
    .word    0xEBF8FC77          @ 0223E310
    .word    0xEA00003C          @ 0223E314
    .word    0xE2800C01          @ 0223E318
    .word    0xE1C0BAB8          @ 0223E31C
    .word    0xE5951000          @ 0223E320
    .word    0xE5910764          @ 0223E324
    .word    0xE5810784          @ 0223E328
    .word    0xE5951000          @ 0223E32C
    .word    0xE591076C          @ 0223E330
    .word    0xE581078C          @ 0223E334
    .word    0xE5951000          @ 0223E338
    .word    0xE5910778          @ 0223E33C
    .word    0xE5810790          @ 0223E340
    .word    0xE5950000          @ 0223E344
    .word    0xE2800C07          @ 0223E348
    .word    0xE1D01DF8          @ 0223E34C
    .word    0xE2811010          @ 0223E350
    .word    0xE1C01DB8          @ 0223E354
    .word    0xE5950000          @ 0223E358
    .word    0xE2800C07          @ 0223E35C
    .word    0xE1D01DF8          @ 0223E360
    .word    0xE3510C01          @ 0223E364
    .word    0x01D01DFA          @ 0223E368
    .word    0x02811001          @ 0223E36C
    .word    0x01C01DBA          @ 0223E370
    .word    0xEA000024          @ 0223E374
    .hword   0x4EF0              @ 0223E378
loc_0223E37A:
    b        loc_0223E720             @ 0223E37A d1e1
    .word    0xE3540007          @ 0223E37C
    .word    0x11D13DFC          @ 0223E380
    .word    0x13A01F45          @ 0223E384
    .word    0x159F2528          @ 0223E388
    .word    0x11610183          @ 0223E38C
    .word    0x118240B1          @ 0223E390
    .word    0x1A000009          @ 0223E394
    .word    0xE1D10DFE          @ 0223E398
    .word    0xE3A02F45          @ 0223E39C
    .word    0xE59F3510          @ 0223E3A0
    .word    0xE1C10EB0          @ 0223E3A4
    .word    0xE5950000          @ 0223E3A8
    .word    0xE2801C07          @ 0223E3AC
    .word    0xE1D14DFC          @ 0223E3B0
    .word    0xE1D17EF0          @ 0223E3B4
    .word    0xE1610284          @ 0223E3B8
    .word    0xE18370B1          @ 0223E3BC
    .word    0xE2800C07          @ 0223E3C0
    .word    0xE1C06DBA          @ 0223E3C4
    .word    0xE5951000          @ 0223E3C8
    .word    0xE5D10BBC          @ 0223E3CC
    .word    0xE3500000          @ 0223E3D0
    .word    0x0A000006          @ 0223E3D4
    .word    0xE2810EB2          @ 0223E3D8
    .word    0xEBF92BBB          @ 0223E3DC
    .word    0xE5950000          @ 0223E3E0
    .word    0xE2800EB2          @ 0223E3E4
    .word    0xEBF92B8A          @ 0223E3E8
    .word    0xE5950000          @ 0223E3EC
    .word    0xE5C06BBC          @ 0223E3F0
    .word    0xE5951000          @ 0223E3F4
    .word    0xE3A00000          @ 0223E3F8
    .word    0xE2811FC9          @ 0223E3FC
    .word    0xE2812B01          @ 0223E400
    .word    0xE3A0100E          @ 0223E404
    .word    0xEBFA311E          @ 0223E408
    .arm
loc_0223E40C:
    ldr      r1, [r5]                 @ 0223E40C 001095e5
    add      r0, r1, #0x700           @ 0223E410 070c81e2
    ldrsh    r2, [r0, #0xd8]          @ 0223E414 f82dd0e1
    ldr      r3, [r1, #0x764]         @ 0223E418 643791e5
    add      r0, r1, #0x324           @ 0223E41C c90f81e2
    ldr      r1, [r1, #0x760]         @ 0223E420 601791e5
    add      r0, r0, #0x400           @ 0223E424 010b80e2
    sub      r2, r3, r2               @ 0223E428 022043e0
    bl       sub_020CA8EC             @ 0223E42C 2e31faeb
    ldr      r4, [r5]                 @ 0223E430 004095e5
    add      r1, r4, #0x700           @ 0223E434 071c84e2
    ldrsh    r2, [r1, #0xd8]          @ 0223E438 f82dd1e1
    ldr      r3, [r4, #0x76c]         @ 0223E43C 6c3794e5
    add      r0, r4, #0x328           @ 0223E440 ca0f84e2
    ldr      r1, [r4, #0x768]         @ 0223E444 681794e5
    add      r0, r0, #0x400           @ 0223E448 010b80e2
    add      r2, r3, r2               @ 0223E44C 022083e0
    bl       sub_020CA8EC             @ 0223E450 2531faeb
    ldr      r2, [r5]                 @ 0223E454 002095e5
    add      r1, r2, #0x700           @ 0223E458 071c82e2
    add      r0, r2, #0x32c           @ 0223E45C cb0f82e2
    ldr      r3, [r2, #0x770]         @ 0223E460 703792e5
    ldrsh    r1, [r1, #0xd8]          @ 0223E464 f81dd1e1
    ldr      r2, [r2, #0x774]         @ 0223E468 742792e5
    add      r0, r0, #0x400           @ 0223E46C 010b80e2
    add      r1, r3, r1               @ 0223E470 011083e0
    bl       sub_020CA8EC             @ 0223E474 1c31faeb
    ldr      r3, [r5]                 @ 0223E478 003095e5
    add      r0, r3, #0x700           @ 0223E47C 070c83e2
    ldrsh    r0, [r0, #0xd8]          @ 0223E480 f80dd0e1
    ldr      r1, [r3, #0x778]         @ 0223E484 781793e5
    ldr      r2, [r3, #0x77c]         @ 0223E488 7c2793e5
    sub      r1, r1, r0               @ 0223E48C 001041e0
    add      r0, r3, #0x730           @ 0223E490 730e83e2
    bl       sub_020CA8EC             @ 0223E494 1431faeb
    ldr      r2, [r5]                 @ 0223E498 002095e5
    add      r0, r2, #0x334           @ 0223E49C cd0f82e2
    ldr      r1, [r2, #0x780]         @ 0223E4A0 801792e5
    ldr      r3, [r2, #0x784]         @ 0223E4A4 843792e5
    add      r2, r2, #0x700           @ 0223E4A8 072c82e2
    ldrsh    r2, [r2, #0xd8]          @ 0223E4AC f82dd2e1
    add      r0, r0, #0x400           @ 0223E4B0 010b80e2
    sub      r2, r3, r2               @ 0223E4B4 022043e0
    bl       sub_020CA8EC             @ 0223E4B8 0b31faeb
    ldr      r2, [r5]                 @ 0223E4BC 002095e5
    add      r0, r2, #0x338           @ 0223E4C0 ce0f82e2
    ldr      r1, [r2, #0x788]         @ 0223E4C4 881792e5
    ldr      r3, [r2, #0x78c]         @ 0223E4C8 8c3792e5
    add      r2, r2, #0x700           @ 0223E4CC 072c82e2
    ldrsh    r2, [r2, #0xd8]          @ 0223E4D0 f82dd2e1
    add      r0, r0, #0x400           @ 0223E4D4 010b80e2
    add      r2, r3, r2               @ 0223E4D8 022083e0
    bl       sub_020CA8EC             @ 0223E4DC 0231faeb
    ldr      r2, [r5]                 @ 0223E4E0 002095e5
    add      r0, r2, #0x740           @ 0223E4E4 1d0d82e2
    ldr      r1, [r2, #0x798]         @ 0223E4E8 981792e5
    ldr      r2, [r2, #0x79c]         @ 0223E4EC 9c2792e5
    bl       sub_020CA8EC             @ 0223E4F0 fd30faeb
    ldr      r2, [r5]                 @ 0223E4F4 002095e5
    add      r1, r2, #0x700           @ 0223E4F8 071c82e2
    add      r0, r2, #0x33c           @ 0223E4FC cf0f82e2
    ldr      r3, [r2, #0x790]         @ 0223E500 903792e5
    ldrsh    r1, [r1, #0xd8]          @ 0223E504 f81dd1e1
    ldr      r2, [r2, #0x794]         @ 0223E508 942792e5
    add      r0, r0, #0x400           @ 0223E50C 010b80e2
    sub      r1, r3, r1               @ 0223E510 011043e0
    bl       sub_020CA8EC             @ 0223E514 f430faeb
    ldr      r1, [r5]                 @ 0223E518 001095e5
    add      r0, r1, #0x700           @ 0223E51C 070c81e2
    ldrh     r0, [r0, #0xe2]          @ 0223E520 b20ed0e1
    tst      r0, #1                   @ 0223E524 010010e3
    add      r0, r1, #0x344           @ 0223E528 d10f81e2
    add      r0, r0, #0x400           @ 0223E52C 010b80e2
    beq      loc_0223E564             @ 0223E530 0b00000a
    mov      r1, #1                   @ 0223E534 0110a0e3
    bl       sub_020CA964             @ 0223E538 0931faeb
    ldr      r4, [r5]                 @ 0223E53C 004095e5
    add      r1, r4, #0x700           @ 0223E540 071c84e2
    ldrsh    r2, [r1, #0xd8]          @ 0223E544 f82dd1e1
    ldr      r3, [r4, #0x76c]         @ 0223E548 6c3794e5
    add      r0, r4, #0x344           @ 0223E54C d10f84e2
    ldr      r1, [r4, #0x768]         @ 0223E550 681794e5
    add      r0, r0, #0x400           @ 0223E554 010b80e2
    add      r2, r3, r2               @ 0223E558 022083e0
    bl       sub_020CA8EC             @ 0223E55C e230faeb
    b        loc_0223E56C             @ 0223E560 010000ea
loc_0223E564:
    mov      r1, #0                   @ 0223E564 0010a0e3
    bl       sub_020CA964             @ 0223E568 fd30faeb
loc_0223E56C:
    ldr      r1, [r5]                 @ 0223E56C 001095e5
    add      r0, r1, #0x700           @ 0223E570 070c81e2
    ldrh     r0, [r0, #0xe2]          @ 0223E574 b20ed0e1
    tst      r0, #2                   @ 0223E578 020010e3
    add      r0, r1, #0x348           @ 0223E57C d20f81e2
    add      r0, r0, #0x400           @ 0223E580 010b80e2
    beq      loc_0223E5B8             @ 0223E584 0b00000a
    mov      r1, #1                   @ 0223E588 0110a0e3
    bl       sub_020CA964             @ 0223E58C f430faeb
    ldr      r4, [r5]                 @ 0223E590 004095e5
    add      r1, r4, #0x700           @ 0223E594 071c84e2
    ldrsh    r2, [r1, #0xd8]          @ 0223E598 f82dd1e1
    ldr      r3, [r4, #0x78c]         @ 0223E59C 8c3794e5
    add      r0, r4, #0x348           @ 0223E5A0 d20f84e2
    ldr      r1, [r4, #0x788]         @ 0223E5A4 881794e5
    add      r0, r0, #0x400           @ 0223E5A8 010b80e2
    add      r2, r3, r2               @ 0223E5AC 022083e0
    bl       sub_020CA8EC             @ 0223E5B0 cd30faeb
    b        loc_0223E5C0             @ 0223E5B4 010000ea
loc_0223E5B8:
    mov      r1, #0                   @ 0223E5B8 0010a0e3
    bl       sub_020CA964             @ 0223E5BC e830faeb
loc_0223E5C0:
    ldr      r1, [r5]                 @ 0223E5C0 001095e5
    add      r0, r1, #0x700           @ 0223E5C4 070c81e2
    ldrh     r0, [r0, #0xe2]          @ 0223E5C8 b20ed0e1
    tst      r0, #4                   @ 0223E5CC 040010e3
    add      r0, r1, #0x34c           @ 0223E5D0 d30f81e2
    add      r0, r0, #0x400           @ 0223E5D4 010b80e2
    beq      loc_0223E60C             @ 0223E5D8 0b00000a
    mov      r1, #1                   @ 0223E5DC 0110a0e3
    bl       sub_020CA964             @ 0223E5E0 df30faeb
    ldr      r2, [r5]                 @ 0223E5E4 002095e5
    add      r1, r2, #0x700           @ 0223E5E8 071c82e2
    add      r0, r2, #0x34c           @ 0223E5EC d30f82e2
    ldr      r3, [r2, #0x778]         @ 0223E5F0 783792e5
    ldrsh    r1, [r1, #0xd8]          @ 0223E5F4 f81dd1e1
    ldr      r2, [r2, #0x77c]         @ 0223E5F8 7c2792e5
    add      r0, r0, #0x400           @ 0223E5FC 010b80e2
    sub      r1, r3, r1               @ 0223E600 011043e0
    bl       sub_020CA8EC             @ 0223E604 b830faeb
    b        loc_0223E614             @ 0223E608 010000ea
loc_0223E60C:
    mov      r1, #0                   @ 0223E60C 0010a0e3
    bl       sub_020CA964             @ 0223E610 d330faeb
loc_0223E614:
    ldr      r1, [r5]                 @ 0223E614 001095e5
    add      r0, r1, #0x700           @ 0223E618 070c81e2
    ldrh     r0, [r0, #0xe2]          @ 0223E61C b20ed0e1
    tst      r0, #8                   @ 0223E620 080010e3
    add      r0, r1, #0x750           @ 0223E624 750e81e2
    beq      loc_0223E658             @ 0223E628 0a00000a
    mov      r1, #1                   @ 0223E62C 0110a0e3
    bl       sub_020CA964             @ 0223E630 cb30faeb
    ldr      r4, [r5]                 @ 0223E634 004095e5
    add      r0, r4, #0x700           @ 0223E638 070c84e2
    ldrsh    r1, [r0, #0xd8]          @ 0223E63C f81dd0e1
    ldr      r3, [r4, #0x770]         @ 0223E640 703794e5
    ldr      r2, [r4, #0x774]         @ 0223E644 742794e5
    add      r0, r4, #0x750           @ 0223E648 750e84e2
    add      r1, r3, r1               @ 0223E64C 011083e0
    bl       sub_020CA8EC             @ 0223E650 a530faeb
    b        loc_0223E660             @ 0223E654 010000ea
loc_0223E658:
    mov      r1, #0                   @ 0223E658 0010a0e3
    bl       sub_020CA964             @ 0223E65C c030faeb
loc_0223E660:
    ldr      r1, [r5]                 @ 0223E660 001095e5
    add      r0, r1, #0x700           @ 0223E664 070c81e2
    ldrh     r0, [r0, #0xe2]          @ 0223E668 b20ed0e1
    tst      r0, #0x10                @ 0223E66C 100010e3
    add      r0, r1, #0x354           @ 0223E670 d50f81e2
    add      r0, r0, #0x400           @ 0223E674 010b80e2
    beq      loc_0223E6AC             @ 0223E678 0b00000a
    mov      r1, #1                   @ 0223E67C 0110a0e3
    bl       sub_020CA964             @ 0223E680 b730faeb
    ldr      r2, [r5]                 @ 0223E684 002095e5
    add      r1, r2, #0x700           @ 0223E688 071c82e2
    add      r0, r2, #0x354           @ 0223E68C d50f82e2
    ldr      r3, [r2, #0x790]         @ 0223E690 903792e5
    ldrsh    r1, [r1, #0xd8]          @ 0223E694 f81dd1e1
    ldr      r2, [r2, #0x794]         @ 0223E698 942792e5
    add      r0, r0, #0x400           @ 0223E69C 010b80e2
    sub      r1, r3, r1               @ 0223E6A0 011043e0
    bl       sub_020CA8EC             @ 0223E6A4 9030faeb
    b        loc_0223E6B4             @ 0223E6A8 010000ea
loc_0223E6AC:
    mov      r1, #0                   @ 0223E6AC 0010a0e3
    bl       sub_020CA964             @ 0223E6B0 ab30faeb
loc_0223E6B4:
    ldr      r3, [r5]                 @ 0223E6B4 003095e5
    add      r0, r3, #0x700           @ 0223E6B8 070c83e2
    ldrsh    r0, [r0, #0xd8]          @ 0223E6BC f80dd0e1
    cmp      r0, #0                   @ 0223E6C0 000050e3
    bne      loc_0223E6D8             @ 0223E6C4 0300001a
    mov      r1, #0x1000              @ 0223E6C8 011aa0e3
    mov      r2, r1                   @ 0223E6CC 0120a0e1
    add      r0, r3, #0x740           @ 0223E6D0 1d0d83e2
    b        loc_0223E720             @ 0223E6D4 110000ea
loc_0223E6D8:
    cmp      r0, #0x100               @ 0223E6D8 010c50e3
    add      r0, r3, #0x740           @ 0223E6DC 1d0d83e2
    bne      loc_0223E6F0             @ 0223E6E0 0200001a
    mov      r1, #0                   @ 0223E6E4 0010a0e3
    bl       sub_020CA964             @ 0223E6E8 9d30faeb
    b        loc_0223E724             @ 0223E6EC 0c0000ea
loc_0223E6F0:
    mov      r1, #1                   @ 0223E6F0 0110a0e3
    bl       sub_020CA964             @ 0223E6F4 9a30faeb
    ldr      r2, [r5]                 @ 0223E6F8 002095e5
    add      r0, r2, #0x700           @ 0223E6FC 070c82e2
    ldrsh    r1, [r0, #0xd8]          @ 0223E700 f81dd0e1
    add      r0, r2, #0x740           @ 0223E704 1d0d82e2
    rsb      r1, r1, #0x100           @ 0223E708 011c61e2
    lsl      r2, r1, #0xc             @ 0223E70C 0126a0e1
    asr      r1, r2, #7               @ 0223E710 c213a0e1
    add      r1, r2, r1, lsr #24      @ 0223E714 211c82e0
    asr      r1, r1, #8               @ 0223E718 4114a0e1
    mov      r2, r1                   @ 0223E71C 0120a0e1
    .thumb
loc_0223E720:
    adds     r0, #0x9b                @ 0223E720 9b30
    .hword   0xEBFA              @ 0223E722
    .arm
loc_0223E724:
    ldr      r0, [r5]                 @ 0223E724 000095e5
    add      r1, r0, #0x700           @ 0223E728 071c80e2
    ldrsh    r2, [r1, #0xda]          @ 0223E72C fa2dd1e1
    cmp      r2, #3                   @ 0223E730 030052e3
    addne    sp, sp, #0x14c           @ 0223E734 53df8d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223E738 f08fbd18
    ldrsh    r2, [r1, #0xe0]          @ 0223E73C f02ed1e1
    add      r4, sp, #0xc             @ 0223E740 0c408de2
    cmp      r2, #7                   @ 0223E744 070052e3
    bne      loc_0223E808             @ 0223E748 2e00001a
    ldrsh    r1, [r1, #0xde]          @ 0223E74C fe1dd1e1
    add      r0, r0, #0x358           @ 0223E750 d60f80e2
    add      r0, r0, #0x400           @ 0223E754 010b80e2
    lsl      r1, r1, #1               @ 0223E758 8110a0e1
    add      r1, r1, #0xe             @ 0223E75C 0e1081e2
    lsl      r1, r1, #1               @ 0223E760 8110a0e1
    ldrsh    r1, [r4, r1]             @ 0223E764 f11094e1
    cmp      r1, #0                   @ 0223E768 000051e3
    bne      loc_0223E7BC             @ 0223E76C 1200001a
    mov      r1, #1                   @ 0223E770 0110a0e3
    bl       sub_020CA964             @ 0223E774 7a30faeb
    ldr      r0, [r5]                 @ 0223E778 000095e5
    mov      r1, #0                   @ 0223E77C 0010a0e3
    add      r0, r0, #0x35c           @ 0223E780 d70f80e2
    add      r0, r0, #0x400           @ 0223E784 010b80e2
    bl       sub_020CA964             @ 0223E788 7530faeb
    ldr      r2, [r5]                 @ 0223E78C 002095e5
    add      r0, r2, #0x700           @ 0223E790 070c82e2
    ldrsh    r1, [r0, #0xde]          @ 0223E794 fe1dd0e1
    add      r0, r2, #0x358           @ 0223E798 d60f82e2
    add      r0, r0, #0x400           @ 0223E79C 010b80e2
    lsl      r1, r1, #1               @ 0223E7A0 8110a0e1
    add      r1, r1, #0xf             @ 0223E7A4 0f1081e2
    lsl      r1, r1, #1               @ 0223E7A8 8110a0e1
    ldrsh    r1, [r4, r1]             @ 0223E7AC f11094e1
    bl       sub_020CA930             @ 0223E7B0 5e30faeb
    add      sp, sp, #0x14c           @ 0223E7B4 53df8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223E7B8 f08fbde8
loc_0223E7BC:
    mov      r1, #0                   @ 0223E7BC 0010a0e3
    bl       sub_020CA964             @ 0223E7C0 6730faeb
    ldr      r0, [r5]                 @ 0223E7C4 000095e5
    mov      r1, #1                   @ 0223E7C8 0110a0e3
    add      r0, r0, #0x35c           @ 0223E7CC d70f80e2
    add      r0, r0, #0x400           @ 0223E7D0 010b80e2
    bl       sub_020CA964             @ 0223E7D4 6230faeb
    ldr      r2, [r5]                 @ 0223E7D8 002095e5
    add      r0, r2, #0x700           @ 0223E7DC 070c82e2
    ldrsh    r1, [r0, #0xde]          @ 0223E7E0 fe1dd0e1
    add      r0, r2, #0x35c           @ 0223E7E4 d70f82e2
    add      r0, r0, #0x400           @ 0223E7E8 010b80e2
    lsl      r1, r1, #1               @ 0223E7EC 8110a0e1
    add      r1, r1, #0xf             @ 0223E7F0 0f1081e2
    lsl      r1, r1, #1               @ 0223E7F4 8110a0e1
    ldrsh    r1, [r4, r1]             @ 0223E7F8 f11094e1
    bl       sub_020CA930             @ 0223E7FC 4b30faeb
    add      sp, sp, #0x14c           @ 0223E800 53df8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223E804 f08fbde8
loc_0223E808:
    lsl      r1, r2, #2               @ 0223E808 0211a0e1
    ldrsh    r1, [r4, r1]             @ 0223E80C f11094e1
    add      r0, r0, #0x358           @ 0223E810 d60f80e2
    add      r0, r0, #0x400           @ 0223E814 010b80e2
    cmp      r1, #0                   @ 0223E818 000051e3
    bne      loc_0223E86C             @ 0223E81C 1200001a
    mov      r1, #1                   @ 0223E820 0110a0e3
    bl       sub_020CA964             @ 0223E824 4e30faeb
    ldr      r0, [r5]                 @ 0223E828 000095e5
    mov      r1, #0                   @ 0223E82C 0010a0e3
    add      r0, r0, #0x35c           @ 0223E830 d70f80e2
    add      r0, r0, #0x400           @ 0223E834 010b80e2
    bl       sub_020CA964             @ 0223E838 4930faeb
    ldr      r2, [r5]                 @ 0223E83C 002095e5
    add      r0, r2, #0x700           @ 0223E840 070c82e2
    ldrsh    r1, [r0, #0xe0]          @ 0223E844 f01ed0e1
    add      r0, r2, #0x358           @ 0223E848 d60f82e2
    add      r0, r0, #0x400           @ 0223E84C 010b80e2
    lsl      r1, r1, #1               @ 0223E850 8110a0e1
    add      r1, r1, #1               @ 0223E854 011081e2
    lsl      r1, r1, #1               @ 0223E858 8110a0e1
    ldrsh    r1, [r4, r1]             @ 0223E85C f11094e1
    bl       sub_020CA930             @ 0223E860 3230faeb
    add      sp, sp, #0x14c           @ 0223E864 53df8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223E868 f08fbde8
loc_0223E86C:
    mov      r1, #0                   @ 0223E86C 0010a0e3
    bl       sub_020CA964             @ 0223E870 3b30faeb
    ldr      r0, [r5]                 @ 0223E874 000095e5
    mov      r1, #1                   @ 0223E878 0110a0e3
    add      r0, r0, #0x35c           @ 0223E87C d70f80e2
    add      r0, r0, #0x400           @ 0223E880 010b80e2
    bl       sub_020CA964             @ 0223E884 3630faeb
    ldr      r2, [r5]                 @ 0223E888 002095e5
    add      r0, r2, #0x700           @ 0223E88C 070c82e2
    ldrsh    r1, [r0, #0xe0]          @ 0223E890 f01ed0e1
    add      r0, r2, #0x35c           @ 0223E894 d70f82e2
    add      r0, r0, #0x400           @ 0223E898 010b80e2
    lsl      r1, r1, #1               @ 0223E89C 8110a0e1
    add      r1, r1, #1               @ 0223E8A0 011081e2
    lsl      r1, r1, #1               @ 0223E8A4 8110a0e1
    ldrsh    r1, [r4, r1]             @ 0223E8A8 f11094e1
    bl       sub_020CA930             @ 0223E8AC 1f30faeb
    add      sp, sp, #0x14c           @ 0223E8B0 53df8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223E8B4 f08fbde8
    .word    0x0225FBDC          @ 0223E8B8

@ ======================================================================
@ sub_0223E8BC  [arm]  addr=0x0223E8BC size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 15 known site(s)
@ ======================================================================
sub_0223E8BC:
    .arm
    ldrb     r1, [r0, #0x74]          @ 0223E8BC 7410d0e5
    cmp      r1, #0                   @ 0223E8C0 000051e3
    addne    r0, r1, #8               @ 0223E8C4 08008112
    bxne     lr                       @ 0223E8C8 1eff2f11
    ldrb     r1, [r0, #0x72]          @ 0223E8CC 7210d0e5
    cmp      r1, #0                   @ 0223E8D0 000051e3
    movne    r0, #0xe                 @ 0223E8D4 0e00a013
    bxne     lr                       @ 0223E8D8 1eff2f11
    ldr      r1, [r0, #0x34]          @ 0223E8DC 341090e5
    cmp      r1, #0                   @ 0223E8E0 000051e3
    ldrbne   r0, [r0, #0x71]          @ 0223E8E4 7100d015
    moveq    r0, #0xb                 @ 0223E8E8 0b00a003
    bx       lr                       @ 0223E8EC 1eff2fe1

@ ======================================================================
@ sub_0223E8F0  [arm]  addr=0x0223E8F0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223E960
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223E8F0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0223E8F0 f8402de9
    sub      ip, r2, #1               @ 0223E8F4 01c042e2
    mov      r3, #0                   @ 0223E8F8 0030a0e3
    cmp      ip, #0                   @ 0223E8FC 00005ce3
    pople    {r3, r4, r5, r6, r7, pc} @ 0223E900 f880bdd8
    lsl      r2, ip, #0x10            @ 0223E904 0c28a0e1
    asr      r2, r2, #0x10            @ 0223E908 4228a0e1
loc_0223E90C:
    mov      r7, r2                   @ 0223E90C 0270a0e1
    cmp      r2, r3                   @ 0223E910 030052e1
    ble      sub_0223E960             @ 0223E914 110000da

@ ======================================================================
@ sub_0223E918  [arm]  addr=0x0223E918 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223E918
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223E918:
    .arm
    lsl      r6, r7, #1               @ 0223E918 8760a0e1
    add      r5, r1, r7, lsl #1       @ 0223E91C 875081e0
    ldrsh    lr, [r1, r6]             @ 0223E920 f6e091e1
    ldrsh    r4, [r5, #-2]            @ 0223E924 f24055e1
    cmp      r4, lr                   @ 0223E928 0e0054e1
    bge      loc_0223E94C             @ 0223E92C 060000aa
    strh     r4, [r1, r6]             @ 0223E930 b64081e1
    strh     lr, [r5, #-2]            @ 0223E934 b2e045e1
    add      r4, r0, r6               @ 0223E938 064080e0
    ldrsh    r5, [r0, r6]             @ 0223E93C f65090e1
    ldrsh    lr, [r4, #-2]            @ 0223E940 f2e054e1
    strh     lr, [r0, r6]             @ 0223E944 b6e080e1
    strh     r5, [r4, #-2]            @ 0223E948 b25044e1
loc_0223E94C:
    sub      lr, r7, #1               @ 0223E94C 01e047e2
    lsl      lr, lr, #0x10            @ 0223E950 0ee8a0e1
    cmp      r3, lr, asr #16          @ 0223E954 4e0853e1
    asr      r7, lr, #0x10            @ 0223E958 4e78a0e1
    blt      sub_0223E918             @ 0223E95C edffffba

@ ======================================================================
@ sub_0223E960  [arm]  addr=0x0223E960 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223E960:
    .arm
    add      r3, r3, #1               @ 0223E960 013083e2
    lsl      r3, r3, #0x10            @ 0223E964 0338a0e1
    cmp      ip, r3, asr #16          @ 0223E968 43085ce1
    asr      r3, r3, #0x10            @ 0223E96C 4338a0e1
    bgt      loc_0223E90C             @ 0223E970 e5ffffca
    pop      {r3, r4, r5, r6, r7, pc} @ 0223E974 f880bde8

@ ======================================================================
@ sub_0223E978  [arm]  addr=0x0223E978 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223E978:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0223E978 f84f2de9
    ldr      fp, [pc, #0x84]          @ 0223E97C 84b09fe5 | ptr 0x0225F348
    mov      sl, r0                   @ 0223E980 00a0a0e1
    mov      sb, r1                   @ 0223E984 0190a0e1
    mov      r8, r2                   @ 0223E988 0280a0e1
    mov      r7, r3                   @ 0223E98C 0370a0e1
    mov      r6, #0                   @ 0223E990 0060a0e3
    mov      r4, #2                   @ 0223E994 0240a0e3
    mov      r5, #1                   @ 0223E998 0150a0e3

@ ======================================================================
@ sub_0223E99C  [arm]  addr=0x0223E99C size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223E99C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223E99C:
    .arm
    tst      r8, r5, lsl r6           @ 0223E99C 150618e1
    beq      loc_0223E9D4             @ 0223E9A0 0b00000a
    lsl      r0, r6, #1               @ 0223E9A4 8600a0e1
    add      r1, r0, #6               @ 0223E9A8 061080e2
    cmp      r7, #0                   @ 0223E9AC 000057e3
    mov      r0, sl                   @ 0223E9B0 0a00a0e1
    add      r1, r1, sb, lsl #4       @ 0223E9B4 091281e0
    beq      loc_0223E9C8             @ 0223E9B8 0200000a
    mov      r2, r4                   @ 0223E9BC 0420a0e1
    mov      r3, fp                   @ 0223E9C0 0b30a0e1
    b        loc_0223E9EC             @ 0223E9C4 080000ea
loc_0223E9C8:
    mov      r2, #2                   @ 0223E9C8 0220a0e3
    ldr      r3, [pc, #0x38]          @ 0223E9CC 38309fe5 | ptr 0x0225F344
    b        loc_0223E9EC             @ 0223E9D0 050000ea
loc_0223E9D4:
    lsl      r0, r6, #1               @ 0223E9D4 8600a0e1
    add      r1, r0, #6               @ 0223E9D8 061080e2
    ldr      r3, [pc, #0x2c]          @ 0223E9DC 2c309fe5 | ptr 0x0225F34C
    mov      r0, sl                   @ 0223E9E0 0a00a0e1
    add      r1, r1, sb, lsl #4       @ 0223E9E4 091281e0
    mov      r2, #2                   @ 0223E9E8 0220a0e3
loc_0223E9EC:
    bl       sub_0207F60C             @ 0223E9EC 0603f9eb
    add      r0, r6, #1               @ 0223E9F0 010086e2
    lsl      r0, r0, #0x10            @ 0223E9F4 0008a0e1
    asr      r6, r0, #0x10            @ 0223E9F8 4068a0e1
    cmp      r6, #5                   @ 0223E9FC 050056e3
    blt      sub_0223E99C             @ 0223EA00 e5ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223EA04 f88fbde8
    .word    0x0225F348          @ 0223EA08
    .word    0x0225F344          @ 0223EA0C
    .word    0x0225F34C          @ 0223EA10

@ ======================================================================
@ sub_0223EA14  [arm]  addr=0x0223EA14 size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223EA14:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0223EA14 f04f2de9
    sub      sp, sp, #0xc             @ 0223EA18 0cd04de2
    mov      sb, #0                   @ 0223EA1C 0090a0e3
    str      r0, [sp]                 @ 0223EA20 00008de5
    mov      r0, sb                   @ 0223EA24 0900a0e1
    add      r0, r0, #1               @ 0223EA28 010080e2
    lsl      r0, r0, #0x10            @ 0223EA2C 0008a0e1
    lsr      r0, r0, #0x10            @ 0223EA30 2008a0e1
    ldrh     r8, [sp, #0x30]          @ 0223EA34 b083dde1
    ldr      r4, [pc, #0x108]         @ 0223EA38 08419fe5
    mov      sl, r2                   @ 0223EA3C 02a0a0e1
    mov      fp, r3                   @ 0223EA40 03b0a0e1
    lsl      r5, r1, #0x14            @ 0223EA44 015aa0e1
    str      r0, [sp, #4]             @ 0223EA48 04008de5
    add      r6, sp, #8               @ 0223EA4C 08608de2

@ ======================================================================
@ sub_0223EA50  [arm]  addr=0x0223EA50 size=0x108  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0223EA50
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223EA50:
    .arm
    mov      r0, #1                   @ 0223EA50 0100a0e3
    tst      sl, r0, lsl sb           @ 0223EA54 10091ae1
    mov      r7, #0                   @ 0223EA58 0070a0e3
    mov      r2, #4                   @ 0223EA5C 0420a0e3
    beq      loc_0223EA88             @ 0223EA60 0800000a
    cmp      fp, #0                   @ 0223EA64 00005be3
    beq      loc_0223EA74             @ 0223EA68 0100000a
    ldr      r0, [pc, #0xd8]          @ 0223EA6C d8009fe5 | ptr 0x0225F348
    b        loc_0223EA8C             @ 0223EA70 050000ea
loc_0223EA74:
    ldr      r0, [pc, #0xd4]          @ 0223EA74 d4009fe5 | ptr 0x0225F344
    mov      r1, r6                   @ 0223EA78 0610a0e1
    bl       mi_cpu_copy8             @ 0223EA7C 9f25f7eb
    ldr      r7, [sp, #4]             @ 0223EA80 04709de5
    b        loc_0223EA94             @ 0223EA84 020000ea
loc_0223EA88:
    ldr      r0, [pc, #0xc4]          @ 0223EA88 c4009fe5 | ptr 0x0225F34C
loc_0223EA8C:
    mov      r1, r6                   @ 0223EA8C 0610a0e1
    bl       mi_cpu_copy8             @ 0223EA90 9a25f7eb
loc_0223EA94:
    ldrh     r3, [sp, #8]             @ 0223EA94 b830dde1
    cmp      r7, #0                   @ 0223EA98 000057e3
    and      r0, r3, #0x1f            @ 0223EA9C 1f0003e2
    and      r1, r3, #0x3e0           @ 0223EAA0 3e1e03e2
    lsl      r1, r1, #0xb             @ 0223EAA4 8115a0e1
    lsr      r2, r1, #0x10            @ 0223EAA8 2128a0e1
    and      r1, r3, #0x7c00          @ 0223EAAC 1f1b03e2
    movne    r0, #0x1e                @ 0223EAB0 1e00a013
    lsl      r1, r1, #6               @ 0223EAB4 0113a0e1
    mul      r3, r0, r8               @ 0223EAB8 900803e0
    lsr      r7, r1, #0x10            @ 0223EABC 2178a0e1
    movne    r2, #0                   @ 0223EAC0 0020a013
    movne    r7, r2                   @ 0223EAC4 0270a011
    mul      r1, r2, r8               @ 0223EAC8 920801e0
    mul      r0, r7, r8               @ 0223EACC 970800e0
    smull    r2, r7, r4, r3           @ 0223EAD0 9423c7e0
    lsr      r2, r3, #0x1f            @ 0223EAD4 a32fa0e1
    add      r7, r2, r7, asr #5       @ 0223EAD8 c77282e0
    lsl      r2, r7, #0x10            @ 0223EADC 0728a0e1
    smull    r3, r7, r4, r1           @ 0223EAE0 9431c7e0
    lsr      r1, r1, #0x1f            @ 0223EAE4 a11fa0e1
    add      r7, r1, r7, asr #5       @ 0223EAE8 c77281e0
    lsl      r1, r7, #0x10            @ 0223EAEC 0718a0e1
    lsr      r3, r1, #0xb             @ 0223EAF0 a135a0e1
    smull    r1, r7, r4, r0           @ 0223EAF4 9410c7e0
    lsr      r0, r0, #0x1f            @ 0223EAF8 a00fa0e1
    add      r7, r0, r7, asr #5       @ 0223EAFC c77280e0
    lsl      r0, r7, #0x10            @ 0223EB00 0708a0e1
    orr      r0, r3, r0, lsr #6       @ 0223EB04 200383e1
    orr      r0, r0, r2, lsr #16      @ 0223EB08 220880e1
    lsl      r1, sb, #1               @ 0223EB0C 8910a0e1
    strh     r0, [sp, #8]             @ 0223EB10 b800cde1
    add      r1, r1, #6               @ 0223EB14 061081e2
    ldr      r0, [sp]                 @ 0223EB18 00009de5
    add      r1, r1, r5, lsr #16      @ 0223EB1C 251881e0
    mov      r2, #1                   @ 0223EB20 0120a0e3
    mov      r3, r6                   @ 0223EB24 0630a0e1
    bl       sub_0207EFDC             @ 0223EB28 2b01f9eb
    add      r0, sb, #1               @ 0223EB2C 010089e2
    lsl      r0, r0, #0x10            @ 0223EB30 0008a0e1
    asr      sb, r0, #0x10            @ 0223EB34 4098a0e1
    cmp      sb, #5                   @ 0223EB38 050059e3
    blt      sub_0223EA50             @ 0223EB3C c3ffffba
    add      sp, sp, #0xc             @ 0223EB40 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223EB44 f08fbde8
    .word    0x51EB851F          @ 0223EB48
    .word    0x0225F348          @ 0223EB4C
    .word    0x0225F344          @ 0223EB50
    .word    0x0225F34C          @ 0223EB54

@ ======================================================================
@ sub_0223EB58  [arm]  addr=0x0223EB58 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223EB58:
    .arm
    push     {r3, lr}                 @ 0223EB58 08402de9
    bl       sub_020AC828             @ 0223EB5C 31b7f9eb
    cmp      r0, #0                   @ 0223EB60 000050e3
    ldreq    r0, [pc, #0x10]          @ 0223EB64 10009f05 | ptr 0x0225F350
    popeq    {r3, pc}                 @ 0223EB68 0880bd08
    ldr      r0, [r0]                 @ 0223EB6C 000090e5
    ldrsh    r0, [r0, #0x1a]          @ 0223EB70 fa01d0e1
    bl       sub_02106474             @ 0223EB74 3e1efbeb
    pop      {r3, pc}                 @ 0223EB78 0880bde8
    .word    0x0225F350          @ 0223EB7C

@ ======================================================================
@ sub_0223EB80  [arm]  addr=0x0223EB80 size=0x70  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
sub_0223EB80:
    .arm
    push     {r3, lr}                 @ 0223EB80 08402de9
    bl       sub_020AC828             @ 0223EB84 27b7f9eb
    cmp      r0, #0                   @ 0223EB88 000050e3
    moveq    r0, #4                   @ 0223EB8C 0400a003
    popeq    {r3, pc}                 @ 0223EB90 0880bd08
    ldr      r2, [r0]                 @ 0223EB94 002090e5
    mov      r0, #0                   @ 0223EB98 0000a0e3
    ldrh     r1, [r2, #0xe]           @ 0223EB9C be10d2e1
    lsl      r1, r1, #0x10            @ 0223EBA0 0118a0e1
    lsrs     r1, r1, #0x1f            @ 0223EBA4 a11fb0e1
    ldrh     r1, [r2, #0xe]           @ 0223EBA8 be10d2e1
    orrne    r0, r0, #1               @ 0223EBAC 01008013
    lsl      r1, r1, #0x11            @ 0223EBB0 8118a0e1
    lsrs     r1, r1, #0x1f            @ 0223EBB4 a11fb0e1
    ldrh     r1, [r2, #0xe]           @ 0223EBB8 be10d2e1
    orrne    r0, r0, #2               @ 0223EBBC 02008013
    lsl      r1, r1, #0x12            @ 0223EBC0 0119a0e1
    lsrs     r1, r1, #0x1f            @ 0223EBC4 a11fb0e1
    ldrh     r1, [r2, #0xe]           @ 0223EBC8 be10d2e1
    orrne    r0, r0, #4               @ 0223EBCC 04008013
    lsl      r1, r1, #0x13            @ 0223EBD0 8119a0e1
    lsrs     r1, r1, #0x1f            @ 0223EBD4 a11fb0e1
    ldrh     r1, [r2, #0xe]           @ 0223EBD8 be10d2e1
    orrne    r0, r0, #8               @ 0223EBDC 08008013
    lsl      r1, r1, #0x14            @ 0223EBE0 011aa0e1
    lsrs     r1, r1, #0x1f            @ 0223EBE4 a11fb0e1
    orrne    r0, r0, #0x10            @ 0223EBE8 10008013
    pop      {r3, pc}                 @ 0223EBEC 0880bde8

@ ======================================================================
@ sub_0223EBF0  [arm]  addr=0x0223EBF0 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0223EBF0:
    .arm
    push     {r3, lr}                 @ 0223EBF0 08402de9
    bl       sub_020AC828             @ 0223EBF4 0bb7f9eb
    cmp      r0, #0                   @ 0223EBF8 000050e3
    moveq    r0, #0                   @ 0223EBFC 0000a003
    ldrne    r0, [r0]                 @ 0223EC00 00009015
    ldrhne   r0, [r0, #0xe]           @ 0223EC04 be00d011
    lslne    r0, r0, #0x18            @ 0223EC08 000ca011
    lsrne    r0, r0, #0x1c            @ 0223EC0C 200ea011
    andne    r0, r0, #0xff            @ 0223EC10 ff000012
    pop      {r3, pc}                 @ 0223EC14 0880bde8

@ ======================================================================
@ sub_0223EC18  [arm]  addr=0x0223EC18 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_0223EC18:
    .arm
    push     {r4, lr}                 @ 0223EC18 10402de9
    mov      r4, r1                   @ 0223EC1C 0140a0e1
    bl       sub_020AC828             @ 0223EC20 00b7f9eb
    cmp      r0, #0                   @ 0223EC24 000050e3
    moveq    r0, #0                   @ 0223EC28 0000a003
    popeq    {r4, pc}                 @ 0223EC2C 1080bd08
    ldr      r0, [r0]                 @ 0223EC30 000090e5
    cmp      r4, #0                   @ 0223EC34 000054e3
    ldrsbne  r0, [r0, #0xa]           @ 0223EC38 da00d011
    ldrsbeq  r0, [r0, #6]             @ 0223EC3C d600d001
    pop      {r4, pc}                 @ 0223EC40 1080bde8

@ ======================================================================
@ sub_0223EC44  [arm]  addr=0x0223EC44 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0223EC44:
    .arm
    push     {r4, lr}                 @ 0223EC44 10402de9
    mov      r4, r1                   @ 0223EC48 0140a0e1
    bl       sub_020AC828             @ 0223EC4C f5b6f9eb
    cmp      r0, #0                   @ 0223EC50 000050e3
    moveq    r0, #0                   @ 0223EC54 0000a003
    popeq    {r4, pc}                 @ 0223EC58 1080bd08
    ldr      r0, [r0]                 @ 0223EC5C 000090e5
    cmp      r4, #0                   @ 0223EC60 000054e3
    ldrsbne  r0, [r0, #0xb]           @ 0223EC64 db00d011
    ldrsbeq  r0, [r0, #7]             @ 0223EC68 d700d001
    pop      {r4, pc}                 @ 0223EC6C 1080bde8

@ ======================================================================
@ sub_0223EC70  [arm]  addr=0x0223EC70 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_0223EC70:
    .arm
    push     {r4, lr}                 @ 0223EC70 10402de9
    mov      r4, r1                   @ 0223EC74 0140a0e1
    bl       sub_020AC828             @ 0223EC78 eab6f9eb
    cmp      r0, #0                   @ 0223EC7C 000050e3
    moveq    r0, #0                   @ 0223EC80 0000a003
    popeq    {r4, pc}                 @ 0223EC84 1080bd08
    ldr      r0, [r0]                 @ 0223EC88 000090e5
    cmp      r4, #0                   @ 0223EC8C 000054e3
    ldrshne  r0, [r0, #0xc]           @ 0223EC90 fc00d011
    ldrsheq  r0, [r0, #8]             @ 0223EC94 f800d001
    pop      {r4, pc}                 @ 0223EC98 1080bde8

@ ======================================================================
@ sub_0223EC9C  [arm]  addr=0x0223EC9C size=0x70  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
sub_0223EC9C:
    .arm
    push     {r4, lr}                 @ 0223EC9C 10402de9
    mov      r4, r0                   @ 0223ECA0 0040a0e1
    mov      r0, r1                   @ 0223ECA4 0100a0e1
    bl       sub_020AC828             @ 0223ECA8 deb6f9eb
    cmp      r0, #0                   @ 0223ECAC 000050e3
    moveq    r0, #0                   @ 0223ECB0 0000a003
    popeq    {r4, pc}                 @ 0223ECB4 1080bd08
    ldr      r0, [r0]                 @ 0223ECB8 000090e5
    cmp      r4, #0                   @ 0223ECBC 000054e3
    ldrsh    r0, [r0, #2]             @ 0223ECC0 f200d0e1
    poplt    {r4, pc}                 @ 0223ECC4 1080bdb8
    mov      r1, #0x114               @ 0223ECC8 451fa0e3
    smulbb   r2, r4, r1               @ 0223ECCC 840162e1
    ldr      r1, [pc, #0x2c]          @ 0223ECD0 2c109fe5
    ldr      r3, [pc, #0x2c]          @ 0223ECD4 2c309fe5
    ldrsh    r1, [r1, r2]             @ 0223ECD8 f21091e1
    smulbb   r2, r0, r1               @ 0223ECDC 800162e1
    lsr      r1, r2, #0x1f            @ 0223ECE0 a21fa0e1
    smull    r2, ip, r3, r2           @ 0223ECE4 9322cce0
    add      ip, r1, ip, asr #5       @ 0223ECE8 ccc281e0
    lsl      r1, ip, #0x10            @ 0223ECEC 0c18a0e1
    sub      r0, r0, r1, asr #16      @ 0223ECF0 410840e0
    lsl      r0, r0, #0x10            @ 0223ECF4 0008a0e1
    asrs     r0, r0, #0x10            @ 0223ECF8 4008b0e1
    movmi    r0, #0                   @ 0223ECFC 0000a043
    pop      {r4, pc}                 @ 0223ED00 1080bde8
    .word    0x0225FC68          @ 0223ED04
    .word    0x51EB851F          @ 0223ED08

@ ======================================================================
@ sub_0223ED0C  [arm]  addr=0x0223ED0C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223ED0C:
    .arm
    push     {r3, lr}                 @ 0223ED0C 08402de9
    bl       sub_020AC828             @ 0223ED10 c4b6f9eb
    cmp      r0, #0                   @ 0223ED14 000050e3
    moveq    r0, #0                   @ 0223ED18 0000a003
    ldrne    r0, [r0]                 @ 0223ED1C 00009015
    ldrsbne  r0, [r0, #4]             @ 0223ED20 d400d011
    pop      {r3, pc}                 @ 0223ED24 0880bde8

@ ======================================================================
@ sub_0223ED28  [arm]  addr=0x0223ED28 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223ED28:
    .arm
    push     {r3, lr}                 @ 0223ED28 08402de9
    bl       sub_020AC828             @ 0223ED2C bdb6f9eb
    cmp      r0, #0                   @ 0223ED30 000050e3
    moveq    r0, #0                   @ 0223ED34 0000a003
    ldrne    r0, [r0]                 @ 0223ED38 00009015
    ldrbne   r0, [r0, #0x11]          @ 0223ED3C 1100d015
    pop      {r3, pc}                 @ 0223ED40 0880bde8

@ ======================================================================
@ sub_0223ED44  [arm]  addr=0x0223ED44 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 7 known site(s)
@ ======================================================================
sub_0223ED44:
    .arm
    push     {r3, lr}                 @ 0223ED44 08402de9
    bl       sub_020AC828             @ 0223ED48 b6b6f9eb
    cmp      r0, #0                   @ 0223ED4C 000050e3
    moveq    r0, #0                   @ 0223ED50 0000a003
    ldrne    r0, [r0]                 @ 0223ED54 00009015
    ldrhne   r0, [r0, #0xe]           @ 0223ED58 be00d011
    lslne    r0, r0, #0x15            @ 0223ED5C 800aa011
    lsrne    r0, r0, #0x1d            @ 0223ED60 a00ea011
    pop      {r3, pc}                 @ 0223ED64 0880bde8

@ ======================================================================
@ sub_0223ED68  [arm]  addr=0x0223ED68 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223ED68:
    .arm
    push     {r3, lr}                 @ 0223ED68 08402de9
    bl       sub_020AC828             @ 0223ED6C adb6f9eb
    cmp      r0, #0                   @ 0223ED70 000050e3
    moveq    r0, #0                   @ 0223ED74 0000a003
    ldrne    r0, [r0]                 @ 0223ED78 00009015
    ldrbne   r0, [r0, #0x13]          @ 0223ED7C 1300d015
    pop      {r3, pc}                 @ 0223ED80 0880bde8

@ ======================================================================
@ sub_0223ED84  [arm]  addr=0x0223ED84 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223ED84:
    .arm
    push     {r3, lr}                 @ 0223ED84 08402de9
    bl       sub_020AC828             @ 0223ED88 a6b6f9eb
    cmp      r0, #0                   @ 0223ED8C 000050e3
    moveq    r0, #0                   @ 0223ED90 0000a003
    ldrne    r0, [r0]                 @ 0223ED94 00009015
    ldrbne   r0, [r0, #0x14]          @ 0223ED98 1400d015
    pop      {r3, pc}                 @ 0223ED9C 0880bde8

@ ======================================================================
@ sub_0223EDA0  [arm]  addr=0x0223EDA0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223EDA0:
    .arm
    push     {r3, lr}                 @ 0223EDA0 08402de9
    bl       sub_020AC828             @ 0223EDA4 9fb6f9eb
    cmp      r0, #0                   @ 0223EDA8 000050e3
    moveq    r0, #0                   @ 0223EDAC 0000a003
    ldrne    r0, [r0]                 @ 0223EDB0 00009015
    ldrbne   r0, [r0, #0x12]          @ 0223EDB4 1200d015
    pop      {r3, pc}                 @ 0223EDB8 0880bde8

@ ======================================================================
@ sub_0223EDBC  [arm]  addr=0x0223EDBC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0223EDBC:
    .arm
    push     {r3, lr}                 @ 0223EDBC 08402de9
    bl       sub_020AC8E4             @ 0223EDC0 c7b6f9eb
    ldrsh    r0, [r0, #4]             @ 0223EDC4 f400d0e1
    bl       sub_02106474             @ 0223EDC8 a91dfbeb
    pop      {r3, pc}                 @ 0223EDCC 0880bde8

@ ======================================================================
@ sub_0223EDD0  [arm]  addr=0x0223EDD0 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223EDD0:
    .arm
    push     {r3, r4, r5, lr}         @ 0223EDD0 38402de9
    bl       sub_020AC8E4             @ 0223EDD4 c2b6f9eb
    mov      r5, #2                   @ 0223EDD8 0250a0e3
    mov      r4, r0                   @ 0223EDDC 0040a0e1
    mov      r0, r5                   @ 0223EDE0 0500a0e1
    mov      r1, #0                   @ 0223EDE4 0010a0e3
    bl       msg_setup_pack4          @ 0223EDE8 d91dfbeb
    ldrsh    r1, [r4, #6]             @ 0223EDEC f610d4e1
    mov      r0, r5                   @ 0223EDF0 0500a0e1
    bl       format_0210659C          @ 0223EDF4 e81dfbeb
    ldr      r4, [pc, #0x18]          @ 0223EDF8 18409fe5
    mov      r1, r0                   @ 0223EDFC 0010a0e1
    mov      r0, r4                   @ 0223EE00 0400a0e1
    bl       strcpy                   @ 0223EE04 8c6ff7eb
    mov      r0, r5                   @ 0223EE08 0500a0e1
    bl       msg_free_slot            @ 0223EE0C f71dfbeb
    mov      r0, r4                   @ 0223EE10 0400a0e1
    pop      {r3, r4, r5, pc}         @ 0223EE14 3880bde8
    .word    0x0225F800          @ 0223EE18

@ ======================================================================
@ sub_0223EE1C  [arm]  addr=0x0223EE1C size=0x68  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223EE1C:
    .arm
    push     {r4, lr}                 @ 0223EE1C 10402de9
    mov      r4, #0                   @ 0223EE20 0040a0e3
    bl       sub_020AC8E4             @ 0223EE24 aeb6f9eb
    ldr      r1, [r0, #0xc]           @ 0223EE28 0c1090e5
    ldrh     r0, [r1, #8]             @ 0223EE2C b800d1e1
    lsl      r0, r0, #0x10            @ 0223EE30 0008a0e1
    lsrs     r0, r0, #0x1f            @ 0223EE34 a00fb0e1
    ldrh     r0, [r1, #8]             @ 0223EE38 b800d1e1
    orrne    r4, r4, #1               @ 0223EE3C 01408413
    lsl      r0, r0, #0x11            @ 0223EE40 8008a0e1
    lsrs     r0, r0, #0x1f            @ 0223EE44 a00fb0e1
    ldrh     r0, [r1, #8]             @ 0223EE48 b800d1e1
    orrne    r4, r4, #2               @ 0223EE4C 02408413
    lsl      r0, r0, #0x12            @ 0223EE50 0009a0e1
    lsrs     r0, r0, #0x1f            @ 0223EE54 a00fb0e1
    ldrh     r0, [r1, #8]             @ 0223EE58 b800d1e1
    orrne    r4, r4, #4               @ 0223EE5C 04408413
    lsl      r0, r0, #0x13            @ 0223EE60 8009a0e1
    lsrs     r0, r0, #0x1f            @ 0223EE64 a00fb0e1
    ldrh     r0, [r1, #8]             @ 0223EE68 b800d1e1
    orrne    r4, r4, #8               @ 0223EE6C 08408413
    lsl      r0, r0, #0x14            @ 0223EE70 000aa0e1
    lsrs     r0, r0, #0x1f            @ 0223EE74 a00fb0e1
    orrne    r4, r4, #0x10            @ 0223EE78 10408413
    mov      r0, r4                   @ 0223EE7C 0400a0e1
    pop      {r4, pc}                 @ 0223EE80 1080bde8

@ ======================================================================
@ sub_0223EE84  [arm]  addr=0x0223EE84 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0223EE84:
    .arm
    push     {r3, lr}                 @ 0223EE84 08402de9
    bl       sub_020AC8E4             @ 0223EE88 95b6f9eb
    ldr      r0, [r0, #0xc]           @ 0223EE8C 0c0090e5
    ldrb     r0, [r0, #4]             @ 0223EE90 0400d0e5
    pop      {r3, pc}                 @ 0223EE94 0880bde8

@ ======================================================================
@ sub_0223EE98  [arm]  addr=0x0223EE98 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223EE98:
    .arm
    push     {r3, lr}                 @ 0223EE98 08402de9
    bl       sub_020AC8E4             @ 0223EE9C 90b6f9eb
    ldr      r0, [r0, #0xc]           @ 0223EEA0 0c0090e5
    ldrb     r0, [r0]                 @ 0223EEA4 0000d0e5
    pop      {r3, pc}                 @ 0223EEA8 0880bde8

@ ======================================================================
@ sub_0223EEAC  [arm]  addr=0x0223EEAC size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223EEAC:
    .arm
    push     {r3, lr}                 @ 0223EEAC 08402de9
    bl       sub_020AC8E4             @ 0223EEB0 8bb6f9eb
    ldr      r0, [r0, #0xc]           @ 0223EEB4 0c0090e5
    ldrsh    r0, [r0, #6]             @ 0223EEB8 f600d0e1
    lsl      r0, r0, #0x1f            @ 0223EEBC 800fa0e1
    asr      r0, r0, #0x1f            @ 0223EEC0 c00fa0e1
    and      r0, r0, #0xff            @ 0223EEC4 ff0000e2
    pop      {r3, pc}                 @ 0223EEC8 0880bde8

@ ======================================================================
@ sub_0223EECC  [arm]  addr=0x0223EECC size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0223EECC:
    .arm
    push     {r3, lr}                 @ 0223EECC 08402de9
    bl       sub_020AC8E4             @ 0223EED0 83b6f9eb
    ldr      r0, [r0, #0xc]           @ 0223EED4 0c0090e5
    ldrsh    r0, [r0, #6]             @ 0223EED8 f600d0e1
    lsl      r0, r0, #0x10            @ 0223EEDC 0008a0e1
    asr      r0, r0, #0x11            @ 0223EEE0 c008a0e1
    pop      {r3, pc}                 @ 0223EEE4 0880bde8

@ ======================================================================
@ sub_0223EEE8  [arm]  addr=0x0223EEE8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223EEE8:
    .arm
    push     {r3, lr}                 @ 0223EEE8 08402de9
    bl       sub_020AC8E4             @ 0223EEEC 7cb6f9eb
    ldr      r0, [r0, #0xc]           @ 0223EEF0 0c0090e5
    ldrsh    r0, [r0, #2]             @ 0223EEF4 f200d0e1
    pop      {r3, pc}                 @ 0223EEF8 0880bde8

@ ======================================================================
@ sub_0223EEFC  [arm]  addr=0x0223EEFC size=0x104  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223F650
@   - Called from 3 known site(s)
@ ======================================================================
sub_0223EEFC:
    .arm
    push     {r3, r4, r5, lr}         @ 0223EEFC 38402de9
    mov      r5, r0                   @ 0223EF00 0050a0e1
    cmp      r5, #0x24                @ 0223EF04 240055e3
    addls    pc, pc, r5, lsl #2       @ 0223EF08 05f18f90
    b        loc_0223EFE8             @ 0223EF0C 350000ea
    .word    0xEA00002E          @ 0223EF10
    .word    0xEA00002D          @ 0223EF14
    .word    0xEA00002C          @ 0223EF18
    .word    0xEA00002B          @ 0223EF1C
    .word    0xEA00001F          @ 0223EF20
    .word    0xEA00002F          @ 0223EF24
    .word    0xEA00002E          @ 0223EF28
    .word    0xEA00002D          @ 0223EF2C
    .word    0xEA00002C          @ 0223EF30
    .word    0xEA00002B          @ 0223EF34
    .word    0xEA00002A          @ 0223EF38
    .word    0xEA000029          @ 0223EF3C
    .word    0xEA000028          @ 0223EF40
    .word    0xEA000027          @ 0223EF44
    .word    0xEA000026          @ 0223EF48
    .word    0xEA000025          @ 0223EF4C
    .word    0xEA000024          @ 0223EF50
    .word    0xEA00001D          @ 0223EF54
    .word    0xEA00001C          @ 0223EF58
    .word    0xEA000021          @ 0223EF5C
    .word    0xEA00001A          @ 0223EF60
    .word    0xEA000019          @ 0223EF64
    .word    0xEA000018          @ 0223EF68
    .word    0xEA000017          @ 0223EF6C
    .word    0xEA000016          @ 0223EF70
    .word    0xEA000015          @ 0223EF74
    .word    0xEA000014          @ 0223EF78
    .word    0xEA000013          @ 0223EF7C
    .word    0xEA000012          @ 0223EF80
    .word    0xEA000017          @ 0223EF84
    .word    0xEA000016          @ 0223EF88
    .word    0xEA000015          @ 0223EF8C
    .word    0xEA000014          @ 0223EF90
    .word    0xEA000013          @ 0223EF94
    .word    0xEA000012          @ 0223EF98
    .word    0xEA000011          @ 0223EF9C
    .word    0xEA00000A          @ 0223EFA0
    .word    0xEBF99854          @ 0223EFA4
    .word    0xEBF9BABA          @ 0223EFA8
    .word    0xE1A01000          @ 0223EFAC
    .word    0xE3A00000          @ 0223EFB0
    .word    0xEBF99860          @ 0223EFB4
    .word    0xE1A00005          @ 0223EFB8
    .word    0xEB0001A3          @ 0223EFBC
    .word    0xE59F1034          @ 0223EFC0
    .word    0xE3A02C01          @ 0223EFC4
    .word    0xEBF9965C          @ 0223EFC8
    .word    0xEA000008          @ 0223EFCC
    .word    0xEB000D57          @ 0223EFD0
    .word    0xE1A04000          @ 0223EFD4
    .word    0xEBF99847          @ 0223EFD8
    .word    0xE1A00004          @ 0223EFDC
    .word    0xEB00002D          @ 0223EFE0
    .word    0xEAFFFFF0          @ 0223EFE4
loc_0223EFE8:
    mov      r0, r5                   @ 0223EFE8 0500a0e1
    bl       sub_0223F650             @ 0223EFEC 970100eb
    pop      {r3, r4, r5, pc}         @ 0223EFF0 3880bde8
    .word    0xE59F0000          @ 0223EFF4
    .word    0xE8BD8038          @ 0223EFF8
    .word    0x0225F700          @ 0223EFFC

@ ======================================================================
@ sub_0223F000  [arm]  addr=0x0223F000 size=0x5C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223F000:
    .arm
    push     {r3, r4, r5, lr}         @ 0223F000 38402de9
    bl       sub_020AC828             @ 0223F004 07b6f9eb
    movs     r4, r0                   @ 0223F008 0040b0e1
    ldreq    r0, [pc, #0x40]          @ 0223F00C 40009f05 | ptr 0x0225F350
    popeq    {r3, r4, r5, pc}         @ 0223F010 3880bd08
    mov      r5, #2                   @ 0223F014 0250a0e3
    mov      r0, r5                   @ 0223F018 0500a0e1
    mov      r1, #0                   @ 0223F01C 0010a0e3
    bl       msg_setup_pack4          @ 0223F020 4b1dfbeb
    ldr      r1, [r4]                 @ 0223F024 001094e5
    mov      r0, r5                   @ 0223F028 0500a0e1
    ldrsh    r1, [r1, #0x1c]          @ 0223F02C fc11d1e1
    bl       format_0210659C          @ 0223F030 591dfbeb
    ldr      r4, [pc, #0x1c]          @ 0223F034 1c409fe5
    mov      r1, r0                   @ 0223F038 0010a0e1
    mov      r0, r4                   @ 0223F03C 0400a0e1
    bl       strcpy                   @ 0223F040 fd6ef7eb
    mov      r0, r5                   @ 0223F044 0500a0e1
    bl       msg_free_slot            @ 0223F048 681dfbeb
    mov      r0, r4                   @ 0223F04C 0400a0e1
    pop      {r3, r4, r5, pc}         @ 0223F050 3880bde8
    .word    0x0225F350          @ 0223F054
    .word    0x0225F800          @ 0223F058

@ ======================================================================
@ sub_0223F05C  [arm]  addr=0x0223F05C size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223F05C:
    .arm
    push     {r3, lr}                 @ 0223F05C 08402de9
    mov      r2, #0                   @ 0223F060 0020a0e3
    cmp      r1, #0                   @ 0223F064 000051e3
    cmpeq    r0, #0                   @ 0223F068 00005003
    moveq    r0, r2                   @ 0223F06C 0200a001
    popeq    {r3, pc}                 @ 0223F070 0880bd08
    bl       save_digimon_find_slot   @ 0223F074 61bbf9eb
    bl       save_digimon_get         @ 0223F078 79bbf9eb
    add      r0, r0, #0xe             @ 0223F07C 0e0080e2
    pop      {r3, pc}                 @ 0223F080 0880bde8

@ ======================================================================
@ sub_0223F084  [arm]  addr=0x0223F084 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F084:
    .arm
    push     {r3, lr}                 @ 0223F084 08402de9

@ ======================================================================
@ sub_0223F088  [thumb]  addr=0x0223F088 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223F088:
    .thumb
    push     {r1, r4, r6, r7, lr}     @ 0223F088 d2b5
    .hword   0xEBF9              @ 0223F08A
    .word    0xE5900004          @ 0223F08C
    .word    0xE1D000FE          @ 0223F090
    .word    0xEBFB1CF6          @ 0223F094
    .word    0xE8BD8008          @ 0223F098

@ ======================================================================
@ sub_0223F09C  [arm]  addr=0x0223F09C size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0223F084
@   - Called from 2 known site(s)
@ ======================================================================
sub_0223F09C:
    .arm
    push     {r3, lr}                 @ 0223F09C 08402de9
    mov      r1, #0x114               @ 0223F0A0 451fa0e3
    smulbb   r1, r0, r1               @ 0223F0A4 800161e1
    ldr      r0, [pc, #0x24]          @ 0223F0A8 24009fe5
    ldrsb    r0, [r0, r1]             @ 0223F0AC d10090e1
    cmp      r0, #0                   @ 0223F0B0 000050e3
    ldrne    r0, [pc, #0x1c]          @ 0223F0B4 1c009f15
    addne    r0, r0, r1               @ 0223F0B8 01008010
    addne    r0, r0, #0xc             @ 0223F0BC 0c008012
    popne    {r3, pc}                 @ 0223F0C0 0880bd18
    ldr      r0, [pc, #0x10]          @ 0223F0C4 10009fe5
    ldrsh    r0, [r0, r1]             @ 0223F0C8 f10090e1
    bl       sub_0223F084             @ 0223F0CC ecffffeb
    pop      {r3, pc}                 @ 0223F0D0 0880bde8
    .word    0x0225FB88          @ 0223F0D4
    .word    0x0225FB7C          @ 0223F0D8
    .word    0x0225FBA4          @ 0223F0DC

@ ======================================================================
@ sub_0223F0E0  [arm]  addr=0x0223F0E0 size=0x58  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_0223F0E0:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0223F0E0 f0402de9
    sub      sp, sp, #0x24            @ 0223F0E4 24d04de2
    ldrb     r5, [sp, #0x3c]          @ 0223F0E8 3c50dde5
    ldrb     r4, [sp, #0x40]          @ 0223F0EC 4040dde5
    ldr      r6, [sp, #0x38]          @ 0223F0F0 38609de5
    ldr      lr, [sp, #0x44]          @ 0223F0F4 44e09de5
    ldr      ip, [sp, #0x48]          @ 0223F0F8 48c09de5
    str      r0, [sp]                 @ 0223F0FC 00008de5
    mov      r7, #2                   @ 0223F100 0270a0e3
    add      r0, sp, #0               @ 0223F104 00008de2
    str      r1, [sp, #4]             @ 0223F108 04108de5
    strb     r7, [sp, #8]             @ 0223F10C 0870cde5
    str      r2, [sp, #0xc]           @ 0223F110 0c208de5
    str      r3, [sp, #0x10]          @ 0223F114 10308de5
    str      r6, [sp, #0x14]          @ 0223F118 14608de5
    strb     r5, [sp, #0x18]          @ 0223F11C 1850cde5
    strb     r4, [sp, #0x19]          @ 0223F120 1940cde5
    str      lr, [sp, #0x1c]          @ 0223F124 1ce08de5
    str      ip, [sp, #0x20]          @ 0223F128 20c08de5
    bl       sub_0209AC2C             @ 0223F12C be6ef9eb
    add      sp, sp, #0x24            @ 0223F130 24d08de2
    pop      {r4, r5, r6, r7, pc}     @ 0223F134 f080bde8

@ ======================================================================
@ sub_0223F138  [arm]  addr=0x0223F138 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_0223F138:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0223F138 78402de9
    sub      sp, sp, #0x24            @ 0223F13C 24d04de2
    ldr      r6, [sp, #0x38]          @ 0223F140 38609de5
    ldr      r5, [sp, #0x3c]          @ 0223F144 3c509de5
    ldr      r4, [sp, #0x40]          @ 0223F148 40409de5
    ldr      lr, [sp, #0x44]          @ 0223F14C 44e09de5
    str      r0, [sp]                 @ 0223F150 00008de5
    mov      ip, #3                   @ 0223F154 03c0a0e3
    add      r0, sp, #0               @ 0223F158 00008de2
    str      r1, [sp, #4]             @ 0223F15C 04108de5
    str      r2, [sp, #8]             @ 0223F160 08208de5
    str      r3, [sp, #0xc]           @ 0223F164 0c308de5
    str      r6, [sp, #0x10]          @ 0223F168 10608de5
    str      r5, [sp, #0x14]          @ 0223F16C 14508de5
    str      r4, [sp, #0x18]          @ 0223F170 18408de5
    str      lr, [sp, #0x1c]          @ 0223F174 1ce08de5
    str      ip, [sp, #0x20]          @ 0223F178 20c08de5
    bl       sub_0208D780             @ 0223F17C 7f39f9eb
    add      sp, sp, #0x24            @ 0223F180 24d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0223F184 7880bde8

@ ======================================================================
@ battle_load_effect_data  [arm]  addr=0x0223F188 size=0x114  category=unknown
@   - References strings: "BTLEFF.BIN" | "BTLEFFPK.PAK"
@   - Calls: sub_0224F7F0, sub_0224550C, sub_02248078, sub_02242860, sub_0223CCDC, sub_02245D28, sub_0223BFF8, sub_0224CC5C ...
@   - Called from 2 known site(s)
@ ======================================================================
battle_load_effect_data:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0223F188 78402de9
    sub      sp, sp, #0x14            @ 0223F18C 14d04de2
    ldr      r0, [pc, #0xec]          @ 0223F190 ec009fe5
    ldr      r1, [pc, #0xec]          @ 0223F194 ec109fe5
    ldr      r0, [r0]                 @ 0223F198 000090e5
    mov      r2, #4                   @ 0223F19C 0420a0e3
    bl       heap_alloc               @ 0223F1A0 49a5f7eb
    movs     r4, r0                   @ 0223F1A4 0040b0e1
    beq      loc_0223F1B0             @ 0223F1A8 0000000a
    bl       alloc_count_inc          @ 0223F1AC d9ebf8eb
loc_0223F1B0:
    ldr      r6, [pc, #0xd4]          @ 0223F1B0 d4609fe5
    mov      r5, #0                   @ 0223F1B4 0050a0e3
    ldr      r2, [pc, #0xc8]          @ 0223F1B8 c8209fe5
    mov      r0, r4                   @ 0223F1BC 0400a0e1
    mov      r1, r5                   @ 0223F1C0 0510a0e1
    str      r4, [r6]                 @ 0223F1C4 004086e5
    bl       mi_cpu_fill8             @ 0223F1C8 6e23f7eb
    ldr      r0, [r6]                 @ 0223F1CC 000096e5
    mov      r4, #1                   @ 0223F1D0 0140a0e3
    add      r0, r0, #0x700           @ 0223F1D4 070c80e2
    strh     r5, [r0, #0x1e]          @ 0223F1D8 be51c0e1
    ldr      r0, [r6]                 @ 0223F1DC 000096e5
    strh     r4, [r0, #0x26]          @ 0223F1E0 b642c0e1
    ldr      r0, [r6]                 @ 0223F1E4 000096e5
    str      r4, [r0, #0x1c]          @ 0223F1E8 1c4080e5
    ldr      r0, [r6]                 @ 0223F1EC 000096e5
    add      r0, r0, #0x100           @ 0223F1F0 010c80e2
    strh     r4, [r0, #0xa8]          @ 0223F1F4 b84ac0e1
    bl       sub_0224F7F0             @ 0223F1F8 7c4100eb
    bl       sub_0224550C             @ 0223F1FC c21800eb
    bl       sub_02248078             @ 0223F200 9c2300eb
    bl       sub_02242860             @ 0223F204 950d00eb
    bl       sub_0223CCDC             @ 0223F208 b3f6ffeb
    bl       sub_02245D28             @ 0223F20C c51a00eb
    ldr      r0, [pc, #0x78]          @ 0223F210 78009fe5 | string "BTLEFF.BIN"
    bl       sub_0208EC60             @ 0223F214 913ef9eb
    mov      r1, #0xf                 @ 0223F218 0f10a0e3
    stm      sp, {r1, r4}             @ 0223F21C 12008de8
    mov      r1, #2                   @ 0223F220 0210a0e3
    str      r1, [sp, #8]             @ 0223F224 08108de5
    mov      r2, #5                   @ 0223F228 0520a0e3
    str      r2, [sp, #0xc]           @ 0223F22C 0c208de5
    ldr      r3, [pc, #0x5c]          @ 0223F230 5c309fe5
    mov      r0, r5                   @ 0223F234 0500a0e1
    str      r3, [sp, #0x10]          @ 0223F238 10308de5
    ldr      r3, [pc, #0x54]          @ 0223F23C 54309fe5 | string "BTLEFFPK.PAK"
    mov      r2, r4                   @ 0223F240 0420a0e1
    bl       sub_0208DCE0             @ 0223F244 a53af9eb
    bl       sub_0223BFF8             @ 0223F248 6af3ffeb
    bl       sub_0224CC5C             @ 0223F24C 823600eb
    bl       sub_022441E0             @ 0223F250 e21300eb
    bl       sub_02246E40             @ 0223F254 f91e00eb
    bl       sub_0223F734             @ 0223F258 350100eb
    bl       sub_0224DEA4             @ 0223F25C 103b00eb
    bl       sub_02240794             @ 0223F260 4b0500eb
    bl       sub_0224F958             @ 0223F264 bb4100eb
    bl       sub_0223C794             @ 0223F268 49f5ffeb
    bl       sub_0225EB20             @ 0223F26C 2b7e00eb
    bl       sub_0225B7D8             @ 0223F270 587100eb
    str      r4, [r6, #4]             @ 0223F274 044086e5
    bl       sub_0223F624             @ 0223F278 e90000eb
    add      sp, sp, #0x14            @ 0223F27C 14d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0223F280 7880bde8
    .word    0x02173614          @ 0223F284
    .word    0x00000FD8          @ 0223F288
    .word    0x0225F900          @ 0223F28C
    .word    0x0225F360          @ 0223F290 | ptr to string "BTLEFF.BIN"
    .word    0x0000C970          @ 0223F294
    .word    0x0225F36C          @ 0223F298 | ptr to string "BTLEFFPK.PAK"

@ ======================================================================
@ sub_0223F29C  [arm]  addr=0x0223F29C size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0223F640, sub_0224F8B0, sub_02244FB8, sub_02245B4C, sub_022481B4, sub_022429E0, sub_0223CD68, sub_02245D68 ...
@   - Called from 2 known site(s)
@ ======================================================================
sub_0223F29C:
    .arm
    push     {r4, lr}                 @ 0223F29C 10402de9
    bl       thunk_0223F640           @ 0223F2A0 e60000eb
    bl       sub_0224F8B0             @ 0223F2A4 814100eb
    bl       sub_02244FB8             @ 0223F2A8 421700eb
    bl       sub_02245B4C             @ 0223F2AC 261a00eb
    bl       sub_022481B4             @ 0223F2B0 bf2300eb
    bl       sub_022429E0             @ 0223F2B4 c90d00eb
    bl       sub_0223CD68             @ 0223F2B8 aaf6ffeb
    bl       sub_02245D68             @ 0223F2BC a91a00eb
    bl       sub_0208ECA8             @ 0223F2C0 783ef9eb
    bl       sub_0223C0D0             @ 0223F2C4 81f3ffeb
    bl       sub_0224CD14             @ 0223F2C8 913600eb
    bl       sub_02244244             @ 0223F2CC dc1300eb
    bl       sub_02246E84             @ 0223F2D0 eb1e00eb
    bl       sub_0223F7BC             @ 0223F2D4 380100eb
    bl       sub_0224DF3C             @ 0223F2D8 173b00eb
    bl       sub_02240808             @ 0223F2DC 490500eb
    bl       sub_0224F990             @ 0223F2E0 aa4100eb
    bl       sub_0223C7D8             @ 0223F2E4 3bf5ffeb
    bl       sub_0225EB54             @ 0223F2E8 197e00eb
    bl       sub_0225B81C             @ 0223F2EC 4a7100eb
    ldr      r0, [pc, #0x2c]          @ 0223F2F0 2c009fe5
    ldr      r4, [r0]                 @ 0223F2F4 004090e5
    cmp      r4, #0                   @ 0223F2F8 000054e3
    beq      loc_0223F304             @ 0223F2FC 0000000a
    bl       alloc_count_dec          @ 0223F300 8aebf8eb
loc_0223F304:
    ldr      r0, [pc, #0x1c]          @ 0223F304 1c009fe5
    mov      r1, r4                   @ 0223F308 0410a0e1
    ldr      r0, [r0]                 @ 0223F30C 000090e5
    bl       heap_free                @ 0223F310 f9a4f7eb
    ldr      r0, [pc, #8]             @ 0223F314 08009fe5
    mov      r1, #0                   @ 0223F318 0010a0e3
    str      r1, [r0, #4]             @ 0223F31C 041080e5
    pop      {r4, pc}                 @ 0223F320 1080bde8
    .word    0x0225F900          @ 0223F324
    .word    0x02173614          @ 0223F328

@ ======================================================================
@ sub_0223F32C  [arm]  addr=0x0223F32C size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02244A3C, sub_02245600, memcpy_022489AC, sub_022435B8, sub_0224F808, sub_0223D068, sub_0224E2CC, sub_02245F50 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F32C:
    .arm
    push     {r4, lr}                 @ 0223F32C 10402de9
    ldr      r4, [pc, #0x68]          @ 0223F330 68409fe5
    ldr      r0, [r4, #4]             @ 0223F334 040094e5
    cmp      r0, #0                   @ 0223F338 000050e3
    popeq    {r4, pc}                 @ 0223F33C 1080bd08
    bl       sub_02244A3C             @ 0223F340 bd1500eb
    bl       sub_02245600             @ 0223F344 ad1800eb
    bl       memcpy_022489AC          @ 0223F348 972500eb
    bl       sub_022435B8             @ 0223F34C 991000eb
    bl       sub_0224F808             @ 0223F350 2c4100eb
    bl       sub_0223D068             @ 0223F354 43f7ffeb
    bl       sub_0224E2CC             @ 0223F358 db3b00eb
    bl       sub_02245F50             @ 0223F35C fb1a00eb
    ldr      r1, [r4]                 @ 0223F360 001094e5
    ldmib    r1, {r0, r1}             @ 0223F364 030091e9
    bl       #0x208dd30               @ 0223F368 703af9eb
    bl       sub_0208ED34             @ 0223F36C 703ef9eb
    bl       battle_draw_hp_text_b    @ 0223F370 96f3ffeb
    bl       sub_0224CF68             @ 0223F374 fb3600eb
    bl       memcpy_022442BC          @ 0223F378 cf1300eb
    bl       sub_02246F2C             @ 0223F37C ea1e00eb
    bl       sub_0223F84C             @ 0223F380 310100eb
    bl       battle_result_screen     @ 0223F384 a60600eb
    bl       sub_0224F9B8             @ 0223F388 8a4100eb
    bl       sub_0223C800             @ 0223F38C 1bf5ffeb
    bl       sub_0225EBF8             @ 0223F390 187e00eb
    bl       sub_0225B864             @ 0223F394 327100eb
    bl       thunk_0207A3C0           @ 0223F398 08ecf8eb
    pop      {r4, pc}                 @ 0223F39C 1080bde8
    .word    0x0225F900          @ 0223F3A0

@ ======================================================================
@ sub_0223F3A4  [arm]  addr=0x0223F3A4 size=0x110  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223F4B4
@   - Called from 10 known site(s)
@ ======================================================================
sub_0223F3A4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0223F3A4 f0412de9
    mov      r8, r0                   @ 0223F3A8 0080a0e1
    mov      r7, r1                   @ 0223F3AC 0170a0e1
    mov      r6, r2                   @ 0223F3B0 0260a0e1
    mov      r5, r3                   @ 0223F3B4 0350a0e1
    mov      r4, #0                   @ 0223F3B8 0040a0e3
    bl       thunk_0207B3A0           @ 0223F3BC f7eff8eb
    cmp      r0, #0                   @ 0223F3C0 000050e3
    beq      loc_0223F3DC             @ 0223F3C4 0400000a
    ldrsh    r0, [sp, #0x1c]          @ 0223F3C8 fc01dde1
    cmp      r0, #0                   @ 0223F3CC 000050e3
    addeq    r0, r4, #1               @ 0223F3D0 01008402
    lsleq    r0, r0, #0x10            @ 0223F3D4 0008a001
    asreq    r4, r0, #0x10            @ 0223F3D8 4048a001
loc_0223F3DC:
    bl       thunk_0207B390           @ 0223F3DC ebeff8eb
    cmp      r0, #0                   @ 0223F3E0 000050e3
    beq      loc_0223F3FC             @ 0223F3E4 0400000a
    ldrsh    r0, [sp, #0x1c]          @ 0223F3E8 fc01dde1
    cmp      r0, #1                   @ 0223F3EC 010050e3
    addeq    r0, r4, #1               @ 0223F3F0 01008402
    lsleq    r0, r0, #0x10            @ 0223F3F4 0008a001
    asreq    r4, r0, #0x10            @ 0223F3F8 4048a001
loc_0223F3FC:
    bl       touch_get_flag           @ 0223F3FC d7eff8eb
    cmp      r0, #0                   @ 0223F400 000050e3
    beq      loc_0223F41C             @ 0223F404 0400000a
    ldrsh    r0, [sp, #0x1c]          @ 0223F408 fc01dde1
    cmp      r0, #2                   @ 0223F40C 020050e3
    addeq    r0, r4, #1               @ 0223F410 01008402
    lsleq    r0, r0, #0x10            @ 0223F414 0008a001
    asreq    r4, r0, #0x10            @ 0223F418 4048a001
loc_0223F41C:
    cmp      r4, #0                   @ 0223F41C 000054e3
    beq      sub_0223F4B4             @ 0223F420 2300000a
    bl       touch_get_x              @ 0223F424 e1eff8eb
    lsl      r0, r0, #0x10            @ 0223F428 0008a0e1
    asr      r4, r0, #0x10            @ 0223F42C 4048a0e1
    bl       touch_get_y              @ 0223F430 e2eff8eb
    ldrsh    r1, [sp, #0x18]          @ 0223F434 f811dde1
    lsl      r0, r0, #0x10            @ 0223F438 0008a0e1
    asr      r0, r0, #0x10            @ 0223F43C 4008a0e1
    cmp      r1, #0                   @ 0223F440 000051e3
    bne      loc_0223F488             @ 0223F444 0f00001a
    add      r1, r6, r6, lsr #31      @ 0223F448 a61f86e0
    sub      r2, r8, r1, asr #1       @ 0223F44C c12048e0
    cmp      r4, r2                   @ 0223F450 020054e1
    blt      sub_0223F4B4             @ 0223F454 160000ba
    add      r1, r8, r1, asr #1       @ 0223F458 c11088e0
    cmp      r4, r1                   @ 0223F45C 010054e1
    bge      sub_0223F4B4             @ 0223F460 130000aa
    add      r1, r5, r5, lsr #31      @ 0223F464 a51f85e0
    sub      r2, r7, r1, asr #1       @ 0223F468 c12047e0
    cmp      r0, r2                   @ 0223F46C 020050e1
    blt      sub_0223F4B4             @ 0223F470 0f0000ba
    add      r1, r7, r1, asr #1       @ 0223F474 c11087e0
    cmp      r0, r1                   @ 0223F478 010050e1
    bge      sub_0223F4B4             @ 0223F47C 0c0000aa
    mov      r0, #1                   @ 0223F480 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0223F484 f081bde8
loc_0223F488:
    cmp      r4, r8                   @ 0223F488 080054e1
    blt      sub_0223F4B4             @ 0223F48C 080000ba
    add      r1, r8, r6               @ 0223F490 061088e0
    cmp      r4, r1                   @ 0223F494 010054e1
    bge      sub_0223F4B4             @ 0223F498 050000aa
    cmp      r0, r7                   @ 0223F49C 070050e1
    blt      sub_0223F4B4             @ 0223F4A0 030000ba
    add      r1, r7, r5               @ 0223F4A4 051087e0
    cmp      r0, r1                   @ 0223F4A8 010050e1
    movlt    r0, #1                   @ 0223F4AC 0100a0b3
    poplt    {r4, r5, r6, r7, r8, pc} @ 0223F4B0 f081bdb8

@ ======================================================================
@ sub_0223F4B4  [arm]  addr=0x0223F4B4 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F4B4:
    .arm
    mov      r0, #0                   @ 0223F4B4 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0223F4B8 f081bde8

@ ======================================================================
@ sub_0223F4BC  [arm]  addr=0x0223F4BC size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223F5F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F4BC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0223F4BC f8432de9
    sub      sp, sp, #0x30            @ 0223F4C0 30d04de2
    ldr      r6, [pc, #0x14c]         @ 0223F4C4 4c619fe5 | ptr 0x0225EF6C
    add      r4, sp, #0               @ 0223F4C8 00408de2
    ldm      r6!, {r0, r1, r2, r3}    @ 0223F4CC 0f00b6e8
    mov      r5, r4                   @ 0223F4D0 0450a0e1
    stm      r4!, {r0, r1, r2, r3}    @ 0223F4D4 0f00a4e8
    ldm      r6!, {r0, r1, r2, r3}    @ 0223F4D8 0f00b6e8
    stm      r4!, {r0, r1, r2, r3}    @ 0223F4DC 0f00a4e8
    ldm      r6, {r0, r1, r2, r3}     @ 0223F4E0 0f0096e8
    stm      r4, {r0, r1, r2, r3}     @ 0223F4E4 0f0084e8
    bl       thunk_0207B3A0           @ 0223F4E8 aceff8eb
    cmp      r0, #0                   @ 0223F4EC 000050e3
    beq      loc_0223F60C             @ 0223F4F0 4500000a
    bl       touch_get_x              @ 0223F4F4 adeff8eb
    ldr      r4, [pc, #0x11c]         @ 0223F4F8 1c419fe5
    ldr      r1, [r4]                 @ 0223F4FC 001094e5
    ldr      r1, [r1, #4]             @ 0223F500 041091e5
    add      r0, r1, r0               @ 0223F504 000081e0
    lsl      r0, r0, #0x10            @ 0223F508 0008a0e1
    asr      r6, r0, #0x10            @ 0223F50C 4068a0e1
    bl       touch_get_y              @ 0223F510 aaeff8eb
    ldr      r1, [r4]                 @ 0223F514 001094e5
    ldr      r1, [r1, #8]             @ 0223F518 081091e5
    add      r0, r1, r0               @ 0223F51C 000081e0
    lsl      r0, r0, #0x10            @ 0223F520 0008a0e1
    asr      r0, r0, #0x10            @ 0223F524 4008a0e1
    cmp      r0, #0x84                @ 0223F528 840050e3
    ble      sub_0223F5F4             @ 0223F52C 300000da
    sub      r0, r0, #0x84            @ 0223F530 840040e2
    lsl      r0, r0, #0x10            @ 0223F534 0008a0e1
    asr      r0, r0, #0x10            @ 0223F538 4008a0e1
    bl       sub_02023CB0             @ 0223F53C db91f7eb
    ldr      r1, [pc, #0xd8]          @ 0223F540 d8109fe5
    bl       sub_02024D6C             @ 0223F544 0896f7eb
    mov      r8, r0                   @ 0223F548 0080a0e1
    mov      r7, #0                   @ 0223F54C 0070a0e3

@ ======================================================================
@ sub_0223F550  [arm]  addr=0x0223F550 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223F5E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F550:
    .arm
    lsl      sb, r7, #1               @ 0223F550 8790a0e1
    add      r0, r5, sb, lsl #2       @ 0223F554 090185e0
    ldr      r0, [r0, #4]             @ 0223F558 040090e5
    ldr      r1, [r5, sb, lsl #2]     @ 0223F55C 091195e7
    bl       sub_02024AE8             @ 0223F560 6095f7eb
    mov      r1, r0                   @ 0223F564 0010a0e1
    mov      r0, r8                   @ 0223F568 0800a0e1
    bl       sub_020246D8             @ 0223F56C 5994f7eb
    mov      r1, r0                   @ 0223F570 0010a0e1
    ldr      r0, [r5, sb, lsl #2]     @ 0223F574 090195e7
    bl       sub_020248B8             @ 0223F578 ce94f7eb
    add      r1, r5, sb, lsl #2       @ 0223F57C 091185e0
    mov      r4, r0                   @ 0223F580 0040a0e1
    ldr      r0, [r1, #0xc]           @ 0223F584 0c0091e5
    ldr      r1, [r1, #8]             @ 0223F588 081091e5
    bl       sub_02024AE8             @ 0223F58C 5595f7eb
    mov      r1, r0                   @ 0223F590 0010a0e1
    mov      r0, r8                   @ 0223F594 0800a0e1
    bl       sub_020246D8             @ 0223F598 4e94f7eb
    add      r2, r5, sb, lsl #2       @ 0223F59C 092185e0
    mov      r1, r0                   @ 0223F5A0 0010a0e1
    ldr      r0, [r2, #8]             @ 0223F5A4 080092e5
    bl       sub_020248B8             @ 0223F5A8 c294f7eb
    mov      sb, r0                   @ 0223F5AC 0090a0e1
    mov      r0, r6                   @ 0223F5B0 0600a0e1
    bl       sub_02023CB0             @ 0223F5B4 bd91f7eb
    mov      r1, r4                   @ 0223F5B8 0410a0e1
    bl       #0x2023a48               @ 0223F5BC 2191f7eb
    blo      sub_0223F5E0             @ 0223F5C0 0600003a
    mov      r0, r6                   @ 0223F5C4 0600a0e1
    bl       sub_02023CB0             @ 0223F5C8 b891f7eb
    mov      r1, sb                   @ 0223F5CC 0910a0e1
    bl       sub_02023B68             @ 0223F5D0 6491f7eb
    addlo    sp, sp, #0x30            @ 0223F5D4 30d08d32
    movlo    r0, r7                   @ 0223F5D8 0700a031
    poplo    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0223F5DC f883bd38

@ ======================================================================
@ sub_0223F5E0  [arm]  addr=0x0223F5E0 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223F550
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F5E0:
    .arm
    add      r0, r7, #1               @ 0223F5E0 010087e2
    lsl      r0, r0, #0x10            @ 0223F5E4 0008a0e1
    asr      r7, r0, #0x10            @ 0223F5E8 4078a0e1
    cmp      r7, #5                   @ 0223F5EC 050057e3
    blt      sub_0223F550             @ 0223F5F0 d6ffffba

@ ======================================================================
@ sub_0223F5F4  [arm]  addr=0x0223F5F4 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F5F4:
    .arm
    bl       touch_get_x              @ 0223F5F4 6deff8eb
    cmp      r0, #0x80                @ 0223F5F8 800050e3
    mvnlo    r0, #1                   @ 0223F5FC 0100e033
    add      sp, sp, #0x30            @ 0223F600 30d08de2
    mvnhs    r0, #2                   @ 0223F604 0200e023
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0223F608 f883bde8
loc_0223F60C:
    mvn      r0, #0                   @ 0223F60C 0000e0e3
    add      sp, sp, #0x30            @ 0223F610 30d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0223F614 f883bde8
    .word    0x0225EF6C          @ 0223F618
    .word    0x0225F900          @ 0223F61C
    .word    0x42F80000          @ 0223F620

@ ======================================================================
@ sub_0223F624  [arm]  addr=0x0223F624 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F624:
    .arm
    ldr      ip, [pc, #0x10]          @ 0223F624 10c09fe5 | func pointer
    mov      r0, #5                   @ 0223F628 0500a0e3
    mov      r1, #1                   @ 0223F62C 0110a0e3
    mov      r2, #4                   @ 0223F630 0420a0e3
    mov      r3, #0                   @ 0223F634 0030a0e3
    bx       ip                       @ 0223F638 1cff2fe1
    .word    0x020A5658          @ 0223F63C

@ ======================================================================
@ thunk_0223F640  [arm]  addr=0x0223F640 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0223F640:
    .arm
    ldr      ip, [pc, #4]             @ 0223F640 04c09fe5 | func pointer
    mov      r0, #5                   @ 0223F644 0500a0e3
    bx       ip                       @ 0223F648 1cff2fe1
    .word    0x020A5818          @ 0223F64C

@ ======================================================================
@ sub_0223F650  [arm]  addr=0x0223F650 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F650:
    .arm
    ldr      ip, [pc, #8]             @ 0223F650 08c09fe5 | func pointer
    mov      r1, r0                   @ 0223F654 0010a0e1
    mov      r0, #5                   @ 0223F658 0500a0e3
    bx       ip                       @ 0223F65C 1cff2fe1
    .word    0x020A586C          @ 0223F660

@ ======================================================================
@ sub_0223F664  [arm]  addr=0x0223F664 size=0xD0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0223F664:
    .arm
    push     {r3, lr}                 @ 0223F664 08402de9
    ldr      r2, [pc, #0x44]          @ 0223F668 44209fe5
    mov      lr, #1                   @ 0223F66C 01e0a0e3
    ldr      r1, [r2]                 @ 0223F670 001092e5
    mov      ip, #0xa                 @ 0223F674 0ac0a0e3
    add      r1, r1, #0xa00           @ 0223F678 0a1c81e2
    strh     lr, [r1, #0xe8]          @ 0223F67C b8eec1e1
    ldr      r1, [r2]                 @ 0223F680 001092e5
    mov      r3, #2                   @ 0223F684 0230a0e3
    add      r1, r1, #0xa00           @ 0223F688 0a1c81e2
    strh     ip, [r1, #0xea]          @ 0223F68C bacec1e1
    ldr      r1, [r2]                 @ 0223F690 001092e5
    add      r1, r1, #0xa00           @ 0223F694 0a1c81e2
    strh     r0, [r1, #0xf0]          @ 0223F698 b00fc1e1
    ldr      r0, [r2]                 @ 0223F69C 000092e5
    strh     r3, [r0, #0x26]          @ 0223F6A0 b632c0e1
    ldr      r0, [r2]                 @ 0223F6A4 000092e5
    add      r0, r0, #0xa00           @ 0223F6A8 0a0c80e2
    strh     lr, [r0, #0xf8]          @ 0223F6AC b8efc0e1
    pop      {r3, pc}                 @ 0223F6B0 0880bde8
    .word    0x0225F900          @ 0223F6B4
    .word    0xE59F0018          @ 0223F6B8
    .word    0xE5900000          @ 0223F6BC
    .word    0xE2800C0A          @ 0223F6C0
    .word    0xE1D01EF8          @ 0223F6C4
    .word    0xE3510004          @ 0223F6C8
    .word    0x03A0100A          @ 0223F6CC
    .word    0x01C01EB8          @ 0223F6D0
    .word    0xE12FFF1E          @ 0223F6D4
    .word    0x0225F900          @ 0223F6D8
    .word    0xE59F0020          @ 0223F6DC
    .word    0xE5900000          @ 0223F6E0
    .word    0xE2800C0A          @ 0223F6E4
    .word    0xE1D00EF8          @ 0223F6E8
    .word    0xE3500000          @ 0223F6EC
    .word    0x13A00001          @ 0223F6F0
    .word    0x03A00000          @ 0223F6F4
    .word    0xE1A00800          @ 0223F6F8
    .word    0xE1A00840          @ 0223F6FC
    .word    0xE12FFF1E          @ 0223F700
    .word    0x0225F900          @ 0223F704
    .word    0xE59F0020          @ 0223F708
    .word    0xE5900000          @ 0223F70C
    .word    0xE2800C0A          @ 0223F710
    .word    0xE1D00EFA          @ 0223F714
    .word    0xE3500000          @ 0223F718
    .word    0x13A00001          @ 0223F71C
    .word    0x03A00000          @ 0223F720
    .word    0xE1A00800          @ 0223F724
    .word    0xE1A00840          @ 0223F728
    .word    0xE12FFF1E          @ 0223F72C
    .word    0x0225F900          @ 0223F730

@ ======================================================================
@ sub_0223F734  [arm]  addr=0x0223F734 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F734:
    .arm
    push     {r3, r4, r5, lr}         @ 0223F734 38402de9
    ldr      r4, [pc, #0x78]          @ 0223F738 78409fe5
    mov      r5, #0                   @ 0223F73C 0050a0e3
    ldr      r1, [r4]                 @ 0223F740 001094e5
    mov      r0, r5                   @ 0223F744 0500a0e1
    add      r1, r1, #0xa00           @ 0223F748 0a1c81e2
    strh     r5, [r1, #0xe8]          @ 0223F74C b85ec1e1
    ldr      r2, [r4]                 @ 0223F750 002094e5
    mov      r1, #2                   @ 0223F754 0210a0e3
    add      r2, r2, #0xa00           @ 0223F758 0a2c82e2
    strh     r5, [r2, #0xec]          @ 0223F75C bc5ec2e1
    ldr      r2, [r4]                 @ 0223F760 002094e5
    add      r2, r2, #0xa00           @ 0223F764 0a2c82e2
    strh     r5, [r2, #0xee]          @ 0223F768 be5ec2e1
    ldr      r2, [r4]                 @ 0223F76C 002094e5
    str      r5, [r2, #0xaf4]         @ 0223F770 f45a82e5
    ldr      r2, [r4]                 @ 0223F774 002094e5
    add      r2, r2, #0xa00           @ 0223F778 0a2c82e2
    strh     r5, [r2, #0xf8]          @ 0223F77C b85fc2e1
    ldr      r2, [r4]                 @ 0223F780 002094e5
    add      r2, r2, #0x2dc           @ 0223F784 b72f82e2
    add      r2, r2, #0x800           @ 0223F788 022b82e2
    bl       sub_020CA784             @ 0223F78C fc2bfaeb
    mvn      r2, #0                   @ 0223F790 0020e0e3

@ ======================================================================
@ sub_0223F794  [arm]  addr=0x0223F794 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223F794
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F794:
    .arm
    add      r0, r5, #1               @ 0223F794 010085e2
    ldr      r1, [r4]                 @ 0223F798 001094e5
    lsl      r0, r0, #0x10            @ 0223F79C 0008a0e1
    add      r1, r1, r5, lsl #2       @ 0223F7A0 051181e0
    asr      r5, r0, #0x10            @ 0223F7A4 4058a0e1
    str      r2, [r1, #0xac8]         @ 0223F7A8 c82a81e5
    cmp      r5, #5                   @ 0223F7AC 050055e3
    blt      sub_0223F794             @ 0223F7B0 f7ffffba
    pop      {r3, r4, r5, pc}         @ 0223F7B4 3880bde8
    .word    0x0225F900          @ 0223F7B8

@ ======================================================================
@ sub_0223F7BC  [arm]  addr=0x0223F7BC size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F7BC:
    .arm
    push     {r3, r4, r5, lr}         @ 0223F7BC 38402de9
    ldr      r4, [pc, #0x80]          @ 0223F7C0 80409fe5
    mov      r5, #0                   @ 0223F7C4 0050a0e3
    ldr      r1, [r4]                 @ 0223F7C8 001094e5
    mov      r0, r5                   @ 0223F7CC 0500a0e1
    add      r1, r1, #0x2dc           @ 0223F7D0 b71f81e2
    add      r2, r1, #0x800           @ 0223F7D4 022b81e2
    mov      r1, #2                   @ 0223F7D8 0210a0e3
    bl       sub_020CA888             @ 0223F7DC 292cfaeb

@ ======================================================================
@ sub_0223F7E0  [arm]  addr=0x0223F7E0 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223F7E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F7E0:
    .arm
    ldr      r0, [r4]                 @ 0223F7E0 000094e5
    add      r0, r0, #0x2c8           @ 0223F7E4 b20f80e2
    add      r0, r0, #0x800           @ 0223F7E8 020b80e2
    add      r0, r0, r5, lsl #2       @ 0223F7EC 050180e0
    bl       sub_020CA9D4             @ 0223F7F0 772cfaeb
    add      r0, r5, #1               @ 0223F7F4 010085e2
    lsl      r0, r0, #0x10            @ 0223F7F8 0008a0e1
    asr      r5, r0, #0x10            @ 0223F7FC 4058a0e1
    cmp      r5, #5                   @ 0223F800 050055e3
    blt      sub_0223F7E0             @ 0223F804 f5ffffba
    ldr      r4, [pc, #0x38]          @ 0223F808 38409fe5
    ldr      r1, [r4]                 @ 0223F80C 001094e5
    ldrb     r0, [r1, #0xee0]         @ 0223F810 e00ed1e5
    cmp      r0, #0                   @ 0223F814 000050e3
    popeq    {r3, r4, r5, pc}         @ 0223F818 3880bd08
    add      r0, r1, #0x228           @ 0223F81C 8a0f81e2
    add      r0, r0, #0xc00           @ 0223F820 030b80e2
    bl       sub_020892D0             @ 0223F824 a926f9eb
    ldr      r0, [r4]                 @ 0223F828 000094e5
    add      r0, r0, #0x228           @ 0223F82C 8a0f80e2
    add      r0, r0, #0xc00           @ 0223F830 030b80e2
    bl       sub_02089218             @ 0223F834 7726f9eb
    ldr      r0, [r4]                 @ 0223F838 000094e5
    mov      r1, #0                   @ 0223F83C 0010a0e3
    strb     r1, [r0, #0xee0]         @ 0223F840 e01ec0e5
    pop      {r3, r4, r5, pc}         @ 0223F844 3880bde8
    .word    0x0225F900          @ 0223F848

@ ======================================================================
@ sub_0223F84C  [arm]  addr=0x0223F84C size=0x148  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223F994
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F84C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0223F84C f84f2de9
    sub      sp, sp, #0xa0            @ 0223F850 a0d04de2
    ldr      r4, [pc, #0x8d4]         @ 0223F854 d4489fe5
    mov      r5, #0x20                @ 0223F858 2050a0e3
    ldr      r0, [r4]                 @ 0223F85C 000094e5
    mov      r6, #3                   @ 0223F860 0360a0e3
    add      r0, r0, #0xa00           @ 0223F864 0a0c80e2
    ldrsh    r1, [r0, #0xe8]          @ 0223F868 f81ed0e1
    mov      r8, #1                   @ 0223F86C 0180a0e3
    mov      r7, #0                   @ 0223F870 0070a0e3
    cmp      r1, #1                   @ 0223F874 010051e3
    beq      loc_0223F890             @ 0223F878 0400000a
    cmp      r1, #2                   @ 0223F87C 020051e3
    beq      loc_0223F958             @ 0223F880 3400000a
    cmp      r1, #3                   @ 0223F884 030051e3
    beq      loc_0223FA34             @ 0223F888 6900000a
    b        loc_0223FA80             @ 0223F88C 7b0000ea
loc_0223F890:
    ldrsh    r0, [r0, #0xf0]          @ 0223F890 f00fd0e1
    mov      r5, #0xc9                @ 0223F894 c950a0e3
    cmp      r0, #1                   @ 0223F898 010050e3
    moveq    r5, #0xcd                @ 0223F89C cd50a003
    mov      r0, r5                   @ 0223F8A0 0500a0e1
    bl       thunk_02088128           @ 0223F8A4 1f22f9eb
    str      r7, [sp]                 @ 0223F8A8 00708de5
    str      r7, [sp, #4]             @ 0223F8AC 04708de5
    mov      r0, r8                   @ 0223F8B0 0800a0e1
    mov      r1, r6                   @ 0223F8B4 0610a0e1
    mov      r2, r5                   @ 0223F8B8 0520a0e1
    mov      r3, r7                   @ 0223F8BC 0730a0e1
    str      r7, [sp, #8]             @ 0223F8C0 08708de5
    bl       sub_02087A48             @ 0223F8C4 5f20f9eb
    mov      r0, r5                   @ 0223F8C8 0500a0e1
    bl       sub_020881FC             @ 0223F8CC 4a22f9eb
    ldr      r1, [r4]                 @ 0223F8D0 001094e5
    mov      r0, r8                   @ 0223F8D4 0800a0e1
    add      r3, r1, #0xa00           @ 0223F8D8 0a3c81e2
    ldrsh    r5, [r3, #0xe8]          @ 0223F8DC f85ed3e1
    mov      r1, r6                   @ 0223F8E0 0610a0e1
    mov      r2, r7                   @ 0223F8E4 0720a0e1
    add      r5, r5, #1               @ 0223F8E8 015085e2
    strh     r5, [r3, #0xe8]          @ 0223F8EC b85ec3e1
    ldr      r5, [r4]                 @ 0223F8F0 005094e5
    mov      r3, #0x20                @ 0223F8F4 2030a0e3
    add      r5, r5, #0xa00           @ 0223F8F8 0a5c85e2
    strh     r7, [r5, #0xec]          @ 0223F8FC bc7ec5e1
    ldr      r5, [r4]                 @ 0223F900 005094e5
    add      r5, r5, #0xa00           @ 0223F904 0a5c85e2
    strh     r7, [r5, #0xee]          @ 0223F908 be7ec5e1
    ldr      r5, [r4]                 @ 0223F90C 005094e5
    str      r7, [r5, #0xaf4]         @ 0223F910 f47a85e5
    bl       sub_0207FB50             @ 0223F914 8d00f9eb
    ldr      r1, [r4]                 @ 0223F918 001094e5
    mov      r0, r8                   @ 0223F91C 0800a0e1
    ldr      r2, [r1, #0xaf4]         @ 0223F920 f42a91e5
    mov      r1, r6                   @ 0223F924 0610a0e1
    mov      r3, r2                   @ 0223F928 0230a0e1
    bl       math_0207FC2C            @ 0223F92C be00f9eb
    mov      r3, #0x80                @ 0223F930 8030a0e3
    str      r3, [sp]                 @ 0223F934 00308de5
    ldr      r2, [r4]                 @ 0223F938 002094e5
    mov      r0, r8                   @ 0223F93C 0800a0e1
    add      r2, r2, #0xa00           @ 0223F940 0a2c82e2
    ldrsh    r2, [r2, #0xec]          @ 0223F944 fc2ed2e1
    mov      r1, r6                   @ 0223F948 0610a0e1
loc_0223F94C:
    rsb      r2, r2, #0               @ 0223F94C 002062e2
    bl       sub_0207FBE0             @ 0223F950 a200f9eb
    b        loc_0223FA80             @ 0223F954 490000ea
loc_0223F958:
    ldrsh    r1, [r0, #0xec]          @ 0223F958 fc1ed0e1
    add      r1, r1, #0x14            @ 0223F95C 141081e2
    strh     r1, [r0, #0xec]          @ 0223F960 bc1ec0e1
    ldr      r0, [r4]                 @ 0223F964 000094e5
    add      r0, r0, #0xa00           @ 0223F968 0a0c80e2
    ldrsh    r1, [r0, #0xec]          @ 0223F96C fc1ed0e1
    cmp      r1, #0x168               @ 0223F970 5a0f51e3
    blt      sub_0223F994             @ 0223F974 060000ba
    sub      r1, r1, #0x168           @ 0223F978 5a1f41e2
    strh     r1, [r0, #0xec]          @ 0223F97C bc1ec0e1
    ldr      r0, [r4]                 @ 0223F980 000094e5
    add      r0, r0, #0xa00           @ 0223F984 0a0c80e2
    ldrsh    r1, [r0, #0xee]          @ 0223F988 fe1ed0e1
    add      r1, r1, #1               @ 0223F98C 011081e2
    strh     r1, [r0, #0xee]          @ 0223F990 be1ec0e1

@ ======================================================================
@ sub_0223F994  [arm]  addr=0x0223F994 size=0x7B0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0223F994:
    .arm
    mov      r5, #0x1000              @ 0223F994 015aa0e3
    mov      r0, r5                   @ 0223F998 0500a0e1
    mov      r1, #0x24000             @ 0223F99C 0919a0e3
    bl       math_020011E8            @ 0223F9A0 1006f7eb
    ldr      r2, [r4]                 @ 0223F9A4 002094e5
    ldr      r1, [r2, #0xaf4]         @ 0223F9A8 f41a92e5
    add      r0, r1, r0               @ 0223F9AC 000081e0
    str      r0, [r2, #0xaf4]         @ 0223F9B0 f40a82e5
    ldr      r2, [r4]                 @ 0223F9B4 002094e5
    add      r0, r2, #0xa00           @ 0223F9B8 0a0c82e2
    ldrsh    r1, [r0, #0xee]          @ 0223F9BC fe1ed0e1
    cmp      r1, #2                   @ 0223F9C0 020051e3
    ldrshge  r0, [r0, #0xec]          @ 0223F9C4 fc0ed0a1
    cmpge    r0, #0                   @ 0223F9C8 000050a3
    bne      loc_0223F9FC             @ 0223F9CC 0a00001a
    str      r5, [r2, #0xaf4]         @ 0223F9D0 f45a82e5
    ldr      r1, [r4]                 @ 0223F9D4 001094e5
    mov      r0, #1                   @ 0223F9D8 0100a0e3
    add      r5, r1, #0xa00           @ 0223F9DC 0a5c81e2
    ldrsh    r3, [r5, #0xe8]          @ 0223F9E0 f83ed5e1
    mov      r1, r0                   @ 0223F9E4 0010a0e1
    mov      r2, r0                   @ 0223F9E8 0020a0e1
    add      sb, r3, #1               @ 0223F9EC 019083e2
    mov      r3, #0x14                @ 0223F9F0 1430a0e3
    strh     sb, [r5, #0xe8]          @ 0223F9F4 b89ec5e1
    bl       sub_020797EC             @ 0223F9F8 7be7f8eb
loc_0223F9FC:
    ldr      r0, [r4]                 @ 0223F9FC 000094e5
    mov      r1, r6                   @ 0223FA00 0610a0e1
    ldr      r2, [r0, #0xaf4]         @ 0223FA04 f42a90e5
    mov      r0, r8                   @ 0223FA08 0800a0e1
    mov      r3, r2                   @ 0223FA0C 0230a0e1
    bl       math_0207FC2C            @ 0223FA10 8500f9eb
    mov      r3, #0x80                @ 0223FA14 8030a0e3
    str      r3, [sp]                 @ 0223FA18 00308de5
    ldr      r1, [r4]                 @ 0223FA1C 001094e5
    mov      r0, r8                   @ 0223FA20 0800a0e1
    add      r1, r1, #0xa00           @ 0223FA24 0a1c81e2
    ldrsh    r2, [r1, #0xec]          @ 0223FA28 fc2ed1e1
    mov      r1, r6                   @ 0223FA2C 0610a0e1
    b        loc_0223F94C             @ 0223FA30 c5ffffea
loc_0223FA34:
    mov      r0, r8                   @ 0223FA34 0800a0e1
    bl       sub_02079920             @ 0223FA38 b8e7f8eb
    cmp      r0, #0                   @ 0223FA3C 000050e3
    beq      loc_0223FA80             @ 0223FA40 0e00000a
    ldr      r0, [r4]                 @ 0223FA44 000094e5
    mov      r1, r6                   @ 0223FA48 0610a0e1
    add      r4, r0, #0xa00           @ 0223FA4C 0a4c80e2
    mov      r0, r8                   @ 0223FA50 0800a0e1
    mov      r2, r7                   @ 0223FA54 0720a0e1
    mov      r3, r7                   @ 0223FA58 0730a0e1
    strh     r7, [r4, #0xe8]          @ 0223FA5C b87ec4e1
    bl       sub_0207FB50             @ 0223FA60 3a00f9eb
    str      r5, [sp]                 @ 0223FA64 00508de5
    mov      r0, r8                   @ 0223FA68 0800a0e1
    mov      r1, r6                   @ 0223FA6C 0610a0e1
    mov      r2, r7                   @ 0223FA70 0720a0e1
    mov      r3, r7                   @ 0223FA74 0730a0e1
    stmib    sp, {r5, r7}             @ 0223FA78 a0008de9
    bl       gfx_draw_clipped         @ 0223FA7C 9cf6f8eb
loc_0223FA80:
    ldr      r5, [pc, #0x6a8]         @ 0223FA80 a8569fe5
    mov      r8, #0x20                @ 0223FA84 2080a0e3
    ldr      r2, [r5]                 @ 0223FA88 002095e5
    mov      r6, #3                   @ 0223FA8C 0360a0e3
    add      r0, r2, #0xa00           @ 0223FA90 0a0c82e2
    ldrsh    r1, [r0, #0xea]          @ 0223FA94 fa1ed0e1
    mov      r4, #1                   @ 0223FA98 0140a0e3
    cmp      r1, #0                   @ 0223FA9C 000051e3
    addeq    sp, sp, #0xa0            @ 0223FAA0 a0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0223FAA4 f88fbd08
    cmp      r1, #0xf                 @ 0223FAA8 0f0051e3
    addls    pc, pc, r1, lsl #2       @ 0223FAAC 01f18f90
    b        loc_02240128             @ 0223FAB0 9c0100ea
    .word    0xEA00019B          @ 0223FAB4
    .word    0xEA00000D          @ 0223FAB8
    .word    0xEA000199          @ 0223FABC
    .word    0xEA000198          @ 0223FAC0
    .word    0xEA000197          @ 0223FAC4
    .word    0xEA000196          @ 0223FAC8
    .word    0xEA000195          @ 0223FACC
    .word    0xEA000194          @ 0223FAD0
    .word    0xEA000193          @ 0223FAD4
    .word    0xEA000192          @ 0223FAD8
    .word    0xEA00000D          @ 0223FADC
    .word    0xEA000024          @ 0223FAE0
    .word    0xEA000034          @ 0223FAE4
    .word    0xEA000129          @ 0223FAE8
    .word    0xEA000150          @ 0223FAEC
    .word    0xEA00015B          @ 0223FAF0
    .word    0xE3A00000          @ 0223FAF4
    .word    0xEBF8E788          @ 0223FAF8
    .word    0xE3500000          @ 0223FAFC
    .word    0x15950000          @ 0223FB00
    .word    0x13A0100A          @ 0223FB04
    .word    0x12800C0A          @ 0223FB08
    .word    0x11C01EBA          @ 0223FB0C
    .word    0xE28DD0A0          @ 0223FB10
    .word    0xE8BD8FF8          @ 0223FB14
    .word    0xE1A00007          @ 0223FB18
    .word    0xE1A01007          @ 0223FB1C
    .word    0xE58D6000          @ 0223FB20
    .word    0xE3A02002          @ 0223FB24
    .word    0xE1A03004          @ 0223FB28
    .word    0xEBF90059          @ 0223FB2C
    .word    0xE58D7000          @ 0223FB30
    .word    0xE5950000          @ 0223FB34
    .word    0xE3A0200B          @ 0223FB38
    .word    0xE2800C0A          @ 0223FB3C
    .word    0xE1D03FFC          @ 0223FB40
    .word    0xE1A01007          @ 0223FB44
    .word    0xE3A00063          @ 0223FB48
    .word    0xE1620283          @ 0223FB4C
    .word    0xE2822001          @ 0223FB50
    .word    0xE3A0300C          @ 0223FB54
    .word    0xEBF93879          @ 0223FB58
    .word    0xE5950000          @ 0223FB5C
    .word    0xE28DD0A0          @ 0223FB60
    .word    0xE2800C0A          @ 0223FB64
    .word    0xE1D01EFA          @ 0223FB68
    .word    0xE2811001          @ 0223FB6C
    .word    0xE1C01EBA          @ 0223FB70
    .word    0xE8BD8FF8          @ 0223FB74
    .word    0xEBF938D3          @ 0223FB78
    .word    0xE3500000          @ 0223FB7C
    .word    0x128DD0A0          @ 0223FB80
    .word    0x18BD8FF8          @ 0223FB84
    .word    0xE5951000          @ 0223FB88
    .word    0xE3A00000          @ 0223FB8C
    .word    0xE2812C0A          @ 0223FB90
    .word    0xE1D23EFA          @ 0223FB94
    .word    0xE1A01000          @ 0223FB98
    .word    0xE2833001          @ 0223FB9C
    .word    0xE1C23EBA          @ 0223FBA0
    .word    0xE1A02004          @ 0223FBA4
    .word    0xE3A03002          @ 0223FBA8
    .word    0xE58D6000          @ 0223FBAC
    .word    0xEBF90038          @ 0223FBB0
    .word    0xE28DD0A0          @ 0223FBB4
    .word    0xE8BD8FF8          @ 0223FBB8
    .word    0xE5D20EE0          @ 0223FBBC
    .word    0xE3A0A002          @ 0223FBC0
    .word    0xE3500000          @ 0223FBC4
    .word    0x1A00001B          @ 0223FBC8
    .word    0xE28D9028          @ 0223FBCC
    .word    0xE1A00009          @ 0223FBD0
    .word    0xE1A01007          @ 0223FBD4
    .word    0xE3A02030          @ 0223FBD8
    .word    0xEBF720E9          @ 0223FBDC
    .word    0xE5950000          @ 0223FBE0
    .word    0xE3A02010          @ 0223FBE4
    .word    0xE2800F8A          @ 0223FBE8
    .word    0xE1A01009          @ 0223FBEC
    .word    0xE2800B03          @ 0223FBF0
    .word    0xE58D603C          @ 0223FBF4
    .word    0xE1CD84B8          @ 0223FBF8
    .word    0xE58D7028          @ 0223FBFC
    .word    0xE58D702C          @ 0223FC00
    .word    0xE58D7030          @ 0223FC04
    .word    0xE58D4034          @ 0223FC08
    .word    0xE58D7038          @ 0223FC0C
    .word    0xE58D7040          @ 0223FC10
    .word    0xE58D4044          @ 0223FC14
    .word    0xE1CD24BA          @ 0223FC18
    .word    0xE1CD74BC          @ 0223FC1C
    .word    0xE1CD74BE          @ 0223FC20
    .word    0xE1CD75B0          @ 0223FC24
    .word    0xEBF9248B          @ 0223FC28
    .word    0xE5951000          @ 0223FC2C
    .word    0xE5D10EE0          @ 0223FC30
    .word    0xE2800001          @ 0223FC34
    .word    0xE5C10EE0          @ 0223FC38
    .word    0xE3A060ED          @ 0223FC3C
    .word    0xE1A00006          @ 0223FC40
    .word    0xEBF92137          @ 0223FC44
    .word    0xE3A09000          @ 0223FC48
    .word    0xE58DA000          @ 0223FC4C
    .word    0xE58D9004          @ 0223FC50
    .word    0xE1A00009          @ 0223FC54
    .word    0xE1A01004          @ 0223FC58
    .word    0xE1A02006          @ 0223FC5C
    .word    0xE1A03009          @ 0223FC60
    .word    0xE58D9008          @ 0223FC64
    .word    0xEBF91F76          @ 0223FC68
    .word    0xE1A00006          @ 0223FC6C
    .word    0xEBF92161          @ 0223FC70
    .word    0xE1A00004          @ 0223FC74
    .word    0xEB0015CB          @ 0223FC78
    .word    0xE3A000B8          @ 0223FC7C
    .word    0xE58D0000          @ 0223FC80
    .word    0xE3A00040          @ 0223FC84
    .word    0xE28D7058          @ 0223FC88
    .word    0xE58D0004          @ 0223FC8C
    .word    0xE1A01008          @ 0223FC90
    .word    0xE1A00007          @ 0223FC94
    .word    0xE1A02004          @ 0223FC98
    .word    0xE3A03006          @ 0223FC9C
    .word    0xEBFA2AC1          @ 0223FCA0
    .word    0xE58D9000          @ 0223FCA4
    .word    0xE58D7004          @ 0223FCA8
    .word    0xE5950000          @ 0223FCAC
    .word    0xE59F647C          @ 0223FCB0
    .word    0xE2800FB7          @ 0223FCB4
    .word    0xE3A0B005          @ 0223FCB8
    .word    0xE2800B02          @ 0223FCBC
    .word    0xE1A01006          @ 0223FCC0
    .word    0xE1A02009          @ 0223FCC4
    .word    0xE1A0300B          @ 0223FCC8
    .word    0xEBFA2AC0          @ 0223FCCC
    .word    0xE3A000C0          @ 0223FCD0
    .word    0xE58D0000          @ 0223FCD4
    .word    0xE3A00030          @ 0223FCD8
    .word    0xE58D0004          @ 0223FCDC
    .word    0xE1A00007          @ 0223FCE0
    .word    0xE1A01008          @ 0223FCE4
    .word    0xE1A02004          @ 0223FCE8
    .word    0xE1A0300B          @ 0223FCEC
    .word    0xEBFA2AAD          @ 0223FCF0
    .word    0xE58D9000          @ 0223FCF4
    .word    0xE58D7004          @ 0223FCF8
    .word    0xE5950000          @ 0223FCFC
    .word    0xE1A01006          @ 0223FD00
    .word    0xE2800EAE          @ 0223FD04
    .word    0xE1A02009          @ 0223FD08
    .word    0xE1A0300B          @ 0223FD0C
    .word    0xEBFA2AAF          @ 0223FD10
    .word    0xE3A00078          @ 0223FD14
    .word    0xE58D0000          @ 0223FD18
    .word    0xE3A000B0          @ 0223FD1C
    .word    0xE58D0004          @ 0223FD20
    .word    0xE1A01008          @ 0223FD24
    .word    0xE1A02004          @ 0223FD28
    .word    0xE1A00007          @ 0223FD2C
    .word    0xE1A03009          @ 0223FD30
    .word    0xEBFA2A9C          @ 0223FD34
    .word    0xE58D9000          @ 0223FD38
    .word    0xE58D7004          @ 0223FD3C
    .word    0xE5950000          @ 0223FD40
    .word    0xE1A01006          @ 0223FD44
    .word    0xE2800FB9          @ 0223FD48
    .word    0xE1A0300B          @ 0223FD4C
    .word    0xE1A02009          @ 0223FD50
    .word    0xE2800B02          @ 0223FD54
    .word    0xEBFA2A9D          @ 0223FD58
    .word    0xE5950000          @ 0223FD5C
    .word    0xE28D800C          @ 0223FD60
    .word    0xE2800C0A          @ 0223FD64
    .word    0xE3A01028          @ 0223FD68
    .word    0xE1C01FBA          @ 0223FD6C
    .word    0xE3A04004          @ 0223FD70
    .word    0xE3A0200A          @ 0223FD74
    .word    0xE3A03003          @ 0223FD78
    .word    0xE1A00008          @ 0223FD7C
    .word    0xE1A01009          @ 0223FD80
    .word    0xE58D907C          @ 0223FD84
    .word    0xE58D9080          @ 0223FD88
    .word    0xE58DA084          @ 0223FD8C
    .word    0xE58D4088          @ 0223FD90
    .word    0xE58D2094          @ 0223FD94
    .word    0xE58D9098          @ 0223FD98
    .word    0xE58D309C          @ 0223FD9C
    .word    0xE3A06001          @ 0223FDA0
    .word    0xEBF72077          @ 0223FDA4
    .word    0xE5950000          @ 0223FDA8
    .word    0xE59F7384          @ 0223FDAC
    .word    0xE2800C0A          @ 0223FDB0
    .word    0xE1C09FB8          @ 0223FDB4
    .word    0xE3E04001          @ 0223FDB8
    .word    0xE3A0BF45          @ 0223FDBC
    .word    0xE10A7B89          @ 0223FDC0
    .word    0xE28A0C06          @ 0223FDC4
    .word    0xE1D00AF0          @ 0223FDC8
    .word    0xE3500000          @ 0223FDCC
    .word    0xBA00000E          @ 0223FDD0
    .word    0xE3A01000          @ 0223FDD4
    .word    0xEB004A88          @ 0223FDD8
    .word    0xE1A01000          @ 0223FDDC
    .word    0xE3510000          @ 0223FDE0
    .word    0xD1A00089          @ 0223FDE4
    .word    0xD18840B0          @ 0223FDE8
    .word    0xDA000007          @ 0223FDEC
    .word    0xE28A0C06          @ 0223FDF0
    .word    0xE1D00AF0          @ 0223FDF4
    .word    0xE1A02089          @ 0223FDF8
    .word    0xE18810B2          @ 0223FDFC
    .word    0xEBF9BA53          @ 0223FE00
    .word    0xE5950000          @ 0223FE04
    .word    0xE2800C0A          @ 0223FE08
    .word    0xE1C06FB8          @ 0223FE0C
    .word    0xE2890001          @ 0223FE10
    .word    0xE1A00800          @ 0223FE14
    .word    0xE1A09840          @ 0223FE18
    .word    0xE3590005          @ 0223FE1C
    .word    0xBAFFFFE6          @ 0223FE20
    .word    0xE59F4304          @ 0223FE24
    .word    0xE3A0A000          @ 0223FE28
    .word    0xE28D7016          @ 0223FE2C
    .word    0xE3E06000          @ 0223FE30
    .word    0xE59F02FC          @ 0223FE34
    .word    0xE3A01F45          @ 0223FE38
    .word    0xE02B019A          @ 0223FE3C
    .word    0xE28B0C06          @ 0223FE40
    .word    0xE1D00AF0          @ 0223FE44
    .word    0xE3500000          @ 0223FE48
    .word    0xBA000036          @ 0223FE4C
    .word    0xE3A0000C          @ 0223FE50
    .word    0xE58D008C          @ 0223FE54
    .word    0xE1A0020A          @ 0223FE58
    .word    0xE280901D          @ 0223FE5C
    .word    0xE28D007C          @ 0223FE60
    .word    0xE58D9090          @ 0223FE64
    .word    0xEBF93644          @ 0223FE68
    .word    0xE59F12C4          @ 0223FE6C
    .word    0xE3A02F45          @ 0223FE70
    .word    0xE028129A          @ 0223FE74
    .word    0xE5943000          @ 0223FE78
    .word    0xE083110A          @ 0223FE7C
    .word    0xE5810AC8          @ 0223FE80
    .word    0xE5940000          @ 0223FE84
    .word    0xE2881C06          @ 0223FE88
    .word    0xE080010A          @ 0223FE8C
    .word    0xE1D11AF0          @ 0223FE90
    .word    0xE5900AC8          @ 0223FE94
    .word    0xEBF93674          @ 0223FE98
    .word    0xE1A00007          @ 0223FE9C
    .word    0xE3A01000          @ 0223FEA0
    .word    0xE3A02010          @ 0223FEA4
    .word    0xEBF72036          @ 0223FEA8
    .word    0xE2880C06          @ 0223FEAC
    .word    0xE1D00AF0          @ 0223FEB0
    .word    0xE3A01001          @ 0223FEB4
    .word    0xEBF9B9F5          @ 0223FEB8
    .word    0xE1A0108A          @ 0223FEBC
    .word    0xE28D000C          @ 0223FEC0
    .word    0xE19000F1          @ 0223FEC4
    .word    0xE3500000          @ 0223FEC8
    .word    0xDA00000C          @ 0223FECC
    .word    0xE28B0C06          @ 0223FED0
    .word    0xE1D00AF0          @ 0223FED4
    .word    0xEBF9BA0A          @ 0223FED8
    .word    0xE3A01002          @ 0223FEDC
    .word    0xE58D1000          @ 0223FEE0
    .word    0xE1A01FC0          @ 0223FEE4
    .word    0xE3A02003          @ 0223FEE8
    .word    0xE1A03007          @ 0223FEEC
    .word    0xEBF994B0          @ 0223FEF0
    .word    0xE1A02009          @ 0223FEF4
    .word    0xE5940000          @ 0223FEF8
    .word    0xE3A0105C          @ 0223FEFC
    .word    0xEA000005          @ 0223FF00
    .word    0xE59F1230          @ 0223FF04
    .word    0xE1A00007          @ 0223FF08
    .word    0xEBF77A26          @ 0223FF0C
    .word    0xE5940000          @ 0223FF10
    .word    0xE1A02009          @ 0223FF14
    .word    0xE3A01040          @ 0223FF18
    .word    0xE2808F8A          @ 0223FF1C
    .word    0xE88D00C0          @ 0223FF20
    .word    0xE2880B03          @ 0223FF24
    .word    0xEA000008          @ 0223FF28
    .word    0xE5940000          @ 0223FF2C
    .word    0xE1A0220A          @ 0223FF30
    .word    0xE2808F8A          @ 0223FF34
    .word    0xE59F0200          @ 0223FF38
    .word    0xE58D6000          @ 0223FF3C
    .word    0xE58D0004          @ 0223FF40
    .word    0xE3A0100C          @ 0223FF44
    .word    0xE2880B03          @ 0223FF48
    .word    0xE282201D          @ 0223FF4C
    .word    0xE3A03000          @ 0223FF50
    .word    0xEBF924C8          @ 0223FF54
    .word    0xE2880B03          @ 0223FF58
    .word    0xEBF924D0          @ 0223FF5C
    .word    0xE28A0001          @ 0223FF60
    .word    0xE1A00800          @ 0223FF64
    .word    0xE1A0A840          @ 0223FF68
    .word    0xE35A0005          @ 0223FF6C
    .word    0xBAFFFFAF          @ 0223FF70
    .word    0xE3A00003          @ 0223FF74
    .word    0xEB00150B          @ 0223FF78
    .word    0xE59F01AC          @ 0223FF7C
    .word    0xE5900000          @ 0223FF80
    .word    0xE2800C0A          @ 0223FF84
    .word    0xE1D01EFA          @ 0223FF88
    .word    0xE2811001          @ 0223FF8C
    .word    0xE1C01EBA          @ 0223FF90
    .word    0xE5950000          @ 0223FF94
    .word    0xE2800C0A          @ 0223FF98
    .word    0xE1D01FFA          @ 0223FF9C
    .word    0xE2411001          @ 0223FFA0
    .word    0xE1C01FBA          @ 0223FFA4
    .word    0xE5950000          @ 0223FFA8
    .word    0xE2800C0A          @ 0223FFAC
    .word    0xE1D01FFA          @ 0223FFB0
    .word    0xE3510000          @ 0223FFB4
    .word    0x128DD0A0          @ 0223FFB8
    .word    0x18BD8FF8          @ 0223FFBC
    .word    0xE1D01EFA          @ 0223FFC0
    .word    0xE2811001          @ 0223FFC4
    .word    0xE1C01EBA          @ 0223FFC8
    .word    0xE5951000          @ 0223FFCC
    .word    0xE2810C0A          @ 0223FFD0
    .word    0xE1D00FF8          @ 0223FFD4
    .word    0xE3500000          @ 0223FFD8
    .word    0xE2810FB9          @ 0223FFDC
    .word    0xE2800B02          @ 0223FFE0
    .word    0x0A000004          @ 0223FFE4
    .word    0xE3A01003          @ 0223FFE8
    .word    0xEBFA2A4F          @ 0223FFEC
    .word    0xE5950000          @ 0223FFF0
    .word    0xE3A010D0          @ 0223FFF4
    .word    0xEA000003          @ 0223FFF8
    .word    0xE3A01001          @ 0223FFFC
    .word    0xEBFA2A4A          @ 02240000
    .word    0xE5950000          @ 02240004
    .word    0xE3A01098          @ 02240008
    .word    0xE2800FB9          @ 0224000C
    .word    0xE2800B02          @ 02240010
    .word    0xE3A020A8          @ 02240014
    .word    0xEBFA2A33          @ 02240018
    .word    0xE5950000          @ 0224001C
    .word    0xE3A01014          @ 02240020
    .word    0xE2800C0A          @ 02240024
    .word    0xE1C01FBA          @ 02240028
    .word    0xE28DD0A0          @ 0224002C
    .word    0xE8BD8FF8          @ 02240030
    .word    0xE1D01FFA          @ 02240034
    .word    0xE28DD0A0          @ 02240038
    .word    0xE2411001          @ 0224003C
    .word    0xE1C01FBA          @ 02240040
    .word    0xE5950000          @ 02240044
    .word    0xE2800C0A          @ 02240048
    .word    0xE1D01FFA          @ 0224004C
    .word    0xE3510000          @ 02240050
    .word    0x01D01EFA          @ 02240054
    .word    0x02811001          @ 02240058
    .word    0x01C01EBA          @ 0224005C
    .word    0xE8BD8FF8          @ 02240060
    .word    0xE3A04000          @ 02240064
    .word    0xE1C04EBA          @ 02240068
    .word    0xE5950000          @ 0224006C
    .word    0xE3A01001          @ 02240070
    .word    0xE1C012B6          @ 02240074
    .word    0xE58D8000          @ 02240078
    .word    0xE58D8004          @ 0224007C
    .word    0xE1A00004          @ 02240080
    .word    0xE1A02004          @ 02240084
    .word    0xE1A03004          @ 02240088
    .word    0xE58D4008          @ 0224008C
    .word    0xEBF8F517          @ 02240090
    .word    0xE5951000          @ 02240094
    .word    0xE1A00004          @ 02240098
    .word    0xE2811FB7          @ 0224009C
    .word    0xE2812B02          @ 022400A0
    .word    0xE3A01002          @ 022400A4
    .word    0xEBFA29F6          @ 022400A8
    .word    0xE5950000          @ 022400AC
    .word    0xE2800FB2          @ 022400B0
    .word    0xE2800B02          @ 022400B4
    .word    0xE0800104          @ 022400B8
    .word    0xEBFA2A44          @ 022400BC
    .word    0xE2840001          @ 022400C0
    .word    0xE1A00800          @ 022400C4
    .word    0xE1A04840          @ 022400C8
    .word    0xE3540005          @ 022400CC
    .word    0xBAFFFFF5          @ 022400D0
    .word    0xE5951000          @ 022400D4
    .word    0xE5D10EE0          @ 022400D8
    .word    0xE3500000          @ 022400DC
    .word    0x0A000008          @ 022400E0
    .word    0xE2810F8A          @ 022400E4
    .word    0xE2800B03          @ 022400E8
    .word    0xEBF92477          @ 022400EC
    .word    0xE5950000          @ 022400F0
    .word    0xE2800F8A          @ 022400F4
    .word    0xE2800B03          @ 022400F8
    .word    0xEBF92445          @ 022400FC
    .word    0xE5950000          @ 02240100
    .word    0xE5C07EE0          @ 02240104
    .word    0xE3A00000          @ 02240108
    .word    0xE58D8000          @ 0224010C
    .word    0xE58D8004          @ 02240110
    .word    0xE1A01000          @ 02240114
    .word    0xE1A02000          @ 02240118
    .word    0xE1A03000          @ 0224011C
    .word    0xE58D0008          @ 02240120
    .word    0xEBF8F4F2          @ 02240124
loc_02240128:
    add      sp, sp, #0xa0            @ 02240128 a0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0224012C f88fbde8
    .word    0x0225F900          @ 02240130
    .word    0x00000707          @ 02240134
    .word    0x0225FB7C          @ 02240138
    .word    0x0225F37C          @ 0224013C
    .word    0x0225F38C          @ 02240140

@ ======================================================================
@ sub_02240144  [arm]  addr=0x02240144 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240144:
    .arm
    ldr      r1, [pc, #0x2c]          @ 02240144 2c109fe5
    mov      r3, #1                   @ 02240148 0130a0e3
    ldr      r0, [r1]                 @ 0224014C 000091e5
    mov      r2, #0                   @ 02240150 0020a0e3
    add      r0, r0, #0xd00           @ 02240154 0d0c80e2
    strh     r3, [r0, #0xc4]          @ 02240158 b43cc0e1
    ldr      r0, [r1]                 @ 0224015C 000091e5
    strh     r2, [r0, #0x26]          @ 02240160 b622c0e1
    ldr      r1, [r1]                 @ 02240164 001091e5
    ldrb     r0, [r1, #0x24]          @ 02240168 2400d1e5
    orr      r0, r0, #0x20            @ 0224016C 200080e3
    strb     r0, [r1, #0x24]          @ 02240170 2400c1e5
    bx       lr                       @ 02240174 1eff2fe1
    .word    0x0225F900          @ 02240178

@ ======================================================================
@ sub_0224017C  [arm]  addr=0x0224017C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224017C:
    .arm
    ldr      r0, [pc, #0x18]          @ 0224017C 18009fe5
    ldr      r0, [r0]                 @ 02240180 000090e5
    add      r0, r0, #0xd00           @ 02240184 0d0c80e2
    ldrsh    r0, [r0, #0xc4]          @ 02240188 f40cd0e1
    cmp      r0, #0                   @ 0224018C 000050e3
    movne    r0, #1                   @ 02240190 0100a013
    moveq    r0, #0                   @ 02240194 0000a003
    bx       lr                       @ 02240198 1eff2fe1
    .word    0x0225F900          @ 0224019C

@ ======================================================================
@ sub_022401A0  [arm]  addr=0x022401A0 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_022401A0:
    .arm
    push     {r3, r4, r5, lr}         @ 022401A0 38402de9
    ldr      r5, [pc, #0x64]          @ 022401A4 64509fe5
    mov      r4, r0                   @ 022401A8 0040a0e1
    ldr      r0, [r5]                 @ 022401AC 000095e5
    mov      r1, #0xff                @ 022401B0 ff10a0e3
    add      r0, r0, #0xf6            @ 022401B4 f60080e2
    add      r0, r0, #0xe00           @ 022401B8 0e0c80e2
    mov      r2, #0xa                 @ 022401BC 0a20a0e3
    bl       mi_cpu_fill8             @ 022401C0 701ff7eb
    mov      r1, #0                   @ 022401C4 0010a0e3
    mov      ip, r1                   @ 022401C8 01c0a0e1

@ ======================================================================
@ sub_022401CC  [arm]  addr=0x022401CC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022401F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_022401CC:
    .arm
    lsl      r0, ip, #1               @ 022401CC 8c00a0e1
    ldrsh    r3, [r4, r0]             @ 022401D0 f03094e1
    cmp      r3, #0                   @ 022401D4 000053e3
    blt      sub_022401F8             @ 022401D8 060000ba
    ldr      r0, [r5]                 @ 022401DC 000095e5
    add      r2, r1, #1               @ 022401E0 012081e2
    add      r1, r0, r1, lsl #1       @ 022401E4 811080e0
    add      r1, r1, #0xe00           @ 022401E8 0e1c81e2
    lsl      r0, r2, #0x10            @ 022401EC 0208a0e1
    strh     r3, [r1, #0xf6]          @ 022401F0 b63fc1e1
    asr      r1, r0, #0x10            @ 022401F4 4018a0e1

@ ======================================================================
@ sub_022401F8  [arm]  addr=0x022401F8 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022401CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_022401F8:
    .arm
    add      r0, ip, #1               @ 022401F8 01008ce2
    lsl      r0, r0, #0x10            @ 022401FC 0008a0e1
    asr      ip, r0, #0x10            @ 02240200 40c8a0e1
    cmp      ip, #5                   @ 02240204 05005ce3
    blt      sub_022401CC             @ 02240208 efffffba
    pop      {r3, r4, r5, pc}         @ 0224020C 3880bde8
    .word    0x0225F900          @ 02240210

@ ======================================================================
@ battle_calc_reward  [arm]  addr=0x02240214 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
battle_calc_reward:
    .arm
    push     {r4, lr}                 @ 02240214 10402de9
    mov      r4, #0                   @ 02240218 0040a0e3
    ldr      r3, [pc, #0xd4]          @ 0224021C d4309fe5
    mov      r2, r4                   @ 02240220 0420a0e1

@ ======================================================================
@ sub_02240224  [arm]  addr=0x02240224 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02240250
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240224:
    .arm
    ldrsh    r1, [r3, #0x28]          @ 02240224 f812d3e1
    cmp      r1, #0                   @ 02240228 000051e3
    blt      sub_02240250             @ 0224022C 070000ba
    ldrsb    r1, [r3, #0x6e]          @ 02240230 de16d3e1
    cmp      r1, #0x10                @ 02240234 100051e3
    bge      sub_02240250             @ 02240238 040000aa
    cmp      r0, #0                   @ 0224023C 000050e3
    ldreq    r1, [r3, #0x20]          @ 02240240 20109305
    addeq    r4, r4, r1               @ 02240244 01408400
    ldrne    r1, [r3, #0x24]          @ 02240248 24109315
    addne    r4, r4, r1               @ 0224024C 01408410

@ ======================================================================
@ sub_02240250  [arm]  addr=0x02240250 size=0xB4  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02240224, thunk_022523A0, sub_02252418
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240250:
    .arm
    add      r1, r2, #1               @ 02240250 011082e2
    lsl      r1, r1, #0x10            @ 02240254 0118a0e1
    asr      r2, r1, #0x10            @ 02240258 4128a0e1
    cmp      r2, #5                   @ 0224025C 050052e3
    add      r3, r3, #0x114           @ 02240260 453f83e2
    blt      sub_02240224             @ 02240264 eeffffba
    cmp      r0, #0                   @ 02240268 000050e3
    bne      loc_022402B8             @ 0224026C 1100001a
    mov      r0, #0x17                @ 02240270 1700a0e3
    bl       thunk_022523A0           @ 02240274 494800eb
    cmp      r0, #0                   @ 02240278 000050e3
    mulne    r1, r4, r0               @ 0224027C 94000110
    ldrne    r0, [pc, #0x74]          @ 02240280 74009f15
    umullne  r0, r2, r1, r0           @ 02240284 91008210
    addne    r4, r4, r2, lsr #5       @ 02240288 a2428410
    mov      r0, #0x17                @ 0224028C 1700a0e3
    bl       sub_02252418             @ 02240290 604800eb
    cmp      r0, #0                   @ 02240294 000050e3
    mulne    r1, r4, r0               @ 02240298 94000110
    ldrne    r0, [pc, #0x58]          @ 0224029C 58009f15
    umullne  r0, r2, r1, r0           @ 022402A0 91008210
    ldr      r0, [pc, #0x54]          @ 022402A4 54009fe5
    addne    r4, r4, r2, lsr #5       @ 022402A8 a2428410
    ldr      r0, [r0]                 @ 022402AC 000090e5
    add      r4, r4, r0               @ 022402B0 004084e0
    b        loc_022402F0             @ 022402B4 0d0000ea
loc_022402B8:
    mov      r0, #0x16                @ 022402B8 1600a0e3
    bl       thunk_022523A0           @ 022402BC 374800eb
    cmp      r0, #0                   @ 022402C0 000050e3
    mulne    r1, r4, r0               @ 022402C4 94000110
    ldrne    r0, [pc, #0x2c]          @ 022402C8 2c009f15
    umullne  r0, r2, r1, r0           @ 022402CC 91008210
    addne    r4, r4, r2, lsr #5       @ 022402D0 a2428410
    mov      r0, #0x16                @ 022402D4 1600a0e3
    bl       sub_02252418             @ 022402D8 4e4800eb
    cmp      r0, #0                   @ 022402DC 000050e3
    mulne    r1, r4, r0               @ 022402E0 94000110
    ldrne    r0, [pc, #0x10]          @ 022402E4 10009f15
    umullne  r0, r2, r1, r0           @ 022402E8 91008210
    addne    r4, r4, r2, lsr #5       @ 022402EC a2428410
loc_022402F0:
    mov      r0, r4                   @ 022402F0 0400a0e1
    pop      {r4, pc}                 @ 022402F4 1080bde8
    .word    0x022601F4          @ 022402F8
    .word    0x51EB851F          @ 022402FC
    .word    0x0225FB18          @ 02240300

@ ======================================================================
@ battle_result_setup  [arm]  addr=0x02240304 size=0x68  category=unknown
@   - Contains a loop
@   - Calls: battle_calc_reward
@   - Called from 1 known site(s)
@ ======================================================================
battle_result_setup:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02240304 f0472de9
    sub      sp, sp, #8               @ 02240308 08d04de2
    ldr      r5, [pc, #0x470]         @ 0224030C 70549fe5 | ptr 0x0225EFA4
    add      r3, sp, #0               @ 02240310 00308de2
    mov      r4, #0                   @ 02240314 0040a0e3
    mov      r2, #4                   @ 02240318 0420a0e3
loc_0224031C:
    ldrb     r0, [r5, #1]             @ 0224031C 0100d5e5
    ldrb     r1, [r5], #2             @ 02240320 0210d5e4
    subs     r2, r2, #1               @ 02240324 012052e2
    strb     r0, [r3, #1]             @ 02240328 0100c3e5
    strb     r1, [r3], #2             @ 0224032C 0210c3e4
    bne      loc_0224031C             @ 02240330 f9ffff1a
    ldr      r6, [pc, #0x44c]         @ 02240334 4c649fe5
    mov      r5, #0                   @ 02240338 0050a0e3
    ldr      r0, [r6]                 @ 0224033C 000096e5
    mov      r1, r5                   @ 02240340 0510a0e1
    add      r0, r0, #0x3fc           @ 02240344 ff0f80e2
    add      r0, r0, #0x800           @ 02240348 020b80e2
    mov      r2, #0x1c8               @ 0224034C 722fa0e3
    bl       mi_cpu_fill8             @ 02240350 0c1ff7eb
    mov      r0, r5                   @ 02240354 0500a0e1
    bl       battle_calc_reward       @ 02240358 adffffeb
    ldr      r1, [r6]                 @ 0224035C 001096e5
    mvn      r7, #0                   @ 02240360 0070e0e3
    str      r0, [r1, #0xf00]         @ 02240364 000f81e5
    mov      r0, #0x4c                @ 02240368 4c00a0e3

@ ======================================================================
@ sub_0224036C  [arm]  addr=0x0224036C size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224036C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224036C:
    .arm
    ldr      r2, [r6]                 @ 0224036C 002096e5
    add      r1, r5, #1               @ 02240370 011085e2
    smlabb   r3, r5, r0, r2           @ 02240374 852003e1
    lsl      r2, r1, #0x10            @ 02240378 0128a0e1
    add      r1, r3, #0xc00           @ 0224037C 031b83e2
    asr      r5, r2, #0x10            @ 02240380 4258a0e1
    strh     r7, [r1, #4]             @ 02240384 b470c1e1
    cmp      r5, #6                   @ 02240388 060055e3
    blt      sub_0224036C             @ 0224038C f6ffffba
    mov      r5, #0                   @ 02240390 0050a0e3
    mov      sb, r5                   @ 02240394 0590a0e1

@ ======================================================================
@ sub_02240398  [arm]  addr=0x02240398 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240398:
    .arm
    add      r0, sp, #0               @ 02240398 00008de2
    ldrsb    r8, [r0, sb]             @ 0224039C d98090e1
    mov      r6, #0                   @ 022403A0 0060a0e3
    ldr      r2, [pc, #0x3e0]         @ 022403A4 e0239fe5
    mov      r7, r6                   @ 022403A8 0670a0e1
    mov      r1, #0x114               @ 022403AC 451fa0e3

@ ======================================================================
@ sub_022403B0  [arm]  addr=0x022403B0 size=0x1B4  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_022403B0, sub_02240564
@   - Called from 1 known site(s)
@ ======================================================================
sub_022403B0:
    .arm
    smlabb   r3, r7, r1, r2           @ 022403B0 872103e1
    ldrsb    r0, [r3, #0x6e]          @ 022403B4 de06d3e1
    cmp      r8, r0                   @ 022403B8 000058e1
    add      r0, r7, #1               @ 022403BC 010087e2
    lsl      r0, r0, #0x10            @ 022403C0 0008a0e1
    asr      r7, r0, #0x10            @ 022403C4 4078a0e1
    moveq    r6, r3                   @ 022403C8 0360a001
    cmp      r7, #6                   @ 022403CC 060057e3
    blt      sub_022403B0             @ 022403D0 f6ffffba
    cmp      r6, #0                   @ 022403D4 000056e3
    beq      loc_02240768             @ 022403D8 e200000a
    ldm      r6, {r0, r1}             @ 022403DC 030096e8
    cmp      r1, r4                   @ 022403E0 040051e1
    cmpeq    r0, r4                   @ 022403E4 04005001
    beq      loc_02240768             @ 022403E8 de00000a
    mov      r2, #0x4c                @ 022403EC 4c20a0e3
    mul      r8, r5, r2               @ 022403F0 950208e0
    ldr      sl, [pc, #0x38c]         @ 022403F4 8ca39fe5
    ldr      r2, [sl]                 @ 022403F8 00209ae5
    add      r2, r2, r8               @ 022403FC 082082e0
    str      r0, [r2, #0xbfc]         @ 02240400 fc0b82e5
    str      r1, [r2, #0xc00]         @ 02240404 001c82e5
    bl       save_digimon_find_slot   @ 02240408 7cb6f9eb
    bl       save_digimon_get         @ 0224040C 94b6f9eb
    ldr      r1, [sl]                 @ 02240410 00109ae5
    ldrsh    r2, [r6, #0x28]          @ 02240414 f822d6e1
    add      r1, r1, r8               @ 02240418 081081e0
    add      r1, r1, #0xc00           @ 0224041C 031b81e2
    strh     r2, [r1, #4]             @ 02240420 b420c1e1
    ldr      r1, [sl]                 @ 02240424 00109ae5
    ldrh     r2, [r6, #0x2e]          @ 02240428 be22d6e1
    add      r1, r1, r8               @ 0224042C 081081e0
    add      r1, r1, #0xc00           @ 02240430 031b81e2
    strh     r2, [r1, #6]             @ 02240434 b620c1e1
    ldr      r1, [sl]                 @ 02240438 00109ae5
    ldrb     r2, [r6, #0x73]          @ 0224043C 7320d6e5
    add      r1, r1, r8               @ 02240440 081081e0
    mov      r7, r0                   @ 02240444 0070a0e1
    strb     r2, [r1, #0xc08]         @ 02240448 082cc1e5
    ldr      r0, [sl]                 @ 0224044C 00009ae5
    ldrb     r1, [r6, #0x71]          @ 02240450 7110d6e5
    add      r0, r0, r8               @ 02240454 080080e0
    strb     r1, [r0, #0xc09]         @ 02240458 091cc0e5
    ldr      r0, [sl]                 @ 0224045C 00009ae5
    ldr      r1, [r6, #0x20]          @ 02240460 201096e5
    add      r0, r0, r8               @ 02240464 080080e0
    str      r1, [r0, #0xc0c]         @ 02240468 0c1c80e5
    ldr      r0, [sl]                 @ 0224046C 00009ae5
    ldr      r1, [r6, #0x20]          @ 02240470 201096e5
    add      r0, r0, r8               @ 02240474 080080e0
    str      r1, [r0, #0xc10]         @ 02240478 101c80e5
    ldr      r0, [sl]                 @ 0224047C 00009ae5
    ldrb     r1, [r6, #0x70]          @ 02240480 7010d6e5
    add      r0, r0, r8               @ 02240484 080080e0
    add      r0, r0, #0xc00           @ 02240488 030b80e2
    strh     r1, [r0, #0x20]          @ 0224048C b012c0e1
    ldr      r0, [sl]                 @ 02240490 00009ae5
    ldrb     r1, [r6, #0x70]          @ 02240494 7010d6e5
    add      r0, r0, r8               @ 02240498 080080e0
    add      r0, r0, #0xc00           @ 0224049C 030b80e2
    strh     r1, [r0, #0x24]          @ 022404A0 b412c0e1
    ldr      r0, [sl]                 @ 022404A4 00009ae5
    ldr      r1, [r6, #0x38]          @ 022404A8 381096e5
    add      r0, r0, r8               @ 022404AC 080080e0
    str      r1, [r0, #0xc18]         @ 022404B0 181c80e5
    ldr      r0, [sl]                 @ 022404B4 00009ae5
    ldrsh    r1, [r6, #0x3e]          @ 022404B8 fe13d6e1
    add      r0, r0, r8               @ 022404BC 080080e0
    add      r0, r0, #0xc00           @ 022404C0 030b80e2
    strh     r1, [r0, #0x26]          @ 022404C4 b612c0e1
    ldr      r0, [r6, #0x90]          @ 022404C8 900096e5
    bl       sub_02024358             @ 022404CC a18ff7eb
    ldr      r1, [sl]                 @ 022404D0 00109ae5
    add      r1, r1, r8               @ 022404D4 081081e0
    add      r1, r1, #0xc00           @ 022404D8 031b81e2
    strh     r0, [r1, #0x2a]          @ 022404DC ba02c1e1
    ldr      r0, [r6, #0x94]          @ 022404E0 940096e5
    bl       sub_02024358             @ 022404E4 9b8ff7eb
    ldr      r1, [sl]                 @ 022404E8 00109ae5
    add      r1, r1, r8               @ 022404EC 081081e0
    add      r1, r1, #0xc00           @ 022404F0 031b81e2
    strh     r0, [r1, #0x2e]          @ 022404F4 be02c1e1
    ldr      r0, [r6, #0x98]          @ 022404F8 980096e5
    bl       sub_02024358             @ 022404FC 958ff7eb
    ldr      r1, [sl]                 @ 02240500 00109ae5
    add      r1, r1, r8               @ 02240504 081081e0
    add      r1, r1, #0xc00           @ 02240508 031b81e2
    strh     r0, [r1, #0x32]          @ 0224050C b203c1e1
    ldr      r0, [sl]                 @ 02240510 00009ae5
    ldrsh    r1, [r6, #0x32]          @ 02240514 f213d6e1
    add      r0, r0, r8               @ 02240518 080080e0
    add      r0, r0, #0xc00           @ 0224051C 030b80e2
    strh     r1, [r0, #0x36]          @ 02240520 b613c0e1
    ldr      r0, [sl]                 @ 02240524 00009ae5
    ldr      r1, [r6, #0x34]          @ 02240528 341096e5
    add      r0, r0, r8               @ 0224052C 080080e0
    str      r1, [r0, #0xc44]         @ 02240530 441c80e5
    ldr      r0, [r6, #0x34]          @ 02240534 340096e5
    cmp      r0, #0                   @ 02240538 000050e3
    ldr      r0, [sl]                 @ 0224053C 00009ae5
    ldrle    r1, [r6, #0x20]          @ 02240540 201096d5
    addle    r0, r0, r8               @ 02240544 080080d0
    ble      sub_02240564             @ 02240548 050000da
    ldr      r1, [r0, #0xf00]         @ 0224054C 001f90e5
    ldr      r2, [r6, #0x20]          @ 02240550 202096e5
    ldrh     r3, [r7, #0x44]          @ 02240554 b434d7e1
    add      r1, r2, r1               @ 02240558 011082e0
    add      r0, r0, r8               @ 0224055C 080080e0
    add      r1, r3, r1               @ 02240560 011083e0

@ ======================================================================
@ sub_02240564  [arm]  addr=0x02240564 size=0x1AC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02240750
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240564:
    .arm
    str      r1, [r0, #0xc14]         @ 02240564 141c80e5
    ldr      r0, [pc, #0x218]         @ 02240568 18029fe5
    ldr      r1, [pc, #0x21c]         @ 0224056C 1c129fe5
    ldr      r0, [r0]                 @ 02240570 000090e5
    ldr      sl, [pc, #0x20c]         @ 02240574 0ca29fe5
    add      r2, r0, r8               @ 02240578 082080e0
    ldr      r0, [r2, #0xc14]         @ 0224057C 140c92e5
    cmp      r0, r1                   @ 02240580 010050e1
    strgt    r1, [r2, #0xc14]         @ 02240584 141c82c5
    ldr      r0, [sl]                 @ 02240588 00009ae5
    ldrb     r1, [r6, #0x70]          @ 0224058C 7010d6e5
    add      r0, r0, r8               @ 02240590 080080e0
    add      r0, r0, #0xc00           @ 02240594 030b80e2
    strh     r1, [r0, #0x22]          @ 02240598 b212c0e1
    ldr      r0, [sl]                 @ 0224059C 00009ae5
    ldr      r1, [r6, #0x38]          @ 022405A0 381096e5
    add      r0, r0, r8               @ 022405A4 080080e0
    str      r1, [r0, #0xc1c]         @ 022405A8 1c1c80e5
    ldr      r0, [sl]                 @ 022405AC 00009ae5
    ldrsh    r1, [r6, #0x3e]          @ 022405B0 fe13d6e1
    add      r0, r0, r8               @ 022405B4 080080e0
    add      r0, r0, #0xc00           @ 022405B8 030b80e2
    strh     r1, [r0, #0x28]          @ 022405BC b812c0e1
    ldr      r0, [r6, #0x90]          @ 022405C0 900096e5
    bl       sub_02024358             @ 022405C4 638ff7eb
    ldr      r1, [sl]                 @ 022405C8 00109ae5
    add      r1, r1, r8               @ 022405CC 081081e0
    add      r1, r1, #0xc00           @ 022405D0 031b81e2
    strh     r0, [r1, #0x2c]          @ 022405D4 bc02c1e1
    ldr      r0, [r6, #0x94]          @ 022405D8 940096e5
    bl       sub_02024358             @ 022405DC 5d8ff7eb
    ldr      r1, [sl]                 @ 022405E0 00109ae5
    add      r1, r1, r8               @ 022405E4 081081e0
    add      r1, r1, #0xc00           @ 022405E8 031b81e2
    strh     r0, [r1, #0x30]          @ 022405EC b003c1e1
    ldr      r0, [r6, #0x98]          @ 022405F0 980096e5
    bl       sub_02024358             @ 022405F4 578ff7eb
    ldr      r1, [sl]                 @ 022405F8 00109ae5
    cmp      r7, #0                   @ 022405FC 000057e3
    add      r1, r1, r8               @ 02240600 081081e0
    add      r1, r1, #0xc00           @ 02240604 031b81e2
    strh     r0, [r1, #0x34]          @ 02240608 b403c1e1
    ldr      r0, [sl]                 @ 0224060C 00009ae5
    ldrsh    r1, [r6, #0x32]          @ 02240610 f213d6e1
    add      r0, r0, r8               @ 02240614 080080e0
    add      r0, r0, #0xc00           @ 02240618 030b80e2
    strh     r1, [r0, #0x38]          @ 0224061C b813c0e1
    ldrne    r0, [r6, #0x34]          @ 02240620 34009615
    cmpne    r0, #0                   @ 02240624 00005013
    ble      sub_02240750             @ 02240628 480000da
    ldr      r0, [sl]                 @ 0224062C 00009ae5
    ldrh     r1, [r7, #0x44]          @ 02240630 b414d7e1
    ldr      r2, [r0, #0xf00]         @ 02240634 002f90e5
    mov      r0, r7                   @ 02240638 0700a0e1
    add      r1, r2, r1               @ 0224063C 011082e0
    bl       thunk_020AE1C4           @ 02240640 dfb6f9eb
    ldr      r1, [sl]                 @ 02240644 00109ae5
    lsl      r0, r0, #0x10            @ 02240648 0008a0e1
    add      r1, r1, r8               @ 0224064C 081081e0
    add      r1, r1, #0xc00           @ 02240650 031b81e2
    ldrsh    r2, [r1, #0x22]          @ 02240654 f222d1e1
    add      r0, r2, r0, asr #16      @ 02240658 400882e0
    strh     r0, [r1, #0x22]          @ 0224065C b202c1e1
    ldr      r0, [sl]                 @ 02240660 00009ae5
    ldrsh    r1, [r7, #0x2a]          @ 02240664 fa12d7e1
    add      r0, r0, r8               @ 02240668 080080e0
    str      r1, [r0, #0xc1c]         @ 0224066C 1c1c80e5
    ldr      r0, [sl]                 @ 02240670 00009ae5
    ldrsh    r1, [r7, #0x2e]          @ 02240674 fe12d7e1
    add      r0, r0, r8               @ 02240678 080080e0
    add      r0, r0, #0xc00           @ 0224067C 030b80e2
    strh     r1, [r0, #0x28]          @ 02240680 b812c0e1
    ldr      r0, [sl]                 @ 02240684 00009ae5
    ldrsh    r1, [r7, #0x30]          @ 02240688 f013d7e1
    add      r0, r0, r8               @ 0224068C 080080e0
    add      r0, r0, #0xc00           @ 02240690 030b80e2
    strh     r1, [r0, #0x2c]          @ 02240694 bc12c0e1
    ldr      r0, [sl]                 @ 02240698 00009ae5
    ldrsh    r1, [r7, #0x32]          @ 0224069C f213d7e1
    add      r0, r0, r8               @ 022406A0 080080e0
    add      r0, r0, #0xc00           @ 022406A4 030b80e2
    strh     r1, [r0, #0x30]          @ 022406A8 b013c0e1
    ldr      r0, [sl]                 @ 022406AC 00009ae5
    ldrsh    r1, [r7, #0x34]          @ 022406B0 f413d7e1
    add      r0, r0, r8               @ 022406B4 080080e0
    add      r0, r0, #0xc00           @ 022406B8 030b80e2
    strh     r1, [r0, #0x34]          @ 022406BC b413c0e1
    ldr      r0, [sl]                 @ 022406C0 00009ae5
    ldrsb    r1, [r7, #0x3a]          @ 022406C4 da13d7e1
    add      r0, r0, r8               @ 022406C8 080080e0
    add      r0, r0, #0xc00           @ 022406CC 030b80e2
    strh     r1, [r0, #0x38]          @ 022406D0 b813c0e1
    ldr      r0, [sl]                 @ 022406D4 00009ae5
    add      r0, r0, r8               @ 022406D8 080080e0
    add      r0, r0, #0xc00           @ 022406DC 030b80e2
    ldrsh    r1, [r0, #0x20]          @ 022406E0 f012d0e1
    ldrsh    r0, [r0, #0x22]          @ 022406E4 f202d0e1
    cmp      r1, r0                   @ 022406E8 000051e1
    beq      sub_02240750             @ 022406EC 1700000a
    ldrsh    r0, [r7, #0x2a]          @ 022406F0 fa02d7e1
    mov      r8, #0                   @ 022406F4 0080a0e3
    mov      sl, #0x114               @ 022406F8 45afa0e3
    strh     r0, [r7, #0x28]          @ 022406FC b802c7e1
    ldrsh    r0, [r7, #0x2e]          @ 02240700 fe02d7e1
    strh     r0, [r7, #0x2c]          @ 02240704 bc02c7e1
    ldm      r7, {r2, r3}             @ 02240708 0c0097e8
    ldr      r0, [pc, #0x78]          @ 0224070C 78009fe5

@ ======================================================================
@ sub_02240710  [arm]  addr=0x02240710 size=0x40  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02240710
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240710:
    .arm
    mul      lr, r8, sl               @ 02240710 980a0ee0
    add      r1, r0, lr               @ 02240714 0e1080e0
    ldr      ip, [r1, #4]             @ 02240718 04c091e5
    ldr      lr, [r0, lr]             @ 0224071C 0ee090e7
    cmp      r3, ip                   @ 02240720 0c0053e1
    cmpeq    r2, lr                   @ 02240724 0e005201
    ldrsheq  r0, [r7, #0x2a]          @ 02240728 fa02d701
    streq    r0, [r1, #0x34]          @ 0224072C 34008105
    ldrsheq  r0, [r7, #0x2e]          @ 02240730 fe02d701
    strheq   r0, [r1, #0x3c]          @ 02240734 bc03c101
    beq      sub_02240750             @ 02240738 0400000a
    add      r1, r8, #1               @ 0224073C 011088e2
    lsl      r1, r1, #0x10            @ 02240740 0118a0e1
    asr      r8, r1, #0x10            @ 02240744 4188a0e1
    cmp      r8, #6                   @ 02240748 060058e3
    blt      sub_02240710             @ 0224074C efffffba

@ ======================================================================
@ sub_02240750  [arm]  addr=0x02240750 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02240398
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240750:
    .arm
    ldr      r0, [r6, #0x34]          @ 02240750 340096e5
    cmp      r0, #0                   @ 02240754 000050e3
    add      r0, r5, #1               @ 02240758 010085e2
    lsl      r0, r0, #0x10            @ 0224075C 0008a0e1
    strhge   r4, [r7, #0x44]          @ 02240760 b444c7a1
    asr      r5, r0, #0x10            @ 02240764 4058a0e1
loc_02240768:
    add      r0, sb, #1               @ 02240768 010089e2
    lsl      r0, r0, #0x10            @ 0224076C 0008a0e1
    asr      sb, r0, #0x10            @ 02240770 4098a0e1
    cmp      sb, #8                   @ 02240774 080059e3
    blt      sub_02240398             @ 02240778 06ffffba
    add      sp, sp, #8               @ 0224077C 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02240780 f087bde8
    .word    0x0225EFA4          @ 02240784
    .word    0x0225F900          @ 02240788
    .word    0x0225FB7C          @ 0224078C
    .word    0x000F423F          @ 02240790

@ ======================================================================
@ sub_02240794  [arm]  addr=0x02240794 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240794:
    .arm
    push     {r3, r4, r5, lr}         @ 02240794 38402de9
    ldr      r5, [pc, #0x64]          @ 02240798 64509fe5
    mov      r4, #0                   @ 0224079C 0040a0e3
    ldr      r1, [r5]                 @ 022407A0 001095e5
    mov      r0, r4                   @ 022407A4 0400a0e1
    add      r1, r1, #0xd00           @ 022407A8 0d1c81e2
    strh     r4, [r1, #0xc4]          @ 022407AC b44cc1e1
    ldr      r2, [r5]                 @ 022407B0 002095e5
    mov      r1, #0x17                @ 022407B4 1710a0e3
    add      r2, r2, #0x1c8           @ 022407B8 722f82e2
    add      r2, r2, #0xc00           @ 022407BC 032b82e2
    bl       sub_020CA784             @ 022407C0 ef27faeb
    mvn      r2, #0                   @ 022407C4 0020e0e3

@ ======================================================================
@ sub_022407C8  [arm]  addr=0x022407C8 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022407C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_022407C8:
    .arm
    add      r0, r4, #1               @ 022407C8 010084e2
    ldr      r1, [r5]                 @ 022407CC 001095e5
    lsl      r0, r0, #0x10            @ 022407D0 0008a0e1
    add      r1, r1, r4, lsl #2       @ 022407D4 041181e0
    asr      r4, r0, #0x10            @ 022407D8 4048a0e1
    str      r2, [r1, #0xec8]         @ 022407DC c82e81e5
    cmp      r4, #6                   @ 022407E0 060054e3
    blt      sub_022407C8             @ 022407E4 f7ffffba
    ldr      r0, [pc, #0x14]          @ 022407E8 14009fe5
    mov      r2, #0                   @ 022407EC 0020a0e3
    ldr      r1, [r0]                 @ 022407F0 001090e5
    strb     r2, [r1, #0xee0]         @ 022407F4 e02ec1e5
    ldr      r0, [r0]                 @ 022407F8 000090e5
    strb     r2, [r0, #0xee1]         @ 022407FC e12ec0e5
    pop      {r3, r4, r5, pc}         @ 02240800 3880bde8
    .word    0x0225F900          @ 02240804

@ ======================================================================
@ sub_02240808  [arm]  addr=0x02240808 size=0xA0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240808:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 02240808 78402de9
    sub      sp, sp, #0xc             @ 0224080C 0cd04de2
    ldr      r4, [pc, #0x10c]         @ 02240810 0c419fe5
    ldr      r1, [r4]                 @ 02240814 001094e5
    ldrb     r0, [r1, #0xee0]         @ 02240818 e00ed1e5
    cmp      r0, #0                   @ 0224081C 000050e3
    beq      loc_0224084C             @ 02240820 0900000a
    add      r0, r1, #0x228           @ 02240824 8a0f81e2
    add      r0, r0, #0xc00           @ 02240828 030b80e2
    bl       sub_020892D0             @ 0224082C a722f9eb
    ldr      r0, [r4]                 @ 02240830 000094e5
    add      r0, r0, #0x228           @ 02240834 8a0f80e2
    add      r0, r0, #0xc00           @ 02240838 030b80e2
    bl       sub_02089218             @ 0224083C 7522f9eb
    ldr      r0, [r4]                 @ 02240840 000094e5
    mov      r1, #0                   @ 02240844 0010a0e3
    strb     r1, [r0, #0xee0]         @ 02240848 e01ec0e5
loc_0224084C:
    ldr      r4, [pc, #0xd0]          @ 0224084C d0409fe5
    ldr      r1, [r4]                 @ 02240850 001094e5
    ldrb     r0, [r1, #0xee1]         @ 02240854 e10ed1e5
    cmp      r0, #0                   @ 02240858 000050e3
    beq      loc_02240888             @ 0224085C 0900000a
    add      r0, r1, #0x278           @ 02240860 9e0f81e2
    add      r0, r0, #0xc00           @ 02240864 030b80e2
    bl       sub_020892D0             @ 02240868 9822f9eb
    ldr      r0, [r4]                 @ 0224086C 000094e5
    add      r0, r0, #0x278           @ 02240870 9e0f80e2
    add      r0, r0, #0xc00           @ 02240874 030b80e2
    bl       sub_02089218             @ 02240878 6622f9eb
    ldr      r0, [r4]                 @ 0224087C 000094e5
    mov      r1, #0                   @ 02240880 0010a0e3
    strb     r1, [r0, #0xee1]         @ 02240884 e11ec0e5
loc_02240888:
    ldr      r4, [pc, #0x94]          @ 02240888 94409fe5
    mov      r5, #0                   @ 0224088C 0050a0e3
    ldr      r1, [r4]                 @ 02240890 001094e5
    mov      r0, r5                   @ 02240894 0500a0e1
    add      r1, r1, #0x1c8           @ 02240898 721f81e2
    add      r2, r1, #0xc00           @ 0224089C 032b81e2
    mov      r1, #0x17                @ 022408A0 1710a0e3
    bl       sub_020CA888             @ 022408A4 f727faeb

@ ======================================================================
@ sub_022408A8  [arm]  addr=0x022408A8 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022408A8
@   - Called from 1 known site(s)
@ ======================================================================
sub_022408A8:
    .arm
    ldr      r0, [r4]                 @ 022408A8 000094e5
    add      r0, r0, #0x2c8           @ 022408AC b20f80e2
    add      r0, r0, #0xc00           @ 022408B0 030b80e2
    add      r0, r0, r5, lsl #2       @ 022408B4 050180e0
    bl       sub_020CA9D4             @ 022408B8 4528faeb
    add      r0, r5, #1               @ 022408BC 010085e2
    lsl      r0, r0, #0x10            @ 022408C0 0008a0e1
    asr      r5, r0, #0x10            @ 022408C4 4058a0e1
    cmp      r5, #6                   @ 022408C8 060055e3
    blt      sub_022408A8             @ 022408CC f5ffffba
    mov      r6, #0x40                @ 022408D0 4060a0e3
    str      r6, [sp]                 @ 022408D4 00608de5
    mov      r4, #0                   @ 022408D8 0040a0e3
    mov      r5, #0x20                @ 022408DC 2050a0e3
    str      r5, [sp, #4]             @ 022408E0 04508de5
    mov      r0, #1                   @ 022408E4 0100a0e3
    mov      r1, r0                   @ 022408E8 0010a0e1
    mov      r2, r4                   @ 022408EC 0420a0e1
    mov      r3, r4                   @ 022408F0 0430a0e1
    str      r4, [sp, #8]             @ 022408F4 08408de5
    bl       gfx_draw_clipped         @ 022408F8 fdf2f8eb
    str      r6, [sp]                 @ 022408FC 00608de5
    str      r5, [sp, #4]             @ 02240900 04508de5
    mov      r0, r4                   @ 02240904 0400a0e1
    mov      r2, r4                   @ 02240908 0420a0e1
    mov      r3, r4                   @ 0224090C 0430a0e1
    mov      r1, #2                   @ 02240910 0210a0e3
    str      r4, [sp, #8]             @ 02240914 08408de5
    bl       gfx_draw_clipped         @ 02240918 f5f2f8eb
    add      sp, sp, #0xc             @ 0224091C 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 02240920 7880bde8
    .word    0x0225F900          @ 02240924

@ ======================================================================
@ sub_02240928  [arm]  addr=0x02240928 size=0x5C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240928:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02240928 f04f2de9
    sub      sp, sp, #0x2c            @ 0224092C 2cd04de2
    ldr      r0, [pc, #0x3a8]         @ 02240930 a8039fe5
    mov      r7, #0                   @ 02240934 0070a0e3
    ldr      r0, [r0]                 @ 02240938 000090e5
    mov      r6, r7                   @ 0224093C 0760a0e1
    add      r0, r0, #0x278           @ 02240940 9e0f80e2
    add      r0, r0, #0xc00           @ 02240944 030b80e2
    mov      fp, r7                   @ 02240948 07b0a0e1
    mov      r5, r7                   @ 0224094C 0750a0e1
    bl       sub_020892D0             @ 02240950 5e22f9eb
    ldr      r0, [pc, #0x388]         @ 02240954 88039fe5 | ptr 0x0225EFAC
    mov      r1, #1                   @ 02240958 0110a0e3
    bl       sub_020CA4BC             @ 0224095C d626faeb
    mov      r4, r0                   @ 02240960 0040a0e1
    bl       thunk_0207A3C0           @ 02240964 95e6f8eb
    tst      r0, #1                   @ 02240968 010010e3
    bne      loc_02240978             @ 0224096C 0100001a
    cmp      r4, #0                   @ 02240970 000054e3
    bne      loc_02240A20             @ 02240974 2900001a
loc_02240978:
    ldr      r8, [pc, #0x360]         @ 02240978 60839fe5
    mov      sb, #0                   @ 0224097C 0090a0e3
    mov      r4, #0x4c                @ 02240980 4c40a0e3

@ ======================================================================
@ sub_02240984  [arm]  addr=0x02240984 size=0x88  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02240A0C, sub_02240CF0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240984:
    .arm
    mul      sl, sb, r4               @ 02240984 99040ae0
    ldr      r0, [r8]                 @ 02240988 000098e5
    add      r0, r0, sl               @ 0224098C 0a0080e0
    add      r0, r0, #0xc00           @ 02240990 030b80e2
    ldrsh    r1, [r0, #4]             @ 02240994 f410d0e1
    cmp      r1, #0                   @ 02240998 000051e3
    blt      sub_02240A0C             @ 0224099C 1a0000ba
    ldrsh    r1, [r0, #0x24]          @ 022409A0 f412d0e1
    ldrsh    r0, [r0, #0x22]          @ 022409A4 f202d0e1
    cmp      r1, r0                   @ 022409A8 000051e1
    beq      loc_022409E8             @ 022409AC 0d00000a
    mov      r0, sb                   @ 022409B0 0900a0e1
    bl       sub_02240CF0             @ 022409B4 cd0000eb
    cmp      sb, #3                   @ 022409B8 030059e3
    bge      loc_022409DC             @ 022409BC 060000aa
    ldr      r0, [r8]                 @ 022409C0 000098e5
    add      r2, sb, #0xa             @ 022409C4 0a2089e2
    add      r0, r0, #0x1c8           @ 022409C8 720f80e2
    add      r0, r0, #0xc00           @ 022409CC 030b80e2
    mov      r1, fp                   @ 022409D0 0b10a0e1
    add      r0, r0, r2, lsl #2       @ 022409D4 020180e0
    bl       sub_020CA930             @ 022409D8 d427faeb
loc_022409DC:
    add      r0, r7, #1               @ 022409DC 010087e2
    lsl      r0, r0, #0x10            @ 022409E0 0008a0e1
    asr      r7, r0, #0x10            @ 022409E4 4078a0e1
loc_022409E8:
    ldr      r0, [r8]                 @ 022409E8 000098e5
    add      r0, r0, sl               @ 022409EC 0a0080e0
    add      r0, r0, #0xc00           @ 022409F0 030b80e2
    ldrsh    r1, [r0, #0x22]          @ 022409F4 f212d0e1
    strh     r1, [r0, #0x24]          @ 022409F8 b412c0e1
    ldr      r0, [r8]                 @ 022409FC 000098e5
    add      r1, r0, sl               @ 02240A00 0a1080e0
    ldr      r0, [r1, #0xc14]         @ 02240A04 140c91e5
    str      r0, [r1, #0xc0c]         @ 02240A08 0c0c81e5

@ ======================================================================
@ sub_02240A0C  [arm]  addr=0x02240A0C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02240984
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240A0C:
    .arm
    add      r0, sb, #1               @ 02240A0C 010089e2
    lsl      r0, r0, #0x10            @ 02240A10 0008a0e1
    asr      sb, r0, #0x10            @ 02240A14 4098a0e1
    cmp      sb, #6                   @ 02240A18 060059e3
    blt      sub_02240984             @ 02240A1C d8ffffba
loc_02240A20:
    ldr      r4, [pc, #0x2b8]         @ 02240A20 b8429fe5
    mov      sl, #0                   @ 02240A24 00a0a0e3
    mvn      fp, #0                   @ 02240A28 00b0e0e3

@ ======================================================================
@ sub_02240A2C  [arm]  addr=0x02240A2C size=0x260  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02240C8C, sub_02240CF0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240A2C:
    .arm
    mov      r0, #0x4c                @ 02240A2C 4c00a0e3
    mul      sb, sl, r0               @ 02240A30 9a0009e0
    ldr      r0, [r4]                 @ 02240A34 000094e5
    add      r0, r0, sb               @ 02240A38 090080e0
    add      r0, r0, #0xc00           @ 02240A3C 030b80e2
    ldrsh    r1, [r0, #4]             @ 02240A40 f410d0e1
    cmp      r1, #0                   @ 02240A44 000051e3
    blt      sub_02240C8C             @ 02240A48 8f0000ba
    ldrsh    r0, [r0, #0x24]          @ 02240A4C f402d0e1
    add      r0, r0, #1               @ 02240A50 010080e2
    bl       sub_020CF768             @ 02240A54 433bfaeb
    mov      r8, r0                   @ 02240A58 0080a0e1
    ldr      r0, [r4]                 @ 02240A5C 000094e5
    add      r0, r0, sb               @ 02240A60 090080e0
    add      r1, r0, #0xc00           @ 02240A64 031b80e2
    ldrsh    r2, [r1, #0x24]          @ 02240A68 f422d1e1
    ldrsh    r1, [r1, #0x22]          @ 02240A6C f212d1e1
    cmp      r2, r1                   @ 02240A70 010052e1
    ldr      r2, [r0, #0xc0c]         @ 02240A74 0c2c90e5
    beq      loc_02240AF0             @ 02240A78 1c00000a
    add      r2, r2, #1               @ 02240A7C 012082e2
    add      r1, r6, #1               @ 02240A80 011086e2
    str      r2, [r0, #0xc0c]         @ 02240A84 0c2c80e5
    lsl      r0, r1, #0x10            @ 02240A88 0108a0e1
    asr      r6, r0, #0x10            @ 02240A8C 4068a0e1
    ldr      r0, [r4]                 @ 02240A90 000094e5
    add      r1, r0, sb               @ 02240A94 091080e0
    ldr      r0, [r1, #0xc0c]         @ 02240A98 0c0c91e5
    cmp      r8, r0                   @ 02240A9C 000058e1
    bne      loc_02240B0C             @ 02240AA0 1900001a
    add      r1, r1, #0xc00           @ 02240AA4 031b81e2
    ldrsh    r2, [r1, #0x24]          @ 02240AA8 f422d1e1
    mov      r0, sl                   @ 02240AAC 0a00a0e1
    add      r2, r2, #1               @ 02240AB0 012082e2
    strh     r2, [r1, #0x24]          @ 02240AB4 b422c1e1
    bl       sub_02240CF0             @ 02240AB8 8c0000eb
    cmp      sl, #3                   @ 02240ABC 03005ae3
    add      r0, r7, #1               @ 02240AC0 010087e2
    lsl      r0, r0, #0x10            @ 02240AC4 0008a0e1
    asr      r7, r0, #0x10            @ 02240AC8 4078a0e1
    bge      loc_02240B0C             @ 02240ACC 0e0000aa
    ldr      r0, [r4]                 @ 02240AD0 000094e5
    add      r1, sl, #0xa             @ 02240AD4 0a108ae2
    add      r0, r0, #0x1c8           @ 02240AD8 720f80e2
    add      r0, r0, #0xc00           @ 02240ADC 030b80e2
    add      r0, r0, r1, lsl #2       @ 02240AE0 010180e0
    mov      r1, #0                   @ 02240AE4 0010a0e3
    bl       sub_020CA930             @ 02240AE8 9027faeb
    b        loc_02240B0C             @ 02240AEC 060000ea
loc_02240AF0:
    ldr      r1, [r0, #0xc14]         @ 02240AF0 141c90e5
    cmp      r2, r1                   @ 02240AF4 010052e1
    addlt    r1, r2, #1               @ 02240AF8 011082b2
    strlt    r1, [r0, #0xc0c]         @ 02240AFC 0c1c80b5
    .thumb
    movs     r1, r0                   @ 02240B00 0100
    uxth     r6, r0                   @ 02240B02 86b2
    lsrs     r0, r0, #0x20            @ 02240B04 0008
    cbz      r0, #0x2240b32           @ 02240B06 a0b1
    ldr      r0, [r0, #4]             @ 02240B08 4068
    cbz      r0, #0x2240b36           @ 02240B0A a0b1
loc_02240B0C:
    movs     r0, r0                   @ 02240B0C 0000
    b        loc_0224063A             @ 02240B0E 94e5
    .word    0xE0801009          @ 02240B10
    .word    0xE5910C0C          @ 02240B14
    .word    0xE0580000          @ 02240B18
    .word    0xE58D0008          @ 02240B1C
    .word    0x43A00000          @ 02240B20
    .word    0x458D0008          @ 02240B24
    .word    0xE5910BFC          @ 02240B28
    .word    0xE5911C00          @ 02240B2C
    .word    0xEBF9B4B2          @ 02240B30
    .word    0xEBF9B4CA          @ 02240B34
    .word    0xE58D000C          @ 02240B38
    .word    0xE28D0018          @ 02240B3C
    .word    0xE1A01005          @ 02240B40
    .word    0xE3A02014          @ 02240B44
    .word    0xEBF71D0E          @ 02240B48
    .word    0xE58D5000          @ 02240B4C
    .word    0xE5940000          @ 02240B50
    .word    0xE3A02002          @ 02240B54
    .word    0xE0800009          @ 02240B58
    .word    0xE2800B03          @ 02240B5C
    .word    0xE1D002F4          @ 02240B60
    .word    0xE28D3018          @ 02240B64
    .word    0xE1A01FC0          @ 02240B68
    .word    0xEBF99191          @ 02240B6C
    .word    0xE59F0170          @ 02240B70
    .word    0xE5943000          @ 02240B74
    .word    0xE0C21A90          @ 02240B78
    .word    0xE2830F9E          @ 02240B7C
    .word    0xE58D0014          @ 02240B80
    .word    0xE0822FAA          @ 02240B84
    .word    0xE59F1158          @ 02240B88
    .word    0xE58DB000          @ 02240B8C
    .word    0xE28D0018          @ 02240B90
    .word    0xE58D0004          @ 02240B94
    .word    0xE1A08302          @ 02240B98
    .word    0xE0C02A91          @ 02240B9C
    .word    0xE0800FAA          @ 02240BA0
    .word    0xE3A01003          @ 02240BA4
    .word    0xE0C20091          @ 02240BA8
    .word    0xE04A0000          @ 02240BAC
    .word    0xE3A01050          @ 02240BB0
    .word    0xE0010190          @ 02240BB4
    .word    0xE59D0014          @ 02240BB8
    .word    0xE58D1010          @ 02240BBC
    .word    0xE2800B03          @ 02240BC0
    .word    0xE2811010          @ 02240BC4
    .word    0xE2882058          @ 02240BC8
    .word    0xE1A03005          @ 02240BCC
    .word    0xEBF921A9          @ 02240BD0
    .word    0xE59D0014          @ 02240BD4
    .word    0xE2800B03          @ 02240BD8
    .word    0xEBF921B0          @ 02240BDC
    .word    0xE59D000C          @ 02240BE0
    .word    0xE5942000          @ 02240BE4
    .word    0xE1D013DD          @ 02240BE8
    .word    0xE0820009          @ 02240BEC
    .word    0xE2800B03          @ 02240BF0
    .word    0xE1D002F4          @ 02240BF4
    .word    0xE1500001          @ 02240BF8
    .word    0xBA00000B          @ 02240BFC
    .word    0xE59D0010          @ 02240C00
    .word    0xE2829F9E          @ 02240C04
    .word    0xE2801010          @ 02240C08
    .word    0xE59F00D8          @ 02240C0C
    .word    0xE58DB000          @ 02240C10
    .word    0xE58D0004          @ 02240C14
    .word    0xE2882062          @ 02240C18
    .word    0xE2890B03          @ 02240C1C
    .word    0xE1A03005          @ 02240C20
    .word    0xEBF92194          @ 02240C24
    .word    0xE2890B03          @ 02240C28
    .word    0xEA000015          @ 02240C2C
    .word    0xE28D0018          @ 02240C30
    .word    0xE1A01005          @ 02240C34
    .word    0xE3A02014          @ 02240C38
    .word    0xEBF71CD1          @ 02240C3C
    .word    0xE59D0008          @ 02240C40
    .word    0xE3A02008          @ 02240C44
    .word    0xE1A01FC0          @ 02240C48
    .word    0xE28D3018          @ 02240C4C
    .word    0xE58D5000          @ 02240C50
    .word    0xEBF99157          @ 02240C54
    .word    0xE59D0010          @ 02240C58
    .word    0xE2882062          @ 02240C5C
    .word    0xE2801010          @ 02240C60
    .word    0xE5940000          @ 02240C64
    .word    0xE1A03005          @ 02240C68
    .word    0xE2808F9E          @ 02240C6C
    .word    0xE58DB000          @ 02240C70
    .word    0xE28D0018          @ 02240C74
    .word    0xE58D0004          @ 02240C78
    .word    0xE2880B03          @ 02240C7C
    .word    0xEBF9217D          @ 02240C80
    .word    0xE2880B03          @ 02240C84
    .word    0xEBF92185          @ 02240C88

@ ======================================================================
@ sub_02240C8C  [arm]  addr=0x02240C8C size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02240A2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240C8C:
    .arm
    add      r0, sl, #1               @ 02240C8C 01008ae2
    lsl      r0, r0, #0x10            @ 02240C90 0008a0e1
    asr      sl, r0, #0x10            @ 02240C94 40a8a0e1
    cmp      sl, #6                   @ 02240C98 06005ae3
    blt      sub_02240A2C             @ 02240C9C 62ffffba
    ldr      r0, [pc, #0x38]          @ 02240CA0 38009fe5
    ldr      r1, [r0]                 @ 02240CA4 001090e5
    ldr      r0, [r1, #0xf00]         @ 02240CA8 000f91e5
    cmp      r0, #0                   @ 02240CAC 000050e3
    subne    r0, r0, #1               @ 02240CB0 01004012
    strne    r0, [r1, #0xf00]         @ 02240CB4 000f8115
    cmp      r7, #0                   @ 02240CB8 000057e3
    beq      loc_02240CD4             @ 02240CBC 0400000a
    mov      r4, #0x15                @ 02240CC0 1540a0e3
    mov      r0, r4                   @ 02240CC4 0400a0e1
    bl       sub_0208C2DC             @ 02240CC8 832df9eb
    mov      r0, r4                   @ 02240CCC 0400a0e1
    bl       sub_0208C1D4             @ 02240CD0 3f2df9eb
loc_02240CD4:
    mov      r0, r6                   @ 02240CD4 0600a0e1
    add      sp, sp, #0x2c            @ 02240CD8 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02240CDC f08fbde8
    .word    0x0225F900          @ 02240CE0
    .word    0x0225EFAC          @ 02240CE4
    .word    0x55555556          @ 02240CE8
    .word    0x0225F3A0          @ 02240CEC

@ ======================================================================
@ sub_02240CF0  [arm]  addr=0x02240CF0 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02240CF0:
    .arm
    ldr      r1, [pc, #0x14]          @ 02240CF0 14109fe5
    mov      r2, #1                   @ 02240CF4 0120a0e3
    ldr      r1, [r1]                 @ 02240CF8 001091e5
    add      r0, r1, r0, lsl #1       @ 02240CFC 800081e0
    add      r0, r0, #0xe00           @ 02240D00 0e0c80e2
    strh     r2, [r0, #0xe2]          @ 02240D04 b22ec0e1
    bx       lr                       @ 02240D08 1eff2fe1
    .word    0x0225F900          @ 02240D0C

@ ======================================================================
@ sub_02240D10  [arm]  addr=0x02240D10 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240D10:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02240D10 f84f2de9
    mov      sb, #0                   @ 02240D14 0090a0e3
    ldr      r6, [pc, #0xfc]          @ 02240D18 fc609fe5
    ldr      r4, [pc, #0xfc]          @ 02240D1C fc409fe5
    mov      r7, sb                   @ 02240D20 0970a0e1
    mov      fp, #3                   @ 02240D24 03b0a0e3
    mov      r5, #0x50                @ 02240D28 5050a0e3

@ ======================================================================
@ sub_02240D2C  [arm]  addr=0x02240D2C size=0xD8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02240E04
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240D2C:
    .arm
    ldr      r0, [r6]                 @ 02240D2C 000096e5
    add      r0, r0, sb, lsl #1       @ 02240D30 890080e0
    add      r0, r0, #0xe00           @ 02240D34 0e0c80e2
    ldrsh    r1, [r0, #0xe2]          @ 02240D38 f21ed0e1
    cmp      r1, #0                   @ 02240D3C 000051e3
    beq      sub_02240E04             @ 02240D40 2f00000a
    add      r1, r1, #1               @ 02240D44 011081e2
    strh     r1, [r0, #0xe2]          @ 02240D48 b21ec0e1
    smull    r1, r2, r4, sb           @ 02240D4C 9419c2e0
    ldr      r0, [r6]                 @ 02240D50 000096e5
    add      r2, r2, sb, lsr #31      @ 02240D54 a92f82e0
    mov      r1, #0x58                @ 02240D58 5810a0e3
    mul      r3, r2, r1               @ 02240D5C 920103e0
    add      r1, r0, sb, lsl #1       @ 02240D60 891080e0
    add      r1, r1, #0xe00           @ 02240D64 0e1c81e2
    ldrsh    r2, [r1, #0xe2]          @ 02240D68 f22ed1e1
    add      r1, r0, #0x1c8           @ 02240D6C 721f80e2
    add      r3, r3, #0x40            @ 02240D70 403083e2
    add      r0, r2, r2, lsr #31      @ 02240D74 a20f82e0
    sub      r0, r3, r0, asr #1       @ 02240D78 c00043e0
    lsl      r2, r0, #0x10            @ 02240D7C 0028a0e1
    add      r0, r1, #0xc00           @ 02240D80 030b81e2
    add      r8, sb, #0xd             @ 02240D84 0d8089e2
    mov      r1, #1                   @ 02240D88 0110a0e3
    add      r0, r0, r8, lsl #2       @ 02240D8C 080180e0
    asr      sl, r2, #0x10            @ 02240D90 42a8a0e1
    bl       sub_020CA964             @ 02240D94 f226faeb
    smull    r0, r1, r4, sb           @ 02240D98 9409c1e0
    ldr      r3, [r6]                 @ 02240D9C 003096e5
    add      r1, r1, sb, lsr #31      @ 02240DA0 a91f81e0
    add      r0, r3, #0x1c8           @ 02240DA4 720f83e2
    smull    r1, r3, fp, r1           @ 02240DA8 9b11c3e0
    sub      r1, sb, r1               @ 02240DAC 011049e0
    mul      r3, r1, r5               @ 02240DB0 910503e0
    add      r1, r3, #0x30            @ 02240DB4 301083e2
    add      r0, r0, #0xc00           @ 02240DB8 030b80e2
    lsl      r1, r1, #0x10            @ 02240DBC 0118a0e1
    mov      r2, sl                   @ 02240DC0 0a20a0e1
    add      r0, r0, r8, lsl #2       @ 02240DC4 080180e0
    asr      r1, r1, #0x10            @ 02240DC8 4118a0e1
    bl       sub_020CA8EC             @ 02240DCC c626faeb
    ldr      r0, [r6]                 @ 02240DD0 000096e5
    add      r0, r0, sb, lsl #1       @ 02240DD4 890080e0
    add      r0, r0, #0xe00           @ 02240DD8 0e0c80e2
    ldrsh    r1, [r0, #0xe2]          @ 02240DDC f21ed0e1
    cmp      r1, #0x20                @ 02240DE0 200051e3
    ble      sub_02240E04             @ 02240DE4 060000da
    strh     r7, [r0, #0xe2]          @ 02240DE8 b27ec0e1
    ldr      r0, [r6]                 @ 02240DEC 000096e5
    mov      r1, r7                   @ 02240DF0 0710a0e1
    add      r0, r0, #0x1c8           @ 02240DF4 720f80e2
    add      r0, r0, #0xc00           @ 02240DF8 030b80e2
    add      r0, r0, r8, lsl #2       @ 02240DFC 080180e0
    bl       sub_020CA964             @ 02240E00 d726faeb

@ ======================================================================
@ sub_02240E04  [arm]  addr=0x02240E04 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02240D2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02240E04:
    .arm
    add      r0, sb, #1               @ 02240E04 010089e2
    lsl      r0, r0, #0x10            @ 02240E08 0008a0e1
    asr      sb, r0, #0x10            @ 02240E0C 4098a0e1
    cmp      sb, #6                   @ 02240E10 060059e3
    blt      sub_02240D2C             @ 02240E14 c4ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02240E18 f88fbde8
    .word    0x0225F900          @ 02240E1C
    .word    0x55555556          @ 02240E20

@ ======================================================================
@ battle_result_screen  [arm]  addr=0x02240E24 size=0x20C  category=unknown
@   - Contains a loop
@   - Calls: battle_result_setup
@   - Called from 1 known site(s)
@ ======================================================================
battle_result_screen:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02240E24 f84f2de9
    sub      sp, sp, #0x1d8           @ 02240E28 76df4de2
    ldr      sb, [pc, #0xd54]         @ 02240E2C 549d9fe5 | ptr 0x0225EFBC
    add      r7, sp, #0xe8            @ 02240E30 e8708de2
    mov      r6, #1                   @ 02240E34 0160a0e3
    mov      r4, #0                   @ 02240E38 0040a0e3
    mov      r5, #0xf                 @ 02240E3C 0f50a0e3
loc_02240E40:
    ldm      sb!, {r0, r1, r2, r3}    @ 02240E40 0f00b9e8
    stm      r7!, {r0, r1, r2, r3}    @ 02240E44 0f00a7e8
    subs     r5, r5, #1               @ 02240E48 015055e2
    ldr      r8, [pc, #0xd38]         @ 02240E4C 388d9fe5
    bne      loc_02240E40             @ 02240E50 faffff1a
    ldr      r0, [r8]                 @ 02240E54 000098e5
    mov      r7, #0x4c                @ 02240E58 4c70a0e3
    add      r0, r0, #0xd00           @ 02240E5C 0d0c80e2
    ldrsh    r0, [r0, #0xc4]          @ 02240E60 f40cd0e1
    mov      sb, #3                   @ 02240E64 0390a0e3
    mov      r5, #0                   @ 02240E68 0050a0e3
    cmp      r0, #0                   @ 02240E6C 000050e3
    addeq    sp, sp, #0x1d8           @ 02240E70 76df8d02
    mov      r2, #0x40                @ 02240E74 4020a0e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02240E78 f88fbd08
    cmp      r0, #1                   @ 02240E7C 010050e3
    bne      loc_02241778             @ 02240E80 3c02001a
    bl       battle_result_setup      @ 02240E84 1efdffeb
    mov      r7, #0xee                @ 02240E88 ee70a0e3
    mov      r0, r7                   @ 02240E8C 0700a0e1
    bl       thunk_02088128           @ 02240E90 a41cf9eb
    str      r6, [sp]                 @ 02240E94 00608de5
    str      r5, [sp, #4]             @ 02240E98 04508de5
    mov      r0, r6                   @ 02240E9C 0600a0e1
    mov      r1, r6                   @ 02240EA0 0610a0e1
    mov      r2, r7                   @ 02240EA4 0720a0e1
    mov      r3, r5                   @ 02240EA8 0530a0e1
    str      r5, [sp, #8]             @ 02240EAC 08508de5
    bl       sub_02087A48             @ 02240EB0 e41af9eb
    mov      r0, r7                   @ 02240EB4 0700a0e1
    bl       sub_020881FC             @ 02240EB8 cf1cf9eb
    mov      r7, #0xef                @ 02240EBC ef70a0e3
    mov      r0, r7                   @ 02240EC0 0700a0e1
    bl       thunk_02088128           @ 02240EC4 971cf9eb
    str      r6, [sp]                 @ 02240EC8 00608de5
    str      r5, [sp, #4]             @ 02240ECC 04508de5
    mov      r0, r5                   @ 02240ED0 0500a0e1
    mov      r1, #2                   @ 02240ED4 0210a0e3
    mov      r2, r7                   @ 02240ED8 0720a0e1
    mov      r3, r5                   @ 02240EDC 0530a0e1
    str      r5, [sp, #8]             @ 02240EE0 08508de5
    bl       sub_02087A48             @ 02240EE4 d71af9eb
    mov      r0, r7                   @ 02240EE8 0700a0e1
    bl       sub_020881FC             @ 02240EEC c21cf9eb
    ldr      r0, [r8]                 @ 02240EF0 000098e5
    ldrb     r0, [r0, #0xee0]         @ 02240EF4 e00ed0e5
    cmp      r0, #0                   @ 02240EF8 000050e3
    bne      loc_02240F74             @ 02240EFC 1c00001a
    add      r7, sp, #0x94            @ 02240F00 94708de2
    mov      r1, r5                   @ 02240F04 0510a0e1
    mov      r0, r7                   @ 02240F08 0700a0e1
    mov      r2, #0x30                @ 02240F0C 3020a0e3
    bl       mi_cpu_fill8             @ 02240F10 1c1cf7eb
    ldr      r0, [r8]                 @ 02240F14 000098e5
    mov      r3, #0x20                @ 02240F18 2030a0e3
    add      r0, r0, #0x228           @ 02240F1C 8a0f80e2
    mov      r2, #0x16                @ 02240F20 1620a0e3
    mov      r1, r7                   @ 02240F24 0710a0e1
    add      r0, r0, #0xc00           @ 02240F28 030b80e2
    str      r5, [sp, #0x94]          @ 02240F2C 94508de5
    str      r6, [sp, #0x98]          @ 02240F30 98608de5
    str      r5, [sp, #0x9c]          @ 02240F34 9c508de5
    str      r6, [sp, #0xa0]          @ 02240F38 a0608de5
    str      r5, [sp, #0xa4]          @ 02240F3C a4508de5
    str      sb, [sp, #0xa8]          @ 02240F40 a8908de5
    str      r5, [sp, #0xac]          @ 02240F44 ac508de5
    str      r6, [sp, #0xb0]          @ 02240F48 b0608de5
    strh     r3, [sp, #0xb4]          @ 02240F4C b43bcde1
    strh     r2, [sp, #0xb6]          @ 02240F50 b62bcde1
    strh     r5, [sp, #0xb8]          @ 02240F54 b85bcde1
    strh     r5, [sp, #0xba]          @ 02240F58 ba5bcde1
    strh     r5, [sp, #0xbc]          @ 02240F5C bc5bcde1
    bl       thunk_02088E5C           @ 02240F60 bd1ff9eb
    ldr      r1, [r8]                 @ 02240F64 001098e5
    ldrb     r0, [r1, #0xee0]         @ 02240F68 e00ed1e5
    add      r0, r0, #1               @ 02240F6C 010080e2
    strb     r0, [r1, #0xee0]         @ 02240F70 e00ec1e5
loc_02240F74:
    ldr      r5, [pc, #0xc10]         @ 02240F74 105c9fe5
    mov      sb, #3                   @ 02240F78 0390a0e3
    ldr      r0, [r5]                 @ 02240F7C 000095e5
    mov      r7, #0x20                @ 02240F80 2070a0e3
    ldrb     r0, [r0, #0xee1]         @ 02240F84 e10ed0e5
    mov      r8, #2                   @ 02240F88 0280a0e3
    cmp      r0, #0                   @ 02240F8C 000050e3
    bne      loc_02241008             @ 02240F90 1c00001a
    add      sl, sp, #0x94            @ 02240F94 94a08de2
    mov      r0, sl                   @ 02240F98 0a00a0e1
    mov      r1, r4                   @ 02240F9C 0410a0e1
    mov      r2, #0x30                @ 02240FA0 3020a0e3
    bl       mi_cpu_fill8             @ 02240FA4 f71bf7eb
    ldr      r0, [r5]                 @ 02240FA8 000095e5
    mov      r3, #0xf                 @ 02240FAC 0f30a0e3
    add      r0, r0, #0x278           @ 02240FB0 9e0f80e2
    mov      r2, #0x18                @ 02240FB4 1820a0e3
    mov      r1, sl                   @ 02240FB8 0a10a0e1
    add      r0, r0, #0xc00           @ 02240FBC 030b80e2
    str      r6, [sp, #0x94]          @ 02240FC0 94608de5
    str      r4, [sp, #0x98]          @ 02240FC4 98408de5
    str      r4, [sp, #0x9c]          @ 02240FC8 9c408de5
    str      r6, [sp, #0xa0]          @ 02240FCC a0608de5
    str      r3, [sp, #0xa4]          @ 02240FD0 a4308de5
    str      sb, [sp, #0xa8]          @ 02240FD4 a8908de5
    str      r4, [sp, #0xac]          @ 02240FD8 ac408de5
    str      r6, [sp, #0xb0]          @ 02240FDC b0608de5
    strh     r7, [sp, #0xb4]          @ 02240FE0 b47bcde1
    strh     r2, [sp, #0xb6]          @ 02240FE4 b62bcde1
    strh     r4, [sp, #0xb8]          @ 02240FE8 b84bcde1
    strh     r4, [sp, #0xba]          @ 02240FEC ba4bcde1
    strh     r4, [sp, #0xbc]          @ 02240FF0 bc4bcde1
    bl       thunk_02088E5C           @ 02240FF4 981ff9eb
    ldr      r1, [r5]                 @ 02240FF8 001095e5
    ldrb     r0, [r1, #0xee1]         @ 02240FFC e10ed1e5
    add      r0, r0, #1               @ 02241000 010080e2
    strb     r0, [r1, #0xee1]         @ 02241004 e10ec1e5
loc_02241008:
    mov      r1, #0x65                @ 02241008 6510a0e3
    mov      r0, #0x10                @ 0224100C 1000a0e3
    mov      sb, #0                   @ 02241010 0090a0e3
    str      r1, [sp, #0xc4]          @ 02241014 c4108de5
    strb     r8, [sp, #0xdd]          @ 02241018 dd80cde5
    strb     r0, [sp, #0xdc]          @ 0224101C dc00cde5
    add      r7, sp, #0xe8            @ 02241020 e8708de2
    add      r6, sp, #0xc4            @ 02241024 c4608de2
    mov      r4, sb                   @ 02241028 0940a0e1
    mov      fp, #6                   @ 0224102C 06b0a0e3

@ ======================================================================
@ sub_02241030  [arm]  addr=0x02241030 size=0x84  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02241030
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241030:
    .arm
    smulbb   sl, sb, fp               @ 02241030 890b6ae1
    add      r3, r7, sl, lsl #2       @ 02241034 0a3187e0
    ldr      r1, [r3, #0x10]          @ 02241038 101093e5
    mov      r0, r6                   @ 0224103C 0600a0e1
    str      r1, [sp]                 @ 02241040 00108de5
    ldr      r2, [r3, #0x14]          @ 02241044 142093e5
    mov      r1, #0x10                @ 02241048 1010a0e3
    str      r2, [sp, #4]             @ 0224104C 04208de5
    ldr      r3, [r3, #0xc]           @ 02241050 0c3093e5
    mov      r2, r8                   @ 02241054 0820a0e1
    bl       sub_020CA7AC             @ 02241058 d325faeb
    stm      sp, {r4, r6}             @ 0224105C 50008de8
    add      r3, r7, sl, lsl #2       @ 02241060 0a3187e0
    ldr      r0, [r5]                 @ 02241064 000095e5
    ldr      r2, [r3]                 @ 02241068 002093e5
    ldr      r1, [r3, #8]             @ 0224106C 081093e5
    add      r0, r0, #0x1c8           @ 02241070 720f80e2
    ldr      r3, [r3, #4]             @ 02241074 043093e5
    add      r0, r0, #0xc00           @ 02241078 030b80e2
    add      r0, r0, sb, lsl #2       @ 0224107C 090180e0
    and      r3, r3, #0xff            @ 02241080 ff3003e2
    bl       sub_020CA7D4             @ 02241084 d225faeb
    add      r0, sb, #1               @ 02241088 010089e2
    lsl      r0, r0, #0x10            @ 0224108C 0008a0e1
    asr      sb, r0, #0x10            @ 02241090 4098a0e1
    cmp      sb, #0xa                 @ 02241094 0a0059e3
    blt      sub_02241030             @ 02241098 e4ffffba
    ldr      r5, [pc, #0xaec]         @ 0224109C ec5a9fe5
    ldr      r6, [pc, #0xae4]         @ 022410A0 e46a9fe5
    add      sb, sp, #0xc4            @ 022410A4 c4908de2
    mov      r8, #1                   @ 022410A8 0180a0e3
    mov      sl, #0                   @ 022410AC 00a0a0e3
    mov      fp, #0x50                @ 022410B0 50b0a0e3

@ ======================================================================
@ sub_022410B4  [arm]  addr=0x022410B4 size=0xB8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_022410B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_022410B4:
    .arm
    smull    r0, r1, r5, r4           @ 022410B4 9504c1e0
    add      r1, r1, r4, lsr #31      @ 022410B8 a41f81e0
    mov      r0, #3                   @ 022410BC 0300a0e3
    smull    r1, r2, r0, r1           @ 022410C0 9011c2e0
    sub      r1, r4, r1               @ 022410C4 011044e0
    mul      r0, r1, fp               @ 022410C8 910b00e0
    add      r0, r0, #8               @ 022410CC 080080e2
    str      r0, [sp]                 @ 022410D0 00008de5
    smull    r0, r1, r5, r4           @ 022410D4 9504c1e0
    add      r1, r1, r4, lsr #31      @ 022410D8 a41f81e0
    lsl      r0, r1, #6               @ 022410DC 0103a0e1
    add      r0, r0, #0x48            @ 022410E0 480080e2
    str      r0, [sp, #4]             @ 022410E4 04008de5
    mov      r0, sb                   @ 022410E8 0900a0e1
    mov      r1, r8                   @ 022410EC 0810a0e1
    mov      r2, #2                   @ 022410F0 0220a0e3
    mov      r3, sl                   @ 022410F4 0a30a0e1
    bl       sub_020CA7AC             @ 022410F8 ab25faeb
    str      sl, [sp]                 @ 022410FC 00a08de5
    str      sb, [sp, #4]             @ 02241100 04908de5
    ldr      r0, [r6]                 @ 02241104 000096e5
    add      r7, r4, #0xd             @ 02241108 0d7084e2
    add      r0, r0, #0x1c8           @ 0224110C 720f80e2
    add      r0, r0, #0xc00           @ 02241110 030b80e2
    ldr      r1, [pc, #0xa78]         @ 02241114 781a9fe5
    add      r0, r0, r7, lsl #2       @ 02241118 070180e0
    mov      r2, r8                   @ 0224111C 0820a0e1
    mov      r3, #0xe                 @ 02241120 0e30a0e3
    bl       sub_020CA7D4             @ 02241124 aa25faeb
    ldr      r0, [r6]                 @ 02241128 000096e5
    mov      r1, sl                   @ 0224112C 0a10a0e1
    add      r0, r0, #0x1c8           @ 02241130 720f80e2
    add      r0, r0, #0xc00           @ 02241134 030b80e2
    add      r0, r0, r7, lsl #2       @ 02241138 070180e0
    bl       sub_020CA964             @ 0224113C 0826faeb
    add      r0, r4, #1               @ 02241140 010084e2
    lsl      r0, r0, #0x10            @ 02241144 0008a0e1
    asr      r4, r0, #0x10            @ 02241148 4048a0e1
    cmp      r4, #6                   @ 0224114C 060054e3
    blt      sub_022410B4             @ 02241150 d7ffffba
    ldr      r6, [pc, #0xa30]         @ 02241154 306a9fe5
    ldr      r5, [pc, #0xa30]         @ 02241158 305a9fe5
    add      r8, sp, #0xc4            @ 0224115C c4808de2
    mov      fp, #0                   @ 02241160 00b0a0e3
    mov      r7, #1                   @ 02241164 0170a0e3
    mvn      r4, #0                   @ 02241168 0040e0e3

@ ======================================================================
@ sub_0224116C  [arm]  addr=0x0224116C size=0x1C0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224132C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224116C:
    .arm
    mov      r0, #0x4c                @ 0224116C 4c00a0e3
    mul      sb, sl, r0               @ 02241170 9a0009e0
    ldr      r1, [r6]                 @ 02241174 001096e5
    add      r0, r1, sb               @ 02241178 090081e0
    add      r0, r0, #0xc00           @ 0224117C 030b80e2
    ldrsh    r0, [r0, #4]             @ 02241180 f400d0e1
    cmp      r0, #0                   @ 02241184 000050e3
    add      r0, r1, #0x1c8           @ 02241188 720f81e2
    add      r1, r0, #0xc00           @ 0224118C 031b80e2
    add      r0, sl, #4               @ 02241190 04008ae2
    add      r0, r1, r0, lsl #2       @ 02241194 000181e0
    blt      sub_0224132C             @ 02241198 630000ba
    mov      r1, #1                   @ 0224119C 0110a0e3
    bl       sub_020CA964             @ 022411A0 ef25faeb
    cmp      sl, #3                   @ 022411A4 03005ae3
    bge      loc_02241270             @ 022411A8 300000aa
    ldr      r0, [r6]                 @ 022411AC 000096e5
    add      r0, r0, sb               @ 022411B0 090080e0
    ldr      r0, [r0, #0xc44]         @ 022411B4 440c90e5
    cmp      r0, #0                   @ 022411B8 000050e3
    smull    r0, r1, r5, sl           @ 022411BC 950ac1e0
    mov      r0, #3                   @ 022411C0 0300a0e3
    add      r1, r1, sl, lsr #31      @ 022411C4 aa1f81e0
    smull    r1, r2, r0, r1           @ 022411C8 9011c2e0
    mov      r0, #0x50                @ 022411CC 5000a0e3
    sub      r1, sl, r1               @ 022411D0 01104ae0
    mov      r2, #2                   @ 022411D4 0220a0e3
    bne      loc_0224120C             @ 022411D8 0b00001a
    mul      r0, r1, r0               @ 022411DC 910000e0
    add      r0, r0, #0x30            @ 022411E0 300080e2
    str      r0, [sp]                 @ 022411E4 00008de5
    smull    r0, r1, r5, sl           @ 022411E8 950ac1e0
    add      r1, r1, sl, lsr #31      @ 022411EC aa1f81e0
    lsl      r0, r1, #6               @ 022411F0 0103a0e1
    add      r0, r0, #0x48            @ 022411F4 480080e2
    str      r0, [sp, #4]             @ 022411F8 04008de5
    mov      r0, r8                   @ 022411FC 0800a0e1
    mov      r1, #0xc                 @ 02241200 0c10a0e3
    mov      r3, #8                   @ 02241204 0830a0e3
    b        loc_02241238             @ 02241208 0a0000ea
loc_0224120C:
    mul      r0, r1, r0               @ 0224120C 910000e0
    add      r0, r0, #0x30            @ 02241210 300080e2
    str      r0, [sp]                 @ 02241214 00008de5
    smull    r0, r1, r5, sl           @ 02241218 950ac1e0
    add      r1, r1, sl, lsr #31      @ 0224121C aa1f81e0
    lsl      r0, r1, #6               @ 02241220 0103a0e1
    add      r0, r0, #0x48            @ 02241224 480080e2
    str      r0, [sp, #4]             @ 02241228 04008de5
    mov      r0, r8                   @ 0224122C 0800a0e1
    mov      r1, #0xc                 @ 02241230 0c10a0e3
    mov      r3, #6                   @ 02241234 0630a0e3
loc_02241238:
    bl       sub_020CA7AC             @ 02241238 5b25faeb
    ldr      r2, [r6]                 @ 0224123C 002096e5
    add      r1, sl, #0xa             @ 02241240 0a108ae2
    add      r0, r2, #0x1c8           @ 02241244 720f82e2
    add      r0, r0, #0xc00           @ 02241248 030b80e2
    str      fp, [sp]                 @ 0224124C 00b08de5
    add      r0, r0, r1, lsl #2       @ 02241250 010180e0
    add      r1, r2, sb               @ 02241254 091082e0
    str      r8, [sp, #4]             @ 02241258 04808de5
    add      r1, r1, #0xc00           @ 0224125C 031b81e2
    ldrsh    r1, [r1, #6]             @ 02241260 f610d1e1
    mov      r2, #1                   @ 02241264 0120a0e3
    and      r3, sl, #0xff            @ 02241268 ff300ae2
    bl       sub_020CA7D4             @ 0224126C 5825faeb
loc_02241270:
    ldr      r0, [r6]                 @ 02241270 000096e5
    add      r0, r0, sl, lsl #2       @ 02241274 0a0180e0
    ldr      r0, [r0, #0xec8]         @ 02241278 c80e90e5
    cmp      r0, r4                   @ 0224127C 040050e1
    bne      loc_02241334             @ 02241280 2b00001a
    .thumb
    movs     r0, r0                   @ 02241284 0000
    b        loc_022419CA             @ 02241286 a0e3
    .word    0xE58D0074          @ 02241288
    .word    0xE3A00002          @ 0224128C
    .word    0xE58D0078          @ 02241290
    .word    0xE3A00004          @ 02241294
    .word    0xE58D007C          @ 02241298
    .word    0xE3A0000A          @ 0224129C
    .word    0xE58D0088          @ 022412A0
    .word    0xE3A00003          @ 022412A4
    .word    0xE58D0090          @ 022412A8
    .word    0xE0C10A95          @ 022412AC
    .word    0xE0811FAA          @ 022412B0
    .word    0xE3A00003          @ 022412B4
    .word    0xE0C21190          @ 022412B8
    .word    0xE04A1001          @ 022412BC
    .word    0xE3A00050          @ 022412C0
    .word    0xE0000091          @ 022412C4
    .word    0xE2800010          @ 022412C8
    .word    0xE58D0080          @ 022412CC
    .word    0xE0C10A95          @ 022412D0
    .word    0xE0811FAA          @ 022412D4
    .word    0xE1A00301          @ 022412D8
    .word    0xE2800048          @ 022412DC
    .word    0xE58D0084          @ 022412E0
    .word    0xE28D0070          @ 022412E4
    .word    0xE58D7070          @ 022412E8
    .word    0xE58D708C          @ 022412EC
    .word    0xEBF93122          @ 022412F0
    .word    0xE5961000          @ 022412F4
    .word    0xE081110A          @ 022412F8
    .word    0xE5810EC8          @ 022412FC
    .word    0xE5960000          @ 02241300
    .word    0xE0801009          @ 02241304
    .word    0xE5910BFC          @ 02241308
    .word    0xE5911C00          @ 0224130C
    .word    0xEBFFF751          @ 02241310
    .word    0xE1A01000          @ 02241314
    .word    0xE5960000          @ 02241318
    .word    0xE080010A          @ 0224131C
    .word    0xE5900EC8          @ 02241320
    .word    0xEBF93189          @ 02241324
    .word    0xEA000001          @ 02241328

@ ======================================================================
@ sub_0224132C  [arm]  addr=0x0224132C size=0x114  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224116C, battle_calc_reward
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224132C:
    .arm
    mov      r1, #0                   @ 0224132C 0010a0e3
    bl       sub_020CA964             @ 02241330 8b25faeb
loc_02241334:
    add      r0, sl, #1               @ 02241334 01008ae2
    lsl      r0, r0, #0x10            @ 02241338 0008a0e1
    asr      sl, r0, #0x10            @ 0224133C 40a8a0e1
    cmp      sl, #6                   @ 02241340 06005ae3
    blt      sub_0224116C             @ 02241344 88ffffba
    add      r8, sp, #0x5c            @ 02241348 5c808de2
    mov      sb, #0                   @ 0224134C 0090a0e3
    mov      r0, r8                   @ 02241350 0800a0e1
    mov      r1, sb                   @ 02241354 0910a0e1
    mov      r2, #0x14                @ 02241358 1420a0e3
    bl       mi_cpu_fill8             @ 0224135C 091bf7eb
    mov      r0, sb                   @ 02241360 0900a0e1
    bl       battle_calc_reward       @ 02241364 aafbffeb
    mov      r5, #8                   @ 02241368 0850a0e3
    mov      r7, #0x18                @ 0224136C 1870a0e3
    mov      r2, r5                   @ 02241370 0520a0e1
    mov      r1, #0                   @ 02241374 0010a0e3
    mov      r3, r8                   @ 02241378 0830a0e1
    str      r7, [sp]                 @ 0224137C 00708de5
    bl       sub_020A51B8             @ 02241380 8c8ff9eb
    ldr      r4, [pc, #0x800]         @ 02241384 00489fe5
    mov      fp, #0x68                @ 02241388 68b0a0e3
    ldr      r0, [r4]                 @ 0224138C 000094e5
    sub      r6, r5, #9               @ 02241390 096045e2
    add      sl, r0, #0x228           @ 02241394 8aaf80e2
    add      r0, sl, #0xc00           @ 02241398 030b8ae2
    mov      r1, fp                   @ 0224139C 0b10a0e1
    mov      r2, #0x20                @ 022413A0 2020a0e3
    mov      r3, sb                   @ 022413A4 0930a0e1
    stm      sp, {r6, r8}             @ 022413A8 40018de8
    bl       sub_0208927C             @ 022413AC b21ff9eb
    add      r0, sl, #0xc00           @ 022413B0 030b8ae2
    bl       sub_020892A4             @ 022413B4 ba1ff9eb
    mov      r0, #1                   @ 022413B8 0100a0e3
    bl       battle_calc_reward       @ 022413BC 94fbffeb
    mov      sl, r0                   @ 022413C0 00a0a0e1
    mov      r2, #0x14                @ 022413C4 1420a0e3
    mov      r0, r8                   @ 022413C8 0800a0e1
    mov      r1, sb                   @ 022413CC 0910a0e1
    bl       mi_cpu_fill8             @ 022413D0 ec1af7eb
    str      r7, [sp]                 @ 022413D4 00708de5
    mov      r2, r5                   @ 022413D8 0520a0e1
    mov      r0, sl                   @ 022413DC 0a00a0e1
    mov      r1, #0                   @ 022413E0 0010a0e3
    mov      r3, r8                   @ 022413E4 0830a0e1
    bl       sub_020A51B8             @ 022413E8 728ff9eb
    ldr      r0, [r4]                 @ 022413EC 000094e5
    mov      r1, fp                   @ 022413F0 0b10a0e1
    add      r5, r0, #0x228           @ 022413F4 8a5f80e2
    mov      r2, #0x40                @ 022413F8 4020a0e3
    add      r0, r5, #0xc00           @ 022413FC 030b85e2
    mov      r3, sb                   @ 02241400 0930a0e1
    stm      sp, {r6, r8}             @ 02241404 40018de8
    bl       sub_0208927C             @ 02241408 9b1ff9eb
    add      r0, r5, #0xc00           @ 0224140C 030b85e2
    bl       sub_020892A4             @ 02241410 a31ff9eb
    mov      r0, sl                   @ 02241414 0a00a0e1
    bl       bits_add                 @ 02241418 07b1f9eb
    ldr      r0, [pc, #0x774]         @ 0224141C 74079fe5
    add      r5, sp, #0xc4            @ 02241420 c4508de2
    sub      fp, r0, #1               @ 02241424 01b040e2
    ldr      r0, [pc, #0x76c]         @ 02241428 6c079fe5
    sub      r0, r0, #0xfc            @ 0224142C fc0040e2
    str      r0, [sp, #0xc]           @ 02241430 0c008de5
    ldr      r0, [pc, #0x764]         @ 02241434 64079fe5
    add      r0, r0, #0xfe            @ 02241438 fe0080e2
    str      r0, [sp, #0x10]          @ 0224143C 10008de5

@ ======================================================================
@ sub_02241440  [arm]  addr=0x02241440 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022416F0, sub_022414A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241440:
    .arm
    ldr      r0, [r4]                 @ 02241440 000094e5
    add      r0, r0, sb, lsl #1       @ 02241444 890080e0
    add      r0, r0, #0xe00           @ 02241448 0e0c80e2
    ldrsh    r0, [r0, #0xf6]          @ 0224144C f60fd0e1
    cmp      r0, #0                   @ 02241450 000050e3
    blt      sub_022416F0             @ 02241454 a50000ba
    ldr      r1, [sp, #0xc]           @ 02241458 0c109de5
    cmp      r0, r1                   @ 0224145C 010050e1
    blt      sub_022414A4             @ 02241460 0f0000ba
    ldr      r1, [pc, #0x730]         @ 02241464 30179fe5
    cmp      r0, r1                   @ 02241468 010050e1
    bgt      sub_022414A4             @ 0224146C 0c0000ca
    bl       sub_0210CE1C             @ 02241470 692efbeb
    cmp      r0, #1                   @ 02241474 010050e3
    ldr      r0, [r4]                 @ 02241478 000094e5
    bne      loc_02241490             @ 0224147C 0300001a
    add      r0, r0, sb, lsl #1       @ 02241480 890080e0
    add      r0, r0, #0xe00           @ 02241484 0e0c80e2
    ldrsh    r0, [r0, #0xf6]          @ 02241488 f60fd0e1
    b        sub_022414A4             @ 0224148C 040000ea
loc_02241490:
    add      sl, r0, #0x228           @ 02241490 8aaf80e2
    lsl      r7, sb, #4               @ 02241494 0972a0e1
    str      r6, [sp]                 @ 02241498 00608de5
    ldr      r0, [pc, #0x700]         @ 0224149C 00079fe5 | ptr 0x0225F3B0
    b        loc_022414C0             @ 022414A0 060000ea

@ ======================================================================
@ sub_022414A4  [arm]  addr=0x022414A4 size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224154C
@   - Called from 1 known site(s)
@ ======================================================================
sub_022414A4:
    .arm
    bl       sub_020AC8E4             @ 022414A4 0eadf9eb
    ldrsh    r0, [r0, #4]             @ 022414A8 f400d0e1
    bl       sub_02106474             @ 022414AC f013fbeb
    ldr      r1, [r4]                 @ 022414B0 001094e5
    lsl      r7, sb, #4               @ 022414B4 0972a0e1
    add      sl, r1, #0x228           @ 022414B8 8aaf81e2
    str      r6, [sp]                 @ 022414BC 00608de5
loc_022414C0:
    add      r8, r7, #0x60            @ 022414C0 608087e2
    str      r0, [sp, #4]             @ 022414C4 04008de5
    add      r0, sl, #0xc00           @ 022414C8 030b8ae2
    mov      r1, #0x50                @ 022414CC 5010a0e3
    mov      r2, r8                   @ 022414D0 0820a0e1
    mov      r3, #0                   @ 022414D4 0030a0e3
    bl       sub_0208927C             @ 022414D8 671ff9eb
    add      r0, sl, #0xc00           @ 022414DC 030b8ae2
    bl       sub_020892A4             @ 022414E0 6f1ff9eb
    ldr      r0, [r4]                 @ 022414E4 000094e5
    add      r0, r0, sb, lsl #1       @ 022414E8 890080e0
    add      r0, r0, #0xe00           @ 022414EC 0e0c80e2
    ldrsh    r0, [r0, #0xf6]          @ 022414F0 f60fd0e1
    cmp      r0, #0                   @ 022414F4 000050e3
    blt      sub_0224154C             @ 022414F8 130000ba
    cmp      r0, #0x17                @ 022414FC 170050e3
    bgt      sub_0224154C             @ 02241500 110000ca
    mov      r0, #0x40                @ 02241504 4000a0e3
    stm      sp, {r0, r8}             @ 02241508 01018de8
    mov      r0, r5                   @ 0224150C 0500a0e1
    mov      r1, #0x20                @ 02241510 2010a0e3
    mov      r2, #2                   @ 02241514 0220a0e3
    mov      r3, #0xb                 @ 02241518 0b30a0e3
loc_0224151C:
    bl       sub_020CA7AC             @ 0224151C a224faeb
    mov      r0, #0                   @ 02241520 0000a0e3
    stm      sp, {r0, r5}             @ 02241524 21008de8
    ldr      r0, [r4]                 @ 02241528 000094e5
    add      r1, sb, #0x13            @ 0224152C 131089e2
    add      r0, r0, #0x1c8           @ 02241530 720f80e2
    add      r0, r0, #0xc00           @ 02241534 030b80e2
    add      r0, r0, r1, lsl #2       @ 02241538 010180e0
    mov      r1, fp                   @ 0224153C 0b10a0e1
    mov      r2, #0                   @ 02241540 0020a0e3
    mov      r3, #9                   @ 02241544 0930a0e3
    b        loc_022416D4             @ 02241548 610000ea

@ ======================================================================
@ sub_0224154C  [arm]  addr=0x0224154C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02241580
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224154C:
    .arm
    cmp      r0, #0x18                @ 0224154C 180050e3
    blt      sub_02241580             @ 02241550 0a0000ba
    cmp      r0, #0xe1                @ 02241554 e10050e3
    bgt      sub_02241580             @ 02241558 080000ca
    bl       sub_020AC8E4             @ 0224155C e0acf9eb
    mov      r1, #0x40                @ 02241560 4010a0e3
    stm      sp, {r1, r8}             @ 02241564 02018de8
    ldr      r1, [r0, #0xc]           @ 02241568 0c1090e5
    mov      r0, r5                   @ 0224156C 0500a0e1
    ldrh     r3, [r1]                 @ 02241570 b030d1e1
    mov      r1, #0x20                @ 02241574 2010a0e3
    mov      r2, #2                   @ 02241578 0220a0e3
    b        loc_0224151C             @ 0224157C e6ffffea

@ ======================================================================
@ sub_02241580  [arm]  addr=0x02241580 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022415B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241580:
    .arm
    cmp      r0, #0xe2                @ 02241580 e20050e3
    blt      sub_022415B0             @ 02241584 090000ba
    ldr      r1, [pc, #0x610]         @ 02241588 10169fe5
    cmp      r0, r1                   @ 0224158C 010050e1
    bgt      sub_022415B0             @ 02241590 060000ca
    mov      r0, #0x40                @ 02241594 4000a0e3
    stm      sp, {r0, r8}             @ 02241598 01018de8
    mov      r0, r5                   @ 0224159C 0500a0e1
    mov      r1, #0x20                @ 022415A0 2010a0e3
    mov      r2, #2                   @ 022415A4 0220a0e3
    mov      r3, #0                   @ 022415A8 0030a0e3
    b        loc_022416A8             @ 022415AC 3d0000ea

@ ======================================================================
@ sub_022415B0  [arm]  addr=0x022415B0 size=0xE0  category=unknown
@   - Contains a loop
@   - Calls: sub_02241690
@   - Called from 1 known site(s)
@ ======================================================================
sub_022415B0:
    .arm
    ldr      r1, [sp, #0x10]          @ 022415B0 10109de5
    cmp      r0, r1                   @ 022415B4 010050e1
    blt      sub_02241690             @ 022415B8 340000ba
    ldr      r1, [pc, #0x5d8]         @ 022415BC d8159fe5
    cmp      r0, r1                   @ 022415C0 010050e1
    bgt      sub_02241690             @ 022415C4 310000ca
    bl       sub_0210CE1C             @ 022415C8 132efbeb
    cmp      r0, #1                   @ 022415CC 010050e3
    bne      loc_02241670             @ 022415D0 2600001a
    ldr      r0, [r4]                 @ 022415D4 000094e5
    add      r0, r0, sb, lsl #1       @ 022415D8 890080e0
    add      r0, r0, #0xe00           @ 022415DC 0e0c80e2
    ldrsh    r0, [r0, #0xf6]          @ 022415E0 f60fd0e1
    bl       sub_0210CF30             @ 022415E4 512efbeb
    cmp      r0, #0                   @ 022415E8 000050e3
    bge      loc_0224163C             @ 022415EC 120000aa
    add      r1, r7, #0x70            @ 022415F0 701087e2
    mov      r0, #0x3f                @ 022415F4 3f00a0e3
    stm      sp, {r0, r1}             @ 022415F8 03008de8
    mov      r0, r5                   @ 022415FC 0500a0e1
    mov      r1, #0x20                @ 02241600 2010a0e3
    mov      r2, #2                   @ 02241604 0220a0e3
    mov      r3, #9                   @ 02241608 0930a0e3
loc_0224160C:
    bl       sub_020CA7AC             @ 0224160C 6624faeb
    mov      r0, #0                   @ 02241610 0000a0e3
    stm      sp, {r0, r5}             @ 02241614 21008de8
    ldr      r0, [r4]                 @ 02241618 000094e5
    add      r1, sb, #0x13            @ 0224161C 131089e2
    add      r0, r0, #0x1c8           @ 02241620 720f80e2
    add      r0, r0, #0xc00           @ 02241624 030b80e2
    add      r0, r0, r1, lsl #2       @ 02241628 010180e0
    mov      r1, #0x37                @ 0224162C 3710a0e3
    mov      r2, #0                   @ 02241630 0020a0e3
    mov      r3, #0xb                 @ 02241634 0b30a0e3
    b        loc_022416D4             @ 02241638 250000ea
loc_0224163C:
    ldr      r0, [r4]                 @ 0224163C 000094e5
    add      r0, r0, sb, lsl #1       @ 02241640 890080e0
    add      r0, r0, #0xe00           @ 02241644 0e0c80e2
    ldrsh    r0, [r0, #0xf6]          @ 02241648 f60fd0e1
    bl       sub_0210CF30             @ 0224164C 372efbeb
    mov      r3, r0                   @ 02241650 0030a0e1
    add      r2, r7, #0x70            @ 02241654 702087e2
    mov      r1, #0x3f                @ 02241658 3f10a0e3
    stm      sp, {r1, r2}             @ 0224165C 06008de8
    mov      r0, r5                   @ 02241660 0500a0e1
    mov      r1, #0x20                @ 02241664 2010a0e3
    mov      r2, #2                   @ 02241668 0220a0e3
    b        loc_0224160C             @ 0224166C e6ffffea
loc_02241670:
    add      r1, r7, #0x70            @ 02241670 701087e2
    mov      r0, #0x3f                @ 02241674 3f00a0e3
    stm      sp, {r0, r1}             @ 02241678 03008de8
    mov      r0, r5                   @ 0224167C 0500a0e1
    mov      r1, #0x20                @ 02241680 2010a0e3
    mov      r2, #2                   @ 02241684 0220a0e3
    mov      r3, #0x24                @ 02241688 2430a0e3
    b        loc_0224160C             @ 0224168C deffffea

@ ======================================================================
@ sub_02241690  [arm]  addr=0x02241690 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241690:
    .arm
    mov      r0, #0x40                @ 02241690 4000a0e3
    stm      sp, {r0, r8}             @ 02241694 01018de8
    mov      r0, r5                   @ 02241698 0500a0e1
    mov      r1, #0x20                @ 0224169C 2010a0e3
    mov      r2, #2                   @ 022416A0 0220a0e3
    mov      r3, #6                   @ 022416A4 0630a0e3
loc_022416A8:
    bl       sub_020CA7AC             @ 022416A8 3f24faeb
    mov      r0, #0                   @ 022416AC 0000a0e3
    stm      sp, {r0, r5}             @ 022416B0 21008de8
    ldr      r0, [r4]                 @ 022416B4 000094e5
    add      r1, sb, #0x13            @ 022416B8 131089e2
    add      r0, r0, #0x1c8           @ 022416BC 720f80e2
    add      r0, r0, #0xc00           @ 022416C0 030b80e2
    add      r0, r0, r1, lsl #2       @ 022416C4 010180e0
    ldr      r1, [pc, #0x4c8]         @ 022416C8 c8149fe5
    mov      r2, #0                   @ 022416CC 0020a0e3
    mov      r3, #0xa                 @ 022416D0 0a30a0e3
loc_022416D4:
    bl       sub_020CA7D4             @ 022416D4 3e24faeb
    ldr      r0, [r4]                 @ 022416D8 000094e5
    mov      r1, #1                   @ 022416DC 0110a0e3
    add      r0, r0, sb, lsl #1       @ 022416E0 890080e0
    add      r0, r0, #0xe00           @ 022416E4 0e0c80e2
    ldrsh    r0, [r0, #0xf6]          @ 022416E8 f60fd0e1
    bl       inventory_add_item       @ 022416EC 4daff9eb

@ ======================================================================
@ sub_022416F0  [arm]  addr=0x022416F0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02241440
@   - Called from 1 known site(s)
@ ======================================================================
sub_022416F0:
    .arm
    add      r0, sb, #1               @ 022416F0 010089e2
    lsl      r0, r0, #0x10            @ 022416F4 0008a0e1
    asr      sb, r0, #0x10            @ 022416F8 4098a0e1
    cmp      sb, #5                   @ 022416FC 050059e3
    blt      sub_02241440             @ 02241700 4effffba
    mov      r5, #0                   @ 02241704 0050a0e3
    ldr      r4, [pc, #0x47c]         @ 02241708 7c449fe5
    ldr      r7, [pc, #0x494]         @ 0224170C 94749fe5
    mov      r6, #1                   @ 02241710 0160a0e3
    mov      r8, r5                   @ 02241714 0580a0e1

@ ======================================================================
@ sub_02241718  [arm]  addr=0x02241718 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02241738
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241718:
    .arm
    ldrsh    r0, [r7, #0x28]          @ 02241718 f802d7e1
    cmp      r0, #0                   @ 0224171C 000050e3
    blt      sub_02241738             @ 02241720 040000ba
    ldrsb    r1, [r7, #0x6e]          @ 02241724 de16d7e1
    cmp      r1, #0x10                @ 02241728 100051e3
    bge      sub_02241738             @ 0224172C 010000aa
    mov      r1, r6                   @ 02241730 0610a0e1
    bl       #0x20ae6e0               @ 02241734 e9b3f9eb

@ ======================================================================
@ sub_02241738  [arm]  addr=0x02241738 size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02241718, sub_02240928
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241738:
    .arm
    add      r0, r8, #1               @ 02241738 010088e2
    lsl      r0, r0, #0x10            @ 0224173C 0008a0e1
    asr      r8, r0, #0x10            @ 02241740 4088a0e1
    cmp      r8, #5                   @ 02241744 050058e3
    add      r7, r7, #0x114           @ 02241748 457f87e2
    blt      sub_02241718             @ 0224174C f1ffffba
    .thumb
    ldc2l    p11, c14, [r4], #-0x3fc  @ 02241750 74fcffeb
    movs     r0, r0                   @ 02241754 0000
    b        loc_02241282             @ 02241756 94e5
    .word    0xE2800C0E          @ 02241758
    .word    0xE1C05EBE          @ 0224175C
    .word    0xE5940000          @ 02241760
    .word    0xE2800C0D          @ 02241764
    .word    0xE1D01CF4          @ 02241768
    .word    0xE2811001          @ 0224176C
    .word    0xE1C01CB4          @ 02241770
    .word    0xEA000100          @ 02241774
    .arm
loc_02241778:
    cmp      r0, #2                   @ 02241778 020050e3
    bne      loc_02241830             @ 0224177C 2b00001a
    bl       sub_02240928             @ 02241780 68fcffeb
    cmp      r0, #0                   @ 02241784 000050e3
    bne      loc_02241B7C             @ 02241788 fb00001a
    ldr      r0, [pc, #0x418]         @ 0224178C 18049fe5 | ptr 0x0225EFAC
    mov      r1, #1                   @ 02241790 0110a0e3
    bl       sub_020CA4BC             @ 02241794 4823faeb
    cmp      r0, #0                   @ 02241798 000050e3
    addeq    r0, r5, #1               @ 0224179C 01008502
    lsleq    r0, r0, #0x10            @ 022417A0 0008a001
    asreq    r5, r0, #0x10            @ 022417A4 4058a001
    beq      loc_022417C0             @ 022417A8 0400000a
    bl       thunk_0207A3C0           @ 022417AC 03e3f8eb
    tst      r0, #1                   @ 022417B0 010010e3
    addne    r0, r5, #1               @ 022417B4 01008512
    lslne    r0, r0, #0x10            @ 022417B8 0008a011
    asrne    r5, r0, #0x10            @ 022417BC 4058a011
loc_022417C0:
    cmp      r5, #0                   @ 022417C0 000055e3
    beq      loc_02241B7C             @ 022417C4 ec00000a
    mov      r0, #1                   @ 022417C8 0100a0e3
    bl       sub_0208C1D4             @ 022417CC 802af9eb
    ldr      r2, [r8]                 @ 022417D0 002098e5
    add      r0, r2, #0xe00           @ 022417D4 0e0c82e2
    ldrsh    r1, [r0, #0xee]          @ 022417D8 fe1ed0e1
    cmp      r1, #6                   @ 022417DC 060051e3
    bge      loc_0224182C             @ 022417E0 110000aa

@ ======================================================================
@ sub_022417E4  [arm]  addr=0x022417E4 size=0x33C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_022417E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_022417E4:
    .arm
    ldr      r0, [r8]                 @ 022417E4 000098e5
    smlabb   r0, r1, r7, r0           @ 022417E8 810700e1
    add      r0, r0, #0xc00           @ 022417EC 030b80e2
    ldrsh    r1, [r0, #0x20]          @ 022417F0 f012d0e1
    ldrsh    r0, [r0, #0x22]          @ 022417F4 f202d0e1
    cmp      r1, r0                   @ 022417F8 000051e1
    addne    r0, r2, #0xd00           @ 022417FC 0d0c8212
    strhne   sb, [r0, #0xc4]          @ 02241800 b49cc011
    bne      loc_0224182C             @ 02241804 0800001a
    add      r0, r2, #0xe00           @ 02241808 0e0c82e2
    ldrsh    r1, [r0, #0xee]          @ 0224180C fe1ed0e1
    add      r1, r1, #1               @ 02241810 011081e2
    strh     r1, [r0, #0xee]          @ 02241814 be1ec0e1
    ldr      r2, [r8]                 @ 02241818 002098e5
    add      r0, r2, #0xe00           @ 0224181C 0e0c82e2
    ldrsh    r1, [r0, #0xee]          @ 02241820 fe1ed0e1
    cmp      r1, #6                   @ 02241824 060051e3
    blt      sub_022417E4             @ 02241828 edffffba
loc_0224182C:
    b        loc_02241B68             @ 0224182C cd0000ea
loc_02241830:
    cmp      r0, #3                   @ 02241830 030050e3
    bne      loc_02241AA8             @ 02241834 9b00001a
    mov      r4, #6                   @ 02241838 0640a0e3
    mov      sb, #5                   @ 0224183C 0590a0e3
    mov      r3, #4                   @ 02241840 0430a0e3
    add      r1, sp, #0x48            @ 02241844 48108de2
    add      r0, r4, #0x1fc           @ 02241848 7f0f84e2
    str      r5, [sp, #0x48]          @ 0224184C 48508de5
    str      r5, [sp, #0x4c]          @ 02241850 4c508de5
    strh     sb, [sp, #0x50]          @ 02241854 b095cde1
    strh     r4, [sp, #0x52]          @ 02241858 b245cde1
    strh     r5, [sp, #0x54]          @ 0224185C b455cde1
    strh     r3, [sp, #0x56]          @ 02241860 b635cde1
    strh     r2, [sp, #0x58]          @ 02241864 b825cde1
    bl       sub_020B1A60             @ 02241868 7cc0f9eb
    ldr      r1, [r8]                 @ 0224186C 001098e5
    add      r4, sp, #0x14            @ 02241870 14408de2
    add      r0, r1, #0xe00           @ 02241874 0e0c81e2
    ldrsh    r2, [r0, #0xee]          @ 02241878 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 0224187C 821702e1
    add      r2, r2, #0x3fc           @ 02241880 ff2f82e2
    add      r2, r2, #0x800           @ 02241884 022b82e2
    ldm      r2, {r2, r3}             @ 02241888 0c0092e8
    stm      r4, {r2, r3}             @ 0224188C 0c0084e8
    ldrsh    r2, [r0, #0xee]          @ 02241890 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 02241894 821702e1
    add      r2, r2, #0xc00           @ 02241898 032b82e2
    ldrsh    r2, [r2, #6]             @ 0224189C f620d2e1
    str      r2, [sp, #0x1c]          @ 022418A0 1c208de5
    ldrsh    r2, [r0, #0xee]          @ 022418A4 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 022418A8 821702e1
    add      r2, r2, #0xc00           @ 022418AC 032b82e2
    ldrsh    r2, [r2, #4]             @ 022418B0 f420d2e1
    str      r2, [sp, #0x20]          @ 022418B4 20208de5
    ldrsh    r2, [r0, #0xee]          @ 022418B8 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 022418BC 821702e1
    add      r2, r2, #0xc00           @ 022418C0 032b82e2
    ldrsb    r2, [r2, #8]             @ 022418C4 d820d2e1
    strb     r2, [sp, #0x24]          @ 022418C8 2420cde5
    ldrsh    r2, [r0, #0xee]          @ 022418CC fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 022418D0 821702e1
    add      r2, r2, #0xc00           @ 022418D4 032b82e2
    ldrsb    r2, [r2, #9]             @ 022418D8 d920d2e1
    strb     r2, [sp, #0x25]          @ 022418DC 2520cde5
    ldrsh    r2, [r0, #0xee]          @ 022418E0 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 022418E4 821702e1
    add      r2, r2, #0xc00           @ 022418E8 032b82e2
    ldrsh    r2, [r2, #0x20]          @ 022418EC f022d2e1
    strb     r2, [sp, #0x27]          @ 022418F0 2720cde5
    ldrsh    r2, [r0, #0xee]          @ 022418F4 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 022418F8 821702e1
    add      r2, r2, #0xc00           @ 022418FC 032b82e2
    ldrsh    r2, [r2, #0x22]          @ 02241900 f222d2e1
    strb     r2, [sp, #0x26]          @ 02241904 2620cde5
    ldrsh    r2, [r0, #0xee]          @ 02241908 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 0224190C 821702e1
    ldr      r2, [r2, #0xc18]         @ 02241910 182c92e5
    str      r2, [sp, #0x28]          @ 02241914 28208de5
    ldrsh    r2, [r0, #0xee]          @ 02241918 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 0224191C 821702e1
    add      r2, r2, #0xc00           @ 02241920 032b82e2
    ldrsh    r2, [r2, #0x26]          @ 02241924 f622d2e1
    strh     r2, [sp, #0x2c]          @ 02241928 bc22cde1
    ldrsh    r2, [r0, #0xee]          @ 0224192C fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 02241930 821702e1
    add      r2, r2, #0xc00           @ 02241934 032b82e2
    ldrsh    r2, [r2, #0x2a]          @ 02241938 fa22d2e1
    strh     r2, [sp, #0x2e]          @ 0224193C be22cde1
    ldrsh    r2, [r0, #0xee]          @ 02241940 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 02241944 821702e1
    add      r2, r2, #0xc00           @ 02241948 032b82e2
    ldrsh    r2, [r2, #0x2e]          @ 0224194C fe22d2e1
    strh     r2, [sp, #0x30]          @ 02241950 b023cde1
    ldrsh    r2, [r0, #0xee]          @ 02241954 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 02241958 821702e1
    add      r2, r2, #0xc00           @ 0224195C 032b82e2
    ldrsh    r2, [r2, #0x32]          @ 02241960 f223d2e1
    strh     r2, [sp, #0x32]          @ 02241964 b223cde1
    ldrsh    r2, [r0, #0xee]          @ 02241968 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 0224196C 821702e1
    add      r2, r2, #0xc00           @ 02241970 032b82e2
    ldrsh    r2, [r2, #0x36]          @ 02241974 f623d2e1
    strh     r2, [sp, #0x34]          @ 02241978 b423cde1
    ldrsh    r2, [r0, #0xee]          @ 0224197C fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 02241980 821702e1
    ldr      r2, [r2, #0xc1c]         @ 02241984 1c2c92e5
    str      r2, [sp, #0x38]          @ 02241988 38208de5
    ldrsh    r2, [r0, #0xee]          @ 0224198C fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 02241990 821702e1
    add      r2, r2, #0xc00           @ 02241994 032b82e2
    ldrsh    r2, [r2, #0x28]          @ 02241998 f822d2e1
    strh     r2, [sp, #0x3c]          @ 0224199C bc23cde1
    ldrsh    r2, [r0, #0xee]          @ 022419A0 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 022419A4 821702e1
    add      r2, r2, #0xc00           @ 022419A8 032b82e2
    ldrsh    r2, [r2, #0x2c]          @ 022419AC fc22d2e1
    strh     r2, [sp, #0x3e]          @ 022419B0 be23cde1
    ldrsh    r2, [r0, #0xee]          @ 022419B4 fe2ed0e1
    smlabb   r2, r2, r7, r1           @ 022419B8 821702e1
    add      r2, r2, #0xc00           @ 022419BC 032b82e2
    ldrsh    r2, [r2, #0x30]          @ 022419C0 f023d2e1
    .thumb
loc_022419C4:
    movs     r4, #0xb0                @ 022419C4 b024
    b        loc_02241D64             @ 022419C6 cde1
    .hword   0x2EFE              @ 022419C8
loc_022419CA:
    b        loc_02241D6E             @ 022419CA d0e1
    .word    0xE1021782          @ 022419CC
    .word    0xE2822B03          @ 022419D0
    .word    0xE1D223F4          @ 022419D4
    .word    0xE1CD24B2          @ 022419D8
    .word    0xE1D02EFE          @ 022419DC
    .word    0xE1021782          @ 022419E0
    .word    0xE2822B03          @ 022419E4
    .word    0xE1D223F8          @ 022419E8
    .word    0xE1CD24B4          @ 022419EC
    .word    0xE1CD54B6          @ 022419F0
    .word    0xE1D00EFE          @ 022419F4
    .word    0xE1011780          @ 022419F8
    .word    0xE5910BFC          @ 022419FC
    .word    0xE5911C00          @ 02241A00
    .word    0xEBF9B0FD          @ 02241A04
    .word    0xEBF9B115          @ 02241A08
    .word    0xE5D00021          @ 02241A0C
    .word    0xE5982000          @ 02241A10
    .word    0xE59F5194          @ 02241A14
    .word    0xE3500000          @ 02241A18
    .word    0x11CD64B6          @ 02241A1C
    .word    0xE2820C0E          @ 02241A20
    .word    0xE1D00EFE          @ 02241A24
    .word    0xE3A01000          @ 02241A28
    .word    0xE1002780          @ 02241A2C
    .word    0xE5906BFC          @ 02241A30
    .word    0xE5907C00          @ 02241A34
    .word    0xE3A02F45          @ 02241A38
    .word    0xE0000291          @ 02241A3C
    .word    0xE0853000          @ 02241A40
    .word    0xE5933004          @ 02241A44
    .word    0xE7954000          @ 02241A48
    .word    0xE1530007          @ 02241A4C
    .word    0x01540006          @ 02241A50
    .word    0x1A00000A          @ 02241A54
    .word    0xE59D4038          @ 02241A58
    .word    0xE59F3150          @ 02241A5C
    .word    0xE1DD23FC          @ 02241A60
    .word    0xE7834000          @ 02241A64
    .word    0xE59F1148          @ 02241A68
    .word    0xE59F3148          @ 02241A6C
    .word    0xE7814000          @ 02241A70
    .word    0xE59F1144          @ 02241A74
    .word    0xE18320B0          @ 02241A78
    .word    0xE18120B0          @ 02241A7C
    .word    0xEA000004          @ 02241A80
    .word    0xE2810001          @ 02241A84
    .word    0xE1A00800          @ 02241A88
    .word    0xE1A01840          @ 02241A8C
    .word    0xE3510006          @ 02241A90
    .word    0xBAFFFFE8          @ 02241A94
    .word    0xE28D0014          @ 02241A98
    .word    0xEBF9C014          @ 02241A9C
    .word    0xE5980000          @ 02241AA0
    .word    0xEAFFFF2E          @ 02241AA4
    .arm
loc_02241AA8:
    cmp      r0, #4                   @ 02241AA8 040050e3
    bne      loc_02241B7C             @ 02241AAC 3200001a
    ldr      r0, [pc, #0xf4]          @ 02241AB0 f4009fe5 | ptr 0x0225EFAC
    mov      r1, #1                   @ 02241AB4 0110a0e3
    bl       sub_020CA4BC             @ 02241AB8 7f22faeb
    cmp      r0, #0                   @ 02241ABC 000050e3
    addeq    r0, r5, #1               @ 02241AC0 01008502
    lsleq    r0, r0, #0x10            @ 02241AC4 0008a001
    asreq    r5, r0, #0x10            @ 02241AC8 4058a001
    beq      loc_02241AE4             @ 02241ACC 0400000a
    bl       thunk_0207A3C0           @ 02241AD0 3ae2f8eb
    tst      r0, #1                   @ 02241AD4 010010e3
    addne    r0, r5, #1               @ 02241AD8 01008512
    lslne    r0, r0, #0x10            @ 02241ADC 0008a011
    asrne    r5, r0, #0x10            @ 02241AE0 4058a011
loc_02241AE4:
    cmp      r5, #0                   @ 02241AE4 000055e3
    beq      loc_02241B7C             @ 02241AE8 2300000a
    mov      r0, #1                   @ 02241AEC 0100a0e3
    bl       sub_0208C1D4             @ 02241AF0 b729f9eb
    bl       sub_020B1C14             @ 02241AF4 46c0f9eb
    ldr      r0, [r8]                 @ 02241AF8 000098e5
    add      r0, r0, #0xe00           @ 02241AFC 0e0c80e2
    ldrsh    r1, [r0, #0xee]          @ 02241B00 fe1ed0e1
    add      r1, r1, #1               @ 02241B04 011081e2
    strh     r1, [r0, #0xee]          @ 02241B08 be1ec0e1
    ldr      r2, [r8]                 @ 02241B0C 002098e5
    add      r0, r2, #0xe00           @ 02241B10 0e0c82e2
    ldrsh    r1, [r0, #0xee]          @ 02241B14 fe1ed0e1
    cmp      r1, #6                   @ 02241B18 060051e3
    bge      loc_02241B68             @ 02241B1C 110000aa

@ ======================================================================
@ sub_02241B20  [arm]  addr=0x02241B20 size=0xA4  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02241B20, sub_02240D10
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241B20:
    .arm
    ldr      r0, [r8]                 @ 02241B20 000098e5
    smlabb   r0, r1, r7, r0           @ 02241B24 810700e1
    add      r0, r0, #0xc00           @ 02241B28 030b80e2
    ldrsh    r1, [r0, #0x20]          @ 02241B2C f012d0e1
    ldrsh    r0, [r0, #0x22]          @ 02241B30 f202d0e1
    cmp      r1, r0                   @ 02241B34 000051e1
    addne    r0, r2, #0xd00           @ 02241B38 0d0c8212
    strhne   sb, [r0, #0xc4]          @ 02241B3C b49cc011
    bne      loc_02241B68             @ 02241B40 0800001a
    add      r0, r2, #0xe00           @ 02241B44 0e0c82e2
    ldrsh    r1, [r0, #0xee]          @ 02241B48 fe1ed0e1
    add      r1, r1, #1               @ 02241B4C 011081e2
    strh     r1, [r0, #0xee]          @ 02241B50 be1ec0e1
    ldr      r2, [r8]                 @ 02241B54 002098e5
    add      r0, r2, #0xe00           @ 02241B58 0e0c82e2
    ldrsh    r1, [r0, #0xee]          @ 02241B5C fe1ed0e1
    cmp      r1, #6                   @ 02241B60 060051e3
    blt      sub_02241B20             @ 02241B64 edffffba
loc_02241B68:
    ldr      r0, [r8]                 @ 02241B68 000098e5
    add      r0, r0, #0xd00           @ 02241B6C 0d0c80e2
    ldrsh    r1, [r0, #0xc4]          @ 02241B70 f41cd0e1
    cmp      r1, #3                   @ 02241B74 030051e3
    strhne   r4, [r0, #0xc4]          @ 02241B78 b44cc011
loc_02241B7C:
    bl       sub_02240D10             @ 02241B7C 63fcffeb
    add      sp, sp, #0x1d8           @ 02241B80 76df8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02241B84 f88fbde8
    .word    0x0225EFBC          @ 02241B88
    .word    0x0225F900          @ 02241B8C
    .word    0x55555556          @ 02241B90
    .word    0x000006B2          @ 02241B94
    .word    0x00000B4B          @ 02241B98
    .word    0x00000317          @ 02241B9C
    .word    0x0000011D          @ 02241BA0
    .word    0x0225F3B0          @ 02241BA4
    .word    0x022601F4          @ 02241BA8
    .word    0x0225EFAC          @ 02241BAC
    .word    0x0225FB7C          @ 02241BB0
    .word    0x0225FBB4          @ 02241BB4
    .word    0x0225FBB0          @ 02241BB8
    .word    0x0225FBBA          @ 02241BBC
    .word    0x0225FBB8          @ 02241BC0

@ ======================================================================
@ sub_02241BC4  [arm]  addr=0x02241BC4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241BC4:
    .arm
    push     {r3, lr}                 @ 02241BC4 08402de9
    ldr      r0, [pc, #8]             @ 02241BC8 08009fe5 | func pointer
    add      r1, sp, #0               @ 02241BCC 00108de2
    bl       cache_mpu_02079258       @ 02241BD0 a0ddf8eb
    pop      {r3, pc}                 @ 02241BD4 0880bde8
    .word    0x02241C90          @ 02241BD8 | func pointer -> sub_02241C90

@ ======================================================================
@ sub_02241BDC  [arm]  addr=0x02241BDC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241BDC:
    .arm
    push     {r3, lr}                 @ 02241BDC 08402de9
    ldr      r0, [pc, #8]             @ 02241BE0 08009fe5 | func pointer
    add      r1, sp, #0               @ 02241BE4 00108de2
    bl       cache_mpu_02079258       @ 02241BE8 9addf8eb
    pop      {r3, pc}                 @ 02241BEC 0880bde8
    .word    0x02241BF4          @ 02241BF0 | func pointer -> sub_02241BF4

@ ======================================================================
@ sub_02241BF4  [arm]  addr=0x02241BF4 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02241BF4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02241BF4 f8402de9
    sub      sp, sp, #8               @ 02241BF8 08d04de2
    ldr      r0, [pc, #0x84]          @ 02241BFC 84009fe5 | ptr 0x0225EF9C
    add      r5, sp, #0               @ 02241C00 00508de2
    ldrh     r3, [r0]                 @ 02241C04 b030d0e1
    ldrh     r2, [r0, #2]             @ 02241C08 b220d0e1
    ldrh     r1, [r0, #4]             @ 02241C0C b410d0e1
    ldrh     r0, [r0, #6]             @ 02241C10 b600d0e1
    strh     r3, [sp]                 @ 02241C14 b030cde1
    strh     r2, [sp, #2]             @ 02241C18 b220cde1
    strh     r1, [sp, #4]             @ 02241C1C b410cde1
    strh     r0, [sp, #6]             @ 02241C20 b600cde1
    bl       display_02002268         @ 02241C24 8f01f7eb
    ldr      r4, [pc, #0x5c]          @ 02241C28 5c409fe5
    mov      r6, r0                   @ 02241C2C 0060a0e1
    mov      r7, #0                   @ 02241C30 0070a0e3

@ ======================================================================
@ sub_02241C34  [arm]  addr=0x02241C34 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02241C34
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241C34:
    .arm
    mov      r0, r4                   @ 02241C34 0400a0e1
    bl       sub_020791F4             @ 02241C38 6dddf8eb
    tst      r0, #1                   @ 02241C3C 010010e3
    beq      loc_02241C6C             @ 02241C40 0900000a
    mov      r0, r4                   @ 02241C44 0400a0e1
    bl       sub_020791F4             @ 02241C48 69ddf8eb
    add      r2, r6, r7, lsl #1       @ 02241C4C 872086e0
    lsl      r1, r0, #0x1e            @ 02241C50 001fa0e1
    add      r0, r2, #0x7f00          @ 02241C54 7f0c82e2
    lsr      r1, r1, #0x1d            @ 02241C58 a11ea0e1
    ldrh     r2, [r0, #0xe0]          @ 02241C5C b02ed0e1
    ldrh     r1, [r5, r1]             @ 02241C60 b11095e1
    orr      r1, r2, r1               @ 02241C64 011082e1
    strh     r1, [r0, #0xe0]          @ 02241C68 b01ec0e1
loc_02241C6C:
    add      r0, r7, #1               @ 02241C6C 010087e2
    lsl      r0, r0, #0x10            @ 02241C70 0008a0e1
    asr      r7, r0, #0x10            @ 02241C74 4078a0e1
    cmp      r7, #0x10                @ 02241C78 100057e3
    blt      sub_02241C34             @ 02241C7C ecffffba
    add      sp, sp, #8               @ 02241C80 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02241C84 f880bde8
    .word    0x0225EF9C          @ 02241C88
    .word    0x0000FFFF          @ 02241C8C

@ ======================================================================
@ sub_02241C90  [arm]  addr=0x02241C90 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02241C90:
    .arm
    push     {r4, lr}                 @ 02241C90 10402de9
    bl       display_02002268         @ 02241C94 7301f7eb
    mov      r2, #0                   @ 02241C98 0020a0e3
    mov      r4, r2                   @ 02241C9C 0240a0e1

@ ======================================================================
@ sub_02241CA0  [arm]  addr=0x02241CA0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02241CA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241CA0:
    .arm
    add      r1, r2, #1               @ 02241CA0 011082e2
    add      r3, r0, r2, lsl #1       @ 02241CA4 823080e0
    lsl      r2, r1, #0x10            @ 02241CA8 0128a0e1
    add      r1, r3, #0x7f00          @ 02241CAC 7f1c83e2
    asr      r2, r2, #0x10            @ 02241CB0 4228a0e1
    strh     r4, [r1, #0xe0]          @ 02241CB4 b04ec1e1
    cmp      r2, #0x10                @ 02241CB8 100052e3
    blt      sub_02241CA0             @ 02241CBC f7ffffba
    bl       display_02001FD0         @ 02241CC0 c200f7eb
    ldr      r3, [pc, #0x1c]          @ 02241CC4 1c309fe5

@ ======================================================================
@ sub_02241CC8  [arm]  addr=0x02241CC8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02241CC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241CC8:
    .arm
    add      r1, r4, #1               @ 02241CC8 011084e2
    lsl      r1, r1, #0x10            @ 02241CCC 0118a0e1
    lsl      r2, r4, #1               @ 02241CD0 8420a0e1
    asr      r4, r1, #0x10            @ 02241CD4 4148a0e1
    strh     r3, [r0, r2]             @ 02241CD8 b23080e1
    cmp      r4, #0x400               @ 02241CDC 010b54e3
    blt      sub_02241CC8             @ 02241CE0 f8ffffba
    pop      {r4, pc}                 @ 02241CE4 1080bde8
    .word    0x000003FF          @ 02241CE8

@ ======================================================================
@ sub_02241CEC  [arm]  addr=0x02241CEC size=0x38  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_02241CEC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02241CEC f84f2de9
    sub      sp, sp, #0x38            @ 02241CF0 38d04de2
    ldr      r4, [pc, #0x374]         @ 02241CF4 74439fe5
    cmp      r0, #0                   @ 02241CF8 000050e3
    mov      r7, #0                   @ 02241CFC 0070a0e3
    addlt    sp, sp, #0x38            @ 02241D00 38d08db2
    poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02241D04 f88fbdb8
    ldr      r2, [pc, #0x364]         @ 02241D08 64239fe5
    mov      r1, #0x114               @ 02241D0C 451fa0e3
    mla      sb, r0, r1, r2           @ 02241D10 902129e0
    ldr      r5, [r4]                 @ 02241D14 005094e5
    mov      r8, r7                   @ 02241D18 0780a0e1
    mov      r1, #0x34                @ 02241D1C 3410a0e3
    mvn      r2, #0                   @ 02241D20 0020e0e3

@ ======================================================================
@ sub_02241D24  [arm]  addr=0x02241D24 size=0x164  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02242D60
@   - Called from 1 known site(s)
@ ======================================================================
sub_02241D24:
    .arm
    mul      sl, r8, r1               @ 02241D24 98010ae0
    add      r3, r5, sl               @ 02241D28 0a3085e0
    ldr      r0, [r3, #0x580]         @ 02241D2C 800593e5
    cmp      r0, r2                   @ 02241D30 020050e1
    bne      loc_02242054             @ 02241D34 c600001a
    mov      r0, #0x64                @ 02241D38 6400a0e3
    str      r0, [r3, #0x58c]         @ 02241D3C 8c0583e5
    ldr      r0, [r4]                 @ 02241D40 000094e5
    mov      r5, #1                   @ 02241D44 0150a0e3
    add      r0, r0, sl               @ 02241D48 0a0080e0
    str      r7, [r0, #0x590]         @ 02241D4C 907580e5
    bl       sub_02242D60             @ 02241D50 020400eb
    cmp      r0, #0                   @ 02241D54 000050e3
    ldrle    r1, [r4]                 @ 02241D58 001094d5
    suble    r2, r0, #0x28            @ 02241D5C 282040d2
    addle    r0, r1, sl               @ 02241D60 0a0081d0
    .thumb
loc_02241D64:
    movs     r5, #0x94                @ 02241D64 9425
    bpl      loc_02241C6A             @ 02241D66 80d5
    movs     r0, r0                   @ 02241D68 0000
    stm      r5!, {r2, r4, r7}        @ 02241D6A 94c5
    str      r4, [r2]                 @ 02241D6C 1460
loc_02241D6E:
    b        loc_0224228C             @ 02241D6E 8de2
    .word    0xC080000A          @ 02241D70
    .word    0xC5807594          @ 02241D74
    .word    0xE5940000          @ 02241D78
    .word    0xE1D917D6          @ 02241D7C
    .word    0xE080000A          @ 02241D80
    .word    0xE2800C05          @ 02241D84
    .word    0xE1C019B8          @ 02241D88
    .word    0xE5940000          @ 02241D8C
    .word    0xE1D917D6          @ 02241D90
    .word    0xE2800C06          @ 02241D94
    .word    0xE1A02005          @ 02241D98
    .word    0xE1C01FBC          @ 02241D9C
    .word    0xE5940000          @ 02241DA0
    .word    0xE1A03007          @ 02241DA4
    .word    0xE080100A          @ 02241DA8
    .word    0xE5910590          @ 02241DAC
    .word    0xE58D0000          @ 02241DB0
    .word    0xE5911594          @ 02241DB4
    .word    0xE1A00006          @ 02241DB8
    .word    0xE58D1004          @ 02241DBC
    .word    0xE3A01021          @ 02241DC0
    .word    0xEBFA2278          @ 02241DC4
    .word    0xE1D907D6          @ 02241DC8
    .word    0xE58D7000          @ 02241DCC
    .word    0xE58D6004          @ 02241DD0
    .word    0xE3500006          @ 02241DD4
    .word    0xE5940000          @ 02241DD8
    .word    0xAA000001          @ 02241DDC
    .word    0xE59F1290          @ 02241DE0
    .word    0xEA000000          @ 02241DE4
    .word    0xE59F128C          @ 02241DE8
    .word    0xE2800D16          @ 02241DEC
    .word    0xE1A02005          @ 02241DF0
    .word    0xE1A03005          @ 02241DF4
    .word    0xE080000A          @ 02241DF8
    .word    0xEBFA2274          @ 02241DFC
    .word    0xE59F4268          @ 02241E00
    .word    0xE1A00009          @ 02241E04
    .word    0xE5945000          @ 02241E08
    .word    0xEBFFF2AA          @ 02241E0C
    .word    0xE085200A          @ 02241E10
    .word    0xE5921590          @ 02241E14
    .word    0xE3A0B020          @ 02241E18
    .word    0xE58D1000          @ 02241E1C
    .word    0xE5921594          @ 02241E20
    .word    0xE3A06001          @ 02241E24
    .word    0xE58D1004          @ 02241E28
    .word    0xE28D7014          @ 02241E2C
    .word    0xE1A03000          @ 02241E30
    .word    0xE1A00007          @ 02241E34
    .word    0xE1A0100B          @ 02241E38
    .word    0xE1A02006          @ 02241E3C
    .word    0xEBFA2259          @ 02241E40
    .word    0xE3A05000          @ 02241E44
    .word    0xE88D00A0          @ 02241E48
    .word    0xE5940000          @ 02241E4C
    .word    0xE59F1228          @ 02241E50
    .word    0xE2800F61          @ 02241E54
    .word    0xE2800B01          @ 02241E58
    .word    0xE080000A          @ 02241E5C
    .word    0xE1A02006          @ 02241E60
    .word    0xE1A03005          @ 02241E64
    .word    0xEBFA2259          @ 02241E68
    .word    0xE5942000          @ 02241E6C
    .word    0xE1A0100B          @ 02241E70
    .word    0xE082B00A          @ 02241E74
    .word    0xE59B3590          @ 02241E78
    .word    0xE1A00007          @ 02241E7C
    .word    0xE2833010          @ 02241E80
    .word    0xE58D3000          @ 02241E84

@ ======================================================================
@ sub_02241E88  [thumb]  addr=0x02241E88 size=0x1FC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02241D24
@   - Called from 0 known site(s)
@ ======================================================================
sub_02241E88:
    .thumb
    push     {r2, r4, r7, lr}         @ 02241E88 94b5
    b        loc_022419C4             @ 02241E8A 9be5
    .word    0xE1A02006          @ 02241E8C
    .word    0xE24BB010          @ 02241E90
    .word    0xE1A03005          @ 02241E94
    .word    0xE58DB004          @ 02241E98
    .word    0xEBFA2242          @ 02241E9C
    .word    0xE1D912BA          @ 02241EA0
    .word    0xE2660801          @ 02241EA4
    .word    0xE1510000          @ 02241EA8
    .word    0x0A000008          @ 02241EAC
    .word    0xE88D00A0          @ 02241EB0
    .word    0xE5940000          @ 02241EB4
    .word    0xE2883007          @ 02241EB8
    .word    0xE2800F62          @ 02241EBC
    .word    0xE2800B01          @ 02241EC0
    .word    0xE1A02006          @ 02241EC4
    .word    0xE080000A          @ 02241EC8
    .word    0xE20330FF          @ 02241ECC
    .word    0xEBFA223F          @ 02241ED0
    .word    0xE1D907D6          @ 02241ED4
    .word    0xE59F7190          @ 02241ED8
    .word    0xE3A05001          @ 02241EDC
    .word    0xE3500006          @ 02241EE0
    .word    0xE5970000          @ 02241EE4
    .word    0xAA000028          @ 02241EE8
    .word    0xE080300A          @ 02241EEC
    .word    0xE5930594          @ 02241EF0
    .word    0xE3A04004          @ 02241EF4
    .word    0xE2400020          @ 02241EF8
    .word    0xE58D0000          @ 02241EFC
    .word    0xE3A0601F          @ 02241F00
    .word    0xE58D6004          @ 02241F04
    .word    0xE58D5008          @ 02241F08
    .word    0xE5991034          @ 02241F0C
    .word    0xE1A00005          @ 02241F10
    .word    0xE58D100C          @ 02241F14
    .word    0xE5991038          @ 02241F18
    .word    0xE1A02004          @ 02241F1C
    .word    0xE58D1010          @ 02241F20
    .word    0xE5933590          @ 02241F24
    .word    0xE3A01000          @ 02241F28
    .word    0xE2833040          @ 02241F2C
    .word    0xEBFFF46A          @ 02241F30
    .word    0xE5972000          @ 02241F34
    .word    0xE1A01005          @ 02241F38
    .word    0xE082200A          @ 02241F3C
    .word    0xE5820578          @ 02241F40
    .word    0xE5972000          @ 02241F44
    .word    0xE1A00005          @ 02241F48
    .word    0xE082800A          @ 02241F4C
    .word    0xE5983594          @ 02241F50
    .word    0xE1A02004          @ 02241F54
    .word    0xE2433018          @ 02241F58
    .word    0xE88D0048          @ 02241F5C
    .word    0xE58D5008          @ 02241F60
    .word    0xE1D933FC          @ 02241F64
    .word    0xE58D300C          @ 02241F68
    .word    0xE1D933FE          @ 02241F6C
    .word    0xE58D3010          @ 02241F70
    .word    0xE5983590          @ 02241F74
    .word    0xE2833040          @ 02241F78
    .word    0xEBFFF457          @ 02241F7C
    .word    0xE5971000          @ 02241F80
    .word    0xE081100A          @ 02241F84
    .word    0xE581057C          @ 02241F88
    .word    0xEA000013          @ 02241F8C
    .word    0xE080400A          @ 02241F90
    .word    0xE5942594          @ 02241F94
    .word    0xE3A0101F          @ 02241F98
    .word    0xE2422018          @ 02241F9C
    .word    0xE58D2000          @ 02241FA0
    .word    0xE58D1004          @ 02241FA4
    .word    0xE1A00005          @ 02241FA8
    .word    0xE58D0008          @ 02241FAC
    .word    0xE5992034          @ 02241FB0
    .word    0xE3A01000          @ 02241FB4
    .word    0xE58D200C          @ 02241FB8
    .word    0xE5993038          @ 02241FBC
    .word    0xE3A02004          @ 02241FC0
    .word    0xE58D3010          @ 02241FC4
    .word    0xE5943590          @ 02241FC8
    .word    0xE2833040          @ 02241FCC
    .word    0xEBFFF442          @ 02241FD0
    .word    0xE5971000          @ 02241FD4
    .word    0xE081100A          @ 02241FD8
    .word    0xE5810578          @ 02241FDC
    .word    0xE59F4088          @ 02241FE0
    .word    0xE3A0301F          @ 02241FE4
    .word    0xE5941000          @ 02241FE8
    .hword   0x0001              @ 02241FEC
loc_02241FEE:
    b        loc_02242732             @ 02241FEE a0e3
    .word    0xE081500A          @ 02241FF0
    .word    0xE5952590          @ 02241FF4
    .word    0xE1A01000          @ 02241FF8
    .word    0xE2822060          @ 02241FFC
    .word    0xE58D2000          @ 02242000
    .word    0xE5955594          @ 02242004
    .word    0xE3A02002          @ 02242008
    .word    0xE2455010          @ 0224200C
    .word    0xE58D5004          @ 02242010
    .word    0xE58D3008          @ 02242014
    .word    0xE58D000C          @ 02242018
    .word    0xE3A03004          @ 0224201C
    .word    0xEBFFF444          @ 02242020
    .word    0xE5941000          @ 02242024
    .word    0xE081100A          @ 02242028
    .word    0xE5810568          @ 0224202C
    .word    0xE1D907D6          @ 02242030
    .word    0xEBFFF418          @ 02242034
    .word    0xE5942000          @ 02242038
    .word    0xE1A01000          @ 0224203C
    .word    0xE082000A          @ 02242040
    .word    0xE5900568          @ 02242044
    .word    0xEBF92E40          @ 02242048
    .word    0xE28DD038          @ 0224204C
    .word    0xE8BD8FF8          @ 02242050
    .arm
loc_02242054:
    add      r0, r8, #1               @ 02242054 010088e2
    lsl      r0, r0, #0x10            @ 02242058 0008a0e1
    asr      r8, r0, #0x10            @ 0224205C 4088a0e1
    cmp      r8, #6                   @ 02242060 060058e3
    blt      sub_02241D24             @ 02242064 2effffba
    add      sp, sp, #0x38            @ 02242068 38d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0224206C f88fbde8
    .word    0x0225F900          @ 02242070
    .word    0x0225FB7C          @ 02242074
    .word    0x000006C5          @ 02242078
    .word    0x000006C6          @ 0224207C
    .word    0x000006C7          @ 02242080

@ ======================================================================
@ sub_02242084  [arm]  addr=0x02242084 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02242084:
    .arm
    push     {r4, r5, r6, lr}         @ 02242084 70402de9
    ldr      lr, [pc, #0x64]          @ 02242088 64e09fe5
    mov      r1, #0                   @ 0224208C 0010a0e3
    mov      r5, #0xc8                @ 02242090 c850a0e3
    mov      r3, #0x34                @ 02242094 3430a0e3
    mvn      ip, #0                   @ 02242098 00c0e0e3

@ ======================================================================
@ sub_0224209C  [arm]  addr=0x0224209C size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224209C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224209C:
    .arm
    ldr      r2, [lr]                 @ 0224209C 00209ee5
    smlabb   r6, r1, r3, r2           @ 022420A0 812306e1
    ldr      r2, [r6, #0x580]         @ 022420A4 802596e5
    cmp      r2, ip                   @ 022420A8 0c0052e1
    beq      loc_022420DC             @ 022420AC 0a00000a
    add      r2, r6, #0x500           @ 022420B0 052c86e2
    ldrsb    r4, [r0, #0x76]          @ 022420B4 d647d0e1
    ldrsh    r2, [r2, #0x98]          @ 022420B8 f829d2e1
    cmp      r4, r2                   @ 022420BC 020054e1
    bne      loc_022420DC             @ 022420C0 0500001a
    str      r5, [r6, #0x58c]         @ 022420C4 8c5586e5
    ldr      r2, [lr]                 @ 022420C8 00209ee5
    add      r2, r2, #0x600           @ 022420CC 062c82e2
    ldrsh    r4, [r2, #0xfa]          @ 022420D0 fa4fd2e1
    add      r4, r4, #1               @ 022420D4 014084e2
    strh     r4, [r2, #0xfa]          @ 022420D8 ba4fc2e1
loc_022420DC:
    add      r1, r1, #1               @ 022420DC 011081e2
    lsl      r1, r1, #0x10            @ 022420E0 0118a0e1
    asr      r1, r1, #0x10            @ 022420E4 4118a0e1
    cmp      r1, #6                   @ 022420E8 060051e3
    blt      sub_0224209C             @ 022420EC eaffffba
    pop      {r4, r5, r6, pc}         @ 022420F0 7080bde8
    .word    0x0225F900          @ 022420F4

@ ======================================================================
@ sub_022420F8  [arm]  addr=0x022420F8 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_022420F8:
    .arm
    push     {r4, lr}                 @ 022420F8 10402de9
    ldr      r3, [pc, #0x50]          @ 022420FC 50309fe5
    mov      r4, #0                   @ 02242100 0040a0e3
    mov      lr, #0xc8                @ 02242104 c8e0a0e3
    mov      r1, #0x34                @ 02242108 3410a0e3
    mvn      r2, #0                   @ 0224210C 0020e0e3

@ ======================================================================
@ sub_02242110  [arm]  addr=0x02242110 size=0x48  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02242110
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242110:
    .arm
    ldr      r0, [r3]                 @ 02242110 000093e5
    smlabb   ip, r4, r1, r0           @ 02242114 84010ce1
    ldr      r0, [ip, #0x580]         @ 02242118 80059ce5
    cmp      r0, r2                   @ 0224211C 020050e1
    beq      loc_0224213C             @ 02242120 0500000a
    str      lr, [ip, #0x58c]         @ 02242124 8ce58ce5
    ldr      r0, [r3]                 @ 02242128 000093e5
    add      r0, r0, #0x600           @ 0224212C 060c80e2
    ldrsh    ip, [r0, #0xfa]          @ 02242130 facfd0e1
    add      ip, ip, #1               @ 02242134 01c08ce2
    strh     ip, [r0, #0xfa]          @ 02242138 bacfc0e1
loc_0224213C:
    add      r0, r4, #1               @ 0224213C 010084e2
    lsl      r0, r0, #0x10            @ 02242140 0008a0e1
    asr      r4, r0, #0x10            @ 02242144 4048a0e1
    cmp      r4, #6                   @ 02242148 060054e3
    blt      sub_02242110             @ 0224214C efffffba
    pop      {r4, pc}                 @ 02242150 1080bde8
    .word    0x0225F900          @ 02242154

@ ======================================================================
@ sub_02242158  [arm]  addr=0x02242158 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 11 known site(s)
@ ======================================================================
sub_02242158:
    .arm
    ldr      r0, [pc, #0xc]           @ 02242158 0c009fe5
    ldr      r0, [r0]                 @ 0224215C 000090e5
    add      r0, r0, #0x600           @ 02242160 060c80e2
    ldrsh    r0, [r0, #0xfa]          @ 02242164 fa0fd0e1
    bx       lr                       @ 02242168 1eff2fe1
    .word    0x0225F900          @ 0224216C

@ ======================================================================
@ sub_02242170  [arm]  addr=0x02242170 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242170:
    .arm
    push     {r3, lr}                 @ 02242170 08402de9
    ldr      r1, [pc, #0x40]          @ 02242174 40109fe5
    mov      r0, #0                   @ 02242178 0000a0e3
    ldr      lr, [r1]                 @ 0224217C 00e091e5
    mov      ip, r0                   @ 02242180 00c0a0e1
    mov      r2, #0x34                @ 02242184 3420a0e3
    mvn      r3, #0                   @ 02242188 0030e0e3

@ ======================================================================
@ sub_0224218C  [arm]  addr=0x0224218C size=0x34  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224218C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224218C:
    .arm
    smlabb   r1, ip, r2, lr           @ 0224218C 8ce201e1
    ldr      r1, [r1, #0x580]         @ 02242190 801591e5
    cmp      r1, r3                   @ 02242194 030051e1
    add      r1, ip, #1               @ 02242198 01108ce2
    addne    r0, r0, #1               @ 0224219C 01008012
    lsl      r1, r1, #0x10            @ 022421A0 0118a0e1
    lslne    r0, r0, #0x10            @ 022421A4 0008a011
    asr      ip, r1, #0x10            @ 022421A8 41c8a0e1
    asrne    r0, r0, #0x10            @ 022421AC 4008a011
    cmp      ip, #6                   @ 022421B0 06005ce3
    blt      sub_0224218C             @ 022421B4 f4ffffba
    pop      {r3, pc}                 @ 022421B8 0880bde8
    .word    0x0225F900          @ 022421BC

@ ======================================================================
@ sub_022421C0  [arm]  addr=0x022421C0 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_022421C0:
    .arm
    push     {r3, r4, r5, lr}         @ 022421C0 38402de9
    ldr      r0, [pc, #0x78]          @ 022421C4 78009fe5
    mov      lr, #0                   @ 022421C8 00e0a0e3
    ldr      r5, [r0]                 @ 022421CC 005090e5
    mov      ip, lr                   @ 022421D0 0ec0a0e1
    mov      r4, #0x200               @ 022421D4 024ca0e3
    mov      r1, #0x34                @ 022421D8 3410a0e3
    mvn      r2, #0                   @ 022421DC 0020e0e3

@ ======================================================================
@ sub_022421E0  [arm]  addr=0x022421E0 size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_022421E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_022421E0:
    .arm
    smlabb   r3, ip, r1, r5           @ 022421E0 8c5103e1
    ldr      r0, [r3, #0x580]         @ 022421E4 800593e5
    cmp      r0, r2                   @ 022421E8 020050e1
    ldrne    r0, [r3, #0x594]         @ 022421EC 94059315
    cmpne    r0, r4                   @ 022421F0 04005011
    lsllt    r0, r0, #0x10            @ 022421F4 0008a0b1
    asrlt    r4, r0, #0x10            @ 022421F8 4048a0b1
    add      r0, ip, #1               @ 022421FC 01008ce2
    lsl      r0, r0, #0x10            @ 02242200 0008a0e1
    movlt    lr, ip                   @ 02242204 0ce0a0b1
    asr      ip, r0, #0x10            @ 02242208 40c8a0e1
    cmp      ip, #6                   @ 0224220C 06005ce3
    blt      sub_022421E0             @ 02242210 f2ffffba
    cmp      r4, #0x200               @ 02242214 020c54e3
    bne      loc_02242230             @ 02242218 0400001a
    ldr      r0, [r5, #0x6b8]         @ 0224221C b80695e5
    cmn      r0, #1                   @ 02242220 010070e3
    addne    r0, r5, #0x600           @ 02242224 060c8512
    ldrshne  r0, [r0, #0xd0]          @ 02242228 f00dd011
    popne    {r3, r4, r5, pc}         @ 0224222C 3880bd18
loc_02242230:
    mov      r0, #0x34                @ 02242230 3400a0e3
    smlabb   r0, lr, r0, r5           @ 02242234 8e5000e1
    add      r0, r0, #0x500           @ 02242238 050c80e2
    ldrsh    r0, [r0, #0x98]          @ 0224223C f809d0e1
    pop      {r3, r4, r5, pc}         @ 02242240 3880bde8
    .word    0x0225F900          @ 02242244

@ ======================================================================
@ sub_02242248  [arm]  addr=0x02242248 size=0xA0  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242248:
    .arm
    push     {r3, lr}                 @ 02242248 08402de9
    ldr      r0, [pc, #0x90]          @ 0224224C 90009fe5
    ldr      ip, [r0]                 @ 02242250 00c090e5
    ldr      r0, [ip, #0x6c4]         @ 02242254 c4069ce5
    cmp      r0, #0x64                @ 02242258 640050e3
    moveq    r0, #0x1f4               @ 0224225C 7d0fa003
    streq    r0, [ip, #0x6c4]         @ 02242260 c4068c05
    moveq    r0, #0                   @ 02242264 0000a003
    popeq    {r3, pc}                 @ 02242268 0880bd08
    cmp      r0, #0x258               @ 0224226C 960f50e3
    beq      loc_0224227C             @ 02242270 0100000a
    cmp      r0, #0                   @ 02242274 000050e3
    bne      loc_022422DC             @ 02242278 1700001a
loc_0224227C:
    mov      r3, #0                   @ 0224227C 0030a0e3
    mov      r1, #0x34                @ 02242280 3410a0e3
    smlabb   r2, r3, r1, ip           @ 02242284 83c102e1
    ldr      r0, [r2, #0x594]         @ 02242288 940592e5
    .thumb
loc_0224228C:
    lsls     r0, r6, #2               @ 0224228C b000
    b        loc_02242932             @ 0224228E 50e3
    .word    0x1A00000C          @ 02242290
    .word    0xE59F1048          @ 02242294
    .word    0xE3A00F4B          @ 02242298
    .word    0xE582058C          @ 0224229C
    .word    0xE5910000          @ 022422A0
    .word    0xE3A02000          @ 022422A4
    .word    0xE2800C07          @ 022422A8
    .word    0xE1C020BE          @ 022422AC
    .word    0xE5910000          @ 022422B0
    .word    0xE2800F52          @ 022422B4
    .word    0xE2800B01          @ 022422B8
    .word    0xEBFA2181          @ 022422BC
    .word    0xE3A00001          @ 022422C0
    .word    0xE8BD8008          @ 022422C4
    .word    0xE2830001          @ 022422C8
    .word    0xE1A00800          @ 022422CC
    .word    0xE1A03840          @ 022422D0
    .word    0xE3530006          @ 022422D4
    .word    0xBAFFFFE9          @ 022422D8
    .arm
loc_022422DC:
    mov      r0, #0                   @ 022422DC 0000a0e3
    pop      {r3, pc}                 @ 022422E0 0880bde8
    .word    0x0225F900          @ 022422E4

@ ======================================================================
@ sub_022422E8  [arm]  addr=0x022422E8 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_022422E8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 022422E8 f0472de9
    mov      r5, r0                   @ 022422EC 0050a0e1
    mov      r4, r2                   @ 022422F0 0240a0e1
    cmp      r1, #0                   @ 022422F4 000051e3
    mov      sl, #0                   @ 022422F8 00a0a0e3
    mov      r7, #0x34                @ 022422FC 3470a0e3
    beq      loc_0224235C             @ 02242300 1500000a
    ldr      r8, [pc, #0xa8]          @ 02242304 a8809fe5
    mov      sb, #0xd                 @ 02242308 0d90a0e3
    mvn      r6, #0                   @ 0224230C 0060e0e3

@ ======================================================================
@ sub_02242310  [arm]  addr=0x02242310 size=0x58  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02242310
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242310:
    .arm
    ldr      r0, [r8]                 @ 02242310 000098e5
    smlabb   r1, sl, r7, r0           @ 02242314 8a0701e1
    add      r0, r1, #0x500           @ 02242318 050c81e2
    ldrsh    r0, [r0, #0x98]          @ 0224231C f809d0e1
    cmp      r5, r0                   @ 02242320 000055e1
    beq      loc_02242330             @ 02242324 0100000a
    cmp      r4, #0                   @ 02242328 000054e3
    beq      loc_02242344             @ 0224232C 0400000a
loc_02242330:
    ldr      r0, [r1, #0x580]         @ 02242330 800591e5
    cmp      r0, r6                   @ 02242334 060050e1
    beq      loc_02242344             @ 02242338 0100000a
    mov      r1, sb                   @ 0224233C 0910a0e1
    bl       sub_020850F0             @ 02242340 6a0bf9eb
loc_02242344:
    add      r0, sl, #1               @ 02242344 01008ae2
    lsl      r0, r0, #0x10            @ 02242348 0008a0e1
    asr      sl, r0, #0x10            @ 0224234C 40a8a0e1
    cmp      sl, #7                   @ 02242350 07005ae3
    blt      sub_02242310             @ 02242354 edffffba
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02242358 f087bde8
loc_0224235C:
    ldr      r8, [pc, #0x50]          @ 0224235C 50809fe5
    mov      sb, #1                   @ 02242360 0190a0e3
    mvn      r6, #0                   @ 02242364 0060e0e3

@ ======================================================================
@ sub_02242368  [arm]  addr=0x02242368 size=0x50  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02242368
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242368:
    .arm
    ldr      r0, [r8]                 @ 02242368 000098e5
    smlabb   r1, sl, r7, r0           @ 0224236C 8a0701e1
    add      r0, r1, #0x500           @ 02242370 050c81e2
    ldrsh    r0, [r0, #0x98]          @ 02242374 f809d0e1
    cmp      r5, r0                   @ 02242378 000055e1
    beq      loc_02242388             @ 0224237C 0100000a
    cmp      r4, #0                   @ 02242380 000054e3
    beq      loc_0224239C             @ 02242384 0400000a
loc_02242388:
    ldr      r0, [r1, #0x580]         @ 02242388 800591e5
    cmp      r0, r6                   @ 0224238C 060050e1
    beq      loc_0224239C             @ 02242390 0100000a
    mov      r1, sb                   @ 02242394 0910a0e1
    bl       sub_020850F0             @ 02242398 540bf9eb
loc_0224239C:
    add      r0, sl, #1               @ 0224239C 01008ae2
    lsl      r0, r0, #0x10            @ 022423A0 0008a0e1
    asr      sl, r0, #0x10            @ 022423A4 40a8a0e1
    cmp      sl, #7                   @ 022423A8 07005ae3
    blt      sub_02242368             @ 022423AC edffffba
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 022423B0 f087bde8
    .word    0x0225F900          @ 022423B4

@ ======================================================================
@ sub_022423B8  [arm]  addr=0x022423B8 size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_022423B8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 022423B8 f0472de9
    cmp      r0, #0                   @ 022423BC 000050e3
    beq      loc_022424B4             @ 022423C0 3b00000a
    ldr      r2, [pc, #0x100]         @ 022423C4 00219fe5
    mov      r0, #1                   @ 022423C8 0100a0e3
    ldr      r1, [r2]                 @ 022423CC 001092e5
    add      r1, r1, #0x700           @ 022423D0 071c81e2
    strh     r0, [r1, #6]             @ 022423D4 b600c1e1
    ldr      r1, [r2]                 @ 022423D8 001092e5
    ldr      r1, [r1, #0x700]         @ 022423DC 001791e5
    cmp      r1, #0                   @ 022423E0 000051e3
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 022423E4 f087bd08
    mov      r1, #0x10                @ 022423E8 1010a0e3
    bl       sub_0207F640             @ 022423EC 93f4f8eb
    mov      r6, #0                   @ 022423F0 0060a0e3

@ ======================================================================
@ sub_022423F4  [arm]  addr=0x022423F4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_022423F4:
    .arm
    mov      ip, #0x1f                @ 022423F4 1fc0a0e3
    ldr      r1, [pc, #0xcc]          @ 022423F8 cc109fe5
    lsl      lr, r6, #4               @ 022423FC 06e2a0e1
    mov      r7, #0                   @ 02242400 0070a0e3
    mov      r3, ip                   @ 02242404 0c30a0e1
    mov      r2, ip                   @ 02242408 0c20a0e1

@ ======================================================================
@ sub_0224240C  [arm]  addr=0x0224240C size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224240C, sub_022423F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224240C:
    .arm
    lsl      r4, r7, #1               @ 0224240C 8740a0e1
    ldrh     r8, [r0, r4]             @ 02242410 b48090e1
    and      r4, r8, #0x1f            @ 02242414 1f4008e2
    and      r5, r8, #0x3e0           @ 02242418 3e5e08e2
    and      r8, r8, #0x7c00          @ 0224241C 1f8b08e2
    lsl      r4, r4, #0x10            @ 02242420 0448a0e1
    lsl      r8, r8, #6               @ 02242424 0883a0e1
    add      r4, r6, r4, lsr #16      @ 02242428 244886e0
    lsl      r4, r4, #0x10            @ 0224242C 0448a0e1
    lsr      r4, r4, #0x10            @ 02242430 2448a0e1
    cmp      r4, #0x1f                @ 02242434 1f0054e3
    lsl      r5, r5, #0xb             @ 02242438 8555a0e1
    add      sb, r6, r8, lsr #16      @ 0224243C 289886e0
    add      r8, r6, r5, lsr #16      @ 02242440 258886e0
    lsl      r5, sb, #0x10            @ 02242444 0958a0e1
    lsl      r8, r8, #0x10            @ 02242448 0888a0e1
    ldr      sb, [r1]                 @ 0224244C 009091e5
    lsr      r8, r8, #0x10            @ 02242450 2888a0e1
    movhi    r4, ip                   @ 02242454 0c40a081
    cmp      r8, #0x1f                @ 02242458 1f0058e3
    movhi    r8, r3                   @ 0224245C 0380a081
    lsr      r5, r5, #0x10            @ 02242460 2558a0e1
    cmp      r5, #0x1f                @ 02242464 1f0055e3
    lsl      sl, r8, #5               @ 02242468 88a2a0e1
    movhi    r5, r2                   @ 0224246C 0250a081
    add      r8, r7, #1               @ 02242470 018087e2
    orr      sl, sl, r5, lsl #10      @ 02242474 05a58ae1
    lsl      r5, r8, #0x10            @ 02242478 0858a0e1
    lsl      r8, r7, #1               @ 0224247C 8780a0e1
    lsr      r7, r5, #0x10            @ 02242480 2578a0e1
    ldr      sb, [sb, #0x700]         @ 02242484 009799e5
    orr      r5, r4, sl               @ 02242488 0a5084e1
    add      r4, sb, lr, lsl #1       @ 0224248C 8e4089e0
    strh     r5, [r8, r4]             @ 02242490 b45088e1
    cmp      r7, #0x10                @ 02242494 100057e3
    blo      sub_0224240C             @ 02242498 dbffff3a
    add      r1, r6, #1               @ 0224249C 011086e2
    lsl      r1, r1, #0x10            @ 022424A0 0118a0e1
    lsr      r6, r1, #0x10            @ 022424A4 2168a0e1
    cmp      r6, #0x10                @ 022424A8 100056e3
    blo      sub_022423F4             @ 022424AC d0ffff3a
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 022424B0 f087bde8
loc_022424B4:
    ldr      r0, [pc, #0x10]          @ 022424B4 10009fe5
    mov      r1, #0                   @ 022424B8 0010a0e3
    ldr      r0, [r0]                 @ 022424BC 000090e5
    add      r0, r0, #0x700           @ 022424C0 070c80e2
    strh     r1, [r0, #6]             @ 022424C4 b610c0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 022424C8 f087bde8
    .word    0x0225F900          @ 022424CC

@ ======================================================================
@ sub_022424D0  [arm]  addr=0x022424D0 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_022424D0:
    .arm
    cmp      r0, #0                   @ 022424D0 000050e3
    bne      loc_022424F4             @ 022424D4 0600001a
    ldr      r0, [pc, #0x30]          @ 022424D8 30009fe5
    ldr      r1, [r0]                 @ 022424DC 001090e5
    ldr      r0, [r1, #0x6c4]         @ 022424E0 c40691e5
    cmp      r0, #0x64                @ 022424E4 640050e3
    moveq    r0, #0x1f4               @ 022424E8 7d0fa003
    streq    r0, [r1, #0x6c4]         @ 022424EC c4068105
    bx       lr                       @ 022424F0 1eff2fe1
loc_022424F4:
    ldr      r0, [pc, #0x14]          @ 022424F4 14009fe5
    ldr      r1, [r0]                 @ 022424F8 001090e5
    ldr      r0, [r1, #0x6c4]         @ 022424FC c40691e5
    cmp      r0, #0x258               @ 02242500 960f50e3
    moveq    r0, #0x190               @ 02242504 190ea003
    streq    r0, [r1, #0x6c4]         @ 02242508 c4068105
    bx       lr                       @ 0224250C 1eff2fe1
    .word    0x0225F900          @ 02242510

@ ======================================================================
@ sub_02242514  [arm]  addr=0x02242514 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02242514:
    .arm
    ldr      r0, [pc, #0x14]          @ 02242514 14009fe5
    ldr      r0, [r0]                 @ 02242518 000090e5
    ldr      r0, [r0, #0x6c4]         @ 0224251C c40690e5
    cmp      r0, #0x258               @ 02242520 960f50e3
    moveq    r0, #1                   @ 02242524 0100a003
    movne    r0, #0                   @ 02242528 0000a013
    bx       lr                       @ 0224252C 1eff2fe1
    .word    0x0225F900          @ 02242530

@ ======================================================================
@ sub_02242534  [arm]  addr=0x02242534 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 8 known site(s)
@ ======================================================================
sub_02242534:
    .arm
    ldr      r0, [pc, #0xc]           @ 02242534 0c009fe5
    ldr      r0, [r0]                 @ 02242538 000090e5
    add      r0, r0, #0x700           @ 0224253C 070c80e2
    ldrsh    r0, [r0, #8]             @ 02242540 f800d0e1
    bx       lr                       @ 02242544 1eff2fe1
    .word    0x0225F900          @ 02242548

@ ======================================================================
@ sub_0224254C  [arm]  addr=0x0224254C size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0224254C:
    .arm
    push     {r4, lr}                 @ 0224254C 10402de9
    ldr      lr, [pc, #0xc0]          @ 02242550 c0e09fe5
    mov      r1, #0                   @ 02242554 0010a0e3
    mov      ip, #0x34                @ 02242558 34c0a0e3

@ ======================================================================
@ sub_0224255C  [arm]  addr=0x0224255C size=0xD8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224255C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224255C:
    .arm
    mul      r2, r1, ip               @ 0224255C 910c02e0
    ldr      r3, [lr]                 @ 02242560 00309ee5
    add      r1, r1, #1               @ 02242564 011081e2
    add      r4, r3, r2               @ 02242568 024083e0
    ldr      r3, [r4, #0x594]         @ 0224256C 943594e5
    cmp      r3, #0xb0                @ 02242570 b00053e3
    addeq    r3, r4, #0x500           @ 02242574 053c8402
    ldrsheq  r3, [r3, #0x98]          @ 02242578 f839d301
    streq    r3, [r0]                 @ 0224257C 00308005
    ldr      r3, [lr]                 @ 02242580 00309ee5
    add      r4, r3, r2               @ 02242584 024083e0
    ldr      r3, [r4, #0x594]         @ 02242588 943594e5
    cmp      r3, #0x80                @ 0224258C 800053e3
    addeq    r3, r4, #0x500           @ 02242590 053c8402
    ldrsheq  r3, [r3, #0x98]          @ 02242594 f839d301
    streq    r3, [r0, #4]             @ 02242598 04308005
    ldr      r3, [lr]                 @ 0224259C 00309ee5
    add      r4, r3, r2               @ 022425A0 024083e0
    ldr      r3, [r4, #0x594]         @ 022425A4 943594e5
    cmp      r3, #0x60                @ 022425A8 600053e3
    addeq    r3, r4, #0x500           @ 022425AC 053c8402
    ldrsheq  r3, [r3, #0x98]          @ 022425B0 f839d301
    streq    r3, [r0, #8]             @ 022425B4 08308005
    ldr      r3, [lr]                 @ 022425B8 00309ee5
    add      r4, r3, r2               @ 022425BC 024083e0
    ldr      r3, [r4, #0x594]         @ 022425C0 943594e5
    cmp      r3, #0x40                @ 022425C4 400053e3
    addeq    r3, r4, #0x500           @ 022425C8 053c8402
    ldrsheq  r3, [r3, #0x98]          @ 022425CC f839d301
    streq    r3, [r0, #0xc]           @ 022425D0 0c308005
    ldr      r3, [lr]                 @ 022425D4 00309ee5
    add      r4, r3, r2               @ 022425D8 024083e0
    ldr      r3, [r4, #0x594]         @ 022425DC 943594e5
    cmp      r3, #0x20                @ 022425E0 200053e3
    addeq    r3, r4, #0x500           @ 022425E4 053c8402
    ldrsheq  r3, [r3, #0x98]          @ 022425E8 f839d301
    streq    r3, [r0, #0x10]          @ 022425EC 10308005
    ldr      r3, [lr]                 @ 022425F0 00309ee5
    add      r3, r3, r2               @ 022425F4 023083e0
    ldr      r2, [r3, #0x594]         @ 022425F8 942593e5
    cmp      r2, #0                   @ 022425FC 000052e3
    addeq    r2, r3, #0x500           @ 02242600 052c8302
    ldrsheq  r2, [r2, #0x98]          @ 02242604 f829d201
    streq    r2, [r0, #0x14]          @ 02242608 14208005
    cmp      r1, #6                   @ 0224260C 060051e3
    blt      sub_0224255C             @ 02242610 d1ffffba
    pop      {r4, pc}                 @ 02242614 1080bde8
    .word    0x0225F900          @ 02242618
    .word    0xE59F000C          @ 0224261C
    .word    0xE5900000          @ 02242620
    .word    0xE2800C06          @ 02242624
    .word    0xE1D00FFC          @ 02242628
    .word    0xE12FFF1E          @ 0224262C
    .word    0x0225F900          @ 02242630

@ ======================================================================
@ sub_02242634  [arm]  addr=0x02242634 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 11 known site(s)
@ ======================================================================
sub_02242634:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02242634 f84f2de9
    ldr      fp, [pc, #0x180]         @ 02242638 80b19fe5
    ldr      r5, [pc, #0x180]         @ 0224263C 80519fe5
    mov      r7, #0                   @ 02242640 0070a0e3
    mvn      r4, #0                   @ 02242644 0040e0e3

@ ======================================================================
@ sub_02242648  [arm]  addr=0x02242648 size=0x88  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_022426D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242648:
    .arm
    mov      r0, #0x34                @ 02242648 3400a0e3
    smulbb   sl, r7, r0               @ 0224264C 87006ae1
    ldr      r0, [r5]                 @ 02242650 000095e5
    mov      r2, #0x114               @ 02242654 452fa0e3
    add      r1, r0, sl               @ 02242658 0a1080e0
    add      r0, r1, #0x500           @ 0224265C 050c81e2
    ldrsh    r3, [r0, #0x98]          @ 02242660 f839d0e1
    ldr      r0, [r1, #0x578]         @ 02242664 780591e5
    ldr      r1, [pc, #0x158]         @ 02242668 58119fe5
    smlabb   r1, r3, r2, r1           @ 0224266C 831201e1
    str      r1, [sp]                 @ 02242670 00108de5
    cmp      r0, r4                   @ 02242674 040050e1
    ldr      sb, [r1, #0x34]          @ 02242678 349091e5
    ldrsh    r8, [r1, #0x3c]          @ 0224267C fc83d1e1
    beq      loc_022426F8             @ 02242680 1c00000a
    bl       sub_0209AD9C             @ 02242684 c461f9eb
    cmp      r0, sb                   @ 02242688 090050e1
    beq      loc_022426F8             @ 0224268C 1900000a
    sub      r0, r0, sb               @ 02242690 090040e0
    bl       sub_02023CB0             @ 02242694 8585f7eb
    mov      r1, r0                   @ 02242698 0010a0e1
    ldr      r0, [pc, #0x128]         @ 0224269C 28019fe5
    bl       sub_020246D8             @ 022426A0 0c88f7eb
    mov      r6, r0                   @ 022426A4 0060a0e1
    mov      r1, #0                   @ 022426A8 0010a0e3
    bl       sub_02023AA4             @ 022426AC fc84f7eb
    mov      r1, r6                   @ 022426B0 0610a0e1
    mov      r0, fp                   @ 022426B4 0b00a0e1
    bls      sub_022426D0             @ 022426B8 0400009a
    bl       sub_020246D8             @ 022426BC 0588f7eb
    mov      r1, r0                   @ 022426C0 0010a0e1
    mov      r0, #0x3f000000          @ 022426C4 3f04a0e3
    bl       sub_020248B8             @ 022426C8 7a88f7eb
    b        loc_022426DC             @ 022426CC 020000ea

@ ======================================================================
@ sub_022426D0  [arm]  addr=0x022426D0 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242760
@   - Called from 1 known site(s)
@ ======================================================================
sub_022426D0:
    .arm
    bl       sub_020246D8             @ 022426D0 0088f7eb
    mov      r1, #0x3f000000          @ 022426D4 3f14a0e3
    bl       sub_02024AE8             @ 022426D8 0289f7eb
loc_022426DC:
    bl       sub_02024358             @ 022426DC 1d87f7eb
    mov      r1, sb                   @ 022426E0 0910a0e1
    mov      r2, r0                   @ 022426E4 0020a0e1
    ldr      r0, [r5]                 @ 022426E8 000095e5
    add      r0, r0, sl               @ 022426EC 0a0080e0
    ldr      r0, [r0, #0x578]         @ 022426F0 780590e5
    bl       sub_0209AC94             @ 022426F4 6661f9eb
loc_022426F8:
    ldr      r0, [r5]                 @ 022426F8 000095e5
    add      r0, r0, sl               @ 022426FC 0a0080e0
    ldr      r0, [r0, #0x57c]         @ 02242700 7c0590e5
    cmp      r0, r4                   @ 02242704 040050e1
    beq      loc_02242788             @ 02242708 1e00000a
    bl       sub_0209AD9C             @ 0224270C a261f9eb
    lsl      r0, r0, #0x10            @ 02242710 0008a0e1
    asr      r0, r0, #0x10            @ 02242714 4008a0e1
    cmp      r0, r8                   @ 02242718 080050e1
    beq      loc_02242788             @ 0224271C 1900000a
    sub      r0, r0, r8               @ 02242720 080040e0
    bl       sub_02023CB0             @ 02242724 6185f7eb
    mov      r1, r0                   @ 02242728 0010a0e1
    ldr      r0, [pc, #0x98]          @ 0224272C 98009fe5
    bl       sub_020246D8             @ 02242730 e887f7eb
    mov      r6, r0                   @ 02242734 0060a0e1
    mov      r1, #0                   @ 02242738 0010a0e3
    bl       sub_02023AA4             @ 0224273C d884f7eb
    mov      r1, r6                   @ 02242740 0610a0e1
    mov      r0, fp                   @ 02242744 0b00a0e1
    bls      sub_02242760             @ 02242748 0400009a
    bl       sub_020246D8             @ 0224274C e187f7eb
    mov      r1, r0                   @ 02242750 0010a0e1
    mov      r0, #0x3f000000          @ 02242754 3f04a0e3
    bl       sub_020248B8             @ 02242758 5688f7eb
    b        loc_0224276C             @ 0224275C 020000ea

@ ======================================================================
@ sub_02242760  [arm]  addr=0x02242760 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223E8BC, sub_02242648
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242760:
    .arm
    bl       sub_020246D8             @ 02242760 dc87f7eb
    mov      r1, #0x3f000000          @ 02242764 3f14a0e3
    bl       sub_02024AE8             @ 02242768 de88f7eb
loc_0224276C:
    bl       sub_02024358             @ 0224276C f986f7eb
    mov      r1, r8                   @ 02242770 0810a0e1
    mov      r2, r0                   @ 02242774 0020a0e1
    ldr      r0, [r5]                 @ 02242778 000095e5
    add      r0, r0, sl               @ 0224277C 0a0080e0
    ldr      r0, [r0, #0x57c]         @ 02242780 7c0590e5
    bl       sub_0209AC94             @ 02242784 4261f9eb
loc_02242788:
    ldr      r0, [sp]                 @ 02242788 00009de5
    bl       sub_0223E8BC             @ 0224278C 4af0ffeb
    mov      r1, r0                   @ 02242790 0010a0e1
    ldr      r0, [r5]                 @ 02242794 000095e5
    add      r0, r0, #0x184           @ 02242798 610f80e2
    add      r0, r0, #0x400           @ 0224279C 010b80e2
    add      r0, r0, sl               @ 022427A0 0a0080e0
    bl       sub_020CA930             @ 022427A4 6120faeb
    add      r0, r7, #1               @ 022427A8 010087e2
    lsl      r0, r0, #0x10            @ 022427AC 0008a0e1
    asr      r7, r0, #0x10            @ 022427B0 4078a0e1
    cmp      r7, #7                   @ 022427B4 070057e3
    blt      sub_02242648             @ 022427B8 a2ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 022427BC f88fbde8
    .word    0x45800000          @ 022427C0
    .word    0x0225F900          @ 022427C4
    .word    0x0225FB7C          @ 022427C8
    .word    0x3C23D70A          @ 022427CC
    .word    0xE59F100C          @ 022427D0
    .word    0xE5911000          @ 022427D4
    .word    0xE2811C07          @ 022427D8
    .word    0xE1C100BA          @ 022427DC
    .word    0xE12FFF1E          @ 022427E0
    .word    0x0225F900          @ 022427E4

@ ======================================================================
@ sub_022427E8  [arm]  addr=0x022427E8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_022427E8:
    .arm
    push     {r4, lr}                 @ 022427E8 10402de9
    ldr      r3, [pc, #0x40]          @ 022427EC 40309fe5
    mov      r4, #0                   @ 022427F0 0040a0e3
    mov      ip, #0xc                 @ 022427F4 0cc0a0e3
    mov      r2, #0x34                @ 022427F8 3420a0e3

@ ======================================================================
@ sub_022427FC  [arm]  addr=0x022427FC size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_022427FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_022427FC:
    .arm
    ldr      lr, [r3]                 @ 022427FC 00e093e5
    mla      r1, r4, r2, lr           @ 02242800 94e221e0
    add      r1, r1, #0x500           @ 02242804 051c81e2
    ldrsh    r1, [r1, #0x98]          @ 02242808 f819d1e1
    cmp      r0, r1                   @ 0224280C 010050e1
    addeq    r1, lr, r4, lsl #1       @ 02242810 84108e00
    addeq    r1, r1, #0x600           @ 02242814 061c8102
    strheq   ip, [r1, #0xec]          @ 02242818 bccec101
    add      r1, r4, #1               @ 0224281C 011084e2
    lsl      r1, r1, #0x10            @ 02242820 0118a0e1
    asr      r4, r1, #0x10            @ 02242824 4148a0e1
    cmp      r4, #7                   @ 02242828 070054e3
    blt      sub_022427FC             @ 0224282C f2ffffba
    pop      {r4, pc}                 @ 02242830 1080bde8
    .word    0x0225F900          @ 02242834

@ ======================================================================
@ sub_02242838  [arm]  addr=0x02242838 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02242838:
    .arm
    ldr      r2, [pc, #0x1c]          @ 02242838 1c209fe5
    mov      r3, #1                   @ 0224283C 0130a0e3
    ldr      r1, [r2]                 @ 02242840 001092e5
    add      r1, r1, #0x700           @ 02242844 071c81e2
    strh     r0, [r1, #0xc]           @ 02242848 bc00c1e1
    ldr      r0, [r2]                 @ 0224284C 000092e5
    add      r0, r0, #0x700           @ 02242850 070c80e2
    strh     r3, [r0, #0xe]           @ 02242854 be30c0e1
    bx       lr                       @ 02242858 1eff2fe1
    .word    0x0225F900          @ 0224285C

@ ======================================================================
@ sub_02242860  [arm]  addr=0x02242860 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242860:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02242860 f0412de9
    ldr      r0, [pc, #0x16c]         @ 02242864 6c019fe5
    mov      r7, #0                   @ 02242868 0070a0e3
    ldr      r1, [r0]                 @ 0224286C 001090e5
    mov      r0, r7                   @ 02242870 0700a0e1
    add      r1, r1, #0x144           @ 02242874 511f81e2
    add      r2, r1, #0x400           @ 02242878 012b81e2
    mov      r1, #2                   @ 0224287C 0210a0e3
    bl       sub_020CA784             @ 02242880 bf1ffaeb

@ ======================================================================
@ sub_02242884  [arm]  addr=0x02242884 size=0x4C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242884:
    .arm
    mov      r0, #0x34                @ 02242884 3400a0e3
    mul      r6, r7, r0               @ 02242888 970006e0
    ldr      r8, [pc, #0x144]         @ 0224288C 44819fe5
    mov      r4, #2                   @ 02242890 0240a0e3
    ldr      r0, [r8]                 @ 02242894 000098e5
    mov      r5, #0                   @ 02242898 0050a0e3
    add      r2, r0, #0x580           @ 0224289C 162d80e2
    mov      r0, r5                   @ 022428A0 0500a0e1
    mov      r1, r4                   @ 022428A4 0410a0e1
    add      r2, r2, r6               @ 022428A8 062082e0
    bl       sub_020CA784             @ 022428AC b41ffaeb
    ldr      r0, [r8]                 @ 022428B0 000098e5
    sub      r2, r4, #3               @ 022428B4 032044e2
    add      r0, r0, r6               @ 022428B8 060080e0
    str      r2, [r0, #0x57c]         @ 022428BC 7c2580e5
    ldr      r0, [r8]                 @ 022428C0 000098e5
    add      r1, r0, r6               @ 022428C4 061080e0
    ldr      r0, [r1, #0x57c]         @ 022428C8 7c0591e5
    str      r0, [r1, #0x578]         @ 022428CC 780581e5

@ ======================================================================
@ sub_022428D0  [arm]  addr=0x022428D0 size=0x110  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_022428D0, sub_02242884
@   - Called from 1 known site(s)
@ ======================================================================
sub_022428D0:
    .arm
    ldr      r1, [r8]                 @ 022428D0 001098e5
    add      r0, r5, #1               @ 022428D4 010085e2
    add      r1, r6, r1               @ 022428D8 011086e0
    add      r1, r1, r5, lsl #2       @ 022428DC 051181e0
    lsl      r0, r0, #0x10            @ 022428E0 0008a0e1
    asr      r5, r0, #0x10            @ 022428E4 4058a0e1
    str      r2, [r1, #0x568]         @ 022428E8 682581e5
    cmp      r5, #4                   @ 022428EC 040055e3
    blt      sub_022428D0             @ 022428F0 f6ffffba
    mov      r0, #0x34                @ 022428F4 3400a0e3
    mul      r1, r7, r0               @ 022428F8 970001e0
    ldr      r4, [pc, #0xd4]          @ 022428FC d4409fe5
    mov      r0, #0                   @ 02242900 0000a0e3
    ldr      r5, [r4]                 @ 02242904 005094e5
    add      r3, r7, #1               @ 02242908 013087e2
    add      r5, r5, r1               @ 0224290C 015085e0
    str      r0, [r5, #0x58c]         @ 02242910 8c0585e5
    ldr      r5, [r4]                 @ 02242914 005094e5
    sub      r6, r0, #0x100           @ 02242918 016c40e2
    add      r5, r5, r1               @ 0224291C 015085e0
    str      r6, [r5, #0x594]         @ 02242920 946585e5
    ldr      r5, [r4]                 @ 02242924 005094e5
    lsl      r3, r3, #0x10            @ 02242928 0338a0e1
    add      r6, r5, r1               @ 0224292C 016085e0
    ldr      r5, [r6, #0x594]         @ 02242930 945596e5
    str      r5, [r6, #0x590]         @ 02242934 905586e5
    ldr      r5, [r4]                 @ 02242938 005094e5
    add      r1, r5, r1               @ 0224293C 011085e0
    add      r1, r1, #0x500           @ 02242940 051c81e2
    strh     r2, [r1, #0x98]          @ 02242944 b829c1e1
    ldr      r1, [r4]                 @ 02242948 001094e5
    add      r1, r1, r7, lsl #1       @ 0224294C 871081e0
    add      r1, r1, #0x600           @ 02242950 061c81e2
    asr      r7, r3, #0x10            @ 02242954 4378a0e1
    strh     r0, [r1, #0xec]          @ 02242958 bc0ec1e1
    cmp      r7, #7                   @ 0224295C 070057e3
    blt      sub_02242884             @ 02242960 c7ffffba
    ldr      r0, [pc, #0x70]          @ 02242964 70009fe5
    mov      r1, #0x200               @ 02242968 021ca0e3
    ldr      r0, [r0]                 @ 0224296C 000090e5
    mov      r2, #4                   @ 02242970 0420a0e3
    bl       heap_alloc               @ 02242974 5497f7eb
    movs     r4, r0                   @ 02242978 0040b0e1
    beq      loc_02242984             @ 0224297C 0000000a
    bl       alloc_count_inc          @ 02242980 e4ddf8eb
loc_02242984:
    ldr      r1, [pc, #0x4c]          @ 02242984 4c109fe5
    mov      r3, #0                   @ 02242988 0030a0e3
    ldr      r0, [r1]                 @ 0224298C 000091e5
    sub      r2, r3, #1               @ 02242990 012043e2
    str      r4, [r0, #0x700]         @ 02242994 004780e5
    ldr      r0, [r1]                 @ 02242998 000091e5
    add      r0, r0, #0x700           @ 0224299C 070c80e2
    strh     r3, [r0, #6]             @ 022429A0 b630c0e1
    ldr      r0, [r1]                 @ 022429A4 000091e5
    add      r0, r0, #0x700           @ 022429A8 070c80e2
    strh     r2, [r0, #8]             @ 022429AC b820c0e1
    ldr      r0, [r1]                 @ 022429B0 000091e5
    add      r0, r0, #0x700           @ 022429B4 070c80e2
    strh     r3, [r0, #0xa]           @ 022429B8 ba30c0e1
    ldr      r0, [r1]                 @ 022429BC 000091e5
    add      r0, r0, #0x700           @ 022429C0 070c80e2
    strh     r3, [r0, #0xc]           @ 022429C4 bc30c0e1
    ldr      r0, [r1]                 @ 022429C8 000091e5
    add      r0, r0, #0x700           @ 022429CC 070c80e2
    strh     r3, [r0, #0xe]           @ 022429D0 be30c0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 022429D4 f081bde8
    .word    0x0225F900          @ 022429D8
    .word    0x02173614          @ 022429DC

@ ======================================================================
@ sub_022429E0  [arm]  addr=0x022429E0 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_022429E0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 022429E0 f8402de9
    ldr      r0, [pc, #0x100]         @ 022429E4 00019fe5
    mov      r6, #0                   @ 022429E8 0060a0e3
    ldr      r1, [r0]                 @ 022429EC 001090e5
    mov      r0, r6                   @ 022429F0 0600a0e1
    add      r1, r1, #0x144           @ 022429F4 511f81e2
    add      r2, r1, #0x400           @ 022429F8 012b81e2
    mov      r1, #2                   @ 022429FC 0210a0e3
    bl       sub_020CA888             @ 02242A00 a01ffaeb

@ ======================================================================
@ sub_02242A04  [arm]  addr=0x02242A04 size=0x70  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242A04:
    .arm
    mov      r0, #0x34                @ 02242A04 3400a0e3
    mul      r7, r6, r0               @ 02242A08 960007e0
    ldr      r4, [pc, #0xd8]          @ 02242A0C d8409fe5
    ldr      r0, [r4]                 @ 02242A10 000094e5
    add      r0, r0, #0x580           @ 02242A14 160d80e2
    add      r0, r0, r7               @ 02242A18 070080e0
    bl       sub_020CA8C8             @ 02242A1C a91ffaeb
    ldr      r0, [r4]                 @ 02242A20 000094e5
    add      r0, r0, #0x184           @ 02242A24 610f80e2
    add      r0, r0, #0x400           @ 02242A28 010b80e2
    add      r0, r0, r7               @ 02242A2C 070080e0
    bl       sub_020CA8C8             @ 02242A30 a41ffaeb
    ldr      r0, [r4]                 @ 02242A34 000094e5
    add      r0, r0, #0x188           @ 02242A38 620f80e2
    add      r0, r0, #0x400           @ 02242A3C 010b80e2
    add      r0, r0, r7               @ 02242A40 070080e0
    bl       sub_020CA8C8             @ 02242A44 9f1ffaeb
    ldr      r0, [r4]                 @ 02242A48 000094e5
    add      r0, r0, #0x178           @ 02242A4C 5e0f80e2
    add      r0, r0, #0x400           @ 02242A50 010b80e2
    add      r0, r0, r7               @ 02242A54 070080e0
    bl       sub_020CA9B0             @ 02242A58 d41ffaeb
    ldr      r0, [r4]                 @ 02242A5C 000094e5
    add      r0, r0, #0x17c           @ 02242A60 5f0f80e2
    add      r0, r0, #0x400           @ 02242A64 010b80e2
    add      r0, r0, r7               @ 02242A68 070080e0
    bl       sub_020CA9B0             @ 02242A6C cf1ffaeb
    mov      r5, #0                   @ 02242A70 0050a0e3

@ ======================================================================
@ sub_02242A74  [arm]  addr=0x02242A74 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242A74, sub_02242A04, sub_022423B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242A74:
    .arm
    ldr      r0, [r4]                 @ 02242A74 000094e5
    add      r0, r0, #0x168           @ 02242A78 5a0f80e2
    add      r0, r0, #0x400           @ 02242A7C 010b80e2
    add      r0, r0, r7               @ 02242A80 070080e0
    add      r0, r0, r5, lsl #2       @ 02242A84 050180e0
    bl       sub_020CA9D4             @ 02242A88 d11ffaeb
    add      r0, r5, #1               @ 02242A8C 010085e2
    lsl      r0, r0, #0x10            @ 02242A90 0008a0e1
    asr      r5, r0, #0x10            @ 02242A94 4058a0e1
    cmp      r5, #4                   @ 02242A98 040055e3
    blt      sub_02242A74             @ 02242A9C f4ffffba
    add      r0, r6, #1               @ 02242AA0 010086e2
    lsl      r0, r0, #0x10            @ 02242AA4 0008a0e1
    asr      r6, r0, #0x10            @ 02242AA8 4068a0e1
    cmp      r6, #7                   @ 02242AAC 070056e3
    blt      sub_02242A04             @ 02242AB0 d3ffffba
    mov      r0, #0                   @ 02242AB4 0000a0e3
    bl       sub_022423B8             @ 02242AB8 3efeffeb
    ldr      r0, [pc, #0x28]          @ 02242ABC 28009fe5
    ldr      r0, [r0]                 @ 02242AC0 000090e5
    ldr      r4, [r0, #0x700]         @ 02242AC4 004790e5
    cmp      r4, #0                   @ 02242AC8 000054e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02242ACC f880bd08
    beq      loc_02242AD8             @ 02242AD0 0000000a
    bl       alloc_count_dec          @ 02242AD4 95ddf8eb
loc_02242AD8:
    ldr      r0, [pc, #0x10]          @ 02242AD8 10009fe5
    mov      r1, r4                   @ 02242ADC 0410a0e1
    ldr      r0, [r0]                 @ 02242AE0 000090e5
    bl       heap_free                @ 02242AE4 0497f7eb
    pop      {r3, r4, r5, r6, r7, pc} @ 02242AE8 f880bde8
    .word    0x0225F900          @ 02242AEC
    .word    0x02173614          @ 02242AF0

@ ======================================================================
@ sub_02242AF4  [arm]  addr=0x02242AF4 size=0x78  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242AF4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02242AF4 f8402de9
    mov      r7, r0                   @ 02242AF8 0070a0e1
    mov      r0, #0x34                @ 02242AFC 3400a0e3
    mul      r6, r7, r0               @ 02242B00 970006e0
    ldr      r4, [pc, #0xdc]          @ 02242B04 dc409fe5
    ldr      r0, [r4]                 @ 02242B08 000094e5
    add      r0, r0, #0x580           @ 02242B0C 160d80e2
    add      r0, r0, r6               @ 02242B10 060080e0
    bl       sub_020CA8C8             @ 02242B14 6b1ffaeb
    ldr      r0, [r4]                 @ 02242B18 000094e5
    add      r0, r0, #0x184           @ 02242B1C 610f80e2
    add      r0, r0, #0x400           @ 02242B20 010b80e2
    add      r0, r0, r6               @ 02242B24 060080e0
    bl       sub_020CA8C8             @ 02242B28 661ffaeb
    ldr      r0, [r4]                 @ 02242B2C 000094e5
    add      r0, r0, #0x188           @ 02242B30 620f80e2
    add      r0, r0, #0x400           @ 02242B34 010b80e2
    add      r0, r0, r6               @ 02242B38 060080e0
    bl       sub_020CA8C8             @ 02242B3C 611ffaeb
    ldr      r0, [r4]                 @ 02242B40 000094e5
    add      r0, r0, #0x178           @ 02242B44 5e0f80e2
    add      r0, r0, #0x400           @ 02242B48 010b80e2
    add      r0, r0, r6               @ 02242B4C 060080e0
    bl       sub_020CA9B0             @ 02242B50 961ffaeb
    ldr      r0, [r4]                 @ 02242B54 000094e5
    add      r0, r0, #0x17c           @ 02242B58 5f0f80e2
    add      r0, r0, #0x400           @ 02242B5C 010b80e2
    add      r0, r0, r6               @ 02242B60 060080e0
    bl       sub_020CA9B0             @ 02242B64 911ffaeb
    mov      r5, #0                   @ 02242B68 0050a0e3

@ ======================================================================
@ sub_02242B6C  [arm]  addr=0x02242B6C size=0x80  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02242B6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242B6C:
    .arm
    ldr      r0, [r4]                 @ 02242B6C 000094e5
    add      r0, r0, #0x168           @ 02242B70 5a0f80e2
    add      r0, r0, #0x400           @ 02242B74 010b80e2
    add      r0, r0, r6               @ 02242B78 060080e0
    add      r0, r0, r5, lsl #2       @ 02242B7C 050180e0
    bl       sub_020CA9D4             @ 02242B80 931ffaeb
    add      r0, r5, #1               @ 02242B84 010085e2
    lsl      r0, r0, #0x10            @ 02242B88 0008a0e1
    asr      r5, r0, #0x10            @ 02242B8C 4058a0e1
    cmp      r5, #4                   @ 02242B90 040055e3
    blt      sub_02242B6C             @ 02242B94 f4ffffba
    mov      r0, #0x34                @ 02242B98 3400a0e3
    mul      r5, r7, r0               @ 02242B9C 970005e0
    mov      r4, #0                   @ 02242BA0 0040a0e3
    ldr      r0, [pc, #0x3c]          @ 02242BA4 3c009fe5
    sub      r3, r4, #0x100           @ 02242BA8 013c44e2
    ldr      r2, [r0]                 @ 02242BAC 002090e5
    sub      r1, r4, #1               @ 02242BB0 011044e2
    add      r2, r2, r5               @ 02242BB4 052082e0
    str      r4, [r2, #0x58c]         @ 02242BB8 8c4582e5
    ldr      r2, [r0]                 @ 02242BBC 002090e5
    add      r2, r2, r5               @ 02242BC0 052082e0
    str      r3, [r2, #0x590]         @ 02242BC4 903582e5
    ldr      r2, [r0]                 @ 02242BC8 002090e5
    add      r2, r2, r5               @ 02242BCC 052082e0
    str      r3, [r2, #0x594]         @ 02242BD0 943582e5
    ldr      r0, [r0]                 @ 02242BD4 000090e5
    add      r0, r0, r5               @ 02242BD8 050080e0
    add      r0, r0, #0x500           @ 02242BDC 050c80e2
    strh     r1, [r0, #0x98]          @ 02242BE0 b819c0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 02242BE4 f880bde8
    .word    0x0225F900          @ 02242BE8

@ ======================================================================
@ sub_02242BEC  [arm]  addr=0x02242BEC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242BEC:
    .arm
    push     {r3, r4, r5, lr}         @ 02242BEC 38402de9
    mvn      r4, #0                   @ 02242BF0 0040e0e3
    ldr      r2, [pc, #0xcc]          @ 02242BF4 cc209fe5
    mov      r5, #0                   @ 02242BF8 0050a0e3
    sub      r3, r4, #0xff            @ 02242BFC ff3044e2

@ ======================================================================
@ sub_02242C00  [arm]  addr=0x02242C00 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242C00
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242C00:
    .arm
    ldr      r0, [r2]                 @ 02242C00 000092e5
    add      r1, r5, #1               @ 02242C04 011085e2
    add      r0, r0, r5, lsl #1       @ 02242C08 850080e0
    add      r0, r0, #0x600           @ 02242C0C 060c80e2
    strh     r4, [r0, #0xd4]          @ 02242C10 b44dc0e1
    ldr      r0, [r2]                 @ 02242C14 000092e5
    lsl      r1, r1, #0x10            @ 02242C18 0118a0e1
    add      r0, r0, r5, lsl #1       @ 02242C1C 850080e0
    add      r0, r0, #0x600           @ 02242C20 060c80e2
    asr      r5, r1, #0x10            @ 02242C24 4158a0e1
    strh     r3, [r0, #0xe0]          @ 02242C28 b03ec0e1
    cmp      r5, #6                   @ 02242C2C 060055e3
    blt      sub_02242C00             @ 02242C30 f2ffffba
    mov      r2, #0                   @ 02242C34 0020a0e3
    ldr      ip, [pc, #0x88]          @ 02242C38 88c09fe5
    mov      r0, r2                   @ 02242C3C 0200a0e1
    mov      r3, #0x34                @ 02242C40 3430a0e3

@ ======================================================================
@ sub_02242C44  [arm]  addr=0x02242C44 size=0x88  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02242C44, sub_0223E8F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242C44:
    .arm
    smulbb   r5, r0, r3               @ 02242C44 800365e1
    ldr      lr, [ip]                 @ 02242C48 00e09ce5
    add      r4, lr, r5               @ 02242C4C 05408ee0
    ldr      r1, [r4, #0x58c]         @ 02242C50 8c1594e5
    cmp      r1, #0                   @ 02242C54 000051e3
    beq      loc_02242C98             @ 02242C58 0e00000a
    ldr      r1, [r4, #0x594]         @ 02242C5C 941594e5
    cmp      r1, #0xb0                @ 02242C60 b00051e3
    bgt      loc_02242C98             @ 02242C64 0b0000ca
    add      r1, lr, r2, lsl #1       @ 02242C68 82108ee0
    add      r1, r1, #0x600           @ 02242C6C 061c81e2
    strh     r0, [r1, #0xd4]          @ 02242C70 b40dc1e1
    ldr      lr, [ip]                 @ 02242C74 00e09ce5
    add      r1, r2, #1               @ 02242C78 011082e2
    add      r4, lr, r5               @ 02242C7C 05408ee0
    add      lr, lr, r2, lsl #1       @ 02242C80 82e08ee0
    lsl      r2, r1, #0x10            @ 02242C84 0128a0e1
    ldr      r4, [r4, #0x594]         @ 02242C88 944594e5
    add      r1, lr, #0x600           @ 02242C8C 061c8ee2
    strh     r4, [r1, #0xe0]          @ 02242C90 b04ec1e1
    asr      r2, r2, #0x10            @ 02242C94 4228a0e1
loc_02242C98:
    add      r0, r0, #1               @ 02242C98 010080e2
    lsl      r0, r0, #0x10            @ 02242C9C 0008a0e1
    asr      r0, r0, #0x10            @ 02242CA0 4008a0e1
    cmp      r0, #6                   @ 02242CA4 060050e3
    blt      sub_02242C44             @ 02242CA8 e5ffffba
    ldr      r0, [pc, #0x14]          @ 02242CAC 14009fe5
    ldr      r1, [r0]                 @ 02242CB0 001090e5
    add      r0, r1, #0x2d4           @ 02242CB4 b50f81e2
    add      r0, r0, #0x400           @ 02242CB8 010b80e2
    add      r1, r1, #0x6e0           @ 02242CBC 6e1e81e2
    bl       sub_0223E8F0             @ 02242CC0 0aefffeb
    pop      {r3, r4, r5, pc}         @ 02242CC4 3880bde8
    .word    0x0225F900          @ 02242CC8

@ ======================================================================
@ sub_02242CCC  [arm]  addr=0x02242CCC size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242CCC:
    .arm
    push     {r4, r5, lr}             @ 02242CCC 30402de9
    sub      sp, sp, #0xc             @ 02242CD0 0cd04de2
    ldr      r2, [pc, #0x7c]          @ 02242CD4 7c209fe5 | ptr 0x0225F0AC
    ldr      r1, [pc, #0x7c]          @ 02242CD8 7c109fe5
    ldrh     r5, [r2]                 @ 02242CDC b050d2e1
    ldrh     r4, [r2, #2]             @ 02242CE0 b240d2e1
    ldrh     lr, [r2, #4]             @ 02242CE4 b4e0d2e1
    ldrh     ip, [r2, #6]             @ 02242CE8 b6c0d2e1
    ldrh     r3, [r2, #8]             @ 02242CEC b830d2e1
    ldrh     r2, [r2, #0xa]           @ 02242CF0 ba20d2e1
    strh     r4, [sp, #2]             @ 02242CF4 b240cde1
    ldr      r1, [r1]                 @ 02242CF8 001091e5
    strh     r5, [sp]                 @ 02242CFC b050cde1
    strh     lr, [sp, #4]             @ 02242D00 b4e0cde1
    strh     ip, [sp, #6]             @ 02242D04 b6c0cde1
    strh     r3, [sp, #8]             @ 02242D08 b830cde1
    strh     r2, [sp, #0xa]           @ 02242D0C ba20cde1
    mov      r4, #0                   @ 02242D10 0040a0e3

@ ======================================================================
@ sub_02242D14  [arm]  addr=0x02242D14 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242D14
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242D14:
    .arm
    add      r2, r1, r4, lsl #1       @ 02242D14 842081e0
    add      r2, r2, #0x600           @ 02242D18 062c82e2
    ldrsh    r2, [r2, #0xd4]          @ 02242D1C f42dd2e1
    lsl      r3, r4, #1               @ 02242D20 8430a0e1
    cmp      r0, r2                   @ 02242D24 020050e1
    addeq    r0, sp, #0               @ 02242D28 00008d02
    addeq    sp, sp, #0xc             @ 02242D2C 0cd08d02
    ldrsheq  r0, [r0, r3]             @ 02242D30 f3009001
    popeq    {r4, r5, pc}             @ 02242D34 3080bd08
    add      r2, r4, #1               @ 02242D38 012084e2
    lsl      r2, r2, #0x10            @ 02242D3C 0228a0e1
    asr      r4, r2, #0x10            @ 02242D40 4248a0e1
    cmp      r4, #6                   @ 02242D44 060054e3
    blt      sub_02242D14             @ 02242D48 f1ffffba
    mov      r0, #0                   @ 02242D4C 0000a0e3
    add      sp, sp, #0xc             @ 02242D50 0cd08de2
    pop      {r4, r5, pc}             @ 02242D54 3080bde8
    .word    0x0225F0AC          @ 02242D58
    .word    0x0225F900          @ 02242D5C

@ ======================================================================
@ sub_02242D60  [arm]  addr=0x02242D60 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242D60:
    .arm
    push     {r3, r4, r5, lr}         @ 02242D60 38402de9
    ldr      r0, [pc, #0x64]          @ 02242D64 64009fe5
    mov      r5, #0                   @ 02242D68 0050a0e3
    ldr      r1, [r0]                 @ 02242D6C 001090e5
    mov      r4, r5                   @ 02242D70 0540a0e1
    mov      r0, #0x200               @ 02242D74 020ca0e3
    mov      r3, #0x34                @ 02242D78 3430a0e3
    mvn      ip, #0                   @ 02242D7C 00c0e0e3

@ ======================================================================
@ sub_02242D80  [arm]  addr=0x02242D80 size=0x54  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02242D80
@   - Called from 1 known site(s)
@ ======================================================================
sub_02242D80:
    .arm
    smlabb   lr, r4, r3, r1           @ 02242D80 84130ee1
    ldr      r2, [lr, #0x580]         @ 02242D84 80259ee5
    cmp      r2, ip                   @ 02242D88 0c0052e1
    beq      loc_02242DB0             @ 02242D8C 0700000a
    ldr      r2, [lr, #0x594]         @ 02242D90 94259ee5
    lsl      r2, r2, #0x10            @ 02242D94 0228a0e1
    cmp      r0, r2, asr #16          @ 02242D98 420850e1
    asr      r2, r2, #0x10            @ 02242D9C 4228a0e1
    movgt    r0, r2                   @ 02242DA0 0200a0c1
    add      r2, r5, #1               @ 02242DA4 012085e2
    lsl      r2, r2, #0x10            @ 02242DA8 0228a0e1
    asr      r5, r2, #0x10            @ 02242DAC 4258a0e1
loc_02242DB0:
    add      r2, r4, #1               @ 02242DB0 012084e2
    lsl      r2, r2, #0x10            @ 02242DB4 0228a0e1
    asr      r4, r2, #0x10            @ 02242DB8 4248a0e1
    cmp      r4, #6                   @ 02242DBC 060054e3
    blt      sub_02242D80             @ 02242DC0 eeffffba
    cmp      r5, #0                   @ 02242DC4 000055e3
    moveq    r0, #0                   @ 02242DC8 0000a003
    pop      {r3, r4, r5, pc}         @ 02242DCC 3880bde8
    .word    0x0225F900          @ 02242DD0

@ ======================================================================
@ sub_02242DD4  [arm]  addr=0x02242DD4 size=0x26C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02242DD4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02242DD4 f04f2de9
    sub      sp, sp, #0x34            @ 02242DD8 34d04de2
    ldr      r4, [pc, #0x254]         @ 02242DDC 54429fe5 | ptr 0x0225F0CC
    mov      sl, r0                   @ 02242DE0 00a0a0e1
    ldm      r4!, {r0, r1, r2, r3}    @ 02242DE4 0f00b4e8
    add      r5, sp, #0               @ 02242DE8 00508de2
    stm      r5!, {r0, r1, r2, r3}    @ 02242DEC 0f00a5e8
    ldm      r4!, {r0, r1, r2, r3}    @ 02242DF0 0f00b4e8
    stm      r5!, {r0, r1, r2, r3}    @ 02242DF4 0f00a5e8
    ldm      r4!, {r0, r1, r2, r3}    @ 02242DF8 0f00b4e8
    stm      r5!, {r0, r1, r2, r3}    @ 02242DFC 0f00a5e8
    ldr      r0, [r4]                 @ 02242E00 000094e5
    mov      r4, #0x34                @ 02242E04 3440a0e3
    mul      r8, sl, r4               @ 02242E08 9a0408e0
    ldr      fp, [pc, #0x228]         @ 02242E0C 28b29fe5
    str      r0, [r5]                 @ 02242E10 000085e5
    ldr      r0, [fp]                 @ 02242E14 00009be5
    cmp      sl, #6                   @ 02242E18 06005ae3
    add      r1, r0, r8               @ 02242E1C 081080e0
    add      r1, r1, #0x500           @ 02242E20 051c81e2
    bne      loc_02242E44             @ 02242E24 0600001a
    ldrsh    r1, [r1, #0x98]          @ 02242E28 f819d1e1
    cmp      r1, #6                   @ 02242E2C 060051e3
    sublt    r5, r4, #0x54            @ 02242E30 545044b2
    sublt    r6, r4, #0x44            @ 02242E34 446044b2
    subge    r5, r4, #0x4c            @ 02242E38 4c5044a2
    subge    r6, r4, #0x44            @ 02242E3C 446044a2
    b        loc_02242E5C             @ 02242E40 050000ea
loc_02242E44:
    ldrsh    r1, [r1, #0x98]          @ 02242E44 f819d1e1
    cmp      r1, #6                   @ 02242E48 060051e3
    sublt    r5, r4, #0x54            @ 02242E4C 545044b2
    sublt    r6, r4, #0x4c            @ 02242E50 4c6044b2
    subge    r5, r4, #0x4c            @ 02242E54 4c5044a2
    movge    r6, r5                   @ 02242E58 0560a0a1
loc_02242E5C:
    add      r1, r0, sl, lsl #1       @ 02242E5C 8a1080e0
    add      r1, r1, #0x600           @ 02242E60 061c81e2
    ldrsh    r1, [r1, #0xec]          @ 02242E64 fc1ed1e1
    lsl      r2, sl, #1               @ 02242E68 8a20a0e1
    mul      sb, sl, r4               @ 02242E6C 9a0409e0
    cmp      r1, #0                   @ 02242E70 000051e3
    addne    r0, r0, #0x2ec           @ 02242E74 bb0f8012
    addne    r1, r0, #0x400           @ 02242E78 011b8012
    ldrshne  r0, [r1, r2]             @ 02242E7C f2009111
    subne    r0, r0, #1               @ 02242E80 01004012
    strhne   r0, [r1, r2]             @ 02242E84 b2008111
    ldr      r1, [fp]                 @ 02242E88 00109be5
    add      r0, r1, sl, lsl #1       @ 02242E8C 8a0081e0
    add      r0, r0, #0x600           @ 02242E90 060c80e2
    ldrsh    r7, [r0, #0xec]          @ 02242E94 fc7ed0e1
    add      r0, sp, #0               @ 02242E98 00008de2
    add      r2, r1, sb               @ 02242E9C 092081e0
    add      r3, r1, #0x580           @ 02242EA0 163d81e2
    ldr      r1, [r2, #0x590]         @ 02242EA4 901592e5
    ldr      r7, [r0, r7, lsl #2]     @ 02242EA8 077190e7
    ldr      r2, [r2, #0x594]         @ 02242EAC 942592e5
    add      r0, r3, sb               @ 02242EB0 090083e0
    add      r1, r7, r1               @ 02242EB4 011087e0
    bl       sub_020CA8EC             @ 02242EB8 8b1efaeb
    ldr      r0, [fp]                 @ 02242EBC 00009be5
    add      r2, r0, sb               @ 02242EC0 092080e0
    ldr      r1, [r2, #0x590]         @ 02242EC4 901592e5
    add      r0, r0, #0x184           @ 02242EC8 610f80e2
    ldr      r2, [r2, #0x594]         @ 02242ECC 942592e5
    add      r0, r0, #0x400           @ 02242ED0 010b80e2
    add      r0, r0, sb               @ 02242ED4 090080e0
    add      r1, r7, r1               @ 02242ED8 011087e0
    sub      r2, r2, #0x10            @ 02242EDC 102042e2
    bl       sub_020CA8EC             @ 02242EE0 811efaeb
    ldr      r1, [fp]                 @ 02242EE4 00109be5
    add      r0, r1, #0x188           @ 02242EE8 620f81e2
    add      r2, r1, sb               @ 02242EEC 092081e0
    ldr      r1, [r2, #0x590]         @ 02242EF0 901592e5
    ldr      r2, [r2, #0x594]         @ 02242EF4 942592e5
    add      r0, r0, #0x400           @ 02242EF8 010b80e2
    add      r1, r1, #0x10            @ 02242EFC 101081e2
    add      r0, r0, sb               @ 02242F00 090080e0
    add      r1, r7, r1               @ 02242F04 011087e0
    sub      r2, r2, #0x20            @ 02242F08 202042e2
    bl       sub_020CA8EC             @ 02242F0C 761efaeb
    ldr      r2, [fp]                 @ 02242F10 00209be5
    sub      r1, r4, #0x35            @ 02242F14 351044e2
    add      r0, r2, sb               @ 02242F18 090082e0
    ldr      r0, [r0, #0x578]         @ 02242F1C 780590e5
    cmp      r0, r1                   @ 02242F20 010050e1
    beq      loc_02242F44             @ 02242F24 0600000a
    mla      r2, sl, r4, r2           @ 02242F28 9a2422e0
    ldr      r1, [r2, #0x590]         @ 02242F2C 901592e5
    ldr      r2, [r2, #0x594]         @ 02242F30 942592e5
    add      r1, r1, #0x40            @ 02242F34 401081e2
    add      r1, r7, r1               @ 02242F38 011087e0
    add      r2, r5, r2               @ 02242F3C 022085e0
    bl       sub_0209ADD4             @ 02242F40 a35ff9eb
loc_02242F44:
    ldr      r5, [pc, #0xf0]          @ 02242F44 f0509fe5
    mov      r4, #0x34                @ 02242F48 3440a0e3
    ldr      r2, [r5]                 @ 02242F4C 002095e5
    add      r1, r2, r8               @ 02242F50 081082e0
    add      r0, r1, #0x500           @ 02242F54 050c81e2
    ldrsh    r0, [r0, #0x98]          @ 02242F58 f809d0e1
    cmp      r0, #6                   @ 02242F5C 060050e3
    bge      loc_02242F8C             @ 02242F60 090000aa
    ldr      r0, [r1, #0x57c]         @ 02242F64 7c0591e5
    cmn      r0, #1                   @ 02242F68 010070e3
    beq      loc_02242F8C             @ 02242F6C 0600000a
    mla      r2, sl, r4, r2           @ 02242F70 9a2422e0
    ldr      r1, [r2, #0x590]         @ 02242F74 901592e5
    ldr      r2, [r2, #0x594]         @ 02242F78 942592e5
    add      r1, r1, #0x40            @ 02242F7C 401081e2
    add      r1, r7, r1               @ 02242F80 011087e0
    add      r2, r6, r2               @ 02242F84 022086e0
    bl       sub_0209ADD4             @ 02242F88 915ff9eb
loc_02242F8C:
    ldr      r1, [r5]                 @ 02242F8C 001095e5
    add      r0, r1, r8               @ 02242F90 080081e0
    ldr      r0, [r0, #0x568]         @ 02242F94 680590e5
    cmn      r0, #1                   @ 02242F98 010070e3
    cmpne    sl, #6                   @ 02242F9C 06005a13
    beq      loc_02242FC0             @ 02242FA0 0600000a
    mla      r2, sl, r4, r1           @ 02242FA4 9a1422e0
    ldr      r1, [r2, #0x590]         @ 02242FA8 901592e5
    ldr      r2, [r2, #0x594]         @ 02242FAC 942592e5
    add      r1, r1, #0x20            @ 02242FB0 201081e2
    add      r1, r7, r1               @ 02242FB4 011087e0
    sub      r2, r2, #0x10            @ 02242FB8 102042e2
    bl       sub_0208D814             @ 02242FBC 142af9eb
loc_02242FC0:
    cmp      sl, #6                   @ 02242FC0 06005ae3
    addne    sp, sp, #0x34            @ 02242FC4 34d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02242FC8 f08fbd18
    ldr      r1, [r5]                 @ 02242FCC 001095e5
    add      r0, r1, r8               @ 02242FD0 080081e0
    ldr      r0, [r0, #0x56c]         @ 02242FD4 6c0590e5
    cmn      r0, #1                   @ 02242FD8 010070e3
    beq      loc_02242FFC             @ 02242FDC 0600000a
    mla      r2, sl, r4, r1           @ 02242FE0 9a1422e0
    ldr      r1, [r2, #0x590]         @ 02242FE4 901592e5
    ldr      r2, [r2, #0x594]         @ 02242FE8 942592e5
    add      r1, r1, #0x36            @ 02242FEC 361081e2
    add      r1, r7, r1               @ 02242FF0 011087e0
    sub      r2, r2, #0x18            @ 02242FF4 182042e2
    bl       sub_0208D814             @ 02242FF8 052af9eb
loc_02242FFC:
    ldr      r1, [r5]                 @ 02242FFC 001095e5
    add      r0, r1, r8               @ 02243000 080081e0
    ldr      r0, [r0, #0x570]         @ 02243004 700590e5
    cmn      r0, #1                   @ 02243008 010070e3
    addeq    sp, sp, #0x34            @ 0224300C 34d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02243010 f08fbd08
    mla      r2, sl, r4, r1           @ 02243014 9a1422e0
    ldr      r1, [r2, #0x590]         @ 02243018 901592e5
    ldr      r2, [r2, #0x594]         @ 0224301C 942592e5
    add      r1, r1, #0x36            @ 02243020 361081e2
    add      r1, r7, r1               @ 02243024 011087e0
    sub      r2, r2, #8               @ 02243028 082042e2
    bl       sub_0208D814             @ 0224302C f829f9eb
    add      sp, sp, #0x34            @ 02243030 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02243034 f08fbde8
    .word    0x0225F0CC          @ 02243038
    .word    0x0225F900          @ 0224303C

@ ======================================================================
@ battle_draw_stat_pair  [arm]  addr=0x02243040 size=0x4D4  category=unknown
@   - References strings: "%4d %4d"
@   - Uses multiply instructions
@   - Calls: sub_0223E8BC, sub_0223F0E0, sub_0223F138, sub_0223F09C
@   - Called from 2 known site(s)
@ ======================================================================
battle_draw_stat_pair:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02243040 f8432de9
    sub      sp, sp, #0x38            @ 02243044 38d04de2
    ldr      r6, [pc, #0x488]         @ 02243048 88649fe5
    mvn      r7, #0                   @ 0224304C 0070e0e3
    ldr      r1, [r6]                 @ 02243050 001096e5
    mov      r5, #1                   @ 02243054 0150a0e3
    ldr      r0, [r1, #0x544]         @ 02243058 440591e5
    mov      r4, #0                   @ 0224305C 0040a0e3
    cmp      r0, r7                   @ 02243060 070050e1
    bne      loc_022430C8             @ 02243064 1700001a
    sub      r0, r7, #0x67            @ 02243068 670047e2
    str      r0, [r1, #0x550]         @ 0224306C 500581e5
    ldr      r0, [r6]                 @ 02243070 000096e5
    mov      r1, #0xc0                @ 02243074 c010a0e3
    str      r1, [r0, #0x554]         @ 02243078 541580e5
    ldr      r1, [r6]                 @ 0224307C 001096e5
    add      r8, sp, #0x14            @ 02243080 14808de2
    ldr      r0, [r1, #0x550]         @ 02243084 500591e5
    mov      r3, r4                   @ 02243088 0430a0e1
    str      r0, [sp]                 @ 0224308C 00008de5
    ldr      r1, [r1, #0x554]         @ 02243090 541591e5
    mov      r0, r8                   @ 02243094 0800a0e1
    str      r1, [sp, #4]             @ 02243098 04108de5
    mov      r1, r5                   @ 0224309C 0510a0e1
    mov      r2, #0x22                @ 022430A0 2220a0e3
    bl       sub_020CA7AC             @ 022430A4 c01dfaeb
    stm      sp, {r4, r8}             @ 022430A8 10018de8
    ldr      r0, [r6]                 @ 022430AC 000096e5
    ldr      r1, [pc, #0x424]         @ 022430B0 24149fe5
    add      r0, r0, #0x144           @ 022430B4 510f80e2
    mov      r2, r4                   @ 022430B8 0420a0e1
    add      r0, r0, #0x400           @ 022430BC 010b80e2
    mov      r3, #4                   @ 022430C0 0430a0e3
    bl       sub_020CA7D4             @ 022430C4 c21dfaeb
loc_022430C8:
    ldr      r1, [r6]                 @ 022430C8 001096e5
    ldr      r0, [r1, #0x6b8]         @ 022430CC b80691e5
    cmp      r0, r7                   @ 022430D0 070050e1
    addne    sp, sp, #0x38            @ 022430D4 38d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 022430D8 f883bd18
    ldr      r0, [r1, #0x6c8]         @ 022430DC c80691e5
    add      r7, sp, #0x14            @ 022430E0 14708de2
    str      r0, [sp]                 @ 022430E4 00008de5
    ldr      r1, [r1, #0x6cc]         @ 022430E8 cc1691e5
    mov      r0, r7                   @ 022430EC 0700a0e1
    str      r1, [sp, #4]             @ 022430F0 04108de5
    mov      r2, r5                   @ 022430F4 0520a0e1
    mov      r3, r4                   @ 022430F8 0430a0e1
    mov      r1, #0x21                @ 022430FC 2110a0e3
    bl       sub_020CA7AC             @ 02243100 a91dfaeb
    ldr      r1, [r6]                 @ 02243104 001096e5
    add      r0, r1, #0x600           @ 02243108 060c81e2
    ldrsh    r0, [r0, #0xd0]          @ 0224310C f00dd0e1
    cmp      r0, #6                   @ 02243110 060050e3
    add      r0, r1, #0x2b8           @ 02243114 ae0f81e2
    bge      loc_02243124             @ 02243118 010000aa
    ldr      r1, [pc, #0x3bc]         @ 0224311C bc139fe5
    b        loc_02243128             @ 02243120 000000ea
loc_02243124:
    ldr      r1, [pc, #0x3b8]         @ 02243124 b8139fe5
loc_02243128:
    mov      r2, r4                   @ 02243128 0420a0e1
    mov      r3, r5                   @ 0224312C 0530a0e1
    add      r0, r0, #0x400           @ 02243130 010b80e2
    stm      sp, {r4, r7}             @ 02243134 90008de8
    bl       sub_020CA7D4             @ 02243138 a51dfaeb
    ldr      r7, [r6]                 @ 0224313C 007096e5
    ldr      r1, [pc, #0x3a0]         @ 02243140 a0139fe5
    add      r0, r7, #0x600           @ 02243144 060c87e2
    ldrsh    r0, [r0, #0xd0]          @ 02243148 f00dd0e1
    mov      r5, #0x114               @ 0224314C 455fa0e3
    smlabb   r0, r0, r5, r1           @ 02243150 801500e1
    bl       sub_0223E8BC             @ 02243154 d8edffeb
    ldr      r1, [r7, #0x6c8]         @ 02243158 c81697e5
    mov      r8, #0x20                @ 0224315C 2080a0e3
    str      r1, [sp]                 @ 02243160 00108de5
    ldr      r1, [r7, #0x6cc]         @ 02243164 cc1697e5
    mov      r7, #1                   @ 02243168 0170a0e3
    sub      r2, r1, #0x10            @ 0224316C 102041e2
    str      r2, [sp, #4]             @ 02243170 04208de5
    add      sb, sp, #0x14            @ 02243174 14908de2
    mov      r3, r0                   @ 02243178 0030a0e1
    mov      r0, sb                   @ 0224317C 0900a0e1
    mov      r1, r8                   @ 02243180 0810a0e1
    mov      r2, r7                   @ 02243184 0720a0e1
    bl       sub_020CA7AC             @ 02243188 871dfaeb
    stm      sp, {r4, sb}             @ 0224318C 10028de8
    ldr      r0, [r6]                 @ 02243190 000096e5
    ldr      r1, [pc, #0x350]         @ 02243194 50139fe5
    add      r0, r0, #0x2bc           @ 02243198 af0f80e2
    add      r0, r0, #0x400           @ 0224319C 010b80e2
    mov      r2, r4                   @ 022431A0 0420a0e1
    mov      r3, r4                   @ 022431A4 0430a0e1
    bl       sub_020CA7D4             @ 022431A8 891dfaeb
    mov      r1, r8                   @ 022431AC 0810a0e1
    ldr      r8, [r6]                 @ 022431B0 008096e5
    mov      r0, sb                   @ 022431B4 0900a0e1
    ldr      r3, [r8, #0x6c8]         @ 022431B8 c83698e5
    mov      r2, r7                   @ 022431BC 0720a0e1
    str      r3, [sp]                 @ 022431C0 00308de5
    ldr      r8, [r8, #0x6cc]         @ 022431C4 cc8698e5
    mov      r3, r4                   @ 022431C8 0430a0e1
    sub      r8, r8, #0x10            @ 022431CC 108048e2
    str      r8, [sp, #4]             @ 022431D0 04808de5
    bl       sub_020CA7AC             @ 022431D4 741dfaeb
    ldr      r3, [r6]                 @ 022431D8 003096e5
    rsb      r2, r7, #0x10000         @ 022431DC 012867e2
    add      r0, r3, #0x600           @ 022431E0 060c83e2
    ldrsh    r1, [r0, #0xd0]          @ 022431E4 f01dd0e1
    ldr      r0, [pc, #0x300]         @ 022431E8 00039fe5
    smulbb   r1, r1, r5               @ 022431EC 810561e1
    ldrh     r1, [r0, r1]             @ 022431F0 b11090e1
    cmp      r1, r2                   @ 022431F4 020051e1
    beq      loc_02243210             @ 022431F8 0400000a
    add      r0, r3, #0x6c0           @ 022431FC 1b0d83e2
    mov      r2, r4                   @ 02243200 0420a0e1
    mov      r3, #5                   @ 02243204 0530a0e3
    stm      sp, {r4, sb}             @ 02243208 10028de8
    bl       sub_020CA7D4             @ 0224320C 701dfaeb
loc_02243210:
    ldr      r5, [pc, #0x2c0]         @ 02243210 c0529fe5
    mov      r7, #0                   @ 02243214 0070a0e3
    ldr      r1, [r5]                 @ 02243218 001095e5
    mov      r6, #4                   @ 0224321C 0460a0e3
    add      r0, r1, #0x600           @ 02243220 060c81e2
    ldr      r2, [r1, #0x6cc]         @ 02243224 cc2691e5
    ldrsh    r3, [r0, #0xd0]          @ 02243228 f03dd0e1
    sub      r0, r2, #0x20            @ 0224322C 200042e2
    mov      r4, #0x114               @ 02243230 454fa0e3
    str      r0, [sp]                 @ 02243234 00008de5
    mov      sb, #0x1f                @ 02243238 1f90a0e3
    str      sb, [sp, #4]             @ 0224323C 04908de5
    mov      r8, #1                   @ 02243240 0180a0e3
    smulbb   r3, r3, r4               @ 02243244 830463e1
    ldr      r0, [pc, #0x2a4]         @ 02243248 a4029fe5
    str      r8, [sp, #8]             @ 0224324C 08808de5
    ldr      r2, [r0, r3]             @ 02243250 032090e7
    ldr      r0, [pc, #0x29c]         @ 02243254 9c029fe5
    str      r2, [sp, #0xc]           @ 02243258 0c208de5
    ldr      r2, [r0, r3]             @ 0224325C 032090e7
    mov      r0, r7                   @ 02243260 0700a0e1
    str      r2, [sp, #0x10]          @ 02243264 10208de5
    ldr      r3, [r1, #0x6c8]         @ 02243268 c83691e5
    mov      r1, r7                   @ 0224326C 0710a0e1
    mov      r2, r6                   @ 02243270 0620a0e1
    add      r3, r3, #0x40            @ 02243274 403083e2
    bl       sub_0223F0E0             @ 02243278 98efffeb
    ldr      r1, [r5]                 @ 0224327C 001095e5
    str      r0, [r1, #0x6b0]         @ 02243280 b00681e5
    ldr      r3, [r5]                 @ 02243284 003095e5
    add      r0, r3, #0x600           @ 02243288 060c83e2
    ldrsh    r1, [r0, #0xd0]          @ 0224328C f01dd0e1
    cmp      r1, #6                   @ 02243290 060051e3
    bge      loc_022432E4             @ 02243294 120000aa
    ldr      r0, [r3, #0x6cc]         @ 02243298 cc0693e5
    smulbb   r4, r1, r4               @ 0224329C 810464e1
    sub      r0, r0, #0x10            @ 022432A0 100040e2
    stm      sp, {r0, sb}             @ 022432A4 01028de8
    ldr      r0, [pc, #0x24c]         @ 022432A8 4c029fe5
    str      r8, [sp, #8]             @ 022432AC 08808de5
    ldrsh    r2, [r0, r4]             @ 022432B0 f42090e1
    ldr      r1, [pc, #0x244]         @ 022432B4 44129fe5
    mov      r0, r7                   @ 022432B8 0700a0e1
    str      r2, [sp, #0xc]           @ 022432BC 0c208de5
    ldrsh    r4, [r1, r4]             @ 022432C0 f44091e1
    mov      r1, r8                   @ 022432C4 0810a0e1
    mov      r2, r6                   @ 022432C8 0620a0e1
    str      r4, [sp, #0x10]          @ 022432CC 10408de5
    ldr      r3, [r3, #0x6c8]         @ 022432D0 c83693e5
    add      r3, r3, #0x40            @ 022432D4 403083e2
    bl       sub_0223F0E0             @ 022432D8 80efffeb
    ldr      r1, [r5]                 @ 022432DC 001095e5
    str      r0, [r1, #0x6b4]         @ 022432E0 b40681e5
loc_022432E4:
    ldr      r6, [pc, #0x1ec]         @ 022432E4 ec619fe5
    mvn      r5, #0                   @ 022432E8 0050e0e3
    ldr      r1, [r6]                 @ 022432EC 001096e5
    mov      r4, #0x114               @ 022432F0 454fa0e3
    ldr      r0, [r1, #0x6a0]         @ 022432F4 a00691e5
    mov      r8, #1                   @ 022432F8 0180a0e3
    cmp      r0, r5                   @ 022432FC 050050e1
    mov      r7, #0                   @ 02243300 0070a0e3
    bne      loc_022433C0             @ 02243304 2d00001a
    ldr      r0, [r1, #0x6c8]         @ 02243308 c80691e5
    mov      sb, #0x1f                @ 0224330C 1f90a0e3
    add      r0, r0, #0x40            @ 02243310 400080e2
    str      r0, [sp]                 @ 02243314 00008de5
    ldr      r0, [r1, #0x6cc]         @ 02243318 cc0691e5
    mov      r1, r8                   @ 0224331C 0810a0e1
    str      r0, [sp, #4]             @ 02243320 04008de5
    str      sb, [sp, #8]             @ 02243324 08908de5
    mov      r0, r7                   @ 02243328 0700a0e1
    str      r8, [sp, #0xc]           @ 0224332C 0c808de5
    mov      r2, #2                   @ 02243330 0220a0e3
    mov      r3, #4                   @ 02243334 0430a0e3
    bl       sub_0223F138             @ 02243338 7eefffeb
    ldr      r1, [r6]                 @ 0224333C 001096e5
    str      r0, [r1, #0x6a0]         @ 02243340 a00681e5
    ldr      r0, [r6]                 @ 02243344 000096e5
    add      r0, r0, #0x600           @ 02243348 060c80e2
    ldrsh    r0, [r0, #0xd0]          @ 0224334C f00dd0e1
    bl       sub_0223F09C             @ 02243350 51efffeb
    mov      r1, r0                   @ 02243354 0010a0e1
    ldr      r0, [r6]                 @ 02243358 000096e5
    ldr      r0, [r0, #0x6a0]         @ 0224335C a00690e5
    bl       sub_0208D950             @ 02243360 7a29f9eb
    mov      r0, r7                   @ 02243364 0700a0e1
    ldr      r7, [r6]                 @ 02243368 007096e5
    mov      r1, r8                   @ 0224336C 0810a0e1
    ldr      r3, [r7, #0x6c8]         @ 02243370 c83697e5
    mov      r2, r8                   @ 02243374 0820a0e1
    add      r3, r3, #0x40            @ 02243378 403083e2
    str      r3, [sp]                 @ 0224337C 00308de5
    ldr      r7, [r7, #0x6cc]         @ 02243380 cc7697e5
    mov      r3, #3                   @ 02243384 0330a0e3
    stmib    sp, {r7, sb}             @ 02243388 80028de9
    str      r8, [sp, #0xc]           @ 0224338C 0c808de5
    bl       sub_0223F138             @ 02243390 68efffeb
    ldr      r2, [r6]                 @ 02243394 002096e5
    ldr      r1, [pc, #0x164]         @ 02243398 64119fe5 | ptr 0x0225F3C4
    str      r0, [r2, #0x6ac]         @ 0224339C ac0682e5
    ldr      r2, [r6]                 @ 022433A0 002096e5
    ldr      r0, [r2, #0x6ac]         @ 022433A4 ac0692e5
    add      r2, r2, #0x600           @ 022433A8 062c82e2
    ldrsh    r3, [r2, #0xd0]          @ 022433AC f03dd2e1
    ldr      r2, [pc, #0x150]         @ 022433B0 50219fe5
    smulbb   r3, r3, r4               @ 022433B4 830463e1
    ldrb     r2, [r2, r3]             @ 022433B8 0320d2e7
    bl       sub_0208D8E0             @ 022433BC 4729f9eb
loc_022433C0:
    ldr      r2, [r6]                 @ 022433C0 002096e5
    add      r0, r2, #0x600           @ 022433C4 060c82e2
    ldrsh    r0, [r0, #0xd0]          @ 022433C8 f00dd0e1
    cmp      r0, #6                   @ 022433CC 060050e3
    addge    sp, sp, #0x38            @ 022433D0 38d08da2
    popge    {r3, r4, r5, r6, r7, r8, sb, pc} @ 022433D4 f883bda8
    ldr      r0, [r2, #0x6a4]         @ 022433D8 a40692e5
    cmp      r0, r5                   @ 022433DC 050050e1
    bne      loc_02243450             @ 022433E0 1a00001a
    ldr      r1, [r2, #0x6c8]         @ 022433E4 c81692e5
    mov      r0, #0                   @ 022433E8 0000a0e3
    add      r1, r1, #0x36            @ 022433EC 361081e2
    str      r1, [sp]                 @ 022433F0 00108de5
    ldr      r2, [r2, #0x6cc]         @ 022433F4 cc2692e5
    mov      r1, #0x1f                @ 022433F8 1f10a0e3
    sub      r2, r2, #0x18            @ 022433FC 182042e2
    str      r2, [sp, #4]             @ 02243400 04208de5
    str      r1, [sp, #8]             @ 02243404 08108de5
    mov      r3, #1                   @ 02243408 0130a0e3
    mov      r1, r0                   @ 0224340C 0010a0e1
    mov      r2, r0                   @ 02243410 0020a0e1
    str      r3, [sp, #0xc]           @ 02243414 0c308de5
    bl       sub_0223F138             @ 02243418 46efffeb
    ldr      r1, [r6]                 @ 0224341C 001096e5
    ldr      r2, [pc, #0xcc]          @ 02243420 cc209fe5
    str      r0, [r1, #0x6a4]         @ 02243424 a40681e5
    ldr      r7, [r6]                 @ 02243428 007096e5
    ldr      r1, [pc, #0xc4]          @ 0224342C c4109fe5
    add      r0, r7, #0x600           @ 02243430 060c87e2
    ldrsh    r3, [r0, #0xd0]          @ 02243434 f03dd0e1
    ldr      r0, [r7, #0x6a4]         @ 02243438 a40697e5
    smulbb   r3, r3, r4               @ 0224343C 830463e1
    ldr      r2, [r2, r3]             @ 02243440 032092e7
    ldr      r3, [r1, r3]             @ 02243444 033091e7
    ldr      r1, [pc, #0xbc]          @ 02243448 bc109fe5 | string "%4d %4d"
    bl       sub_0208D8E0             @ 0224344C 2329f9eb
loc_02243450:
    ldr      r2, [r6]                 @ 02243450 002096e5
    ldr      r0, [r2, #0x6a8]         @ 02243454 a80692e5
    cmp      r0, r5                   @ 02243458 050050e1
    addne    sp, sp, #0x38            @ 0224345C 38d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02243460 f883bd18
    ldr      r1, [r2, #0x6c8]         @ 02243464 c81692e5
    mov      r0, #0                   @ 02243468 0000a0e3
    add      r1, r1, #0x36            @ 0224346C 361081e2
    str      r1, [sp]                 @ 02243470 00108de5
    ldr      r2, [r2, #0x6cc]         @ 02243474 cc2692e5
    mov      r1, #0x1f                @ 02243478 1f10a0e3
    sub      r2, r2, #8               @ 0224347C 082042e2
    str      r2, [sp, #4]             @ 02243480 04208de5
    str      r1, [sp, #8]             @ 02243484 08108de5
    mov      r3, #1                   @ 02243488 0130a0e3
    mov      r1, r0                   @ 0224348C 0010a0e1
    mov      r2, r0                   @ 02243490 0020a0e1
    str      r3, [sp, #0xc]           @ 02243494 0c308de5
    bl       sub_0223F138             @ 02243498 26efffeb
    ldr      r1, [r6]                 @ 0224349C 001096e5
    ldr      r2, [pc, #0x54]          @ 022434A0 54209fe5
    str      r0, [r1, #0x6a8]         @ 022434A4 a80681e5
    ldr      r5, [r6]                 @ 022434A8 005096e5
    ldr      r1, [pc, #0x4c]          @ 022434AC 4c109fe5
    add      r0, r5, #0x600           @ 022434B0 060c85e2
    ldrsh    r3, [r0, #0xd0]          @ 022434B4 f03dd0e1
    ldr      r0, [r5, #0x6a8]         @ 022434B8 a80695e5
    smulbb   r3, r3, r4               @ 022434BC 830463e1
    ldrsh    r2, [r2, r3]             @ 022434C0 f32092e1
    ldrsh    r3, [r1, r3]             @ 022434C4 f33091e1
    ldr      r1, [pc, #0x40]          @ 022434C8 40109fe5 | string "%4d %4d"
    bl       sub_0208D8E0             @ 022434CC 0329f9eb
    add      sp, sp, #0x38            @ 022434D0 38d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 022434D4 f883bde8
    .word    0x0225F900          @ 022434D8
    .word    0x000006D4          @ 022434DC
    .word    0x000006C3          @ 022434E0
    .word    0x000006C4          @ 022434E4
    .word    0x0225FB7C          @ 022434E8
    .word    0x000006C7          @ 022434EC
    .word    0x0225FBA6          @ 022434F0
    .word    0x0225FBB0          @ 022434F4
    .word    0x0225FBB4          @ 022434F8
    .word    0x0225FBB8          @ 022434FC
    .word    0x0225FBBA          @ 02243500
    .word    0x0225F3C4          @ 02243504
    .word    0x0225FBEC          @ 02243508
    .word    0x0225F3C8          @ 0224350C | ptr to string "%4d %4d"
    .word    0x0225F3D0          @ 02243510 | ptr to string "%4d %4d"

@ ======================================================================
@ sub_02243514  [arm]  addr=0x02243514 size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02243514:
    .arm
    push     {r3, r4, r5, lr}         @ 02243514 38402de9
    ldr      r4, [pc, #0x94]          @ 02243518 94409fe5
    ldr      r0, [r4]                 @ 0224351C 000094e5
    add      r0, r0, #0x2b8           @ 02243520 ae0f80e2
    add      r0, r0, #0x400           @ 02243524 010b80e2
    bl       sub_020CA8C8             @ 02243528 e61cfaeb
    ldr      r0, [r4]                 @ 0224352C 000094e5
    add      r0, r0, #0x2bc           @ 02243530 af0f80e2
    add      r0, r0, #0x400           @ 02243534 010b80e2
    bl       sub_020CA8C8             @ 02243538 e21cfaeb
    ldr      r0, [r4]                 @ 0224353C 000094e5
    add      r0, r0, #0x6c0           @ 02243540 1b0d80e2
    bl       sub_020CA8C8             @ 02243544 df1cfaeb
    ldr      r0, [r4]                 @ 02243548 000094e5
    add      r0, r0, #0x6b0           @ 0224354C 6b0e80e2
    bl       sub_020CA9B0             @ 02243550 161dfaeb
    ldr      r0, [r4]                 @ 02243554 000094e5
    add      r0, r0, #0x2b4           @ 02243558 ad0f80e2
    add      r0, r0, #0x400           @ 0224355C 010b80e2
    bl       sub_020CA9B0             @ 02243560 121dfaeb
    mov      r5, #0                   @ 02243564 0050a0e3

@ ======================================================================
@ sub_02243568  [arm]  addr=0x02243568 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02243568
@   - Called from 1 known site(s)
@ ======================================================================
sub_02243568:
    .arm
    ldr      r0, [r4]                 @ 02243568 000094e5
    add      r0, r0, #0x6a0           @ 0224356C 6a0e80e2
    add      r0, r0, r5, lsl #2       @ 02243570 050180e0
    bl       sub_020CA9D4             @ 02243574 161dfaeb
    add      r0, r5, #1               @ 02243578 010085e2
    lsl      r0, r0, #0x10            @ 0224357C 0008a0e1
    asr      r5, r0, #0x10            @ 02243580 4058a0e1
    cmp      r5, #4                   @ 02243584 040055e3
    blt      sub_02243568             @ 02243588 f6ffffba
    ldr      r4, [pc, #0x20]          @ 0224358C 20409fe5
    ldr      r0, [r4]                 @ 02243590 000094e5
    add      r0, r0, #0x144           @ 02243594 510f80e2
    add      r0, r0, #0x400           @ 02243598 010b80e2
    bl       sub_020CA8C8             @ 0224359C c91cfaeb
    ldr      r0, [r4]                 @ 022435A0 000094e5
    add      r0, r0, #0x148           @ 022435A4 520f80e2
    add      r0, r0, #0x400           @ 022435A8 010b80e2
    bl       sub_020CA8C8             @ 022435AC c51cfaeb
    pop      {r3, r4, r5, pc}         @ 022435B0 3880bde8
    .word    0x0225F900          @ 022435B4

@ ======================================================================
@ sub_022435B8  [arm]  addr=0x022435B8 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242BEC
@   - Called from 1 known site(s)
@ ======================================================================
sub_022435B8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 022435B8 f84f2de9
    sub      sp, sp, #0x40            @ 022435BC 40d04de2
    ldr      r7, [pc, #0x978]         @ 022435C0 78799fe5 | ptr 0x0225F0B8
    ldr      r6, [pc, #0x978]         @ 022435C4 78699fe5
    ldm      r7!, {r0, r1, r2, r3}    @ 022435C8 0f00b7e8
    add      r5, sp, #8               @ 022435CC 08508de2
    stm      r5!, {r0, r1, r2, r3}    @ 022435D0 0f00a5e8
    ldr      r4, [r6]                 @ 022435D4 004096e5
    ldr      r1, [r7]                 @ 022435D8 001097e5
    add      r0, r4, #0x600           @ 022435DC 060c84e2
    str      r1, [r5]                 @ 022435E0 001085e5
    mov      sb, #0                   @ 022435E4 0090a0e3
    strh     sb, [r0, #0xfa]          @ 022435E8 ba9fc0e1
    bl       sub_02242BEC             @ 022435EC 7efdffeb
    ldr      r1, [r6]                 @ 022435F0 001096e5
    ldr      r8, [pc, #0x94c]         @ 022435F4 4c899fe5
    ldr      r0, [r1]                 @ 022435F8 000091e5
    mov      sl, #0x114               @ 022435FC 45afa0e3
    add      r0, r0, #1               @ 02243600 010080e2
    str      r0, [r1]                 @ 02243604 000081e5
    mov      r4, #0x34                @ 02243608 3440a0e3

@ ======================================================================
@ sub_0224360C  [arm]  addr=0x0224360C size=0x9C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0223E8BC, sub_0224360C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224360C:
    .arm
    smulbb   r5, sb, r4               @ 0224360C 890465e1
    ldr      r1, [r6]                 @ 02243610 001096e5
    add      r2, r1, r5               @ 02243614 052081e0
    ldr      r0, [r2, #0x58c]         @ 02243618 8c0592e5
    cmp      r0, #0                   @ 0224361C 000050e3
    beq      loc_02243678             @ 02243620 1400000a
    add      r0, r2, #0x500           @ 02243624 050c82e2
    ldrsh    r0, [r0, #0x98]          @ 02243628 f809d0e1
    smlabb   r0, r0, sl, r8           @ 0224362C 808a00e1
    ldrsb    r2, [r0, #0x78]          @ 02243630 d827d0e1
    cmp      r2, #0                   @ 02243634 000052e3
    beq      loc_0224365C             @ 02243638 0700000a
    ldr      r2, [r1]                 @ 0224363C 002091e5
    tst      r2, #0x10                @ 02243640 100012e3
    beq      loc_02243658             @ 02243644 0300000a
    add      r0, r1, #0x184           @ 02243648 610f81e2
    add      r0, r0, #0x400           @ 0224364C 010b80e2
    mov      r1, #0xb                 @ 02243650 0b10a0e3
    b        loc_02243670             @ 02243654 050000ea
loc_02243658:
    b        loc_0224365C             @ 02243658 ffffffea
loc_0224365C:
    bl       sub_0223E8BC             @ 0224365C 96ecffeb
    ldr      r2, [r6]                 @ 02243660 002096e5
    mov      r1, r0                   @ 02243664 0010a0e1
    add      r0, r2, #0x184           @ 02243668 610f82e2
    add      r0, r0, #0x400           @ 0224366C 010b80e2
loc_02243670:
    add      r0, r0, r5               @ 02243670 050080e0
    bl       sub_020CA930             @ 02243674 ad1cfaeb
loc_02243678:
    add      r0, sb, #1               @ 02243678 010089e2
    lsl      r0, r0, #0x10            @ 0224367C 0008a0e1
    asr      sb, r0, #0x10            @ 02243680 4098a0e1
    cmp      sb, #7                   @ 02243684 070059e3
    mvn      r7, #0                   @ 02243688 0070e0e3
    mov      fp, #0                   @ 0224368C 00b0a0e3
    ldr      r5, [pc, #0x8ac]         @ 02243690 ac589fe5
    blt      sub_0224360C             @ 02243694 dcffffba
    mov      r4, fp                   @ 02243698 0b40a0e1
    sub      r6, r7, #0x67            @ 0224369C 676047e2
    mov      sb, #0x64                @ 022436A0 6490a0e3
    mov      sl, #0x34                @ 022436A4 34a0a0e3

@ ======================================================================
@ sub_022436A8  [arm]  addr=0x022436A8 size=0x258  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02242CCC, sub_02242DD4, sub_02242AF4, battle_draw_stat_pair, sub_022436A8, sub_02243900
@   - Called from 1 known site(s)
@ ======================================================================
sub_022436A8:
    .arm
    mul      r8, r4, sl               @ 022436A8 940a08e0
    ldr      r2, [r5]                 @ 022436AC 002095e5
    add      r1, r2, r8               @ 022436B0 081082e0
    ldr      r0, [r1, #0x58c]         @ 022436B4 8c0591e5
    cmp      r0, #0x64                @ 022436B8 640050e3
    beq      loc_022436D4             @ 022436BC 0400000a
    cmp      r0, #0xc8                @ 022436C0 c80050e3
    beq      loc_02243734             @ 022436C4 1a00000a
    cmp      r0, #0x12c               @ 022436C8 4b0f50e3
    beq      loc_0224377C             @ 022436CC 2a00000a
    b        loc_02243810             @ 022436D0 4e0000ea
loc_022436D4:
    mov      r0, r4                   @ 022436D4 0400a0e1
    bl       sub_02242CCC             @ 022436D8 7bfdffeb
    ldr      r1, [r5]                 @ 022436DC 001095e5
    add      r2, r1, r8               @ 022436E0 082081e0
    ldr      r1, [r2, #0x594]         @ 022436E4 941592e5
    cmp      r1, r0                   @ 022436E8 000051e1
    strge    r0, [r2, #0x594]         @ 022436EC 940582a5
    bge      loc_02243710             @ 022436F0 060000aa
    add      r1, r1, #4               @ 022436F4 041081e2
    str      r1, [r2, #0x594]         @ 022436F8 941582e5
    ldr      r1, [r5]                 @ 022436FC 001095e5
    add      r1, r1, #0x600           @ 02243700 061c81e2
    ldrsh    r2, [r1, #0xfa]          @ 02243704 fa2fd1e1
    add      r2, r2, #1               @ 02243708 012082e2
    strh     r2, [r1, #0xfa]          @ 0224370C ba2fc1e1
loc_02243710:
    ldr      r2, [r5]                 @ 02243710 002095e5
    add      r1, r2, #0x700           @ 02243714 071c82e2
    ldrsh    r1, [r1, #0xa]           @ 02243718 fa10d1e1
    cmp      r1, #0                   @ 0224371C 000051e3
    addne    r1, r2, r8               @ 02243720 08108210
    strne    r0, [r1, #0x594]         @ 02243724 94058115
    mov      r0, r4                   @ 02243728 0400a0e1
loc_0224372C:
    bl       sub_02242DD4             @ 0224372C a8fdffeb
    b        loc_02243810             @ 02243730 360000ea
loc_02243734:
    ldr      r2, [r1, #0x590]         @ 02243734 902591e5
    mov      r0, r4                   @ 02243738 0400a0e1
    sub      r2, r2, #4               @ 0224373C 042042e2
    str      r2, [r1, #0x590]         @ 02243740 902581e5
    ldr      r1, [r5]                 @ 02243744 001095e5
    add      r1, r1, #0x600           @ 02243748 061c81e2
    ldrsh    r2, [r1, #0xfa]          @ 0224374C fa2fd1e1
    add      r2, r2, #1               @ 02243750 012082e2
    strh     r2, [r1, #0xfa]          @ 02243754 ba2fc1e1
    bl       sub_02242DD4             @ 02243758 9dfdffeb
    ldr      r0, [r5]                 @ 0224375C 000095e5
    add      r0, r0, r8               @ 02243760 080080e0
    ldr      r0, [r0, #0x590]         @ 02243764 900590e5
    cmp      r0, r6                   @ 02243768 060050e1
    bge      loc_02243810             @ 0224376C 270000aa
    mov      r0, r4                   @ 02243770 0400a0e1
    bl       sub_02242AF4             @ 02243774 defcffeb
    b        loc_02243810             @ 02243778 240000ea
loc_0224377C:
    ldr      r0, [r1, #0x594]         @ 0224377C 940591e5
    cmp      r0, #0xe0                @ 02243780 e00050e3
    bge      loc_022437AC             @ 02243784 080000aa
    add      r0, r2, #0x700           @ 02243788 070c82e2
    strh     r7, [r0, #8]             @ 0224378C b870c0e1
    ldr      r1, [r5]                 @ 02243790 001095e5
    mov      r0, r4                   @ 02243794 0400a0e1
    add      r2, r1, r8               @ 02243798 082081e0
    ldr      r1, [r2, #0x594]         @ 0224379C 941592e5
    add      r1, r1, #4               @ 022437A0 041081e2
    str      r1, [r2, #0x594]         @ 022437A4 941582e5
    b        loc_0224372C             @ 022437A8 dfffffea
loc_022437AC:
    str      sb, [r2, #0x6c4]         @ 022437AC c49682e5
    ldr      r0, [r5]                 @ 022437B0 000095e5
    str      fp, [r0, #0x6c8]         @ 022437B4 c8b680e5
    ldr      r0, [r5]                 @ 022437B8 000095e5
    str      fp, [r0, #0x6cc]         @ 022437BC ccb680e5
    ldr      r2, [r5]                 @ 022437C0 002095e5
    add      r0, r2, r8               @ 022437C4 080082e0
    add      r0, r0, #0x500           @ 022437C8 050c80e2
    ldrsh    r1, [r0, #0x98]          @ 022437CC f819d0e1
    add      r0, r2, #0x600           @ 022437D0 060c82e2
    strh     r1, [r0, #0xd0]          @ 022437D4 b01dc0e1
    ldr      r0, [r5]                 @ 022437D8 000095e5
    add      r0, r0, #0x2b8           @ 022437DC ae0f80e2
    add      r0, r0, #0x400           @ 022437E0 010b80e2
    bl       sub_020CA8C8             @ 022437E4 371cfaeb
    ldr      r0, [r5]                 @ 022437E8 000095e5
    add      r0, r0, #0x2bc           @ 022437EC af0f80e2
    add      r0, r0, #0x400           @ 022437F0 010b80e2
    bl       sub_020CA8C8             @ 022437F4 331cfaeb
    ldr      r0, [r5]                 @ 022437F8 000095e5
    add      r0, r0, #0x6c0           @ 022437FC 1b0d80e2
    bl       sub_020CA8C8             @ 02243800 301cfaeb
    mov      r0, r4                   @ 02243804 0400a0e1
    bl       sub_02242AF4             @ 02243808 b9fcffeb
    bl       battle_draw_stat_pair    @ 0224380C 0bfeffeb
loc_02243810:
    add      r0, r4, #1               @ 02243810 010084e2
    lsl      r0, r0, #0x10            @ 02243814 0008a0e1
    asr      r4, r0, #0x10            @ 02243818 4048a0e1
    cmp      r4, #6                   @ 0224381C 060054e3
    ldr      r8, [pc, #0x71c]         @ 02243820 1c879fe5
    blt      sub_022436A8             @ 02243824 9fffffba
    ldr      r0, [r8]                 @ 02243828 000098e5
    mvn      r4, #0                   @ 0224382C 0040e0e3
    add      r1, r0, #0x700           @ 02243830 071c80e2
    mov      r0, #0                   @ 02243834 0000a0e3
    strh     r0, [r1, #0xa]           @ 02243838 ba00c1e1
    ldr      r0, [r8]                 @ 0224383C 000098e5
    mov      r1, #1                   @ 02243840 0110a0e3
    add      r0, r0, #0x700           @ 02243844 070c80e2
    ldrh     r2, [r0, #6]             @ 02243848 b620d0e1
    cmp      r2, #0                   @ 0224384C 000052e3
    beq      loc_022438D4             @ 02243850 1f00000a
    cmp      r2, #1                   @ 02243854 010052e3
    bne      loc_02243884             @ 02243858 0900001a
    ldrh     r1, [r0, #4]             @ 0224385C b410d0e1
    add      r1, r1, #1               @ 02243860 011081e2
    strh     r1, [r0, #4]             @ 02243864 b410c0e1
    ldr      r0, [r8]                 @ 02243868 000098e5
    add      r0, r0, #0x700           @ 0224386C 070c80e2
    ldrh     r1, [r0, #4]             @ 02243870 b410d0e1
    cmp      r1, #0x1f                @ 02243874 1f0051e3
    movhs    r1, #2                   @ 02243878 0210a023
    strhhs   r1, [r0, #6]             @ 0224387C b610c021
    b        loc_022438AC             @ 02243880 090000ea
loc_02243884:
    cmp      r2, #2                   @ 02243884 020052e3
    bne      loc_022438AC             @ 02243888 0700001a
    ldrh     r2, [r0, #4]             @ 0224388C b420d0e1
    sub      r2, r2, #1               @ 02243890 012042e2
    strh     r2, [r0, #4]             @ 02243894 b420c0e1
    ldr      r0, [r8]                 @ 02243898 000098e5
    add      r0, r0, #0x700           @ 0224389C 070c80e2
    ldrh     r2, [r0, #4]             @ 022438A0 b420d0e1
    cmp      r2, #0                   @ 022438A4 000052e3
    strheq   r1, [r0, #6]             @ 022438A8 b610c001
loc_022438AC:
    ldr      r3, [r8]                 @ 022438AC 003098e5
    mov      r0, #1                   @ 022438B0 0100a0e3
    add      r1, r3, #0x700           @ 022438B4 071c83e2
    ldrh     r2, [r1, #4]             @ 022438B8 b420d1e1
    ldr      r3, [r3, #0x700]         @ 022438BC 003793e5
    mov      r1, #0xd0                @ 022438C0 d010a0e3
    asr      r2, r2, #1               @ 022438C4 c220a0e1
    add      r3, r3, r2, lsl #5       @ 022438C8 823283e0
    mov      r2, #0x10                @ 022438CC 1020a0e3
    bl       sub_0207F60C             @ 022438D0 4deff8eb
loc_022438D4:
    ldr      r3, [r8]                 @ 022438D4 003098e5
    ldr      r0, [pc, #0x66c]         @ 022438D8 6c069fe5
    ldr      r1, [r3, #0x6c4]         @ 022438DC c41693e5
    cmp      r1, r0                   @ 022438E0 000051e1
    bgt      loc_0224390C             @ 022438E4 080000ca
    cmp      r1, #0x190               @ 022438E8 190e51e3
    blt      sub_02243900             @ 022438EC 030000ba
    beq      loc_02243ACC             @ 022438F0 7500000a
    cmp      r1, r0                   @ 022438F4 000051e1
    beq      loc_02243AE0             @ 022438F8 7800000a
    b        loc_02243BCC             @ 022438FC b20000ea

@ ======================================================================
@ sub_02243900  [arm]  addr=0x02243900 size=0x11C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242DD4, sub_02243A1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02243900:
    .arm
    cmp      r1, #0x64                @ 02243900 640051e3
    beq      loc_0224391C             @ 02243904 0400000a
    b        loc_02243BCC             @ 02243908 af0000ea
loc_0224390C:
    cmp      r1, #0x1f4               @ 0224390C 7d0f51e3
    bgt      loc_02243BCC             @ 02243910 ad0000ca
    beq      loc_022439DC             @ 02243914 3000000a
    b        loc_02243BCC             @ 02243918 ab0000ea
loc_0224391C:
    add      r0, r3, #0x600           @ 0224391C 060c83e2
    ldrsh    r1, [r0, #0xd0]          @ 02243920 f01dd0e1
    add      r0, r3, #0x700           @ 02243924 070c83e2
    strh     r1, [r0, #8]             @ 02243928 b810c0e1
    ldr      r2, [r8]                 @ 0224392C 002098e5
    ldr      r0, [r2, #0x6cc]         @ 02243930 cc0692e5
    cmp      r0, #0xa8                @ 02243934 a80050e3
    bge      loc_02243974             @ 02243938 0d0000aa
    add      r1, r0, #8               @ 0224393C 081080e2
    mov      r5, #6                   @ 02243940 0650a0e3
    mov      r0, r5                   @ 02243944 0500a0e1
    str      r1, [r2, #0x6cc]         @ 02243948 cc1682e5
    bl       sub_02242DD4             @ 0224394C 20fdffeb
    ldr      r0, [r8]                 @ 02243950 000098e5
    sub      r1, r5, #7               @ 02243954 071045e2
    add      r0, r0, #0x600           @ 02243958 060c80e2
    ldrsh    r2, [r0, #0xfa]          @ 0224395C fa2fd0e1
    add      r2, r2, #1               @ 02243960 012082e2
    strh     r2, [r0, #0xfa]          @ 02243964 ba2fc0e1
    ldr      r0, [r8]                 @ 02243968 000098e5
    add      r0, r0, #0x700           @ 0224396C 070c80e2
    strh     r1, [r0, #8]             @ 02243970 b810c0e1
loc_02243974:
    ldr      r1, [r8]                 @ 02243974 001098e5
    ldr      r0, [r1, #0x550]         @ 02243978 500591e5
    cmp      r0, #0                   @ 0224397C 000050e3
    bge      loc_02243BCC             @ 02243980 910000aa
    add      r0, r0, #8               @ 02243984 080080e2
    str      r0, [r1, #0x550]         @ 02243988 500581e5
    ldr      r2, [r8]                 @ 0224398C 002098e5
    add      r0, r2, #0x144           @ 02243990 510f82e2
    ldr      r1, [r2, #0x550]         @ 02243994 501592e5
    ldr      r2, [r2, #0x554]         @ 02243998 542592e5
    add      r0, r0, #0x400           @ 0224399C 010b80e2
    bl       sub_020CA8EC             @ 022439A0 d11bfaeb
    ldr      r2, [r8]                 @ 022439A4 002098e5
    ldr      r0, [r2, #0x6a0]         @ 022439A8 a00692e5
    cmp      r0, r4                   @ 022439AC 040050e1
    beq      loc_022439C8             @ 022439B0 0400000a
    ldr      r1, [r2, #0x550]         @ 022439B4 501592e5
    ldr      r2, [r2, #0x554]         @ 022439B8 542592e5
    add      r1, r1, #0x18            @ 022439BC 181081e2
    sub      r2, r2, #0x18            @ 022439C0 182042e2
    bl       sub_0208D814             @ 022439C4 9227f9eb
loc_022439C8:
    ldr      r2, [r8]                 @ 022439C8 002098e5
    ldr      r0, [r2, #0x6ac]         @ 022439CC ac0692e5
    cmp      r0, r4                   @ 022439D0 040050e1
    beq      loc_02243BCC             @ 022439D4 7c00000a
    b        loc_02243BB8             @ 022439D8 760000ea
loc_022439DC:
    mov      r0, #1                   @ 022439DC 0100a0e3
    ldr      r2, [r3, #0x6c8]         @ 022439E0 c82693e5
    sub      r1, r0, #0x69            @ 022439E4 691040e2
    cmp      r2, r1                   @ 022439E8 010052e1
    strle    r1, [r3, #0x6c8]         @ 022439EC c81683d5
    ble      sub_02243A1C             @ 022439F0 090000da
    sub      r0, r2, #8               @ 022439F4 080042e2
    str      r0, [r3, #0x6c8]         @ 022439F8 c80683e5
    mov      r0, #6                   @ 022439FC 0600a0e3
    bl       sub_02242DD4             @ 02243A00 f3fcffeb
    ldr      r1, [r8]                 @ 02243A04 001098e5
    mov      r0, #0                   @ 02243A08 0000a0e3
    add      r1, r1, #0x600           @ 02243A0C 061c81e2
    ldrsh    r2, [r1, #0xfa]          @ 02243A10 fa2fd1e1
    add      r2, r2, #1               @ 02243A14 012082e2
    strh     r2, [r1, #0xfa]          @ 02243A18 ba2fc1e1

@ ======================================================================
@ sub_02243A1C  [arm]  addr=0x02243A1C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02243A6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02243A1C:
    .arm
    ldr      r3, [r8]                 @ 02243A1C 003098e5
    mvn      r1, #0x67                @ 02243A20 6710e0e3
    ldr      r2, [r3, #0x550]         @ 02243A24 502593e5
    cmp      r2, r1                   @ 02243A28 010052e1
    strle    r1, [r3, #0x550]         @ 02243A2C 501583d5
    ble      sub_02243A6C             @ 02243A30 0d0000da
    sub      r0, r2, #8               @ 02243A34 080042e2
    str      r0, [r3, #0x550]         @ 02243A38 500583e5
    ldr      r2, [r8]                 @ 02243A3C 002098e5
    add      r0, r2, #0x144           @ 02243A40 510f82e2
    ldr      r1, [r2, #0x550]         @ 02243A44 501592e5
    ldr      r2, [r2, #0x554]         @ 02243A48 542592e5
    add      r0, r0, #0x400           @ 02243A4C 010b80e2
    bl       sub_020CA8EC             @ 02243A50 a51bfaeb
    ldr      r1, [r8]                 @ 02243A54 001098e5
    mov      r0, #0                   @ 02243A58 0000a0e3
    add      r1, r1, #0x600           @ 02243A5C 061c81e2
    ldrsh    r2, [r1, #0xfa]          @ 02243A60 fa2fd1e1
    add      r2, r2, #1               @ 02243A64 012082e2
    strh     r2, [r1, #0xfa]          @ 02243A68 ba2fc1e1

