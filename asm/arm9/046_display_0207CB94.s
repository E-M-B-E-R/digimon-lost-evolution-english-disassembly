@ FILE 046_display_0207CB94.s  addr=0x0207CB94-0x0207D174  category=display
@ Mostly: Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ display_0207CB94  [arm]  addr=0x0207CB94 size=0x204  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - Calls: thunk_02004548, thunk_02004558
@   - Called from 2 known site(s)
@ ======================================================================
display_0207CB94:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0207CB94 f8432de9
    sub      sp, sp, #0x18            @ 0207CB98 18d04de2
    movs     sb, r0                   @ 0207CB9C 0090b0e1
    mov      r8, r1                   @ 0207CBA0 0180a0e1
    mvn      r5, #0                   @ 0207CBA4 0050e0e3
    bne      loc_0207CBD8             @ 0207CBA8 0a00001a
    mov      r0, #0x4000000           @ 0207CBAC 0103a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r0]                 @ 0207CBB0 001090e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r7, #1                   @ 0207CBB4 0170a0e3
    lsl      r0, r1, #0x1c            @ 0207CBB8 010ea0e1
    lsl      r1, r1, #0x1d            @ 0207CBBC 811ea0e1
    lsr      r0, r0, #0x1f            @ 0207CBC0 a00fa0e1
    cmp      r0, #1                   @ 0207CBC4 010050e3
    lsr      r4, r1, #0x1d            @ 0207CBC8 a14ea0e1
    movne    r7, #0                   @ 0207CBCC 0070a013
    bl       thunk_02004548           @ 0207CBD0 5c1efeeb
    b        loc_0207CBF0             @ 0207CBD4 050000ea
loc_0207CBD8:
    ldr      r0, [pc, #0x19c]         @ 0207CBD8 9c019fe5 | HW: Engine B display regs
    mov      r7, #0                   @ 0207CBDC 0070a0e3
    ldr      r0, [r0]                 @ 0207CBE0 000090e5
    lsl      r0, r0, #0x1d            @ 0207CBE4 800ea0e1
    lsr      r4, r0, #0x1d            @ 0207CBE8 a04ea0e1
    bl       thunk_02004558           @ 0207CBEC 591efeeb
loc_0207CBF0:
    mov      r6, r0                   @ 0207CBF0 0060a0e1
    cmp      r8, #3                   @ 0207CBF4 030058e3
    addls    pc, pc, r8, lsl #2       @ 0207CBF8 08f18f90
    b        loc_0207CD70             @ 0207CBFC 5b0000ea
    .word    0xEA000002          @ 0207CC00
    .word    0xEA000010          @ 0207CC04
    .word    0xEA00001F          @ 0207CC08
    .word    0xEA00003A          @ 0207CC0C
    .word    0xE3540006          @ 0207CC10
    .word    0x0A000055          @ 0207CC14
    .word    0xE3570000          @ 0207CC18
    .word    0x1A000053          @ 0207CC1C
    .word    0xE59F0158          @ 0207CC20
    .word    0xE7900109          @ 0207CC24
    .word    0xE12FFF30          @ 0207CC28
    .word    0xE1CD00B6          @ 0207CC2C
    .word    0xE1DD10B6          @ 0207CC30
    .word    0xE1A00C01          @ 0207CC34
    .word    0xE1B00FA0          @ 0207CC38
    .word    0xE1CD10BE          @ 0207CC3C
    .word    0x03A05000          @ 0207CC40
    .word    0x0A000049          @ 0207CC44
    .word    0xEA00000B          @ 0207CC48
    .word    0xE3540006          @ 0207CC4C
    .word    0x0A000046          @ 0207CC50
    .word    0xE59F0128          @ 0207CC54
    .word    0xE7900109          @ 0207CC58
    .word    0xE12FFF30          @ 0207CC5C
    .word    0xE1CD00B4          @ 0207CC60
    .word    0xE1DD10B4          @ 0207CC64
    .word    0xE1A00C01          @ 0207CC68
    .word    0xE1B00FA0          @ 0207CC6C
    .word    0xE1CD10BC          @ 0207CC70
    .word    0x03A05000          @ 0207CC74
    .word    0x0A00003C          @ 0207CC78
    .word    0xE3560000          @ 0207CC7C
    .word    0x03A05001          @ 0207CC80
    .word    0x13A05002          @ 0207CC84
    .word    0xEA000038          @ 0207CC88
    .word    0xE3540000          @ 0207CC8C
    .word    0x13540001          @ 0207CC90
    .word    0x0A000001          @ 0207CC94
    .word    0xE3540003          @ 0207CC98
    .word    0x1A00000E          @ 0207CC9C
    .word    0xE59F00E0          @ 0207CCA0
    .word    0xE7900109          @ 0207CCA4
    .word    0xE12FFF30          @ 0207CCA8
    .word    0xE1CD00B2          @ 0207CCAC
    .word    0xE1DD10B2          @ 0207CCB0
    .word    0xE1A00C01          @ 0207CCB4
    .word    0xE1B00FA0          @ 0207CCB8
    .word    0xE1CD10BA          @ 0207CCBC
    .word    0x03A05000          @ 0207CCC0
    .word    0x0A000029          @ 0207CCC4
    .word    0xE3A00001          @ 0207CCC8
    .word    0xE3560000          @ 0207CCCC
    .word    0xE28DD018          @ 0207CCD0
    .word    0x13A00002          @ 0207CCD4
    .word    0xE8BD83F8          @ 0207CCD8
    .word    0xE3540002          @ 0207CCDC
    .word    0x13540004          @ 0207CCE0
    .word    0x03A05003          @ 0207CCE4
    .word    0x0A000020          @ 0207CCE8
    .word    0xE3540005          @ 0207CCEC
    .word    0x1A00001E          @ 0207CCF0
    .word    0xE59F0090          @ 0207CCF4
    .word    0xEA000018          @ 0207CCF8
    .word    0xE3540000          @ 0207CCFC
    .word    0x1A00000E          @ 0207CD00
    .word    0xE59F0084          @ 0207CD04
    .word    0xE7900109          @ 0207CD08
    .word    0xE12FFF30          @ 0207CD0C
    .word    0xE1CD00B0          @ 0207CD10
    .word    0xE1DD10B0          @ 0207CD14
    .word    0xE1A00C01          @ 0207CD18
    .word    0xE1B00FA0          @ 0207CD1C
    .word    0xE1CD10B8          @ 0207CD20
    .word    0x03A05000          @ 0207CD24
    .word    0x0A000010          @ 0207CD28
    .word    0xE3A00001          @ 0207CD2C
    .word    0xE3560000          @ 0207CD30
    .word    0xE28DD018          @ 0207CD34
    .word    0x13A00002          @ 0207CD38
    .word    0xE8BD83F8          @ 0207CD3C
    .word    0xE2440001          @ 0207CD40
    .word    0xE3500001          @ 0207CD44
    .word    0x93A05003          @ 0207CD48
    .word    0x9A000007          @ 0207CD4C
    .word    0xE2440003          @ 0207CD50
    .word    0xE3500002          @ 0207CD54
    .word    0x8A000004          @ 0207CD58
    .word    0xE59F0030          @ 0207CD5C
    .word    0xE7900109          @ 0207CD60
    .word    0xE12FFF30          @ 0207CD64
    .word    0xE3500000          @ 0207CD68
    .word    0x03A05004          @ 0207CD6C
loc_0207CD70:
    mov      r0, r5                   @ 0207CD70 0500a0e1
    add      sp, sp, #0x18            @ 0207CD74 18d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0207CD78 f883bde8
    .word    0x04001000          @ 0207CD7C | HW: Engine B display regs
    .word    0x02151B04          @ 0207CD80
    .word    0x02151AFC          @ 0207CD84
    .word    0x02151AEC          @ 0207CD88
    .word    0x02151AF4          @ 0207CD8C
    .word    0x02151ACC          @ 0207CD90
    .word    0x02151AD4          @ 0207CD94

@ ======================================================================
@ display_0207CD98  [arm]  addr=0x0207CD98 size=0x1E0  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Calls: display_0207CB94
@   - Called from 0 known site(s)
@ ======================================================================
display_0207CD98:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0207CD98 f8402de9
    sub      sp, sp, #0x20            @ 0207CD9C 20d04de2
    movs     r7, r0                   @ 0207CDA0 0070b0e1
    moveq    r0, #0x4000000           @ 0207CDA4 0103a003 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldreq    r0, [r0]                 @ 0207CDA8 00009005
    mov      r6, r1                   @ 0207CDAC 0160a0e1
    andeq    r0, r0, #0x7000000       @ 0207CDB0 07040002
    mov      r5, #0                   @ 0207CDB4 0050a0e3
    lsreq    r0, r0, #0x18            @ 0207CDB8 200ca001
    lsleq    r5, r0, #0x10            @ 0207CDBC 0058a001
    mov      r0, r7                   @ 0207CDC0 0700a0e1
    mov      r1, r6                   @ 0207CDC4 0610a0e1
    mvn      r4, #0                   @ 0207CDC8 0040e0e3
    bl       display_0207CB94         @ 0207CDCC 70ffffeb
    cmp      r6, #3                   @ 0207CDD0 030056e3
    addls    pc, pc, r6, lsl #2       @ 0207CDD4 06f18f90
    b        loc_0207CF4C             @ 0207CDD8 5b0000ea
    .word    0xEA000002          @ 0207CDDC
    .word    0xEA00000C          @ 0207CDE0
    .word    0xEA000016          @ 0207CDE4
    .word    0xEA000036          @ 0207CDE8
    .word    0xE3500000          @ 0207CDEC
    .word    0x1A000055          @ 0207CDF0
    .word    0xE59F015C          @ 0207CDF4
    .word    0xE7900107          @ 0207CDF8
    .word    0xE12FFF30          @ 0207CDFC
    .word    0xE1CD00BE          @ 0207CE00
    .word    0xE1DD10BE          @ 0207CE04
    .word    0xE1A00D01          @ 0207CE08
    .word    0xE1A00E20          @ 0207CE0C
    .word    0xE1CD11BE          @ 0207CE10
    .word    0xEA00004B          @ 0207CE14
    .word    0xE3500000          @ 0207CE18
    .word    0x1A00004A          @ 0207CE1C
    .word    0xE59F0134          @ 0207CE20
    .word    0xE7900107          @ 0207CE24
    .word    0xE12FFF30          @ 0207CE28
    .word    0xE1CD00BC          @ 0207CE2C
    .word    0xE1DD10BC          @ 0207CE30
    .word    0xE1A00D01          @ 0207CE34
    .word    0xE1A00E20          @ 0207CE38
    .word    0xE1CD11BC          @ 0207CE3C
    .word    0xEA000040          @ 0207CE40
    .word    0xE3500002          @ 0207CE44
    .word    0x8A000008          @ 0207CE48
    .word    0xE59F010C          @ 0207CE4C
    .word    0xE7900107          @ 0207CE50
    .word    0xE12FFF30          @ 0207CE54
    .word    0xE1CD00BA          @ 0207CE58
    .word    0xE1DD10BA          @ 0207CE5C
    .word    0xE1A00D01          @ 0207CE60
    .word    0xE1A00E20          @ 0207CE64
    .word    0xE1CD11BA          @ 0207CE68
    .word    0xEA000035          @ 0207CE6C
    .word    0xE3500003          @ 0207CE70
    .word    0x1A000008          @ 0207CE74
    .word    0xE59F00E4          @ 0207CE78
    .word    0xE7900107          @ 0207CE7C
    .word    0xE12FFF30          @ 0207CE80
    .word    0xE1CD00B8          @ 0207CE84
    .word    0xE1DD10B8          @ 0207CE88
    .word    0xE1A00D01          @ 0207CE8C
    .word    0xE1A00E20          @ 0207CE90
    .word    0xE1CD11B8          @ 0207CE94
    .word    0xEA00002A          @ 0207CE98
    .word    0xE3500004          @ 0207CE9C
    .word    0x1A000029          @ 0207CEA0
    .word    0xE59F00BC          @ 0207CEA4
    .word    0xE7900107          @ 0207CEA8
    .word    0xE12FFF30          @ 0207CEAC
    .word    0xE1CD00B6          @ 0207CEB0
    .word    0xE1DD10B6          @ 0207CEB4
    .word    0xE1A00D01          @ 0207CEB8
    .word    0xE1A00E20          @ 0207CEBC
    .word    0xE1CD11B6          @ 0207CEC0
    .word    0xEA00001F          @ 0207CEC4
    .word    0xE3500002          @ 0207CEC8
    .word    0x8A000008          @ 0207CECC
    .word    0xE59F0094          @ 0207CED0
    .word    0xE7900107          @ 0207CED4
    .word    0xE12FFF30          @ 0207CED8
    .word    0xE1CD00B4          @ 0207CEDC
    .word    0xE1DD10B4          @ 0207CEE0
    .word    0xE1A00D01          @ 0207CEE4
    .word    0xE1A00E20          @ 0207CEE8
    .word    0xE1CD11B4          @ 0207CEEC
    .word    0xEA000014          @ 0207CEF0
    .word    0xE3500003          @ 0207CEF4
    .word    0x1A000008          @ 0207CEF8
    .word    0xE59F006C          @ 0207CEFC
    .word    0xE7900107          @ 0207CF00
    .word    0xE12FFF30          @ 0207CF04
    .word    0xE1CD00B2          @ 0207CF08
    .word    0xE1DD10B2          @ 0207CF0C
    .word    0xE1A00D01          @ 0207CF10
    .word    0xE1A00E20          @ 0207CF14
    .word    0xE1CD11B2          @ 0207CF18
    .word    0xEA000009          @ 0207CF1C
    .word    0xE3500004          @ 0207CF20
    .word    0x1A000008          @ 0207CF24
    .word    0xE59F0044          @ 0207CF28
    .word    0xE7900107          @ 0207CF2C
    .word    0xE12FFF30          @ 0207CF30
    .word    0xE1CD00B0          @ 0207CF34
    .word    0xE1DD10B0          @ 0207CF38
    .word    0xE1A00D01          @ 0207CF3C
    .word    0xE1A00E20          @ 0207CF40
    .word    0xE1CD11B0          @ 0207CF44
    .word    0xE0854700          @ 0207CF48
loc_0207CF4C:
    mov      r0, r4                   @ 0207CF4C 0400a0e1
    add      sp, sp, #0x20            @ 0207CF50 20d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0207CF54 f880bde8
    .word    0x02151B04          @ 0207CF58
    .word    0x02151AFC          @ 0207CF5C
    .word    0x02151AEC          @ 0207CF60
    .word    0x02151AE4          @ 0207CF64
    .word    0x02151ADC          @ 0207CF68
    .word    0x02151ACC          @ 0207CF6C
    .word    0x02151AC4          @ 0207CF70
    .word    0x02151ABC          @ 0207CF74

@ ======================================================================
@ display_0207CF78  [arm]  addr=0x0207CF78 size=0x1FC  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0207CB94
@   - Called from 0 known site(s)
@ ======================================================================
display_0207CF78:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0207CF78 f8402de9
    sub      sp, sp, #0x20            @ 0207CF7C 20d04de2
    mov      r7, r1                   @ 0207CF80 0170a0e1
    mov      r5, r0                   @ 0207CF84 0050a0e1
    mvn      r6, #0                   @ 0207CF88 0060e0e3
    bl       display_0207CB94         @ 0207CF8C 00ffffeb
    mov      r4, r0                   @ 0207CF90 0040a0e1
    cmp      r7, #3                   @ 0207CF94 030057e3
    addls    pc, pc, r7, lsl #2       @ 0207CF98 07f18f90
    b        loc_0207D13C             @ 0207CF9C 660000ea
    .word    0xEA000002          @ 0207CFA0
    .word    0xEA00000E          @ 0207CFA4
    .word    0xEA000019          @ 0207CFA8
    .word    0xEA00003D          @ 0207CFAC
    .word    0xE3540000          @ 0207CFB0
    .word    0x1A000060          @ 0207CFB4
    .word    0xE59F0188          @ 0207CFB8
    .word    0xE7900105          @ 0207CFBC
    .word    0xE12FFF30          @ 0207CFC0
    .word    0xE1CD00BE          @ 0207CFC4
    .word    0xE1DD20BE          @ 0207CFC8
    .word    0xE59F0178          @ 0207CFCC
    .word    0xE1A01802          @ 0207CFD0
    .word    0xE1A01F21          @ 0207CFD4
    .word    0xE1CD21BE          @ 0207CFD8
    .word    0xE7906101          @ 0207CFDC
    .word    0xEA000055          @ 0207CFE0
    .word    0xE3540000          @ 0207CFE4
    .word    0x1A000053          @ 0207CFE8
    .word    0xE59F015C          @ 0207CFEC
    .word    0xE7900105          @ 0207CFF0
    .word    0xE12FFF30          @ 0207CFF4
    .word    0xE1CD00BC          @ 0207CFF8
    .word    0xE1DD20BC          @ 0207CFFC
    .word    0xE59F0144          @ 0207D000
    .word    0xE1A01802          @ 0207D004
    .word    0xE1A01F21          @ 0207D008
    .word    0xE1CD21BC          @ 0207D00C
    .word    0xEAFFFFF1          @ 0207D010
    .word    0xE3540002          @ 0207D014
    .word    0x8A00000A          @ 0207D018
    .word    0xE59F0130          @ 0207D01C
    .word    0xE7900105          @ 0207D020
    .word    0xE12FFF30          @ 0207D024
    .word    0xE1CD00BA          @ 0207D028
    .word    0xE1DD30BA          @ 0207D02C
    .word    0xE59F2114          @ 0207D030
    .word    0xE1A00803          @ 0207D034
    .word    0xE1A01F20          @ 0207D038
    .word    0xE0820204          @ 0207D03C
    .word    0xE1CD31BA          @ 0207D040
    .word    0xEAFFFFE4          @ 0207D044
    .word    0xE3540003          @ 0207D048
    .word    0x1A000009          @ 0207D04C
    .word    0xE59F0100          @ 0207D050
    .word    0xE7900105          @ 0207D054
    .word    0xE12FFF30          @ 0207D058
    .word    0xE1CD00B8          @ 0207D05C
    .word    0xE1DD20B8          @ 0207D060
    .word    0xE59F00F0          @ 0207D064
    .word    0xE1A01802          @ 0207D068
    .word    0xE1A01F21          @ 0207D06C
    .word    0xE1CD21B8          @ 0207D070
    .word    0xEAFFFFD8          @ 0207D074
    .word    0xE3540004          @ 0207D078
    .word    0x1A00002E          @ 0207D07C
    .word    0xE59F00D8          @ 0207D080
    .word    0xE7900105          @ 0207D084
    .word    0xE12FFF30          @ 0207D088
    .word    0xE1CD00B6          @ 0207D08C
    .word    0xE1DD20B6          @ 0207D090
    .word    0xE59F00C8          @ 0207D094
    .word    0xE1A01802          @ 0207D098
    .word    0xE1A01F21          @ 0207D09C
    .word    0xE1CD21B6          @ 0207D0A0
    .word    0xEAFFFFCC          @ 0207D0A4
    .word    0xE3540002          @ 0207D0A8
    .word    0x8A00000A          @ 0207D0AC
    .word    0xE59F00B0          @ 0207D0B0
    .word    0xE7900105          @ 0207D0B4
    .word    0xE12FFF30          @ 0207D0B8
    .word    0xE1CD00B4          @ 0207D0BC
    .word    0xE1DD30B4          @ 0207D0C0
    .word    0xE59F2080          @ 0207D0C4
    .word    0xE1A00803          @ 0207D0C8
    .word    0xE1A01F20          @ 0207D0CC
    .word    0xE0820204          @ 0207D0D0
    .word    0xE1CD31B4          @ 0207D0D4
    .word    0xEAFFFFBF          @ 0207D0D8
    .word    0xE3540003          @ 0207D0DC
    .word    0x1A000009          @ 0207D0E0
    .word    0xE59F0080          @ 0207D0E4
    .word    0xE7900105          @ 0207D0E8
    .word    0xE12FFF30          @ 0207D0EC
    .word    0xE1CD00B2          @ 0207D0F0
    .word    0xE1DD20B2          @ 0207D0F4
    .word    0xE59F005C          @ 0207D0F8
    .word    0xE1A01802          @ 0207D0FC
    .word    0xE1A01F21          @ 0207D100
    .word    0xE1CD21B2          @ 0207D104
    .word    0xEAFFFFB3          @ 0207D108
    .word    0xE3540004          @ 0207D10C
    .word    0x1A000009          @ 0207D110
    .word    0xE59F0054          @ 0207D114
    .word    0xE7900105          @ 0207D118
    .word    0xE12FFF30          @ 0207D11C
    .word    0xE1CD00B0          @ 0207D120
    .word    0xE1DD20B0          @ 0207D124
    .word    0xE59F0034          @ 0207D128
    .word    0xE1A01802          @ 0207D12C
    .word    0xE1A01F21          @ 0207D130
    .word    0xE7906101          @ 0207D134
    .word    0xE1CD21B0          @ 0207D138
loc_0207D13C:
    mov      r0, r6                   @ 0207D13C 0600a0e1
    add      sp, sp, #0x20            @ 0207D140 20d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0207D144 f880bde8
    .word    0x02151B04          @ 0207D148
    .word    0x0211D110          @ 0207D14C
    .word    0x02151AFC          @ 0207D150
    .word    0x02151AEC          @ 0207D154
    .word    0x02151AE4          @ 0207D158
    .word    0x0211D140          @ 0207D15C
    .word    0x02151ADC          @ 0207D160
    .word    0x0211D150          @ 0207D164
    .word    0x02151ACC          @ 0207D168
    .word    0x02151AC4          @ 0207D16C
    .word    0x02151ABC          @ 0207D170

