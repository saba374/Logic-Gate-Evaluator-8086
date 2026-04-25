; Logic Gate Evaluator for emu8086 - 4 Input Version
; Supports AND, OR, NOT, NAND, NOR, XOR, XNOR gates with 4 inputs

.MODEL SMALL
.STACK 100h
.DATA
    ; Menu strings
    title_msg DB 13,10,'====== LOGIC GATE EVALUATOR (4 INPUTS) ======',13,10,'$'
    menu_msg DB 13,10,'Select Gate:',13,10
             DB '1. AND Gate',13,10
             DB '2. OR Gate',13,10
             DB '3. NOT Gate (uses only Input A)',13,10
             DB '4. NAND Gate',13,10
             DB '5. NOR Gate',13,10
             DB '6. XOR Gate',13,10
             DB '7. XNOR Gate',13,10
             DB '8. Exit',13,10
             DB 'Choice: $'
    
    input1_msg DB 13,10,'Enter Input A (0 or 1): $'
    input2_msg DB 'Enter Input B (0 or 1): $'
    input3_msg DB 'Enter Input C (0 or 1): $'
    input4_msg DB 'Enter Input D (0 or 1): $'
    
    gate_names DB 13,10,'Gate: $'
    and_name DB 'AND$'
    or_name DB 'OR$'
    not_name DB 'NOT$'
    nand_name DB 'NAND$'
    nor_name DB 'NOR$'
    xor_name DB 'XOR$'
    xnor_name DB 'XNOR$'
    
    inputs_msg DB 13,10,'Inputs: A=$'
    b_msg DB ' B=$'
    c_msg DB ' C=$'
    d_msg DB ' D=$'
    output_msg DB 13,10,'Output: $'
    
    invalid_msg DB 13,10,'Invalid input! Use 0 or 1 only.',13,10,'$'
    continue_msg DB 13,10,13,10,'Press any key to continue...$'
    goodbye_msg DB 13,10,'Thank you for using Logic Gate Evaluator!',13,10,'$'
    
    ; Variables
    choice DB ?
    inputA DB ?
    inputB DB ?
    inputC DB ?
    inputD DB ?
    output DB ?

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
MAIN_LOOP:
    ; Clear screen
    CALL CLEAR_SCREEN
    
    ; Display title
    LEA DX, title_msg
    CALL PRINT_STRING
    
    ; Display menu
    LEA DX, menu_msg
    CALL PRINT_STRING
    
    ; Get choice
    CALL GET_CHAR
    MOV choice, AL
    
    ; Check exit
    CMP AL, '8'
    JE EXIT_PROGRAM
    
    ; Validate choice
    CMP AL, '1'
    JL INVALID_CHOICE
    CMP AL, '7'
    JG INVALID_CHOICE
    
    ; Check if NOT gate (only needs one input)
    CMP AL, '3'
    JE NOT_GATE_INPUT
    
    ; Get four inputs for other gates
    LEA DX, input1_msg
    CALL PRINT_STRING
    CALL GET_INPUT
    MOV inputA, AL
    
    LEA DX, input2_msg
    CALL PRINT_STRING
    CALL GET_INPUT
    MOV inputB, AL
    
    LEA DX, input3_msg
    CALL PRINT_STRING
    CALL GET_INPUT
    MOV inputC, AL
    
    LEA DX, input4_msg
    CALL PRINT_STRING
    CALL GET_INPUT
    MOV inputD, AL
    
    JMP EVALUATE_GATE
    
NOT_GATE_INPUT:
    ; Get one input for NOT gate
    LEA DX, input1_msg
    CALL PRINT_STRING
    CALL GET_INPUT
    MOV inputA, AL
    MOV inputB, 0
    MOV inputC, 0
    MOV inputD, 0
    
EVALUATE_GATE:
    ; Display gate name and inputs
    LEA DX, gate_names
    CALL PRINT_STRING
    
    ; Display appropriate gate name
    MOV AL, choice
    CMP AL, '1'
    JE DISP_AND
    CMP AL, '2'
    JE DISP_OR
    CMP AL, '3'
    JE DISP_NOT
    CMP AL, '4'
    JE DISP_NAND
    CMP AL, '5'
    JE DISP_NOR
    CMP AL, '6'
    JE DISP_XOR
    CMP AL, '7'
    JE DISP_XNOR
    
DISP_AND:
    LEA DX, and_name
    CALL PRINT_STRING
    JMP SHOW_INPUTS
    
DISP_OR:
    LEA DX, or_name
    CALL PRINT_STRING
    JMP SHOW_INPUTS
    
DISP_NOT:
    LEA DX, not_name
    CALL PRINT_STRING
    JMP SHOW_INPUTS
    
DISP_NAND:
    LEA DX, nand_name
    CALL PRINT_STRING
    JMP SHOW_INPUTS
    
DISP_NOR:
    LEA DX, nor_name
    CALL PRINT_STRING
    JMP SHOW_INPUTS
    
DISP_XOR:
    LEA DX, xor_name
    CALL PRINT_STRING
    JMP SHOW_INPUTS
    
DISP_XNOR:
    LEA DX, xnor_name
    CALL PRINT_STRING
    
SHOW_INPUTS:
    ; Display inputs
    LEA DX, inputs_msg
    CALL PRINT_STRING
    MOV DL, inputA
    ADD DL, '0'
    CALL PRINT_CHAR
    
    ; Show B, C, D only if not NOT gate
    MOV AL, choice
    CMP AL, '3'
    JE SKIP_BCD
    
    LEA DX, b_msg
    CALL PRINT_STRING
    MOV DL, inputB
    ADD DL, '0'
    CALL PRINT_CHAR
    
    LEA DX, c_msg
    CALL PRINT_STRING
    MOV DL, inputC
    ADD DL, '0'
    CALL PRINT_CHAR
    
    LEA DX, d_msg
    CALL PRINT_STRING
    MOV DL, inputD
    ADD DL, '0'
    CALL PRINT_CHAR
    
SKIP_BCD:
    ; Evaluate based on choice
    MOV AL, choice
    CMP AL, '1'
    JE AND_GATE
    CMP AL, '2'
    JE OR_GATE
    CMP AL, '3'
    JE NOT_GATE
    CMP AL, '4'
    JE NAND_GATE
    CMP AL, '5'
    JE NOR_GATE
    CMP AL, '6'
    JE XOR_GATE
    CMP AL, '7'
    JE XNOR_GATE
    
AND_GATE:
    MOV AL, inputA
    AND AL, inputB
    AND AL, inputC
    AND AL, inputD
    MOV output, AL
    JMP SHOW_RESULT
    
OR_GATE:
    MOV AL, inputA
    OR AL, inputB
    OR AL, inputC
    OR AL, inputD
    MOV output, AL
    JMP SHOW_RESULT
    
NOT_GATE:
    MOV AL, inputA
    XOR AL, 1
    MOV output, AL
    JMP SHOW_RESULT
    
NAND_GATE:
    MOV AL, inputA
    AND AL, inputB
    AND AL, inputC
    AND AL, inputD
    XOR AL, 1
    MOV output, AL
    JMP SHOW_RESULT
    
NOR_GATE:
    MOV AL, inputA
    OR AL, inputB
    OR AL, inputC
    OR AL, inputD
    XOR AL, 1
    MOV output, AL
    JMP SHOW_RESULT
    
XOR_GATE:
    MOV AL, inputA
    XOR AL, inputB
    XOR AL, inputC
    XOR AL, inputD
    MOV output, AL
    JMP SHOW_RESULT
    
XNOR_GATE:
    MOV AL, inputA
    XOR AL, inputB
    XOR AL, inputC
    XOR AL, inputD
    XOR AL, 1
    MOV output, AL
    
SHOW_RESULT:
    ; Display result
    LEA DX, output_msg
    CALL PRINT_STRING
    
    MOV DL, output
    ADD DL, '0'
    CALL PRINT_CHAR
    
    ; Wait for key
    LEA DX, continue_msg
    CALL PRINT_STRING
    CALL GET_CHAR
    
    JMP MAIN_LOOP
    
INVALID_CHOICE:
    LEA DX, invalid_msg
    CALL PRINT_STRING
    LEA DX, continue_msg
    CALL PRINT_STRING
    CALL GET_CHAR
    JMP MAIN_LOOP
    
EXIT_PROGRAM:
    LEA DX, goodbye_msg
    CALL PRINT_STRING
    
    MOV AH, 4Ch
    INT 21h
MAIN ENDP

; Procedure to print string
PRINT_STRING PROC
    MOV AH, 09h
    INT 21h
    RET
PRINT_STRING ENDP

; Procedure to print character
PRINT_CHAR PROC
    MOV AH, 02h
    INT 21h
    RET
PRINT_CHAR ENDP

; Procedure to get character
GET_CHAR PROC
    MOV AH, 01h
    INT 21h
    RET
GET_CHAR ENDP

; Procedure to get and validate input (0 or 1)
GET_INPUT PROC
INPUT_LOOP:
    CALL GET_CHAR
    CMP AL, '0'
    JE VALID_INPUT
    CMP AL, '1'
    JE VALID_INPUT
    
    ; Invalid input
    LEA DX, invalid_msg
    CALL PRINT_STRING
    LEA DX, input1_msg
    CALL PRINT_STRING
    JMP INPUT_LOOP
    
VALID_INPUT:
    SUB AL, '0'  ; Convert to numeric
    RET
GET_INPUT ENDP

; Procedure to clear screen
CLEAR_SCREEN PROC
    MOV AH, 00h
    MOV AL, 03h
    INT 10h
    RET
CLEAR_SCREEN ENDP

END MAIN