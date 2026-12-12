* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  call.c-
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
* EXPRESSION 
* CALL outnl
 59:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
 60:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 61:    LDA  3,1(7)	Return address in ac 
 62:    JMP  7,-29(7)	CALL outnl
 63:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 64:    LDC  2,0(6)	Set return value to 0 
 65:     LD  3,-1(1)	Load return address 
 66:     LD  1,0(1)	Adjust fp 
 67:    JMP  7,0(3)	Return 
* END FUNCTION showIntArray
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION showBool
* TOFF set beginning of frame: -3
 68:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL outputb
 69:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 70:     LD  3,-2(1)	Load variable x
 71:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
 72:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 73:    LDA  3,1(7)	Return address in ac 
 74:    JMP  7,-58(7)	CALL outputb
 75:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
 76:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
 77:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 78:    LDA  3,1(7)	Return address in ac 
 79:    JMP  7,-46(7)	CALL outnl
 80:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 81:    LDC  2,0(6)	Set return value to 0 
 82:     LD  3,-1(1)	Load return address 
 83:     LD  1,0(1)	Adjust fp 
 84:    JMP  7,0(3)	Return 
* END FUNCTION showBool
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION truth
* TOFF set beginning of frame: -2
 85:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* RETURN 
 86:    LDC  3,1(6)	Load Boolean constant 
 87:    LDA  2,0(3)	Copy result to return register 
 88:     LD  3,-1(1)	Load return address 
 89:     LD  1,0(1)	Adjust fp 
 90:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 91:    LDC  2,0(6)	Set return value to 0 
 92:     LD  3,-1(1)	Load return address 
 93:     LD  1,0(1)	Adjust fp 
 94:    JMP  7,0(3)	Return 
* END FUNCTION truth
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION magic
* TOFF set beginning of frame: -2
 95:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* RETURN 
 96:    LDC  3,666(6)	Load integer constant 
 97:    LDA  2,0(3)	Copy result to return register 
 98:     LD  3,-1(1)	Load return address 
 99:     LD  1,0(1)	Adjust fp 
100:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
101:    LDC  2,0(6)	Set return value to 0 
102:     LD  3,-1(1)	Load return address 
103:     LD  1,0(1)	Adjust fp 
104:    JMP  7,0(3)	Return 
* END FUNCTION magic
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION sqr
* TOFF set beginning of frame: -3
105:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* RETURN 
106:     LD  3,-2(1)	Load variable x
107:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
108:     LD  3,-2(1)	Load variable x
* TOFF inc: -3
109:     LD  4,-3(1)	Pop left into ac1 
110:    MUL  3,4,3	Op * 
111:    LDA  2,0(3)	Copy result to return register 
112:     LD  3,-1(1)	Load return address 
113:     LD  1,0(1)	Adjust fp 
114:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
115:    LDC  2,0(6)	Set return value to 0 
116:     LD  3,-1(1)	Load return address 
117:     LD  1,0(1)	Adjust fp 
118:    JMP  7,0(3)	Return 
* END FUNCTION sqr
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION add
* TOFF set beginning of frame: -4
119:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* RETURN 
120:     LD  3,-2(1)	Load variable x
121:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
122:     LD  3,-3(1)	Load variable y
* TOFF inc: -4
123:     LD  4,-4(1)	Pop left into ac1 
124:    ADD  3,4,3	Op + 
125:    LDA  2,0(3)	Copy result to return register 
126:     LD  3,-1(1)	Load return address 
127:     LD  1,0(1)	Adjust fp 
128:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
129:    LDC  2,0(6)	Set return value to 0 
130:     LD  3,-1(1)	Load return address 
131:     LD  1,0(1)	Adjust fp 
132:    JMP  7,0(3)	Return 
* END FUNCTION add
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION mul
* TOFF set beginning of frame: -4
133:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* RETURN 
134:     LD  3,-2(1)	Load variable x
135:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
136:     LD  3,-3(1)	Load variable y
* TOFF inc: -4
137:     LD  4,-4(1)	Pop left into ac1 
138:    MUL  3,4,3	Op * 
139:    LDA  2,0(3)	Copy result to return register 
140:     LD  3,-1(1)	Load return address 
141:     LD  1,0(1)	Adjust fp 
142:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
143:    LDC  2,0(6)	Set return value to 0 
144:     LD  3,-1(1)	Load return address 
145:     LD  1,0(1)	Adjust fp 
146:    JMP  7,0(3)	Return 
* END FUNCTION mul
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION caller
* TOFF set beginning of frame: -4
147:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
148:    LDC  3,666(6)	Load integer constant 
149:     ST  3,-5(1)	Store variable a
* EXPRESSION 
150:    LDC  3,777(6)	Load integer constant 
151:     ST  3,0(0)	Store variable g
* EXPRESSION 
* CALL sqr
152:     ST  1,-6(1)	Store fp in ghost frame for sqr
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
153:     LD  3,-2(1)	Load variable x
154:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end sqr
155:    LDA  1,-6(1)	Ghost frame becomes new active frame 
156:    LDA  3,1(7)	Return address in ac 
157:    JMP  7,-53(7)	CALL sqr
158:    LDA  3,0(2)	Save the result in ac 
* Call end sqr
* TOFF set before ghost frame: -6
159:     ST  3,-4(1)	Store variable z
* EXPRESSION 
* CALL output
160:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
161:     LD  3,-4(1)	Load variable z
162:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
163:    LDA  1,-6(1)	Ghost frame becomes new active frame 
164:    LDA  3,1(7)	Return address in ac 
165:    JMP  7,-160(7)	CALL output
166:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
167:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
168:    LDA  1,-6(1)	Ghost frame becomes new active frame 
169:    LDA  3,1(7)	Return address in ac 
170:    JMP  7,-137(7)	CALL outnl
171:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL sqr
172:     ST  1,-6(1)	Store fp in ghost frame for sqr
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
173:     LD  3,-3(1)	Load address of base of array y
174:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
175:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -8
176:     LD  4,-8(1)	Pop left into ac1 
177:    SUB  3,4,3	compute location from index 
178:     LD  3,0(3)	Load array element 
179:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end sqr
180:    LDA  1,-6(1)	Ghost frame becomes new active frame 
181:    LDA  3,1(7)	Return address in ac 
182:    JMP  7,-78(7)	CALL sqr
183:    LDA  3,0(2)	Save the result in ac 
* Call end sqr
* TOFF set before ghost frame: -6
184:     ST  3,-4(1)	Store variable z
* EXPRESSION 
* CALL output
185:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
186:     LD  3,-4(1)	Load variable z
187:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
188:    LDA  1,-6(1)	Ghost frame becomes new active frame 
189:    LDA  3,1(7)	Return address in ac 
190:    JMP  7,-185(7)	CALL output
191:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
192:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
193:    LDA  1,-6(1)	Ghost frame becomes new active frame 
194:    LDA  3,1(7)	Return address in ac 
195:    JMP  7,-162(7)	CALL outnl
196:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL sqr
197:     ST  1,-6(1)	Store fp in ghost frame for sqr
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
198:     LD  3,-5(1)	Load variable a
199:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end sqr
200:    LDA  1,-6(1)	Ghost frame becomes new active frame 
201:    LDA  3,1(7)	Return address in ac 
202:    JMP  7,-98(7)	CALL sqr
203:    LDA  3,0(2)	Save the result in ac 
* Call end sqr
* TOFF set before ghost frame: -6
204:     ST  3,-4(1)	Store variable z
* EXPRESSION 
* CALL output
205:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
206:     LD  3,-4(1)	Load variable z
207:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
208:    LDA  1,-6(1)	Ghost frame becomes new active frame 
209:    LDA  3,1(7)	Return address in ac 
210:    JMP  7,-205(7)	CALL output
211:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
212:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
213:    LDA  1,-6(1)	Ghost frame becomes new active frame 
214:    LDA  3,1(7)	Return address in ac 
215:    JMP  7,-182(7)	CALL outnl
216:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL sqr
217:     ST  1,-6(1)	Store fp in ghost frame for sqr
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
218:     LD  3,0(0)	Load variable g
219:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end sqr
220:    LDA  1,-6(1)	Ghost frame becomes new active frame 
221:    LDA  3,1(7)	Return address in ac 
222:    JMP  7,-118(7)	CALL sqr
223:    LDA  3,0(2)	Save the result in ac 
* Call end sqr
* TOFF set before ghost frame: -6
224:     ST  3,-4(1)	Store variable z
* EXPRESSION 
* CALL output
225:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
226:     LD  3,-4(1)	Load variable z
227:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
228:    LDA  1,-6(1)	Ghost frame becomes new active frame 
229:    LDA  3,1(7)	Return address in ac 
230:    JMP  7,-225(7)	CALL output
231:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
232:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
233:    LDA  1,-6(1)	Ghost frame becomes new active frame 
234:    LDA  3,1(7)	Return address in ac 
235:    JMP  7,-202(7)	CALL outnl
236:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
237:    LDC  2,0(6)	Set return value to 0 
238:     LD  3,-1(1)	Load return address 
239:     LD  1,0(1)	Adjust fp 
240:    JMP  7,0(3)	Return 
* END FUNCTION caller
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION swap
* TOFF set beginning of frame: -5
241:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
242:     LD  3,-2(1)	Load address of base of array x
243:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
244:     LD  3,-3(1)	Load variable z1
* TOFF inc: -6
245:     LD  4,-6(1)	Pop left into ac1 
246:    SUB  3,4,3	compute location from index 
247:     LD  3,0(3)	Load array element 
248:     ST  3,-5(1)	Store variable tmp
* EXPRESSION 
249:     LD  3,-3(1)	Load variable z1
250:     ST  3,-6(1)	Push index 
* TOFF dec: -7
251:     LD  3,-2(1)	Load address of base of array x
252:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
253:     LD  3,-4(1)	Load variable z2
* TOFF inc: -7
254:     LD  4,-7(1)	Pop left into ac1 
255:    SUB  3,4,3	compute location from index 
256:     LD  3,0(3)	Load array element 
* TOFF inc: -6
257:     LD  4,-6(1)	Pop index 
258:     LD  5,-2(1)	Load address of base of array x
259:    SUB  5,5,4	Compute offset of value 
260:     ST  3,0(5)	Store variable x
* EXPRESSION 
261:     LD  3,-4(1)	Load variable z2
262:     ST  3,-6(1)	Push index 
* TOFF dec: -7
263:     LD  3,-5(1)	Load variable tmp
* TOFF inc: -6
264:     LD  4,-6(1)	Pop index 
265:     LD  5,-2(1)	Load address of base of array x
266:    SUB  5,5,4	Compute offset of value 
267:     ST  3,0(5)	Store variable x
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
268:    LDC  2,0(6)	Set return value to 0 
269:     LD  3,-1(1)	Load return address 
270:     LD  1,0(1)	Adjust fp 
271:    JMP  7,0(3)	Return 
* END FUNCTION swap
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
272:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -26
* Init local symbol  r
273:    LDC  3,10(6)	init size of array r
274:     ST  3,-4(1)	save size of array r
* Init local symbol  s
275:    LDC  3,10(6)	init size of array s
276:     ST  3,-15(1)	save size of array s
* Compound Body 
* EXPRESSION 
277:    LDC  3,0(6)	Load integer constant 
278:     ST  3,-2(1)	Store variable p
* EXPRESSION 
279:    LDC  3,111(6)	Load integer constant 
280:     ST  3,-2(1)	Store variable p
* EXPRESSION 
281:    LDC  3,222(6)	Load integer constant 
282:     ST  3,-3(1)	Store variable q
* EXPRESSION 
283:    LDC  3,7(6)	Load integer constant 
284:     ST  3,-26(1)	Push index 
* TOFF dec: -27
285:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -26
286:     LD  4,-26(1)	Pop index 
287:    LDA  5,-5(1)	Load address of base of array r
288:    SUB  5,5,4	Compute offset of value 
289:     ST  3,0(5)	Store variable r
* EXPRESSION 
290:    LDC  3,7(6)	Load integer constant 
291:     ST  3,-26(1)	Push index 
* TOFF dec: -27
292:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -26
293:     LD  4,-26(1)	Pop index 
294:    LDA  5,-16(1)	Load address of base of array s
295:    SUB  5,5,4	Compute offset of value 
296:     ST  3,0(5)	Store variable s
* EXPRESSION 
* CALL showInt
297:     ST  1,-26(1)	Store fp in ghost frame for showInt
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
298:     LD  3,-2(1)	Load variable p
299:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end showInt
300:    LDA  1,-26(1)	Ghost frame becomes new active frame 
301:    LDA  3,1(7)	Return address in ac 
302:    JMP  7,-264(7)	CALL showInt
303:    LDA  3,0(2)	Save the result in ac 
* Call end showInt
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL showIntArray
304:     ST  1,-26(1)	Store fp in ghost frame for showIntArray
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
305:    LDA  3,-5(1)	Load address of base of array r
306:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param 2
307:    LDC  3,10(6)	Load integer constant 
308:     ST  3,-29(1)	Push parameter 
* TOFF parm dec: -30
* Param end showIntArray
309:    LDA  1,-26(1)	Ghost frame becomes new active frame 
310:    LDA  3,1(7)	Return address in ac 
311:    JMP  7,-256(7)	CALL showIntArray
312:    LDA  3,0(2)	Save the result in ac 
* Call end showIntArray
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL showBool
313:     ST  1,-26(1)	Store fp in ghost frame for showBool
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
* CALL truth
314:     ST  1,-28(1)	Store fp in ghost frame for truth
* TOFF dec room for fp: -29
* TOFF dec room for return ptr: -30
* Param end truth
315:    LDA  1,-28(1)	Ghost frame becomes new active frame 
316:    LDA  3,1(7)	Return address in ac 
317:    JMP  7,-233(7)	CALL truth
318:    LDA  3,0(2)	Save the result in ac 
* Call end truth
* TOFF set before ghost frame: -28
319:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end showBool
320:    LDA  1,-26(1)	Ghost frame becomes new active frame 
321:    LDA  3,1(7)	Return address in ac 
322:    JMP  7,-255(7)	CALL showBool
323:    LDA  3,0(2)	Save the result in ac 
* Call end showBool
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL output
324:     ST  1,-26(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
* CALL showInt
325:     ST  1,-28(1)	Store fp in ghost frame for showInt
* TOFF dec room for fp: -29
* TOFF dec room for return ptr: -30
* Param 1
326:     LD  3,-2(1)	Load variable p
327:     ST  3,-30(1)	Push parameter 
* TOFF parm dec: -31
* Param end showInt
328:    LDA  1,-28(1)	Ghost frame becomes new active frame 
329:    LDA  3,1(7)	Return address in ac 
330:    JMP  7,-292(7)	CALL showInt
331:    LDA  3,0(2)	Save the result in ac 
* Call end showInt
* TOFF set before ghost frame: -28
332:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end output
333:    LDA  1,-26(1)	Ghost frame becomes new active frame 
334:    LDA  3,1(7)	Return address in ac 
335:    JMP  7,-330(7)	CALL output
336:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL output
337:     ST  1,-26(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
* CALL showBool
338:     ST  1,-28(1)	Store fp in ghost frame for showBool
* TOFF dec room for fp: -29
* TOFF dec room for return ptr: -30
* Param 1
* CALL truth
339:     ST  1,-30(1)	Store fp in ghost frame for truth
* TOFF dec room for fp: -31
* TOFF dec room for return ptr: -32
* Param end truth
340:    LDA  1,-30(1)	Ghost frame becomes new active frame 
341:    LDA  3,1(7)	Return address in ac 
342:    JMP  7,-258(7)	CALL truth
343:    LDA  3,0(2)	Save the result in ac 
* Call end truth
* TOFF set before ghost frame: -30
344:     ST  3,-30(1)	Push parameter 
* TOFF parm dec: -31
* Param end showBool
345:    LDA  1,-28(1)	Ghost frame becomes new active frame 
346:    LDA  3,1(7)	Return address in ac 
347:    JMP  7,-280(7)	CALL showBool
348:    LDA  3,0(2)	Save the result in ac 
* Call end showBool
* TOFF set before ghost frame: -28
349:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end output
350:    LDA  1,-26(1)	Ghost frame becomes new active frame 
351:    LDA  3,1(7)	Return address in ac 
352:    JMP  7,-347(7)	CALL output
353:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL caller
354:     ST  1,-26(1)	Store fp in ghost frame for caller
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
355:     LD  3,-2(1)	Load variable p
356:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param 2
357:    LDA  3,-5(1)	Load address of base of array r
358:     ST  3,-29(1)	Push parameter 
* TOFF parm dec: -30
* Param end caller
359:    LDA  1,-26(1)	Ghost frame becomes new active frame 
360:    LDA  3,1(7)	Return address in ac 
361:    JMP  7,-215(7)	CALL caller
362:    LDA  3,0(2)	Save the result in ac 
* Call end caller
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL output
363:     ST  1,-26(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
* CALL add
364:     ST  1,-28(1)	Store fp in ghost frame for add
* TOFF dec room for fp: -29
* TOFF dec room for return ptr: -30
* Param 1
* CALL add
365:     ST  1,-30(1)	Store fp in ghost frame for add
* TOFF dec room for fp: -31
* TOFF dec room for return ptr: -32
* Param 1
366:     LD  3,-2(1)	Load variable p
367:     ST  3,-32(1)	Push parameter 
* TOFF parm dec: -33
* Param 2
368:     LD  3,-3(1)	Load variable q
369:     ST  3,-33(1)	Push parameter 
* TOFF parm dec: -34
* Param end add
370:    LDA  1,-30(1)	Ghost frame becomes new active frame 
371:    LDA  3,1(7)	Return address in ac 
372:    JMP  7,-254(7)	CALL add
373:    LDA  3,0(2)	Save the result in ac 
* Call end add
* TOFF set before ghost frame: -30
374:     ST  3,-30(1)	Push parameter 
* TOFF parm dec: -31
* Param 2
* CALL mul
375:     ST  1,-31(1)	Store fp in ghost frame for mul
* TOFF dec room for fp: -32
* TOFF dec room for return ptr: -33
* Param 1
376:     LD  3,-2(1)	Load variable p
377:     ST  3,-33(1)	Push parameter 
* TOFF parm dec: -34
* Param 2
378:     LD  3,-3(1)	Load variable q
379:     ST  3,-34(1)	Push parameter 
* TOFF parm dec: -35
* Param end mul
380:    LDA  1,-31(1)	Ghost frame becomes new active frame 
381:    LDA  3,1(7)	Return address in ac 
382:    JMP  7,-250(7)	CALL mul
383:    LDA  3,0(2)	Save the result in ac 
* Call end mul
* TOFF set before ghost frame: -31
384:     ST  3,-31(1)	Push parameter 
* TOFF parm dec: -32
* Param end add
385:    LDA  1,-28(1)	Ghost frame becomes new active frame 
386:    LDA  3,1(7)	Return address in ac 
387:    JMP  7,-269(7)	CALL add
388:    LDA  3,0(2)	Save the result in ac 
* Call end add
* TOFF set before ghost frame: -28
389:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end output
390:    LDA  1,-26(1)	Ghost frame becomes new active frame 
391:    LDA  3,1(7)	Return address in ac 
392:    JMP  7,-387(7)	CALL output
393:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL outnl
394:     ST  1,-26(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param end outnl
395:    LDA  1,-26(1)	Ghost frame becomes new active frame 
396:    LDA  3,1(7)	Return address in ac 
397:    JMP  7,-364(7)	CALL outnl
398:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -26
* EXPRESSION 
399:    LDC  3,9(6)	Load integer constant 
400:     ST  3,-26(1)	Push index 
* TOFF dec: -27
401:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -26
402:     LD  4,-26(1)	Pop index 
403:    LDA  5,-5(1)	Load address of base of array r
404:    SUB  5,5,4	Compute offset of value 
405:     ST  3,0(5)	Store variable r
* EXPRESSION 
* CALL swap
406:     ST  1,-26(1)	Store fp in ghost frame for swap
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
407:    LDA  3,-5(1)	Load address of base of array r
408:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param 2
409:    LDC  3,7(6)	Load integer constant 
410:     ST  3,-29(1)	Push parameter 
* TOFF parm dec: -30
* Param 3
411:    LDC  3,9(6)	Load integer constant 
412:     ST  3,-30(1)	Push parameter 
* TOFF parm dec: -31
* Param end swap
413:    LDA  1,-26(1)	Ghost frame becomes new active frame 
414:    LDA  3,1(7)	Return address in ac 
415:    JMP  7,-175(7)	CALL swap
416:    LDA  3,0(2)	Save the result in ac 
* Call end swap
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL output
417:     ST  1,-26(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
418:    LDA  3,-5(1)	Load address of base of array r
419:     ST  3,-28(1)	Push left side 
* TOFF dec: -29
420:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -28
421:     LD  4,-28(1)	Pop left into ac1 
422:    SUB  3,4,3	compute location from index 
423:     LD  3,0(3)	Load array element 
424:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end output
425:    LDA  1,-26(1)	Ghost frame becomes new active frame 
426:    LDA  3,1(7)	Return address in ac 
427:    JMP  7,-422(7)	CALL output
428:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL outnl
429:     ST  1,-26(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param end outnl
430:    LDA  1,-26(1)	Ghost frame becomes new active frame 
431:    LDA  3,1(7)	Return address in ac 
432:    JMP  7,-399(7)	CALL outnl
433:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL output
434:     ST  1,-26(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
435:    LDC  3,2(6)	Load integer constant 
436:     ST  3,-28(1)	Push left side 
* TOFF dec: -29
* CALL add
437:     ST  1,-29(1)	Store fp in ghost frame for add
* TOFF dec room for fp: -30
* TOFF dec room for return ptr: -31
* Param 1
* CALL add
438:     ST  1,-31(1)	Store fp in ghost frame for add
* TOFF dec room for fp: -32
* TOFF dec room for return ptr: -33
* Param 1
439:    LDC  3,3(6)	Load integer constant 
440:     ST  3,-33(1)	Push left side 
* TOFF dec: -34
441:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -33
442:     LD  4,-33(1)	Pop left into ac1 
443:    MUL  3,4,3	Op * 
444:     ST  3,-33(1)	Push parameter 
* TOFF parm dec: -34
* Param 2
445:    LDC  3,5(6)	Load integer constant 
446:     ST  3,-34(1)	Push left side 
* TOFF dec: -35
447:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -34
448:     LD  4,-34(1)	Pop left into ac1 
449:    MUL  3,4,3	Op * 
450:     ST  3,-34(1)	Push parameter 
* TOFF parm dec: -35
* Param end add
451:    LDA  1,-31(1)	Ghost frame becomes new active frame 
452:    LDA  3,1(7)	Return address in ac 
453:    JMP  7,-335(7)	CALL add
454:    LDA  3,0(2)	Save the result in ac 
* Call end add
* TOFF set before ghost frame: -31
455:     ST  3,-31(1)	Push left side 
* TOFF dec: -32
456:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -31
457:     LD  4,-31(1)	Pop left into ac1 
458:    MUL  3,4,3	Op * 
459:     ST  3,-31(1)	Push parameter 
* TOFF parm dec: -32
* Param 2
* CALL add
460:     ST  1,-32(1)	Store fp in ghost frame for add
* TOFF dec room for fp: -33
* TOFF dec room for return ptr: -34
* Param 1
461:    LDC  3,9(6)	Load integer constant 
462:     ST  3,-34(1)	Push left side 
* TOFF dec: -35
463:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -34
464:     LD  4,-34(1)	Pop left into ac1 
465:    MUL  3,4,3	Op * 
466:     ST  3,-34(1)	Push parameter 
* TOFF parm dec: -35
* Param 2
467:    LDC  3,11(6)	Load integer constant 
468:     ST  3,-35(1)	Push left side 
* TOFF dec: -36
469:    LDC  3,12(6)	Load integer constant 
* TOFF inc: -35
470:     LD  4,-35(1)	Pop left into ac1 
471:    MUL  3,4,3	Op * 
472:     ST  3,-35(1)	Push parameter 
* TOFF parm dec: -36
* Param end add
473:    LDA  1,-32(1)	Ghost frame becomes new active frame 
474:    LDA  3,1(7)	Return address in ac 
475:    JMP  7,-357(7)	CALL add
476:    LDA  3,0(2)	Save the result in ac 
* Call end add
* TOFF set before ghost frame: -32
477:     ST  3,-32(1)	Push left side 
* TOFF dec: -33
478:    LDC  3,13(6)	Load integer constant 
* TOFF inc: -32
479:     LD  4,-32(1)	Pop left into ac1 
480:    MUL  3,4,3	Op * 
481:     ST  3,-32(1)	Push parameter 
* TOFF parm dec: -33
* Param end add
482:    LDA  1,-29(1)	Ghost frame becomes new active frame 
483:    LDA  3,1(7)	Return address in ac 
484:    JMP  7,-366(7)	CALL add
485:    LDA  3,0(2)	Save the result in ac 
* Call end add
* TOFF set before ghost frame: -29
* TOFF inc: -28
486:     LD  4,-28(1)	Pop left into ac1 
487:    MUL  3,4,3	Op * 
488:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param end output
489:    LDA  1,-26(1)	Ghost frame becomes new active frame 
490:    LDA  3,1(7)	Return address in ac 
491:    JMP  7,-486(7)	CALL output
492:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -26
* EXPRESSION 
* CALL outnl
493:     ST  1,-26(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param end outnl
494:    LDA  1,-26(1)	Ghost frame becomes new active frame 
495:    LDA  3,1(7)	Return address in ac 
496:    JMP  7,-463(7)	CALL outnl
497:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -26
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
498:    LDC  2,0(6)	Set return value to 0 
499:     LD  3,-1(1)	Load return address 
500:     LD  1,0(1)	Adjust fp 
501:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,501(7)	Jump to init [backpatch] 
* INIT 
502:    LDA  1,-1(0)	set first frame at end of globals 
503:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
504:    LDA  3,1(7)	Return address in ac 
505:    JMP  7,-234(7)	Jump to main 
506:   HALT  0,0,0	DONE! 
* END INIT 
