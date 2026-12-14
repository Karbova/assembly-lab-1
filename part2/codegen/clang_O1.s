	.text
	.intel_syntax noprefix
	.file	"reference.c"
	.globl	solve_c                         # -- Begin function solve_c
	.p2align	4, 0x90
	.type	solve_c,@function
solve_c:                                # @solve_c
	.cfi_startproc
# %bb.0:
	push	rbp
	.cfi_def_cfa_offset 16
	push	r15
	.cfi_def_cfa_offset 24
	push	r14
	.cfi_def_cfa_offset 32
	push	r13
	.cfi_def_cfa_offset 40
	push	r12
	.cfi_def_cfa_offset 48
	push	rbx
	.cfi_def_cfa_offset 56
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	.cfi_offset rbx, -56
	.cfi_offset r12, -48
	.cfi_offset r13, -40
	.cfi_offset r14, -32
	.cfi_offset r15, -24
	.cfi_offset rbp, -16
	test	rsi, rsi
	je	.LBB0_2
# %bb.1:
	cmp	dword ptr [rsi], 11
	jne	.LBB0_2
# %bb.3:
	mov	r12, qword ptr [rsi + 8]
	cmp	qword ptr [rsi + 24], r12
	jae	.LBB0_2
# %bb.4:
	mov	r13, qword ptr [rsi + 16]
	cmp	qword ptr [rsi + 32], r13
	jae	.LBB0_2
# %bb.5:
	mov	rbx, rdi
	movabs	rax, 4611686018427387903
	xor	edx, edx
	div	r13
	cmp	r12, rax
	jbe	.LBB0_7
# %bb.6:
	mov	rax, rbx
	mov	dword ptr [rbx], 2
	xorps	xmm0, xmm0
	movups	xmmword ptr [rbx + 4], xmm0
	mov	dword ptr [rbx + 20], 0
	jmp	.LBB0_22
.LBB0_2:
	mov	dword ptr [rdi], 3
	xorps	xmm0, xmm0
	movups	xmmword ptr [rdi + 4], xmm0
	mov	dword ptr [rdi + 20], 0
	mov	rax, rdi
.LBB0_22:
	add	rsp, 56
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	r12
	.cfi_def_cfa_offset 40
	pop	r13
	.cfi_def_cfa_offset 32
	pop	r14
	.cfi_def_cfa_offset 24
	pop	r15
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
.LBB0_7:
	.cfi_def_cfa_offset 112
	dec	r13
	dec	r12
	je	.LBB0_9
# %bb.8:
	test	r13, r13
	je	.LBB0_9
# %bb.11:
	cmp	qword ptr [rsi + 40], 0
	mov	rax, rbx
	je	.LBB0_15
# %bb.12:
	cmp	qword ptr [rsi + 48], 0
	je	.LBB0_15
# %bb.13:
	cmp	qword ptr [rsi + 8], 0
	je	.LBB0_14
# %bb.23:
	mov	qword ptr [rsp + 16], r13       # 8-byte Spill
	mov	qword ptr [rsp + 24], r12       # 8-byte Spill
	mov	qword ptr [rsp + 32], rax       # 8-byte Spill
	xor	ecx, ecx
	xor	r13d, r13d
	xor	eax, eax
	mov	qword ptr [rsp + 8], rax        # 8-byte Spill
	jmp	.LBB0_24
.LBB0_39:                               #   in Loop: Header=BB0_24 Depth=1
	inc	rcx
	cmp	rcx, qword ptr [rsi + 8]
	jae	.LBB0_16
.LBB0_24:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_26 Depth 2
                                        #       Child Loop BB0_33 Depth 3
	cmp	rcx, qword ptr [rsi + 24]
	je	.LBB0_39
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=1
	xor	eax, eax
	mov	qword ptr [rsp + 48], rcx       # 8-byte Spill
	jmp	.LBB0_26
	.p2align	4, 0x90
.LBB0_38:                               #   in Loop: Header=BB0_26 Depth=2
	mov	rdx, qword ptr [rsp + 40]       # 8-byte Reload
	lea	rax, [rdx + 1]
	test	rdx, rdx
	jne	.LBB0_39
.LBB0_26:                               #   Parent Loop BB0_24 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_33 Depth 3
	test	rax, rax
	je	.LBB0_27
# %bb.28:                               #   in Loop: Header=BB0_26 Depth=2
	mov	rbx, qword ptr [rsi + 32]
	inc	rbx
	test	rax, rax
	je	.LBB0_30
.LBB0_31:                               #   in Loop: Header=BB0_26 Depth=2
	mov	r12, qword ptr [rsi + 32]
	not	r12
	add	r12, qword ptr [rsi + 16]
	jmp	.LBB0_32
	.p2align	4, 0x90
.LBB0_27:                               #   in Loop: Header=BB0_26 Depth=2
	xor	ebx, ebx
	test	rax, rax
	jne	.LBB0_31
.LBB0_30:                               #   in Loop: Header=BB0_26 Depth=2
	mov	r12, qword ptr [rsi + 32]
.LBB0_32:                               #   in Loop: Header=BB0_26 Depth=2
	mov	qword ptr [rsp + 40], rax       # 8-byte Spill
	test	r12, r12
	jne	.LBB0_33
	jmp	.LBB0_38
	.p2align	4, 0x90
.LBB0_36:                               #   in Loop: Header=BB0_33 Depth=3
	xor	r13d, r13d
.LBB0_37:                               #   in Loop: Header=BB0_33 Depth=3
	add	rbx, rbp
	sub	r12, rbp
	mov	rcx, qword ptr [rsp + 48]       # 8-byte Reload
	je	.LBB0_38
.LBB0_33:                               #   Parent Loop BB0_24 Depth=1
                                        #     Parent Loop BB0_26 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	mov	ebp, 4096
	sub	rbp, r13
	cmp	rbp, r12
	cmovae	rbp, r12
	mov	r14, qword ptr [rsp + 8]        # 8-byte Reload
	lea	rdi, [4*r14]
	add	rdi, qword ptr [rsi + 48]
	mov	rax, qword ptr [rsi + 16]
	imul	rax, rcx
	shl	rax, 2
	add	rax, qword ptr [rsi + 40]
	mov	r15, rsi
	lea	rsi, [rax + 4*rbx]
	lea	rdx, [4*rbp]
	call	memmove@PLT
	mov	rsi, r15
	add	r14, rbp
	mov	qword ptr [rsp + 8], r14        # 8-byte Spill
	add	r13, rbp
	cmp	r13, 4096
	jne	.LBB0_37
# %bb.34:                               #   in Loop: Header=BB0_33 Depth=3
	mov	rax, qword ptr [rsi + 56]
	test	rax, rax
	je	.LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_33 Depth=3
	mov	rsi, qword ptr [r15 + 64]
	mov	rdi, qword ptr [rsp + 8]        # 8-byte Reload
	call	rax
	mov	rsi, r15
	jmp	.LBB0_36
.LBB0_9:
	mov	rax, qword ptr [rsi + 56]
	test	rax, rax
	je	.LBB0_21
# %bb.10:
	mov	rsi, qword ptr [rsi + 64]
	xor	edi, edi
.LBB0_20:
	call	rax
	jmp	.LBB0_21
.LBB0_15:
	xorps	xmm0, xmm0
	movups	xmmword ptr [rax], xmm0
	mov	qword ptr [rax + 16], 0
	mov	dword ptr [rax], 3
	jmp	.LBB0_22
.LBB0_16:
	test	r13, r13
	sete	al
	mov	rbx, qword ptr [rsp + 32]       # 8-byte Reload
	mov	r12, qword ptr [rsp + 24]       # 8-byte Reload
	mov	r13, qword ptr [rsp + 16]       # 8-byte Reload
	jmp	.LBB0_17
.LBB0_14:
	mov	al, 1
	xor	ecx, ecx
	mov	qword ptr [rsp + 8], rcx        # 8-byte Spill
.LBB0_17:
	test	al, al
	jne	.LBB0_21
# %bb.18:
	mov	rax, qword ptr [rsi + 56]
	test	rax, rax
	je	.LBB0_21
# %bb.19:
	mov	rsi, qword ptr [rsi + 64]
	mov	rdi, qword ptr [rsp + 8]        # 8-byte Reload
	jmp	.LBB0_20
.LBB0_21:
	mov	rax, rbx
	mov	qword ptr [rbx], 0
	mov	qword ptr [rbx + 8], r12
	mov	qword ptr [rbx + 16], r13
	jmp	.LBB0_22
.Lfunc_end0:
	.size	solve_c, .Lfunc_end0-solve_c
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
