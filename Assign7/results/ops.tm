* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  ops.c-
* Date compiled:  Fri Dec 11 19:45:03 2026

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
 76:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
 77:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 78:    LDA  3,1(7)	Return address in ac 
 79:    JMP  7,-63(7)	CALL outputb
 80:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
 81:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 82:     LD  3,-3(1)	Load variable b
 83:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 84:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
 85:     LD  4,-8(1)	Pop left into ac1 
 86:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
 87:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 88:    LDA  3,1(7)	Return address in ac 
 89:    JMP  7,-73(7)	CALL outputb
 90:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
 91:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 92:    LDC  3,50(6)	Load integer constant 
 93:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 94:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
 95:     LD  4,-8(1)	Pop left into ac1 
 96:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
 97:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 98:    LDA  3,1(7)	Return address in ac 
 99:    JMP  7,-83(7)	CALL outputb
100:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
101:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
102:    LDA  1,-6(1)	Ghost frame becomes new active frame 
103:    LDA  3,1(7)	Return address in ac 
104:    JMP  7,-71(7)	CALL outnl
105:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
106:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
107:    LDC  3,50(6)	Load integer constant 
108:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
109:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -8
110:     LD  4,-8(1)	Pop left into ac1 
111:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
112:    LDA  1,-6(1)	Ghost frame becomes new active frame 
113:    LDA  3,1(7)	Return address in ac 
114:    JMP  7,-98(7)	CALL outputb
115:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
116:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
117:     LD  3,-3(1)	Load variable b
118:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
119:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
120:     LD  4,-8(1)	Pop left into ac1 
121:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
122:    LDA  1,-6(1)	Ghost frame becomes new active frame 
123:    LDA  3,1(7)	Return address in ac 
124:    JMP  7,-108(7)	CALL outputb
125:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
126:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
127:     LD  3,-2(1)	Load variable a
128:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
129:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
130:     LD  4,-8(1)	Pop left into ac1 
131:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
132:    LDA  1,-6(1)	Ghost frame becomes new active frame 
133:    LDA  3,1(7)	Return address in ac 
134:    JMP  7,-118(7)	CALL outputb
135:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
136:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
137:    LDA  1,-6(1)	Ghost frame becomes new active frame 
138:    LDA  3,1(7)	Return address in ac 
139:    JMP  7,-106(7)	CALL outnl
140:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
141:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
142:    LDC  3,50(6)	Load integer constant 
143:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
144:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -8
145:     LD  4,-8(1)	Pop left into ac1 
146:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
147:    LDA  1,-6(1)	Ghost frame becomes new active frame 
148:    LDA  3,1(7)	Return address in ac 
149:    JMP  7,-133(7)	CALL outputb
150:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
151:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
152:    LDC  3,1(6)	Load integer constant 
153:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
154:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
155:     LD  4,-8(1)	Pop left into ac1 
156:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
157:    LDA  1,-6(1)	Ghost frame becomes new active frame 
158:    LDA  3,1(7)	Return address in ac 
159:    JMP  7,-143(7)	CALL outputb
160:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
161:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
162:    LDC  3,50(6)	Load integer constant 
163:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
164:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
165:     LD  4,-8(1)	Pop left into ac1 
166:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
167:    LDA  1,-6(1)	Ghost frame becomes new active frame 
168:    LDA  3,1(7)	Return address in ac 
169:    JMP  7,-153(7)	CALL outputb
170:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
171:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
172:    LDA  1,-6(1)	Ghost frame becomes new active frame 
173:    LDA  3,1(7)	Return address in ac 
174:    JMP  7,-141(7)	CALL outnl
175:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
176:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
177:    LDC  3,50(6)	Load integer constant 
178:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
179:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -8
180:     LD  4,-8(1)	Pop left into ac1 
181:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
182:    LDA  1,-6(1)	Ghost frame becomes new active frame 
183:    LDA  3,1(7)	Return address in ac 
184:    JMP  7,-168(7)	CALL outputb
185:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
186:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
187:    LDC  3,1(6)	Load integer constant 
188:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
189:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
190:     LD  4,-8(1)	Pop left into ac1 
191:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
192:    LDA  1,-6(1)	Ghost frame becomes new active frame 
193:    LDA  3,1(7)	Return address in ac 
194:    JMP  7,-178(7)	CALL outputb
195:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
196:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
197:    LDC  3,50(6)	Load integer constant 
198:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
199:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
200:     LD  4,-8(1)	Pop left into ac1 
201:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
202:    LDA  1,-6(1)	Ghost frame becomes new active frame 
203:    LDA  3,1(7)	Return address in ac 
204:    JMP  7,-188(7)	CALL outputb
205:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
206:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
207:    LDA  1,-6(1)	Ghost frame becomes new active frame 
208:    LDA  3,1(7)	Return address in ac 
209:    JMP  7,-176(7)	CALL outnl
210:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
211:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
212:    LDA  3,-1(0)	Load address of base of array y
213:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
214:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -8
215:     LD  4,-8(1)	Pop left into ac1 
216:    SUB  3,4,3	compute location from index 
217:     LD  3,0(3)	Load array element 
218:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
219:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
220:     LD  4,-8(1)	Pop left into ac1 
221:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
222:    LDA  1,-6(1)	Ghost frame becomes new active frame 
223:    LDA  3,1(7)	Return address in ac 
224:    JMP  7,-208(7)	CALL outputb
225:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
226:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
227:     LD  3,-2(1)	Load variable a
228:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
229:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
230:     LD  4,-8(1)	Pop left into ac1 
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
237:     LD  3,-3(1)	Load variable b
238:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
239:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
240:     LD  4,-8(1)	Pop left into ac1 
241:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
242:    LDA  1,-6(1)	Ghost frame becomes new active frame 
243:    LDA  3,1(7)	Return address in ac 
244:    JMP  7,-228(7)	CALL outputb
245:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
246:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
247:    LDA  1,-6(1)	Ghost frame becomes new active frame 
248:    LDA  3,1(7)	Return address in ac 
249:    JMP  7,-216(7)	CALL outnl
250:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
251:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
252:    LDA  3,-1(0)	Load address of base of array y
253:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
254:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -8
255:     LD  4,-8(1)	Pop left into ac1 
256:    SUB  3,4,3	compute location from index 
257:     LD  3,0(3)	Load array element 
258:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
259:     LD  3,-2(1)	Load variable a
* TOFF inc: -8
260:     LD  4,-8(1)	Pop left into ac1 
261:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
262:    LDA  1,-6(1)	Ghost frame becomes new active frame 
263:    LDA  3,1(7)	Return address in ac 
264:    JMP  7,-248(7)	CALL outputb
265:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
266:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
267:    LDA  3,-1(0)	Load address of base of array y
268:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
269:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -8
270:     LD  4,-8(1)	Pop left into ac1 
271:    SUB  3,4,3	compute location from index 
272:     LD  3,0(3)	Load array element 
273:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
274:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
275:     LD  4,-8(1)	Pop left into ac1 
276:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
277:    LDA  1,-6(1)	Ghost frame becomes new active frame 
278:    LDA  3,1(7)	Return address in ac 
279:    JMP  7,-263(7)	CALL outputb
280:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
281:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
282:     LD  3,-2(1)	Load variable a
283:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
284:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
285:     LD  4,-8(1)	Pop left into ac1 
286:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
287:    LDA  1,-6(1)	Ghost frame becomes new active frame 
288:    LDA  3,1(7)	Return address in ac 
289:    JMP  7,-273(7)	CALL outputb
290:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
291:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
292:     LD  3,-3(1)	Load variable b
293:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
294:     LD  3,-3(1)	Load variable b
* TOFF inc: -8
295:     LD  4,-8(1)	Pop left into ac1 
296:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
297:    LDA  1,-6(1)	Ghost frame becomes new active frame 
298:    LDA  3,1(7)	Return address in ac 
299:    JMP  7,-283(7)	CALL outputb
300:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
301:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
302:    LDA  1,-6(1)	Ghost frame becomes new active frame 
303:    LDA  3,1(7)	Return address in ac 
304:    JMP  7,-271(7)	CALL outnl
305:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
306:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
307:    LDC  3,1(6)	Load Boolean constant 
308:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
309:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -8
310:     LD  4,-8(1)	Pop left into ac1 
311:    AND  3,4,3	Op AND 
312:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
313:    LDA  1,-6(1)	Ghost frame becomes new active frame 
314:    LDA  3,1(7)	Return address in ac 
315:    JMP  7,-299(7)	CALL outputb
316:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
317:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
318:    LDC  3,1(6)	Load Boolean constant 
319:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
320:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -8
321:     LD  4,-8(1)	Pop left into ac1 
322:    AND  3,4,3	Op AND 
323:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
324:    LDA  1,-6(1)	Ghost frame becomes new active frame 
325:    LDA  3,1(7)	Return address in ac 
326:    JMP  7,-310(7)	CALL outputb
327:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
328:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
329:    LDC  3,0(6)	Load Boolean constant 
330:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
331:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -8
332:     LD  4,-8(1)	Pop left into ac1 
333:    AND  3,4,3	Op AND 
334:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
335:    LDA  1,-6(1)	Ghost frame becomes new active frame 
336:    LDA  3,1(7)	Return address in ac 
337:    JMP  7,-321(7)	CALL outputb
338:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
339:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
340:    LDC  3,0(6)	Load Boolean constant 
341:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
342:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -8
343:     LD  4,-8(1)	Pop left into ac1 
344:    AND  3,4,3	Op AND 
345:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
346:    LDA  1,-6(1)	Ghost frame becomes new active frame 
347:    LDA  3,1(7)	Return address in ac 
348:    JMP  7,-332(7)	CALL outputb
349:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
350:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
351:    LDA  1,-6(1)	Ghost frame becomes new active frame 
352:    LDA  3,1(7)	Return address in ac 
353:    JMP  7,-320(7)	CALL outnl
354:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
355:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
356:    LDC  3,1(6)	Load Boolean constant 
357:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
358:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -8
359:     LD  4,-8(1)	Pop left into ac1 
360:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
361:    LDA  1,-6(1)	Ghost frame becomes new active frame 
362:    LDA  3,1(7)	Return address in ac 
363:    JMP  7,-347(7)	CALL outputb
364:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
365:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
366:     LD  3,-5(1)	Load variable z
367:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
368:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -8
369:     LD  4,-8(1)	Pop left into ac1 
370:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
371:    LDA  1,-6(1)	Ghost frame becomes new active frame 
372:    LDA  3,1(7)	Return address in ac 
373:    JMP  7,-357(7)	CALL outputb
374:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
375:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
376:    LDC  3,0(6)	Load Boolean constant 
377:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
378:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -8
379:     LD  4,-8(1)	Pop left into ac1 
380:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
381:    LDA  1,-6(1)	Ghost frame becomes new active frame 
382:    LDA  3,1(7)	Return address in ac 
383:    JMP  7,-367(7)	CALL outputb
384:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
385:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
386:    LDC  3,0(6)	Load Boolean constant 
387:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
388:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -8
389:     LD  4,-8(1)	Pop left into ac1 
390:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
391:    LDA  1,-6(1)	Ghost frame becomes new active frame 
392:    LDA  3,1(7)	Return address in ac 
393:    JMP  7,-377(7)	CALL outputb
394:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
395:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
396:    LDA  1,-6(1)	Ghost frame becomes new active frame 
397:    LDA  3,1(7)	Return address in ac 
398:    JMP  7,-365(7)	CALL outnl
399:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
400:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
401:    LDC  3,1(6)	Load Boolean constant 
402:    LDC  4,1(6)	Load 1 
403:    XOR  3,3,4	Op XOR to get logical not 
404:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
405:    LDA  1,-6(1)	Ghost frame becomes new active frame 
406:    LDA  3,1(7)	Return address in ac 
407:    JMP  7,-391(7)	CALL outputb
408:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
409:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
410:     LD  3,-11(0)	Load variable x
411:    LDC  4,1(6)	Load 1 
412:    XOR  3,3,4	Op XOR to get logical not 
413:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
414:    LDA  1,-6(1)	Ghost frame becomes new active frame 
415:    LDA  3,1(7)	Return address in ac 
416:    JMP  7,-400(7)	CALL outputb
417:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
418:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
419:    LDA  1,-6(1)	Ghost frame becomes new active frame 
420:    LDA  3,1(7)	Return address in ac 
421:    JMP  7,-388(7)	CALL outnl
422:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
423:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
424:    LDC  3,5(6)	Load integer constant 
425:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
426:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
427:     LD  4,-8(1)	Pop left into ac1 
428:    ADD  3,4,3	Op + 
429:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
430:    LDA  1,-6(1)	Ghost frame becomes new active frame 
431:    LDA  3,1(7)	Return address in ac 
432:    JMP  7,-427(7)	CALL output
433:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
434:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
435:    LDA  3,-1(0)	Load address of base of array y
436:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
437:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
438:     LD  4,-8(1)	Pop left into ac1 
439:    SUB  3,4,3	compute location from index 
440:     LD  3,0(3)	Load array element 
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
* CALL outnl
450:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
451:    LDA  1,-6(1)	Ghost frame becomes new active frame 
452:    LDA  3,1(7)	Return address in ac 
453:    JMP  7,-420(7)	CALL outnl
454:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
455:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
456:    LDC  3,5(6)	Load integer constant 
457:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
458:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
459:     LD  4,-8(1)	Pop left into ac1 
460:    SUB  3,4,3	Op - 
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
* CALL output
466:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
467:    LDC  3,30(6)	Load integer constant 
468:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
469:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -8
470:     LD  4,-8(1)	Pop left into ac1 
471:    SUB  3,4,3	Op - 
472:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
473:    LDC  3,50(6)	Load integer constant 
* TOFF inc: -8
474:     LD  4,-8(1)	Pop left into ac1 
475:    SUB  3,4,3	Op - 
476:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
477:    LDA  1,-6(1)	Ghost frame becomes new active frame 
478:    LDA  3,1(7)	Return address in ac 
479:    JMP  7,-474(7)	CALL output
480:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
481:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
482:    LDA  1,-6(1)	Ghost frame becomes new active frame 
483:    LDA  3,1(7)	Return address in ac 
484:    JMP  7,-451(7)	CALL outnl
485:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
486:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
487:     LD  3,-2(1)	Load variable a
488:    NEG  3,3,3	Op unary - 
489:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
490:    LDA  1,-6(1)	Ghost frame becomes new active frame 
491:    LDA  3,1(7)	Return address in ac 
492:    JMP  7,-487(7)	CALL output
493:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
494:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
495:    LDC  3,0(6)	Load integer constant 
496:    NEG  3,3,3	Op unary - 
497:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
498:    LDA  1,-6(1)	Ghost frame becomes new active frame 
499:    LDA  3,1(7)	Return address in ac 
500:    JMP  7,-495(7)	CALL output
501:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
502:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
503:    LDC  3,1(6)	Load integer constant 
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
* CALL outnl
510:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
511:    LDA  1,-6(1)	Ghost frame becomes new active frame 
512:    LDA  3,1(7)	Return address in ac 
513:    JMP  7,-480(7)	CALL outnl
514:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
515:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
516:    LDC  3,2(6)	Load integer constant 
517:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
518:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -8
519:     LD  4,-8(1)	Pop left into ac1 
520:    MUL  3,4,3	Op * 
521:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
522:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -8
523:     LD  4,-8(1)	Pop left into ac1 
524:    MUL  3,4,3	Op * 
525:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
526:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -8
527:     LD  4,-8(1)	Pop left into ac1 
528:    MUL  3,4,3	Op * 
529:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
530:    LDC  3,11(6)	Load integer constant 
* TOFF inc: -8
531:     LD  4,-8(1)	Pop left into ac1 
532:    MUL  3,4,3	Op * 
533:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
534:    LDA  1,-6(1)	Ghost frame becomes new active frame 
535:    LDA  3,1(7)	Return address in ac 
536:    JMP  7,-531(7)	CALL output
537:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
538:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
539:    LDC  3,50(6)	Load integer constant 
540:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
541:    LDA  3,-1(0)	Load address of base of array y
542:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
543:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -9
544:     LD  4,-9(1)	Pop left into ac1 
545:    SUB  3,4,3	compute location from index 
546:     LD  3,0(3)	Load array element 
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
555:    LDA  3,-1(0)	Load address of base of array y
556:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
557:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -8
558:     LD  4,-8(1)	Pop left into ac1 
559:    SUB  3,4,3	compute location from index 
560:     LD  3,0(3)	Load array element 
561:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
562:    LDC  3,50(6)	Load integer constant 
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
* CALL outnl
570:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
571:    LDA  1,-6(1)	Ghost frame becomes new active frame 
572:    LDA  3,1(7)	Return address in ac 
573:    JMP  7,-540(7)	CALL outnl
574:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
575:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
576:    LDC  3,50(6)	Load integer constant 
577:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
578:    LDA  3,-1(0)	Load address of base of array y
579:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
580:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -9
581:     LD  4,-9(1)	Pop left into ac1 
582:    SUB  3,4,3	compute location from index 
583:     LD  3,0(3)	Load array element 
* TOFF inc: -8
584:     LD  4,-8(1)	Pop left into ac1 
585:    DIV  3,4,3	Op / 
586:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
587:    LDA  1,-6(1)	Ghost frame becomes new active frame 
588:    LDA  3,1(7)	Return address in ac 
589:    JMP  7,-584(7)	CALL output
590:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
591:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
592:    LDA  3,-1(0)	Load address of base of array y
593:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
594:    LDC  3,8(6)	Load integer constant 
* TOFF inc: -8
595:     LD  4,-8(1)	Pop left into ac1 
596:    SUB  3,4,3	compute location from index 
597:     LD  3,0(3)	Load array element 
598:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
599:    LDC  3,50(6)	Load integer constant 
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
615:     LD  3,-3(1)	Load variable b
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
624:    LDC  3,210(6)	Load integer constant 
625:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
626:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -8
627:     LD  4,-8(1)	Pop left into ac1 
628:    DIV  3,4,3	Op / 
629:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
630:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -8
631:     LD  4,-8(1)	Pop left into ac1 
632:    DIV  3,4,3	Op / 
633:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
634:    LDA  1,-6(1)	Ghost frame becomes new active frame 
635:    LDA  3,1(7)	Return address in ac 
636:    JMP  7,-631(7)	CALL output
637:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
638:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
639:    LDA  1,-6(1)	Ghost frame becomes new active frame 
640:    LDA  3,1(7)	Return address in ac 
641:    JMP  7,-608(7)	CALL outnl
642:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
643:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
644:    LDC  3,211(6)	Load integer constant 
645:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
646:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -8
647:     LD  4,-8(1)	Pop left into ac1 
648:    MOD  3,4,3	Op % 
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
* CALL output
654:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
655:    LDC  3,211(6)	Load integer constant 
656:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
657:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -8
658:     LD  4,-8(1)	Pop left into ac1 
659:    MOD  3,4,3	Op % 
660:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
661:    LDA  1,-6(1)	Ghost frame becomes new active frame 
662:    LDA  3,1(7)	Return address in ac 
663:    JMP  7,-658(7)	CALL output
664:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
665:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
666:    LDC  3,211(6)	Load integer constant 
667:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
668:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -8
669:     LD  4,-8(1)	Pop left into ac1 
670:    MOD  3,4,3	Op % 
671:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
672:    LDA  1,-6(1)	Ghost frame becomes new active frame 
673:    LDA  3,1(7)	Return address in ac 
674:    JMP  7,-669(7)	CALL output
675:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
676:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
677:    LDC  3,211(6)	Load integer constant 
678:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
679:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -8
680:     LD  4,-8(1)	Pop left into ac1 
681:    MOD  3,4,3	Op % 
682:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
683:    LDA  1,-6(1)	Ghost frame becomes new active frame 
684:    LDA  3,1(7)	Return address in ac 
685:    JMP  7,-680(7)	CALL output
686:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
687:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
688:    LDC  3,211(6)	Load integer constant 
689:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
690:    LDC  3,100(6)	Load integer constant 
* TOFF inc: -8
691:     LD  4,-8(1)	Pop left into ac1 
692:    MOD  3,4,3	Op % 
693:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
694:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -8
695:     LD  4,-8(1)	Pop left into ac1 
696:    MOD  3,4,3	Op % 
697:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
698:    LDA  1,-6(1)	Ghost frame becomes new active frame 
699:    LDA  3,1(7)	Return address in ac 
700:    JMP  7,-695(7)	CALL output
701:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
702:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
703:    LDA  1,-6(1)	Ghost frame becomes new active frame 
704:    LDA  3,1(7)	Return address in ac 
705:    JMP  7,-672(7)	CALL outnl
706:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
707:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
708:    LDC  3,43(6)	Load integer constant 
709:     ST  3,-4(1)	Store variable c
710:     ST  3,-3(1)	Store variable b
711:     ST  3,-2(1)	Store variable a
712:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
713:    LDA  1,-6(1)	Ghost frame becomes new active frame 
714:    LDA  3,1(7)	Return address in ac 
715:    JMP  7,-710(7)	CALL output
716:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
717:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
718:     LD  3,-2(1)	Load variable a
719:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
720:    LDA  1,-6(1)	Ghost frame becomes new active frame 
721:    LDA  3,1(7)	Return address in ac 
722:    JMP  7,-717(7)	CALL output
723:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
724:    LDC  3,3(6)	Load integer constant 
725:     ST  3,-3(1)	Store variable b
726:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
727:    LDC  3,4(6)	Load integer constant 
728:     ST  3,-4(1)	Store variable c
* TOFF inc: -6
729:     LD  4,-6(1)	Pop left into ac1 
730:    MUL  3,4,3	Op * 
731:     ST  3,-2(1)	Store variable a
* EXPRESSION 
* CALL output
732:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
733:     LD  3,-2(1)	Load variable a
734:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
735:    LDA  1,-6(1)	Ghost frame becomes new active frame 
736:    LDA  3,1(7)	Return address in ac 
737:    JMP  7,-732(7)	CALL output
738:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
739:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
740:    LDA  1,-6(1)	Ghost frame becomes new active frame 
741:    LDA  3,1(7)	Return address in ac 
742:    JMP  7,-709(7)	CALL outnl
743:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
744:    LDC  3,44(6)	Load integer constant 
745:     ST  3,-2(1)	Store variable a
* EXPRESSION 
746:    LDC  3,2(6)	Load integer constant 
747:     ST  3,-3(1)	Store variable b
* EXPRESSION 
* CALL output
748:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
749:     LD  3,-3(1)	Load variable b
750:     LD  4,-2(1)	load lhs variable a
751:    ADD  3,4,3	op += 
752:     ST  3,-2(1)	Store variable a
753:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
754:    LDA  1,-6(1)	Ghost frame becomes new active frame 
755:    LDA  3,1(7)	Return address in ac 
756:    JMP  7,-751(7)	CALL output
757:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
758:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
759:     LD  3,-3(1)	Load variable b
760:     LD  4,-2(1)	load lhs variable a
761:    SUB  3,4,3	op -= 
762:     ST  3,-2(1)	Store variable a
763:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
764:    LDA  1,-6(1)	Ghost frame becomes new active frame 
765:    LDA  3,1(7)	Return address in ac 
766:    JMP  7,-761(7)	CALL output
767:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
768:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
769:     LD  3,-2(1)	Load variable a
770:     LD  4,-2(1)	load lhs variable a
771:    SUB  3,4,3	op -= 
772:     ST  3,-2(1)	Store variable a
773:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
774:    LDA  1,-6(1)	Ghost frame becomes new active frame 
775:    LDA  3,1(7)	Return address in ac 
776:    JMP  7,-771(7)	CALL output
777:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
778:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
779:    LDC  3,10(6)	Load integer constant 
780:     LD  4,-3(1)	load lhs variable b
781:    ADD  3,4,3	op += 
782:     ST  3,-3(1)	Store variable b
783:     LD  4,-2(1)	load lhs variable a
784:    ADD  3,4,3	op += 
785:     ST  3,-2(1)	Store variable a
786:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
787:    LDA  1,-6(1)	Ghost frame becomes new active frame 
788:    LDA  3,1(7)	Return address in ac 
789:    JMP  7,-784(7)	CALL output
790:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
791:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
792:    LDA  1,-6(1)	Ghost frame becomes new active frame 
793:    LDA  3,1(7)	Return address in ac 
794:    JMP  7,-761(7)	CALL outnl
795:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
796:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
797:    LDC  3,3(6)	Load integer constant 
798:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
799:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -8
800:     LD  4,-8(1)	Pop left into ac1 
801:    SUB  3,4,3	Op - 
802:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
803:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -8
804:     LD  4,-8(1)	Pop left into ac1 
805:    SUB  3,4,3	Op - 
806:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
807:    LDA  1,-6(1)	Ghost frame becomes new active frame 
808:    LDA  3,1(7)	Return address in ac 
809:    JMP  7,-804(7)	CALL output
810:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
811:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
812:    LDC  3,211(6)	Load integer constant 
813:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
814:    LDC  3,17(6)	Load integer constant 
* TOFF inc: -8
815:     LD  4,-8(1)	Pop left into ac1 
816:    DIV  3,4,3	Op / 
817:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
818:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -8
819:     LD  4,-8(1)	Pop left into ac1 
820:    DIV  3,4,3	Op / 
821:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
822:    LDA  1,-6(1)	Ghost frame becomes new active frame 
823:    LDA  3,1(7)	Return address in ac 
824:    JMP  7,-819(7)	CALL output
825:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
826:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
827:    LDC  3,211(6)	Load integer constant 
828:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
829:    LDC  3,17(6)	Load integer constant 
830:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
831:    LDC  3,5(6)	Load integer constant 
* TOFF inc: -9
832:     LD  4,-9(1)	Pop left into ac1 
833:    DIV  3,4,3	Op / 
* TOFF inc: -8
834:     LD  4,-8(1)	Pop left into ac1 
835:    DIV  3,4,3	Op / 
836:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
837:    LDA  1,-6(1)	Ghost frame becomes new active frame 
838:    LDA  3,1(7)	Return address in ac 
839:    JMP  7,-834(7)	CALL output
840:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
841:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
842:    LDC  3,1(6)	Load Boolean constant 
843:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
844:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -8
845:     LD  4,-8(1)	Pop left into ac1 
846:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
847:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -8
848:     LD  4,-8(1)	Pop left into ac1 
849:    AND  3,4,3	Op AND 
850:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
851:    LDA  1,-6(1)	Ghost frame becomes new active frame 
852:    LDA  3,1(7)	Return address in ac 
853:    JMP  7,-837(7)	CALL outputb
854:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
855:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
856:    LDC  3,1(6)	Load Boolean constant 
857:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
858:    LDC  3,0(6)	Load Boolean constant 
859:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
860:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -9
861:     LD  4,-9(1)	Pop left into ac1 
862:    AND  3,4,3	Op AND 
* TOFF inc: -8
863:     LD  4,-8(1)	Pop left into ac1 
864:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
865:    LDA  1,-6(1)	Ghost frame becomes new active frame 
866:    LDA  3,1(7)	Return address in ac 
867:    JMP  7,-851(7)	CALL outputb
868:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outputb
869:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
870:    LDC  3,1(6)	Load Boolean constant 
871:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
872:    LDC  3,0(6)	Load Boolean constant 
873:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
874:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -9
875:     LD  4,-9(1)	Pop left into ac1 
876:    AND  3,4,3	Op AND 
* TOFF inc: -8
877:     LD  4,-8(1)	Pop left into ac1 
878:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
879:    LDA  1,-6(1)	Ghost frame becomes new active frame 
880:    LDA  3,1(7)	Return address in ac 
881:    JMP  7,-865(7)	CALL outputb
882:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
883:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
884:    LDA  1,-6(1)	Ghost frame becomes new active frame 
885:    LDA  3,1(7)	Return address in ac 
886:    JMP  7,-853(7)	CALL outnl
887:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
888:    LDC  2,0(6)	Set return value to 0 
889:     LD  3,-1(1)	Load return address 
890:     LD  1,0(1)	Adjust fp 
891:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,891(7)	Jump to init [backpatch] 
* INIT 
892:    LDA  1,-12(0)	set first frame at end of globals 
893:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  y
894:    LDC  3,10(6)	load size of array y
895:     ST  3,0(0)	save size of array y
* END INIT GLOBALS AND STATICS 
896:    LDA  3,1(7)	Return address in ac 
897:    JMP  7,-859(7)	Jump to main 
898:   HALT  0,0,0	DONE! 
* END INIT 
