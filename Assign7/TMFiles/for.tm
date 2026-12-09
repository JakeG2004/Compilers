* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  for.c-
* Date compiled:  Tue Dec  8 20:25:45 2026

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
* FOR 
* TOFF set: -5
* TOFF dec: -6
* TOFF dec: -7
 40:    LDC  3,1(6)	Load integer constant 
 41:     ST  3,-2(1)	save starting value in index variable 
 42:    LDC  3,5(6)	Load integer constant 
 43:     ST  3,-3(1)	save stop value 
 44:    LDC  3,1(6)	default increment by 1 
 45:     ST  3,-4(1)	save step value 
* Test (index var, stop, step) and jump 
 46:     LD  4,-2(1)	loop index 
 47:     LD  5,-3(1)	stop value 
 48:     LD  3,-4(1)	step value 
 49:    SLT  3,4,5	for loop test: Op < 
 50:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
 52:     ST  1,-7(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -8
* TOFF dec room for return ptr: -9
* Param 1
 53:     LD  3,-2(1)	Load variable i
 54:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end output
 55:    LDA  1,-7(1)	Ghost frame becomes new active frame 
 56:    LDA  3,1(7)	Return address in ac 
 57:    JMP  7,-52(7)	CALL output
 58:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -7
* Bottom of loop increment and jump 
 59:     LD  3,-2(1)	Load index 
 60:     LD  5,-4(1)	Load step 
 61:    ADD  3,3,5	increment 
 62:     ST  3,-2(1)	store back to index 
 63:    JMP  7,-18(7)	Go to beginning of loop 
 51:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -6
* TOFF inc: -5
* END LOOP 
* EXPRESSION 
* CALL outnl
 64:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
 65:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 66:    LDA  3,1(7)	Return address in ac 
 67:    JMP  7,-34(7)	CALL outnl
 68:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* FOR 
* TOFF set: -5
* TOFF dec: -6
* TOFF dec: -7
 69:    LDC  3,1(6)	Load integer constant 
 70:     ST  3,-2(1)	save starting value in index variable 
 71:    LDC  3,5(6)	Load integer constant 
 72:     ST  3,-3(1)	save stop value 
 73:    LDC  3,2(6)	Load integer constant 
 74:     ST  3,-4(1)	save step value 
* Test (index var, stop, step) and jump 
 75:     LD  4,-2(1)	loop index 
 76:     LD  5,-3(1)	stop value 
 77:     LD  3,-4(1)	step value 
 78:    SLT  3,4,5	for loop test: Op < 
 79:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
 81:     ST  1,-7(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -8
* TOFF dec room for return ptr: -9
* Param 1
 82:     LD  3,-2(1)	Load variable i
 83:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end output
 84:    LDA  1,-7(1)	Ghost frame becomes new active frame 
 85:    LDA  3,1(7)	Return address in ac 
 86:    JMP  7,-81(7)	CALL output
 87:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -7
* Bottom of loop increment and jump 
 88:     LD  3,-2(1)	Load index 
 89:     LD  5,-4(1)	Load step 
 90:    ADD  3,3,5	increment 
 91:     ST  3,-2(1)	store back to index 
 92:    JMP  7,-18(7)	Go to beginning of loop 
 80:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -6
* TOFF inc: -5
* END LOOP 
* EXPRESSION 
* CALL outnl
 93:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
 94:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 95:    LDA  3,1(7)	Return address in ac 
 96:    JMP  7,-63(7)	CALL outnl
 97:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* FOR 
* TOFF set: -5
* TOFF dec: -6
* TOFF dec: -7
 98:    LDC  3,1(6)	Load integer constant 
 99:     ST  3,-2(1)	save starting value in index variable 
100:    LDC  3,6(6)	Load integer constant 
101:     ST  3,-3(1)	save stop value 
102:    LDC  3,2(6)	Load integer constant 
103:     ST  3,-4(1)	save step value 
* Test (index var, stop, step) and jump 
104:     LD  4,-2(1)	loop index 
105:     LD  5,-3(1)	stop value 
106:     LD  3,-4(1)	step value 
107:    SLT  3,4,5	for loop test: Op < 
108:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
110:     ST  1,-7(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -8
* TOFF dec room for return ptr: -9
* Param 1
111:     LD  3,-2(1)	Load variable i
112:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end output
113:    LDA  1,-7(1)	Ghost frame becomes new active frame 
114:    LDA  3,1(7)	Return address in ac 
115:    JMP  7,-110(7)	CALL output
116:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -7
* Bottom of loop increment and jump 
117:     LD  3,-2(1)	Load index 
118:     LD  5,-4(1)	Load step 
119:    ADD  3,3,5	increment 
120:     ST  3,-2(1)	store back to index 
121:    JMP  7,-18(7)	Go to beginning of loop 
109:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -6
* TOFF inc: -5
* END LOOP 
* EXPRESSION 
* CALL outnl
122:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
123:    LDA  1,-5(1)	Ghost frame becomes new active frame 
124:    LDA  3,1(7)	Return address in ac 
125:    JMP  7,-92(7)	CALL outnl
126:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* FOR 
* TOFF set: -5
* TOFF dec: -6
* TOFF dec: -7
127:    LDC  3,1(6)	Load integer constant 
128:     ST  3,-2(1)	save starting value in index variable 
129:    LDC  3,5(6)	Load integer constant 
130:     ST  3,-3(1)	save stop value 
131:    LDC  3,2(6)	Load integer constant 
132:    NEG  3,3,3	Op unary - 
133:     ST  3,-4(1)	save step value 
* Test (index var, stop, step) and jump 
134:     LD  4,-2(1)	loop index 
135:     LD  5,-3(1)	stop value 
136:     LD  3,-4(1)	step value 
137:    SLT  3,4,5	for loop test: Op < 
138:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
140:     ST  1,-7(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -8
* TOFF dec room for return ptr: -9
* Param 1
141:     LD  3,-2(1)	Load variable i
142:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end output
143:    LDA  1,-7(1)	Ghost frame becomes new active frame 
144:    LDA  3,1(7)	Return address in ac 
145:    JMP  7,-140(7)	CALL output
146:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -7
* Bottom of loop increment and jump 
147:     LD  3,-2(1)	Load index 
148:     LD  5,-4(1)	Load step 
149:    ADD  3,3,5	increment 
150:     ST  3,-2(1)	store back to index 
151:    JMP  7,-18(7)	Go to beginning of loop 
139:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -6
* TOFF inc: -5
* END LOOP 
* EXPRESSION 
* CALL outnl
152:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
153:    LDA  1,-5(1)	Ghost frame becomes new active frame 
154:    LDA  3,1(7)	Return address in ac 
155:    JMP  7,-122(7)	CALL outnl
156:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* FOR 
* TOFF set: -5
* TOFF dec: -6
* TOFF dec: -7
157:    LDC  3,5(6)	Load integer constant 
158:     ST  3,-2(1)	save starting value in index variable 
159:    LDC  3,0(6)	Load integer constant 
160:     ST  3,-3(1)	save stop value 
161:    LDC  3,2(6)	Load integer constant 
162:    NEG  3,3,3	Op unary - 
163:     ST  3,-4(1)	save step value 
* Test (index var, stop, step) and jump 
164:     LD  4,-2(1)	loop index 
165:     LD  5,-3(1)	stop value 
166:     LD  3,-4(1)	step value 
167:    SLT  3,4,5	for loop test: Op < 
168:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
170:     ST  1,-7(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -8
* TOFF dec room for return ptr: -9
* Param 1
171:     LD  3,-2(1)	Load variable i
172:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end output
173:    LDA  1,-7(1)	Ghost frame becomes new active frame 
174:    LDA  3,1(7)	Return address in ac 
175:    JMP  7,-170(7)	CALL output
176:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -7
* Bottom of loop increment and jump 
177:     LD  3,-2(1)	Load index 
178:     LD  5,-4(1)	Load step 
179:    ADD  3,3,5	increment 
180:     ST  3,-2(1)	store back to index 
181:    JMP  7,-18(7)	Go to beginning of loop 
169:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -6
* TOFF inc: -5
* END LOOP 
* EXPRESSION 
* CALL outnl
182:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
183:    LDA  1,-5(1)	Ghost frame becomes new active frame 
184:    LDA  3,1(7)	Return address in ac 
185:    JMP  7,-152(7)	CALL outnl
186:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* FOR 
* TOFF set: -5
* TOFF dec: -6
* TOFF dec: -7
187:    LDC  3,5(6)	Load integer constant 
188:     ST  3,-2(1)	save starting value in index variable 
189:    LDC  3,0(6)	Load integer constant 
190:     ST  3,-3(1)	save stop value 
191:    LDC  3,1(6)	default increment by 1 
192:     ST  3,-4(1)	save step value 
* Test (index var, stop, step) and jump 
193:     LD  4,-2(1)	loop index 
194:     LD  5,-3(1)	stop value 
195:     LD  3,-4(1)	step value 
196:    SLT  3,4,5	for loop test: Op < 
197:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
199:     ST  1,-7(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -8
* TOFF dec room for return ptr: -9
* Param 1
200:     LD  3,-2(1)	Load variable i
201:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end output
202:    LDA  1,-7(1)	Ghost frame becomes new active frame 
203:    LDA  3,1(7)	Return address in ac 
204:    JMP  7,-199(7)	CALL output
205:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -7
* Bottom of loop increment and jump 
206:     LD  3,-2(1)	Load index 
207:     LD  5,-4(1)	Load step 
208:    ADD  3,3,5	increment 
209:     ST  3,-2(1)	store back to index 
210:    JMP  7,-18(7)	Go to beginning of loop 
198:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -6
* TOFF inc: -5
* END LOOP 
* EXPRESSION 
* CALL outnl
211:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
212:    LDA  1,-5(1)	Ghost frame becomes new active frame 
213:    LDA  3,1(7)	Return address in ac 
214:    JMP  7,-181(7)	CALL outnl
215:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* FOR 
* TOFF set: -5
* TOFF dec: -6
* TOFF dec: -7
216:    LDC  3,5(6)	Load integer constant 
217:     ST  3,-2(1)	save starting value in index variable 
218:    LDC  3,0(6)	Load integer constant 
219:     ST  3,-3(1)	save stop value 
220:    LDC  3,1(6)	Load integer constant 
221:    NEG  3,3,3	Op unary - 
222:     ST  3,-4(1)	save step value 
* Test (index var, stop, step) and jump 
223:     LD  4,-2(1)	loop index 
224:     LD  5,-3(1)	stop value 
225:     LD  3,-4(1)	step value 
226:    SLT  3,4,5	for loop test: Op < 
227:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
229:     ST  1,-7(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -8
* TOFF dec room for return ptr: -9
* Param 1
230:     LD  3,-2(1)	Load variable i
231:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end output
232:    LDA  1,-7(1)	Ghost frame becomes new active frame 
233:    LDA  3,1(7)	Return address in ac 
234:    JMP  7,-229(7)	CALL output
235:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -7
* Bottom of loop increment and jump 
236:     LD  3,-2(1)	Load index 
237:     LD  5,-4(1)	Load step 
238:    ADD  3,3,5	increment 
239:     ST  3,-2(1)	store back to index 
240:    JMP  7,-18(7)	Go to beginning of loop 
228:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -6
* TOFF inc: -5
* END LOOP 
* EXPRESSION 
* CALL outnl
241:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
242:    LDA  1,-5(1)	Ghost frame becomes new active frame 
243:    LDA  3,1(7)	Return address in ac 
244:    JMP  7,-211(7)	CALL outnl
245:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* FOR 
* TOFF set: -5
* TOFF dec: -6
* TOFF dec: -7
246:    LDC  3,1(6)	Load integer constant 
247:     ST  3,-2(1)	save starting value in index variable 
248:    LDC  3,3(6)	Load integer constant 
249:     ST  3,-3(1)	save stop value 
250:    LDC  3,1(6)	default increment by 1 
251:     ST  3,-4(1)	save step value 
* Test (index var, stop, step) and jump 
252:     LD  4,-2(1)	loop index 
253:     LD  5,-3(1)	stop value 
254:     LD  3,-4(1)	step value 
255:    SLT  3,4,5	for loop test: Op < 
256:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* FOR 
* TOFF set: -8
* TOFF dec: -9
* TOFF dec: -10
258:    LDC  3,1(6)	Load integer constant 
259:     ST  3,-5(1)	save starting value in index variable 
260:    LDC  3,6(6)	Load integer constant 
261:     ST  3,-6(1)	save stop value 
262:    LDC  3,2(6)	Load integer constant 
263:     ST  3,-7(1)	save step value 
* Test (index var, stop, step) and jump 
264:     LD  4,-5(1)	loop index 
265:     LD  5,-6(1)	stop value 
266:     LD  3,-7(1)	step value 
267:    SLT  3,4,5	for loop test: Op < 
268:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
270:     ST  1,-10(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -11
* TOFF dec room for return ptr: -12
* Param 1
271:     LD  3,-2(1)	Load variable i
272:     ST  3,-12(1)	Push left side 
* TOFF dec: -13
273:     LD  3,-5(1)	Load variable j
* TOFF inc: -12
274:     LD  4,-12(1)	Pop left into ac1 
275:    MUL  3,4,3	Op * 
276:     ST  3,-12(1)	Push parameter 
* TOFF parm dec: -13
* Param end output
277:    LDA  1,-10(1)	Ghost frame becomes new active frame 
278:    LDA  3,1(7)	Return address in ac 
279:    JMP  7,-274(7)	CALL output
280:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -10
* Bottom of loop increment and jump 
281:     LD  3,-5(1)	Load index 
282:     LD  5,-7(1)	Load step 
283:    ADD  3,3,5	increment 
284:     ST  3,-5(1)	store back to index 
285:    JMP  7,-22(7)	Go to beginning of loop 
269:    JMP  7,16(7)	Jump past loop [backpatch] 
* TOFF inc: -9
* TOFF inc: -8
* END LOOP 
* Bottom of loop increment and jump 
286:     LD  3,-2(1)	Load index 
287:     LD  5,-4(1)	Load step 
288:    ADD  3,3,5	increment 
289:     ST  3,-2(1)	store back to index 
290:    JMP  7,-39(7)	Go to beginning of loop 
257:    JMP  7,33(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
291:    LDC  2,0(6)	Set return value to 0 
292:     LD  3,-1(1)	Load return address 
293:     LD  1,0(1)	Adjust fp 
294:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,294(7)	Jump to init [backpatch] 
* INIT 
295:    LDA  1,0(0)	set first frame at end of globals 
296:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
297:    LDA  3,1(7)	Return address in ac 
298:    JMP  7,-260(7)	Jump to main 
299:   HALT  0,0,0	DONE! 
* END INIT 
