.MODEL SMALL
MESSAGE MACRO  LAB 
  MOV AH,9
  LEA DX,LAB
  INT 21H 
  ENDM
.STACK 100H
.DATA
            NAME              DB 25 DUP("?")
            VAR                   DW "0$"
            CSCOURE           DB "0$"
            JSCOURE            DB "0$"
            CSHPCOURE        DB "0$"
            TOTAL1             DB "0$"
       WEL                          DB 10,13,"                    WELLCOME    $"
       M1A                          DB 0DH,0AH,'========================================$'
       M1B                          DB 0DH,0AH,'    WELCOME TO PROGRAMMING QUIZ APP    $'
       M1C                          DB 0DH,0AH,'========================================$'
      NEWLINE                  DB 0AH,0DH,10,13,"$"

        D1              DB      0DH,0AH,'1. C++ Quiz$'
       D2               DB     0DH,0AH,'2. Java Quiz$'
       D3               DB     0DH,0AH,'3. C# Quiz$'
       D4              DB      0DH,0AH,'4. Show Results & Exit$'
       D6              DB      0DH,0AH,'Choose option (1-4): $'
      INV            DB      0DH,0AH,'Invalid choice! Try again.$'


      M1          DB       10,13,"ENTER YOUR NAME : $"
      M2         DB       10,13,"THANK YOU FOR PLAYING THIS GAME $"

        CMENU      DB    10,13,10,13,"C++ SOCURE    : $"
        JMENU       DB    10,13,10,13,"JAVA SOCURE    : $"
       CMMENU    DB   10,13,10,13,"C# SOCURE    : $"
      T_VALUE     DB   10,13,10,13,"TOTAL SCOURE     : $"




            C0      DB      0DH,0AH,0DH,0AH,'========== C++ QUIZ ==========$'
            C1Q1  DB      0DH,0AH,0DH,0AH,'Q1: What does OOP stand for?$'
            C1O1    DB    0DH,0AH,'1) Object Oriented Programming',0DH,0AH,'2) Object Oriented Protocol',0DH,0AH,'3) Operator Overloading Process',0DH,0AH,'Your answer: $'
            C1Q2   DB    0DH,0AH,0DH,0AH,'Q2: Which operator is used for pointer dereferencing?$'
            C2O   DB      0DH,0AH,'1) *',0DH,0AH,'2) &',0DH,0AH,'3) ->',0DH,0AH,'Your answer: $'
           C1Q3   DB     0DH,0AH,0DH,0AH,'Q3: Is C++ case sensitive?$'
            C3O   DB      0DH,0AH,'1) Yes',0DH,0AH,'2) No',0DH,0AH,'3) Sometimes',0DH,0AH,'Your answer: $'
          C1Q4   DB    0DH,0AH,0DH,0AH,'Q4: Which is the correct file extension for C++?$'
           C4O   DB      0DH,0AH,'1) .c',0DH,0AH,'2) .cpp',0DH,0AH,'3) .cp',0DH,0AH,'Your answer: $'


          J0    DB     0DH,0AH,0DH,0AH,'========== JAVA QUIZ ==========$'
         JQ1   DB    0DH,0AH,0DH,0AH,'Q1: Java is a _____ language.$'
        JO1   DB    0DH,0AH,'1) Procedural',0DH,0AH,'2) Functional',0DH,0AH,'3) Object-Oriented',0DH,0AH,'Your answer: $'
       JQ2   DB   0DH,0AH,0DH,0AH,'Q2: Which method is the entry point of Java program?$'
      JO2    DB   0DH,0AH,'1) main()',0DH,0AH,'2) start()',0DH,0AH,'3) run()',0DH,0AH,'Your answer: $'
      JQ3     DB   0DH,0AH,0DH,0AH,'Q3: JVM stands for?$'
      JO3      DB   0DH,0AH,'1) Java Virtual Memory',0DH,0AH,'2) Java Virtual Machine',0DH,0AH,'3) Java Variable Method',0DH,0AH,'Your answer: $'
     JQ4       DB   0DH,0AH,0DH,0AH,'Q4: Java is platform independent?$'
     JO4      DB    0DH,0AH,'1) False',0DH,0AH,'2) True',0DH,0AH,'3) Depends',0DH,0AH,'Your answer: $'


      CS0    DB    0DH,0AH,0DH,0AH,'========== C# QUIZ ==========$'
     CSQ1    DB   0DH,0AH,0DH,0AH,'Q1: C# was developed by?$'
     CSO1   DB     0DH,0AH,'1) Oracle',0DH,0AH,'2) Microsoft',0DH,0AH,'3) Google',0DH,0AH,'Your answer: $'
      CSQ2   DB     0DH,0AH,0DH,0AH,'Q2: Which framework is used for C#?$'
     CSO2    DB     0DH,0AH,'1) .NET',0DH,0AH,'2) Node.js',0DH,0AH,'3) Django',0DH,0AH,'Your answer: $'
     CSQ3    DB    0DH,0AH,0DH,0AH,'Q3: C# is similar to which language?$'
     CSO3    DB    0DH,0AH,'1) Python',0DH,0AH,'2) JavaScript',0DH,0AH,'3) Java',0DH,0AH,'Your answer: $'
     CSQ4   DB   0DH,0AH,0DH,0AH,'Q4: Which keyword is used for inheritance in C#?$'
      CSO4   DB   0DH,0AH,'1) extends',0DH,0AH,'2) :',0DH,0AH,'3) inherits',0DH,0AH,'Your answer: $'

   O1 DB 10,13,"OPTION 1 IS CORRECT $"
  O2 DB 10,13,"OPTION 2 IS CORRECT $"
  O3 DB 10,13,"OPTION 3 IS CORRECT $"
  C DB 10,13," YOU ARE  CORRECT $" 



.CODE
MAIN PROC 
    MOV AX,@DATA
    MOV DS,AX
    MOV ES,AX
    CALL MENU
    ;CALL OUTPUT_NAME
    MESSAGE NEWLINE 
    MESSAGE NEWLINE 
    MESSAGE M2
    MESSAGE  M1A 
    
    
    MOV AH,4CH
    INT 21H
    MAIN ENDP
MENU PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX 
    
   
   MESSAGE M1A
   MESSAGE M1B
   MESSAGE M1C
   
    
    ;CALL NAME_ENTER 
    CALL MAIN_MENU
    
    
    
    
    POP AX
    POP BX
    POP CX
    POP DX
    RET
    MENU ENDP
MAIN_MENU PROC 
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
REPEAT:    
    
    MESSAGE M1A
    MESSAGE D1
    MESSAGE D2
    MESSAGE D3
    MESSAGE D4
    MESSAGE M1A
    MESSAGE D6
  
            
    MOV AH,1
    INT 21H
    MOV BL,AL
    
    CMP BL,"1"
    JE  CPLUS
    
    CMP AL,"2"
    JE JAVA
    
    CMP AL,"3"
    JE CSHARP 
    
    CMP AL,"4"
    JE END
     
     
    CMP AL,"1"
    JL INVALID
    
    CMP AL,"4"
    JG INVALID
    JMP REPEAT
    
    
    
    
CPLUS:

      CALL C_QUIZ 
      JMP REPEAT
      
JAVA:
    CALL JAVA_QUIZ 
    JMP REPEAT

CSHARP:
      CALL CSHARP_QUIZ 
      JMP REPEAT
      
INVALID:  
   MESSAGE INV
   JMP REPEAT
    
END:
    MESSAGE CMENU
    MESSAGE CSCOURE
    MESSAGE JMENU
    MESSAGE JSCOURE
    MESSAGE CMMENU
    MESSAGE CSHPCOURE
    MESSAGE T_VALUE
   
    
    
     
      MOV AL,CSCOURE
      MOV BL,CSHPCOURE
      MOV CL,JSCOURE 
      
      ADD AL,BL
      ADD AL,CL
      
      SUB AL,60H
      MOV TOTAL1,AL
      
      MOV AH,2
      MOV DL,AL
      INT 21H
      
      MOV DL,"/"
      INT 21H
      MOV DL,"1"
      INT 21H
      MOV DL,"2"
      INT 21H
      
      
    
    POP AX
    POP BX
    POP CX
    POP DX
    RET
    
MAIN_MENU ENDP
C_QUIZ PROC 
     PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX  
    
    MOV AL,"0"
    MOV CSCOURE,AL
    
    
    MESSAGE M1A
    MESSAGE C0
    MESSAGE C1Q1
    MESSAGE C1O1
    
    
    MOV AH,1
    INT 21H  
    
    CMP AL,'1'
    JNE NEXTC1
    INC CSCOURE
    MESSAGE C
NEXTC1: 
    MESSAGE O1
  
    MESSAGE C1Q2
    MESSAGE C2O
    
    MOV AH,1
    INT 21H 
    
    CMP AL,'1'
    JNE NEXTC2
    INC CSCOURE
    MESSAGE C
NEXTC2:
    MESSAGE O1 
    MESSAGE C1Q3
    MESSAGE C3O
     
    MOV AH,1
    INT 21H 
    
    CMP AL,'1'
    JNE NEXTC3
    MESSAGE C
    INC CSCOURE
NEXTC3:
    MESSAGE O1 
    MESSAGE C1Q4
    MESSAGE C4O
   
    
    MOV AH,1
    INT 21H 
    
    CMP AL,'2'
    JNE ENDC
     MESSAGE C
    
    INC CSCOURE
ENDC:
     MESSAGE O2 
    
    MESSAGE CMENU
    MESSAGE CSCOURE
   
    POP AX
    POP BX
    POP CX
    POP DX
    RET 
    
    
    C_QUIZ ENDP 
 JAVA_QUIZ PROC
    
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
   
   MOV AL,"0"
   MOV JSCOURE,AL
   
    
    MESSAGE J0
    MESSAGE JQ1
    MESSAGE JO1
    
    MOV AH,1
    INT 21H
    CMP AL,'3'
    JNE NEXTJ1 
     MESSAGE C
    INC JSCOURE
NEXTJ1:
    MESSAGE O3
    MESSAGE JQ2
    MESSAGE JO2
  
    MOV AH,1
    INT 21H
    CMP AL,'1'
    JNE NEXTJ2
     MESSAGE C
    INC JSCOURE
NEXTJ2:
    MESSAGE O1
    MESSAGE JQ3
    MESSAGE JO3
    
    MOV AH,1
    INT 21H
    CMP AL,'2'
    JNE NEXTJ3 
     MESSAGE C
    INC JSCOURE
NEXTJ3:
   MESSAGE O2
   MESSAGE JQ4
   MESSAGE JO4
   
    MOV AH,1
    INT 21H
    CMP AL,'2'
    JNE ENDJ
    MESSAGE C
    INC JSCOURE
ENDJ:
    MESSAGE O2 
    MESSAGE JMENU
    MESSAGE JSCOURE
    
    POP AX
    POP BX
    POP CX
    POP DX
    RET
JAVA_QUIZ ENDP 


CSHARP_QUIZ PROC 
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    MOV AL,"0"
    MOV CSHPCOURE,AL
    MESSAGE CS0
    MESSAGE CSQ1
    MESSAGE CSO1
   
    MOV AH,1
    INT 21H
    CMP AL,'2'
    JNE NEXTCS1
     MESSAGE C
    INC CSHPCOURE
NEXTCS1:
    MESSAGE O2
    MESSAGE CSQ2
    MESSAGE CSO2
 
    MOV AH,1
    INT 21H
    CMP AL,'1'
    JNE NEXTCS2
    INC CSHPCOURE 
     MESSAGE C
NEXTCS2:
    MESSAGE O1
    MESSAGE CSQ3
    MESSAGE CSO3
    
    MOV AH,1
    INT 21H
    CMP AL,'3'
    JNE NEXTCS3
     MESSAGE C
    INC CSHPCOURE
NEXTCS3:
    MESSAGE O3
    MESSAGE CSQ4
    MESSAGE CSO4
  
    MOV AH,1
    INT 21H
    CMP AL,'2'
    JNE ENDCS
     MESSAGE C
    INC CSHPCOURE
ENDCS:
     MESSAGE O2
    MESSAGE CMMENU
    MESSAGE CSHPCOURE
     
    POP AX
    POP BX
    POP CX
    POP DX
    RET
CSHARP_QUIZ ENDP   
END MAIN