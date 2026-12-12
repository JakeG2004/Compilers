* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  forexp.c-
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
 72:     ST  3,-2(1)	Store variable b
* Bottom of loop increment and jump 
 73:     LD  3,-3(1)	Load index 
 74:     LD  5,-5(1)	Load step 
 75:    ADD  3,3,5	increment 
 76:     ST  3,-3(1)	store back to index 
 77:    JMP  7,-32(7)	Go to beginning of loop 
 51:    JMP  7,26(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* EXPRESSION 
* CALL outputb
 78:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 79:     LD  3,-2(1)	Load variable b
 80:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
 81:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-67(7)	CALL outputb
 84:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
 85:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
 86:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 87:    LDA  3,1(7)	Return address in ac 
 88:    JMP  7,-55(7)	CALL outnl
 89:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
 90:    LDC  3,1(6)	Load integer constant 
 91:     ST  3,-3(1)	save starting value in index variable 
 92:    LDC  3,10(6)	Load integer constant 
 93:     ST  3,-4(1)	save stop value 
 94:    LDC  3,1(6)	default increment by 1 
 95:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
 96:     LD  4,-3(1)	loop index 
 97:     LD  5,-4(1)	stop value 
 98:     LD  3,-5(1)	step value 
 99:    SLT  3,4,5	for loop test: Op < 
100:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
* CALL output
102:     ST  1,-6(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
103:     LD  3,-3(1)	Load variable j
104:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end output
105:    LDA  1,-6(1)	Ghost frame becomes new active frame 
106:    LDA  3,1(7)	Return address in ac 
107:    JMP  7,-102(7)	CALL output
108:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -6
* EXPRESSION 
109:    LDC  3,111(6)	Load integer constant 
110:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
111:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -6
112:     LD  4,-6(1)	Pop left into ac1 
113:    MUL  3,4,3	Op * 
114:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
115:    LDC  3,333(6)	Load integer constant 
116:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
117:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -7
118:     LD  4,-7(1)	Pop left into ac1 
119:    MUL  3,4,3	Op * 
* TOFF inc: -6
120:     LD  4,-6(1)	Pop left into ac1 
121:    ADD  3,4,3	Op + 
122:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
123:     LD  3,-3(1)	Load variable j
124:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
125:    LDC  3,55555(6)	Load integer constant 
* TOFF inc: -7
126:     LD  4,-7(1)	Pop left into ac1 
127:    MUL  3,4,3	Op * 
* TOFF inc: -6
128:     LD  4,-6(1)	Pop left into ac1 
129:     ST  3,-2(1)	Store variable b
* EXPRESSION 
* CALL outputb
130:     ST  1,-6(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
131:     LD  3,-2(1)	Load variable b
132:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputb
133:    LDA  1,-6(1)	Ghost frame becomes new active frame 
134:    LDA  3,1(7)	Return address in ac 
135:    JMP  7,-119(7)	CALL outputb
136:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -6
* EXPRESSION 
* CALL outnl
137:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
138:    LDA  1,-6(1)	Ghost frame becomes new active frame 
139:    LDA  3,1(7)	Return address in ac 
140:    JMP  7,-107(7)	CALL outnl
141:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* TOFF set recover: -8
* END COMPOUND 
* Bottom of loop increment and jump 
142:     LD  3,-3(1)	Load index 
143:     LD  5,-5(1)	Load step 
144:    ADD  3,3,5	increment 
145:     ST  3,-3(1)	store back to index 
146:    JMP  7,-51(7)	Go to beginning of loop 
101:    JMP  7,45(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
147:    LDC  2,0(6)	Set return value to 0 
148:     LD  3,-1(1)	Load return address 
149:     LD  1,0(1)	Adjust fp 
150:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,150(7)	Jump to init [backpatch] 
* INIT 
151:    LDA  1,0(0)	set first frame at end of globals 
152:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
153:    LDA  3,1(7)	Return address in ac 
154:    JMP  7,-116(7)	Jump to main 
155:   HALT  0,0,0	DONE! 
* END INIT 
