.model small
.stack 100
.data    
    msg1 db "nhap a: $"
    msg2 db "nhap b: $"
    msg3 db "nhap c: $"
    
    enter db 10, 13, "$"
    a dw ?
    b dw ?
    c dw ?
    
.code    

main proc
    mov ax, @data
    mov ds, ax   
    
    mov ah, 9
    lea dx, msg1
    int 21h
    call nhap2chuso
    mov a, bx 
    
    mov ah, 9
    lea dx, msg2
    int 21h
    call nhap2chuso
    mov b, bx
    
    mov ah, 9
    lea dx, msg3
    int 21h
    call nhap2chuso
    mov c, bx  
    
    mov ax, b
    mov bx, 3
    mul bx
    push ax
    
    mov ax, c
    mov bx, 3
    mul bx
    push ax
    
    mov bx, a
    pop ax
    add bx, ax
    pop ax
    add bx, ax
     
    mov ax, bx 
    call inranhieuso

    mov ah, 4ch
    int 21h

main endp 

nhap2chuso proc 
    xor ax, ax
    xor bx, bx
    mov dx, 10 
    
    mov ah, 1
    int 21h
    sub al, "0" 
    xor ah, ah
    mul dx
    mov bl, al
    
    mov ah, 1
    int 21h
    sub al, "0"
    add bl, al  
    
    mov ah, 9
    lea dx, enter
    int 21h
    
    ret
nhap2chuso endp 

inranhieuso proc
    xor bx, bx
    xor cx, cx
    xor dx, dx
    mov bx, 10
laytungso: 
    xor dx, dx
    div bx
    inc cx   
    push dx
    cmp ax, 0
    jne laytungso 
    
intungso:        
    pop dx 
    add dl, "0"
    mov ah, 2
    int 21h

    loop intungso           
    ret
inranhieuso endp    

End main