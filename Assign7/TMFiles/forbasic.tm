* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  forbasic.c-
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
* TOFF set begin temp space: -14
* Init local symbol  j
 40:    LDC  3,10(6)	init size of array j
 41:     ST  3,-3(1)	save size of array j
* Compound Body 
* EXPRESSION 
 42:    LDC  3,0(6)	Load integer constant 
 43:     ST  3,-2(1)	Store variable i
* WHILE 
 44:     LD  3,-2(1)	Load variable i
 45:     ST  3,-14(1)	Push left side 
* TOFF dec: -15
 46:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -14
 47:     LD  4,-14(1)	Pop left into ac1 
 48:    TLT  3,4,3	Op < 
 49:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
* CALL output
 51:     ST  1,-14(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param 1
 52:     LD  3,-2(1)	load lhs variable i
 53:    LDA  3,1(3)	increment value of i
 54:     ST  3,-2(1)	Store variable i
 55:     ST  3,-16(1)	Push parameter 
* TOFF parm dec: -17
* Param end output
 56:    LDA  1,-14(1)	Ghost frame becomes new active frame 
 57:    LDA  3,1(7)	Return address in ac 
 58:    JMP  7,-53(7)	CALL output
 59:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -14
 60:    JMP  7,-17(7)	go to beginning of loop 
 50:    JMP  7,10(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL outnl
 61:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
 62:    LDA  1,-14(1)	Ghost frame becomes new active frame 
 63:    LDA  3,1(7)	Return address in ac 
 64:    JMP  7,-31(7)	CALL outnl
 65:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* FOR 
* TOFF set: -17
* TOFF dec: -18
* TOFF dec: -19
 66:    LDC  3,111(6)	Load integer constant 
 67:     ST  3,-14(1)	save starting value in index variable 
 68:    LDC  3,999(6)	Load integer constant 
 69:     ST  3,-15(1)	save stop value 
 70:    LDC  3,222(6)	Load integer constant 
 71:     ST  3,-16(1)	save step value 
* Test (index var, stop, step) and jump 
 72:     LD  4,-14(1)	loop index 
 73:     LD  5,-15(1)	stop value 
 74:     LD  3,-16(1)	step value 
 75:    SLT  3,4,5	for loop test: Op < 
 76:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
 78:     ST  1,-19(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -20
* TOFF dec room for return ptr: -21
* Param 1
 79:     LD  3,-14(1)	Load variable i
 80:     ST  3,-21(1)	Push parameter 
* TOFF parm dec: -22
* Param end output
 81:    LDA  1,-19(1)	Ghost frame becomes new active frame 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-78(7)	CALL output
 84:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -19
* Bottom of loop increment and jump 
 85:     LD  3,-14(1)	Load index 
 86:     LD  5,-16(1)	Load step 
 87:    ADD  3,3,5	increment 
 88:     ST  3,-14(1)	store back to index 
 89:    JMP  7,-18(7)	Go to beginning of loop 
 77:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -18
* TOFF inc: -17
* END LOOP 
* EXPRESSION 
* CALL outnl
 90:     ST  1,-17(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -18
* TOFF dec room for return ptr: -19
* Param end outnl
 91:    LDA  1,-17(1)	Ghost frame becomes new active frame 
 92:    LDA  3,1(7)	Return address in ac 
 93:    JMP  7,-60(7)	CALL outnl
 94:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -17
* FOR 
* TOFF set: -17
* TOFF dec: -18
* TOFF dec: -19
 95:    LDC  3,0(6)	Load integer constant 
 96:     ST  3,-14(1)	save starting value in index variable 
 97:    LDA  3,-4(1)	Load address of base of array j
 98:     LD  3,1(3)	Load array size 
 99:     ST  3,-15(1)	save stop value 
100:    LDC  3,1(6)	default increment by 1 
101:     ST  3,-16(1)	save step value 
* Test (index var, stop, step) and jump 
102:     LD  4,-14(1)	loop index 
103:     LD  5,-15(1)	stop value 
104:     LD  3,-16(1)	step value 
105:    SLT  3,4,5	for loop test: Op < 
106:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
108:     ST  1,-19(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -20
* TOFF dec room for return ptr: -21
* Param 1
109:     LD  3,-14(1)	Load variable i
110:     ST  3,-21(1)	Push parameter 
* TOFF parm dec: -22
* Param end output
111:    LDA  1,-19(1)	Ghost frame becomes new active frame 
112:    LDA  3,1(7)	Return address in ac 
113:    JMP  7,-108(7)	CALL output
114:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -19
* Bottom of loop increment and jump 
115:     LD  3,-14(1)	Load index 
116:     LD  5,-16(1)	Load step 
117:    ADD  3,3,5	increment 
118:     ST  3,-14(1)	store back to index 
119:    JMP  7,-18(7)	Go to beginning of loop 
107:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -18
* TOFF inc: -17
* END LOOP 
* EXPRESSION 
* CALL outnl
120:     ST  1,-17(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -18
* TOFF dec room for return ptr: -19
* Param end outnl
121:    LDA  1,-17(1)	Ghost frame becomes new active frame 
122:    LDA  3,1(7)	Return address in ac 
123:    JMP  7,-90(7)	CALL outnl
124:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -17
* FOR 
* TOFF set: -17
* TOFF dec: -18
* TOFF dec: -19
125:    LDA  3,-4(1)	Load address of base of array j
126:     LD  3,1(3)	Load array size 
127:     ST  3,-14(1)	save starting value in index variable 
128:    LDC  3,0(6)	Load integer constant 
129:     ST  3,-15(1)	save stop value 
130:    LDC  3,1(6)	Load integer constant 
131:    NEG  3,3,3	Op unary - 
132:     ST  3,-16(1)	save step value 
* Test (index var, stop, step) and jump 
133:     LD  4,-14(1)	loop index 
134:     LD  5,-15(1)	stop value 
135:     LD  3,-16(1)	step value 
136:    SLT  3,4,5	for loop test: Op < 
137:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
139:     ST  1,-19(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -20
* TOFF dec room for return ptr: -21
* Param 1
140:     LD  3,-14(1)	Load variable i
141:     ST  3,-21(1)	Push parameter 
* TOFF parm dec: -22
* Param end output
142:    LDA  1,-19(1)	Ghost frame becomes new active frame 
143:    LDA  3,1(7)	Return address in ac 
144:    JMP  7,-139(7)	CALL output
145:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -19
* Bottom of loop increment and jump 
146:     LD  3,-14(1)	Load index 
147:     LD  5,-16(1)	Load step 
148:    ADD  3,3,5	increment 
149:     ST  3,-14(1)	store back to index 
150:    JMP  7,-18(7)	Go to beginning of loop 
138:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -18
* TOFF inc: -17
* END LOOP 
* EXPRESSION 
* CALL outnl
151:     ST  1,-17(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -18
* TOFF dec room for return ptr: -19
* Param end outnl
152:    LDA  1,-17(1)	Ghost frame becomes new active frame 
153:    LDA  3,1(7)	Return address in ac 
154:    JMP  7,-121(7)	CALL outnl
155:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -17
* FOR 
* TOFF set: -17
* TOFF dec: -18
* TOFF dec: -19
156:    LDC  3,0(6)	Load integer constant 
157:     ST  3,-14(1)	save starting value in index variable 
158:    LDC  3,0(6)	Load integer constant 
159:     ST  3,-15(1)	save stop value 
160:    LDC  3,1(6)	default increment by 1 
161:     ST  3,-16(1)	save step value 
* Test (index var, stop, step) and jump 
162:     LD  4,-14(1)	loop index 
163:     LD  5,-15(1)	stop value 
164:     LD  3,-16(1)	step value 
165:    SLT  3,4,5	for loop test: Op < 
166:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
168:     ST  1,-19(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -20
* TOFF dec room for return ptr: -21
* Param 1
169:     LD  3,-14(1)	Load variable i
170:     ST  3,-21(1)	Push parameter 
* TOFF parm dec: -22
* Param end output
171:    LDA  1,-19(1)	Ghost frame becomes new active frame 
172:    LDA  3,1(7)	Return address in ac 
173:    JMP  7,-168(7)	CALL output
174:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -19
* Bottom of loop increment and jump 
175:     LD  3,-14(1)	Load index 
176:     LD  5,-16(1)	Load step 
177:    ADD  3,3,5	increment 
178:     ST  3,-14(1)	store back to index 
179:    JMP  7,-18(7)	Go to beginning of loop 
167:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -18
* TOFF inc: -17
* END LOOP 
* EXPRESSION 
* CALL outnl
180:     ST  1,-17(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -18
* TOFF dec room for return ptr: -19
* Param end outnl
181:    LDA  1,-17(1)	Ghost frame becomes new active frame 
182:    LDA  3,1(7)	Return address in ac 
183:    JMP  7,-150(7)	CALL outnl
184:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -17
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
185:    LDC  2,0(6)	Set return value to 0 
186:     LD  3,-1(1)	Load return address 
187:     LD  1,0(1)	Adjust fp 
188:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,188(7)	Jump to init [backpatch] 
* INIT 
189:    LDA  1,0(0)	set first frame at end of globals 
190:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
191:    LDA  3,1(7)	Return address in ac 
192:    JMP  7,-154(7)	Jump to main 
193:   HALT  0,0,0	DONE! 
* END INIT 
