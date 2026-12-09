* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  newloop.c-
* Date compiled:  Tue Dec  8 20:25:47 2026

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
* WHILE 
100:    LDC  3,1(6)	Load Boolean constant 
101:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL output
103:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
104:     LD  3,-2(1)	Load variable j
105:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
106:    LDA  1,-3(1)	Ghost frame becomes new active frame 
107:    LDA  3,1(7)	Return address in ac 
108:    JMP  7,-103(7)	CALL output
109:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
110:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
111:    LDA  1,-3(1)	Ghost frame becomes new active frame 
112:    LDA  3,1(7)	Return address in ac 
113:    JMP  7,-80(7)	CALL outnl
114:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* EXPRESSION 
115:     LD  3,-2(1)	load lhs variable j
116:    LDA  3,1(3)	increment value of j
117:     ST  3,-2(1)	Store variable j
* IF 
118:     LD  3,-2(1)	Load variable j
119:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
120:    LDC  3,115(6)	Load integer constant 
* TOFF inc: -3
121:     LD  4,-3(1)	Pop left into ac1 
122:    TGT  3,4,3	Op > 
* THEN 
* BREAK 
124:    JMP  7,-23(7)	break 
123:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
* TOFF set recover: -6
* END COMPOUND 
125:    JMP  7,-26(7)	go to beginning of loop 
102:    JMP  7,23(7)	Jump past loop [backpatch] 
* END WHILE 
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
126:    LDC  3,0(6)	Load integer constant 
127:     ST  3,-3(1)	save starting value in index variable 
128:    LDC  3,3(6)	Load integer constant 
129:     ST  3,-4(1)	save stop value 
130:    LDC  3,1(6)	default increment by 1 
131:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
132:     LD  4,-3(1)	loop index 
133:     LD  5,-4(1)	stop value 
134:     LD  3,-5(1)	step value 
135:    SLT  3,4,5	for loop test: Op < 
136:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
* CALL output
138:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
139:     LD  3,-3(1)	Load variable i
140:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
141:    LDA  1,-6(1)	Ghost frame becomes new active frame 
142:    LDA  3,1(7)	Return address in ac 
143:    JMP  7,-138(7)	CALL output
144:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* FOR 
* TOFF set: -9
* TOFF dec: -10
* TOFF dec: -11
145:    LDC  3,0(6)	Load integer constant 
146:     ST  3,-6(1)	save starting value in index variable 
147:    LDC  3,4(6)	Load integer constant 
148:     ST  3,-7(1)	save stop value 
149:    LDC  3,1(6)	default increment by 1 
150:     ST  3,-8(1)	save step value 
* Test (index var, stop, step) and jump 
151:     LD  4,-6(1)	loop index 
152:     LD  5,-7(1)	stop value 
153:     LD  3,-8(1)	step value 
154:    SLT  3,4,5	for loop test: Op < 
155:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* EXPRESSION 
* CALL output
157:     ST  1,-11(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -12
* TOFF dec room for return ptr: -13
* Param 1
158:     LD  3,-6(1)	Load variable j
159:     ST  3,-13(1)	Push parameter 
* TOFF parm dec: -14
* Param end output
160:    LDA  1,-11(1)	Ghost frame becomes new active frame 
161:    LDA  3,1(7)	Return address in ac 
162:    JMP  7,-157(7)	CALL output
163:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -11
* Bottom of loop increment and jump 
164:     LD  3,-6(1)	Load index 
165:     LD  5,-8(1)	Load step 
166:    ADD  3,3,5	increment 
167:     ST  3,-6(1)	store back to index 
168:    JMP  7,-18(7)	Go to beginning of loop 
156:    JMP  7,12(7)	Jump past loop [backpatch] 
* TOFF inc: -10
* TOFF inc: -9
* END LOOP 
* EXPRESSION 
* CALL outnl
169:     ST  1,-9(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -10
* TOFF dec room for return ptr: -11
* Param end outnl
170:    LDA  1,-9(1)	Ghost frame becomes new active frame 
171:    LDA  3,1(7)	Return address in ac 
172:    JMP  7,-139(7)	CALL outnl
173:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -9
* TOFF set recover: -8
* END COMPOUND 
* Bottom of loop increment and jump 
174:     LD  3,-3(1)	Load index 
175:     LD  5,-5(1)	Load step 
176:    ADD  3,3,5	increment 
177:     ST  3,-3(1)	store back to index 
178:    JMP  7,-47(7)	Go to beginning of loop 
137:    JMP  7,41(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
179:    LDC  2,0(6)	Set return value to 0 
180:     LD  3,-1(1)	Load return address 
181:     LD  1,0(1)	Adjust fp 
182:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,182(7)	Jump to init [backpatch] 
* INIT 
183:    LDA  1,0(0)	set first frame at end of globals 
184:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
185:    LDA  3,1(7)	Return address in ac 
186:    JMP  7,-148(7)	Jump to main 
187:   HALT  0,0,0	DONE! 
* END INIT 
