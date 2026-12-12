* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  miller.c-
* Date compiled:  Fri Dec 11 19:45:02 2026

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
* FUNCTION showIntArray
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
 40:    LDC  3,0(6)	Load integer constant 
 41:     ST  3,-4(1)	Store variable i
* EXPRESSION 
* CALL outnl
 42:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
 43:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 44:    LDA  3,1(7)	Return address in ac 
 45:    JMP  7,-12(7)	CALL outnl
 46:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 47:    LDC  2,0(6)	Set return value to 0 
 48:     LD  3,-1(1)	Load return address 
 49:     LD  1,0(1)	Adjust fp 
 50:    JMP  7,0(3)	Return 
* END FUNCTION showIntArray
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION dog
* TOFF set beginning of frame: -4
 51:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
 52:     LD  3,-2(1)	Load variable a
 53:     ST  3,-2(1)	Store variable a
* EXPRESSION 
 54:    LDC  3,7(6)	Load integer constant 
 55:     ST  3,-4(1)	Push index 
* TOFF dec: -5
 56:     LD  3,-3(1)	Load address of base of array b
 57:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 58:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -5
 59:     LD  4,-5(1)	Pop left into ac1 
 60:    SUB  3,4,3	compute location from index 
 61:     LD  3,0(3)	Load array element 
* TOFF inc: -4
 62:     LD  4,-4(1)	Pop index 
 63:     LD  5,-3(1)	Load address of base of array b
 64:    SUB  5,5,4	Compute offset of value 
 65:     ST  3,0(5)	Store variable b
* EXPRESSION 
* CALL output
 66:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 67:     LD  3,-2(1)	Load variable a
 68:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 69:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 70:    LDA  3,1(7)	Return address in ac 
 71:    JMP  7,-66(7)	CALL output
 72:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
* EXPRESSION 
* CALL outnl
 73:     ST  1,-4(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end outnl
 74:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 75:    LDA  3,1(7)	Return address in ac 
 76:    JMP  7,-43(7)	CALL outnl
 77:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -4
* EXPRESSION 
* CALL output
 78:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 79:     LD  3,-3(1)	Load address of base of array b
 80:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 81:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -6
 82:     LD  4,-6(1)	Pop left into ac1 
 83:    SUB  3,4,3	compute location from index 
 84:     LD  3,0(3)	Load array element 
 85:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 86:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 87:    LDA  3,1(7)	Return address in ac 
 88:    JMP  7,-83(7)	CALL output
 89:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
* EXPRESSION 
* CALL outnl
 90:     ST  1,-4(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end outnl
 91:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 92:    LDA  3,1(7)	Return address in ac 
 93:    JMP  7,-60(7)	CALL outnl
 94:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -4
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 95:    LDC  2,0(6)	Set return value to 0 
 96:     LD  3,-1(1)	Load return address 
 97:     LD  1,0(1)	Adjust fp 
 98:    JMP  7,0(3)	Return 
* END FUNCTION dog
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION getnxtindex
* TOFF set beginning of frame: -3
 99:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* RETURN 
100:     LD  3,-2(1)	Load variable x
101:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
102:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -3
103:     LD  4,-3(1)	Pop left into ac1 
104:    ADD  3,4,3	Op + 
105:    LDA  2,0(3)	Copy result to return register 
106:     LD  3,-1(1)	Load return address 
107:     LD  1,0(1)	Adjust fp 
108:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
109:    LDC  2,0(6)	Set return value to 0 
110:     LD  3,-1(1)	Load return address 
111:     LD  1,0(1)	Adjust fp 
112:    JMP  7,0(3)	Return 
* END FUNCTION getnxtindex
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
113:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -58
* Init local symbol  c
114:    LDC  3,10(6)	init size of array c
115:     ST  3,-3(1)	save size of array c
* Init local symbol  d
116:    LDC  3,10(6)	init size of array d
117:     ST  3,-14(1)	save size of array d
* Init local symbol  y
118:    LDC  3,10(6)	init size of array y
119:     ST  3,-25(1)	save size of array y
* Init local symbol  z
120:    LDC  3,10(6)	init size of array z
121:     ST  3,-36(1)	save size of array z
* Init local symbol  w
122:    LDC  3,10(6)	init size of array w
123:     ST  3,-47(1)	save size of array w
* Compound Body 
* EXPRESSION 
124:    LDC  3,0(6)	Load integer constant 
125:     ST  3,-58(1)	Push index 
* TOFF dec: -59
126:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -58
127:     LD  4,-58(1)	Pop index 
128:    LDA  5,-4(1)	Load address of base of array c
129:    SUB  5,5,4	Compute offset of value 
130:     ST  3,0(5)	Store variable c
* EXPRESSION 
131:    LDC  3,3(6)	Load integer constant 
132:     ST  3,-58(1)	Push index 
* TOFF dec: -59
133:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -58
134:     LD  4,-58(1)	Pop index 
135:    LDA  5,-15(1)	Load address of base of array d
136:    SUB  5,5,4	Compute offset of value 
137:     ST  3,0(5)	Store variable d
* EXPRESSION 
138:    LDC  3,4(6)	Load integer constant 
139:     ST  3,-58(1)	Push index 
* TOFF dec: -59
140:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -58
141:     LD  4,-58(1)	Pop index 
142:    LDA  5,-15(1)	Load address of base of array d
143:    SUB  5,5,4	Compute offset of value 
144:     ST  3,0(5)	Store variable d
* EXPRESSION 
145:    LDC  3,5(6)	Load integer constant 
146:     ST  3,-58(1)	Push index 
* TOFF dec: -59
147:    LDC  3,100(6)	Load integer constant 
* TOFF inc: -58
148:     LD  4,-58(1)	Pop index 
149:    LDA  5,-26(1)	Load address of base of array y
150:    SUB  5,5,4	Compute offset of value 
151:     ST  3,0(5)	Store variable y
* EXPRESSION 
152:    LDC  3,9(6)	Load integer constant 
153:     ST  3,-58(1)	Push index 
* TOFF dec: -59
154:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -58
155:     LD  4,-58(1)	Pop index 
156:    LDA  5,-48(1)	Load address of base of array w
157:    SUB  5,5,4	Compute offset of value 
158:     ST  3,0(5)	Store variable w
* EXPRESSION 
* CALL dog
159:     ST  1,-58(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -59
* TOFF dec room for return ptr: -60
* Param 1
160:    LDA  3,-26(1)	Load address of base of array y
161:     ST  3,-60(1)	Push left side 
* TOFF dec: -61
162:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -60
163:     LD  4,-60(1)	Pop left into ac1 
164:    SUB  3,4,3	compute location from index 
165:     LD  3,0(3)	Load array element 
166:     ST  3,-60(1)	Push parameter 
* TOFF parm dec: -61
* Param 2
167:    LDA  3,-48(1)	Load address of base of array w
168:     ST  3,-61(1)	Push parameter 
* TOFF parm dec: -62
* Param end dog
169:    LDA  1,-58(1)	Ghost frame becomes new active frame 
170:    LDA  3,1(7)	Return address in ac 
171:    JMP  7,-121(7)	CALL dog
172:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -58
* EXPRESSION 
173:    LDC  3,9(6)	Load integer constant 
174:     ST  3,-58(1)	Push index 
* TOFF dec: -59
175:    LDC  3,12(6)	Load integer constant 
* TOFF inc: -58
176:     LD  4,-58(1)	Pop index 
177:    LDA  5,-48(1)	Load address of base of array w
178:    SUB  5,5,4	Compute offset of value 
179:     ST  3,0(5)	Store variable w
* EXPRESSION 
* CALL dog
180:     ST  1,-58(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -59
* TOFF dec room for return ptr: -60
* Param 1
181:    LDA  3,-26(1)	Load address of base of array y
182:     ST  3,-60(1)	Push left side 
* TOFF dec: -61
183:    LDA  3,-15(1)	Load address of base of array d
184:     ST  3,-61(1)	Push left side 
* TOFF dec: -62
185:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -61
186:     LD  4,-61(1)	Pop left into ac1 
187:    SUB  3,4,3	compute location from index 
188:     LD  3,0(3)	Load array element 
* TOFF inc: -60
189:     LD  4,-60(1)	Pop left into ac1 
190:    SUB  3,4,3	compute location from index 
191:     LD  3,0(3)	Load array element 
192:     ST  3,-60(1)	Push parameter 
* TOFF parm dec: -61
* Param 2
193:    LDA  3,-48(1)	Load address of base of array w
194:     ST  3,-61(1)	Push parameter 
* TOFF parm dec: -62
* Param end dog
195:    LDA  1,-58(1)	Ghost frame becomes new active frame 
196:    LDA  3,1(7)	Return address in ac 
197:    JMP  7,-147(7)	CALL dog
198:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -58
* EXPRESSION 
199:    LDC  3,8(6)	Load integer constant 
200:     ST  3,-58(1)	Push index 
* TOFF dec: -59
201:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -58
202:     LD  4,-58(1)	Pop index 
203:    LDA  5,-4(1)	Load address of base of array c
204:    SUB  5,5,4	Compute offset of value 
205:     ST  3,0(5)	Store variable c
* EXPRESSION 
206:    LDC  3,9(6)	Load integer constant 
207:     ST  3,-58(1)	Push index 
* TOFF dec: -59
208:    LDC  3,25(6)	Load integer constant 
* TOFF inc: -58
209:     LD  4,-58(1)	Pop index 
210:    LDA  5,-4(1)	Load address of base of array c
211:    SUB  5,5,4	Compute offset of value 
212:     ST  3,0(5)	Store variable c
* EXPRESSION 
213:    LDC  3,9(6)	Load integer constant 
214:     ST  3,-58(1)	Push index 
* TOFF dec: -59
215:    LDC  3,66(6)	Load integer constant 
* TOFF inc: -58
216:     LD  4,-58(1)	Pop index 
217:    LDA  5,-26(1)	Load address of base of array y
218:    SUB  5,5,4	Compute offset of value 
219:     ST  3,0(5)	Store variable y
* EXPRESSION 
* CALL dog
220:     ST  1,-58(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -59
* TOFF dec room for return ptr: -60
* Param 1
221:    LDA  3,-26(1)	Load address of base of array y
222:     ST  3,-60(1)	Push left side 
* TOFF dec: -61
223:    LDA  3,-15(1)	Load address of base of array d
224:     ST  3,-61(1)	Push left side 
* TOFF dec: -62
225:    LDA  3,-4(1)	Load address of base of array c
226:     ST  3,-62(1)	Push left side 
* TOFF dec: -63
227:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -62
228:     LD  4,-62(1)	Pop left into ac1 
229:    SUB  3,4,3	compute location from index 
230:     LD  3,0(3)	Load array element 
* TOFF inc: -61
231:     LD  4,-61(1)	Pop left into ac1 
232:    SUB  3,4,3	compute location from index 
233:     LD  3,0(3)	Load array element 
* TOFF inc: -60
234:     LD  4,-60(1)	Pop left into ac1 
235:    SUB  3,4,3	compute location from index 
236:     LD  3,0(3)	Load array element 
237:     ST  3,-60(1)	Push parameter 
* TOFF parm dec: -61
* Param 2
238:    LDA  3,-4(1)	Load address of base of array c
239:     ST  3,-61(1)	Push parameter 
* TOFF parm dec: -62
* Param end dog
240:    LDA  1,-58(1)	Ghost frame becomes new active frame 
241:    LDA  3,1(7)	Return address in ac 
242:    JMP  7,-192(7)	CALL dog
243:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -58
* EXPRESSION 
244:    LDC  3,777(6)	Load integer constant 
245:     ST  3,-2(1)	Store variable x
* EXPRESSION 
246:    LDC  3,7(6)	Load integer constant 
247:     ST  3,-58(1)	Push index 
* TOFF dec: -59
248:    LDC  3,123(6)	Load integer constant 
* TOFF inc: -58
249:     LD  4,-58(1)	Pop index 
250:    LDA  5,-26(1)	Load address of base of array y
251:    SUB  5,5,4	Compute offset of value 
252:     ST  3,0(5)	Store variable y
* EXPRESSION 
253:    LDC  3,9(6)	Load integer constant 
254:     ST  3,-58(1)	Push index 
* TOFF dec: -59
255:    LDA  3,-26(1)	Load address of base of array y
256:     ST  3,-59(1)	Push left side 
* TOFF dec: -60
257:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -59
258:     LD  4,-59(1)	Pop left into ac1 
259:    SUB  3,4,3	compute location from index 
260:     LD  3,0(3)	Load array element 
* TOFF inc: -58
261:     LD  4,-58(1)	Pop index 
262:    LDA  5,-26(1)	Load address of base of array y
263:    SUB  5,5,4	Compute offset of value 
264:     ST  3,0(5)	Store variable y
* EXPRESSION 
* CALL dog
265:     ST  1,-58(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -59
* TOFF dec room for return ptr: -60
* Param 1
266:     LD  3,-2(1)	Load variable x
267:     ST  3,-60(1)	Push parameter 
* TOFF parm dec: -61
* Param 2
268:    LDA  3,-26(1)	Load address of base of array y
269:     ST  3,-61(1)	Push parameter 
* TOFF parm dec: -62
* Param end dog
270:    LDA  1,-58(1)	Ghost frame becomes new active frame 
271:    LDA  3,1(7)	Return address in ac 
272:    JMP  7,-222(7)	CALL dog
273:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -58
* EXPRESSION 
274:     LD  3,-2(1)	Load variable x
275:     ST  3,-2(1)	Store variable x
* EXPRESSION 
276:    LDC  3,9(6)	Load integer constant 
277:     ST  3,-58(1)	Push index 
* TOFF dec: -59
278:     LD  3,-2(1)	Load variable x
* TOFF inc: -58
279:     LD  4,-58(1)	Pop index 
280:    LDA  5,-4(1)	Load address of base of array c
281:    SUB  5,5,4	Compute offset of value 
282:     ST  3,0(5)	Store variable c
* EXPRESSION 
283:    LDC  3,888(6)	Load integer constant 
284:     ST  3,-11(0)	Store variable glx
* EXPRESSION 
285:    LDC  3,7(6)	Load integer constant 
286:     ST  3,-58(1)	Push index 
* TOFF dec: -59
287:     LD  3,-11(0)	Load variable glx
* TOFF inc: -58
288:     LD  4,-58(1)	Pop index 
289:    LDA  5,-26(1)	Load address of base of array y
290:    SUB  5,5,4	Compute offset of value 
291:     ST  3,0(5)	Store variable y
* EXPRESSION 
292:    LDC  3,6(6)	Load integer constant 
293:     ST  3,-58(1)	Push index 
* TOFF dec: -59
294:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -58
295:     LD  4,-58(1)	Pop index 
296:    LDA  5,-15(1)	Load address of base of array d
297:    SUB  5,5,4	Compute offset of value 
298:     ST  3,0(5)	Store variable d
* EXPRESSION 
299:    LDC  3,2(6)	Load integer constant 
300:     ST  3,-58(1)	Push index 
* TOFF dec: -59
301:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -58
302:     LD  4,-58(1)	Pop index 
303:    LDA  5,-4(1)	Load address of base of array c
304:    SUB  5,5,4	Compute offset of value 
305:     ST  3,0(5)	Store variable c
* EXPRESSION 
306:    LDC  3,4(6)	Load integer constant 
307:     ST  3,-58(1)	Push index 
* TOFF dec: -59
308:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -58
309:     LD  4,-58(1)	Pop index 
310:    LDA  5,-15(1)	Load address of base of array d
311:    SUB  5,5,4	Compute offset of value 
312:     ST  3,0(5)	Store variable d
* EXPRESSION 
313:    LDC  3,2(6)	Load integer constant 
314:     ST  3,-58(1)	Push index 
* TOFF dec: -59
315:    LDA  3,-26(1)	Load address of base of array y
316:     ST  3,-59(1)	Push left side 
* TOFF dec: -60
317:    LDA  3,-15(1)	Load address of base of array d
318:     ST  3,-60(1)	Push left side 
* TOFF dec: -61
319:    LDA  3,-4(1)	Load address of base of array c
320:     ST  3,-61(1)	Push left side 
* TOFF dec: -62
321:    LDA  3,-15(1)	Load address of base of array d
322:     ST  3,-62(1)	Push left side 
* TOFF dec: -63
323:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -62
324:     LD  4,-62(1)	Pop left into ac1 
325:    SUB  3,4,3	compute location from index 
326:     LD  3,0(3)	Load array element 
* TOFF inc: -61
327:     LD  4,-61(1)	Pop left into ac1 
328:    SUB  3,4,3	compute location from index 
329:     LD  3,0(3)	Load array element 
* TOFF inc: -60
330:     LD  4,-60(1)	Pop left into ac1 
331:    SUB  3,4,3	compute location from index 
332:     LD  3,0(3)	Load array element 
* TOFF inc: -59
333:     LD  4,-59(1)	Pop left into ac1 
334:    SUB  3,4,3	compute location from index 
335:     LD  3,0(3)	Load array element 
* TOFF inc: -58
336:     LD  4,-58(1)	Pop index 
337:    LDA  5,-15(1)	Load address of base of array d
338:    SUB  5,5,4	Compute offset of value 
339:     ST  3,0(5)	Store variable d
* EXPRESSION 
* CALL dog
340:     ST  1,-58(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -59
* TOFF dec room for return ptr: -60
* Param 1
341:    LDA  3,-26(1)	Load address of base of array y
342:     ST  3,-60(1)	Push left side 
* TOFF dec: -61
343:    LDA  3,-15(1)	Load address of base of array d
344:     ST  3,-61(1)	Push left side 
* TOFF dec: -62
345:    LDA  3,-4(1)	Load address of base of array c
346:     ST  3,-62(1)	Push left side 
* TOFF dec: -63
347:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -62
348:     LD  4,-62(1)	Pop left into ac1 
349:    SUB  3,4,3	compute location from index 
350:     LD  3,0(3)	Load array element 
* TOFF inc: -61
351:     LD  4,-61(1)	Pop left into ac1 
352:    SUB  3,4,3	compute location from index 
353:     LD  3,0(3)	Load array element 
* TOFF inc: -60
354:     LD  4,-60(1)	Pop left into ac1 
355:    SUB  3,4,3	compute location from index 
356:     LD  3,0(3)	Load array element 
357:     ST  3,-60(1)	Push parameter 
* TOFF parm dec: -61
* Param 2
358:    LDA  3,-4(1)	Load address of base of array c
359:     ST  3,-61(1)	Push parameter 
* TOFF parm dec: -62
* Param end dog
360:    LDA  1,-58(1)	Ghost frame becomes new active frame 
361:    LDA  3,1(7)	Return address in ac 
362:    JMP  7,-312(7)	CALL dog
363:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -58
* EXPRESSION 
364:    LDC  3,2(6)	Load integer constant 
365:     ST  3,-58(1)	Push index 
* TOFF dec: -59
366:    LDA  3,-4(1)	Load address of base of array c
367:     ST  3,-59(1)	Push left side 
* TOFF dec: -60
368:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -59
369:     LD  4,-59(1)	Pop left into ac1 
370:    SUB  3,4,3	compute location from index 
371:     LD  3,0(3)	Load array element 
* TOFF inc: -58
372:     LD  4,-58(1)	Pop index 
373:    LDA  5,-15(1)	Load address of base of array d
374:    SUB  5,5,4	Compute offset of value 
375:     ST  3,0(5)	Store variable d
* EXPRESSION 
376:    LDC  3,7(6)	Load integer constant 
377:     ST  3,-58(1)	Push index 
* TOFF dec: -59
378:    LDA  3,-26(1)	Load address of base of array y
379:     ST  3,-59(1)	Push left side 
* TOFF dec: -60
380:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -59
381:     LD  4,-59(1)	Pop left into ac1 
382:    SUB  3,4,3	compute location from index 
383:     LD  3,0(3)	Load array element 
* TOFF inc: -58
384:     LD  4,-58(1)	Pop index 
385:    LDA  5,-26(1)	Load address of base of array y
386:    SUB  5,5,4	Compute offset of value 
387:     ST  3,0(5)	Store variable y
* EXPRESSION 
388:    LDC  3,2(6)	Load integer constant 
389:     ST  3,-58(1)	Push index 
* TOFF dec: -59
390:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -58
391:     LD  4,-58(1)	Pop index 
392:    LDA  5,-1(0)	Load address of base of array gl
393:    SUB  5,5,4	Compute offset of value 
394:     ST  3,0(5)	Store variable gl
* EXPRESSION 
395:    LDA  3,-1(0)	Load address of base of array gl
396:     ST  3,-58(1)	Push left side 
* TOFF dec: -59
397:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -58
398:     LD  4,-58(1)	Pop left into ac1 
399:    SUB  3,4,3	compute location from index 
400:     LD  3,0(3)	Load array element 
401:     ST  3,-2(1)	Store variable x
* EXPRESSION 
402:    LDC  3,7(6)	Load integer constant 
403:     ST  3,-58(1)	Push index 
* TOFF dec: -59
404:    LDA  3,-1(0)	Load address of base of array gl
405:     ST  3,-59(1)	Push left side 
* TOFF dec: -60
406:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -59
407:     LD  4,-59(1)	Pop left into ac1 
408:    SUB  3,4,3	compute location from index 
409:     LD  3,0(3)	Load array element 
* TOFF inc: -58
410:     LD  4,-58(1)	Pop index 
411:    LDA  5,-26(1)	Load address of base of array y
412:    SUB  5,5,4	Compute offset of value 
413:     ST  3,0(5)	Store variable y
* EXPRESSION 
414:    LDC  3,7(6)	Load integer constant 
415:     ST  3,-58(1)	Push index 
* TOFF dec: -59
416:    LDA  3,-26(1)	Load address of base of array y
417:     ST  3,-59(1)	Push left side 
* TOFF dec: -60
418:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -59
419:     LD  4,-59(1)	Pop left into ac1 
420:    SUB  3,4,3	compute location from index 
421:     LD  3,0(3)	Load array element 
* TOFF inc: -58
422:     LD  4,-58(1)	Pop index 
423:    LDA  5,-1(0)	Load address of base of array gl
424:    SUB  5,5,4	Compute offset of value 
425:     ST  3,0(5)	Store variable gl
* EXPRESSION 
426:    LDC  3,0(6)	Load integer constant 
427:     ST  3,-58(1)	Push index 
* TOFF dec: -59
428:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -58
429:     LD  4,-58(1)	Pop index 
430:    LDA  5,-26(1)	Load address of base of array y
431:    SUB  5,5,4	Compute offset of value 
432:     ST  3,0(5)	Store variable y
* EXPRESSION 
433:    LDC  3,5(6)	Load integer constant 
434:     ST  3,-58(1)	Push index 
* TOFF dec: -59
435:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -58
436:     LD  4,-58(1)	Pop index 
437:    LDA  5,-15(1)	Load address of base of array d
438:    SUB  5,5,4	Compute offset of value 
439:     ST  3,0(5)	Store variable d
* EXPRESSION 
440:    LDC  3,8(6)	Load integer constant 
441:     ST  3,-58(1)	Push index 
* TOFF dec: -59
442:    LDA  3,-15(1)	Load address of base of array d
443:     ST  3,-59(1)	Push left side 
* TOFF dec: -60
444:    LDA  3,-26(1)	Load address of base of array y
445:     ST  3,-60(1)	Push left side 
* TOFF dec: -61
446:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -60
447:     LD  4,-60(1)	Pop left into ac1 
448:    SUB  3,4,3	compute location from index 
449:     LD  3,0(3)	Load array element 
* TOFF inc: -59
450:     LD  4,-59(1)	Pop left into ac1 
451:    SUB  3,4,3	compute location from index 
452:     LD  3,0(3)	Load array element 
* TOFF inc: -58
453:     LD  4,-58(1)	Pop index 
454:    LDA  5,-4(1)	Load address of base of array c
455:    SUB  5,5,4	Compute offset of value 
456:     ST  3,0(5)	Store variable c
* EXPRESSION 
* CALL output
457:     ST  1,-58(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -59
* TOFF dec room for return ptr: -60
* Param 1
458:    LDA  3,-4(1)	Load address of base of array c
459:     ST  3,-60(1)	Push left side 
* TOFF dec: -61
460:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -60
461:     LD  4,-60(1)	Pop left into ac1 
462:    SUB  3,4,3	compute location from index 
463:     LD  3,0(3)	Load array element 
464:     ST  3,-60(1)	Push parameter 
* TOFF parm dec: -61
* Param end output
465:    LDA  1,-58(1)	Ghost frame becomes new active frame 
466:    LDA  3,1(7)	Return address in ac 
467:    JMP  7,-462(7)	CALL output
468:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -58
* EXPRESSION 
* CALL outnl
469:     ST  1,-58(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -59
* TOFF dec room for return ptr: -60
* Param end outnl
470:    LDA  1,-58(1)	Ghost frame becomes new active frame 
471:    LDA  3,1(7)	Return address in ac 
472:    JMP  7,-439(7)	CALL outnl
473:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -58
* EXPRESSION 
474:    LDC  3,3(6)	Load integer constant 
475:     ST  3,-58(1)	Push index 
* TOFF dec: -59
476:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -58
477:     LD  4,-58(1)	Pop index 
478:    LDA  5,-15(1)	Load address of base of array d
479:    SUB  5,5,4	Compute offset of value 
480:     ST  3,0(5)	Store variable d
* EXPRESSION 
481:    LDC  3,4(6)	Load integer constant 
482:     ST  3,-58(1)	Push index 
* TOFF dec: -59
483:    LDC  3,987(6)	Load integer constant 
* TOFF inc: -58
484:     LD  4,-58(1)	Pop index 
485:    LDA  5,-26(1)	Load address of base of array y
486:    SUB  5,5,4	Compute offset of value 
487:     ST  3,0(5)	Store variable y
* EXPRESSION 
488:    LDC  3,9(6)	Load integer constant 
489:     ST  3,-58(1)	Push index 
* TOFF dec: -59
490:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -58
491:     LD  4,-58(1)	Pop index 
492:    LDA  5,-4(1)	Load address of base of array c
493:    SUB  5,5,4	Compute offset of value 
494:     LD  4,0(5)	load lhs variable c
495:    SUB  3,4,3	op -= 
496:     ST  3,0(5)	Store variable c
* EXPRESSION 
* CALL dog
497:     ST  1,-58(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -59
* TOFF dec room for return ptr: -60
* Param 1
498:    LDA  3,-26(1)	Load address of base of array y
499:     ST  3,-60(1)	Push left side 
* TOFF dec: -61
500:    LDA  3,-15(1)	Load address of base of array d
501:     ST  3,-61(1)	Push left side 
* TOFF dec: -62
502:    LDA  3,-4(1)	Load address of base of array c
503:     ST  3,-62(1)	Push left side 
* TOFF dec: -63
504:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -62
505:     LD  4,-62(1)	Pop left into ac1 
506:    SUB  3,4,3	compute location from index 
507:     LD  3,0(3)	Load array element 
* TOFF inc: -61
508:     LD  4,-61(1)	Pop left into ac1 
509:    SUB  3,4,3	compute location from index 
510:     LD  3,0(3)	Load array element 
* TOFF inc: -60
511:     LD  4,-60(1)	Pop left into ac1 
512:    SUB  3,4,3	compute location from index 
513:     LD  3,0(3)	Load array element 
514:     ST  3,-60(1)	Push parameter 
* TOFF parm dec: -61
* Param 2
515:    LDA  3,-4(1)	Load address of base of array c
516:     ST  3,-61(1)	Push parameter 
* TOFF parm dec: -62
* Param end dog
517:    LDA  1,-58(1)	Ghost frame becomes new active frame 
518:    LDA  3,1(7)	Return address in ac 
519:    JMP  7,-469(7)	CALL dog
520:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -58
* EXPRESSION 
521:    LDA  3,-4(1)	Load address of base of array c
522:     ST  3,-58(1)	Push left side 
* TOFF dec: -59
523:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -58
524:     LD  4,-58(1)	Pop left into ac1 
525:    SUB  3,4,3	compute location from index 
526:     LD  3,0(3)	Load array element 
527:     LD  4,-2(1)	load lhs variable x
528:    ADD  3,4,3	op += 
529:     ST  3,-2(1)	Store variable x
* EXPRESSION 
530:    LDA  3,-4(1)	Load address of base of array c
531:     ST  3,-58(1)	Push left side 
* TOFF dec: -59
532:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -58
533:     LD  4,-58(1)	Pop left into ac1 
534:    SUB  3,4,3	compute location from index 
535:     LD  3,0(3)	Load array element 
536:     LD  4,-2(1)	load lhs variable x
537:    SUB  3,4,3	op -= 
538:     ST  3,-2(1)	Store variable x
* EXPRESSION 
539:    LDC  3,8(6)	Load integer constant 
540:     ST  3,-58(1)	Push index 
* TOFF dec: -59
541:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -58
542:     LD  4,-58(1)	Pop index 
543:    LDA  5,-26(1)	Load address of base of array y
544:    SUB  5,5,4	Compute offset of value 
545:     ST  3,0(5)	Store variable y
* EXPRESSION 
546:    LDC  3,9(6)	Load integer constant 
547:     ST  3,-58(1)	Push index 
* TOFF dec: -59
548:    LDA  3,-26(1)	Load address of base of array y
549:     ST  3,-59(1)	Push left side 
* TOFF dec: -60
* CALL getnxtindex
550:     ST  1,-60(1)	Store fp in ghost frame for getnxtindex
* TOFF dec room for fp: -61
* TOFF dec room for return ptr: -62
* Param 1
551:    LDC  3,7(6)	Load integer constant 
552:     ST  3,-62(1)	Push parameter 
* TOFF parm dec: -63
* Param end getnxtindex
553:    LDA  1,-60(1)	Ghost frame becomes new active frame 
554:    LDA  3,1(7)	Return address in ac 
555:    JMP  7,-457(7)	CALL getnxtindex
556:    LDA  3,0(2)	Save the result in ac 
* Call end getnxtindex
* TOFF set before ghost frame: -60
* TOFF inc: -59
557:     LD  4,-59(1)	Pop left into ac1 
558:    SUB  3,4,3	compute location from index 
559:     LD  3,0(3)	Load array element 
560:     ST  3,-59(1)	Push left side 
* TOFF dec: -60
561:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -59
562:     LD  4,-59(1)	Pop left into ac1 
563:    ADD  3,4,3	Op + 
* TOFF inc: -58
564:     LD  4,-58(1)	Pop index 
565:    LDA  5,-26(1)	Load address of base of array y
566:    SUB  5,5,4	Compute offset of value 
567:     ST  3,0(5)	Store variable y
* EXPRESSION 
* CALL dog
568:     ST  1,-58(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -59
* TOFF dec room for return ptr: -60
* Param 1
569:    LDA  3,-26(1)	Load address of base of array y
570:     ST  3,-60(1)	Push left side 
* TOFF dec: -61
571:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -60
572:     LD  4,-60(1)	Pop left into ac1 
573:    SUB  3,4,3	compute location from index 
574:     LD  3,0(3)	Load array element 
575:     ST  3,-60(1)	Push parameter 
* TOFF parm dec: -61
* Param 2
576:    LDA  3,-26(1)	Load address of base of array y
577:     ST  3,-61(1)	Push parameter 
* TOFF parm dec: -62
* Param end dog
578:    LDA  1,-58(1)	Ghost frame becomes new active frame 
579:    LDA  3,1(7)	Return address in ac 
580:    JMP  7,-530(7)	CALL dog
581:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -58
* EXPRESSION 
582:    LDC  3,5(6)	Load integer constant 
583:     ST  3,-58(1)	Push index 
* TOFF dec: -59
584:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -58
585:     LD  4,-58(1)	Pop index 
586:    LDA  5,-4(1)	Load address of base of array c
587:    SUB  5,5,4	Compute offset of value 
588:     ST  3,0(5)	Store variable c
* EXPRESSION 
589:    LDC  3,0(6)	Load integer constant 
590:     ST  3,-58(1)	Push index 
* TOFF dec: -59
591:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -58
592:     LD  4,-58(1)	Pop index 
593:    LDA  5,-48(1)	Load address of base of array w
594:    SUB  5,5,4	Compute offset of value 
595:     ST  3,0(5)	Store variable w
* EXPRESSION 
596:    LDC  3,3(6)	Load integer constant 
597:     ST  3,-58(1)	Push index 
* TOFF dec: -59
598:    LDC  3,9(6)	Load integer constant 
* TOFF inc: -58
599:     LD  4,-58(1)	Pop index 
600:    LDA  5,-37(1)	Load address of base of array z
601:    SUB  5,5,4	Compute offset of value 
602:     ST  3,0(5)	Store variable z
* EXPRESSION 
603:    LDC  3,9(6)	Load integer constant 
604:     ST  3,-58(1)	Push index 
* TOFF dec: -59
605:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -58
606:     LD  4,-58(1)	Pop index 
607:    LDA  5,-26(1)	Load address of base of array y
608:    SUB  5,5,4	Compute offset of value 
609:     ST  3,0(5)	Store variable y
* EXPRESSION 
610:    LDA  3,-26(1)	Load address of base of array y
611:     ST  3,-58(1)	Push left side 
* TOFF dec: -59
612:    LDA  3,-37(1)	Load address of base of array z
613:     ST  3,-59(1)	Push left side 
* TOFF dec: -60
614:    LDA  3,-48(1)	Load address of base of array w
615:     ST  3,-60(1)	Push left side 
* TOFF dec: -61
616:    LDA  3,-4(1)	Load address of base of array c
617:     ST  3,-61(1)	Push left side 
* TOFF dec: -62
618:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -61
619:     LD  4,-61(1)	Pop left into ac1 
620:    SUB  3,4,3	compute location from index 
621:     LD  3,0(3)	Load array element 
* TOFF inc: -60
622:     LD  4,-60(1)	Pop left into ac1 
623:    SUB  3,4,3	compute location from index 
624:     LD  3,0(3)	Load array element 
* TOFF inc: -59
625:     LD  4,-59(1)	Pop left into ac1 
626:    SUB  3,4,3	compute location from index 
627:     LD  3,0(3)	Load array element 
* TOFF inc: -58
628:     LD  4,-58(1)	Pop left into ac1 
629:    SUB  3,4,3	compute location from index 
630:     LD  3,0(3)	Load array element 
631:     ST  3,-58(1)	Push index 
* TOFF dec: -59
632:    LDC  3,77(6)	Load integer constant 
* TOFF inc: -58
633:     LD  4,-58(1)	Pop index 
634:    LDA  5,-15(1)	Load address of base of array d
635:    SUB  5,5,4	Compute offset of value 
636:     ST  3,0(5)	Store variable d
* EXPRESSION 
637:    LDC  3,9(6)	Load integer constant 
638:     ST  3,-58(1)	Push index 
* TOFF dec: -59
639:    LDA  3,-15(1)	Load address of base of array d
640:     ST  3,-59(1)	Push left side 
* TOFF dec: -60
641:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -59
642:     LD  4,-59(1)	Pop left into ac1 
643:    SUB  3,4,3	compute location from index 
644:     LD  3,0(3)	Load array element 
* TOFF inc: -58
645:     LD  4,-58(1)	Pop index 
646:    LDA  5,-4(1)	Load address of base of array c
647:    SUB  5,5,4	Compute offset of value 
648:     ST  3,0(5)	Store variable c
* EXPRESSION 
* CALL dog
649:     ST  1,-58(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -59
* TOFF dec room for return ptr: -60
* Param 1
650:    LDC  3,66(6)	Load integer constant 
651:     ST  3,-60(1)	Push parameter 
* TOFF parm dec: -61
* Param 2
652:    LDA  3,-4(1)	Load address of base of array c
653:     ST  3,-61(1)	Push parameter 
* TOFF parm dec: -62
* Param end dog
654:    LDA  1,-58(1)	Ghost frame becomes new active frame 
655:    LDA  3,1(7)	Return address in ac 
656:    JMP  7,-606(7)	CALL dog
657:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -58
* COMPOUND 
* TOFF set begin temp space: -60
* Compound Body 
* EXPRESSION 
658:    LDC  3,0(6)	Load integer constant 
659:     ST  3,-58(1)	Store variable p
* TOFF set recover: -58
* END COMPOUND 
* EXPRESSION 
* CALL showIntArray
660:     ST  1,-58(1)	Store fp in ghost frame for showIntArray
* TOFF dec room for fp: -59
* TOFF dec room for return ptr: -60
* Param 1
661:    LDA  3,-4(1)	Load address of base of array c
662:     ST  3,-60(1)	Push parameter 
* TOFF parm dec: -61
* Param 2
663:    LDC  3,10(6)	Load integer constant 
664:     ST  3,-61(1)	Push parameter 
* TOFF parm dec: -62
* Param end showIntArray
665:    LDA  1,-58(1)	Ghost frame becomes new active frame 
666:    LDA  3,1(7)	Return address in ac 
667:    JMP  7,-629(7)	CALL showIntArray
668:    LDA  3,0(2)	Save the result in ac 
* Call end showIntArray
* TOFF set before ghost frame: -58
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
669:    LDC  2,0(6)	Set return value to 0 
670:     LD  3,-1(1)	Load return address 
671:     LD  1,0(1)	Adjust fp 
672:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,672(7)	Jump to init [backpatch] 
* INIT 
673:    LDA  1,-12(0)	set first frame at end of globals 
674:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  gl
675:    LDC  3,10(6)	load size of array gl
676:     ST  3,0(0)	save size of array gl
* END INIT GLOBALS AND STATICS 
677:    LDA  3,1(7)	Return address in ac 
678:    JMP  7,-566(7)	Jump to main 
679:   HALT  0,0,0	DONE! 
* END INIT 
