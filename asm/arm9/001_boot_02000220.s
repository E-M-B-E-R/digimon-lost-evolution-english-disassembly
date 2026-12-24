@ FILE 001_boot_02000220.s  addr=0x02000220-0x02000EC0  category=boot
@ Mostly: Boot/start-up and reset code. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ bios_cpuset_02000220  [thumb]  addr=0x02000220 size=0x3E  category=memcpy
@   - Thin wrapper around BIOS call CpuSet
@   - BIOS calls: CpuSet
@   - Called from 1 known site(s)
@ ======================================================================
bios_cpuset_02000220:
    .thumb
    svc      #0xb                     @ 02000220 0bdf | BIOS CpuSet
    bx       lr                       @ 02000222 7047
    .word    0xC49A7399          @ 02000224
    .word    0xECFC9B2D          @ 02000228
    .word    0x0845AF4E          @ 0200022C
    .word    0xAD17ADDD          @ 02000230
    .word    0x6AA7C5D0          @ 02000234
    .word    0xA5289B4C          @ 02000238
    .word    0xE0EBBD6D          @ 0200023C
    .word    0x12B2149A          @ 02000240
    .word    0x4A115C7D          @ 02000244
    .word    0xBA7EE51A          @ 02000248
    .word    0xD15D8377          @ 0200024C
    .word    0xE6E6DA5A          @ 02000250
    .word    0x4C4A9139          @ 02000254
    .word    0xCB1C3AB7          @ 02000258
    .hword   0x89C6              @ 0200025C

@ ======================================================================
@ sub_0200025E  [thumb]  addr=0x0200025E size=0x12  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0200025E:
    .thumb
    push     {r1, r5, r7, lr}         @ 0200025E a2b5
    cbnz     r7, #0x20002a6           @ 02000260 0fbb
    ldr      r3, [r4, r5]             @ 02000262 6359
    bmi      loc_020002A0             @ 02000264 1cd4
    vst4.8   {d1[6], d2[6], d3[6], d4[6]}, [r0:0x20], r8 @ 02000266 80f9d813
    ldm      r4, {r4, r6, r7}         @ 0200026A d0cc
    ldr      r7, [sp, #0x1b4]         @ 0200026C 6d9f
    subs     r0, r2, #7               @ 0200026E d01f

@ ======================================================================
@ boot_02000270  [thumb]  addr=0x02000270 size=0x306  category=boot
@   - BIOS calls: SoftReset
@   - Calls: boot_02000270
@   - Called from 1 known site(s)
@ ======================================================================
boot_02000270:
    .thumb
    strh     r7, [r5, #0x2e]          @ 02000270 ef85
    lsrs     r3, r2, #0x10            @ 02000272 130c
    cmp      r7, #0x2f                @ 02000274 2f2f
    movs     r3, #0xca                @ 02000276 ca23
    stm      r1!, {r6}                @ 02000278 40c1
    ldr      r6, [r6, #0x70]          @ 0200027A 366f
    movs     r4, #0xfb                @ 0200027C fb24
    ldr      r5, [pc, #0x2ac]         @ 0200027E ab4d
    vtst.16  d21, d20, d6             @ 02000280 54ef9658
    svc      #0                       @ 02000284 00df | BIOS SoftReset
    bx       lr                       @ 02000286 7047
    .word    0x4B9AB903          @ 02000288
    .word    0xDAF1354E          @ 0200028C
    .word    0x91C5F856          @ 02000290
    .word    0xC10B4317          @ 02000294
    .word    0x3F221270          @ 02000298
    .word    0xFBA96A6F          @ 0200029C
loc_020002A0:
    lsls     r0, r3, #0x12            @ 020002A0 9804
    str      r5, [r2, #0x3c]          @ 020002A2 d563
    lsrs     r4, r1, #6               @ 020002A4 8c09
    ldm      r4, {r1, r3, r4, r6, r7} @ 020002A6 dacc
    asrs     r2, r2, #0x1a            @ 020002A8 9216
    ldr      r7, [r0, #0x54]          @ 020002AA 476d
    ldr      r0, [pc, #0x154]         @ 020002AC 5548
    ldrb     r7, [r7]                 @ 020002AE 3f78
    blt      boot_02000270            @ 020002B0 dedb
    add      r0, sp, #0x2c8           @ 020002B2 b2a8
    strb     r0, [r0, #0xb]           @ 020002B4 c072
    .hword   0xEAA0              @ 020002B6
    .word    0xC2F4A9A5          @ 020002B8
    .word    0x11A34D03          @ 020002BC
    .word    0x41BD6886          @ 020002C0
    .word    0x8737DFD5          @ 020002C4
    .word    0x634874A9          @ 020002C8
    .word    0xA5388252          @ 020002CC
    .word    0x54B944C6          @ 020002D0
    .word    0xFDD6F671          @ 020002D4
    .word    0x24ABBC7F          @ 020002D8
    .word    0x8AE6625C          @ 020002DC
    .word    0x8EB28722          @ 020002E0
    .word    0xDF148039          @ 020002E4
    .word    0x9E564770          @ 020002E8
    .word    0x23ED2CCB          @ 020002EC
    .word    0x0DC3444C          @ 020002F0
    .word    0xF2EDBAC0          @ 020002F4
    .word    0xF82A7756          @ 020002F8
    .word    0xDAB9C150          @ 020002FC
    .word    0x38BF94DF          @ 02000300
    .word    0x8788737A          @ 02000304
    .word    0x897F10C1          @ 02000308
    .word    0x83D070AD          @ 0200030C
    .word    0x6A5D6ED9          @ 02000310
    .word    0x28E8691C          @ 02000314
    .word    0x8CB2079F          @ 02000318
    .word    0xDDA92A9B          @ 0200031C
    .word    0xD188793E          @ 02000320
    .word    0xDD325207          @ 02000324
    .word    0xEB135077          @ 02000328
    .word    0xAC40F383          @ 0200032C
    .word    0xD45DEFAF          @ 02000330
    .word    0x870FA457          @ 02000334
    .word    0x69D9CB61          @ 02000338
    .word    0xE30CF314          @ 0200033C
    .word    0xE6652CC4          @ 02000340
    .word    0xEDD1D296          @ 02000344
    .word    0x4770DF09          @ 02000348
    .word    0x8B25126E          @ 0200034C
    .word    0xF235B286          @ 02000350
    .word    0x2363604C          @ 02000354
    .word    0x4E5A7AE2          @ 02000358
    .word    0x835AD59F          @ 0200035C
    .word    0x4613DF36          @ 02000360
    .word    0x5E2A78F7          @ 02000364
    .word    0x34D1FB2A          @ 02000368
    .word    0xB40FFDAB          @ 0200036C
    .word    0x8E938B88          @ 02000370
    .word    0xDFD8FF2A          @ 02000374
    .word    0xDAACBED9          @ 02000378
    .word    0x9C94A249          @ 0200037C
    .word    0x1C2EEA1E          @ 02000380
    .word    0xB3F22CD2          @ 02000384
    .word    0x5F940D1C          @ 02000388
    .word    0xD8D2D70D          @ 0200038C
    .word    0x282F1C2A          @ 02000390
    .word    0x80374619          @ 02000394
    .word    0xFC02C8A4          @ 02000398
    .word    0xA002F81B          @ 0200039C
    .word    0x6A035447          @ 020003A0
    .word    0x33DFF8B4          @ 020003A4
    .word    0xA8ABB3BF          @ 020003A8
    .word    0xF6504BB8          @ 020003AC
    .word    0xF1BF0C15          @ 020003B0
    .word    0xDF13351C          @ 020003B4
    .word    0x048A4770          @ 020003B8
    .word    0xBB508A5E          @ 020003BC
    .word    0x70DBBCE4          @ 020003C0
    .word    0xCE3EC342          @ 020003C4
    .word    0xCCB1C334          @ 020003C8
    .word    0xE686708A          @ 020003CC
    .word    0x14EBC03E          @ 020003D0
    .word    0x50823BA8          @ 020003D4
    .word    0x157B2490          @ 020003D8
    .word    0x2D4358C0          @ 020003DC
    .word    0x4B0A66EB          @ 020003E0
    .word    0x86A1B8E6          @ 020003E4
    .word    0xBEFE1B28          @ 020003E8
    .word    0xC0C0A85E          @ 020003EC
    .word    0x79A485A3          @ 020003F0
    .word    0xA156E68C          @ 020003F4
    .word    0xDCDF8276          @ 020003F8
    .word    0x88D38A87          @ 020003FC
    .word    0x09966112          @ 02000400
    .word    0xB0261B1F          @ 02000404
    .word    0x6B6A92D7          @ 02000408
    .word    0xE8C68B30          @ 0200040C
    .word    0xDF4ED436          @ 02000410
    .word    0x9AA48CC0          @ 02000414
    .word    0x49130BC2          @ 02000418
    .word    0xAFE0F81B          @ 0200041C
    .word    0xF36222D8          @ 02000420
    .word    0xDF052200          @ 02000424
    .word    0x16F44770          @ 02000428
    .word    0x1BFD988B          @ 0200042C
    .word    0x6D4E76D5          @ 02000430
    .word    0xA09EC7A2          @ 02000434
    .word    0xB0D37D97          @ 02000438
    .word    0xF152CD38          @ 0200043C
    .word    0x1627626F          @ 02000440
    .word    0x00E5786F          @ 02000444
    .word    0xCEF1EE11          @ 02000448
    .word    0x86D47897          @ 0200044C
    .word    0xD90D1388          @ 02000450
    .word    0x4E85D291          @ 02000454
    .word    0x3A065813          @ 02000458
    .word    0x969AB677          @ 0200045C
    .word    0x6560F886          @ 02000460
    .word    0xE8A39621          @ 02000464
    .word    0xBBF163B8          @ 02000468
    .word    0x4137651D          @ 0200046C
    .word    0xD58A176C          @ 02000470
    .word    0x3F93E35E          @ 02000474
    .word    0xA73CBF31          @ 02000478
    .word    0xE6244DC9          @ 0200047C
    .word    0x9A6B41E5          @ 02000480
    .word    0x2B69397E          @ 02000484
    .word    0x111285AC          @ 02000488
    .word    0x20CA6FC8          @ 0200048C
    .word    0xDF064C29          @ 02000490
    .word    0xE7C84770          @ 02000494
    .word    0x0EB5FFD0          @ 02000498
    .word    0xC785D49B          @ 0200049C
    .word    0x9444A4B9          @ 020004A0
    .word    0x7A50C9F2          @ 020004A4
    .word    0xF59648DA          @ 020004A8
    .word    0x58C8FE40          @ 020004AC
    .word    0x6475B712          @ 020004B0
    .word    0x55815710          @ 020004B4
    .word    0xCA25D4EE          @ 020004B8
    .word    0x0D1F0DFF          @ 020004BC
    .word    0x4A32F243          @ 020004C0
    .word    0x87920DE5          @ 020004C4
    .word    0x1D810D77          @ 020004C8
    .word    0x1D199341          @ 020004CC
    .word    0x81125316          @ 020004D0
    .word    0x7C476251          @ 020004D4
    .word    0x521965F2          @ 020004D8
    .word    0x483E3468          @ 020004DC
    .word    0xF143C767          @ 020004E0
    .word    0x2812D6C1          @ 020004E4
    .word    0x728E67B7          @ 020004E8
    .word    0x821E48DC          @ 020004EC
    .word    0x4770DF12          @ 020004F0
    .word    0x10F1603E          @ 020004F4
    .word    0x3DBC0529          @ 020004F8
    .word    0xE43E5AB4          @ 020004FC
    .word    0xF4773C1B          @ 02000500
    .word    0x5E4BA0A7          @ 02000504
    .word    0xD7348563          @ 02000508
    .word    0x99F76EBF          @ 0200050C
    .word    0x588B1BB8          @ 02000510
    .word    0x29B026A5          @ 02000514
    .word    0xC81C492F          @ 02000518
    .word    0x825FA38B          @ 0200051C
    .word    0x2EF89A24          @ 02000520
    .word    0xE1AAA9AD          @ 02000524
    .word    0xD7DB522E          @ 02000528
    .word    0xB3D0D1C7          @ 0200052C
    .word    0x4C1A4257          @ 02000530
    .word    0xD14396CB          @ 02000534
    .word    0x11B5598E          @ 02000538
    .word    0x4B7F1725          @ 0200053C
    .word    0x3B157C73          @ 02000540
    .word    0xA4D9021C          @ 02000544
    .word    0xBABE8398          @ 02000548
    .word    0x4D77AB69          @ 0200054C
    .word    0xBE2B9CC9          @ 02000550
    .word    0x8DBD67D1          @ 02000554
    .word    0xF8DF4FF6          @ 02000558
    .word    0xDF0C4CB4          @ 0200055C
    .word    0xCA544770          @ 02000560
    .word    0xC04EBAEE          @ 02000564
    .word    0x5BB8FC66          @ 02000568
    .word    0x30797A8B          @ 0200056C
    .word    0xADAA16AC          @ 02000570
    .hword   0x52D6              @ 02000574

@ ======================================================================
@ sub_02000576  [thumb]  addr=0x02000576 size=0x114  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02000576:
    .thumb
    push     {r0, r2, r3, r4, r5, lr} @ 02000576 3db5
    subs     r0, #0x78                @ 02000578 7838
    strh     r2, [r3, r2]             @ 0200057A 9a52
    ldrh     r5, [r7, #8]             @ 0200057C 3d89
    .hword   0xF9FC              @ 0200057E
    .word    0x1A1EEB30          @ 02000580
    .word    0xA122F109          @ 02000584
    .word    0xB613A69F          @ 02000588
    .word    0xE0EAE147          @ 0200058C
    .word    0x910FB7B2          @ 02000590
    .word    0x40591489          @ 02000594
    .word    0x387A4FFC          @ 02000598
    .word    0x7DA53C15          @ 0200059C
    .word    0x4153D59F          @ 020005A0
    .word    0x62E52561          @ 020005A4
    .word    0x16DB92BF          @ 020005A8
    .word    0xC82D3281          @ 020005AC
    .word    0x42A2AA8A          @ 020005B0
    .word    0x810D2E58          @ 020005B4
    .word    0xDF042200          @ 020005B8
    .word    0x63294770          @ 020005BC
    .word    0xCA3F854C          @ 020005C0
    .word    0x5EECC385          @ 020005C4
    .word    0x1D933C52          @ 020005C8
    .word    0xBB5BC55A          @ 020005CC
    .word    0x908DB05E          @ 020005D0
    .word    0xB2CC4CCE          @ 020005D4
    .word    0xB4B7949D          @ 020005D8
    .word    0x7CA22BA2          @ 020005DC
    .word    0xB79537CA          @ 020005E0
    .word    0x7C87D269          @ 020005E4
    .word    0xAEE163DF          @ 020005E8
    .word    0x45B8A3D5          @ 020005EC
    .word    0x023F19AF          @ 020005F0
    .word    0xD5819E78          @ 020005F4
    .word    0xB0648E02          @ 020005F8
    .word    0x0FC05F26          @ 020005FC
    .word    0x3F1E7EE6          @ 02000600
    .word    0xE45B0516          @ 02000604
    .word    0x4D40FA45          @ 02000608
    .word    0xDD02A10E          @ 0200060C
    .word    0x57766D37          @ 02000610
    .word    0x25FECA76          @ 02000614
    .word    0x324347C3          @ 02000618
    .word    0xAB615D06          @ 0200061C
    .word    0x4770DF0D          @ 02000620
    .word    0x51342357          @ 02000624
    .word    0x2B5B60E4          @ 02000628
    .word    0x2F7D6154          @ 0200062C
    .word    0x91E60CED          @ 02000630
    .word    0xC6B7FDBD          @ 02000634
    .word    0x1A372E68          @ 02000638
    .word    0x3D75698A          @ 0200063C
    .word    0xEAF3BF43          @ 02000640
    .word    0xC4193C63          @ 02000644
    .word    0x251CD75A          @ 02000648
    .word    0xBA93953E          @ 0200064C
    .word    0x08F56C65          @ 02000650
    .word    0x46634DE3          @ 02000654
    .word    0x320785AE          @ 02000658
    .word    0xF683126A          @ 0200065C
    .word    0x4C5BB62E          @ 02000660
    .word    0x98B94EA9          @ 02000664
    .word    0x3B64DEDE          @ 02000668
    .word    0x3FF3DEC3          @ 0200066C
    .word    0x0F2F44D7          @ 02000670
    .word    0x313A1CB2          @ 02000674
    .word    0x0ADAD2A3          @ 02000678
    .word    0x41CE8A05          @ 0200067C
    .word    0xDEB01CDC          @ 02000680
    .word    0x483CC023          @ 02000684
    .hword   0xDDD3              @ 02000688

@ ======================================================================
@ bios_waitbyloop_0200068A  [thumb]  addr=0x0200068A size=0x176  category=timing
@   - Thin wrapper around BIOS call WaitByLoop
@   - BIOS calls: WaitByLoop
@   - Called from 11 known site(s)
@ ======================================================================
bios_waitbyloop_0200068A:
    .thumb
    svc      #3                       @ 0200068A 03df | BIOS WaitByLoop
    bx       lr                       @ 0200068C 7047
    .hword   0x5FB5              @ 0200068E
    .word    0x42FFE30A          @ 02000690
    .word    0x77210CAE          @ 02000694
    .word    0x6550926C          @ 02000698
    .word    0xE53BA702          @ 0200069C
    .word    0x9B5D2E3C          @ 020006A0
    .word    0x99AF9D0D          @ 020006A4
    .word    0xF1DAAACA          @ 020006A8
    .word    0x845B1042          @ 020006AC
    .word    0x49A8FF70          @ 020006B0
    .word    0x08761970          @ 020006B4
    .word    0x55E6F815          @ 020006B8
    .word    0xDFAB9EBE          @ 020006BC
    .word    0xB4972F3F          @ 020006C0
    .word    0xD7432A2B          @ 020006C4
    .word    0x05B43316          @ 020006C8
    .word    0x830B48C0          @ 020006CC
    .word    0xC59D53C6          @ 020006D0
    .word    0x7EDDF31C          @ 020006D4
    .word    0xBC4E7985          @ 020006D8
    .word    0x8F610057          @ 020006DC
    .word    0xD00C552D          @ 020006E0
    .word    0x58941125          @ 020006E4
    .word    0x3F1CCE86          @ 020006E8
    .word    0x89659B73          @ 020006EC
    .word    0x4E599779          @ 020006F0
    .word    0xB29F13D3          @ 020006F4
    .word    0xD79C4CFB          @ 020006F8
    .word    0x4770DF0F          @ 020006FC
    .word    0xF7F964E8          @ 02000700
    .word    0x338487F8          @ 02000704
    .word    0x17049C3B          @ 02000708
    .word    0xF2585C3D          @ 0200070C
    .word    0x762158DE          @ 02000710
    .word    0x03E979EC          @ 02000714
    .word    0x591B242F          @ 02000718
    .word    0x3917D5F4          @ 0200071C
    .word    0xB7657F70          @ 02000720
    .word    0x8D771EE0          @ 02000724
    .word    0xEEA256C8          @ 02000728
    .word    0xD86CA302          @ 0200072C
    .word    0xED1D9DE0          @ 02000730
    .word    0x2C874601          @ 02000734
    .word    0x70449CC0          @ 02000738
    .word    0x05285F80          @ 0200073C
    .word    0x144140A6          @ 02000740
    .word    0x7E716201          @ 02000744
    .word    0xF9E4581A          @ 02000748
    .word    0x906A51E7          @ 0200074C
    .word    0x6404B1C0          @ 02000750
    .word    0x1FCEDE64          @ 02000754
    .word    0x875E1C77          @ 02000758
    .word    0xD0FBD0D3          @ 0200075C
    .word    0xFCE7FE83          @ 02000760
    .word    0x8FA49CBB          @ 02000764
    .word    0xF9302AC6          @ 02000768
    .word    0xDDFFC77F          @ 0200076C
    .word    0x88A6468C          @ 02000770
    .word    0xFA68BE2C          @ 02000774
    .word    0xDF15FA04          @ 02000778
    .word    0x7B594770          @ 0200077C
    .word    0x44F3F620          @ 02000780
    .word    0x2957D532          @ 02000784
    .word    0xB8597CC7          @ 02000788
    .word    0x3F98DE4C          @ 0200078C
    .word    0x3D130356          @ 02000790
    .word    0xDC70DD29          @ 02000794
    .word    0x0B31C542          @ 02000798
    .word    0x8C8D6945          @ 0200079C
    .word    0xBF8078CD          @ 020007A0
    .word    0x52F4F1CB          @ 020007A4
    .word    0x4B3CA95F          @ 020007A8
    .word    0x5A080723          @ 020007AC
    .word    0x36D79A6A          @ 020007B0
    .word    0x51BC0F77          @ 020007B4
    .word    0xB14BC84F          @ 020007B8
    .word    0xDA4ACD77          @ 020007BC
    .word    0x113B4A18          @ 020007C0
    .word    0xA63A8947          @ 020007C4
    .word    0x6AC29516          @ 020007C8
    .word    0x2DC4D6AD          @ 020007CC
    .word    0xF8BEC0A1          @ 020007D0
    .word    0xA344BE13          @ 020007D4
    .word    0x88D253BE          @ 020007D8
    .word    0x1D55D4DF          @ 020007DC
    .word    0xD4AED34F          @ 020007E0
    .word    0x145D474A          @ 020007E4
    .word    0x6C3773F0          @ 020007E8
    .word    0xD4966AD3          @ 020007EC
    .word    0x7307A062          @ 020007F0
    .word    0x1F677B43          @ 020007F4
    .word    0x1766BF95          @ 020007F8
    .word    0x0000B443          @ 020007FC

@ ======================================================================
@ arm9_entry  [arm]  addr=0x02000800 size=0xBC  category=gfx_mem
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs; OAM; Palette RAM
@   - Contains a loop
@   - Calls: display_02000A78, sub_0200093C, sub_02000950, memcpy_020009FC
@   - Called from 0 known site(s)
@ ======================================================================
arm9_entry:
    .arm
    mov      ip, #0x4000000           @ 02000800 01c3a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    str      ip, [ip, #0x208]         @ 02000804 08c28ce5 | HW: IME/IE/IF interrupt regs
loc_02000808:
    ldrh     r0, [ip, #6]             @ 02000808 b600dce1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    cmp      r0, #0                   @ 0200080C 000050e3
    bne      loc_02000808             @ 02000810 fcffff1a
    bl       display_02000A78         @ 02000814 970000eb
    mov      r0, #0x13                @ 02000818 1300a0e3
    msr      cpsr_c, r0               @ 0200081C 00f021e1
    ldr      r0, [pc, #0xf0]          @ 02000820 f0009fe5
    add      r0, r0, #0x3fc0          @ 02000824 ff0d80e2
    mov      sp, r0                   @ 02000828 00d0a0e1
    mov      r0, #0x12                @ 0200082C 1200a0e3
    msr      cpsr_c, r0               @ 02000830 00f021e1
    ldr      r0, [pc, #0xdc]          @ 02000834 dc009fe5
    add      r0, r0, #0x3fc0          @ 02000838 ff0d80e2
    sub      r0, r0, #0x40            @ 0200083C 400040e2
    sub      sp, r0, #4               @ 02000840 04d040e2
    tst      sp, #4                   @ 02000844 04001de3
    subeq    sp, sp, #4               @ 02000848 04d04d02
    ldr      r1, [pc, #0xc8]          @ 0200084C c8109fe5
    sub      r1, r0, r1               @ 02000850 011040e0
    mov      r0, #0x1f                @ 02000854 1f00a0e3
    msr      cpsr_fsxc, r0            @ 02000858 00f02fe1
    sub      sp, r1, #4               @ 0200085C 04d041e2
    tst      sp, #4                   @ 02000860 04001de3
    subne    sp, sp, #4               @ 02000864 04d04d12
    mov      r0, #0                   @ 02000868 0000a0e3
    ldr      r1, [pc, #0xa4]          @ 0200086C a4109fe5
    mov      r2, #0x4000              @ 02000870 0129a0e3
    bl       sub_0200093C             @ 02000874 300000eb
    mov      r0, #0                   @ 02000878 0000a0e3
    ldr      r1, [pc, #0x9c]          @ 0200087C 9c109fe5 | HW: Palette RAM
    mov      r2, #0x400               @ 02000880 012ba0e3
    bl       sub_0200093C             @ 02000884 2c0000eb
    mov      r0, #0x200               @ 02000888 020ca0e3
    ldr      r1, [pc, #0x90]          @ 0200088C 90109fe5 | HW: OAM
    mov      r2, #0x400               @ 02000890 012ba0e3
    bl       sub_0200093C             @ 02000894 280000eb
    ldr      r1, [pc, #0x88]          @ 02000898 88109fe5 | ptr 0x02000B88
    ldr      r0, [r1, #0x14]          @ 0200089C 140091e5
    bl       sub_02000950             @ 020008A0 2a0000eb
    bl       memcpy_020009FC          @ 020008A4 540000eb
    ldr      r0, [pc, #0x78]          @ 020008A8 78009fe5 | ptr 0x02000B88
    ldr      r1, [r0, #0xc]           @ 020008AC 0c1090e5
    ldr      r2, [r0, #0x10]          @ 020008B0 102090e5
    mov      r3, r1                   @ 020008B4 0130a0e1
    mov      r0, #0                   @ 020008B8 0000a0e3

@ ======================================================================
@ sub_020008BC  [arm]  addr=0x020008BC size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020008BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020008BC:
    .arm
    cmp      r1, r2                   @ 020008BC 020051e1
    strlo    r0, [r1], #4             @ 020008C0 04008134
    blo      sub_020008BC             @ 020008C4 fcffff3a
    bic      r1, r3, #0x1f            @ 020008C8 1f10c3e3

@ ======================================================================
@ cache_mpu_020008CC  [arm]  addr=0x020008CC size=0x70  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Calls: cache_mpu_020008CC, thunk_02025680, thunk_02000B60, memcpy_02025684
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_020008CC:
    .arm
    mcr      p15, #0, r0, c7, c10, #4 @ 020008CC 9a0f07ee | CP15 system control (cache/MPU/TCM)
    mcr      p15, #0, r1, c7, c5, #1  @ 020008D0 351f07ee | CP15 system control (cache/MPU/TCM)
    mcr      p15, #0, r1, c7, c14, #1 @ 020008D4 3e1f07ee | CP15 system control (cache/MPU/TCM)
    add      r1, r1, #0x20            @ 020008D8 201081e2
    cmp      r1, r2                   @ 020008DC 020051e1
    blt      cache_mpu_020008CC       @ 020008E0 f9ffffba
    ldr      r1, [pc, #0x40]          @ 020008E4 40109fe5
    str      r0, [r1]                 @ 020008E8 000081e5
    ldr      r1, [pc, #0x24]          @ 020008EC 24109fe5
    add      r1, r1, #0x3fc0          @ 020008F0 ff1d81e2
    add      r1, r1, #0x3c            @ 020008F4 3c1081e2
    ldr      r0, [pc, #0x30]          @ 020008F8 30009fe5
    str      r0, [r1]                 @ 020008FC 000081e5
    bl       thunk_02025680           @ 02000900 5e9300eb
    bl       thunk_02000B60           @ 02000904 950000eb
    bl       memcpy_02025684          @ 02000908 5d9300eb
    ldr      r1, [pc, #0x20]          @ 0200090C 20109fe5 | func pointer
    ldr      lr, [pc, #0x20]          @ 02000910 20e09fe5
    bx       r1                       @ 02000914 11ff2fe1
    .word    0x027E0000          @ 02000918
    .word    0x00000800          @ 0200091C
    .word    0x05000000          @ 02000920 | HW: Palette RAM
    .word    0x07000000          @ 02000924 | HW: OAM
    .word    0x02000B88          @ 02000928
    .word    0x02FFFF9C          @ 0200092C
    .word    0x01FF8000          @ 02000930
    .word    0x02000C5C          @ 02000934 | func pointer -> sub_02000C5C
    .word    0xFFFF0000          @ 02000938

@ ======================================================================
@ sub_0200093C  [arm]  addr=0x0200093C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200093C:
    .arm
    add      ip, r1, r2               @ 0200093C 02c081e0

@ ======================================================================
@ sub_02000940  [arm]  addr=0x02000940 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02000940
@   - Called from 1 known site(s)
@ ======================================================================
sub_02000940:
    .arm
    cmp      r1, ip                   @ 02000940 0c0051e1
    stmlt    r1!, {r0}                @ 02000944 0100a1b8
    blt      sub_02000940             @ 02000948 fcffffba
    bx       lr                       @ 0200094C 1eff2fe1

@ ======================================================================
@ sub_02000950  [arm]  addr=0x02000950 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02000950:
    .arm
    cmp      r0, #0                   @ 02000950 000050e3
    beq      loc_020009F8             @ 02000954 2700000a
    push     {r4, r5, r6, r7}         @ 02000958 f0002de9
    ldmdb    r0, {r1, r2}             @ 0200095C 060010e9
    add      r2, r0, r2               @ 02000960 022080e0
    sub      r3, r0, r1, lsr #24      @ 02000964 213c40e0
    bic      r1, r1, #0xff000000      @ 02000968 ff14c1e3
    sub      r1, r0, r1               @ 0200096C 011040e0
    mov      r4, r2                   @ 02000970 0240a0e1

@ ======================================================================
@ sub_02000974  [arm]  addr=0x02000974 size=0x60  category=unknown
@   - Contains a loop
@   - Calls: sub_020009D4, sub_02000974
@   - Called from 1 known site(s)
@ ======================================================================
sub_02000974:
    .arm
    cmp      r3, r1                   @ 02000974 010053e1
    ble      sub_020009D4             @ 02000978 150000da
    ldrb     r5, [r3, #-1]!           @ 0200097C 015073e5
    mov      r6, #8                   @ 02000980 0860a0e3
loc_02000984:
    subs     r6, r6, #1               @ 02000984 016056e2
    blt      sub_02000974             @ 02000988 f9ffffba
    tst      r5, #0x80                @ 0200098C 800015e3
    bne      loc_020009A0             @ 02000990 0200001a
    ldrb     r0, [r3, #-1]!           @ 02000994 010073e5
    strb     r0, [r2, #-1]!           @ 02000998 010062e5
    b        loc_020009C8             @ 0200099C 090000ea
loc_020009A0:
    ldrb     ip, [r3, #-1]!           @ 020009A0 01c073e5
    ldrb     r7, [r3, #-1]!           @ 020009A4 017073e5
    orr      r7, r7, ip, lsl #8       @ 020009A8 0c7487e1
    bic      r7, r7, #0xf000          @ 020009AC 0f7ac7e3
    add      r7, r7, #2               @ 020009B0 027087e2
    add      ip, ip, #0x20            @ 020009B4 20c08ce2
loc_020009B8:
    ldrb     r0, [r2, r7]             @ 020009B8 0700d2e7
    strb     r0, [r2, #-1]!           @ 020009BC 010062e5
    subs     ip, ip, #0x10            @ 020009C0 10c05ce2
    bge      loc_020009B8             @ 020009C4 fbffffaa
loc_020009C8:
    cmp      r3, r1                   @ 020009C8 010053e1
    lsl      r5, r5, #1               @ 020009CC 8550a0e1
    bgt      loc_02000984             @ 020009D0 ebffffca

@ ======================================================================
@ sub_020009D4  [arm]  addr=0x020009D4 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020009D4:
    .arm
    mov      r0, #0                   @ 020009D4 0000a0e3
    bic      r3, r1, #0x1f            @ 020009D8 1f30c1e3

@ ======================================================================
@ cache_mpu_020009DC  [arm]  addr=0x020009DC size=0x20  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Calls: cache_mpu_020009DC
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_020009DC:
    .arm
    mcr      p15, #0, r0, c7, c10, #4 @ 020009DC 9a0f07ee | CP15 system control (cache/MPU/TCM)
    mcr      p15, #0, r3, c7, c5, #1  @ 020009E0 353f07ee | CP15 system control (cache/MPU/TCM)
    mcr      p15, #0, r3, c7, c14, #1 @ 020009E4 3e3f07ee | CP15 system control (cache/MPU/TCM)
    add      r3, r3, #0x20            @ 020009E8 203083e2
    cmp      r3, r4                   @ 020009EC 040053e1
    blt      cache_mpu_020009DC       @ 020009F0 f9ffffba
    pop      {r4, r5, r6, r7}         @ 020009F4 f000bde8
loc_020009F8:
    bx       lr                       @ 020009F8 1eff2fe1

@ ======================================================================
@ memcpy_020009FC  [arm]  addr=0x020009FC size=0x44  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_020009FC:
    .arm
    ldr      r0, [pc, #0x6c]          @ 020009FC 6c009fe5 | ptr 0x02000B88
    ldr      r1, [r0]                 @ 02000A00 001090e5
    ldr      r2, [r0, #4]             @ 02000A04 042090e5
    ldr      r3, [r0, #8]             @ 02000A08 083090e5
loc_02000A0C:
    cmp      r1, r2                   @ 02000A0C 020051e1
    beq      loc_02000A6C             @ 02000A10 1500000a
    ldr      r5, [r1], #4             @ 02000A14 045091e4
    ldr      r7, [r1], #4             @ 02000A18 047091e4
    add      r6, r5, r7               @ 02000A1C 076085e0
    mov      r4, r5                   @ 02000A20 0540a0e1
loc_02000A24:
    cmp      r4, r6                   @ 02000A24 060054e1
    ldrmi    r7, [r3], #4             @ 02000A28 04709344
    strmi    r7, [r4], #4             @ 02000A2C 04708444
    bmi      loc_02000A24             @ 02000A30 fbffff4a
    ldr      r7, [r1], #4             @ 02000A34 047091e4
    add      r6, r4, r7               @ 02000A38 076084e0
    mov      r7, #0                   @ 02000A3C 0070a0e3

@ ======================================================================
@ sub_02000A40  [arm]  addr=0x02000A40 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02000A40
@   - Called from 1 known site(s)
@ ======================================================================
sub_02000A40:
    .arm
    cmp      r4, r6                   @ 02000A40 060054e1
    strlo    r7, [r4], #4             @ 02000A44 04708434
    blo      sub_02000A40             @ 02000A48 fcffff3a
    bic      r4, r5, #0x1f            @ 02000A4C 1f40c5e3

@ ======================================================================
@ cache_mpu_02000A50  [arm]  addr=0x02000A50 size=0x28  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Calls: cache_mpu_02000A50
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02000A50:
    .arm
    mcr      p15, #0, r7, c7, c10, #4 @ 02000A50 9a7f07ee | CP15 system control (cache/MPU/TCM)
    mcr      p15, #0, r4, c7, c5, #1  @ 02000A54 354f07ee | CP15 system control (cache/MPU/TCM)
    mcr      p15, #0, r4, c7, c14, #1 @ 02000A58 3e4f07ee | CP15 system control (cache/MPU/TCM)
    add      r4, r4, #0x20            @ 02000A5C 204084e2
    cmp      r4, r6                   @ 02000A60 060054e1
    blt      cache_mpu_02000A50       @ 02000A64 f9ffffba
    b        loc_02000A0C             @ 02000A68 e7ffffea
loc_02000A6C:
    b        loc_02000A74             @ 02000A6C 000000ea
    .word    0x02000B88          @ 02000A70
loc_02000A74:
    bx       lr                       @ 02000A74 1eff2fe1

@ ======================================================================
@ display_02000A78  [arm]  addr=0x02000A78 size=0xE8  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Uses CP15 (cache/MPU/TCM control)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
display_02000A78:
    .arm
    mrc      p15, #0, r0, c1, c0, #0  @ 02000A78 100f11ee | CP15 system control (cache/MPU/TCM)
    ldr      r1, [pc, #0xac]          @ 02000A7C ac109fe5
    bic      r0, r0, r1               @ 02000A80 0100c0e1
    mcr      p15, #0, r0, c1, c0, #0  @ 02000A84 100f01ee | CP15 system control (cache/MPU/TCM)
    mov      r0, #0                   @ 02000A88 0000a0e3
    mcr      p15, #0, r0, c7, c5, #0  @ 02000A8C 150f07ee | CP15 system control (cache/MPU/TCM)
    mcr      p15, #0, r0, c7, c6, #0  @ 02000A90 160f07ee | CP15 system control (cache/MPU/TCM)
    mcr      p15, #0, r0, c7, c10, #4 @ 02000A94 9a0f07ee | CP15 system control (cache/MPU/TCM)
    ldr      r0, [pc, #0x94]          @ 02000A98 94009fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mcr      p15, #0, r0, c6, c0, #0  @ 02000A9C 100f06ee | CP15 system control (cache/MPU/TCM)
    ldr      r0, [pc, #0x90]          @ 02000AA0 90009fe5 | ptr 0x02000031
    mcr      p15, #0, r0, c6, c1, #0  @ 02000AA4 110f06ee | CP15 system control (cache/MPU/TCM)
    ldr      r0, [pc, #0x8c]          @ 02000AA8 8c009fe5
    mcr      p15, #0, r0, c6, c2, #0  @ 02000AAC 120f06ee | CP15 system control (cache/MPU/TCM)
    ldr      r0, [pc, #0x88]          @ 02000AB0 88009fe5
    mcr      p15, #0, r0, c6, c3, #0  @ 02000AB4 130f06ee | CP15 system control (cache/MPU/TCM)
    ldr      r0, [pc, #0x84]          @ 02000AB8 84009fe5
    orr      r0, r0, #0x1a            @ 02000ABC 1a0080e3
    orr      r0, r0, #1               @ 02000AC0 010080e3
    mcr      p15, #0, r0, c6, c4, #0  @ 02000AC4 140f06ee | CP15 system control (cache/MPU/TCM)
    ldr      r0, [pc, #0x78]          @ 02000AC8 78009fe5
    mcr      p15, #0, r0, c6, c5, #0  @ 02000ACC 150f06ee | CP15 system control (cache/MPU/TCM)
    ldr      r0, [pc, #0x74]          @ 02000AD0 74009fe5
    mcr      p15, #0, r0, c6, c6, #0  @ 02000AD4 160f06ee | CP15 system control (cache/MPU/TCM)
    ldr      r0, [pc, #0x70]          @ 02000AD8 70009fe5
    mcr      p15, #0, r0, c6, c7, #0  @ 02000ADC 170f06ee | CP15 system control (cache/MPU/TCM)
    mov      r0, #0x20                @ 02000AE0 2000a0e3
    mcr      p15, #0, r0, c9, c1, #1  @ 02000AE4 310f09ee | CP15 system control (cache/MPU/TCM)
    ldr      r0, [pc, #0x54]          @ 02000AE8 54009fe5
    orr      r0, r0, #0xa             @ 02000AEC 0a0080e3
    mcr      p15, #0, r0, c9, c1, #0  @ 02000AF0 110f09ee | CP15 system control (cache/MPU/TCM)
    mov      r0, #0x4a                @ 02000AF4 4a00a0e3
    mcr      p15, #0, r0, c2, c0, #1  @ 02000AF8 300f02ee | CP15 system control (cache/MPU/TCM)
    mov      r0, #0x4a                @ 02000AFC 4a00a0e3
    mcr      p15, #0, r0, c2, c0, #0  @ 02000B00 100f02ee | CP15 system control (cache/MPU/TCM)
    mov      r0, #0xa                 @ 02000B04 0a00a0e3
    mcr      p15, #0, r0, c3, c0, #0  @ 02000B08 100f03ee | CP15 system control (cache/MPU/TCM)
    ldr      r0, [pc, #0x40]          @ 02000B0C 40009fe5
    mcr      p15, #0, r0, c5, c0, #3  @ 02000B10 700f05ee | CP15 system control (cache/MPU/TCM)
    ldr      r0, [pc, #0x3c]          @ 02000B14 3c009fe5
    mcr      p15, #0, r0, c5, c0, #2  @ 02000B18 500f05ee | CP15 system control (cache/MPU/TCM)
    mrc      p15, #0, r0, c1, c0, #0  @ 02000B1C 100f11ee | CP15 system control (cache/MPU/TCM)
    ldr      r1, [pc, #0x34]          @ 02000B20 34109fe5
    orr      r0, r0, r1               @ 02000B24 010080e1
    mcr      p15, #0, r0, c1, c0, #0  @ 02000B28 100f01ee | CP15 system control (cache/MPU/TCM)
    bx       lr                       @ 02000B2C 1eff2fe1
    .word    0x000F9005          @ 02000B30
    .word    0x04000033          @ 02000B34 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0x02000031          @ 02000B38
    .word    0x027FF017          @ 02000B3C
    .word    0x08000035          @ 02000B40
    .word    0x027E0000          @ 02000B44
    .word    0x0100002F          @ 02000B48
    .word    0xFFFF001D          @ 02000B4C
    .word    0x02FFF017          @ 02000B50
    .word    0x05101011          @ 02000B54
    .word    0x15111111          @ 02000B58
    .word    0x0005707D          @ 02000B5C

@ ======================================================================
@ thunk_02000B60  [arm]  addr=0x02000B60 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02000B60:
    .arm
    bx       lr                       @ 02000B60 1eff2fe1

@ ======================================================================
@ thunk_02000B64  [arm]  addr=0x02000B64 size=0xF8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 6 known site(s)
@ ======================================================================
thunk_02000B64:
    .arm
    bx       lr                       @ 02000B64 1eff2fe1
    .word    0x00000000          @ 02000B68
    .word    0x00000000          @ 02000B6C
    .word    0x00000000          @ 02000B70
    .word    0x00000000          @ 02000B74
    .word    0x00000900          @ 02000B78
    .word    0x00000001          @ 02000B7C
    .word    0xDEC08133          @ 02000B80
    .word    0x3381C0DE          @ 02000B84
    .word    0x0215C6A0          @ 02000B88
    .word    0x0215C6B8          @ 02000B8C
    .word    0x0215C100          @ 02000B90 | func pointer -> irq_0215C100
    .word    0x0215C100          @ 02000B94 | func pointer -> irq_0215C100
    .word    0x0223BC00          @ 02000B98
    .word    0x020D5974          @ 02000B9C
    .word    0x05037535          @ 02000BA0
    .word    0xDEC00621          @ 02000BA4
    .word    0x2106C0DE          @ 02000BA8
    .word    0x4B44535B          @ 02000BAC
    .word    0x4E494E2B          @ 02000BB0
    .word    0x444E4554          @ 02000BB4
    .word    0x41423A4F          @ 02000BB8
    .word    0x50554B43          @ 02000BBC
    .word    0x0000005D          @ 02000BC0
    .word    0x4B44535B          @ 02000BC4
    .word    0x4942552B          @ 02000BC8
    .word    0x54495551          @ 02000BCC
    .word    0x3A53554F          @ 02000BD0
    .word    0x5D535043          @ 02000BD4
    .word    0x00000000          @ 02000BD8
    .word    0x4B44535B          @ 02000BDC
    .word    0x4E494E2B          @ 02000BE0
    .word    0x444E4554          @ 02000BE4
    .word    0x57443A4F          @ 02000BE8
    .word    0x332E3543          @ 02000BEC
    .word    0x3030332E          @ 02000BF0
    .word    0x322E3130          @ 02000BF4
    .word    0x31393030          @ 02000BF8
    .word    0x2E393230          @ 02000BFC
    .word    0x31353332          @ 02000C00
    .word    0x4C57545F          @ 02000C04
    .word    0x5F435744          @ 02000C08
    .word    0x5F335F35          @ 02000C0C
    .word    0x43544150          @ 02000C10
    .word    0x005D3148          @ 02000C14
    .word    0x4B44535B          @ 02000C18
    .word    0x4E494E2B          @ 02000C1C
    .word    0x444E4554          @ 02000C20
    .word    0x69573A4F          @ 02000C24
    .word    0x2E336946          @ 02000C28
    .word    0x30332E33          @ 02000C2C
    .word    0x2E313030          @ 02000C30
    .word    0x39303032          @ 02000C34
    .word    0x39323031          @ 02000C38
    .word    0x31353631          @ 02000C3C
    .word    0x0000005D          @ 02000C40
    .word    0x4B44535B          @ 02000C44
    .word    0x4942552B          @ 02000C48
    .word    0x54495551          @ 02000C4C
    .word    0x3A53554F          @ 02000C50
    .word    0x5D4C5353          @ 02000C54
    .word    0x00000000          @ 02000C58

@ ======================================================================
@ sub_02000C5C  [arm]  addr=0x02000C5C size=0x210  category=unknown
@   - Contains a loop
@   - Calls: display_0207941C, sub_0207A990, sub_0207902C, sub_0207A384, sub_0207B334, sub_0207FAB0, sub_0207922C, sub_0208C8B4 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_02000C5C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02000C5C f0412de9
    ldr      r0, [pc, #0x1b4]         @ 02000C60 b4019fe5 | func pointer
    ldr      r1, [pc, #0x1b4]         @ 02000C64 b4119fe5 | ptr 0x0208C6F0
    bl       display_0207941C         @ 02000C68 ebe101eb
    bl       sub_0207A990             @ 02000C6C 47e701eb
    ldr      r4, [pc, #0x1ac]         @ 02000C70 ac419fe5
    ldr      r0, [pc, #0x1ac]         @ 02000C74 ac019fe5 | ptr 0x0208C6A8
    mov      r1, r4                   @ 02000C78 0410a0e1
    bl       sub_0207902C             @ 02000C7C eae001eb
    ldr      r0, [pc, #0x1a4]         @ 02000C80 a4019fe5 | func pointer
    add      r1, r4, #1               @ 02000C84 011084e2
    bl       sub_0207902C             @ 02000C88 e7e001eb
    ldr      r0, [pc, #0x19c]         @ 02000C8C 9c019fe5 | ptr 0x0207AA80
    mov      r1, r4                   @ 02000C90 0410a0e1
    bl       sub_0207902C             @ 02000C94 e4e001eb
    ldr      r0, [pc, #0x194]         @ 02000C98 94019fe5 | ptr 0x0207ADA8
    add      r1, r4, #9               @ 02000C9C 091084e2
    bl       sub_0207902C             @ 02000CA0 e1e001eb
    ldr      r0, [pc, #0x18c]         @ 02000CA4 8c019fe5 | ptr 0x0207AD4C
    add      r1, r4, #9               @ 02000CA8 091084e2
    bl       sub_0207902C             @ 02000CAC dee001eb
    ldr      r0, [pc, #0x184]         @ 02000CB0 84019fe5 | func pointer
    add      r1, r4, #5               @ 02000CB4 051084e2
    bl       sub_0207902C             @ 02000CB8 dbe001eb
    ldr      r0, [pc, #0x17c]         @ 02000CBC 7c019fe5 | ptr 0x0207AAC4
    add      r1, r4, #6               @ 02000CC0 061084e2
    bl       sub_0207902C             @ 02000CC4 d8e001eb
    bl       sub_0207A384             @ 02000CC8 ade501eb
    add      r1, r4, #9               @ 02000CCC 091084e2
    ldr      r0, [pc, #0x16c]         @ 02000CD0 6c019fe5 | func pointer
    bl       sub_0207902C             @ 02000CD4 d4e001eb
    bl       sub_0207B334             @ 02000CD8 95e901eb
    ldr      r0, [pc, #0x164]         @ 02000CDC 64019fe5 | func pointer
    mov      r1, #1                   @ 02000CE0 0110a0e3
    bl       sub_0207902C             @ 02000CE4 d0e001eb
    ldr      r0, [pc, #0x15c]         @ 02000CE8 5c019fe5 | ptr 0x0207AA20
    mov      r4, #0x300               @ 02000CEC 034ca0e3
    mov      r1, r4                   @ 02000CF0 0410a0e1
    bl       sub_0207902C             @ 02000CF4 cce001eb
    add      r1, r4, #0xff            @ 02000CF8 ff1084e2
    ldr      r0, [pc, #0x14c]         @ 02000CFC 4c019fe5 | func pointer
    bl       sub_0207902C             @ 02000D00 c9e001eb
    ldr      r0, [pc, #0x148]         @ 02000D04 48019fe5 | ptr 0x0207AA50
    mov      r4, #0x400               @ 02000D08 014ba0e3
    mov      r1, r4                   @ 02000D0C 0410a0e1
    bl       sub_0207902C             @ 02000D10 c5e001eb
    add      r1, r4, #0xff            @ 02000D14 ff1084e2
    ldr      r0, [pc, #0x138]         @ 02000D18 38019fe5 | func pointer
    bl       sub_0207902C             @ 02000D1C c2e001eb
    ldr      r0, [pc, #0x134]         @ 02000D20 34019fe5 | ptr 0x0207AA00
    mov      r4, #0x500               @ 02000D24 054ca0e3
    mov      r1, r4                   @ 02000D28 0410a0e1
    bl       sub_0207902C             @ 02000D2C bee001eb
    add      r1, r4, #0xff            @ 02000D30 ff1084e2
    ldr      r0, [pc, #0x124]         @ 02000D34 24019fe5 | ptr 0x0207AA14
    bl       sub_0207902C             @ 02000D38 bbe001eb
    bl       sub_0207FAB0             @ 02000D3C 5bfb01eb
    bl       sub_0207922C             @ 02000D40 39e101eb
    bl       sub_0208C8B4             @ 02000D44 da2e02eb
    bl       sub_02089ED8             @ 02000D48 622402eb
    bl       sub_0208C5B0             @ 02000D4C 172e02eb
    bl       sub_0208A9D8             @ 02000D50 202702eb
    bl       sub_0208BD34             @ 02000D54 f62b02eb
    bl       display_0208C860         @ 02000D58 c02e02eb
    ldr      r4, [pc, #0x100]         @ 02000D5C 00419fe5
    ldr      r6, [pc, #0x100]         @ 02000D60 00619fe5
    mov      r5, #1                   @ 02000D64 0150a0e3
    mov      r8, #0xc                 @ 02000D68 0c80a0e3
    mov      r7, #0                   @ 02000D6C 0070a0e3
loc_02000D70:
    bl       sub_02078EBC             @ 02000D70 51e001eb
    bl       thunk_0207A3B0           @ 02000D74 8de501eb
    cmp      r0, #0                   @ 02000D78 000050e3
    ldreq    r0, [r6]                 @ 02000D7C 00009605
    orreq    r0, r0, #0x200           @ 02000D80 020c8003
    streq    r0, [r6]                 @ 02000D84 00008605
    bl       thunk_0207A3B0           @ 02000D88 88e501eb
    cmp      r0, #0x30c               @ 02000D8C c30f50e3
    bne      loc_02000DB0             @ 02000D90 0600001a
    ldr      r0, [r6]                 @ 02000D94 000096e5
    tst      r0, #2                   @ 02000D98 020010e3
    beq      loc_02000DB0             @ 02000D9C 0300000a
    tst      r0, #0x200               @ 02000DA0 020c10e3
    beq      loc_02000DB0             @ 02000DA4 0100000a
    mov      r0, r5                   @ 02000DA8 0500a0e1
    bl       gx3d_0208C5D0            @ 02000DAC 072e02eb
loc_02000DB0:
    ldr      r1, [r6]                 @ 02000DB0 001096e5
    tst      r1, #0x80                @ 02000DB4 800011e3
    bne      loc_02000E00             @ 02000DB8 1000001a
    tst      r1, #8                   @ 02000DBC 080011e3
    bne      loc_02000E00             @ 02000DC0 0e00001a
    ldrh     r0, [r4]                 @ 02000DC4 b000d4e1
    and      r0, r0, #0x8000          @ 02000DC8 020900e2
    asrs     r0, r0, #0xf             @ 02000DCC c007b0e1
    beq      loc_02000E00             @ 02000DD0 0a00000a
    tst      r1, #4                   @ 02000DD4 040011e3
    beq      loc_02000DF8             @ 02000DD8 0600000a
    bl       sub_0208BE30             @ 02000DDC 132c02eb
    mov      r0, r8                   @ 02000DE0 0800a0e1
    mov      r1, r7                   @ 02000DE4 0710a0e1
    mov      r2, r7                   @ 02000DE8 0720a0e1
    bl       irq_0200E6D0             @ 02000DEC 373600eb
    bl       sub_0208BE48             @ 02000DF0 142c02eb
    b        loc_02000D70             @ 02000DF4 ddffffea
loc_02000DF8:
    bl       sub_0208C70C             @ 02000DF8 432e02eb
    b        loc_02000D70             @ 02000DFC dbffffea
loc_02000E00:
    tst      r1, #0x100               @ 02000E00 010c11e3
    beq      loc_02000D70             @ 02000E04 d9ffff0a
    bl       sub_0208C844             @ 02000E08 8d2e02eb
    ldr      r0, [r6]                 @ 02000E0C 000096e5
    bic      r0, r0, #0x100           @ 02000E10 010cc0e3
    str      r0, [r6]                 @ 02000E14 000086e5
    b        loc_02000D70             @ 02000E18 d4ffffea
    .word    0x0208C6BC          @ 02000E1C | func pointer -> sub_0208C6BC
    .word    0x0208C6F0          @ 02000E20
    .word    0x0000F002          @ 02000E24
    .word    0x0208C6A8          @ 02000E28
    .word    0x0200738C          @ 02000E2C | func pointer -> timing_0200738C
    .word    0x0207AA80          @ 02000E30
    .word    0x0207ADA8          @ 02000E34
    .word    0x0207AD4C          @ 02000E38
    .word    0x0207AA8C          @ 02000E3C | func pointer -> sub_0207AA8C
    .word    0x0207AAC4          @ 02000E40
    .word    0x0207A168          @ 02000E44 | func pointer -> input_0207A168
    .word    0x0207ADF4          @ 02000E48 | func pointer -> ipc_0207ADF4
    .word    0x0207AA20          @ 02000E4C
    .word    0x0207AA34          @ 02000E50 | func pointer -> gx3d_0207AA34
    .word    0x0207AA50          @ 02000E54
    .word    0x0207AA64          @ 02000E58 | func pointer -> gx3d_0207AA64
    .word    0x0207AA00          @ 02000E5C
    .word    0x0207AA14          @ 02000E60
    .word    0x02FFFFA8          @ 02000E64
    .word    0x02231274          @ 02000E68

@ ======================================================================
@ sub_02000E6C  [arm]  addr=0x02000E6C size=0x54  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02000E6C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02000E6C f8402de9
    ldr      r5, [r0]                 @ 02000E70 005090e5
    ldr      ip, [r0, #0xc]           @ 02000E74 0cc090e5
    ldmib    r0, {r4, lr}             @ 02000E78 104090e9
    smull    r7, r0, r2, r5           @ 02000E7C 9275c0e0
    smull    r6, r5, r2, r4           @ 02000E80 9264c5e0
    smull    r4, lr, r3, lr           @ 02000E84 934ecee0
    smull    ip, r2, r3, ip           @ 02000E88 93ccc2e0
    lsr      r7, r7, #0xc             @ 02000E8C 2776a0e1
    lsr      r6, r6, #0xc             @ 02000E90 2666a0e1
    lsr      r4, r4, #0xc             @ 02000E94 2446a0e1
    lsr      r3, ip, #0xc             @ 02000E98 2c36a0e1
    orr      r7, r7, r0, lsl #20      @ 02000E9C 007a87e1
    orr      r6, r6, r5, lsl #20      @ 02000EA0 056a86e1
    orr      r4, r4, lr, lsl #20      @ 02000EA4 0e4a84e1
    orr      r3, r3, r2, lsl #20      @ 02000EA8 023a83e1
    str      r7, [r1]                 @ 02000EAC 007081e5
    str      r6, [r1, #4]             @ 02000EB0 046081e5
    str      r4, [r1, #8]             @ 02000EB4 084081e5
    str      r3, [r1, #0xc]           @ 02000EB8 0c3081e5
    pop      {r3, r4, r5, r6, r7, pc} @ 02000EBC f880bde8

