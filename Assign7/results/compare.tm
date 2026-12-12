* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  compare.c-
* Date compiled:  Fri Dec 11 19:44:59 2026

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
 41:    LDC  3,1(6)	Load integer constant 
 42:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 43:    LDC  3,2(6)	Load integer constant 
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
 51:    LDC  3,2(6)	Load integer constant 
 52:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 53:    LDC  3,2(6)	Load integer constant 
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
 61:    LDC  3,3(6)	Load integer constant 
 62:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 63:    LDC  3,2(6)	Load integer constant 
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
 71:    LDC  3,1(6)	Load integer constant 
 72:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 73:    LDC  3,2(6)	Load integer constant 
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
 81:    LDC  3,2(6)	Load integer constant 
 82:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 83:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
 84:     LD  4,-4(1)	Pop left into ac1 
 85:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 86:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 87:    LDA  3,1(7)	Return address in ac 
 88:    JMP  7,-72(7)	CALL outputb
 89:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 90:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 91:    LDC  3,3(6)	Load integer constant 
 92:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 93:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
 94:     LD  4,-4(1)	Pop left into ac1 
 95:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 96:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 97:    LDA  3,1(7)	Return address in ac 
 98:    JMP  7,-82(7)	CALL outputb
 99:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
100:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
101:    LDC  3,1(6)	Load integer constant 
102:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
103:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
104:     LD  4,-4(1)	Pop left into ac1 
105:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
106:    LDA  1,-2(1)	Ghost frame becomes new active frame 
107:    LDA  3,1(7)	Return address in ac 
108:    JMP  7,-92(7)	CALL outputb
109:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
110:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
111:    LDC  3,2(6)	Load integer constant 
112:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
113:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
114:     LD  4,-4(1)	Pop left into ac1 
115:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
116:    LDA  1,-2(1)	Ghost frame becomes new active frame 
117:    LDA  3,1(7)	Return address in ac 
118:    JMP  7,-102(7)	CALL outputb
119:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
120:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
121:    LDC  3,3(6)	Load integer constant 
122:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
123:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
124:     LD  4,-4(1)	Pop left into ac1 
125:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
126:    LDA  1,-2(1)	Ghost frame becomes new active frame 
127:    LDA  3,1(7)	Return address in ac 
128:    JMP  7,-112(7)	CALL outputb
129:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
130:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
131:    LDC  3,1(6)	Load integer constant 
132:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
133:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
134:     LD  4,-4(1)	Pop left into ac1 
135:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
136:    LDA  1,-2(1)	Ghost frame becomes new active frame 
137:    LDA  3,1(7)	Return address in ac 
138:    JMP  7,-122(7)	CALL outputb
139:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
140:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
141:    LDC  3,2(6)	Load integer constant 
142:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
143:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
144:     LD  4,-4(1)	Pop left into ac1 
145:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
146:    LDA  1,-2(1)	Ghost frame becomes new active frame 
147:    LDA  3,1(7)	Return address in ac 
148:    JMP  7,-132(7)	CALL outputb
149:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
150:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
151:    LDC  3,3(6)	Load integer constant 
152:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
153:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
154:     LD  4,-4(1)	Pop left into ac1 
155:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
156:    LDA  1,-2(1)	Ghost frame becomes new active frame 
157:    LDA  3,1(7)	Return address in ac 
158:    JMP  7,-142(7)	CALL outputb
159:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
160:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
161:    LDC  3,1(6)	Load integer constant 
162:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
163:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
164:     LD  4,-4(1)	Pop left into ac1 
165:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
166:    LDA  1,-2(1)	Ghost frame becomes new active frame 
167:    LDA  3,1(7)	Return address in ac 
168:    JMP  7,-152(7)	CALL outputb
169:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
170:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
171:    LDC  3,2(6)	Load integer constant 
172:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
173:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
174:     LD  4,-4(1)	Pop left into ac1 
175:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
176:    LDA  1,-2(1)	Ghost frame becomes new active frame 
177:    LDA  3,1(7)	Return address in ac 
178:    JMP  7,-162(7)	CALL outputb
179:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
180:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
181:    LDC  3,3(6)	Load integer constant 
182:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
183:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
184:     LD  4,-4(1)	Pop left into ac1 
185:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
186:    LDA  1,-2(1)	Ghost frame becomes new active frame 
187:    LDA  3,1(7)	Return address in ac 
188:    JMP  7,-172(7)	CALL outputb
189:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
190:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
191:    LDC  3,1(6)	Load integer constant 
192:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
193:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
194:     LD  4,-4(1)	Pop left into ac1 
195:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
196:    LDA  1,-2(1)	Ghost frame becomes new active frame 
197:    LDA  3,1(7)	Return address in ac 
198:    JMP  7,-182(7)	CALL outputb
199:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
200:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
201:    LDC  3,2(6)	Load integer constant 
202:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
203:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
204:     LD  4,-4(1)	Pop left into ac1 
205:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
206:    LDA  1,-2(1)	Ghost frame becomes new active frame 
207:    LDA  3,1(7)	Return address in ac 
208:    JMP  7,-192(7)	CALL outputb
209:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
210:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
211:    LDC  3,3(6)	Load integer constant 
212:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
213:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
214:     LD  4,-4(1)	Pop left into ac1 
215:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
216:    LDA  1,-2(1)	Ghost frame becomes new active frame 
217:    LDA  3,1(7)	Return address in ac 
218:    JMP  7,-202(7)	CALL outputb
219:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
220:    LDC  2,0(6)	Set return value to 0 
221:     LD  3,-1(1)	Load return address 
222:     LD  1,0(1)	Adjust fp 
223:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,223(7)	Jump to init [backpatch] 
* INIT 
224:    LDA  1,0(0)	set first frame at end of globals 
225:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
226:    LDA  3,1(7)	Return address in ac 
227:    JMP  7,-189(7)	Jump to main 
228:   HALT  0,0,0	DONE! 
* END INIT 
