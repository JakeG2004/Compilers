* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  scopes2.c-
* Date compiled:  Tue Dec  8 20:25:48 2026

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
* FUNCTION tracy
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 40:    LDC  2,0(6)	Set return value to 0 
 41:     LD  3,-1(1)	Load return address 
 42:     LD  1,0(1)	Adjust fp 
 43:    JMP  7,0(3)	Return 
* END FUNCTION tracy
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 44:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
 45:    LDC  3,111(6)	Load integer constant 
 46:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 47:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
 48:     LD  4,-4(1)	Pop left into ac1 
 49:    MUL  3,4,3	Op * 
 50:     ST  3,-2(1)	Store variable a
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* TOFF set recover: -4
* END COMPOUND 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* TOFF set recover: -4
* END COMPOUND 
* COMPOUND 
* TOFF set begin temp space: -9
* Init local symbol  e
 51:    LDC  3,3(6)	init size of array e
 52:     ST  3,-4(1)	save size of array e
* Compound Body 
* TOFF set recover: -4
* END COMPOUND 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
 53:     LD  3,-2(1)	Load variable a
 54:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 55:     LD  3,0(0)	Load variable g
* TOFF inc: -4
 56:     LD  4,-4(1)	Pop left into ac1 
 57:    MOD  3,4,3	Op % 
 58:     ST  3,-2(0)	Store variable i
* TOFF set recover: -4
* END COMPOUND 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 59:    LDC  2,0(6)	Set return value to 0 
 60:     LD  3,-1(1)	Load return address 
 61:     LD  1,0(1)	Adjust fp 
 62:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,62(7)	Jump to init [backpatch] 
* INIT 
 63:    LDA  1,-3(0)	set first frame at end of globals 
 64:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 65:    LDA  3,1(7)	Return address in ac 
 66:    JMP  7,-23(7)	Jump to main 
 67:   HALT  0,0,0	DONE! 
* END INIT 
