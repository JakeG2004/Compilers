* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  tiny5.c-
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
* FUNCTION wolf
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Init local symbol  w
 40:    LDC  3,2(6)	init size of array w
 41:     ST  3,-3(1)	save size of array w
* Compound Body 
* RETURN 
 42:    LDC  3,77(6)	Load integer constant 
 43:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 44:     LD  3,-2(1)	Load address of base of array garion
 45:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 46:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -7
 47:     LD  4,-7(1)	Pop left into ac1 
 48:    SUB  3,4,3	compute location from index 
 49:     LD  3,0(3)	Load array element 
* TOFF inc: -6
 50:     LD  4,-6(1)	Pop left into ac1 
 51:    ADD  3,4,3	Op + 
 52:    LDA  2,0(3)	Copy result to return register 
 53:     LD  3,-1(1)	Load return address 
 54:     LD  1,0(1)	Adjust fp 
 55:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 56:    LDC  2,0(6)	Set return value to 0 
 57:     LD  3,-1(1)	Load return address 
 58:     LD  1,0(1)	Adjust fp 
 59:    JMP  7,0(3)	Return 
* END FUNCTION wolf
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 60:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Init local symbol  y
 61:    LDC  3,3(6)	init size of array y
 62:     ST  3,-2(1)	save size of array y
* Compound Body 
* EXPRESSION 
 63:    LDC  3,1(6)	Load integer constant 
 64:     ST  3,-6(1)	Push index 
* TOFF dec: -7
 65:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -6
 66:     LD  4,-6(1)	Pop index 
 67:    LDA  5,-3(1)	Load address of base of array y
 68:    SUB  5,5,4	Compute offset of value 
 69:     ST  3,0(5)	Store variable y
* EXPRESSION 
* CALL wolf
 70:     ST  1,-6(1)	Store fp in ghost frame for wolf
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 71:    LDA  3,-3(1)	Load address of base of array y
 72:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end wolf
 73:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 74:    LDA  3,1(7)	Return address in ac 
 75:    JMP  7,-37(7)	CALL wolf
 76:    LDA  3,0(2)	Save the result in ac 
* Call end wolf
* TOFF set before ghost frame: -6
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 77:    LDC  2,0(6)	Set return value to 0 
 78:     LD  3,-1(1)	Load return address 
 79:     LD  1,0(1)	Adjust fp 
 80:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,80(7)	Jump to init [backpatch] 
* INIT 
 81:    LDA  1,-4(0)	set first frame at end of globals 
 82:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  g
 83:    LDC  3,3(6)	load size of array g
 84:     ST  3,0(0)	save size of array g
* END INIT GLOBALS AND STATICS 
 85:    LDA  3,1(7)	Return address in ac 
 86:    JMP  7,-27(7)	Jump to main 
 87:   HALT  0,0,0	DONE! 
* END INIT 
