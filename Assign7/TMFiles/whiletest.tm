* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  whiletest.c-
* Date compiled:  Tue Dec  8 20:25:49 2026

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
* TOFF set begin temp space: -2
* Compound Body 
* IF 
 40:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
 42:    LDC  3,0(6)	Load Boolean constant 
 41:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
 43:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
 45:    LDC  3,0(6)	Load Boolean constant 
 44:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
 47:    LDC  3,1(6)	Load Boolean constant 
 46:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
 48:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
 50:    LDC  3,1(6)	Load Boolean constant 
 49:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* IF 
 52:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
 54:    LDC  3,1(6)	Load Boolean constant 
 53:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
 51:    JMP  7,3(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
 55:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
 57:    LDC  3,1(6)	Load Boolean constant 
 56:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* IF 
 59:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
 61:    LDC  3,1(6)	Load Boolean constant 
 60:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
 63:    LDC  3,0(6)	Load Boolean constant 
 62:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
 58:    JMP  7,5(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
 64:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
 66:    LDC  3,0(6)	Load Boolean constant 
 65:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* IF 
 68:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
 70:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
 72:    LDC  3,1(6)	Load Boolean constant 
 71:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
 69:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* END IF 
 67:    JMP  7,5(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
 73:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
 75:    LDC  3,1(6)	Load Boolean constant 
 74:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* IF 
 77:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
 79:    LDC  3,1(6)	Load Boolean constant 
 80:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
 82:    LDC  3,0(6)	Load Boolean constant 
 83:    JMP  7,-5(7)	go to beginning of loop 
 81:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
 78:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
 76:    JMP  7,7(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
 84:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
 86:    LDC  3,0(6)	Load Boolean constant 
 85:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* WHILE 
 88:    LDC  3,1(6)	Load Boolean constant 
 89:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
 91:    LDC  3,0(6)	Load Boolean constant 
 92:    JMP  7,-5(7)	go to beginning of loop 
 90:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
 87:    JMP  7,5(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
 93:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
 95:    LDC  3,0(6)	Load Boolean constant 
 94:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* WHILE 
 97:    LDC  3,1(6)	Load Boolean constant 
 98:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
100:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
102:    LDC  3,1(6)	Load Boolean constant 
101:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
103:    JMP  7,-7(7)	go to beginning of loop 
 99:    JMP  7,4(7)	Jump past loop [backpatch] 
* END WHILE 
 96:    JMP  7,7(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
104:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
106:    LDC  3,1(6)	Load Boolean constant 
105:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* WHILE 
108:    LDC  3,0(6)	Load Boolean constant 
109:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
111:    LDC  3,1(6)	Load Boolean constant 
112:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
114:    LDC  3,0(6)	Load Boolean constant 
115:    JMP  7,-5(7)	go to beginning of loop 
113:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
116:    JMP  7,-9(7)	go to beginning of loop 
110:    JMP  7,6(7)	Jump past loop [backpatch] 
* END WHILE 
107:    JMP  7,9(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
117:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
119:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
121:    LDC  3,1(6)	Load Boolean constant 
120:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
118:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
122:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* IF 
124:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
126:    LDC  3,0(6)	Load Boolean constant 
125:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
128:    LDC  3,1(6)	Load Boolean constant 
127:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
123:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
129:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* IF 
131:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
133:    LDC  3,0(6)	Load Boolean constant 
132:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
135:    LDC  3,1(6)	Load Boolean constant 
134:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
130:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
137:    LDC  3,0(6)	Load Boolean constant 
136:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
138:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
140:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
142:    LDC  3,1(6)	Load Boolean constant 
141:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* IF 
144:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
146:    LDC  3,1(6)	Load Boolean constant 
145:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
143:    JMP  7,3(7)	Jump around the ELSE [backpatch] 
* END IF 
139:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
147:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* IF 
149:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
151:    LDC  3,0(6)	Load Boolean constant 
150:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* WHILE 
153:    LDC  3,1(6)	Load Boolean constant 
154:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
156:    LDC  3,0(6)	Load Boolean constant 
157:    JMP  7,-5(7)	go to beginning of loop 
155:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
152:    JMP  7,5(7)	Jump around the ELSE [backpatch] 
* END IF 
148:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
158:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
160:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* IF 
162:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
164:    LDC  3,0(6)	Load Boolean constant 
163:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
161:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* END IF 
159:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
165:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
167:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* IF 
169:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
171:    LDC  3,0(6)	Load Boolean constant 
170:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
173:    LDC  3,1(6)	Load Boolean constant 
172:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
168:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
166:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
174:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* IF 
176:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
178:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* IF 
180:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
182:    LDC  3,0(6)	Load Boolean constant 
181:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
179:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* END IF 
177:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
175:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
183:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
185:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* IF 
187:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
189:    LDC  3,0(6)	Load Boolean constant 
190:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
192:    LDC  3,1(6)	Load Boolean constant 
193:    JMP  7,-5(7)	go to beginning of loop 
191:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
188:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
186:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
184:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
194:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* IF 
196:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
198:    LDC  3,0(6)	Load Boolean constant 
199:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
201:    LDC  3,1(6)	Load Boolean constant 
202:    JMP  7,-5(7)	go to beginning of loop 
200:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
197:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
195:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
203:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* IF 
205:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
207:    LDC  3,0(6)	Load Boolean constant 
208:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
210:    LDC  3,1(6)	Load Boolean constant 
211:    JMP  7,-5(7)	go to beginning of loop 
209:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
206:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
213:    LDC  3,0(6)	Load Boolean constant 
212:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
204:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
214:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
216:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
218:    LDC  3,1(6)	Load Boolean constant 
219:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
221:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
223:    LDC  3,1(6)	Load Boolean constant 
222:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
224:    JMP  7,-7(7)	go to beginning of loop 
220:    JMP  7,4(7)	Jump past loop [backpatch] 
* END WHILE 
217:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
215:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
225:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* IF 
227:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
229:    LDC  3,0(6)	Load Boolean constant 
230:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
232:    LDC  3,1(6)	Load Boolean constant 
233:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
235:    LDC  3,0(6)	Load Boolean constant 
236:    JMP  7,-5(7)	go to beginning of loop 
234:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
237:    JMP  7,-9(7)	go to beginning of loop 
231:    JMP  7,6(7)	Jump past loop [backpatch] 
* END WHILE 
228:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* END IF 
226:    JZR  3,11(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
238:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
240:    LDC  3,0(6)	Load Boolean constant 
241:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
243:    LDC  3,1(6)	Load Boolean constant 
244:    JMP  7,-5(7)	go to beginning of loop 
242:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
239:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
245:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
247:    LDC  3,1(6)	Load Boolean constant 
248:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
250:    LDC  3,0(6)	Load Boolean constant 
251:    JMP  7,-5(7)	go to beginning of loop 
249:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
246:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
253:    LDC  3,1(6)	Load Boolean constant 
252:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
254:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
256:    LDC  3,1(6)	Load Boolean constant 
257:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
259:    LDC  3,0(6)	Load Boolean constant 
260:    JMP  7,-5(7)	go to beginning of loop 
258:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
255:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* IF 
262:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
264:    LDC  3,0(6)	Load Boolean constant 
263:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
261:    JMP  7,3(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
265:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
267:    LDC  3,0(6)	Load Boolean constant 
268:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
270:    LDC  3,1(6)	Load Boolean constant 
271:    JMP  7,-5(7)	go to beginning of loop 
269:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
266:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* WHILE 
273:    LDC  3,0(6)	Load Boolean constant 
274:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
276:    LDC  3,1(6)	Load Boolean constant 
277:    JMP  7,-5(7)	go to beginning of loop 
275:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
272:    JMP  7,5(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
278:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
280:    LDC  3,1(6)	Load Boolean constant 
281:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
283:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
285:    LDC  3,1(6)	Load Boolean constant 
284:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
286:    JMP  7,-7(7)	go to beginning of loop 
282:    JMP  7,4(7)	Jump past loop [backpatch] 
* END WHILE 
279:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
287:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
289:    LDC  3,1(6)	Load Boolean constant 
290:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
292:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
294:    LDC  3,1(6)	Load Boolean constant 
293:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
296:    LDC  3,0(6)	Load Boolean constant 
295:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
297:    JMP  7,-9(7)	go to beginning of loop 
291:    JMP  7,6(7)	Jump past loop [backpatch] 
* END WHILE 
288:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
298:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
300:    LDC  3,0(6)	Load Boolean constant 
301:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
303:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
305:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
307:    LDC  3,1(6)	Load Boolean constant 
306:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
304:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* END IF 
308:    JMP  7,-9(7)	go to beginning of loop 
302:    JMP  7,6(7)	Jump past loop [backpatch] 
* END WHILE 
299:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
309:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
311:    LDC  3,1(6)	Load Boolean constant 
312:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
314:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
316:    LDC  3,1(6)	Load Boolean constant 
317:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
319:    LDC  3,0(6)	Load Boolean constant 
320:    JMP  7,-5(7)	go to beginning of loop 
318:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
315:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
321:    JMP  7,-11(7)	go to beginning of loop 
313:    JMP  7,8(7)	Jump past loop [backpatch] 
* END WHILE 
310:    JZR  3,11(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
322:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
324:    LDC  3,0(6)	Load Boolean constant 
325:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
327:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
329:    LDC  3,0(6)	Load Boolean constant 
330:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
332:    LDC  3,1(6)	Load Boolean constant 
333:    JMP  7,-5(7)	go to beginning of loop 
331:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
328:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
335:    LDC  3,0(6)	Load Boolean constant 
334:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
336:    JMP  7,-13(7)	go to beginning of loop 
326:    JMP  7,10(7)	Jump past loop [backpatch] 
* END WHILE 
323:    JZR  3,13(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
337:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
339:    LDC  3,0(6)	Load Boolean constant 
340:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
342:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
344:    LDC  3,0(6)	Load Boolean constant 
345:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
347:    LDC  3,1(6)	Load Boolean constant 
348:    JMP  7,-5(7)	go to beginning of loop 
346:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
343:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
350:    LDC  3,0(6)	Load Boolean constant 
349:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
351:    JMP  7,-13(7)	go to beginning of loop 
341:    JMP  7,10(7)	Jump past loop [backpatch] 
* END WHILE 
338:    JZR  3,14(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
353:    LDC  3,1(6)	Load Boolean constant 
352:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
354:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
356:    LDC  3,1(6)	Load Boolean constant 
357:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
359:    LDC  3,0(6)	Load Boolean constant 
360:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
362:    LDC  3,1(6)	Load Boolean constant 
363:    JMP  7,-5(7)	go to beginning of loop 
361:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
364:    JMP  7,-9(7)	go to beginning of loop 
358:    JMP  7,6(7)	Jump past loop [backpatch] 
* END WHILE 
355:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
365:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
367:    LDC  3,1(6)	Load Boolean constant 
368:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
370:    LDC  3,0(6)	Load Boolean constant 
371:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
373:    LDC  3,1(6)	Load Boolean constant 
374:    JMP  7,-5(7)	go to beginning of loop 
372:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
375:    JMP  7,-9(7)	go to beginning of loop 
369:    JMP  7,6(7)	Jump past loop [backpatch] 
* END WHILE 
366:    JZR  3,10(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
377:    LDC  3,0(6)	Load Boolean constant 
376:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
* IF 
378:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
380:    LDC  3,0(6)	Load Boolean constant 
381:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
383:    LDC  3,1(6)	Load Boolean constant 
384:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
386:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
388:    LDC  3,1(6)	Load Boolean constant 
387:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
389:    JMP  7,-7(7)	go to beginning of loop 
385:    JMP  7,4(7)	Jump past loop [backpatch] 
* END WHILE 
390:    JMP  7,-11(7)	go to beginning of loop 
382:    JMP  7,8(7)	Jump past loop [backpatch] 
* END WHILE 
379:    JZR  3,11(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
391:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
393:    LDC  3,1(6)	Load Boolean constant 
394:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
396:    LDC  3,0(6)	Load Boolean constant 
397:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
399:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
401:    LDC  3,0(6)	Load Boolean constant 
400:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
403:    LDC  3,1(6)	Load Boolean constant 
402:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
404:    JMP  7,-9(7)	go to beginning of loop 
398:    JMP  7,6(7)	Jump past loop [backpatch] 
* END WHILE 
405:    JMP  7,-13(7)	go to beginning of loop 
395:    JMP  7,10(7)	Jump past loop [backpatch] 
* END WHILE 
392:    JZR  3,13(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
406:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
408:    LDC  3,1(6)	Load Boolean constant 
409:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
411:    LDC  3,0(6)	Load Boolean constant 
412:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
414:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
416:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
418:    LDC  3,1(6)	Load Boolean constant 
417:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
415:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* END IF 
419:    JMP  7,-9(7)	go to beginning of loop 
413:    JMP  7,6(7)	Jump past loop [backpatch] 
* END WHILE 
420:    JMP  7,-13(7)	go to beginning of loop 
410:    JMP  7,10(7)	Jump past loop [backpatch] 
* END WHILE 
407:    JZR  3,13(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
421:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* WHILE 
423:    LDC  3,1(6)	Load Boolean constant 
424:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
426:    LDC  3,0(6)	Load Boolean constant 
427:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
429:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
431:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
433:    LDC  3,1(6)	Load Boolean constant 
432:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
435:    LDC  3,0(6)	Load Boolean constant 
434:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
430:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
436:    JMP  7,-11(7)	go to beginning of loop 
428:    JMP  7,8(7)	Jump past loop [backpatch] 
* END WHILE 
437:    JMP  7,-15(7)	go to beginning of loop 
425:    JMP  7,12(7)	Jump past loop [backpatch] 
* END WHILE 
422:    JZR  3,15(7)	Jump around the THEN if false [backpatch] 
* END IF 
* WHILE 
438:    LDC  3,1(6)	Load Boolean constant 
439:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
441:    LDC  3,0(6)	Load Boolean constant 
442:    JMP  7,-5(7)	go to beginning of loop 
440:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
443:    LDC  3,1(6)	Load Boolean constant 
444:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
446:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
448:    LDC  3,1(6)	Load Boolean constant 
447:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
449:    JMP  7,-7(7)	go to beginning of loop 
445:    JMP  7,4(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
450:    LDC  3,0(6)	Load Boolean constant 
451:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
453:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
455:    LDC  3,0(6)	Load Boolean constant 
454:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
457:    LDC  3,1(6)	Load Boolean constant 
456:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
458:    JMP  7,-9(7)	go to beginning of loop 
452:    JMP  7,6(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
459:    LDC  3,0(6)	Load Boolean constant 
460:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
462:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
464:    LDC  3,0(6)	Load Boolean constant 
463:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* IF 
466:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
468:    LDC  3,0(6)	Load Boolean constant 
467:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
465:    JMP  7,3(7)	Jump around the ELSE [backpatch] 
* END IF 
469:    JMP  7,-11(7)	go to beginning of loop 
461:    JMP  7,8(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
470:    LDC  3,1(6)	Load Boolean constant 
471:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
473:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
475:    LDC  3,1(6)	Load Boolean constant 
474:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* WHILE 
477:    LDC  3,0(6)	Load Boolean constant 
478:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
480:    LDC  3,1(6)	Load Boolean constant 
481:    JMP  7,-5(7)	go to beginning of loop 
479:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
476:    JMP  7,5(7)	Jump around the ELSE [backpatch] 
* END IF 
482:    JMP  7,-13(7)	go to beginning of loop 
472:    JMP  7,10(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
483:    LDC  3,0(6)	Load Boolean constant 
484:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
486:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
488:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
490:    LDC  3,1(6)	Load Boolean constant 
489:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
487:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* END IF 
491:    JMP  7,-9(7)	go to beginning of loop 
485:    JMP  7,6(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
492:    LDC  3,0(6)	Load Boolean constant 
493:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
495:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
497:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
499:    LDC  3,1(6)	Load Boolean constant 
498:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
501:    LDC  3,0(6)	Load Boolean constant 
500:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
496:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
502:    JMP  7,-11(7)	go to beginning of loop 
494:    JMP  7,8(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
503:    LDC  3,1(6)	Load Boolean constant 
504:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
506:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* IF 
508:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
510:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
512:    LDC  3,1(6)	Load Boolean constant 
511:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
509:    JZR  3,3(7)	Jump around the THEN if false [backpatch] 
* END IF 
507:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
513:    JMP  7,-11(7)	go to beginning of loop 
505:    JMP  7,8(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
514:    LDC  3,0(6)	Load Boolean constant 
515:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
517:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
519:    LDC  3,0(6)	Load Boolean constant 
520:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
522:    LDC  3,1(6)	Load Boolean constant 
523:    JMP  7,-5(7)	go to beginning of loop 
521:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
518:    JZR  3,5(7)	Jump around the THEN if false [backpatch] 
* END IF 
524:    JMP  7,-11(7)	go to beginning of loop 
516:    JMP  7,8(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
525:    LDC  3,0(6)	Load Boolean constant 
526:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
528:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* WHILE 
530:    LDC  3,0(6)	Load Boolean constant 
531:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
533:    LDC  3,1(6)	Load Boolean constant 
534:    JMP  7,-5(7)	go to beginning of loop 
532:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
529:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
536:    LDC  3,0(6)	Load Boolean constant 
535:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
537:    JMP  7,-13(7)	go to beginning of loop 
527:    JMP  7,10(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
538:    LDC  3,1(6)	Load Boolean constant 
539:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
541:    LDC  3,0(6)	Load Boolean constant 
542:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
544:    LDC  3,1(6)	Load Boolean constant 
545:    JMP  7,-5(7)	go to beginning of loop 
543:    JMP  7,2(7)	Jump past loop [backpatch] 
* END WHILE 
546:    JMP  7,-9(7)	go to beginning of loop 
540:    JMP  7,6(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
547:    LDC  3,0(6)	Load Boolean constant 
548:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
550:    LDC  3,1(6)	Load Boolean constant 
551:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
553:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
555:    LDC  3,1(6)	Load Boolean constant 
554:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
556:    JMP  7,-7(7)	go to beginning of loop 
552:    JMP  7,4(7)	Jump past loop [backpatch] 
* END WHILE 
557:    JMP  7,-11(7)	go to beginning of loop 
549:    JMP  7,8(7)	Jump past loop [backpatch] 
* END WHILE 
* WHILE 
558:    LDC  3,0(6)	Load Boolean constant 
559:    JNZ  3,1(7)	Jump to while part 
* DO 
* WHILE 
561:    LDC  3,1(6)	Load Boolean constant 
562:    JNZ  3,1(7)	Jump to while part 
* DO 
* IF 
564:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
566:    LDC  3,1(6)	Load Boolean constant 
565:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
568:    LDC  3,0(6)	Load Boolean constant 
567:    JMP  7,1(7)	Jump around the ELSE [backpatch] 
* END IF 
569:    JMP  7,-9(7)	go to beginning of loop 
563:    JMP  7,6(7)	Jump past loop [backpatch] 
* END WHILE 
570:    JMP  7,-13(7)	go to beginning of loop 
560:    JMP  7,10(7)	Jump past loop [backpatch] 
* END WHILE 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
571:    LDC  2,0(6)	Set return value to 0 
572:     LD  3,-1(1)	Load return address 
573:     LD  1,0(1)	Adjust fp 
574:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,574(7)	Jump to init [backpatch] 
* INIT 
575:    LDA  1,0(0)	set first frame at end of globals 
576:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
577:    LDA  3,1(7)	Return address in ac 
578:    JMP  7,-540(7)	Jump to main 
579:   HALT  0,0,0	DONE! 
* END INIT 
