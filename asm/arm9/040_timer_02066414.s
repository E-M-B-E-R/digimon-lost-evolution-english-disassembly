@ FILE 040_timer_02066414.s  addr=0x02066414-0x02069108  category=timer
@ Mostly: Hardware timers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_02066414  [arm]  addr=0x02066414 size=0xC10  category=unknown
@   - Contains a loop
@   - Calls: thunk_0206ED94, sub_020610C0, filesys_0204BEBC, timer_02046EA8, timer_02006A3C, thunk_02023F00, sub_02067024, sub_0206DE54
@   - Called from 0 known site(s)
@ ======================================================================
sub_02066414:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02066414 f8432de9
    sub      sp, sp, #8               @ 02066418 08d04de2
    mov      r5, r0                   @ 0206641C 0050a0e1
    mov      r4, #1                   @ 02066420 0140a0e3
    mov      r7, #0                   @ 02066424 0070a0e3
    bl       thunk_0206ED94           @ 02066428 592200eb
    cmp      r0, #0                   @ 0206642C 000050e3
    addeq    sp, sp, #8               @ 02066430 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02066434 f883bd08
    bl       sub_020610C0             @ 02066438 20ebffeb
    cmp      r0, #0                   @ 0206643C 000050e3
    addne    sp, sp, #8               @ 02066440 08d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02066444 f883bd18
    cmp      r5, #0                   @ 02066448 000055e3
    bne      loc_02066498             @ 0206644C 1100001a
    bl       thunk_0206ED94           @ 02066450 4f2200eb
    ldr      r0, [r0, #0x10]          @ 02066454 100090e5
    cmp      r0, #0                   @ 02066458 000050e3
    beq      loc_0206646C             @ 0206645C 0200000a
    bl       thunk_0206ED94           @ 02066460 4b2200eb
    ldr      r0, [r0, #0x10]          @ 02066464 100090e5
    bl       filesys_0204BEBC         @ 02066468 9396ffeb
loc_0206646C:
    bl       thunk_0206ED94           @ 0206646C 482200eb
    ldr      r0, [r0, #4]             @ 02066470 040090e5
    cmp      r0, #0                   @ 02066474 000050e3
    addeq    sp, sp, #8               @ 02066478 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0206647C f883bd08
    bl       thunk_0206ED94           @ 02066480 432200eb
    ldr      r0, [r0, #4]             @ 02066484 040090e5
    ldr      r0, [r0]                 @ 02066488 000090e5
    bl       timer_02046EA8           @ 0206648C 8582ffeb
    add      sp, sp, #8               @ 02066490 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02066494 f883bde8
loc_02066498:
    bl       thunk_0206ED94           @ 02066498 3d2200eb
    ldr      r0, [r0, #0x61c]         @ 0206649C 1c0690e5
    cmp      r0, #0                   @ 020664A0 000050e3
    addeq    sp, sp, #8               @ 020664A4 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020664A8 f883bd08
    bl       thunk_0206ED94           @ 020664AC 382200eb
    ldr      r0, [r0, #0x61c]         @ 020664B0 1c0690e5
    cmp      r0, #0x16                @ 020664B4 160050e3
    addls    pc, pc, r0, lsl #2       @ 020664B8 00f18f90
    b        loc_02066F8C             @ 020664BC b20200ea
    .word    0xEA0002B1          @ 020664C0
    .word    0xEA0001A0          @ 020664C4
    .word    0xEA00009B          @ 020664C8
    .word    0xEA000012          @ 020664CC
    .word    0xEA000099          @ 020664D0
    .word    0xEA0002AC          @ 020664D4
    .word    0xEA0000CD          @ 020664D8
    .word    0xEA0002AA          @ 020664DC
    .word    0xEA0002A9          @ 020664E0
    .word    0xEA0001D8          @ 020664E4
    .word    0xEA000209          @ 020664E8
    .word    0xEA00025B          @ 020664EC
    .word    0xEA00027F          @ 020664F0
    .word    0xEA0002A4          @ 020664F4
    .word    0xEA000130          @ 020664F8
    .word    0xEA0002A2          @ 020664FC
    .word    0xEA00016B          @ 02066500
    .word    0xEA0002A0          @ 02066504
    .word    0xEA00029F          @ 02066508
    .word    0xEA00029E          @ 0206650C
    .word    0xEA00029D          @ 02066510
    .word    0xEA00029C          @ 02066514
    .word    0xEA000087          @ 02066518
    .word    0xEB00221C          @ 0206651C
    .word    0xE5900644          @ 02066520
    .word    0xE3500000          @ 02066524
    .word    0x0A000064          @ 02066528
    .word    0xEBFE8142          @ 0206652C
    .word    0xE1A06000          @ 02066530
    .word    0xE1A08001          @ 02066534
    .word    0xEB002215          @ 02066538
    .word    0xE1A09000          @ 0206653C
    .word    0xEB002213          @ 02066540
    .word    0xE1A05000          @ 02066544
    .word    0xE5990648          @ 02066548
    .word    0xE599164C          @ 0206654C
    .word    0xE0562000          @ 02066550
    .word    0xE0C80001          @ 02066554
    .word    0xE1A01300          @ 02066558
    .word    0xE1811D22          @ 0206655C
    .word    0xE1A00302          @ 02066560
    .word    0xE59F2DA0          @ 02066564
    .word    0xE1A03007          @ 02066568
    .word    0xEBFEF663          @ 0206656C
    .word    0xE3510000          @ 02066570
    .word    0xE5951644          @ 02066574
    .word    0x01500001          @ 02066578
    .word    0x9A00004F          @ 0206657C
    .word    0xEB002203          @ 02066580
    .word    0xE5807644          @ 02066584
    .word    0xEB002201          @ 02066588
    .word    0xE5900798          @ 0206658C
    .word    0xE3500000          @ 02066590
    .word    0x0A000014          @ 02066594
    .word    0xEB0021FD          @ 02066598
    .word    0xEB0021FC          @ 0206659C
    .word    0xE5D0162B          @ 020665A0
    .word    0xE2811001          @ 020665A4
    .word    0xE5C0162B          @ 020665A8
    .word    0xEB0021F8          @ 020665AC
    .word    0xE1A04000          @ 020665B0
    .word    0xEB0021F6          @ 020665B4
    .word    0xE5D4162B          @ 020665B8
    .word    0xE5D007B6          @ 020665BC
    .word    0xE1510000          @ 020665C0
    .word    0x9A000004          @ 020665C4
    .word    0xE59F1D40          @ 020665C8
    .word    0xE3A00015          @ 020665CC
    .word    0xEB000509          @ 020665D0
    .word    0xE28DD008          @ 020665D4
    .word    0xE8BD83F8          @ 020665D8
    .word    0xE1A00007          @ 020665DC
    .word    0xEB0011AD          @ 020665E0
    .word    0xE28DD008          @ 020665E4
    .word    0xE8BD83F8          @ 020665E8
    .word    0xEB0023B6          @ 020665EC
    .word    0xE3500001          @ 020665F0
    .word    0x1A000002          @ 020665F4
    .word    0xE1A00004          @ 020665F8
    .word    0xEB0021E8          @ 020665FC
    .word    0xEA000261          @ 02066600
    .word    0xEB0021E2          @ 02066604
    .word    0xE5D00015          @ 02066608
    .word    0xE3500003          @ 0206660C
    .word    0x1A000019          @ 02066610
    .word    0xEB0021DE          @ 02066614
    .word    0xEB0021DD          @ 02066618
    .word    0xE5D0162B          @ 0206661C
    .word    0xE2811001          @ 02066620
    .word    0xE5C0162B          @ 02066624
    .word    0xEB0021D9          @ 02066628
    .word    0xE1A05000          @ 0206662C
    .word    0xEB0021D7          @ 02066630
    .word    0xE5D5162B          @ 02066634
    .word    0xE5D007B6          @ 02066638
    .word    0xE1510000          @ 0206663C
    .word    0x9A000004          @ 02066640
    .word    0xE59F1CC8          @ 02066644
    .word    0xE3A00015          @ 02066648
    .word    0xEB0004EA          @ 0206664C
    .word    0xE28DD008          @ 02066650
    .word    0xE8BD83F8          @ 02066654
    .word    0xEB0021CD          @ 02066658
    .word    0xE5900554          @ 0206665C
    .word    0xE1A01007          @ 02066660
    .word    0xEB001073          @ 02066664
    .word    0xEB001067          @ 02066668
    .word    0xE3500000          @ 0206666C
    .word    0x0A000012          @ 02066670
    .word    0xE28DD008          @ 02066674
    .word    0xE8BD83F8          @ 02066678
    .word    0xEB0021C4          @ 0206667C
    .word    0xE5D00015          @ 02066680
    .word    0xE3500001          @ 02066684
    .word    0x1A000006          @ 02066688
    .word    0xEB002340          @ 0206668C
    .word    0xE1A00007          @ 02066690
    .word    0xEB001180          @ 02066694
    .word    0xE3500000          @ 02066698
    .word    0x1A000007          @ 0206669C
    .word    0xE28DD008          @ 020666A0
    .word    0xE8BD83F8          @ 020666A4
    .word    0xEB002339          @ 020666A8
    .word    0xE1A00007          @ 020666AC
    .word    0xEB001179          @ 020666B0
    .word    0xE3500000          @ 020666B4
    .word    0x028DD008          @ 020666B8
    .word    0x08BD83F8          @ 020666BC
    .word    0xEB0021B3          @ 020666C0
    .hword   0x0638              @ 020666C4
    .thumb
loc_020666C6:
    b        loc_020661EA             @ 020666C6 90e5
    .word    0xE3500000          @ 020666C8
    .word    0x0A00022E          @ 020666CC
    .word    0xEBFE80D9          @ 020666D0
    .word    0xE1A05000          @ 020666D4
    .word    0xE1A06001          @ 020666D8
    .word    0xEB0021AC          @ 020666DC
    .word    0xE590263C          @ 020666E0
    .word    0xE5901640          @ 020666E4
    .word    0xE0552002          @ 020666E8
    .word    0xE0C61001          @ 020666EC
    .word    0xE1A01301          @ 020666F0
    .word    0xE1A00302          @ 020666F4
    .word    0xE1811D22          @ 020666F8
    .word    0xE59F2C08          @ 020666FC
    .word    0xE1A03007          @ 02066700
    .word    0xEBFEF5FD          @ 02066704
    .word    0xE1510007          @ 02066708
    .word    0xE59F1C04          @ 0206670C
    .word    0x01500001          @ 02066710
    .word    0x3A00021C          @ 02066714
    .word    0xEB00219D          @ 02066718
    .word    0xE5900554          @ 0206671C
    .word    0xE1A01007          @ 02066720
    .word    0xEB001043          @ 02066724
    .word    0xEB001037          @ 02066728
    .word    0xE3500000          @ 0206672C
    .word    0x0A000215          @ 02066730
    .word    0xE28DD008          @ 02066734
    .word    0xE8BD83F8          @ 02066738
    .word    0xEB002194          @ 0206673C
    .word    0xE59005E4          @ 02066740
    .word    0xE3500000          @ 02066744
    .word    0xDA00020F          @ 02066748
    .word    0xEB002190          @ 0206674C
    .word    0xE590061C          @ 02066750
    .word    0xE3500002          @ 02066754
    .word    0x1A00000B          @ 02066758
    .word    0xEB00218C          @ 0206675C
    .word    0xE59005E4          @ 02066760
    .word    0xE3500001          @ 02066764
    .word    0x0A000003          @ 02066768
    .word    0xEB002188          @ 0206676C
    .word    0xE59007AC          @ 02066770
    .word    0xE3500001          @ 02066774
    .word    0x8A000001          @ 02066778
    .word    0xE3A05EFA          @ 0206677C
    .word    0xEA00000A          @ 02066780
    .word    0xE59F5B90          @ 02066784
    .word    0xEA000008          @ 02066788
    .word    0xEB002180          @ 0206678C
    .word    0xE590061C          @ 02066790
    .word    0xE3A05EFA          @ 02066794
    .word    0xE3500016          @ 02066798
    .word    0x0A000003          @ 0206679C
    .word    0xEB00217B          @ 020667A0
    .word    0xE59005E4          @ 020667A4
    .word    0xE3500001          @ 020667A8
    .word    0x159F5B68          @ 020667AC
    .word    0xEBFE80A1          @ 020667B0
    .word    0xE1A08000          @ 020667B4
    .word    0xE1A06001          @ 020667B8
    .word    0xEB002174          @ 020667BC
    .word    0xE59025E8          @ 020667C0
    .word    0xE59035EC          @ 020667C4
    .word    0xE0582002          @ 020667C8
    .word    0xE0C60003          @ 020667CC
    .word    0xE1A01300          @ 020667D0
    .word    0xE1811D22          @ 020667D4
loc_020667D8:
    lsls     r2, r0, #0xc             @ 020667D8 0203
    b        loc_02066B1E             @ 020667DA a0e1
    .word    0xE59F2B28          @ 020667DC
    .word    0xE1A03007          @ 020667E0
    .word    0xEBFEF5C5          @ 020667E4
    .word    0xE3510000          @ 020667E8
    .word    0x01500005          @ 020667EC
    .word    0x9A0001E5          @ 020667F0
    .word    0xEB002166          @ 020667F4
    .word    0xE590067C          @ 020667F8
    .word    0xEB000780          @ 020667FC
    .word    0xEB001900          @ 02066800
    .word    0xE3500000          @ 02066804
    .word    0x128DD008          @ 02066808
    .word    0x18BD83F8          @ 0206680C
    .word    0xEA0001DB          @ 02066810
    .word    0xEB00215E          @ 02066814
    .word    0xE590360C          @ 02066818
    .word    0xE5902608          @ 0206681C
    .word    0xE1530007          @ 02066820
    .word    0x01520007          @ 02066824
    .word    0x0A000020          @ 02066828
    .word    0xEBFE8082          @ 0206682C
    .word    0xE1A05000          @ 02066830
    .word    0xE1A06001          @ 02066834
    .word    0xEB002155          @ 02066838
    .word    0xE5902608          @ 0206683C
    .word    0xE590360C          @ 02066840
    .word    0xE0555002          @ 02066844
    .word    0xE0C60003          @ 02066848
    .word    0xE1A01300          @ 0206684C
    .word    0xE59F2AB4          @ 02066850
    .word    0xE1811D25          @ 02066854
    .word    0xE1A00305          @ 02066858
    .word    0xE1A03007          @ 0206685C
    .word    0xEBFEF5A6          @ 02066860
    .word    0xE1510007          @ 02066864
    .word    0xE59F1AB0          @ 02066868
    .word    0x01500001          @ 0206686C
    .word    0x9A0001C5          @ 02066870
    .word    0xEB002146          @ 02066874
    .word    0xE5807608          @ 02066878
    .word    0xE580760C          @ 0206687C
    .word    0xEB002311          @ 02066880
    .word    0xE3500001          @ 02066884
    .word    0x1A000000          @ 02066888
    .word    0xEAFFFF59          @ 0206688C
    .word    0xEB00213F          @ 02066890
    .word    0xE5900554          @ 02066894
    .word    0xEB0011BB          @ 02066898
    .word    0xE3500000          @ 0206689C
    .word    0x1A0001B9          @ 020668A0
    .word    0xEB0022BA          @ 020668A4
    .word    0xE28DD008          @ 020668A8
    .word    0xE8BD83F8          @ 020668AC
    .word    0xEB002137          @ 020668B0
    .word    0xE5D006D8          @ 020668B4
    .word    0xE3500006          @ 020668B8
    .word    0x1A0001B2          @ 020668BC
    .word    0xEBFE805D          @ 020668C0
    .word    0xE1A05000          @ 020668C4
    .word    0xE1A06001          @ 020668C8
    .word    0xEB002130          @ 020668CC
    .word    0xE5902768          @ 020668D0
    .word    0xE590376C          @ 020668D4
    .word    0xE0555002          @ 020668D8
    .word    0xE0C60003          @ 020668DC
    .word    0xE1A01300          @ 020668E0
    .word    0xE59F2A20          @ 020668E4
    .word    0xE1811D25          @ 020668E8
    .word    0xE1A00305          @ 020668EC
    .word    0xE1A03007          @ 020668F0
    .word    0xEBFEF581          @ 020668F4
    .word    0xE1510007          @ 020668F8
    .word    0xE59F1A20          @ 020668FC
    .word    0x01500001          @ 02066900
    .word    0x9A0001A0          @ 02066904
    .word    0xEB0022EF          @ 02066908
    .word    0xE3500001          @ 0206690C
    .word    0x1A000001          @ 02066910
    .word    0xEB000430          @ 02066914
    .word    0xEAFFFF36          @ 02066918
    .word    0xEB00211C          @ 0206691C
    .word    0xE5D016D9          @ 02066920
    .word    0xE2811001          @ 02066924
    .word    0xE5C016D9          @ 02066928
    .word    0xEB002118          @ 0206692C
    .word    0xE5D006D9          @ 02066930
    .word    0xE3500005          @ 02066934
    .word    0x9A000008          @ 02066938
    .word    0xEB000426          @ 0206693C
    .word    0xEB002113          @ 02066940
    .word    0xE5900554          @ 02066944
    .word    0xEB00118F          @ 02066948
    .word    0xE3500000          @ 0206694C
    .word    0x1A00018D          @ 02066950
    .word    0xEB00228E          @ 02066954
    .word    0xE28DD008          @ 02066958
    .word    0xE8BD83F8          @ 0206695C
    .word    0xEB00210B          @ 02066960
    .word    0xE1A06000          @ 02066964
    .word    0xEB002109          @ 02066968
    .word    0xE1A05000          @ 0206696C
    .word    0xEB002107          @ 02066970
    .word    0xE1A09000          @ 02066974
    .word    0xEB002105          @ 02066978
    .word    0xE1A08000          @ 0206697C
    .word    0xEB002103          @ 02066980
    .word    0xE2881E6E          @ 02066984
    .word    0xE58D1000          @ 02066988
    .word    0xE2893C06          @ 0206698C
    .word    0xE5901764          @ 02066990
    .word    0xE3A00006          @ 02066994
    .word    0xE58D1004          @ 02066998
    .word    0xE5961760          @ 0206699C
    .word    0xE59526DC          @ 020669A0
    .word    0xE1D33DBA          @ 020669A4
    .word    0xEB0008F9          @ 020669A8
    .word    0xEB000F96          @ 020669AC
    .word    0xE3500000          @ 020669B0
    .word    0x0A000174          @ 020669B4
    .word    0xE28DD008          @ 020669B8
    .word    0xE8BD83F8          @ 020669BC
    .word    0xEB0020F3          @ 020669C0
    .word    0xE5D006D8          @ 020669C4
    .word    0xE3500002          @ 020669C8
    .word    0x1A00016E          @ 020669CC
    .word    0xEB0020EF          @ 020669D0
    .word    0xE5D00015          @ 020669D4
    .word    0xE3500000          @ 020669D8
    .word    0x1A000011          @ 020669DC
    .word    0xEBFE8015          @ 020669E0
    .word    0xE1A05000          @ 020669E4
    .word    0xE1A06001          @ 020669E8
    .word    0xEB0020E8          @ 020669EC
    .word    0xE5902768          @ 020669F0
    .word    0xE590376C          @ 020669F4
    .word    0xE0552002          @ 020669F8
    .word    0xE0C60003          @ 020669FC
    .word    0xE1A01300          @ 02066A00
    .word    0xE1811D22          @ 02066A04
    .word    0xE1A00302          @ 02066A08
    .word    0xE59F28F8          @ 02066A0C
    .word    0xE1A03007          @ 02066A10
    .word    0xEBFEF539          @ 02066A14
    .word    0xE1510007          @ 02066A18
    .word    0xE59F1900          @ 02066A1C
    .word    0x01500001          @ 02066A20
    .word    0x8A000015          @ 02066A24
    .word    0xEB0020D9          @ 02066A28
    .word    0xE5D00015          @ 02066A2C
    .word    0xE3500000          @ 02066A30
    .word    0x0A000154          @ 02066A34
    .word    0xEBFE7FFF          @ 02066A38
    .word    0xE1A05000          @ 02066A3C
    .word    0xE1A06001          @ 02066A40
    .word    0xEB0020D2          @ 02066A44
    .word    0xE5902768          @ 02066A48
    .word    0xE590176C          @ 02066A4C
    .word    0xE0552002          @ 02066A50
    .word    0xE0C61001          @ 02066A54
    .word    0xE1A01301          @ 02066A58
    .word    0xE1A00302          @ 02066A5C
    .word    0xE1811D22          @ 02066A60
    .word    0xE59F28A0          @ 02066A64
    .word    0xE1A03007          @ 02066A68
    .word    0xEBFEF523          @ 02066A6C
    .word    0xE1510007          @ 02066A70
    .word    0xE59F18AC          @ 02066A74
    .word    0x01500001          @ 02066A78
    .word    0x9A000142          @ 02066A7C
    .word    0xEB0003D5          @ 02066A80
    .word    0xEB002290          @ 02066A84
    .word    0xE3500001          @ 02066A88
    .word    0x1A000001          @ 02066A8C
    .word    0xE3A00001          @ 02066A90
    .word    0xEAFFFED8          @ 02066A94
    .word    0xEB0020BD          @ 02066A98
    .word    0xE5900554          @ 02066A9C
    .word    0xEB001126          @ 02066AA0
    .word    0xE3500000          @ 02066AA4
    .word    0x1A000137          @ 02066AA8
    .word    0xE28DD008          @ 02066AAC
    .word    0xE8BD83F8          @ 02066AB0
    .word    0xEB0020B6          @ 02066AB4
    .word    0xE5D006D8          @ 02066AB8
    .word    0xE3500008          @ 02066ABC
    .word    0x1A000131          @ 02066AC0
    .word    0xEBFE7FDC          @ 02066AC4
    .word    0xE1A05000          @ 02066AC8
    .word    0xE1A06001          @ 02066ACC
    .word    0xEB0020AF          @ 02066AD0
    .word    0xE5902768          @ 02066AD4
    .word    0xE590176C          @ 02066AD8
    .word    0xE0552002          @ 02066ADC
    .word    0xE0C61001          @ 02066AE0
    .word    0xE1A01301          @ 02066AE4
    .word    0xE1A00302          @ 02066AE8
    .word    0xE1811D22          @ 02066AEC
    .word    0xE59F2814          @ 02066AF0
    .word    0xE1A03007          @ 02066AF4
    .word    0xEBFEF500          @ 02066AF8
    .word    0xE1510007          @ 02066AFC
    .word    0xE59F1824          @ 02066B00
    .word    0x01500001          @ 02066B04
    .word    0x9A00011F          @ 02066B08
    .word    0xEB0020A0          @ 02066B0C
    .word    0xE5D016D9          @ 02066B10
    .word    0xE2811001          @ 02066B14
    .word    0xE5C016D9          @ 02066B18
    .hword   0x209C              @ 02066B1C
loc_02066B1E:
    add.w    r6, r0, sb, lsr #3       @ 02066B1E 00ebd906
    b        loc_020666C6             @ 02066B22 d0e5
    .word    0xE3500000          @ 02066B24
    .word    0x0A000117          @ 02066B28
    .word    0xEB0003AA          @ 02066B2C
    .word    0xEB002097          @ 02066B30
    .word    0xE5900554          @ 02066B34
    .word    0xEB001100          @ 02066B38
    .word    0xE3500000          @ 02066B3C
    .word    0x1A000111          @ 02066B40
    .word    0xE28DD008          @ 02066B44
    .word    0xE8BD83F8          @ 02066B48
    .word    0xEBFFF710          @ 02066B4C
    .word    0xE3500004          @ 02066B50
    .word    0x1A00010C          @ 02066B54
    .word    0xEB00208D          @ 02066B58
    .word    0xE5D0062F          @ 02066B5C
    .word    0xE3500000          @ 02066B60
    .word    0x0A000108          @ 02066B64
    .word    0xEBFE7FB3          @ 02066B68
    .word    0xE1A05000          @ 02066B6C
    .word    0xE1A06001          @ 02066B70
    .word    0xEB002086          @ 02066B74
    .word    0xE5902670          @ 02066B78
    .word    0xE5901674          @ 02066B7C
    .word    0xE0552002          @ 02066B80
    .word    0xE0C61001          @ 02066B84
    .word    0xE1A01301          @ 02066B88
    .word    0xE1A00302          @ 02066B8C
    .word    0xE1811D22          @ 02066B90
    .word    0xE59F2770          @ 02066B94
    .word    0xE1A03007          @ 02066B98
    .word    0xEBFEF4D7          @ 02066B9C
    .word    0xE1510007          @ 02066BA0
    .word    0xE59F1780          @ 02066BA4
    .word    0x01500001          @ 02066BA8
    .word    0x9A0000F6          @ 02066BAC
    .word    0xEB002077          @ 02066BB0
    .word    0xE2800F55          @ 02066BB4
    .word    0xE2806B01          @ 02066BB8
    .word    0xEB002074          @ 02066BBC
    .word    0xE5D0062E          @ 02066BC0
    .word    0xE3500005          @ 02066BC4
    .word    0x3A000005          @ 02066BC8
    .word    0xE5960000          @ 02066BCC
    .word    0xEB0010ED          @ 02066BD0
    .word    0xE3500000          @ 02066BD4
    .word    0x1A0000EB          @ 02066BD8
    .word    0xE28DD008          @ 02066BDC
    .word    0xE8BD83F8          @ 02066BE0
    .word    0xE58D7000          @ 02066BE4
    .word    0xE58D7004          @ 02066BE8
    .word    0xE1D630BC          @ 02066BEC
    .word    0xE3A05040          @ 02066BF0
    .word    0xE1A00005          @ 02066BF4
    .word    0xE8960006          @ 02066BF8
    .word    0xEB000864          @ 02066BFC
    .word    0xEB000F01          @ 02066C00
    .word    0xE3500000          @ 02066C04
    .word    0x128DD008          @ 02066C08
    .word    0x18BD83F8          @ 02066C0C
    .word    0xEB00205F          @ 02066C10
    .word    0xE5D0162E          @ 02066C14
    .word    0xE2811001          @ 02066C18
    .word    0xE5C0162E          @ 02066C1C
    .word    0xEBFE7F85          @ 02066C20
    .word    0xE1A08000          @ 02066C24
    .word    0xE1A06001          @ 02066C28
    .word    0xEB002058          @ 02066C2C
    .word    0xE59F16F8          @ 02066C30
    .word    0xE2452041          @ 02066C34
    .word    0xE0988001          @ 02066C38
    .word    0xE5808670          @ 02066C3C
    .word    0xE0A61002          @ 02066C40
    .word    0xE5801674          @ 02066C44
    .word    0xEA0000CF          @ 02066C48
    .word    0xEB00221E          @ 02066C4C
    .word    0xEB00204F          @ 02066C50
    .word    0xE1A05000          @ 02066C54
    .word    0xE5857788          @ 02066C58
    .word    0xE5C5779C          @ 02066C5C
    .word    0xE5C5779D          @ 02066C60
    .word    0xEB001DBA          @ 02066C64
    .word    0xE3500000          @ 02066C68
    .word    0x1A00000A          @ 02066C6C
    .word    0xE1A00007          @ 02066C70
    .word    0xEB002156          @ 02066C74
    .word    0xE5D00016          @ 02066C78
    .word    0xEBFFF71C          @ 02066C7C
    .word    0xE3500000          @ 02066C80
    .word    0x1A000004          @ 02066C84
    .word    0xE59F16A4          @ 02066C88
    .word    0xE3A00015          @ 02066C8C
    .word    0xEB000359          @ 02066C90
    .word    0xE28DD008          @ 02066C94
    .word    0xE8BD83F8          @ 02066C98
    .word    0xE5950678          @ 02066C9C
    .word    0xE1A01004          @ 02066CA0
loc_02066CA4:
    asrs     r1, r2, #0x1e            @ 02066CA4 9117
    add.w    r7, r0, r8, lsl #6       @ 02066CA6 00eb8817
    b        loc_020667D8             @ 02066CAA 95e5
    .word    0xE1810014          @ 02066CAC
    .word    0xE5850788          @ 02066CB0
    .word    0xEB001DA6          @ 02066CB4
    .word    0xE3500000          @ 02066CB8
    .word    0x0A00000E          @ 02066CBC
    .word    0xEB002056          @ 02066CC0
    .word    0xE3500000          @ 02066CC4
    .word    0x1A000003          @ 02066CC8
    .word    0xE59F1660          @ 02066CCC
    .word    0xE3A00015          @ 02066CD0
    .word    0xEB000348          @ 02066CD4
    .word    0xEA0000AB          @ 02066CD8
    .word    0xEB001D73          @ 02066CDC
    .word    0xE3A0000A          @ 02066CE0
    .word    0xEB00202E          @ 02066CE4
    .word    0xEB002029          @ 02066CE8
    .word    0xE5900010          @ 02066CEC
    .word    0xEBFF9513          @ 02066CF0
    .word    0xEB00179B          @ 02066CF4
    .word    0xEA0000A3          @ 02066CF8
    .word    0xEB002024          @ 02066CFC
    .word    0xE5900010          @ 02066D00
    .word    0xEBFF950E          @ 02066D04
    .word    0xE3A0000A          @ 02066D08
    .word    0xEB002024          @ 02066D0C
    .word    0xEAFFFFF7          @ 02066D10
    .word    0xEB001D8E          @ 02066D14
    .word    0xE3500000          @ 02066D18
    .word    0x0A00003C          @ 02066D1C
    .word    0xEBFE7F45          @ 02066D20
    .word    0xE1A05000          @ 02066D24
    .word    0xE1A06001          @ 02066D28
    .word    0xEB002018          @ 02066D2C
    .word    0xE5902670          @ 02066D30
    .word    0xE5903674          @ 02066D34
    .word    0xE0552002          @ 02066D38
    .word    0xE0C60003          @ 02066D3C
    .word    0xE1A01300          @ 02066D40
    .word    0xE1A05007          @ 02066D44
    .word    0xE1811D22          @ 02066D48
    .word    0xE1A00302          @ 02066D4C
    .word    0xE59F25B4          @ 02066D50
    .word    0xE1A03005          @ 02066D54
    .word    0xEBFEF468          @ 02066D58
    .word    0xE3510000          @ 02066D5C
    .word    0xE59F15D0          @ 02066D60
    .word    0x01500001          @ 02066D64
    .word    0x9A000020          @ 02066D68
    .word    0xEB001D4F          @ 02066D6C
    .word    0xEB002007          @ 02066D70
    .word    0xE5D0179C          @ 02066D74
    .word    0xE2812001          @ 02066D78
    .word    0xE20210FF          @ 02066D7C
    .word    0xE5C0279C          @ 02066D80
    .word    0xE3510005          @ 02066D84
    .word    0x9A000018          @ 02066D88
    .word    0xEB002000          @ 02066D8C
    .word    0xE1A06000          @ 02066D90
    .word    0xEB001FFE          @ 02066D94
    .word    0xE5961788          @ 02066D98
    .word    0xE590078C          @ 02066D9C
    .word    0xE0010000          @ 02066DA0
    .word    0xE1E06000          @ 02066DA4
    .word    0xEB002039          @ 02066DA8
    .word    0xE3500000          @ 02066DAC
    .word    0xDA000009          @ 02066DB0
    .word    0xE1A00005          @ 02066DB4
    .word    0xEB002105          @ 02066DB8
    .word    0xE5D00016          @ 02066DBC
    .word    0xE1160014          @ 02066DC0
    .word    0x0A000000          @ 02066DC4
    .word    0xEBFFF7B5          @ 02066DC8
    .word    0xE2855001          @ 02066DCC
    .word    0xEB00202F          @ 02066DD0
    .word    0xE1550000          @ 02066DD4
    .word    0xBAFFFFF5          @ 02066DD8
    .word    0xEB001FEC          @ 02066DDC
    .word    0xE1A05000          @ 02066DE0
    .word    0xEB001FEA          @ 02066DE4
    .word    0xE590078C          @ 02066DE8
    .word    0xE5850788          @ 02066DEC
    .word    0xEB001FE7          @ 02066DF0
    .word    0xE1A05000          @ 02066DF4
    .word    0xEB001FE5          @ 02066DF8
    .word    0xE5951788          @ 02066DFC
    .word    0xE590078C          @ 02066E00
    .word    0xE1310000          @ 02066E04
    .word    0x1A00005F          @ 02066E08
    .word    0xE3A0000B          @ 02066E0C
    .word    0xEAFFFF1F          @ 02066E10
    .word    0xEBFE7F08          @ 02066E14
    .word    0xE1A05000          @ 02066E18
    .word    0xE1A06001          @ 02066E1C
    .word    0xEB001FDB          @ 02066E20
    .word    0xE5902670          @ 02066E24
    .word    0xE5901674          @ 02066E28
    .word    0xE0552002          @ 02066E2C
    .word    0xE0C61001          @ 02066E30
    .word    0xE1A01301          @ 02066E34
    .word    0xE1A00302          @ 02066E38
    .word    0xE1811D22          @ 02066E3C
    .word    0xE59F24C4          @ 02066E40
    .word    0xE1A03007          @ 02066E44
    .word    0xEBFEF42C          @ 02066E48
    .word    0xE1510007          @ 02066E4C
    .word    0xE59F14E4          @ 02066E50
    .word    0x01500001          @ 02066E54
    .word    0x9A00004B          @ 02066E58
    .word    0xEAFFFF9A          @ 02066E5C
    .word    0xEB001D3B          @ 02066E60
    .word    0xE3500000          @ 02066E64
    .word    0x0A00000E          @ 02066E68
    .word    0xEB001FEB          @ 02066E6C
    .word    0xE3500000          @ 02066E70
    .word    0x1A000000          @ 02066E74
    .word    0xEAFFFF93          @ 02066E78
    .word    0xE1A00007          @ 02066E7C
    .word    0xEB001D69          @ 02066E80
    .word    0xEB001FC2          @ 02066E84
    .word    0xE58077A0          @ 02066E88
    .word    0xE58077A4          @ 02066E8C
    .word    0xEB001FE9          @ 02066E90
    .word    0xEB002216          @ 02066E94
    .word    0xEB001FBD          @ 02066E98
    .word    0xE5900010          @ 02066E9C
    .word    0xEBFF94A7          @ 02066EA0
    .word    0xEA000038          @ 02066EA4
    .word    0xEBFE7EE3          @ 02066EA8
    .word    0xE1A05000          @ 02066EAC
    .word    0xE1A06001          @ 02066EB0
    .word    0xEB001FB6          @ 02066EB4
    .word    0xE5902670          @ 02066EB8
    .word    0xE5901674          @ 02066EBC
    .word    0xE0552002          @ 02066EC0
    .word    0xE0C61001          @ 02066EC4
    .word    0xE1A01301          @ 02066EC8
    .word    0xE1A00302          @ 02066ECC
    .word    0xE1811D22          @ 02066ED0
    .word    0xE59F2430          @ 02066ED4
    .word    0xE1A03007          @ 02066ED8
    .word    0xEBFEF407          @ 02066EDC
    .word    0xE1510007          @ 02066EE0
    .word    0xE59F1454          @ 02066EE4
    .word    0x01500001          @ 02066EE8
    .word    0x9A000026          @ 02066EEC
    .word    0xEAFFFDC0          @ 02066EF0
    .word    0xEB001FA6          @ 02066EF4
    .word    0xE59005E4          @ 02066EF8
    .word    0xE3500000          @ 02066EFC
    .word    0xDA000021          @ 02066F00
    .word    0xEBFE7ECC          @ 02066F04
    .word    0xE1A05000          @ 02066F08
    .word    0xE1A06001          @ 02066F0C
    .word    0xEB001F9F          @ 02066F10
    .word    0xE59025E8          @ 02066F14
    .word    0xE59015EC          @ 02066F18
    .word    0xE0552002          @ 02066F1C
    .word    0xE0C61001          @ 02066F20
    .word    0xE1A01301          @ 02066F24
    .word    0xE1A00302          @ 02066F28
    .word    0xE1811D22          @ 02066F2C
    .word    0xE59F23D4          @ 02066F30
    .word    0xE1A03007          @ 02066F34
    .word    0xEBFEF3F0          @ 02066F38
    .word    0xE1510007          @ 02066F3C
    .word    0x03500D7D          @ 02066F40
    .word    0x9A000010          @ 02066F44
    .word    0xEB001F91          @ 02066F48
    .word    0xE5D01794          @ 02066F4C
    .word    0xE2812001          @ 02066F50
    .word    0xE20210FF          @ 02066F54
    .word    0xE5C02794          @ 02066F58
    .word    0xE351000F          @ 02066F5C
    .word    0x9A000001          @ 02066F60
    .word    0xE59F13A4          @ 02066F64
    .word    0xEAFFFF58          @ 02066F68
    .word    0xE1A00007          @ 02066F6C
    .word    0xEB0005A3          @ 02066F70
    .word    0xEB001723          @ 02066F74
    .word    0xE3500000          @ 02066F78
    .word    0x128DD008          @ 02066F7C
    .word    0x18BD83F8          @ 02066F80
    .word    0xEB001F82          @ 02066F84
    .word    0xE58075E4          @ 02066F88
    .arm
loc_02066F8C:
    bl       thunk_0206ED94           @ 02066F8C 801f00eb
    ldr      r0, [r0, #0x61c]         @ 02066F90 1c0690e5
    cmp      r0, #0xe                 @ 02066F94 0e0050e3
    beq      loc_02066FAC             @ 02066F98 0300000a
    bl       thunk_0206ED94           @ 02066F9C 7c1f00eb
    ldr      r0, [r0, #0x61c]         @ 02066FA0 1c0690e5
    cmp      r0, #5                   @ 02066FA4 050050e3
    bne      sub_02067024             @ 02066FA8 1d00001a
loc_02066FAC:
    bl       thunk_0206ED94           @ 02066FAC 781f00eb
    ldr      r3, [r0, #0x604]         @ 02066FB0 043690e5
    ldr      r2, [r0, #0x600]         @ 02066FB4 002690e5
    cmp      r3, r7                   @ 02066FB8 070053e1
    cmpeq    r2, r7                   @ 02066FBC 07005201
    beq      sub_02067024             @ 02066FC0 1700000a
    bl       timer_02006A3C           @ 02066FC4 9c7efeeb
    mov      r5, r0                   @ 02066FC8 0050a0e1
    mov      r6, r1                   @ 02066FCC 0160a0e1
    bl       thunk_0206ED94           @ 02066FD0 6f1f00eb
    ldr      r2, [r0, #0x600]         @ 02066FD4 002690e5
    ldr      r3, [r0, #0x604]         @ 02066FD8 043690e5
    subs     r5, r5, r2               @ 02066FDC 025055e0
    sbc      r0, r6, r3               @ 02066FE0 0300c6e0
    lsl      r1, r0, #6               @ 02066FE4 0013a0e1
    ldr      r2, [pc, #0x31c]         @ 02066FE8 1c239fe5
    orr      r1, r1, r5, lsr #26      @ 02066FEC 251d81e1
    lsl      r0, r5, #6               @ 02066FF0 0503a0e1
    mov      r3, r7                   @ 02066FF4 0730a0e1
    bl       thunk_02023F00           @ 02066FF8 c0f3feeb
    cmp      r1, r7                   @ 02066FFC 070051e1
    ldr      r1, [pc, #0x33c]         @ 02067000 3c139fe5
    cmpeq    r0, r1                   @ 02067004 01005001
    bls      sub_02067024             @ 02067008 0500009a
    bl       thunk_0206ED94           @ 0206700C 601f00eb
    add      r3, r0, #0x610           @ 02067010 613e80e2
    mov      r1, r7                   @ 02067014 0710a0e1
    mov      r2, r7                   @ 02067018 0720a0e1
    mov      r0, #1                   @ 0206701C 0100a0e3
    bl       sub_0206DE54             @ 02067020 8b1b00eb

@ ======================================================================
@ sub_02067024  [arm]  addr=0x02067024 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206F6B8, thunk_0206ED94, sub_0206EE94, sub_02067174
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067024:
    .arm
    bl       sub_0206F6B8             @ 02067024 a32100eb
    cmp      r0, #0                   @ 02067028 000050e3
    bne      sub_02067174             @ 0206702C 5000001a
    bl       thunk_0206ED94           @ 02067030 571f00eb
    ldr      r0, [r0, #0x5a4]         @ 02067034 a40590e5
    cmp      r0, #0                   @ 02067038 000050e3
    bne      sub_02067174             @ 0206703C 4c00001a
    bl       thunk_0206ED94           @ 02067040 531f00eb
    ldr      r0, [r0, #0x61c]         @ 02067044 1c0690e5
    cmp      r0, #1                   @ 02067048 010050e3
    bne      sub_02067174             @ 0206704C 4800001a
    bl       thunk_0206ED94           @ 02067050 4f1f00eb
    ldr      r0, [r0, #0x57c]         @ 02067054 7c0590e5
    cmp      r0, #0                   @ 02067058 000050e3
    bne      sub_02067174             @ 0206705C 4400001a
    bl       sub_0206EE94             @ 02067060 8b1f00eb
    cmp      r0, #2                   @ 02067064 020050e3
    ble      sub_02067174             @ 02067068 410000da
    mov      r5, #1                   @ 0206706C 0150a0e3
    bl       sub_0206EE94             @ 02067070 871f00eb
    cmp      r0, #1                   @ 02067074 010050e3
    ble      sub_02067174             @ 02067078 3d0000da
    ldr      r8, [pc, #0x2c4]         @ 0206707C c4829fe5 | ptr 0x02151460

@ ======================================================================
@ sub_02067080  [arm]  addr=0x02067080 size=0xE4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206F1D4, sub_0206F19C, sub_020648F4, timer_0206F3EC, timer_02006A3C, sub_02067164, thunk_0206ED94, sub_0206A838 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067080:
    .arm
    mov      r0, r5                   @ 02067080 0500a0e1
    bl       sub_0206F1D4             @ 02067084 522000eb
    mov      r6, r0                   @ 02067088 0060a0e1
    bl       sub_0206F19C             @ 0206708C 422000eb
    cmp      r0, r6                   @ 02067090 060050e1
    beq      sub_02067164             @ 02067094 3200000a
    ldrb     r0, [r6, #0x16]          @ 02067098 1600d6e5
    bl       sub_020648F4             @ 0206709C 14f6ffeb
    cmp      r0, #0                   @ 020670A0 000050e3
    bne      sub_02067164             @ 020670A4 2e00001a
    ldr      r0, [r6, #0x20]          @ 020670A8 200096e5
    ldr      r2, [r6, #0x1c]          @ 020670AC 1c2096e5
    cmp      r0, #0                   @ 020670B0 000050e3
    cmpeq    r2, #0                   @ 020670B4 00005203
    bne      loc_020670C8             @ 020670B8 0200001a
    bl       timer_0206F3EC           @ 020670BC ca2000eb
    str      r0, [r6, #0x1c]          @ 020670C0 1c0086e5
    str      r1, [r6, #0x20]          @ 020670C4 201086e5
loc_020670C8:
    bl       timer_02006A3C           @ 020670C8 5b7efeeb
    ldr      r2, [r6, #0x20]          @ 020670CC 202096e5
    ldr      ip, [r6, #0x1c]          @ 020670D0 1cc096e5
    cmp      r1, r2                   @ 020670D4 020051e1
    cmpeq    r0, ip                   @ 020670D8 0c005001
    bls      sub_02067164             @ 020670DC 2000009a
    ldr      r1, [r6, #0x18]          @ 020670E0 181096e5
    ldr      r0, [r8, #4]             @ 020670E4 040098e5
    cmp      r1, r0                   @ 020670E8 000051e1
    bgt      sub_02067164             @ 020670EC 1c0000ca
    bl       timer_0206F3EC           @ 020670F0 bd2000eb
    str      r0, [r6, #0x1c]          @ 020670F4 1c0086e5
    str      r1, [r6, #0x20]          @ 020670F8 201086e5
    bl       thunk_0206ED94           @ 020670FC 241f00eb
    add      r0, r0, #0x154           @ 02067100 550f80e2
    add      r5, r0, #0x400           @ 02067104 015b80e2
    mov      r8, r6                   @ 02067108 0680a0e1
    ldm      r8!, {r0, r1, r2, r3}    @ 0206710C 0f00b8e8
    stm      r5!, {r0, r1, r2, r3}    @ 02067110 0f00a5e8
    ldm      r8!, {r0, r1, r2, r3}    @ 02067114 0f00b8e8
    stm      r5!, {r0, r1, r2, r3}    @ 02067118 0f00a5e8
    ldm      r8, {r0, r1}             @ 0206711C 030098e8
    stm      r5, {r0, r1}             @ 02067120 030085e8
    bl       thunk_0206ED94           @ 02067124 1a1f00eb
    str      r4, [r0, #0x5a4]         @ 02067128 a44580e5
    ldr      r0, [r6]                 @ 0206712C 000096e5
    mov      r1, r7                   @ 02067130 0710a0e1
    bl       sub_0206A838             @ 02067134 bf0d00eb
    bl       sub_0206A80C             @ 02067138 b30d00eb
    cmp      r0, #0                   @ 0206713C 000050e3
    beq      loc_02067154             @ 02067140 0300000a
    bl       thunk_0206ED94           @ 02067144 121f00eb
    str      r7, [r0, #0x5a4]         @ 02067148 a47580e5
    bl       sub_0206F394             @ 0206714C 902000eb
    b        sub_02067174             @ 02067150 070000ea
loc_02067154:
    bl       sub_0206F6C8             @ 02067154 5b2100eb
    mov      r0, #3                   @ 02067158 0300a0e3
    bl       timer_0206EDA4           @ 0206715C 101f00eb
    b        sub_02067174             @ 02067160 030000ea

@ ======================================================================
@ sub_02067164  [arm]  addr=0x02067164 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206EE94, sub_02067080
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067164:
    .arm
    add      r5, r5, #1               @ 02067164 015085e2
    bl       sub_0206EE94             @ 02067168 491f00eb
    cmp      r5, r0                   @ 0206716C 000055e1
    blt      sub_02067080             @ 02067170 c2ffffba

@ ======================================================================
@ sub_02067174  [arm]  addr=0x02067174 size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, timer_02031178, sub_02030F30, sub_020311C4, timer_02006A3C, sub_02067228, sub_020679FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067174:
    .arm
    bl       thunk_0206ED94           @ 02067174 061f00eb
    ldr      r0, [r0, #0x5e0]         @ 02067178 e00590e5
    cmp      r0, #0                   @ 0206717C 000050e3
    beq      sub_02067228             @ 02067180 2800000a
    ldr      r5, [pc, #0x1c0]         @ 02067184 c0519fe5
    str      r7, [r5, #0x14]          @ 02067188 147085e5
    str      r7, [r5, #0x10]          @ 0206718C 107085e5
    bl       thunk_0206ED94           @ 02067190 ff1e00eb
    ldr      r0, [r0, #0x5e0]         @ 02067194 e00590e5
    bl       timer_02031178           @ 02067198 f627ffeb
    ldr      r0, [r5, #0x10]          @ 0206719C 100095e5
    cmp      r0, #0                   @ 020671A0 000050e3
    beq      loc_020671BC             @ 020671A4 0400000a
    bl       thunk_0206ED94           @ 020671A8 f91e00eb
    ldr      r0, [r0, #0x5e0]         @ 020671AC e00590e5
    bl       sub_02030F30             @ 020671B0 5e27ffeb
    bl       thunk_0206ED94           @ 020671B4 f61e00eb
    str      r7, [r0, #0x5e0]         @ 020671B8 e07580e5
loc_020671BC:
    bl       thunk_0206ED94           @ 020671BC f41e00eb
    ldr      r0, [r0, #0x5e0]         @ 020671C0 e00590e5
    cmp      r0, #0                   @ 020671C4 000050e3
    beq      sub_02067228             @ 020671C8 1600000a
    bl       thunk_0206ED94           @ 020671CC f01e00eb
    ldr      r0, [r0, #0x5e0]         @ 020671D0 e00590e5
    bl       sub_020311C4             @ 020671D4 fa27ffeb
    cmp      r0, #0                   @ 020671D8 000050e3
    beq      sub_02067228             @ 020671DC 1100000a
    bl       thunk_0206ED94           @ 020671E0 eb1e00eb
    ldr      r3, [r0, #0x5f4]         @ 020671E4 f43590e5
    ldr      r2, [r0, #0x5f0]         @ 020671E8 f02590e5
    cmp      r3, r7                   @ 020671EC 070053e1
    cmpeq    r2, r7                   @ 020671F0 07005201
    beq      sub_02067228             @ 020671F4 0b00000a
    bl       timer_02006A3C           @ 020671F8 0f7efeeb
    mov      r5, r0                   @ 020671FC 0050a0e1
    mov      r6, r1                   @ 02067200 0160a0e1
    bl       thunk_0206ED94           @ 02067204 e21e00eb
    ldr      r1, [r0, #0x5f4]         @ 02067208 f41590e5
    ldr      r0, [r0, #0x5f0]         @ 0206720C f00590e5
    cmp      r6, r1                   @ 02067210 010056e1
    cmpeq    r5, r0                   @ 02067214 00005501
    bls      sub_02067228             @ 02067218 0200009a
    ldr      r1, [pc, #0x12c]         @ 0206721C 2c119fe5
    mov      r0, #6                   @ 02067220 0600a0e3
    bl       sub_020679FC             @ 02067224 f40100eb

@ ======================================================================
@ sub_02067228  [arm]  addr=0x02067228 size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, filesys_020663D8, format_0204B49C, sub_0204A5B0, timer_02046EA8, timer_02006A3C, thunk_02023F00, sub_020672E4 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067228:
    .arm
    bl       thunk_0206ED94           @ 02067228 d91e00eb
    ldr      r0, [r0, #0x10]          @ 0206722C 100090e5
    bl       filesys_020663D8         @ 02067230 68fcffeb
    ldr      r5, [pc, #0x110]         @ 02067234 10519fe5
    str      r7, [r5, #8]             @ 02067238 087085e5
    str      r4, [r5]                 @ 0206723C 004085e5
    bl       format_0204B49C          @ 02067240 9590ffeb
    str      r7, [r5]                 @ 02067244 007085e5
    ldr      r0, [r5, #8]             @ 02067248 080095e5
    cmp      r0, #1                   @ 0206724C 010050e3
    bne      loc_0206725C             @ 02067250 0100001a
    str      r7, [r5, #8]             @ 02067254 087085e5
    bl       sub_0204A5B0             @ 02067258 d48cffeb
loc_0206725C:
    bl       thunk_0206ED94           @ 0206725C cc1e00eb
    ldr      r0, [r0, #4]             @ 02067260 040090e5
    cmp      r0, #0                   @ 02067264 000050e3
    beq      loc_0206727C             @ 02067268 0300000a
    bl       thunk_0206ED94           @ 0206726C c81e00eb
    ldr      r0, [r0, #4]             @ 02067270 040090e5
    ldr      r0, [r0]                 @ 02067274 000090e5
    bl       timer_02046EA8           @ 02067278 0a7fffeb
loc_0206727C:
    bl       thunk_0206ED94           @ 0206727C c41e00eb
    ldr      r0, [r0, #0x61c]         @ 02067280 1c0690e5
    cmp      r0, #0x15                @ 02067284 150050e3
    bne      sub_020672E4             @ 02067288 1500001a
    bl       timer_02006A3C           @ 0206728C ea7dfeeb
    mov      r4, r0                   @ 02067290 0040a0e1
    mov      r5, r1                   @ 02067294 0150a0e1
    bl       thunk_0206ED94           @ 02067298 bd1e00eb
    ldr      r2, [r0, #0x668]         @ 0206729C 682690e5
    ldr      r3, [r0, #0x66c]         @ 020672A0 6c3690e5
    subs     r4, r4, r2               @ 020672A4 024054e0
    sbc      r0, r5, r3               @ 020672A8 0300c5e0
    lsl      r1, r0, #6               @ 020672AC 0013a0e1
    ldr      r2, [pc, #0x54]          @ 020672B0 54209fe5
    mov      r3, r7                   @ 020672B4 0730a0e1
    orr      r1, r1, r4, lsr #26      @ 020672B8 241d81e1
    lsl      r0, r4, #6               @ 020672BC 0403a0e1
    bl       thunk_02023F00           @ 020672C0 0ef3feeb
    ldr      r2, [pc, #0x4c]          @ 020672C4 4c209fe5
    cmp      r1, r7                   @ 020672C8 070051e1
    cmpeq    r0, r2                   @ 020672CC 02005001
    bls      sub_020672E4             @ 020672D0 0300009a
    bl       sub_0206BC54             @ 020672D4 5e1200eb
    cmp      r0, #0                   @ 020672D8 000050e3
    addne    sp, sp, #8               @ 020672DC 08d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020672E0 f883bd18

@ ======================================================================
@ sub_020672E4  [arm]  addr=0x020672E4 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206EABC, sub_0206E5C4, sub_0206C164, sub_0206C758
@   - Called from 1 known site(s)
@ ======================================================================
sub_020672E4:
    .arm
    bl       sub_0206EABC             @ 020672E4 f41d00eb
    mov      r0, #0                   @ 020672E8 0000a0e3
    bl       sub_0206E5C4             @ 020672EC b41c00eb
    bl       sub_0206C164             @ 020672F0 9b1300eb
    cmp      r0, #0                   @ 020672F4 000050e3
    addeq    sp, sp, #8               @ 020672F8 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020672FC f883bd08
    bl       sub_0206C758             @ 02067300 141500eb
    add      sp, sp, #8               @ 02067304 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02067308 f883bde8
    .word    0x000082EA          @ 0206730C
    .word    0xFFFEC5D0          @ 02067310
    .word    0xFFFEC5D2          @ 02067314
    .word    0x00000BB8          @ 02067318
    .word    0x00002EE0          @ 0206731C
    .word    0x000061A8          @ 02067320
    .word    0x00001770          @ 02067324
    .word    0x00004A38          @ 02067328
    .word    0x00007530          @ 0206732C
    .word    0xFF403B3A          @ 02067330
    .word    0xFFFEC5D1          @ 02067334
    .word    0x00001388          @ 02067338
    .word    0x0000EA60          @ 0206733C
    .word    0x00004E20          @ 02067340
    .word    0x00002710          @ 02067344
    .word    0x02151460          @ 02067348
    .word    0x02169110          @ 0206734C
    .word    0xFFFEB3EE          @ 02067350

@ ======================================================================
@ sub_02067354  [arm]  addr=0x02067354 size=0xF0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EC4, thunk_0206ED94, sub_0204D3A8, strlen_0201C66C, format_0204B9F4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02067354:
    .arm
    push     {r4, r5, r6, lr}         @ 02067354 70402de9
    sub      sp, sp, #8               @ 02067358 08d04de2
    ldr      r0, [sp, #0x18]          @ 0206735C 18009de5
    mov      r4, r3                   @ 02067360 0340a0e1
    cmp      r0, #0                   @ 02067364 000050e3
    cmpne    r4, #0                   @ 02067368 00005413
    mov      r5, r1                   @ 0206736C 0150a0e1
    mov      r6, r2                   @ 02067370 0260a0e1
    addeq    sp, sp, #8               @ 02067374 08d08d02
    moveq    r0, #0                   @ 02067378 0000a003
    popeq    {r4, r5, r6, pc}         @ 0206737C 7080bd08
    add      r1, sp, #0               @ 02067380 00108de2
    mov      r0, #0                   @ 02067384 0000a0e3
    mov      r2, #8                   @ 02067388 0820a0e3
    bl       sub_02007EC4             @ 0206738C cc82feeb
    asr      r1, r6, #8               @ 02067390 4614a0e1
    lsl      r0, r6, #8               @ 02067394 0604a0e1
    mov      r2, #2                   @ 02067398 0220a0e3
    and      r1, r1, #0xff            @ 0206739C ff1001e2
    and      r0, r0, #0xff00          @ 020673A0 ff0c00e2
    orr      r0, r1, r0               @ 020673A4 000081e1
    strb     r2, [sp, #1]             @ 020673A8 0120cde5
    strh     r0, [sp, #2]             @ 020673AC b200cde1
    str      r5, [sp, #4]             @ 020673B0 04508de5
    ldrb     r5, [r4]                 @ 020673B4 0050d4e5
    cmp      r5, #0xfe                @ 020673B8 fe0055e3
    ldrbeq   r0, [r4, #1]             @ 020673BC 0100d405
    cmpeq    r0, #0xfd                @ 020673C0 fd005003
    beq      loc_020673D0             @ 020673C4 0100000a
    cmp      r5, #0x5c                @ 020673C8 5c0055e3
    bne      loc_020673FC             @ 020673CC 0a00001a
loc_020673D0:
    bl       thunk_0206ED94           @ 020673D0 6f1e00eb
    ldr      r0, [r0, #0x10]          @ 020673D4 100090e5
    cmp      r0, #0                   @ 020673D8 000050e3
    beq      loc_02067434             @ 020673DC 1400000a
    bl       thunk_0206ED94           @ 020673E0 6b1e00eb
    ldr      r0, [r0, #0x10]          @ 020673E4 100090e5
    ldr      r2, [sp, #0x18]          @ 020673E8 18209de5
    add      r3, sp, #0               @ 020673EC 00308de2
    mov      r1, r4                   @ 020673F0 0410a0e1
    bl       sub_0204D3A8             @ 020673F4 eb97ffeb
    b        loc_02067434             @ 020673F8 0d0000ea
loc_020673FC:
    ldr      r1, [pc, #0x3c]          @ 020673FC 3c109fe5 | ptr 0x0214E324
    mov      r0, r4                   @ 02067400 0400a0e1
    mov      r2, #6                   @ 02067404 0620a0e3
    bl       strlen_0201C66C          @ 02067408 97d4feeb
    cmp      r0, #0                   @ 0206740C 000050e3
    bne      loc_02067428             @ 02067410 0400001a
    ldr      r1, [sp, #0x18]          @ 02067414 18109de5
    add      r2, sp, #0               @ 02067418 00208de2
    mov      r0, r4                   @ 0206741C 0400a0e1
    bl       format_0204B9F4          @ 02067420 7391ffeb
    b        loc_02067434             @ 02067424 020000ea
loc_02067428:
    add      sp, sp, #8               @ 02067428 08d08de2
    mov      r0, #0                   @ 0206742C 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02067430 7080bde8
loc_02067434:
    mov      r0, #1                   @ 02067434 0100a0e3
    add      sp, sp, #8               @ 02067438 08d08de2
    pop      {r4, r5, r6, pc}         @ 0206743C 7080bde8
    .word    0x0214E324          @ 02067440

@ ======================================================================
@ sub_02067444  [arm]  addr=0x02067444 size=0x258  category=unknown
@   - References strings: "Init state" | "Server full" | "Unknown connect attempt"
@   - Calls: thunk_0206ED94, thunk_02046EF0, sub_02020068, sub_0206496C, sub_0206F4CC, sub_020679DC, timer_0206EDA4, sub_020679FC ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_02067444:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02067444 f0412de9
    mov      r8, r1                   @ 02067448 0180a0e1
    mov      r7, r2                   @ 0206744C 0270a0e1
    mov      r6, r3                   @ 02067450 0360a0e1
    mov      r5, #0                   @ 02067454 0050a0e3
    bl       thunk_0206ED94           @ 02067458 4d1e00eb
    cmp      r0, #0                   @ 0206745C 000050e3
    beq      loc_02067474             @ 02067460 0300000a
    bl       thunk_0206ED94           @ 02067464 4a1e00eb
    ldr      r0, [r0, #0x61c]         @ 02067468 1c0690e5
    cmp      r0, #5                   @ 0206746C 050050e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 02067470 f081bd08
loc_02067474:
    bl       thunk_0206ED94           @ 02067474 461e00eb
    cmp      r0, #0                   @ 02067478 000050e3
    beq      loc_020674A0             @ 0206747C 0700000a
    bl       thunk_0206ED94           @ 02067480 431e00eb
    ldr      r0, [r0, #0x61c]         @ 02067484 1c0690e5
    cmp      r0, #6                   @ 02067488 060050e3
    bne      loc_020674A0             @ 0206748C 0300001a
    bl       thunk_0206ED94           @ 02067490 3f1e00eb
    ldrb     r0, [r0, #0x62a]         @ 02067494 2a06d0e5
    cmp      r0, #0                   @ 02067498 000050e3
    beq      loc_020674B4             @ 0206749C 0400000a
loc_020674A0:
    ldr      r1, [pc, #0x1dc]         @ 020674A0 dc119fe5 | string "Init state"
    mov      r0, r8                   @ 020674A4 0800a0e1
    mvn      r2, #0                   @ 020674A8 0020e0e3
    bl       thunk_02046EF0           @ 020674AC 8f7effeb
    pop      {r4, r5, r6, r7, r8, pc} @ 020674B0 f081bde8
loc_020674B4:
    ldr      r0, [sp, #0x1c]          @ 020674B4 1c009de5
    cmp      r0, #0                   @ 020674B8 000050e3
    ldrne    r1, [sp, #0x20]          @ 020674BC 20109d15
    cmpne    r1, #0                   @ 020674C0 00005113
    beq      loc_020674D8             @ 020674C4 0300000a
    mov      r1, #0                   @ 020674C8 0010a0e3
    mov      r2, #0xa                 @ 020674CC 0a20a0e3
    bl       sub_02020068             @ 020674D0 e4e2feeb
    mov      r5, r0                   @ 020674D4 0050a0e1
loc_020674D8:
    bl       sub_0206496C             @ 020674D8 23f5ffeb
    mov      r4, r0                   @ 020674DC 0040a0e1
    mvn      r2, #0                   @ 020674E0 0020e0e3
    cmp      r4, r2                   @ 020674E4 020054e1
    bne      loc_02067524             @ 020674E8 0d00001a
    ldr      r1, [pc, #0x194]         @ 020674EC 94119fe5 | string "Server full"
    mov      r0, r8                   @ 020674F0 0800a0e1
    bl       thunk_02046EF0           @ 020674F4 7d7effeb
    bl       sub_0206F4CC             @ 020674F8 f31f00eb
    cmp      r0, #1                   @ 020674FC 010050e3
    bne      loc_02067514             @ 02067500 0300001a
    bl       sub_020679DC             @ 02067504 340100eb
    mov      r0, #1                   @ 02067508 0100a0e3
    bl       timer_0206EDA4           @ 0206750C 241e00eb
    pop      {r4, r5, r6, r7, r8, pc} @ 02067510 f081bde8
loc_02067514:
    ldr      r1, [pc, #0x170]         @ 02067514 70119fe5
    mov      r0, #6                   @ 02067518 0600a0e3
    bl       sub_020679FC             @ 0206751C 360100eb
    pop      {r4, r5, r6, r7, r8, pc} @ 02067520 f081bde8
loc_02067524:
    bl       thunk_0206ED94           @ 02067524 1a1e00eb
    ldr      r0, [r0, #0x564]         @ 02067528 640590e5
    cmp      r7, r0                   @ 0206752C 000057e1
    bne      loc_02067564             @ 02067530 0b00001a
    bl       thunk_0206ED94           @ 02067534 161e00eb
    asr      r3, r6, #8               @ 02067538 4634a0e1
    lsl      r2, r6, #8               @ 0206753C 0624a0e1
    add      r1, r0, #0x500           @ 02067540 051c80e2
    and      r3, r3, #0xff            @ 02067544 ff3003e2
    and      r0, r2, #0xff00          @ 02067548 ff0c02e2
    orr      r0, r3, r0               @ 0206754C 000083e1
    lsl      r0, r0, #0x10            @ 02067550 0008a0e1
    ldrh     r1, [r1, #0x68]          @ 02067554 b816d1e1
    lsr      r0, r0, #0x10            @ 02067558 2008a0e1
    cmp      r0, r1                   @ 0206755C 010050e1
    beq      loc_020675B4             @ 02067560 1300000a
loc_02067564:
    bl       thunk_0206ED94           @ 02067564 0a1e00eb
    ldr      r0, [r0, #0x554]         @ 02067568 540590e5
    cmp      r5, r0                   @ 0206756C 000055e1
    bne      loc_020675A0             @ 02067570 0a00001a
    bl       thunk_0206ED94           @ 02067574 061e00eb
    str      r7, [r0, #0x564]         @ 02067578 647580e5
    bl       thunk_0206ED94           @ 0206757C 041e00eb
    asr      r2, r6, #8               @ 02067580 4624a0e1
    lsl      r1, r6, #8               @ 02067584 0614a0e1
    and      r2, r2, #0xff            @ 02067588 ff2002e2
    and      r1, r1, #0xff00          @ 0206758C ff1c01e2
    orr      r1, r2, r1               @ 02067590 011082e1
    add      r0, r0, #0x500           @ 02067594 050c80e2
    strh     r1, [r0, #0x68]          @ 02067598 b816c0e1
    b        loc_020675B4             @ 0206759C 040000ea
loc_020675A0:
    ldr      r1, [pc, #0xe8]          @ 020675A0 e8109fe5 | string "Unknown connect attempt"
    mov      r0, r8                   @ 020675A4 0800a0e1
    mvn      r2, #0                   @ 020675A8 0020e0e3
    bl       thunk_02046EF0           @ 020675AC 4f7effeb
    pop      {r4, r5, r6, r7, r8, pc} @ 020675B0 f081bde8
loc_020675B4:
    bl       thunk_0206ED94           @ 020675B4 f61d00eb
    mov      r2, #0                   @ 020675B8 0020a0e3
    str      r2, [r0, #0x608]         @ 020675BC 082680e5
    str      r2, [r0, #0x60c]         @ 020675C0 0c2680e5
    bl       thunk_0206ED94           @ 020675C4 f21d00eb
    ldr      r1, [r0, #8]             @ 020675C8 081090e5
    mov      r0, r8                   @ 020675CC 0800a0e1
    bl       thunk_02046EE4           @ 020675D0 437effeb
    cmp      r0, #0                   @ 020675D4 000050e3
    bne      loc_020675EC             @ 020675D8 0300001a
    ldr      r1, [pc, #0xb0]          @ 020675DC b0109fe5
    mov      r0, #6                   @ 020675E0 0600a0e3
    bl       sub_020679FC             @ 020675E4 040100eb
    pop      {r4, r5, r6, r7, r8, pc} @ 020675E8 f081bde8
loc_020675EC:
    bl       sub_020679DC             @ 020675EC fa0000eb
    bl       thunk_0206ED94           @ 020675F0 e71d00eb
    ldr      r0, [r0, #0x5a4]         @ 020675F4 a40590e5
    cmp      r0, #0                   @ 020675F8 000050e3
    bne      loc_0206762C             @ 020675FC 0a00001a
    bl       sub_0206EE94             @ 02067600 231e00eb
    cmp      r0, #1                   @ 02067604 010050e3
    bne      loc_0206762C             @ 02067608 0700001a
    ldr      r1, [sp, #0x18]          @ 0206760C 18109de5
    ldr      r0, [pc, #0x80]          @ 02067610 80009fe5
    asr      r5, r1, #1               @ 02067614 c150a0e1
    cmp      r0, r1, asr #1           @ 02067618 c10050e1
    movle    r5, r0                   @ 0206761C 0050a0d1
    bl       thunk_0206ED94           @ 02067620 db1d00eb
    add      r0, r0, #0x600           @ 02067624 060c80e2
    strh     r5, [r0, #0x30]          @ 02067628 b053c0e1
loc_0206762C:
    mov      r0, r4                   @ 0206762C 0400a0e1
    bl       thunk_020649CC           @ 02067630 e5f4ffeb
    mov      r6, r0                   @ 02067634 0060a0e1
    mov      r0, r4                   @ 02067638 0400a0e1
    bl       thunk_02064A2C           @ 0206763C faf4ffeb
    mov      r5, r0                   @ 02067640 0050a0e1
    str      r8, [r6]                 @ 02067644 008086e5
    strb     r4, [r5]                 @ 02067648 0040c5e5
    bl       thunk_0206ED94           @ 0206764C d01d00eb
    ldrb     r0, [r0, #0x56a]         @ 02067650 6a05d0e5
    strb     r0, [r5, #1]             @ 02067654 0100c5e5
    bl       thunk_0206ED94           @ 02067658 cd1d00eb
    ldr      r0, [r0, #0x554]         @ 0206765C 540590e5
    str      r0, [r5, #4]             @ 02067660 040085e5
    ldrb     r0, [r5, #1]             @ 02067664 0100d5e5
    bl       timer_020703E4           @ 02067668 5d2300eb
    mov      r0, r8                   @ 0206766C 0800a0e1
    mov      r1, r5                   @ 02067670 0510a0e1
    bl       thunk_0204724C           @ 02067674 f47effeb
    mov      r0, #2                   @ 02067678 0200a0e3
    bl       sub_0206B0BC             @ 0206767C 8e0e00eb
    pop      {r4, r5, r6, r7, r8, pc} @ 02067680 f081bde8
    .word    0x02151470          @ 02067684 | ptr to string "Init state"
    .word    0x0215147C          @ 02067688 | ptr to string "Server full"
    .word    0xFFFEABC4          @ 0206768C
    .word    0x02151488          @ 02067690 | ptr to string "Unknown connect attempt"
    .word    0xFFFEC5E6          @ 02067694
    .word    0x0000FFFF          @ 02067698

@ ======================================================================
@ sub_0206769C  [arm]  addr=0x0206769C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_02004F8C
@   - Called from 2 known site(s)
@ ======================================================================
sub_0206769C:
    .arm
    push     {r3, r4, r5, lr}         @ 0206769C 38402de9
    mov      r5, r0                   @ 020676A0 0050a0e1
    mov      r4, r1                   @ 020676A4 0140a0e1
    bl       thunk_0206ED94           @ 020676A8 b91d00eb
    ldr      r3, [r0, #0x678]         @ 020676AC 783690e5
    ldr      r2, [pc, #0xc]           @ 020676B0 0c209fe5 | ptr 0x021514A0
    mov      r0, r5                   @ 020676B4 0500a0e1
    mov      r1, r4                   @ 020676B8 0410a0e1
    bl       sub_02004F8C             @ 020676BC 3276feeb
    pop      {r3, r4, r5, pc}         @ 020676C0 3880bde8
    .word    0x021514A0          @ 020676C4

@ ======================================================================
@ sub_020676C8  [arm]  addr=0x020676C8 size=0xE4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206F4CC, timer_0206EDA4, sub_0206F6C8, sub_020677AC, sub_0206AF40
@   - Called from 0 known site(s)
@ ======================================================================
sub_020676C8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020676C8 f8402de9
    sub      sp, sp, #0x28            @ 020676CC 28d04de2
    mov      r5, r0                   @ 020676D0 0050a0e1
    mov      r4, r1                   @ 020676D4 0140a0e1
    bl       thunk_0206ED94           @ 020676D8 ad1d00eb
    cmp      r0, #0                   @ 020676DC 000050e3
    beq      loc_02067704             @ 020676E0 0700000a
    bl       thunk_0206ED94           @ 020676E4 aa1d00eb
    ldr      r0, [r0, #0x61c]         @ 020676E8 1c0690e5
    cmp      r0, #6                   @ 020676EC 060050e3
    beq      loc_02067718             @ 020676F0 0800000a
    bl       thunk_0206ED94           @ 020676F4 a61d00eb
    ldr      r0, [r0, #0x61c]         @ 020676F8 1c0690e5
    cmp      r0, #0xf                 @ 020676FC 0f0050e3
    beq      loc_02067718             @ 02067700 0400000a
loc_02067704:
    bl       thunk_0206ED94           @ 02067704 a21d00eb
    ldr      r0, [r0, #0x5a8]         @ 02067708 a80590e5
    cmp      r0, #0xf                 @ 0206770C 0f0050e3
    addne    sp, sp, #0x28            @ 02067710 28d08d12
    popne    {r3, r4, r5, r6, r7, pc} @ 02067714 f880bd18
loc_02067718:
    cmp      r4, #0                   @ 02067718 000054e3
    beq      loc_02067870             @ 0206771C 5300000a
    bl       sub_0206F4CC             @ 02067720 691f00eb
    cmp      r0, #1                   @ 02067724 010050e3
    bne      loc_0206773C             @ 02067728 0300001a
    mov      r0, #1                   @ 0206772C 0100a0e3
    bl       timer_0206EDA4           @ 02067730 9b1d00eb
    add      sp, sp, #0x28            @ 02067734 28d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02067738 f880bde8
loc_0206773C:
    bl       thunk_0206ED94           @ 0206773C 941d00eb
    ldr      r0, [r0, #0x5a8]         @ 02067740 a80590e5
    cmp      r0, #0xf                 @ 02067744 0f0050e3
    bne      loc_02067758             @ 02067748 0200001a
    bl       sub_0206F6C8             @ 0206774C dd1f00eb
    add      sp, sp, #0x28            @ 02067750 28d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02067754 f880bde8
loc_02067758:
    cmp      r4, #5                   @ 02067758 050054e3
    addeq    sp, sp, #0x28            @ 0206775C 28d08d02
    popeq    {r3, r4, r5, r6, r7, pc} @ 02067760 f880bd08
    cmp      r4, #6                   @ 02067764 060054e3
    bne      loc_0206785C             @ 02067768 3b00001a
    bl       thunk_0206ED94           @ 0206776C 881d00eb
    ldrb     r1, [r0, #0xc]           @ 02067770 0c10d0e5
    add      r1, r1, #1               @ 02067774 011081e2
    strb     r1, [r0, #0xc]           @ 02067778 0c10c0e5
    bl       thunk_0206ED94           @ 0206777C 841d00eb
    ldrb     r0, [r0, #0xc]           @ 02067780 0c00d0e5
    cmp      r0, #5                   @ 02067784 050050e3
    bls      sub_020677AC             @ 02067788 0700009a
    bl       thunk_0206ED94           @ 0206778C 801d00eb
    mov      r1, #0                   @ 02067790 0010a0e3
    strb     r1, [r0, #0xc]           @ 02067794 0c10c0e5
    bl       thunk_0206ED94           @ 02067798 7d1d00eb
    ldr      r0, [r0, #0x554]         @ 0206779C 540590e5
    bl       sub_0206AF40             @ 020677A0 e60d00eb
    add      sp, sp, #0x28            @ 020677A4 28d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020677A8 f880bde8

@ ======================================================================
@ sub_020677AC  [arm]  addr=0x020677AC size=0x1A0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206769C, thunk_0206ED94, format_02049A20, sub_02046EFC, sub_0206CE20, sub_0206AF40, sub_0206496C, sub_020679FC ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020677AC:
    .arm
    add      r7, sp, #0x10            @ 020677AC 10708de2
    mov      r1, #0x18                @ 020677B0 1810a0e3
    mov      r0, r7                   @ 020677B4 0700a0e1
    bl       sub_0206769C             @ 020677B8 b7ffffeb
    bl       thunk_0206ED94           @ 020677BC 741d00eb
    mov      r4, r0                   @ 020677C0 0040a0e1
    bl       thunk_0206ED94           @ 020677C4 721d00eb
    mov      r5, r0                   @ 020677C8 0050a0e1
    bl       thunk_0206ED94           @ 020677CC 701d00eb
    mov      r1, r0                   @ 020677D0 0010a0e1
    add      r1, r1, #0x500           @ 020677D4 051c81e2
    mov      r6, #0                   @ 020677D8 0060a0e3
    ldrh     r1, [r1, #0x68]          @ 020677DC b816d1e1
    ldr      r0, [r5, #0x564]         @ 020677E0 640595e5
    mov      r2, r6                   @ 020677E4 0620a0e1
    bl       format_02049A20          @ 020677E8 8c88ffeb
    mov      r5, r0                   @ 020677EC 0050a0e1
    bl       thunk_0206ED94           @ 020677F0 671d00eb
    mov      r2, r5                   @ 020677F4 0520a0e1
    sub      r1, r6, #1               @ 020677F8 011046e2
    str      r1, [sp]                 @ 020677FC 00108de5
    ldr      r5, [pc, #0x13c]         @ 02067800 3c519fe5
    mov      r3, r7                   @ 02067804 0730a0e1
    str      r5, [sp, #4]             @ 02067808 04508de5
    ldr      r0, [r0, #8]             @ 0206780C 080090e5
    mov      r1, r6                   @ 02067810 0610a0e1
    str      r0, [sp, #8]             @ 02067814 08008de5
    str      r6, [sp, #0xc]           @ 02067818 0c608de5
    ldr      r0, [r4, #4]             @ 0206781C 040094e5
    ldr      r0, [r0]                 @ 02067820 000090e5
    bl       sub_02046EFC             @ 02067824 b47dffeb
    cmp      r0, #1                   @ 02067828 010050e3
    bne      loc_0206783C             @ 0206782C 0200001a
    bl       sub_0206CE20             @ 02067830 7a1500eb
    add      sp, sp, #0x28            @ 02067834 28d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02067838 f880bde8
loc_0206783C:
    cmp      r0, #0                   @ 0206783C 000050e3
    addeq    sp, sp, #0x28            @ 02067840 28d08d02
    popeq    {r3, r4, r5, r6, r7, pc} @ 02067844 f880bd08
    bl       thunk_0206ED94           @ 02067848 511d00eb
    ldr      r0, [r0, #0x554]         @ 0206784C 540590e5
    bl       sub_0206AF40             @ 02067850 ba0d00eb
    add      sp, sp, #0x28            @ 02067854 28d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02067858 f880bde8
loc_0206785C:
    bl       thunk_0206ED94           @ 0206785C 4c1d00eb
    ldr      r0, [r0, #0x554]         @ 02067860 540590e5
    bl       sub_0206AF40             @ 02067864 b50d00eb
    add      sp, sp, #0x28            @ 02067868 28d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0206786C f880bde8
loc_02067870:
    bl       sub_0206496C             @ 02067870 3df4ffeb
    mov      r7, r0                   @ 02067874 0070a0e1
    cmn      r7, #1                   @ 02067878 010077e3
    bne      loc_02067894             @ 0206787C 0400001a
    ldr      r1, [pc, #0xc0]          @ 02067880 c0109fe5
    mov      r0, #6                   @ 02067884 0600a0e3
    bl       sub_020679FC             @ 02067888 5b0000eb
    add      sp, sp, #0x28            @ 0206788C 28d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02067890 f880bde8
loc_02067894:
    bl       thunk_020649CC           @ 02067894 4cf4ffeb
    mov      r6, r0                   @ 02067898 0060a0e1
    mov      r0, r7                   @ 0206789C 0700a0e1
    bl       thunk_02064A2C           @ 020678A0 61f4ffeb
    mov      r4, r0                   @ 020678A4 0040a0e1
    str      r5, [r6]                 @ 020678A8 005086e5
    strb     r7, [r4]                 @ 020678AC 0070c4e5
    bl       thunk_0206ED94           @ 020678B0 371d00eb
    ldr      r0, [r0, #0x5a8]         @ 020678B4 a80590e5
    cmp      r0, #0xf                 @ 020678B8 0f0050e3
    beq      loc_020678D8             @ 020678BC 0500000a
    bl       thunk_0206ED94           @ 020678C0 331d00eb
    ldrb     r0, [r0, #0x56a]         @ 020678C4 6a05d0e5
    strb     r0, [r4, #1]             @ 020678C8 0100c4e5
    bl       thunk_0206ED94           @ 020678CC 301d00eb
    ldr      r0, [r0, #0x554]         @ 020678D0 540590e5
    b        loc_020678EC             @ 020678D4 040000ea
loc_020678D8:
    bl       thunk_0206ED94           @ 020678D8 2d1d00eb
    ldrb     r0, [r0, #0x5c2]         @ 020678DC c205d0e5
    strb     r0, [r4, #1]             @ 020678E0 0100c4e5
    bl       thunk_0206ED94           @ 020678E4 2a1d00eb
    ldr      r0, [r0, #0x5ac]         @ 020678E8 ac0590e5
loc_020678EC:
    str      r0, [r4, #4]             @ 020678EC 040084e5
    ldrb     r0, [r4, #1]             @ 020678F0 0100d4e5
    bl       timer_020703E4           @ 020678F4 ba2200eb
    mov      r0, r5                   @ 020678F8 0500a0e1
    mov      r1, r4                   @ 020678FC 0410a0e1
    bl       thunk_0204724C           @ 02067900 517effeb
    bl       thunk_0206ED94           @ 02067904 221d00eb
    ldr      r0, [r0, #0x61c]         @ 02067908 1c0690e5
    cmp      r0, #0xf                 @ 0206790C 0f0050e3
    beq      loc_02067924             @ 02067910 0300000a
    bl       thunk_0206ED94           @ 02067914 1e1d00eb
    ldr      r0, [r0, #0x5a8]         @ 02067918 a80590e5
    cmp      r0, #0xf                 @ 0206791C 0f0050e3
    bne      loc_02067934             @ 02067920 0300001a
loc_02067924:
    mov      r0, #0                   @ 02067924 0000a0e3
    bl       sub_0206B0BC             @ 02067928 e30d00eb
    add      sp, sp, #0x28            @ 0206792C 28d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02067930 f880bde8
loc_02067934:
    mov      r0, #1                   @ 02067934 0100a0e3
    bl       sub_0206B0BC             @ 02067938 df0d00eb
    add      sp, sp, #0x28            @ 0206793C 28d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02067940 f880bde8
    .word    0x00001388          @ 02067944
    .word    0xFFFEABC4          @ 02067948

@ ======================================================================
@ sub_0206794C  [arm]  addr=0x0206794C size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: strlen_0201E9F8, sub_02060E48, sub_02069108
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206794C:
    .arm
    push     {r3, r4, r5, lr}         @ 0206794C 38402de9
    sub      sp, sp, #0x208           @ 02067950 82df4de2
    mov      r4, r2                   @ 02067954 0240a0e1
    mov      r0, r4                   @ 02067958 0400a0e1
    mov      r5, r1                   @ 0206795C 0150a0e1
    bl       strlen_0201E9F8          @ 02067960 24dcfeeb
    subs     r1, r0, #1               @ 02067964 011050e2
    moveq    r1, #0                   @ 02067968 0010a003
    beq      loc_020679B8             @ 0206796C 1100000a
    add      r2, sp, #8               @ 02067970 08208de2
    add      r0, r4, #1               @ 02067974 010084e2
    mov      r3, #0x200               @ 02067978 023ca0e3
    bl       sub_02060E48             @ 0206797C 31e5ffeb
    cmn      r0, #1                   @ 02067980 010070e3
    addeq    sp, sp, #0x208           @ 02067984 82df8d02
    popeq    {r3, r4, r5, pc}         @ 02067988 3880bd08
    lsr      r2, r0, #0x1f            @ 0206798C a02fa0e1
    rsb      r1, r2, r0, lsl #30      @ 02067990 001f62e0
    adds     r1, r2, r1, ror #30      @ 02067994 611f92e0
    addne    sp, sp, #0x208           @ 02067998 82df8d12
    popne    {r3, r4, r5, pc}         @ 0206799C 3880bd18
    cmp      r0, #0x200               @ 020679A0 020c50e3
    addgt    sp, sp, #0x208           @ 020679A4 82df8dc2
    popgt    {r3, r4, r5, pc}         @ 020679A8 3880bdc8
    asr      r1, r0, #1               @ 020679AC c010a0e1
    add      r0, r0, r1, lsr #30      @ 020679B0 210f80e0
    asr      r1, r0, #2               @ 020679B4 4011a0e1
loc_020679B8:
    add      r0, sp, #8               @ 020679B8 08008de2
    stm      sp, {r0, r1}             @ 020679BC 03008de8
    mov      r2, #0                   @ 020679C0 0020a0e3
    ldrb     r0, [r4]                 @ 020679C4 0000d4e5
    mov      r1, r5                   @ 020679C8 0510a0e1
    mov      r3, r2                   @ 020679CC 0230a0e1
    bl       sub_02069108             @ 020679D0 cc0500eb
    add      sp, sp, #0x208           @ 020679D4 82df8de2
    pop      {r3, r4, r5, pc}         @ 020679D8 3880bde8

@ ======================================================================
@ sub_020679DC  [arm]  addr=0x020679DC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 1 known site(s)
@ ======================================================================
sub_020679DC:
    .arm
    push     {r3, lr}                 @ 020679DC 08402de9
    bl       thunk_0206ED94           @ 020679E0 eb1c00eb
    mov      r1, #0xff                @ 020679E4 ff10a0e3
    strb     r1, [r0, #0x6d8]         @ 020679E8 d816c0e5
    bl       thunk_0206ED94           @ 020679EC e81c00eb
    mov      r1, #0                   @ 020679F0 0010a0e3
    strb     r1, [r0, #0x6d9]         @ 020679F4 d916c0e5
    pop      {r3, pc}                 @ 020679F8 0880bde8

@ ======================================================================
@ sub_020679FC  [arm]  addr=0x020679FC size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206BCE8, sub_020610DC, sub_020680A0, sub_02061FE0, sub_02068554
@   - Called from 19 known site(s)
@ ======================================================================
sub_020679FC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020679FC f0412de9
    sub      sp, sp, #8               @ 02067A00 08d04de2
    mov      r4, r0                   @ 02067A04 0040a0e1
    mov      r5, r1                   @ 02067A08 0150a0e1
    bl       thunk_0206ED94           @ 02067A0C e01c00eb
    cmp      r0, #0                   @ 02067A10 000050e3
    cmpne    r4, #0                   @ 02067A14 00005413
    addeq    sp, sp, #8               @ 02067A18 08d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 02067A1C f081bd08
    bl       sub_0206BCE8             @ 02067A20 b01000eb
    mov      r0, r4                   @ 02067A24 0400a0e1
    mov      r1, r5                   @ 02067A28 0510a0e1
    bl       sub_020610DC             @ 02067A2C aae5ffeb
    mov      r6, #1                   @ 02067A30 0160a0e3
    mov      r0, r6                   @ 02067A34 0600a0e1
    bl       sub_020680A0             @ 02067A38 980100eb
    bl       thunk_0206ED94           @ 02067A3C d41c00eb
    ldr      r0, [r0, #0x680]         @ 02067A40 800690e5
    cmp      r0, #0                   @ 02067A44 000050e3
    movne    r6, #0                   @ 02067A48 0060a013
    bl       thunk_0206ED94           @ 02067A4C d01c00eb
    mov      r7, r0                   @ 02067A50 0070a0e1
    bl       thunk_0206ED94           @ 02067A54 ce1c00eb
    ldrb     r0, [r0, #0x14]          @ 02067A58 1400d0e5
    mov      r8, #1                   @ 02067A5C 0180a0e3
    cmp      r0, #2                   @ 02067A60 020050e3
    movne    r8, #0                   @ 02067A64 0080a013
    bl       thunk_0206ED94           @ 02067A68 c91c00eb
    ldr      r0, [r0, #0x680]         @ 02067A6C 800690e5
    bl       sub_02061FE0             @ 02067A70 5ae9ffeb
    mov      r5, r0                   @ 02067A74 0050a0e1
    bl       thunk_0206ED94           @ 02067A78 c51c00eb
    str      r5, [sp]                 @ 02067A7C 00508de5
    ldr      r1, [r0, #0x774]         @ 02067A80 741790e5
    mov      r0, r4                   @ 02067A84 0400a0e1
    str      r1, [sp, #4]             @ 02067A88 04108de5
    ldr      r4, [r7, #0x770]         @ 02067A8C 704797e5
    mov      r2, r6                   @ 02067A90 0620a0e1
    mov      r3, r8                   @ 02067A94 0830a0e1
    mov      r1, #0                   @ 02067A98 0010a0e3
    blx      r4                       @ 02067A9C 34ff2fe1
    bl       sub_02068554             @ 02067AA0 ab0200eb
    add      sp, sp, #8               @ 02067AA4 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02067AA8 f081bde8

@ ======================================================================
@ sub_02067AAC  [arm]  addr=0x02067AAC size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064794, thunk_0206ED94, sub_0204C144
@   - Called from 4 known site(s)
@ ======================================================================
sub_02067AAC:
    .arm
    push     {r4, lr}                 @ 02067AAC 10402de9
    bl       sub_02064794             @ 02067AB0 37f3ffeb
    cmp      r0, #3                   @ 02067AB4 030050e3
    popne    {r4, pc}                 @ 02067AB8 1080bd18
    bl       thunk_0206ED94           @ 02067ABC b41c00eb
    mov      r4, #0                   @ 02067AC0 0040a0e3
    strb     r4, [r0, #0x17]          @ 02067AC4 1740c0e5
    bl       thunk_0206ED94           @ 02067AC8 b11c00eb
    str      r4, [r0, #0x790]         @ 02067ACC 904780e5
    bl       thunk_0206ED94           @ 02067AD0 af1c00eb
    ldr      r0, [r0, #0x10]          @ 02067AD4 100090e5
    bl       sub_0204C144             @ 02067AD8 9991ffeb
    pop      {r4, pc}                 @ 02067ADC 1080bde8

@ ======================================================================
@ sub_02067AE0  [arm]  addr=0x02067AE0 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206F7B4, thunk_02067E9C, sub_02067B18
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067AE0:
    .arm
    push     {r4, r5, r6, lr}         @ 02067AE0 70402de9
    mov      r6, r0                   @ 02067AE4 0060a0e1
    mov      r5, r1                   @ 02067AE8 0150a0e1
    mov      r4, r2                   @ 02067AEC 0240a0e1
    bl       sub_0206F7B4             @ 02067AF0 2f1f00eb
    cmp      r0, #0                   @ 02067AF4 000050e3
    mov      r0, r6                   @ 02067AF8 0600a0e1
    mov      r1, r5                   @ 02067AFC 0510a0e1
    mov      r2, r4                   @ 02067B00 0420a0e1
    beq      loc_02067B10             @ 02067B04 0100000a
    bl       thunk_02067E9C           @ 02067B08 e30000eb
    pop      {r4, r5, r6, pc}         @ 02067B0C 7080bde8
loc_02067B10:
    bl       sub_02067B18             @ 02067B10 000000eb
    pop      {r4, r5, r6, pc}         @ 02067B14 7080bde8

@ ======================================================================
@ sub_02067B18  [arm]  addr=0x02067B18 size=0x2A4  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0206ED94, sub_0206F7B4, sub_0206EEA4, sub_02007F88, sub_0206EE94, timer_0206EDA4, sub_0206BED0, sub_0206CB08 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067B18:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02067B18 f84f2de9
    sub      sp, sp, #0x50            @ 02067B1C 50d04de2
    mov      r5, r0                   @ 02067B20 0050a0e1
    mov      sl, r2                   @ 02067B24 02a0a0e1
    cmp      r1, #2                   @ 02067B28 020051e3
    beq      loc_02067B48             @ 02067B2C 0500000a
    cmp      r1, #3                   @ 02067B30 030051e3
    beq      loc_02067CAC             @ 02067B34 5c00000a
    cmp      r1, #4                   @ 02067B38 040051e3
    beq      loc_02067D84             @ 02067B3C 9000000a
    add      sp, sp, #0x50            @ 02067B40 50d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02067B44 f88fbde8
loc_02067B48:
    bl       thunk_0206ED94           @ 02067B48 911c00eb
    ldr      r0, [r0, #0x61c]         @ 02067B4C 1c0690e5
    cmp      r0, #1                   @ 02067B50 010050e3
    addne    sp, sp, #0x50            @ 02067B54 50d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02067B58 f88fbd18
    ldr      r0, [sl]                 @ 02067B5C 00009ae5
    cmp      r0, #1                   @ 02067B60 010050e3
    bne      loc_02067BAC             @ 02067B64 1000001a
    bl       thunk_0206ED94           @ 02067B68 891c00eb
    mov      r1, #0                   @ 02067B6C 0010a0e3
    str      r1, [r0, #0x680]         @ 02067B70 801680e5
    bl       thunk_0206ED94           @ 02067B74 861c00eb
    mov      r1, #0                   @ 02067B78 0010a0e3
    str      r1, [r0, #0x57c]         @ 02067B7C 7c1580e5
    ldr      r4, [sl, #4]             @ 02067B80 04409ae5
    bl       thunk_0206ED94           @ 02067B84 821c00eb
    str      r4, [r0, #0x7c8]         @ 02067B88 c84780e5
    bl       sub_0206F7B4             @ 02067B8C 081f00eb
    cmp      r0, #0                   @ 02067B90 000050e3
    beq      loc_02067C58             @ 02067B94 2f00000a
    bl       thunk_0206ED94           @ 02067B98 7d1c00eb
    add      r0, r0, #0x154           @ 02067B9C 550f80e2
    add      r0, r0, #0x400           @ 02067BA0 010b80e2
    bl       sub_0206EEA4             @ 02067BA4 be1c00eb
    b        loc_02067C58             @ 02067BA8 2a0000ea
loc_02067BAC:
    add      r4, sp, #0x28            @ 02067BAC 28408de2
    mov      r1, #0                   @ 02067BB0 0010a0e3
    mov      r0, r4                   @ 02067BB4 0400a0e1
    mov      r2, #0x28                @ 02067BB8 2820a0e3
    bl       sub_02007F88             @ 02067BBC f180feeb
    ldr      r1, [sl, #4]             @ 02067BC0 04109ae5
    add      r2, sp, #0x4c            @ 02067BC4 4c208de2
    lsr      r0, r1, #0x10            @ 02067BC8 2108a0e1
    strb     r1, [sp, #0x3e]          @ 02067BCC 3e10cde5
    strb     r0, [sp, #0x3f]          @ 02067BD0 3f00cde5
    ldr      r0, [sl, #8]             @ 02067BD4 08009ae5
    str      r0, [sp, #0x28]          @ 02067BD8 28008de5
    ldr      r0, [sl, #0xc]           @ 02067BDC 0c009ae5
    str      r0, [sp, #0x2c]          @ 02067BE0 2c008de5
    ldr      r0, [sl, #0x10]          @ 02067BE4 10009ae5
    str      r0, [sp, #0x30]          @ 02067BE8 30008de5
    ldr      r0, [sl, #0x14]          @ 02067BEC 14009ae5
    lsr      r1, r0, #0x10            @ 02067BF0 2018a0e1
    strh     r1, [sp, #0x34]          @ 02067BF4 b413cde1
    strh     r0, [sp, #0x36]          @ 02067BF8 b603cde1
    ldrb     r1, [sl, #0x18]          @ 02067BFC 1810dae5
    ldrb     r0, [sl, #0x19]          @ 02067C00 1900dae5
    strb     r1, [r2]                 @ 02067C04 0010c2e5
    strb     r0, [r2, #1]             @ 02067C08 0100c2e5
    ldrb     r1, [sl, #0x1a]          @ 02067C0C 1a10dae5
    ldrb     r0, [sl, #0x1b]          @ 02067C10 1b00dae5
    strb     r1, [r2, #2]             @ 02067C14 0210c2e5
    strb     r0, [r2, #3]             @ 02067C18 0300c2e5
    bl       thunk_0206ED94           @ 02067C1C 5c1c00eb
    add      r0, r0, #0x17c           @ 02067C20 5f0f80e2
    add      r6, r0, #0x400           @ 02067C24 016b80e2
    ldm      r4!, {r0, r1, r2, r3}    @ 02067C28 0f00b4e8
    stm      r6!, {r0, r1, r2, r3}    @ 02067C2C 0f00a6e8
    ldm      r4!, {r0, r1, r2, r3}    @ 02067C30 0f00b4e8
    stm      r6!, {r0, r1, r2, r3}    @ 02067C34 0f00a6e8
    ldm      r4, {r0, r1}             @ 02067C38 030094e8
    stm      r6, {r0, r1}             @ 02067C3C 030086e8
    ldr      r4, [sl, #0x1c]          @ 02067C40 1c409ae5
    bl       thunk_0206ED94           @ 02067C44 521c00eb
    str      r4, [r0, #0x7c8]         @ 02067C48 c84780e5
    bl       thunk_0206ED94           @ 02067C4C 501c00eb
    ldr      r1, [sp, #0x28]          @ 02067C50 28109de5
    str      r1, [r0, #0x680]         @ 02067C54 801680e5
loc_02067C58:
    bl       sub_0206EE94             @ 02067C58 8d1c00eb
    cmp      r0, #1                   @ 02067C5C 010050e3
    ldreq    r4, [pc, #0x22c]         @ 02067C60 2c429f05
    beq      loc_02067C74             @ 02067C64 0200000a
    bl       sub_0206EE94             @ 02067C68 891c00eb
    ldr      r1, [pc, #0x224]         @ 02067C6C 24129fe5
    mul      r4, r0, r1               @ 02067C70 900104e0
loc_02067C74:
    bl       thunk_0206ED94           @ 02067C74 461c00eb
    str      r4, [r0, #0x670]         @ 02067C78 704680e5
    asr      r1, r4, #0x1f            @ 02067C7C c41fa0e1
    str      r1, [r0, #0x674]         @ 02067C80 741680e5
    bl       thunk_0206ED94           @ 02067C84 421c00eb
    mov      r1, #0                   @ 02067C88 0010a0e3
    strb     r1, [r0, #0x62e]         @ 02067C8C 2e16c0e5
    mov      r0, #8                   @ 02067C90 0800a0e3
    bl       timer_0206EDA4           @ 02067C94 421c00eb
    mov      r0, r5                   @ 02067C98 0500a0e1
    mov      r1, #3                   @ 02067C9C 0310a0e3
    bl       sub_0206BED0             @ 02067CA0 8a1000eb
    add      sp, sp, #0x50            @ 02067CA4 50d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02067CA8 f88fbde8
loc_02067CAC:
    bl       thunk_0206ED94           @ 02067CAC 381c00eb
    ldr      r0, [r0, #0x61c]         @ 02067CB0 1c0690e5
    cmp      r0, #0x13                @ 02067CB4 130050e3
    bne      loc_02067D70             @ 02067CB8 2c00001a
    ldrb     r1, [sl]                 @ 02067CBC 0010dae5
    ldrb     r0, [sl, #1]             @ 02067CC0 0100dae5
    orr      r0, r1, r0, lsl #8       @ 02067CC4 000481e1
    lsl      r6, r0, #0x10            @ 02067CC8 0068a0e1
    lsr      r4, r6, #0x10            @ 02067CCC 2648a0e1
    bl       thunk_0206ED94           @ 02067CD0 2f1c00eb
    ldr      r2, [r0, #0x650]         @ 02067CD4 502690e5
    mov      r1, #1                   @ 02067CD8 0110a0e3
    orr      r1, r2, r1, lsl r5       @ 02067CDC 111582e1
    str      r1, [r0, #0x650]         @ 02067CE0 501680e5
    bl       thunk_0206ED94           @ 02067CE4 2a1c00eb
    add      r0, r0, #0x600           @ 02067CE8 060c80e2
    ldrh     r0, [r0, #0x30]          @ 02067CEC b003d0e1
    cmp      r0, r6, lsr #16          @ 02067CF0 260850e1
    bhs      loc_02067D04             @ 02067CF4 0200002a
    bl       thunk_0206ED94           @ 02067CF8 251c00eb
    add      r0, r0, #0x600           @ 02067CFC 060c80e2
    strh     r4, [r0, #0x30]          @ 02067D00 b043c0e1
loc_02067D04:
    mov      r0, #0                   @ 02067D04 0000a0e3
    bl       sub_0206CB08             @ 02067D08 7e1300eb
    mov      r4, r0                   @ 02067D0C 0040a0e1
    bl       thunk_0206ED94           @ 02067D10 1f1c00eb
    ldr      r0, [r0, #0x650]         @ 02067D14 500690e5
    cmp      r4, r0                   @ 02067D18 000054e1
    addne    sp, sp, #0x50            @ 02067D1C 50d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02067D20 f88fbd18
    bl       thunk_0206ED94           @ 02067D24 1a1c00eb
    mov      r4, r0                   @ 02067D28 0040a0e1
    mov      r0, #0                   @ 02067D2C 0000a0e3
    sub      r0, r0, #2               @ 02067D30 020040e2
    bl       timer_020615C8           @ 02067D34 23e6ffeb
    add      r0, r0, #1               @ 02067D38 010080e2
    str      r0, [r4, #0x7c8]         @ 02067D3C c80784e5
    bl       sub_0206C410             @ 02067D40 b21100eb
    bl       thunk_0206ED94           @ 02067D44 121c00eb
    mov      r1, #0                   @ 02067D48 0010a0e3
    strb     r1, [r0, #0x62c]         @ 02067D4C 2c16c0e5
    bl       timer_02006A3C           @ 02067D50 397bfeeb
    mov      r4, r0                   @ 02067D54 0040a0e1
    mov      r5, r1                   @ 02067D58 0150a0e1
    bl       thunk_0206ED94           @ 02067D5C 0c1c00eb
    str      r4, [r0, #0x658]         @ 02067D60 584680e5
    add      sp, sp, #0x50            @ 02067D64 50d08de2
    str      r5, [r0, #0x65c]         @ 02067D68 5c5680e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02067D6C f88fbde8
loc_02067D70:
    mov      r0, r5                   @ 02067D70 0500a0e1
    mov      r1, #4                   @ 02067D74 0410a0e3
    bl       sub_0206BED0             @ 02067D78 541000eb
    add      sp, sp, #0x50            @ 02067D7C 50d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02067D80 f88fbde8
loc_02067D84:
    bl       thunk_0206ED94           @ 02067D84 021c00eb
    ldr      r0, [r0, #0x61c]         @ 02067D88 1c0690e5
    cmp      r0, #8                   @ 02067D8C 080050e3
    addne    sp, sp, #0x50            @ 02067D90 50d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02067D94 f88fbd18
    ldr      sb, [sl]                 @ 02067D98 00909ae5
    cmp      sb, #0                   @ 02067D9C 000059e3
    beq      loc_02067E78             @ 02067DA0 3400000a
    cmp      sb, #0                   @ 02067DA4 000059e3
    mov      r7, #0                   @ 02067DA8 0070a0e3
    ble      sub_02067E48             @ 02067DAC 250000da
    add      r6, sl, #4               @ 02067DB0 04608ae2
    sub      fp, sb, #1               @ 02067DB4 01b049e2
    add      r4, sp, #0x24            @ 02067DB8 24408de2

@ ======================================================================
@ sub_02067DBC  [arm]  addr=0x02067DBC size=0x8C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02007F88, sub_0206EEA4, sub_02067DBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067DBC:
    .arm
    sub      r1, fp, r7               @ 02067DBC 07104be0
    mov      r0, #6                   @ 02067DC0 0600a0e3
    mul      r5, r1, r0               @ 02067DC4 910005e0
    add      r0, sp, #0               @ 02067DC8 00008de2
    mov      r1, #0                   @ 02067DCC 0010a0e3
    mov      r2, #0x28                @ 02067DD0 2820a0e3
    add      r8, r6, r5, lsl #2       @ 02067DD4 058186e0
    bl       sub_02007F88             @ 02067DD8 6a80feeb
    ldr      r1, [r6, r5, lsl #2]     @ 02067DDC 051196e7
    add      r0, sp, #0               @ 02067DE0 00008de2
    strb     r1, [sp, #0x16]          @ 02067DE4 1610cde5
    lsr      r1, r1, #0x10            @ 02067DE8 2118a0e1
    strb     r1, [sp, #0x17]          @ 02067DEC 1710cde5
    ldr      r1, [r8, #4]             @ 02067DF0 041098e5
    str      r1, [sp]                 @ 02067DF4 00108de5
    ldr      r1, [r8, #8]             @ 02067DF8 081098e5
    str      r1, [sp, #4]             @ 02067DFC 04108de5
    ldr      r1, [r8, #0xc]           @ 02067E00 0c1098e5
    str      r1, [sp, #8]             @ 02067E04 08108de5
    ldr      r1, [r8, #0x10]          @ 02067E08 101098e5
    strh     r1, [sp, #0xe]           @ 02067E0C be10cde1
    lsr      r1, r1, #0x10            @ 02067E10 2118a0e1
    strh     r1, [sp, #0xc]           @ 02067E14 bc10cde1
    ldrb     r2, [r8, #0x14]          @ 02067E18 1420d8e5
    ldrb     r1, [r8, #0x15]          @ 02067E1C 1510d8e5
    strb     r2, [r4]                 @ 02067E20 0020c4e5
    strb     r1, [r4, #1]             @ 02067E24 0110c4e5
    ldrb     r2, [r8, #0x16]          @ 02067E28 1620d8e5
    ldrb     r1, [r8, #0x17]          @ 02067E2C 1710d8e5
    strb     r2, [r4, #2]             @ 02067E30 0220c4e5
    strb     r1, [r4, #3]             @ 02067E34 0310c4e5
    bl       sub_0206EEA4             @ 02067E38 191c00eb
    add      r7, r7, #1               @ 02067E3C 017087e2
    cmp      r7, sb                   @ 02067E40 090057e1
    blt      sub_02067DBC             @ 02067E44 dcffffba

@ ======================================================================
@ sub_02067E48  [arm]  addr=0x02067E48 size=0x54  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0206ED94, sub_0206EEA4, sub_0206F394, sub_0206B0BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067E48:
    .arm
    mov      r0, #6                   @ 02067E48 0600a0e3
    mul      r0, sb, r0               @ 02067E4C 990000e0
    add      r0, sl, r0, lsl #2       @ 02067E50 00018ae0
    ldr      r4, [r0, #4]             @ 02067E54 044090e5
    bl       thunk_0206ED94           @ 02067E58 cd1b00eb
    str      r4, [r0, #0x7c8]         @ 02067E5C c84780e5
    bl       thunk_0206ED94           @ 02067E60 cb1b00eb
    add      r0, r0, #0x154           @ 02067E64 550f80e2
    add      r0, r0, #0x400           @ 02067E68 010b80e2
    bl       sub_0206EEA4             @ 02067E6C 0c1c00eb
    bl       sub_0206F394             @ 02067E70 471d00eb
    b        loc_02067E84             @ 02067E74 020000ea
loc_02067E78:
    ldr      r4, [sl, #4]             @ 02067E78 04409ae5
    bl       thunk_0206ED94           @ 02067E7C c41b00eb
    str      r4, [r0, #0x7c8]         @ 02067E80 c84780e5
loc_02067E84:
    mov      r0, #3                   @ 02067E84 0300a0e3
    bl       sub_0206B0BC             @ 02067E88 8b0c00eb
    add      sp, sp, #0x50            @ 02067E8C 50d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02067E90 f88fbde8
    .word    0x00015F90          @ 02067E94
    .word    0x00002EE0          @ 02067E98

@ ======================================================================
@ thunk_02067E9C  [arm]  addr=0x02067E9C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02067E9C:
    .arm
    ldr      ip, [pc]                 @ 02067E9C 00c09fe5 | func pointer
    bx       ip                       @ 02067EA0 1cff2fe1
    .word    0x02067B18          @ 02067EA4 | func pointer -> sub_02067B18

@ ======================================================================
@ sub_02067EA8  [arm]  addr=0x02067EA8 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064708
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067EA8:
    .arm
    push     {r4, r5, r6, lr}         @ 02067EA8 70402de9
    mov      r4, r0                   @ 02067EAC 0040a0e1
    bl       sub_02064708             @ 02067EB0 14f2ffeb
    eor      r1, r0, r4               @ 02067EB4 041020e0
    ands     r5, r0, r1               @ 02067EB8 015010e0
    popeq    {r4, r5, r6, pc}         @ 02067EBC 7080bd08
    mov      r6, #0                   @ 02067EC0 0060a0e3
    mov      r4, #1                   @ 02067EC4 0140a0e3

@ ======================================================================
@ sub_02067EC8  [arm]  addr=0x02067EC8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064CA4, sub_02067EC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067EC8:
    .arm
    tst      r5, r4, lsl r6           @ 02067EC8 140615e1
    beq      loc_02067ED8             @ 02067ECC 0100000a
    mov      r0, r6                   @ 02067ED0 0600a0e1
    bl       sub_02064CA4             @ 02067ED4 72f3ffeb
loc_02067ED8:
    add      r0, r6, #1               @ 02067ED8 010086e2
    and      r6, r0, #0xff            @ 02067EDC ff6000e2
    cmp      r6, #0x20                @ 02067EE0 200056e3
    blo      sub_02067EC8             @ 02067EE4 f7ffff3a
    pop      {r4, r5, r6, pc}         @ 02067EE8 7080bde8

@ ======================================================================
@ sub_02067EEC  [arm]  addr=0x02067EEC size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064808, thunk_0206ED94, sub_0206F1B0, sub_02067EA8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067EEC:
    .arm
    push     {r4, r5, r6, lr}         @ 02067EEC 70402de9
    ldm      r0, {r4, r5, r6}         @ 02067EF0 700090e8
    bl       sub_02064808             @ 02067EF4 43f2ffeb
    cmp      r0, #0                   @ 02067EF8 000050e3
    popne    {r4, r5, r6, pc}         @ 02067EFC 7080bd18
    bl       thunk_0206ED94           @ 02067F00 a31b00eb
    ldr      r0, [r0, #0x7c8]         @ 02067F04 c80790e5
    cmp      r6, r0                   @ 02067F08 000056e1
    popne    {r4, r5, r6, pc}         @ 02067F0C 7080bd18
    bl       sub_0206F1B0             @ 02067F10 a61c00eb
    cmp      r0, #0                   @ 02067F14 000050e3
    popeq    {r4, r5, r6, pc}         @ 02067F18 7080bd08
    ldr      r0, [r0]                 @ 02067F1C 000090e5
    cmp      r0, r4                   @ 02067F20 040050e1
    popne    {r4, r5, r6, pc}         @ 02067F24 7080bd18
    mov      r0, r5                   @ 02067F28 0500a0e1
    bl       sub_02067EA8             @ 02067F2C ddffffeb
    pop      {r4, r5, r6, pc}         @ 02067F30 7080bde8

@ ======================================================================
@ sub_02067F34  [arm]  addr=0x02067F34 size=0xDC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064794, thunk_0206ED94, sub_020679FC, format_0204B110, sub_0206EE94, sub_02068010, sub_0204719C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02067F34:
    .arm
    push     {r3, r4, r5, lr}         @ 02067F34 38402de9
    mov      r5, r0                   @ 02067F38 0050a0e1
    mov      r4, r1                   @ 02067F3C 0140a0e1
    bl       sub_02064794             @ 02067F40 13f2ffeb
    cmp      r0, #4                   @ 02067F44 040050e3
    movne    r0, #0                   @ 02067F48 0000a013
    popne    {r3, r4, r5, pc}         @ 02067F4C 3880bd18
    bl       thunk_0206ED94           @ 02067F50 8f1b00eb
    ldrb     r0, [r0, #0x14]          @ 02067F54 1400d0e5
    cmp      r0, #2                   @ 02067F58 020050e3
    moveq    r0, #1                   @ 02067F5C 0100a003
    popeq    {r3, r4, r5, pc}         @ 02067F60 3880bd08
    cmp      r5, #0                   @ 02067F64 000055e3
    beq      loc_02067F84             @ 02067F68 0500000a
    ldr      r1, [pc, #0x100]         @ 02067F6C 00119fe5
    mov      r0, r5                   @ 02067F70 0500a0e1
    add      r1, r4, r1               @ 02067F74 011084e0
    bl       sub_020679FC             @ 02067F78 9ffeffeb
    mov      r0, #1                   @ 02067F7C 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02067F80 3880bde8
loc_02067F84:
    bl       thunk_0206ED94           @ 02067F84 821b00eb
    ldrb     r0, [r0, #0x62a]         @ 02067F88 2a06d0e5
    cmp      r0, #1                   @ 02067F8C 010050e3
    beq      loc_02067FA4             @ 02067F90 0300000a
    bl       thunk_0206ED94           @ 02067F94 7e1b00eb
    ldrb     r0, [r0, #0x629]         @ 02067F98 2906d0e5
    cmp      r0, #1                   @ 02067F9C 010050e3
    bne      loc_02067FAC             @ 02067FA0 0100001a
loc_02067FA4:
    mov      r0, #1                   @ 02067FA4 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02067FA8 3880bde8
loc_02067FAC:
    bl       thunk_0206ED94           @ 02067FAC 781b00eb
    ldr      r0, [r0, #0x618]         @ 02067FB0 180690e5
    cmp      r0, #0                   @ 02067FB4 000050e3
    beq      loc_02067FD4             @ 02067FB8 0500000a
    bl       thunk_0206ED94           @ 02067FBC 741b00eb
    ldr      r0, [r0, #0x618]         @ 02067FC0 180690e5
    bl       format_0204B110          @ 02067FC4 518cffeb
    bl       thunk_0206ED94           @ 02067FC8 711b00eb
    mov      r1, #0                   @ 02067FCC 0010a0e3
    str      r1, [r0, #0x618]         @ 02067FD0 181680e5
loc_02067FD4:
    bl       sub_0206EE94             @ 02067FD4 ae1b00eb
    cmp      r0, #1                   @ 02067FD8 010050e3
    ble      sub_02068010             @ 02067FDC 0b0000da
    bl       thunk_0206ED94           @ 02067FE0 6b1b00eb
    ldrb     r0, [r0, #0x629]         @ 02067FE4 2906d0e5
    cmp      r0, #0                   @ 02067FE8 000050e3
    bne      loc_0206806C             @ 02067FEC 1e00001a
    bl       thunk_0206ED94           @ 02067FF0 671b00eb
    mov      r1, #2                   @ 02067FF4 0210a0e3
    strb     r1, [r0, #0x629]         @ 02067FF8 2916c0e5
    bl       thunk_0206ED94           @ 02067FFC 641b00eb
    ldr      r0, [r0, #4]             @ 02068000 040090e5
    ldr      r0, [r0]                 @ 02068004 000090e5
    bl       sub_0204719C             @ 02068008 637cffeb
    b        loc_0206806C             @ 0206800C 160000ea

@ ======================================================================
@ sub_02068010  [arm]  addr=0x02068010 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_020679FC, timer_0206EDA4, timer_02006A3C, sub_0206BA24
@   - Called from 1 known site(s)
@ ======================================================================
sub_02068010:
    .arm
    bl       thunk_0206ED94           @ 02068010 5f1b00eb
    ldrb     r0, [r0, #0x15]          @ 02068014 1500d0e5
    cmp      r0, #3                   @ 02068018 030050e3
    bne      loc_02068030             @ 0206801C 0300001a
    ldr      r1, [pc, #0x50]          @ 02068020 50109fe5
    mov      r0, #0x15                @ 02068024 1500a0e3
    bl       sub_020679FC             @ 02068028 73feffeb
    b        loc_0206806C             @ 0206802C 0e0000ea
loc_02068030:
    bl       thunk_0206ED94           @ 02068030 571b00eb
    ldr      r0, [r0, #0x61c]         @ 02068034 1c0690e5
    cmp      r0, #1                   @ 02068038 010050e3
    bne      loc_02068064             @ 0206803C 0800001a
    mov      r0, #0x15                @ 02068040 1500a0e3
    bl       timer_0206EDA4           @ 02068044 561b00eb
    bl       timer_02006A3C           @ 02068048 7b7afeeb
    mov      r4, r0                   @ 0206804C 0040a0e1
    mov      r5, r1                   @ 02068050 0150a0e1
    bl       thunk_0206ED94           @ 02068054 4e1b00eb
    str      r4, [r0, #0x668]         @ 02068058 684680e5
    str      r5, [r0, #0x66c]         @ 0206805C 6c5680e5
    b        loc_0206806C             @ 02068060 010000ea
loc_02068064:
    mov      r0, #1                   @ 02068064 0100a0e3
    bl       sub_0206BA24             @ 02068068 6d0e00eb
loc_0206806C:
    mov      r0, #1                   @ 0206806C 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02068070 3880bde8
    .word    0xFFFEC780          @ 02068074
    .word    0xFFFEC5D2          @ 02068078

@ ======================================================================
@ sub_0206807C  [arm]  addr=0x0206807C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206AF40
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206807C:
    .arm
    push     {r4, lr}                 @ 0206807C 10402de9
    mov      r4, r0                   @ 02068080 0040a0e1
    bl       thunk_0206ED94           @ 02068084 421b00eb
    ldrb     r0, [r0, #0x629]         @ 02068088 2906d0e5
    cmp      r0, #1                   @ 0206808C 010050e3
    popeq    {r4, pc}                 @ 02068090 1080bd08
    mov      r0, r4                   @ 02068094 0400a0e1
    bl       sub_0206AF40             @ 02068098 a80b00eb
    pop      {r4, pc}                 @ 0206809C 1080bde8

@ ======================================================================
@ sub_020680A0  [arm]  addr=0x020680A0 size=0x128  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_02004F8C, format_02061450, sub_0206EE94, format_02061488, sub_0206F64C, sub_02062078
@   - Called from 11 known site(s)
@ ======================================================================
sub_020680A0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 020680A0 f0432de9
    sub      sp, sp, #0x34            @ 020680A4 34d04de2
    mov      r4, r0                   @ 020680A8 0040a0e1
    bl       thunk_0206ED94           @ 020680AC 381b00eb
    ldrb     r1, [r0, #0x17]          @ 020680B0 1710d0e5
    add      r5, sp, #0x27            @ 020680B4 27508de2
    ldr      r2, [pc, #0xf4]          @ 020680B8 f4209fe5 | ptr 0x021514A0
    add      r3, r1, #1               @ 020680BC 013081e2
    mov      r0, r5                   @ 020680C0 0500a0e1
    mov      r1, #0xc                 @ 020680C4 0c10a0e3
    bl       sub_02004F8C             @ 020680C8 af73feeb
    ldr      r0, [pc, #0xe4]          @ 020680CC e4009fe5 | ptr 0x021514A4
    add      r2, sp, #0               @ 020680D0 00208de2
    mov      r1, r5                   @ 020680D4 0510a0e1
    mov      r3, #0x2f                @ 020680D8 2f30a0e3
    bl       format_02061450          @ 020680DC dbe4ffeb
    bl       sub_0206EE94             @ 020680E0 6b1b00eb
    mov      r5, r0                   @ 020680E4 0050a0e1
    bl       thunk_0206ED94           @ 020680E8 291b00eb
    ldrb     r0, [r0, #0x15]          @ 020680EC 1500d0e5
    ldr      r7, [pc, #0xbc]          @ 020680F0 bc709fe5 | ptr 0x021514A0
    mov      r8, #0xc                 @ 020680F4 0c80a0e3
    cmp      r0, #2                   @ 020680F8 020050e3
    cmpeq    r5, #0                   @ 020680FC 00005503
    moveq    r5, #1                   @ 02068100 0150a003
    add      sb, sp, #0x27            @ 02068104 27908de2
    mov      r0, sb                   @ 02068108 0900a0e1
    mov      r1, r8                   @ 0206810C 0810a0e1
    mov      r2, r7                   @ 02068110 0720a0e1
    mov      r3, r5                   @ 02068114 0530a0e1
    bl       sub_02004F8C             @ 02068118 9b73feeb
    add      r6, sp, #0               @ 0206811C 00608de2
    mov      r5, #0x2f                @ 02068120 2f50a0e3
    ldr      r0, [pc, #0x90]          @ 02068124 90009fe5 | ptr 0x021514A8
    mov      r1, sb                   @ 02068128 0910a0e1
    mov      r2, r6                   @ 0206812C 0620a0e1
    mov      r3, r5                   @ 02068130 0530a0e1
    bl       format_02061488          @ 02068134 d3e4ffeb
    mov      r1, r8                   @ 02068138 0810a0e1
    mov      r2, r7                   @ 0206813C 0720a0e1
    mov      r0, sb                   @ 02068140 0900a0e1
    mov      r3, #0x5a                @ 02068144 5a30a0e3
    bl       sub_02004F8C             @ 02068148 8f73feeb
    ldr      r0, [pc, #0x6c]          @ 0206814C 6c009fe5 | ptr 0x021514AC
    mov      r1, sb                   @ 02068150 0910a0e1
    mov      r2, r6                   @ 02068154 0620a0e1
    mov      r3, r5                   @ 02068158 0530a0e1
    bl       format_02061488          @ 0206815C c9e4ffeb
    bl       sub_0206F64C             @ 02068160 391d00eb
    mov      r3, #1                   @ 02068164 0130a0e3
    cmp      r0, #0                   @ 02068168 000050e3
    add      r6, sp, #0x27            @ 0206816C 27608de2
    ldr      r2, [pc, #0x3c]          @ 02068170 3c209fe5 | ptr 0x021514A0
    moveq    r3, #0                   @ 02068174 0030a003
    mov      r0, r6                   @ 02068178 0600a0e1
    mov      r1, #0xc                 @ 0206817C 0c10a0e3
    bl       sub_02004F8C             @ 02068180 8173feeb
    add      r5, sp, #0               @ 02068184 00508de2
    ldr      r0, [pc, #0x34]          @ 02068188 34009fe5 | ptr 0x021514B0
    mov      r1, r6                   @ 0206818C 0610a0e1
    mov      r2, r5                   @ 02068190 0520a0e1
    mov      r3, #0x2f                @ 02068194 2f30a0e3
    bl       format_02061488          @ 02068198 bae4ffeb
    mov      r0, r4                   @ 0206819C 0400a0e1
    mov      r1, r5                   @ 020681A0 0510a0e1
    mov      r2, #0                   @ 020681A4 0020a0e3
    bl       sub_02062078             @ 020681A8 b2e7ffeb
    add      sp, sp, #0x34            @ 020681AC 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 020681B0 f083bde8
    .word    0x021514A0          @ 020681B4
    .word    0x021514A4          @ 020681B8
    .word    0x021514A8          @ 020681BC
    .word    0x021514AC          @ 020681C0
    .word    0x021514B0          @ 020681C4

@ ======================================================================
@ timer_020681C8  [arm]  addr=0x020681C8 size=0x3C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_0206ED74, sub_02061338, sub_0206C984
@   - Called from 1 known site(s)
@ ======================================================================
timer_020681C8:
    .arm
    push     {r3, r4, r5, lr}         @ 020681C8 38402de9
    mov      r5, #0                   @ 020681CC 0050a0e3
    mov      r0, r5                   @ 020681D0 0500a0e1
    bl       timer_0206ED74           @ 020681D4 e61a00eb
    ldr      r4, [pc, #0x20]          @ 020681D8 20409fe5
    ldr      r1, [r4, #0xc]           @ 020681DC 0c1094e5
    cmp      r1, #0                   @ 020681E0 000051e3
    beq      loc_020681F8             @ 020681E4 0300000a
    mov      r2, r5                   @ 020681E8 0520a0e1
    mov      r0, #4                   @ 020681EC 0400a0e3
    bl       sub_02061338             @ 020681F0 50e4ffeb
    str      r5, [r4, #0xc]           @ 020681F4 0c5084e5
loc_020681F8:
    bl       sub_0206C984             @ 020681F8 e11100eb
    pop      {r3, r4, r5, pc}         @ 020681FC 3880bde8
    .word    0x02169110          @ 02068200

@ ======================================================================
@ sub_02068204  [arm]  addr=0x02068204 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02068204:
    .arm
    push     {r3, lr}                 @ 02068204 08402de9
    bl       thunk_0206ED94           @ 02068208 e11a00eb
    cmp      r0, #0                   @ 0206820C 000050e3
    moveq    r0, #1                   @ 02068210 0100a003
    movne    r0, #0                   @ 02068214 0000a013
    pop      {r3, pc}                 @ 02068218 0880bde8

@ ======================================================================
@ sub_0206821C  [arm]  addr=0x0206821C size=0x274  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, timer_020615C8, sub_02007EC4, sub_0206F6C8, sub_0206EE10, timer_0206EDA4, sub_0206EE74, sub_0206F394 ...
@   - Called from 3 known site(s)
@ ======================================================================
sub_0206821C:
    .arm
    push     {r4, r5, r6, lr}         @ 0206821C 70402de9
    mov      r5, r0                   @ 02068220 0050a0e1
    bl       thunk_0206ED94           @ 02068224 da1a00eb
    mov      r4, #0                   @ 02068228 0040a0e3
    strb     r4, [r0, #0xc]           @ 0206822C 0c40c0e5
    bl       thunk_0206ED94           @ 02068230 d71a00eb
    strb     r4, [r0, #0x5f8]         @ 02068234 f845c0e5
    bl       thunk_0206ED94           @ 02068238 d51a00eb
    mov      r6, r0                   @ 0206823C 0060a0e1
    mov      r0, #0x10000             @ 02068240 0108a0e3
    bl       timer_020615C8           @ 02068244 dfe4ffeb
    add      r1, r6, #0x500           @ 02068248 051c86e2
    strh     r0, [r1, #0xfa]          @ 0206824C ba0fc1e1
    bl       thunk_0206ED94           @ 02068250 cf1a00eb
    str      r4, [r0, #0x5fc]         @ 02068254 fc4580e5
    bl       thunk_0206ED94           @ 02068258 cd1a00eb
    str      r4, [r0, #0x600]         @ 0206825C 004680e5
    str      r4, [r0, #0x604]         @ 02068260 044680e5
    bl       thunk_0206ED94           @ 02068264 ca1a00eb
    str      r4, [r0, #0x608]         @ 02068268 084680e5
    str      r4, [r0, #0x60c]         @ 0206826C 0c4680e5
    bl       thunk_0206ED94           @ 02068270 c71a00eb
    strb     r4, [r0, #0x620]         @ 02068274 2046c0e5
    bl       thunk_0206ED94           @ 02068278 c51a00eb
    strb     r4, [r0, #0x62a]         @ 0206827C 2a46c0e5
    bl       thunk_0206ED94           @ 02068280 c31a00eb
    strb     r4, [r0, #0x62b]         @ 02068284 2b46c0e5
    bl       thunk_0206ED94           @ 02068288 c11a00eb
    strb     r4, [r0, #0x62c]         @ 0206828C 2c46c0e5
    bl       thunk_0206ED94           @ 02068290 bf1a00eb
    strb     r4, [r0, #0x62d]         @ 02068294 2d46c0e5
    bl       thunk_0206ED94           @ 02068298 bd1a00eb
    strb     r4, [r0, #0x628]         @ 0206829C 2846c0e5
    bl       thunk_0206ED94           @ 020682A0 bb1a00eb
    strb     r4, [r0, #0x629]         @ 020682A4 2946c0e5
    bl       thunk_0206ED94           @ 020682A8 b91a00eb
    add      r0, r0, #0x600           @ 020682AC 060c80e2
    strh     r4, [r0, #0x32]          @ 020682B0 b243c0e1
    bl       thunk_0206ED94           @ 020682B4 b61a00eb
    str      r4, [r0, #0x658]         @ 020682B8 584680e5
    str      r4, [r0, #0x65c]         @ 020682BC 5c4680e5
    bl       thunk_0206ED94           @ 020682C0 b31a00eb
    str      r4, [r0, #0x668]         @ 020682C4 684680e5
    str      r4, [r0, #0x66c]         @ 020682C8 6c4680e5
    bl       thunk_0206ED94           @ 020682CC b01a00eb
    add      r0, r0, #0x2d8           @ 020682D0 b60f80e2
    add      r1, r0, #0x400           @ 020682D4 011b80e2
    mov      r0, r4                   @ 020682D8 0400a0e1
    mov      r2, #0x98                @ 020682DC 9820a0e3
    bl       sub_02007EC4             @ 020682E0 f77efeeb
    bl       thunk_0206ED94           @ 020682E4 aa1a00eb
    str      r4, [r0, #0x5a4]         @ 020682E8 a44580e5
    bl       sub_0206F6C8             @ 020682EC f51c00eb
    cmp      r5, #2                   @ 020682F0 020055e3
    bne      loc_02068328             @ 020682F4 0b00001a
    bl       sub_0206EE10             @ 020682F8 c41a00eb
    cmp      r0, #2                   @ 020682FC 020050e3
    bne      loc_02068310             @ 02068300 0200001a
    mov      r0, #0xd                 @ 02068304 0d00a0e3
    bl       timer_0206EDA4           @ 02068308 a51a00eb
    pop      {r4, r5, r6, pc}         @ 0206830C 7080bde8
loc_02068310:
    bl       sub_0206EE10             @ 02068310 be1a00eb
    cmp      r0, #1                   @ 02068314 010050e3
    popne    {r4, r5, r6, pc}         @ 02068318 7080bd18
    mov      r0, #1                   @ 0206831C 0100a0e3
    bl       timer_0206EDA4           @ 02068320 9f1a00eb
    pop      {r4, r5, r6, pc}         @ 02068324 7080bde8
loc_02068328:
    bl       thunk_0206ED94           @ 02068328 991a00eb
    strb     r4, [r0, #0x18]          @ 0206832C 1840c0e5
    bl       thunk_0206ED94           @ 02068330 971a00eb
    str      r4, [r0, #0x5dc]         @ 02068334 dc4580e5
    bl       thunk_0206ED94           @ 02068338 951a00eb
    str      r4, [r0, #0x5e4]         @ 0206833C e44580e5
    bl       thunk_0206ED94           @ 02068340 931a00eb
    add      r0, r0, #0x600           @ 02068344 060c80e2
    strh     r4, [r0, #0x30]          @ 02068348 b043c0e1
    bl       thunk_0206ED94           @ 0206834C 901a00eb
    strb     r4, [r0, #0x621]         @ 02068350 2146c0e5
    bl       thunk_0206ED94           @ 02068354 8e1a00eb
    str      r4, [r0, #0x638]         @ 02068358 384680e5
    bl       thunk_0206ED94           @ 0206835C 8c1a00eb
    str      r4, [r0, #0x63c]         @ 02068360 3c4680e5
    str      r4, [r0, #0x640]         @ 02068364 404680e5
    bl       thunk_0206ED94           @ 02068368 891a00eb
    str      r4, [r0, #0x644]         @ 0206836C 444680e5
    bl       thunk_0206ED94           @ 02068370 871a00eb
    str      r4, [r0, #0x648]         @ 02068374 484680e5
    str      r4, [r0, #0x64c]         @ 02068378 4c4680e5
    bl       thunk_0206ED94           @ 0206837C 841a00eb
    str      r4, [r0, #0x650]         @ 02068380 504680e5
    bl       thunk_0206ED94           @ 02068384 821a00eb
    str      r4, [r0, #0x67c]         @ 02068388 7c4680e5
    bl       thunk_0206ED94           @ 0206838C 801a00eb
    add      r1, r0, #0x610           @ 02068390 611e80e2
    mov      r0, r4                   @ 02068394 0400a0e1
    mov      r2, #0xc                 @ 02068398 0c20a0e3
    bl       sub_02007EC4             @ 0206839C c87efeeb
    bl       thunk_0206ED94           @ 020683A0 7b1a00eb
    str      r4, [r0, #0x788]         @ 020683A4 884780e5
    bl       thunk_0206ED94           @ 020683A8 791a00eb
    str      r4, [r0, #0x78c]         @ 020683AC 8c4780e5
    bl       thunk_0206ED94           @ 020683B0 771a00eb
    strb     r4, [r0, #0x794]         @ 020683B4 9447c0e5
    bl       thunk_0206ED94           @ 020683B8 751a00eb
    mov      r1, #1                   @ 020683BC 0110a0e3
    strb     r1, [r0, #0x7a8]         @ 020683C0 a817c0e5
    bl       thunk_0206ED94           @ 020683C4 721a00eb
    str      r4, [r0, #0x7ac]         @ 020683C8 ac4780e5
    bl       thunk_0206ED94           @ 020683CC 701a00eb
    strb     r4, [r0, #0x16]          @ 020683D0 1640c0e5
    bl       thunk_0206ED94           @ 020683D4 6e1a00eb
    strb     r4, [r0, #0xd]           @ 020683D8 0d40c0e5
    bl       thunk_0206ED94           @ 020683DC 6c1a00eb
    str      r4, [r0, #0x7b8]         @ 020683E0 b84780e5
    bl       thunk_0206ED94           @ 020683E4 6a1a00eb
    str      r4, [r0, #0x7c0]         @ 020683E8 c04780e5
    bl       sub_0206EE74             @ 020683EC a01a00eb
    bl       sub_0206F394             @ 020683F0 e71b00eb
    bl       thunk_0206ED94           @ 020683F4 661a00eb
    str      r4, [r0, #0x57c]         @ 020683F8 7c4580e5
    cmp      r5, #1                   @ 020683FC 010055e3
    bne      loc_02068430             @ 02068400 0a00001a
    bl       thunk_0206ED94           @ 02068404 621a00eb
    ldrb     r0, [r0, #0x15]          @ 02068408 1500d0e5
    cmp      r0, #0                   @ 0206840C 000050e3
    beq      loc_02068424             @ 02068410 0300000a
    bl       thunk_0206ED94           @ 02068414 5e1a00eb
    ldrb     r0, [r0, #0x15]          @ 02068418 1500d0e5
    cmp      r0, #1                   @ 0206841C 010050e3
    popne    {r4, r5, r6, pc}         @ 02068420 7080bd18
loc_02068424:
    mov      r0, #0x16                @ 02068424 1600a0e3
    bl       timer_0206EDA4           @ 02068428 5d1a00eb
    pop      {r4, r5, r6, pc}         @ 0206842C 7080bde8
loc_02068430:
    bl       thunk_0206ED94           @ 02068430 571a00eb
    strb     r4, [r0, #0x14]          @ 02068434 1440c0e5
    bl       thunk_0206ED94           @ 02068438 551a00eb
    strb     r4, [r0, #0x17]          @ 0206843C 1740c0e5
    bl       thunk_0206ED94           @ 02068440 531a00eb
    strb     r4, [r0, #0x4c]          @ 02068444 4c40c0e5
    bl       thunk_0206ED94           @ 02068448 511a00eb
    str      r4, [r0, #0x680]         @ 0206844C 804680e5
    bl       thunk_0206ED94           @ 02068450 4f1a00eb
    strb     r4, [r0, #0x62e]         @ 02068454 2e46c0e5
    bl       thunk_0206ED94           @ 02068458 4d1a00eb
    str      r4, [r0, #0x670]         @ 0206845C 704680e5
    str      r4, [r0, #0x674]         @ 02068460 744680e5
    bl       thunk_0206ED94           @ 02068464 4a1a00eb
    str      r4, [r0, #0x778]         @ 02068468 784780e5
    bl       thunk_0206ED94           @ 0206846C 481a00eb
    str      r4, [r0, #0x77c]         @ 02068470 7c4780e5
    bl       thunk_0206ED94           @ 02068474 461a00eb
    mov      r1, r4                   @ 02068478 0410a0e1
    add      r0, r0, #0x3bc           @ 0206847C ef0f80e2
    add      r0, r0, #0x400           @ 02068480 010b80e2
    mov      r2, #4                   @ 02068484 0420a0e3
    bl       sub_02007F88             @ 02068488 be7efeeb
    pop      {r4, r5, r6, pc}         @ 0206848C 7080bde8

@ ======================================================================
@ sub_02068490  [arm]  addr=0x02068490 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206821C, thunk_0206ED94
@   - Called from 3 known site(s)
@ ======================================================================
sub_02068490:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02068490 f0412de9
    mov      r5, #0                   @ 02068494 0050a0e3
    mov      r8, r0                   @ 02068498 0080a0e1
    mov      r0, r5                   @ 0206849C 0500a0e1
    mov      r7, r1                   @ 020684A0 0170a0e1
    mov      r6, r2                   @ 020684A4 0260a0e1
    mov      r4, r3                   @ 020684A8 0340a0e1
    bl       sub_0206821C             @ 020684AC 5affffeb
    bl       thunk_0206ED94           @ 020684B0 371a00eb
    strb     r8, [r0, #0x14]          @ 020684B4 1480c0e5
    bl       thunk_0206ED94           @ 020684B8 351a00eb
    strb     r7, [r0, #0x17]          @ 020684BC 1770c0e5
    bl       thunk_0206ED94           @ 020684C0 331a00eb
    str      r6, [r0, #0x770]         @ 020684C4 706780e5
    bl       thunk_0206ED94           @ 020684C8 311a00eb
    str      r4, [r0, #0x774]         @ 020684CC 744780e5
    bl       thunk_0206ED94           @ 020684D0 2f1a00eb
    strb     r5, [r0, #0x5f9]         @ 020684D4 f955c0e5
    bl       thunk_0206ED94           @ 020684D8 2d1a00eb
    mov      r1, #0xff                @ 020684DC ff10a0e3
    str      r1, [r0, #0x2c]          @ 020684E0 2c1080e5
    bl       thunk_0206ED94           @ 020684E4 2a1a00eb
    strb     r5, [r0, #0x30]          @ 020684E8 3050c0e5
    bl       thunk_0206ED94           @ 020684EC 281a00eb
    strb     r5, [r0, #0x16]          @ 020684F0 1650c0e5
    bl       thunk_0206ED94           @ 020684F4 261a00eb
    mov      r4, #1                   @ 020684F8 0140a0e3
    strb     r4, [r0, #0x7a8]         @ 020684FC a847c0e5
    bl       thunk_0206ED94           @ 02068500 231a00eb
    str      r5, [r0, #0x7ac]         @ 02068504 ac5780e5
    bl       thunk_0206ED94           @ 02068508 211a00eb
    strb     r7, [r0, #0x17]          @ 0206850C 1770c0e5
    bl       thunk_0206ED94           @ 02068510 1f1a00eb
    str      r5, [r0, #0x1c]          @ 02068514 1c5080e5
    bl       thunk_0206ED94           @ 02068518 1d1a00eb
    str      r5, [r0, #0x28]          @ 0206851C 285080e5
    bl       thunk_0206ED94           @ 02068520 1b1a00eb
    str      r5, [r0, #0x20]          @ 02068524 205080e5
    str      r5, [r0, #0x24]          @ 02068528 245080e5
    bl       thunk_0206ED94           @ 0206852C 181a00eb
    str      r5, [r0, #0x48]          @ 02068530 485080e5
    bl       thunk_0206ED94           @ 02068534 161a00eb
    str      r4, [r0, #0x7c4]         @ 02068538 c44780e5
    bl       thunk_0206ED94           @ 0206853C 141a00eb
    str      r5, [r0, #0x7cc]         @ 02068540 cc5780e5
    str      r5, [r0, #0x7d0]         @ 02068544 d05780e5
    bl       thunk_0206ED94           @ 02068548 111a00eb
    str      r5, [r0, #0x634]         @ 0206854C 345680e5
    pop      {r4, r5, r6, r7, r8, pc} @ 02068550 f081bde8

@ ======================================================================
@ sub_02068554  [arm]  addr=0x02068554 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_02030F30, sub_02065658, timer_0206EDA4, sub_02061338, sub_0206C984, sub_0206EE74, sub_0206F394 ...
@   - Called from 4 known site(s)
@ ======================================================================
sub_02068554:
    .arm
    push     {r3, r4, r5, lr}         @ 02068554 38402de9
    bl       thunk_0206ED94           @ 02068558 0d1a00eb
    cmp      r0, #0                   @ 0206855C 000050e3
    popeq    {r3, r4, r5, pc}         @ 02068560 3880bd08
    bl       thunk_0206ED94           @ 02068564 0a1a00eb
    ldr      r0, [r0, #0x5e0]         @ 02068568 e00590e5
    cmp      r0, #0                   @ 0206856C 000050e3
    beq      loc_020685A4             @ 02068570 0b00000a
    ldr      r0, [pc, #0x84]          @ 02068574 84009fe5
    ldr      r1, [r0, #0x14]          @ 02068578 141090e5
    cmp      r1, #0                   @ 0206857C 000051e3
    movne    r1, #1                   @ 02068580 0110a013
    strne    r1, [r0, #0x10]          @ 02068584 10108015
    bne      loc_020685A4             @ 02068588 0500001a
    bl       thunk_0206ED94           @ 0206858C 001a00eb
    ldr      r0, [r0, #0x5e0]         @ 02068590 e00590e5
    bl       sub_02030F30             @ 02068594 6522ffeb
    bl       thunk_0206ED94           @ 02068598 fd1900eb
    mov      r1, #0                   @ 0206859C 0010a0e3
    str      r1, [r0, #0x5e0]         @ 020685A0 e01580e5
loc_020685A4:
    bl       sub_02065658             @ 020685A4 2bf4ffeb
    mov      r5, #0                   @ 020685A8 0050a0e3
    mov      r0, r5                   @ 020685AC 0500a0e1
    bl       timer_0206EDA4           @ 020685B0 fb1900eb
    ldr      r4, [pc, #0x44]          @ 020685B4 44409fe5
    ldr      r1, [r4, #0xc]           @ 020685B8 0c1094e5
    cmp      r1, #0                   @ 020685BC 000051e3
    beq      loc_020685D4             @ 020685C0 0300000a
    mov      r2, r5                   @ 020685C4 0520a0e1
    mov      r0, #4                   @ 020685C8 0400a0e3
    bl       sub_02061338             @ 020685CC 59e3ffeb
    str      r5, [r4, #0xc]           @ 020685D0 0c5084e5
loc_020685D4:
    bl       sub_0206C984             @ 020685D4 ea1000eb
    bl       thunk_0206ED94           @ 020685D8 ed1900eb
    mov      r4, #1                   @ 020685DC 0140a0e3
    strb     r4, [r0, #0x4c]          @ 020685E0 4c40c0e5
    bl       sub_0206EE74             @ 020685E4 221a00eb
    bl       sub_0206F394             @ 020685E8 691b00eb
    bl       thunk_0206ED94           @ 020685EC e81900eb
    str      r4, [r0, #0x7c4]         @ 020685F0 c44780e5
    mov      r0, r4                   @ 020685F4 0400a0e1
    bl       sub_020680A0             @ 020685F8 a8feffeb
    pop      {r3, r4, r5, pc}         @ 020685FC 3880bde8
    .word    0x02169110          @ 02068600

@ ======================================================================
@ sub_02068604  [arm]  addr=0x02068604 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 7 known site(s)
@ ======================================================================
sub_02068604:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02068604 f84f2de9
    sub      sp, sp, #0x1e0           @ 02068608 1ede4de2
    mov      sb, #8                   @ 0206860C 0890a0e3
    mov      r8, #0xa                 @ 02068610 0a80a0e3
    mov      r7, #0x32                @ 02068614 3270a0e3
    mov      r6, #0x33                @ 02068618 3360a0e3
    mov      r5, #0x34                @ 0206861C 3450a0e3
    mov      r4, #0x35                @ 02068620 3540a0e3
    mov      r3, #0x36                @ 02068624 3630a0e3
    mov      r2, #0x37                @ 02068628 3720a0e3
    mov      r1, #0x38                @ 0206862C 3810a0e3
    mov      sl, #6                   @ 02068630 06a0a0e3
    strb     sb, [sp, #0x14]          @ 02068634 1490cde5
    strb     r8, [sp, #0x15]          @ 02068638 1580cde5
    strb     r7, [sp, #0x16]          @ 0206863C 1670cde5
    strb     r6, [sp, #0x17]          @ 02068640 1760cde5
    strb     r5, [sp, #0x18]          @ 02068644 1850cde5
    strb     r4, [sp, #0x19]          @ 02068648 1940cde5
    strb     r3, [sp, #0x1a]          @ 0206864C 1a30cde5
    strb     r2, [sp, #0x1b]          @ 02068650 1b20cde5
    strb     r1, [sp, #0x1c]          @ 02068654 1c10cde5
    mov      r4, r0                   @ 02068658 0040a0e1
    add      r7, sl, #3               @ 0206865C 03708ae2
    mov      r6, #0                   @ 02068660 0060a0e3
    mov      sb, #1                   @ 02068664 0190a0e3
    bl       thunk_0206ED94           @ 02068668 c91900eb
    ldrb     r0, [r0, #0x15]          @ 0206866C 1500d0e5
    cmp      r0, #0                   @ 02068670 000050e3
    beq      loc_02068688             @ 02068674 0300000a
    bl       thunk_0206ED94           @ 02068678 c51900eb
    ldrb     r0, [r0, #0x15]          @ 0206867C 1500d0e5
    cmp      r0, #1                   @ 02068680 010050e3
    bne      loc_020686B8             @ 02068684 0b00001a
loc_02068688:
    ldr      r3, [pc, #0x298]         @ 02068688 98329fe5
    mov      r5, #0                   @ 0206868C 0050a0e3
    add      r1, sp, #0x14            @ 02068690 14108de2
    mov      r0, #0xc                 @ 02068694 0c00a0e3

@ ======================================================================
@ format_02068698  [arm]  addr=0x02068698 size=0x218  category=format
@   - References strings: "%s = %u" | "dwc_pid"
@   - Uses multiply instructions
@   - Calls: format_02068698, thunk_0206ED94, sub_02004F8C, sub_020311AC
@   - Called from 1 known site(s)
@ ======================================================================
format_02068698:
    .arm
    mul      r2, r5, r0               @ 02068698 950002e0
    ldrb     r2, [r3, r2]             @ 0206869C 0220d3e7
    add      r5, r5, #1               @ 020686A0 015085e2
    cmp      r2, #0                   @ 020686A4 000052e3
    strbne   r2, [r1, r7]             @ 020686A8 0720c117
    addne    r7, r7, #1               @ 020686AC 01708712
    cmp      r5, #0x9a                @ 020686B0 9a0055e3
    blt      format_02068698          @ 020686B4 f7ffffba
loc_020686B8:
    add      r5, sp, #0xe0            @ 020686B8 e0508de2
    bl       thunk_0206ED94           @ 020686BC b41900eb
    ldr      r0, [r0, #0x61c]         @ 020686C0 1c0690e5
    cmp      r0, #0xc                 @ 020686C4 0c0050e3
    bgt      loc_0206870C             @ 020686C8 0f0000ca
    cmp      r0, #0                   @ 020686CC 000050e3
    addge    pc, pc, r0, lsl #2       @ 020686D0 00f18fa0
    b        loc_02068898             @ 020686D4 6f0000ea
    .word    0xEA00006E          @ 020686D8
    .word    0xEA00006D          @ 020686DC
    .word    0xEA00000C          @ 020686E0
    .word    0xEA000048          @ 020686E4
    .word    0xEA000047          @ 020686E8
    .word    0xEA000069          @ 020686EC
    .word    0xEA000068          @ 020686F0
    .word    0xEA000067          @ 020686F4
    .word    0xEA000066          @ 020686F8
    .word    0xEA00004B          @ 020686FC
    .word    0xEA00004A          @ 02068700
    .word    0xEA000049          @ 02068704
    .word    0xEA000050          @ 02068708
loc_0206870C:
    cmp      r0, #0x16                @ 0206870C 160050e3
    beq      loc_0206880C             @ 02068710 3d00000a
    b        loc_02068898             @ 02068714 5f0000ea
    .word    0xE59F420C          @ 02068718
    .word    0xE3E00001          @ 0206871C
    .word    0xE5941000          @ 02068720
    .word    0xE1510000          @ 02068724
    .word    0x1A000008          @ 02068728
    .word    0xEB001998          @ 0206872C
    .word    0xE5D007A8          @ 02068730
    .word    0xE3500001          @ 02068734
    .word    0x03A00002          @ 02068738
    .word    0x13A00003          @ 0206873C
    .word    0xE20040FF          @ 02068740
    .word    0xEB001992          @ 02068744
    .word    0xE5C067A8          @ 02068748
    .word    0xEA000014          @ 0206874C
    .word    0xE2800001          @ 02068750
    .word    0xE1510000          @ 02068754
    .word    0x1A00000A          @ 02068758
    .word    0xEB00198C          @ 0206875C
    .word    0xE5D007A8          @ 02068760
    .word    0xE3500000          @ 02068764
    .word    0x13A00002          @ 02068768
    .word    0x03A00000          @ 0206876C
    .word    0xE20040FF          @ 02068770
    .word    0xEB001986          @ 02068774
    .word    0xE5D017A8          @ 02068778
    .word    0xE2211001          @ 0206877C
    .word    0xE5C017A8          @ 02068780
    .word    0xEA000006          @ 02068784
    .word    0xE3A00064          @ 02068788
    .word    0xEBFFE38D          @ 0206878C
    .word    0xE5941000          @ 02068790
    .word    0xE1500001          @ 02068794
    .word    0xB3A00002          @ 02068798
    .word    0xA3A00000          @ 0206879C
    .word    0xE20040FF          @ 020687A0
    .word    0xEB00197A          @ 020687A4
    .word    0xE1A0A000          @ 020687A8
    .word    0xEB001978          @ 020687AC
    .word    0xE1A08000          @ 020687B0
    .word    0xEB001976          @ 020687B4
    .word    0xE58D4000          @ 020687B8
    .word    0xE59A1678          @ 020687BC
    .word    0xE5D82017          @ 020687C0
    .word    0xE5D03015          @ 020687C4
    .word    0xE1A00005          @ 020687C8
    .word    0xEB00005F          @ 020687CC
    .word    0xE1A01000          @ 020687D0
    .word    0xE59F0154          @ 020687D4
    .word    0xE590300C          @ 020687D8
    .word    0xE3530000          @ 020687DC
    .word    0x0A000004          @ 020687E0
    .word    0xE59F2148          @ 020687E4
    .word    0xE0850001          @ 020687E8
    .word    0xE2611C01          @ 020687EC
    .word    0xEBFE71E5          @ 020687F0
    .word    0xE5CD61DF          @ 020687F4
    .word    0xEB001965          @ 020687F8
    .word    0xE59017AC          @ 020687FC
    .word    0xE2811001          @ 02068800
    .word    0xE58017AC          @ 02068804
    .word    0xEA000022          @ 02068808
loc_0206880C:
    ldr      r2, [pc, #0x124]         @ 0206880C 24219fe5 | string "%s = %u"
    ldr      r3, [pc, #0x124]         @ 02068810 24319fe5 | string "dwc_pid"
    add      r0, sp, #0xe0            @ 02068814 e0008de2
    str      r4, [sp]                 @ 02068818 00408de5
    mov      r1, #0x100               @ 0206881C 011ca0e3
    bl       sub_02004F8C             @ 02068820 d971feeb
    bl       thunk_0206ED94           @ 02068824 5a1900eb
    str      r4, [r0, #0x67c]         @ 02068828 7c4680e5
    b        loc_02068898             @ 0206882C 190000ea
    .word    0xE59F2100          @ 02068830
    .word    0xE59F3100          @ 02068834
    .word    0xE28D00E0          @ 02068838
    .word    0xE3A01C01          @ 0206883C
    .word    0xE58D4000          @ 02068840
    .word    0xEBFE71D0          @ 02068844
    .word    0xE3A09000          @ 02068848
    .word    0xEA000011          @ 0206884C
    .word    0xEB00194F          @ 02068850
    .word    0xE1A04000          @ 02068854
    .word    0xEB00194D          @ 02068858
    .word    0xE5942790          @ 0206885C
    .word    0xE59F10D8          @ 02068860
    .word    0xE58D2000          @ 02068864
    .word    0xE58D1004          @ 02068868
    .word    0xE3A02002          @ 0206886C
    .word    0xE58D2008          @ 02068870
    .word    0xE59F10C0          @ 02068874
    .word    0xE59F20C4          @ 02068878
    .word    0xE58D100C          @ 0206887C
    .word    0xE5901678          @ 02068880
    .word    0xE59F30BC          @ 02068884
    .word    0xE58D1010          @ 02068888
    .word    0xE28D00E0          @ 0206888C
    .word    0xE3A01C01          @ 02068890
    .word    0xEBFE71BC          @ 02068894
loc_02068898:
    bl       thunk_0206ED94           @ 02068898 3d1900eb
    ldr      r0, [r0, #0x5e0]         @ 0206889C e00590e5
    bl       sub_020311AC             @ 020688A0 4122ffeb
    mov      sl, #0                   @ 020688A4 00a0a0e3
    mov      r4, #6                   @ 020688A8 0640a0e3
    add      fp, sp, #0x14            @ 020688AC 14b08de2

@ ======================================================================
@ timer_020688B0  [arm]  addr=0x020688B0 size=0x9C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0203107C, timer_020688B0, timer_02006A3C
@   - Called from 1 known site(s)
@ ======================================================================
timer_020688B0:
    .arm
    bl       thunk_0206ED94           @ 020688B0 371900eb
    str      r7, [sp]                 @ 020688B4 00708de5
    str      r5, [sp, #4]             @ 020688B8 04508de5
    str      r4, [sp, #8]             @ 020688BC 08408de5
    ldr      r0, [r0, #0x5e0]         @ 020688C0 e00590e5
    mov      r1, sb                   @ 020688C4 0910a0e1
    mov      r2, r6                   @ 020688C8 0620a0e1
    mov      r3, fp                   @ 020688CC 0b30a0e1
    bl       sub_0203107C             @ 020688D0 e921ffeb
    movs     r8, r0                   @ 020688D4 0080b0e1
    beq      loc_020688F0             @ 020688D8 0400000a
    cmp      r8, #2                   @ 020688DC 020058e3
    bne      loc_020688F0             @ 020688E0 0200001a
    add      sl, sl, #1               @ 020688E4 01a08ae2
    cmp      sl, #1                   @ 020688E8 01005ae3
    blt      timer_020688B0           @ 020688EC efffffba
loc_020688F0:
    cmp      r8, #0                   @ 020688F0 000058e3
    bne      loc_0206891C             @ 020688F4 0800001a
    bl       timer_02006A3C           @ 020688F8 4f78feeb
    mov      r4, r0                   @ 020688FC 0040a0e1
    mov      r5, r1                   @ 02068900 0150a0e1
    bl       thunk_0206ED94           @ 02068904 221900eb
    ldr      r1, [pc, #0x3c]          @ 02068908 3c109fe5
    adds     r2, r4, r1               @ 0206890C 012094e0
    str      r2, [r0, #0x5f0]         @ 02068910 f02580e5
    adc      r1, r5, #0               @ 02068914 0010a5e2
    str      r1, [r0, #0x5f4]         @ 02068918 f41580e5
loc_0206891C:
    mov      r0, r8                   @ 0206891C 0800a0e1
    add      sp, sp, #0x1e0           @ 02068920 1ede8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02068924 f88fbde8
    .word    0x02169130          @ 02068928
    .word    0x02151460          @ 0206892C
    .word    0x02169110          @ 02068930
    .word    0x021514B4          @ 02068934 | ptr to string " and (%s)"
    .word    0x021514C0          @ 02068938 | ptr to string "%s = %u"
    .word    0x021514C8          @ 0206893C | ptr to string "dwc_pid"
    .word    0x02151504          @ 02068940 | ptr to string "dwc_hoststate"
    .word    0x021514D0          @ 02068944 | ptr to string "(%s = %u) and (%s = %u) and (%s != %u)"
    .word    0x021514F8          @ 02068948 | ptr to string "dwc_groupid"

@ ======================================================================
@ sub_0206894C  [thumb]  addr=0x0206894C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206894C:
    .thumb
    push     {r0, r1, r2, r4, r5, r6, r7, lr} @ 0206894C f7b5
    lsls     r7, r5, #3               @ 0206894E ef00

@ ======================================================================
@ sub_02068950  [thumb]  addr=0x02068950 size=0xE0  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02068950:
    .thumb
    lsrs     r0, r7                   @ 02068950 f840
    .hword   0xE92D              @ 02068952
    .word    0xE24DDF4A          @ 02068954
    .word    0xE5DDC140          @ 02068958
    .word    0xE1A06001          @ 0206895C
    .word    0xE1A07000          @ 02068960
    .word    0xE1A05002          @ 02068964
    .word    0xE1A04003          @ 02068968
    .word    0xE35C0003          @ 0206896C
    .word    0xE3A01C01          @ 02068970
    .word    0x1A000008          @ 02068974
    .word    0xE3A00000          @ 02068978
    .word    0xE58D0000          @ 0206897C
    .word    0xE59F3088          @ 02068980
    .word    0xE3A0C002          @ 02068984
    .word    0xE58D3004          @ 02068988
    .word    0xE28D0028          @ 0206898C
    .word    0xE59F207C          @ 02068990
    .word    0xE58DC008          @ 02068994
    .word    0xEA000003          @ 02068998
    .word    0xE59F2074          @ 0206899C
    .word    0xE59F3068          @ 020689A0
    .word    0xE28D0028          @ 020689A4
    .word    0xE58DC000          @ 020689A8
    .word    0xEBFE7176          @ 020689AC
    .word    0xE3A0105A          @ 020689B0
    .word    0xE58D1000          @ 020689B4
    .word    0xE59F005C          @ 020689B8
    .word    0xE59F205C          @ 020689BC
    .word    0xE98D0041          @ 020689C0
    .word    0xE58D500C          @ 020689C4
    .word    0xE59F0054          @ 020689C8
    .word    0xE58D5010          @ 020689CC
    .word    0xE58D0014          @ 020689D0
    .word    0xE58D4018          @ 020689D4
    .word    0xE59F0048          @ 020689D8
    .word    0xE59F3048          @ 020689DC
    .word    0xE58D001C          @ 020689E0
    .word    0xE3A00000          @ 020689E4
    .word    0xE58D0020          @ 020689E8
    .word    0xE28D4028          @ 020689EC
    .word    0xE1A00007          @ 020689F0
    .word    0xE3A01C01          @ 020689F4
    .word    0xE58D4024          @ 020689F8
    .word    0xEBFE7162          @ 020689FC
    .word    0xE1A00007          @ 02068A00
    .word    0xEBFED7FB          @ 02068A04
    .word    0xE28DDF4A          @ 02068A08
    .word    0xE8BD80F8          @ 02068A0C
    .word    0x02151504          @ 02068A10 | ptr to string "dwc_hoststate"
    .word    0x02151514          @ 02068A14 | ptr to string "(%s = %u or %s = %u)"
    .word    0x021514C0          @ 02068A18 | ptr to string "%s = %u"
    .word    0x021514C8          @ 02068A1C | ptr to string "dwc_pid"
    .word    0x0215152C          @ 02068A20 | ptr to string "%s = %d and %s != %u and maxplayers = %d and num"
    .word    0x02151594          @ 02068A24 | ptr to string "dwc_mtype"
    .word    0x021515A0          @ 02068A28 | ptr to string "dwc_suspend"
    .word    0x02151588          @ 02068A2C | ptr to string "dwc_mver"

@ ======================================================================
@ sub_02068A30  [arm]  addr=0x02068A30 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02068A98
@   - Called from 1 known site(s)
@ ======================================================================
sub_02068A30:
    .arm
    lsr      r2, r0, #0x18            @ 02068A30 202ca0e1
    lsr      r1, r0, #8               @ 02068A34 2014a0e1
    lsl      r3, r0, #8               @ 02068A38 0034a0e1
    lsl      ip, r0, #0x18            @ 02068A3C 00cca0e1
    and      r0, r1, #0xff00          @ 02068A40 ff0c01e2
    and      r2, r2, #0xff            @ 02068A44 ff2002e2
    orr      r0, r2, r0               @ 02068A48 000082e1
    and      r1, r3, #0xff0000        @ 02068A4C ff1803e2
    and      r2, ip, #0xff000000      @ 02068A50 ff240ce2
    orr      r0, r1, r0               @ 02068A54 000081e1
    orr      r1, r2, r0               @ 02068A58 001082e1
    and      r0, r1, #0xff000000      @ 02068A5C ff0401e2
    lsr      r2, r0, #0x18            @ 02068A60 202ca0e1
    and      r0, r1, #0xff0000        @ 02068A64 ff0801e2
    lsr      r0, r0, #0x10            @ 02068A68 2008a0e1
    and      r0, r0, #0xff            @ 02068A6C ff0000e2
    cmp      r2, #0xa                 @ 02068A70 0a0052e3
    moveq    r0, #1                   @ 02068A74 0100a003
    bxeq     lr                       @ 02068A78 1eff2f01
    cmp      r2, #0xac                @ 02068A7C ac0052e3
    bne      sub_02068A98             @ 02068A80 0400001a
    cmp      r0, #0x10                @ 02068A84 100050e3
    blo      sub_02068A98             @ 02068A88 0200003a
    cmp      r0, #0x1f                @ 02068A8C 1f0050e3
    movls    r0, #1                   @ 02068A90 0100a093
    bxls     lr                       @ 02068A94 1eff2f91

@ ======================================================================
@ sub_02068A98  [arm]  addr=0x02068A98 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02068A98:
    .arm
    cmp      r2, #0xc0                @ 02068A98 c00052e3
    cmpeq    r0, #0xa8                @ 02068A9C a8005003
    moveq    r0, #1                   @ 02068AA0 0100a003
    movne    r0, #0                   @ 02068AA4 0000a013
    bx       lr                       @ 02068AA8 1eff2fe1

@ ======================================================================
@ sub_02068AAC  [arm]  addr=0x02068AAC size=0x1F0  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, thunk_02031278, sub_02073974, sub_02068A30, timer_020615C8, thunk_0204721C, sub_02068D94, format_02068C9C ...
@   - Called from 2 known site(s)
@ ======================================================================
sub_02068AAC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02068AAC f0412de9
    sub      sp, sp, #0x10            @ 02068AB0 10d04de2
    mov      r7, r1                   @ 02068AB4 0170a0e1
    mov      r6, r2                   @ 02068AB8 0260a0e1
    cmp      r0, #0                   @ 02068ABC 000050e3
    mov      r5, #0                   @ 02068AC0 0050a0e3
    bne      loc_02068C08             @ 02068AC4 4f00001a
    bl       thunk_0206ED94           @ 02068AC8 b11800eb
    mov      r4, r0                   @ 02068ACC 0040a0e1
    bl       thunk_0206ED94           @ 02068AD0 af1800eb
    add      r0, r0, #0x500           @ 02068AD4 050c80e2
    ldrh     r2, [r0, #0xfa]          @ 02068AD8 ba2fd0e1
    ldr      r0, [r4, #0x678]         @ 02068ADC 780694e5
    ldrb     r1, [r6, #0x17]          @ 02068AE0 1710d6e5
    lsl      r0, r0, #0x10            @ 02068AE4 0008a0e1
    lsl      r2, r2, #0x10            @ 02068AE8 0228a0e1
    cmp      r1, #0                   @ 02068AEC 000051e3
    orr      r7, r2, r0, lsr #16      @ 02068AF0 207882e1
    beq      loc_02068B2C             @ 02068AF4 0c00000a
    bl       thunk_0206ED94           @ 02068AF8 a51800eb
    ldr      r0, [r0, #0x5e0]         @ 02068AFC e00590e5
    bl       thunk_02031278           @ 02068B00 dc21ffeb
    ldr      r1, [r6, #4]             @ 02068B04 041096e5
    cmp      r1, r0                   @ 02068B08 000051e1
    movne    r4, #1                   @ 02068B0C 0140a013
    bne      loc_02068B50             @ 02068B10 0e00001a
    ldrh     r0, [r6, #0xe]           @ 02068B14 be00d6e1
    ldr      r1, [r6, #8]             @ 02068B18 081096e5
    mov      r4, r5                   @ 02068B1C 0540a0e1
    str      r1, [r6, #0x10]          @ 02068B20 101086e5
    strh     r0, [r6, #0x14]          @ 02068B24 b401c6e1
    b        loc_02068B50             @ 02068B28 080000ea
loc_02068B2C:
    bl       sub_02073974             @ 02068B2C 902b00eb
    bl       sub_02068A30             @ 02068B30 beffffeb
    cmp      r0, #0                   @ 02068B34 000050e3
    ldrheq   r0, [r6, #0xc]           @ 02068B38 bc00d601
    ldreq    r1, [r6, #4]             @ 02068B3C 04109605
    movne    r4, #1                   @ 02068B40 0140a013
    moveq    r4, r5                   @ 02068B44 0540a001
    streq    r1, [r6, #0x10]          @ 02068B48 10108605
    strheq   r0, [r6, #0x14]          @ 02068B4C b401c601
loc_02068B50:
    cmp      r4, #0                   @ 02068B50 000054e3
    beq      loc_02068B74             @ 02068B54 0600000a
    bl       thunk_0206ED94           @ 02068B58 8d1800eb
    mov      r8, r0                   @ 02068B5C 0080a0e1
    mov      r0, #0x10000             @ 02068B60 0108a0e3
    bl       timer_020615C8           @ 02068B64 97e2ffeb
    add      r1, r8, #0x500           @ 02068B68 051c88e2
    strh     r0, [r1, #0xfa]          @ 02068B6C ba0fc1e1
    b        loc_02068BCC             @ 02068B70 150000ea
loc_02068B74:
    bl       sub_02073974             @ 02068B74 7e2b00eb
    str      r0, [sp, #8]             @ 02068B78 08008de5
    bl       thunk_0206ED94           @ 02068B7C 841800eb
    ldr      r0, [r0, #4]             @ 02068B80 040090e5
    ldr      r0, [r0]                 @ 02068B84 000090e5
    bl       thunk_0204721C           @ 02068B88 a379ffeb
    str      r0, [sp, #0xc]           @ 02068B8C 0c008de5
    add      r0, sp, #8               @ 02068B90 08008de2
    mov      r8, #2                   @ 02068B94 0280a0e3
    stm      sp, {r0, r8}             @ 02068B98 01018de8
    ldrh     r3, [r6, #0xc]           @ 02068B9C bc30d6e1
    mov      r0, #6                   @ 02068BA0 0600a0e3
    ldm      r6, {r1, r2}             @ 02068BA4 060096e8
    bl       sub_02068D94             @ 02068BA8 790000eb
    mov      r7, r0                   @ 02068BAC 0070a0e1
    bl       thunk_0206ED94           @ 02068BB0 771800eb
    cmp      r7, #0                   @ 02068BB4 000057e3
    mov      r7, #0                   @ 02068BB8 0070a0e3
    strb     r7, [r0, #0x6d9]         @ 02068BBC d976c0e5
    addne    sp, sp, #0x10            @ 02068BC0 10d08d12
    movne    r0, r8                   @ 02068BC4 0800a011
    popne    {r4, r5, r6, r7, r8, pc} @ 02068BC8 f081bd18
loc_02068BCC:
    bl       thunk_0206ED94           @ 02068BCC 701800eb
    str      r7, [r0, #0x618]         @ 02068BD0 187680e5
    bl       thunk_0206ED94           @ 02068BD4 6e1800eb
    mov      r7, #0                   @ 02068BD8 0070a0e3
    strb     r7, [r0, #0x610]         @ 02068BDC 1076c0e5
    bl       thunk_0206ED94           @ 02068BE0 6b1800eb
    strb     r7, [r0, #0x611]         @ 02068BE4 1176c0e5
    bl       thunk_0206ED94           @ 02068BE8 691800eb
    ldrh     r1, [r6, #0xc]           @ 02068BEC bc10d6e1
    add      r0, r0, #0x600           @ 02068BF0 060c80e2
    strh     r1, [r0, #0x12]          @ 02068BF4 b211c0e1
    bl       thunk_0206ED94           @ 02068BF8 651800eb
    ldr      r1, [r6, #4]             @ 02068BFC 041096e5
    str      r1, [r0, #0x614]         @ 02068C00 141680e5
    b        loc_02068C38             @ 02068C04 0b0000ea
loc_02068C08:
    bl       thunk_0206ED94           @ 02068C08 611800eb
    mov      r4, #1                   @ 02068C0C 0140a0e3
    strb     r4, [r0, #0x610]         @ 02068C10 1046c0e5
    bl       thunk_0206ED94           @ 02068C14 5e1800eb
    strb     r5, [r0, #0x611]         @ 02068C18 1156c0e5
    bl       thunk_0206ED94           @ 02068C1C 5c1800eb
    add      r0, r0, #0x600           @ 02068C20 060c80e2
    strh     r5, [r0, #0x12]          @ 02068C24 b251c0e1
    bl       thunk_0206ED94           @ 02068C28 591800eb
    str      r5, [r0, #0x614]         @ 02068C2C 145680e5
    bl       thunk_0206ED94           @ 02068C30 571800eb
    str      r7, [r0, #0x618]         @ 02068C34 187680e5
loc_02068C38:
    cmp      r4, #0                   @ 02068C38 000054e3
    beq      loc_02068C54             @ 02068C3C 0400000a
    bl       thunk_0206ED94           @ 02068C40 531800eb
    add      r0, r0, #0x610           @ 02068C44 610e80e2
    bl       format_02068C9C          @ 02068C48 130000eb
    mov      r5, r0                   @ 02068C4C 0050a0e1
    b        loc_02068C90             @ 02068C50 0e0000ea
loc_02068C54:
    bl       thunk_0206ED94           @ 02068C54 4e1800eb
    ldr      r0, [r0, #4]             @ 02068C58 040090e5
    ldr      r0, [r0]                 @ 02068C5C 000090e5
    bl       thunk_0204723C           @ 02068C60 7579ffeb
    mov      r4, r0                   @ 02068C64 0040a0e1
    bl       thunk_0206ED94           @ 02068C68 491800eb
    mov      r1, r4                   @ 02068C6C 0410a0e1
    mov      r4, #0                   @ 02068C70 0040a0e3
    add      r3, r0, #0x610           @ 02068C74 613e80e2
    mov      r0, r4                   @ 02068C78 0400a0e1
    mov      r2, r4                   @ 02068C7C 0420a0e1
    bl       sub_0206DE54             @ 02068C80 731400eb
    bl       thunk_0206ED94           @ 02068C84 421800eb
    str      r4, [r0, #0x608]         @ 02068C88 084680e5
    str      r4, [r0, #0x60c]         @ 02068C8C 0c4680e5
loc_02068C90:
    mov      r0, r5                   @ 02068C90 0500a0e1
    add      sp, sp, #0x10            @ 02068C94 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02068C98 f081bde8

@ ======================================================================
@ format_02068C9C  [arm]  addr=0x02068C9C size=0x64  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, format_02049A20, sub_02031108, sub_0206CC08
@   - Called from 1 known site(s)
@ ======================================================================
format_02068C9C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02068C9C f8402de9
    sub      sp, sp, #8               @ 02068CA0 08d04de2
    mov      r7, r0                   @ 02068CA4 0070a0e1
    ldrb     r0, [r7]                 @ 02068CA8 0000d7e5
    cmp      r0, #0                   @ 02068CAC 000050e3
    bne      loc_02068CF4             @ 02068CB0 0f00001a
    bl       thunk_0206ED94           @ 02068CB4 361800eb
    mov      r4, r0                   @ 02068CB8 0040a0e1
    mov      r1, #0                   @ 02068CBC 0010a0e3
    ldr      r0, [r7, #4]             @ 02068CC0 040097e5
    mov      r2, r1                   @ 02068CC4 0120a0e1
    bl       format_02049A20          @ 02068CC8 5483ffeb
    mov      r1, r0                   @ 02068CCC 0010a0e1
    ldrh     r2, [r7, #2]             @ 02068CD0 b220d7e1
    ldr      r0, [r4, #0x5e0]         @ 02068CD4 e00594e5
    ldr      r3, [r7, #8]             @ 02068CD8 083097e5
    bl       sub_02031108             @ 02068CDC 0921ffeb
    bl       sub_0206CC08             @ 02068CE0 c80f00eb
    cmp      r0, #0                   @ 02068CE4 000050e3
    addne    sp, sp, #8               @ 02068CE8 08d08d12
    movne    r0, #2                   @ 02068CEC 0200a013
    popne    {r3, r4, r5, r6, r7, pc} @ 02068CF0 f880bd18
loc_02068CF4:
    ldr      r5, [pc, #0x54]          @ 02068CF4 54509fe5 | func pointer
    ldr      r4, [pc, #0x54]          @ 02068CF8 54409fe5 | ptr 0x0206DE50
    mov      r6, #0                   @ 02068CFC 0060a0e3

@ ======================================================================
@ format_02068D00  [arm]  addr=0x02068D00 size=0x58  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, thunk_0204723C, format_0204AFD4, format_02068D00
@   - Called from 1 known site(s)
@ ======================================================================
format_02068D00:
    .arm
    bl       thunk_0206ED94           @ 02068D00 231800eb
    ldr      r0, [r0, #4]             @ 02068D04 040090e5
    ldr      r0, [r0]                 @ 02068D08 000090e5
    bl       thunk_0204723C           @ 02068D0C 4a79ffeb
    stm      sp, {r5, r7}             @ 02068D10 a0008de8
    ldrb     r2, [r7]                 @ 02068D14 0020d7e5
    ldr      r1, [r7, #8]             @ 02068D18 081097e5
    mov      r3, r4                   @ 02068D1C 0430a0e1
    bl       format_0204AFD4          @ 02068D20 ab88ffeb
    cmp      r0, #0                   @ 02068D24 000050e3
    addeq    sp, sp, #8               @ 02068D28 08d08d02
    popeq    {r3, r4, r5, r6, r7, pc} @ 02068D2C f880bd08
    cmp      r0, #3                   @ 02068D30 030050e3
    addne    sp, sp, #8               @ 02068D34 08d08d12
    popne    {r3, r4, r5, r6, r7, pc} @ 02068D38 f880bd18
    add      r6, r6, #1               @ 02068D3C 016086e2
    cmp      r6, #1                   @ 02068D40 010056e3
    blt      format_02068D00          @ 02068D44 edffffba
    add      sp, sp, #8               @ 02068D48 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02068D4C f880bde8
    .word    0x0206DE54          @ 02068D50 | func pointer -> sub_0206DE54
    .word    0x0206DE50          @ 02068D54

@ ======================================================================
@ sub_02068D58  [arm]  addr=0x02068D58 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020649DC, sub_0206F204
@   - Called from 1 known site(s)
@ ======================================================================
sub_02068D58:
    .arm
    push     {r3, r4, r5, lr}         @ 02068D58 38402de9
    mov      r5, r1                   @ 02068D5C 0150a0e1
    mov      r4, #1                   @ 02068D60 0140a0e3
    mov      r0, r5                   @ 02068D64 0500a0e1
    mov      r1, r4                   @ 02068D68 0410a0e1
    bl       sub_020649DC             @ 02068D6C 1aefffeb
    cmp      r0, #0                   @ 02068D70 000050e3
    moveq    r0, #0                   @ 02068D74 0000a003
    popeq    {r3, r4, r5, pc}         @ 02068D78 3880bd08
    mov      r0, r5                   @ 02068D7C 0500a0e1
    bl       sub_0206F204             @ 02068D80 1f1900eb
    cmp      r0, #0                   @ 02068D84 000050e3
    moveq    r4, #0                   @ 02068D88 0040a003
    mov      r0, r4                   @ 02068D8C 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02068D90 3880bde8

@ ======================================================================
@ sub_02068D94  [arm]  addr=0x02068D94 size=0x19C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02068D58, sub_0206F204, sub_02068F30, sub_02064638, sub_020704E4, thunk_0206ED94, sub_020381F4, sub_02060CCC ...
@   - Called from 14 known site(s)
@ ======================================================================
sub_02068D94:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02068D94 f84f2de9
    sub      sp, sp, #0x298           @ 02068D98 a6df4de2
    mov      sl, r0                   @ 02068D9C 00a0a0e1
    mov      sb, r1                   @ 02068DA0 0190a0e1
    mov      r8, r2                   @ 02068DA4 0280a0e1
    mov      r7, r3                   @ 02068DA8 0370a0e1
    ldr      r6, [sp, #0x2c0]         @ 02068DAC c0629de5
    ldr      r5, [sp, #0x2c4]         @ 02068DB0 c4529de5
    bl       sub_02068D58             @ 02068DB4 e7ffffeb
    cmp      r0, #0                   @ 02068DB8 000050e3
    beq      loc_02068E08             @ 02068DBC 1100000a
    mov      r0, sb                   @ 02068DC0 0900a0e1
    bl       sub_0206F204             @ 02068DC4 0e1900eb
    add      r4, sp, #0x204           @ 02068DC8 814f8de2
    mov      fp, r0                   @ 02068DCC 00b0a0e1
    mov      r0, r4                   @ 02068DD0 0400a0e1
    mov      r1, sl                   @ 02068DD4 0a10a0e1
    mov      r2, r6                   @ 02068DD8 0620a0e1
    mov      r3, r5                   @ 02068DDC 0530a0e1
    bl       sub_02068F30             @ 02068DE0 520000eb
    bl       sub_02064638             @ 02068DE4 13eeffeb
    mov      r2, r4                   @ 02068DE8 0420a0e1
    mov      r4, #0                   @ 02068DEC 0040a0e3
    str      r4, [sp]                 @ 02068DF0 00408de5
    ldrb     r3, [sp, #0x20d]         @ 02068DF4 0d32dde5
    ldrb     r1, [fp, #0x16]          @ 02068DF8 1610dbe5
    add      r3, r3, #0x14            @ 02068DFC 143083e2
    bl       sub_020704E4             @ 02068E00 b71d00eb
    b        loc_02068EA0             @ 02068E04 250000ea
loc_02068E08:
    bl       thunk_0206ED94           @ 02068E08 e11700eb
    ldr      r0, [r0]                 @ 02068E0C 000090e5
    mov      r1, sb                   @ 02068E10 0910a0e1
    bl       sub_020381F4             @ 02068E14 f63cffeb
    cmp      r0, #0                   @ 02068E18 000050e3
    beq      loc_02068E6C             @ 02068E1C 1200000a
    cmp      r6, #0                   @ 02068E20 000056e3
    mov      r0, #0                   @ 02068E24 0000a0e3
    cmpne    r5, #0                   @ 02068E28 00005513
    beq      loc_02068E44             @ 02068E2C 0400000a
    add      r2, sp, #4               @ 02068E30 04208de2
    mov      r0, r6                   @ 02068E34 0600a0e1
    lsl      r1, r5, #2               @ 02068E38 0511a0e1
    mov      r3, #0x200               @ 02068E3C 023ca0e3
    bl       sub_02060CCC             @ 02068E40 a1dfffeb
loc_02068E44:
    add      r4, sp, #4               @ 02068E44 04408de2
    mov      r1, #0                   @ 02068E48 0010a0e3
    strb     r1, [r4, r0]             @ 02068E4C 0010c4e7
    bl       thunk_0206ED94           @ 02068E50 cf1700eb
    ldr      r0, [r0]                 @ 02068E54 000090e5
    mov      r1, sl                   @ 02068E58 0a10a0e1
    mov      r3, r4                   @ 02068E5C 0430a0e1
    mov      r2, sb                   @ 02068E60 0920a0e1
    bl       format_02069068          @ 02068E64 7f0000eb
    b        loc_02068E9C             @ 02068E68 0b0000ea
loc_02068E6C:
    cmp      r8, #0                   @ 02068E6C 000058e3
    bne      loc_02068E84             @ 02068E70 0300001a
    mov      r0, sb                   @ 02068E74 0900a0e1
    bl       sub_0206F204             @ 02068E78 e11800eb
    ldrh     r7, [r0, #0xc]           @ 02068E7C bc70d0e1
    ldr      r8, [r0, #4]             @ 02068E80 048090e5
loc_02068E84:
    mov      r0, sl                   @ 02068E84 0a00a0e1
    mov      r1, r8                   @ 02068E88 0810a0e1
    mov      r2, r7                   @ 02068E8C 0720a0e1
    mov      r3, r6                   @ 02068E90 0630a0e1
    str      r5, [sp]                 @ 02068E94 00508de5
    bl       sub_02068FD0             @ 02068E98 4c0000eb
loc_02068E9C:
    mov      r4, r0                   @ 02068E9C 0040a0e1
loc_02068EA0:
    cmp      sl, #2                   @ 02068EA0 02005ae3
    cmpne    sl, #6                   @ 02068EA4 06005a13
    beq      loc_02068EBC             @ 02068EA8 0300000a
    add      r0, sl, #0xf8            @ 02068EAC f8008ae2
    and      r0, r0, #0xff            @ 02068EB0 ff0000e2
    cmp      r0, #1                   @ 02068EB4 010050e3
    bhi      loc_02068F24             @ 02068EB8 1900008a
loc_02068EBC:
    bl       thunk_0206ED94           @ 02068EBC b41700eb
    strb     sl, [r0, #0x6d8]         @ 02068EC0 d8a6c0e5
    bl       thunk_0206ED94           @ 02068EC4 b21700eb
    add      r0, r0, #0x600           @ 02068EC8 060c80e2
    strh     r7, [r0, #0xda]          @ 02068ECC ba7dc0e1
    bl       thunk_0206ED94           @ 02068ED0 af1700eb
    str      r8, [r0, #0x6dc]         @ 02068ED4 dc8680e5
    bl       thunk_0206ED94           @ 02068ED8 ad1700eb
    str      sb, [r0, #0x760]         @ 02068EDC 609780e5
    bl       thunk_0206ED94           @ 02068EE0 ab1700eb
    str      r5, [r0, #0x764]         @ 02068EE4 645780e5
    bl       timer_02006A3C           @ 02068EE8 d376feeb
    mov      r8, r0                   @ 02068EEC 0080a0e1
    mov      sb, r1                   @ 02068EF0 0190a0e1
    bl       thunk_0206ED94           @ 02068EF4 a61700eb
    str      r8, [r0, #0x768]         @ 02068EF8 688780e5
    cmp      r6, #0                   @ 02068EFC 000056e3
    str      sb, [r0, #0x76c]         @ 02068F00 6c9780e5
    cmpne    r5, #0                   @ 02068F04 00005513
    beq      loc_02068F24             @ 02068F08 0500000a
    bl       thunk_0206ED94           @ 02068F0C a01700eb
    mov      r1, r0                   @ 02068F10 0010a0e1
    mov      r0, r6                   @ 02068F14 0600a0e1
    add      r1, r1, #0x6e0           @ 02068F18 6e1e81e2
    lsl      r2, r5, #2               @ 02068F1C 0521a0e1
    bl       sub_02007ED8             @ 02068F20 ec7bfeeb
loc_02068F24:
    mov      r0, r4                   @ 02068F24 0400a0e1
    add      sp, sp, #0x298           @ 02068F28 a6df8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02068F2C f88fbde8

@ ======================================================================
@ sub_02068F30  [arm]  addr=0x02068F30 size=0xA0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007ED8, thunk_0206ED94
@   - Called from 2 known site(s)
@ ======================================================================
sub_02068F30:
    .arm
    push     {r4, r5, r6, lr}         @ 02068F30 70402de9
    mov      r6, r3                   @ 02068F34 0360a0e1
    cmp      r2, #0                   @ 02068F38 000052e3
    cmpne    r6, #0                   @ 02068F3C 00005613
    mov      r5, r0                   @ 02068F40 0050a0e1
    mov      r4, r1                   @ 02068F44 0140a0e1
    moveq    r6, #0                   @ 02068F48 0060a003
    beq      loc_02068F60             @ 02068F4C 0300000a
    mov      r0, r2                   @ 02068F50 0200a0e1
    add      r1, r5, #0x14            @ 02068F54 141085e2
    lsl      r2, r6, #2               @ 02068F58 0621a0e1
    bl       sub_02007ED8             @ 02068F5C dd7bfeeb
loc_02068F60:
    ldr      ip, [pc, #0x64]          @ 02068F60 64c09fe5 | ptr 0x021515AC
    lsl      r0, r6, #2               @ 02068F64 0601a0e1
    ldrb     r3, [ip]                 @ 02068F68 0030dce5
    ldrb     r2, [ip, #1]             @ 02068F6C 0120dce5
    mov      r1, #0x5a                @ 02068F70 5a10a0e3
    strb     r3, [r5]                 @ 02068F74 0030c5e5
    strb     r2, [r5, #1]             @ 02068F78 0120c5e5
    ldrb     r3, [ip, #2]             @ 02068F7C 0230dce5
    ldrb     r2, [ip, #3]             @ 02068F80 0320dce5
    strb     r3, [r5, #2]             @ 02068F84 0230c5e5
    strb     r2, [r5, #3]             @ 02068F88 0320c5e5
    ldrb     r2, [ip, #4]             @ 02068F8C 0420dce5
    strb     r2, [r5, #4]             @ 02068F90 0420c5e5
    str      r1, [r5, #4]             @ 02068F94 041085e5
    strb     r4, [r5, #8]             @ 02068F98 0840c5e5
    strb     r0, [r5, #9]             @ 02068F9C 0900c5e5
    bl       thunk_0206ED94           @ 02068FA0 7b1700eb
    add      r0, r0, #0x500           @ 02068FA4 050c80e2
    ldrh     r0, [r0, #0xd4]          @ 02068FA8 b40dd0e1
    strh     r0, [r5, #0xa]           @ 02068FAC ba00c5e1
    bl       thunk_0206ED94           @ 02068FB0 771700eb
    ldr      r0, [r0, #0x5d8]         @ 02068FB4 d80590e5
    str      r0, [r5, #0xc]           @ 02068FB8 0c0085e5
    bl       thunk_0206ED94           @ 02068FBC 741700eb
    ldr      r0, [r0, #0x678]         @ 02068FC0 780690e5
    str      r0, [r5, #0x10]          @ 02068FC4 100085e5
    pop      {r4, r5, r6, pc}         @ 02068FC8 7080bde8
    .word    0x021515AC          @ 02068FCC

@ ======================================================================
@ sub_02068FD0  [arm]  addr=0x02068FD0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02068F30
@   - Called from 1 known site(s)
@ ======================================================================
sub_02068FD0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02068FD0 f8432de9
    sub      sp, sp, #0x98            @ 02068FD4 98d04de2
    mov      r8, r2                   @ 02068FD8 0280a0e1
    mov      r2, r3                   @ 02068FDC 0320a0e1
    add      r6, sp, #4               @ 02068FE0 04608de2
    mov      r4, r0                   @ 02068FE4 0040a0e1
    mov      sb, r1                   @ 02068FE8 0190a0e1
    ldr      r3, [sp, #0xb8]          @ 02068FEC b8309de5
    mov      r0, r6                   @ 02068FF0 0600a0e1
    mov      r1, r4                   @ 02068FF4 0410a0e1
    bl       sub_02068F30             @ 02068FF8 ccffffeb
    mov      r7, #0                   @ 02068FFC 0070a0e3
    mov      r4, r7                   @ 02069000 0740a0e1

@ ======================================================================
@ format_02069004  [arm]  addr=0x02069004 size=0x64  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, format_02049A20, sub_020310B0, format_02069004
@   - Called from 1 known site(s)
@ ======================================================================
format_02069004:
    .arm
    bl       thunk_0206ED94           @ 02069004 621700eb
    mov      r5, r0                   @ 02069008 0050a0e1
    mov      r0, sb                   @ 0206900C 0900a0e1
    mov      r1, r4                   @ 02069010 0410a0e1
    mov      r2, r4                   @ 02069014 0420a0e1
    bl       format_02049A20          @ 02069018 8082ffeb
    mov      r1, r0                   @ 0206901C 0010a0e1
    ldrb     r0, [sp, #0xd]           @ 02069020 0d00dde5
    mov      r2, r8                   @ 02069024 0820a0e1
    mov      r3, r6                   @ 02069028 0630a0e1
    add      r0, r0, #0x14            @ 0206902C 140080e2
    str      r0, [sp]                 @ 02069030 00008de5
    ldr      r0, [r5, #0x5e0]         @ 02069034 e00595e5
    bl       sub_020310B0             @ 02069038 1c20ffeb
    cmp      r0, #0                   @ 0206903C 000050e3
    addeq    sp, sp, #0x98            @ 02069040 98d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02069044 f883bd08
    cmp      r0, #2                   @ 02069048 020050e3
    addne    sp, sp, #0x98            @ 0206904C 98d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02069050 f883bd18
    add      r7, r7, #1               @ 02069054 017087e2
    cmp      r7, #1                   @ 02069058 010057e3
    blt      format_02069004          @ 0206905C e8ffffba
    add      sp, sp, #0x98            @ 02069060 98d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02069064 f883bde8

@ ======================================================================
@ format_02069068  [arm]  addr=0x02069068 size=0xA0  category=format
@   - References strings: "%s%dv%s" | "GPCM"
@   - Calls: sub_02004F8C, strlen_0201E9F8, sub_02008100, sub_02038518
@   - Called from 1 known site(s)
@ ======================================================================
format_02069068:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02069068 f8432de9
    sub      sp, sp, #0x208           @ 0206906C 82df4de2
    mov      r5, r2                   @ 02069070 0250a0e1
    mov      r2, #0x5a                @ 02069074 5a20a0e3
    mov      r4, r3                   @ 02069078 0340a0e1
    str      r2, [sp]                 @ 0206907C 00208de5
    ldr      ip, [pc, #0x74]          @ 02069080 74c09fe5 | ptr 0x021515C4
    mov      r6, r1                   @ 02069084 0160a0e1
    add      r8, sp, #8               @ 02069088 08808de2
    mov      r7, r0                   @ 0206908C 0070a0e1
    ldr      r2, [pc, #0x68]          @ 02069090 68209fe5 | string "%s%dv%s"
    ldr      r3, [pc, #0x68]          @ 02069094 68309fe5 | string "GPCM"
    mov      r0, r8                   @ 02069098 0800a0e1
    mov      r1, #0x200               @ 0206909C 021ca0e3
    str      ip, [sp, #4]             @ 020690A0 04c08de5
    bl       sub_02004F8C             @ 020690A4 b86ffeeb
    add      r1, sp, #9               @ 020690A8 09108de2
    strb     r6, [r8, r0]             @ 020690AC 0060c8e7
    mov      r8, #0                   @ 020690B0 0080a0e3
    strb     r8, [r1, r0]             @ 020690B4 0080c1e7
    cmp      r4, #0                   @ 020690B8 000054e3
    add      sb, r1, r0               @ 020690BC 009081e0
    beq      loc_020690E4             @ 020690C0 0700000a
    mov      r0, r4                   @ 020690C4 0400a0e1
    bl       strlen_0201E9F8          @ 020690C8 4ad6feeb
    mov      r6, r0                   @ 020690CC 0060a0e1
    mov      r0, r4                   @ 020690D0 0400a0e1
    mov      r1, sb                   @ 020690D4 0910a0e1
    mov      r2, r6                   @ 020690D8 0620a0e1
    bl       sub_02008100             @ 020690DC 077cfeeb
    strb     r8, [sb, r6]             @ 020690E0 0680c9e7
loc_020690E4:
    add      r2, sp, #8               @ 020690E4 08208de2
    mov      r0, r7                   @ 020690E8 0700a0e1
    mov      r1, r5                   @ 020690EC 0510a0e1
    bl       sub_02038518             @ 020690F0 083dffeb
    add      sp, sp, #0x208           @ 020690F4 82df8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020690F8 f883bde8
    .word    0x021515C4          @ 020690FC
    .word    0x021515B4          @ 02069100 | ptr to string "%s%dv%s"
    .word    0x021515BC          @ 02069104 | ptr to string "GPCM"

