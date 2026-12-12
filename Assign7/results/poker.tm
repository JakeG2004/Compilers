* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  poker.c-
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
* FUNCTION suit
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* RETURN 
 40:     LD  3,-2(1)	Load variable c
 41:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 42:     LD  3,0(0)	Load variable numSuits
* TOFF inc: -3
 43:     LD  4,-3(1)	Pop left into ac1 
 44:    MOD  3,4,3	Op % 
 45:    LDA  2,0(3)	Copy result to return register 
 46:     LD  3,-1(1)	Load return address 
 47:     LD  1,0(1)	Adjust fp 
 48:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 49:    LDC  2,0(6)	Set return value to 0 
 50:     LD  3,-1(1)	Load return address 
 51:     LD  1,0(1)	Adjust fp 
 52:    JMP  7,0(3)	Return 
* END FUNCTION suit
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION pips
* TOFF set beginning of frame: -3
 53:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* RETURN 
 54:     LD  3,-2(1)	Load variable c
 55:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 56:     LD  3,0(0)	Load variable numSuits
* TOFF inc: -3
 57:     LD  4,-3(1)	Pop left into ac1 
 58:    DIV  3,4,3	Op / 
 59:    LDA  2,0(3)	Copy result to return register 
 60:     LD  3,-1(1)	Load return address 
 61:     LD  1,0(1)	Adjust fp 
 62:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 63:    LDC  2,0(6)	Set return value to 0 
 64:     LD  3,-1(1)	Load return address 
 65:     LD  1,0(1)	Adjust fp 
 66:    JMP  7,0(3)	Return 
* END FUNCTION pips
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION p
* TOFF set beginning of frame: -4
 67:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* RETURN 
* CALL pips
 68:     ST  1,-4(1)	Store fp in ghost frame for pips
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 69:     LD  3,-2(1)	Load variable a
 70:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end pips
 71:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 72:    LDA  3,1(7)	Return address in ac 
 73:    JMP  7,-21(7)	CALL pips
 74:    LDA  3,0(2)	Save the result in ac 
* Call end pips
* TOFF set before ghost frame: -4
 75:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
* CALL pips
 76:     ST  1,-5(1)	Store fp in ghost frame for pips
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 77:     LD  3,-3(1)	Load variable b
 78:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end pips
 79:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 80:    LDA  3,1(7)	Return address in ac 
 81:    JMP  7,-29(7)	CALL pips
 82:    LDA  3,0(2)	Save the result in ac 
* Call end pips
* TOFF set before ghost frame: -5
* TOFF inc: -4
 83:     LD  4,-4(1)	Pop left into ac1 
 84:    LDA  2,0(3)	Copy result to return register 
 85:     LD  3,-1(1)	Load return address 
 86:     LD  1,0(1)	Adjust fp 
 87:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 88:    LDC  2,0(6)	Set return value to 0 
 89:     LD  3,-1(1)	Load return address 
 90:     LD  1,0(1)	Adjust fp 
 91:    JMP  7,0(3)	Return 
* END FUNCTION p
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION ppp
* TOFF set beginning of frame: -5
 92:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* RETURN 
* CALL p
 93:     ST  1,-5(1)	Store fp in ghost frame for p
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 94:     LD  3,-2(1)	Load variable a
 95:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param 2
 96:     LD  3,-3(1)	Load variable b
 97:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end p
 98:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 99:    LDA  3,1(7)	Return address in ac 
100:    JMP  7,-34(7)	CALL p
101:    LDA  3,0(2)	Save the result in ac 
* Call end p
* TOFF set before ghost frame: -5
102:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
* CALL p
103:     ST  1,-6(1)	Store fp in ghost frame for p
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
104:     LD  3,-3(1)	Load variable b
105:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param 2
106:     LD  3,-4(1)	Load variable c
107:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end p
108:    LDA  1,-6(1)	Ghost frame becomes new active frame 
109:    LDA  3,1(7)	Return address in ac 
110:    JMP  7,-44(7)	CALL p
111:    LDA  3,0(2)	Save the result in ac 
* Call end p
* TOFF set before ghost frame: -6
* TOFF inc: -5
112:     LD  4,-5(1)	Pop left into ac1 
113:    AND  3,4,3	Op AND 
114:    LDA  2,0(3)	Copy result to return register 
115:     LD  3,-1(1)	Load return address 
116:     LD  1,0(1)	Adjust fp 
117:    JMP  7,0(3)	Return 
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
118:    LDC  2,0(6)	Set return value to 0 
119:     LD  3,-1(1)	Load return address 
120:     LD  1,0(1)	Adjust fp 
121:    JMP  7,0(3)	Return 
* END FUNCTION ppp
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION pppp
* TOFF set beginning of frame: -6
122:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* RETURN 
* CALL p
123:     ST  1,-6(1)	Store fp in ghost frame for p
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
124:     LD  3,-2(1)	Load variable a
125:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param 2
126:     LD  3,-3(1)	Load variable b
127:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end p
128:    LDA  1,-6(1)	Ghost frame becomes new active frame 
129:    LDA  3,1(7)	Return address in ac 
130:    JMP  7,-64(7)	CALL p
131:    LDA  3,0(2)	Save the result in ac 
* Call end p
* TOFF set before ghost frame: -6
132:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
* CALL p
133:     ST  1,-7(1)	Store fp in ghost frame for p
* TOFF dec room for fp: -8
* TOFF dec room for return ptr: -9
* Param 1
134:     LD  3,-3(1)	Load variable b
135:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param 2
136:     LD  3,-4(1)	Load variable c
137:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end p
138:    LDA  1,-7(1)	Ghost frame becomes new active frame 
139:    LDA  3,1(7)	Return address in ac 
140:    JMP  7,-74(7)	CALL p
141:    LDA  3,0(2)	Save the result in ac 
* Call end p
* TOFF set before ghost frame: -7
* TOFF inc: -6
142:     LD  4,-6(1)	Pop left into ac1 
143:    AND  3,4,3	Op AND 
144:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
* CALL p
145:     ST  1,-7(1)	Store fp in ghost frame for p
* TOFF dec room for fp: -8
* TOFF dec room for return ptr: -9
* Param 1
146:     LD  3,-4(1)	Load variable c
147:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param 2
148:     LD  3,-5(1)	Load variable d
149:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end p
150:    LDA  1,-7(1)	Ghost frame becomes new active frame 
151:    LDA  3,1(7)	Return address in ac 
152:    JMP  7,-86(7)	CALL p
153:    LDA  3,0(2)	Save the result in ac 
* Call end p
* TOFF set before ghost frame: -7
* TOFF inc: -6
154:     LD  4,-6(1)	Pop left into ac1 
155:    AND  3,4,3	Op AND 
156:    LDA  2,0(3)	Copy result to return register 
157:     LD  3,-1(1)	Load return address 
158:     LD  1,0(1)	Adjust fp 
159:    JMP  7,0(3)	Return 
* TOFF set recover: -6
* END COMPOUND 
* Add standard closing in case there is no return statement 
160:    LDC  2,0(6)	Set return value to 0 
161:     LD  3,-1(1)	Load return address 
162:     LD  1,0(1)	Adjust fp 
163:    JMP  7,0(3)	Return 
* END FUNCTION pppp
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION handtype
* TOFF set beginning of frame: -7
164:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* EXPRESSION 
* CALL suit
165:     ST  1,-8(1)	Store fp in ghost frame for suit
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
166:     LD  3,-2(1)	Load variable a
167:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end suit
168:    LDA  1,-8(1)	Ghost frame becomes new active frame 
169:    LDA  3,1(7)	Return address in ac 
170:    JMP  7,-132(7)	CALL suit
171:    LDA  3,0(2)	Save the result in ac 
* Call end suit
* TOFF set before ghost frame: -8
172:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
* CALL suit
173:     ST  1,-9(1)	Store fp in ghost frame for suit
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
174:     LD  3,-3(1)	Load variable b
175:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end suit
176:    LDA  1,-9(1)	Ghost frame becomes new active frame 
177:    LDA  3,1(7)	Return address in ac 
178:    JMP  7,-140(7)	CALL suit
179:    LDA  3,0(2)	Save the result in ac 
* Call end suit
* TOFF set before ghost frame: -9
* TOFF inc: -8
180:     LD  4,-8(1)	Pop left into ac1 
181:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
* CALL suit
182:     ST  1,-9(1)	Store fp in ghost frame for suit
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
183:     LD  3,-2(1)	Load variable a
184:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end suit
185:    LDA  1,-9(1)	Ghost frame becomes new active frame 
186:    LDA  3,1(7)	Return address in ac 
187:    JMP  7,-149(7)	CALL suit
188:    LDA  3,0(2)	Save the result in ac 
* Call end suit
* TOFF set before ghost frame: -9
189:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
* CALL suit
190:     ST  1,-10(1)	Store fp in ghost frame for suit
* TOFF dec room for fp: -11
* TOFF dec room for return ptr: -12
* Param 1
191:     LD  3,-4(1)	Load variable c
192:     ST  3,-12(1)	Push parameter 
* TOFF parm dec: -13
* Param end suit
193:    LDA  1,-10(1)	Ghost frame becomes new active frame 
194:    LDA  3,1(7)	Return address in ac 
195:    JMP  7,-157(7)	CALL suit
196:    LDA  3,0(2)	Save the result in ac 
* Call end suit
* TOFF set before ghost frame: -10
* TOFF inc: -9
197:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
198:     LD  4,-8(1)	Pop left into ac1 
199:    AND  3,4,3	Op AND 
200:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
* CALL suit
201:     ST  1,-9(1)	Store fp in ghost frame for suit
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
202:     LD  3,-2(1)	Load variable a
203:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end suit
204:    LDA  1,-9(1)	Ghost frame becomes new active frame 
205:    LDA  3,1(7)	Return address in ac 
206:    JMP  7,-168(7)	CALL suit
207:    LDA  3,0(2)	Save the result in ac 
* Call end suit
* TOFF set before ghost frame: -9
208:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
* CALL suit
209:     ST  1,-10(1)	Store fp in ghost frame for suit
* TOFF dec room for fp: -11
* TOFF dec room for return ptr: -12
* Param 1
210:     LD  3,-5(1)	Load variable d
211:     ST  3,-12(1)	Push parameter 
* TOFF parm dec: -13
* Param end suit
212:    LDA  1,-10(1)	Ghost frame becomes new active frame 
213:    LDA  3,1(7)	Return address in ac 
214:    JMP  7,-176(7)	CALL suit
215:    LDA  3,0(2)	Save the result in ac 
* Call end suit
* TOFF set before ghost frame: -10
* TOFF inc: -9
216:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
217:     LD  4,-8(1)	Pop left into ac1 
218:    AND  3,4,3	Op AND 
219:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
* CALL suit
220:     ST  1,-9(1)	Store fp in ghost frame for suit
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
221:     LD  3,-2(1)	Load variable a
222:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end suit
223:    LDA  1,-9(1)	Ghost frame becomes new active frame 
224:    LDA  3,1(7)	Return address in ac 
225:    JMP  7,-187(7)	CALL suit
226:    LDA  3,0(2)	Save the result in ac 
* Call end suit
* TOFF set before ghost frame: -9
227:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
* CALL suit
228:     ST  1,-10(1)	Store fp in ghost frame for suit
* TOFF dec room for fp: -11
* TOFF dec room for return ptr: -12
* Param 1
229:     LD  3,-6(1)	Load variable e
230:     ST  3,-12(1)	Push parameter 
* TOFF parm dec: -13
* Param end suit
231:    LDA  1,-10(1)	Ghost frame becomes new active frame 
232:    LDA  3,1(7)	Return address in ac 
233:    JMP  7,-195(7)	CALL suit
234:    LDA  3,0(2)	Save the result in ac 
* Call end suit
* TOFF set before ghost frame: -10
* TOFF inc: -9
235:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
236:     LD  4,-8(1)	Pop left into ac1 
237:    AND  3,4,3	Op AND 
238:     ST  3,-7(1)	Store variable isflush
* TOFF set recover: -7
* END COMPOUND 
* Add standard closing in case there is no return statement 
239:    LDC  2,0(6)	Set return value to 0 
240:     LD  3,-1(1)	Load return address 
241:     LD  1,0(1)	Adjust fp 
242:    JMP  7,0(3)	Return 
* END FUNCTION handtype
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
243:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -21
* Init local symbol  hands
244:    LDC  3,10(6)	init size of array hands
245:     ST  3,-2(1)	save size of array hands
* Compound Body 
* EXPRESSION 
246:    LDC  3,0(6)	Load integer constant 
247:     ST  3,-20(1)	Store variable i
* EXPRESSION 
248:    LDC  3,4(6)	Load integer constant 
249:     ST  3,0(0)	Store variable numSuits
* EXPRESSION 
250:    LDC  3,5(6)	Load integer constant 
251:     ST  3,-1(0)	Store variable numPips
* EXPRESSION 
252:     LD  3,-1(0)	Load variable numPips
253:     ST  3,-21(1)	Push left side 
* TOFF dec: -22
254:     LD  3,0(0)	Load variable numSuits
* TOFF inc: -21
255:     LD  4,-21(1)	Pop left into ac1 
256:    MUL  3,4,3	Op * 
257:     ST  3,-21(1)	Push left side 
* TOFF dec: -22
258:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -21
259:     LD  4,-21(1)	Pop left into ac1 
260:    SUB  3,4,3	Op - 
261:     ST  3,-2(0)	Store variable numCards
* EXPRESSION 
262:    LDC  3,0(6)	Load integer constant 
263:     ST  3,-19(1)	Store variable possible
* EXPRESSION 
264:    LDC  3,0(6)	Load integer constant 
265:     ST  3,-13(1)	Store variable a
* EXPRESSION 
266:    LDC  3,0(6)	Load integer constant 
267:     ST  3,-18(1)	Store variable h
* RETURN 
268:    LDC  3,0(6)	Load integer constant 
269:    LDA  2,0(3)	Copy result to return register 
270:     LD  3,-1(1)	Load return address 
271:     LD  1,0(1)	Adjust fp 
272:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
273:    LDC  2,0(6)	Set return value to 0 
274:     LD  3,-1(1)	Load return address 
275:     LD  1,0(1)	Adjust fp 
276:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,276(7)	Jump to init [backpatch] 
* INIT 
277:    LDA  1,-3(0)	set first frame at end of globals 
278:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
279:    LDA  3,1(7)	Return address in ac 
280:    JMP  7,-38(7)	Jump to main 
281:   HALT  0,0,0	DONE! 
* END INIT 
