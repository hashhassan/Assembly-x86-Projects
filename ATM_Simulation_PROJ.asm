.MODEL SMALL 
.STACK 100H
.DATA
    DESIGN DB '===================================$'
    WELCOME DB 13,10, '       WELCOME TO ATM SYSTEM$', 13,10
    INSERT DB 13,10, 'Insert Your Card... $'
    ENTERPIN DB 13,10, 'Enter PIN: $'
    WRONGPIN DB 13,10, 'Incorrect PIN! Try again.$'
    BLOCKED  DB 13,10, 'Your card has been blocked!$'
    SUCCESS  DB 13,10, 'Login Successful!$', 13,10
    
    M1 DB 13,10, 'YOU GOT  $'
    M2 DB '  ATTEMPTS LEFT $'
    
    D1 DB 13,10, '           MAIN MENU$'
    D2 DB 13,10, '         BALANCE INQUIRY$'
    D3 DB 13,10, '         CASH WITHDRAWL$'
    D4 DB 13,10, '            DEPOSIT$'
    D5 DB 13,10, '        CHANGE PIN$'

    MENU DB 13,10, '1. Balance Inquiry',13,10
            DB '2. Cash Withdrawal',13,10
            DB '3. Deposit Cash',13,10
            DB '4. Change PIN',13,10
            DB '5. Exit',13,10
            DB 'Choose Option: $'


    BALANCE      DB 13,10, 'Your Current Balance is: Rs. $'
    WITHDRAW     DB 13,10, 'Enter amount to withdraw: $'
    DEPOSIT      DB 13,10, 'Enter amount to deposit: $'
    INVALIDAMT   DB 13,10, 'Cannot Deposit Amount. Account Balance is Full!$'
    OUTOFRANGE   DB 13,10, 'Out of Range. Limit Reached! Account Limit is 30000 $'
    INSUFFICIENT DB 13,10, 'Insufficient balance!$'
    
    PROCESS      DB 13,10, 'Processing... $'
    DEPSUCCESS   DB 13,10, 'Amount Deposited Successfully!$'
    WITHSUCCESS  DB 13,10, 'Please collect your cash!$'
    UPDATEAMT   DB 13,10, 'Your updated balance is: Rs. $'

    CHANGEPIN    DB 13,10, 'Enter Current PIN: $'
    NEWPINMSG       DB 13,10, 'Enter New PIN: $'
    CONFIRMPINMSG   DB 13,10, 'Confirm New PIN: $'
    PINUPDATED   DB 13,10, 'PIN Updated Successfully!$'
    PINMISMATCH  DB 13,10, 'PINs Do Not Match! Try Again.$'
    CRNTPINMISMATCH DB 13,10, 'Current Pin Incorrect! Try Again.$'

    MINISTATEMENT    DB 13,10, 'MINI STATEMENT$'
    INVLAIDINPUT     DB 13,10, 'Invalid Input! Try Again.$'
    EXITMSG         DB 13,10, 'Thank you for using ATM Service!$'
    
    CORRECTPIN DB "2580"
    USERPIN DB 4 DUP(?)
    PINATTEMPT DB '4'
    
    TOTALBALANCE DW 30000
    
    CURRENTPIN DB 4 DUP(?)
    NEWPIN DB 4 DUP(?) 
    CONFIRMPIN DB 4 DUP(?)

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX
    
    MOV AH, 9
    LEA DX, DESIGN
    INT 21H
    
    LEA DX, WELCOME
    INT 21H
    CALL NEWLINE
    
    LEA DX, DESIGN 
    INT 21H
    
    LEA DX, INSERT
    INT 21H
    
PINAGAIN:
    CALL NEWLINE    
    LEA DX, ENTERPIN 
    INT 21H
    
    LEA DI, USERPIN
    MOV CX, 4
    
    CLD
    MOV AH, 1
INPUTPIN:
    INT 21H
    STOSB
    LOOP INPUTPIN
    
    MOV DI, 0
    
    LEA SI, CORRECTPIN
    LEA DI, USERPIN
    MOV CX, 4
    CLD
    
    REPE CMPSB
    JE CORRECTPIN1
    CALL NEWLINE
    
    MOV AH, 9
    LEA DX, WRONGPIN
    INT 21H
    
    CALL NEWLINE
    
    LEA DX, M1
    INT 21H
    
    DEC PINATTEMPT
    MOV AH, 2
    MOV DL, PINATTEMPT
    INT 21H
    
    MOV AH, 9
    LEA DX, M2
    INT 21H
    
    CMP PINATTEMPT, '0'
    JNE PINAGAIN
    
    MOV AH, 9
    LEA DX, BLOCKED
    INT 21H
    JMP EXITALL   
    
CORRECTPIN1:
    CALL NEWLINE
    MOV AH, 9
    LEA DX, SUCCESS
    INT 21H
    CALL NEWLINE  

MAINMENU:
    CALL NEWLINE
    CALL NEWLINE
    CALL NEWLINE
    MOV AH, 9
    LEA DX, DESIGN
    INT 21H
    
    LEA DX, D1
    INT 21H
    CALL NEWLINE
    
    LEA DX, DESIGN 
    INT 21H
   
    LEA DX, MENU
    INT 21H
    
    MOV AH, 1
    INT 21H
    CALL NEWLINE
    
    CMP AL, 49
    JL INVALID1
    
    CMP AL, 53
    JG INVALID1
    
    CMP AL, 49
    JE BALANCE1
    
    CMP AL, 50
    JE WITHDRAW1
    
    CMP AL, 51
    JE DEPOSIT1
    
    CMP AL, 52
    JE CHANGEPIN1
    
    CMP AL, 53
    JE EXITMSG1
    
    JMP INVALID1
    
BALANCE1:
    CALL NEWLINE
    MOV AH, 9
    LEA DX, DESIGN
    INT 21H
    
    LEA DX, D2
    INT 21H
    CALL NEWLINE
    
    LEA DX, DESIGN 
    INT 21H
    
    LEA DX, BALANCE 
    INT 21H
    
    MOV AX, TOTALBALANCE
    PUSH AX
    CALL DECOUT
    POP AX
    
    JMP MAINMENU

WITHDRAW1:
    CALL NEWLINE
    MOV AH, 9
    LEA DX, DESIGN
    INT 21H
    
    LEA DX, D3
    INT 21H
    CALL NEWLINE
    
    LEA DX, DESIGN 
    INT 21H
    
    LEA DX, WITHDRAW
    INT 21H
    
    CALL DECIN
    CMP AX, TOTALBALANCE
    JG INSUFFICENT
    
    CMP AX, 30000
    JG INSUFFICENT
    CMP AX, 0
    JLE INSUFFICENT  
    
    MOV BX, AX
    
    CALL NEWLINE
    MOV AH, 9
    LEA DX, PROCESS
    INT 21H
    CALL NEWLINE
    
    LEA DX, WITHSUCCESS
    INT 21H
    
    LEA DX, UPDATEAMT
    INT 21H
    
    SUB TOTALBALANCE, BX
    MOV AX, TOTALBALANCE
    CALL DECOUT
    
    
    JMP MAINMENU 
    
INSUFFICENT:
    MOV AH, 9
    LEA DX, INSUFFICIENT
    INT 21H
    
    JMP MAINMENU
    
DEPOSIT1:
    CALL NEWLINE
    MOV AH, 9
    LEA DX, DESIGN
    INT 21H
    
    LEA DX, D4
    INT 21H
    CALL NEWLINE
    
    LEA DX, DESIGN 
    INT 21H
    LEA DX, DEPOSIT
    INT 21H
    
    CALL DECIN
    MOV BX, TOTALBALANCE
    CMP BX, 30000
    JE BALANCEFULL
    
    CMP AX, 0
    JLE INVALID_DEPOSIT
    
    CMP AX, 30000
    JG OUTRANGE
    
    MOV BX, AX
    ADD BX, TOTALBALANCE 
    CMP BX, 30000
    JG OUTRANGE
    
    MOV TOTALBALANCE, BX
    
    CALL NEWLINE
    MOV AH, 9
    LEA DX, PROCESS
    INT 21H
    CALL NEWLINE
    
    LEA DX, DEPSUCCESS
    INT 21H
    
    LEA DX, UPDATEAMT
    INT 21H
    
    MOV AX, TOTALBALANCE
    CALL DECOUT
    
    JMP MAINMENU
    
INVALID_DEPOSIT:  
    CALL NEWLINE
    MOV AH, 9
    LEA DX, INSUFFICIENT
    INT 21H
    
    JMP MAINMENU
    
BALANCEFULL:
    CALL NEWLINE
    MOV AH, 9
    LEA DX, INVALIDAMT
    INT 21H
    
    JMP MAINMENU
    
OUTRANGE:
    SUB TOTALBALANCE, BX
    
    CALL NEWLINE
    MOV AH, 9
    LEA DX, OUTOFRANGE
    INT 21H
    
    JMP MAINMENU
    
CHANGEPIN1:
    CALL NEWLINE
    MOV AH, 9
    LEA DX, DESIGN
    INT 21H
    
    LEA DX, D5
    INT 21H
    CALL NEWLINE
    
    LEA DX, DESIGN 
    INT 21H
    LEA DX, CHANGEPIN
    INT 21H
    
    LEA DI, CURRENTPIN
    MOV CX, 4
    
    CLD
    MOV AH, 1
INCURRENTPIN:
    INT 21H
    STOSB
    LOOP INCURRENTPIN
    
    MOV DI, 0
    
    LEA SI, CORRECTPIN
    LEA DI, CURRENTPIN
    MOV CX, 4 
    CLD
    
    REPE CMPSB
    JE NEWPIN1
    
    CALL NEWLINE  
    MOV AH, 9
    LEA DX, CRNTPINMISMATCH
    INT 21H
    JMP CHANGEPIN1
    
NEWPIN1:
    CALL NEWLINE  
    MOV AH, 9
    LEA DX, NEWPINMSG
    INT 21H
    
    LEA DI, NEWPIN
    MOV CX, 4
    
    CLD
    MOV AH, 1
    
INNEWPIN:
    INT 21H
    STOSB
    LOOP INNEWPIN
    
    CALL NEWLINE  
    MOV AH, 9
    LEA DX, CONFIRMPINMSG
    INT 21H
    
    LEA DI, CONFIRMPIN
    MOV CX, 4
    
    CLD
    MOV AH, 1
    
INCONFIRMPIN:
    INT 21H
    STOSB
    LOOP INCONFIRMPIN
    
    MOV DI, 0
    
    LEA SI, NEWPIN
    LEA DI, CONFIRMPIN
    MOV CX, 4
    CLD
    
    REPE CMPSB
    JE UPDATEPIN
    
    CALL NEWLINE  
    MOV AH, 9
    LEA DX, PINMISMATCH
    INT 21H
    JMP NEWPIN1
    
UPDATEPIN:    
    MOV SI, 0
    MOV DI, 0
    
    LEA SI, NEWPIN
    LEA DI, CORRECTPIN
    MOV CX, 4
    CLD
    
    REP MOVSB
    
    CALL NEWLINE  
    MOV AH, 9
    LEA DX, PINUPDATED
    INT 21H 
    
    MOV PINATTEMPT, '4'
    
    JMP PINAGAIN
    
INVALID1:
    MOV AH, 9
    LEA DX, INVLAIDINPUT
    INT 21H
    
    JMP MAINMENU    
    
EXITMSG1:
    CALL NEWLINE 
    MOV AH, 9
    LEA DX, EXITMSG
    INT 21H       
          
EXITALL:   
    MOV AH, 4CH
    INT 21H
    MAIN ENDP 
    
INCLUDE C:\COAL 4\DECOUT_DECIN_PROC.ASM  

NEWLINE PROC
    PUSH AX
    PUSH DX
    
    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H
    
    POP DX
    POP AX
    RET 
    NEWLINE ENDP

END MAIN