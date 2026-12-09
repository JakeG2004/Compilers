* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  call5.c-
* Date compiled:  Tue Dec  8 20:25:44 2026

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
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 40:    LDC  3,2(6)	Load integer constant 
 41:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 42:     LD  3,-2(1)	Load variable x
* TOFF inc: -3
 43:     LD  4,-3(1)	Pop left into ac1 
 44:    MUL  3,4,3	Op * 
 45:     ST  3,0(0)	Store variable g
* RETURN 
 46:     LD  3,-2(1)	Load variable x
 47:    LDA  2,0(3)	Copy result to return register 
 48:     LD  3,-1(1)	Load return address 
 49:     LD  1,0(1)	Adjust fp 
 50:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 51:    LDC  2,0(6)	Set return value to 0 
 52:     LD  3,-1(1)	Load return address 
 53:     LD  1,0(1)	Adjust fp 
 54:    JMP  7,0(3)	Return 
* END FUNCTION dog
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION cat
* TOFF set beginning of frame: -3
 55:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 56:    LDC  3,3(6)	Load integer constant 
 57:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 58:     LD  3,-2(1)	Load variable x
* TOFF inc: -3
 59:     LD  4,-3(1)	Pop left into ac1 
 60:    MUL  3,4,3	Op * 
 61:     ST  3,0(0)	Store variable g
* RETURN 
 62:     LD  3,-1(1)	Load return address 
 63:     LD  1,0(1)	Adjust fp 
 64:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 65:    LDC  2,0(6)	Set return value to 0 
 66:     LD  3,-1(1)	Load return address 
 67:     LD  1,0(1)	Adjust fp 
 68:    JMP  7,0(3)	Return 
* END FUNCTION cat
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION elk
* TOFF set beginning of frame: -3
 69:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 70:    LDC  3,4(6)	Load integer constant 
 71:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 72:     LD  3,-2(1)	Load variable x
* TOFF inc: -3
 73:     LD  4,-3(1)	Pop left into ac1 
 74:    MUL  3,4,3	Op * 
 75:     ST  3,0(0)	Store variable g
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 76:    LDC  2,0(6)	Set return value to 0 
 77:     LD  3,-1(1)	Load return address 
 78:     LD  1,0(1)	Adjust fp 
 79:    JMP  7,0(3)	Return 
* END FUNCTION elk
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION fox
* TOFF set beginning of frame: -3
 80:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 81:    LDC  3,5(6)	Load integer constant 
 82:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 83:     LD  3,-2(1)	Load variable x
* TOFF inc: -3
 84:     LD  4,-3(1)	Pop left into ac1 
 85:    MUL  3,4,3	Op * 
 86:     ST  3,0(0)	Store variable g
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 87:    LDC  2,0(6)	Set return value to 0 
 88:     LD  3,-1(1)	Load return address 
 89:     LD  1,0(1)	Adjust fp 
 90:    JMP  7,0(3)	Return 
* END FUNCTION fox
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 91:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
 92:    LDC  3,1279(6)	Load integer constant 
 93:     ST  3,0(0)	Store variable g
* EXPRESSION 
* CALL output
 94:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 95:     LD  3,0(0)	Load variable g
 96:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
 97:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 98:    LDA  3,1(7)	Return address in ac 
 99:    JMP  7,-94(7)	CALL output
100:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
101:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
* CALL dog
102:     ST  1,-4(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
103:    LDC  3,111(6)	Load integer constant 
104:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end dog
105:    LDA  1,-4(1)	Ghost frame becomes new active frame 
106:    LDA  3,1(7)	Return address in ac 
107:    JMP  7,-69(7)	CALL dog
108:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -4
109:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
110:    LDA  1,-2(1)	Ghost frame becomes new active frame 
111:    LDA  3,1(7)	Return address in ac 
112:    JMP  7,-107(7)	CALL output
113:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
114:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
115:     LD  3,0(0)	Load variable g
116:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
117:    LDA  1,-2(1)	Ghost frame becomes new active frame 
118:    LDA  3,1(7)	Return address in ac 
119:    JMP  7,-114(7)	CALL output
120:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL cat
121:     ST  1,-2(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
122:    LDC  3,222(6)	Load integer constant 
123:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end cat
124:    LDA  1,-2(1)	Ghost frame becomes new active frame 
125:    LDA  3,1(7)	Return address in ac 
126:    JMP  7,-72(7)	CALL cat
127:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
128:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
129:     LD  3,0(0)	Load variable g
130:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
131:    LDA  1,-2(1)	Ghost frame becomes new active frame 
132:    LDA  3,1(7)	Return address in ac 
133:    JMP  7,-128(7)	CALL output
134:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL elk
135:     ST  1,-2(1)	Store fp in ghost frame for elk
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
136:    LDC  3,333(6)	Load integer constant 
137:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end elk
138:    LDA  1,-2(1)	Ghost frame becomes new active frame 
139:    LDA  3,1(7)	Return address in ac 
140:    JMP  7,-72(7)	CALL elk
141:    LDA  3,0(2)	Save the result in ac 
* Call end elk
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
142:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
143:     LD  3,0(0)	Load variable g
144:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
145:    LDA  1,-2(1)	Ghost frame becomes new active frame 
146:    LDA  3,1(7)	Return address in ac 
147:    JMP  7,-142(7)	CALL output
148:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
149:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
* CALL fox
150:     ST  1,-4(1)	Store fp in ghost frame for fox
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
151:    LDC  3,444(6)	Load integer constant 
152:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end fox
153:    LDA  1,-4(1)	Ghost frame becomes new active frame 
154:    LDA  3,1(7)	Return address in ac 
155:    JMP  7,-76(7)	CALL fox
156:    LDA  3,0(2)	Save the result in ac 
* Call end fox
* TOFF set before ghost frame: -4
157:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
158:    LDA  1,-2(1)	Ghost frame becomes new active frame 
159:    LDA  3,1(7)	Return address in ac 
160:    JMP  7,-155(7)	CALL output
161:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
162:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
163:     LD  3,0(0)	Load variable g
164:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
165:    LDA  1,-2(1)	Ghost frame becomes new active frame 
166:    LDA  3,1(7)	Return address in ac 
167:    JMP  7,-162(7)	CALL output
168:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
169:    LDC  2,0(6)	Set return value to 0 
170:     LD  3,-1(1)	Load return address 
171:     LD  1,0(1)	Adjust fp 
172:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,172(7)	Jump to init [backpatch] 
* INIT 
173:    LDA  1,-1(0)	set first frame at end of globals 
174:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
175:    LDA  3,1(7)	Return address in ac 
176:    JMP  7,-86(7)	Jump to main 
177:   HALT  0,0,0	DONE! 
* END INIT 
