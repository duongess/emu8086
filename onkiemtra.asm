.model small
.stack 100
.data
    msg1 db "nhap a: $"
    msg2 db 13,10,"nhap b: $"
    enter db 13, 10 ,"$"  
    
    a dw ?
    b dw ?

.code
Main proc
    mov ax, @data
    mov ds, ax         
    
    mov ah, 9
    lea dx, msg1
    int 21h
    
    call nhapnhieuso
    mov a, ax
    
    mov ah, 9
    lea dx, msg2
    int 21h     
    
    call nhapnhieuso
    mov b, ax
    
    mov bx, 1 
    mov ax, a
    mul bx
    add ax, b 
    
    push ax 
    
    mov ah, 9
    lea dx, enter
    int 21h
    
    pop ax 
    call inranhieuso 
    
    
    mov ah, 9
    lea dx, enter
    int 21h
    
    mov ax, a
    mov bx, b
    call trungbinhcong 
    
    
    mov ah, 0c4h
    int 21h
    
    

main endp

trungbinhcong proc
    add ax, bx   
    xor dx, dx
    
    mov bx, 2
    div bx 
    
    push dx
    
    call inranhieuso
           
    pop dx
    cmp dx, 0
    je chiahet
    
    mov dl, '.'
    mov ah, 2
    int 21h
    
    mov ax, 5
    call inranhieuso 
        
    chiahet:
    ret
        
    
trungbinhcong endp

nhapnhieuso proc  
    push bx
    push cx
    push dx
    
    mov ax, 0
    mov bx, 0
    
    mov ah, 1
    int 21h
    
    xor ah, ah 
    sub al, "0"
    push ax 
    mov dx, 10  
    mov ax, bx
    mul dx
    mov bx, ax
    pop ax
    add bx, ax 
    
    mov ah, 1
    int 21h
    
    xor ah, ah 
    sub al, "0"
    push ax 
    mov dx, 10  
    mov ax, bx
    mul dx
    mov bx, ax
    pop ax
    add bx, ax
    
    mov ah, 1
    int 21h
    
    xor ah, ah 
    sub al, "0"
    push ax 
    mov dx, 10  
    mov ax, bx
    mul dx
    mov bx, ax
    pop ax
    add bx, ax

    
    mov ax, bx 
    
    pop dx
    pop cx
    pop bx
   
    ret

inranhieuso proc  
    
    push ax
    push bx
    push cx
    push dx
              
    xor cx, cx 
    xor bx, bx
    
    mov bx, 10
    mov cx, 0
              
chialientuc:
    mov dx, 0  
    div bx
    push dx    
    inc cx
    
    cmp ax, 0
    jne chialientuc  
    
    
inracacso:
    pop dx  
    add dl, "0"
    mov ah, 2
    int 21h
    
    loop inracacso
    
    pop dx
    pop cx
    pop bx
    pop ax
    
    ret
    
inranhieuso endp


end Main