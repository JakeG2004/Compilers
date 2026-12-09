* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  assignlocalout.c-
* Date compiled:  Tue Dec  8 20:25:43 2026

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
* FUNCTION outs
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* FOR 
* TOFF set: -6
* TOFF dec: -7
* TOFF dec: -8
 40:    LDC  3,0(6)	Load integer constant 
 41:     ST  3,-3(1)	save starting value in index variable 
 42:     LD  3,-2(1)	Load address of base of array c
 43:     LD  3,1(3)	Load array size 
 44:     ST  3,-4(1)	save stop value 
 45:    LDC  3,1(6)	default increment by 1 
 46:     ST  3,-5(1)	save step value 
* Test (index var, stop, step) and jump 
 47:     LD  4,-3(1)	loop index 
 48:     LD  5,-4(1)	stop value 
 49:     LD  3,-5(1)	step value 
 50:    SLT  3,4,5	for loop test: Op < 
 51:    JNZ  3,1(7)	Jump to loop body 
* Jump to end of loop for break statements 
* Body of for loop 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
* CALL outputc
 53:     ST  1,-6(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 54:     LD  3,-2(1)	Load address of base of array c
 55:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 56:     LD  3,-3(1)	Load variable i
* TOFF inc: -8
 57:     LD  4,-8(1)	Pop left into ac1 
 58:    SUB  3,4,3	compute location from index 
 59:     LD  3,0(3)	Load array element 
 60:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputc
 61:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 62:    LDA  3,1(7)	Return address in ac 
 63:    JMP  7,-36(7)	CALL outputc
 64:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -6
* TOFF set recover: -8
* END COMPOUND 
* Bottom of loop increment and jump 
 65:     LD  3,-3(1)	Load index 
 66:     LD  5,-5(1)	Load step 
 67:    ADD  3,3,5	increment 
 68:     ST  3,-3(1)	store back to index 
 69:    JMP  7,-23(7)	Go to beginning of loop 
 52:    JMP  7,17(7)	Jump past loop [backpatch] 
* TOFF inc: -7
* TOFF inc: -6
* END LOOP 
* EXPRESSION 
* CALL outnl
 70:     ST  1,-6(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param end outnl
 71:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 72:    LDA  3,1(7)	Return address in ac 
 73:    JMP  7,-40(7)	CALL outnl
 74:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -6
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 75:    LDC  2,0(6)	Set return value to 0 
 76:     LD  3,-1(1)	Load return address 
 77:     LD  1,0(1)	Adjust fp 
 78:    JMP  7,0(3)	Return 
* END FUNCTION outs
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 79:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -16
* Init local symbol  a
 80:    LDC  3,3(6)	init size of array a
 81:     ST  3,-2(1)	save size of array a
* Init local symbol  b
 82:    LDC  3,4(6)	init size of array b
 83:     ST  3,-6(1)	save size of array b
* Init local array content b
  1:    LIT  "dogs"
 84:    LDA  3,-1(0)	Load address of char array 
 85:    LDA  4,-7(1)	address of lhs 
 86:     LD  5,1(3)	size of rhs 
 87:     LD  6,1(4)	size of lhs 
 88:    ORD  5,6,6	pick smallest size 
 89:   MOVB  4,3,5	array op = 
* Init local symbol  c
 90:    LDC  3,4(6)	init size of array c
 91:     ST  3,-11(1)	save size of array c
* Compound Body 
* EXPRESSION 
 92:    LDA  3,-7(1)	Load address of base of array b
 93:    LDA  4,-3(1)	address of lhs a
 94:     LD  5,1(3)	size of rhs 
 95:     LD  6,1(4)	size of lhs 
 96:    ORD  5,6,6	pick smallest size 
 97:   MOVB  4,3,5	array op = 
* EXPRESSION 
 98:    LDA  3,-7(1)	Load address of base of array b
 99:    LDA  4,-12(1)	address of lhs c
100:     LD  5,1(3)	size of rhs 
101:     LD  6,1(4)	size of lhs 
102:    ORD  5,6,6	pick smallest size 
103:   MOVB  4,3,5	array op = 
* EXPRESSION 
  6:    LIT  "cat"
104:    LDA  3,-6(0)	Load address of char array 
105:    LDA  4,-12(1)	address of lhs c
106:     LD  5,1(3)	size of rhs 
107:     LD  6,1(4)	size of lhs 
108:    ORD  5,6,6	pick smallest size 
109:   MOVB  4,3,5	array op = 
* EXPRESSION 
* CALL outs
110:     ST  1,-16(1)	Store fp in ghost frame for outs
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
111:    LDA  3,-12(1)	Load address of base of array c
112:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end outs
113:    LDA  1,-16(1)	Ghost frame becomes new active frame 
114:    LDA  3,1(7)	Return address in ac 
115:    JMP  7,-77(7)	CALL outs
116:    LDA  3,0(2)	Save the result in ac 
* Call end outs
* TOFF set before ghost frame: -16
* EXPRESSION 
* CALL outs
117:     ST  1,-16(1)	Store fp in ghost frame for outs
* TOFF dec room for fp: -17
* TOFF dec room for return ptr: -18
* Param 1
 10:    LIT  "Mi perro es muy grande!"
118:    LDA  3,-10(0)	Load address of char array 
119:     ST  3,-18(1)	Push parameter 
* TOFF parm dec: -19
* Param end outs
120:    LDA  1,-16(1)	Ghost frame becomes new active frame 
121:    LDA  3,1(7)	Return address in ac 
122:    JMP  7,-84(7)	CALL outs
123:    LDA  3,0(2)	Save the result in ac 
* Call end outs
* TOFF set before ghost frame: -16
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
124:    LDC  2,0(6)	Set return value to 0 
125:     LD  3,-1(1)	Load return address 
126:     LD  1,0(1)	Adjust fp 
127:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,127(7)	Jump to init [backpatch] 
* INIT 
128:    LDA  1,-33(0)	set first frame at end of globals 
129:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
130:    LDA  3,1(7)	Return address in ac 
131:    JMP  7,-53(7)	Jump to main 
132:   HALT  0,0,0	DONE! 
* END INIT 
