* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  j00.c-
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
* FUNCTION cat
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* RETURN 
 40:     LD  3,-2(1)	Load address of base of array x
 41:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 42:     LD  3,-3(1)	Load variable i
* TOFF inc: -4
 43:     LD  4,-4(1)	Pop left into ac1 
 44:    SUB  3,4,3	compute location from index 
 45:     LD  3,0(3)	Load array element 
 46:    LDA  2,0(3)	Copy result to return register 
 47:     LD  3,-1(1)	Load return address 
 48:     LD  1,0(1)	Adjust fp 
 49:    JMP  7,0(3)	Return 
* Add standard closing in case there is no return statement 
 50:    LDC  2,0(6)	Set return value to 0 
 51:     LD  3,-1(1)	Load return address 
 52:     LD  1,0(1)	Adjust fp 
 53:    JMP  7,0(3)	Return 
* END FUNCTION cat
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION dog
* TOFF set beginning of frame: -4
 54:     ST  3,-1(1)	Store return address 
* RETURN 
* CALL cat
 55:     ST  1,-4(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 56:     LD  3,-2(1)	Load address of base of array x
 57:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param 2
 58:     LD  3,-3(1)	Load variable i
 59:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end cat
 60:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 61:    LDA  3,1(7)	Return address in ac 
 62:    JMP  7,-24(7)	CALL cat
 63:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -4
 64:    LDA  2,0(3)	Copy result to return register 
 65:     LD  3,-1(1)	Load return address 
 66:     LD  1,0(1)	Adjust fp 
 67:    JMP  7,0(3)	Return 
* Add standard closing in case there is no return statement 
 68:    LDC  2,0(6)	Set return value to 0 
 69:     LD  3,-1(1)	Load return address 
 70:     LD  1,0(1)	Adjust fp 
 71:    JMP  7,0(3)	Return 
* END FUNCTION dog
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION fox
* TOFF set beginning of frame: -4
 72:     ST  3,-1(1)	Store return address 
* RETURN 
* CALL dog
 73:     ST  1,-4(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 74:     LD  3,-2(1)	Load address of base of array x
 75:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param 2
 76:     LD  3,-3(1)	Load variable i
 77:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end dog
 78:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 79:    LDA  3,1(7)	Return address in ac 
 80:    JMP  7,-27(7)	CALL dog
 81:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -4
 82:    LDA  2,0(3)	Copy result to return register 
 83:     LD  3,-1(1)	Load return address 
 84:     LD  1,0(1)	Adjust fp 
 85:    JMP  7,0(3)	Return 
* Add standard closing in case there is no return statement 
 86:    LDC  2,0(6)	Set return value to 0 
 87:     LD  3,-1(1)	Load return address 
 88:     LD  1,0(1)	Adjust fp 
 89:    JMP  7,0(3)	Return 
* END FUNCTION fox
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 90:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -14
* Init local symbol  h
 91:    LDC  3,10(6)	init size of array h
 92:     ST  3,-3(1)	save size of array h
* Compound Body 
* EXPRESSION 
 93:    LDC  3,1(6)	Load integer constant 
 94:     ST  3,-2(1)	Store variable i
* EXPRESSION 
* CALL output
 95:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
 96:    LDA  3,-1(0)	Load address of base of array g
 97:     ST  3,-16(1)	Push left side 
* TOFF dec: -17
 98:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -16
 99:     LD  4,-16(1)	Pop left into ac1 
100:    SUB  3,4,3	compute location from index 
101:     LD  3,0(3)	Load array element 
102:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
103:    LDA  1,-14(1)	Ghost frame becomes new active frame 
104:    LDA  3,1(7)	Return address in ac 
105:    JMP  7,-100(7)	CALL output
106:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
107:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
108:    LDA  3,-4(1)	Load address of base of array h
109:     ST  3,-16(1)	Push left side 
* TOFF dec: -17
110:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -16
111:     LD  4,-16(1)	Pop left into ac1 
112:    SUB  3,4,3	compute location from index 
113:     LD  3,0(3)	Load array element 
114:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
115:    LDA  1,-14(1)	Ghost frame becomes new active frame 
116:    LDA  3,1(7)	Return address in ac 
117:    JMP  7,-112(7)	CALL output
118:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
119:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
120:    LDA  3,-12(0)	Load address of base of array s
121:     ST  3,-16(1)	Push left side 
* TOFF dec: -17
122:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -16
123:     LD  4,-16(1)	Pop left into ac1 
124:    SUB  3,4,3	compute location from index 
125:     LD  3,0(3)	Load array element 
126:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
127:    LDA  1,-14(1)	Ghost frame becomes new active frame 
128:    LDA  3,1(7)	Return address in ac 
129:    JMP  7,-124(7)	CALL output
130:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL outnl
131:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
132:    LDA  1,-14(1)	Ghost frame becomes new active frame 
133:    LDA  3,1(7)	Return address in ac 
134:    JMP  7,-101(7)	CALL outnl
135:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
136:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL cat
137:     ST  1,-16(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
138:    LDA  3,-1(0)	Load address of base of array g
139:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
140:    LDC  3,6(6)	Load integer constant 
141:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end cat
142:    LDA  1,-16(1)	Ghost frame becomes new active frame 
143:    LDA  3,1(7)	Return address in ac 
144:    JMP  7,-106(7)	CALL cat
145:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -16
146:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
147:    LDA  1,-14(1)	Ghost frame becomes new active frame 
148:    LDA  3,1(7)	Return address in ac 
149:    JMP  7,-144(7)	CALL output
150:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
151:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL cat
152:     ST  1,-16(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
153:    LDA  3,-4(1)	Load address of base of array h
154:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
155:    LDC  3,6(6)	Load integer constant 
156:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end cat
157:    LDA  1,-16(1)	Ghost frame becomes new active frame 
158:    LDA  3,1(7)	Return address in ac 
159:    JMP  7,-121(7)	CALL cat
160:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -16
161:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
162:    LDA  1,-14(1)	Ghost frame becomes new active frame 
163:    LDA  3,1(7)	Return address in ac 
164:    JMP  7,-159(7)	CALL output
165:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
166:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL cat
167:     ST  1,-16(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
168:    LDA  3,-12(0)	Load address of base of array s
169:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
170:    LDC  3,6(6)	Load integer constant 
171:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end cat
172:    LDA  1,-16(1)	Ghost frame becomes new active frame 
173:    LDA  3,1(7)	Return address in ac 
174:    JMP  7,-136(7)	CALL cat
175:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -16
176:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
177:    LDA  1,-14(1)	Ghost frame becomes new active frame 
178:    LDA  3,1(7)	Return address in ac 
179:    JMP  7,-174(7)	CALL output
180:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL outnl
181:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
182:    LDA  1,-14(1)	Ghost frame becomes new active frame 
183:    LDA  3,1(7)	Return address in ac 
184:    JMP  7,-151(7)	CALL outnl
185:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
186:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL dog
187:     ST  1,-16(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
188:    LDA  3,-1(0)	Load address of base of array g
189:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
190:    LDC  3,6(6)	Load integer constant 
191:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end dog
192:    LDA  1,-16(1)	Ghost frame becomes new active frame 
193:    LDA  3,1(7)	Return address in ac 
194:    JMP  7,-141(7)	CALL dog
195:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -16
196:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
197:    LDA  1,-14(1)	Ghost frame becomes new active frame 
198:    LDA  3,1(7)	Return address in ac 
199:    JMP  7,-194(7)	CALL output
200:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
201:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL dog
202:     ST  1,-16(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
203:    LDA  3,-4(1)	Load address of base of array h
204:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
205:    LDC  3,6(6)	Load integer constant 
206:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end dog
207:    LDA  1,-16(1)	Ghost frame becomes new active frame 
208:    LDA  3,1(7)	Return address in ac 
209:    JMP  7,-156(7)	CALL dog
210:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -16
211:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
212:    LDA  1,-14(1)	Ghost frame becomes new active frame 
213:    LDA  3,1(7)	Return address in ac 
214:    JMP  7,-209(7)	CALL output
215:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
216:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL dog
217:     ST  1,-16(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
218:    LDA  3,-12(0)	Load address of base of array s
219:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
220:    LDC  3,6(6)	Load integer constant 
221:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end dog
222:    LDA  1,-16(1)	Ghost frame becomes new active frame 
223:    LDA  3,1(7)	Return address in ac 
224:    JMP  7,-171(7)	CALL dog
225:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -16
226:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
227:    LDA  1,-14(1)	Ghost frame becomes new active frame 
228:    LDA  3,1(7)	Return address in ac 
229:    JMP  7,-224(7)	CALL output
230:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL outnl
231:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
232:    LDA  1,-14(1)	Ghost frame becomes new active frame 
233:    LDA  3,1(7)	Return address in ac 
234:    JMP  7,-201(7)	CALL outnl
235:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
236:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL fox
237:     ST  1,-16(1)	Store fp in ghost frame for fox
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
238:    LDA  3,-1(0)	Load address of base of array g
239:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
240:    LDC  3,6(6)	Load integer constant 
241:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end fox
242:    LDA  1,-16(1)	Ghost frame becomes new active frame 
243:    LDA  3,1(7)	Return address in ac 
244:    JMP  7,-173(7)	CALL fox
245:    LDA  3,0(2)	Save the result in ac 
* Call end fox
* TOFF set before ghost frame: -16
246:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
247:    LDA  1,-14(1)	Ghost frame becomes new active frame 
248:    LDA  3,1(7)	Return address in ac 
249:    JMP  7,-244(7)	CALL output
250:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
251:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL fox
252:     ST  1,-16(1)	Store fp in ghost frame for fox
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
253:    LDA  3,-4(1)	Load address of base of array h
254:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
255:    LDC  3,6(6)	Load integer constant 
256:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end fox
257:    LDA  1,-16(1)	Ghost frame becomes new active frame 
258:    LDA  3,1(7)	Return address in ac 
259:    JMP  7,-188(7)	CALL fox
260:    LDA  3,0(2)	Save the result in ac 
* Call end fox
* TOFF set before ghost frame: -16
261:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
262:    LDA  1,-14(1)	Ghost frame becomes new active frame 
263:    LDA  3,1(7)	Return address in ac 
264:    JMP  7,-259(7)	CALL output
265:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL output
266:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
* CALL fox
267:     ST  1,-16(1)	Store fp in ghost frame for fox
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
268:    LDA  3,-12(0)	Load address of base of array s
269:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param 2
270:    LDC  3,6(6)	Load integer constant 
271:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end fox
272:    LDA  1,-16(1)	Ghost frame becomes new active frame 
273:    LDA  3,1(7)	Return address in ac 
274:    JMP  7,-203(7)	CALL fox
275:    LDA  3,0(2)	Save the result in ac 
* Call end fox
* TOFF set before ghost frame: -16
276:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
277:    LDA  1,-14(1)	Ghost frame becomes new active frame 
278:    LDA  3,1(7)	Return address in ac 
279:    JMP  7,-274(7)	CALL output
280:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
* EXPRESSION 
* CALL outnl
281:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
282:    LDA  1,-14(1)	Ghost frame becomes new active frame 
283:    LDA  3,1(7)	Return address in ac 
284:    JMP  7,-251(7)	CALL outnl
285:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
286:    LDC  2,0(6)	Set return value to 0 
287:     LD  3,-1(1)	Load return address 
288:     LD  1,0(1)	Adjust fp 
289:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,289(7)	Jump to init [backpatch] 
* INIT 
290:    LDA  1,-22(0)	set first frame at end of globals 
291:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  g
292:    LDC  3,10(6)	load size of array g
293:     ST  3,0(0)	save size of array g
* Init global array symbol  s-main
294:    LDC  3,10(6)	load size of array s
295:     ST  3,-11(0)	save size of array s
* END INIT GLOBALS AND STATICS 
296:    LDA  3,1(7)	Return address in ac 
297:    JMP  7,-208(7)	Jump to main 
298:   HALT  0,0,0	DONE! 
* END INIT 
