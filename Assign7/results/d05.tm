* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  d05.c-
* Date compiled:  Sun Dec 13 15:38:27 2026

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
 51:    TGT  3,4,3	Op > 
 52:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 53:     LD  3,-3(1)	Load variable b
 54:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 55:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
 56:     LD  4,-8(1)	Pop left into ac1 
 57:    TLE  3,4,3	Op <= 
 58:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 59:     LD  3,-4(1)	Load variable c
 60:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
 61:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
 62:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
 63:     LD  4,-8(1)	Pop left into ac1 
 64:    AND  3,4,3	Op AND 
* TOFF inc: -7
 65:     LD  4,-7(1)	Pop left into ac1 
 66:     OR  3,4,3	Op OR 
 67:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
 68:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 69:    LDA  3,1(7)	Return address in ac 
 70:    JMP  7,-54(7)	CALL outputb
 71:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
 72:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 73:     LD  3,-2(1)	Load variable a
 74:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 75:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
 76:     LD  4,-7(1)	Pop left into ac1 
 77:    TGT  3,4,3	Op > 
 78:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 79:     LD  3,-3(1)	Load variable b
 80:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 81:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
 82:     LD  4,-8(1)	Pop left into ac1 
 83:    TLE  3,4,3	Op <= 
* TOFF inc: -7
 84:     LD  4,-7(1)	Pop left into ac1 
 85:    AND  3,4,3	Op AND 
 86:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 87:     LD  3,-4(1)	Load variable c
 88:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 89:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
 90:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
 91:     LD  4,-7(1)	Pop left into ac1 
 92:     OR  3,4,3	Op OR 
 93:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
 94:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 95:    LDA  3,1(7)	Return address in ac 
 96:    JMP  7,-80(7)	CALL outputb
 97:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
 98:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 99:     LD  3,-2(1)	Load variable a
100:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
101:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
102:     LD  4,-7(1)	Pop left into ac1 
103:    TGT  3,4,3	Op > 
104:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
105:     LD  3,-3(1)	Load variable b
106:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
107:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
108:     LD  4,-8(1)	Pop left into ac1 
109:    TLE  3,4,3	Op <= 
* TOFF inc: -7
110:     LD  4,-7(1)	Pop left into ac1 
111:    AND  3,4,3	Op AND 
112:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
113:     LD  3,-4(1)	Load variable c
114:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
115:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
116:     LD  4,-8(1)	Pop left into ac1 
117:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
118:     LD  3,-4(1)	Load variable c
119:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
120:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
121:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
122:     LD  4,-8(1)	Pop left into ac1 
123:    AND  3,4,3	Op AND 
* TOFF inc: -7
124:     LD  4,-7(1)	Pop left into ac1 
125:     OR  3,4,3	Op OR 
126:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
127:    LDA  1,-5(1)	Ghost frame becomes new active frame 
128:    LDA  3,1(7)	Return address in ac 
129:    JMP  7,-113(7)	CALL outputb
130:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
131:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
132:     LD  3,-2(1)	Load variable a
133:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
134:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
135:     LD  4,-7(1)	Pop left into ac1 
136:    TGT  3,4,3	Op > 
137:    LDC  4,1(6)	Load 1 
138:    XOR  3,3,4	Op XOR to get logical not 
139:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
140:     LD  3,-3(1)	Load variable b
141:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
142:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
143:     LD  4,-8(1)	Pop left into ac1 
144:    TLE  3,4,3	Op <= 
145:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
146:     LD  3,-4(1)	Load variable c
147:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
148:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
149:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
150:     LD  4,-8(1)	Pop left into ac1 
151:    AND  3,4,3	Op AND 
* TOFF inc: -7
152:     LD  4,-7(1)	Pop left into ac1 
153:     OR  3,4,3	Op OR 
154:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
155:    LDA  1,-5(1)	Ghost frame becomes new active frame 
156:    LDA  3,1(7)	Return address in ac 
157:    JMP  7,-141(7)	CALL outputb
158:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
159:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
160:     LD  3,-2(1)	Load variable a
161:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
162:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
163:     LD  4,-7(1)	Pop left into ac1 
164:    TGT  3,4,3	Op > 
165:    LDC  4,1(6)	Load 1 
166:    XOR  3,3,4	Op XOR to get logical not 
167:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
168:     LD  3,-3(1)	Load variable b
169:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
170:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
171:     LD  4,-8(1)	Pop left into ac1 
172:    TLE  3,4,3	Op <= 
* TOFF inc: -7
173:     LD  4,-7(1)	Pop left into ac1 
174:    AND  3,4,3	Op AND 
175:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
176:     LD  3,-4(1)	Load variable c
177:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
178:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
179:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
180:     LD  4,-7(1)	Pop left into ac1 
181:     OR  3,4,3	Op OR 
182:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
183:    LDA  1,-5(1)	Ghost frame becomes new active frame 
184:    LDA  3,1(7)	Return address in ac 
185:    JMP  7,-169(7)	CALL outputb
186:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
187:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
188:    LDA  1,-5(1)	Ghost frame becomes new active frame 
189:    LDA  3,1(7)	Return address in ac 
190:    JMP  7,-157(7)	CALL outnl
191:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* EXPRESSION 
192:    LDC  3,213(6)	Load integer constant 
193:     ST  3,-3(1)	Store variable b
* EXPRESSION 
194:    LDC  3,11(6)	Load integer constant 
195:     ST  3,-4(1)	Store variable c
* EXPRESSION 
196:    LDC  3,4133(6)	Load integer constant 
197:     ST  3,-2(1)	Store variable a
* EXPRESSION 
* CALL outputb
198:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
199:     LD  3,-2(1)	Load variable a
200:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
201:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
202:     LD  4,-7(1)	Pop left into ac1 
203:    TGT  3,4,3	Op > 
204:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
205:     LD  3,-3(1)	Load variable b
206:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
207:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
208:     LD  4,-8(1)	Pop left into ac1 
209:    TLE  3,4,3	Op <= 
210:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
211:     LD  3,-4(1)	Load variable c
212:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
213:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
214:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
215:     LD  4,-8(1)	Pop left into ac1 
216:    AND  3,4,3	Op AND 
* TOFF inc: -7
217:     LD  4,-7(1)	Pop left into ac1 
218:     OR  3,4,3	Op OR 
219:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
220:    LDA  1,-5(1)	Ghost frame becomes new active frame 
221:    LDA  3,1(7)	Return address in ac 
222:    JMP  7,-206(7)	CALL outputb
223:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
224:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
225:     LD  3,-2(1)	Load variable a
226:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
227:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
228:     LD  4,-7(1)	Pop left into ac1 
229:    TGT  3,4,3	Op > 
230:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
231:     LD  3,-3(1)	Load variable b
232:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
233:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
234:     LD  4,-8(1)	Pop left into ac1 
235:    TLE  3,4,3	Op <= 
* TOFF inc: -7
236:     LD  4,-7(1)	Pop left into ac1 
237:    AND  3,4,3	Op AND 
238:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
239:     LD  3,-4(1)	Load variable c
240:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
241:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
242:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
243:     LD  4,-7(1)	Pop left into ac1 
244:     OR  3,4,3	Op OR 
245:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
246:    LDA  1,-5(1)	Ghost frame becomes new active frame 
247:    LDA  3,1(7)	Return address in ac 
248:    JMP  7,-232(7)	CALL outputb
249:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
250:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
251:     LD  3,-2(1)	Load variable a
252:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
253:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
254:     LD  4,-7(1)	Pop left into ac1 
255:    TGT  3,4,3	Op > 
256:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
257:     LD  3,-3(1)	Load variable b
258:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
259:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
260:     LD  4,-8(1)	Pop left into ac1 
261:    TLE  3,4,3	Op <= 
* TOFF inc: -7
262:     LD  4,-7(1)	Pop left into ac1 
263:    AND  3,4,3	Op AND 
264:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
265:     LD  3,-4(1)	Load variable c
266:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
267:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
268:     LD  4,-8(1)	Pop left into ac1 
269:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
270:     LD  3,-4(1)	Load variable c
271:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
272:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
273:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
274:     LD  4,-8(1)	Pop left into ac1 
275:    AND  3,4,3	Op AND 
* TOFF inc: -7
276:     LD  4,-7(1)	Pop left into ac1 
277:     OR  3,4,3	Op OR 
278:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
279:    LDA  1,-5(1)	Ghost frame becomes new active frame 
280:    LDA  3,1(7)	Return address in ac 
281:    JMP  7,-265(7)	CALL outputb
282:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
283:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
284:     LD  3,-2(1)	Load variable a
285:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
286:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
287:     LD  4,-7(1)	Pop left into ac1 
288:    TGT  3,4,3	Op > 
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
296:    TLE  3,4,3	Op <= 
297:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
298:     LD  3,-4(1)	Load variable c
299:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
300:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
301:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
302:     LD  4,-8(1)	Pop left into ac1 
303:    AND  3,4,3	Op AND 
* TOFF inc: -7
304:     LD  4,-7(1)	Pop left into ac1 
305:     OR  3,4,3	Op OR 
306:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
307:    LDA  1,-5(1)	Ghost frame becomes new active frame 
308:    LDA  3,1(7)	Return address in ac 
309:    JMP  7,-293(7)	CALL outputb
310:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
311:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
312:     LD  3,-2(1)	Load variable a
313:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
314:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
315:     LD  4,-7(1)	Pop left into ac1 
316:    TGT  3,4,3	Op > 
317:    LDC  4,1(6)	Load 1 
318:    XOR  3,3,4	Op XOR to get logical not 
319:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
320:     LD  3,-3(1)	Load variable b
321:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
322:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
323:     LD  4,-8(1)	Pop left into ac1 
324:    TLE  3,4,3	Op <= 
* TOFF inc: -7
325:     LD  4,-7(1)	Pop left into ac1 
326:    AND  3,4,3	Op AND 
327:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
328:     LD  3,-4(1)	Load variable c
329:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
330:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
331:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
332:     LD  4,-7(1)	Pop left into ac1 
333:     OR  3,4,3	Op OR 
334:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
335:    LDA  1,-5(1)	Ghost frame becomes new active frame 
336:    LDA  3,1(7)	Return address in ac 
337:    JMP  7,-321(7)	CALL outputb
338:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
339:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
340:    LDA  1,-5(1)	Ghost frame becomes new active frame 
341:    LDA  3,1(7)	Return address in ac 
342:    JMP  7,-309(7)	CALL outnl
343:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* EXPRESSION 
344:    LDC  3,11(6)	Load integer constant 
345:     ST  3,-3(1)	Store variable b
* EXPRESSION 
346:    LDC  3,213(6)	Load integer constant 
347:     ST  3,-4(1)	Store variable c
* EXPRESSION 
348:    LDC  3,4133(6)	Load integer constant 
349:     ST  3,-2(1)	Store variable a
* EXPRESSION 
* CALL outputb
350:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
351:     LD  3,-2(1)	Load variable a
352:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
353:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
354:     LD  4,-7(1)	Pop left into ac1 
355:    TGT  3,4,3	Op > 
356:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
357:     LD  3,-3(1)	Load variable b
358:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
359:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
360:     LD  4,-8(1)	Pop left into ac1 
361:    TLE  3,4,3	Op <= 
362:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
363:     LD  3,-4(1)	Load variable c
364:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
365:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
366:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
367:     LD  4,-8(1)	Pop left into ac1 
368:    AND  3,4,3	Op AND 
* TOFF inc: -7
369:     LD  4,-7(1)	Pop left into ac1 
370:     OR  3,4,3	Op OR 
371:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
372:    LDA  1,-5(1)	Ghost frame becomes new active frame 
373:    LDA  3,1(7)	Return address in ac 
374:    JMP  7,-358(7)	CALL outputb
375:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
376:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
377:     LD  3,-2(1)	Load variable a
378:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
379:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
380:     LD  4,-7(1)	Pop left into ac1 
381:    TGT  3,4,3	Op > 
382:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
383:     LD  3,-3(1)	Load variable b
384:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
385:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
386:     LD  4,-8(1)	Pop left into ac1 
387:    TLE  3,4,3	Op <= 
* TOFF inc: -7
388:     LD  4,-7(1)	Pop left into ac1 
389:    AND  3,4,3	Op AND 
390:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
391:     LD  3,-4(1)	Load variable c
392:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
393:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
394:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
395:     LD  4,-7(1)	Pop left into ac1 
396:     OR  3,4,3	Op OR 
397:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
398:    LDA  1,-5(1)	Ghost frame becomes new active frame 
399:    LDA  3,1(7)	Return address in ac 
400:    JMP  7,-384(7)	CALL outputb
401:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
402:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
403:     LD  3,-2(1)	Load variable a
404:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
405:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
406:     LD  4,-7(1)	Pop left into ac1 
407:    TGT  3,4,3	Op > 
408:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
409:     LD  3,-3(1)	Load variable b
410:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
411:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
412:     LD  4,-8(1)	Pop left into ac1 
413:    TLE  3,4,3	Op <= 
* TOFF inc: -7
414:     LD  4,-7(1)	Pop left into ac1 
415:    AND  3,4,3	Op AND 
416:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
417:     LD  3,-4(1)	Load variable c
418:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
419:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
420:     LD  4,-8(1)	Pop left into ac1 
421:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
422:     LD  3,-4(1)	Load variable c
423:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
424:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
425:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
426:     LD  4,-8(1)	Pop left into ac1 
427:    AND  3,4,3	Op AND 
* TOFF inc: -7
428:     LD  4,-7(1)	Pop left into ac1 
429:     OR  3,4,3	Op OR 
430:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
431:    LDA  1,-5(1)	Ghost frame becomes new active frame 
432:    LDA  3,1(7)	Return address in ac 
433:    JMP  7,-417(7)	CALL outputb
434:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
435:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
436:     LD  3,-2(1)	Load variable a
437:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
438:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
439:     LD  4,-7(1)	Pop left into ac1 
440:    TGT  3,4,3	Op > 
441:    LDC  4,1(6)	Load 1 
442:    XOR  3,3,4	Op XOR to get logical not 
443:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
444:     LD  3,-3(1)	Load variable b
445:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
446:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
447:     LD  4,-8(1)	Pop left into ac1 
448:    TLE  3,4,3	Op <= 
449:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
450:     LD  3,-4(1)	Load variable c
451:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
452:     LD  3,-2(1)	Load variable a
* TOFF inc: -9
453:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
454:     LD  4,-8(1)	Pop left into ac1 
455:    AND  3,4,3	Op AND 
* TOFF inc: -7
456:     LD  4,-7(1)	Pop left into ac1 
457:     OR  3,4,3	Op OR 
458:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
459:    LDA  1,-5(1)	Ghost frame becomes new active frame 
460:    LDA  3,1(7)	Return address in ac 
461:    JMP  7,-445(7)	CALL outputb
462:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
463:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
464:     LD  3,-2(1)	Load variable a
465:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
466:     LD  3,-3(1)	Load variable b
* TOFF inc: -7
467:     LD  4,-7(1)	Pop left into ac1 
468:    TGT  3,4,3	Op > 
469:    LDC  4,1(6)	Load 1 
470:    XOR  3,3,4	Op XOR to get logical not 
471:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
472:     LD  3,-3(1)	Load variable b
473:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
474:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
475:     LD  4,-8(1)	Pop left into ac1 
476:    TLE  3,4,3	Op <= 
* TOFF inc: -7
477:     LD  4,-7(1)	Pop left into ac1 
478:    AND  3,4,3	Op AND 
479:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
480:     LD  3,-4(1)	Load variable c
481:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
482:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
483:     LD  4,-8(1)	Pop left into ac1 
* TOFF inc: -7
484:     LD  4,-7(1)	Pop left into ac1 
485:     OR  3,4,3	Op OR 
486:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
487:    LDA  1,-5(1)	Ghost frame becomes new active frame 
488:    LDA  3,1(7)	Return address in ac 
489:    JMP  7,-473(7)	CALL outputb
490:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
491:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
492:    LDA  1,-5(1)	Ghost frame becomes new active frame 
493:    LDA  3,1(7)	Return address in ac 
494:    JMP  7,-461(7)	CALL outnl
495:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
496:    LDC  2,0(6)	Set return value to 0 
497:     LD  3,-1(1)	Load return address 
498:     LD  1,0(1)	Adjust fp 
499:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,499(7)	Jump to init [backpatch] 
* INIT 
500:    LDA  1,0(0)	set first frame at end of globals 
501:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
502:    LDA  3,1(7)	Return address in ac 
503:    JMP  7,-465(7)	Jump to main 
504:   HALT  0,0,0	DONE! 
* END INIT 
