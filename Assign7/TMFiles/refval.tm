* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  refval.c-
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
* FUNCTION dog
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
 40:    LDC  3,111(6)	Load integer constant 
 41:     ST  3,-3(1)	Store variable b
* EXPRESSION 
 42:    LDC  3,9(6)	Load integer constant 
 43:     ST  3,-4(1)	Push index 
* TOFF dec: -5
 44:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
 45:     LD  4,-4(1)	Pop index 
 46:     LD  5,-2(1)	Load address of base of array a
 47:    SUB  5,5,4	Compute offset of value 
 48:     ST  3,0(5)	Store variable a
* EXPRESSION 
 49:     LD  3,-3(1)	Load variable b
* EXPRESSION 
 50:     LD  3,-2(1)	Load address of base of array a
 51:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 52:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -4
 53:     LD  4,-4(1)	Pop left into ac1 
 54:    SUB  3,4,3	compute location from index 
 55:     LD  3,0(3)	Load array element 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 56:    LDC  2,0(6)	Set return value to 0 
 57:     LD  3,-1(1)	Load return address 
 58:     LD  1,0(1)	Adjust fp 
 59:    JMP  7,0(3)	Return 
* END FUNCTION dog
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 60:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -14
* Init local symbol  a
 61:    LDC  3,10(6)	init size of array a
 62:     ST  3,-2(1)	save size of array a
* Compound Body 
* EXPRESSION 
 63:    LDC  3,333(6)	Load integer constant 
 64:     ST  3,-13(1)	Store variable b
* EXPRESSION 
 65:    LDC  3,9(6)	Load integer constant 
 66:     ST  3,-14(1)	Push index 
* TOFF dec: -15
 67:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -14
 68:     LD  4,-14(1)	Pop index 
 69:    LDA  5,-3(1)	Load address of base of array a
 70:    SUB  5,5,4	Compute offset of value 
 71:     ST  3,0(5)	Store variable a
* EXPRESSION 
 72:     LD  3,-13(1)	Load variable b
* EXPRESSION 
 73:    LDA  3,-3(1)	Load address of base of array a
 74:     ST  3,-14(1)	Push left side 
* TOFF dec: -15
 75:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -14
 76:     LD  4,-14(1)	Pop left into ac1 
 77:    SUB  3,4,3	compute location from index 
 78:     LD  3,0(3)	Load array element 
* EXPRESSION 
* CALL dog
 79:     ST  1,-14(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
 80:    LDA  3,-3(1)	Load address of base of array a
 81:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param 2
 82:     LD  3,-13(1)	Load variable b
 83:     ST  3,-17(1)	Push parameter 
* TOFF parm dec: -18
* Param end dog
 84:    LDA  1,-14(1)	Ghost frame becomes new active frame 
 85:    LDA  3,1(7)	Return address in ac 
 86:    JMP  7,-48(7)	CALL dog
 87:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -14
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 88:    LDC  2,0(6)	Set return value to 0 
 89:     LD  3,-1(1)	Load return address 
 90:     LD  1,0(1)	Adjust fp 
 91:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,91(7)	Jump to init [backpatch] 
* INIT 
 92:    LDA  1,0(0)	set first frame at end of globals 
 93:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 94:    LDA  3,1(7)	Return address in ac 
 95:    JMP  7,-36(7)	Jump to main 
 96:   HALT  0,0,0	DONE! 
* END INIT 
