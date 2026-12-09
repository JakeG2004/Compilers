* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  b0b.c-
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
 45:     OR  3,4,3	Op OR 
 46:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 47:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 48:    LDA  3,1(7)	Return address in ac 
 49:    JMP  7,-33(7)	CALL outputb
 50:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 51:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 52:    LDC  3,0(6)	Load Boolean constant 
 53:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 54:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
 55:     LD  4,-4(1)	Pop left into ac1 
 56:     OR  3,4,3	Op OR 
 57:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 58:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 59:    LDA  3,1(7)	Return address in ac 
 60:    JMP  7,-44(7)	CALL outputb
 61:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 62:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 63:    LDC  3,1(6)	Load Boolean constant 
 64:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 65:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
 66:     LD  4,-4(1)	Pop left into ac1 
 67:     OR  3,4,3	Op OR 
 68:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 69:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 70:    LDA  3,1(7)	Return address in ac 
 71:    JMP  7,-55(7)	CALL outputb
 72:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 73:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 74:    LDC  3,1(6)	Load Boolean constant 
 75:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 76:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
 77:     LD  4,-4(1)	Pop left into ac1 
 78:     OR  3,4,3	Op OR 
 79:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 80:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 81:    LDA  3,1(7)	Return address in ac 
 82:    JMP  7,-66(7)	CALL outputb
 83:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 84:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 85:    LDC  3,0(6)	Load Boolean constant 
 86:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 87:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
 88:     LD  4,-4(1)	Pop left into ac1 
 89:    AND  3,4,3	Op AND 
 90:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 91:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 92:    LDA  3,1(7)	Return address in ac 
 93:    JMP  7,-77(7)	CALL outputb
 94:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 95:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 96:    LDC  3,0(6)	Load Boolean constant 
 97:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 98:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
 99:     LD  4,-4(1)	Pop left into ac1 
100:    AND  3,4,3	Op AND 
101:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
102:    LDA  1,-2(1)	Ghost frame becomes new active frame 
103:    LDA  3,1(7)	Return address in ac 
104:    JMP  7,-88(7)	CALL outputb
105:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
106:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
107:    LDC  3,1(6)	Load Boolean constant 
108:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
109:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
110:     LD  4,-4(1)	Pop left into ac1 
111:    AND  3,4,3	Op AND 
112:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
113:    LDA  1,-2(1)	Ghost frame becomes new active frame 
114:    LDA  3,1(7)	Return address in ac 
115:    JMP  7,-99(7)	CALL outputb
116:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
117:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
118:    LDC  3,1(6)	Load Boolean constant 
119:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
120:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
121:     LD  4,-4(1)	Pop left into ac1 
122:    AND  3,4,3	Op AND 
123:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
124:    LDA  1,-2(1)	Ghost frame becomes new active frame 
125:    LDA  3,1(7)	Return address in ac 
126:    JMP  7,-110(7)	CALL outputb
127:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
128:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
129:    LDC  3,0(6)	Load Boolean constant 
130:    LDC  4,1(6)	Load 1 
131:    XOR  3,3,4	Op XOR to get logical not 
132:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
133:    LDA  1,-2(1)	Ghost frame becomes new active frame 
134:    LDA  3,1(7)	Return address in ac 
135:    JMP  7,-119(7)	CALL outputb
136:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
137:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
138:    LDC  3,1(6)	Load Boolean constant 
139:    LDC  4,1(6)	Load 1 
140:    XOR  3,3,4	Op XOR to get logical not 
141:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
142:    LDA  1,-2(1)	Ghost frame becomes new active frame 
143:    LDA  3,1(7)	Return address in ac 
144:    JMP  7,-128(7)	CALL outputb
145:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
146:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
147:    LDA  1,-2(1)	Ghost frame becomes new active frame 
148:    LDA  3,1(7)	Return address in ac 
149:    JMP  7,-116(7)	CALL outnl
150:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
151:    LDC  2,0(6)	Set return value to 0 
152:     LD  3,-1(1)	Load return address 
153:     LD  1,0(1)	Adjust fp 
154:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,154(7)	Jump to init [backpatch] 
* INIT 
155:    LDA  1,0(0)	set first frame at end of globals 
156:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
157:    LDA  3,1(7)	Return address in ac 
158:    JMP  7,-120(7)	Jump to main 
159:   HALT  0,0,0	DONE! 
* END INIT 
