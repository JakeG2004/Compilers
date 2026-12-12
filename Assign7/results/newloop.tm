* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  newloop.c-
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
* TOFF set begin temp space: -3
* Compound Body 
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
 40:    LDC  3,101(6)	Load integer constant 
 41:     ST  3,-3(1)	save starting value in index variable 
 42:    LDC  3,119(6)	Load integer constant 
 43:     ST  3,-4(1)	save stop value 
 44:    LDC  3,3(6)	Load integer constant 
 45:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
 46:     LD  4,-3(1)	loop index 
 47:     LD  5,-4(1)	stop value 
 48:     LD  3,-5(1)	step value 
 49:    SLT  3,4,5	for loop test: Op < 
 50:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
 52:     ST  1,-8(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
 53:     LD  3,-3(1)	Load variable i
 54:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end output
 55:    LDA  1,-8(1)	Ghost frame becomes new active frame 
 56:    LDA  3,1(7)	Return address in ac 
 57:    JMP  7,-52(7)	CALL output
 58:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -8
* Bottom of loop increment and jump 
 59:     LD  3,-3(1)	Load index 
 60:     LD  5,-5(1)	Load step 
 61:    ADD  3,3,5	increment 
 62:     ST  3,-3(1)	store back to index 
 63:    JMP  7,-18(7)	Go to beginning of loop 
 51:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* EXPRESSION 
* CALL outnl
 64:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
 65:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 66:    LDA  3,1(7)	Return address in ac 
 67:    JMP  7,-34(7)	CALL outnl
 68:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
 69:    LDC  3,0(6)	Load integer constant 
 70:     ST  3,-3(1)	save starting value in index variable 
 71:    LDC  3,10(6)	Load integer constant 
 72:     ST  3,-4(1)	save stop value 
 73:    LDC  3,1(6)	default increment by 1 
 74:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
 75:     LD  4,-3(1)	loop index 
 76:     LD  5,-4(1)	stop value 
 77:     LD  3,-5(1)	step value 
 78:    SLT  3,4,5	for loop test: Op < 
 79:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
 81:     ST  1,-8(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
 82:     LD  3,-3(1)	Load variable i
 83:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end output
 84:    LDA  1,-8(1)	Ghost frame becomes new active frame 
 85:    LDA  3,1(7)	Return address in ac 
 86:    JMP  7,-81(7)	CALL output
 87:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -8
* Bottom of loop increment and jump 
 88:     LD  3,-3(1)	Load index 
 89:     LD  5,-5(1)	Load step 
 90:    ADD  3,3,5	increment 
 91:     ST  3,-3(1)	store back to index 
 92:    JMP  7,-18(7)	Go to beginning of loop 
 80:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* EXPRESSION 
* CALL outnl
 93:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
 94:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 95:    LDA  3,1(7)	Return address in ac 
 96:    JMP  7,-63(7)	CALL outnl
 97:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* EXPRESSION 
 98:    LDC  3,111(6)	Load integer constant 
 99:     ST  3,-2(1)	Store variable j
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
100:    LDC  3,0(6)	Load integer constant 
101:     ST  3,-3(1)	save starting value in index variable 
102:    LDC  3,3(6)	Load integer constant 
103:     ST  3,-4(1)	save stop value 
104:    LDC  3,1(6)	default increment by 1 
105:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
106:     LD  4,-3(1)	loop index 
107:     LD  5,-4(1)	stop value 
108:     LD  3,-5(1)	step value 
109:    SLT  3,4,5	for loop test: Op < 
110:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
* CALL output
112:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
113:     LD  3,-3(1)	Load variable i
114:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
115:    LDA  1,-6(1)	Ghost frame becomes new active frame 
116:    LDA  3,1(7)	Return address in ac 
117:    JMP  7,-112(7)	CALL output
118:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* FOR 
* TOFF set: -9
* TOFF dec: -10
* TOFF dec: -11
119:    LDC  3,0(6)	Load integer constant 
120:     ST  3,-6(1)	save starting value in index variable 
121:    LDC  3,4(6)	Load integer constant 
122:     ST  3,-7(1)	save stop value 
123:    LDC  3,1(6)	default increment by 1 
124:     ST  3,-8(1)	save step value 
* Test (index var, stop, step) and jump 
125:     LD  4,-6(1)	loop index 
126:     LD  5,-7(1)	stop value 
127:     LD  3,-8(1)	step value 
128:    SLT  3,4,5	for loop test: Op < 
129:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
131:     ST  1,-11(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -12
* TOFF dec room for return ptr: -13
* Param 1
132:     LD  3,-6(1)	Load variable j
133:     ST  3,-13(1)	Push parameter 
* TOFF parm dec: -14
* Param end output
134:    LDA  1,-11(1)	Ghost frame becomes new active frame 
135:    LDA  3,1(7)	Return address in ac 
136:    JMP  7,-131(7)	CALL output
137:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -11
* Bottom of loop increment and jump 
138:     LD  3,-6(1)	Load index 
139:     LD  5,-8(1)	Load step 
140:    ADD  3,3,5	increment 
141:     ST  3,-6(1)	store back to index 
142:    JMP  7,-18(7)	Go to beginning of loop 
130:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -10
* TOFF inc: -9
* END LOOP 
* EXPRESSION 
* CALL outnl
143:     ST  1,-9(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param end outnl
144:    LDA  1,-9(1)	Ghost frame becomes new active frame 
145:    LDA  3,1(7)	Return address in ac 
146:    JMP  7,-113(7)	CALL outnl
147:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -9
* TOFF set recover: -8
* END COMPOUND 
* Bottom of loop increment and jump 
148:     LD  3,-3(1)	Load index 
149:     LD  5,-5(1)	Load step 
150:    ADD  3,3,5	increment 
151:     ST  3,-3(1)	store back to index 
152:    JMP  7,-47(7)	Go to beginning of loop 
111:    JMP  7,41(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
153:    LDC  2,0(6)	Set return value to 0 
154:     LD  3,-1(1)	Load return address 
155:     LD  1,0(1)	Adjust fp 
156:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,156(7)	Jump to init [backpatch] 
* INIT 
157:    LDA  1,0(0)	set first frame at end of globals 
158:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
159:    LDA  3,1(7)	Return address in ac 
160:    JMP  7,-122(7)	Jump to main 
161:   HALT  0,0,0	DONE! 
* END INIT 
