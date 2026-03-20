.model small
.stack 100
.data
    
    mang db 10 dup(?) 
         
    n db ?
    
    enter db 13, 10, "$"
    
    tong db 0

.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 1
    int 21h
    sub al, "0"
    mov n, al
    
    
    mov ah, 9
    lea dx, enter
    int 21h
    
    mov cl, n
    xor bl, bl
    
nhapmang: 
    mov ah, 1
    int 21h
                    
    sub al, "0"
    mov mang[bx], al 
    
    mov ah, 9
    lea dx, enter
    int 21h
    
    inc bl
    
    loop nhapmang 
    
    mov ah, 9
    lea dx, enter
    int 21h 
    
    
    mov cl, n
    xor bl, bl
inmang:       
    mov ah, 2  
    mov dl, mang[bx] 
    push dx  
    add tong, dl
    add dl, 30h
    int 21h
    
    
    inc bl
    
    loop inmang  
    
    mov ah, 9
    lea dx, enter
    int 21h
    
    mov ah, 2 
    mov dl, tong
    add dl, 30h
    int 21h
    
    mov ah, 9
    lea dx, enter
    int 21h
    
     
    mov cl, n  
    
innguoc:       
    mov ah, 2 
    pop dx 
    add dl, 30h
    int 21h
    

    loop innguoc   
    
    
    mov ah, 0eh
    int 21h
    
        
    
main endp

end main