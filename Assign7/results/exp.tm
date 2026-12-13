* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  exp.c-
* Date compiled:  Sun Dec 13 15:38:28 2026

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
310:    TLE  3,4,3	Op <= 
311:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
312:    LDA  1,-3(1)	Ghost frame becomes new active frame 
313:    LDA  3,1(7)	Return address in ac 
314:    JMP  7,-298(7)	CALL outputb
315:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
316:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
317:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
318:    LDC  3,111(6)	Load integer constant 
319:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
320:    LDA  1,-5(1)	Ghost frame becomes new active frame 
321:    LDA  3,1(7)	Return address in ac 
322:    JMP  7,-284(7)	CALL ident
323:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
324:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
325:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
326:     LD  4,-5(1)	Pop left into ac1 
327:    ADD  3,4,3	Op + 
328:    NEG  3,3,3	Op unary - 
329:    NEG  3,3,3	Op unary - 
330:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
331:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
332:     LD  4,-5(1)	Pop left into ac1 
333:    MUL  3,4,3	Op * 
334:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
335:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
336:     LD  4,-5(1)	Pop left into ac1 
337:    DIV  3,4,3	Op / 
338:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
339:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
340:     LD  4,-5(1)	Pop left into ac1 
341:    MOD  3,4,3	Op % 
342:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
343:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
344:     LD  4,-5(1)	Pop left into ac1 
345:    ADD  3,4,3	Op + 
346:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
347:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
348:     LD  4,-5(1)	Pop left into ac1 
349:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
350:    LDA  1,-3(1)	Ghost frame becomes new active frame 
351:    LDA  3,1(7)	Return address in ac 
352:    JMP  7,-336(7)	CALL outputb
353:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
354:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
355:    LDA  1,-3(1)	Ghost frame becomes new active frame 
356:    LDA  3,1(7)	Return address in ac 
357:    JMP  7,-324(7)	CALL outnl
358:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
359:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
360:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
361:    LDC  3,111(6)	Load integer constant 
362:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
363:    LDA  1,-5(1)	Ghost frame becomes new active frame 
364:    LDA  3,1(7)	Return address in ac 
365:    JMP  7,-327(7)	CALL ident
366:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
367:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
368:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
369:     LD  4,-5(1)	Pop left into ac1 
370:    ADD  3,4,3	Op + 
371:    NEG  3,3,3	Op unary - 
372:    NEG  3,3,3	Op unary - 
373:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
374:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
375:     LD  4,-5(1)	Pop left into ac1 
376:    MUL  3,4,3	Op * 
377:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
378:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
379:     LD  4,-5(1)	Pop left into ac1 
380:    DIV  3,4,3	Op / 
381:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
382:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
383:     LD  4,-5(1)	Pop left into ac1 
384:    MOD  3,4,3	Op % 
385:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
386:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
387:     LD  4,-5(1)	Pop left into ac1 
388:    ADD  3,4,3	Op + 
389:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
390:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
391:     LD  4,-5(1)	Pop left into ac1 
392:    TLE  3,4,3	Op <= 
393:    LDC  4,1(6)	Load 1 
394:    XOR  3,3,4	Op XOR to get logical not 
395:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
396:    LDA  1,-3(1)	Ghost frame becomes new active frame 
397:    LDA  3,1(7)	Return address in ac 
398:    JMP  7,-382(7)	CALL outputb
399:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
400:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
401:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
402:    LDC  3,111(6)	Load integer constant 
403:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
404:    LDA  1,-5(1)	Ghost frame becomes new active frame 
405:    LDA  3,1(7)	Return address in ac 
406:    JMP  7,-368(7)	CALL ident
407:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
408:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
409:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
410:     LD  4,-5(1)	Pop left into ac1 
411:    ADD  3,4,3	Op + 
412:    NEG  3,3,3	Op unary - 
413:    NEG  3,3,3	Op unary - 
414:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
415:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
416:     LD  4,-5(1)	Pop left into ac1 
417:    MUL  3,4,3	Op * 
418:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
419:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
420:     LD  4,-5(1)	Pop left into ac1 
421:    DIV  3,4,3	Op / 
422:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
423:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
424:     LD  4,-5(1)	Pop left into ac1 
425:    MOD  3,4,3	Op % 
426:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
427:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
428:     LD  4,-5(1)	Pop left into ac1 
429:    ADD  3,4,3	Op + 
430:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
431:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
432:     LD  4,-5(1)	Pop left into ac1 
433:    TLE  3,4,3	Op <= 
434:    LDC  4,1(6)	Load 1 
435:    XOR  3,3,4	Op XOR to get logical not 
436:    LDC  4,1(6)	Load 1 
437:    XOR  3,3,4	Op XOR to get logical not 
438:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
439:    LDA  1,-3(1)	Ghost frame becomes new active frame 
440:    LDA  3,1(7)	Return address in ac 
441:    JMP  7,-425(7)	CALL outputb
442:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
443:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
444:    LDA  1,-3(1)	Ghost frame becomes new active frame 
445:    LDA  3,1(7)	Return address in ac 
446:    JMP  7,-413(7)	CALL outnl
447:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
448:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
449:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
450:    LDC  3,111(6)	Load integer constant 
451:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
452:    LDA  1,-5(1)	Ghost frame becomes new active frame 
453:    LDA  3,1(7)	Return address in ac 
454:    JMP  7,-416(7)	CALL ident
455:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
456:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
457:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
458:     LD  4,-5(1)	Pop left into ac1 
459:    ADD  3,4,3	Op + 
460:    NEG  3,3,3	Op unary - 
461:    NEG  3,3,3	Op unary - 
462:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
463:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
464:     LD  4,-5(1)	Pop left into ac1 
465:    MUL  3,4,3	Op * 
466:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
467:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
468:     LD  4,-5(1)	Pop left into ac1 
469:    DIV  3,4,3	Op / 
470:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
471:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
472:     LD  4,-5(1)	Pop left into ac1 
473:    MOD  3,4,3	Op % 
474:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
475:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
476:     LD  4,-5(1)	Pop left into ac1 
477:    ADD  3,4,3	Op + 
478:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
479:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
480:     LD  4,-5(1)	Pop left into ac1 
481:    TLE  3,4,3	Op <= 
482:    LDC  4,1(6)	Load 1 
483:    XOR  3,3,4	Op XOR to get logical not 
484:    LDC  4,1(6)	Load 1 
485:    XOR  3,3,4	Op XOR to get logical not 
486:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
487:    LDC  3,777(6)	Load integer constant 
488:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
489:    LDC  3,888(6)	Load integer constant 
* TOFF inc: -6
490:     LD  4,-6(1)	Pop left into ac1 
491:    TLT  3,4,3	Op < 
* TOFF inc: -5
492:     LD  4,-5(1)	Pop left into ac1 
493:    AND  3,4,3	Op AND 
494:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
495:    LDA  1,-3(1)	Ghost frame becomes new active frame 
496:    LDA  3,1(7)	Return address in ac 
497:    JMP  7,-481(7)	CALL outputb
498:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
499:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
500:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
501:    LDC  3,111(6)	Load integer constant 
502:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
503:    LDA  1,-5(1)	Ghost frame becomes new active frame 
504:    LDA  3,1(7)	Return address in ac 
505:    JMP  7,-467(7)	CALL ident
506:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
507:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
508:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
509:     LD  4,-5(1)	Pop left into ac1 
510:    ADD  3,4,3	Op + 
511:    NEG  3,3,3	Op unary - 
512:    NEG  3,3,3	Op unary - 
513:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
514:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
515:     LD  4,-5(1)	Pop left into ac1 
516:    MUL  3,4,3	Op * 
517:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
518:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
519:     LD  4,-5(1)	Pop left into ac1 
520:    DIV  3,4,3	Op / 
521:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
522:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
523:     LD  4,-5(1)	Pop left into ac1 
524:    MOD  3,4,3	Op % 
525:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
526:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
527:     LD  4,-5(1)	Pop left into ac1 
528:    ADD  3,4,3	Op + 
529:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
530:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
531:     LD  4,-5(1)	Pop left into ac1 
532:    TLE  3,4,3	Op <= 
533:    LDC  4,1(6)	Load 1 
534:    XOR  3,3,4	Op XOR to get logical not 
535:    LDC  4,1(6)	Load 1 
536:    XOR  3,3,4	Op XOR to get logical not 
537:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
538:    LDC  3,777(6)	Load integer constant 
539:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
540:    LDC  3,888(6)	Load integer constant 
* TOFF inc: -6
541:     LD  4,-6(1)	Pop left into ac1 
542:    TLT  3,4,3	Op < 
* TOFF inc: -5
543:     LD  4,-5(1)	Pop left into ac1 
544:    AND  3,4,3	Op AND 
545:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
546:    LDC  3,999(6)	Load integer constant 
547:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
548:    LDC  3,1000(6)	Load integer constant 
* TOFF inc: -6
549:     LD  4,-6(1)	Pop left into ac1 
* TOFF inc: -5
550:     LD  4,-5(1)	Pop left into ac1 
551:     OR  3,4,3	Op OR 
552:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
553:    LDA  1,-3(1)	Ghost frame becomes new active frame 
554:    LDA  3,1(7)	Return address in ac 
555:    JMP  7,-539(7)	CALL outputb
556:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
557:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
558:    LDA  1,-3(1)	Ghost frame becomes new active frame 
559:    LDA  3,1(7)	Return address in ac 
560:    JMP  7,-527(7)	CALL outnl
561:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outputb
562:     ST  1,-3(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
* CALL ident
563:     ST  1,-5(1)	Store fp in ghost frame for ident
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
564:    LDC  3,111(6)	Load integer constant 
565:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end ident
566:    LDA  1,-5(1)	Ghost frame becomes new active frame 
567:    LDA  3,1(7)	Return address in ac 
568:    JMP  7,-530(7)	CALL ident
569:    LDA  3,0(2)	Save the result in ac 
* Call end ident
* TOFF set before ghost frame: -5
570:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
571:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
572:     LD  4,-5(1)	Pop left into ac1 
573:    ADD  3,4,3	Op + 
574:    NEG  3,3,3	Op unary - 
575:    NEG  3,3,3	Op unary - 
576:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
577:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -5
578:     LD  4,-5(1)	Pop left into ac1 
579:    MUL  3,4,3	Op * 
580:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
581:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -5
582:     LD  4,-5(1)	Pop left into ac1 
583:    DIV  3,4,3	Op / 
584:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
585:    LDC  3,42(6)	Load integer constant 
* TOFF inc: -5
586:     LD  4,-5(1)	Pop left into ac1 
587:    MOD  3,4,3	Op % 
588:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
589:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -5
590:     LD  4,-5(1)	Pop left into ac1 
591:    ADD  3,4,3	Op + 
592:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
593:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -5
594:     LD  4,-5(1)	Pop left into ac1 
595:    TLE  3,4,3	Op <= 
596:    LDC  4,1(6)	Load 1 
597:    XOR  3,3,4	Op XOR to get logical not 
598:    LDC  4,1(6)	Load 1 
599:    XOR  3,3,4	Op XOR to get logical not 
600:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
601:    LDC  3,777(6)	Load integer constant 
602:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
603:    LDC  3,888(6)	Load integer constant 
* TOFF inc: -6
604:     LD  4,-6(1)	Pop left into ac1 
605:    TLT  3,4,3	Op < 
* TOFF inc: -5
606:     LD  4,-5(1)	Pop left into ac1 
607:    AND  3,4,3	Op AND 
608:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
609:    LDC  3,999(6)	Load integer constant 
610:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
611:    LDC  3,1000(6)	Load integer constant 
* TOFF inc: -6
612:     LD  4,-6(1)	Pop left into ac1 
* TOFF inc: -5
613:     LD  4,-5(1)	Pop left into ac1 
614:     OR  3,4,3	Op OR 
615:     ST  3,-2(1)	Store variable x
616:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end outputb
617:    LDA  1,-3(1)	Ghost frame becomes new active frame 
618:    LDA  3,1(7)	Return address in ac 
619:    JMP  7,-603(7)	CALL outputb
620:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
621:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
622:    LDA  1,-3(1)	Ghost frame becomes new active frame 
623:    LDA  3,1(7)	Return address in ac 
624:    JMP  7,-591(7)	CALL outnl
625:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
626:    LDC  2,0(6)	Set return value to 0 
627:     LD  3,-1(1)	Load return address 
628:     LD  1,0(1)	Adjust fp 
629:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,629(7)	Jump to init [backpatch] 
* INIT 
630:    LDA  1,0(0)	set first frame at end of globals 
631:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
632:    LDA  3,1(7)	Return address in ac 
633:    JMP  7,-585(7)	Jump to main 
634:   HALT  0,0,0	DONE! 
* END INIT 
