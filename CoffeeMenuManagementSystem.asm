.MODEL SMALL 
    PRINTC MACRO C
        LEA DX, C
        INT 21H 
        ENDM
.STACK 100H
.DATA   
;-------------------- MAIN MENU -------------------------------  
SLOGAN DB "------------------------- COFFEE MENU -------------------------"
SELECTION DB 10, 13, "Please Select a Coffee Type from Options Below:."
NAMES DB 10, 13, "COFFEE TYPE                                 PRICES"
OPT1 DB 10, 13, "1.Espresso Base Coffees                     400-600PKR" 
OPT2 DB 10, 13, "2.Filtered or Brewed Coffees                350-500PKR"
OPT3 DB 10, 13, "3.Iced Coffees                              450-550PKR"
OPT4 DB 10, 13, "4.Special And Seasonal Coffees              500-650PKR"
OPT5 DB 10, 13, "5.Non-Caffeinated or Low-Caffeine Options   400-500PKR"
OPT6 DB 10, 13, "6.Milk Alternatives for Lattes              500-600PKR"
LC1 DB 10, 13,"$"

;-------------------- VARIANTS (SUB MENU) ----------------------  
TYPE DB 10, 13, "Please Enter Your Choice as a Decimal: $"

;--- ESPRESSO ---
E0 DB 10, 13, "You Selected Espresso Based Coffees,Please select a Specific Type from the Options Below:$"
E1 DB 10, 13, "101- Espresso      400PKR$"
E2 DB 10, 13, "102- Americano     450PKR$"
E3 DB 10, 13, "103- Cappuccino    500PKR$"
E4 DB 10, 13, "104- Latte         550PKR$"
E5 DB 10, 13, "105- Flat White    600PKR$"
E6 DB 10, 13, "106- Macchiato     450PKR$"
E7 DB 10, 13, "107- Mocha         550PKR$"
E8 DB 10, 13, "108- Ristretto     500PKR$"
E9 DB 10, 13, "109- Affogato      600PKR$"
LC2 DB 10, 13, "$"    

E_COFFEES DW OFFSET E_1, OFFSET E_2, OFFSET E_3, OFFSET E_4, OFFSET E_5, OFFSET E_6, OFFSET E_7, OFFSET E_8, OFFSET E_9
E_1 DB 'Espresso.       $'
E_2 DB 'Americano.      $'
E_3 DB 'Cappuccino.     $'
E_4 DB 'Latte.          $'
E_5 DB 'Flat White.     $'
E_6 DB 'Macchiato.      $'
E_7 DB 'Mocha.          $'
E_8 DB 'Ristretto.      $'
E_9 DB 'Affogato.       $'  
E_PRICE DW 400, 450, 500, 550, 600, 450, 550, 500, 600

;--- FILTERED / BREW ---
FB0 DB 10, 13, "You Selected Filtered or Brewed Coffees,Please select a Specific Type from the Options Below:$"
FB1 DB 10, 13, "201- Drip Coffee     350PKR$"
FB2 DB 10, 13, "202- French Press    400PKR$"
FB3 DB 10, 13, "203- Pour Over       450PKR$"
FB4 DB 10, 13, "204- Cold Brew       500PKR$"
LC3 DB 10, 13, "$"   

FB_COFFEES DW OFFSET FB_1, OFFSET FB_2, OFFSET FB_3, OFFSET FB_4                      
FB_1 DB 'Drip Coffee.$'
FB_2 DB 'French Press.$'
FB_3 DB 'Pour Over.$'
FB_4 DB 'Cold Brew.$'
FB_PRICE DW 350, 400, 450, 500

;--- ICED ---
IC0 DB 10, 13, "You Selected Iced Coffees,Please select a Specific Type from the Options Below:$"       
IC1 DB 10, 13, "301- Iced Coffee        450PKR$"
IC2 DB 10, 13, "302- Iced Latte         500PKR$"
IC3 DB 10, 13, "303- Iced Americano     450PKR$"
IC4 DB 10, 13, "304- Frappe             550PKR$"
LC4 DB 10, 13, "$"  

IC_COFFEES DW OFFSET IC_1, OFFSET IC_2, OFFSET IC_3, OFFSET IC_4
IC_1 DB 'Iced Coffee.    $' 
IC_2 DB 'Iced Latte.     $' 
IC_3 DB 'Iced Americano. $'
IC_4 DB 'Frappe.         $'
IC_PRICE DW 450, 500, 450, 550

;--- SPECIAL / SEASONAL ---
SC0 DB 10, 13, "You Selected Special And Seasonal Coffees,Please select a Specific Type from the Options Below:$"
SC1 DB 10, 13, "401- Pumpkin Spice Latte       650PKR$"
SC2 DB 10, 13, "402- Salted Caramel Mocha      600PKR$"
SC3 DB 10, 13, "403- Peppermint Mocha          600PKR$"
SC4 DB 10, 13, "404- Turkish Coffee            550PKR$"
SC5 DB 10, 13, "405- Vietnamese Coffee         500PKR$"
LC5 DB 10, 13, "$" 

SC_COFFEES DW OFFSET SC_1, OFFSET SC_2, OFFSET SC_3, OFFSET SC_4, OFFSET SC_5
SC_1 DB 'Pumpkin Spice Latte. $' 
SC_2 DB 'Salted Caramel Mocha.$' 
SC_3 DB 'Peppermint Mocha.    $' 
SC_4 DB 'Turkish Coffee.      $'
SC_5 DB 'Vietnamese Coffee.   $'
SC_PRICE DW 650, 600, 600, 550, 500

;--- NON-CAFFEINATED / LOW-CAFFEINE ---
NC0 DB 10, 13, "You Selected Non-Caffeinated or Low-Caffeine Coffees,Please select a Specific Type from the Options Below:$"                
NC1 DB 10, 13,  "501- Decafe Coffee            400PKR$"           
NC2 DB 10, 13,  "502- Chicory Coffee           450PKR$" 
LC6 DB 10, 13, "$" 

NC_COFFEES DW OFFSET NC_1, OFFSET NC_2
NC_1 DB 'Decafe Coffee.$' 
NC_2 DB 'Chicory Coffee.$'
NC_PRICE DW 400, 450

;--- MILK ALTERNATIVES ---
MA0 DB 10, 13, "You Selected Milk Alternatives for Lattes,Please select a Specific Type from the Options Below:$" 
MA1 DB 10, 13, "601- Oat Milk Coffee           500PKR$"
MA2 DB 10, 13, "602- Almond Milk Coffee        600PKR$"
LC7 DB 10, 13, "$"  

MA_COFFEES DW OFFSET MA_1, OFFSET MA_2
MA_1 DB 'Oat Milk Coffee.$' 
MA_2 DB 'Almond Milk Coffee.$'
MA_PRICE DW 500, 600    

;------------------------ QUANTITY ----------------------------
QUANT DB 10, 13, "Select the quantity here: " 
LABEL DB 10, 13, "QUANTITY           PRICES$"
Q1 DB 10, 13, "1.Small        Same Price$"
Q2 DB 10, 13, "2.Medium     50% Increase$"
Q3 DB 10, 13, "3.Large      Double Price$"
LC8 DB 10, 13, "$"                                           

Q_IN DB ?

;------------------------ PAYMENT ----------------------------
PAYMENT_OPT DB 10, 13, "Would you like to pay using card or cash? Enter 1 for CARD and 2 for CASH: $"
PAY_OPT DB 0

CARD DB 10, 13, "You've selected card as your payment option. Please enter your card number: "
C_NUM DB 10, 13, "CARD NUMBER: $"
CD_NUM DB 16 DUP(?)
CARD_RECIEPT DB 10, 13, "You've payed using your card.$"

CASH DB 10, 13, "You've selected cash as your payment option. Please pay when the order arrives.$"                                          
                                       
;------------------------ ORDER SUMMARY ----------------------------

SUMMARY_TITLE DB 10, 13, '------------------------ ORDER SUMMARY ------------------------$'
TYPE_DISP DB 10, 13, "COFFEE TYPE: $"
E_TITLE DB 'Espresso-based Coffee.$'
FB_TITLE DB 'Filtered/Brewed Coffee.$'
IC_TITLE DB 'Iced Coffee.$'
SC_TITLE DB 'Special Coffee.$'
NC_TITLE DB 'Non-Caffeinated Option.$'
MA_TITLE DB 'Milk Alternative.$'

VARIANT_TITLE DB 10, 13, 'VARIANT: $'
SIZE_TITLE DB 10, 13, 'SIZE: $'
SMALL_SIZE DB 'Small.$'
MEDIUM_SIZE DB 'Medium.$'
LARGE_SIZE DB 'Large.$'

PRICE_TITLE DB 10, 13, 'TOTAL PRICE: $'
  
;----------------------- DISPLAY MESSAGES ------------------------- 

PRICE_MSG DB 10, 13, "SET PRICE: $"  ;; MAIN
PKR DB "PKR$"
INVALID DB 10, 13, "Invalid Input.$" ;; USER_SELECTION, QUANTITY, PAYMENT
INVALID_TYPE DB 10, 13, "INVALID CHOICE. $" ;; CHECK
EXIT_MSG DB 10, 13, "YOU'VE EXITED THE PROGRAM.$"  ;; USER_SELECTION, SET_PRICE
I2 DB " Please enter the correct choice. $" ;; USER_SELECTION   
REDO_MSG DB 10, 13, "Would you like to order again? Y OR N: $"

;------------------------------- VARIABLES --------------------------

CHOICE DB 0  
COFFEE DW ? 
PRICE DW 0 

FLAG DB ? 
FLAG1 DB 0

;----------------------- MAIN -------------------------------------
.CODE
MAIN PROC   
    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX
  
  START_PROGRAM:
    CALL USER_SELECTION 
    CMP FLAG, 1D
    JE EXIT_PROGRAM
     
    CALL NEXT_LINE
    
    MOV CX, 5
  CHECKING:  
    PUSH AX 
    PUSH DX
    MOV AH, 9
    PRINTC TYPE
    POP DX
    POP AX     
    
    CALL DECIN 
    MOV COFFEE, AX 
    
    CALL CHECK
     
   FLAG_CHECK:
    CMP FLAG1, 0
    JE CONTINUE
    LOOP CHECKING 
    
    JMP EXIT_PROGRAM 
    
   CONTINUE: 
    CALL SET_PRICE
    MOV AX, PRICE
    
    CALL NEXT_LINE
    
    PUSH AX
    MOV AH, 9
    PRINTC PRICE_MSG
    POP AX
    
    CALL DECOUT

    PUSH AX
    MOV AH, 9
    PRINTC PKR
    POP AX
    
    CALL QUANTITY
    
    CALL NEXT_LINE 
    CALL PAYMENT
    CALL NEXT_LINE
    CALL PRINT_SUMMARY
    
    MOV AX, PRICE 
    
    PUSH AX
    MOV AH, 9
    PRINTC PRICE_TITLE
    POP AX 
    
    CALL DECOUT 
    
    PUSH AX
    MOV AH, 9
    PRINTC PKR
    POP AX
    
  EXIT_PROGRAM: 
    CALL NEXT_LINE
    MOV AH, 9
    PRINTC REDO_MSG
    
    MOV AH, 1
    INT 21H
    MOV BL, AL
    
    CMP BL, 'Y'
    CALL NEXT_LINE
    JE START_PROGRAM
    CMP BL, 'y'
    CALL NEXT_LINE
    JE START_PROGRAM
     
    MOV AH, 4CH
    INT 21H 
    MAIN ENDP

;-------------------------- PROCEDURES -------------------------------------
    INCLUDE C:\COAL 4\DECOUT_DECIN_PROC.ASM

NEXT_LINE PROC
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
NEXT_LINE ENDP
  
;-------------- USER SELECTION ------------------------- 
USER_SELECTION PROC  
    PUSH CX
    MOV CX, 5
    
    MOV AH, 9
    PRINTC SLOGAN 
    JMP ENTER
  
  RE_ENTER:
    PRINTC I2
  ENTER:   
    MOV AH, 1
    INT 21H 
    MOV CHOICE, AL
    
    CALL NEXT_LINE
    
    CMP CHOICE, '1'
    JE ESPRESSO
    
    CMP CHOICE, '2'
    JE FILTERED
    
    CMP CHOICE, '3'
    JE ICED
    
    CMP CHOICE, '4'
    JE SEASONAL
    
    CMP CHOICE, '5'
    JE NON_CAFFE
    
    CMP CHOICE, '6'
    JE MILK
  
    MOV AH, 9
  INVALID_INPUT0:
    PRINTC INVALID 
    LOOP RE_ENTER 
    
    PRINTC EXIT_MSG
    MOV FLAG, 1D
    JMP EXIT_SELECTION
    
    
  ESPRESSO:
    MOV AH, 9 
    PRINTC E0
    PRINTC E1
    PRINTC E2
    PRINTC E3
    PRINTC E4
    PRINTC E5
    PRINTC E6
    PRINTC E7
    PRINTC E8
    PRINTC E9
      
    POP CX
    RET
    
  FILTERED:  
    MOV AH, 9
    PRINTC FB0
    PRINTC FB1
    PRINTC FB2
    PRINTC FB3
    PRINTC FB4
    
    POP CX
    RET
    
  ICED: 
    MOV AH, 9
    PRINTC IC0
    PRINTC IC1
    PRINTC IC2
    PRINTC IC3
    PRINTC IC4
    
    POP CX
    RET
    
  SEASONAL: 
    MOV AH, 9
    PRINTC SC0
    PRINTC SC1
    PRINTC SC2
    PRINTC SC3
    PRINTC SC4
    PRINTC SC5
                     
    POP CX
    RET
    
  NON_CAFFE: 
    MOV AH, 9
    PRINTC NC0
    PRINTC NC1
    PRINTC NC2 
                      
    POP CX
    RET
    
  MILK:
    MOV AH, 9
    PRINTC MA0
    PRINTC MA1
    PRINTC MA2  
         
  EXIT_SELECTION:     
    POP CX
    RET
    
    USER_SELECTION ENDP 
    
;--------------- CHECK ------------------------
CHECK PROC
    
    CMP CHOICE, '1'
    JE E_CHECK
    
    CMP CHOICE, '2'
    JE F_CHECK
    
    CMP CHOICE, '3'
    JE I_CHECK
    
    CMP CHOICE, '4'
    JE S_CHECK
    
    CMP CHOICE, '5'
    JE N_CHECK
    
    CMP CHOICE, '6'
    JE M_CHECK
     
    JMP INVALID_MSG
    
 E_CHECK:
    CMP COFFEE, 101
    JL INVALID_MSG
    CMP COFFEE, 109
    JG INVALID_MSG
    MOV FLAG1, 0 
    RET 
    
  F_CHECK:
    CMP COFFEE, 201
    JL INVALID_MSG
    CMP COFFEE, 204
    JG INVALID_MSG
    MOV FLAG1, 0 
    RET
    
  I_CHECK:
    CMP COFFEE, 301
    JL INVALID_MSG
    CMP COFFEE, 304
    JG INVALID_MSG
    MOV FLAG1, 0 
    RET
    
  S_CHECK:
    CMP COFFEE, 401
    JL INVALID_MSG
    CMP COFFEE, 405
    JG INVALID_MSG
    MOV FLAG1, 0 
    RET
    
  N_CHECK:
    CMP COFFEE, 501
    JL INVALID_MSG
    CMP COFFEE, 502
    JG INVALID_MSG
    MOV FLAG1, 0 
    RET
  
  M_CHECK:
    CMP COFFEE, 601
    JL INVALID_MSG
    CMP COFFEE, 602
    JG INVALID_MSG
    MOV FLAG1, 0 
    RET
     
  INVALID_MSG: 
    MOV AH, 9
    PRINTC INVALID_TYPE
    MOV FLAG1, 1
    RET
    
    CHECK ENDP 

;--------------------- SET PRICE -------------------------  
SET_PRICE PROC
    MOV AX, COFFEE           
    MOV DX, 0
    MOV CX, 100D
    DIV CX
           
    MOV CHOICE, AL           
    MOV CX, DX               

    MOV AX, CX               
    SUB AX, 1                
    MOV BX, AX               
    SHL BX, 1                

    CMP CHOICE, 1            
    JE SET_ESPRESSO_PRICE

    CMP CHOICE, 2            
    JE SET_FILTER_PRICE

    CMP CHOICE, 3            
    JE SET_ICED_PRICE

    CMP CHOICE, 4            
    JE SET_SPECIAL_PRICE

    CMP CHOICE, 5            
    JE SET_NONCAFFEINE_PRICE

    CMP CHOICE, 6            
    JE SET_MILK_ALT_PRICE

    JMP INVALID_INPUT        

SET_ESPRESSO_PRICE:
    LEA SI, E_PRICE          
    MOV AX, [SI + BX]        
    MOV PRICE, AX            
    RET

SET_FILTER_PRICE:
    LEA SI, FB_PRICE         
    MOV AX, [SI + BX]        
    MOV PRICE, AX            
    RET

SET_ICED_PRICE:
    LEA SI, IC_PRICE         
    MOV AX, [SI + BX]        
    MOV PRICE, AX            
    RET

SET_SPECIAL_PRICE:
    LEA SI, SC_PRICE         
    MOV AX, [SI + BX]        
    MOV PRICE, AX            
    RET

SET_NONCAFFEINE_PRICE:
    LEA SI, NC_PRICE         
    MOV AX, [SI + BX]        
    MOV PRICE, AX            
    RET

SET_MILK_ALT_PRICE:
    LEA SI, MA_PRICE         
    MOV AX, [SI + BX]        
    MOV PRICE, AX            
    RET

INVALID_INPUT:
    MOV AH, 9
    PRINTC EXIT_MSG
    RET

SET_PRICE ENDP

;----------------------- QUANTITY -------------------------
QUANTITY PROC 
    CALL NEXT_LINE
       
    MOV AH, 9
    PRINTC QUANT
    PRINTC Q1
    PRINTC Q2  
    PRINTC Q3
    PRINTC LC8
            
    MOV AH, 1
    INT 21H
    MOV Q_IN, AL
    
    CMP Q_IN, '1'
    JE SMALL
    
    CMP Q_IN, '2'
    JE MEDIUM
    
    CMP Q_IN, '3'
    JE LARGE
    
    MOV CX, 5
  INVALID_QUANTITY:
    MOV AH, 9
    PRINTC INVALID 
    LOOP INVALID_QUANTITY
    JMP QUANTITY 
  
  SMALL:
    JMP END_QUANTITY

  MEDIUM:
    MOV AX, PRICE       
    MOV DX, 0           
    MOV BX, 150         
    MUL BX        
    MOV BX, 100         
    DIV BX              
    MOV PRICE, AX       
    JMP END_QUANTITY

  LARGE:
    MOV AX, PRICE       
    ADD AX, AX          
    MOV PRICE, AX       
    JMP END_QUANTITY 
    
  END_QUANTITY:          
    RET   
    
    QUANTITY ENDP


;--------------- PAYMENT ------------------------
PAYMENT PROC
  PAYMENT_INPUT:
    MOV AH, 9
    PRINTC PAYMENT_OPT

    MOV AH, 1
    INT 21H
    MOV PAY_OPT, AL  

    CMP PAY_OPT, '1'
    JE CARD_PAYMENT  

    CMP PAY_OPT, '2'
    JE CASH_PAYMENT  
    
    MOV AH,  9
    PRINTC INVALID 
    
    JMP PAYMENT_INPUT 

  CARD_PAYMENT:
    MOV AH, 9
    PRINTC CARD

    LEA DI, CD_NUM
    MOV CX, 16  
  READ_CARD_LOOP:
    MOV AH, 1
    INT 21H
    CMP AL, 13   
    JE CARD_DONE
    MOV [DI], AL
    INC DI
    LOOP READ_CARD_LOOP

  CARD_DONE:
    MOV AH, 09H
    PRINTC CARD_RECIEPT

    JMP END_PAYMENT

  CASH_PAYMENT:
    MOV AH, 09H
    PRINTC CASH

  END_PAYMENT:
    RET
PAYMENT ENDP                                                          



;------------------- SUMMARY DISPLAY ---------------------------
PRINT_SUMMARY PROC
    MOV AH, 9
    PRINTC SUMMARY_TITLE   
    
    CALL NEXT_LINE
    
    MOV AH, 9
    PRINTC TYPE_DISP
    
    CMP CHOICE, 1
    JE PRINT_ESPRESSO
    CMP CHOICE, 2
    JE PRINT_FILTERED
    CMP CHOICE, 3
    JE PRINT_ICED
    CMP CHOICE, 4
    JE PRINT_SPECIAL
    CMP CHOICE, 5
    JE PRINT_NON_CAFFEINATED
    CMP CHOICE, 6
    JE PRINT_MILK_ALTERNATIVES
    JMP INVALID_CHOICE_SUMMARY
    
  PRINT_ESPRESSO: 
    PRINTC E_TITLE
    JMP PRINT_ESPRESSO_VARIANT
    
  PRINT_FILTERED:
    PRINTC FB_TITLE
    JMP PRINT_FILTERED_VARIANT
    
  PRINT_ICED:
    PRINTC IC_TITLE
    JMP PRINT_ICED_VARIANT
    
  PRINT_SPECIAL:
    PRINTC SC_TITLE
    JMP PRINT_SPECIAL_VARIANT
    
  PRINT_NON_CAFFEINATED:
    PRINTC NC_TITLE
    JMP PRINT_NON_CAFFEINATED_VARIANT
    
  PRINT_MILK_ALTERNATIVES:
    PRINTC MA_TITLE
    JMP PRINT_MILK_VARIANT
    
  INVALID_CHOICE_SUMMARY:
    MOV AH, 9
    PRINTC INVALID
    RET
  
  PRINT_ESPRESSO_VARIANT:
    MOV AH, 9
    PRINTC VARIANT_TITLE
    MOV AX, COFFEE       
    SUB AX, 101          
    MOV BX, 2            
    MUL BX               
    LEA SI, E_COFFEES   
    ADD SI, AX           
    MOV DX, [SI]         
    MOV AH, 9            
    INT 21H
    JMP SIZE

PRINT_FILTERED_VARIANT:
    MOV AH, 9
    PRINTC VARIANT_TITLE
    MOV AX, COFFEE       
    SUB AX, 201          
    MOV BX, 2            
    MUL BX               
    LEA SI, FB_COFFEES   
    ADD SI, AX           
    MOV DX, [SI]         
    MOV AH, 9            
    INT 21H
    JMP SIZE

PRINT_ICED_VARIANT:
    MOV AH, 9
    PRINTC VARIANT_TITLE
    MOV AX, COFFEE       
    SUB AX, 301          
    MOV BX, 2            
    MUL BX               
    LEA SI, IC_COFFEES   
    ADD SI, AX           
    MOV DX, [SI]         
    MOV AH, 9            
    INT 21H
    JMP SIZE

PRINT_SPECIAL_VARIANT:
    MOV AH, 9
    PRINTC VARIANT_TITLE
    MOV AX, COFFEE       
    SUB AX, 401          
    MOV BX, 2            
    MUL BX               
    LEA SI, SC_COFFEES   
    ADD SI, AX           
    MOV DX, [SI]         
    MOV AH, 9            
    INT 21H
    JMP SIZE

PRINT_NON_CAFFEINATED_VARIANT:
    MOV AH, 9
    PRINTC VARIANT_TITLE
    MOV AX, COFFEE       
    SUB AX, 501          
    MOV BX, 2            
    MUL BX               
    LEA SI, NC_COFFEES   
    ADD SI, AX           
    MOV DX, [SI]         
    MOV AH, 9            
    INT 21H
    JMP SIZE

PRINT_MILK_VARIANT:
    MOV AH, 9
    PRINTC VARIANT_TITLE
    MOV AX, COFFEE       
    SUB AX, 601          
    MOV BX, 2            
    MUL BX               
    LEA SI, MA_COFFEES   
    ADD SI, AX           
    MOV DX, [SI]         
    MOV AH, 9            
    INT 21H  
    JMP SIZE             
    
  SIZE:  
    MOV AH, 9
    PRINTC SIZE_TITLE
    
    CMP Q_IN, '1'
    JE SIZE_SMALL
    CMP Q_IN, '2'
    JE SIZE_MEDIUM
    CMP Q_IN, '3'
    JE SIZE_LARGE
    JMP INVALID_SIZE_SUMMARY
    
  SIZE_SMALL:
    PRINTC SMALL_SIZE
    RET
    
  SIZE_MEDIUM:
    PRINTC MEDIUM_SIZE
    RET
    
  SIZE_LARGE:
    PRINTC LARGE_SIZE
    RET
    
  INVALID_SIZE_SUMMARY:
    MOV AH, 9
    PRINTC INVALID
    RET
       
PRINT_SUMMARY ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


END MAIN