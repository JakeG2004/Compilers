* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  e05.c-
* Date compiled:  Tue Dec  8 20:25:44 2026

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
* TOFF set begin temp space: -3
* Compound Body 
* IF 
 40:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
 42:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
* CALL output
 44:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 45:    LDC  3,13(6)	Load integer constant 
 46:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
 47:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 48:    LDA  3,1(7)	Return address in ac 
 49:    JMP  7,-44(7)	CALL output
 50:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
 43:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
 41:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
 51:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
 53:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
* CALL output
 55:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 56:    LDC  3,23(6)	Load integer constant 
 57:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
 58:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 59:    LDA  3,1(7)	Return address in ac 
 60:    JMP  7,-55(7)	CALL output
 61:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
 54:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
 52:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
* CALL outnl
 62:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
 63:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 64:    LDA  3,1(7)	Return address in ac 
 65:    JMP  7,-32(7)	CALL outnl
 66:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
 67:    LDC  3,0(6)	Load Boolean constant 
 68:     ST  3,-2(1)	Store variable x
* IF 
 69:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
 71:     LD  3,-2(1)	Load variable x
* THEN 
* EXPRESSION 
* CALL output
 73:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 74:    LDC  3,44(6)	Load integer constant 
 75:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
 76:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 77:    LDA  3,1(7)	Return address in ac 
 78:    JMP  7,-73(7)	CALL output
 79:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
 72:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
 70:    JZR  3,9(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
 80:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
 82:     LD  3,-2(1)	Load variable x
 83:    LDC  4,1(6)	Load 1 
 84:    XOR  3,3,4	Op XOR to get logical not 
* THEN 
* EXPRESSION 
* CALL output
 86:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 87:    LDC  3,55(6)	Load integer constant 
 88:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
 89:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 90:    LDA  3,1(7)	Return address in ac 
 91:    JMP  7,-86(7)	CALL output
 92:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
 85:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
 81:    JZR  3,11(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
* CALL outnl
 93:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
 94:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 95:    LDA  3,1(7)	Return address in ac 
 96:    JMP  7,-63(7)	CALL outnl
 97:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* IF 
 98:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
100:    LDC  3,3(6)	Load integer constant 
101:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
102:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -3
103:     LD  4,-3(1)	Pop left into ac1 
104:    TGT  3,4,3	Op > 
* THEN 
* EXPRESSION 
* CALL output
106:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
107:    LDC  3,987(6)	Load integer constant 
108:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
109:    LDA  1,-3(1)	Ghost frame becomes new active frame 
110:    LDA  3,1(7)	Return address in ac 
111:    JMP  7,-106(7)	CALL output
112:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
105:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
 99:    JZR  3,13(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
113:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
115:    LDC  3,3(6)	Load integer constant 
116:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
117:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -3
118:     LD  4,-3(1)	Pop left into ac1 
119:    TLT  3,4,3	Op < 
* THEN 
* EXPRESSION 
* CALL output
121:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
122:    LDC  3,211(6)	Load integer constant 
123:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
124:    LDA  1,-3(1)	Ghost frame becomes new active frame 
125:    LDA  3,1(7)	Return address in ac 
126:    JMP  7,-121(7)	CALL output
127:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
120:    JZR  3,7(7)	Jump around the THEN if false [backpatch] 
* END IF 
114:    JZR  3,13(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
* CALL outnl
128:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
129:    LDA  1,-3(1)	Ghost frame becomes new active frame 
130:    LDA  3,1(7)	Return address in ac 
131:    JMP  7,-98(7)	CALL outnl
132:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* IF 
133:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
135:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
* CALL output
137:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
138:    LDC  3,13(6)	Load integer constant 
139:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
140:    LDA  1,-3(1)	Ghost frame becomes new active frame 
141:    LDA  3,1(7)	Return address in ac 
142:    JMP  7,-137(7)	CALL output
143:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
136:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
* CALL output
145:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
146:    LDC  3,51(6)	Load integer constant 
147:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
148:    LDA  1,-3(1)	Ghost frame becomes new active frame 
149:    LDA  3,1(7)	Return address in ac 
150:    JMP  7,-145(7)	CALL output
151:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
144:    JMP  7,7(7)	Jump around the ELSE [backpatch] 
* END IF 
134:    JZR  3,17(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
152:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
154:    LDC  3,0(6)	Load Boolean constant 
* THEN 
* EXPRESSION 
* CALL output
156:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
157:    LDC  3,23(6)	Load integer constant 
158:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
159:    LDA  1,-3(1)	Ghost frame becomes new active frame 
160:    LDA  3,1(7)	Return address in ac 
161:    JMP  7,-156(7)	CALL output
162:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
155:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
* CALL output
164:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
165:    LDC  3,451(6)	Load integer constant 
166:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
167:    LDA  1,-3(1)	Ghost frame becomes new active frame 
168:    LDA  3,1(7)	Return address in ac 
169:    JMP  7,-164(7)	CALL output
170:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
163:    JMP  7,7(7)	Jump around the ELSE [backpatch] 
* END IF 
153:    JZR  3,17(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
* CALL outnl
171:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
172:    LDA  1,-3(1)	Ghost frame becomes new active frame 
173:    LDA  3,1(7)	Return address in ac 
174:    JMP  7,-141(7)	CALL outnl
175:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
176:    LDC  3,0(6)	Load Boolean constant 
177:     ST  3,-2(1)	Store variable x
* IF 
178:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
180:     LD  3,-2(1)	Load variable x
* THEN 
* EXPRESSION 
* CALL output
182:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
183:    LDC  3,44(6)	Load integer constant 
184:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
185:    LDA  1,-3(1)	Ghost frame becomes new active frame 
186:    LDA  3,1(7)	Return address in ac 
187:    JMP  7,-182(7)	CALL output
188:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
181:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
* CALL output
190:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
191:    LDC  3,514(6)	Load integer constant 
192:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
193:    LDA  1,-3(1)	Ghost frame becomes new active frame 
194:    LDA  3,1(7)	Return address in ac 
195:    JMP  7,-190(7)	CALL output
196:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
189:    JMP  7,7(7)	Jump around the ELSE [backpatch] 
* END IF 
179:    JZR  3,17(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
197:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
199:     LD  3,-2(1)	Load variable x
200:    LDC  4,1(6)	Load 1 
201:    XOR  3,3,4	Op XOR to get logical not 
* THEN 
* EXPRESSION 
* CALL output
203:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
204:    LDC  3,55(6)	Load integer constant 
205:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
206:    LDA  1,-3(1)	Ghost frame becomes new active frame 
207:    LDA  3,1(7)	Return address in ac 
208:    JMP  7,-203(7)	CALL output
209:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
202:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
* CALL output
211:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
212:    LDC  3,1514(6)	Load integer constant 
213:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
214:    LDA  1,-3(1)	Ghost frame becomes new active frame 
215:    LDA  3,1(7)	Return address in ac 
216:    JMP  7,-211(7)	CALL output
217:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
210:    JMP  7,7(7)	Jump around the ELSE [backpatch] 
* END IF 
198:    JZR  3,19(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
* CALL outnl
218:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
219:    LDA  1,-3(1)	Ghost frame becomes new active frame 
220:    LDA  3,1(7)	Return address in ac 
221:    JMP  7,-188(7)	CALL outnl
222:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* IF 
223:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
225:    LDC  3,3(6)	Load integer constant 
226:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
227:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -3
228:     LD  4,-3(1)	Pop left into ac1 
229:    TGT  3,4,3	Op > 
* THEN 
* EXPRESSION 
* CALL output
231:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
232:    LDC  3,987(6)	Load integer constant 
233:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
234:    LDA  1,-3(1)	Ghost frame becomes new active frame 
235:    LDA  3,1(7)	Return address in ac 
236:    JMP  7,-231(7)	CALL output
237:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
230:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
* CALL output
239:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
240:    LDC  3,114(6)	Load integer constant 
241:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
242:    LDA  1,-3(1)	Ghost frame becomes new active frame 
243:    LDA  3,1(7)	Return address in ac 
244:    JMP  7,-239(7)	CALL output
245:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
238:    JMP  7,7(7)	Jump around the ELSE [backpatch] 
* END IF 
224:    JZR  3,21(7)	Jump around the THEN if false [backpatch] 
* END IF 
* IF 
246:    LDC  3,1(6)	Load Boolean constant 
* THEN 
* IF 
248:    LDC  3,3(6)	Load integer constant 
249:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
250:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -3
251:     LD  4,-3(1)	Pop left into ac1 
252:    TLT  3,4,3	Op < 
* THEN 
* EXPRESSION 
* CALL output
254:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
255:    LDC  3,211(6)	Load integer constant 
256:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
257:    LDA  1,-3(1)	Ghost frame becomes new active frame 
258:    LDA  3,1(7)	Return address in ac 
259:    JMP  7,-254(7)	CALL output
260:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
253:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
* CALL output
262:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
263:    LDC  3,1614(6)	Load integer constant 
264:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
265:    LDA  1,-3(1)	Ghost frame becomes new active frame 
266:    LDA  3,1(7)	Return address in ac 
267:    JMP  7,-262(7)	CALL output
268:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
261:    JMP  7,7(7)	Jump around the ELSE [backpatch] 
* END IF 
247:    JZR  3,21(7)	Jump around the THEN if false [backpatch] 
* END IF 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
269:    LDC  2,0(6)	Set return value to 0 
270:     LD  3,-1(1)	Load return address 
271:     LD  1,0(1)	Adjust fp 
272:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,272(7)	Jump to init [backpatch] 
* INIT 
273:    LDA  1,0(0)	set first frame at end of globals 
274:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
275:    LDA  3,1(7)	Return address in ac 
276:    JMP  7,-238(7)	Jump to main 
277:   HALT  0,0,0	DONE! 
* END INIT 
