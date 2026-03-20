; multi-segment executable file template.

data segment
    ; add your data here!
    pkey db "press any key...$"  
    buffer db 50
           db 0
           db 50 dup(?) 
    
    msg1 db "hay nhap 1 chuoi ky tu", 10, 13 , "$"   
    msg2 db 10, 13, "ky tu da nhap: $" 
    msg 
    
ends

stack segment
    dw   128  dup(0)
ends

code segment
start:
; set segment registers:
    mov ax, data
    mov ds, ax
    mov es, ax

    ; In ra thong bao "hay nhap 1 chuoi ky tu"
    lea dx, msg1
    mov ah, 9
    int 21h

    ; Nhap chuoi
    lea dx, buffer
    mov ah, 0Ah
    int 21h

    ; In xuong dong
    lea dx, msg2
    mov ah, 9 
    int 21h

    lea dx, buffer[2]
    mov ah, 9
    int 21h 
    
    

    ; wait for any key....
    mov ah, 1
    int 21h

    mov ax, 4c00h ; exit to operating system.
    int 21h
ends

end start