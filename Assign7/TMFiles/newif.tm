* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  newif.c-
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
* TOFF set begin temp space: -2
* Compound Body 
* FOR 
* TOFF set: -5
* TOFF dec: -6
* TOFF dec: -7
 40:    LDC  3,0(6)	Load integer constant 
 41:     ST  3,-2(1)	save starting value in index variable 
 42:    LDC  3,7(6)	Load integer constant 
 43:     ST  3,-3(1)	save stop value 
 44:    LDC  3,1(6)	default increment by 1 
 45:     ST  3,-4(1)	save step value 
* Test (index var, stop, step) and jump 
 46:     LD  4,-2(1)	loop index 
 47:     LD  5,-3(1)	stop value 
 48:     LD  3,-4(1)	step value 
 49:    SLT  3,4,5	for loop test: Op < 
 50:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
* CALL output
 52:     ST  1,-5(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 53:     LD  3,-2(1)	Load variable x
 54:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
 55:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 56:    LDA  3,1(7)	Return address in ac 
 57:    JMP  7,-52(7)	CALL output
 58:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* IF 
 59:     LD  3,-2(1)	Load variable x
 60:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 61:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -5
 62:     LD  4,-5(1)	Pop left into ac1 
 63:    TLE  3,4,3	Op <= 
* THEN 
* EXPRESSION 
* CALL outputc
 65:     ST  1,-5(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 66:    LDC  3,65(6)	Load char constant 
 67:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputc
 68:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 69:    LDA  3,1(7)	Return address in ac 
 70:    JMP  7,-43(7)	CALL outputc
 71:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -5
 64:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* IF 
 73:     LD  3,-2(1)	Load variable x
 74:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 75:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -5
 76:     LD  4,-5(1)	Pop left into ac1 
 77:    TLE  3,4,3	Op <= 
* THEN 
* EXPRESSION 
* CALL outputc
 79:     ST  1,-5(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 80:    LDC  3,66(6)	Load char constant 
 81:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputc
 82:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 83:    LDA  3,1(7)	Return address in ac 
 84:    JMP  7,-57(7)	CALL outputc
 85:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -5
 78:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* IF 
 87:     LD  3,-2(1)	Load variable x
 88:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 89:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -5
 90:     LD  4,-5(1)	Pop left into ac1 
 91:    TLE  3,4,3	Op <= 
* THEN 
* EXPRESSION 
* CALL outputc
 93:     ST  1,-5(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 94:    LDC  3,67(6)	Load char constant 
 95:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputc
 96:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 97:    LDA  3,1(7)	Return address in ac 
 98:    JMP  7,-71(7)	CALL outputc
 99:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -5
 92:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* IF 
101:     LD  3,-2(1)	Load variable x
102:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
103:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -5
104:     LD  4,-5(1)	Pop left into ac1 
105:    TLE  3,4,3	Op <= 
* THEN 
* EXPRESSION 
* CALL outputc
107:     ST  1,-5(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
108:    LDC  3,68(6)	Load char constant 
109:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputc
110:    LDA  1,-5(1)	Ghost frame becomes new active frame 
111:    LDA  3,1(7)	Return address in ac 
112:    JMP  7,-85(7)	CALL outputc
113:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -5
106:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
* CALL outputc
115:     ST  1,-5(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
116:    LDC  3,69(6)	Load char constant 
117:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputc
118:    LDA  1,-5(1)	Ghost frame becomes new active frame 
119:    LDA  3,1(7)	Return address in ac 
120:    JMP  7,-93(7)	CALL outputc
121:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -5
114:    JMP  7,7(7)	Jump around the ELSE [backpatch] 
* END IF 
100:    JMP  7,21(7)	Jump around the ELSE [backpatch] 
* END IF 
 86:    JMP  7,35(7)	Jump around the ELSE [backpatch] 
* END IF 
 72:    JMP  7,49(7)	Jump around the ELSE [backpatch] 
* END IF 
* EXPRESSION 
* CALL outnl
122:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
123:    LDA  1,-5(1)	Ghost frame becomes new active frame 
124:    LDA  3,1(7)	Return address in ac 
125:    JMP  7,-92(7)	CALL outnl
126:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* TOFF set recover: -7
* END COMPOUND 
* Bottom of loop increment and jump 
127:     LD  3,-2(1)	Load index 
128:     LD  5,-4(1)	Load step 
129:    ADD  3,3,5	increment 
130:     ST  3,-2(1)	store back to index 
131:    JMP  7,-86(7)	Go to beginning of loop 
 51:    JMP  7,80(7)	Jump past loop [backpatch] 
* TOFF inc: -6
* TOFF inc: -5
* END LOOP 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
132:    LDC  2,0(6)	Set return value to 0 
133:     LD  3,-1(1)	Load return address 
134:     LD  1,0(1)	Adjust fp 
135:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,135(7)	Jump to init [backpatch] 
* INIT 
136:    LDA  1,0(0)	set first frame at end of globals 
137:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
138:    LDA  3,1(7)	Return address in ac 
139:    JMP  7,-101(7)	Jump to main 
140:   HALT  0,0,0	DONE! 
* END INIT 
