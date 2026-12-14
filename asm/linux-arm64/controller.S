	.text

	.globl	main

	.p2align	2
	.type	main,@function
main:
	.cfi_startproc
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	str	d8, [sp, #16]
	stp	x29, x30, [sp, #24]
	str	x21, [sp, #40]
	stp	x20, x19, [sp, #48]
	add	x29, sp, #24
	.cfi_def_cfa 29, 40
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 21, -24
	.cfi_offset 30, -32
	.cfi_offset 29, -40
	.cfi_offset 72, -48
	.cfi_remember_state
	cmp	w0, #4
	mov	x19, x1
	b.eq	.LBB0_6
	cmp	w0, #3
	b.eq	.LBB0_4
	cmp	w0, #2
	b.ne	.LBB0_9
	ldr	x0, [x19, #8]
	bl	is_help
	tbnz	w0, #0, .LBB0_8
	b	.LBB0_24
.LBB0_4:
	ldr	x0, [x19, #16]
	bl	is_help
	tbnz	w0, #0, .LBB0_8
	str	xzr, [sp, #8]
	mov	w20, #1
	b	.LBB0_11
.LBB0_6:
	ldr	x20, [x19, #16]
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	mov	x0, x20
	bl	strcmp
	cbnz	w0, .LBB0_17
	ldr	x0, [x19, #24]
	bl	is_help
	tbz	w0, #0, .LBB0_17
.LBB0_8:
	adrp	x0, help_text
	add	x0, x0, :lo12:help_text
	bl	puts
	b	.LBB0_30
.LBB0_9:
	cmp	w0, #2
	str	xzr, [sp, #8]
	b.le	.LBB0_24
	mov	w20, wzr
.LBB0_11:
	ldr	x0, [x19, #16]
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	bl	strcmp
	cbz	w0, .LBB0_21
	tbz	w20, #0, .LBB0_24
	ldr	x20, [x19, #16]
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	mov	x0, x20
	bl	strcmp
	movi	d8, #0000000000000000
	cbz	w0, .LBB0_23
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	x0, x20
	bl	strcmp
	cbz	w0, .LBB0_26
	add	x1, sp, #8
	mov	x0, x20
	bl	parse_percent
	tbz	w0, #0, .LBB0_36
	ldr	d8, [sp, #8]
	mov	w21, wzr
	mov	w20, #1
	mov	w1, #1
	b	.LBB0_27
.LBB0_17:
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	mov	x0, x20
	bl	strcmp
	cbnz	w0, .LBB0_24
	ldr	x0, [x19, #24]
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	bl	strcmp
	cmp	w0, #0
	cset	w20, eq
	mov	w2, w20
	tbz	w20, #0, .LBB0_22
.LBB0_19:
	movi	d0, #0000000000000000
	ldr	x0, [x19, #8]
	mov	w1, #3
	bl	control
	cbz	x0, .LBB0_31
	adrp	x8, :got:stderr
	mov	x2, x0
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	b	.LBB0_33
.LBB0_21:
	mov	w2, wzr
#if WITH_MICROPHONE
	tbnz	w20, #0, .LBB0_19
#else
	tbz	w20, #0, .LBB0_22
	adrp	x8, :got:stderr
	ldr	x8, [x8, :got_lo12:stderr]
	adrp	x0, .Lno_mic
	add	x0, x0, :lo12:.Lno_mic
	mov	w1, #(.Lno_mic_end - .Lno_mic - 1)
	b	.LBB0_25
#endif
.LBB0_22:
	adrp	x8, :got:stderr
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	ldr	x8, [x8, :got_lo12:stderr]
	mov	w1, #(.Lusage_end - .L.str.2 - 1)
	b	.LBB0_25
.LBB0_23:
	mov	w21, wzr
	mov	w20, wzr
	mov	w1, wzr
	b	.LBB0_27
.LBB0_24:
	adrp	x8, :got:stderr
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	ldr	x8, [x8, :got_lo12:stderr]
	mov	w1, #112
.LBB0_25:
	ldr	x3, [x8]
	mov	w2, #1
	bl	fwrite
	mov	w0, #2
	b	.LBB0_31
.LBB0_26:
	mov	w20, wzr
	mov	w1, #2
	mov	w21, #1
.LBB0_27:
	fmov	d0, d8
	ldr	x0, [x19, #8]
	mov	w2, wzr
	bl	control
	cbnz	x0, .LBB0_32
	cbnz	w21, .LBB0_34
	cbnz	w20, .LBB0_35
.LBB0_30:
	mov	w0, wzr
.LBB0_31:
	.cfi_def_cfa 31, 64
	ldp	x20, x19, [sp, #48]
	ldr	x21, [sp, #40]
	ldp	x29, x30, [sp, #24]
	ldr	d8, [sp, #16]
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	ret
.LBB0_32:
	.cfi_restore_state
	adrp	x8, :got:stderr
	mov	x2, x0
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
.LBB0_33:
	ldr	x8, [x8, :got_lo12:stderr]
	ldr	x0, [x8]
	bl	fprintf
	mov	w0, #1
	b	.LBB0_31
.LBB0_34:
	adrp	x8, :got:stderr
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	ldr	x8, [x8, :got_lo12:stderr]
	ldr	x2, [x19, #8]
	ldr	x0, [x8]
	bl	fprintf
	tbz	w20, #0, .LBB0_30
.LBB0_35:
	adrp	x8, :got:stderr
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	ldr	x8, [x8, :got_lo12:stderr]
	ldp	x2, x3, [x19, #8]
	ldr	x0, [x8]
	bl	fprintf
	b	.LBB0_30
.LBB0_36:
	adrp	x8, :got:stderr
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	ldr	x8, [x8, :got_lo12:stderr]
	mov	w1, #43
	b	.LBB0_25
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc

	.p2align	2
	.type	is_help,@function
is_help:
	.cfi_startproc
	ldrb	w8, [x0]
	cmp	w8, #45
	b.ne	.LBB1_3
	ldrb	w8, [x0, #1]
	cmp	w8, #104
	b.ne	.LBB1_3
	ldrb	w8, [x0, #2]
	cbz	w8, .LBB1_4
.LBB1_3:
	stp	x29, x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa 29, 16
	.cfi_offset 30, -8
	.cfi_offset 29, -16
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	bl	strcmp
	cmp	w0, #0
	cset	w0, eq
	.cfi_def_cfa 31, 16
	ldp	x29, x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore 30
	.cfi_restore 29
	ret
.LBB1_4:
	mov	w0, #1
	ret
.Lfunc_end1:
	.size	is_help, .Lfunc_end1-is_help
	.cfi_endproc

	.p2align	2
	.type	parse_percent,@function
parse_percent:
	.cfi_startproc
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	str	d8, [sp, #16]
	stp	x29, x30, [sp, #24]
	str	x25, [sp, #40]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	add	x29, sp, #24
	.cfi_def_cfa 29, 72
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 21, -24
	.cfi_offset 22, -32
	.cfi_offset 23, -40
	.cfi_offset 24, -48
	.cfi_offset 25, -56
	.cfi_offset 30, -64
	.cfi_offset 29, -72
	.cfi_offset 72, -80
	.cfi_remember_state
	ldrb	w8, [x0]
	mov	w9, #45
	mov	x19, x0
	mov	x20, x1
	cmp	w8, #43
	ccmp	w8, w9, #4, ne
	cinc	x9, x0, eq
	ldrb	w10, [x9]
	cmp	w10, #48
	b.ne	.LBB2_2
	ldrb	w9, [x9, #1]
	and	w9, w9, #0xffffffdf
	cmp	w9, #88
	cset	w21, eq
	mov	x22, x19
	cbnz	w8, .LBB2_3
	b	.LBB2_20
.LBB2_2:
	mov	w21, wzr
	mov	x22, x19
	cbz	w8, .LBB2_20
.LBB2_3:
	cmp	w8, #112
	b.eq	.LBB2_5
	cmp	w8, #80
	b.ne	.LBB2_6
.LBB2_5:
	mov	w21, wzr
.LBB2_6:
	cmp	w8, #95
	b.eq	.LBB2_22
	mov	x22, x19
	mov	x23, x19
.LBB2_8:
	add	x22, x22, #1
	add	x23, x23, #1
.LBB2_9:
	ldrb	w8, [x23]
	cmp	w8, #95
	b.ne	.LBB2_15
	ldrb	w24, [x23, #1]!
	ldurb	w25, [x23, #-2]
	bl	__ctype_b_loc
	ldr	x8, [x0]
	ldrh	w9, [x8, x25, lsl #1]
	tbz	w21, #0, .LBB2_13
	tbz	w9, #12, .LBB2_22
	ldrh	w8, [x8, x24, lsl #1]
	tbnz	w8, #12, .LBB2_9
	b	.LBB2_22
.LBB2_13:
	tbz	w9, #11, .LBB2_22
	ldrh	w8, [x8, x24, lsl #1]
	tbnz	w8, #11, .LBB2_9
	b	.LBB2_22
.LBB2_15:
	cbz	w8, .LBB2_20
	cmp	w8, #80
	b.eq	.LBB2_18
	cmp	w8, #112
	b.ne	.LBB2_19
.LBB2_18:
	mov	w21, wzr
.LBB2_19:
	strb	w8, [x22]
	b	.LBB2_8
.LBB2_20:
	add	x1, sp, #8
	mov	x0, x19
	strb	wzr, [x22]
	bl	strtod
	ldr	x8, [sp, #8]
	str	d0, [x20]
	cmp	x8, x19
	b.eq	.LBB2_22
	ldrb	w8, [x8]
	cbz	w8, .LBB2_24
.LBB2_22:
	mov	w0, wzr
.LBB2_23:
	.cfi_def_cfa 31, 96
	ldp	x20, x19, [sp, #80]
	ldr	x25, [sp, #40]
	ldp	x22, x21, [sp, #64]
	ldr	d8, [sp, #16]
	ldp	x24, x23, [sp, #48]
	ldp	x29, x30, [sp, #24]
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 25
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	ret
.LBB2_24:
	.cfi_restore_state
	fmov	d8, d0
	bl	__ctype_b_loc
	mov	x8, #4636737291354636288
	fcmp	d8, #0.0
	ldrb	w9, [x19]
	fmov	d0, x8
	ldr	x8, [x0]
	cset	w10, ge
	ldrh	w8, [x8, x9, lsl #1]
	fmov	x9, d8
	fcmp	d8, d0
	csel	w10, wzr, w10, hi
	tst	w8, #0x2000
	and	x8, x9, #0x7fffffffffffffff
	mov	x9, #9218868437227405312
	ccmp	x8, x9, #0, eq
	csel	w0, wzr, w10, ge
	b	.LBB2_23
.Lfunc_end2:
	.size	parse_percent, .Lfunc_end2-parse_percent
	.cfi_endproc

	.p2align	2
	.type	control,@function
// Open a connected UDP socket and query the bulb before dispatching the command.
control:
	.cfi_startproc
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	str	d8, [sp, #48]
	stp	x29, x30, [sp, #56]
	str	x21, [sp, #72]
	stp	x20, x19, [sp, #80]
	add	x29, sp, #56
	.cfi_def_cfa 29, 40
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 21, -24
	.cfi_offset 30, -32
	.cfi_offset 29, -40
	.cfi_offset 72, -48
	.cfi_remember_state
	mov	w8, #2
	mov	w19, w2
	mov	w20, w1
	movk	w8, #31965, lsl #16
	mov	x1, x0
	mov	w0, #2
	stp	x8, xzr, [x29, #-24]
	sub	x8, x29, #24
	fmov	d8, d0
	add	x2, x8, #4
	bl	inet_pton
	cmp	w0, #1
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	b.ne	.LBB3_12
	ldur	w8, [x29, #-20]
	add	w8, w8, #1
	cmp	w8, #2
	b.lo	.LBB3_12
	tbz	w19, #0, .LBB3_5
	mov	w0, wzr
	mov	w1, #3
	bl	fcntl
	mov	w8, w0
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	tbnz	w8, #31, .LBB3_12
	and	w8, w8, #0x3
	cmp	w8, #1
	b.eq	.LBB3_12
.LBB3_5:
	mov	w0, #2
	mov	w1, #2
	mov	w2, wzr
	bl	socket
	mov	w21, w0
	str	w0, [sp, #4]
	bl	getpid
	orr	w8, w0, #0x80000000
	stur	xzr, [sp, #20]
	stur	xzr, [sp, #12]
	str	w8, [sp, #8]
	str	wzr, [sp, #28]
	tbnz	w21, #31, .LBB3_8
	sub	x1, x29, #24
	mov	w0, w21
	mov	w2, #16
	bl	connect
	cbz	w0, .LBB3_9
	adrp	x19, .L.str.16
	add	x19, x19, :lo12:.L.str.16
	b	.LBB3_11
.LBB3_8:
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	b	.LBB3_12
.LBB3_9:
	add	x0, sp, #4
	bl	query
	cbz	x0, .LBB3_13
.LBB3_10:
	mov	x19, x0
.LBB3_11:
	ldr	w0, [sp, #4]
	bl	close
	mov	x0, x19
.LBB3_12:
	.cfi_def_cfa 31, 96
	ldp	x20, x19, [sp, #80]
	ldr	x21, [sp, #72]
	ldp	x29, x30, [sp, #56]
	ldr	d8, [sp, #48]
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	ret
.LBB3_13:
	.cfi_restore_state
	sub	w8, w20, #1
	cmp	w8, #2
	b.hs	.LBB3_17
	fcmp	d8, #0.0
	b.le	.LBB3_16
	mov	x8, #281337537757184
	movk	x8, #16623, lsl #48
	fmov	d0, x8
	mov	x8, #4636737291354636288
	fmov	d1, x8
	fmul	d0, d8, d0
	fdiv	d0, d0, d1
	bl	lround
	mov	x1, x0
	add	x0, sp, #4
	mov	w2, wzr
	mov	w3, #2
	bl	set_brightness
	cbnz	x0, .LBB3_10
.LBB3_16:
	fcmp	d8, #0.0
	add	x0, sp, #4
	mov	w2, #3
	csetm	w1, gt
	bl	set_power
	b	.LBB3_10
.LBB3_17:
	cmp	w20, #3
	b.ne	.LBB3_19
	add	x0, sp, #4
	and	w1, w19, #0x1
	bl	music
	b	.LBB3_10
.LBB3_19:
	add	x8, sp, #4
	add	x0, x8, #20
	bl	get16
	and	w8, w0, #0xffff
	adrp	x9, .L.str.18
	add	x9, x9, :lo12:.L.str.18
	ucvtf	d0, w8
	mov	x8, #4636737291354636288
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	fmov	d1, x8
	mov	x8, #281337537757184
	movk	x8, #16623, lsl #48
	fmul	d0, d0, d1
	fmov	d1, x8
	ldrh	w8, [sp, #28]
	cmp	w8, #0
	adrp	x8, .L.str.19
	add	x8, x8, :lo12:.L.str.19
	csel	x1, x8, x9, eq
	fdiv	d0, d0, d1
	bl	printf
	mov	x19, xzr
	b	.LBB3_11
.Lfunc_end3:
	.size	control, .Lfunc_end3-control
	.cfi_endproc

	.p2align	2
	.type	query,@function
// Fill the bulb record at x0. Offsets in bytes are fd 0, source 4, target 8, HSBK 16, power 24.
query:
	.cfi_startproc
	stp	x29, x30, [sp, #-32]!
	.cfi_def_cfa_offset 32
	stp	x28, x19, [sp, #16]
	mov	x29, sp
	.cfi_def_cfa 29, 32
	.cfi_offset 19, -8
	.cfi_offset 28, -16
	.cfi_offset 30, -24
	.cfi_offset 29, -32
	sub	sp, sp, #560
	sub	x1, x29, #36
	mov	w2, #36
	mov	w3, #101
	mov	w4, #1
	mov	w5, wzr
	mov	x19, x0
	bl	header
	sub	x1, x29, #36
	add	x4, sp, #12
	mov	x0, x19
	mov	w2, #36
	mov	w3, #107
	bl	exchange
	cbnz	x0, .LBB4_5
	add	x0, sp, #12
	bl	get16
	and	w8, w0, #0xffff
	cmp	w8, #88
	b.lo	.LBB4_4
	ldur	x8, [sp, #20]
	cbz	x8, .LBB4_4
	ldur	x8, [sp, #20]
	ldur	x9, [sp, #48]
	stp	x8, x9, [x19, #8]
	add	x8, sp, #12
	add	x0, x8, #46
	bl	get16
	mov	w8, w0
	mov	x0, xzr
	strh	w8, [x19, #24]
	b	.LBB4_5
.LBB4_4:
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
.LBB4_5:
	add	sp, sp, #560
	.cfi_def_cfa 31, 32
	ldp	x28, x19, [sp, #16]
	ldp	x29, x30, [sp], #32
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 28
	.cfi_restore 30
	.cfi_restore 29
	ret
.Lfunc_end4:
	.size	query, .Lfunc_end4-query
	.cfi_endproc

	.p2align	2
	.type	get16,@function
get16:
	.cfi_startproc
	ldrh	w0, [x0]
	ret
.Lfunc_end5:
	.size	get16, .Lfunc_end5-get16
	.cfi_endproc

	.p2align	2
	.type	music,@function
// Save signal handlers and restore the initial brightness and power on exit.
music:
	.cfi_startproc
	stp	x29, x30, [sp, #-64]!
	.cfi_def_cfa_offset 64
	str	x28, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	mov	x29, sp
	.cfi_def_cfa 29, 64
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 21, -24
	.cfi_offset 22, -32
	.cfi_offset 28, -48
	.cfi_offset 30, -56
	.cfi_offset 29, -64
	.cfi_remember_state
	sub	sp, sp, #464
	adrp	x8, .L__const.music.action
	add	x8, x8, :lo12:.L__const.music.action
	mov	x19, x0
	ldp	q0, q1, [x8, #96]
	ldr	q2, [x8, #128]
	mov	w21, w1
	str	wzr, [x29, #28]
	stur	q2, [x29, #-32]
	stp	q0, q1, [x29, #-64]
	ldp	q0, q1, [x8, #32]
	str	wzr, [x29, #24]
	stp	q0, q1, [x29, #-128]
	ldp	q2, q0, [x8, #64]
	stp	q2, q0, [x29, #-96]
	ldp	q1, q0, [x8]
	ldr	x8, [x8, #144]
	stur	x8, [x29, #-16]
	sub	x8, x29, #160
	orr	x0, x8, #0x8
	stp	q1, q0, [x29, #-160]
	bl	sigemptyset
	sub	x1, x29, #160
	add	x2, sp, #152
	mov	w0, #2
	bl	sigaction
	cbz	w0, .LBB6_2
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	b	.LBB6_8
.LBB6_2:
	sub	x1, x29, #160
	mov	x2, sp
	mov	w0, #15
	bl	sigaction
	cbz	w0, .LBB6_4
	adrp	x20, .L.str.25
	add	x20, x20, :lo12:.L.str.25
	b	.LBB6_7
.LBB6_4:
#if WITH_MICROPHONE
	tbnz	w21, #0, .LBB6_9
	ldr	w0, [x19]
	add	x1, x29, #28
	add	x2, x29, #24
	bl	start_microphone
	mov	x20, x0
	cbz	x0, .LBB6_10
#else
	b	.LBB6_9
#endif
.LBB6_6:
	mov	x1, sp
	mov	w0, #15
	mov	x2, xzr
	bl	sigaction
.LBB6_7:
	add	x1, sp, #152
	mov	w0, #2
	mov	x2, xzr
	bl	sigaction
	mov	x0, x20
.LBB6_8:
	add	sp, sp, #464
	.cfi_def_cfa 31, 64
	ldp	x20, x19, [sp, #48]
	ldr	x28, [sp, #16]
	ldp	x22, x21, [sp, #32]
	ldp	x29, x30, [sp], #64
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 28
	.cfi_restore 30
	.cfi_restore 29
	ret
.LBB6_9:
	.cfi_restore_state
	mov	w22, wzr
	b	.LBB6_11
.LBB6_10:
	ldr	w22, [x29, #28]
.LBB6_11:
	and	w2, w21, #0x1
	mov	x0, x19
	mov	w1, w22
	bl	follow_levels
	ldr	w8, [x29, #24]
	mov	x20, x0
	cmp	w8, #1
	b.lt	.LBB6_15
	mov	w0, w22
	bl	close
	ldr	w0, [x29, #24]
	mov	w1, #15
	bl	kill
.LBB6_13:
	ldr	w0, [x29, #24]
	mov	x1, xzr
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB6_15
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB6_13
.LBB6_15:
	add	x0, x19, #20
	bl	get16
	mov	w1, w0
	mov	x0, x19
	mov	w2, #150
	mov	w3, #254
	bl	set_brightness
	cbnz	x0, .LBB6_18
.LBB6_16:
	ldrh	w1, [x19, #24]
	mov	x0, x19
	mov	w2, #255
	bl	set_power
	cbz	x0, .LBB6_6
	adrp	x8, :got:stderr
	mov	x2, x0
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	ldr	x8, [x8, :got_lo12:stderr]
	ldr	x0, [x8]
	bl	fprintf
	b	.LBB6_6
.LBB6_18:
	adrp	x8, :got:stderr
	mov	x2, x0
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	ldr	x8, [x8, :got_lo12:stderr]
	ldr	x0, [x8]
	bl	fprintf
	b	.LBB6_16
.Lfunc_end6:
	.size	music, .Lfunc_end6-music
	.cfi_endproc

	.p2align	2
	.type	set_brightness,@function
set_brightness:
	.cfi_startproc
	stp	x29, x30, [sp, #-64]!
	.cfi_def_cfa_offset 64
	str	x28, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	mov	x29, sp
	.cfi_def_cfa 29, 64
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 21, -24
	.cfi_offset 22, -32
	.cfi_offset 28, -48
	.cfi_offset 30, -56
	.cfi_offset 29, -64
	sub	sp, sp, #576
	mov	w4, w3
	mov	w19, w2
	mov	w20, w1
	sub	x1, x29, #49
	mov	w2, #49
	mov	w3, #102
	mov	w5, #1
	mov	x21, x0
	sub	x22, x29, #49
	bl	header
	ldr	x8, [x21, #16]
	add	x0, x22, #41
	mov	w1, w20
	stur	x8, [x29, #-12]
	bl	put16
	add	x0, x22, #45
	mov	w1, w19
	bl	put32
	sub	x1, x29, #49
	add	x4, sp, #15
	mov	x0, x21
	mov	w2, #49
	mov	w3, #45
	bl	exchange
	add	sp, sp, #576
	.cfi_def_cfa 31, 64
	ldp	x20, x19, [sp, #48]
	ldr	x28, [sp, #16]
	ldp	x22, x21, [sp, #32]
	ldp	x29, x30, [sp], #64
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 28
	.cfi_restore 30
	.cfi_restore 29
	ret
.Lfunc_end7:
	.size	set_brightness, .Lfunc_end7-set_brightness
	.cfi_endproc

	.p2align	2
	.type	set_power,@function
set_power:
	.cfi_startproc
	stp	x29, x30, [sp, #-48]!
	.cfi_def_cfa_offset 48
	stp	x28, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	mov	x29, sp
	.cfi_def_cfa 29, 48
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 21, -24
	.cfi_offset 28, -32
	.cfi_offset 30, -40
	.cfi_offset 29, -48
	sub	sp, sp, #560
	mov	w4, w2
	mov	w19, w1
	sub	x1, x29, #42
	mov	w2, #42
	mov	w3, #117
	mov	w5, #1
	mov	x20, x0
	sub	x21, x29, #42
	bl	header
	add	x0, x21, #36
	mov	w1, w19
	bl	put16
	sub	x1, x29, #42
	add	x4, sp, #6
	mov	x0, x20
	mov	w2, #42
	mov	w3, #45
	bl	exchange
	add	sp, sp, #560
	.cfi_def_cfa 31, 48
	ldp	x20, x19, [sp, #32]
	ldp	x28, x21, [sp, #16]
	ldp	x29, x30, [sp], #48
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 28
	.cfi_restore 30
	.cfi_restore 29
	ret
.Lfunc_end8:
	.size	set_power, .Lfunc_end8-set_power
	.cfi_endproc

	.p2align	2
	.type	header,@function
// Build the 36-byte LIFX header in x1. The sequence is at byte 23 and type at 32.
header:
	.cfi_startproc
	stp	x29, x30, [sp, #-64]!
	.cfi_def_cfa_offset 64
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	mov	x29, sp
	.cfi_def_cfa 29, 64
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 21, -24
	.cfi_offset 22, -32
	.cfi_offset 23, -40
	.cfi_offset 24, -48
	.cfi_offset 30, -56
	.cfi_offset 29, -64
	mov	x23, x1
	mov	x24, x0
	mov	x0, x1
	mov	w1, wzr
	mov	w19, w5
	mov	w20, w4
	mov	w21, w3
	mov	x22, x2
	bl	memset
	mov	x0, x23
	mov	w1, w22
	bl	put16
	add	x0, x23, #2
	mov	w1, #5120
	bl	put16
	ldr	w1, [x24, #4]
	add	x0, x23, #4
	bl	put32
	ldr	x8, [x24, #8]
	tst	w19, #0x1
	mov	w9, #2
	csel	w9, w9, wzr, ne
	add	x0, x23, #32
	mov	w1, w21
	str	x8, [x23, #8]
	strb	w9, [x23, #22]
	strb	w20, [x23, #23]
	.cfi_def_cfa 31, 64
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x29, x30, [sp], #64
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 30
	.cfi_restore 29
	b	put16
.Lfunc_end9:
	.size	header, .Lfunc_end9-header
	.cfi_endproc

	.p2align	2
	.type	exchange,@function
// Try three sends with up to ten 100 ms polls each. Ignore unrelated replies.
exchange:
	.cfi_startproc
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	add	x29, sp, #16
	.cfi_def_cfa 29, 96
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 21, -24
	.cfi_offset 22, -32
	.cfi_offset 23, -40
	.cfi_offset 24, -48
	.cfi_offset 25, -56
	.cfi_offset 26, -64
	.cfi_offset 27, -72
	.cfi_offset 28, -80
	.cfi_offset 30, -88
	.cfi_offset 29, -96
	.cfi_remember_state
	mov	x20, x4
	mov	x22, x2
	mov	x23, x1
	mov	x24, x0
	mov	w26, wzr
	adrp	x19, .L.str.21
	add	x19, x19, :lo12:.L.str.21
	mov	w27, #1
	mov	w28, #-1610612736
	str	w3, [sp, #4]
	b	.LBB10_2
.LBB10_1:
	add	w26, w26, #1
	cmp	w26, #3
	b.eq	.LBB10_21
.LBB10_2:
	ldr	w0, [x24]
	mov	x1, x23
	mov	x2, x22
	mov	w3, wzr
	bl	send
	cmp	x0, x22
	b.ne	.LBB10_20
	mov	w21, #10
	b	.LBB10_6
.LBB10_4:
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.ne	.LBB10_19
.LBB10_5:
	subs	w21, w21, #1
	b.eq	.LBB10_1
.LBB10_6:
	ldr	w8, [x24]
	add	x0, sp, #8
	mov	w1, #1
	mov	w2, #100
	stp	w8, w27, [sp, #8]
	bl	poll
	cbz	w0, .LBB10_5
	tbnz	w0, #31, .LBB10_4
	ldr	w0, [x24]
	mov	x1, x20
	mov	w2, #512
	mov	w3, wzr
	bl	recv
	tbnz	x0, #63, .LBB10_18
	mov	x25, x0
	cmp	x0, #36
	b.lo	.LBB10_5
	mov	x0, x20
	bl	get16
	cmp	x25, w0, uxth
	b.ne	.LBB10_5
	add	x0, x20, #2
	bl	get16
	cmp	w28, w0, lsl #19
	b.ne	.LBB10_5
	ldr	w8, [x20, #4]
	ldr	w9, [x23, #4]
	cmp	w8, w9
	b.ne	.LBB10_5
	ldrb	w8, [x20, #23]
	ldrb	w9, [x23, #23]
	cmp	w8, w9
	b.ne	.LBB10_5
	add	x0, x20, #32
	bl	get16
	ldr	w9, [sp, #4]
	and	w8, w0, #0xffff
	cmp	w8, w9, uxth
	b.ne	.LBB10_5
	ldr	x8, [x23, #8]
	cbz	x8, .LBB10_17
	ldr	x8, [x20, #8]
	ldr	x9, [x23, #8]
	cmp	x8, x9
	b.ne	.LBB10_5
.LBB10_17:
	mov	x19, xzr
	b	.LBB10_20
.LBB10_18:
	adrp	x19, .L.str.23
	add	x19, x19, :lo12:.L.str.23
	b	.LBB10_20
.LBB10_19:
	adrp	x19, .L.str.22
	add	x19, x19, :lo12:.L.str.22
.LBB10_20:
	mov	x0, x19
	.cfi_def_cfa 31, 112
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #112
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 27
	.cfi_restore 28
	.cfi_restore 30
	.cfi_restore 29
	ret
.LBB10_21:
	.cfi_restore_state
	adrp	x19, .L.str.24
	add	x19, x19, :lo12:.L.str.24
	b	.LBB10_20
.Lfunc_end10:
	.size	exchange, .Lfunc_end10-exchange
	.cfi_endproc

	.p2align	2
	.type	put16,@function
put16:
	.cfi_startproc
	strh	w1, [x0]
	ret
.Lfunc_end11:
	.size	put16, .Lfunc_end11-put16
	.cfi_endproc

	.p2align	2
	.type	put32,@function
put32:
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
	mov	w19, w1
	mov	x20, x0
	bl	put16
	lsr	w1, w19, #16
	add	x0, x20, #2
	.cfi_def_cfa 31, 32
	ldp	x20, x19, [sp, #16]
	ldp	x29, x30, [sp], #32
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 30
	.cfi_restore 29
	b	put16
.Lfunc_end12:
	.size	put32, .Lfunc_end12-put32
	.cfi_endproc

	.p2align	2
	.type	stop_music,@function
stop_music:
	.cfi_startproc
	adrp	x8, stopping
	mov	w9, #1
	str	w9, [x8, :lo12:stopping]
	ret
.Lfunc_end13:
	.size	stop_music, .Lfunc_end13-stop_music
	.cfi_endproc

	.p2align	2
#if WITH_MICROPHONE
	.type	start_microphone,@function
// Spawn the adjacent helper and read its stdout through a pipe.
start_microphone:
	.cfi_startproc
	stp	x29, x30, [sp, #-64]!
	.cfi_def_cfa_offset 64
	str	x28, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	mov	x29, sp
	.cfi_def_cfa 29, 64
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 21, -24
	.cfi_offset 22, -32
	.cfi_offset 28, -48
	.cfi_offset 30, -56
	.cfi_offset 29, -64
	.cfi_remember_state
	sub	sp, sp, #1, lsl #12
	sub	sp, sp, #96
	mov	x19, x1
	mov	w21, w0
	add	x0, sp, #96
	mov	w1, #4096
	mov	x20, x2
	bl	executable_path
	tbz	w0, #0, .LBB14_4
	add	x0, sp, #96
	mov	w1, #47
	add	x22, sp, #96
	bl	strrchr
	cbz	x0, .LBB14_5
	sub	x8, x22, x0
	add	x8, x8, #1, lsl #12
	cmp	x8, #17
	b.hs	.LBB14_6
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	b	.LBB14_17
.LBB14_4:
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	b	.LBB14_17
.LBB14_5:
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	b	.LBB14_17
.LBB14_6:
	adrp	x8, .L.str.31
	add	x8, x8, :lo12:.L.str.31
	strb	wzr, [x0, #16]
	ldr	q0, [x8]
	str	q0, [x0]
	add	x0, x29, #24
	bl	pipe
	cbz	w0, .LBB14_8
	adrp	x0, .L.str.32
	add	x0, x0, :lo12:.L.str.32
	b	.LBB14_17
.LBB14_8:
	add	x0, sp, #16
	bl	posix_spawn_file_actions_init
	cbz	w0, .LBB14_10
	ldr	w0, [x29, #28]
	bl	close
	adrp	x20, .L.str.33
	add	x20, x20, :lo12:.L.str.33
	b	.LBB14_16
.LBB14_10:
	add	x0, sp, #16
	mov	w1, w21
	bl	posix_spawn_file_actions_addclose
	cbnz	w0, .LBB14_14
	ldr	w1, [x29, #24]
	add	x0, sp, #16
	bl	posix_spawn_file_actions_addclose
	cbnz	w0, .LBB14_14
	ldr	w1, [x29, #28]
	add	x0, sp, #16
	mov	w2, #1
	bl	posix_spawn_file_actions_adddup2
	cbnz	w0, .LBB14_14
	ldr	w1, [x29, #28]
	add	x0, sp, #16
	bl	posix_spawn_file_actions_addclose
	cbz	w0, .LBB14_19
.LBB14_14:
	adrp	x20, .L.str.33
	add	x20, x20, :lo12:.L.str.33
.LBB14_15:
	add	x0, sp, #16
	bl	posix_spawn_file_actions_destroy
	ldr	w0, [x29, #28]
	bl	close
	cbz	x20, .LBB14_18
.LBB14_16:
	ldr	w0, [x29, #24]
	bl	close
	mov	x0, x20
.LBB14_17:
	add	sp, sp, #1, lsl #12
	add	sp, sp, #96
	.cfi_def_cfa 31, 64
	ldp	x20, x19, [sp, #48]
	ldr	x28, [sp, #16]
	ldp	x22, x21, [sp, #32]
	ldp	x29, x30, [sp], #64
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 28
	.cfi_restore 30
	.cfi_restore 29
	ret
.LBB14_18:
	.cfi_restore_state
	ldr	w8, [x29, #24]
	mov	x0, xzr
	str	w8, [x19]
	b	.LBB14_17
.LBB14_19:
	adrp	x8, :got:environ
	add	x9, sp, #96
	add	x1, sp, #96
	ldr	x8, [x8, :got_lo12:environ]
	add	x2, sp, #16
	mov	x4, sp
	mov	x0, x20
	mov	x3, xzr
	stp	x9, xzr, [sp]
	ldr	x5, [x8]
	bl	posix_spawn
	cmp	w0, #0
	adrp	x8, .L.str.34
	add	x8, x8, :lo12:.L.str.34
	csel	x20, xzr, x8, eq
	b	.LBB14_15
.Lfunc_end14:
	.size	start_microphone, .Lfunc_end14-start_microphone
	.cfi_endproc

	.section	.text.unlikely.,"ax",@progbits
#endif

	.p2align	2
	.type	follow_levels,@function
// Use the newest complete little-endian level and ignore small changes.
follow_levels:
	.cfi_startproc
	sub	sp, sp, #384
	.cfi_def_cfa_offset 384
	stp	x29, x30, [sp, #288]
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	add	x29, sp, #288
	.cfi_def_cfa 29, 96
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 21, -24
	.cfi_offset 22, -32
	.cfi_offset 23, -40
	.cfi_offset 24, -48
	.cfi_offset 25, -56
	.cfi_offset 26, -64
	.cfi_offset 27, -72
	.cfi_offset 28, -80
	.cfi_offset 30, -88
	.cfi_offset 29, -96
	.cfi_remember_state
	adrp	x8, :got:stderr
	mov	w19, w2
	mov	w20, w1
	ldr	x8, [x8, :got_lo12:stderr]
	mov	x21, x0
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	mov	w1, #76
	mov	w2, #1
	ldr	x3, [x8]
	mov	w26, #1
	bl	fwrite
	adrp	x27, stopping
	ldr	w8, [x27, :lo12:stopping]
	cbz	w8, .LBB15_3
.LBB15_1:
	mov	x22, xzr
.LBB15_2:
	mov	x0, x22
	.cfi_def_cfa 31, 384
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	ldp	x29, x30, [sp, #288]
	add	sp, sp, #384
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 27
	.cfi_restore 28
	.cfi_restore 30
	.cfi_restore 29
	ret
.LBB15_3:
	.cfi_restore_state
	str	w19, [sp, #12]
	mov	w23, #2
	mov	w28, #-1
	mov	w19, #-1
	b	.LBB15_6
.LBB15_4:
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.ne	.LBB15_23
.LBB15_5:
	ldr	w8, [x27, :lo12:stopping]
	cbnz	w8, .LBB15_1
.LBB15_6:
	sub	x0, x29, #16
	mov	w1, #1
	mov	w2, #100
	stp	w20, w26, [x29, #-16]
	bl	poll
	ldr	w8, [x27, :lo12:stopping]
	cbnz	w8, .LBB15_1
	cbz	w0, .LBB15_5
	tbnz	w0, #31, .LBB15_4
	add	x1, sp, #16
	mov	w0, w20
	mov	w2, #256
	bl	read
	tbnz	x0, #63, .LBB15_19
	cbz	x0, .LBB15_22
	mov	w24, #-1
	add	x8, sp, #16
.LBB15_12:
	ldrb	w9, [x8], #1
	cmp	w28, #0
	orr	w10, w28, w9, lsl #8
	csinv	w28, w9, wzr, mi
	csel	w24, w24, w10, mi
	subs	x0, x0, #1
	b.ne	.LBB15_12
	tbnz	w24, #31, .LBB15_5
	tbnz	w19, #31, .LBB15_16
	subs	w8, w24, w19
	cneg	w8, w8, mi
	cmp	w8, #328
	b.lo	.LBB15_5
.LBB15_16:
	mov	x0, x21
	mov	w1, w24
	mov	w2, #150
	mov	w3, w23
	add	w25, w23, #1
	bl	set_brightness
	cbnz	x0, .LBB15_20
	tbz	w19, #31, .LBB15_20
	mov	x0, x21
	mov	w1, #65535
	mov	w2, w25
	add	w23, w23, #2
	bl	set_power
	b	.LBB15_21
.LBB15_19:
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB15_5
	b	.LBB15_24
.LBB15_20:
	mov	w23, w25
.LBB15_21:
	cmp	x0, #0
	csel	w19, w24, w19, eq
	csel	x22, x22, x0, eq
	cbz	x0, .LBB15_5
	b	.LBB15_2
.LBB15_22:
	cmp	w28, #0
	ldr	w9, [sp, #12]
	cset	w8, mi
	tst	w9, w8
	adrp	x8, .L.str.38
	add	x8, x8, :lo12:.L.str.38
	csel	x22, xzr, x8, ne
	b	.LBB15_2
.LBB15_23:
	adrp	x22, .L.str.36
	add	x22, x22, :lo12:.L.str.36
	b	.LBB15_2
.LBB15_24:
	adrp	x22, .L.str.37
	add	x22, x22, :lo12:.L.str.37
	b	.LBB15_2
.Lfunc_end15:
	.size	follow_levels, .Lfunc_end15-follow_levels
	.cfi_endproc
	.type	.L.str,@object

	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"music"
	.size	.L.str, 6
	.type	help_text,@object

	.section	.rodata,"a",@progbits
help_text:
#include "../help.inc"
	.size	help_text, .-help_text
	.type	.L.str.1,@object

	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"--levels-stdin"
	.size	.L.str.1, 15
	.type	.L.str.2,@object
.L.str.2:
#if WITH_MICROPHONE
	.asciz	"Usage: lifx-control <IP> music [--levels-stdin]\nTry 'lifx-control --help' for details.\n"
#else
	.asciz	"Usage: lifx-control <IP> music --levels-stdin\nTry 'lifx-control --help' for details.\n"
#endif
.Lusage_end:
#if !WITH_MICROPHONE
.Lno_mic:
	.asciz	"Use music --levels-stdin or rebuild with make WITH_MICROPHONE=1.\n"
.Lno_mic_end:
#endif
	.type	.L.str.3,@object
.L.str.3:
	.asciz	"Usage: lifx-control <IPv4 address> <brightness 0-100|poweroff|get|music>\nTry 'lifx-control --help' for details.\n"
	.size	.L.str.3, 113
	.type	.L.str.4,@object
.L.str.4:
	.asciz	"get"
	.size	.L.str.4, 4
	.type	.L.str.5,@object
.L.str.5:
	.asciz	"poweroff"
	.size	.L.str.5, 9
	.type	.L.str.6,@object
.L.str.6:
	.asciz	"Brightness must be a number from 0 to 100.\n"
	.size	.L.str.6, 44
	.type	.L.str.7,@object
.L.str.7:
	.asciz	"Music mode failed: %s.\n"
	.size	.L.str.7, 24
	.type	.L.str.8,@object
.L.str.8:
	.asciz	"Failed: %s. Check the IP, bulb power, and local network access.\n"
	.size	.L.str.8, 65
	.type	.L.str.9,@object
.L.str.9:
	.asciz	"Bulb %s acknowledged power off.\n"
	.size	.L.str.9, 33
	.type	.L.str.10,@object
.L.str.10:
	.asciz	"Bulb %s acknowledged brightness %s%%.\n"
	.size	.L.str.10, 39
	.type	.L.str.12,@object
.L.str.12:
	.asciz	"--help"
	.size	.L.str.12, 7
	.type	.L.str.13,@object
.L.str.13:
	.asciz	"InvalidIPv4Address"
	.size	.L.str.13, 19
	.type	.L.str.14,@object
.L.str.14:
	.asciz	"StdinNotReadable"
	.size	.L.str.14, 17
	.type	.L.str.15,@object
.L.str.15:
	.asciz	"SocketFailed"
	.size	.L.str.15, 13
	.type	.L.str.16,@object
.L.str.16:
	.asciz	"ConnectFailed"
	.size	.L.str.16, 14
	.type	.L.str.17,@object
.L.str.17:
	.asciz	"Brightness: %.2f%%\nPower: %s\n"
	.size	.L.str.17, 30
	.type	.L.str.18,@object
.L.str.18:
	.asciz	"on"
	.size	.L.str.18, 3
	.type	.L.str.19,@object
.L.str.19:
	.asciz	"off"
	.size	.L.str.19, 4
	.type	empty_target,@object

	.section	.rodata,"a",@progbits
empty_target:
	.zero	8
	.size	empty_target, 8
	.type	.L.str.20,@object

	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.20:
	.asciz	"InvalidLightState"
	.size	.L.str.20, 18
	.type	.L.str.21,@object
.L.str.21:
	.asciz	"SendFailed"
	.size	.L.str.21, 11
	.type	.L.str.22,@object
.L.str.22:
	.asciz	"PollFailed"
	.size	.L.str.22, 11
	.type	.L.str.23,@object
.L.str.23:
	.asciz	"ReceiveFailed"
	.size	.L.str.23, 14
	.type	.L.str.24,@object
.L.str.24:
	.asciz	"BulbTimedOut"
	.size	.L.str.24, 13
	.type	.L__const.music.action,@object

	.section	.data.rel.ro,"aw",@progbits

	.p2align	3, 0x0
.L__const.music.action:
	.xword	stop_music
	.zero	128
	.word	0
	.zero	4
	.xword	0
	.size	.L__const.music.action, 152
	.type	.L.str.25,@object

	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.25:
	.asciz	"SignalSetupFailed"
	.size	.L.str.25, 18
	.type	.L.str.26,@object
.L.str.26:
	.asciz	"Could not restore brightness: %s\n"
	.size	.L.str.26, 34
	.type	.L.str.27,@object
.L.str.27:
	.asciz	"Could not restore power: %s\n"
	.size	.L.str.27, 29
	.type	stopping,@object
	.local	stopping
	.comm	stopping,4,4
	.type	.L.str.28,@object
.L.str.28:
	.asciz	"ExecutablePathUnavailable"
	.size	.L.str.28, 26
	.type	.L.str.29,@object
.L.str.29:
	.asciz	"HelperPathMissing"
	.size	.L.str.29, 18
	.type	.L.str.30,@object
.L.str.30:
	.asciz	"ExecutablePathTooLong"
	.size	.L.str.30, 22
	.type	.L.str.31,@object
.L.str.31:
	.asciz	"/lifx-microphone"
	.size	.L.str.31, 17
	.type	.L.str.32,@object
.L.str.32:
	.asciz	"PipeFailed"
	.size	.L.str.32, 11
	.type	.L.str.33,@object
.L.str.33:
	.asciz	"SpawnFailed"
	.size	.L.str.33, 12
	.type	.L.str.34,@object
.L.str.34:
	.asciz	"MicrophoneHelperMissing"
	.size	.L.str.34, 24
	.type	.L.str.35,@object
.L.str.35:
	.asciz	"Music mode: listening to volume; press Ctrl+C to stop and restore the bulb.\n"
	.size	.L.str.35, 77
	.type	.L.str.36,@object
.L.str.36:
	.asciz	"AudioPollFailed"
	.size	.L.str.36, 16
	.type	.L.str.37,@object
.L.str.37:
	.asciz	"AudioReadFailed"
	.size	.L.str.37, 16
	.type	.L.str.38,@object
.L.str.38:
	.asciz	"MicrophoneStopped"
	.size	.L.str.38, 18

	.section	".note.GNU-stack","",@progbits
