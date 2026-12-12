* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  sort2.c-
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
* Bottom of loop increment and jump 
103:     LD  3,-7(1)	Load index 
104:     LD  5,-9(1)	Load step 
105:    ADD  3,3,5	increment 
106:     ST  3,-7(1)	store back to index 
107:    JMP  7,-11(7)	Go to beginning of loop 
102:    JMP  7,5(7)	Jump past loop [backpatch] 
* TOFF inc: -11
* TOFF inc: -10
* END LOOP 
* EXPRESSION 
* CALL swap
108:     ST  1,-10(1)	Store fp in ghost frame for swap
* TOFF dec room for fp: -11
* TOFF dec room for return ptr: -12
* Param 1
109:     LD  3,-2(1)	Load address of base of array a
110:     ST  3,-12(1)	Push parameter 
* TOFF parm dec: -13
* Param 2
111:     LD  3,-3(1)	Load variable i
112:     ST  3,-13(1)	Push parameter 
* TOFF parm dec: -14
* Param 3
113:     LD  3,-6(1)	Load variable minloc
114:     ST  3,-14(1)	Push parameter 
* TOFF parm dec: -15
* Param end swap
115:    LDA  1,-10(1)	Ghost frame becomes new active frame 
116:    LDA  3,1(7)	Return address in ac 
117:    JMP  7,-79(7)	CALL swap
118:    LDA  3,0(2)	Save the result in ac 
* Call end swap
* TOFF set before ghost frame: -10
* TOFF set recover: -8
* END COMPOUND 
* Bottom of loop increment and jump 
119:     LD  3,-3(1)	Load index 
120:     LD  5,-5(1)	Load step 
121:    ADD  3,3,5	increment 
122:     ST  3,-3(1)	store back to index 
123:    JMP  7,-46(7)	Go to beginning of loop 
 83:    JMP  7,40(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
124:    LDC  2,0(6)	Set return value to 0 
125:     LD  3,-1(1)	Load return address 
126:     LD  1,0(1)	Adjust fp 
127:    JMP  7,0(3)	Return 
* END FUNCTION sort
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION print
* TOFF set beginning of frame: -3
128:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
129:    LDC  3,0(6)	Load integer constant 
130:     ST  3,-3(1)	save starting value in index variable 
131:     LD  3,-2(1)	Load address of base of array x
132:     LD  3,1(3)	Load array size 
133:     ST  3,-4(1)	save stop value 
134:    LDC  3,1(6)	default increment by 1 
135:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
136:     LD  4,-3(1)	loop index 
137:     LD  5,-4(1)	stop value 
138:     LD  3,-5(1)	step value 
139:    SLT  3,4,5	for loop test: Op < 
140:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
142:     ST  1,-8(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
143:     LD  3,-2(1)	Load address of base of array x
144:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
145:     LD  3,-3(1)	Load variable i
* TOFF inc: -10
146:     LD  4,-10(1)	Pop left into ac1 
147:    SUB  3,4,3	compute location from index 
148:     LD  3,0(3)	Load array element 
149:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end output
150:    LDA  1,-8(1)	Ghost frame becomes new active frame 
151:    LDA  3,1(7)	Return address in ac 
152:    JMP  7,-147(7)	CALL output
153:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -8
* Bottom of loop increment and jump 
154:     LD  3,-3(1)	Load index 
155:     LD  5,-5(1)	Load step 
156:    ADD  3,3,5	increment 
157:     ST  3,-3(1)	store back to index 
158:    JMP  7,-23(7)	Go to beginning of loop 
141:    JMP  7,17(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* EXPRESSION 
* CALL outnl
159:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
160:    LDA  1,-6(1)	Ghost frame becomes new active frame 
161:    LDA  3,1(7)	Return address in ac 
162:    JMP  7,-129(7)	CALL outnl
163:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
164:    LDC  2,0(6)	Set return value to 0 
165:     LD  3,-1(1)	Load return address 
166:     LD  1,0(1)	Adjust fp 
167:    JMP  7,0(3)	Return 
* END FUNCTION print
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
168:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -33
* Init local symbol  x
169:    LDC  3,30(6)	init size of array x
170:     ST  3,-2(1)	save size of array x
* Compound Body 
* FOR 
* TOFF set: -36
* TOFF dec: -37
* TOFF dec: -38
171:    LDC  3,0(6)	Load integer constant 
172:     ST  3,-33(1)	save starting value in index variable 
173:    LDA  3,-3(1)	Load address of base of array x
174:     LD  3,1(3)	Load array size 
175:     ST  3,-34(1)	save stop value 
176:    LDC  3,1(6)	default increment by 1 
177:     ST  3,-35(1)	save step value 
* Test (index var, stop, step) and jump 
178:     LD  4,-33(1)	loop index 
179:     LD  5,-34(1)	stop value 
180:     LD  3,-35(1)	step value 
181:    SLT  3,4,5	for loop test: Op < 
182:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
184:     LD  3,-33(1)	Load variable i
185:     ST  3,-38(1)	Push index 
* TOFF dec: -39
186:     LD  3,-33(1)	Load variable i
187:     ST  3,-39(1)	Push left side 
* TOFF dec: -40
188:    LDC  3,3331(6)	Load integer constant 
* TOFF inc: -39
189:     LD  4,-39(1)	Pop left into ac1 
190:    MUL  3,4,3	Op * 
191:     ST  3,-39(1)	Push left side 
* TOFF dec: -40
192:    LDC  3,571(6)	Load integer constant 
* TOFF inc: -39
193:     LD  4,-39(1)	Pop left into ac1 
194:    MOD  3,4,3	Op % 
* TOFF inc: -38
195:     LD  4,-38(1)	Pop index 
196:    LDA  5,-3(1)	Load address of base of array x
197:    SUB  5,5,4	Compute offset of value 
198:     ST  3,0(5)	Store variable x
* Bottom of loop increment and jump 
199:     LD  3,-33(1)	Load index 
200:     LD  5,-35(1)	Load step 
201:    ADD  3,3,5	increment 
202:     ST  3,-33(1)	store back to index 
203:    JMP  7,-26(7)	Go to beginning of loop 
183:    JMP  7,20(7)	Jump past loop [backpatch] 
* TOFF inc: -37
* TOFF inc: -36
* END LOOP 
* EXPRESSION 
* CALL print
204:     ST  1,-36(1)	Store fp in ghost frame for print
* TOFF dec room for fp: -37
* TOFF dec room for return ptr: -38
* Param 1
205:    LDA  3,-3(1)	Load address of base of array x
206:     ST  3,-38(1)	Push parameter 
* TOFF parm dec: -39
* Param end print
207:    LDA  1,-36(1)	Ghost frame becomes new active frame 
208:    LDA  3,1(7)	Return address in ac 
209:    JMP  7,-82(7)	CALL print
210:    LDA  3,0(2)	Save the result in ac 
* Call end print
* TOFF set before ghost frame: -36
* EXPRESSION 
* CALL sort
211:     ST  1,-36(1)	Store fp in ghost frame for sort
* TOFF dec room for fp: -37
* TOFF dec room for return ptr: -38
* Param 1
212:    LDA  3,-3(1)	Load address of base of array x
213:     ST  3,-38(1)	Push parameter 
* TOFF parm dec: -39
* Param end sort
214:    LDA  1,-36(1)	Ghost frame becomes new active frame 
215:    LDA  3,1(7)	Return address in ac 
216:    JMP  7,-147(7)	CALL sort
217:    LDA  3,0(2)	Save the result in ac 
* Call end sort
* TOFF set before ghost frame: -36
* EXPRESSION 
* CALL print
218:     ST  1,-36(1)	Store fp in ghost frame for print
* TOFF dec room for fp: -37
* TOFF dec room for return ptr: -38
* Param 1
219:    LDA  3,-3(1)	Load address of base of array x
220:     ST  3,-38(1)	Push parameter 
* TOFF parm dec: -39
* Param end print
221:    LDA  1,-36(1)	Ghost frame becomes new active frame 
222:    LDA  3,1(7)	Return address in ac 
223:    JMP  7,-96(7)	CALL print
224:    LDA  3,0(2)	Save the result in ac 
* Call end print
* TOFF set before ghost frame: -36
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
225:    LDC  2,0(6)	Set return value to 0 
226:     LD  3,-1(1)	Load return address 
227:     LD  1,0(1)	Adjust fp 
228:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,228(7)	Jump to init [backpatch] 
* INIT 
229:    LDA  1,0(0)	set first frame at end of globals 
230:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
231:    LDA  3,1(7)	Return address in ac 
232:    JMP  7,-65(7)	Jump to main 
233:   HALT  0,0,0	DONE! 
* END INIT 
