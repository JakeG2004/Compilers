* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  control.c-
* Date compiled:  Tue Dec  8 20:25:44 2026

*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION input
  1:     ST  3,-1(1)	Store return address 
  2:     IN  2,2,2	Grab int input 
  3:     LD  3,-1(1)	Load return address 
  4:     LD  1,0(1)	Adjust fp 
  5:    JMP  7,0(3)	Return 
* END FUNCTION input
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION output
  6:     ST  3,-1(1)	Store return address 
  7:     LD  3,-2(1)	Load parameter 
  8:    OUT  3,3,3	Output integer 
  9:     LD  3,-1(1)	Load return address 
 10:     LD  1,0(1)	Adjust fp 
 11:    JMP  7,0(3)	Return 
* END FUNCTION output
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION inputb
 12:     ST  3,-1(1)	Store return address 
 13:    INB  2,2,2	Grab bool input 
 14:     LD  3,-1(1)	Load return address 
 15:     LD  1,0(1)	Adjust fp 
 16:    JMP  7,0(3)	Return 
* END FUNCTION inputb
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION outputb
 17:     ST  3,-1(1)	Store return address 
 18:     LD  3,-2(1)	Load parameter 
 19:   OUTB  3,3,3	Output bool 
 20:     LD  3,-1(1)	Load return address 
 21:     LD  1,0(1)	Adjust fp 
 22:    JMP  7,0(3)	Return 
* END FUNCTION outputb
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION inputc
 23:     ST  3,-1(1)	Store return address 
 24:    INC  2,2,2	Grab char input 
 25:     LD  3,-1(1)	Load return address 
 26:     LD  1,0(1)	Adjust fp 
 27:    JMP  7,0(3)	Return 
* END FUNCTION inputc
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION outputc
 28:     ST  3,-1(1)	Store return address 
 29:     LD  3,-2(1)	Load parameter 
 30:   OUTC  3,3,3	Output char 
 31:     LD  3,-1(1)	Load return address 
 32:     LD  1,0(1)	Adjust fp 
 33:    JMP  7,0(3)	Return 
* END FUNCTION outputc
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION outnl
 34:     ST  3,-1(1)	Store return address 
 35:  OUTNL  3,3,3	Output a newline 
 36:     LD  3,-1(1)	Load return address 
 37:     LD  1,0(1)	Adjust fp 
 38:    JMP  7,0(3)	Return 
* END FUNCTION outnl
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* IF 
 40:    LDC  3,6(6)	Load integer constant 
 41:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 42:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -3
 43:     LD  4,-3(1)	Pop left into ac1 
 44:    TGT  3,4,3	Op > 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 46:    LDC  3,111(6)	Load integer constant 
 47:     ST  3,-2(1)	Store variable x
* TOFF set recover: -3
* END COMPOUND 
 45:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 49:    LDC  3,222(6)	Load integer constant 
 50:     ST  3,-2(1)	Store variable x
* TOFF set recover: -3
* END COMPOUND 
 48:    JMP  7,2(7)	Jump around the ELSE [backpatch] 
* END IF 
* WHILE 
 51:    LDC  3,7(6)	Load integer constant 
 52:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 53:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -3
 54:     LD  4,-3(1)	Pop left into ac1 
 55:    TGT  3,4,3	Op > 
 56:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 58:    LDC  3,333(6)	Load integer constant 
 59:     ST  3,-2(1)	Store variable x
* IF 
 60:     LD  3,-2(1)	Load variable x
 61:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 62:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -3
 63:     LD  4,-3(1)	Pop left into ac1 
 64:    TLT  3,4,3	Op < 
* THEN 
* BREAK 
 66:    JMP  7,-10(7)	break 
 65:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
 67:    LDC  3,444(6)	Load integer constant 
 68:     ST  3,-2(1)	Store variable x
* BREAK 
 69:    JMP  7,-13(7)	break 
* TOFF set recover: -3
* END COMPOUND 
 70:    JMP  7,-20(7)	go to beginning of loop 
 57:    JMP  7,13(7)	Jump past loop [backpatch] 
* END WHILE 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 71:    LDC  2,0(6)	Set return value to 0 
 72:     LD  3,-1(1)	Load return address 
 73:     LD  1,0(1)	Adjust fp 
 74:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,74(7)	Jump to init [backpatch] 
* INIT 
 75:    LDA  1,0(0)	set first frame at end of globals 
 76:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 77:    LDA  3,1(7)	Return address in ac 
 78:    JMP  7,-40(7)	Jump to main 
 79:   HALT  0,0,0	DONE! 
* END INIT 
