; unknown/unknown_022659E0.s  0x022659E0-0x022659F0  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


Sub_022659E0::
; General logic (not yet identified)
; arm at 0x022659E0, 0x10 bytes
; calls: Ov4DecryptCodeBlocks
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 022659E0 00402de9
	add      r0, pc, #4               ; 022659E4 04008fe2
	bl       Ov4DecryptCodeBlocks     ; 022659E8 3dfdffeb
	ldm      sp!, {pc}                ; 022659EC 0080bde8

