* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  op1.c-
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
* FUNCTION main
* TOFF set beginning of frame: -2
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
* CALL outputb
 40:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 41:    LDC  3,111(6)	Load integer constant 
 42:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 43:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
 44:     LD  4,-4(1)	Pop left into ac1 
 45:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 46:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 47:    LDA  3,1(7)	Return address in ac 
 48:    JMP  7,-32(7)	CALL outputb
 49:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 50:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 51:    LDC  3,222(6)	Load integer constant 
 52:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 53:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
 54:     LD  4,-4(1)	Pop left into ac1 
 55:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 56:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 57:    LDA  3,1(7)	Return address in ac 
 58:    JMP  7,-42(7)	CALL outputb
 59:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 60:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 61:    LDC  3,111(6)	Load integer constant 
 62:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 63:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
 64:     LD  4,-4(1)	Pop left into ac1 
 65:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 66:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 67:    LDA  3,1(7)	Return address in ac 
 68:    JMP  7,-52(7)	CALL outputb
 69:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
 70:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
 71:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 72:    LDA  3,1(7)	Return address in ac 
 73:    JMP  7,-40(7)	CALL outnl
 74:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 75:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 76:    LDC  3,111(6)	Load integer constant 
 77:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 78:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
 79:     LD  4,-4(1)	Pop left into ac1 
 80:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 81:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-67(7)	CALL outputb
 84:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 85:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 86:    LDC  3,222(6)	Load integer constant 
 87:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 88:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
 89:     LD  4,-4(1)	Pop left into ac1 
 90:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 91:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 92:    LDA  3,1(7)	Return address in ac 
 93:    JMP  7,-77(7)	CALL outputb
 94:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 95:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 96:    LDC  3,111(6)	Load integer constant 
 97:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 98:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
 99:     LD  4,-4(1)	Pop left into ac1 
100:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
101:    LDA  1,-2(1)	Ghost frame becomes new active frame 
102:    LDA  3,1(7)	Return address in ac 
103:    JMP  7,-87(7)	CALL outputb
104:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
105:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
106:    LDA  1,-2(1)	Ghost frame becomes new active frame 
107:    LDA  3,1(7)	Return address in ac 
108:    JMP  7,-75(7)	CALL outnl
109:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
110:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
111:    LDC  3,111(6)	Load integer constant 
112:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
113:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
114:     LD  4,-4(1)	Pop left into ac1 
115:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
116:    LDA  1,-2(1)	Ghost frame becomes new active frame 
117:    LDA  3,1(7)	Return address in ac 
118:    JMP  7,-102(7)	CALL outputb
119:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
120:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
121:    LDC  3,222(6)	Load integer constant 
122:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
123:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
124:     LD  4,-4(1)	Pop left into ac1 
125:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
126:    LDA  1,-2(1)	Ghost frame becomes new active frame 
127:    LDA  3,1(7)	Return address in ac 
128:    JMP  7,-112(7)	CALL outputb
129:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
130:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
131:    LDC  3,111(6)	Load integer constant 
132:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
133:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
134:     LD  4,-4(1)	Pop left into ac1 
135:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
136:    LDA  1,-2(1)	Ghost frame becomes new active frame 
137:    LDA  3,1(7)	Return address in ac 
138:    JMP  7,-122(7)	CALL outputb
139:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
140:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
141:    LDA  1,-2(1)	Ghost frame becomes new active frame 
142:    LDA  3,1(7)	Return address in ac 
143:    JMP  7,-110(7)	CALL outnl
144:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
145:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
146:    LDC  3,111(6)	Load integer constant 
147:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
148:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
149:     LD  4,-4(1)	Pop left into ac1 
150:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
151:    LDA  1,-2(1)	Ghost frame becomes new active frame 
152:    LDA  3,1(7)	Return address in ac 
153:    JMP  7,-137(7)	CALL outputb
154:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
155:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
156:    LDC  3,222(6)	Load integer constant 
157:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
158:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
159:     LD  4,-4(1)	Pop left into ac1 
160:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
161:    LDA  1,-2(1)	Ghost frame becomes new active frame 
162:    LDA  3,1(7)	Return address in ac 
163:    JMP  7,-147(7)	CALL outputb
164:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
165:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
166:    LDC  3,111(6)	Load integer constant 
167:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
168:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
169:     LD  4,-4(1)	Pop left into ac1 
170:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
171:    LDA  1,-2(1)	Ghost frame becomes new active frame 
172:    LDA  3,1(7)	Return address in ac 
173:    JMP  7,-157(7)	CALL outputb
174:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
175:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
176:    LDA  1,-2(1)	Ghost frame becomes new active frame 
177:    LDA  3,1(7)	Return address in ac 
178:    JMP  7,-145(7)	CALL outnl
179:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
180:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
181:    LDC  3,111(6)	Load integer constant 
182:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
183:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
184:     LD  4,-4(1)	Pop left into ac1 
185:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
186:    LDA  1,-2(1)	Ghost frame becomes new active frame 
187:    LDA  3,1(7)	Return address in ac 
188:    JMP  7,-172(7)	CALL outputb
189:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
190:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
191:    LDC  3,222(6)	Load integer constant 
192:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
193:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
194:     LD  4,-4(1)	Pop left into ac1 
195:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
196:    LDA  1,-2(1)	Ghost frame becomes new active frame 
197:    LDA  3,1(7)	Return address in ac 
198:    JMP  7,-182(7)	CALL outputb
199:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
200:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
201:    LDC  3,111(6)	Load integer constant 
202:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
203:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
204:     LD  4,-4(1)	Pop left into ac1 
205:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
206:    LDA  1,-2(1)	Ghost frame becomes new active frame 
207:    LDA  3,1(7)	Return address in ac 
208:    JMP  7,-192(7)	CALL outputb
209:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
210:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
211:    LDA  1,-2(1)	Ghost frame becomes new active frame 
212:    LDA  3,1(7)	Return address in ac 
213:    JMP  7,-180(7)	CALL outnl
214:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
215:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
216:    LDC  3,111(6)	Load integer constant 
217:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
218:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
219:     LD  4,-4(1)	Pop left into ac1 
220:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
221:    LDA  1,-2(1)	Ghost frame becomes new active frame 
222:    LDA  3,1(7)	Return address in ac 
223:    JMP  7,-207(7)	CALL outputb
224:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
225:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
226:    LDC  3,222(6)	Load integer constant 
227:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
228:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
229:     LD  4,-4(1)	Pop left into ac1 
230:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
231:    LDA  1,-2(1)	Ghost frame becomes new active frame 
232:    LDA  3,1(7)	Return address in ac 
233:    JMP  7,-217(7)	CALL outputb
234:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
235:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
236:    LDC  3,111(6)	Load integer constant 
237:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
238:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
239:     LD  4,-4(1)	Pop left into ac1 
240:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
241:    LDA  1,-2(1)	Ghost frame becomes new active frame 
242:    LDA  3,1(7)	Return address in ac 
243:    JMP  7,-227(7)	CALL outputb
244:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
245:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
246:    LDA  1,-2(1)	Ghost frame becomes new active frame 
247:    LDA  3,1(7)	Return address in ac 
248:    JMP  7,-215(7)	CALL outnl
249:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
250:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
251:    LDC  3,111(6)	Load integer constant 
252:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
253:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
254:     LD  4,-4(1)	Pop left into ac1 
255:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
256:    LDA  1,-2(1)	Ghost frame becomes new active frame 
257:    LDA  3,1(7)	Return address in ac 
258:    JMP  7,-242(7)	CALL outputb
259:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
260:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
261:    LDC  3,222(6)	Load integer constant 
262:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
263:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
264:     LD  4,-4(1)	Pop left into ac1 
265:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
266:    LDA  1,-2(1)	Ghost frame becomes new active frame 
267:    LDA  3,1(7)	Return address in ac 
268:    JMP  7,-252(7)	CALL outputb
269:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
270:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
271:    LDC  3,111(6)	Load integer constant 
272:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
273:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
274:     LD  4,-4(1)	Pop left into ac1 
275:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
276:    LDA  1,-2(1)	Ghost frame becomes new active frame 
277:    LDA  3,1(7)	Return address in ac 
278:    JMP  7,-262(7)	CALL outputb
279:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
280:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
281:    LDA  1,-2(1)	Ghost frame becomes new active frame 
282:    LDA  3,1(7)	Return address in ac 
283:    JMP  7,-250(7)	CALL outnl
284:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
285:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
286:    LDC  3,0(6)	Load Boolean constant 
287:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
288:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
289:     LD  4,-4(1)	Pop left into ac1 
290:    AND  3,4,3	Op AND 
291:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
292:    LDA  1,-2(1)	Ghost frame becomes new active frame 
293:    LDA  3,1(7)	Return address in ac 
294:    JMP  7,-278(7)	CALL outputb
295:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
296:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
297:    LDC  3,0(6)	Load Boolean constant 
298:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
299:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
300:     LD  4,-4(1)	Pop left into ac1 
301:    AND  3,4,3	Op AND 
302:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
303:    LDA  1,-2(1)	Ghost frame becomes new active frame 
304:    LDA  3,1(7)	Return address in ac 
305:    JMP  7,-289(7)	CALL outputb
306:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
307:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
308:    LDC  3,1(6)	Load Boolean constant 
309:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
310:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
311:     LD  4,-4(1)	Pop left into ac1 
312:    AND  3,4,3	Op AND 
313:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
314:    LDA  1,-2(1)	Ghost frame becomes new active frame 
315:    LDA  3,1(7)	Return address in ac 
316:    JMP  7,-300(7)	CALL outputb
317:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
318:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
319:    LDC  3,1(6)	Load Boolean constant 
320:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
321:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
322:     LD  4,-4(1)	Pop left into ac1 
323:    AND  3,4,3	Op AND 
324:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
325:    LDA  1,-2(1)	Ghost frame becomes new active frame 
326:    LDA  3,1(7)	Return address in ac 
327:    JMP  7,-311(7)	CALL outputb
328:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
329:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
330:    LDA  1,-2(1)	Ghost frame becomes new active frame 
331:    LDA  3,1(7)	Return address in ac 
332:    JMP  7,-299(7)	CALL outnl
333:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
334:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
335:    LDC  3,0(6)	Load Boolean constant 
336:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
337:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
338:     LD  4,-4(1)	Pop left into ac1 
339:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
340:    LDA  1,-2(1)	Ghost frame becomes new active frame 
341:    LDA  3,1(7)	Return address in ac 
342:    JMP  7,-326(7)	CALL outputb
343:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
344:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
345:    LDC  3,0(6)	Load Boolean constant 
346:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
347:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
348:     LD  4,-4(1)	Pop left into ac1 
349:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
350:    LDA  1,-2(1)	Ghost frame becomes new active frame 
351:    LDA  3,1(7)	Return address in ac 
352:    JMP  7,-336(7)	CALL outputb
353:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
354:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
355:    LDC  3,1(6)	Load Boolean constant 
356:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
357:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
358:     LD  4,-4(1)	Pop left into ac1 
359:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
360:    LDA  1,-2(1)	Ghost frame becomes new active frame 
361:    LDA  3,1(7)	Return address in ac 
362:    JMP  7,-346(7)	CALL outputb
363:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
364:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
365:    LDC  3,1(6)	Load Boolean constant 
366:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
367:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
368:     LD  4,-4(1)	Pop left into ac1 
369:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
370:    LDA  1,-2(1)	Ghost frame becomes new active frame 
371:    LDA  3,1(7)	Return address in ac 
372:    JMP  7,-356(7)	CALL outputb
373:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
374:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
375:    LDA  1,-2(1)	Ghost frame becomes new active frame 
376:    LDA  3,1(7)	Return address in ac 
377:    JMP  7,-344(7)	CALL outnl
378:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
379:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
380:    LDC  3,0(6)	Load Boolean constant 
381:    LDC  4,1(6)	Load 1 
382:    XOR  3,3,4	Op XOR to get logical not 
383:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
384:    LDA  1,-2(1)	Ghost frame becomes new active frame 
385:    LDA  3,1(7)	Return address in ac 
386:    JMP  7,-370(7)	CALL outputb
387:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
388:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
389:    LDC  3,1(6)	Load Boolean constant 
390:    LDC  4,1(6)	Load 1 
391:    XOR  3,3,4	Op XOR to get logical not 
392:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
393:    LDA  1,-2(1)	Ghost frame becomes new active frame 
394:    LDA  3,1(7)	Return address in ac 
395:    JMP  7,-379(7)	CALL outputb
396:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
397:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
398:    LDA  1,-2(1)	Ghost frame becomes new active frame 
399:    LDA  3,1(7)	Return address in ac 
400:    JMP  7,-367(7)	CALL outnl
401:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
402:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
403:    LDC  3,333(6)	Load integer constant 
404:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
405:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -4
406:     LD  4,-4(1)	Pop left into ac1 
407:    ADD  3,4,3	Op + 
408:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
409:    LDA  1,-2(1)	Ghost frame becomes new active frame 
410:    LDA  3,1(7)	Return address in ac 
411:    JMP  7,-406(7)	CALL output
412:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
413:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
414:    LDC  3,333(6)	Load integer constant 
415:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
416:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -4
417:     LD  4,-4(1)	Pop left into ac1 
418:    SUB  3,4,3	Op - 
419:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
420:    LDA  1,-2(1)	Ghost frame becomes new active frame 
421:    LDA  3,1(7)	Return address in ac 
422:    JMP  7,-417(7)	CALL output
423:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
424:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
425:    LDC  3,333(6)	Load integer constant 
426:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
427:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -4
428:     LD  4,-4(1)	Pop left into ac1 
429:    MUL  3,4,3	Op * 
430:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
431:    LDA  1,-2(1)	Ghost frame becomes new active frame 
432:    LDA  3,1(7)	Return address in ac 
433:    JMP  7,-428(7)	CALL output
434:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
435:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
436:    LDC  3,333(6)	Load integer constant 
437:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
438:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -4
439:     LD  4,-4(1)	Pop left into ac1 
440:    DIV  3,4,3	Op / 
441:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
442:    LDA  1,-2(1)	Ghost frame becomes new active frame 
443:    LDA  3,1(7)	Return address in ac 
444:    JMP  7,-439(7)	CALL output
445:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
446:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
447:    LDC  3,3333(6)	Load integer constant 
448:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
449:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -4
450:     LD  4,-4(1)	Pop left into ac1 
451:    MOD  3,4,3	Op % 
452:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
453:    LDA  1,-2(1)	Ghost frame becomes new active frame 
454:    LDA  3,1(7)	Return address in ac 
455:    JMP  7,-450(7)	CALL output
456:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
457:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
458:    LDC  3,444(6)	Load integer constant 
459:    NEG  3,3,3	Op unary - 
460:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
461:    LDA  1,-2(1)	Ghost frame becomes new active frame 
462:    LDA  3,1(7)	Return address in ac 
463:    JMP  7,-458(7)	CALL output
464:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* RETURN 
465:     LD  3,-1(1)	Load return address 
466:     LD  1,0(1)	Adjust fp 
467:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
468:    LDC  2,0(6)	Set return value to 0 
469:     LD  3,-1(1)	Load return address 
470:     LD  1,0(1)	Adjust fp 
471:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,471(7)	Jump to init [backpatch] 
* INIT 
472:    LDA  1,0(0)	set first frame at end of globals 
473:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
474:    LDA  3,1(7)	Return address in ac 
475:    JMP  7,-437(7)	Jump to main 
476:   HALT  0,0,0	DONE! 
* END INIT 
