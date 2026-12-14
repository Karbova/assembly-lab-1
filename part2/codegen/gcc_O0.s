	.file	"reference.c"
	.intel_syntax noprefix
	.text
	.globl	solve_c
	.type	solve_c, @function
solve_c:
.LFB0:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 112
	mov	QWORD PTR -104[rbp], rdi
	mov	QWORD PTR -112[rbp], rsi
	mov	DWORD PTR -32[rbp], 3
	mov	QWORD PTR -24[rbp], 0
	mov	QWORD PTR -16[rbp], 0
	cmp	QWORD PTR -112[rbp], 0
	je	.L2
	mov	rax, QWORD PTR -112[rbp]
	mov	eax, DWORD PTR [rax]
	cmp	eax, 11
	je	.L3
.L2:
	mov	rcx, QWORD PTR -104[rbp]
	mov	rax, QWORD PTR -32[rbp]
	mov	rdx, QWORD PTR -24[rbp]
	mov	QWORD PTR [rcx], rax
	mov	QWORD PTR 8[rcx], rdx
	mov	rax, QWORD PTR -16[rbp]
	mov	QWORD PTR 16[rcx], rax
	jmp	.L1
.L3:
	mov	rax, QWORD PTR -112[rbp]
	mov	rdx, QWORD PTR 24[rax]
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 8[rax]
	cmp	rdx, rax
	jnb	.L5
	mov	rax, QWORD PTR -112[rbp]
	mov	rdx, QWORD PTR 32[rax]
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 16[rax]
	cmp	rdx, rax
	jb	.L6
.L5:
	mov	rcx, QWORD PTR -104[rbp]
	mov	rax, QWORD PTR -32[rbp]
	mov	rdx, QWORD PTR -24[rbp]
	mov	QWORD PTR [rcx], rax
	mov	QWORD PTR 8[rcx], rdx
	mov	rax, QWORD PTR -16[rbp]
	mov	QWORD PTR 16[rcx], rax
	jmp	.L1
.L6:
	mov	rax, QWORD PTR -112[rbp]
	mov	rcx, QWORD PTR 8[rax]
	mov	rax, QWORD PTR -112[rbp]
	mov	rdi, QWORD PTR 16[rax]
	movabs	rax, 4611686018427387903
	mov	edx, 0
	div	rdi
	cmp	rax, rcx
	jnb	.L7
	mov	DWORD PTR -32[rbp], 2
	mov	rcx, QWORD PTR -104[rbp]
	mov	rax, QWORD PTR -32[rbp]
	mov	rdx, QWORD PTR -24[rbp]
	mov	QWORD PTR [rcx], rax
	mov	QWORD PTR 8[rcx], rdx
	mov	rax, QWORD PTR -16[rbp]
	mov	QWORD PTR 16[rcx], rax
	jmp	.L1
.L7:
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 8[rax]
	sub	rax, 1
	mov	QWORD PTR -24[rbp], rax
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 16[rax]
	sub	rax, 1
	mov	QWORD PTR -16[rbp], rax
	mov	rax, QWORD PTR -24[rbp]
	test	rax, rax
	je	.L8
	mov	rax, QWORD PTR -16[rbp]
	test	rax, rax
	jne	.L9
.L8:
	mov	DWORD PTR -32[rbp], 0
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 56[rax]
	test	rax, rax
	je	.L10
	mov	rax, QWORD PTR -112[rbp]
	mov	rdx, QWORD PTR 56[rax]
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 64[rax]
	mov	rsi, rax
	mov	edi, 0
	call	rdx
.L10:
	mov	rcx, QWORD PTR -104[rbp]
	mov	rax, QWORD PTR -32[rbp]
	mov	rdx, QWORD PTR -24[rbp]
	mov	QWORD PTR [rcx], rax
	mov	QWORD PTR 8[rcx], rdx
	mov	rax, QWORD PTR -16[rbp]
	mov	QWORD PTR 16[rcx], rax
	jmp	.L1
.L9:
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 40[rax]
	test	rax, rax
	je	.L11
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 48[rax]
	test	rax, rax
	jne	.L12
.L11:
	mov	rax, QWORD PTR -104[rbp]
	mov	DWORD PTR [rax], 3
	mov	rax, QWORD PTR -104[rbp]
	mov	QWORD PTR 8[rax], 0
	mov	rax, QWORD PTR -104[rbp]
	mov	QWORD PTR 16[rax], 0
	jmp	.L1
.L12:
	mov	QWORD PTR -88[rbp], 0
	mov	QWORD PTR -80[rbp], 0
	mov	QWORD PTR -72[rbp], 0
	jmp	.L13
.L27:
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 24[rax]
	cmp	QWORD PTR -72[rbp], rax
	je	.L30
	mov	QWORD PTR -64[rbp], 0
	jmp	.L16
.L26:
	cmp	QWORD PTR -64[rbp], 0
	je	.L17
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 32[rax]
	add	rax, 1
	jmp	.L18
.L17:
	mov	eax, 0
.L18:
	mov	QWORD PTR -56[rbp], rax
	cmp	QWORD PTR -64[rbp], 0
	jne	.L19
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 32[rax]
	jmp	.L20
.L19:
	mov	rax, QWORD PTR -112[rbp]
	mov	rdx, QWORD PTR 16[rax]
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 32[rax]
	sub	rdx, rax
	lea	rax, -1[rdx]
.L20:
	mov	QWORD PTR -48[rbp], rax
	jmp	.L21
.L25:
	mov	eax, 4096
	sub	rax, QWORD PTR -80[rbp]
	mov	QWORD PTR -40[rbp], rax
	mov	rax, QWORD PTR -40[rbp]
	cmp	QWORD PTR -48[rbp], rax
	jnb	.L22
	mov	rax, QWORD PTR -48[rbp]
	mov	QWORD PTR -40[rbp], rax
.L22:
	mov	rax, QWORD PTR -40[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -112[rbp]
	mov	rcx, QWORD PTR 40[rax]
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 16[rax]
	imul	rax, QWORD PTR -72[rbp]
	mov	rsi, rax
	mov	rax, QWORD PTR -56[rbp]
	add	rax, rsi
	sal	rax, 2
	add	rcx, rax
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 48[rax]
	mov	rsi, QWORD PTR -88[rbp]
	sal	rsi, 2
	add	rax, rsi
	mov	rsi, rcx
	mov	rdi, rax
	call	memmove@PLT
	mov	rax, QWORD PTR -40[rbp]
	add	QWORD PTR -88[rbp], rax
	mov	rax, QWORD PTR -40[rbp]
	add	QWORD PTR -56[rbp], rax
	mov	rax, QWORD PTR -40[rbp]
	sub	QWORD PTR -48[rbp], rax
	mov	rax, QWORD PTR -40[rbp]
	add	QWORD PTR -80[rbp], rax
	cmp	QWORD PTR -80[rbp], 4096
	jne	.L21
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 56[rax]
	test	rax, rax
	je	.L24
	mov	rax, QWORD PTR -112[rbp]
	mov	rcx, QWORD PTR 56[rax]
	mov	rax, QWORD PTR -112[rbp]
	mov	rdx, QWORD PTR 64[rax]
	mov	rax, QWORD PTR -88[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	rcx
.L24:
	mov	QWORD PTR -80[rbp], 0
.L21:
	cmp	QWORD PTR -48[rbp], 0
	jne	.L25
	add	QWORD PTR -64[rbp], 1
.L16:
	cmp	QWORD PTR -64[rbp], 1
	jbe	.L26
	jmp	.L15
.L30:
	nop
.L15:
	add	QWORD PTR -72[rbp], 1
.L13:
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 8[rax]
	cmp	QWORD PTR -72[rbp], rax
	jb	.L27
	cmp	QWORD PTR -80[rbp], 0
	je	.L28
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR 56[rax]
	test	rax, rax
	je	.L28
	mov	rax, QWORD PTR -112[rbp]
	mov	rcx, QWORD PTR 56[rax]
	mov	rax, QWORD PTR -112[rbp]
	mov	rdx, QWORD PTR 64[rax]
	mov	rax, QWORD PTR -88[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	rcx
.L28:
	mov	DWORD PTR -32[rbp], 0
	mov	rcx, QWORD PTR -104[rbp]
	mov	rax, QWORD PTR -32[rbp]
	mov	rdx, QWORD PTR -24[rbp]
	mov	QWORD PTR [rcx], rax
	mov	QWORD PTR 8[rcx], rdx
	mov	rax, QWORD PTR -16[rbp]
	mov	QWORD PTR 16[rcx], rax
.L1:
	mov	rax, QWORD PTR -104[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	solve_c, .-solve_c
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
