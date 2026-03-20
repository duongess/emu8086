.model small
.stack 100
.data 
    sothapphan dw ?
               dw ?
    
    cr db 10, 13, "$"
               

main proc
              
    mov ax, @data              
    mov ds, ax   
    
    call nhapsothapphan
    mov sothapphan[0], ax
    mov sothapphan[2], cx 
    
    lea dx,cr
    mov ah, 9
    int 21h 
    
    
    mov ax, sothapphan[0]
    mov cx, sothapphan[2]
    call insothapphan
    
    
    
    mov ah, 4ch
    mov al, 0 
    int 21h

main endp 

nhapsothapphan proc
    push bx        
    push dx
    push si
    
    xor bx, bx
    xor si, si 
    xor cx, cx
    
    nhapso:
        mov ah, 1          ;nhap so (bang askey)
        int 21h
        
        cmp al, 13
        je nhapxong  
        
        cmp al, "."
        je xuly_dau_cham
        
        sub al, 30h
        xor ah, ah
        push ax  
        
        mov ax, bx
        mov dx, 10
        mul dx
        mov bx, ax
        
        pop ax
        add bx, ax
        
        cmp si, 1
        jne demso      
            inc cx 
        jmp demso
            
        xuly_dau_cham:
            mov si, 1
            jmp nhapso  
            
        demso:
            jmp nhapso
        
    nhapxong:         
    
    mov ax, bx
    pop si
    pop bx
    pop dx    
    
    ret

nhapsothapphan endp 
        

insothapphan proc 
    push bx
    push dx
    push si
    
    mov si, cx
    xor cx, cx    
    mov bx, 10
    
    layso:    
        xor dx, dx
        div bx

        inc cx
        push dx     
        
        cmp cx, si
        jne laydaucham
            mov dx, "."
            push dx  
            inc cx
            
        laydaucham:
        
        cmp ax, 0
        jne layso
    
    inso:      
        pop dx
        cmp dx, "."
        jne indaucham 
            mov ah, 2
            int 21h
            jmp ketthuc
        indaucham:
         
        add dl, 30h   
        mov ah, 2
        int 21h
        
    ketthuc:
        loop inso  
    
    pop si
    pop dx
    pop bx
    
    ret
    
    
insothapphan endp    

END MAIN