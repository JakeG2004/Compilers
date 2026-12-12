* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  comb.c-
* Date compiled:  Fri Dec 11 19:44:59 2026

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
* FUNCTION comb
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -7
* Compound Body 
* EXPRESSION 
 40:     LD  3,-2(1)	Load variable n
 41:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 42:     LD  3,-3(1)	Load variable r
* TOFF inc: -7
 43:     LD  4,-7(1)	Pop left into ac1 
 44:    SUB  3,4,3	Op - 
 45:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 46:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -7
 47:     LD  4,-7(1)	Pop left into ac1 
 48:    ADD  3,4,3	Op + 
 49:     ST  3,-6(1)	Store variable c
* EXPRESSION 
 50:     LD  3,-2(1)	Load variable n
 51:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 52:     LD  3,-3(1)	Load variable r
* TOFF inc: -7
 53:     LD  4,-7(1)	Pop left into ac1 
 54:    SUB  3,4,3	Op - 
 55:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 56:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -7
 57:     LD  4,-7(1)	Pop left into ac1 
 58:    ADD  3,4,3	Op + 
 59:     ST  3,-4(1)	Store variable i
* EXPRESSION 
 60:    LDC  3,2(6)	Load integer constant 
 61:     ST  3,-5(1)	Store variable j
* RETURN 
 62:     LD  3,-6(1)	Load variable c
 63:    LDA  2,0(3)	Copy result to return register 
 64:     LD  3,-1(1)	Load return address 
 65:     LD  1,0(1)	Adjust fp 
 66:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 67:    LDC  2,0(6)	Set return value to 0 
 68:     LD  3,-1(1)	Load return address 
 69:     LD  1,0(1)	Adjust fp 
 70:    JMP  7,0(3)	Return 
* END FUNCTION comb
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 71:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
 72:    LDC  3,15(6)	Load integer constant 
 73:     ST  3,-2(1)	Store variable max
* EXPRESSION 
 74:    LDC  3,2(6)	Load integer constant 
 75:     ST  3,-3(1)	Store variable n
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 76:    LDC  2,0(6)	Set return value to 0 
 77:     LD  3,-1(1)	Load return address 
 78:     LD  1,0(1)	Adjust fp 
 79:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,79(7)	Jump to init [backpatch] 
* INIT 
 80:    LDA  1,0(0)	set first frame at end of globals 
 81:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-13(7)	Jump to main 
 84:   HALT  0,0,0	DONE! 
* END INIT 
