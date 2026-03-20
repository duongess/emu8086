.model small
.stack 100
.data
    n dw ?
    enter db 13, 10, "$"
    
    f dw 50 dup(?) 
    
    msg1 db 13, 10, "F[$"
    msg2 db "] = $" 
    
.code
main proc
    mov ax, @data
    mov ds, ax       
    
    call nhapnhieuso
    mov n, ax 
    
    lea dx, enter
    mov ah, 9
    int 21h
    
    mov f[0], 0
    mov f[2], 1
    
    xor cx, cx
    mov cx, n 
    xor si, si
    inc si
    xor di, di
    add di, 2
    
indayfibonacci:
    lea dx, msg1
    mov ah, 9
    int 21h
    
    xor ah, ah  
    mov ax, si
    call inranhieuso
    
    lea dx, msg2
    mov ah, 9
    int 21h
    
    xor ah, ah  
    mov ax, f[di]
    call inranhieuso 
    
    
    
    inc si 
    add di, 2
    xor ax, ax
    xor bx, bx
    mov ax, f[di-4]
    mov bx, f[di-2]
    
    add ax, bx
    mov f[di], ax 
    
    loop indayfibonacci
    
    
    mov ah, 4ch
    int 21h
    
main endp  

nhapnhieuso proc 
    push bx
    push cx
    push dx 
    
    xor cx, cx
    xor bx, bx
    
nhaptungso:
    mov ah, 1
    int 21h
    
    cmp al, 13
    je nhapxong 
    xor ah, ah 
    sub al, 30h
    mov cx, ax
    mov ax, bx
    mov dx, 10
    mul dx
    add ax, cx
    mov bx, ax
    
    jmp nhaptungso
    
    
nhapxong:
    mov ax, bx        
    
    pop dx
    pop cx
    pop bx

    ret    
nhapnhieuso endp    

inranhieuso proc 
    push ax
    push bx
    push cx
    push dx
    
    xor cx, cx
    mov bx, 10
    
laytungso:
    xor dx, dx
    div bx
    inc cx
    push dx
    
    cmp ax, 0
    je inratungso
    
    jmp laytungso

inratungso:        
    pop dx
    add dl, 30h
    mov ah, 2
    int 21h
    
    loop inratungso    
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret    

inranhieuso endp    

end main