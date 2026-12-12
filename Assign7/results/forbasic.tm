* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  forbasic.c-
* Date compiled:  Fri Dec 11 19:45:01 2026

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
* EXPRESSION 
* CALL outnl
 44:     ST  1,-14(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -15
* TOFF dec room for return ptr: -16
* Param end outnl
 45:    LDA  1,-14(1)	Ghost frame becomes new active frame 
 46:    LDA  3,1(7)	Return address in ac 
 47:    JMP  7,-14(7)	CALL outnl
 48:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -14
* FOR 
* TOFF set: -17
* TOFF dec: -18
* TOFF dec: -19
 49:    LDC  3,111(6)	Load integer constant 
 50:     ST  3,-14(1)	save starting value in index variable 
 51:    LDC  3,999(6)	Load integer constant 
 52:     ST  3,-15(1)	save stop value 
 53:    LDC  3,222(6)	Load integer constant 
 54:     ST  3,-16(1)	save step value 
* Test (index var, stop, step) and jump 
 55:     LD  4,-14(1)	loop index 
 56:     LD  5,-15(1)	stop value 
 57:     LD  3,-16(1)	step value 
 58:    SLT  3,4,5	for loop test: Op < 
 59:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
 61:     ST  1,-19(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -20
* TOFF dec room for return ptr: -21
* Param 1
 62:     LD  3,-14(1)	Load variable i
 63:     ST  3,-21(1)	Push parameter 
* TOFF parm dec: -22
* Param end output
 64:    LDA  1,-19(1)	Ghost frame becomes new active frame 
 65:    LDA  3,1(7)	Return address in ac 
 66:    JMP  7,-61(7)	CALL output
 67:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -19
* Bottom of loop increment and jump 
 68:     LD  3,-14(1)	Load index 
 69:     LD  5,-16(1)	Load step 
 70:    ADD  3,3,5	increment 
 71:     ST  3,-14(1)	store back to index 
 72:    JMP  7,-18(7)	Go to beginning of loop 
 60:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -18
* TOFF inc: -17
* END LOOP 
* EXPRESSION 
* CALL outnl
 73:     ST  1,-17(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -18
* TOFF dec room for return ptr: -19
* Param end outnl
 74:    LDA  1,-17(1)	Ghost frame becomes new active frame 
 75:    LDA  3,1(7)	Return address in ac 
 76:    JMP  7,-43(7)	CALL outnl
 77:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -17
* FOR 
* TOFF set: -17
* TOFF dec: -18
* TOFF dec: -19
 78:    LDC  3,0(6)	Load integer constant 
 79:     ST  3,-14(1)	save starting value in index variable 
 80:    LDA  3,-4(1)	Load address of base of array j
 81:     LD  3,1(3)	Load array size 
 82:     ST  3,-15(1)	save stop value 
 83:    LDC  3,1(6)	default increment by 1 
 84:     ST  3,-16(1)	save step value 
* Test (index var, stop, step) and jump 
 85:     LD  4,-14(1)	loop index 
 86:     LD  5,-15(1)	stop value 
 87:     LD  3,-16(1)	step value 
 88:    SLT  3,4,5	for loop test: Op < 
 89:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
 91:     ST  1,-19(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -20
* TOFF dec room for return ptr: -21
* Param 1
 92:     LD  3,-14(1)	Load variable i
 93:     ST  3,-21(1)	Push parameter 
* TOFF parm dec: -22
* Param end output
 94:    LDA  1,-19(1)	Ghost frame becomes new active frame 
 95:    LDA  3,1(7)	Return address in ac 
 96:    JMP  7,-91(7)	CALL output
 97:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -19
* Bottom of loop increment and jump 
 98:     LD  3,-14(1)	Load index 
 99:     LD  5,-16(1)	Load step 
100:    ADD  3,3,5	increment 
101:     ST  3,-14(1)	store back to index 
102:    JMP  7,-18(7)	Go to beginning of loop 
 90:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -18
* TOFF inc: -17
* END LOOP 
* EXPRESSION 
* CALL outnl
103:     ST  1,-17(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -18
* TOFF dec room for return ptr: -19
* Param end outnl
104:    LDA  1,-17(1)	Ghost frame becomes new active frame 
105:    LDA  3,1(7)	Return address in ac 
106:    JMP  7,-73(7)	CALL outnl
107:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -17
* FOR 
* TOFF set: -17
* TOFF dec: -18
* TOFF dec: -19
108:    LDA  3,-4(1)	Load address of base of array j
109:     LD  3,1(3)	Load array size 
110:     ST  3,-14(1)	save starting value in index variable 
111:    LDC  3,0(6)	Load integer constant 
112:     ST  3,-15(1)	save stop value 
113:    LDC  3,1(6)	Load integer constant 
114:    NEG  3,3,3	Op unary - 
115:     ST  3,-16(1)	save step value 
* Test (index var, stop, step) and jump 
116:     LD  4,-14(1)	loop index 
117:     LD  5,-15(1)	stop value 
118:     LD  3,-16(1)	step value 
119:    SLT  3,4,5	for loop test: Op < 
120:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
122:     ST  1,-19(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -20
* TOFF dec room for return ptr: -21
* Param 1
123:     LD  3,-14(1)	Load variable i
124:     ST  3,-21(1)	Push parameter 
* TOFF parm dec: -22
* Param end output
125:    LDA  1,-19(1)	Ghost frame becomes new active frame 
126:    LDA  3,1(7)	Return address in ac 
127:    JMP  7,-122(7)	CALL output
128:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -19
* Bottom of loop increment and jump 
129:     LD  3,-14(1)	Load index 
130:     LD  5,-16(1)	Load step 
131:    ADD  3,3,5	increment 
132:     ST  3,-14(1)	store back to index 
133:    JMP  7,-18(7)	Go to beginning of loop 
121:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -18
* TOFF inc: -17
* END LOOP 
* EXPRESSION 
* CALL outnl
134:     ST  1,-17(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -18
* TOFF dec room for return ptr: -19
* Param end outnl
135:    LDA  1,-17(1)	Ghost frame becomes new active frame 
136:    LDA  3,1(7)	Return address in ac 
137:    JMP  7,-104(7)	CALL outnl
138:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -17
* FOR 
* TOFF set: -17
* TOFF dec: -18
* TOFF dec: -19
139:    LDC  3,0(6)	Load integer constant 
140:     ST  3,-14(1)	save starting value in index variable 
141:    LDC  3,0(6)	Load integer constant 
142:     ST  3,-15(1)	save stop value 
143:    LDC  3,1(6)	default increment by 1 
144:     ST  3,-16(1)	save step value 
* Test (index var, stop, step) and jump 
145:     LD  4,-14(1)	loop index 
146:     LD  5,-15(1)	stop value 
147:     LD  3,-16(1)	step value 
148:    SLT  3,4,5	for loop test: Op < 
149:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
151:     ST  1,-19(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -20
* TOFF dec room for return ptr: -21
* Param 1
152:     LD  3,-14(1)	Load variable i
153:     ST  3,-21(1)	Push parameter 
* TOFF parm dec: -22
* Param end output
154:    LDA  1,-19(1)	Ghost frame becomes new active frame 
155:    LDA  3,1(7)	Return address in ac 
156:    JMP  7,-151(7)	CALL output
157:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -19
* Bottom of loop increment and jump 
158:     LD  3,-14(1)	Load index 
159:     LD  5,-16(1)	Load step 
160:    ADD  3,3,5	increment 
161:     ST  3,-14(1)	store back to index 
162:    JMP  7,-18(7)	Go to beginning of loop 
150:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -18
* TOFF inc: -17
* END LOOP 
* EXPRESSION 
* CALL outnl
163:     ST  1,-17(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -18
* TOFF dec room for return ptr: -19
* Param end outnl
164:    LDA  1,-17(1)	Ghost frame becomes new active frame 
165:    LDA  3,1(7)	Return address in ac 
166:    JMP  7,-133(7)	CALL outnl
167:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -17
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
168:    LDC  2,0(6)	Set return value to 0 
169:     LD  3,-1(1)	Load return address 
170:     LD  1,0(1)	Adjust fp 
171:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,171(7)	Jump to init [backpatch] 
* INIT 
172:    LDA  1,0(0)	set first frame at end of globals 
173:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
174:    LDA  3,1(7)	Return address in ac 
175:    JMP  7,-137(7)	Jump to main 
176:   HALT  0,0,0	DONE! 
* END INIT 
