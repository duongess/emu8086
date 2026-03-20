.model small
.stack 100
.data
    msg1 DB 'Hien thi ky tu ra man hinh', 10, 13, '$'
    msg2 DB 'Ban da hoan thanh cong viec', 10, 13, '$'
    kyTu DB ?
    enter DB 10, 13, '$'

.code
main PROC
    mov ax, @data
    mov ds, ax

    mov ah, 8
    int 21h
    mov kyTu, al

    lea dx, msg1
    mov ah, 9
    int 21h 
    
    sub kytu, 20h
    
    mov ah, 2
    mov dl, kyTu
    int 21h 
    
    mov ah, 2
    mov dl, enter
    int 21h

    lea dx, msg2
    mov ah, 9
    int 21h

    mov ah, 4Ch
    int 21h
main ENDP
END main