* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  ops.c-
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
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
 40:    LDC  3,0(6)	Load integer constant 
 41:     ST  3,-6(1)	Push index 
* TOFF dec: -7
 42:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -6
 43:     LD  4,-6(1)	Pop index 
 44:    LDA  5,-1(0)	Load address of base of array y
 45:    SUB  5,5,4	Compute offset of value 
 46:     ST  3,0(5)	Store variable y
* EXPRESSION 
 47:    LDC  3,5(6)	Load integer constant 
 48:     ST  3,-6(1)	Push index 
* TOFF dec: -7
 49:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -6
 50:     LD  4,-6(1)	Pop index 
 51:    LDA  5,-1(0)	Load address of base of array y
 52:    SUB  5,5,4	Compute offset of value 
 53:     ST  3,0(5)	Store variable y
* EXPRESSION 
 54:    LDC  3,8(6)	Load integer constant 
 55:     ST  3,-6(1)	Push index 
* TOFF dec: -7
 56:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -6
 57:     LD  4,-6(1)	Pop index 
 58:    LDA  5,-1(0)	Load address of base of array y
 59:    SUB  5,5,4	Compute offset of value 
 60:     ST  3,0(5)	Store variable y
* EXPRESSION 
 61:    LDC  3,50(6)	Load integer constant 
 62:     ST  3,-2(1)	Store variable a
* EXPRESSION 
 63:    LDC  3,1(6)	Load integer constant 
 64:     ST  3,-3(1)	Store variable b
* EXPRESSION 
 65:    LDC  3,8(6)	Load integer constant 
 66:     ST  3,-4(1)	Store variable c
* EXPRESSION 
 67:    LDC  3,0(6)	Load Boolean constant 
 68:     ST  3,-11(0)	Store variable x
* EXPRESSION 
 69:    LDC  3,1(6)	Load Boolean constant 
 70:     ST  3,-5(1)	Store variable z
* EXPRESSION 
* CALL outputb
 71:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 72:     LD  3,-2(1)	Load variable a
 73:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 74:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -8
 75:     LD  4,-8(1)	Pop left into ac1 
 76:    TLE  3,4,3	Op <= 
 77:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
 78:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 79:    LDA  3,1(7)	Return address in ac 
 80:    JMP  7,-64(7)	CALL outputb
 81:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
 82:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 83:     LD  3,-3(1)	Load variable b
 84:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 85:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
 86:     LD  4,-8(1)	Pop left into ac1 
 87:    TLE  3,4,3	Op <= 
 88:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
 89:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 90:    LDA  3,1(7)	Return address in ac 
 91:    JMP  7,-75(7)	CALL outputb
 92:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
 93:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 94:    LDC  3,50(6)	Load integer constant 
 95:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 96:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
 97:     LD  4,-8(1)	Pop left into ac1 
 98:    TLE  3,4,3	Op <= 
 99:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
100:    LDA  1,-6(1)	Ghost frame becomes new active frame 
101:    LDA  3,1(7)	Return address in ac 
102:    JMP  7,-86(7)	CALL outputb
103:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
104:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
105:    LDA  1,-6(1)	Ghost frame becomes new active frame 
106:    LDA  3,1(7)	Return address in ac 
107:    JMP  7,-74(7)	CALL outnl
108:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
109:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
110:    LDC  3,50(6)	Load integer constant 
111:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
112:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -8
113:     LD  4,-8(1)	Pop left into ac1 
114:    TLT  3,4,3	Op < 
115:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
116:    LDA  1,-6(1)	Ghost frame becomes new active frame 
117:    LDA  3,1(7)	Return address in ac 
118:    JMP  7,-102(7)	CALL outputb
119:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
120:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
121:     LD  3,-3(1)	Load variable b
122:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
123:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
124:     LD  4,-8(1)	Pop left into ac1 
125:    TLT  3,4,3	Op < 
126:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
127:    LDA  1,-6(1)	Ghost frame becomes new active frame 
128:    LDA  3,1(7)	Return address in ac 
129:    JMP  7,-113(7)	CALL outputb
130:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
131:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
132:     LD  3,-2(1)	Load variable a
133:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
134:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
135:     LD  4,-8(1)	Pop left into ac1 
136:    TLT  3,4,3	Op < 
137:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
138:    LDA  1,-6(1)	Ghost frame becomes new active frame 
139:    LDA  3,1(7)	Return address in ac 
140:    JMP  7,-124(7)	CALL outputb
141:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
142:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
143:    LDA  1,-6(1)	Ghost frame becomes new active frame 
144:    LDA  3,1(7)	Return address in ac 
145:    JMP  7,-112(7)	CALL outnl
146:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
147:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
148:    LDC  3,50(6)	Load integer constant 
149:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
150:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -8
151:     LD  4,-8(1)	Pop left into ac1 
152:    TGT  3,4,3	Op > 
153:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
154:    LDA  1,-6(1)	Ghost frame becomes new active frame 
155:    LDA  3,1(7)	Return address in ac 
156:    JMP  7,-140(7)	CALL outputb
157:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
158:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
159:    LDC  3,1(6)	Load integer constant 
160:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
161:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
162:     LD  4,-8(1)	Pop left into ac1 
163:    TGT  3,4,3	Op > 
164:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
165:    LDA  1,-6(1)	Ghost frame becomes new active frame 
166:    LDA  3,1(7)	Return address in ac 
167:    JMP  7,-151(7)	CALL outputb
168:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
169:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
170:    LDC  3,50(6)	Load integer constant 
171:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
172:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
173:     LD  4,-8(1)	Pop left into ac1 
174:    TGT  3,4,3	Op > 
175:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
176:    LDA  1,-6(1)	Ghost frame becomes new active frame 
177:    LDA  3,1(7)	Return address in ac 
178:    JMP  7,-162(7)	CALL outputb
179:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
180:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
181:    LDA  1,-6(1)	Ghost frame becomes new active frame 
182:    LDA  3,1(7)	Return address in ac 
183:    JMP  7,-150(7)	CALL outnl
184:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
185:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
186:    LDC  3,50(6)	Load integer constant 
187:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
188:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -8
189:     LD  4,-8(1)	Pop left into ac1 
190:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
191:    LDA  1,-6(1)	Ghost frame becomes new active frame 
192:    LDA  3,1(7)	Return address in ac 
193:    JMP  7,-177(7)	CALL outputb
194:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
195:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
196:    LDC  3,1(6)	Load integer constant 
197:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
198:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
199:     LD  4,-8(1)	Pop left into ac1 
200:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
201:    LDA  1,-6(1)	Ghost frame becomes new active frame 
202:    LDA  3,1(7)	Return address in ac 
203:    JMP  7,-187(7)	CALL outputb
204:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
205:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
206:    LDC  3,50(6)	Load integer constant 
207:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
208:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
209:     LD  4,-8(1)	Pop left into ac1 
210:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
211:    LDA  1,-6(1)	Ghost frame becomes new active frame 
212:    LDA  3,1(7)	Return address in ac 
213:    JMP  7,-197(7)	CALL outputb
214:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
215:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
216:    LDA  1,-6(1)	Ghost frame becomes new active frame 
217:    LDA  3,1(7)	Return address in ac 
218:    JMP  7,-185(7)	CALL outnl
219:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
220:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
221:    LDA  3,-1(0)	Load address of base of array y
222:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
223:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -8
224:     LD  4,-8(1)	Pop left into ac1 
225:    SUB  3,4,3	compute location from index 
226:     LD  3,0(3)	Load array element 
227:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
228:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
229:     LD  4,-8(1)	Pop left into ac1 
230:    TEQ  3,4,3	Op == 
231:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
232:    LDA  1,-6(1)	Ghost frame becomes new active frame 
233:    LDA  3,1(7)	Return address in ac 
234:    JMP  7,-218(7)	CALL outputb
235:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
236:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
237:     LD  3,-2(1)	Load variable a
238:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
239:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
240:     LD  4,-8(1)	Pop left into ac1 
241:    TEQ  3,4,3	Op == 
242:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
243:    LDA  1,-6(1)	Ghost frame becomes new active frame 
244:    LDA  3,1(7)	Return address in ac 
245:    JMP  7,-229(7)	CALL outputb
246:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
247:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
248:     LD  3,-3(1)	Load variable b
249:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
250:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
251:     LD  4,-8(1)	Pop left into ac1 
252:    TEQ  3,4,3	Op == 
253:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
254:    LDA  1,-6(1)	Ghost frame becomes new active frame 
255:    LDA  3,1(7)	Return address in ac 
256:    JMP  7,-240(7)	CALL outputb
257:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
258:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
259:    LDA  1,-6(1)	Ghost frame becomes new active frame 
260:    LDA  3,1(7)	Return address in ac 
261:    JMP  7,-228(7)	CALL outnl
262:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
263:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
264:    LDA  3,-1(0)	Load address of base of array y
265:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
266:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -8
267:     LD  4,-8(1)	Pop left into ac1 
268:    SUB  3,4,3	compute location from index 
269:     LD  3,0(3)	Load array element 
270:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
271:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
272:     LD  4,-8(1)	Pop left into ac1 
273:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
274:    LDA  1,-6(1)	Ghost frame becomes new active frame 
275:    LDA  3,1(7)	Return address in ac 
276:    JMP  7,-260(7)	CALL outputb
277:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
278:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
279:    LDA  3,-1(0)	Load address of base of array y
280:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
281:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -8
282:     LD  4,-8(1)	Pop left into ac1 
283:    SUB  3,4,3	compute location from index 
284:     LD  3,0(3)	Load array element 
285:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
286:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
287:     LD  4,-8(1)	Pop left into ac1 
288:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
289:    LDA  1,-6(1)	Ghost frame becomes new active frame 
290:    LDA  3,1(7)	Return address in ac 
291:    JMP  7,-275(7)	CALL outputb
292:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
293:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
294:     LD  3,-2(1)	Load variable a
295:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
296:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
297:     LD  4,-8(1)	Pop left into ac1 
298:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
299:    LDA  1,-6(1)	Ghost frame becomes new active frame 
300:    LDA  3,1(7)	Return address in ac 
301:    JMP  7,-285(7)	CALL outputb
302:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
303:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
304:     LD  3,-3(1)	Load variable b
305:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
306:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
307:     LD  4,-8(1)	Pop left into ac1 
308:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
309:    LDA  1,-6(1)	Ghost frame becomes new active frame 
310:    LDA  3,1(7)	Return address in ac 
311:    JMP  7,-295(7)	CALL outputb
312:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
313:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
314:    LDA  1,-6(1)	Ghost frame becomes new active frame 
315:    LDA  3,1(7)	Return address in ac 
316:    JMP  7,-283(7)	CALL outnl
317:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
318:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
319:    LDC  3,1(6)	Load Boolean constant 
320:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
321:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -8
322:     LD  4,-8(1)	Pop left into ac1 
323:    AND  3,4,3	Op AND 
324:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
325:    LDA  1,-6(1)	Ghost frame becomes new active frame 
326:    LDA  3,1(7)	Return address in ac 
327:    JMP  7,-311(7)	CALL outputb
328:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
329:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
330:    LDC  3,1(6)	Load Boolean constant 
331:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
332:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -8
333:     LD  4,-8(1)	Pop left into ac1 
334:    AND  3,4,3	Op AND 
335:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
336:    LDA  1,-6(1)	Ghost frame becomes new active frame 
337:    LDA  3,1(7)	Return address in ac 
338:    JMP  7,-322(7)	CALL outputb
339:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
340:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
341:    LDC  3,0(6)	Load Boolean constant 
342:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
343:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -8
344:     LD  4,-8(1)	Pop left into ac1 
345:    AND  3,4,3	Op AND 
346:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
347:    LDA  1,-6(1)	Ghost frame becomes new active frame 
348:    LDA  3,1(7)	Return address in ac 
349:    JMP  7,-333(7)	CALL outputb
350:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
351:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
352:    LDC  3,0(6)	Load Boolean constant 
353:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
354:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -8
355:     LD  4,-8(1)	Pop left into ac1 
356:    AND  3,4,3	Op AND 
357:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
358:    LDA  1,-6(1)	Ghost frame becomes new active frame 
359:    LDA  3,1(7)	Return address in ac 
360:    JMP  7,-344(7)	CALL outputb
361:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
362:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
363:    LDA  1,-6(1)	Ghost frame becomes new active frame 
364:    LDA  3,1(7)	Return address in ac 
365:    JMP  7,-332(7)	CALL outnl
366:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
367:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
368:    LDC  3,1(6)	Load Boolean constant 
369:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
370:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -8
371:     LD  4,-8(1)	Pop left into ac1 
372:     OR  3,4,3	Op OR 
373:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
374:    LDA  1,-6(1)	Ghost frame becomes new active frame 
375:    LDA  3,1(7)	Return address in ac 
376:    JMP  7,-360(7)	CALL outputb
377:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
378:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
379:     LD  3,-5(1)	Load variable z
380:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
381:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -8
382:     LD  4,-8(1)	Pop left into ac1 
383:     OR  3,4,3	Op OR 
384:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
385:    LDA  1,-6(1)	Ghost frame becomes new active frame 
386:    LDA  3,1(7)	Return address in ac 
387:    JMP  7,-371(7)	CALL outputb
388:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
389:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
390:    LDC  3,0(6)	Load Boolean constant 
391:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
392:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -8
393:     LD  4,-8(1)	Pop left into ac1 
394:     OR  3,4,3	Op OR 
395:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
396:    LDA  1,-6(1)	Ghost frame becomes new active frame 
397:    LDA  3,1(7)	Return address in ac 
398:    JMP  7,-382(7)	CALL outputb
399:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
400:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
401:    LDC  3,0(6)	Load Boolean constant 
402:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
403:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -8
404:     LD  4,-8(1)	Pop left into ac1 
405:     OR  3,4,3	Op OR 
406:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
407:    LDA  1,-6(1)	Ghost frame becomes new active frame 
408:    LDA  3,1(7)	Return address in ac 
409:    JMP  7,-393(7)	CALL outputb
410:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
411:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
412:    LDA  1,-6(1)	Ghost frame becomes new active frame 
413:    LDA  3,1(7)	Return address in ac 
414:    JMP  7,-381(7)	CALL outnl
415:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
416:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
417:    LDC  3,1(6)	Load Boolean constant 
418:    LDC  4,1(6)	Load 1 
419:    XOR  3,3,4	Op XOR to get logical not 
420:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
421:    LDA  1,-6(1)	Ghost frame becomes new active frame 
422:    LDA  3,1(7)	Return address in ac 
423:    JMP  7,-407(7)	CALL outputb
424:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
425:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
426:     LD  3,-11(0)	Load variable x
427:    LDC  4,1(6)	Load 1 
428:    XOR  3,3,4	Op XOR to get logical not 
429:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
430:    LDA  1,-6(1)	Ghost frame becomes new active frame 
431:    LDA  3,1(7)	Return address in ac 
432:    JMP  7,-416(7)	CALL outputb
433:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
434:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
435:    LDA  1,-6(1)	Ghost frame becomes new active frame 
436:    LDA  3,1(7)	Return address in ac 
437:    JMP  7,-404(7)	CALL outnl
438:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
439:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
440:    LDC  3,5(6)	Load integer constant 
441:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
442:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
443:     LD  4,-8(1)	Pop left into ac1 
444:    ADD  3,4,3	Op + 
445:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
446:    LDA  1,-6(1)	Ghost frame becomes new active frame 
447:    LDA  3,1(7)	Return address in ac 
448:    JMP  7,-443(7)	CALL output
449:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
450:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
451:    LDA  3,-1(0)	Load address of base of array y
452:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
453:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
454:     LD  4,-8(1)	Pop left into ac1 
455:    SUB  3,4,3	compute location from index 
456:     LD  3,0(3)	Load array element 
457:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
458:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
459:     LD  4,-8(1)	Pop left into ac1 
460:    ADD  3,4,3	Op + 
461:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
462:    LDA  1,-6(1)	Ghost frame becomes new active frame 
463:    LDA  3,1(7)	Return address in ac 
464:    JMP  7,-459(7)	CALL output
465:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
466:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
467:    LDA  1,-6(1)	Ghost frame becomes new active frame 
468:    LDA  3,1(7)	Return address in ac 
469:    JMP  7,-436(7)	CALL outnl
470:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
471:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
472:    LDC  3,5(6)	Load integer constant 
473:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
474:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
475:     LD  4,-8(1)	Pop left into ac1 
476:    SUB  3,4,3	Op - 
477:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
478:    LDA  1,-6(1)	Ghost frame becomes new active frame 
479:    LDA  3,1(7)	Return address in ac 
480:    JMP  7,-475(7)	CALL output
481:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
482:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
483:    LDC  3,30(6)	Load integer constant 
484:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
485:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -8
486:     LD  4,-8(1)	Pop left into ac1 
487:    SUB  3,4,3	Op - 
488:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
489:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
490:     LD  4,-8(1)	Pop left into ac1 
491:    SUB  3,4,3	Op - 
492:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
493:    LDA  1,-6(1)	Ghost frame becomes new active frame 
494:    LDA  3,1(7)	Return address in ac 
495:    JMP  7,-490(7)	CALL output
496:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
497:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
498:    LDA  1,-6(1)	Ghost frame becomes new active frame 
499:    LDA  3,1(7)	Return address in ac 
500:    JMP  7,-467(7)	CALL outnl
501:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
502:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
503:     LD  3,-2(1)	Load variable a
504:    NEG  3,3,3	Op unary - 
505:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
506:    LDA  1,-6(1)	Ghost frame becomes new active frame 
507:    LDA  3,1(7)	Return address in ac 
508:    JMP  7,-503(7)	CALL output
509:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
510:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
511:    LDC  3,0(6)	Load integer constant 
512:    NEG  3,3,3	Op unary - 
513:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
514:    LDA  1,-6(1)	Ghost frame becomes new active frame 
515:    LDA  3,1(7)	Return address in ac 
516:    JMP  7,-511(7)	CALL output
517:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
518:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
519:    LDC  3,1(6)	Load integer constant 
520:    NEG  3,3,3	Op unary - 
521:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
522:    LDA  1,-6(1)	Ghost frame becomes new active frame 
523:    LDA  3,1(7)	Return address in ac 
524:    JMP  7,-519(7)	CALL output
525:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
526:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
527:    LDA  1,-6(1)	Ghost frame becomes new active frame 
528:    LDA  3,1(7)	Return address in ac 
529:    JMP  7,-496(7)	CALL outnl
530:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
531:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
532:    LDC  3,2(6)	Load integer constant 
533:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
534:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -8
535:     LD  4,-8(1)	Pop left into ac1 
536:    MUL  3,4,3	Op * 
537:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
538:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -8
539:     LD  4,-8(1)	Pop left into ac1 
540:    MUL  3,4,3	Op * 
541:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
542:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -8
543:     LD  4,-8(1)	Pop left into ac1 
544:    MUL  3,4,3	Op * 
545:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
546:    LDC  3,11(6)	Load integer constant 
* TOFF inc: -8
547:     LD  4,-8(1)	Pop left into ac1 
548:    MUL  3,4,3	Op * 
549:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
550:    LDA  1,-6(1)	Ghost frame becomes new active frame 
551:    LDA  3,1(7)	Return address in ac 
552:    JMP  7,-547(7)	CALL output
553:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
554:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
555:    LDC  3,50(6)	Load integer constant 
556:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
557:    LDA  3,-1(0)	Load address of base of array y
558:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
559:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -9
560:     LD  4,-9(1)	Pop left into ac1 
561:    SUB  3,4,3	compute location from index 
562:     LD  3,0(3)	Load array element 
* TOFF inc: -8
563:     LD  4,-8(1)	Pop left into ac1 
564:    MUL  3,4,3	Op * 
565:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
566:    LDA  1,-6(1)	Ghost frame becomes new active frame 
567:    LDA  3,1(7)	Return address in ac 
568:    JMP  7,-563(7)	CALL output
569:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
570:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
571:    LDA  3,-1(0)	Load address of base of array y
572:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
573:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -8
574:     LD  4,-8(1)	Pop left into ac1 
575:    SUB  3,4,3	compute location from index 
576:     LD  3,0(3)	Load array element 
577:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
578:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
579:     LD  4,-8(1)	Pop left into ac1 
580:    MUL  3,4,3	Op * 
581:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
582:    LDA  1,-6(1)	Ghost frame becomes new active frame 
583:    LDA  3,1(7)	Return address in ac 
584:    JMP  7,-579(7)	CALL output
585:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
586:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
587:    LDA  1,-6(1)	Ghost frame becomes new active frame 
588:    LDA  3,1(7)	Return address in ac 
589:    JMP  7,-556(7)	CALL outnl
590:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
591:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
592:    LDC  3,50(6)	Load integer constant 
593:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
594:    LDA  3,-1(0)	Load address of base of array y
595:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
596:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -9
597:     LD  4,-9(1)	Pop left into ac1 
598:    SUB  3,4,3	compute location from index 
599:     LD  3,0(3)	Load array element 
* TOFF inc: -8
600:     LD  4,-8(1)	Pop left into ac1 
601:    DIV  3,4,3	Op / 
602:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
603:    LDA  1,-6(1)	Ghost frame becomes new active frame 
604:    LDA  3,1(7)	Return address in ac 
605:    JMP  7,-600(7)	CALL output
606:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
607:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
608:    LDA  3,-1(0)	Load address of base of array y
609:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
610:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -8
611:     LD  4,-8(1)	Pop left into ac1 
612:    SUB  3,4,3	compute location from index 
613:     LD  3,0(3)	Load array element 
614:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
615:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
616:     LD  4,-8(1)	Pop left into ac1 
617:    DIV  3,4,3	Op / 
618:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
619:    LDA  1,-6(1)	Ghost frame becomes new active frame 
620:    LDA  3,1(7)	Return address in ac 
621:    JMP  7,-616(7)	CALL output
622:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
623:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
624:    LDA  3,-1(0)	Load address of base of array y
625:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
626:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -8
627:     LD  4,-8(1)	Pop left into ac1 
628:    SUB  3,4,3	compute location from index 
629:     LD  3,0(3)	Load array element 
630:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
631:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
632:     LD  4,-8(1)	Pop left into ac1 
633:    DIV  3,4,3	Op / 
634:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
635:    LDA  1,-6(1)	Ghost frame becomes new active frame 
636:    LDA  3,1(7)	Return address in ac 
637:    JMP  7,-632(7)	CALL output
638:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
639:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
640:    LDC  3,210(6)	Load integer constant 
641:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
642:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -8
643:     LD  4,-8(1)	Pop left into ac1 
644:    DIV  3,4,3	Op / 
645:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
646:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -8
647:     LD  4,-8(1)	Pop left into ac1 
648:    DIV  3,4,3	Op / 
649:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
650:    LDA  1,-6(1)	Ghost frame becomes new active frame 
651:    LDA  3,1(7)	Return address in ac 
652:    JMP  7,-647(7)	CALL output
653:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
654:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
655:    LDA  1,-6(1)	Ghost frame becomes new active frame 
656:    LDA  3,1(7)	Return address in ac 
657:    JMP  7,-624(7)	CALL outnl
658:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
659:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
660:    LDC  3,211(6)	Load integer constant 
661:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
662:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -8
663:     LD  4,-8(1)	Pop left into ac1 
664:    MOD  3,4,3	Op % 
665:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
666:    LDA  1,-6(1)	Ghost frame becomes new active frame 
667:    LDA  3,1(7)	Return address in ac 
668:    JMP  7,-663(7)	CALL output
669:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
670:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
671:    LDC  3,211(6)	Load integer constant 
672:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
673:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -8
674:     LD  4,-8(1)	Pop left into ac1 
675:    MOD  3,4,3	Op % 
676:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
677:    LDA  1,-6(1)	Ghost frame becomes new active frame 
678:    LDA  3,1(7)	Return address in ac 
679:    JMP  7,-674(7)	CALL output
680:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
681:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
682:    LDC  3,211(6)	Load integer constant 
683:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
684:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -8
685:     LD  4,-8(1)	Pop left into ac1 
686:    MOD  3,4,3	Op % 
687:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
688:    LDA  1,-6(1)	Ghost frame becomes new active frame 
689:    LDA  3,1(7)	Return address in ac 
690:    JMP  7,-685(7)	CALL output
691:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
692:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
693:    LDC  3,211(6)	Load integer constant 
694:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
695:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -8
696:     LD  4,-8(1)	Pop left into ac1 
697:    MOD  3,4,3	Op % 
698:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
699:    LDA  1,-6(1)	Ghost frame becomes new active frame 
700:    LDA  3,1(7)	Return address in ac 
701:    JMP  7,-696(7)	CALL output
702:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
703:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
704:    LDC  3,211(6)	Load integer constant 
705:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
706:    LDC  3,100(6)	Load integer constant 
* TOFF inc: -8
707:     LD  4,-8(1)	Pop left into ac1 
708:    MOD  3,4,3	Op % 
709:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
710:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -8
711:     LD  4,-8(1)	Pop left into ac1 
712:    MOD  3,4,3	Op % 
713:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
714:    LDA  1,-6(1)	Ghost frame becomes new active frame 
715:    LDA  3,1(7)	Return address in ac 
716:    JMP  7,-711(7)	CALL output
717:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
718:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
719:    LDA  1,-6(1)	Ghost frame becomes new active frame 
720:    LDA  3,1(7)	Return address in ac 
721:    JMP  7,-688(7)	CALL outnl
722:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
723:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
724:    LDC  3,43(6)	Load integer constant 
725:     ST  3,-4(1)	Store variable c
726:     ST  3,-3(1)	Store variable b
727:     ST  3,-2(1)	Store variable a
728:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
729:    LDA  1,-6(1)	Ghost frame becomes new active frame 
730:    LDA  3,1(7)	Return address in ac 
731:    JMP  7,-726(7)	CALL output
732:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
733:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
734:     LD  3,-2(1)	Load variable a
735:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
736:    LDA  1,-6(1)	Ghost frame becomes new active frame 
737:    LDA  3,1(7)	Return address in ac 
738:    JMP  7,-733(7)	CALL output
739:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
740:    LDC  3,3(6)	Load integer constant 
741:     ST  3,-3(1)	Store variable b
742:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
743:    LDC  3,4(6)	Load integer constant 
744:     ST  3,-4(1)	Store variable c
* TOFF inc: -6
745:     LD  4,-6(1)	Pop left into ac1 
746:    MUL  3,4,3	Op * 
747:     ST  3,-2(1)	Store variable a
* EXPRESSION 
* CALL output
748:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
749:     LD  3,-2(1)	Load variable a
750:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
751:    LDA  1,-6(1)	Ghost frame becomes new active frame 
752:    LDA  3,1(7)	Return address in ac 
753:    JMP  7,-748(7)	CALL output
754:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
755:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
756:    LDA  1,-6(1)	Ghost frame becomes new active frame 
757:    LDA  3,1(7)	Return address in ac 
758:    JMP  7,-725(7)	CALL outnl
759:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
760:    LDC  3,44(6)	Load integer constant 
761:     ST  3,-2(1)	Store variable a
* EXPRESSION 
762:    LDC  3,2(6)	Load integer constant 
763:     ST  3,-3(1)	Store variable b
* EXPRESSION 
* CALL output
764:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
765:     LD  3,-3(1)	Load variable b
766:     LD  4,-2(1)	load lhs variable a
767:    ADD  3,4,3	op += 
768:     ST  3,-2(1)	Store variable a
769:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
770:    LDA  1,-6(1)	Ghost frame becomes new active frame 
771:    LDA  3,1(7)	Return address in ac 
772:    JMP  7,-767(7)	CALL output
773:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
774:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
775:     LD  3,-3(1)	Load variable b
776:     LD  4,-2(1)	load lhs variable a
777:    SUB  3,4,3	op -= 
778:     ST  3,-2(1)	Store variable a
779:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
780:    LDA  1,-6(1)	Ghost frame becomes new active frame 
781:    LDA  3,1(7)	Return address in ac 
782:    JMP  7,-777(7)	CALL output
783:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
784:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
785:     LD  3,-2(1)	Load variable a
786:     LD  4,-2(1)	load lhs variable a
787:    SUB  3,4,3	op -= 
788:     ST  3,-2(1)	Store variable a
789:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
790:    LDA  1,-6(1)	Ghost frame becomes new active frame 
791:    LDA  3,1(7)	Return address in ac 
792:    JMP  7,-787(7)	CALL output
793:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
794:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
795:    LDC  3,10(6)	Load integer constant 
796:     LD  4,-3(1)	load lhs variable b
797:    ADD  3,4,3	op += 
798:     ST  3,-3(1)	Store variable b
799:     LD  4,-2(1)	load lhs variable a
800:    ADD  3,4,3	op += 
801:     ST  3,-2(1)	Store variable a
802:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
803:    LDA  1,-6(1)	Ghost frame becomes new active frame 
804:    LDA  3,1(7)	Return address in ac 
805:    JMP  7,-800(7)	CALL output
806:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
807:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
808:    LDA  1,-6(1)	Ghost frame becomes new active frame 
809:    LDA  3,1(7)	Return address in ac 
810:    JMP  7,-777(7)	CALL outnl
811:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
812:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
813:    LDC  3,3(6)	Load integer constant 
814:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
815:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -8
816:     LD  4,-8(1)	Pop left into ac1 
817:    SUB  3,4,3	Op - 
818:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
819:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -8
820:     LD  4,-8(1)	Pop left into ac1 
821:    SUB  3,4,3	Op - 
822:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
823:    LDA  1,-6(1)	Ghost frame becomes new active frame 
824:    LDA  3,1(7)	Return address in ac 
825:    JMP  7,-820(7)	CALL output
826:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
827:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
828:    LDC  3,211(6)	Load integer constant 
829:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
830:    LDC  3,17(6)	Load integer constant 
* TOFF inc: -8
831:     LD  4,-8(1)	Pop left into ac1 
832:    DIV  3,4,3	Op / 
833:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
834:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -8
835:     LD  4,-8(1)	Pop left into ac1 
836:    DIV  3,4,3	Op / 
837:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
838:    LDA  1,-6(1)	Ghost frame becomes new active frame 
839:    LDA  3,1(7)	Return address in ac 
840:    JMP  7,-835(7)	CALL output
841:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
842:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
843:    LDC  3,211(6)	Load integer constant 
844:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
845:    LDC  3,17(6)	Load integer constant 
846:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
847:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -9
848:     LD  4,-9(1)	Pop left into ac1 
849:    DIV  3,4,3	Op / 
* TOFF inc: -8
850:     LD  4,-8(1)	Pop left into ac1 
851:    DIV  3,4,3	Op / 
852:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
853:    LDA  1,-6(1)	Ghost frame becomes new active frame 
854:    LDA  3,1(7)	Return address in ac 
855:    JMP  7,-850(7)	CALL output
856:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
857:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
858:    LDC  3,1(6)	Load Boolean constant 
859:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
860:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -8
861:     LD  4,-8(1)	Pop left into ac1 
862:     OR  3,4,3	Op OR 
863:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
864:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -8
865:     LD  4,-8(1)	Pop left into ac1 
866:    AND  3,4,3	Op AND 
867:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
868:    LDA  1,-6(1)	Ghost frame becomes new active frame 
869:    LDA  3,1(7)	Return address in ac 
870:    JMP  7,-854(7)	CALL outputb
871:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
872:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
873:    LDC  3,1(6)	Load Boolean constant 
874:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
875:    LDC  3,0(6)	Load Boolean constant 
876:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
877:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -9
878:     LD  4,-9(1)	Pop left into ac1 
879:    AND  3,4,3	Op AND 
* TOFF inc: -8
880:     LD  4,-8(1)	Pop left into ac1 
881:     OR  3,4,3	Op OR 
882:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
883:    LDA  1,-6(1)	Ghost frame becomes new active frame 
884:    LDA  3,1(7)	Return address in ac 
885:    JMP  7,-869(7)	CALL outputb
886:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
887:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
888:    LDC  3,1(6)	Load Boolean constant 
889:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
890:    LDC  3,0(6)	Load Boolean constant 
891:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
892:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -9
893:     LD  4,-9(1)	Pop left into ac1 
894:    AND  3,4,3	Op AND 
* TOFF inc: -8
895:     LD  4,-8(1)	Pop left into ac1 
896:     OR  3,4,3	Op OR 
897:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
898:    LDA  1,-6(1)	Ghost frame becomes new active frame 
899:    LDA  3,1(7)	Return address in ac 
900:    JMP  7,-884(7)	CALL outputb
901:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
902:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
903:    LDA  1,-6(1)	Ghost frame becomes new active frame 
904:    LDA  3,1(7)	Return address in ac 
905:    JMP  7,-872(7)	CALL outnl
906:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
907:    LDC  2,0(6)	Set return value to 0 
908:     LD  3,-1(1)	Load return address 
909:     LD  1,0(1)	Adjust fp 
910:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,910(7)	Jump to init [backpatch] 
* INIT 
911:    LDA  1,-12(0)	set first frame at end of globals 
912:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  y
913:    LDC  3,10(6)	load size of array y
914:     ST  3,0(0)	save size of array y
* END INIT GLOBALS AND STATICS 
915:    LDA  3,1(7)	Return address in ac 
916:    JMP  7,-878(7)	Jump to main 
917:   HALT  0,0,0	DONE! 
* END INIT 
