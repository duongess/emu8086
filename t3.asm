.MODEL SMALL
.STACK 100H
.DATA
    N       DB ?
    ARR_A   DB 100 DUP(?)
    ARR_B   DB 100 DUP(?)
    ARR_C   DB 100 DUP(?)
    
    ; --- Cac cau thong bao ---
    MSG_N     DB 10, 13, 'Nhap so luong N: $'
    MSG_A     DB 10, 13, '--- Nhap Mang A (Canh a) ---$'
    MSG_B     DB 10, 13, '--- Nhap Mang B (Canh b) ---$'
    MSG_C     DB 10, 13, '--- Nhap Mang C (Canh c) ---$'
    
    MSG_NHAP  DB 10, 13, 'Nhap phan tu thu $'
    MSG_2CHAM DB ': $'
    
    ; --- Thong bao cho phan xet duyet ---
    MSG_XET   DB 10, 13, '-> Xet i=$'
    MSG_VAL_C DB ': C=$'
    MSG_VAL_B DB ' , B=$'
    
    MSG_THOA  DB ' (Thoa C<B). DT Tam Giac(a,c)=$'
    MSG_SKIP  DB ' (Loai vi C>=B)$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; ==========================================
    ; 1. NHAP DU LIEU
    ; ==========================================
    ; --- Nhap N ---
    MOV AH, 9
    LEA DX, MSG_N
    INT 21H
    CALL NHAP_SO
    MOV N, AL
    
    ; Kiem tra neu N=0 thi thoat luon (Tranh loi lap vo han)
    CMP AL, 0
    JE KET_THUC_CHUONG_TRINH

    ; --- Nhap Mang A ---
    MOV AH, 9
    LEA DX, MSG_A
    INT 21H
    LEA SI, ARR_A       ; SI tro vao mang A
    CALL NHAP_MANG
    
    ; --- Nhap Mang B ---
    MOV AH, 9
    LEA DX, MSG_B
    INT 21H
    LEA SI, ARR_B       ; SI tro vao mang B
    CALL NHAP_MANG
    
    ; --- Nhap Mang C ---
    MOV AH, 9
    LEA DX, MSG_C
    INT 21H
    LEA SI, ARR_C       ; SI tro vao mang C
    CALL NHAP_MANG

    ; ==========================================
    ; 2. XU LY: DOC LAN LUOT VA TINH TOAN
    ; ==========================================
    MOV CL, N           ; Khoi tao bien dem vong lap
    MOV CH, 0
    MOV SI, 0           ; Index chay tu 0
    
MAIN_LOOP:
    ; [QUAN TRONG] Cat CX cua vong lap chinh vao Stack
    ; De cac lenh in an/tinh toan ben trong khong lam hong no
    PUSH CX             

    ; --- A. Hien thi thong tin dang xet ---
    MOV AH, 9
    LEA DX, MSG_XET     ; In "-> Xet i="
    INT 21H
    MOV AX, SI
    CALL IN_SO_16BIT    ; In so thu tu i
    
    MOV AH, 9
    LEA DX, MSG_VAL_C   ; In ": C="
    INT 21H
    MOV AL, ARR_C[SI]   ; Lay C[i]
    MOV AH, 0
    CALL IN_SO_16BIT
    
    MOV AH, 9
    LEA DX, MSG_VAL_B   ; In " , B="
    INT 21H
    MOV AL, ARR_B[SI]   ; Lay B[i]
    MOV AH, 0
    CALL IN_SO_16BIT
    
    ; --- B. So sanh C voi B ---
    MOV AL, ARR_C[SI]
    MOV BL, ARR_B[SI]
    CMP AL, BL
    JAE KHONG_THOA_MAN  ; Neu C >= B thi nhay sang cho loai bo
    
    ; --- C. Truong hop Thoa man (C < B) ---
    MOV AH, 9
    LEA DX, MSG_THOA
    INT 21H
    
    ; Lay canh a va canh c de tinh
    MOV AL, ARR_A[SI]
    MOV BL, ARR_C[SI]
    CALL TINH_DT_CO_THAP_PHAN ; Tinh va in ket qua
    JMP XONG_MOT_VONG

KHONG_THOA_MAN:
    MOV AH, 9
    LEA DX, MSG_SKIP
    INT 21H

XONG_MOT_VONG:
    ; [QUAN TRONG] Lay lai CX de vong lap chinh tiep tuc dem dung
    POP CX              
    
    INC SI              ; Tang chi so mang
    LOOP MAIN_LOOP      ; Giam CX, neu > 0 thi quay lai

KET_THUC_CHUONG_TRINH:
    MOV AH, 4CH
    INT 21H
MAIN ENDP

; ==========================================================
; THU TUC 1: NHAP MANG (Day du)
; ==========================================================
NHAP_MANG PROC
    PUSH CX             ; Bao ve CX
    MOV CL, N
    MOV CH, 0
    MOV DI, 0           ; Dung DI de dem thu tu in ra man hinh

LOOP_NHAP:
    MOV AH, 9
    LEA DX, MSG_NHAP    ; In "Nhap phan tu thu "
    INT 21H
    
    MOV AX, DI
    CALL IN_SO_16BIT    ; In so thu tu
    
    MOV AH, 9
    LEA DX, MSG_2CHAM   ; In ": "
    INT 21H
    
    CALL NHAP_SO        ; Nhap gia tri vao AL
    MOV [SI], AL        ; Luu vao mang
    
    INC SI
    INC DI
    LOOP LOOP_NHAP
    
    POP CX              ; Tra CX
    RET
NHAP_MANG ENDP

; ==========================================================
; THU TUC 2: TINH DIEN TICH (S = a*c/2) - Co so thap phan
; ==========================================================
TINH_DT_CO_THAP_PHAN PROC
    PUSH AX
    PUSH BX
    PUSH DX
    
    ; 1. Nhan a voi c (Ket qua trong AX)
    MOV AH, 0           ; AX = a
    MOV BH, 0           ; BX = c
    MUL BX              ; AX = a*c
    
    ; 2. Chia cho 2
    MOV BX, 2
    MOV DX, 0
    DIV BX              ; AX = Thuong, DX = Du
    
    ; 3. In phan nguyen
    PUSH DX             ; Cat so du
    CALL IN_SO_16BIT
    
    ; 4. In dau cham
    MOV AH, 2
    MOV DL, '.'
    INT 21H
    
    ; 5. Xu ly phan thap phan
    POP DX
    CMP DX, 1           ; Neu du 1 thi la .5
    JE IN_NAM
    
    MOV DL, '0'         ; Neu du 0 thi la .0
    JMP DONE_PRINT
    
IN_NAM:
    MOV DL, '5'

DONE_PRINT:
    MOV AH, 2
    INT 21H
    
    POP DX
    POP BX
    POP AX
    RET
TINH_DT_CO_THAP_PHAN ENDP

; ==========================================================
; THU TUC 3: NHAP SO (1 hoac 2 chu so)
; ==========================================================
NHAP_SO PROC
    PUSH BX
    PUSH CX
    
    MOV AH, 01h
    INT 21h
    SUB AL, '0'
    MOV BL, AL          ; Luu so dau tien
    
    MOV AH, 01h
    INT 21h
    CMP AL, 13          ; Check Enter
    JE MOT_SO
    
    SUB AL, '0'         ; So thu 2
    MOV CL, AL
    MOV AL, BL
    MOV BL, 10
    MUL BL
    ADD AL, CL
    JMP DONE_NHAP_SO
    
MOT_SO:
    MOV AL, BL
DONE_NHAP_SO:
    POP CX
    POP BX
    RET
NHAP_SO ENDP

; ==========================================================
; THU TUC 4: IN SO 16-BIT (In moi so nguyen duong)
; ==========================================================
IN_SO_16BIT PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    MOV CX, 0
    MOV BX, 10
CHIA_LAY_DU:
    MOV DX, 0
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE CHIA_LAY_DU

IN_RA_MH:
    POP DX
    ADD DL, '0'
    MOV AH, 2
    INT 21H
    LOOP IN_RA_MH
    
    POP DX
    POP CX
    POP BX
    POP AX
    RET
IN_SO_16BIT ENDP

END MAIN