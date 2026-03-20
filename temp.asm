.Model Small
.Stack 100
.Data
    CLRF DB 0Ah, 0Dh, '$'
    MSG1 DB "Nhap so luong phan tu n = ", '$'      
    
    MSG_OPEN DB 0Ah, 0Dh, "[$"   ;[
    MSG_CLOSE DB "] = $"         ; ] =
    MSG_S    DB " -> a < c (Radius), Dien tich (a*b) = $"
    
    n dw ?
    a dw 100 dup(0) ; Mang canh a
    b dw 100 dup(0) ; Mang canh b
    r dw 100 dup(0) ; Mang ban kinh r
    
MAIN Proc
    MOV AX, @Data
    MOV DS, AX
    
    lea dx, msg1
    mov ah, 9
    int 21h
    
    ; nhap n
    call nhapnhieuso
    mov n, ax
    
    lea dx, CLRF
    mov ah, 9
    int 21h  
    
    ; nhap mang a
    lea dx, CLRF
    mov ah, 9
    int 21h
    mov ah, 2
    mov dl, 'A'
    int 21h
    
    xor cx, cx
    mov cx, n
    mov bx, 0
    
Nhapa:        
    lea dx, MSG_OPEN
    mov ah, 9
    int 21h
    
    mov ax, bx 
    shr ax, 1
    call innhieuso
    
    lea dx, MSG_CLOSE
    mov ah, 9 
    int 21h    
    
    call nhapnhieuso
    mov a[bx], ax
    
    add bx, 2
    loop Nhapa
    
    ; nhap mang b
    lea dx, CLRF
    mov ah, 9
    int 21h
    mov ah, 2
    mov dl, 'B'
    int 21h
  
    xor cx, cx
    mov cx, n
    mov bx, 0
    
Nhapb:        
    lea dx, MSG_OPEN
    mov ah, 9
    int 21h
    
    mov ax, bx 
    shr ax, 1
    call innhieuso
    
    lea dx, MSG_CLOSE
    mov ah, 9 
    int 21h    
    
    call nhapnhieuso
    mov b[bx], ax
    
    add bx, 2
    loop Nhapb
    
    ; nhap mang hay r
    lea dx, CLRF
    mov ah, 9
    int 21h
    mov ah, 2
    mov dl, 'R'
    int 21h
    
    xor cx, cx
    mov cx, n
    mov bx, 0
    
Nhapr:        
    lea dx, MSG_OPEN
    mov ah, 9
    int 21h
    
    mov ax, bx 
    shr ax, 1
    call innhieuso
    
    lea dx, MSG_CLOSE
    mov ah, 9 
    int 21h    
    
    call nhapnhieuso
    mov r[bx], ax
    
    add bx, 2
    loop Nhapr
    
    lea dx, CLRF
    mov ah, 9
    int 21h       
    
    ; tinh cac hinh chu nhat
    lea dx, CLRF
    mov ah, 9
    int 21h  
    
    xor cx, cx
    mov cx, n
    mov bx, 0
    
Tinhhinhchunhat:        
    ; So sanh a[i] va c[i] (r[i])
    mov ax, a[bx]
    cmp ax, r[bx]
    jae BoQua       ; neu a >= r thi nhay den BoQua
    
    ; a < c thi thuc hien:
    
    lea dx, MSG_OPEN
    mov ah, 9
    int 21h
    mov ax, bx
    shr ax, 1
    call innhieuso
    lea dx, MSG_CLOSE
    mov ah, 9
    int 21h
    
    ; goi chuong trinh con tinh hcn
    push cx
    mov ax, a[bx]   
    mov dx, b[bx]
    call hcn        ; tra ve trong ax
    pop cx
    
    ; in ket qua
    push ax         ; luu ket qua dien tich
    lea dx, MSG_S   ; In chuoi " -> Dien tich ="
    mov ah, 9
    int 21h
    
    pop ax          ; lay lai ket qua
    call innhieuso  ; in so dien tich
    
    lea dx, CLRF
    mov ah, 9
    int 21h
    
BoQua:
    add bx, 2
    loop Tinhhinhchunhat
       
    mov ah, 4ch
    int 21h

MAIN Endp 


; input: ax = canh a, dx = canh b
; output: ax = Dien tich (a * b)
hcn proc
    mul dx          ; ax = ax * dx
    ret
hcn endp    


nhapnhieuso proc
    push bx
    push cx
    push dx
        
    xor bx, bx  
    
Nhanheso:
    mov ah, 1
    int 21h
    
    cmp al, 13    ; kiem tra nhap dau enter thi nhay den nhapxong (dung chuong trinh)
    je nhapxong  
    
    sub al, 30h                 
    xor ah, ah
    mov cx, ax
    
    mov ax, bx
    mov DX, 10
    mul dx
    
    add ax, cx
    mov bx, ax    ; tinh theo cong thuc so moi = so cu * 10 + so moi nhap
    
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