* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  forbounds.c-
* Date compiled:  Tue Dec  8 20:25:45 2026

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
 40:    LDC  3,314159265(6)	Load integer constant 
 41:     ST  3,-2(1)	Store variable i
* EXPRESSION 
 42:    LDC  3,10(6)	Load integer constant 
 43:     ST  3,-3(1)	Store variable start
* EXPRESSION 
 44:    LDC  3,30(6)	Load integer constant 
 45:     ST  3,-4(1)	Store variable end
* EXPRESSION 
 46:    LDC  3,3(6)	Load integer constant 
 47:     ST  3,-5(1)	Store variable step
* EXPRESSION 
* CALL output
 48:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 49:     LD  3,-3(1)	Load variable start
 50:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
 51:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 52:    LDA  3,1(7)	Return address in ac 
 53:    JMP  7,-48(7)	CALL output
 54:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
 55:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 56:     LD  3,-4(1)	Load variable end
 57:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
 58:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 59:    LDA  3,1(7)	Return address in ac 
 60:    JMP  7,-55(7)	CALL output
 61:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL output
 62:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 63:     LD  3,-5(1)	Load variable step
 64:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
 65:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 66:    LDA  3,1(7)	Return address in ac 
 67:    JMP  7,-62(7)	CALL output
 68:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
 69:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
 70:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 71:    LDA  3,1(7)	Return address in ac 
 72:    JMP  7,-39(7)	CALL outnl
 73:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* FOR 
* TOFF set: -9
* TOFF dec: -10
* TOFF dec: -11
 74:     LD  3,-3(1)	Load variable start
 75:     ST  3,-6(1)	save starting value in index variable 
 76:     LD  3,-4(1)	Load variable end
 77:     ST  3,-7(1)	save stop value 
 78:     LD  3,-5(1)	Load variable step
 79:     ST  3,-8(1)	save step value 
* Test (index var, stop, step) and jump 
 80:     LD  4,-6(1)	loop index 
 81:     LD  5,-7(1)	stop value 
 82:     LD  3,-8(1)	step value 
 83:    SLT  3,4,5	for loop test: Op < 
 84:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* EXPRESSION 
* CALL output
 86:     ST  1,-9(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
 87:     LD  3,-6(1)	Load variable i
 88:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end output
 89:    LDA  1,-9(1)	Ghost frame becomes new active frame 
 90:    LDA  3,1(7)	Return address in ac 
 91:    JMP  7,-86(7)	CALL output
 92:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -9
* TOFF set recover: -11
* END COMPOUND 
* Bottom of loop increment and jump 
 93:     LD  3,-6(1)	Load index 
 94:     LD  5,-8(1)	Load step 
 95:    ADD  3,3,5	increment 
 96:     ST  3,-6(1)	store back to index 
 97:    JMP  7,-18(7)	Go to beginning of loop 
 85:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -10
* TOFF inc: -9
* END LOOP 
* EXPRESSION 
* CALL outnl
 98:     ST  1,-9(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param end outnl
 99:    LDA  1,-9(1)	Ghost frame becomes new active frame 
100:    LDA  3,1(7)	Return address in ac 
101:    JMP  7,-68(7)	CALL outnl
102:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -9
* EXPRESSION 
* CALL output
103:     ST  1,-9(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
104:     LD  3,-3(1)	Load variable start
105:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end output
106:    LDA  1,-9(1)	Ghost frame becomes new active frame 
107:    LDA  3,1(7)	Return address in ac 
108:    JMP  7,-103(7)	CALL output
109:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -9
* EXPRESSION 
* CALL output
110:     ST  1,-9(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
111:     LD  3,-4(1)	Load variable end
112:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end output
113:    LDA  1,-9(1)	Ghost frame becomes new active frame 
114:    LDA  3,1(7)	Return address in ac 
115:    JMP  7,-110(7)	CALL output
116:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -9
* EXPRESSION 
* CALL output
117:     ST  1,-9(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
118:     LD  3,-5(1)	Load variable step
119:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end output
120:    LDA  1,-9(1)	Ghost frame becomes new active frame 
121:    LDA  3,1(7)	Return address in ac 
122:    JMP  7,-117(7)	CALL output
123:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -9
* EXPRESSION 
* CALL outnl
124:     ST  1,-9(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param end outnl
125:    LDA  1,-9(1)	Ghost frame becomes new active frame 
126:    LDA  3,1(7)	Return address in ac 
127:    JMP  7,-94(7)	CALL outnl
128:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -9
* FOR 
* TOFF set: -9
* TOFF dec: -10
* TOFF dec: -11
129:     LD  3,-3(1)	Load variable start
130:     ST  3,-6(1)	save starting value in index variable 
131:     LD  3,-4(1)	Load variable end
132:     ST  3,-7(1)	save stop value 
133:     LD  3,-5(1)	Load variable step
134:     ST  3,-8(1)	save step value 
* Test (index var, stop, step) and jump 
135:     LD  4,-6(1)	loop index 
136:     LD  5,-7(1)	stop value 
137:     LD  3,-8(1)	step value 
138:    SLT  3,4,5	for loop test: Op < 
139:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* EXPRESSION 
141:     LD  3,-6(1)	Load variable i
142:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
143:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -9
144:     LD  4,-9(1)	Pop left into ac1 
145:    ADD  3,4,3	Op + 
146:     ST  3,-6(1)	Store variable i
* EXPRESSION 
* CALL output
147:     ST  1,-9(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
148:     LD  3,-6(1)	Load variable i
149:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end output
150:    LDA  1,-9(1)	Ghost frame becomes new active frame 
151:    LDA  3,1(7)	Return address in ac 
152:    JMP  7,-147(7)	CALL output
153:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -9
* TOFF set recover: -11
* END COMPOUND 
* Bottom of loop increment and jump 
154:     LD  3,-6(1)	Load index 
155:     LD  5,-8(1)	Load step 
156:    ADD  3,3,5	increment 
157:     ST  3,-6(1)	store back to index 
158:    JMP  7,-24(7)	Go to beginning of loop 
140:    JMP  7,18(7)	Jump past loop [backpatch] 
* TOFF inc: -10
* TOFF inc: -9
* END LOOP 
* EXPRESSION 
* CALL outnl
159:     ST  1,-9(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param end outnl
160:    LDA  1,-9(1)	Ghost frame becomes new active frame 
161:    LDA  3,1(7)	Return address in ac 
162:    JMP  7,-129(7)	CALL outnl
163:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -9
* EXPRESSION 
* CALL output
164:     ST  1,-9(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
165:     LD  3,-3(1)	Load variable start
166:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end output
167:    LDA  1,-9(1)	Ghost frame becomes new active frame 
168:    LDA  3,1(7)	Return address in ac 
169:    JMP  7,-164(7)	CALL output
170:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -9
* EXPRESSION 
* CALL output
171:     ST  1,-9(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
172:     LD  3,-4(1)	Load variable end
173:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end output
174:    LDA  1,-9(1)	Ghost frame becomes new active frame 
175:    LDA  3,1(7)	Return address in ac 
176:    JMP  7,-171(7)	CALL output
177:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -9
* EXPRESSION 
* CALL output
178:     ST  1,-9(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
179:     LD  3,-5(1)	Load variable step
180:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end output
181:    LDA  1,-9(1)	Ghost frame becomes new active frame 
182:    LDA  3,1(7)	Return address in ac 
183:    JMP  7,-178(7)	CALL output
184:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -9
* EXPRESSION 
* CALL outnl
185:     ST  1,-9(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param end outnl
186:    LDA  1,-9(1)	Ghost frame becomes new active frame 
187:    LDA  3,1(7)	Return address in ac 
188:    JMP  7,-155(7)	CALL outnl
189:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -9
* FOR 
* TOFF set: -9
* TOFF dec: -10
* TOFF dec: -11
190:     LD  3,-3(1)	Load variable start
191:     ST  3,-6(1)	save starting value in index variable 
192:     LD  3,-4(1)	Load variable end
193:     ST  3,-7(1)	save stop value 
194:     LD  3,-5(1)	Load variable step
195:     ST  3,-8(1)	save step value 
* Test (index var, stop, step) and jump 
196:     LD  4,-6(1)	loop index 
197:     LD  5,-7(1)	stop value 
198:     LD  3,-8(1)	step value 
199:    SLT  3,4,5	for loop test: Op < 
200:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* EXPRESSION 
202:    LDC  3,222(6)	Load integer constant 
203:     ST  3,-3(1)	Store variable start
* EXPRESSION 
204:    LDC  3,111(6)	Load integer constant 
205:     ST  3,-4(1)	Store variable end
* EXPRESSION 
206:    LDC  3,99(6)	Load integer constant 
207:     ST  3,-5(1)	Store variable step
* EXPRESSION 
* CALL output
208:     ST  1,-9(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
209:     LD  3,-6(1)	Load variable i
210:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end output
211:    LDA  1,-9(1)	Ghost frame becomes new active frame 
212:    LDA  3,1(7)	Return address in ac 
213:    JMP  7,-208(7)	CALL output
214:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -9
* TOFF set recover: -11
* END COMPOUND 
* Bottom of loop increment and jump 
215:     LD  3,-6(1)	Load index 
216:     LD  5,-8(1)	Load step 
217:    ADD  3,3,5	increment 
218:     ST  3,-6(1)	store back to index 
219:    JMP  7,-24(7)	Go to beginning of loop 
201:    JMP  7,18(7)	Jump past loop [backpatch] 
* TOFF inc: -10
* TOFF inc: -9
* END LOOP 
* EXPRESSION 
* CALL outnl
220:     ST  1,-9(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param end outnl
221:    LDA  1,-9(1)	Ghost frame becomes new active frame 
222:    LDA  3,1(7)	Return address in ac 
223:    JMP  7,-190(7)	CALL outnl
224:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -9
* EXPRESSION 
* CALL output
225:     ST  1,-9(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param 1
226:     LD  3,-2(1)	Load variable i
227:     ST  3,-11(1)	Push parameter 
* TOFF parm dec: -12
* Param end output
228:    LDA  1,-9(1)	Ghost frame becomes new active frame 
229:    LDA  3,1(7)	Return address in ac 
230:    JMP  7,-225(7)	CALL output
231:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -9
* EXPRESSION 
* CALL outnl
232:     ST  1,-9(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param end outnl
233:    LDA  1,-9(1)	Ghost frame becomes new active frame 
234:    LDA  3,1(7)	Return address in ac 
235:    JMP  7,-202(7)	CALL outnl
236:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -9
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
237:    LDC  2,0(6)	Set return value to 0 
238:     LD  3,-1(1)	Load return address 
239:     LD  1,0(1)	Adjust fp 
240:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,240(7)	Jump to init [backpatch] 
* INIT 
241:    LDA  1,0(0)	set first frame at end of globals 
242:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
243:    LDA  3,1(7)	Return address in ac 
244:    JMP  7,-206(7)	Jump to main 
245:   HALT  0,0,0	DONE! 
* END INIT 
