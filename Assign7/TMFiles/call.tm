* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  call.c-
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
* FUNCTION showInt
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL output
 40:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 41:     LD  3,-2(1)	Load variable x
 42:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
 43:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 44:    LDA  3,1(7)	Return address in ac 
 45:    JMP  7,-40(7)	CALL output
 46:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
 47:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
 48:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 49:    LDA  3,1(7)	Return address in ac 
 50:    JMP  7,-17(7)	CALL outnl
 51:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 52:    LDC  2,0(6)	Set return value to 0 
 53:     LD  3,-1(1)	Load return address 
 54:     LD  1,0(1)	Adjust fp 
 55:    JMP  7,0(3)	Return 
* END FUNCTION showInt
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION showIntArray
* TOFF set beginning of frame: -4
 56:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
 57:    LDC  3,0(6)	Load integer constant 
 58:     ST  3,-4(1)	Store variable i
* WHILE 
 59:     LD  3,-4(1)	Load variable i
 60:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 61:     LD  3,-3(1)	Load variable size
* TOFF inc: -5
 62:     LD  4,-5(1)	Pop left into ac1 
 63:    TLT  3,4,3	Op < 
 64:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
* CALL output
 66:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 67:     LD  3,-2(1)	Load address of base of array x
 68:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 69:     LD  3,-4(1)	Load variable i
* TOFF inc: -7
 70:     LD  4,-7(1)	Pop left into ac1 
 71:    SUB  3,4,3	compute location from index 
 72:     LD  3,0(3)	Load array element 
 73:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
 74:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 75:    LDA  3,1(7)	Return address in ac 
 76:    JMP  7,-71(7)	CALL output
 77:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* EXPRESSION 
 78:     LD  3,-4(1)	Load variable i
 79:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 80:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -5
 81:     LD  4,-5(1)	Pop left into ac1 
 82:    ADD  3,4,3	Op + 
 83:     ST  3,-4(1)	Store variable i
* TOFF set recover: -5
* END COMPOUND 
 84:    JMP  7,-26(7)	go to beginning of loop 
 65:    JMP  7,19(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL outnl
 85:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
 86:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 87:    LDA  3,1(7)	Return address in ac 
 88:    JMP  7,-55(7)	CALL outnl
 89:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 90:    LDC  2,0(6)	Set return value to 0 
 91:     LD  3,-1(1)	Load return address 
 92:     LD  1,0(1)	Adjust fp 
 93:    JMP  7,0(3)	Return 
* END FUNCTION showIntArray
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION showBool
* TOFF set beginning of frame: -3
 94:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL outputb
 95:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 96:     LD  3,-2(1)	Load variable x
 97:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
 98:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 99:    LDA  3,1(7)	Return address in ac 
100:    JMP  7,-84(7)	CALL outputb
101:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
102:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
103:    LDA  1,-3(1)	Ghost frame becomes new active frame 
104:    LDA  3,1(7)	Return address in ac 
105:    JMP  7,-72(7)	CALL outnl
106:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
107:    LDC  2,0(6)	Set return value to 0 
108:     LD  3,-1(1)	Load return address 
109:     LD  1,0(1)	Adjust fp 
110:    JMP  7,0(3)	Return 
* END FUNCTION showBool
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION truth
* TOFF set beginning of frame: -2
111:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* RETURN 
112:    LDC  3,1(6)	Load Boolean constant 
113:    LDA  2,0(3)	Copy result to return register 
114:     LD  3,-1(1)	Load return address 
115:     LD  1,0(1)	Adjust fp 
116:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
117:    LDC  2,0(6)	Set return value to 0 
118:     LD  3,-1(1)	Load return address 
119:     LD  1,0(1)	Adjust fp 
120:    JMP  7,0(3)	Return 
* END FUNCTION truth
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION magic
* TOFF set beginning of frame: -2
121:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* RETURN 
122:    LDC  3,666(6)	Load integer constant 
123:    LDA  2,0(3)	Copy result to return register 
124:     LD  3,-1(1)	Load return address 
125:     LD  1,0(1)	Adjust fp 
126:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
127:    LDC  2,0(6)	Set return value to 0 
128:     LD  3,-1(1)	Load return address 
129:     LD  1,0(1)	Adjust fp 
130:    JMP  7,0(3)	Return 
* END FUNCTION magic
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION sqr
* TOFF set beginning of frame: -3
131:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* RETURN 
132:     LD  3,-2(1)	Load variable x
133:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
134:     LD  3,-2(1)	Load variable x
* TOFF inc: -3
135:     LD  4,-3(1)	Pop left into ac1 
136:    MUL  3,4,3	Op * 
137:    LDA  2,0(3)	Copy result to return register 
138:     LD  3,-1(1)	Load return address 
139:     LD  1,0(1)	Adjust fp 
140:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
141:    LDC  2,0(6)	Set return value to 0 
142:     LD  3,-1(1)	Load return address 
143:     LD  1,0(1)	Adjust fp 
144:    JMP  7,0(3)	Return 
* END FUNCTION sqr
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION add
* TOFF set beginning of frame: -4
145:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* RETURN 
146:     LD  3,-2(1)	Load variable x
147:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
148:     LD  3,-3(1)	Load variable y
* TOFF inc: -4
149:     LD  4,-4(1)	Pop left into ac1 
150:    ADD  3,4,3	Op + 
151:    LDA  2,0(3)	Copy result to return register 
152:     LD  3,-1(1)	Load return address 
153:     LD  1,0(1)	Adjust fp 
154:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
155:    LDC  2,0(6)	Set return value to 0 
156:     LD  3,-1(1)	Load return address 
157:     LD  1,0(1)	Adjust fp 
158:    JMP  7,0(3)	Return 
* END FUNCTION add
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION mul
* TOFF set beginning of frame: -4
159:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* RETURN 
160:     LD  3,-2(1)	Load variable x
161:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
162:     LD  3,-3(1)	Load variable y
* TOFF inc: -4
163:     LD  4,-4(1)	Pop left into ac1 
164:    MUL  3,4,3	Op * 
165:    LDA  2,0(3)	Copy result to return register 
166:     LD  3,-1(1)	Load return address 
167:     LD  1,0(1)	Adjust fp 
168:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
169:    LDC  2,0(6)	Set return value to 0 
170:     LD  3,-1(1)	Load return address 
171:     LD  1,0(1)	Adjust fp 
172:    JMP  7,0(3)	Return 
* END FUNCTION mul
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION caller
* TOFF set beginning of frame: -4
173:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
174:    LDC  3,666(6)	Load integer constant 
175:     ST  3,-5(1)	Store variable a
* EXPRESSION 
176:    LDC  3,777(6)	Load integer constant 
177:     ST  3,0(0)	Store variable g
* EXPRESSION 
* CALL sqr
178:     ST  1,-6(1)	Store fp in ghost frame for sqr
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
179:     LD  3,-2(1)	Load variable x
180:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end sqr
181:    LDA  1,-6(1)	Ghost frame becomes new active frame 
182:    LDA  3,1(7)	Return address in ac 
183:    JMP  7,-53(7)	CALL sqr
184:    LDA  3,0(2)	Save the result in ac 
* Call end sqr
* TOFF set before ghost frame: -6
185:     ST  3,-4(1)	Store variable z
* EXPRESSION 
* CALL output
186:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
187:     LD  3,-4(1)	Load variable z
188:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
189:    LDA  1,-6(1)	Ghost frame becomes new active frame 
190:    LDA  3,1(7)	Return address in ac 
191:    JMP  7,-186(7)	CALL output
192:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
193:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
194:    LDA  1,-6(1)	Ghost frame becomes new active frame 
195:    LDA  3,1(7)	Return address in ac 
196:    JMP  7,-163(7)	CALL outnl
197:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL sqr
198:     ST  1,-6(1)	Store fp in ghost frame for sqr
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
199:     LD  3,-3(1)	Load address of base of array y
200:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
201:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -8
202:     LD  4,-8(1)	Pop left into ac1 
203:    SUB  3,4,3	compute location from index 
204:     LD  3,0(3)	Load array element 
205:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end sqr
206:    LDA  1,-6(1)	Ghost frame becomes new active frame 
207:    LDA  3,1(7)	Return address in ac 
208:    JMP  7,-78(7)	CALL sqr
209:    LDA  3,0(2)	Save the result in ac 
* Call end sqr
* TOFF set before ghost frame: -6
210:     ST  3,-4(1)	Store variable z
* EXPRESSION 
* CALL output
211:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
212:     LD  3,-4(1)	Load variable z
213:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
214:    LDA  1,-6(1)	Ghost frame becomes new active frame 
215:    LDA  3,1(7)	Return address in ac 
216:    JMP  7,-211(7)	CALL output
217:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
218:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
219:    LDA  1,-6(1)	Ghost frame becomes new active frame 
220:    LDA  3,1(7)	Return address in ac 
221:    JMP  7,-188(7)	CALL outnl
222:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL sqr
223:     ST  1,-6(1)	Store fp in ghost frame for sqr
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
224:     LD  3,-5(1)	Load variable a
225:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end sqr
226:    LDA  1,-6(1)	Ghost frame becomes new active frame 
227:    LDA  3,1(7)	Return address in ac 
228:    JMP  7,-98(7)	CALL sqr
229:    LDA  3,0(2)	Save the result in ac 
* Call end sqr
* TOFF set before ghost frame: -6
230:     ST  3,-4(1)	Store variable z
* EXPRESSION 
* CALL output
231:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
232:     LD  3,-4(1)	Load variable z
233:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
234:    LDA  1,-6(1)	Ghost frame becomes new active frame 
235:    LDA  3,1(7)	Return address in ac 
236:    JMP  7,-231(7)	CALL output
237:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
238:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
239:    LDA  1,-6(1)	Ghost frame becomes new active frame 
240:    LDA  3,1(7)	Return address in ac 
241:    JMP  7,-208(7)	CALL outnl
242:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL sqr
243:     ST  1,-6(1)	Store fp in ghost frame for sqr
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
244:     LD  3,0(0)	Load variable g
245:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end sqr
246:    LDA  1,-6(1)	Ghost frame becomes new active frame 
247:    LDA  3,1(7)	Return address in ac 
248:    JMP  7,-118(7)	CALL sqr
249:    LDA  3,0(2)	Save the result in ac 
* Call end sqr
* TOFF set before ghost frame: -6
250:     ST  3,-4(1)	Store variable z
* EXPRESSION 
* CALL output
251:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
252:     LD  3,-4(1)	Load variable z
253:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
254:    LDA  1,-6(1)	Ghost frame becomes new active frame 
255:    LDA  3,1(7)	Return address in ac 
256:    JMP  7,-251(7)	CALL output
257:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
258:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
259:    LDA  1,-6(1)	Ghost frame becomes new active frame 
260:    LDA  3,1(7)	Return address in ac 
261:    JMP  7,-228(7)	CALL outnl
262:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
263:    LDC  2,0(6)	Set return value to 0 
264:     LD  3,-1(1)	Load return address 
265:     LD  1,0(1)	Adjust fp 
266:    JMP  7,0(3)	Return 
* END FUNCTION caller
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION swap
* TOFF set beginning of frame: -5
267:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
268:     LD  3,-2(1)	Load address of base of array x
269:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
270:     LD  3,-3(1)	Load variable z1
* TOFF inc: -6
271:     LD  4,-6(1)	Pop left into ac1 
272:    SUB  3,4,3	compute location from index 
273:     LD  3,0(3)	Load array element 
274:     ST  3,-5(1)	Store variable tmp
* EXPRESSION 
275:     LD  3,-3(1)	Load variable z1
276:     ST  3,-6(1)	Push index 
* TOFF dec: -7
277:     LD  3,-2(1)	Load address of base of array x
278:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
279:     LD  3,-4(1)	Load variable z2
* TOFF inc: -7
280:     LD  4,-7(1)	Pop left into ac1 
281:    SUB  3,4,3	compute location from index 
282:     LD  3,0(3)	Load array element 
* TOFF inc: -6
283:     LD  4,-6(1)	Pop index 
284:     LD  5,-2(1)	Load address of base of array x
285:    SUB  5,5,4	Compute offset of value 
286:     ST  3,0(5)	Store variable x
* EXPRESSION 
287:     LD  3,-4(1)	Load variable z2
288:     ST  3,-6(1)	Push index 
* TOFF dec: -7
289:     LD  3,-5(1)	Load variable tmp
* TOFF inc: -6
290:     LD  4,-6(1)	Pop index 
291:     LD  5,-2(1)	Load address of base of array x
292:    SUB  5,5,4	Compute offset of value 
293:     ST  3,0(5)	Store variable x
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
294:    LDC  2,0(6)	Set return value to 0 
295:     LD  3,-1(1)	Load return address 
296:     LD  1,0(1)	Adjust fp 
297:    JMP  7,0(3)	Return 
* END FUNCTION swap
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
298:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -26
* Init local symbol  r
299:    LDC  3,10(6)	init size of array r
300:     ST  3,-4(1)	save size of array r
* Init local symbol  s
301:    LDC  3,10(6)	init size of array s
302:     ST  3,-15(1)	save size of array s
* Compound Body 
* EXPRESSION 
303:    LDC  3,0(6)	Load integer constant 
304:     ST  3,-2(1)	Store variable p
* WHILE 
305:     LD  3,-2(1)	Load variable p
306:     ST  3,-26(1)	Push left side 
* TOFF dec: -27
307:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -26
308:     LD  4,-26(1)	Pop left into ac1 
309:    TLT  3,4,3	Op < 
310:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -26
* Compound Body 
* EXPRESSION 
312:     LD  3,-2(1)	Load variable p
313:     ST  3,-26(1)	Push index 
* TOFF dec: -27
314:     LD  3,-2(1)	Load variable p
* TOFF inc: -26
315:     LD  4,-26(1)	Pop index 
316:    LDA  5,-5(1)	Load address of base of array r
317:    SUB  5,5,4	Compute offset of value 
318:     ST  3,0(5)	Store variable r
* EXPRESSION 
319:     LD  3,-2(1)	load lhs variable p
320:    LDA  3,1(3)	increment value of p
321:     ST  3,-2(1)	Store variable p
* TOFF set recover: -26
* END COMPOUND 
322:    JMP  7,-18(7)	go to beginning of loop 
311:    JMP  7,11(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
323:    LDC  3,111(6)	Load integer constant 
324:     ST  3,-2(1)	Store variable p
* EXPRESSION 
325:    LDC  3,222(6)	Load integer constant 
326:     ST  3,-3(1)	Store variable q
* EXPRESSION 
327:    LDC  3,7(6)	Load integer constant 
328:     ST  3,-26(1)	Push index 
* TOFF dec: -27
329:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -26
330:     LD  4,-26(1)	Pop index 
331:    LDA  5,-5(1)	Load address of base of array r
332:    SUB  5,5,4	Compute offset of value 
333:     ST  3,0(5)	Store variable r
* EXPRESSION 
334:    LDC  3,7(6)	Load integer constant 
335:     ST  3,-26(1)	Push index 
* TOFF dec: -27
336:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -26
337:     LD  4,-26(1)	Pop index 
338:    LDA  5,-16(1)	Load address of base of array s
339:    SUB  5,5,4	Compute offset of value 
340:     ST  3,0(5)	Store variable s
* EXPRESSION 
* CALL showInt
341:     ST  1,-26(1)	Store fp in ghost frame for showInt
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
342:     LD  3,-2(1)	Load variable p
343:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end showInt
344:    LDA  1,-26(1)	Ghost frame becomes new active frame 
345:    LDA  3,1(7)	Return address in ac 
346:    JMP  7,-308(7)	CALL showInt
347:    LDA  3,0(2)	Save the result in ac 
* Call end showInt
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL showIntArray
348:     ST  1,-26(1)	Store fp in ghost frame for showIntArray
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
349:    LDA  3,-5(1)	Load address of base of array r
350:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param 2
351:    LDC  3,10(6)	Load integer constant 
352:     ST  3,-29(1)	Push parameter 
* TOFF parm dec: -30
* Param end showIntArray
353:    LDA  1,-26(1)	Ghost frame becomes new active frame 
354:    LDA  3,1(7)	Return address in ac 
355:    JMP  7,-300(7)	CALL showIntArray
356:    LDA  3,0(2)	Save the result in ac 
* Call end showIntArray
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL showBool
357:     ST  1,-26(1)	Store fp in ghost frame for showBool
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
* CALL truth
358:     ST  1,-28(1)	Store fp in ghost frame for truth
* TOFF dec room for fp: -29
* TOFF dec room for return ptr: -30
* Param end truth
359:    LDA  1,-28(1)	Ghost frame becomes new active frame 
360:    LDA  3,1(7)	Return address in ac 
361:    JMP  7,-251(7)	CALL truth
362:    LDA  3,0(2)	Save the result in ac 
* Call end truth
* TOFF set before ghost frame: -28
363:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end showBool
364:    LDA  1,-26(1)	Ghost frame becomes new active frame 
365:    LDA  3,1(7)	Return address in ac 
366:    JMP  7,-273(7)	CALL showBool
367:    LDA  3,0(2)	Save the result in ac 
* Call end showBool
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL output
368:     ST  1,-26(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
* CALL showInt
369:     ST  1,-28(1)	Store fp in ghost frame for showInt
* TOFF dec room for fp: -29
* TOFF dec room for return ptr: -30
* Param 1
370:     LD  3,-2(1)	Load variable p
371:     ST  3,-30(1)	Push parameter 
* TOFF parm dec: -31
* Param end showInt
372:    LDA  1,-28(1)	Ghost frame becomes new active frame 
373:    LDA  3,1(7)	Return address in ac 
374:    JMP  7,-336(7)	CALL showInt
375:    LDA  3,0(2)	Save the result in ac 
* Call end showInt
* TOFF set before ghost frame: -28
376:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end output
377:    LDA  1,-26(1)	Ghost frame becomes new active frame 
378:    LDA  3,1(7)	Return address in ac 
379:    JMP  7,-374(7)	CALL output
380:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL output
381:     ST  1,-26(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
* CALL showBool
382:     ST  1,-28(1)	Store fp in ghost frame for showBool
* TOFF dec room for fp: -29
* TOFF dec room for return ptr: -30
* Param 1
* CALL truth
383:     ST  1,-30(1)	Store fp in ghost frame for truth
* TOFF dec room for fp: -31
* TOFF dec room for return ptr: -32
* Param end truth
384:    LDA  1,-30(1)	Ghost frame becomes new active frame 
385:    LDA  3,1(7)	Return address in ac 
386:    JMP  7,-276(7)	CALL truth
387:    LDA  3,0(2)	Save the result in ac 
* Call end truth
* TOFF set before ghost frame: -30
388:     ST  3,-30(1)	Push parameter 
* TOFF parm dec: -31
* Param end showBool
389:    LDA  1,-28(1)	Ghost frame becomes new active frame 
390:    LDA  3,1(7)	Return address in ac 
391:    JMP  7,-298(7)	CALL showBool
392:    LDA  3,0(2)	Save the result in ac 
* Call end showBool
* TOFF set before ghost frame: -28
393:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end output
394:    LDA  1,-26(1)	Ghost frame becomes new active frame 
395:    LDA  3,1(7)	Return address in ac 
396:    JMP  7,-391(7)	CALL output
397:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL caller
398:     ST  1,-26(1)	Store fp in ghost frame for caller
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
399:     LD  3,-2(1)	Load variable p
400:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param 2
401:    LDA  3,-5(1)	Load address of base of array r
402:     ST  3,-29(1)	Push parameter 
* TOFF parm dec: -30
* Param end caller
403:    LDA  1,-26(1)	Ghost frame becomes new active frame 
404:    LDA  3,1(7)	Return address in ac 
405:    JMP  7,-233(7)	CALL caller
406:    LDA  3,0(2)	Save the result in ac 
* Call end caller
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL output
407:     ST  1,-26(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
* CALL add
408:     ST  1,-28(1)	Store fp in ghost frame for add
* TOFF dec room for fp: -29
* TOFF dec room for return ptr: -30
* Param 1
* CALL add
409:     ST  1,-30(1)	Store fp in ghost frame for add
* TOFF dec room for fp: -31
* TOFF dec room for return ptr: -32
* Param 1
410:     LD  3,-2(1)	Load variable p
411:     ST  3,-32(1)	Push parameter 
* TOFF parm dec: -33
* Param 2
412:     LD  3,-3(1)	Load variable q
413:     ST  3,-33(1)	Push parameter 
* TOFF parm dec: -34
* Param end add
414:    LDA  1,-30(1)	Ghost frame becomes new active frame 
415:    LDA  3,1(7)	Return address in ac 
416:    JMP  7,-272(7)	CALL add
417:    LDA  3,0(2)	Save the result in ac 
* Call end add
* TOFF set before ghost frame: -30
418:     ST  3,-30(1)	Push parameter 
* TOFF parm dec: -31
* Param 2
* CALL mul
419:     ST  1,-31(1)	Store fp in ghost frame for mul
* TOFF dec room for fp: -32
* TOFF dec room for return ptr: -33
* Param 1
420:     LD  3,-2(1)	Load variable p
421:     ST  3,-33(1)	Push parameter 
* TOFF parm dec: -34
* Param 2
422:     LD  3,-3(1)	Load variable q
423:     ST  3,-34(1)	Push parameter 
* TOFF parm dec: -35
* Param end mul
424:    LDA  1,-31(1)	Ghost frame becomes new active frame 
425:    LDA  3,1(7)	Return address in ac 
426:    JMP  7,-268(7)	CALL mul
427:    LDA  3,0(2)	Save the result in ac 
* Call end mul
* TOFF set before ghost frame: -31
428:     ST  3,-31(1)	Push parameter 
* TOFF parm dec: -32
* Param end add
429:    LDA  1,-28(1)	Ghost frame becomes new active frame 
430:    LDA  3,1(7)	Return address in ac 
431:    JMP  7,-287(7)	CALL add
432:    LDA  3,0(2)	Save the result in ac 
* Call end add
* TOFF set before ghost frame: -28
433:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end output
434:    LDA  1,-26(1)	Ghost frame becomes new active frame 
435:    LDA  3,1(7)	Return address in ac 
436:    JMP  7,-431(7)	CALL output
437:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL outnl
438:     ST  1,-26(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param end outnl
439:    LDA  1,-26(1)	Ghost frame becomes new active frame 
440:    LDA  3,1(7)	Return address in ac 
441:    JMP  7,-408(7)	CALL outnl
442:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -26
* EXPRESSION 
443:    LDC  3,9(6)	Load integer constant 
444:     ST  3,-26(1)	Push index 
* TOFF dec: -27
445:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -26
446:     LD  4,-26(1)	Pop index 
447:    LDA  5,-5(1)	Load address of base of array r
448:    SUB  5,5,4	Compute offset of value 
449:     ST  3,0(5)	Store variable r
* EXPRESSION 
* CALL swap
450:     ST  1,-26(1)	Store fp in ghost frame for swap
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
451:    LDA  3,-5(1)	Load address of base of array r
452:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param 2
453:    LDC  3,7(6)	Load integer constant 
454:     ST  3,-29(1)	Push parameter 
* TOFF parm dec: -30
* Param 3
455:    LDC  3,9(6)	Load integer constant 
456:     ST  3,-30(1)	Push parameter 
* TOFF parm dec: -31
* Param end swap
457:    LDA  1,-26(1)	Ghost frame becomes new active frame 
458:    LDA  3,1(7)	Return address in ac 
459:    JMP  7,-193(7)	CALL swap
460:    LDA  3,0(2)	Save the result in ac 
* Call end swap
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL output
461:     ST  1,-26(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
462:    LDA  3,-5(1)	Load address of base of array r
463:     ST  3,-28(1)	Push left side 
* TOFF dec: -29
464:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -28
465:     LD  4,-28(1)	Pop left into ac1 
466:    SUB  3,4,3	compute location from index 
467:     LD  3,0(3)	Load array element 
468:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end output
469:    LDA  1,-26(1)	Ghost frame becomes new active frame 
470:    LDA  3,1(7)	Return address in ac 
471:    JMP  7,-466(7)	CALL output
472:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL outnl
473:     ST  1,-26(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param end outnl
474:    LDA  1,-26(1)	Ghost frame becomes new active frame 
475:    LDA  3,1(7)	Return address in ac 
476:    JMP  7,-443(7)	CALL outnl
477:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL output
478:     ST  1,-26(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
479:    LDC  3,2(6)	Load integer constant 
480:     ST  3,-28(1)	Push left side 
* TOFF dec: -29
* CALL add
481:     ST  1,-29(1)	Store fp in ghost frame for add
* TOFF dec room for fp: -30
* TOFF dec room for return ptr: -31
* Param 1
* CALL add
482:     ST  1,-31(1)	Store fp in ghost frame for add
* TOFF dec room for fp: -32
* TOFF dec room for return ptr: -33
* Param 1
483:    LDC  3,3(6)	Load integer constant 
484:     ST  3,-33(1)	Push left side 
* TOFF dec: -34
485:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -33
486:     LD  4,-33(1)	Pop left into ac1 
487:    MUL  3,4,3	Op * 
488:     ST  3,-33(1)	Push parameter 
* TOFF parm dec: -34
* Param 2
489:    LDC  3,5(6)	Load integer constant 
490:     ST  3,-34(1)	Push left side 
* TOFF dec: -35
491:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -34
492:     LD  4,-34(1)	Pop left into ac1 
493:    MUL  3,4,3	Op * 
494:     ST  3,-34(1)	Push parameter 
* TOFF parm dec: -35
* Param end add
495:    LDA  1,-31(1)	Ghost frame becomes new active frame 
496:    LDA  3,1(7)	Return address in ac 
497:    JMP  7,-353(7)	CALL add
498:    LDA  3,0(2)	Save the result in ac 
* Call end add
* TOFF set before ghost frame: -31
499:     ST  3,-31(1)	Push left side 
* TOFF dec: -32
500:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -31
501:     LD  4,-31(1)	Pop left into ac1 
502:    MUL  3,4,3	Op * 
503:     ST  3,-31(1)	Push parameter 
* TOFF parm dec: -32
* Param 2
* CALL add
504:     ST  1,-32(1)	Store fp in ghost frame for add
* TOFF dec room for fp: -33
* TOFF dec room for return ptr: -34
* Param 1
505:    LDC  3,9(6)	Load integer constant 
506:     ST  3,-34(1)	Push left side 
* TOFF dec: -35
507:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -34
508:     LD  4,-34(1)	Pop left into ac1 
509:    MUL  3,4,3	Op * 
510:     ST  3,-34(1)	Push parameter 
* TOFF parm dec: -35
* Param 2
511:    LDC  3,11(6)	Load integer constant 
512:     ST  3,-35(1)	Push left side 
* TOFF dec: -36
513:    LDC  3,12(6)	Load integer constant 
* TOFF inc: -35
514:     LD  4,-35(1)	Pop left into ac1 
515:    MUL  3,4,3	Op * 
516:     ST  3,-35(1)	Push parameter 
* TOFF parm dec: -36
* Param end add
517:    LDA  1,-32(1)	Ghost frame becomes new active frame 
518:    LDA  3,1(7)	Return address in ac 
519:    JMP  7,-375(7)	CALL add
520:    LDA  3,0(2)	Save the result in ac 
* Call end add
* TOFF set before ghost frame: -32
521:     ST  3,-32(1)	Push left side 
* TOFF dec: -33
522:    LDC  3,13(6)	Load integer constant 
* TOFF inc: -32
523:     LD  4,-32(1)	Pop left into ac1 
524:    MUL  3,4,3	Op * 
525:     ST  3,-32(1)	Push parameter 
* TOFF parm dec: -33
* Param end add
526:    LDA  1,-29(1)	Ghost frame becomes new active frame 
527:    LDA  3,1(7)	Return address in ac 
528:    JMP  7,-384(7)	CALL add
529:    LDA  3,0(2)	Save the result in ac 
* Call end add
* TOFF set before ghost frame: -29
* TOFF inc: -28
530:     LD  4,-28(1)	Pop left into ac1 
531:    MUL  3,4,3	Op * 
532:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end output
533:    LDA  1,-26(1)	Ghost frame becomes new active frame 
534:    LDA  3,1(7)	Return address in ac 
535:    JMP  7,-530(7)	CALL output
536:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL outnl
537:     ST  1,-26(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param end outnl
538:    LDA  1,-26(1)	Ghost frame becomes new active frame 
539:    LDA  3,1(7)	Return address in ac 
540:    JMP  7,-507(7)	CALL outnl
541:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -26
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
546:    LDA  1,-1(0)	set first frame at end of globals 
547:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
548:    LDA  3,1(7)	Return address in ac 
549:    JMP  7,-252(7)	Jump to main 
550:   HALT  0,0,0	DONE! 
* END INIT 
