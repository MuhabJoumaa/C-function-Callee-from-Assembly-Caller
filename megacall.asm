%include "io.inc"
section .data
    msg_x db "Enter the value of x: ", 0
    msg_y db "Enter the value of y: ", 0
    msg_z db "Enter the value of z: ", 0
    msg_result db "The returned result from the C-function megacall is: ", 0
    a equ '1'
    b equ '2'
    c equ '0'
    delta_low equ 4294967295
    delta_high equ 4294967295
    omega equ -2
    eps equ -3
section .bss
    x resd 1
    y resd 1
    z resd 1
section .text
    global main
    extern megacall
main:
    push ebp
    mov ebp, esp
    PRINT_STRING msg_x
    GET_DEC 4, [x]
    NEWLINE
    PRINT_STRING msg_y
    GET_DEC 4, [y]
    NEWLINE
    PRINT_STRING msg_z
    GET_DEC 4, [z]
    NEWLINE
    push word eps
    push dword omega
    push dword delta_high
    push dword delta_low
    push byte c
    push byte b
    push byte a
    push dword [z]
    push dword [y]
    push dword [x]
    call megacall
    add esp, 40
    PRINT_STRING msg_result
    PRINT_DEC 2, ax
    mov esp, ebp
    pop ebp
    xor eax, eax
    ret