* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  b0b.c-
* Date compiled:  Fri Dec 11 19:44:58 2026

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
* CALL outputb
 40:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 41:    LDC  3,0(6)	Load Boolean constant 
 42:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 43:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
 44:     LD  4,-4(1)	Pop left into ac1 
 45:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 46:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 47:    LDA  3,1(7)	Return address in ac 
 48:    JMP  7,-32(7)	CALL outputb
 49:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 50:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 51:    LDC  3,0(6)	Load Boolean constant 
 52:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 53:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
 54:     LD  4,-4(1)	Pop left into ac1 
 55:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 56:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 57:    LDA  3,1(7)	Return address in ac 
 58:    JMP  7,-42(7)	CALL outputb
 59:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 60:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 61:    LDC  3,1(6)	Load Boolean constant 
 62:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 63:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
 64:     LD  4,-4(1)	Pop left into ac1 
 65:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 66:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 67:    LDA  3,1(7)	Return address in ac 
 68:    JMP  7,-52(7)	CALL outputb
 69:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 70:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 71:    LDC  3,1(6)	Load Boolean constant 
 72:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 73:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
 74:     LD  4,-4(1)	Pop left into ac1 
 75:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 76:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 77:    LDA  3,1(7)	Return address in ac 
 78:    JMP  7,-62(7)	CALL outputb
 79:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 80:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 81:    LDC  3,0(6)	Load Boolean constant 
 82:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 83:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
 84:     LD  4,-4(1)	Pop left into ac1 
 85:    AND  3,4,3	Op AND 
 86:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 87:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 88:    LDA  3,1(7)	Return address in ac 
 89:    JMP  7,-73(7)	CALL outputb
 90:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 91:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 92:    LDC  3,0(6)	Load Boolean constant 
 93:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 94:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
 95:     LD  4,-4(1)	Pop left into ac1 
 96:    AND  3,4,3	Op AND 
 97:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 98:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 99:    LDA  3,1(7)	Return address in ac 
100:    JMP  7,-84(7)	CALL outputb
101:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
102:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
103:    LDC  3,1(6)	Load Boolean constant 
104:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
105:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
106:     LD  4,-4(1)	Pop left into ac1 
107:    AND  3,4,3	Op AND 
108:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
109:    LDA  1,-2(1)	Ghost frame becomes new active frame 
110:    LDA  3,1(7)	Return address in ac 
111:    JMP  7,-95(7)	CALL outputb
112:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
113:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
114:    LDC  3,1(6)	Load Boolean constant 
115:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
116:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
117:     LD  4,-4(1)	Pop left into ac1 
118:    AND  3,4,3	Op AND 
119:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
120:    LDA  1,-2(1)	Ghost frame becomes new active frame 
121:    LDA  3,1(7)	Return address in ac 
122:    JMP  7,-106(7)	CALL outputb
123:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
124:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
125:    LDC  3,0(6)	Load Boolean constant 
126:    LDC  4,1(6)	Load 1 
127:    XOR  3,3,4	Op XOR to get logical not 
128:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
129:    LDA  1,-2(1)	Ghost frame becomes new active frame 
130:    LDA  3,1(7)	Return address in ac 
131:    JMP  7,-115(7)	CALL outputb
132:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
133:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
134:    LDC  3,1(6)	Load Boolean constant 
135:    LDC  4,1(6)	Load 1 
136:    XOR  3,3,4	Op XOR to get logical not 
137:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
138:    LDA  1,-2(1)	Ghost frame becomes new active frame 
139:    LDA  3,1(7)	Return address in ac 
140:    JMP  7,-124(7)	CALL outputb
141:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
142:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
143:    LDA  1,-2(1)	Ghost frame becomes new active frame 
144:    LDA  3,1(7)	Return address in ac 
145:    JMP  7,-112(7)	CALL outnl
146:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
147:    LDC  2,0(6)	Set return value to 0 
148:     LD  3,-1(1)	Load return address 
149:     LD  1,0(1)	Adjust fp 
150:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,150(7)	Jump to init [backpatch] 
* INIT 
151:    LDA  1,0(0)	set first frame at end of globals 
152:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
153:    LDA  3,1(7)	Return address in ac 
154:    JMP  7,-116(7)	Jump to main 
155:   HALT  0,0,0	DONE! 
* END INIT 
