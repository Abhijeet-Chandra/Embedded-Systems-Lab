        AREA    RESET, DATA, READONLY
        EXPORT  __Vectors

__Vectors
        DCD     0x10001000          ; Initial stack pointer
        DCD     Reset_Handler       ; Reset vector
        ALIGN

        AREA    mycode, CODE, READONLY
        ENTRY
        EXPORT  Reset_Handler

Reset_Handler
		
		LDR		R0, = SRC
		MOV		R1, #10
		MOV		R2, #0
		
LOOP
		LDR		R3, [R0], #4
		ADD		R2, R2, R3
		SUBS	R1, R1, #1
		BNE		LOOP
		
		LDR		R4, =RESULT
		STR		R2, [R4]
		
STOP
		B		STOP
		
SRC
		DCD		0x00000001, 0x00000002, 0x00000003, 0x00000004, 0x00000005
		DCD     0x00000006, 0x00000007, 0x00000008, 0x00000009, 0x0000000A

		AREA	data, DATA, READWRITE
			
RESULT
		DCD		0
			
		END
			
