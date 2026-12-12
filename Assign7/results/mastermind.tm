* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  mastermind.c-
* Date compiled:  Fri Dec 11 19:45:02 2026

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
* FUNCTION rand
* TOFF set beginning of frame: -2
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
 40:     LD  3,-1(0)	load lhs variable n
 41:    LDA  3,1(3)	increment value of n
 42:     ST  3,-1(0)	Store variable n
* EXPRESSION 
 43:     LD  3,-1(0)	Load variable n
 44:     ST  3,-2(1)	Push index 
* TOFF dec: -3
 45:    LDC  3,1366(6)	Load integer constant 
 46:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 47:    LDA  3,-3(0)	Load address of base of array r
 48:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 49:     LD  3,-1(0)	Load variable n
 50:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 51:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -5
 52:     LD  4,-5(1)	Pop left into ac1 
 53:    SUB  3,4,3	Op - 
* TOFF inc: -4
 54:     LD  4,-4(1)	Pop left into ac1 
 55:    SUB  3,4,3	compute location from index 
 56:     LD  3,0(3)	Load array element 
* TOFF inc: -3
 57:     LD  4,-3(1)	Pop left into ac1 
 58:    MUL  3,4,3	Op * 
 59:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 60:    LDC  3,150889(6)	Load integer constant 
* TOFF inc: -3
 61:     LD  4,-3(1)	Pop left into ac1 
 62:    ADD  3,4,3	Op + 
 63:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 64:    LDC  3,714025(6)	Load integer constant 
* TOFF inc: -3
 65:     LD  4,-3(1)	Pop left into ac1 
 66:    MOD  3,4,3	Op % 
* TOFF inc: -2
 67:     LD  4,-2(1)	Pop index 
 68:    LDA  5,-3(0)	Load address of base of array r
 69:    SUB  5,5,4	Compute offset of value 
 70:     ST  3,0(5)	Store variable r
* RETURN 
 71:    LDA  3,-3(0)	Load address of base of array r
 72:     ST  3,-2(1)	Push left side 
* TOFF dec: -3
 73:     LD  3,-1(0)	Load variable n
* TOFF inc: -2
 74:     LD  4,-2(1)	Pop left into ac1 
 75:    SUB  3,4,3	compute location from index 
 76:     LD  3,0(3)	Load array element 
 77:    LDA  2,0(3)	Copy result to return register 
 78:     LD  3,-1(1)	Load return address 
 79:     LD  1,0(1)	Adjust fp 
 80:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 81:    LDC  2,0(6)	Set return value to 0 
 82:     LD  3,-1(1)	Load return address 
 83:     LD  1,0(1)	Adjust fp 
 84:    JMP  7,0(3)	Return 
* END FUNCTION rand
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION search
* TOFF set beginning of frame: -4
 85:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
 86:    LDC  3,0(6)	Load integer constant 
 87:     ST  3,-4(1)	Store variable i
* RETURN 
 88:    LDC  3,0(6)	Load Boolean constant 
 89:    LDA  2,0(3)	Copy result to return register 
 90:     LD  3,-1(1)	Load return address 
 91:     LD  1,0(1)	Adjust fp 
 92:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 93:    LDC  2,0(6)	Set return value to 0 
 94:     LD  3,-1(1)	Load return address 
 95:     LD  1,0(1)	Adjust fp 
 96:    JMP  7,0(3)	Return 
* END FUNCTION search
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION check
* TOFF set beginning of frame: -2
 97:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
 98:    LDC  3,0(6)	Load integer constant 
 99:     ST  3,-4(1)	Store variable c2
100:     ST  3,-3(1)	Store variable c1
101:     ST  3,-2(1)	Store variable i
* EXPRESSION 
* CALL output
102:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
103:     LD  3,-3(1)	Load variable c1
104:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
105:    LDA  1,-5(1)	Ghost frame becomes new active frame 
106:    LDA  3,1(7)	Return address in ac 
107:    JMP  7,-102(7)	CALL output
108:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL output
109:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
110:     LD  3,-4(1)	Load variable c2
111:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
112:    LDA  1,-5(1)	Ghost frame becomes new active frame 
113:    LDA  3,1(7)	Return address in ac 
114:    JMP  7,-109(7)	CALL output
115:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
116:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
117:    LDA  1,-5(1)	Ghost frame becomes new active frame 
118:    LDA  3,1(7)	Return address in ac 
119:    JMP  7,-86(7)	CALL outnl
120:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* RETURN 
121:     LD  3,-4(1)	Load variable c2
122:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
123:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -5
124:     LD  4,-5(1)	Pop left into ac1 
125:    LDA  2,0(3)	Copy result to return register 
126:     LD  3,-1(1)	Load return address 
127:     LD  1,0(1)	Adjust fp 
128:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
129:    LDC  2,0(6)	Set return value to 0 
130:     LD  3,-1(1)	Load return address 
131:     LD  1,0(1)	Adjust fp 
132:    JMP  7,0(3)	Return 
* END FUNCTION check
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION outputs
* TOFF set beginning of frame: -3
133:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
134:    LDC  3,0(6)	Load integer constant 
135:     ST  3,-3(1)	save starting value in index variable 
136:     LD  3,-2(1)	Load address of base of array c
137:     LD  3,1(3)	Load array size 
138:     ST  3,-4(1)	save stop value 
139:    LDC  3,1(6)	default increment by 1 
140:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
141:     LD  4,-3(1)	loop index 
142:     LD  5,-4(1)	stop value 
143:     LD  3,-5(1)	step value 
144:    SLT  3,4,5	for loop test: Op < 
145:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL outputc
147:     ST  1,-8(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
148:     LD  3,-2(1)	Load address of base of array c
149:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
150:     LD  3,-3(1)	Load variable i
* TOFF inc: -10
151:     LD  4,-10(1)	Pop left into ac1 
152:    SUB  3,4,3	compute location from index 
153:     LD  3,0(3)	Load array element 
154:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end outputc
155:    LDA  1,-8(1)	Ghost frame becomes new active frame 
156:    LDA  3,1(7)	Return address in ac 
157:    JMP  7,-130(7)	CALL outputc
158:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -8
* Bottom of loop increment and jump 
159:     LD  3,-3(1)	Load index 
160:     LD  5,-5(1)	Load step 
161:    ADD  3,3,5	increment 
162:     ST  3,-3(1)	store back to index 
163:    JMP  7,-23(7)	Go to beginning of loop 
146:    JMP  7,17(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
164:    LDC  2,0(6)	Set return value to 0 
165:     LD  3,-1(1)	Load return address 
166:     LD  1,0(1)	Adjust fp 
167:    JMP  7,0(3)	Return 
* END FUNCTION outputs
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION turn
* TOFF set beginning of frame: -2
168:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
169:     LD  3,0(0)	load lhs variable turns
170:    LDA  3,1(3)	increment value of turns
171:     ST  3,0(0)	Store variable turns
* EXPRESSION 
* CALL outputs
172:     ST  1,-3(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
142:    LIT  "Turn number:"
173:    LDA  3,-142(0)	Load address of char array 
174:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputs
175:    LDA  1,-3(1)	Ghost frame becomes new active frame 
176:    LDA  3,1(7)	Return address in ac 
177:    JMP  7,-45(7)	CALL outputs
178:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL output
179:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
180:     LD  3,0(0)	Load variable turns
181:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
182:    LDA  1,-3(1)	Ghost frame becomes new active frame 
183:    LDA  3,1(7)	Return address in ac 
184:    JMP  7,-179(7)	CALL output
185:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
186:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
187:    LDA  1,-3(1)	Ghost frame becomes new active frame 
188:    LDA  3,1(7)	Return address in ac 
189:    JMP  7,-156(7)	CALL outnl
190:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
191:    LDC  3,0(6)	Load integer constant 
192:     ST  3,-2(1)	Store variable i
* EXPRESSION 
* CALL outnl
193:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
194:    LDA  1,-3(1)	Ghost frame becomes new active frame 
195:    LDA  3,1(7)	Return address in ac 
196:    JMP  7,-163(7)	CALL outnl
197:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* RETURN 
198:    LDC  3,0(6)	Load Boolean constant 
199:    LDA  2,0(3)	Copy result to return register 
200:     LD  3,-1(1)	Load return address 
201:     LD  1,0(1)	Adjust fp 
202:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
203:    LDC  2,0(6)	Set return value to 0 
204:     LD  3,-1(1)	Load return address 
205:     LD  1,0(1)	Adjust fp 
206:    JMP  7,0(3)	Return 
* END FUNCTION turn
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
207:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL outputs
208:     ST  1,-3(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
155:    LIT  "Enter random seed:"
209:    LDA  3,-155(0)	Load address of char array 
210:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputs
211:    LDA  1,-3(1)	Ghost frame becomes new active frame 
212:    LDA  3,1(7)	Return address in ac 
213:    JMP  7,-81(7)	CALL outputs
214:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -3
* EXPRESSION 
215:    LDC  3,0(6)	Load integer constant 
216:     ST  3,-1(0)	Store variable n
* EXPRESSION 
217:    LDC  3,0(6)	Load integer constant 
218:     ST  3,-3(1)	Push index 
* TOFF dec: -4
* CALL input
219:     ST  1,-4(1)	Store fp in ghost frame for input
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end input
220:    LDA  1,-4(1)	Ghost frame becomes new active frame 
221:    LDA  3,1(7)	Return address in ac 
222:    JMP  7,-222(7)	CALL input
223:    LDA  3,0(2)	Save the result in ac 
* Call end input
* TOFF set before ghost frame: -4
* TOFF inc: -3
224:     LD  4,-3(1)	Pop index 
225:    LDA  5,-3(0)	Load address of base of array r
226:    SUB  5,5,4	Compute offset of value 
227:     ST  3,0(5)	Store variable r
* EXPRESSION 
* CALL outnl
228:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
229:    LDA  1,-3(1)	Ghost frame becomes new active frame 
230:    LDA  3,1(7)	Return address in ac 
231:    JMP  7,-198(7)	CALL outnl
232:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
233:    LDC  3,0(6)	Load integer constant 
234:     ST  3,-2(1)	Store variable i
* EXPRESSION 
235:    LDC  3,0(6)	Load integer constant 
236:     ST  3,0(0)	Store variable turns
* EXPRESSION 
* CALL outnl
237:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
238:    LDA  1,-3(1)	Ghost frame becomes new active frame 
239:    LDA  3,1(7)	Return address in ac 
240:    JMP  7,-207(7)	CALL outnl
241:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
242:    LDC  3,0(6)	Load integer constant 
243:     ST  3,-2(1)	Store variable i
* EXPRESSION 
* CALL outnl
244:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
245:    LDA  1,-3(1)	Ghost frame becomes new active frame 
246:    LDA  3,1(7)	Return address in ac 
247:    JMP  7,-214(7)	CALL outnl
248:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
249:    LDC  2,0(6)	Set return value to 0 
250:     LD  3,-1(1)	Load return address 
251:     LD  1,0(1)	Adjust fp 
252:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,252(7)	Jump to init [backpatch] 
* INIT 
253:    LDA  1,-173(0)	set first frame at end of globals 
254:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  guess
255:    LDC  3,4(6)	load size of array guess
256:     ST  3,-136(0)	save size of array guess
* Init global array symbol  known
257:    LDC  3,4(6)	load size of array known
258:     ST  3,-131(0)	save size of array known
* Init global array symbol  r
259:    LDC  3,128(6)	load size of array r
260:     ST  3,-2(0)	save size of array r
* END INIT GLOBALS AND STATICS 
261:    LDA  3,1(7)	Return address in ac 
262:    JMP  7,-56(7)	Jump to main 
263:   HALT  0,0,0	DONE! 
* END INIT 
