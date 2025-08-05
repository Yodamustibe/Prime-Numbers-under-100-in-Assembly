includelib ucrt.lib
includelib legacy_stdio_definitions.lib
ExitProcess PROTO
EXTERN printf: PROC
EXTERN scanf: PROC

.data

 FALSE equ 0
 TRUE  equ 1
 primes db 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 ; Define an array of bytes with 25 elements

 primes_size        equ    $ - primes        ; Get's length of the array

.code

mainCRTStartup PROC


isPrime PROC
    push rcx         ;
    push rdx         ; Preserves rcx rdx r13
    push r13         ;
    mov  rcx, rax    ; copy the number p into rcx
    mov  r13, 2      ; i=2
    mov  r12, 0

  startLoop:
    mov  rax, TRUE   ; if p is prime , return true
    cmp  r13, rcx                          
    jge  PrimeNum    ; if i>=p, p is prime and goto PrimeNum
    mov  rdx, 0
    mov  rax, rcx
    div  r13         ; calculate p/i. rax=p/i and rdx=p%i
    cmp  rdx, 0                          
    je   NotPrime    ; if remainder = 0, p is not prime
    inc  r13         ; otherwise, continue search
    jmp  startLoop

  NotPrime:
    mov  rax, FALSE  ; if p is not prime, return true

  PrimeNum:   
    mov [primes + r12], r13
    inc r12          ; directs which element of the arry will be edited next
    pop  r13         ;
    pop  rdx         ; Restores r13 rdx rcx
    pop  rcx         ;
    ret

isPrime ENDP

printLoop:
    mov r15, 0
    ; printf(myString, rax)
    mov rcx, offset primes
    mov rdx, rax
    call printf
    add rsp, 40
    mov ecx, 0
    call ExitProcess
    add r15, 4
    cmp r15, 100
    je mySkip
    jmp printLoop,

mySkip:

mainCRTStartup ENDP
END