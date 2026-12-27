@module arm9
@replace StageEncountersLoad 0x020B33B4 0x6C thumb ; unedited 0D6F5475
	eors r0, r6
	push.w {r4, r6, ip}
	b .loc_020B2EFC
	.word 0xE1A06000
	.word 0xE5910000
	.word 0xE59F1048
	.word 0xE3A02004
	.word 0xEBFDD4BE
	.word 0xE1B05000
	.word 0x0A000000
	.word 0xEBFF1B4E
	.word 0xE59F4034
	.word 0xE59F0034
	.word 0xE59F3028
	.word 0xE1A02005
	.word 0xE584500C
	.word 0xE2861002
	.word 0xEBFF5BAA
	.word 0xE594100C
	.word 0xE591000C
	.word 0xE0800001
	.word 0xE581000C
	.word 0xE594000C
	.word 0xE8BD8070
	.word 0x02173614
	.word 0x00004240
	.word 0x0223A7D0
	.word 0x02159B9C
