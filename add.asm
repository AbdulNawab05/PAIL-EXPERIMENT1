global _start 

section .text
_start:
    mov eax, 5        ; Put 5 in eax
    mov ebx, 10       ; Put 10 in ebx
    add eax, ebx      ; Add ebx to eax (eax = 5 + 10 = 15)

    ; Exit
    mov eax, 1        ; syscall number for exit
    xor ebx, ebx      ; exit code 0
    int 0x80
