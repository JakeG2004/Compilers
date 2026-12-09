* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  loopnest.c-
* Date compiled:  Tue Dec  8 20:25:47 2026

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
* TOFF set begin temp space: -5
* Compound Body 
* FOR 
* TOFF set: -8
* TOFF dec: -9
* TOFF dec: -10
 40:    LDC  3,0(6)	Load integer constant 
 41:     ST  3,-5(1)	save starting value in index variable 
 42:    LDC  3,8(6)	Load integer constant 
 43:     ST  3,-6(1)	save stop value 
 44:    LDC  3,1(6)	default increment by 1 
 45:     ST  3,-7(1)	save step value 
* Test (index var, stop, step) and jump 
 46:     LD  4,-5(1)	loop index 
 47:     LD  5,-6(1)	stop value 
 48:     LD  3,-7(1)	step value 
 49:    SLT  3,4,5	for loop test: Op < 
 50:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
 52:     ST  1,-10(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -11
* TOFF dec room for return ptr: -12
* Param 1
 53:     LD  3,-5(1)	Load variable j
 54:     ST  3,-12(1)	Push parameter 
* TOFF parm dec: -13
* Param end output
 55:    LDA  1,-10(1)	Ghost frame becomes new active frame 
 56:    LDA  3,1(7)	Return address in ac 
 57:    JMP  7,-52(7)	CALL output
 58:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -10
* Bottom of loop increment and jump 
 59:     LD  3,-5(1)	Load index 
 60:     LD  5,-7(1)	Load step 
 61:    ADD  3,3,5	increment 
 62:     ST  3,-5(1)	store back to index 
 63:    JMP  7,-18(7)	Go to beginning of loop 
 51:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -9
* TOFF inc: -8
* END LOOP 
* EXPRESSION 
* CALL outnl
 64:     ST  1,-8(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param end outnl
 65:    LDA  1,-8(1)	Ghost frame becomes new active frame 
 66:    LDA  3,1(7)	Return address in ac 
 67:    JMP  7,-34(7)	CALL outnl
 68:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -8
* FOR 
* TOFF set: -8
* TOFF dec: -9
* TOFF dec: -10
 69:    LDC  3,8(6)	Load integer constant 
 70:     ST  3,-5(1)	save starting value in index variable 
 71:    LDC  3,0(6)	Load integer constant 
 72:     ST  3,-6(1)	save stop value 
 73:    LDC  3,1(6)	Load integer constant 
 74:    NEG  3,3,3	Op unary - 
 75:     ST  3,-7(1)	save step value 
* Test (index var, stop, step) and jump 
 76:     LD  4,-5(1)	loop index 
 77:     LD  5,-6(1)	stop value 
 78:     LD  3,-7(1)	step value 
 79:    SLT  3,4,5	for loop test: Op < 
 80:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
 82:     ST  1,-10(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -11
* TOFF dec room for return ptr: -12
* Param 1
 83:     LD  3,-5(1)	Load variable j
 84:     ST  3,-12(1)	Push parameter 
* TOFF parm dec: -13
* Param end output
 85:    LDA  1,-10(1)	Ghost frame becomes new active frame 
 86:    LDA  3,1(7)	Return address in ac 
 87:    JMP  7,-82(7)	CALL output
 88:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -10
* Bottom of loop increment and jump 
 89:     LD  3,-5(1)	Load index 
 90:     LD  5,-7(1)	Load step 
 91:    ADD  3,3,5	increment 
 92:     ST  3,-5(1)	store back to index 
 93:    JMP  7,-18(7)	Go to beginning of loop 
 81:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -9
* TOFF inc: -8
* END LOOP 
* EXPRESSION 
* CALL outnl
 94:     ST  1,-8(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param end outnl
 95:    LDA  1,-8(1)	Ghost frame becomes new active frame 
 96:    LDA  3,1(7)	Return address in ac 
 97:    JMP  7,-64(7)	CALL outnl
 98:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -8
* EXPRESSION 
* CALL output
 99:     ST  1,-8(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
100:    LDC  3,666(6)	Load integer constant 
101:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end output
102:    LDA  1,-8(1)	Ghost frame becomes new active frame 
103:    LDA  3,1(7)	Return address in ac 
104:    JMP  7,-99(7)	CALL output
105:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -8
* EXPRESSION 
* CALL outnl
106:     ST  1,-8(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param end outnl
107:    LDA  1,-8(1)	Ghost frame becomes new active frame 
108:    LDA  3,1(7)	Return address in ac 
109:    JMP  7,-76(7)	CALL outnl
110:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -8
* FOR 
* TOFF set: -8
* TOFF dec: -9
* TOFF dec: -10
111:    LDC  3,0(6)	Load integer constant 
112:     ST  3,-5(1)	save starting value in index variable 
113:    LDC  3,5(6)	Load integer constant 
114:     ST  3,-6(1)	save stop value 
115:    LDC  3,1(6)	default increment by 1 
116:     ST  3,-7(1)	save step value 
* Test (index var, stop, step) and jump 
117:     LD  4,-5(1)	loop index 
118:     LD  5,-6(1)	stop value 
119:     LD  3,-7(1)	step value 
120:    SLT  3,4,5	for loop test: Op < 
121:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* EXPRESSION 
* CALL output
123:     ST  1,-8(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
124:     LD  3,-5(1)	Load variable i
125:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end output
126:    LDA  1,-8(1)	Ghost frame becomes new active frame 
127:    LDA  3,1(7)	Return address in ac 
128:    JMP  7,-123(7)	CALL output
129:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -8
* FOR 
* TOFF set: -11
* TOFF dec: -12
* TOFF dec: -13
130:    LDC  3,0(6)	Load integer constant 
131:     ST  3,-8(1)	save starting value in index variable 
132:    LDC  3,4(6)	Load integer constant 
133:     ST  3,-9(1)	save stop value 
134:    LDC  3,1(6)	default increment by 1 
135:     ST  3,-10(1)	save step value 
* Test (index var, stop, step) and jump 
136:     LD  4,-8(1)	loop index 
137:     LD  5,-9(1)	stop value 
138:     LD  3,-10(1)	step value 
139:    SLT  3,4,5	for loop test: Op < 
140:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
142:     ST  1,-13(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -14
* TOFF dec room for return ptr: -15
* Param 1
143:     LD  3,-8(1)	Load variable j
144:     ST  3,-15(1)	Push parameter 
* TOFF parm dec: -16
* Param end output
145:    LDA  1,-13(1)	Ghost frame becomes new active frame 
146:    LDA  3,1(7)	Return address in ac 
147:    JMP  7,-142(7)	CALL output
148:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -13
* Bottom of loop increment and jump 
149:     LD  3,-8(1)	Load index 
150:     LD  5,-10(1)	Load step 
151:    ADD  3,3,5	increment 
152:     ST  3,-8(1)	store back to index 
153:    JMP  7,-18(7)	Go to beginning of loop 
141:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -12
* TOFF inc: -11
* END LOOP 
* EXPRESSION 
* CALL outnl
154:     ST  1,-11(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -12
* TOFF dec room for return ptr: -13
* Param end outnl
155:    LDA  1,-11(1)	Ghost frame becomes new active frame 
156:    LDA  3,1(7)	Return address in ac 
157:    JMP  7,-124(7)	CALL outnl
158:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -11
* TOFF set recover: -10
* END COMPOUND 
* Bottom of loop increment and jump 
159:     LD  3,-5(1)	Load index 
160:     LD  5,-7(1)	Load step 
161:    ADD  3,3,5	increment 
162:     ST  3,-5(1)	store back to index 
163:    JMP  7,-47(7)	Go to beginning of loop 
122:    JMP  7,41(7)	Jump past loop [backpatch] 
* TOFF inc: -9
* TOFF inc: -8
* END LOOP 
* EXPRESSION 
* CALL output
164:     ST  1,-8(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
165:    LDC  3,777(6)	Load integer constant 
166:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end output
167:    LDA  1,-8(1)	Ghost frame becomes new active frame 
168:    LDA  3,1(7)	Return address in ac 
169:    JMP  7,-164(7)	CALL output
170:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -8
* EXPRESSION 
* CALL outnl
171:     ST  1,-8(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param end outnl
172:    LDA  1,-8(1)	Ghost frame becomes new active frame 
173:    LDA  3,1(7)	Return address in ac 
174:    JMP  7,-141(7)	CALL outnl
175:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -8
* FOR 
* TOFF set: -8
* TOFF dec: -9
* TOFF dec: -10
176:    LDC  3,0(6)	Load integer constant 
177:     ST  3,-5(1)	save starting value in index variable 
178:    LDC  3,5(6)	Load integer constant 
179:     ST  3,-6(1)	save stop value 
180:    LDC  3,1(6)	default increment by 1 
181:     ST  3,-7(1)	save step value 
* Test (index var, stop, step) and jump 
182:     LD  4,-5(1)	loop index 
183:     LD  5,-6(1)	stop value 
184:     LD  3,-7(1)	step value 
185:    SLT  3,4,5	for loop test: Op < 
186:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* EXPRESSION 
* CALL output
188:     ST  1,-8(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
189:     LD  3,-5(1)	Load variable i
190:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end output
191:    LDA  1,-8(1)	Ghost frame becomes new active frame 
192:    LDA  3,1(7)	Return address in ac 
193:    JMP  7,-188(7)	CALL output
194:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -8
* FOR 
* TOFF set: -11
* TOFF dec: -12
* TOFF dec: -13
195:     LD  3,-5(1)	Load variable i
196:     ST  3,-8(1)	save starting value in index variable 
197:    LDC  3,4(6)	Load integer constant 
198:     ST  3,-9(1)	save stop value 
199:    LDC  3,1(6)	default increment by 1 
200:     ST  3,-10(1)	save step value 
* Test (index var, stop, step) and jump 
201:     LD  4,-8(1)	loop index 
202:     LD  5,-9(1)	stop value 
203:     LD  3,-10(1)	step value 
204:    SLT  3,4,5	for loop test: Op < 
205:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
207:     ST  1,-13(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -14
* TOFF dec room for return ptr: -15
* Param 1
208:     LD  3,-8(1)	Load variable j
209:     ST  3,-15(1)	Push parameter 
* TOFF parm dec: -16
* Param end output
210:    LDA  1,-13(1)	Ghost frame becomes new active frame 
211:    LDA  3,1(7)	Return address in ac 
212:    JMP  7,-207(7)	CALL output
213:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -13
* Bottom of loop increment and jump 
214:     LD  3,-8(1)	Load index 
215:     LD  5,-10(1)	Load step 
216:    ADD  3,3,5	increment 
217:     ST  3,-8(1)	store back to index 
218:    JMP  7,-18(7)	Go to beginning of loop 
206:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -12
* TOFF inc: -11
* END LOOP 
* EXPRESSION 
* CALL outnl
219:     ST  1,-11(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -12
* TOFF dec room for return ptr: -13
* Param end outnl
220:    LDA  1,-11(1)	Ghost frame becomes new active frame 
221:    LDA  3,1(7)	Return address in ac 
222:    JMP  7,-189(7)	CALL outnl
223:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -11
* TOFF set recover: -10
* END COMPOUND 
* Bottom of loop increment and jump 
224:     LD  3,-5(1)	Load index 
225:     LD  5,-7(1)	Load step 
226:    ADD  3,3,5	increment 
227:     ST  3,-5(1)	store back to index 
228:    JMP  7,-47(7)	Go to beginning of loop 
187:    JMP  7,41(7)	Jump past loop [backpatch] 
* TOFF inc: -9
* TOFF inc: -8
* END LOOP 
* EXPRESSION 
* CALL output
229:     ST  1,-8(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
230:    LDC  3,888(6)	Load integer constant 
231:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end output
232:    LDA  1,-8(1)	Ghost frame becomes new active frame 
233:    LDA  3,1(7)	Return address in ac 
234:    JMP  7,-229(7)	CALL output
235:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -8
* EXPRESSION 
* CALL outnl
236:     ST  1,-8(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param end outnl
237:    LDA  1,-8(1)	Ghost frame becomes new active frame 
238:    LDA  3,1(7)	Return address in ac 
239:    JMP  7,-206(7)	CALL outnl
240:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -8
* FOR 
* TOFF set: -8
* TOFF dec: -9
* TOFF dec: -10
241:    LDC  3,0(6)	Load integer constant 
242:     ST  3,-5(1)	save starting value in index variable 
243:    LDC  3,5(6)	Load integer constant 
244:     ST  3,-6(1)	save stop value 
245:    LDC  3,1(6)	default increment by 1 
246:     ST  3,-7(1)	save step value 
* Test (index var, stop, step) and jump 
247:     LD  4,-5(1)	loop index 
248:     LD  5,-6(1)	stop value 
249:     LD  3,-7(1)	step value 
250:    SLT  3,4,5	for loop test: Op < 
251:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* EXPRESSION 
* CALL output
253:     ST  1,-8(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
254:     LD  3,-5(1)	Load variable i
255:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end output
256:    LDA  1,-8(1)	Ghost frame becomes new active frame 
257:    LDA  3,1(7)	Return address in ac 
258:    JMP  7,-253(7)	CALL output
259:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -8
* FOR 
* TOFF set: -11
* TOFF dec: -12
* TOFF dec: -13
260:    LDC  3,4(6)	Load integer constant 
261:     ST  3,-8(1)	save starting value in index variable 
262:     LD  3,-5(1)	Load variable i
263:     ST  3,-9(1)	save stop value 
264:    LDC  3,1(6)	Load integer constant 
265:    NEG  3,3,3	Op unary - 
266:     ST  3,-10(1)	save step value 
* Test (index var, stop, step) and jump 
267:     LD  4,-8(1)	loop index 
268:     LD  5,-9(1)	stop value 
269:     LD  3,-10(1)	step value 
270:    SLT  3,4,5	for loop test: Op < 
271:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
273:     ST  1,-13(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -14
* TOFF dec room for return ptr: -15
* Param 1
274:     LD  3,-8(1)	Load variable j
275:     ST  3,-15(1)	Push parameter 
* TOFF parm dec: -16
* Param end output
276:    LDA  1,-13(1)	Ghost frame becomes new active frame 
277:    LDA  3,1(7)	Return address in ac 
278:    JMP  7,-273(7)	CALL output
279:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -13
* Bottom of loop increment and jump 
280:     LD  3,-8(1)	Load index 
281:     LD  5,-10(1)	Load step 
282:    ADD  3,3,5	increment 
283:     ST  3,-8(1)	store back to index 
284:    JMP  7,-18(7)	Go to beginning of loop 
272:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -12
* TOFF inc: -11
* END LOOP 
* EXPRESSION 
* CALL outnl
285:     ST  1,-11(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -12
* TOFF dec room for return ptr: -13
* Param end outnl
286:    LDA  1,-11(1)	Ghost frame becomes new active frame 
287:    LDA  3,1(7)	Return address in ac 
288:    JMP  7,-255(7)	CALL outnl
289:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -11
* TOFF set recover: -10
* END COMPOUND 
* Bottom of loop increment and jump 
290:     LD  3,-5(1)	Load index 
291:     LD  5,-7(1)	Load step 
292:    ADD  3,3,5	increment 
293:     ST  3,-5(1)	store back to index 
294:    JMP  7,-48(7)	Go to beginning of loop 
252:    JMP  7,42(7)	Jump past loop [backpatch] 
* TOFF inc: -9
* TOFF inc: -8
* END LOOP 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
295:    LDC  2,0(6)	Set return value to 0 
296:     LD  3,-1(1)	Load return address 
297:     LD  1,0(1)	Adjust fp 
298:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,298(7)	Jump to init [backpatch] 
* INIT 
299:    LDA  1,0(0)	set first frame at end of globals 
300:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
301:    LDA  3,1(7)	Return address in ac 
302:    JMP  7,-264(7)	Jump to main 
303:   HALT  0,0,0	DONE! 
* END INIT 
