* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  j00.c-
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
* FUNCTION cat
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* RETURN 
 40:     LD  3,-2(1)	Load address of base of array x
 41:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 42:     LD  3,-3(1)	Load variable i
* TOFF inc: -4
 43:     LD  4,-4(1)	Pop left into ac1 
 44:    SUB  3,4,3	compute location from index 
 45:     LD  3,0(3)	Load array element 
 46:    LDA  2,0(3)	Copy result to return register 
 47:     LD  3,-1(1)	Load return address 
 48:     LD  1,0(1)	Adjust fp 
 49:    JMP  7,0(3)	Return 
* Add standard closing in case there is no return statement 
 50:    LDC  2,0(6)	Set return value to 0 
 51:     LD  3,-1(1)	Load return address 
 52:     LD  1,0(1)	Adjust fp 
 53:    JMP  7,0(3)	Return 
* END FUNCTION cat
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION dog
* TOFF set beginning of frame: -4
 54:     ST  3,-1(1)	Store return address 
* RETURN 
* CALL cat
 55:     ST  1,-4(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 56:     LD  3,-2(1)	Load address of base of array x
 57:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param 2
 58:     LD  3,-3(1)	Load variable i
 59:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end cat
 60:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 61:    LDA  3,1(7)	Return address in ac 
 62:    JMP  7,-24(7)	CALL cat
 63:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -4
 64:    LDA  2,0(3)	Copy result to return register 
 65:     LD  3,-1(1)	Load return address 
 66:     LD  1,0(1)	Adjust fp 
 67:    JMP  7,0(3)	Return 
* Add standard closing in case there is no return statement 
 68:    LDC  2,0(6)	Set return value to 0 
 69:     LD  3,-1(1)	Load return address 
 70:     LD  1,0(1)	Adjust fp 
 71:    JMP  7,0(3)	Return 
* END FUNCTION dog
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION fox
* TOFF set beginning of frame: -4
 72:     ST  3,-1(1)	Store return address 
* RETURN 
* CALL dog
 73:     ST  1,-4(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 74:     LD  3,-2(1)	Load address of base of array x
 75:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param 2
 76:     LD  3,-3(1)	Load variable i
 77:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end dog
 78:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 79:    LDA  3,1(7)	Return address in ac 
 80:    JMP  7,-27(7)	CALL dog
 81:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -4
 82:    LDA  2,0(3)	Copy result to return register 
 83:     LD  3,-1(1)	Load return address 
 84:     LD  1,0(1)	Adjust fp 
 85:    JMP  7,0(3)	Return 
* Add standard closing in case there is no return statement 
 86:    LDC  2,0(6)	Set return value to 0 
 87:     LD  3,-1(1)	Load return address 
 88:     LD  1,0(1)	Adjust fp 
 89:    JMP  7,0(3)	Return 
* END FUNCTION fox
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 90:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -14
* Init local symbol  h
 91:    LDC  3,10(6)	init size of array h
 92:     ST  3,-3(1)	save size of array h
* Compound Body 
* EXPRESSION 
 93:    LDC  3,1(6)	Load integer constant 
 94:     ST  3,-2(1)	Store variable i
* WHILE 
 95:     LD  3,-2(1)	Load variable i
 96:     ST  3,-14(1)	Push left side 
* TOFF dec: -15
 97:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -14
 98:     LD  4,-14(1)	Pop left into ac1 
 99:    TLT  3,4,3	Op < 
100:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -14
* Compound Body 
* EXPRESSION 
102:     LD  3,-2(1)	Load variable i
103:     ST  3,-14(1)	Push index 
* TOFF dec: -15
104:     LD  3,-2(1)	Load variable i
105:     ST  3,-15(1)	Push index 
* TOFF dec: -16
106:     LD  3,-2(1)	Load variable i
107:     ST  3,-16(1)	Push index 
* TOFF dec: -17
108:     LD  3,-2(1)	load lhs variable i
109:    LDA  3,1(3)	increment value of i
110:     ST  3,-2(1)	Store variable i
* TOFF inc: -16
111:     LD  4,-16(1)	Pop index 
112:    LDA  5,-12(0)	Load address of base of array s
113:    SUB  5,5,4	Compute offset of value 
114:     ST  3,0(5)	Store variable s
* TOFF inc: -15
115:     LD  4,-15(1)	Pop index 
116:    LDA  5,-1(0)	Load address of base of array g
117:    SUB  5,5,4	Compute offset of value 
118:     ST  3,0(5)	Store variable g
* TOFF inc: -14
119:     LD  4,-14(1)	Pop index 
120:    LDA  5,-4(1)	Load address of base of array h
121:    SUB  5,5,4	Compute offset of value 
122:     ST  3,0(5)	Store variable h
* EXPRESSION 
* CALL output
123:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
124:     LD  3,-2(1)	Load variable i
125:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
126:    LDA  1,-14(1)	Ghost frame becomes new active frame 
127:    LDA  3,1(7)	Return address in ac 
128:    JMP  7,-123(7)	CALL output
129:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL outnl
130:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
131:    LDA  1,-14(1)	Ghost frame becomes new active frame 
132:    LDA  3,1(7)	Return address in ac 
133:    JMP  7,-100(7)	CALL outnl
134:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* TOFF set recover: -14
* END COMPOUND 
135:    JMP  7,-41(7)	go to beginning of loop 
101:    JMP  7,34(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL output
136:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
137:    LDA  3,-1(0)	Load address of base of array g
138:     ST  3,-16(1)	Push left side 
* TOFF dec: -17
139:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -16
140:     LD  4,-16(1)	Pop left into ac1 
141:    SUB  3,4,3	compute location from index 
142:     LD  3,0(3)	Load array element 
143:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
144:    LDA  1,-14(1)	Ghost frame becomes new active frame 
145:    LDA  3,1(7)	Return address in ac 
146:    JMP  7,-141(7)	CALL output
147:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
148:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
149:    LDA  3,-4(1)	Load address of base of array h
150:     ST  3,-16(1)	Push left side 
* TOFF dec: -17
151:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -16
152:     LD  4,-16(1)	Pop left into ac1 
153:    SUB  3,4,3	compute location from index 
154:     LD  3,0(3)	Load array element 
155:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
156:    LDA  1,-14(1)	Ghost frame becomes new active frame 
157:    LDA  3,1(7)	Return address in ac 
158:    JMP  7,-153(7)	CALL output
159:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
160:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
161:    LDA  3,-12(0)	Load address of base of array s
162:     ST  3,-16(1)	Push left side 
* TOFF dec: -17
163:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -16
164:     LD  4,-16(1)	Pop left into ac1 
165:    SUB  3,4,3	compute location from index 
166:     LD  3,0(3)	Load array element 
167:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
168:    LDA  1,-14(1)	Ghost frame becomes new active frame 
169:    LDA  3,1(7)	Return address in ac 
170:    JMP  7,-165(7)	CALL output
171:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL outnl
172:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
173:    LDA  1,-14(1)	Ghost frame becomes new active frame 
174:    LDA  3,1(7)	Return address in ac 
175:    JMP  7,-142(7)	CALL outnl
176:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
177:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL cat
178:     ST  1,-16(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
179:    LDA  3,-1(0)	Load address of base of array g
180:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
181:    LDC  3,6(6)	Load integer constant 
182:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end cat
183:    LDA  1,-16(1)	Ghost frame becomes new active frame 
184:    LDA  3,1(7)	Return address in ac 
185:    JMP  7,-147(7)	CALL cat
186:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -16
187:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
188:    LDA  1,-14(1)	Ghost frame becomes new active frame 
189:    LDA  3,1(7)	Return address in ac 
190:    JMP  7,-185(7)	CALL output
191:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
192:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL cat
193:     ST  1,-16(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
194:    LDA  3,-4(1)	Load address of base of array h
195:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
196:    LDC  3,6(6)	Load integer constant 
197:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end cat
198:    LDA  1,-16(1)	Ghost frame becomes new active frame 
199:    LDA  3,1(7)	Return address in ac 
200:    JMP  7,-162(7)	CALL cat
201:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -16
202:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
203:    LDA  1,-14(1)	Ghost frame becomes new active frame 
204:    LDA  3,1(7)	Return address in ac 
205:    JMP  7,-200(7)	CALL output
206:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
207:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL cat
208:     ST  1,-16(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
209:    LDA  3,-12(0)	Load address of base of array s
210:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
211:    LDC  3,6(6)	Load integer constant 
212:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end cat
213:    LDA  1,-16(1)	Ghost frame becomes new active frame 
214:    LDA  3,1(7)	Return address in ac 
215:    JMP  7,-177(7)	CALL cat
216:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -16
217:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
218:    LDA  1,-14(1)	Ghost frame becomes new active frame 
219:    LDA  3,1(7)	Return address in ac 
220:    JMP  7,-215(7)	CALL output
221:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL outnl
222:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
223:    LDA  1,-14(1)	Ghost frame becomes new active frame 
224:    LDA  3,1(7)	Return address in ac 
225:    JMP  7,-192(7)	CALL outnl
226:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
227:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL dog
228:     ST  1,-16(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
229:    LDA  3,-1(0)	Load address of base of array g
230:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
231:    LDC  3,6(6)	Load integer constant 
232:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end dog
233:    LDA  1,-16(1)	Ghost frame becomes new active frame 
234:    LDA  3,1(7)	Return address in ac 
235:    JMP  7,-182(7)	CALL dog
236:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -16
237:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
238:    LDA  1,-14(1)	Ghost frame becomes new active frame 
239:    LDA  3,1(7)	Return address in ac 
240:    JMP  7,-235(7)	CALL output
241:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
242:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL dog
243:     ST  1,-16(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
244:    LDA  3,-4(1)	Load address of base of array h
245:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
246:    LDC  3,6(6)	Load integer constant 
247:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end dog
248:    LDA  1,-16(1)	Ghost frame becomes new active frame 
249:    LDA  3,1(7)	Return address in ac 
250:    JMP  7,-197(7)	CALL dog
251:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -16
252:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
253:    LDA  1,-14(1)	Ghost frame becomes new active frame 
254:    LDA  3,1(7)	Return address in ac 
255:    JMP  7,-250(7)	CALL output
256:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
257:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL dog
258:     ST  1,-16(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
259:    LDA  3,-12(0)	Load address of base of array s
260:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
261:    LDC  3,6(6)	Load integer constant 
262:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end dog
263:    LDA  1,-16(1)	Ghost frame becomes new active frame 
264:    LDA  3,1(7)	Return address in ac 
265:    JMP  7,-212(7)	CALL dog
266:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -16
267:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
268:    LDA  1,-14(1)	Ghost frame becomes new active frame 
269:    LDA  3,1(7)	Return address in ac 
270:    JMP  7,-265(7)	CALL output
271:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL outnl
272:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
273:    LDA  1,-14(1)	Ghost frame becomes new active frame 
274:    LDA  3,1(7)	Return address in ac 
275:    JMP  7,-242(7)	CALL outnl
276:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
277:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL fox
278:     ST  1,-16(1)	Store fp in ghost frame for fox
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
279:    LDA  3,-1(0)	Load address of base of array g
280:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
281:    LDC  3,6(6)	Load integer constant 
282:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end fox
283:    LDA  1,-16(1)	Ghost frame becomes new active frame 
284:    LDA  3,1(7)	Return address in ac 
285:    JMP  7,-214(7)	CALL fox
286:    LDA  3,0(2)	Save the result in ac 
* Call end fox
* TOFF set before ghost frame: -16
287:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
288:    LDA  1,-14(1)	Ghost frame becomes new active frame 
289:    LDA  3,1(7)	Return address in ac 
290:    JMP  7,-285(7)	CALL output
291:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
292:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL fox
293:     ST  1,-16(1)	Store fp in ghost frame for fox
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
294:    LDA  3,-4(1)	Load address of base of array h
295:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
296:    LDC  3,6(6)	Load integer constant 
297:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end fox
298:    LDA  1,-16(1)	Ghost frame becomes new active frame 
299:    LDA  3,1(7)	Return address in ac 
300:    JMP  7,-229(7)	CALL fox
301:    LDA  3,0(2)	Save the result in ac 
* Call end fox
* TOFF set before ghost frame: -16
302:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
303:    LDA  1,-14(1)	Ghost frame becomes new active frame 
304:    LDA  3,1(7)	Return address in ac 
305:    JMP  7,-300(7)	CALL output
306:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
307:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL fox
308:     ST  1,-16(1)	Store fp in ghost frame for fox
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
309:    LDA  3,-12(0)	Load address of base of array s
310:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
311:    LDC  3,6(6)	Load integer constant 
312:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end fox
313:    LDA  1,-16(1)	Ghost frame becomes new active frame 
314:    LDA  3,1(7)	Return address in ac 
315:    JMP  7,-244(7)	CALL fox
316:    LDA  3,0(2)	Save the result in ac 
* Call end fox
* TOFF set before ghost frame: -16
317:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
318:    LDA  1,-14(1)	Ghost frame becomes new active frame 
319:    LDA  3,1(7)	Return address in ac 
320:    JMP  7,-315(7)	CALL output
321:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL outnl
322:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
323:    LDA  1,-14(1)	Ghost frame becomes new active frame 
324:    LDA  3,1(7)	Return address in ac 
325:    JMP  7,-292(7)	CALL outnl
326:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
327:    LDC  2,0(6)	Set return value to 0 
328:     LD  3,-1(1)	Load return address 
329:     LD  1,0(1)	Adjust fp 
330:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,330(7)	Jump to init [backpatch] 
* INIT 
331:    LDA  1,-22(0)	set first frame at end of globals 
332:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  g
333:    LDC  3,10(6)	load size of array g
334:     ST  3,0(0)	save size of array g
* Init global array symbol  s-main
335:    LDC  3,10(6)	load size of array s
336:     ST  3,-11(0)	save size of array s
* END INIT GLOBALS AND STATICS 
337:    LDA  3,1(7)	Return address in ac 
338:    JMP  7,-249(7)	Jump to main 
339:   HALT  0,0,0	DONE! 
* END INIT 
