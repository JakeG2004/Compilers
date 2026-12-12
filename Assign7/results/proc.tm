* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  proc.c-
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
* FUNCTION square
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* RETURN 
 40:     LD  3,-2(1)	Load variable x
 41:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 42:     LD  3,-2(1)	Load variable x
* TOFF inc: -3
 43:     LD  4,-3(1)	Pop left into ac1 
 44:    MUL  3,4,3	Op * 
 45:    LDA  2,0(3)	Copy result to return register 
 46:     LD  3,-1(1)	Load return address 
 47:     LD  1,0(1)	Adjust fp 
 48:    JMP  7,0(3)	Return 
* Add standard closing in case there is no return statement 
 49:    LDC  2,0(6)	Set return value to 0 
 50:     LD  3,-1(1)	Load return address 
 51:     LD  1,0(1)	Adjust fp 
 52:    JMP  7,0(3)	Return 
* END FUNCTION square
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION max
* TOFF set beginning of frame: -4
 53:     ST  3,-1(1)	Store return address 
* Add standard closing in case there is no return statement 
 54:    LDC  2,0(6)	Set return value to 0 
 55:     LD  3,-1(1)	Load return address 
 56:     LD  1,0(1)	Adjust fp 
 57:    JMP  7,0(3)	Return 
* END FUNCTION max
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION toInt
* TOFF set beginning of frame: -3
 58:     ST  3,-1(1)	Store return address 
* Add standard closing in case there is no return statement 
 59:    LDC  2,0(6)	Set return value to 0 
 60:     LD  3,-1(1)	Load return address 
 61:     LD  1,0(1)	Adjust fp 
 62:    JMP  7,0(3)	Return 
* END FUNCTION toInt
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION toBool
* TOFF set beginning of frame: -3
 63:     ST  3,-1(1)	Store return address 
* Add standard closing in case there is no return statement 
 64:    LDC  2,0(6)	Set return value to 0 
 65:     LD  3,-1(1)	Load return address 
 66:     LD  1,0(1)	Adjust fp 
 67:    JMP  7,0(3)	Return 
* END FUNCTION toBool
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 68:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
* CALL output
 69:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
* CALL square
 70:     ST  1,-8(1)	Store fp in ghost frame for square
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
 71:    LDC  3,31(6)	Load integer constant 
 72:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end square
 73:    LDA  1,-8(1)	Ghost frame becomes new active frame 
 74:    LDA  3,1(7)	Return address in ac 
 75:    JMP  7,-37(7)	CALL square
 76:    LDA  3,0(2)	Save the result in ac 
* Call end square
* TOFF set before ghost frame: -8
 77:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
 78:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 79:    LDA  3,1(7)	Return address in ac 
 80:    JMP  7,-75(7)	CALL output
 81:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
 82:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
 83:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 84:    LDA  3,1(7)	Return address in ac 
 85:    JMP  7,-52(7)	CALL outnl
 86:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
 87:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
* CALL max
 88:     ST  1,-8(1)	Store fp in ghost frame for max
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
 89:    LDC  3,131(6)	Load integer constant 
 90:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param 2
 91:    LDC  3,42(6)	Load integer constant 
 92:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end max
 93:    LDA  1,-8(1)	Ghost frame becomes new active frame 
 94:    LDA  3,1(7)	Return address in ac 
 95:    JMP  7,-43(7)	CALL max
 96:    LDA  3,0(2)	Save the result in ac 
* Call end max
* TOFF set before ghost frame: -8
 97:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
 98:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 99:    LDA  3,1(7)	Return address in ac 
100:    JMP  7,-95(7)	CALL output
101:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
102:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
103:    LDA  1,-6(1)	Ghost frame becomes new active frame 
104:    LDA  3,1(7)	Return address in ac 
105:    JMP  7,-72(7)	CALL outnl
106:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL toBool
107:     ST  1,-6(1)	Store fp in ghost frame for toBool
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
108:    LDC  3,42(6)	Load integer constant 
109:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end toBool
110:    LDA  1,-6(1)	Ghost frame becomes new active frame 
111:    LDA  3,1(7)	Return address in ac 
112:    JMP  7,-50(7)	CALL toBool
113:    LDA  3,0(2)	Save the result in ac 
* Call end toBool
* TOFF set before ghost frame: -6
114:     ST  3,-2(1)	Store variable a
* EXPRESSION 
* CALL toInt
115:     ST  1,-6(1)	Store fp in ghost frame for toInt
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
116:    LDC  3,1(6)	Load Boolean constant 
117:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end toInt
118:    LDA  1,-6(1)	Ghost frame becomes new active frame 
119:    LDA  3,1(7)	Return address in ac 
120:    JMP  7,-63(7)	CALL toInt
121:    LDA  3,0(2)	Save the result in ac 
* Call end toInt
* TOFF set before ghost frame: -6
122:     ST  3,-4(1)	Store variable x
* EXPRESSION 
* CALL output
123:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
124:     LD  3,-4(1)	Load variable x
125:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
126:    LDA  1,-6(1)	Ghost frame becomes new active frame 
127:    LDA  3,1(7)	Return address in ac 
128:    JMP  7,-123(7)	CALL output
129:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
130:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
131:     LD  3,-2(1)	Load variable a
132:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
133:    LDA  1,-6(1)	Ghost frame becomes new active frame 
134:    LDA  3,1(7)	Return address in ac 
135:    JMP  7,-119(7)	CALL outputb
136:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
137:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
138:    LDA  1,-6(1)	Ghost frame becomes new active frame 
139:    LDA  3,1(7)	Return address in ac 
140:    JMP  7,-107(7)	CALL outnl
141:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
142:    LDC  2,0(6)	Set return value to 0 
143:     LD  3,-1(1)	Load return address 
144:     LD  1,0(1)	Adjust fp 
145:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,145(7)	Jump to init [backpatch] 
* INIT 
146:    LDA  1,0(0)	set first frame at end of globals 
147:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
148:    LDA  3,1(7)	Return address in ac 
149:    JMP  7,-82(7)	Jump to main 
150:   HALT  0,0,0	DONE! 
* END INIT 
