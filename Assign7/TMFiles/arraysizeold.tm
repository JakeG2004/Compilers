* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  arraysizeold.c-
* Date compiled:  Tue Dec  8 20:25:43 2026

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
* FUNCTION ford
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -18
* Init local symbol  y
 40:    LDC  3,13(6)	init size of array y
 41:     ST  3,-4(1)	save size of array y
* Compound Body 
* EXPRESSION 
 42:    LDC  3,0(6)	Load integer constant 
 43:     ST  3,-18(1)	Push index 
* TOFF dec: -19
 44:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -18
 45:     LD  4,-18(1)	Pop index 
 46:    LDA  5,-5(1)	Load address of base of array y
 47:    SUB  5,5,4	Compute offset of value 
 48:     ST  3,0(5)	Store variable y
* EXPRESSION 
 49:    LDC  3,0(6)	Load integer constant 
 50:     ST  3,-18(1)	Push index 
* TOFF dec: -19
 51:    LDC  3,888(6)	Load integer constant 
* TOFF inc: -18
 52:     LD  4,-18(1)	Pop index 
 53:    LDA  5,-1(0)	Load address of base of array g
 54:    SUB  5,5,4	Compute offset of value 
 55:     ST  3,0(5)	Store variable g
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 56:    LDC  2,0(6)	Set return value to 0 
 57:     LD  3,-1(1)	Load return address 
 58:     LD  1,0(1)	Adjust fp 
 59:    JMP  7,0(3)	Return 
* END FUNCTION ford
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 60:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -14
* Init local symbol  m
 61:    LDC  3,11(6)	init size of array m
 62:     ST  3,-2(1)	save size of array m
* Compound Body 
* EXPRESSION 
 63:    LDC  3,0(6)	Load integer constant 
 64:     ST  3,-14(1)	Push index 
* TOFF dec: -15
 65:    LDC  3,777(6)	Load integer constant 
* TOFF inc: -14
 66:     LD  4,-14(1)	Pop index 
 67:    LDA  5,-3(1)	Load address of base of array m
 68:    SUB  5,5,4	Compute offset of value 
 69:     ST  3,0(5)	Store variable m
* EXPRESSION 
* CALL ford
 70:     ST  1,-14(1)	Store fp in ghost frame for ford
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
 71:    LDA  3,-3(1)	Load address of base of array m
 72:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end ford
 73:    LDA  1,-14(1)	Ghost frame becomes new active frame 
 74:    LDA  3,1(7)	Return address in ac 
 75:    JMP  7,-37(7)	CALL ford
 76:    LDA  3,0(2)	Save the result in ac 
* Call end ford
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL ford
 77:     ST  1,-14(1)	Store fp in ghost frame for ford
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
 78:    LDA  3,-1(0)	Load address of base of array g
 79:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end ford
 80:    LDA  1,-14(1)	Ghost frame becomes new active frame 
 81:    LDA  3,1(7)	Return address in ac 
 82:    JMP  7,-44(7)	CALL ford
 83:    LDA  3,0(2)	Save the result in ac 
* Call end ford
* TOFF set before ghost frame: -14
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 84:    LDC  2,0(6)	Set return value to 0 
 85:     LD  3,-1(1)	Load return address 
 86:     LD  1,0(1)	Adjust fp 
 87:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,87(7)	Jump to init [backpatch] 
* INIT 
 88:    LDA  1,-13(0)	set first frame at end of globals 
 89:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  g
 90:    LDC  3,12(6)	load size of array g
 91:     ST  3,0(0)	save size of array g
* END INIT GLOBALS AND STATICS 
 92:    LDA  3,1(7)	Return address in ac 
 93:    JMP  7,-34(7)	Jump to main 
 94:   HALT  0,0,0	DONE! 
* END INIT 
