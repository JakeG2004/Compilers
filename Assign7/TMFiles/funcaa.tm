* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  funcaa.c-
* Date compiled:  Tue Dec  8 20:25:46 2026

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
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 40:     LD  3,-2(1)	Load address of base of array z
 41:     LD  3,1(3)	Load array size 
* EXPRESSION 
 42:     LD  3,-2(1)	Load address of base of array z
 43:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 44:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -3
 45:     LD  4,-3(1)	Pop left into ac1 
 46:    SUB  3,4,3	compute location from index 
 47:     LD  3,0(3)	Load array element 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 48:    LDC  2,0(6)	Set return value to 0 
 49:     LD  3,-1(1)	Load return address 
 50:     LD  1,0(1)	Adjust fp 
 51:    JMP  7,0(3)	Return 
* END FUNCTION cat
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION dog
* TOFF set beginning of frame: -3
 52:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -27
* Init local symbol  y
 53:    LDC  3,23(6)	init size of array y
 54:     ST  3,-3(1)	save size of array y
* Compound Body 
* EXPRESSION 
 55:     LD  3,-2(1)	Load address of base of array x
 56:     LD  3,1(3)	Load array size 
* EXPRESSION 
 57:    LDA  3,-4(1)	Load address of base of array y
 58:     LD  3,1(3)	Load array size 
* EXPRESSION 
 59:    LDC  3,7(6)	Load integer constant 
 60:     ST  3,-27(1)	Push index 
* TOFF dec: -28
 61:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -27
 62:     LD  4,-27(1)	Pop index 
 63:    LDA  5,-4(1)	Load address of base of array y
 64:    SUB  5,5,4	Compute offset of value 
 65:     ST  3,0(5)	Store variable y
* EXPRESSION 
* CALL cat
 66:     ST  1,-27(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -28
* TOFF dec room for return ptr: -29
* Param 1
 67:     LD  3,-2(1)	Load address of base of array x
 68:     ST  3,-29(1)	Push parameter 
* TOFF parm dec: -30
* Param end cat
 69:    LDA  1,-27(1)	Ghost frame becomes new active frame 
 70:    LDA  3,1(7)	Return address in ac 
 71:    JMP  7,-33(7)	CALL cat
 72:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -27
* EXPRESSION 
* CALL cat
 73:     ST  1,-27(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -28
* TOFF dec room for return ptr: -29
* Param 1
 74:    LDA  3,-4(1)	Load address of base of array y
 75:     ST  3,-29(1)	Push parameter 
* TOFF parm dec: -30
* Param end cat
 76:    LDA  1,-27(1)	Ghost frame becomes new active frame 
 77:    LDA  3,1(7)	Return address in ac 
 78:    JMP  7,-40(7)	CALL cat
 79:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -27
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 80:    LDC  2,0(6)	Set return value to 0 
 81:     LD  3,-1(1)	Load return address 
 82:     LD  1,0(1)	Adjust fp 
 83:    JMP  7,0(3)	Return 
* END FUNCTION dog
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 84:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -20
* Init local symbol  a
 85:    LDC  3,17(6)	init size of array a
 86:     ST  3,-2(1)	save size of array a
* Compound Body 
* EXPRESSION 
 87:    LDC  3,7(6)	Load integer constant 
 88:     ST  3,-20(1)	Push index 
* TOFF dec: -21
 89:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -20
 90:     LD  4,-20(1)	Pop index 
 91:    LDA  5,-3(1)	Load address of base of array a
 92:    SUB  5,5,4	Compute offset of value 
 93:     ST  3,0(5)	Store variable a
* EXPRESSION 
* CALL dog
 94:     ST  1,-20(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -21
* TOFF dec room for return ptr: -22
* Param 1
 95:    LDA  3,-3(1)	Load address of base of array a
 96:     ST  3,-22(1)	Push parameter 
* TOFF parm dec: -23
* Param end dog
 97:    LDA  1,-20(1)	Ghost frame becomes new active frame 
 98:    LDA  3,1(7)	Return address in ac 
 99:    JMP  7,-48(7)	CALL dog
100:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -20
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
101:    LDC  2,0(6)	Set return value to 0 
102:     LD  3,-1(1)	Load return address 
103:     LD  1,0(1)	Adjust fp 
104:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,104(7)	Jump to init [backpatch] 
* INIT 
105:    LDA  1,0(0)	set first frame at end of globals 
106:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
107:    LDA  3,1(7)	Return address in ac 
108:    JMP  7,-25(7)	Jump to main 
109:   HALT  0,0,0	DONE! 
* END INIT 
