.model small
.stack 100
.data 
    s db 50, ?, 50 dup(?)
    
    k db ? 
    enter db 13, 10, "$"
    msg1 db "nhap chuoi ky tu: $"
    msg2 db "nhap k: $"
    msg3 db "mat ma caesar: $"

.code

main proc
    mov ax, @data
    mov ds, ax 
    
    lea dx, msg1
    mov ah, 9
    int 21h
    
    lea dx, s
    mov ah, 0ah
    int 21h
    
    lea dx, enter
    mov ah, 9
    int 21h
    
    lea dx, msg2
    mov ah, 9
    int 21h 
    
    mov ah, 1 
    int 21h  
    sub al, 30h
    mov k, al 
    
    mov ah, 1 
    int 21h  
    sub al, 30h
    mov bx, 10
    push ax      
    mov al, k
    mul bx
    mov bx, ax
    pop ax
    add al, bl
    mov k, al
    
    lea dx, enter
    mov ah, 9
    int 21h
    
    lea dx, msg3
    mov ah, 9
    int 21h
    
    xor cx, cx
    mov cl, s[1]
    xor si, si
    mov bx, 26
    
mahoa:   
    mov al, s[2 + si] 
    
    cmp al, " "
    je indaucach 
    
    sub al, "a"
    xor ah, ah
    xor dx, dx 
    add al, k
    div bx
    
    add dl, "a"
    mov ah, 2
    int 21h
    
    jmp inkytumahoa 
    
indaucach:
    mov dl, " "
    mov ah, 2
    int 21h 
    
inkytumahoa:
         
    
    inc si
    loop mahoa 
    
    
    
    mov ah, 4ch
    int 21h

main endp

end main