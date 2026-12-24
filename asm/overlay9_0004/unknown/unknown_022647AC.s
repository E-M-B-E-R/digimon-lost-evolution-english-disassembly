; unknown/unknown_022647AC.s  0x022647AC-0x022647BC  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


Sub_022647AC::
; General logic (not yet identified)
; arm at 0x022647AC, 0x10 bytes
; calls: Ov4DecryptCodeBlocks
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 022647AC 00402de9
	add      r0, pc, #4               ; 022647B0 04008fe2
	bl       Ov4DecryptCodeBlocks     ; 022647B4 ca0100eb
	ldm      sp!, {pc}                ; 022647B8 0080bde8

