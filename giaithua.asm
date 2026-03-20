.model small
.stack 100
.data    
    n db ?
    Px dw 1
.code
main proc
    mov ax, @data
    mov ds, ax 
    
    mov ah, 1
    int 21h
    sub al, 30h
    mov n, al
    
    xor cx, cx
    mov cl, n
    xor si, si
    add si, cx
    dec cx
    
tinhgiaithua: 
    mov ax, Px       
    mul si  
    mov px, ax
    
    
    dec si
    loop tinhgiaithua
    
    xor ah, ah
    mov ax, px 
    call innhieuso
    
    
    mov ah, 4ch
    int 21h

main endp


innhieuso proc
    
    xor cx, cx
    xor bx, bx
    mov bx, 10
    
laytungso:
    xor dx, dx
    div bx
    push dx 
    inc cx
    cmp ax, 0
    je inso 
    jmp laytungso

inso:
    pop dx  
    add dl, 30h
    mov ah, 2
    int 21h
    loop inso
    
    ret          


innhieuso endp

end main