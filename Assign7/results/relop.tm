* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  relop.c-
* Date compiled:  Sun Dec 13 15:38:29 2026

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
 94:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* EXPRESSION 
 96:    LDC  3,4(6)	Load integer constant 
 97:     ST  3,-8(1)	Store variable x
* TOFF set recover: -8
* END COMPOUND 
 98:    JMP  7,-9(7)	go to beginning of loop 
 95:    JMP  7,3(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
 99:     LD  3,-2(1)	Load variable x
100:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
101:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
102:     LD  4,-8(1)	Pop left into ac1 
103:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
105:     LD  3,-2(1)	Load variable x
106:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
107:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
108:     LD  4,-8(1)	Pop left into ac1 
109:    TEQ  3,4,3	Op == 
110:    JNZ  3,1(7)	Jump to while part 
* DO 
112:    JMP  7,-8(7)	go to beginning of loop 
111:    JMP  7,1(7)	Jump past loop [backpatch] 
* END WHILE 
113:    JMP  7,-15(7)	go to beginning of loop 
104:    JMP  7,9(7)	Jump past loop [backpatch] 
* END WHILE 
* IF 
114:     LD  3,-2(1)	Load variable x
115:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
116:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
117:     LD  4,-8(1)	Pop left into ac1 
118:    TGT  3,4,3	Op > 
* THEN 
119:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
120:     LD  3,-2(1)	Load variable x
121:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
122:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
123:     LD  4,-8(1)	Pop left into ac1 
124:    TEQ  3,4,3	Op == 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* TOFF set recover: -8
* END COMPOUND 
125:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
126:     LD  3,-2(1)	Load variable x
127:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
128:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
129:     LD  4,-8(1)	Pop left into ac1 
130:    TLE  3,4,3	Op <= 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* TOFF set recover: -8
* END COMPOUND 
131:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
132:     LD  3,-2(1)	Load variable x
133:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
134:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
135:     LD  4,-8(1)	Pop left into ac1 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* EXPRESSION 
137:    LDC  3,4(6)	Load integer constant 
138:     ST  3,-8(1)	Store variable x
* TOFF set recover: -8
* END COMPOUND 
136:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
139:     LD  3,-2(1)	Load variable x
140:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
141:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
142:     LD  4,-8(1)	Pop left into ac1 
* THEN 
* WHILE 
144:     LD  3,-2(1)	Load variable x
145:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
146:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
147:     LD  4,-8(1)	Pop left into ac1 
148:    TEQ  3,4,3	Op == 
149:    JNZ  3,1(7)	Jump to while part 
* DO 
151:    JMP  7,-8(7)	go to beginning of loop 
150:    JMP  7,1(7)	Jump past loop [backpatch] 
* END WHILE 
143:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
152:     LD  3,-2(1)	Load variable x
153:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
154:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
155:     LD  4,-8(1)	Pop left into ac1 
156:    TGT  3,4,3	Op > 
* THEN 
157:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
158:     LD  3,-2(1)	Load variable x
159:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
160:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
161:     LD  4,-8(1)	Pop left into ac1 
162:    TGT  3,4,3	Op > 
* THEN 
163:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
164:     LD  3,-2(1)	Load variable x
165:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
166:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
167:     LD  4,-8(1)	Pop left into ac1 
168:    TEQ  3,4,3	Op == 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* TOFF set recover: -8
* END COMPOUND 
169:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* TOFF set recover: -8
* END COMPOUND 
170:    JMP  7,0(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
171:     LD  3,-2(1)	Load variable x
172:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
173:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
174:     LD  4,-8(1)	Pop left into ac1 
175:    TLT  3,4,3	Op < 
* THEN 
* IF 
177:     LD  3,-2(1)	Load variable x
178:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
179:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
180:     LD  4,-8(1)	Pop left into ac1 
181:    TGT  3,4,3	Op > 
* THEN 
* EXPRESSION 
183:    LDC  3,2(6)	Load integer constant 
184:     ST  3,-2(1)	Store variable x
182:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
186:    LDC  3,3(6)	Load integer constant 
187:     ST  3,-2(1)	Store variable x
185:    JMP  7,2(7)	Jump around the ELSE [backpatch] 
* END IF 
176:    JZR  3,11(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
188:     LD  3,-2(1)	Load variable x
189:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
190:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
191:     LD  4,-8(1)	Pop left into ac1 
192:    TLT  3,4,3	Op < 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* IF 
194:     LD  3,-2(1)	Load variable x
195:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
196:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
197:     LD  4,-8(1)	Pop left into ac1 
198:    TGT  3,4,3	Op > 
* THEN 
* EXPRESSION 
200:    LDC  3,2(6)	Load integer constant 
201:     ST  3,-2(1)	Store variable x
199:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* END IF 
* TOFF set recover: -8
* END COMPOUND 
193:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
203:    LDC  3,3(6)	Load integer constant 
204:     ST  3,-2(1)	Store variable x
202:    JMP  7,2(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
205:     LD  3,-6(1)	Load variable b
* THEN 
206:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
207:     LD  3,-6(1)	Load variable b
208:    LDC  4,1(6)	Load 1 
209:    XOR  3,3,4	Op XOR to get logical not 
* THEN 
210:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
211:     LD  3,-5(1)	Load variable a
212:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
213:     LD  3,-6(1)	Load variable b
* TOFF inc: -8
214:     LD  4,-8(1)	Pop left into ac1 
215:    AND  3,4,3	Op AND 
* THEN 
216:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
217:     LD  3,-5(1)	Load variable a
218:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
219:     LD  3,-6(1)	Load variable b
* TOFF inc: -8
220:     LD  4,-8(1)	Pop left into ac1 
221:     OR  3,4,3	Op OR 
* THEN 
222:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
223:     LD  3,-5(1)	Load variable a
224:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
225:     LD  3,-6(1)	Load variable b
226:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
227:     LD  3,-7(1)	Load variable c
* TOFF inc: -9
228:     LD  4,-9(1)	Pop left into ac1 
229:    AND  3,4,3	Op AND 
* TOFF inc: -8
230:     LD  4,-8(1)	Pop left into ac1 
231:     OR  3,4,3	Op OR 
* THEN 
232:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
233:     LD  3,-5(1)	Load variable a
234:    LDC  4,1(6)	Load 1 
235:    XOR  3,3,4	Op XOR to get logical not 
236:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
237:     LD  3,-6(1)	Load variable b
* TOFF inc: -8
238:     LD  4,-8(1)	Pop left into ac1 
239:     OR  3,4,3	Op OR 
* THEN 
240:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
241:     LD  3,-2(1)	Load variable x
242:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
243:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
244:     LD  4,-8(1)	Pop left into ac1 
245:    TGT  3,4,3	Op > 
246:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
247:     LD  3,-3(1)	Load variable y
248:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
249:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
250:     LD  4,-9(1)	Pop left into ac1 
251:    TGT  3,4,3	Op > 
* TOFF inc: -8
252:     LD  4,-8(1)	Pop left into ac1 
253:    AND  3,4,3	Op AND 
* THEN 
254:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
255:     LD  3,-2(1)	Load variable x
256:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
257:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
258:     LD  4,-8(1)	Pop left into ac1 
259:    TGT  3,4,3	Op > 
260:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
261:     LD  3,-3(1)	Load variable y
262:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
263:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
264:     LD  4,-9(1)	Pop left into ac1 
265:    TGT  3,4,3	Op > 
* TOFF inc: -8
266:     LD  4,-8(1)	Pop left into ac1 
267:     OR  3,4,3	Op OR 
* THEN 
268:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
269:     LD  3,-2(1)	Load variable x
270:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
271:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
272:     LD  4,-8(1)	Pop left into ac1 
273:    TGT  3,4,3	Op > 
274:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
275:     LD  3,-3(1)	Load variable y
276:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
277:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
278:     LD  4,-9(1)	Pop left into ac1 
279:    TGT  3,4,3	Op > 
* TOFF inc: -8
280:     LD  4,-8(1)	Pop left into ac1 
281:    AND  3,4,3	Op AND 
282:     ST  3,-7(1)	Store variable c
* EXPRESSION 
283:     LD  3,-2(1)	Load variable x
284:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
285:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
286:     LD  4,-8(1)	Pop left into ac1 
287:    TGT  3,4,3	Op > 
288:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
289:     LD  3,-3(1)	Load variable y
290:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
291:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
292:     LD  4,-9(1)	Pop left into ac1 
293:    TGT  3,4,3	Op > 
* TOFF inc: -8
294:     LD  4,-8(1)	Pop left into ac1 
295:     OR  3,4,3	Op OR 
296:     ST  3,-7(1)	Store variable c
* EXPRESSION 
297:     LD  3,-2(1)	Load variable x
298:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
299:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
300:     LD  4,-8(1)	Pop left into ac1 
301:    TGT  3,4,3	Op > 
302:    LDC  4,1(6)	Load 1 
303:    XOR  3,3,4	Op XOR to get logical not 
304:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
305:     LD  3,-3(1)	Load variable y
306:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
307:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
308:     LD  4,-9(1)	Pop left into ac1 
309:    TGT  3,4,3	Op > 
* TOFF inc: -8
310:     LD  4,-8(1)	Pop left into ac1 
311:    AND  3,4,3	Op AND 
312:     ST  3,-7(1)	Store variable c
* EXPRESSION 
313:     LD  3,-2(1)	Load variable x
314:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
315:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
316:     LD  4,-8(1)	Pop left into ac1 
317:    TGT  3,4,3	Op > 
318:    LDC  4,1(6)	Load 1 
319:    XOR  3,3,4	Op XOR to get logical not 
320:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
321:     LD  3,-3(1)	Load variable y
322:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
323:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
324:     LD  4,-9(1)	Pop left into ac1 
325:    TGT  3,4,3	Op > 
* TOFF inc: -8
326:     LD  4,-8(1)	Pop left into ac1 
327:     OR  3,4,3	Op OR 
328:     ST  3,-7(1)	Store variable c
* EXPRESSION 
329:     LD  3,-3(1)	Load variable y
330:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
331:     LD  3,-2(1)	Load variable x
* TOFF inc: -8
332:     LD  4,-8(1)	Pop left into ac1 
333:    TEQ  3,4,3	Op == 
334:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
335:     LD  3,-2(1)	Load variable x
336:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
337:     LD  3,-3(1)	Load variable y
* TOFF inc: -9
338:     LD  4,-9(1)	Pop left into ac1 
339:    TGT  3,4,3	Op > 
340:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
341:     LD  3,-3(1)	Load variable y
342:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
343:     LD  3,-4(1)	Load variable z
* TOFF inc: -10
344:     LD  4,-10(1)	Pop left into ac1 
345:    TGT  3,4,3	Op > 
* TOFF inc: -9
346:     LD  4,-9(1)	Pop left into ac1 
347:    AND  3,4,3	Op AND 
* TOFF inc: -8
348:     LD  4,-8(1)	Pop left into ac1 
349:     OR  3,4,3	Op OR 
350:     ST  3,-7(1)	Store variable c
* IF 
351:     LD  3,-6(1)	Load variable b
352:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
353:     LD  3,-2(1)	Load variable x
354:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
355:     LD  3,-3(1)	Load variable y
* TOFF inc: -9
356:     LD  4,-9(1)	Pop left into ac1 
357:    TGT  3,4,3	Op > 
358:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
359:     LD  3,-3(1)	Load variable y
360:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
361:     LD  3,-4(1)	Load variable z
* TOFF inc: -10
362:     LD  4,-10(1)	Pop left into ac1 
363:    TGT  3,4,3	Op > 
* TOFF inc: -9
364:     LD  4,-9(1)	Pop left into ac1 
365:    AND  3,4,3	Op AND 
* TOFF inc: -8
366:     LD  4,-8(1)	Pop left into ac1 
367:     OR  3,4,3	Op OR 
* THEN 
368:    JZR  3,0(7)	Jump around the THEN if false [backpatch] 
* END IF 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
369:    LDC  2,0(6)	Set return value to 0 
370:     LD  3,-1(1)	Load return address 
371:     LD  1,0(1)	Adjust fp 
372:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,372(7)	Jump to init [backpatch] 
* INIT 
373:    LDA  1,0(0)	set first frame at end of globals 
374:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
375:    LDA  3,1(7)	Return address in ac 
376:    JMP  7,-338(7)	Jump to main 
377:   HALT  0,0,0	DONE! 
* END INIT 
