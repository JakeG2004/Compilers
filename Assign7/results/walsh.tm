* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  walsh.c-
* Date compiled:  Fri Dec 11 19:45:04 2026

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
* FUNCTION pow
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
 40:    LDC  3,1(6)	Load integer constant 
 41:     ST  3,-5(1)	Store variable ans
* EXPRESSION 
 42:     LD  3,-2(1)	Load variable n
 43:     ST  3,-4(1)	Store variable sqr
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 44:    LDC  2,0(6)	Set return value to 0 
 45:     LD  3,-1(1)	Load return address 
 46:     LD  1,0(1)	Adjust fp 
 47:    JMP  7,0(3)	Return 
* END FUNCTION pow
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION getFunc
* TOFF set beginning of frame: -3
 48:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
* CALL pow
 49:     ST  1,-6(1)	Store fp in ghost frame for pow
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 50:    LDC  3,2(6)	Load integer constant 
 51:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param 2
 52:     LD  3,-3(1)	Load variable numbits
 53:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end pow
 54:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 55:    LDA  3,1(7)	Return address in ac 
 56:    JMP  7,-18(7)	CALL pow
 57:    LDA  3,0(2)	Save the result in ac 
* Call end pow
* TOFF set before ghost frame: -6
 58:     ST  3,-5(1)	Store variable size
* EXPRESSION 
 59:    LDC  3,0(6)	Load integer constant 
 60:     ST  3,-4(1)	Store variable i
* RETURN 
 61:     LD  3,-3(1)	Load variable numbits
 62:    LDA  2,0(3)	Copy result to return register 
 63:     LD  3,-1(1)	Load return address 
 64:     LD  1,0(1)	Adjust fp 
 65:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 66:    LDC  2,0(6)	Set return value to 0 
 67:     LD  3,-1(1)	Load return address 
 68:     LD  1,0(1)	Adjust fp 
 69:    JMP  7,0(3)	Return 
* END FUNCTION getFunc
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION printFunc
* TOFF set beginning of frame: -4
 70:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
 71:    LDC  3,0(6)	Load integer constant 
 72:     ST  3,-4(1)	Store variable i
* EXPRESSION 
* CALL outnl
 73:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
 74:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 75:    LDA  3,1(7)	Return address in ac 
 76:    JMP  7,-43(7)	CALL outnl
 77:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 78:    LDC  2,0(6)	Set return value to 0 
 79:     LD  3,-1(1)	Load return address 
 80:     LD  1,0(1)	Adjust fp 
 81:    JMP  7,0(3)	Return 
* END FUNCTION printFunc
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION fwt
* TOFF set beginning of frame: -5
 82:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* EXPRESSION 
 83:     LD  3,-4(1)	Load variable size
 84:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 85:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -8
 86:     LD  4,-8(1)	Pop left into ac1 
 87:    DIV  3,4,3	Op / 
 88:     ST  3,-4(1)	Store variable size
* EXPRESSION 
 89:     LD  3,-3(1)	Load variable start
 90:     ST  3,-5(1)	Store variable a
* EXPRESSION 
 91:     LD  3,-3(1)	Load variable start
 92:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 93:     LD  3,-4(1)	Load variable size
* TOFF inc: -8
 94:     LD  4,-8(1)	Pop left into ac1 
 95:    ADD  3,4,3	Op + 
 96:     ST  3,-6(1)	Store variable b
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
 97:    LDC  2,0(6)	Set return value to 0 
 98:     LD  3,-1(1)	Load return address 
 99:     LD  1,0(1)	Adjust fp 
100:    JMP  7,0(3)	Return 
* END FUNCTION fwt
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION div
* TOFF set beginning of frame: -4
101:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
102:    LDC  3,0(6)	Load integer constant 
103:     ST  3,-4(1)	Store variable i
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
104:    LDC  2,0(6)	Set return value to 0 
105:     LD  3,-1(1)	Load return address 
106:     LD  1,0(1)	Adjust fp 
107:    JMP  7,0(3)	Return 
* END FUNCTION div
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
108:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -263
* Init local symbol  f
109:    LDC  3,256(6)	init size of array f
110:     ST  3,-2(1)	save size of array f
* Compound Body 
* RETURN 
111:    LDC  3,0(6)	Load integer constant 
112:    LDA  2,0(3)	Copy result to return register 
113:     LD  3,-1(1)	Load return address 
114:     LD  1,0(1)	Adjust fp 
115:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
116:    LDC  2,0(6)	Set return value to 0 
117:     LD  3,-1(1)	Load return address 
118:     LD  1,0(1)	Adjust fp 
119:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,119(7)	Jump to init [backpatch] 
* INIT 
120:    LDA  1,0(0)	set first frame at end of globals 
121:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
122:    LDA  3,1(7)	Return address in ac 
123:    JMP  7,-16(7)	Jump to main 
124:   HALT  0,0,0	DONE! 
* END INIT 
