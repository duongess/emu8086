.Model Small
.Stack 100
.Data
    CLRF DB 0Ah, 0Dh, '$'
    MSG1 DB "n = ", '$'      
    ; MSG2 DB "m = ", '$'   
    
    MSG_OPEN DB 0Ah, 0Dh, "M[$"  ; Xuong dong + M[
    MSG_CLOSE DB "] = $"         ; ] =
    
    n DW ?
    matran DW 100 dup(0)
    
    MSG_2 DB "So lon nhat trong mang la: $"
    max DW ?
    
    
MAIN Proc
    MOV AX, @Data
    MOV DS, AX
    
    lea dx, msg1
    mov ah, 9
    int 21h
    
    ;nhap n
    
    call nhapnhieuso
    mov n, ax
    
    lea dx, CLRF
    mov ah, 9
    int 21h  
    
    xor cx, cx
    mov cx, n
    mov bx, 0
    
NhapMt:        
    lea dx, MSG_OPEN
    mov ah, 9
    int 21h
    
    mov ax, bx 
    call innhieuso
    
    
    lea dx, MSG_CLOSE
    mov ah, 9 
    int 21h   
    
    call nhapnhieuso
    mov matran[bx], ax
    
    
    add bx, 2
    loop NhapMt
    
    lea dx, CLRF
    mov ah, 9
    int 21h
    
    
    lea dx, MSG_2
    mov ah, 9
    int 21h
    
    
    mov cx, n
    mov ax, 0
    xor bx, bx
    mov si, 0
    
FMax:        
    mov bx, ax
    cmp matran[si], bx 
    jle boqua
    mov ax, matran[si]
    
boqua:
    add si, 2
    
    loop fmax

mov max, ax 
call innhieuso

mov ah, 4ch
int 21h

    
    
MAIN Endp 

nhapnhieuso proc
    push bx
    push cx
    push dx
        
    xor bx, bx  
    
Nhanheso:
    mov ah, 1
    int 21h
    
    cmp al, 13
    je nhapxong 
    
    sub al, 30h                 
    xor ah, ah
    mov cx, ax
    
    mov ax, bx
    mov DX, 10
    mul dx
    
    add ax, cx
    mov bx, ax
    
    jmp Nhanheso
    
    
nhapxong: 
    mov ax, bx
    pop dx
    pop cx
    pop bx
   
    ret
nhapnhieuso Endp

innhieuso proc
    push ax
    push bx
    push cx
    push dx
              
    xor cx, cx              
    mov bx, 10
    
chiaheso:  
    xor dx, dx
    div bx
    
    push dx
    inc cx 
    cmp ax, 0
    
    jne chiaheso  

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
    
innhieuso endp   
    
        
    
    
    
        
    


END MAIN