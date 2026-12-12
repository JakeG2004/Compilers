* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  exp.c-
* Date compiled:  Fri Dec 11 19:45:00 2026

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
* FUNCTION ident
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* RETURN 
 40:     LD  3,-2(1)	Load variable x
 41:    LDA  2,0(3)	Copy result to return register 
 42:     LD  3,-1(1)	Load return address 
 43:     LD  1,0(1)	Adjust fp 
 44:    JMP  7,0(3)	Return 
* Add standard closing in case there is no return statement 
 45:    LDC  2,0(6)	Set return value to 0 
 46:     LD  3,-1(1)	Load return address 
 47:     LD  1,0(1)	Adjust fp 
 48:    JMP  7,0(3)	Return 
* END FUNCTION ident
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 49:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL output
 50:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
 51:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 52:    LDC  3,111(6)	Load integer constant 
 53:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
 54:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 55:    LDA  3,1(7)	Return address in ac 
 56:    JMP  7,-18(7)	CALL ident
 57:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
 58:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
 59:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 60:    LDA  3,1(7)	Return address in ac 
 61:    JMP  7,-56(7)	CALL output
 62:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL output
 63:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
 64:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 65:    LDC  3,111(6)	Load integer constant 
 66:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
 67:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 68:    LDA  3,1(7)	Return address in ac 
 69:    JMP  7,-31(7)	CALL ident
 70:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
 71:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 72:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
 73:     LD  4,-5(1)	Pop left into ac1 
 74:    MUL  3,4,3	Op * 
 75:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
 76:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 77:    LDA  3,1(7)	Return address in ac 
 78:    JMP  7,-73(7)	CALL output
 79:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL output
 80:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 81:    LDC  3,222(6)	Load integer constant 
 82:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
* CALL ident
 83:     ST  1,-6(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 84:    LDC  3,111(6)	Load integer constant 
 85:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end ident
 86:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 87:    LDA  3,1(7)	Return address in ac 
 88:    JMP  7,-50(7)	CALL ident
 89:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -6
* TOFF inc: -5
 90:     LD  4,-5(1)	Pop left into ac1 
 91:    MUL  3,4,3	Op * 
 92:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
 93:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 94:    LDA  3,1(7)	Return address in ac 
 95:    JMP  7,-90(7)	CALL output
 96:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
 97:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
 98:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 99:    LDA  3,1(7)	Return address in ac 
100:    JMP  7,-67(7)	CALL outnl
101:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL output
102:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
103:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
104:    LDC  3,111(6)	Load integer constant 
105:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
106:    LDA  1,-5(1)	Ghost frame becomes new active frame 
107:    LDA  3,1(7)	Return address in ac 
108:    JMP  7,-70(7)	CALL ident
109:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
110:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
111:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
112:     LD  4,-5(1)	Pop left into ac1 
113:    MUL  3,4,3	Op * 
114:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
115:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
116:     LD  4,-5(1)	Pop left into ac1 
117:    ADD  3,4,3	Op + 
118:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
119:    LDA  1,-3(1)	Ghost frame becomes new active frame 
120:    LDA  3,1(7)	Return address in ac 
121:    JMP  7,-116(7)	CALL output
122:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL output
123:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
124:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
125:    LDC  3,111(6)	Load integer constant 
126:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
127:    LDA  1,-5(1)	Ghost frame becomes new active frame 
128:    LDA  3,1(7)	Return address in ac 
129:    JMP  7,-91(7)	CALL ident
130:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
131:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
132:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
133:     LD  4,-5(1)	Pop left into ac1 
134:    ADD  3,4,3	Op + 
135:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
136:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
137:     LD  4,-5(1)	Pop left into ac1 
138:    MUL  3,4,3	Op * 
139:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
140:    LDA  1,-3(1)	Ghost frame becomes new active frame 
141:    LDA  3,1(7)	Return address in ac 
142:    JMP  7,-137(7)	CALL output
143:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
144:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
145:    LDA  1,-3(1)	Ghost frame becomes new active frame 
146:    LDA  3,1(7)	Return address in ac 
147:    JMP  7,-114(7)	CALL outnl
148:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL output
149:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
150:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
151:    LDC  3,111(6)	Load integer constant 
152:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
153:    LDA  1,-5(1)	Ghost frame becomes new active frame 
154:    LDA  3,1(7)	Return address in ac 
155:    JMP  7,-117(7)	CALL ident
156:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
157:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
158:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
159:     LD  4,-5(1)	Pop left into ac1 
160:    ADD  3,4,3	Op + 
161:    NEG  3,3,3	Op unary - 
162:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
163:    LDA  1,-3(1)	Ghost frame becomes new active frame 
164:    LDA  3,1(7)	Return address in ac 
165:    JMP  7,-160(7)	CALL output
166:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL output
167:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
168:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
169:    LDC  3,111(6)	Load integer constant 
170:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
171:    LDA  1,-5(1)	Ghost frame becomes new active frame 
172:    LDA  3,1(7)	Return address in ac 
173:    JMP  7,-135(7)	CALL ident
174:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
175:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
176:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
177:     LD  4,-5(1)	Pop left into ac1 
178:    ADD  3,4,3	Op + 
179:    NEG  3,3,3	Op unary - 
180:    NEG  3,3,3	Op unary - 
181:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
182:    LDA  1,-3(1)	Ghost frame becomes new active frame 
183:    LDA  3,1(7)	Return address in ac 
184:    JMP  7,-179(7)	CALL output
185:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
186:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
187:    LDA  1,-3(1)	Ghost frame becomes new active frame 
188:    LDA  3,1(7)	Return address in ac 
189:    JMP  7,-156(7)	CALL outnl
190:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL output
191:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
192:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
193:    LDC  3,111(6)	Load integer constant 
194:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
195:    LDA  1,-5(1)	Ghost frame becomes new active frame 
196:    LDA  3,1(7)	Return address in ac 
197:    JMP  7,-159(7)	CALL ident
198:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
199:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
200:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
201:     LD  4,-5(1)	Pop left into ac1 
202:    ADD  3,4,3	Op + 
203:    NEG  3,3,3	Op unary - 
204:    NEG  3,3,3	Op unary - 
205:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
206:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
207:     LD  4,-5(1)	Pop left into ac1 
208:    MUL  3,4,3	Op * 
209:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
210:    LDA  1,-3(1)	Ghost frame becomes new active frame 
211:    LDA  3,1(7)	Return address in ac 
212:    JMP  7,-207(7)	CALL output
213:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL output
214:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
215:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
216:    LDC  3,111(6)	Load integer constant 
217:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
218:    LDA  1,-5(1)	Ghost frame becomes new active frame 
219:    LDA  3,1(7)	Return address in ac 
220:    JMP  7,-182(7)	CALL ident
221:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
222:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
223:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
224:     LD  4,-5(1)	Pop left into ac1 
225:    ADD  3,4,3	Op + 
226:    NEG  3,3,3	Op unary - 
227:    NEG  3,3,3	Op unary - 
228:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
229:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
230:     LD  4,-5(1)	Pop left into ac1 
231:    MUL  3,4,3	Op * 
232:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
233:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
234:     LD  4,-5(1)	Pop left into ac1 
235:    DIV  3,4,3	Op / 
236:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
237:    LDA  1,-3(1)	Ghost frame becomes new active frame 
238:    LDA  3,1(7)	Return address in ac 
239:    JMP  7,-234(7)	CALL output
240:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL output
241:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
242:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
243:    LDC  3,111(6)	Load integer constant 
244:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
245:    LDA  1,-5(1)	Ghost frame becomes new active frame 
246:    LDA  3,1(7)	Return address in ac 
247:    JMP  7,-209(7)	CALL ident
248:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
249:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
250:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
251:     LD  4,-5(1)	Pop left into ac1 
252:    ADD  3,4,3	Op + 
253:    NEG  3,3,3	Op unary - 
254:    NEG  3,3,3	Op unary - 
255:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
256:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
257:     LD  4,-5(1)	Pop left into ac1 
258:    MUL  3,4,3	Op * 
259:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
260:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
261:     LD  4,-5(1)	Pop left into ac1 
262:    DIV  3,4,3	Op / 
263:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
264:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
265:     LD  4,-5(1)	Pop left into ac1 
266:    MOD  3,4,3	Op % 
267:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
268:    LDA  1,-3(1)	Ghost frame becomes new active frame 
269:    LDA  3,1(7)	Return address in ac 
270:    JMP  7,-265(7)	CALL output
271:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
272:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
273:    LDA  1,-3(1)	Ghost frame becomes new active frame 
274:    LDA  3,1(7)	Return address in ac 
275:    JMP  7,-242(7)	CALL outnl
276:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
277:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
278:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
279:    LDC  3,111(6)	Load integer constant 
280:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
281:    LDA  1,-5(1)	Ghost frame becomes new active frame 
282:    LDA  3,1(7)	Return address in ac 
283:    JMP  7,-245(7)	CALL ident
284:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
285:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
286:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
287:     LD  4,-5(1)	Pop left into ac1 
288:    ADD  3,4,3	Op + 
289:    NEG  3,3,3	Op unary - 
290:    NEG  3,3,3	Op unary - 
291:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
292:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
293:     LD  4,-5(1)	Pop left into ac1 
294:    MUL  3,4,3	Op * 
295:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
296:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
297:     LD  4,-5(1)	Pop left into ac1 
298:    DIV  3,4,3	Op / 
299:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
300:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
301:     LD  4,-5(1)	Pop left into ac1 
302:    MOD  3,4,3	Op % 
303:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
304:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
305:     LD  4,-5(1)	Pop left into ac1 
306:    ADD  3,4,3	Op + 
307:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
308:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
309:     LD  4,-5(1)	Pop left into ac1 
310:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
311:    LDA  1,-3(1)	Ghost frame becomes new active frame 
312:    LDA  3,1(7)	Return address in ac 
313:    JMP  7,-297(7)	CALL outputb
314:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
315:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
316:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
317:    LDC  3,111(6)	Load integer constant 
318:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
319:    LDA  1,-5(1)	Ghost frame becomes new active frame 
320:    LDA  3,1(7)	Return address in ac 
321:    JMP  7,-283(7)	CALL ident
322:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
323:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
324:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
325:     LD  4,-5(1)	Pop left into ac1 
326:    ADD  3,4,3	Op + 
327:    NEG  3,3,3	Op unary - 
328:    NEG  3,3,3	Op unary - 
329:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
330:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
331:     LD  4,-5(1)	Pop left into ac1 
332:    MUL  3,4,3	Op * 
333:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
334:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
335:     LD  4,-5(1)	Pop left into ac1 
336:    DIV  3,4,3	Op / 
337:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
338:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
339:     LD  4,-5(1)	Pop left into ac1 
340:    MOD  3,4,3	Op % 
341:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
342:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
343:     LD  4,-5(1)	Pop left into ac1 
344:    ADD  3,4,3	Op + 
345:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
346:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
347:     LD  4,-5(1)	Pop left into ac1 
348:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
349:    LDA  1,-3(1)	Ghost frame becomes new active frame 
350:    LDA  3,1(7)	Return address in ac 
351:    JMP  7,-335(7)	CALL outputb
352:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
353:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
354:    LDA  1,-3(1)	Ghost frame becomes new active frame 
355:    LDA  3,1(7)	Return address in ac 
356:    JMP  7,-323(7)	CALL outnl
357:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
358:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
359:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
360:    LDC  3,111(6)	Load integer constant 
361:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
362:    LDA  1,-5(1)	Ghost frame becomes new active frame 
363:    LDA  3,1(7)	Return address in ac 
364:    JMP  7,-326(7)	CALL ident
365:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
366:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
367:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
368:     LD  4,-5(1)	Pop left into ac1 
369:    ADD  3,4,3	Op + 
370:    NEG  3,3,3	Op unary - 
371:    NEG  3,3,3	Op unary - 
372:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
373:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
374:     LD  4,-5(1)	Pop left into ac1 
375:    MUL  3,4,3	Op * 
376:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
377:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
378:     LD  4,-5(1)	Pop left into ac1 
379:    DIV  3,4,3	Op / 
380:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
381:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
382:     LD  4,-5(1)	Pop left into ac1 
383:    MOD  3,4,3	Op % 
384:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
385:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
386:     LD  4,-5(1)	Pop left into ac1 
387:    ADD  3,4,3	Op + 
388:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
389:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
390:     LD  4,-5(1)	Pop left into ac1 
391:    LDC  4,1(6)	Load 1 
392:    XOR  3,3,4	Op XOR to get logical not 
393:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
394:    LDA  1,-3(1)	Ghost frame becomes new active frame 
395:    LDA  3,1(7)	Return address in ac 
396:    JMP  7,-380(7)	CALL outputb
397:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
398:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
399:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
400:    LDC  3,111(6)	Load integer constant 
401:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
402:    LDA  1,-5(1)	Ghost frame becomes new active frame 
403:    LDA  3,1(7)	Return address in ac 
404:    JMP  7,-366(7)	CALL ident
405:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
406:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
407:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
408:     LD  4,-5(1)	Pop left into ac1 
409:    ADD  3,4,3	Op + 
410:    NEG  3,3,3	Op unary - 
411:    NEG  3,3,3	Op unary - 
412:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
413:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
414:     LD  4,-5(1)	Pop left into ac1 
415:    MUL  3,4,3	Op * 
416:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
417:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
418:     LD  4,-5(1)	Pop left into ac1 
419:    DIV  3,4,3	Op / 
420:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
421:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
422:     LD  4,-5(1)	Pop left into ac1 
423:    MOD  3,4,3	Op % 
424:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
425:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
426:     LD  4,-5(1)	Pop left into ac1 
427:    ADD  3,4,3	Op + 
428:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
429:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
430:     LD  4,-5(1)	Pop left into ac1 
431:    LDC  4,1(6)	Load 1 
432:    XOR  3,3,4	Op XOR to get logical not 
433:    LDC  4,1(6)	Load 1 
434:    XOR  3,3,4	Op XOR to get logical not 
435:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
436:    LDA  1,-3(1)	Ghost frame becomes new active frame 
437:    LDA  3,1(7)	Return address in ac 
438:    JMP  7,-422(7)	CALL outputb
439:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
440:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
441:    LDA  1,-3(1)	Ghost frame becomes new active frame 
442:    LDA  3,1(7)	Return address in ac 
443:    JMP  7,-410(7)	CALL outnl
444:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
445:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
446:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
447:    LDC  3,111(6)	Load integer constant 
448:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
449:    LDA  1,-5(1)	Ghost frame becomes new active frame 
450:    LDA  3,1(7)	Return address in ac 
451:    JMP  7,-413(7)	CALL ident
452:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
453:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
454:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
455:     LD  4,-5(1)	Pop left into ac1 
456:    ADD  3,4,3	Op + 
457:    NEG  3,3,3	Op unary - 
458:    NEG  3,3,3	Op unary - 
459:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
460:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
461:     LD  4,-5(1)	Pop left into ac1 
462:    MUL  3,4,3	Op * 
463:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
464:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
465:     LD  4,-5(1)	Pop left into ac1 
466:    DIV  3,4,3	Op / 
467:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
468:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
469:     LD  4,-5(1)	Pop left into ac1 
470:    MOD  3,4,3	Op % 
471:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
472:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
473:     LD  4,-5(1)	Pop left into ac1 
474:    ADD  3,4,3	Op + 
475:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
476:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
477:     LD  4,-5(1)	Pop left into ac1 
478:    LDC  4,1(6)	Load 1 
479:    XOR  3,3,4	Op XOR to get logical not 
480:    LDC  4,1(6)	Load 1 
481:    XOR  3,3,4	Op XOR to get logical not 
482:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
483:    LDC  3,777(6)	Load integer constant 
484:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
485:    LDC  3,888(6)	Load integer constant 
* TOFF inc: -6
486:     LD  4,-6(1)	Pop left into ac1 
* TOFF inc: -5
487:     LD  4,-5(1)	Pop left into ac1 
488:    AND  3,4,3	Op AND 
489:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
490:    LDA  1,-3(1)	Ghost frame becomes new active frame 
491:    LDA  3,1(7)	Return address in ac 
492:    JMP  7,-476(7)	CALL outputb
493:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
494:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
495:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
496:    LDC  3,111(6)	Load integer constant 
497:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
498:    LDA  1,-5(1)	Ghost frame becomes new active frame 
499:    LDA  3,1(7)	Return address in ac 
500:    JMP  7,-462(7)	CALL ident
501:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
502:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
503:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
504:     LD  4,-5(1)	Pop left into ac1 
505:    ADD  3,4,3	Op + 
506:    NEG  3,3,3	Op unary - 
507:    NEG  3,3,3	Op unary - 
508:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
509:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
510:     LD  4,-5(1)	Pop left into ac1 
511:    MUL  3,4,3	Op * 
512:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
513:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
514:     LD  4,-5(1)	Pop left into ac1 
515:    DIV  3,4,3	Op / 
516:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
517:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
518:     LD  4,-5(1)	Pop left into ac1 
519:    MOD  3,4,3	Op % 
520:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
521:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
522:     LD  4,-5(1)	Pop left into ac1 
523:    ADD  3,4,3	Op + 
524:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
525:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
526:     LD  4,-5(1)	Pop left into ac1 
527:    LDC  4,1(6)	Load 1 
528:    XOR  3,3,4	Op XOR to get logical not 
529:    LDC  4,1(6)	Load 1 
530:    XOR  3,3,4	Op XOR to get logical not 
531:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
532:    LDC  3,777(6)	Load integer constant 
533:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
534:    LDC  3,888(6)	Load integer constant 
* TOFF inc: -6
535:     LD  4,-6(1)	Pop left into ac1 
* TOFF inc: -5
536:     LD  4,-5(1)	Pop left into ac1 
537:    AND  3,4,3	Op AND 
538:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
539:    LDC  3,999(6)	Load integer constant 
540:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
541:    LDC  3,1000(6)	Load integer constant 
* TOFF inc: -6
542:     LD  4,-6(1)	Pop left into ac1 
* TOFF inc: -5
543:     LD  4,-5(1)	Pop left into ac1 
544:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
545:    LDA  1,-3(1)	Ghost frame becomes new active frame 
546:    LDA  3,1(7)	Return address in ac 
547:    JMP  7,-531(7)	CALL outputb
548:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
549:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
550:    LDA  1,-3(1)	Ghost frame becomes new active frame 
551:    LDA  3,1(7)	Return address in ac 
552:    JMP  7,-519(7)	CALL outnl
553:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
554:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
555:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
556:    LDC  3,111(6)	Load integer constant 
557:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
558:    LDA  1,-5(1)	Ghost frame becomes new active frame 
559:    LDA  3,1(7)	Return address in ac 
560:    JMP  7,-522(7)	CALL ident
561:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
562:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
563:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
564:     LD  4,-5(1)	Pop left into ac1 
565:    ADD  3,4,3	Op + 
566:    NEG  3,3,3	Op unary - 
567:    NEG  3,3,3	Op unary - 
568:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
569:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
570:     LD  4,-5(1)	Pop left into ac1 
571:    MUL  3,4,3	Op * 
572:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
573:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
574:     LD  4,-5(1)	Pop left into ac1 
575:    DIV  3,4,3	Op / 
576:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
577:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
578:     LD  4,-5(1)	Pop left into ac1 
579:    MOD  3,4,3	Op % 
580:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
581:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
582:     LD  4,-5(1)	Pop left into ac1 
583:    ADD  3,4,3	Op + 
584:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
585:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
586:     LD  4,-5(1)	Pop left into ac1 
587:    LDC  4,1(6)	Load 1 
588:    XOR  3,3,4	Op XOR to get logical not 
589:    LDC  4,1(6)	Load 1 
590:    XOR  3,3,4	Op XOR to get logical not 
591:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
592:    LDC  3,777(6)	Load integer constant 
593:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
594:    LDC  3,888(6)	Load integer constant 
* TOFF inc: -6
595:     LD  4,-6(1)	Pop left into ac1 
* TOFF inc: -5
596:     LD  4,-5(1)	Pop left into ac1 
597:    AND  3,4,3	Op AND 
598:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
599:    LDC  3,999(6)	Load integer constant 
600:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
601:    LDC  3,1000(6)	Load integer constant 
* TOFF inc: -6
602:     LD  4,-6(1)	Pop left into ac1 
* TOFF inc: -5
603:     LD  4,-5(1)	Pop left into ac1 
604:     ST  3,-2(1)	Store variable x
605:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
606:    LDA  1,-3(1)	Ghost frame becomes new active frame 
607:    LDA  3,1(7)	Return address in ac 
608:    JMP  7,-592(7)	CALL outputb
609:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
610:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
611:    LDA  1,-3(1)	Ghost frame becomes new active frame 
612:    LDA  3,1(7)	Return address in ac 
613:    JMP  7,-580(7)	CALL outnl
614:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
615:    LDC  2,0(6)	Set return value to 0 
616:     LD  3,-1(1)	Load return address 
617:     LD  1,0(1)	Adjust fp 
618:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,618(7)	Jump to init [backpatch] 
* INIT 
619:    LDA  1,0(0)	set first frame at end of globals 
620:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
621:    LDA  3,1(7)	Return address in ac 
622:    JMP  7,-574(7)	Jump to main 
623:   HALT  0,0,0	DONE! 
* END INIT 
