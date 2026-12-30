[bits 16]
[org 0x7c00]

start:  
    ; write char
    mov ah, 0x0e ; bios teletype write func
    mov al, '>' 
    int 0x10 

print_1:
    
    mov ah, 0x00 ; wait the input
    int 0x16 ; char convert to ascii code
    cmp al, 0x0d ; enter
    je new_line 

    mov ah, 0x0e 
    int 0x10 ; continue to write
    jmp print_1
    
    
new_line: 
    
    mov ah, 0x0e 

    mov al, 0x0d ; write enter
    int 0x10 
    mov al, 0x0a ; \n
    int 0x10
    mov al, '>'
    int 0x10
    jmp print_1

times 510 - ($ - $$) db 0
dw 0xAA55
