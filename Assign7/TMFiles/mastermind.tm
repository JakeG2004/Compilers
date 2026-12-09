* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  mastermind.c-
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
* FUNCTION rand
* TOFF set beginning of frame: -2
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* IF 
 40:     LD  3,-1(0)	Load variable n
 41:     ST  3,-2(1)	Push left side 
* TOFF dec: -3
 42:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -2
 43:     LD  4,-2(1)	Pop left into ac1 
 44:    TLT  3,4,3	Op < 
* THEN 
* EXPRESSION 
 46:     LD  3,-1(0)	Load variable n
 47:    NEG  3,3,3	Op unary - 
 48:     ST  3,-1(0)	Store variable n
 45:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
 49:     LD  3,-1(0)	Load variable n
 50:     ST  3,-2(1)	Push left side 
* TOFF dec: -3
 51:    LDC  3,128(6)	Load integer constant 
* TOFF inc: -2
 52:     LD  4,-2(1)	Pop left into ac1 
 53:    TGT  3,4,3	Op > 
* THEN 
* EXPRESSION 
 55:     LD  3,-1(0)	Load variable n
 56:     ST  3,-2(1)	Push left side 
* TOFF dec: -3
 57:    LDC  3,128(6)	Load integer constant 
* TOFF inc: -2
 58:     LD  4,-2(1)	Pop left into ac1 
 59:    MOD  3,4,3	Op % 
 60:     ST  3,-1(0)	Store variable n
 54:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
 61:     LD  3,-1(0)	load lhs variable n
 62:    LDA  3,1(3)	increment value of n
 63:     ST  3,-1(0)	Store variable n
* EXPRESSION 
 64:     LD  3,-1(0)	Load variable n
 65:     ST  3,-2(1)	Push index 
* TOFF dec: -3
 66:    LDC  3,1366(6)	Load integer constant 
 67:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 68:    LDA  3,-3(0)	Load address of base of array r
 69:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 70:     LD  3,-1(0)	Load variable n
 71:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 72:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -5
 73:     LD  4,-5(1)	Pop left into ac1 
 74:    SUB  3,4,3	Op - 
* TOFF inc: -4
 75:     LD  4,-4(1)	Pop left into ac1 
 76:    SUB  3,4,3	compute location from index 
 77:     LD  3,0(3)	Load array element 
* TOFF inc: -3
 78:     LD  4,-3(1)	Pop left into ac1 
 79:    MUL  3,4,3	Op * 
 80:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 81:    LDC  3,150889(6)	Load integer constant 
* TOFF inc: -3
 82:     LD  4,-3(1)	Pop left into ac1 
 83:    ADD  3,4,3	Op + 
 84:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 85:    LDC  3,714025(6)	Load integer constant 
* TOFF inc: -3
 86:     LD  4,-3(1)	Pop left into ac1 
 87:    MOD  3,4,3	Op % 
* TOFF inc: -2
 88:     LD  4,-2(1)	Pop index 
 89:    LDA  5,-3(0)	Load address of base of array r
 90:    SUB  5,5,4	Compute offset of value 
 91:     ST  3,0(5)	Store variable r
* RETURN 
 92:    LDA  3,-3(0)	Load address of base of array r
 93:     ST  3,-2(1)	Push left side 
* TOFF dec: -3
 94:     LD  3,-1(0)	Load variable n
* TOFF inc: -2
 95:     LD  4,-2(1)	Pop left into ac1 
 96:    SUB  3,4,3	compute location from index 
 97:     LD  3,0(3)	Load array element 
 98:    LDA  2,0(3)	Copy result to return register 
 99:     LD  3,-1(1)	Load return address 
100:     LD  1,0(1)	Adjust fp 
101:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
102:    LDC  2,0(6)	Set return value to 0 
103:     LD  3,-1(1)	Load return address 
104:     LD  1,0(1)	Adjust fp 
105:    JMP  7,0(3)	Return 
* END FUNCTION rand
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION search
* TOFF set beginning of frame: -4
106:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
107:    LDC  3,0(6)	Load integer constant 
108:     ST  3,-4(1)	Store variable i
* WHILE 
109:     LD  3,-4(1)	Load variable i
110:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
111:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -5
112:     LD  4,-5(1)	Pop left into ac1 
113:    TLT  3,4,3	Op < 
114:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* IF 
116:     LD  3,-2(1)	Load address of base of array a
117:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
118:     LD  3,-4(1)	Load variable i
* TOFF inc: -5
119:     LD  4,-5(1)	Pop left into ac1 
120:    SUB  3,4,3	compute location from index 
121:     LD  3,0(3)	Load array element 
122:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
123:     LD  3,-3(1)	Load variable k
* TOFF inc: -5
124:     LD  4,-5(1)	Pop left into ac1 
125:    TEQ  3,4,3	Op == 
* THEN 
* RETURN 
127:    LDC  3,1(6)	Load Boolean constant 
128:    LDA  2,0(3)	Copy result to return register 
129:     LD  3,-1(1)	Load return address 
130:     LD  1,0(1)	Adjust fp 
131:    JMP  7,0(3)	Return 
126:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
132:     LD  3,-4(1)	load lhs variable i
133:    LDA  3,1(3)	increment value of i
134:     ST  3,-4(1)	Store variable i
* TOFF set recover: -5
* END COMPOUND 
135:    JMP  7,-27(7)	go to beginning of loop 
115:    JMP  7,20(7)	Jump past loop [backpatch] 
* END WHILE 
* RETURN 
136:    LDC  3,0(6)	Load Boolean constant 
137:    LDA  2,0(3)	Copy result to return register 
138:     LD  3,-1(1)	Load return address 
139:     LD  1,0(1)	Adjust fp 
140:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
141:    LDC  2,0(6)	Set return value to 0 
142:     LD  3,-1(1)	Load return address 
143:     LD  1,0(1)	Adjust fp 
144:    JMP  7,0(3)	Return 
* END FUNCTION search
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION check
* TOFF set beginning of frame: -2
145:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
146:    LDC  3,0(6)	Load integer constant 
147:     ST  3,-4(1)	Store variable c2
148:     ST  3,-3(1)	Store variable c1
149:     ST  3,-2(1)	Store variable i
* WHILE 
150:     LD  3,-2(1)	Load variable i
151:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
152:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -5
153:     LD  4,-5(1)	Pop left into ac1 
154:    TLT  3,4,3	Op < 
155:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* IF 
157:    LDA  3,-132(0)	Load address of base of array known
158:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
159:     LD  3,-2(1)	Load variable i
* TOFF inc: -5
160:     LD  4,-5(1)	Pop left into ac1 
161:    SUB  3,4,3	compute location from index 
162:     LD  3,0(3)	Load array element 
163:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
164:    LDA  3,-137(0)	Load address of base of array guess
165:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
166:     LD  3,-2(1)	Load variable i
* TOFF inc: -6
167:     LD  4,-6(1)	Pop left into ac1 
168:    SUB  3,4,3	compute location from index 
169:     LD  3,0(3)	Load array element 
* TOFF inc: -5
170:     LD  4,-5(1)	Pop left into ac1 
171:    TEQ  3,4,3	Op == 
* THEN 
* EXPRESSION 
173:     LD  3,-4(1)	load lhs variable c2
174:    LDA  3,1(3)	increment value of c2
175:     ST  3,-4(1)	Store variable c2
172:    JZR  3,4(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* IF 
* CALL search
177:     ST  1,-5(1)	Store fp in ghost frame for search
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
178:    LDA  3,-132(0)	Load address of base of array known
179:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param 2
180:    LDA  3,-137(0)	Load address of base of array guess
181:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
182:     LD  3,-2(1)	Load variable i
* TOFF inc: -8
183:     LD  4,-8(1)	Pop left into ac1 
184:    SUB  3,4,3	compute location from index 
185:     LD  3,0(3)	Load array element 
186:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end search
187:    LDA  1,-5(1)	Ghost frame becomes new active frame 
188:    LDA  3,1(7)	Return address in ac 
189:    JMP  7,-84(7)	CALL search
190:    LDA  3,0(2)	Save the result in ac 
* Call end search
* TOFF set before ghost frame: -5
* THEN 
* EXPRESSION 
192:     LD  3,-3(1)	load lhs variable c1
193:    LDA  3,1(3)	increment value of c1
194:     ST  3,-3(1)	Store variable c1
191:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* END IF 
176:    JMP  7,18(7)	Jump around the ELSE [backpatch] 
* END IF 
* EXPRESSION 
195:     LD  3,-2(1)	load lhs variable i
196:    LDA  3,1(3)	increment value of i
197:     ST  3,-2(1)	Store variable i
* TOFF set recover: -5
* END COMPOUND 
198:    JMP  7,-49(7)	go to beginning of loop 
156:    JMP  7,42(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL output
199:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
200:     LD  3,-3(1)	Load variable c1
201:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
202:    LDA  1,-5(1)	Ghost frame becomes new active frame 
203:    LDA  3,1(7)	Return address in ac 
204:    JMP  7,-199(7)	CALL output
205:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL output
206:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
207:     LD  3,-4(1)	Load variable c2
208:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
209:    LDA  1,-5(1)	Ghost frame becomes new active frame 
210:    LDA  3,1(7)	Return address in ac 
211:    JMP  7,-206(7)	CALL output
212:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
213:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
214:    LDA  1,-5(1)	Ghost frame becomes new active frame 
215:    LDA  3,1(7)	Return address in ac 
216:    JMP  7,-183(7)	CALL outnl
217:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* RETURN 
218:     LD  3,-4(1)	Load variable c2
219:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
220:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -5
221:     LD  4,-5(1)	Pop left into ac1 
222:    TEQ  3,4,3	Op == 
223:    LDA  2,0(3)	Copy result to return register 
224:     LD  3,-1(1)	Load return address 
225:     LD  1,0(1)	Adjust fp 
226:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
227:    LDC  2,0(6)	Set return value to 0 
228:     LD  3,-1(1)	Load return address 
229:     LD  1,0(1)	Adjust fp 
230:    JMP  7,0(3)	Return 
* END FUNCTION check
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION outputs
* TOFF set beginning of frame: -3
231:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
232:    LDC  3,0(6)	Load integer constant 
233:     ST  3,-3(1)	save starting value in index variable 
234:     LD  3,-2(1)	Load address of base of array c
235:     LD  3,1(3)	Load array size 
236:     ST  3,-4(1)	save stop value 
237:    LDC  3,1(6)	default increment by 1 
238:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
239:     LD  4,-3(1)	loop index 
240:     LD  5,-4(1)	stop value 
241:     LD  3,-5(1)	step value 
242:    SLT  3,4,5	for loop test: Op < 
243:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL outputc
245:     ST  1,-8(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
246:     LD  3,-2(1)	Load address of base of array c
247:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
248:     LD  3,-3(1)	Load variable i
* TOFF inc: -10
249:     LD  4,-10(1)	Pop left into ac1 
250:    SUB  3,4,3	compute location from index 
251:     LD  3,0(3)	Load array element 
252:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end outputc
253:    LDA  1,-8(1)	Ghost frame becomes new active frame 
254:    LDA  3,1(7)	Return address in ac 
255:    JMP  7,-228(7)	CALL outputc
256:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -8
* Bottom of loop increment and jump 
257:     LD  3,-3(1)	Load index 
258:     LD  5,-5(1)	Load step 
259:    ADD  3,3,5	increment 
260:     ST  3,-3(1)	store back to index 
261:    JMP  7,-23(7)	Go to beginning of loop 
244:    JMP  7,17(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
262:    LDC  2,0(6)	Set return value to 0 
263:     LD  3,-1(1)	Load return address 
264:     LD  1,0(1)	Adjust fp 
265:    JMP  7,0(3)	Return 
* END FUNCTION outputs
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION turn
* TOFF set beginning of frame: -2
266:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
267:     LD  3,0(0)	load lhs variable turns
268:    LDA  3,1(3)	increment value of turns
269:     ST  3,0(0)	Store variable turns
* EXPRESSION 
* CALL outputs
270:     ST  1,-3(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
142:    LIT  "Turn number:"
271:    LDA  3,-142(0)	Load address of char array 
272:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputs
273:    LDA  1,-3(1)	Ghost frame becomes new active frame 
274:    LDA  3,1(7)	Return address in ac 
275:    JMP  7,-45(7)	CALL outputs
276:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL output
277:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
278:     LD  3,0(0)	Load variable turns
279:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
280:    LDA  1,-3(1)	Ghost frame becomes new active frame 
281:    LDA  3,1(7)	Return address in ac 
282:    JMP  7,-277(7)	CALL output
283:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
284:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
285:    LDA  1,-3(1)	Ghost frame becomes new active frame 
286:    LDA  3,1(7)	Return address in ac 
287:    JMP  7,-254(7)	CALL outnl
288:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* IF 
289:     LD  3,0(0)	Load variable turns
290:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
291:    LDC  3,20(6)	Load integer constant 
* TOFF inc: -3
292:     LD  4,-3(1)	Pop left into ac1 
293:    TLE  3,4,3	Op <= 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
295:    LDC  3,0(6)	Load integer constant 
296:     ST  3,-2(1)	Store variable i
* WHILE 
297:     LD  3,-2(1)	Load variable i
298:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
299:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -3
300:     LD  4,-3(1)	Pop left into ac1 
301:    TLT  3,4,3	Op < 
302:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
304:     LD  3,-2(1)	Load variable i
305:     ST  3,-3(1)	Push index 
* TOFF dec: -4
* CALL input
306:     ST  1,-4(1)	Store fp in ghost frame for input
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end input
307:    LDA  1,-4(1)	Ghost frame becomes new active frame 
308:    LDA  3,1(7)	Return address in ac 
309:    JMP  7,-309(7)	CALL input
310:    LDA  3,0(2)	Save the result in ac 
* Call end input
* TOFF set before ghost frame: -4
* TOFF inc: -3
311:     LD  4,-3(1)	Pop index 
312:    LDA  5,-137(0)	Load address of base of array guess
313:    SUB  5,5,4	Compute offset of value 
314:     ST  3,0(5)	Store variable guess
* IF 
315:    LDA  3,-137(0)	Load address of base of array guess
316:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
317:     LD  3,-2(1)	Load variable i
* TOFF inc: -3
318:     LD  4,-3(1)	Pop left into ac1 
319:    SUB  3,4,3	compute location from index 
320:     LD  3,0(3)	Load array element 
321:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
322:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -3
323:     LD  4,-3(1)	Pop left into ac1 
324:    TLT  3,4,3	Op < 
* THEN 
* RETURN 
326:    LDC  3,0(6)	Load Boolean constant 
327:    LDA  2,0(3)	Copy result to return register 
328:     LD  3,-1(1)	Load return address 
329:     LD  1,0(1)	Adjust fp 
330:    JMP  7,0(3)	Return 
325:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
331:    LDA  3,-137(0)	Load address of base of array guess
332:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
333:     LD  3,-2(1)	Load variable i
* TOFF inc: -3
334:     LD  4,-3(1)	Pop left into ac1 
335:    SUB  3,4,3	compute location from index 
336:     LD  3,0(3)	Load array element 
337:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
338:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -3
339:     LD  4,-3(1)	Pop left into ac1 
340:    TGT  3,4,3	Op > 
* THEN 
* EXPRESSION 
342:     LD  3,-2(1)	Load variable i
343:     ST  3,-3(1)	Push index 
* TOFF dec: -4
344:    LDA  3,-137(0)	Load address of base of array guess
345:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
346:     LD  3,-2(1)	Load variable i
* TOFF inc: -4
347:     LD  4,-4(1)	Pop left into ac1 
348:    SUB  3,4,3	compute location from index 
349:     LD  3,0(3)	Load array element 
350:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
351:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -4
352:     LD  4,-4(1)	Pop left into ac1 
353:    MOD  3,4,3	Op % 
* TOFF inc: -3
354:     LD  4,-3(1)	Pop index 
355:    LDA  5,-137(0)	Load address of base of array guess
356:    SUB  5,5,4	Compute offset of value 
357:     ST  3,0(5)	Store variable guess
341:    JZR  3,16(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
358:     LD  3,-2(1)	load lhs variable i
359:    LDA  3,1(3)	increment value of i
360:     ST  3,-2(1)	Store variable i
* TOFF set recover: -3
* END COMPOUND 
361:    JMP  7,-65(7)	go to beginning of loop 
303:    JMP  7,58(7)	Jump past loop [backpatch] 
* END WHILE 
* IF 
* CALL check
362:     ST  1,-3(1)	Store fp in ghost frame for check
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end check
363:    LDA  1,-3(1)	Ghost frame becomes new active frame 
364:    LDA  3,1(7)	Return address in ac 
365:    JMP  7,-221(7)	CALL check
366:    LDA  3,0(2)	Save the result in ac 
* Call end check
* TOFF set before ghost frame: -3
* THEN 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
368:    LDC  3,0(6)	Load integer constant 
369:     ST  3,-2(1)	Store variable i
* WHILE 
370:     LD  3,-2(1)	Load variable i
371:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
372:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -3
373:     LD  4,-3(1)	Pop left into ac1 
374:    TLT  3,4,3	Op < 
375:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL outputb
377:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
378:    LDC  3,1(6)	Load Boolean constant 
379:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
380:    LDA  1,-3(1)	Ghost frame becomes new active frame 
381:    LDA  3,1(7)	Return address in ac 
382:    JMP  7,-366(7)	CALL outputb
383:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
384:     LD  3,-2(1)	load lhs variable i
385:    LDA  3,1(3)	increment value of i
386:     ST  3,-2(1)	Store variable i
* TOFF set recover: -3
* END COMPOUND 
387:    JMP  7,-18(7)	go to beginning of loop 
376:    JMP  7,11(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL outnl
388:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
389:    LDA  1,-3(1)	Ghost frame becomes new active frame 
390:    LDA  3,1(7)	Return address in ac 
391:    JMP  7,-358(7)	CALL outnl
392:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* RETURN 
393:    LDC  3,0(6)	Load Boolean constant 
394:    LDA  2,0(3)	Copy result to return register 
395:     LD  3,-1(1)	Load return address 
396:     LD  1,0(1)	Adjust fp 
397:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
367:    JZR  3,31(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* RETURN 
399:    LDC  3,1(6)	Load Boolean constant 
400:    LDA  2,0(3)	Copy result to return register 
401:     LD  3,-1(1)	Load return address 
402:     LD  1,0(1)	Adjust fp 
403:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
398:    JMP  7,5(7)	Jump around the ELSE [backpatch] 
* END IF 
* TOFF set recover: -3
* END COMPOUND 
294:    JZR  3,109(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
404:    LDC  3,0(6)	Load integer constant 
405:     ST  3,-2(1)	Store variable i
* WHILE 
406:     LD  3,-2(1)	Load variable i
407:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
408:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -3
409:     LD  4,-3(1)	Pop left into ac1 
410:    TLT  3,4,3	Op < 
411:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL outputb
413:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
414:    LDC  3,0(6)	Load Boolean constant 
415:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
416:    LDA  1,-3(1)	Ghost frame becomes new active frame 
417:    LDA  3,1(7)	Return address in ac 
418:    JMP  7,-402(7)	CALL outputb
419:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
420:     LD  3,-2(1)	load lhs variable i
421:    LDA  3,1(3)	increment value of i
422:     ST  3,-2(1)	Store variable i
* TOFF set recover: -3
* END COMPOUND 
423:    JMP  7,-18(7)	go to beginning of loop 
412:    JMP  7,11(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL outnl
424:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
425:    LDA  1,-3(1)	Ghost frame becomes new active frame 
426:    LDA  3,1(7)	Return address in ac 
427:    JMP  7,-394(7)	CALL outnl
428:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* RETURN 
429:    LDC  3,0(6)	Load Boolean constant 
430:    LDA  2,0(3)	Copy result to return register 
431:     LD  3,-1(1)	Load return address 
432:     LD  1,0(1)	Adjust fp 
433:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
434:    LDC  2,0(6)	Set return value to 0 
435:     LD  3,-1(1)	Load return address 
436:     LD  1,0(1)	Adjust fp 
437:    JMP  7,0(3)	Return 
* END FUNCTION turn
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
438:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL outputs
439:     ST  1,-3(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
155:    LIT  "Enter random seed:"
440:    LDA  3,-155(0)	Load address of char array 
441:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputs
442:    LDA  1,-3(1)	Ghost frame becomes new active frame 
443:    LDA  3,1(7)	Return address in ac 
444:    JMP  7,-214(7)	CALL outputs
445:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -3
* EXPRESSION 
446:    LDC  3,0(6)	Load integer constant 
447:     ST  3,-1(0)	Store variable n
* EXPRESSION 
448:    LDC  3,0(6)	Load integer constant 
449:     ST  3,-3(1)	Push index 
* TOFF dec: -4
* CALL input
450:     ST  1,-4(1)	Store fp in ghost frame for input
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end input
451:    LDA  1,-4(1)	Ghost frame becomes new active frame 
452:    LDA  3,1(7)	Return address in ac 
453:    JMP  7,-453(7)	CALL input
454:    LDA  3,0(2)	Save the result in ac 
* Call end input
* TOFF set before ghost frame: -4
* TOFF inc: -3
455:     LD  4,-3(1)	Pop index 
456:    LDA  5,-3(0)	Load address of base of array r
457:    SUB  5,5,4	Compute offset of value 
458:     ST  3,0(5)	Store variable r
* EXPRESSION 
* CALL outnl
459:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
460:    LDA  1,-3(1)	Ghost frame becomes new active frame 
461:    LDA  3,1(7)	Return address in ac 
462:    JMP  7,-429(7)	CALL outnl
463:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
464:    LDC  3,0(6)	Load integer constant 
465:     ST  3,-2(1)	Store variable i
* WHILE 
466:     LD  3,-2(1)	Load variable i
467:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
468:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -3
469:     LD  4,-3(1)	Pop left into ac1 
470:    TLT  3,4,3	Op < 
471:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
473:     LD  3,-2(1)	Load variable i
474:     ST  3,-3(1)	Push index 
* TOFF dec: -4
* CALL rand
475:     ST  1,-4(1)	Store fp in ghost frame for rand
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end rand
476:    LDA  1,-4(1)	Ghost frame becomes new active frame 
477:    LDA  3,1(7)	Return address in ac 
478:    JMP  7,-440(7)	CALL rand
479:    LDA  3,0(2)	Save the result in ac 
* Call end rand
* TOFF set before ghost frame: -4
480:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
481:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -4
482:     LD  4,-4(1)	Pop left into ac1 
483:    MOD  3,4,3	Op % 
* TOFF inc: -3
484:     LD  4,-3(1)	Pop index 
485:    LDA  5,-132(0)	Load address of base of array known
486:    SUB  5,5,4	Compute offset of value 
487:     ST  3,0(5)	Store variable known
* EXPRESSION 
488:     LD  3,-2(1)	load lhs variable i
489:    LDA  3,1(3)	increment value of i
490:     ST  3,-2(1)	Store variable i
* TOFF set recover: -3
* END COMPOUND 
491:    JMP  7,-26(7)	go to beginning of loop 
472:    JMP  7,19(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
492:    LDC  3,0(6)	Load integer constant 
493:     ST  3,0(0)	Store variable turns
* WHILE 
* CALL turn
494:     ST  1,-3(1)	Store fp in ghost frame for turn
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end turn
495:    LDA  1,-3(1)	Ghost frame becomes new active frame 
496:    LDA  3,1(7)	Return address in ac 
497:    JMP  7,-232(7)	CALL turn
498:    LDA  3,0(2)	Save the result in ac 
* Call end turn
* TOFF set before ghost frame: -3
499:    JNZ  3,1(7)	Jump to while part 
* DO 
501:    JMP  7,-8(7)	go to beginning of loop 
500:    JMP  7,1(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL outnl
502:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
503:    LDA  1,-3(1)	Ghost frame becomes new active frame 
504:    LDA  3,1(7)	Return address in ac 
505:    JMP  7,-472(7)	CALL outnl
506:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
507:    LDC  3,0(6)	Load integer constant 
508:     ST  3,-2(1)	Store variable i
* WHILE 
509:     LD  3,-2(1)	Load variable i
510:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
511:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -3
512:     LD  4,-3(1)	Pop left into ac1 
513:    TLT  3,4,3	Op < 
514:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL output
516:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
517:    LDA  3,-132(0)	Load address of base of array known
518:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
519:     LD  3,-2(1)	Load variable i
* TOFF inc: -5
520:     LD  4,-5(1)	Pop left into ac1 
521:    SUB  3,4,3	compute location from index 
522:     LD  3,0(3)	Load array element 
523:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
524:    LDA  1,-3(1)	Ghost frame becomes new active frame 
525:    LDA  3,1(7)	Return address in ac 
526:    JMP  7,-521(7)	CALL output
527:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
528:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
529:    LDA  1,-3(1)	Ghost frame becomes new active frame 
530:    LDA  3,1(7)	Return address in ac 
531:    JMP  7,-498(7)	CALL outnl
532:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
533:     LD  3,-2(1)	load lhs variable i
534:    LDA  3,1(3)	increment value of i
535:     ST  3,-2(1)	Store variable i
* TOFF set recover: -3
* END COMPOUND 
536:    JMP  7,-28(7)	go to beginning of loop 
515:    JMP  7,21(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL outnl
537:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
538:    LDA  1,-3(1)	Ghost frame becomes new active frame 
539:    LDA  3,1(7)	Return address in ac 
540:    JMP  7,-507(7)	CALL outnl
541:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
542:    LDC  2,0(6)	Set return value to 0 
543:     LD  3,-1(1)	Load return address 
544:     LD  1,0(1)	Adjust fp 
545:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,545(7)	Jump to init [backpatch] 
* INIT 
546:    LDA  1,-173(0)	set first frame at end of globals 
547:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  guess
548:    LDC  3,4(6)	load size of array guess
549:     ST  3,-136(0)	save size of array guess
* Init global array symbol  known
550:    LDC  3,4(6)	load size of array known
551:     ST  3,-131(0)	save size of array known
* Init global array symbol  r
552:    LDC  3,128(6)	load size of array r
553:     ST  3,-2(0)	save size of array r
* END INIT GLOBALS AND STATICS 
554:    LDA  3,1(7)	Return address in ac 
555:    JMP  7,-118(7)	Jump to main 
556:   HALT  0,0,0	DONE! 
* END INIT 
