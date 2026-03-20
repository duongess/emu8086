.model small
.stack 100
.data         
    s db 50, ?, 50 dup(?)
    
    matrankytu db 256 dup(?)   
    
    msg1 db "nhap chuoi: $"
    msg2 db 13, 10, "ky tu nhieu nhat la: $" 
    msg3 db " voi $"
    msg4 db "ky tu"
    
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
    
    lea dx, msg2
    mov ah, 9
    int 21h
    
    xor cx, cx
    mov cl, s[1]
    
    xor si, si
laptungkytu:        
    mov al, s[2 + si]    
    xor ah, ah
    mov di, ax
    mov dl, matrankytu[di]
    inc dl 
    mov matrankytu[di], dl
    
    inc si
    loop laptungkytu  
    
    mov cx, 256
    xor si, si   
    mov al, 0
timmax:   
    mov bl, matrankytu[si]  
    
    cmp al, bl 
    jge sonhohon 
    
    mov al, bl  
    mov dx, si
    
sonhohon:
        
    
    inc si
    loop timmax 
    push ax
    
    mov ah, 2
    int 21h 
    
    lea dx, msg3
    mov ah, 9
    int 21h 
    
    pop ax
    mov dl, al
    add dl, 30h
    mov ah, 2
    int 21h
    
    lea dx, msg4
    mov ah, 9
    int 21h  
      
    
    
    mov ah, 4ch
    int 21h
    
    

main endp
end main