
bits 64
default rel

global abi_check:function

section .bss
    saved_rsp: resq 1

section .text

; int abi_check(Solver fn,
;               const LabInput *input,
;               LabResult *result);

abi_check:
    push rbp
    push rbx
    push r12
    push r13
    push r14
    push r15

    sub rsp, 40

    mov [rsp], rdi
    mov [rsp + 8], rsi
    mov [rsp + 16], rdx

    ; Save FPU and SSE control state
    stmxcsr [rsp + 24]
    fnstcw [rsp + 28]

    mov [rel saved_rsp], rsp

    ; Set full 64-bit register values

    mov rbx, 0x1111111122222222
    mov rbp, 0x2222222233333333
    mov r12, 0x3333333344444444
    mov r13, 0x4444444455555555
    mov r14, 0x5555555566666666
    mov r15, 0x6666666677777777

    cld

    ; Hidden result pointer in RDI
    mov rdi, [rsp + 16]
    mov rsi, [rsp + 8]

    call [rsp]

    xor edx, edx

    ; Check stack pointer
    cmp rsp, [rel saved_rsp]
    je .stack_ok

    or edx, 1
    mov rsp, [rel saved_rsp]

.stack_ok:
    ; Check returned result pointer
    cmp rax, [rsp + 16]
    je .result_ok
    or edx, 32

.result_ok:
    ; Check callee-saved registers

    mov rax, 0x1111111122222222
    cmp rbx, rax
    jne .bad_registers

    mov rax, 0x2222222233333333
    cmp rbp, rax
    jne .bad_registers

    mov rax, 0x3333333344444444
    cmp r12, rax
    jne .bad_registers

    mov rax, 0x4444444455555555
    cmp r13, rax
    jne .bad_registers

    mov rax, 0x5555555566666666
    cmp r14, rax
    jne .bad_registers

    mov rax, 0x6666666677777777
    cmp r15, rax
    jne .bad_registers

    jmp .check_df
.bad_registers:
    or edx, 2

.check_df:
    pushfq
    pop rax
    test eax, 0x400
    jz .check_sse

    or edx, 4
    cld

.check_sse:
    stmxcsr [rsp + 32]

    mov eax, [rsp + 24]
    xor eax, [rsp + 32]
    test eax, 0xFFC0
    jz .check_fpu

    or edx, 8

.check_fpu:
    fnstcw [rsp + 36]

    mov ax, [rsp + 28]
    cmp ax, [rsp + 36]
    je .finish

    or edx, 16

.finish:
    ldmxcsr [rsp + 24]
    fldcw [rsp + 28]

    mov eax, edx

    add rsp, 40

    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp

    ret

section .note.GNU-stack noalloc noexec nowrite progbits
