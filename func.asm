.Model Small
.Stack 100
.Data
    CLRF DB 0Ah, 0Dh, '$'
    MSG1 DB "x = ", '$'      
    MSG2 DB "y = ", '$'   
    MSG3 DB "30x + y = ", '$'
    x DB ?  
    y DB ?
    
MAIN Proc
    MOV AX, @Data
    MOV DS, AX
    
    
    ; nhap x
    lea dx, msg1
    call nhap
    mov x, al 
    
    ; nhap y
    lea dx, msg2
    call nhap
    mov y, al
    
                              
    mov ah, 1
    int 21h
    sub al, '0'
    mov y, al
    
    
    ;xuong dong ve dau dong                           
    MOV AH, 9
    LEA DX, CLRF
    INT 21H  
    
    
    
    
    ;tinh toan
    xor ah, ah
    mov al, x
    mov bl, 30
    mul bl
    
    mov bl, y     
    mov bh, 0
    add ax, bx
    
    push ax
    
    ;thong bao hien thi chuoi ki tu         
    MOV AH, 9
    LEA DX, MSG3
    INT 21H

             
    pop ax
    
    MOV CX, 0         ; Khoi tao bien dem so chu so
    MOV BX, 10        ; So chia la 10
    
CHIA_SO:
    MOV DX, 0         ; Xoa DX truoc khi chia (vi DIV chia DX:AX cho BX)
    DIV BX            ; AX / 10 -> Thuong luu vao AX, Du luu vao DX
    PUSH DX           ; Day so du (chu so) vao Stack
    INC CX            ; Tang bien dem so luong chu so
    CMP AX, 0         ; Kiem tra thuong bang 0 chua?
    JNE CHIA_SO       ; Neu chua bang 0 thi chia tiep
    
HIEN_THI_SO:
    POP DX            ; Lay chu so tu Stack ra
    ADD DL, 30h       ; Cong them 30h ('0') de chuyen sang ma ASCII
    MOV AH, 2         ; Ham in ky tu
    INT 21H
    LOOP HIEN_THI_SO  ; Lap lai CX lan       
    
    
    ;xuong dong ve dau dong                           
    MOV AH, 9
    LEA DX, CLRF
    INT 21H
    
    
    MOV AH, 4Ch
    MOV AL, 00
    INT 21H
    
MAIN Endp 

nhap proc  
    ; hien thi thong bao 
    mov ah, 9
    int 21h
                              
    mov ah, 1
    int 21h
    sub al, '0'
    push ax 
    
     ;xuong dong ve dau dong                           
    MOV AH, 9
    LEA DX, CLRF
    INT 21H
    
    pop ax
    ret 
    
nhap endp

END MAIN