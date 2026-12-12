* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  permlist.c-
* Date compiled:  Fri Dec 11 19:45:03 2026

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
* FUNCTION put
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
 40:     LD  3,-2(1)	Load address of base of array p
 41:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 42:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -5
 43:     LD  4,-5(1)	Pop left into ac1 
 44:    SUB  3,4,3	compute location from index 
 45:     LD  3,0(3)	Load array element 
 46:     ST  3,-4(1)	Store variable sum
* EXPRESSION 
 47:    LDC  3,2(6)	Load integer constant 
 48:     ST  3,-3(1)	Store variable j
* EXPRESSION 
* CALL output
 49:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 50:     LD  3,-4(1)	Load variable sum
 51:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
 52:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 53:    LDA  3,1(7)	Return address in ac 
 54:    JMP  7,-49(7)	CALL output
 55:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
 56:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
 57:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 58:    LDA  3,1(7)	Return address in ac 
 59:    JMP  7,-26(7)	CALL outnl
 60:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 61:    LDC  2,0(6)	Set return value to 0 
 62:     LD  3,-1(1)	Load return address 
 63:     LD  1,0(1)	Adjust fp 
 64:    JMP  7,0(3)	Return 
* END FUNCTION put
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 65:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -25
* Init local symbol  p
 66:    LDC  3,20(6)	init size of array p
 67:     ST  3,-2(1)	save size of array p
* Compound Body 
* EXPRESSION 
* CALL input
 68:     ST  1,-25(1)	Store fp in ghost frame for input
* TOFF dec room for fp: -26
* TOFF dec room for return ptr: -27
* Param end input
 69:    LDA  1,-25(1)	Ghost frame becomes new active frame 
 70:    LDA  3,1(7)	Return address in ac 
 71:    JMP  7,-71(7)	CALL input
 72:    LDA  3,0(2)	Save the result in ac 
* Call end input
* TOFF set before ghost frame: -25
 73:     ST  3,0(0)	Store variable n
* EXPRESSION 
 74:    LDC  3,0(6)	Load integer constant 
 75:     ST  3,-24(1)	Store variable j
* EXPRESSION 
 76:    LDC  3,1(6)	Load integer constant 
 77:     ST  3,-23(1)	Store variable i
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 78:    LDC  2,0(6)	Set return value to 0 
 79:     LD  3,-1(1)	Load return address 
 80:     LD  1,0(1)	Adjust fp 
 81:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,81(7)	Jump to init [backpatch] 
* INIT 
 82:    LDA  1,-1(0)	set first frame at end of globals 
 83:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 84:    LDA  3,1(7)	Return address in ac 
 85:    JMP  7,-21(7)	Jump to main 
 86:   HALT  0,0,0	DONE! 
* END INIT 
