* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  s.c-
* Date compiled:  Fri Dec 11 19:45:03 2026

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
* Add standard closing in case there is no return statement 
 40:    LDC  2,0(6)	Set return value to 0 
 41:     LD  3,-1(1)	Load return address 
 42:     LD  1,0(1)	Adjust fp 
 43:    JMP  7,0(3)	Return 
* END FUNCTION min
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION outputs
* TOFF set beginning of frame: -3
 44:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
 45:    LDC  3,0(6)	Load integer constant 
 46:     ST  3,-3(1)	save starting value in index variable 
 47:     LD  3,-2(1)	Load address of base of array a
 48:     LD  3,1(3)	Load array size 
 49:     ST  3,-4(1)	save stop value 
 50:    LDC  3,1(6)	default increment by 1 
 51:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
 52:     LD  4,-3(1)	loop index 
 53:     LD  5,-4(1)	stop value 
 54:     LD  3,-5(1)	step value 
 55:    SLT  3,4,5	for loop test: Op < 
 56:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* Bottom of loop increment and jump 
 58:     LD  3,-3(1)	Load index 
 59:     LD  5,-5(1)	Load step 
 60:    ADD  3,3,5	increment 
 61:     ST  3,-3(1)	store back to index 
 62:    JMP  7,-11(7)	Go to beginning of loop 
 57:    JMP  7,5(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 63:    LDC  2,0(6)	Set return value to 0 
 64:     LD  3,-1(1)	Load return address 
 65:     LD  1,0(1)	Adjust fp 
 66:    JMP  7,0(3)	Return 
* END FUNCTION outputs
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION insert
* TOFF set beginning of frame: -5
 67:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
 68:    LDC  3,0(6)	Load integer constant 
 69:     ST  3,-5(1)	Store variable k
* FOR 
* TOFF set: -9
* TOFF dec: -10
* TOFF dec: -11
 70:     LD  3,-3(1)	Load variable loc
 71:     ST  3,-6(1)	save starting value in index variable 
* CALL min
 72:     ST  1,-11(1)	Store fp in ghost frame for min
* TOFF dec room for fp: -12
* TOFF dec room for return ptr: -13
* Param 1
 73:     LD  3,-2(1)	Load address of base of array a
 74:     LD  3,1(3)	Load array size 
 75:     ST  3,-13(1)	Push parameter 
* TOFF parm dec: -14
* Param 2
 76:     ST  3,-14(1)	Push left side 
* TOFF dec: -15
 77:     LD  3,1(3)	Load array size 
* TOFF inc: -14
 78:     LD  4,-14(1)	Pop left into ac1 
 79:    ADD  3,4,3	Op + 
 80:     ST  3,-14(1)	Push parameter 
* TOFF parm dec: -15
* Param end min
 81:    LDA  1,-11(1)	Ghost frame becomes new active frame 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-45(7)	CALL min
 84:    LDA  3,0(2)	Save the result in ac 
* Call end min
* TOFF set before ghost frame: -11
 85:     ST  3,-7(1)	save stop value 
 86:    LDC  3,1(6)	default increment by 1 
 87:     ST  3,-8(1)	save step value 
* Test (index var, stop, step) and jump 
 88:     LD  4,-6(1)	loop index 
 89:     LD  5,-7(1)	stop value 
 90:     LD  3,-8(1)	step value 
 91:    SLT  3,4,5	for loop test: Op < 
 92:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* EXPRESSION 
 94:     LD  3,-6(1)	Load variable i
 95:     ST  3,-9(1)	Push index 
* TOFF dec: -10
 96:     LD  3,-4(1)	Load address of base of array b
 97:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
 98:     LD  3,-5(1)	Load variable k
* TOFF inc: -10
 99:     LD  4,-10(1)	Pop left into ac1 
100:    SUB  3,4,3	compute location from index 
101:     LD  3,0(3)	Load array element 
* TOFF inc: -9
102:     LD  4,-9(1)	Pop index 
103:     LD  5,-2(1)	Load address of base of array a
104:    SUB  5,5,4	Compute offset of value 
105:     ST  3,0(5)	Store variable a
* EXPRESSION 
106:     LD  3,-5(1)	load lhs variable k
107:    LDA  3,1(3)	increment value of k
108:     ST  3,-5(1)	Store variable k
* TOFF set recover: -11
* END COMPOUND 
* Bottom of loop increment and jump 
109:     LD  3,-6(1)	Load index 
110:     LD  5,-8(1)	Load step 
111:    ADD  3,3,5	increment 
112:     ST  3,-6(1)	store back to index 
113:    JMP  7,-26(7)	Go to beginning of loop 
 93:    JMP  7,20(7)	Jump past loop [backpatch] 
* TOFF inc: -10
* TOFF inc: -9
* END LOOP 
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
114:    LDC  2,0(6)	Set return value to 0 
115:     LD  3,-1(1)	Load return address 
116:     LD  1,0(1)	Adjust fp 
117:    JMP  7,0(3)	Return 
* END FUNCTION insert
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION cat
* TOFF set beginning of frame: -5
118:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
* CALL output
119:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
120:    LDC  3,1111(6)	Load integer constant 
121:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
122:    LDA  1,-5(1)	Ghost frame becomes new active frame 
123:    LDA  3,1(7)	Return address in ac 
124:    JMP  7,-119(7)	CALL output
125:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputs
126:     ST  1,-5(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
127:     LD  3,-3(1)	Load address of base of array b
128:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputs
129:    LDA  1,-5(1)	Ghost frame becomes new active frame 
130:    LDA  3,1(7)	Return address in ac 
131:    JMP  7,-88(7)	CALL outputs
132:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
133:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
134:    LDA  1,-5(1)	Ghost frame becomes new active frame 
135:    LDA  3,1(7)	Return address in ac 
136:    JMP  7,-103(7)	CALL outnl
137:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* EXPRESSION 
138:     LD  3,-3(1)	Load address of base of array b
139:     LD  4,-2(1)	address of lhs a
140:     LD  5,1(3)	size of rhs 
141:     LD  6,1(4)	size of lhs 
142:    ORD  5,6,6	pick smallest size 
143:   MOVB  4,3,5	array op = 
* EXPRESSION 
* CALL output
144:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
145:    LDC  3,2222(6)	Load integer constant 
146:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
147:    LDA  1,-5(1)	Ghost frame becomes new active frame 
148:    LDA  3,1(7)	Return address in ac 
149:    JMP  7,-144(7)	CALL output
150:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputs
151:     ST  1,-5(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
152:     LD  3,-2(1)	Load address of base of array a
153:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputs
154:    LDA  1,-5(1)	Ghost frame becomes new active frame 
155:    LDA  3,1(7)	Return address in ac 
156:    JMP  7,-113(7)	CALL outputs
157:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
158:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
159:    LDA  1,-5(1)	Ghost frame becomes new active frame 
160:    LDA  3,1(7)	Return address in ac 
161:    JMP  7,-128(7)	CALL outnl
162:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL insert
163:     ST  1,-5(1)	Store fp in ghost frame for insert
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
164:     LD  3,-2(1)	Load address of base of array a
165:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param 2
166:     LD  3,-3(1)	Load address of base of array b
167:     LD  3,1(3)	Load array size 
168:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param 3
169:     LD  3,-4(1)	Load address of base of array c
170:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end insert
171:    LDA  1,-5(1)	Ghost frame becomes new active frame 
172:    LDA  3,1(7)	Return address in ac 
173:    JMP  7,-107(7)	CALL insert
174:    LDA  3,0(2)	Save the result in ac 
* Call end insert
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL output
175:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
176:    LDC  3,3333(6)	Load integer constant 
177:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
178:    LDA  1,-5(1)	Ghost frame becomes new active frame 
179:    LDA  3,1(7)	Return address in ac 
180:    JMP  7,-175(7)	CALL output
181:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputs
182:     ST  1,-5(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
183:     LD  3,-2(1)	Load address of base of array a
184:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputs
185:    LDA  1,-5(1)	Ghost frame becomes new active frame 
186:    LDA  3,1(7)	Return address in ac 
187:    JMP  7,-144(7)	CALL outputs
188:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
189:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
190:    LDA  1,-5(1)	Ghost frame becomes new active frame 
191:    LDA  3,1(7)	Return address in ac 
192:    JMP  7,-159(7)	CALL outnl
193:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
194:    LDC  2,0(6)	Set return value to 0 
195:     LD  3,-1(1)	Load return address 
196:     LD  1,0(1)	Adjust fp 
197:    JMP  7,0(3)	Return 
* END FUNCTION cat
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
198:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -34
* Init local symbol  a
199:    LDC  3,10(6)	init size of array a
200:     ST  3,-2(1)	save size of array a
* Init local array content a
  1:    LIT  "dogs"
201:    LDA  3,-1(0)	Load address of char array 
202:    LDA  4,-3(1)	address of lhs 
203:     LD  5,1(3)	size of rhs 
204:     LD  6,1(4)	size of lhs 
205:    ORD  5,6,6	pick smallest size 
206:   MOVB  4,3,5	array op = 
* Init local symbol  b
207:    LDC  3,20(6)	init size of array b
208:     ST  3,-13(1)	save size of array b
* Compound Body 
* EXPRESSION 
* CALL output
209:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
210:    LDC  3,111(6)	Load integer constant 
211:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
212:    LDA  1,-34(1)	Ghost frame becomes new active frame 
213:    LDA  3,1(7)	Return address in ac 
214:    JMP  7,-209(7)	CALL output
215:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
216:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
217:    LDA  3,-3(1)	Load address of base of array a
218:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
219:    LDA  1,-34(1)	Ghost frame becomes new active frame 
220:    LDA  3,1(7)	Return address in ac 
221:    JMP  7,-178(7)	CALL outputs
222:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
223:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
224:    LDA  1,-34(1)	Ghost frame becomes new active frame 
225:    LDA  3,1(7)	Return address in ac 
226:    JMP  7,-193(7)	CALL outnl
227:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL output
228:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
229:    LDC  3,222(6)	Load integer constant 
230:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
231:    LDA  1,-34(1)	Ghost frame becomes new active frame 
232:    LDA  3,1(7)	Return address in ac 
233:    JMP  7,-228(7)	CALL output
234:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
235:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
  6:    LIT  "cows"
236:    LDA  3,-6(0)	Load address of char array 
237:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
238:    LDA  1,-34(1)	Ghost frame becomes new active frame 
239:    LDA  3,1(7)	Return address in ac 
240:    JMP  7,-197(7)	CALL outputs
241:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
242:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
243:    LDA  1,-34(1)	Ghost frame becomes new active frame 
244:    LDA  3,1(7)	Return address in ac 
245:    JMP  7,-212(7)	CALL outnl
246:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* EXPRESSION 
 11:    LIT  "cats"
247:    LDA  3,-11(0)	Load address of char array 
248:    LDA  4,-3(1)	address of lhs a
249:     LD  5,1(3)	size of rhs 
250:     LD  6,1(4)	size of lhs 
251:    ORD  5,6,6	pick smallest size 
252:   MOVB  4,3,5	array op = 
* EXPRESSION 
* CALL output
253:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
254:    LDC  3,333(6)	Load integer constant 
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
265:    JMP  7,-222(7)	CALL outputs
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
* CALL cat
272:     ST  1,-34(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
273:    LDA  3,-3(1)	Load address of base of array a
274:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param 2
 16:    LIT  "dogs"
275:    LDA  3,-16(0)	Load address of char array 
276:     ST  3,-37(1)	Push parameter 
* TOFF parm dec: -38
* Param 3
 21:    LIT  " and cats"
277:    LDA  3,-21(0)	Load address of char array 
278:     ST  3,-38(1)	Push parameter 
* TOFF parm dec: -39
* Param end cat
279:    LDA  1,-34(1)	Ghost frame becomes new active frame 
280:    LDA  3,1(7)	Return address in ac 
281:    JMP  7,-164(7)	CALL cat
282:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL output
283:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
284:    LDC  3,444(6)	Load integer constant 
285:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
286:    LDA  1,-34(1)	Ghost frame becomes new active frame 
287:    LDA  3,1(7)	Return address in ac 
288:    JMP  7,-283(7)	CALL output
289:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
290:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
291:    LDA  3,-3(1)	Load address of base of array a
292:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
293:    LDA  1,-34(1)	Ghost frame becomes new active frame 
294:    LDA  3,1(7)	Return address in ac 
295:    JMP  7,-252(7)	CALL outputs
296:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
297:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
298:    LDA  1,-34(1)	Ghost frame becomes new active frame 
299:    LDA  3,1(7)	Return address in ac 
300:    JMP  7,-267(7)	CALL outnl
301:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL cat
302:     ST  1,-34(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
303:    LDA  3,-14(1)	Load address of base of array b
304:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param 2
 31:    LIT  "dogs"
305:    LDA  3,-31(0)	Load address of char array 
306:     ST  3,-37(1)	Push parameter 
* TOFF parm dec: -38
* Param 3
 36:    LIT  " and cats"
307:    LDA  3,-36(0)	Load address of char array 
308:     ST  3,-38(1)	Push parameter 
* TOFF parm dec: -39
* Param end cat
309:    LDA  1,-34(1)	Ghost frame becomes new active frame 
310:    LDA  3,1(7)	Return address in ac 
311:    JMP  7,-194(7)	CALL cat
312:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL output
313:     ST  1,-34(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
314:    LDC  3,555(6)	Load integer constant 
315:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end output
316:    LDA  1,-34(1)	Ghost frame becomes new active frame 
317:    LDA  3,1(7)	Return address in ac 
318:    JMP  7,-313(7)	CALL output
319:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outputs
320:     ST  1,-34(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param 1
321:    LDA  3,-14(1)	Load address of base of array b
322:     ST  3,-36(1)	Push parameter 
* TOFF parm dec: -37
* Param end outputs
323:    LDA  1,-34(1)	Ghost frame becomes new active frame 
324:    LDA  3,1(7)	Return address in ac 
325:    JMP  7,-282(7)	CALL outputs
326:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -34
* EXPRESSION 
* CALL outnl
327:     ST  1,-34(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -35
* TOFF dec room for return ptr: -36
* Param end outnl
328:    LDA  1,-34(1)	Ghost frame becomes new active frame 
329:    LDA  3,1(7)	Return address in ac 
330:    JMP  7,-297(7)	CALL outnl
331:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -34
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
332:    LDC  2,0(6)	Set return value to 0 
333:     LD  3,-1(1)	Load return address 
334:     LD  1,0(1)	Adjust fp 
335:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,335(7)	Jump to init [backpatch] 
* INIT 
336:    LDA  1,-45(0)	set first frame at end of globals 
337:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
338:    LDA  3,1(7)	Return address in ac 
339:    JMP  7,-142(7)	Jump to main 
340:   HALT  0,0,0	DONE! 
* END INIT 
