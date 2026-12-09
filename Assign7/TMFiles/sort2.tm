* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  sort2.c-
* Date compiled:  Tue Dec  8 20:25:48 2026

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
* FUNCTION swap
* TOFF set beginning of frame: -5
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
 40:     LD  3,-2(1)	Load address of base of array a
 41:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 42:     LD  3,-3(1)	Load variable i
* TOFF inc: -6
 43:     LD  4,-6(1)	Pop left into ac1 
 44:    SUB  3,4,3	compute location from index 
 45:     LD  3,0(3)	Load array element 
 46:     ST  3,-5(1)	Store variable t
* EXPRESSION 
 47:     LD  3,-3(1)	Load variable i
 48:     ST  3,-6(1)	Push index 
* TOFF dec: -7
 49:     LD  3,-2(1)	Load address of base of array a
 50:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 51:     LD  3,-4(1)	Load variable j
* TOFF inc: -7
 52:     LD  4,-7(1)	Pop left into ac1 
 53:    SUB  3,4,3	compute location from index 
 54:     LD  3,0(3)	Load array element 
* TOFF inc: -6
 55:     LD  4,-6(1)	Pop index 
 56:     LD  5,-2(1)	Load address of base of array a
 57:    SUB  5,5,4	Compute offset of value 
 58:     ST  3,0(5)	Store variable a
* EXPRESSION 
 59:     LD  3,-4(1)	Load variable j
 60:     ST  3,-6(1)	Push index 
* TOFF dec: -7
 61:     LD  3,-5(1)	Load variable t
* TOFF inc: -6
 62:     LD  4,-6(1)	Pop index 
 63:     LD  5,-2(1)	Load address of base of array a
 64:    SUB  5,5,4	Compute offset of value 
 65:     ST  3,0(5)	Store variable a
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
 66:    LDC  2,0(6)	Set return value to 0 
 67:     LD  3,-1(1)	Load return address 
 68:     LD  1,0(1)	Adjust fp 
 69:    JMP  7,0(3)	Return 
* END FUNCTION swap
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION sort
* TOFF set beginning of frame: -3
 70:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
 71:    LDC  3,0(6)	Load integer constant 
 72:     ST  3,-3(1)	save starting value in index variable 
 73:     LD  3,-2(1)	Load address of base of array a
 74:     LD  3,1(3)	Load array size 
 75:     ST  3,-4(1)	save stop value 
 76:    LDC  3,1(6)	default increment by 1 
 77:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
 78:     LD  4,-3(1)	loop index 
 79:     LD  5,-4(1)	stop value 
 80:     LD  3,-5(1)	step value 
 81:    SLT  3,4,5	for loop test: Op < 
 82:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -7
* Compound Body 
* EXPRESSION 
 84:     LD  3,-3(1)	Load variable i
 85:     ST  3,-6(1)	Store variable minloc
* FOR 
* TOFF set: -10
* TOFF dec: -11
* TOFF dec: -12
 86:     LD  3,-3(1)	Load variable i
 87:     ST  3,-12(1)	Push left side 
* TOFF dec: -13
 88:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -12
 89:     LD  4,-12(1)	Pop left into ac1 
 90:    ADD  3,4,3	Op + 
 91:     ST  3,-7(1)	save starting value in index variable 
 92:     LD  3,-2(1)	Load address of base of array a
 93:     LD  3,1(3)	Load array size 
 94:     ST  3,-8(1)	save stop value 
 95:    LDC  3,1(6)	default increment by 1 
 96:     ST  3,-9(1)	save step value 
* Test (index var, stop, step) and jump 
 97:     LD  4,-7(1)	loop index 
 98:     LD  5,-8(1)	stop value 
 99:     LD  3,-9(1)	step value 
100:    SLT  3,4,5	for loop test: Op < 
101:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* IF 
103:     LD  3,-2(1)	Load address of base of array a
104:     ST  3,-12(1)	Push left side 
* TOFF dec: -13
105:     LD  3,-7(1)	Load variable j
* TOFF inc: -12
106:     LD  4,-12(1)	Pop left into ac1 
107:    SUB  3,4,3	compute location from index 
108:     LD  3,0(3)	Load array element 
109:     ST  3,-12(1)	Push left side 
* TOFF dec: -13
110:     LD  3,-2(1)	Load address of base of array a
111:     ST  3,-13(1)	Push left side 
* TOFF dec: -14
112:     LD  3,-6(1)	Load variable minloc
* TOFF inc: -13
113:     LD  4,-13(1)	Pop left into ac1 
114:    SUB  3,4,3	compute location from index 
115:     LD  3,0(3)	Load array element 
* TOFF inc: -12
116:     LD  4,-12(1)	Pop left into ac1 
117:    TLT  3,4,3	Op < 
* THEN 
* EXPRESSION 
119:     LD  3,-7(1)	Load variable j
120:     ST  3,-6(1)	Store variable minloc
118:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* END IF 
* Bottom of loop increment and jump 
121:     LD  3,-7(1)	Load index 
122:     LD  5,-9(1)	Load step 
123:    ADD  3,3,5	increment 
124:     ST  3,-7(1)	store back to index 
125:    JMP  7,-29(7)	Go to beginning of loop 
102:    JMP  7,23(7)	Jump past loop [backpatch] 
* TOFF inc: -11
* TOFF inc: -10
* END LOOP 
* EXPRESSION 
* CALL swap
126:     ST  1,-10(1)	Store fp in ghost frame for swap
* TOFF dec room for fp: -11
* TOFF dec room for return ptr: -12
* Param 1
127:     LD  3,-2(1)	Load address of base of array a
128:     ST  3,-12(1)	Push parameter 
* TOFF parm dec: -13
* Param 2
129:     LD  3,-3(1)	Load variable i
130:     ST  3,-13(1)	Push parameter 
* TOFF parm dec: -14
* Param 3
131:     LD  3,-6(1)	Load variable minloc
132:     ST  3,-14(1)	Push parameter 
* TOFF parm dec: -15
* Param end swap
133:    LDA  1,-10(1)	Ghost frame becomes new active frame 
134:    LDA  3,1(7)	Return address in ac 
135:    JMP  7,-97(7)	CALL swap
136:    LDA  3,0(2)	Save the result in ac 
* Call end swap
* TOFF set before ghost frame: -10
* TOFF set recover: -8
* END COMPOUND 
* Bottom of loop increment and jump 
137:     LD  3,-3(1)	Load index 
138:     LD  5,-5(1)	Load step 
139:    ADD  3,3,5	increment 
140:     ST  3,-3(1)	store back to index 
141:    JMP  7,-64(7)	Go to beginning of loop 
 83:    JMP  7,58(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
142:    LDC  2,0(6)	Set return value to 0 
143:     LD  3,-1(1)	Load return address 
144:     LD  1,0(1)	Adjust fp 
145:    JMP  7,0(3)	Return 
* END FUNCTION sort
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION print
* TOFF set beginning of frame: -3
146:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
147:    LDC  3,0(6)	Load integer constant 
148:     ST  3,-3(1)	save starting value in index variable 
149:     LD  3,-2(1)	Load address of base of array x
150:     LD  3,1(3)	Load array size 
151:     ST  3,-4(1)	save stop value 
152:    LDC  3,1(6)	default increment by 1 
153:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
154:     LD  4,-3(1)	loop index 
155:     LD  5,-4(1)	stop value 
156:     LD  3,-5(1)	step value 
157:    SLT  3,4,5	for loop test: Op < 
158:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
160:     ST  1,-8(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
161:     LD  3,-2(1)	Load address of base of array x
162:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
163:     LD  3,-3(1)	Load variable i
* TOFF inc: -10
164:     LD  4,-10(1)	Pop left into ac1 
165:    SUB  3,4,3	compute location from index 
166:     LD  3,0(3)	Load array element 
167:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end output
168:    LDA  1,-8(1)	Ghost frame becomes new active frame 
169:    LDA  3,1(7)	Return address in ac 
170:    JMP  7,-165(7)	CALL output
171:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -8
* Bottom of loop increment and jump 
172:     LD  3,-3(1)	Load index 
173:     LD  5,-5(1)	Load step 
174:    ADD  3,3,5	increment 
175:     ST  3,-3(1)	store back to index 
176:    JMP  7,-23(7)	Go to beginning of loop 
159:    JMP  7,17(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* EXPRESSION 
* CALL outnl
177:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
178:    LDA  1,-6(1)	Ghost frame becomes new active frame 
179:    LDA  3,1(7)	Return address in ac 
180:    JMP  7,-147(7)	CALL outnl
181:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
182:    LDC  2,0(6)	Set return value to 0 
183:     LD  3,-1(1)	Load return address 
184:     LD  1,0(1)	Adjust fp 
185:    JMP  7,0(3)	Return 
* END FUNCTION print
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
186:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -33
* Init local symbol  x
187:    LDC  3,30(6)	init size of array x
188:     ST  3,-2(1)	save size of array x
* Compound Body 
* FOR 
* TOFF set: -36
* TOFF dec: -37
* TOFF dec: -38
189:    LDC  3,0(6)	Load integer constant 
190:     ST  3,-33(1)	save starting value in index variable 
191:    LDA  3,-3(1)	Load address of base of array x
192:     LD  3,1(3)	Load array size 
193:     ST  3,-34(1)	save stop value 
194:    LDC  3,1(6)	default increment by 1 
195:     ST  3,-35(1)	save step value 
* Test (index var, stop, step) and jump 
196:     LD  4,-33(1)	loop index 
197:     LD  5,-34(1)	stop value 
198:     LD  3,-35(1)	step value 
199:    SLT  3,4,5	for loop test: Op < 
200:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
202:     LD  3,-33(1)	Load variable i
203:     ST  3,-38(1)	Push index 
* TOFF dec: -39
204:     LD  3,-33(1)	Load variable i
205:     ST  3,-39(1)	Push left side 
* TOFF dec: -40
206:    LDC  3,3331(6)	Load integer constant 
* TOFF inc: -39
207:     LD  4,-39(1)	Pop left into ac1 
208:    MUL  3,4,3	Op * 
209:     ST  3,-39(1)	Push left side 
* TOFF dec: -40
210:    LDC  3,571(6)	Load integer constant 
* TOFF inc: -39
211:     LD  4,-39(1)	Pop left into ac1 
212:    MOD  3,4,3	Op % 
* TOFF inc: -38
213:     LD  4,-38(1)	Pop index 
214:    LDA  5,-3(1)	Load address of base of array x
215:    SUB  5,5,4	Compute offset of value 
216:     ST  3,0(5)	Store variable x
* Bottom of loop increment and jump 
217:     LD  3,-33(1)	Load index 
218:     LD  5,-35(1)	Load step 
219:    ADD  3,3,5	increment 
220:     ST  3,-33(1)	store back to index 
221:    JMP  7,-26(7)	Go to beginning of loop 
201:    JMP  7,20(7)	Jump past loop [backpatch] 
* TOFF inc: -37
* TOFF inc: -36
* END LOOP 
* EXPRESSION 
* CALL print
222:     ST  1,-36(1)	Store fp in ghost frame for print
* TOFF dec room for fp: -37
* TOFF dec room for return ptr: -38
* Param 1
223:    LDA  3,-3(1)	Load address of base of array x
224:     ST  3,-38(1)	Push parameter 
* TOFF parm dec: -39
* Param end print
225:    LDA  1,-36(1)	Ghost frame becomes new active frame 
226:    LDA  3,1(7)	Return address in ac 
227:    JMP  7,-82(7)	CALL print
228:    LDA  3,0(2)	Save the result in ac 
* Call end print
* TOFF set before ghost frame: -36
* EXPRESSION 
* CALL sort
229:     ST  1,-36(1)	Store fp in ghost frame for sort
* TOFF dec room for fp: -37
* TOFF dec room for return ptr: -38
* Param 1
230:    LDA  3,-3(1)	Load address of base of array x
231:     ST  3,-38(1)	Push parameter 
* TOFF parm dec: -39
* Param end sort
232:    LDA  1,-36(1)	Ghost frame becomes new active frame 
233:    LDA  3,1(7)	Return address in ac 
234:    JMP  7,-165(7)	CALL sort
235:    LDA  3,0(2)	Save the result in ac 
* Call end sort
* TOFF set before ghost frame: -36
* EXPRESSION 
* CALL print
236:     ST  1,-36(1)	Store fp in ghost frame for print
* TOFF dec room for fp: -37
* TOFF dec room for return ptr: -38
* Param 1
237:    LDA  3,-3(1)	Load address of base of array x
238:     ST  3,-38(1)	Push parameter 
* TOFF parm dec: -39
* Param end print
239:    LDA  1,-36(1)	Ghost frame becomes new active frame 
240:    LDA  3,1(7)	Return address in ac 
241:    JMP  7,-96(7)	CALL print
242:    LDA  3,0(2)	Save the result in ac 
* Call end print
* TOFF set before ghost frame: -36
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
243:    LDC  2,0(6)	Set return value to 0 
244:     LD  3,-1(1)	Load return address 
245:     LD  1,0(1)	Adjust fp 
246:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,246(7)	Jump to init [backpatch] 
* INIT 
247:    LDA  1,0(0)	set first frame at end of globals 
248:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
249:    LDA  3,1(7)	Return address in ac 
250:    JMP  7,-65(7)	Jump to main 
251:   HALT  0,0,0	DONE! 
* END INIT 
