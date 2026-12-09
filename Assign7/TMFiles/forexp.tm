* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  forexp.c-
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
* TOFF set begin temp space: -3
* Compound Body 
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
 40:    LDC  3,1(6)	Load integer constant 
 41:     ST  3,-3(1)	save starting value in index variable 
 42:    LDC  3,10(6)	Load integer constant 
 43:     ST  3,-4(1)	save stop value 
 44:    LDC  3,1(6)	default increment by 1 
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
 52:    LDC  3,111(6)	Load integer constant 
 53:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 54:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -8
 55:     LD  4,-8(1)	Pop left into ac1 
 56:    MUL  3,4,3	Op * 
 57:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 58:    LDC  3,333(6)	Load integer constant 
 59:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
 60:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -9
 61:     LD  4,-9(1)	Pop left into ac1 
 62:    MUL  3,4,3	Op * 
* TOFF inc: -8
 63:     LD  4,-8(1)	Pop left into ac1 
 64:    ADD  3,4,3	Op + 
 65:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 66:     LD  3,-3(1)	Load variable j
 67:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
 68:    LDC  3,55555(6)	Load integer constant 
* TOFF inc: -9
 69:     LD  4,-9(1)	Pop left into ac1 
 70:    MUL  3,4,3	Op * 
* TOFF inc: -8
 71:     LD  4,-8(1)	Pop left into ac1 
 72:    TGT  3,4,3	Op > 
 73:     ST  3,-2(1)	Store variable b
* Bottom of loop increment and jump 
 74:     LD  3,-3(1)	Load index 
 75:     LD  5,-5(1)	Load step 
 76:    ADD  3,3,5	increment 
 77:     ST  3,-3(1)	store back to index 
 78:    JMP  7,-33(7)	Go to beginning of loop 
 51:    JMP  7,27(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* EXPRESSION 
* CALL outputb
 79:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 80:     LD  3,-2(1)	Load variable b
 81:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
 82:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 83:    LDA  3,1(7)	Return address in ac 
 84:    JMP  7,-68(7)	CALL outputb
 85:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
 86:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
 87:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 88:    LDA  3,1(7)	Return address in ac 
 89:    JMP  7,-56(7)	CALL outnl
 90:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
 91:    LDC  3,1(6)	Load integer constant 
 92:     ST  3,-3(1)	save starting value in index variable 
 93:    LDC  3,10(6)	Load integer constant 
 94:     ST  3,-4(1)	save stop value 
 95:    LDC  3,1(6)	default increment by 1 
 96:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
 97:     LD  4,-3(1)	loop index 
 98:     LD  5,-4(1)	stop value 
 99:     LD  3,-5(1)	step value 
100:    SLT  3,4,5	for loop test: Op < 
101:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
* CALL output
103:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
104:     LD  3,-3(1)	Load variable j
105:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
106:    LDA  1,-6(1)	Ghost frame becomes new active frame 
107:    LDA  3,1(7)	Return address in ac 
108:    JMP  7,-103(7)	CALL output
109:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
110:    LDC  3,111(6)	Load integer constant 
111:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
112:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -6
113:     LD  4,-6(1)	Pop left into ac1 
114:    MUL  3,4,3	Op * 
115:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
116:    LDC  3,333(6)	Load integer constant 
117:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
118:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -7
119:     LD  4,-7(1)	Pop left into ac1 
120:    MUL  3,4,3	Op * 
* TOFF inc: -6
121:     LD  4,-6(1)	Pop left into ac1 
122:    ADD  3,4,3	Op + 
123:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
124:     LD  3,-3(1)	Load variable j
125:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
126:    LDC  3,55555(6)	Load integer constant 
* TOFF inc: -7
127:     LD  4,-7(1)	Pop left into ac1 
128:    MUL  3,4,3	Op * 
* TOFF inc: -6
129:     LD  4,-6(1)	Pop left into ac1 
130:    TGT  3,4,3	Op > 
131:     ST  3,-2(1)	Store variable b
* EXPRESSION 
* CALL outputb
132:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
133:     LD  3,-2(1)	Load variable b
134:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
135:    LDA  1,-6(1)	Ghost frame becomes new active frame 
136:    LDA  3,1(7)	Return address in ac 
137:    JMP  7,-121(7)	CALL outputb
138:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
139:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
140:    LDA  1,-6(1)	Ghost frame becomes new active frame 
141:    LDA  3,1(7)	Return address in ac 
142:    JMP  7,-109(7)	CALL outnl
143:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* TOFF set recover: -8
* END COMPOUND 
* Bottom of loop increment and jump 
144:     LD  3,-3(1)	Load index 
145:     LD  5,-5(1)	Load step 
146:    ADD  3,3,5	increment 
147:     ST  3,-3(1)	store back to index 
148:    JMP  7,-52(7)	Go to beginning of loop 
102:    JMP  7,46(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
149:    LDC  2,0(6)	Set return value to 0 
150:     LD  3,-1(1)	Load return address 
151:     LD  1,0(1)	Adjust fp 
152:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,152(7)	Jump to init [backpatch] 
* INIT 
153:    LDA  1,0(0)	set first frame at end of globals 
154:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
155:    LDA  3,1(7)	Return address in ac 
156:    JMP  7,-118(7)	Jump to main 
157:   HALT  0,0,0	DONE! 
* END INIT 
