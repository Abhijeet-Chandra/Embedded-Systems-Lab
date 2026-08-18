        AREA    RESET, DATA, READONLY
        EXPORT  __Vectors

__Vectors
        DCD     0x10001000
        DCD     Reset_Handler
        ALIGN

        AREA    mycode, CODE, READONLY
        ENTRY
        EXPORT  Reset_Handler
			
	
Reset_Handler
		
		LDR		R0, =NUMBER1
		LDR 	R1, =NUMBER2
		LDR		R2, =RESULT
		
		LDR 	R3, [R0, #0]
		LDR		R4, [R1, #0]
		ADDS	R5,	R3, R4
		STR		R5, [R2, #0]
		
;-------------------------------------------
	
		LDR		R3, [R0, #4]
		LDR		R4, [R1, #4]
		ADCS	R5, R3, R4
		STR		R5, [R2, #4]
		
;-------------------------------------------

		LDR		R3, [R0, #8]
		LDR		R4, [R1, #8]
		ADCS	R5, R3, R4
		STR		R5, [R2, #8]
		
;-------------------------------------------

		LDR		R3, [R0, #12]
		LDR		R4, [R1, #12]
		ADCS	R5, R3, R4
		STR		R5, [R2, #12]
		
;-------------------------------------------

		MOV     R6, #0
        ADC     R6, R6, #0
        STR     R6, [R2, #16]


STOP
        B       STOP

        ALIGN


NUMBER1
        DCD     0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF

NUMBER2
        DCD     0x00000001, 0x00000000, 0x00000000, 0x00000000

        AREA    data, DATA, READWRITE
        ALIGN

RESULT
        DCD     0, 0, 0, 0           
        DCD     0                    

        END
