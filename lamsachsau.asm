.model small
.stack 100
.data  
    s db 50, 0, 50 dup(?)
    news db 50, 0, 50 dup(?) 
    enter db 10, 13, "$"
.code
main proc
    mov ax, @data
    mov ds, ax
    
    lea dx, s
    mov ah, 0ah
    int 21h
    
    lea dx, enter
    mov ah, 9
    int 21h
    
    xor cx, cx
    mov cl, s[1]
    xor si, si
    xor di, di 
    xor bx, bx
lockytu:  
    mov al, s[2 + si]  
    
    cmp al, " "
    je kiemtrakytu
    xor bx, bx
    jmp laytiep
kiemtrakytu: 
    inc bx
    cmp bx, 1
    jg boqua
    
laytiep:       
    mov news[2 + di], al
    inc di
boqua:
    inc si
    loop lockytu
    
    lea dx, news[2]
    mov ah, 9
    int 21h
    
    
    mov ah, 4ch
    int 21h
main endp
end main