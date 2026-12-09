* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  mem.c-
* Date compiled:  Tue Dec  8 20:25:47 2026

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
* FUNCTION polgara
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
 40:     LD  3,-2(1)	Load variable a
 41:     ST  3,-4(1)	Store variable x
* RETURN 
 42:     LD  3,-4(1)	Load variable x
 43:    LDA  2,0(3)	Copy result to return register 
 44:     LD  3,-1(1)	Load return address 
 45:     LD  1,0(1)	Adjust fp 
 46:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 47:    LDC  2,0(6)	Set return value to 0 
 48:     LD  3,-1(1)	Load return address 
 49:     LD  1,0(1)	Adjust fp 
 50:    JMP  7,0(3)	Return 
* END FUNCTION polgara
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 51:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -12
* Init local symbol  ai
 52:    LDC  3,3(6)	init size of array ai
 53:     ST  3,-4(1)	save size of array ai
* Init local symbol  ab
 54:    LDC  3,2(6)	init size of array ab
 55:     ST  3,-8(1)	save size of array ab
* Compound Body 
* EXPRESSION 
* CALL polgara
 56:     ST  1,-12(1)	Store fp in ghost frame for polgara
* TOFF dec room for fp: -13
* TOFF dec room for return ptr: -14
* Param 1
 57:     LD  3,-2(1)	Load variable i
 58:     ST  3,-14(1)	Push left side 
* TOFF dec: -15
 59:    LDC  3,43(6)	Load integer constant 
* TOFF inc: -14
 60:     LD  4,-14(1)	Pop left into ac1 
 61:    ADD  3,4,3	Op + 
 62:     ST  3,-14(1)	Push parameter 
* TOFF parm dec: -15
* Param 2
 63:     LD  3,-3(1)	Load variable b
 64:     ST  3,-15(1)	Push parameter 
* TOFF parm dec: -16
* Param end polgara
 65:    LDA  1,-12(1)	Ghost frame becomes new active frame 
 66:    LDA  3,1(7)	Return address in ac 
 67:    JMP  7,-29(7)	CALL polgara
 68:    LDA  3,0(2)	Save the result in ac 
* Call end polgara
* TOFF set before ghost frame: -12
 69:     ST  3,-11(1)	Store variable z
* EXPRESSION 
 70:    LDC  3,666(6)	Load integer constant 
 71:     ST  3,0(0)	Store variable u
* EXPRESSION 
 72:    LDC  3,3(6)	Load integer constant 
 73:     ST  3,-12(1)	Push index 
* TOFF dec: -13
 74:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -12
 75:     LD  4,-12(1)	Pop index 
 76:    LDA  5,-2(0)	Load address of base of array v
 77:    SUB  5,5,4	Compute offset of value 
 78:     ST  3,0(5)	Store variable v
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 79:    LDC  2,0(6)	Set return value to 0 
 80:     LD  3,-1(1)	Load return address 
 81:     LD  1,0(1)	Adjust fp 
 82:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,82(7)	Jump to init [backpatch] 
* INIT 
 83:    LDA  1,-6(0)	set first frame at end of globals 
 84:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  v
 85:    LDC  3,4(6)	load size of array v
 86:     ST  3,-1(0)	save size of array v
* END INIT GLOBALS AND STATICS 
 87:    LDA  3,1(7)	Return address in ac 
 88:    JMP  7,-38(7)	Jump to main 
 89:   HALT  0,0,0	DONE! 
* END INIT 
