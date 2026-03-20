.model small
.stack 100
.data   
    
    buffer db 50, ?, 50 dup(?)
    
    enter db 13, 10, "$" 
    

.code
main proc
    mov ax, @data
    mov ds, ax  
    
    
    lea dx, buffer
    mov ah, 0ah   
    int 21h  
    
    lea dx, enter
    mov ah, 9
    int 21h
    
           
    mov cl, buffer[1]
    xor bx, bx
laychuoinguoc: 
    mov dl, buffer[2 + bx]
    xor dh, dh
    push dx
    inc bx
    loop laychuoinguoc
    
    mov cl, buffer[1]
innguocchuoi:
    pop dx
    mov ah, 2
    int 21h 
    
    loop innguocchuoi       
    
    mov ah, 0eh
    int 21h

main endp

end main