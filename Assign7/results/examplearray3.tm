* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  examplearray3.c-
* Date compiled:  Sun Dec 13 15:38:28 2026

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
* FUNCTION cat
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
* CALL output
 40:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 41:     LD  3,-2(1)	Load address of base of array x
 42:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 43:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -6
 44:     LD  4,-6(1)	Pop left into ac1 
 45:    SUB  3,4,3	compute location from index 
 46:     LD  3,0(3)	Load array element 
 47:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 48:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 49:    LDA  3,1(7)	Return address in ac 
 50:    JMP  7,-45(7)	CALL output
 51:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 52:    LDC  2,0(6)	Set return value to 0 
 53:     LD  3,-1(1)	Load return address 
 54:     LD  1,0(1)	Adjust fp 
 55:    JMP  7,0(3)	Return 
* END FUNCTION cat
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION dog
* TOFF set beginning of frame: -3
 56:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
* CALL cat
 57:     ST  1,-4(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 58:     LD  3,-2(1)	Load address of base of array y
 59:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end cat
 60:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 61:    LDA  3,1(7)	Return address in ac 
 62:    JMP  7,-24(7)	CALL cat
 63:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -4
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 64:    LDC  2,0(6)	Set return value to 0 
 65:     LD  3,-1(1)	Load return address 
 66:     LD  1,0(1)	Adjust fp 
 67:    JMP  7,0(3)	Return 
* END FUNCTION dog
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 68:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -14
* Init local symbol  z
 69:    LDC  3,10(6)	init size of array z
 70:     ST  3,-3(1)	save size of array z
* Compound Body 
* EXPRESSION 
 71:    LDC  3,1(6)	Load integer constant 
 72:     ST  3,-14(1)	Push index 
* TOFF dec: -15
 73:    LDC  3,777(6)	Load integer constant 
* TOFF inc: -14
 74:     LD  4,-14(1)	Pop index 
 75:    LDA  5,-4(1)	Load address of base of array z
 76:    SUB  5,5,4	Compute offset of value 
 77:     ST  3,0(5)	Store variable z
* EXPRESSION 
* CALL dog
 78:     ST  1,-14(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
 79:    LDA  3,-4(1)	Load address of base of array z
 80:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end dog
 81:    LDA  1,-14(1)	Ghost frame becomes new active frame 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-28(7)	CALL dog
 84:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -14
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 85:    LDC  2,0(6)	Set return value to 0 
 86:     LD  3,-1(1)	Load return address 
 87:     LD  1,0(1)	Adjust fp 
 88:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,88(7)	Jump to init [backpatch] 
* INIT 
 89:    LDA  1,0(0)	set first frame at end of globals 
 90:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 91:    LDA  3,1(7)	Return address in ac 
 92:    JMP  7,-25(7)	Jump to main 
 93:   HALT  0,0,0	DONE! 
* END INIT 
