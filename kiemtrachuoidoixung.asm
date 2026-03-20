.model small
.stack 100
.data
    s db 50, ?, 50 dup(?) 
    
    enter db 13, 10, "$" 
    
    msg1 db "chuoi k doi xung $"
    msg2 db "chuoi doi xung $"

.code
main proc
    mov ax, @data
    mov ds, ax
    
    lea dx, s
    mov ah, 0ah
    int 21h  
    
    mov ah, 9
    lea dx, enter
    int 21h
    
    
    mov cl, s[1] 
    xor ch, ch
    xor si, si  
    xor di, di
    add di, cx  
    dec di 
    
    shr cx, 1  
    
    cmp cx, 0
    jmp chuoidoixung
    
lapkytudauvacuoi:
       
    mov al, s[2 + si] 
    mov bl, s[2 + di]

    cmp al, bl
    jne chuoikdoixung
    
    inc si
    dec di
    
    loop lapkytudauvacuoi  
chuoidoixung:
    lea dx, msg2
    mov ah, 9
    int 21h       
    jmp xong
    
chuoikdoixung:  
    mov ah, 9 
    lea dx, msg1
    int 21h

xong: 
    
    
    
    mov ah, 4ch
    int 21h
    
main endp

end main