* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  s02.c-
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
* FUNCTION toad
* TOFF set beginning of frame: -2
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 40:    LDC  2,0(6)	Set return value to 0 
 41:     LD  3,-1(1)	Load return address 
 42:     LD  1,0(1)	Adjust fp 
 43:    JMP  7,0(3)	Return 
* END FUNCTION toad
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION load
* TOFF set beginning of frame: -2
 44:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 45:    LDC  2,0(6)	Set return value to 0 
 46:     LD  3,-1(1)	Load return address 
 47:     LD  1,0(1)	Adjust fp 
 48:    JMP  7,0(3)	Return 
* END FUNCTION load
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION sum
* TOFF set beginning of frame: -4
 49:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
 50:     LD  3,-3(1)	Load variable x
 51:     LD  4,-104(0)	load lhs variable runningSum
 52:    ADD  3,4,3	op += 
 53:     ST  3,-104(0)	Store variable runningSum
* RETURN 
 54:     LD  3,-104(0)	Load variable runningSum
 55:    LDA  2,0(3)	Copy result to return register 
 56:     LD  3,-1(1)	Load return address 
 57:     LD  1,0(1)	Adjust fp 
 58:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 59:    LDC  2,0(6)	Set return value to 0 
 60:     LD  3,-1(1)	Load return address 
 61:     LD  1,0(1)	Adjust fp 
 62:    JMP  7,0(3)	Return 
* END FUNCTION sum
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 63:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
 64:    LDC  3,7000(6)	Load integer constant 
 65:     ST  3,-2(0)	Store variable runningSum
* EXPRESSION 
* CALL output
 66:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 67:     LD  3,-2(0)	Load variable runningSum
 68:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
 69:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 70:    LDA  3,1(7)	Return address in ac 
 71:    JMP  7,-66(7)	CALL output
 72:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL sum
 73:     ST  1,-2(1)	Store fp in ghost frame for sum
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 74:    LDC  3,1(6)	Load Boolean constant 
 75:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param 2
 76:    LDC  3,666(6)	Load integer constant 
 77:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end sum
 78:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 79:    LDA  3,1(7)	Return address in ac 
 80:    JMP  7,-32(7)	CALL sum
 81:    LDA  3,0(2)	Save the result in ac 
* Call end sum
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL sum
 82:     ST  1,-2(1)	Store fp in ghost frame for sum
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 83:    LDC  3,0(6)	Load Boolean constant 
 84:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param 2
 85:    LDC  3,3(6)	Load integer constant 
 86:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end sum
 87:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 88:    LDA  3,1(7)	Return address in ac 
 89:    JMP  7,-41(7)	CALL sum
 90:    LDA  3,0(2)	Save the result in ac 
* Call end sum
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
 91:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
* CALL sum
 92:     ST  1,-4(1)	Store fp in ghost frame for sum
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 93:    LDC  3,0(6)	Load Boolean constant 
 94:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param 2
 95:    LDC  3,0(6)	Load integer constant 
 96:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end sum
 97:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 98:    LDA  3,1(7)	Return address in ac 
 99:    JMP  7,-51(7)	CALL sum
100:    LDA  3,0(2)	Save the result in ac 
* Call end sum
* TOFF set before ghost frame: -4
101:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
102:    LDA  1,-2(1)	Ghost frame becomes new active frame 
103:    LDA  3,1(7)	Return address in ac 
104:    JMP  7,-99(7)	CALL output
105:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
106:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
107:     LD  3,-2(0)	Load variable runningSum
108:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
109:    LDA  1,-2(1)	Ghost frame becomes new active frame 
110:    LDA  3,1(7)	Return address in ac 
111:    JMP  7,-106(7)	CALL output
112:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
113:    LDC  2,0(6)	Set return value to 0 
114:     LD  3,-1(1)	Load return address 
115:     LD  1,0(1)	Adjust fp 
116:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,116(7)	Jump to init [backpatch] 
* INIT 
117:    LDA  1,-105(0)	set first frame at end of globals 
118:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  x
119:    LDC  3,100(6)	load size of array x
120:     ST  3,-3(0)	save size of array x
* END INIT GLOBALS AND STATICS 
121:    LDA  3,1(7)	Return address in ac 
122:    JMP  7,-60(7)	Jump to main 
123:   HALT  0,0,0	DONE! 
* END INIT 
