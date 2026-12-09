* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  arrayAssign.c-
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
* FUNCTION main
* TOFF set beginning of frame: -2
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
 40:    LDC  3,6(6)	Load integer constant 
 41:     ST  3,-2(1)	Push index 
* TOFF dec: -3
 42:    LDC  3,999(6)	Load integer constant 
* TOFF inc: -2
 43:     LD  4,-2(1)	Pop index 
 44:    LDA  5,-2(0)	Load address of base of array gy
 45:    SUB  5,5,4	Compute offset of value 
 46:     ST  3,0(5)	Store variable gy
* EXPRESSION 
* CALL output
 47:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 48:    LDA  3,-2(0)	Load address of base of array gy
 49:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 50:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -4
 51:     LD  4,-4(1)	Pop left into ac1 
 52:    SUB  3,4,3	compute location from index 
 53:     LD  3,0(3)	Load array element 
 54:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
 55:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 56:    LDA  3,1(7)	Return address in ac 
 57:    JMP  7,-52(7)	CALL output
 58:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
 59:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
 60:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 61:    LDA  3,1(7)	Return address in ac 
 62:    JMP  7,-29(7)	CALL outnl
 63:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
 64:    LDC  3,7(6)	Load integer constant 
 65:     ST  3,-2(1)	Push index 
* TOFF dec: -3
 66:    LDC  3,111(6)	Load integer constant 
 67:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 68:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -3
 69:     LD  4,-3(1)	Pop left into ac1 
 70:    ADD  3,4,3	Op + 
* TOFF inc: -2
 71:     LD  4,-2(1)	Pop index 
 72:    LDA  5,-2(0)	Load address of base of array gy
 73:    SUB  5,5,4	Compute offset of value 
 74:     ST  3,0(5)	Store variable gy
* EXPRESSION 
* CALL output
 75:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 76:    LDA  3,-2(0)	Load address of base of array gy
 77:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 78:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -4
 79:     LD  4,-4(1)	Pop left into ac1 
 80:    SUB  3,4,3	compute location from index 
 81:     LD  3,0(3)	Load array element 
 82:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
 83:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 84:    LDA  3,1(7)	Return address in ac 
 85:    JMP  7,-80(7)	CALL output
 86:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
 87:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
 88:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 89:    LDA  3,1(7)	Return address in ac 
 90:    JMP  7,-57(7)	CALL outnl
 91:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
 92:    LDC  3,9(6)	Load integer constant 
 93:     ST  3,-2(1)	Push index 
* TOFF dec: -3
 94:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -2
 95:     LD  4,-2(1)	Pop index 
 96:    LDA  5,-2(0)	Load address of base of array gy
 97:    SUB  5,5,4	Compute offset of value 
 98:     ST  3,0(5)	Store variable gy
* EXPRESSION 
 99:    LDC  3,8(6)	Load integer constant 
100:     ST  3,-2(1)	Push index 
* TOFF dec: -3
101:    LDA  3,-2(0)	Load address of base of array gy
102:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
103:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -3
104:     LD  4,-3(1)	Pop left into ac1 
105:    SUB  3,4,3	compute location from index 
106:     LD  3,0(3)	Load array element 
* TOFF inc: -2
107:     LD  4,-2(1)	Pop index 
108:    LDA  5,-2(0)	Load address of base of array gy
109:    SUB  5,5,4	Compute offset of value 
110:     ST  3,0(5)	Store variable gy
* EXPRESSION 
* CALL output
111:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
112:    LDA  3,-2(0)	Load address of base of array gy
113:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
114:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -4
115:     LD  4,-4(1)	Pop left into ac1 
116:    SUB  3,4,3	compute location from index 
117:     LD  3,0(3)	Load array element 
118:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
119:    LDA  1,-2(1)	Ghost frame becomes new active frame 
120:    LDA  3,1(7)	Return address in ac 
121:    JMP  7,-116(7)	CALL output
122:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
123:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
124:    LDA  1,-2(1)	Ghost frame becomes new active frame 
125:    LDA  3,1(7)	Return address in ac 
126:    JMP  7,-93(7)	CALL outnl
127:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
128:    LDC  2,0(6)	Set return value to 0 
129:     LD  3,-1(1)	Load return address 
130:     LD  1,0(1)	Adjust fp 
131:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,131(7)	Jump to init [backpatch] 
* INIT 
132:    LDA  1,-12(0)	set first frame at end of globals 
133:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  gy
134:    LDC  3,10(6)	load size of array gy
135:     ST  3,-1(0)	save size of array gy
* END INIT GLOBALS AND STATICS 
136:    LDA  3,1(7)	Return address in ac 
137:    JMP  7,-99(7)	Jump to main 
138:   HALT  0,0,0	DONE! 
* END INIT 
