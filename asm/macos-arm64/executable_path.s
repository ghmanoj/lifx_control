	.section	__TEXT,__text,regular,pure_instructions

	.globl	_executable_path

	.p2align	2
_executable_path:
	.cfi_startproc
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	mov	w8, #4096
	cmp	x1, #1, lsl #12
	csel	x20, x1, x8, lo
	bl	_getpid
	mov	x1, x19
	mov	x2, x20
	bl	_proc_pidpath
	cmp	w0, #0
	cset	w0, gt
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	.cfi_endproc
.subsections_via_symbols
