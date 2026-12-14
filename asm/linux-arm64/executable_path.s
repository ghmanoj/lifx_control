	.text

	.globl	executable_path

	.p2align	2
	.type	executable_path,@function
executable_path:
	.cfi_startproc
	stp	x29, x30, [sp, #-32]!
	.cfi_def_cfa_offset 32
	stp	x20, x19, [sp, #16]
	mov	x29, sp
	.cfi_def_cfa 29, 32
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 30, -24
	.cfi_offset 29, -32
	mov	x20, x1
	mov	x19, x0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	mov	x1, x19
	mov	x2, x20
	bl	readlink
	cmn	x0, #1
	ccmp	x0, x20, #2, gt
	cset	w8, lo
	cmp	w8, #1
	b.ne	.LBB0_2
	strb	wzr, [x19, x0]
.LBB0_2:
	mov	w0, w8
	.cfi_def_cfa 31, 32
	ldp	x20, x19, [sp, #16]
	ldp	x29, x30, [sp], #32
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 30
	.cfi_restore 29
	ret
.Lfunc_end0:
	.size	executable_path, .Lfunc_end0-executable_path
	.cfi_endproc
	.type	.L.str,@object

	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"/proc/self/exe"
	.size	.L.str, 15

	.section	".note.GNU-stack","",@progbits
