.Model Small
.Stack 100
.Data
    CLRF DB 0Ah, 0Dh, '$'
    MSG1 DB "Hien thi chuoi ky tu ra man hinh: ", '$'      
    MSG2 DB "Ban da hoan thanh cong viec", '$'   
    MSG3 DB "Hien thi do dai chuoi ky tu ra man hinh: ", '$'
    buffer DB 20
           DB 0
           DB 20 DUP(?)
    
MAIN Proc
    MOV AX, @Data
    MOV DS, AX
    
    ;nhap chuoi ki tu 
    MOV AH, 0Ah
    LEA DX, buffer
    INT 21H
    
    
    ;xuong dong ve dau dong                           
    MOV AH, 9
    LEA DX, CLRF
    INT 21H
    
    MOV BL, buffer[1] ;lay do dai thuc te vao BL 
    MOV BH, 0         ; 
    MOV AL, '$'       ;ki tu can chen 
    
    

    LEA SI, buffer[2] ;
    MOV [SI+BX], AL   ; 
    
    ;thong bao hien thi chuoi ki tu         
    MOV AH, 9
    LEA DX, MSG3
    INT 21H

    
    ;hien thi chuoi ki tu da nhap                                    
    ;MOV AH, 9
    ;LEA DX, buffer[2]
    ;INT 21H 
             
    MOV AX, 0         ; Xoa AX
    MOV AL, BL        ; Chuyen do dai tu BL sang AX de chia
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
    
    ;thong bao ket thuc         
    MOV AH, 9
    LEA DX, MSG2
    INT 21H
    
    MOV AH, 4Ch
    MOV AL, 00
    INT 21H
    
MAIN Endp    
END MAIN