* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  op1.c-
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
 45:    TLE  3,4,3	Op <= 
 46:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 47:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 48:    LDA  3,1(7)	Return address in ac 
 49:    JMP  7,-33(7)	CALL outputb
 50:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 51:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 52:    LDC  3,222(6)	Load integer constant 
 53:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 54:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
 55:     LD  4,-4(1)	Pop left into ac1 
 56:    TLE  3,4,3	Op <= 
 57:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 58:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 59:    LDA  3,1(7)	Return address in ac 
 60:    JMP  7,-44(7)	CALL outputb
 61:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 62:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 63:    LDC  3,111(6)	Load integer constant 
 64:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 65:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
 66:     LD  4,-4(1)	Pop left into ac1 
 67:    TLE  3,4,3	Op <= 
 68:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 69:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 70:    LDA  3,1(7)	Return address in ac 
 71:    JMP  7,-55(7)	CALL outputb
 72:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
 73:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
 74:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 75:    LDA  3,1(7)	Return address in ac 
 76:    JMP  7,-43(7)	CALL outnl
 77:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 78:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 79:    LDC  3,111(6)	Load integer constant 
 80:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 81:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
 82:     LD  4,-4(1)	Pop left into ac1 
 83:    TLT  3,4,3	Op < 
 84:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 85:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 86:    LDA  3,1(7)	Return address in ac 
 87:    JMP  7,-71(7)	CALL outputb
 88:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 89:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 90:    LDC  3,222(6)	Load integer constant 
 91:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 92:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
 93:     LD  4,-4(1)	Pop left into ac1 
 94:    TLT  3,4,3	Op < 
 95:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 96:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 97:    LDA  3,1(7)	Return address in ac 
 98:    JMP  7,-82(7)	CALL outputb
 99:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
100:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
101:    LDC  3,111(6)	Load integer constant 
102:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
103:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
104:     LD  4,-4(1)	Pop left into ac1 
105:    TLT  3,4,3	Op < 
106:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
107:    LDA  1,-2(1)	Ghost frame becomes new active frame 
108:    LDA  3,1(7)	Return address in ac 
109:    JMP  7,-93(7)	CALL outputb
110:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
111:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
112:    LDA  1,-2(1)	Ghost frame becomes new active frame 
113:    LDA  3,1(7)	Return address in ac 
114:    JMP  7,-81(7)	CALL outnl
115:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
116:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
117:    LDC  3,111(6)	Load integer constant 
118:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
119:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
120:     LD  4,-4(1)	Pop left into ac1 
121:    TGT  3,4,3	Op > 
122:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
123:    LDA  1,-2(1)	Ghost frame becomes new active frame 
124:    LDA  3,1(7)	Return address in ac 
125:    JMP  7,-109(7)	CALL outputb
126:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
127:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
128:    LDC  3,222(6)	Load integer constant 
129:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
130:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
131:     LD  4,-4(1)	Pop left into ac1 
132:    TGT  3,4,3	Op > 
133:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
134:    LDA  1,-2(1)	Ghost frame becomes new active frame 
135:    LDA  3,1(7)	Return address in ac 
136:    JMP  7,-120(7)	CALL outputb
137:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
138:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
139:    LDC  3,111(6)	Load integer constant 
140:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
141:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
142:     LD  4,-4(1)	Pop left into ac1 
143:    TGT  3,4,3	Op > 
144:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
145:    LDA  1,-2(1)	Ghost frame becomes new active frame 
146:    LDA  3,1(7)	Return address in ac 
147:    JMP  7,-131(7)	CALL outputb
148:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
149:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
150:    LDA  1,-2(1)	Ghost frame becomes new active frame 
151:    LDA  3,1(7)	Return address in ac 
152:    JMP  7,-119(7)	CALL outnl
153:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
154:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
155:    LDC  3,111(6)	Load integer constant 
156:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
157:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
158:     LD  4,-4(1)	Pop left into ac1 
159:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
160:    LDA  1,-2(1)	Ghost frame becomes new active frame 
161:    LDA  3,1(7)	Return address in ac 
162:    JMP  7,-146(7)	CALL outputb
163:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
164:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
165:    LDC  3,222(6)	Load integer constant 
166:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
167:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
168:     LD  4,-4(1)	Pop left into ac1 
169:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
170:    LDA  1,-2(1)	Ghost frame becomes new active frame 
171:    LDA  3,1(7)	Return address in ac 
172:    JMP  7,-156(7)	CALL outputb
173:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
174:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
175:    LDC  3,111(6)	Load integer constant 
176:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
177:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
178:     LD  4,-4(1)	Pop left into ac1 
179:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
180:    LDA  1,-2(1)	Ghost frame becomes new active frame 
181:    LDA  3,1(7)	Return address in ac 
182:    JMP  7,-166(7)	CALL outputb
183:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
184:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
185:    LDA  1,-2(1)	Ghost frame becomes new active frame 
186:    LDA  3,1(7)	Return address in ac 
187:    JMP  7,-154(7)	CALL outnl
188:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
189:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
190:    LDC  3,111(6)	Load integer constant 
191:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
192:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
193:     LD  4,-4(1)	Pop left into ac1 
194:    TEQ  3,4,3	Op == 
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
201:    LDC  3,222(6)	Load integer constant 
202:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
203:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
204:     LD  4,-4(1)	Pop left into ac1 
205:    TEQ  3,4,3	Op == 
206:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
207:    LDA  1,-2(1)	Ghost frame becomes new active frame 
208:    LDA  3,1(7)	Return address in ac 
209:    JMP  7,-193(7)	CALL outputb
210:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
211:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
212:    LDC  3,111(6)	Load integer constant 
213:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
214:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
215:     LD  4,-4(1)	Pop left into ac1 
216:    TEQ  3,4,3	Op == 
217:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
218:    LDA  1,-2(1)	Ghost frame becomes new active frame 
219:    LDA  3,1(7)	Return address in ac 
220:    JMP  7,-204(7)	CALL outputb
221:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
222:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
223:    LDA  1,-2(1)	Ghost frame becomes new active frame 
224:    LDA  3,1(7)	Return address in ac 
225:    JMP  7,-192(7)	CALL outnl
226:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
227:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
228:    LDC  3,111(6)	Load integer constant 
229:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
230:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
231:     LD  4,-4(1)	Pop left into ac1 
232:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
233:    LDA  1,-2(1)	Ghost frame becomes new active frame 
234:    LDA  3,1(7)	Return address in ac 
235:    JMP  7,-219(7)	CALL outputb
236:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
237:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
238:    LDC  3,222(6)	Load integer constant 
239:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
240:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
241:     LD  4,-4(1)	Pop left into ac1 
242:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
243:    LDA  1,-2(1)	Ghost frame becomes new active frame 
244:    LDA  3,1(7)	Return address in ac 
245:    JMP  7,-229(7)	CALL outputb
246:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
247:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
248:    LDC  3,111(6)	Load integer constant 
249:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
250:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
251:     LD  4,-4(1)	Pop left into ac1 
252:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
253:    LDA  1,-2(1)	Ghost frame becomes new active frame 
254:    LDA  3,1(7)	Return address in ac 
255:    JMP  7,-239(7)	CALL outputb
256:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
257:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
258:    LDA  1,-2(1)	Ghost frame becomes new active frame 
259:    LDA  3,1(7)	Return address in ac 
260:    JMP  7,-227(7)	CALL outnl
261:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
262:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
263:    LDC  3,111(6)	Load integer constant 
264:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
265:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -4
266:     LD  4,-4(1)	Pop left into ac1 
267:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
268:    LDA  1,-2(1)	Ghost frame becomes new active frame 
269:    LDA  3,1(7)	Return address in ac 
270:    JMP  7,-254(7)	CALL outputb
271:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
272:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
273:    LDC  3,222(6)	Load integer constant 
274:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
275:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
276:     LD  4,-4(1)	Pop left into ac1 
277:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
278:    LDA  1,-2(1)	Ghost frame becomes new active frame 
279:    LDA  3,1(7)	Return address in ac 
280:    JMP  7,-264(7)	CALL outputb
281:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
282:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
283:    LDC  3,111(6)	Load integer constant 
284:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
285:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -4
286:     LD  4,-4(1)	Pop left into ac1 
287:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
288:    LDA  1,-2(1)	Ghost frame becomes new active frame 
289:    LDA  3,1(7)	Return address in ac 
290:    JMP  7,-274(7)	CALL outputb
291:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
292:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
293:    LDA  1,-2(1)	Ghost frame becomes new active frame 
294:    LDA  3,1(7)	Return address in ac 
295:    JMP  7,-262(7)	CALL outnl
296:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
297:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
298:    LDC  3,0(6)	Load Boolean constant 
299:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
300:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
301:     LD  4,-4(1)	Pop left into ac1 
302:    AND  3,4,3	Op AND 
303:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
304:    LDA  1,-2(1)	Ghost frame becomes new active frame 
305:    LDA  3,1(7)	Return address in ac 
306:    JMP  7,-290(7)	CALL outputb
307:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
308:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
309:    LDC  3,0(6)	Load Boolean constant 
310:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
311:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
312:     LD  4,-4(1)	Pop left into ac1 
313:    AND  3,4,3	Op AND 
314:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
315:    LDA  1,-2(1)	Ghost frame becomes new active frame 
316:    LDA  3,1(7)	Return address in ac 
317:    JMP  7,-301(7)	CALL outputb
318:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
319:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
320:    LDC  3,1(6)	Load Boolean constant 
321:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
322:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
323:     LD  4,-4(1)	Pop left into ac1 
324:    AND  3,4,3	Op AND 
325:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
326:    LDA  1,-2(1)	Ghost frame becomes new active frame 
327:    LDA  3,1(7)	Return address in ac 
328:    JMP  7,-312(7)	CALL outputb
329:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
330:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
331:    LDC  3,1(6)	Load Boolean constant 
332:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
333:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
334:     LD  4,-4(1)	Pop left into ac1 
335:    AND  3,4,3	Op AND 
336:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
337:    LDA  1,-2(1)	Ghost frame becomes new active frame 
338:    LDA  3,1(7)	Return address in ac 
339:    JMP  7,-323(7)	CALL outputb
340:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
341:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
342:    LDA  1,-2(1)	Ghost frame becomes new active frame 
343:    LDA  3,1(7)	Return address in ac 
344:    JMP  7,-311(7)	CALL outnl
345:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
346:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
347:    LDC  3,0(6)	Load Boolean constant 
348:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
349:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
350:     LD  4,-4(1)	Pop left into ac1 
351:     OR  3,4,3	Op OR 
352:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
353:    LDA  1,-2(1)	Ghost frame becomes new active frame 
354:    LDA  3,1(7)	Return address in ac 
355:    JMP  7,-339(7)	CALL outputb
356:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
357:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
358:    LDC  3,0(6)	Load Boolean constant 
359:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
360:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
361:     LD  4,-4(1)	Pop left into ac1 
362:     OR  3,4,3	Op OR 
363:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
364:    LDA  1,-2(1)	Ghost frame becomes new active frame 
365:    LDA  3,1(7)	Return address in ac 
366:    JMP  7,-350(7)	CALL outputb
367:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
368:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
369:    LDC  3,1(6)	Load Boolean constant 
370:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
371:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
372:     LD  4,-4(1)	Pop left into ac1 
373:     OR  3,4,3	Op OR 
374:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
375:    LDA  1,-2(1)	Ghost frame becomes new active frame 
376:    LDA  3,1(7)	Return address in ac 
377:    JMP  7,-361(7)	CALL outputb
378:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
379:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
380:    LDC  3,1(6)	Load Boolean constant 
381:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
382:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
383:     LD  4,-4(1)	Pop left into ac1 
384:     OR  3,4,3	Op OR 
385:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
386:    LDA  1,-2(1)	Ghost frame becomes new active frame 
387:    LDA  3,1(7)	Return address in ac 
388:    JMP  7,-372(7)	CALL outputb
389:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
390:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
391:    LDA  1,-2(1)	Ghost frame becomes new active frame 
392:    LDA  3,1(7)	Return address in ac 
393:    JMP  7,-360(7)	CALL outnl
394:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
395:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
396:    LDC  3,0(6)	Load Boolean constant 
397:    LDC  4,1(6)	Load 1 
398:    XOR  3,3,4	Op XOR to get logical not 
399:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
400:    LDA  1,-2(1)	Ghost frame becomes new active frame 
401:    LDA  3,1(7)	Return address in ac 
402:    JMP  7,-386(7)	CALL outputb
403:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
404:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
405:    LDC  3,1(6)	Load Boolean constant 
406:    LDC  4,1(6)	Load 1 
407:    XOR  3,3,4	Op XOR to get logical not 
408:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
409:    LDA  1,-2(1)	Ghost frame becomes new active frame 
410:    LDA  3,1(7)	Return address in ac 
411:    JMP  7,-395(7)	CALL outputb
412:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
413:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
414:    LDA  1,-2(1)	Ghost frame becomes new active frame 
415:    LDA  3,1(7)	Return address in ac 
416:    JMP  7,-383(7)	CALL outnl
417:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
418:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
419:    LDC  3,333(6)	Load integer constant 
420:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
421:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -4
422:     LD  4,-4(1)	Pop left into ac1 
423:    ADD  3,4,3	Op + 
424:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
425:    LDA  1,-2(1)	Ghost frame becomes new active frame 
426:    LDA  3,1(7)	Return address in ac 
427:    JMP  7,-422(7)	CALL output
428:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
429:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
430:    LDC  3,333(6)	Load integer constant 
431:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
432:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -4
433:     LD  4,-4(1)	Pop left into ac1 
434:    SUB  3,4,3	Op - 
435:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
436:    LDA  1,-2(1)	Ghost frame becomes new active frame 
437:    LDA  3,1(7)	Return address in ac 
438:    JMP  7,-433(7)	CALL output
439:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
440:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
441:    LDC  3,333(6)	Load integer constant 
442:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
443:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -4
444:     LD  4,-4(1)	Pop left into ac1 
445:    MUL  3,4,3	Op * 
446:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
447:    LDA  1,-2(1)	Ghost frame becomes new active frame 
448:    LDA  3,1(7)	Return address in ac 
449:    JMP  7,-444(7)	CALL output
450:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
451:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
452:    LDC  3,333(6)	Load integer constant 
453:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
454:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -4
455:     LD  4,-4(1)	Pop left into ac1 
456:    DIV  3,4,3	Op / 
457:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
458:    LDA  1,-2(1)	Ghost frame becomes new active frame 
459:    LDA  3,1(7)	Return address in ac 
460:    JMP  7,-455(7)	CALL output
461:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
462:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
463:    LDC  3,3333(6)	Load integer constant 
464:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
465:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -4
466:     LD  4,-4(1)	Pop left into ac1 
467:    MOD  3,4,3	Op % 
468:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
469:    LDA  1,-2(1)	Ghost frame becomes new active frame 
470:    LDA  3,1(7)	Return address in ac 
471:    JMP  7,-466(7)	CALL output
472:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
473:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
474:    LDC  3,444(6)	Load integer constant 
475:    NEG  3,3,3	Op unary - 
476:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
477:    LDA  1,-2(1)	Ghost frame becomes new active frame 
478:    LDA  3,1(7)	Return address in ac 
479:    JMP  7,-474(7)	CALL output
480:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* RETURN 
481:     LD  3,-1(1)	Load return address 
482:     LD  1,0(1)	Adjust fp 
483:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
484:    LDC  2,0(6)	Set return value to 0 
485:     LD  3,-1(1)	Load return address 
486:     LD  1,0(1)	Adjust fp 
487:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,487(7)	Jump to init [backpatch] 
* INIT 
488:    LDA  1,0(0)	set first frame at end of globals 
489:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
490:    LDA  3,1(7)	Return address in ac 
491:    JMP  7,-453(7)	Jump to main 
492:   HALT  0,0,0	DONE! 
* END INIT 
