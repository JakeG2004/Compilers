* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  s.c-
* Date compiled:  Tue Dec  8 20:25:48 2026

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
* FUNCTION min
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* IF 
 40:     LD  3,-2(1)	Load variable a
 41:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 42:     LD  3,-3(1)	Load variable b
* TOFF inc: -4
 43:     LD  4,-4(1)	Pop left into ac1 
 44:    TGT  3,4,3	Op > 
* THEN 
* RETURN 
 46:     LD  3,-3(1)	Load variable b
 47:    LDA  2,0(3)	Copy result to return register 
 48:     LD  3,-1(1)	Load return address 
 49:     LD  1,0(1)	Adjust fp 
 50:    JMP  7,0(3)	Return 
 45:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* RETURN 
 52:     LD  3,-2(1)	Load variable a
 53:    LDA  2,0(3)	Copy result to return register 
 54:     LD  3,-1(1)	Load return address 
 55:     LD  1,0(1)	Adjust fp 
 56:    JMP  7,0(3)	Return 
 51:    JMP  7,5(7)	Jump around the ELSE [backpatch] 
* END IF 
* Add standard closing in case there is no return statement 
 57:    LDC  2,0(6)	Set return value to 0 
 58:     LD  3,-1(1)	Load return address 
 59:     LD  1,0(1)	Adjust fp 
 60:    JMP  7,0(3)	Return 
* END FUNCTION min
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION outputs
* TOFF set beginning of frame: -3
 61:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
 62:    LDC  3,0(6)	Load integer constant 
 63:     ST  3,-3(1)	save starting value in index variable 
 64:     LD  3,-2(1)	Load address of base of array a
 65:     LD  3,1(3)	Load array size 
 66:     ST  3,-4(1)	save stop value 
 67:    LDC  3,1(6)	default increment by 1 
 68:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
 69:     LD  4,-3(1)	loop index 
 70:     LD  5,-4(1)	stop value 
 71:     LD  3,-5(1)	step value 
 72:    SLT  3,4,5	for loop test: Op < 
 73:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* IF 
 75:     LD  3,-2(1)	Load address of base of array a
 76:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 77:     LD  3,-3(1)	Load variable i
* TOFF inc: -8
 78:     LD  4,-8(1)	Pop left into ac1 
 79:    SUB  3,4,3	compute location from index 
 80:     LD  3,0(3)	Load array element 
 81:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 82:    LDC  3,0(6)	Load char constant 
* TOFF inc: -8
 83:     LD  4,-8(1)	Pop left into ac1 
 84:    TEQ  3,4,3	Op == 
* THEN 
* BREAK 
 86:    JMP  7,-13(7)	break 
 85:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
* CALL outputc
 88:     ST  1,-8(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
 89:     LD  3,-2(1)	Load address of base of array a
 90:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
 91:     LD  3,-3(1)	Load variable i
* TOFF inc: -10
 92:     LD  4,-10(1)	Pop left into ac1 
 93:    SUB  3,4,3	compute location from index 
 94:     LD  3,0(3)	Load array element 
 95:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end outputc
 96:    LDA  1,-8(1)	Ghost frame becomes new active frame 
 97:    LDA  3,1(7)	Return address in ac 
 98:    JMP  7,-71(7)	CALL outputc
 99:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -8
 87:    JMP  7,12(7)	Jump around the ELSE [backpatch] 
* END IF 
* Bottom of loop increment and jump 
100:     LD  3,-3(1)	Load index 
101:     LD  5,-5(1)	Load step 
102:    ADD  3,3,5	increment 
103:     ST  3,-3(1)	store back to index 
104:    JMP  7,-36(7)	Go to beginning of loop 
 74:    JMP  7,30(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
105:    LDC  2,0(6)	Set return value to 0 
106:     LD  3,-1(1)	Load return address 
107:     LD  1,0(1)	Adjust fp 
108:    JMP  7,0(3)	Return 
* END FUNCTION outputs
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION insert
* TOFF set beginning of frame: -5
109:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
110:    LDC  3,0(6)	Load integer constant 
111:     ST  3,-5(1)	Store variable k
* FOR 
* TOFF set: -9
* TOFF dec: -10
* TOFF dec: -11
112:     LD  3,-3(1)	Load variable loc
113:     ST  3,-6(1)	save starting value in index variable 
* CALL min
114:     ST  1,-11(1)	Store fp in ghost frame for min
* TOFF dec room for fp: -12
* TOFF dec room for return ptr: -13
* Param 1
115:     LD  3,-2(1)	Load address of base of array a
116:     LD  3,1(3)	Load array size 
117:     ST  3,-13(1)	Push parameter 
* TOFF parm dec: -14
* Param 2
118:     LD  3,-3(1)	Load variable loc
119:     ST  3,-14(1)	Push left side 
* TOFF dec: -15
120:     LD  3,-4(1)	Load address of base of array b
121:     LD  3,1(3)	Load array size 
* TOFF inc: -14
122:     LD  4,-14(1)	Pop left into ac1 
123:    ADD  3,4,3	Op + 
124:     ST  3,-14(1)	Push parameter 
* TOFF parm dec: -15
* Param end min
125:    LDA  1,-11(1)	Ghost frame becomes new active frame 
126:    LDA  3,1(7)	Return address in ac 
127:    JMP  7,-89(7)	CALL min
128:    LDA  3,0(2)	Save the result in ac 
* Call end min
* TOFF set before ghost frame: -11
129:     ST  3,-7(1)	save stop value 
130:    LDC  3,1(6)	default increment by 1 
131:     ST  3,-8(1)	save step value 
* Test (index var, stop, step) and jump 
132:     LD  4,-6(1)	loop index 
133:     LD  5,-7(1)	stop value 
134:     LD  3,-8(1)	step value 
135:    SLT  3,4,5	for loop test: Op < 
136:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* EXPRESSION 
138:     LD  3,-6(1)	Load variable i
139:     ST  3,-9(1)	Push index 
* TOFF dec: -10
140:     LD  3,-4(1)	Load address of base of array b
141:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
142:     LD  3,-5(1)	Load variable k
* TOFF inc: -10
143:     LD  4,-10(1)	Pop left into ac1 
144:    SUB  3,4,3	compute location from index 
145:     LD  3,0(3)	Load array element 
* TOFF inc: -9
146:     LD  4,-9(1)	Pop index 
147:     LD  5,-2(1)	Load address of base of array a
148:    SUB  5,5,4	Compute offset of value 
149:     ST  3,0(5)	Store variable a
* EXPRESSION 
150:     LD  3,-5(1)	load lhs variable k
151:    LDA  3,1(3)	increment value of k
152:     ST  3,-5(1)	Store variable k
* TOFF set recover: -11
* END COMPOUND 
* Bottom of loop increment and jump 
153:     LD  3,-6(1)	Load index 
154:     LD  5,-8(1)	Load step 
155:    ADD  3,3,5	increment 
156:     ST  3,-6(1)	store back to index 
157:    JMP  7,-26(7)	Go to beginning of loop 
137:    JMP  7,20(7)	Jump past loop [backpatch] 
* TOFF inc: -10
* TOFF inc: -9
* END LOOP 
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
158:    LDC  2,0(6)	Set return value to 0 
159:     LD  3,-1(1)	Load return address 
160:     LD  1,0(1)	Adjust fp 
161:    JMP  7,0(3)	Return 
* END FUNCTION insert
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION cat
* TOFF set beginning of frame: -5
162:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
* CALL output
163:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
164:    LDC  3,1111(6)	Load integer constant 
165:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
166:    LDA  1,-5(1)	Ghost frame becomes new active frame 
167:    LDA  3,1(7)	Return address in ac 
168:    JMP  7,-163(7)	CALL output
169:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputs
170:     ST  1,-5(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
171:     LD  3,-3(1)	Load address of base of array b
172:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputs
173:    LDA  1,-5(1)	Ghost frame becomes new active frame 
174:    LDA  3,1(7)	Return address in ac 
175:    JMP  7,-115(7)	CALL outputs
176:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
177:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
178:    LDA  1,-5(1)	Ghost frame becomes new active frame 
179:    LDA  3,1(7)	Return address in ac 
180:    JMP  7,-147(7)	CALL outnl
181:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* EXPRESSION 
182:     LD  3,-3(1)	Load address of base of array b
183:     LD  4,-2(1)	address of lhs a
184:     LD  5,1(3)	size of rhs 
185:     LD  6,1(4)	size of lhs 
186:    ORD  5,6,6	pick smallest size 
187:   MOVB  4,3,5	array op = 
* EXPRESSION 
* CALL output
188:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
189:    LDC  3,2222(6)	Load integer constant 
190:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
191:    LDA  1,-5(1)	Ghost frame becomes new active frame 
192:    LDA  3,1(7)	Return address in ac 
193:    JMP  7,-188(7)	CALL output
194:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputs
195:     ST  1,-5(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
196:     LD  3,-2(1)	Load address of base of array a
197:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputs
198:    LDA  1,-5(1)	Ghost frame becomes new active frame 
199:    LDA  3,1(7)	Return address in ac 
200:    JMP  7,-140(7)	CALL outputs
201:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
202:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
203:    LDA  1,-5(1)	Ghost frame becomes new active frame 
204:    LDA  3,1(7)	Return address in ac 
205:    JMP  7,-172(7)	CALL outnl
206:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL insert
207:     ST  1,-5(1)	Store fp in ghost frame for insert
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
208:     LD  3,-2(1)	Load address of base of array a
209:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param 2
210:     LD  3,-3(1)	Load address of base of array b
211:     LD  3,1(3)	Load array size 
212:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param 3
213:     LD  3,-4(1)	Load address of base of array c
214:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end insert
215:    LDA  1,-5(1)	Ghost frame becomes new active frame 
216:    LDA  3,1(7)	Return address in ac 
217:    JMP  7,-109(7)	CALL insert
218:    LDA  3,0(2)	Save the result in ac 
* Call end insert
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL output
219:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
220:    LDC  3,3333(6)	Load integer constant 
221:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
222:    LDA  1,-5(1)	Ghost frame becomes new active frame 
223:    LDA  3,1(7)	Return address in ac 
224:    JMP  7,-219(7)	CALL output
225:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputs
226:     ST  1,-5(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
227:     LD  3,-2(1)	Load address of base of array a
228:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputs
229:    LDA  1,-5(1)	Ghost frame becomes new active frame 
230:    LDA  3,1(7)	Return address in ac 
231:    JMP  7,-171(7)	CALL outputs
232:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
233:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
234:    LDA  1,-5(1)	Ghost frame becomes new active frame 
235:    LDA  3,1(7)	Return address in ac 
236:    JMP  7,-203(7)	CALL outnl
237:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
238:    LDC  2,0(6)	Set return value to 0 
239:     LD  3,-1(1)	Load return address 
240:     LD  1,0(1)	Adjust fp 
241:    JMP  7,0(3)	Return 
* END FUNCTION cat
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
242:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -34
* Init local symbol  a
243:    LDC  3,10(6)	init size of array a
244:     ST  3,-2(1)	save size of array a
* Init local array content a
  1:    LIT  "dogs"
245:    LDA  3,-1(0)	Load address of char array 
246:    LDA  4,-3(1)	address of lhs 
247:     LD  5,1(3)	size of rhs 
248:     LD  6,1(4)	size of lhs 
249:    ORD  5,6,6	pick smallest size 
250:   MOVB  4,3,5	array op = 
* Init local symbol  b
251:    LDC  3,20(6)	init size of array b
252:     ST  3,-13(1)	save size of array b
* Compound Body 
* EXPRESSION 
* CALL output
253:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
254:    LDC  3,111(6)	Load integer constant 
255:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
256:    LDA  1,-34(1)	Ghost frame becomes new active frame 
257:    LDA  3,1(7)	Return address in ac 
258:    JMP  7,-253(7)	CALL output
259:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
260:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
261:    LDA  3,-3(1)	Load address of base of array a
262:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
263:    LDA  1,-34(1)	Ghost frame becomes new active frame 
264:    LDA  3,1(7)	Return address in ac 
265:    JMP  7,-205(7)	CALL outputs
266:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
267:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
268:    LDA  1,-34(1)	Ghost frame becomes new active frame 
269:    LDA  3,1(7)	Return address in ac 
270:    JMP  7,-237(7)	CALL outnl
271:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL output
272:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
273:    LDC  3,222(6)	Load integer constant 
274:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
275:    LDA  1,-34(1)	Ghost frame becomes new active frame 
276:    LDA  3,1(7)	Return address in ac 
277:    JMP  7,-272(7)	CALL output
278:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
279:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
  6:    LIT  "cows"
280:    LDA  3,-6(0)	Load address of char array 
281:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
282:    LDA  1,-34(1)	Ghost frame becomes new active frame 
283:    LDA  3,1(7)	Return address in ac 
284:    JMP  7,-224(7)	CALL outputs
285:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
286:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
287:    LDA  1,-34(1)	Ghost frame becomes new active frame 
288:    LDA  3,1(7)	Return address in ac 
289:    JMP  7,-256(7)	CALL outnl
290:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* EXPRESSION 
 11:    LIT  "cats"
291:    LDA  3,-11(0)	Load address of char array 
292:    LDA  4,-3(1)	address of lhs a
293:     LD  5,1(3)	size of rhs 
294:     LD  6,1(4)	size of lhs 
295:    ORD  5,6,6	pick smallest size 
296:   MOVB  4,3,5	array op = 
* EXPRESSION 
* CALL output
297:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
298:    LDC  3,333(6)	Load integer constant 
299:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
300:    LDA  1,-34(1)	Ghost frame becomes new active frame 
301:    LDA  3,1(7)	Return address in ac 
302:    JMP  7,-297(7)	CALL output
303:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
304:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
305:    LDA  3,-3(1)	Load address of base of array a
306:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
307:    LDA  1,-34(1)	Ghost frame becomes new active frame 
308:    LDA  3,1(7)	Return address in ac 
309:    JMP  7,-249(7)	CALL outputs
310:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
311:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
312:    LDA  1,-34(1)	Ghost frame becomes new active frame 
313:    LDA  3,1(7)	Return address in ac 
314:    JMP  7,-281(7)	CALL outnl
315:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL cat
316:     ST  1,-34(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
317:    LDA  3,-3(1)	Load address of base of array a
318:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param 2
 16:    LIT  "dogs"
319:    LDA  3,-16(0)	Load address of char array 
320:     ST  3,-37(1)	Push parameter 
* TOFF parm dec: -38
* Param 3
 21:    LIT  " and cats"
321:    LDA  3,-21(0)	Load address of char array 
322:     ST  3,-38(1)	Push parameter 
* TOFF parm dec: -39
* Param end cat
323:    LDA  1,-34(1)	Ghost frame becomes new active frame 
324:    LDA  3,1(7)	Return address in ac 
325:    JMP  7,-164(7)	CALL cat
326:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL output
327:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
328:    LDC  3,444(6)	Load integer constant 
329:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
330:    LDA  1,-34(1)	Ghost frame becomes new active frame 
331:    LDA  3,1(7)	Return address in ac 
332:    JMP  7,-327(7)	CALL output
333:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
334:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
335:    LDA  3,-3(1)	Load address of base of array a
336:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
337:    LDA  1,-34(1)	Ghost frame becomes new active frame 
338:    LDA  3,1(7)	Return address in ac 
339:    JMP  7,-279(7)	CALL outputs
340:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
341:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
342:    LDA  1,-34(1)	Ghost frame becomes new active frame 
343:    LDA  3,1(7)	Return address in ac 
344:    JMP  7,-311(7)	CALL outnl
345:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL cat
346:     ST  1,-34(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
347:    LDA  3,-14(1)	Load address of base of array b
348:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param 2
 31:    LIT  "dogs"
349:    LDA  3,-31(0)	Load address of char array 
350:     ST  3,-37(1)	Push parameter 
* TOFF parm dec: -38
* Param 3
 36:    LIT  " and cats"
351:    LDA  3,-36(0)	Load address of char array 
352:     ST  3,-38(1)	Push parameter 
* TOFF parm dec: -39
* Param end cat
353:    LDA  1,-34(1)	Ghost frame becomes new active frame 
354:    LDA  3,1(7)	Return address in ac 
355:    JMP  7,-194(7)	CALL cat
356:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL output
357:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
358:    LDC  3,555(6)	Load integer constant 
359:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
360:    LDA  1,-34(1)	Ghost frame becomes new active frame 
361:    LDA  3,1(7)	Return address in ac 
362:    JMP  7,-357(7)	CALL output
363:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
364:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
365:    LDA  3,-14(1)	Load address of base of array b
366:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
367:    LDA  1,-34(1)	Ghost frame becomes new active frame 
368:    LDA  3,1(7)	Return address in ac 
369:    JMP  7,-309(7)	CALL outputs
370:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
371:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
372:    LDA  1,-34(1)	Ghost frame becomes new active frame 
373:    LDA  3,1(7)	Return address in ac 
374:    JMP  7,-341(7)	CALL outnl
375:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
376:    LDC  2,0(6)	Set return value to 0 
377:     LD  3,-1(1)	Load return address 
378:     LD  1,0(1)	Adjust fp 
379:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,379(7)	Jump to init [backpatch] 
* INIT 
380:    LDA  1,-45(0)	set first frame at end of globals 
381:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
382:    LDA  3,1(7)	Return address in ac 
383:    JMP  7,-142(7)	Jump to main 
384:   HALT  0,0,0	DONE! 
* END INIT 
