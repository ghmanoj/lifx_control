	.section	__TEXT,__text,regular,pure_instructions

	.globl	_main

	.p2align	2
_main:
	.cfi_startproc
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x1
	cmp	w0, #4
	b.eq	LBB0_6
	mov	x20, x0
	cmp	w0, #3
	b.eq	LBB0_4
	cmp	w20, #2
	b.ne	LBB0_10
	ldr	x0, [x19, #8]
	bl	_is_help
	tbnz	w0, #0, LBB0_8
	b	LBB0_18
LBB0_4:
	ldr	x0, [x19, #16]
	bl	_is_help
	tbnz	w0, #0, LBB0_8
	str	xzr, [sp, #24]
	b	LBB0_11
LBB0_6:
	ldr	x20, [x19, #16]
	adrp	x1, l_.str@PAGE
	add	x1, x1, l_.str@PAGEOFF
	mov	x0, x20
	bl	_strcmp
	cbnz	w0, LBB0_17
	ldr	x0, [x19, #24]
	bl	_is_help
	cbz	w0, LBB0_17
LBB0_8:
	adrp	x0, _help_text@PAGE
	add	x0, x0, _help_text@PAGEOFF
	bl	_puts
LBB0_9:
	mov	w0, #0
	b	LBB0_20
LBB0_10:
	str	xzr, [sp, #24]
	b.le	LBB0_18
LBB0_11:
	ldr	x21, [x19, #16]
	adrp	x1, l_.str@PAGE
	add	x1, x1, l_.str@PAGEOFF
	mov	x0, x21
	bl	_strcmp
	cmp	w20, #3
	cbz	w0, LBB0_21
	b.ne	LBB0_18
	adrp	x1, l_.str.4@PAGE
	add	x1, x1, l_.str.4@PAGEOFF
	mov	x0, x21
	bl	_strcmp
	cbz	w0, LBB0_25
	adrp	x1, l_.str.5@PAGE
	add	x1, x1, l_.str.5@PAGEOFF
	mov	x0, x21
	bl	_strcmp
	cbz	w0, LBB0_32
	add	x1, sp, #24
	mov	x0, x21
	bl	_parse_percent
	cbz	w0, LBB0_35
	mov	w21, #0
	mov	w2, #0
	mov	w20, #1
	ldr	d0, [sp, #24]
	mov	w1, #1
	b	LBB0_27
LBB0_17:
	adrp	x1, l_.str@PAGE
	add	x1, x1, l_.str@PAGEOFF
	mov	x0, x20
	bl	_strcmp
	cbz	w0, LBB0_23
LBB0_18:
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x1, [x8]
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
LBB0_19:
	bl	_fputs
	mov	w0, #2
LBB0_20:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret
LBB0_21:
	b.ne	LBB0_24
#if !WITH_MICROPHONE
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x1, [x8]
	adrp	x0, Lno_mic@PAGE
	add	x0, x0, Lno_mic@PAGEOFF
	b	LBB0_19
#endif
	mov	w20, #0
	mov	w2, #0
	mov	w1, #3
	movi	d0, #0000000000000000
	mov	w21, #1
	b	LBB0_27
LBB0_23:
	ldr	x0, [x19, #24]
	adrp	x1, l_.str.1@PAGE
	add	x1, x1, l_.str.1@PAGEOFF
	bl	_strcmp
	cbz	w0, LBB0_26
LBB0_24:
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x1, [x8]
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	b	LBB0_19
LBB0_25:
	mov	w21, #0
	mov	w20, #0
	mov	w1, #0
	mov	w2, #0
	movi	d0, #0000000000000000
	b	LBB0_27
LBB0_26:
	mov	w20, #0
	mov	w1, #3
	movi	d0, #0000000000000000
	mov	w21, #1
	mov	w2, #1
LBB0_27:
	ldr	x0, [x19, #8]
	bl	_control
	cbz	x0, LBB0_30
	cbz	w21, LBB0_33
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x8, [x8]
	str	x0, [sp]
	adrp	x1, l_.str.7@PAGE
	add	x1, x1, l_.str.7@PAGEOFF
	b	LBB0_34
LBB0_30:
	cbz	w20, LBB0_9
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x0, [x8]
	ldp	x8, x9, [x19, #8]
	stp	x8, x9, [sp]
	adrp	x1, l_.str.10@PAGE
	add	x1, x1, l_.str.10@PAGEOFF
	b	LBB0_37
LBB0_32:
	ldr	x0, [x19, #8]
	movi	d0, #0000000000000000
	mov	w1, #2
	mov	w2, #0
	bl	_control
	cbz	x0, LBB0_36
LBB0_33:
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x8, [x8]
	str	x0, [sp]
	adrp	x1, l_.str.8@PAGE
	add	x1, x1, l_.str.8@PAGEOFF
LBB0_34:
	mov	x0, x8
	bl	_fprintf
	mov	w0, #1
	b	LBB0_20
LBB0_35:
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x1, [x8]
	adrp	x0, l_.str.6@PAGE
	add	x0, x0, l_.str.6@PAGEOFF
	b	LBB0_19
LBB0_36:
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x0, [x8]
	ldr	x8, [x19, #8]
	str	x8, [sp]
	adrp	x1, l_.str.9@PAGE
	add	x1, x1, l_.str.9@PAGEOFF
LBB0_37:
	bl	_fprintf
	b	LBB0_9
	.cfi_endproc

	.p2align	2
_is_help:
	.cfi_startproc
	ldrb	w8, [x0]
	cmp	w8, #45
	b.ne	LBB1_3
	ldrb	w8, [x0, #1]
	cmp	w8, #104
	b.ne	LBB1_3
	ldrb	w8, [x0, #2]
	cbz	w8, LBB1_4
LBB1_3:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x1, l_.str.12@PAGE
	add	x1, x1, l_.str.12@PAGEOFF
	bl	_strcmp
	cmp	w0, #0
	cset	w0, eq
	ldp	x29, x30, [sp], #16
	ret
LBB1_4:
	mov	w0, #1
	ret
	.cfi_endproc

	.p2align	2
_parse_percent:
	.cfi_startproc
	sub	sp, sp, #96
	stp	d9, d8, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	mov	x20, x1
	mov	x19, x0
	ldrb	w8, [x0]
	cmp	w8, #43
	mov	w9, #45
	ccmp	w8, w9, #4, ne
	cinc	x9, x0, eq
	ldrb	w10, [x9]
	cmp	w10, #48
	b.ne	LBB2_2
	ldrb	w9, [x9, #1]
	and	w9, w9, #0xffffffdf
	cmp	w9, #88
	cset	w22, eq
	mov	x23, x19
	cbnz	w8, LBB2_3
	b	LBB2_19
LBB2_2:
	mov	w22, #0
	mov	x23, x19
	cbz	w8, LBB2_19
LBB2_3:
	cmp	w8, #112
	b.eq	LBB2_5
	cmp	w8, #80
	b.ne	LBB2_6
LBB2_5:
	mov	w22, #0
LBB2_6:
	cmp	w8, #95
	b.eq	LBB2_22
	mov	x23, x19
	mov	x24, x19
LBB2_8:
	add	x23, x23, #1
	b	LBB2_10
LBB2_9:
	sub	w8, w0, #48
	sub	w9, w21, #48
	cmp	w8, #9
	ccmp	w9, #10, #2, ls
	b.hs	LBB2_22
LBB2_10:
	ldrb	w8, [x24, #1]!
	cmp	w8, #95
	b.ne	LBB2_14
	ldurb	w0, [x24, #-1]
	ldrb	w21, [x24, #1]
	tbz	w22, #0, LBB2_9
	bl	_isxdigit
	cbz	w0, LBB2_23
	mov	x0, x21
	bl	_isxdigit
	cbnz	w0, LBB2_10
	b	LBB2_23
LBB2_14:
	cbz	w8, LBB2_19
	cmp	w8, #80
	b.eq	LBB2_17
	cmp	w8, #112
	b.ne	LBB2_18
LBB2_17:
	mov	w22, #0
LBB2_18:
	strb	w8, [x23]
	b	LBB2_8
LBB2_19:
	strb	wzr, [x23]
	add	x1, sp, #8
	mov	x0, x19
	bl	_strtod
	str	d0, [x20]
	ldr	x8, [sp, #8]
	cmp	x8, x19
	b.eq	LBB2_22
	ldrb	w8, [x8]
	cbnz	w8, LBB2_22
	fmov	d8, d0
	ldrb	w0, [x19]
	bl	_isspace
	cbz	w0, LBB2_24
LBB2_22:
	mov	w0, #0
LBB2_23:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #96
	ret
LBB2_24:
	fmov	x8, d8
	ands	x9, x8, #0x7fffffffffffffff
	cset	w10, eq
	sub	x11, x8, #1
	mov	x12, #4503599627370495
	cmp	x11, x12
	csinc	w10, w10, wzr, hs
	mov	x11, #-4503599627370496
	add	x9, x9, x11
	lsr	x9, x9, #53
	cmp	x9, #1023
	ccmp	x8, #0, #8, lo
	csinc	w8, w10, wzr, lt
	mov	x9, #4636737291354636288
	fmov	d0, x9
	fcmp	d8, d0
	csel	w0, wzr, w8, hi
	b	LBB2_23
	.cfi_endproc

	.p2align	2
// Open a connected UDP socket and query the bulb before dispatching the command.
_control:
	.cfi_startproc
	sub	sp, sp, #144
	stp	d9, d8, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	mov	x19, x2
	fmov	d8, d0
	mov	x20, x1
	mov	x1, x0
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	adrp	x8, l___const.control.address@PAGE
	add	x8, x8, l___const.control.address@PAGEOFF
	ldr	q0, [x8]
	str	q0, [sp, #48]
	add	x8, sp, #48
	orr	x2, x8, #0x4
	mov	w0, #2
	bl	_inet_pton
	ldr	w8, [sp, #52]
	add	w8, w8, #1
	cmp	w0, #1
	ccmp	w8, #2, #0, eq
	b.hs	LBB3_2
	adrp	x0, l_.str.13@PAGE
	add	x0, x0, l_.str.13@PAGEOFF
	b	LBB3_12
LBB3_2:
	cbz	w19, LBB3_5
	mov	w0, #0
	mov	w1, #3
	bl	_fcntl
	mov	x8, x0
	adrp	x0, l_.str.14@PAGE
	add	x0, x0, l_.str.14@PAGEOFF
	tbnz	w8, #31, LBB3_12
	and	w8, w8, #0x3
	cmp	w8, #1
	b.eq	LBB3_12
LBB3_5:
	mov	w0, #2
	mov	w1, #2
	mov	w2, #0
	bl	_socket
	mov	x21, x0
	str	w0, [sp, #20]
	bl	_getpid
	orr	w8, w0, #0x80000000
	str	w8, [sp, #24]
	stur	xzr, [sp, #36]
	stur	xzr, [sp, #28]
	strh	wzr, [sp, #44]
	tbnz	w21, #31, LBB3_8
	add	x1, sp, #48
	mov	x0, x21
	mov	w2, #16
	bl	_connect
	cbz	w0, LBB3_9
	adrp	x19, l_.str.16@PAGE
	add	x19, x19, l_.str.16@PAGEOFF
	b	LBB3_11
LBB3_8:
	adrp	x0, l_.str.15@PAGE
	add	x0, x0, l_.str.15@PAGEOFF
	b	LBB3_12
LBB3_9:
	add	x0, sp, #20
	bl	_query
	cbz	x0, LBB3_14
LBB3_10:
	mov	x19, x0
LBB3_11:
	ldr	w0, [sp, #20]
	bl	_close
	mov	x0, x19
LBB3_12:
	ldur	x8, [x29, #-56]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB3_21
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #144
	ret
LBB3_14:
	sub	w8, w20, #1
	cmp	w8, #2
	b.hs	LBB3_18
	fcmp	d8, #0.0
	b.le	LBB3_17
	mov	x8, #281337537757184
	movk	x8, #16623, lsl #48
	fmov	d0, x8
	fmul	d0, d8, d0
	mov	x8, #4636737291354636288
	fmov	d1, x8
	fdiv	d0, d0, d1
	fcvtas	x8, d0
	add	x0, sp, #20
	and	w1, w8, #0xffff
	mov	w2, #0
	mov	w3, #2
	bl	_set_brightness
	cbnz	x0, LBB3_10
LBB3_17:
	fcmp	d8, #0.0
	mov	w8, #65535
	csel	w1, w8, wzr, gt
	add	x0, sp, #20
	mov	w2, #3
	bl	_set_power
	b	LBB3_10
LBB3_18:
	cmp	w20, #3
	b.ne	LBB3_20
	add	x0, sp, #20
	mov	x1, x19
	bl	_music
	b	LBB3_10
LBB3_20:
	add	x8, sp, #20
	add	x0, x8, #20
	bl	_get16
	ucvtf	d0, w0
	mov	x8, #4636737291354636288
	fmov	d1, x8
	fmul	d0, d0, d1
	mov	x8, #281337537757184
	movk	x8, #16623, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	ldrh	w8, [sp, #44]
	adrp	x9, l_.str.18@PAGE
	add	x9, x9, l_.str.18@PAGEOFF
	adrp	x10, l_.str.19@PAGE
	add	x10, x10, l_.str.19@PAGEOFF
	cmp	w8, #0
	csel	x8, x10, x9, eq
	str	x8, [sp, #8]
	str	d0, [sp]
	adrp	x0, l_.str.17@PAGE
	add	x0, x0, l_.str.17@PAGEOFF
	bl	_printf
	mov	x19, #0
	b	LBB3_11
LBB3_21:
	bl	___stack_chk_fail
	.cfi_endproc

	.p2align	2
// Fill the bulb record at x0. Offsets in bytes are fd 0, source 4, target 8, HSBK 16, power 24.
_query:
	.cfi_startproc
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	sub	sp, sp, #560
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	sub	x1, x29, #60
	mov	w2, #36
	mov	w3, #101
	mov	w4, #1
	mov	w5, #0
	bl	_header
	sub	x1, x29, #60
	add	x4, sp, #4
	mov	x0, x19
	mov	w2, #36
	mov	w3, #107
	bl	_exchange
	cbnz	x0, LBB4_5
	add	x0, sp, #4
	bl	_get16
	cmp	w0, #88
	b.lo	LBB4_4
	ldur	x8, [sp, #12]
	cbz	x8, LBB4_4
	ldur	x8, [sp, #12]
	ldur	x9, [sp, #40]
	stp	x8, x9, [x19, #8]
	add	x8, sp, #4
	add	x0, x8, #46
	bl	_get16
	mov	x8, x0
	mov	x0, #0
	strh	w8, [x19, #24]
	b	LBB4_5
LBB4_4:
	adrp	x0, l_.str.20@PAGE
	add	x0, x0, l_.str.20@PAGEOFF
LBB4_5:
	ldur	x8, [x29, #-24]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB4_7
	add	sp, sp, #560
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
LBB4_7:
	bl	___stack_chk_fail
	.cfi_endproc

	.p2align	2
_get16:
	.cfi_startproc
	ldrh	w0, [x0]
	ret
	.cfi_endproc

	.p2align	2
// Save signal handlers and restore the initial brightness and power on exit.
_music:
	.cfi_startproc
	sub	sp, sp, #128
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x21, x1
	mov	x19, x0
	stur	xzr, [x29, #-40]
	adrp	x8, l___const.music.action@PAGE
	add	x8, x8, l___const.music.action@PAGEOFF
	ldr	q0, [x8]
	str	q0, [sp, #48]
	str	wzr, [sp, #56]
	add	x1, sp, #48
	add	x2, sp, #32
	mov	w0, #2
	bl	_sigaction
	cbz	w0, LBB6_2
	adrp	x0, l_.str.25@PAGE
	add	x0, x0, l_.str.25@PAGEOFF
	b	LBB6_18
LBB6_2:
	add	x1, sp, #48
	add	x2, sp, #16
	mov	w0, #15
	bl	_sigaction
	cbz	w0, LBB6_4
	adrp	x20, l_.str.25@PAGE
	add	x20, x20, l_.str.25@PAGEOFF
	b	LBB6_17
LBB6_4:
#if WITH_MICROPHONE
	tbz	w21, #0, LBB6_6
#endif
	mov	w22, #0
	b	LBB6_8
#if WITH_MICROPHONE
LBB6_6:
	ldr	w0, [x19]
	sub	x1, x29, #36
	sub	x2, x29, #40
	bl	_start_microphone
	mov	x20, x0
	cbnz	x0, LBB6_16
	ldur	w22, [x29, #-36]
#endif
LBB6_8:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_follow_levels
	mov	x20, x0
	ldur	w8, [x29, #-40]
	cmp	w8, #1
	b.lt	LBB6_12
	mov	x0, x22
	bl	_close
	ldur	w0, [x29, #-40]
	mov	w1, #15
	bl	_kill
LBB6_10:
	ldur	w0, [x29, #-40]
	mov	x1, #0
	mov	w2, #0
	bl	_waitpid
	tbz	w0, #31, LBB6_12
	bl	___error
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	LBB6_10
LBB6_12:
	add	x0, x19, #20
	bl	_get16
	mov	x1, x0
	mov	x0, x19
	mov	w2, #150
	mov	w3, #254
	bl	_set_brightness
	adrp	x21, ___stderrp@GOTPAGE
	ldr	x21, [x21, ___stderrp@GOTPAGEOFF]
	cbz	x0, LBB6_14
	ldr	x8, [x21]
	str	x0, [sp]
	adrp	x1, l_.str.26@PAGE
	add	x1, x1, l_.str.26@PAGEOFF
	mov	x0, x8
	bl	_fprintf
LBB6_14:
	ldrh	w1, [x19, #24]
	mov	x0, x19
	mov	w2, #255
	bl	_set_power
	cbz	x0, LBB6_16
	ldr	x8, [x21]
	str	x0, [sp]
	adrp	x1, l_.str.27@PAGE
	add	x1, x1, l_.str.27@PAGEOFF
	mov	x0, x8
	bl	_fprintf
LBB6_16:
	add	x1, sp, #16
	mov	w0, #15
	mov	x2, #0
	bl	_sigaction
LBB6_17:
	add	x1, sp, #32
	mov	w0, #2
	mov	x2, #0
	bl	_sigaction
	mov	x0, x20
LBB6_18:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	add	sp, sp, #128
	ret
	.cfi_endproc

	.p2align	2
_set_brightness:
	.cfi_startproc
	stp	x28, x27, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	sub	sp, sp, #576
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w27, -56
	.cfi_offset w28, -64
	mov	x4, x3
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	sub	x22, x29, #105
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	sub	x1, x29, #105
	mov	w2, #49
	mov	w3, #102
	mov	w5, #1
	bl	_header
	ldr	x8, [x21, #16]
	stur	x8, [x22, #37]
	add	x0, x22, #41
	mov	x1, x20
	bl	_put16
	add	x0, x22, #45
	mov	x1, x19
	bl	_put32
	sub	x1, x29, #105
	add	x4, sp, #7
	mov	x0, x21
	mov	w2, #49
	mov	w3, #45
	bl	_exchange
	ldur	x8, [x29, #-56]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB7_2
	add	sp, sp, #576
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x28, x27, [sp], #64
	ret
LBB7_2:
	bl	___stack_chk_fail
	.cfi_endproc

	.p2align	2
_set_power:
	.cfi_startproc
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	sub	sp, sp, #576
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x4, x2
	mov	x19, x1
	mov	x20, x0
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	sub	x21, x29, #82
	sub	x1, x29, #82
	mov	w2, #42
	mov	w3, #117
	mov	w5, #1
	bl	_header
	add	x0, x21, #36
	mov	x1, x19
	bl	_put16
	sub	x1, x29, #82
	add	x4, sp, #14
	mov	x0, x20
	mov	w2, #42
	mov	w3, #45
	bl	_exchange
	ldur	x8, [x29, #-40]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB8_2
	add	sp, sp, #576
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
LBB8_2:
	bl	___stack_chk_fail
	.cfi_endproc

	.p2align	2
// Build the 36-byte LIFX header in x1. The sequence is at byte 23 and type at 32.
_header:
	.cfi_startproc
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x5
	mov	x20, x4
	mov	x21, x3
	mov	x22, x2
	mov	x23, x1
	mov	x24, x0
	mov	x0, x1
	mov	x1, x2
	bl	_bzero
	and	w1, w22, #0xffff
	mov	x0, x23
	bl	_put16
	add	x0, x23, #2
	mov	w1, #5120
	bl	_put16
	ldr	w1, [x24, #4]
	add	x0, x23, #4
	bl	_put32
	ldr	x8, [x24, #8]
	str	x8, [x23, #8]
	mov	w8, #2
	cmp	w19, #0
	csel	w8, w8, wzr, ne
	strb	w8, [x23, #22]
	strb	w20, [x23, #23]
	add	x0, x23, #32
	mov	x1, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	_put16
	.cfi_endproc

	.p2align	2
// Try three sends with up to ten 100 ms polls each. Ignore unrelated replies.
_exchange:
	.cfi_startproc
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x20, x4
	str	w3, [sp, #4]
	mov	x22, x2
	mov	x23, x1
	mov	x24, x0
	mov	w26, #0
	adrp	x19, l_.str.21@PAGE
	add	x19, x19, l_.str.21@PAGEOFF
	mov	w27, #1
	mov	w28, #5120
	b	LBB10_2
LBB10_1:
	add	w26, w26, #1
	cmp	w26, #3
	b.eq	LBB10_21
LBB10_2:
	ldr	w0, [x24]
	mov	x1, x23
	mov	x2, x22
	mov	w3, #0
	bl	_send
	cmp	x0, x22
	b.ne	LBB10_20
	mov	w21, #10
	b	LBB10_6
LBB10_4:
	bl	___error
	ldr	w8, [x0]
	cmp	w8, #4
	b.ne	LBB10_19
LBB10_5:
	subs	w21, w21, #1
	b.eq	LBB10_1
LBB10_6:
	ldr	w8, [x24]
	stp	w8, w27, [sp, #8]
	add	x0, sp, #8
	mov	w1, #1
	mov	w2, #100
	bl	_poll
	cbz	w0, LBB10_5
	tbnz	w0, #31, LBB10_4
	ldr	w0, [x24]
	mov	x1, x20
	mov	w2, #512
	mov	w3, #0
	bl	_recv
	tbnz	x0, #63, LBB10_18
	mov	x25, x0
	cmp	x0, #36
	b.lo	LBB10_5
	mov	x0, x20
	bl	_get16
	cmp	x25, w0, uxtw
	b.ne	LBB10_5
	add	x0, x20, #2
	bl	_get16
	and	w8, w0, #0x1fff
	cmp	w8, w28
	b.ne	LBB10_5
	ldr	w8, [x20, #4]
	ldr	w9, [x23, #4]
	cmp	w8, w9
	b.ne	LBB10_5
	ldrb	w8, [x20, #23]
	ldrb	w9, [x23, #23]
	cmp	w8, w9
	b.ne	LBB10_5
	add	x0, x20, #32
	bl	_get16
	ldr	w8, [sp, #4]
	cmp	w0, w8
	b.ne	LBB10_5
	ldr	x8, [x23, #8]
	cbz	x8, LBB10_17
	ldr	x8, [x20, #8]
	ldr	x9, [x23, #8]
	cmp	x8, x9
	b.ne	LBB10_5
LBB10_17:
	mov	x19, #0
	b	LBB10_20
LBB10_18:
	adrp	x19, l_.str.23@PAGE
	add	x19, x19, l_.str.23@PAGEOFF
	b	LBB10_20
LBB10_19:
	adrp	x19, l_.str.22@PAGE
	add	x19, x19, l_.str.22@PAGEOFF
LBB10_20:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	ret
LBB10_21:
	adrp	x19, l_.str.24@PAGE
	add	x19, x19, l_.str.24@PAGEOFF
	b	LBB10_20
	.cfi_endproc

	.p2align	2
_put16:
	.cfi_startproc
	strh	w1, [x0]
	ret
	.cfi_endproc

	.p2align	2
_put32:
	.cfi_startproc
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x1
	mov	x20, x0
	and	w1, w1, #0xffff
	bl	_put16
	lsr	w1, w19, #16
	add	x0, x20, #2
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	_put16
	.cfi_endproc

	.p2align	2
_stop_music:
	.cfi_startproc
	mov	w8, #1
	adrp	x9, _stopping@PAGE
	str	w8, [x9, _stopping@PAGEOFF]
	ret
	.cfi_endproc

	.p2align	2
#if WITH_MICROPHONE
// Spawn the adjacent helper and read its stdout through a pipe.
_start_microphone:
	.cfi_startproc
	stp	x28, x27, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	w9, #4144
	adrp	x16, ___chkstk_darwin@GOTPAGE
	ldr	x16, [x16, ___chkstk_darwin@GOTPAGEOFF]
	blr	x16
	sub	sp, sp, #1, lsl #12
	sub	sp, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w27, -56
	.cfi_offset w28, -64
	mov	x20, x2
	mov	x19, x1
	mov	x21, x0
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	add	x0, sp, #40
	mov	w1, #4096
	bl	_executable_path
	cbz	w0, LBB14_4
	add	x22, sp, #40
	add	x0, sp, #40
	mov	w1, #47
	bl	_strrchr
	cbz	x0, LBB14_5
	sub	x8, x22, x0
	add	x8, x8, #1, lsl #12
	cmp	x8, #17
	b.hs	LBB14_6
	adrp	x0, l_.str.30@PAGE
	add	x0, x0, l_.str.30@PAGEOFF
	b	LBB14_17
LBB14_4:
	adrp	x0, l_.str.28@PAGE
	add	x0, x0, l_.str.28@PAGEOFF
	b	LBB14_17
LBB14_5:
	adrp	x0, l_.str.29@PAGE
	add	x0, x0, l_.str.29@PAGEOFF
	b	LBB14_17
LBB14_6:
	strb	wzr, [x0, #16]
	adrp	x8, l_.str.31@PAGE
	add	x8, x8, l_.str.31@PAGEOFF
	ldr	q0, [x8]
	str	q0, [x0]
	add	x0, sp, #32
	bl	_pipe
	cbz	w0, LBB14_8
	adrp	x0, l_.str.32@PAGE
	add	x0, x0, l_.str.32@PAGEOFF
	b	LBB14_17
LBB14_8:
	add	x0, sp, #8
	bl	_posix_spawn_file_actions_init
	cbz	w0, LBB14_10
	ldr	w0, [sp, #36]
	bl	_close
	adrp	x20, l_.str.33@PAGE
	add	x20, x20, l_.str.33@PAGEOFF
	b	LBB14_16
LBB14_10:
	add	x0, sp, #8
	mov	x1, x21
	bl	_posix_spawn_file_actions_addclose
	cbnz	w0, LBB14_14
	ldr	w1, [sp, #32]
	add	x0, sp, #8
	bl	_posix_spawn_file_actions_addclose
	cbnz	w0, LBB14_14
	ldr	w1, [sp, #36]
	add	x0, sp, #8
	mov	w2, #1
	bl	_posix_spawn_file_actions_adddup2
	cbnz	w0, LBB14_14
	ldr	w1, [sp, #36]
	add	x0, sp, #8
	bl	_posix_spawn_file_actions_addclose
	cbz	w0, LBB14_20
LBB14_14:
	adrp	x20, l_.str.33@PAGE
	add	x20, x20, l_.str.33@PAGEOFF
LBB14_15:
	add	x0, sp, #8
	bl	_posix_spawn_file_actions_destroy
	ldr	w0, [sp, #36]
	bl	_close
	cbz	x20, LBB14_19
LBB14_16:
	ldr	w0, [sp, #32]
	bl	_close
	mov	x0, x20
LBB14_17:
	ldur	x8, [x29, #-56]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB14_21
	add	sp, sp, #1, lsl #12
	add	sp, sp, #48
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x28, x27, [sp], #64
	ret
LBB14_19:
	mov	x0, #0
	ldr	w8, [sp, #32]
	str	w8, [x19]
	b	LBB14_17
LBB14_20:
	add	x8, sp, #40
	stp	x8, xzr, [sp, #16]
	adrp	x8, _environ@GOTPAGE
	ldr	x8, [x8, _environ@GOTPAGEOFF]
	ldr	x5, [x8]
	add	x1, sp, #40
	add	x2, sp, #8
	add	x4, sp, #16
	mov	x0, x20
	mov	x3, #0
	bl	_posix_spawn
	adrp	x8, l_.str.34@PAGE
	add	x8, x8, l_.str.34@PAGEOFF
	cmp	w0, #0
	csel	x20, xzr, x8, eq
	b	LBB14_15
LBB14_21:
	bl	___stack_chk_fail
	.cfi_endproc
#endif

	.p2align	2
// Use the newest complete little-endian level and ignore small changes.
_follow_levels:
	.cfi_startproc
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x19, x2
	mov	x21, x1
	mov	x20, x0
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x1, [x8]
	adrp	x0, l_.str.35@PAGE
	add	x0, x0, l_.str.35@PAGEOFF
	bl	_fputs
	adrp	x23, _stopping@PAGE
	ldr	w8, [x23, _stopping@PAGEOFF]
	cbz	w8, LBB15_4
LBB15_1:
	mov	x20, #0
LBB15_2:
	ldur	x8, [x29, #-96]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB15_26
	mov	x0, x20
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	ret
LBB15_4:
	str	x20, [sp, #16]
	str	w19, [sp, #12]
	mov	w22, #2
	mov	w25, #-1
	mov	w24, #1
	add	x26, sp, #32
	mov	w28, #-1
	b	LBB15_7
LBB15_5:
	bl	___error
	ldr	w8, [x0]
	cmp	w8, #4
	b.ne	LBB15_25
LBB15_6:
	ldr	w8, [x23, _stopping@PAGEOFF]
	cbnz	w8, LBB15_1
LBB15_7:
	stp	w21, w24, [sp, #24]
	add	x0, sp, #24
	mov	w1, #1
	mov	w2, #100
	bl	_poll
	ldr	w8, [x23, _stopping@PAGEOFF]
	cbnz	w8, LBB15_1
	cbz	w0, LBB15_6
	tbnz	w0, #31, LBB15_5
	add	x1, sp, #32
	mov	x0, x21
	mov	w2, #256
	bl	_read
	tbnz	x0, #63, LBB15_22
	cbz	x0, LBB15_24
	mov	x8, #0
	mov	w19, #-1
LBB15_13:
	ldrb	w9, [x26, x8]
	orr	w10, w25, w9, lsl #8
	cmp	w25, #0
	csel	w19, w19, w10, lt
	csinv	w25, w9, wzr, lt
	add	x8, x8, #1
	cmp	x0, x8
	b.ne	LBB15_13
	tbnz	w19, #31, LBB15_6
	tbnz	w28, #31, LBB15_17
	subs	w8, w19, w28
	cneg	w8, w8, mi
	cmp	w8, #328
	b.lo	LBB15_6
LBB15_17:
	add	w27, w22, #1
	and	w1, w19, #0xffff
	and	w3, w22, #0xff
	ldr	x0, [sp, #16]
	mov	w2, #150
	bl	_set_brightness
	cbnz	x0, LBB15_20
	tbz	w28, #31, LBB15_20
	add	w22, w22, #2
	and	w2, w27, #0xff
	ldr	x0, [sp, #16]
	mov	w1, #65535
	bl	_set_power
	mov	x27, x22
LBB15_20:
	cmp	x0, #0
	csel	x20, x20, x0, eq
	csel	w28, w19, w28, eq
	cbnz	x0, LBB15_2
	mov	x22, x27
	b	LBB15_6
LBB15_22:
	bl	___error
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	LBB15_6
	adrp	x20, l_.str.37@PAGE
	add	x20, x20, l_.str.37@PAGEOFF
	b	LBB15_2
LBB15_24:
	cmp	w25, #0
	cset	w8, lt
	adrp	x9, l_.str.38@PAGE
	add	x9, x9, l_.str.38@PAGEOFF
	ldr	w10, [sp, #12]
	tst	w10, w8
	csel	x20, xzr, x9, ne
	b	LBB15_2
LBB15_25:
	adrp	x20, l_.str.36@PAGE
	add	x20, x20, l_.str.36@PAGEOFF
	b	LBB15_2
LBB15_26:
	bl	___stack_chk_fail
	.cfi_endproc

	.section	__TEXT,__cstring,cstring_literals
l_.str:
	.asciz	"music"

	.section	__TEXT,__const
_help_text:
#include "../help.inc"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1:
	.asciz	"--levels-stdin"
l_.str.2:
#if WITH_MICROPHONE
	.asciz	"Usage: lifx-control <IP> music [--levels-stdin]\nTry 'lifx-control --help' for details.\n"
#else
	.asciz	"Usage: lifx-control <IP> music --levels-stdin\nTry 'lifx-control --help' for details.\n"
#endif
#if !WITH_MICROPHONE
Lno_mic:
	.asciz	"Use music --levels-stdin or rebuild with make WITH_MICROPHONE=1.\n"
Lno_mic_end:
#endif
l_.str.3:
	.asciz	"Usage: lifx-control <IPv4 address> <brightness 0-100|poweroff|get|music>\nTry 'lifx-control --help' for details.\n"
l_.str.4:
	.asciz	"get"
l_.str.5:
	.asciz	"poweroff"
l_.str.6:
	.asciz	"Brightness must be a number from 0 to 100.\n"
l_.str.7:
	.asciz	"Music mode failed: %s.\n"
l_.str.8:
	.asciz	"Failed: %s. Check the IP, bulb power, and local network access.\n"
l_.str.9:
	.asciz	"Bulb %s acknowledged power off.\n"
l_.str.10:
	.asciz	"Bulb %s acknowledged brightness %s%%.\n"
l_.str.12:
	.asciz	"--help"

	.section	__TEXT,__literal16,16byte_literals

	.p2align	2, 0x0
l___const.control.address:
	.byte	0
	.byte	2
	.short	31965
	.space	4
	.space	8

	.section	__TEXT,__cstring,cstring_literals
l_.str.13:
	.asciz	"InvalidIPv4Address"
l_.str.14:
	.asciz	"StdinNotReadable"
l_.str.15:
	.asciz	"SocketFailed"
l_.str.16:
	.asciz	"ConnectFailed"
l_.str.17:
	.asciz	"Brightness: %.2f%%\nPower: %s\n"
l_.str.18:
	.asciz	"on"
l_.str.19:
	.asciz	"off"

	.section	__TEXT,__const
_empty_target:
	.space	8

	.section	__TEXT,__cstring,cstring_literals
l_.str.20:
	.asciz	"InvalidLightState"
l_.str.21:
	.asciz	"SendFailed"
l_.str.22:
	.asciz	"PollFailed"
l_.str.23:
	.asciz	"ReceiveFailed"
l_.str.24:
	.asciz	"BulbTimedOut"

	.section	__DATA,__const

	.p2align	3, 0x0
l___const.music.action:
	.quad	_stop_music
	.long	0
	.long	0

	.section	__TEXT,__cstring,cstring_literals
l_.str.25:
	.asciz	"SignalSetupFailed"
l_.str.26:
	.asciz	"Could not restore brightness: %s\n"
l_.str.27:
	.asciz	"Could not restore power: %s\n"
.zerofill __DATA,__bss,_stopping,4,2
l_.str.28:
	.asciz	"ExecutablePathUnavailable"
l_.str.29:
	.asciz	"HelperPathMissing"
l_.str.30:
	.asciz	"ExecutablePathTooLong"
l_.str.31:
	.asciz	"/lifx-microphone"
l_.str.32:
	.asciz	"PipeFailed"
l_.str.33:
	.asciz	"SpawnFailed"
l_.str.34:
	.asciz	"MicrophoneHelperMissing"
l_.str.35:
	.asciz	"Music mode: listening to volume; press Ctrl+C to stop and restore the bulb.\n"
l_.str.36:
	.asciz	"AudioPollFailed"
l_.str.37:
	.asciz	"AudioReadFailed"
l_.str.38:
	.asciz	"MicrophoneStopped"
.subsections_via_symbols
