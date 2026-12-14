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
	sub	rsp, 40
	.cfi_def_cfa_offset 96
	.cfi_offset rbx, -56
	.cfi_offset r12, -48
	.cfi_offset r13, -40
	.cfi_offset r14, -32
	.cfi_offset r15, -24
	.cfi_offset rbp, -16
	test	rsi, rsi
	je	.LBB0_2
# %bb.1:
	mov	rbx, rsi
	cmp	dword ptr [rsi], 11
	jne	.LBB0_2
# %bb.3:
	mov	rcx, qword ptr [rbx + 8]
	cmp	qword ptr [rbx + 24], rcx
	jae	.LBB0_2
# %bb.4:
	mov	r14, qword ptr [rbx + 16]
	cmp	qword ptr [rbx + 32], r14
	jae	.LBB0_2
# %bb.5:
	mov	qword ptr [rsp + 8], rdi        # 8-byte Spill
	movabs	rax, 4611686018427387903
	xor	edx, edx
	div	r14
	cmp	rcx, rax
	jbe	.LBB0_7
# %bb.6:
	mov	rax, qword ptr [rsp + 8]        # 8-byte Reload
	mov	dword ptr [rax], 2
	xorps	xmm0, xmm0
	movups	xmmword ptr [rax + 4], xmm0
	mov	dword ptr [rax + 20], 0
	jmp	.LBB0_36
.LBB0_2:
	mov	dword ptr [rdi], 3
	xorps	xmm0, xmm0
	movups	xmmword ptr [rdi + 4], xmm0
	mov	dword ptr [rdi + 20], 0
	mov	rax, rdi
.LBB0_36:
	add	rsp, 40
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
	.cfi_def_cfa_offset 96
	dec	r14
	mov	r15, rcx
	dec	r15
	mov	rax, qword ptr [rsp + 8]        # 8-byte Reload
	je	.LBB0_9
# %bb.8:
	test	r14, r14
	je	.LBB0_9
# %bb.12:
	cmp	qword ptr [rbx + 40], 0
	je	.LBB0_37
# %bb.13:
	cmp	qword ptr [rbx + 48], 0
	je	.LBB0_37
# %bb.14:
	mov	qword ptr [rsp + 24], r15       # 8-byte Spill
	mov	qword ptr [rsp + 32], r14       # 8-byte Spill
	xor	edx, edx
	xor	r13d, r13d
	xor	r14d, r14d
	jmp	.LBB0_15
.LBB0_30:                               #   in Loop: Header=BB0_15 Depth=1
	mov	rcx, qword ptr [rbx + 8]
	mov	rax, qword ptr [rsp + 8]        # 8-byte Reload
.LBB0_31:                               #   in Loop: Header=BB0_15 Depth=1
	inc	rdx
	cmp	rdx, rcx
	jae	.LBB0_32
.LBB0_15:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_18 Depth 2
                                        #     Child Loop BB0_25 Depth 2
	cmp	rdx, qword ptr [rbx + 24]
	je	.LBB0_31
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=1
	mov	r15, qword ptr [rbx + 32]
	test	r15, r15
	mov	qword ptr [rsp + 16], rdx       # 8-byte Spill
	je	.LBB0_23
# %bb.17:                               #   in Loop: Header=BB0_15 Depth=1
	xor	r12d, r12d
	jmp	.LBB0_18
	.p2align	4, 0x90
.LBB0_21:                               #   in Loop: Header=BB0_18 Depth=2
	xor	r13d, r13d
.LBB0_22:                               #   in Loop: Header=BB0_18 Depth=2
	add	r12, rbp
	sub	r15, rbp
	mov	rdx, qword ptr [rsp + 16]       # 8-byte Reload
	je	.LBB0_23
.LBB0_18:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mov	ebp, 4096
	sub	rbp, r13
	cmp	rbp, r15
	cmovae	rbp, r15
	lea	rdi, [4*r14]
	add	rdi, qword ptr [rbx + 48]
	mov	rax, qword ptr [rbx + 16]
	imul	rax, rdx
	shl	rax, 2
	add	rax, qword ptr [rbx + 40]
	lea	rsi, [rax + 4*r12]
	lea	rdx, [4*rbp]
	call	memmove@PLT
	add	r14, rbp
	add	r13, rbp
	cmp	r13, 4096
	jne	.LBB0_22
# %bb.19:                               #   in Loop: Header=BB0_18 Depth=2
	mov	rax, qword ptr [rbx + 56]
	test	rax, rax
	je	.LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_18 Depth=2
	mov	rsi, qword ptr [rbx + 64]
	mov	rdi, r14
	call	rax
	jmp	.LBB0_21
.LBB0_23:                               #   in Loop: Header=BB0_15 Depth=1
	mov	r15, qword ptr [rbx + 32]
	mov	r12, r15
	not	r12
	add	r12, qword ptr [rbx + 16]
	je	.LBB0_30
# %bb.24:                               #   in Loop: Header=BB0_15 Depth=1
	inc	r15
	jmp	.LBB0_25
	.p2align	4, 0x90
.LBB0_28:                               #   in Loop: Header=BB0_25 Depth=2
	xor	r13d, r13d
.LBB0_29:                               #   in Loop: Header=BB0_25 Depth=2
	add	r15, rbp
	sub	r12, rbp
	mov	rdx, qword ptr [rsp + 16]       # 8-byte Reload
	je	.LBB0_30
.LBB0_25:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mov	ebp, 4096
	sub	rbp, r13
	cmp	rbp, r12
	cmovae	rbp, r12
	lea	rdi, [4*r14]
	add	rdi, qword ptr [rbx + 48]
	mov	rax, qword ptr [rbx + 16]
	imul	rax, rdx
	shl	rax, 2
	add	rax, qword ptr [rbx + 40]
	lea	rsi, [rax + 4*r15]
	lea	rdx, [4*rbp]
	call	memmove@PLT
	add	r14, rbp
	add	r13, rbp
	cmp	r13, 4096
	jne	.LBB0_29
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=2
	mov	rax, qword ptr [rbx + 56]
	test	rax, rax
	je	.LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_25 Depth=2
	mov	rsi, qword ptr [rbx + 64]
	mov	rdi, r14
	call	rax
	jmp	.LBB0_28
.LBB0_9:
	mov	rcx, qword ptr [rbx + 56]
	test	rcx, rcx
	je	.LBB0_11
# %bb.10:
	mov	rsi, qword ptr [rbx + 64]
	xor	edi, edi
	call	rcx
	mov	rax, qword ptr [rsp + 8]        # 8-byte Reload
.LBB0_11:
	mov	qword ptr [rax], 0
	mov	qword ptr [rax + 8], r15
	mov	qword ptr [rax + 16], r14
	jmp	.LBB0_36
.LBB0_37:
	xorps	xmm0, xmm0
	movups	xmmword ptr [rax], xmm0
	mov	qword ptr [rax + 16], 0
	mov	dword ptr [rax], 3
	jmp	.LBB0_36
.LBB0_32:
	test	r13, r13
	je	.LBB0_35
# %bb.33:
	mov	rcx, qword ptr [rbx + 56]
	test	rcx, rcx
	je	.LBB0_35
# %bb.34:
	mov	rsi, qword ptr [rbx + 64]
	mov	rdi, r14
	call	rcx
	mov	rax, qword ptr [rsp + 8]        # 8-byte Reload
.LBB0_35:
	mov	qword ptr [rax], 0
	mov	rcx, qword ptr [rsp + 24]       # 8-byte Reload
	mov	qword ptr [rax + 8], rcx
	mov	rcx, qword ptr [rsp + 32]       # 8-byte Reload
	mov	qword ptr [rax + 16], rcx
	jmp	.LBB0_36
.Lfunc_end0:
	.size	solve_c, .Lfunc_end0-solve_c
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
