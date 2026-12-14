
bits 64
default rel

global bad_register:function
global bad_df:function
global bad_sse:function
global bad_fpu:function
global bad_result:function

section .text

; Violate callee-saved register preservation
bad_register:
    xor ebx, ebx
    mov rax, rdi
    ret

; Violate direction flag requirement
bad_df:
    std
    mov rax, rdi
    ret

; Change SSE rounding mode
bad_sse:
    sub rsp, 8
    stmxcsr [rsp]
    xor dword [rsp], 0x2000
    ldmxcsr [rsp]
    add rsp, 8
    mov rax, rdi
    ret

; Change x87 rounding mode
bad_fpu:
    sub rsp, 8
    fnstcw [rsp]
    xor word [rsp], 0x0400
    fldcw [rsp]
    add rsp, 8
    mov rax, rdi
    ret

; Return incorrect hidden result pointer
bad_result:
    xor eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
