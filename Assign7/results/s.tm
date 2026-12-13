* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  s.c-
* Date compiled:  Sun Dec 13 15:38:30 2026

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
118:     ST  3,-14(1)	Push left side 
* TOFF dec: -15
119:     LD  3,1(3)	Load array size 
* TOFF inc: -14
120:     LD  4,-14(1)	Pop left into ac1 
121:    ADD  3,4,3	Op + 
122:     ST  3,-14(1)	Push parameter 
* TOFF parm dec: -15
* Param end min
123:    LDA  1,-11(1)	Ghost frame becomes new active frame 
124:    LDA  3,1(7)	Return address in ac 
125:    JMP  7,-87(7)	CALL min
126:    LDA  3,0(2)	Save the result in ac 
* Call end min
* TOFF set before ghost frame: -11
127:     ST  3,-7(1)	save stop value 
128:    LDC  3,1(6)	default increment by 1 
129:     ST  3,-8(1)	save step value 
* Test (index var, stop, step) and jump 
130:     LD  4,-6(1)	loop index 
131:     LD  5,-7(1)	stop value 
132:     LD  3,-8(1)	step value 
133:    SLT  3,4,5	for loop test: Op < 
134:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* EXPRESSION 
136:     LD  3,-6(1)	Load variable i
137:     ST  3,-9(1)	Push index 
* TOFF dec: -10
138:     LD  3,-4(1)	Load address of base of array b
139:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
140:     LD  3,-5(1)	Load variable k
* TOFF inc: -10
141:     LD  4,-10(1)	Pop left into ac1 
142:    SUB  3,4,3	compute location from index 
143:     LD  3,0(3)	Load array element 
* TOFF inc: -9
144:     LD  4,-9(1)	Pop index 
145:     LD  5,-2(1)	Load address of base of array a
146:    SUB  5,5,4	Compute offset of value 
147:     ST  3,0(5)	Store variable a
* EXPRESSION 
148:     LD  3,-5(1)	load lhs variable k
149:    LDA  3,1(3)	increment value of k
150:     ST  3,-5(1)	Store variable k
* TOFF set recover: -11
* END COMPOUND 
* Bottom of loop increment and jump 
151:     LD  3,-6(1)	Load index 
152:     LD  5,-8(1)	Load step 
153:    ADD  3,3,5	increment 
154:     ST  3,-6(1)	store back to index 
155:    JMP  7,-26(7)	Go to beginning of loop 
135:    JMP  7,20(7)	Jump past loop [backpatch] 
* TOFF inc: -10
* TOFF inc: -9
* END LOOP 
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
156:    LDC  2,0(6)	Set return value to 0 
157:     LD  3,-1(1)	Load return address 
158:     LD  1,0(1)	Adjust fp 
159:    JMP  7,0(3)	Return 
* END FUNCTION insert
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION cat
* TOFF set beginning of frame: -5
160:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
* CALL output
161:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
162:    LDC  3,1111(6)	Load integer constant 
163:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
164:    LDA  1,-5(1)	Ghost frame becomes new active frame 
165:    LDA  3,1(7)	Return address in ac 
166:    JMP  7,-161(7)	CALL output
167:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputs
168:     ST  1,-5(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
169:     LD  3,-3(1)	Load address of base of array b
170:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputs
171:    LDA  1,-5(1)	Ghost frame becomes new active frame 
172:    LDA  3,1(7)	Return address in ac 
173:    JMP  7,-113(7)	CALL outputs
174:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
175:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
176:    LDA  1,-5(1)	Ghost frame becomes new active frame 
177:    LDA  3,1(7)	Return address in ac 
178:    JMP  7,-145(7)	CALL outnl
179:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* EXPRESSION 
180:     LD  3,-3(1)	Load address of base of array b
181:     LD  4,-2(1)	address of lhs a
182:     LD  5,1(3)	size of rhs 
183:     LD  6,1(4)	size of lhs 
184:    ORD  5,6,6	pick smallest size 
185:   MOVB  4,3,5	array op = 
* EXPRESSION 
* CALL output
186:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
187:    LDC  3,2222(6)	Load integer constant 
188:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
189:    LDA  1,-5(1)	Ghost frame becomes new active frame 
190:    LDA  3,1(7)	Return address in ac 
191:    JMP  7,-186(7)	CALL output
192:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputs
193:     ST  1,-5(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
194:     LD  3,-2(1)	Load address of base of array a
195:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputs
196:    LDA  1,-5(1)	Ghost frame becomes new active frame 
197:    LDA  3,1(7)	Return address in ac 
198:    JMP  7,-138(7)	CALL outputs
199:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
200:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
201:    LDA  1,-5(1)	Ghost frame becomes new active frame 
202:    LDA  3,1(7)	Return address in ac 
203:    JMP  7,-170(7)	CALL outnl
204:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL insert
205:     ST  1,-5(1)	Store fp in ghost frame for insert
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
206:     LD  3,-2(1)	Load address of base of array a
207:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param 2
208:     LD  3,-3(1)	Load address of base of array b
209:     LD  3,1(3)	Load array size 
210:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param 3
211:     LD  3,-4(1)	Load address of base of array c
212:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end insert
213:    LDA  1,-5(1)	Ghost frame becomes new active frame 
214:    LDA  3,1(7)	Return address in ac 
215:    JMP  7,-107(7)	CALL insert
216:    LDA  3,0(2)	Save the result in ac 
* Call end insert
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL output
217:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
218:    LDC  3,3333(6)	Load integer constant 
219:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
220:    LDA  1,-5(1)	Ghost frame becomes new active frame 
221:    LDA  3,1(7)	Return address in ac 
222:    JMP  7,-217(7)	CALL output
223:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputs
224:     ST  1,-5(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
225:     LD  3,-2(1)	Load address of base of array a
226:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputs
227:    LDA  1,-5(1)	Ghost frame becomes new active frame 
228:    LDA  3,1(7)	Return address in ac 
229:    JMP  7,-169(7)	CALL outputs
230:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
231:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
232:    LDA  1,-5(1)	Ghost frame becomes new active frame 
233:    LDA  3,1(7)	Return address in ac 
234:    JMP  7,-201(7)	CALL outnl
235:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
236:    LDC  2,0(6)	Set return value to 0 
237:     LD  3,-1(1)	Load return address 
238:     LD  1,0(1)	Adjust fp 
239:    JMP  7,0(3)	Return 
* END FUNCTION cat
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
240:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -34
* Init local symbol  a
241:    LDC  3,10(6)	init size of array a
242:     ST  3,-2(1)	save size of array a
* Init local array content a
  1:    LIT  "dogs"
243:    LDA  3,-1(0)	Load address of char array 
244:    LDA  4,-3(1)	address of lhs 
245:     LD  5,1(3)	size of rhs 
246:     LD  6,1(4)	size of lhs 
247:    ORD  5,6,6	pick smallest size 
248:   MOVB  4,3,5	array op = 
* Init local symbol  b
249:    LDC  3,20(6)	init size of array b
250:     ST  3,-13(1)	save size of array b
* Compound Body 
* EXPRESSION 
* CALL output
251:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
252:    LDC  3,111(6)	Load integer constant 
253:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
254:    LDA  1,-34(1)	Ghost frame becomes new active frame 
255:    LDA  3,1(7)	Return address in ac 
256:    JMP  7,-251(7)	CALL output
257:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
258:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
259:    LDA  3,-3(1)	Load address of base of array a
260:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
261:    LDA  1,-34(1)	Ghost frame becomes new active frame 
262:    LDA  3,1(7)	Return address in ac 
263:    JMP  7,-203(7)	CALL outputs
264:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
265:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
266:    LDA  1,-34(1)	Ghost frame becomes new active frame 
267:    LDA  3,1(7)	Return address in ac 
268:    JMP  7,-235(7)	CALL outnl
269:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL output
270:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
271:    LDC  3,222(6)	Load integer constant 
272:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
273:    LDA  1,-34(1)	Ghost frame becomes new active frame 
274:    LDA  3,1(7)	Return address in ac 
275:    JMP  7,-270(7)	CALL output
276:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
277:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
  6:    LIT  "cows"
278:    LDA  3,-6(0)	Load address of char array 
279:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
280:    LDA  1,-34(1)	Ghost frame becomes new active frame 
281:    LDA  3,1(7)	Return address in ac 
282:    JMP  7,-222(7)	CALL outputs
283:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
284:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
285:    LDA  1,-34(1)	Ghost frame becomes new active frame 
286:    LDA  3,1(7)	Return address in ac 
287:    JMP  7,-254(7)	CALL outnl
288:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* EXPRESSION 
 11:    LIT  "cats"
289:    LDA  3,-11(0)	Load address of char array 
290:    LDA  4,-3(1)	address of lhs a
291:     LD  5,1(3)	size of rhs 
292:     LD  6,1(4)	size of lhs 
293:    ORD  5,6,6	pick smallest size 
294:   MOVB  4,3,5	array op = 
* EXPRESSION 
* CALL output
295:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
296:    LDC  3,333(6)	Load integer constant 
297:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
298:    LDA  1,-34(1)	Ghost frame becomes new active frame 
299:    LDA  3,1(7)	Return address in ac 
300:    JMP  7,-295(7)	CALL output
301:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
302:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
303:    LDA  3,-3(1)	Load address of base of array a
304:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
305:    LDA  1,-34(1)	Ghost frame becomes new active frame 
306:    LDA  3,1(7)	Return address in ac 
307:    JMP  7,-247(7)	CALL outputs
308:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
309:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
310:    LDA  1,-34(1)	Ghost frame becomes new active frame 
311:    LDA  3,1(7)	Return address in ac 
312:    JMP  7,-279(7)	CALL outnl
313:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL cat
314:     ST  1,-34(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
315:    LDA  3,-3(1)	Load address of base of array a
316:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param 2
 16:    LIT  "dogs"
317:    LDA  3,-16(0)	Load address of char array 
318:     ST  3,-37(1)	Push parameter 
* TOFF parm dec: -38
* Param 3
 21:    LIT  " and cats"
319:    LDA  3,-21(0)	Load address of char array 
320:     ST  3,-38(1)	Push parameter 
* TOFF parm dec: -39
* Param end cat
321:    LDA  1,-34(1)	Ghost frame becomes new active frame 
322:    LDA  3,1(7)	Return address in ac 
323:    JMP  7,-164(7)	CALL cat
324:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL output
325:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
326:    LDC  3,444(6)	Load integer constant 
327:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
328:    LDA  1,-34(1)	Ghost frame becomes new active frame 
329:    LDA  3,1(7)	Return address in ac 
330:    JMP  7,-325(7)	CALL output
331:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
332:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
333:    LDA  3,-3(1)	Load address of base of array a
334:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
335:    LDA  1,-34(1)	Ghost frame becomes new active frame 
336:    LDA  3,1(7)	Return address in ac 
337:    JMP  7,-277(7)	CALL outputs
338:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
339:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
340:    LDA  1,-34(1)	Ghost frame becomes new active frame 
341:    LDA  3,1(7)	Return address in ac 
342:    JMP  7,-309(7)	CALL outnl
343:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL cat
344:     ST  1,-34(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
345:    LDA  3,-14(1)	Load address of base of array b
346:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param 2
 31:    LIT  "dogs"
347:    LDA  3,-31(0)	Load address of char array 
348:     ST  3,-37(1)	Push parameter 
* TOFF parm dec: -38
* Param 3
 36:    LIT  " and cats"
349:    LDA  3,-36(0)	Load address of char array 
350:     ST  3,-38(1)	Push parameter 
* TOFF parm dec: -39
* Param end cat
351:    LDA  1,-34(1)	Ghost frame becomes new active frame 
352:    LDA  3,1(7)	Return address in ac 
353:    JMP  7,-194(7)	CALL cat
354:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL output
355:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
356:    LDC  3,555(6)	Load integer constant 
357:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
358:    LDA  1,-34(1)	Ghost frame becomes new active frame 
359:    LDA  3,1(7)	Return address in ac 
360:    JMP  7,-355(7)	CALL output
361:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
362:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
363:    LDA  3,-14(1)	Load address of base of array b
364:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
365:    LDA  1,-34(1)	Ghost frame becomes new active frame 
366:    LDA  3,1(7)	Return address in ac 
367:    JMP  7,-307(7)	CALL outputs
368:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
369:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
370:    LDA  1,-34(1)	Ghost frame becomes new active frame 
371:    LDA  3,1(7)	Return address in ac 
372:    JMP  7,-339(7)	CALL outnl
373:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
374:    LDC  2,0(6)	Set return value to 0 
375:     LD  3,-1(1)	Load return address 
376:     LD  1,0(1)	Adjust fp 
377:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,377(7)	Jump to init [backpatch] 
* INIT 
378:    LDA  1,-45(0)	set first frame at end of globals 
379:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
380:    LDA  3,1(7)	Return address in ac 
381:    JMP  7,-142(7)	Jump to main 
382:   HALT  0,0,0	DONE! 
* END INIT 
