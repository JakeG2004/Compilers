* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  tinyVarAssign.c-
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
* FUNCTION esperanza
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -16
* Init local symbol  y
 40:    LDC  3,10(6)	init size of array y
 41:     ST  3,-5(1)	save size of array y
* Compound Body 
* EXPRESSION 
 42:    LDC  3,444(6)	Load integer constant 
 43:     ST  3,0(0)	Store variable gx
* EXPRESSION 
 44:    LDC  3,555(6)	Load integer constant 
 45:     ST  3,-4(1)	Store variable x
* EXPRESSION 
 46:    LDC  3,666(6)	Load integer constant 
 47:     ST  3,-12(0)	Store variable sx
* EXPRESSION 
 48:    LDC  3,9(6)	Load integer constant 
 49:     ST  3,-16(1)	Push index 
* TOFF dec: -17
 50:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -16
 51:     LD  4,-16(1)	Pop index 
 52:    LDA  5,-2(0)	Load address of base of array gy
 53:    SUB  5,5,4	Compute offset of value 
 54:     ST  3,0(5)	Store variable gy
* EXPRESSION 
* CALL output
 55:     ST  1,-16(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
 56:    LDA  3,-2(0)	Load address of base of array gy
 57:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
 58:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -18
 59:     LD  4,-18(1)	Pop left into ac1 
 60:    SUB  3,4,3	compute location from index 
 61:     LD  3,0(3)	Load array element 
 62:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end output
 63:    LDA  1,-16(1)	Ghost frame becomes new active frame 
 64:    LDA  3,1(7)	Return address in ac 
 65:    JMP  7,-60(7)	CALL output
 66:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -16
* EXPRESSION 
 67:     LD  3,0(0)	Load variable gx
 68:     ST  3,0(0)	Store variable gx
* EXPRESSION 
* CALL output
 69:     ST  1,-16(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
 70:     LD  3,0(0)	Load variable gx
 71:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end output
 72:    LDA  1,-16(1)	Ghost frame becomes new active frame 
 73:    LDA  3,1(7)	Return address in ac 
 74:    JMP  7,-69(7)	CALL output
 75:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -16
* EXPRESSION 
 76:    LDC  3,8(6)	Load integer constant 
 77:     ST  3,-16(1)	Push index 
* TOFF dec: -17
 78:    LDA  3,-2(0)	Load address of base of array gy
 79:     ST  3,-17(1)	Push left side 
* TOFF dec: -18
 80:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -17
 81:     LD  4,-17(1)	Pop left into ac1 
 82:    SUB  3,4,3	compute location from index 
 83:     LD  3,0(3)	Load array element 
* TOFF inc: -16
 84:     LD  4,-16(1)	Pop index 
 85:    LDA  5,-2(0)	Load address of base of array gy
 86:    SUB  5,5,4	Compute offset of value 
 87:     ST  3,0(5)	Store variable gy
* EXPRESSION 
* CALL output
 88:     ST  1,-16(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
 89:    LDA  3,-2(0)	Load address of base of array gy
 90:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
 91:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -18
 92:     LD  4,-18(1)	Pop left into ac1 
 93:    SUB  3,4,3	compute location from index 
 94:     LD  3,0(3)	Load array element 
 95:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end output
 96:    LDA  1,-16(1)	Ghost frame becomes new active frame 
 97:    LDA  3,1(7)	Return address in ac 
 98:    JMP  7,-93(7)	CALL output
 99:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -16
* EXPRESSION 
* CALL outnl
100:     ST  1,-16(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param end outnl
101:    LDA  1,-16(1)	Ghost frame becomes new active frame 
102:    LDA  3,1(7)	Return address in ac 
103:    JMP  7,-70(7)	CALL outnl
104:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -16
* EXPRESSION 
105:    LDC  3,9(6)	Load integer constant 
106:     ST  3,-16(1)	Push index 
* TOFF dec: -17
107:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -16
108:     LD  4,-16(1)	Pop index 
109:    LDA  5,-6(1)	Load address of base of array y
110:    SUB  5,5,4	Compute offset of value 
111:     ST  3,0(5)	Store variable y
* EXPRESSION 
* CALL output
112:     ST  1,-16(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
113:    LDA  3,-6(1)	Load address of base of array y
114:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
115:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -18
116:     LD  4,-18(1)	Pop left into ac1 
117:    SUB  3,4,3	compute location from index 
118:     LD  3,0(3)	Load array element 
119:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end output
120:    LDA  1,-16(1)	Ghost frame becomes new active frame 
121:    LDA  3,1(7)	Return address in ac 
122:    JMP  7,-117(7)	CALL output
123:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -16
* EXPRESSION 
124:     LD  3,-4(1)	Load variable x
125:     ST  3,-4(1)	Store variable x
* EXPRESSION 
* CALL output
126:     ST  1,-16(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
127:     LD  3,-4(1)	Load variable x
128:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end output
129:    LDA  1,-16(1)	Ghost frame becomes new active frame 
130:    LDA  3,1(7)	Return address in ac 
131:    JMP  7,-126(7)	CALL output
132:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -16
* EXPRESSION 
133:    LDC  3,7(6)	Load integer constant 
134:     ST  3,-16(1)	Push index 
* TOFF dec: -17
135:    LDA  3,-6(1)	Load address of base of array y
136:     LD  3,1(3)	Load array size 
* TOFF inc: -16
137:     LD  4,-16(1)	Pop index 
138:    LDA  5,-6(1)	Load address of base of array y
139:    SUB  5,5,4	Compute offset of value 
140:     ST  3,0(5)	Store variable y
* EXPRESSION 
* CALL output
141:     ST  1,-16(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
142:    LDA  3,-6(1)	Load address of base of array y
143:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
144:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -18
145:     LD  4,-18(1)	Pop left into ac1 
146:    SUB  3,4,3	compute location from index 
147:     LD  3,0(3)	Load array element 
148:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end output
149:    LDA  1,-16(1)	Ghost frame becomes new active frame 
150:    LDA  3,1(7)	Return address in ac 
151:    JMP  7,-146(7)	CALL output
152:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -16
* EXPRESSION 
* CALL outnl
153:     ST  1,-16(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param end outnl
154:    LDA  1,-16(1)	Ghost frame becomes new active frame 
155:    LDA  3,1(7)	Return address in ac 
156:    JMP  7,-123(7)	CALL outnl
157:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -16
* EXPRESSION 
158:     LD  3,-2(1)	Load variable px
159:     ST  3,-2(1)	Store variable px
* EXPRESSION 
* CALL output
160:     ST  1,-16(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
161:     LD  3,-2(1)	Load variable px
162:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end output
163:    LDA  1,-16(1)	Ghost frame becomes new active frame 
164:    LDA  3,1(7)	Return address in ac 
165:    JMP  7,-160(7)	CALL output
166:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -16
* EXPRESSION 
167:    LDC  3,101(6)	Load integer constant 
168:     ST  3,-2(1)	Store variable px
* EXPRESSION 
169:    LDC  3,8(6)	Load integer constant 
170:     ST  3,-16(1)	Push index 
* TOFF dec: -17
171:     LD  3,-3(1)	Load address of base of array py
172:     ST  3,-17(1)	Push left side 
* TOFF dec: -18
173:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -17
174:     LD  4,-17(1)	Pop left into ac1 
175:    SUB  3,4,3	compute location from index 
176:     LD  3,0(3)	Load array element 
* TOFF inc: -16
177:     LD  4,-16(1)	Pop index 
178:     LD  5,-3(1)	Load address of base of array py
179:    SUB  5,5,4	Compute offset of value 
180:     ST  3,0(5)	Store variable py
* EXPRESSION 
* CALL output
181:     ST  1,-16(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
182:     LD  3,-3(1)	Load address of base of array py
183:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
184:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -18
185:     LD  4,-18(1)	Pop left into ac1 
186:    SUB  3,4,3	compute location from index 
187:     LD  3,0(3)	Load array element 
188:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end output
189:    LDA  1,-16(1)	Ghost frame becomes new active frame 
190:    LDA  3,1(7)	Return address in ac 
191:    JMP  7,-186(7)	CALL output
192:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -16
* EXPRESSION 
193:    LDC  3,8(6)	Load integer constant 
194:     ST  3,-16(1)	Push index 
* TOFF dec: -17
195:    LDC  3,102(6)	Load integer constant 
* TOFF inc: -16
196:     LD  4,-16(1)	Pop index 
197:     LD  5,-3(1)	Load address of base of array py
198:    SUB  5,5,4	Compute offset of value 
199:     ST  3,0(5)	Store variable py
* EXPRESSION 
200:    LDC  3,7(6)	Load integer constant 
201:     ST  3,-16(1)	Push index 
* TOFF dec: -17
202:     LD  3,-3(1)	Load address of base of array py
203:     LD  3,1(3)	Load array size 
* TOFF inc: -16
204:     LD  4,-16(1)	Pop index 
205:     LD  5,-3(1)	Load address of base of array py
206:    SUB  5,5,4	Compute offset of value 
207:     ST  3,0(5)	Store variable py
* EXPRESSION 
* CALL output
208:     ST  1,-16(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
209:     LD  3,-3(1)	Load address of base of array py
210:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
211:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -18
212:     LD  4,-18(1)	Pop left into ac1 
213:    SUB  3,4,3	compute location from index 
214:     LD  3,0(3)	Load array element 
215:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end output
216:    LDA  1,-16(1)	Ghost frame becomes new active frame 
217:    LDA  3,1(7)	Return address in ac 
218:    JMP  7,-213(7)	CALL output
219:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -16
* EXPRESSION 
* CALL outnl
220:     ST  1,-16(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param end outnl
221:    LDA  1,-16(1)	Ghost frame becomes new active frame 
222:    LDA  3,1(7)	Return address in ac 
223:    JMP  7,-190(7)	CALL outnl
224:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -16
* EXPRESSION 
225:    LDC  3,9(6)	Load integer constant 
226:     ST  3,-16(1)	Push index 
* TOFF dec: -17
227:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -16
228:     LD  4,-16(1)	Pop index 
229:    LDA  5,-14(0)	Load address of base of array sy
230:    SUB  5,5,4	Compute offset of value 
231:     ST  3,0(5)	Store variable sy
* EXPRESSION 
* CALL output
232:     ST  1,-16(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
233:    LDA  3,-14(0)	Load address of base of array sy
234:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
235:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -18
236:     LD  4,-18(1)	Pop left into ac1 
237:    SUB  3,4,3	compute location from index 
238:     LD  3,0(3)	Load array element 
239:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end output
240:    LDA  1,-16(1)	Ghost frame becomes new active frame 
241:    LDA  3,1(7)	Return address in ac 
242:    JMP  7,-237(7)	CALL output
243:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -16
* EXPRESSION 
244:     LD  3,-12(0)	Load variable sx
245:     ST  3,-12(0)	Store variable sx
* EXPRESSION 
* CALL output
246:     ST  1,-16(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
247:     LD  3,-12(0)	Load variable sx
248:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end output
249:    LDA  1,-16(1)	Ghost frame becomes new active frame 
250:    LDA  3,1(7)	Return address in ac 
251:    JMP  7,-246(7)	CALL output
252:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -16
* EXPRESSION 
253:    LDC  3,7(6)	Load integer constant 
254:     ST  3,-16(1)	Push index 
* TOFF dec: -17
255:    LDA  3,-14(0)	Load address of base of array sy
256:     LD  3,1(3)	Load array size 
* TOFF inc: -16
257:     LD  4,-16(1)	Pop index 
258:    LDA  5,-14(0)	Load address of base of array sy
259:    SUB  5,5,4	Compute offset of value 
260:     ST  3,0(5)	Store variable sy
* EXPRESSION 
* CALL output
261:     ST  1,-16(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
262:    LDA  3,-14(0)	Load address of base of array sy
263:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
264:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -18
265:     LD  4,-18(1)	Pop left into ac1 
266:    SUB  3,4,3	compute location from index 
267:     LD  3,0(3)	Load array element 
268:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end output
269:    LDA  1,-16(1)	Ghost frame becomes new active frame 
270:    LDA  3,1(7)	Return address in ac 
271:    JMP  7,-266(7)	CALL output
272:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -16
* EXPRESSION 
* CALL outnl
273:     ST  1,-16(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param end outnl
274:    LDA  1,-16(1)	Ghost frame becomes new active frame 
275:    LDA  3,1(7)	Return address in ac 
276:    JMP  7,-243(7)	CALL outnl
277:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -16
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
278:    LDC  2,0(6)	Set return value to 0 
279:     LD  3,-1(1)	Load return address 
280:     LD  1,0(1)	Adjust fp 
281:    JMP  7,0(3)	Return 
* END FUNCTION esperanza
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
282:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -14
* Init local symbol  zy
283:    LDC  3,10(6)	init size of array zy
284:     ST  3,-3(1)	save size of array zy
* Compound Body 
* EXPRESSION 
285:    LDC  3,999(6)	Load integer constant 
286:     ST  3,-2(1)	Store variable zx
* EXPRESSION 
287:    LDC  3,9(6)	Load integer constant 
288:     ST  3,-14(1)	Push index 
* TOFF dec: -15
289:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -14
290:     LD  4,-14(1)	Pop index 
291:    LDA  5,-4(1)	Load address of base of array zy
292:    SUB  5,5,4	Compute offset of value 
293:     ST  3,0(5)	Store variable zy
* EXPRESSION 
* CALL output
294:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
295:     LD  3,-2(1)	Load variable zx
296:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
297:    LDA  1,-14(1)	Ghost frame becomes new active frame 
298:    LDA  3,1(7)	Return address in ac 
299:    JMP  7,-294(7)	CALL output
300:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
301:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
302:    LDA  3,-4(1)	Load address of base of array zy
303:     ST  3,-16(1)	Push left side 
* TOFF dec: -17
304:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -16
305:     LD  4,-16(1)	Pop left into ac1 
306:    SUB  3,4,3	compute location from index 
307:     LD  3,0(3)	Load array element 
308:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
309:    LDA  1,-14(1)	Ghost frame becomes new active frame 
310:    LDA  3,1(7)	Return address in ac 
311:    JMP  7,-306(7)	CALL output
312:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL outnl
313:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
314:    LDA  1,-14(1)	Ghost frame becomes new active frame 
315:    LDA  3,1(7)	Return address in ac 
316:    JMP  7,-283(7)	CALL outnl
317:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL esperanza
318:     ST  1,-14(1)	Store fp in ghost frame for esperanza
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
319:     LD  3,-2(1)	Load variable zx
320:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param 2
321:    LDA  3,-4(1)	Load address of base of array zy
322:     ST  3,-17(1)	Push parameter 
* TOFF parm dec: -18
* Param end esperanza
323:    LDA  1,-14(1)	Ghost frame becomes new active frame 
324:    LDA  3,1(7)	Return address in ac 
325:    JMP  7,-287(7)	CALL esperanza
326:    LDA  3,0(2)	Save the result in ac 
* Call end esperanza
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
327:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
328:     LD  3,-2(1)	Load variable zx
329:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
330:    LDA  1,-14(1)	Ghost frame becomes new active frame 
331:    LDA  3,1(7)	Return address in ac 
332:    JMP  7,-327(7)	CALL output
333:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
334:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
335:    LDA  3,-4(1)	Load address of base of array zy
336:     ST  3,-16(1)	Push left side 
* TOFF dec: -17
337:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -16
338:     LD  4,-16(1)	Pop left into ac1 
339:    SUB  3,4,3	compute location from index 
340:     LD  3,0(3)	Load array element 
341:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
342:    LDA  1,-14(1)	Ghost frame becomes new active frame 
343:    LDA  3,1(7)	Return address in ac 
344:    JMP  7,-339(7)	CALL output
345:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL outnl
346:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
347:    LDA  1,-14(1)	Ghost frame becomes new active frame 
348:    LDA  3,1(7)	Return address in ac 
349:    JMP  7,-316(7)	CALL outnl
350:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
351:    LDC  2,0(6)	Set return value to 0 
352:     LD  3,-1(1)	Load return address 
353:     LD  1,0(1)	Adjust fp 
354:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,354(7)	Jump to init [backpatch] 
* INIT 
355:    LDA  1,-24(0)	set first frame at end of globals 
356:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  gy
357:    LDC  3,10(6)	load size of array gy
358:     ST  3,-1(0)	save size of array gy
* Init global array symbol  sy-esperanza
359:    LDC  3,10(6)	load size of array sy
360:     ST  3,-13(0)	save size of array sy
* END INIT GLOBALS AND STATICS 
361:    LDA  3,1(7)	Return address in ac 
362:    JMP  7,-81(7)	Jump to main 
363:   HALT  0,0,0	DONE! 
* END INIT 
