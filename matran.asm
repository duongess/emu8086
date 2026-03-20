.model small
.stack 100
.data
    msg1 db "m = $"
    msg2 db "n = $"
    msg3 db "nhap phan tu $"
    msg4 db "[$"
    msg5 db ",$"
    msg6 db "] = $"
    msg7 db "so lon nhat la phan tu $"
    msg8 db "so nho nhat la phan tu $"
    msg9 db "tong: $"  
    msg10 db "ma tran chuyen vi la: "   
    msg11 db "ma tran vua nhap la: "
    
    end db 0Ah, 0Dh, '$'
    cach db " $"
    
    n dw ?
    m dw ?
    matran dw 100 dup(0) 
    matranT dw 100 dup(0)
    max dw 0 ; gia tri
        dw ? ; i
        dw ? ; j
        
    min dw 200
        dw ?
        dw ?
        
    tong dw 0

main proc 
    mov ax, @data
    mov ds, ax
    
    lea dx, msg1
    mov ah, 9
    int 21h
    
    call nhapnhieuso
    mov m, ax
    
    lea dx, end
    mov ah, 9
    int 21h
    
    lea dx, msg2
    mov ah, 9
    int 21h
    
    call nhapnhieuso
    mov n, ax
    
    lea dx, end
    mov ah, 9
    int 21h
    
    mov cx, m
    mov bx, 0
    mov di, 0
nhapmatran:
    mov si, 0
    push cx
    mov cx, n
nhaphang:
    
    lea dx, msg3
    mov ah, 9
    int 21h
    
    lea dx, msg4
    mov ah, 9
    int 21h
    
    mov ax, bx
    shr ax, 1 ; dich phai 1 bit = chia cho 2
    call innhieuso
    
    lea dx, msg5
    mov ah, 9
    int 21h
    
    mov ax, si
    shr ax, 1 
    call innhieuso
    
    lea dx, msg6
    mov ah, 9
    int 21h
    
    
    call nhapnhieuso
    mov matran[di], ax
    
    add si, 2
    add di, 2  
    
    lea dx, end
    mov ah, 9
    int 21h
    
    loop nhaphang    
    
    lea dx, end
    mov ah, 9
    int 21h
    
    add bx, 2
    pop cx
    loop nhapmatran
    
    
    
    
    mov cx, m
    mov bx, 0
    xor ax, ax
    mov di, 0

layhang:
    push cx
    mov cx, n
    mov si, 0
  
laycot:
    
    mov ax, matran[di]
    add tong, ax
    
    mov ax, max[0]   
    cmp ax, matran[di]
    jge sonhohonax
    
    mov ax, matran[di] 
    mov max[0], ax
    mov max[2], bx
    mov max[4], si
    
sonhohonax:
    
    mov ax, min[0]
    cmp ax, matran[di]
    jle sonaylonhonax  
    mov ax, matran[di]
    mov min[0], ax
    mov min[2], si
    mov min[4], bx
    
sonaylonhonax:    
    
    add si, 2
    add di, 2
    loop laycot
    
    pop cx
    add bx, 2  
    loop layhang 
    
    
    
    
    
    
    lea dx, end
    mov ah, 9
    int 21h  
    
    
    lea dx, msg11
    mov ah, 9
    int 21h
    mov ax, matran
    call inmatran
    
    
    lea dx, msg7
    mov ah, 9
    int 21h
    
    
    lea dx, msg4
    mov ah, 9
    int 21h
    
    mov ax, max[2]
    shr ax, 1
    call innhieuso
    
    lea dx, msg5
    mov ah, 9
    int 21h
    
    mov ax, max[4]
    shr ax, 1
    call innhieuso
    
    lea dx, msg6
    mov ah, 9
    int 21h
    
    mov ax, max[0]
    call innhieuso 
    
    
    
    lea dx, end
    mov ah, 9
    int 21h
    
    lea dx, msg8
    mov ah, 9
    int 21h
    
    
    lea dx, msg4
    mov ah, 9
    int 21h
    
    mov ax, min[2]
    shr ax, 1
    call innhieuso
    
    lea dx, msg5
    mov ah, 9
    int 21h
    
    mov ax, min[4]
    shr ax, 1
    call innhieuso
    
    lea dx, msg6
    mov ah, 9
    int 21h
    
    mov ax, min[0]
    call innhieuso
    
    
    
    lea dx, end
    mov ah, 9
    int 21h
    
    lea dx, msg9
    mov ah, 9
    int 21h
    
    mov ax, tong
    call innhieuso 
    
    
    lea dx, end
    mov ah, 9
    int 21h
  
    mov cx, n
    xor di, di
    mov bx, 0 
    
    mov ax, n   ; tinh toan vi tri nhay n * 2 cho co 2 byte
    add ax, ax
    mov dx, ax
         
chuyenvi:     
    mov si, bx
    push cx
    mov cx, m  

lapn:
                 
    mov ax, matran[si]
    mov matranT[di], ax
    
    add si, dx 
    add di, 2
    loop lapn   
    
    add bx, 2  
    pop cx
    loop chuyenvi
                
                
    
    lea dx, msg10
    mov ah, 9
    int 21h            
                      
          
    mov ax, matranT
    call inmatran
    
    
    
    mov ah, 4ch
    int 21h 
    
main endp

nhapnhieuso proc
    push bx
    push cx
    push dx
    
    xor bx, bx ;luu kq
    
nhanheso:
    mov ah, 1
    int 21h
    cmp al, 13
    je nhapxong
    sub al, 30h
    xor ah, ah
    
    mov cx, ax
    mov ax, bx
    mov dx, 10
    mul dx
    
    add ax, cx
    mov bx, ax
    jmp nhanheso
    
nhapxong:    
    mov ax, bx
    pop dx
    pop cx
    pop bx
    ret
nhapnhieuso endp


innhieuso proc
    push ax
    push bx
    push cx
    push dx
    
    mov bx, 10
    xor cx, cx
chiaheso:
    xor dx, dx
    div bx
    push dx
    
    inc cx
    cmp ax, 0
    jne chiaheso

inracacso:
    pop dx
    add dl, 30h
    mov ah, 2
    int 21h
    loop inracacso
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret      
    
innhieuso endp    

 

inmatran proc  
    
    push ax
    push bx
    push cx
    push dx
    push di 
    
    mov matran, ax
    
    mov cx, n
    xor di, di 
lapdong:        
    push cx
    mov cx, m
inhang:        
    mov ax, matran[di] 
    call innhieuso
    
    lea dx, cach
    mov ah, 9
    int 21h
    
    add di, 2
    
    loop inhang
    
    lea dx, end
    mov ah, 9
    int 21h
    
    pop cx
    
    loop lapdong 
    
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    
    ret
    

inmatran endp   
 
 



end main