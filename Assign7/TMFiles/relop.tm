* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  relop.c-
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
* FUNCTION main
* TOFF set beginning of frame: -2
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* WHILE 
 40:     LD  3,-2(1)	Load variable x
 41:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 42:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
 43:     LD  4,-8(1)	Pop left into ac1 
 44:    TLT  3,4,3	Op < 
 45:    JNZ  3,1(7)	Jump to while part 
* DO 
 47:    JMP  7,-8(7)	go to beginning of loop 
 46:    JMP  7,1(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
 48:     LD  3,-2(1)	Load variable x
 49:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 50:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
 51:     LD  4,-8(1)	Pop left into ac1 
 52:    TGT  3,4,3	Op > 
 53:    JNZ  3,1(7)	Jump to while part 
* DO 
 55:    JMP  7,-8(7)	go to beginning of loop 
 54:    JMP  7,1(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
 56:     LD  3,-2(1)	Load variable x
 57:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 58:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
 59:     LD  4,-8(1)	Pop left into ac1 
 60:    TLT  3,4,3	Op < 
 61:    LDC  4,1(6)	Load 1 
 62:    XOR  3,3,4	Op XOR to get logical not 
 63:    JNZ  3,1(7)	Jump to while part 
* DO 
 65:    JMP  7,-10(7)	go to beginning of loop 
 64:    JMP  7,1(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
 66:     LD  3,-2(1)	Load variable x
 67:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 68:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
 69:     LD  4,-8(1)	Pop left into ac1 
 70:    TGT  3,4,3	Op > 
 71:    JNZ  3,1(7)	Jump to while part 
* DO 
 73:    JMP  7,-8(7)	go to beginning of loop 
 72:    JMP  7,1(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
 74:     LD  3,-2(1)	Load variable x
 75:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 76:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
 77:     LD  4,-8(1)	Pop left into ac1 
 78:    TEQ  3,4,3	Op == 
 79:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* TOFF set recover: -8
* END COMPOUND 
 81:    JMP  7,-8(7)	go to beginning of loop 
 80:    JMP  7,1(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
 82:     LD  3,-2(1)	Load variable x
 83:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 84:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
 85:     LD  4,-8(1)	Pop left into ac1 
 86:    TLE  3,4,3	Op <= 
 87:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* TOFF set recover: -8
* END COMPOUND 
 89:    JMP  7,-8(7)	go to beginning of loop 
 88:    JMP  7,1(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
 90:     LD  3,-2(1)	Load variable x
 91:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 92:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
 93:     LD  4,-8(1)	Pop left into ac1 
 94:    TGE  3,4,3	Op >= 
 95:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* EXPRESSION 
 97:    LDC  3,4(6)	Load integer constant 
 98:     ST  3,-8(1)	Store variable x
* TOFF set recover: -8
* END COMPOUND 
 99:    JMP  7,-10(7)	go to beginning of loop 
 96:    JMP  7,3(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
100:     LD  3,-2(1)	Load variable x
101:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
102:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
103:     LD  4,-8(1)	Pop left into ac1 
104:    TNE  3,4,3	Op != 
105:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
107:     LD  3,-2(1)	Load variable x
108:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
109:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
110:     LD  4,-8(1)	Pop left into ac1 
111:    TEQ  3,4,3	Op == 
112:    JNZ  3,1(7)	Jump to while part 
* DO 
114:    JMP  7,-8(7)	go to beginning of loop 
113:    JMP  7,1(7)	Jump past loop [backpatch] 
* END WHILE 
115:    JMP  7,-16(7)	go to beginning of loop 
106:    JMP  7,9(7)	Jump past loop [backpatch] 
* END WHILE 
* IF 
116:     LD  3,-2(1)	Load variable x
117:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
118:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
119:     LD  4,-8(1)	Pop left into ac1 
120:    TGT  3,4,3	Op > 
* THEN 
121:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
122:     LD  3,-2(1)	Load variable x
123:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
124:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
125:     LD  4,-8(1)	Pop left into ac1 
126:    TEQ  3,4,3	Op == 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* TOFF set recover: -8
* END COMPOUND 
127:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
128:     LD  3,-2(1)	Load variable x
129:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
130:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
131:     LD  4,-8(1)	Pop left into ac1 
132:    TLE  3,4,3	Op <= 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* TOFF set recover: -8
* END COMPOUND 
133:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
134:     LD  3,-2(1)	Load variable x
135:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
136:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
137:     LD  4,-8(1)	Pop left into ac1 
138:    TGE  3,4,3	Op >= 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* EXPRESSION 
140:    LDC  3,4(6)	Load integer constant 
141:     ST  3,-8(1)	Store variable x
* TOFF set recover: -8
* END COMPOUND 
139:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
142:     LD  3,-2(1)	Load variable x
143:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
144:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
145:     LD  4,-8(1)	Pop left into ac1 
146:    TNE  3,4,3	Op != 
* THEN 
* WHILE 
148:     LD  3,-2(1)	Load variable x
149:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
150:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
151:     LD  4,-8(1)	Pop left into ac1 
152:    TEQ  3,4,3	Op == 
153:    JNZ  3,1(7)	Jump to while part 
* DO 
155:    JMP  7,-8(7)	go to beginning of loop 
154:    JMP  7,1(7)	Jump past loop [backpatch] 
* END WHILE 
147:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
156:     LD  3,-2(1)	Load variable x
157:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
158:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
159:     LD  4,-8(1)	Pop left into ac1 
160:    TGT  3,4,3	Op > 
* THEN 
161:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
162:     LD  3,-2(1)	Load variable x
163:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
164:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
165:     LD  4,-8(1)	Pop left into ac1 
166:    TGT  3,4,3	Op > 
* THEN 
167:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
168:     LD  3,-2(1)	Load variable x
169:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
170:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
171:     LD  4,-8(1)	Pop left into ac1 
172:    TEQ  3,4,3	Op == 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* TOFF set recover: -8
* END COMPOUND 
173:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* TOFF set recover: -8
* END COMPOUND 
174:    JMP  7,0(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
175:     LD  3,-2(1)	Load variable x
176:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
177:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
178:     LD  4,-8(1)	Pop left into ac1 
179:    TLT  3,4,3	Op < 
* THEN 
* IF 
181:     LD  3,-2(1)	Load variable x
182:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
183:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
184:     LD  4,-8(1)	Pop left into ac1 
185:    TGT  3,4,3	Op > 
* THEN 
* EXPRESSION 
187:    LDC  3,2(6)	Load integer constant 
188:     ST  3,-2(1)	Store variable x
186:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
190:    LDC  3,3(6)	Load integer constant 
191:     ST  3,-2(1)	Store variable x
189:    JMP  7,2(7)	Jump around the ELSE [backpatch] 
* END IF 
180:    JZR  3,11(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
192:     LD  3,-2(1)	Load variable x
193:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
194:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
195:     LD  4,-8(1)	Pop left into ac1 
196:    TLT  3,4,3	Op < 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* IF 
198:     LD  3,-2(1)	Load variable x
199:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
200:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
201:     LD  4,-8(1)	Pop left into ac1 
202:    TGT  3,4,3	Op > 
* THEN 
* EXPRESSION 
204:    LDC  3,2(6)	Load integer constant 
205:     ST  3,-2(1)	Store variable x
203:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* END IF 
* TOFF set recover: -8
* END COMPOUND 
197:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
207:    LDC  3,3(6)	Load integer constant 
208:     ST  3,-2(1)	Store variable x
206:    JMP  7,2(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
209:     LD  3,-6(1)	Load variable b
* THEN 
210:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
211:     LD  3,-6(1)	Load variable b
212:    LDC  4,1(6)	Load 1 
213:    XOR  3,3,4	Op XOR to get logical not 
* THEN 
214:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
215:     LD  3,-5(1)	Load variable a
216:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
217:     LD  3,-6(1)	Load variable b
* TOFF inc: -8
218:     LD  4,-8(1)	Pop left into ac1 
219:    AND  3,4,3	Op AND 
* THEN 
220:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
221:     LD  3,-5(1)	Load variable a
222:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
223:     LD  3,-6(1)	Load variable b
* TOFF inc: -8
224:     LD  4,-8(1)	Pop left into ac1 
225:     OR  3,4,3	Op OR 
* THEN 
226:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
227:     LD  3,-5(1)	Load variable a
228:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
229:     LD  3,-6(1)	Load variable b
230:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
231:     LD  3,-7(1)	Load variable c
* TOFF inc: -9
232:     LD  4,-9(1)	Pop left into ac1 
233:    AND  3,4,3	Op AND 
* TOFF inc: -8
234:     LD  4,-8(1)	Pop left into ac1 
235:     OR  3,4,3	Op OR 
* THEN 
236:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
237:     LD  3,-5(1)	Load variable a
238:    LDC  4,1(6)	Load 1 
239:    XOR  3,3,4	Op XOR to get logical not 
240:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
241:     LD  3,-6(1)	Load variable b
* TOFF inc: -8
242:     LD  4,-8(1)	Pop left into ac1 
243:     OR  3,4,3	Op OR 
* THEN 
244:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
245:     LD  3,-2(1)	Load variable x
246:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
247:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
248:     LD  4,-8(1)	Pop left into ac1 
249:    TGT  3,4,3	Op > 
250:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
251:     LD  3,-3(1)	Load variable y
252:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
253:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
254:     LD  4,-9(1)	Pop left into ac1 
255:    TGT  3,4,3	Op > 
* TOFF inc: -8
256:     LD  4,-8(1)	Pop left into ac1 
257:    AND  3,4,3	Op AND 
* THEN 
258:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
259:     LD  3,-2(1)	Load variable x
260:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
261:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
262:     LD  4,-8(1)	Pop left into ac1 
263:    TGT  3,4,3	Op > 
264:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
265:     LD  3,-3(1)	Load variable y
266:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
267:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
268:     LD  4,-9(1)	Pop left into ac1 
269:    TGT  3,4,3	Op > 
* TOFF inc: -8
270:     LD  4,-8(1)	Pop left into ac1 
271:     OR  3,4,3	Op OR 
* THEN 
272:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
273:     LD  3,-2(1)	Load variable x
274:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
275:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
276:     LD  4,-8(1)	Pop left into ac1 
277:    TGT  3,4,3	Op > 
278:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
279:     LD  3,-3(1)	Load variable y
280:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
281:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
282:     LD  4,-9(1)	Pop left into ac1 
283:    TGT  3,4,3	Op > 
* TOFF inc: -8
284:     LD  4,-8(1)	Pop left into ac1 
285:    AND  3,4,3	Op AND 
286:     ST  3,-7(1)	Store variable c
* EXPRESSION 
287:     LD  3,-2(1)	Load variable x
288:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
289:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
290:     LD  4,-8(1)	Pop left into ac1 
291:    TGT  3,4,3	Op > 
292:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
293:     LD  3,-3(1)	Load variable y
294:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
295:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
296:     LD  4,-9(1)	Pop left into ac1 
297:    TGT  3,4,3	Op > 
* TOFF inc: -8
298:     LD  4,-8(1)	Pop left into ac1 
299:     OR  3,4,3	Op OR 
300:     ST  3,-7(1)	Store variable c
* EXPRESSION 
301:     LD  3,-2(1)	Load variable x
302:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
303:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
304:     LD  4,-8(1)	Pop left into ac1 
305:    TGT  3,4,3	Op > 
306:    LDC  4,1(6)	Load 1 
307:    XOR  3,3,4	Op XOR to get logical not 
308:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
309:     LD  3,-3(1)	Load variable y
310:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
311:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
312:     LD  4,-9(1)	Pop left into ac1 
313:    TGT  3,4,3	Op > 
* TOFF inc: -8
314:     LD  4,-8(1)	Pop left into ac1 
315:    AND  3,4,3	Op AND 
316:     ST  3,-7(1)	Store variable c
* EXPRESSION 
317:     LD  3,-2(1)	Load variable x
318:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
319:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
320:     LD  4,-8(1)	Pop left into ac1 
321:    TGT  3,4,3	Op > 
322:    LDC  4,1(6)	Load 1 
323:    XOR  3,3,4	Op XOR to get logical not 
324:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
325:     LD  3,-3(1)	Load variable y
326:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
327:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
328:     LD  4,-9(1)	Pop left into ac1 
329:    TGT  3,4,3	Op > 
* TOFF inc: -8
330:     LD  4,-8(1)	Pop left into ac1 
331:     OR  3,4,3	Op OR 
332:     ST  3,-7(1)	Store variable c
* EXPRESSION 
333:     LD  3,-3(1)	Load variable y
334:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
335:     LD  3,-2(1)	Load variable x
* TOFF inc: -8
336:     LD  4,-8(1)	Pop left into ac1 
337:    TEQ  3,4,3	Op == 
338:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
339:     LD  3,-2(1)	Load variable x
340:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
341:     LD  3,-3(1)	Load variable y
* TOFF inc: -9
342:     LD  4,-9(1)	Pop left into ac1 
343:    TGT  3,4,3	Op > 
344:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
345:     LD  3,-3(1)	Load variable y
346:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
347:     LD  3,-4(1)	Load variable z
* TOFF inc: -10
348:     LD  4,-10(1)	Pop left into ac1 
349:    TGT  3,4,3	Op > 
* TOFF inc: -9
350:     LD  4,-9(1)	Pop left into ac1 
351:    AND  3,4,3	Op AND 
* TOFF inc: -8
352:     LD  4,-8(1)	Pop left into ac1 
353:     OR  3,4,3	Op OR 
354:     ST  3,-7(1)	Store variable c
* IF 
355:     LD  3,-6(1)	Load variable b
356:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
357:     LD  3,-2(1)	Load variable x
358:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
359:     LD  3,-3(1)	Load variable y
* TOFF inc: -9
360:     LD  4,-9(1)	Pop left into ac1 
361:    TGT  3,4,3	Op > 
362:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
363:     LD  3,-3(1)	Load variable y
364:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
365:     LD  3,-4(1)	Load variable z
* TOFF inc: -10
366:     LD  4,-10(1)	Pop left into ac1 
367:    TGT  3,4,3	Op > 
* TOFF inc: -9
368:     LD  4,-9(1)	Pop left into ac1 
369:    AND  3,4,3	Op AND 
* TOFF inc: -8
370:     LD  4,-8(1)	Pop left into ac1 
371:     OR  3,4,3	Op OR 
* THEN 
372:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
373:    LDC  2,0(6)	Set return value to 0 
374:     LD  3,-1(1)	Load return address 
375:     LD  1,0(1)	Adjust fp 
376:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,376(7)	Jump to init [backpatch] 
* INIT 
377:    LDA  1,0(0)	set first frame at end of globals 
378:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
379:    LDA  3,1(7)	Return address in ac 
380:    JMP  7,-342(7)	Jump to main 
381:   HALT  0,0,0	DONE! 
* END INIT 
