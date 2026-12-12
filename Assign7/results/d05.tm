* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  d05.c-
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
* FUNCTION main
* TOFF set beginning of frame: -2
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
 40:    LDC  3,213(6)	Load integer constant 
 41:     ST  3,-2(1)	Store variable a
* EXPRESSION 
 42:    LDC  3,11(6)	Load integer constant 
 43:     ST  3,-3(1)	Store variable b
* EXPRESSION 
 44:    LDC  3,4133(6)	Load integer constant 
 45:     ST  3,-4(1)	Store variable c
* EXPRESSION 
* CALL outputb
 46:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 47:     LD  3,-2(1)	Load variable a
 48:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 49:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
 50:     LD  4,-7(1)	Pop left into ac1 
 51:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 52:     LD  3,-3(1)	Load variable b
 53:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 54:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
 55:     LD  4,-8(1)	Pop left into ac1 
 56:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 57:     LD  3,-4(1)	Load variable c
 58:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
 59:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
 60:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
 61:     LD  4,-8(1)	Pop left into ac1 
 62:    AND  3,4,3	Op AND 
* TOFF inc: -7
 63:     LD  4,-7(1)	Pop left into ac1 
 64:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
 65:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 66:    LDA  3,1(7)	Return address in ac 
 67:    JMP  7,-51(7)	CALL outputb
 68:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
 69:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 70:     LD  3,-2(1)	Load variable a
 71:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 72:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
 73:     LD  4,-7(1)	Pop left into ac1 
 74:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 75:     LD  3,-3(1)	Load variable b
 76:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 77:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
 78:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
 79:     LD  4,-7(1)	Pop left into ac1 
 80:    AND  3,4,3	Op AND 
 81:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 82:     LD  3,-4(1)	Load variable c
 83:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 84:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
 85:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
 86:     LD  4,-7(1)	Pop left into ac1 
 87:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
 88:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 89:    LDA  3,1(7)	Return address in ac 
 90:    JMP  7,-74(7)	CALL outputb
 91:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
 92:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 93:     LD  3,-2(1)	Load variable a
 94:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 95:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
 96:     LD  4,-7(1)	Pop left into ac1 
 97:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 98:     LD  3,-3(1)	Load variable b
 99:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
100:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
101:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
102:     LD  4,-7(1)	Pop left into ac1 
103:    AND  3,4,3	Op AND 
104:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
105:     LD  3,-4(1)	Load variable c
106:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
107:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
108:     LD  4,-8(1)	Pop left into ac1 
109:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
110:     LD  3,-4(1)	Load variable c
111:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
112:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
113:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
114:     LD  4,-8(1)	Pop left into ac1 
115:    AND  3,4,3	Op AND 
* TOFF inc: -7
116:     LD  4,-7(1)	Pop left into ac1 
117:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
118:    LDA  1,-5(1)	Ghost frame becomes new active frame 
119:    LDA  3,1(7)	Return address in ac 
120:    JMP  7,-104(7)	CALL outputb
121:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
122:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
123:     LD  3,-2(1)	Load variable a
124:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
125:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
126:     LD  4,-7(1)	Pop left into ac1 
127:    LDC  4,1(6)	Load 1 
128:    XOR  3,3,4	Op XOR to get logical not 
129:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
130:     LD  3,-3(1)	Load variable b
131:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
132:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
133:     LD  4,-8(1)	Pop left into ac1 
134:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
135:     LD  3,-4(1)	Load variable c
136:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
137:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
138:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
139:     LD  4,-8(1)	Pop left into ac1 
140:    AND  3,4,3	Op AND 
* TOFF inc: -7
141:     LD  4,-7(1)	Pop left into ac1 
142:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
143:    LDA  1,-5(1)	Ghost frame becomes new active frame 
144:    LDA  3,1(7)	Return address in ac 
145:    JMP  7,-129(7)	CALL outputb
146:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
147:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
148:     LD  3,-2(1)	Load variable a
149:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
150:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
151:     LD  4,-7(1)	Pop left into ac1 
152:    LDC  4,1(6)	Load 1 
153:    XOR  3,3,4	Op XOR to get logical not 
154:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
155:     LD  3,-3(1)	Load variable b
156:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
157:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
158:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
159:     LD  4,-7(1)	Pop left into ac1 
160:    AND  3,4,3	Op AND 
161:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
162:     LD  3,-4(1)	Load variable c
163:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
164:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
165:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
166:     LD  4,-7(1)	Pop left into ac1 
167:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
168:    LDA  1,-5(1)	Ghost frame becomes new active frame 
169:    LDA  3,1(7)	Return address in ac 
170:    JMP  7,-154(7)	CALL outputb
171:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
172:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
173:    LDA  1,-5(1)	Ghost frame becomes new active frame 
174:    LDA  3,1(7)	Return address in ac 
175:    JMP  7,-142(7)	CALL outnl
176:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* EXPRESSION 
177:    LDC  3,213(6)	Load integer constant 
178:     ST  3,-3(1)	Store variable b
* EXPRESSION 
179:    LDC  3,11(6)	Load integer constant 
180:     ST  3,-4(1)	Store variable c
* EXPRESSION 
181:    LDC  3,4133(6)	Load integer constant 
182:     ST  3,-2(1)	Store variable a
* EXPRESSION 
* CALL outputb
183:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
184:     LD  3,-2(1)	Load variable a
185:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
186:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
187:     LD  4,-7(1)	Pop left into ac1 
188:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
189:     LD  3,-3(1)	Load variable b
190:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
191:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
192:     LD  4,-8(1)	Pop left into ac1 
193:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
194:     LD  3,-4(1)	Load variable c
195:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
196:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
197:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
198:     LD  4,-8(1)	Pop left into ac1 
199:    AND  3,4,3	Op AND 
* TOFF inc: -7
200:     LD  4,-7(1)	Pop left into ac1 
201:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
202:    LDA  1,-5(1)	Ghost frame becomes new active frame 
203:    LDA  3,1(7)	Return address in ac 
204:    JMP  7,-188(7)	CALL outputb
205:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
206:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
207:     LD  3,-2(1)	Load variable a
208:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
209:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
210:     LD  4,-7(1)	Pop left into ac1 
211:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
212:     LD  3,-3(1)	Load variable b
213:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
214:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
215:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
216:     LD  4,-7(1)	Pop left into ac1 
217:    AND  3,4,3	Op AND 
218:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
219:     LD  3,-4(1)	Load variable c
220:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
221:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
222:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
223:     LD  4,-7(1)	Pop left into ac1 
224:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
225:    LDA  1,-5(1)	Ghost frame becomes new active frame 
226:    LDA  3,1(7)	Return address in ac 
227:    JMP  7,-211(7)	CALL outputb
228:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
229:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
230:     LD  3,-2(1)	Load variable a
231:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
232:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
233:     LD  4,-7(1)	Pop left into ac1 
234:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
235:     LD  3,-3(1)	Load variable b
236:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
237:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
238:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
239:     LD  4,-7(1)	Pop left into ac1 
240:    AND  3,4,3	Op AND 
241:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
242:     LD  3,-4(1)	Load variable c
243:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
244:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
245:     LD  4,-8(1)	Pop left into ac1 
246:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
247:     LD  3,-4(1)	Load variable c
248:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
249:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
250:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
251:     LD  4,-8(1)	Pop left into ac1 
252:    AND  3,4,3	Op AND 
* TOFF inc: -7
253:     LD  4,-7(1)	Pop left into ac1 
254:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
255:    LDA  1,-5(1)	Ghost frame becomes new active frame 
256:    LDA  3,1(7)	Return address in ac 
257:    JMP  7,-241(7)	CALL outputb
258:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
259:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
260:     LD  3,-2(1)	Load variable a
261:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
262:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
263:     LD  4,-7(1)	Pop left into ac1 
264:    LDC  4,1(6)	Load 1 
265:    XOR  3,3,4	Op XOR to get logical not 
266:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
267:     LD  3,-3(1)	Load variable b
268:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
269:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
270:     LD  4,-8(1)	Pop left into ac1 
271:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
272:     LD  3,-4(1)	Load variable c
273:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
274:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
275:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
276:     LD  4,-8(1)	Pop left into ac1 
277:    AND  3,4,3	Op AND 
* TOFF inc: -7
278:     LD  4,-7(1)	Pop left into ac1 
279:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
280:    LDA  1,-5(1)	Ghost frame becomes new active frame 
281:    LDA  3,1(7)	Return address in ac 
282:    JMP  7,-266(7)	CALL outputb
283:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
284:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
285:     LD  3,-2(1)	Load variable a
286:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
287:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
288:     LD  4,-7(1)	Pop left into ac1 
289:    LDC  4,1(6)	Load 1 
290:    XOR  3,3,4	Op XOR to get logical not 
291:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
292:     LD  3,-3(1)	Load variable b
293:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
294:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
295:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
296:     LD  4,-7(1)	Pop left into ac1 
297:    AND  3,4,3	Op AND 
298:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
299:     LD  3,-4(1)	Load variable c
300:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
301:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
302:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
303:     LD  4,-7(1)	Pop left into ac1 
304:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
305:    LDA  1,-5(1)	Ghost frame becomes new active frame 
306:    LDA  3,1(7)	Return address in ac 
307:    JMP  7,-291(7)	CALL outputb
308:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
309:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
310:    LDA  1,-5(1)	Ghost frame becomes new active frame 
311:    LDA  3,1(7)	Return address in ac 
312:    JMP  7,-279(7)	CALL outnl
313:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* EXPRESSION 
314:    LDC  3,11(6)	Load integer constant 
315:     ST  3,-3(1)	Store variable b
* EXPRESSION 
316:    LDC  3,213(6)	Load integer constant 
317:     ST  3,-4(1)	Store variable c
* EXPRESSION 
318:    LDC  3,4133(6)	Load integer constant 
319:     ST  3,-2(1)	Store variable a
* EXPRESSION 
* CALL outputb
320:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
321:     LD  3,-2(1)	Load variable a
322:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
323:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
324:     LD  4,-7(1)	Pop left into ac1 
325:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
326:     LD  3,-3(1)	Load variable b
327:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
328:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
329:     LD  4,-8(1)	Pop left into ac1 
330:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
331:     LD  3,-4(1)	Load variable c
332:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
333:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
334:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
335:     LD  4,-8(1)	Pop left into ac1 
336:    AND  3,4,3	Op AND 
* TOFF inc: -7
337:     LD  4,-7(1)	Pop left into ac1 
338:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
339:    LDA  1,-5(1)	Ghost frame becomes new active frame 
340:    LDA  3,1(7)	Return address in ac 
341:    JMP  7,-325(7)	CALL outputb
342:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
343:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
344:     LD  3,-2(1)	Load variable a
345:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
346:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
347:     LD  4,-7(1)	Pop left into ac1 
348:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
349:     LD  3,-3(1)	Load variable b
350:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
351:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
352:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
353:     LD  4,-7(1)	Pop left into ac1 
354:    AND  3,4,3	Op AND 
355:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
356:     LD  3,-4(1)	Load variable c
357:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
358:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
359:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
360:     LD  4,-7(1)	Pop left into ac1 
361:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
362:    LDA  1,-5(1)	Ghost frame becomes new active frame 
363:    LDA  3,1(7)	Return address in ac 
364:    JMP  7,-348(7)	CALL outputb
365:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
366:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
367:     LD  3,-2(1)	Load variable a
368:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
369:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
370:     LD  4,-7(1)	Pop left into ac1 
371:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
372:     LD  3,-3(1)	Load variable b
373:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
374:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
375:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
376:     LD  4,-7(1)	Pop left into ac1 
377:    AND  3,4,3	Op AND 
378:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
379:     LD  3,-4(1)	Load variable c
380:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
381:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
382:     LD  4,-8(1)	Pop left into ac1 
383:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
384:     LD  3,-4(1)	Load variable c
385:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
386:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
387:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
388:     LD  4,-8(1)	Pop left into ac1 
389:    AND  3,4,3	Op AND 
* TOFF inc: -7
390:     LD  4,-7(1)	Pop left into ac1 
391:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
392:    LDA  1,-5(1)	Ghost frame becomes new active frame 
393:    LDA  3,1(7)	Return address in ac 
394:    JMP  7,-378(7)	CALL outputb
395:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
396:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
397:     LD  3,-2(1)	Load variable a
398:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
399:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
400:     LD  4,-7(1)	Pop left into ac1 
401:    LDC  4,1(6)	Load 1 
402:    XOR  3,3,4	Op XOR to get logical not 
403:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
404:     LD  3,-3(1)	Load variable b
405:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
406:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
407:     LD  4,-8(1)	Pop left into ac1 
408:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
409:     LD  3,-4(1)	Load variable c
410:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
411:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
412:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
413:     LD  4,-8(1)	Pop left into ac1 
414:    AND  3,4,3	Op AND 
* TOFF inc: -7
415:     LD  4,-7(1)	Pop left into ac1 
416:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
417:    LDA  1,-5(1)	Ghost frame becomes new active frame 
418:    LDA  3,1(7)	Return address in ac 
419:    JMP  7,-403(7)	CALL outputb
420:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
421:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
422:     LD  3,-2(1)	Load variable a
423:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
424:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
425:     LD  4,-7(1)	Pop left into ac1 
426:    LDC  4,1(6)	Load 1 
427:    XOR  3,3,4	Op XOR to get logical not 
428:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
429:     LD  3,-3(1)	Load variable b
430:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
431:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
432:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
433:     LD  4,-7(1)	Pop left into ac1 
434:    AND  3,4,3	Op AND 
435:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
436:     LD  3,-4(1)	Load variable c
437:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
438:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
439:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
440:     LD  4,-7(1)	Pop left into ac1 
441:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
442:    LDA  1,-5(1)	Ghost frame becomes new active frame 
443:    LDA  3,1(7)	Return address in ac 
444:    JMP  7,-428(7)	CALL outputb
445:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
446:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
447:    LDA  1,-5(1)	Ghost frame becomes new active frame 
448:    LDA  3,1(7)	Return address in ac 
449:    JMP  7,-416(7)	CALL outnl
450:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
451:    LDC  2,0(6)	Set return value to 0 
452:     LD  3,-1(1)	Load return address 
453:     LD  1,0(1)	Adjust fp 
454:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,454(7)	Jump to init [backpatch] 
* INIT 
455:    LDA  1,0(0)	set first frame at end of globals 
456:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
457:    LDA  3,1(7)	Return address in ac 
458:    JMP  7,-420(7)	Jump to main 
459:   HALT  0,0,0	DONE! 
* END INIT 
