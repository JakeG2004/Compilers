* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  factor.c-
* Date compiled:  Fri Dec 11 19:45:00 2026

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
* FUNCTION sqrt
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
 40:     LD  3,-2(1)	Load variable x
 41:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 42:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -5
 43:     LD  4,-5(1)	Pop left into ac1 
 44:    DIV  3,4,3	Op / 
 45:     ST  3,-3(1)	Store variable guess
* EXPRESSION 
 46:     LD  3,-2(1)	Load variable x
 47:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 48:     LD  3,-3(1)	Load variable guess
* TOFF inc: -5
 49:     LD  4,-5(1)	Pop left into ac1 
 50:    DIV  3,4,3	Op / 
 51:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 52:     LD  3,-3(1)	Load variable guess
* TOFF inc: -5
 53:     LD  4,-5(1)	Pop left into ac1 
 54:    ADD  3,4,3	Op + 
 55:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 56:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -5
 57:     LD  4,-5(1)	Pop left into ac1 
 58:    DIV  3,4,3	Op / 
 59:     ST  3,-4(1)	Store variable newguess
* RETURN 
 60:     LD  3,-4(1)	Load variable newguess
 61:    LDA  2,0(3)	Copy result to return register 
 62:     LD  3,-1(1)	Load return address 
 63:     LD  1,0(1)	Adjust fp 
 64:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 65:    LDC  2,0(6)	Set return value to 0 
 66:     LD  3,-1(1)	Load return address 
 67:     LD  1,0(1)	Adjust fp 
 68:    JMP  7,0(3)	Return 
* END FUNCTION sqrt
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 69:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 70:    LDC  2,0(6)	Set return value to 0 
 71:     LD  3,-1(1)	Load return address 
 72:     LD  1,0(1)	Adjust fp 
 73:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,73(7)	Jump to init [backpatch] 
* INIT 
 74:    LDA  1,0(0)	set first frame at end of globals 
 75:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 76:    LDA  3,1(7)	Return address in ac 
 77:    JMP  7,-9(7)	Jump to main 
 78:   HALT  0,0,0	DONE! 
* END INIT 
