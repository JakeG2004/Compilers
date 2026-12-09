* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  assignstaticout.c-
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
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
 80:    LDA  3,-10(0)	Load address of base of array b
 81:    LDA  4,-1(0)	address of lhs a
 82:     LD  5,1(3)	size of rhs 
 83:     LD  6,1(4)	size of lhs 
 84:    ORD  5,6,6	pick smallest size 
 85:   MOVB  4,3,5	array op = 
* EXPRESSION 
 86:    LDA  3,-10(0)	Load address of base of array b
 87:    LDA  4,-15(0)	address of lhs c
 88:     LD  5,1(3)	size of rhs 
 89:     LD  6,1(4)	size of lhs 
 90:    ORD  5,6,6	pick smallest size 
 91:   MOVB  4,3,5	array op = 
* EXPRESSION 
 20:    LIT  "cat"
 92:    LDA  3,-20(0)	Load address of char array 
 93:    LDA  4,-15(0)	address of lhs c
 94:     LD  5,1(3)	size of rhs 
 95:     LD  6,1(4)	size of lhs 
 96:    ORD  5,6,6	pick smallest size 
 97:   MOVB  4,3,5	array op = 
* EXPRESSION 
* CALL outs
 98:     ST  1,-2(1)	Store fp in ghost frame for outs
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 99:    LDA  3,-15(0)	Load address of base of array c
100:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outs
101:    LDA  1,-2(1)	Ghost frame becomes new active frame 
102:    LDA  3,1(7)	Return address in ac 
103:    JMP  7,-65(7)	CALL outs
104:    LDA  3,0(2)	Save the result in ac 
* Call end outs
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
105:    LDC  2,0(6)	Set return value to 0 
106:     LD  3,-1(1)	Load return address 
107:     LD  1,0(1)	Adjust fp 
108:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,108(7)	Jump to init [backpatch] 
* INIT 
109:    LDA  1,-23(0)	set first frame at end of globals 
110:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  a-main
111:    LDC  3,3(6)	load size of array a
112:     ST  3,0(0)	save size of array a
* Init global array symbol  b-main
113:    LDC  3,4(6)	load size of array b
114:     ST  3,-9(0)	save size of array b
* Init global array content b
  5:    LIT  "dogs"
115:    LDA  3,-5(0)	Load address of char array 
116:    LDA  4,-10(0)	address of lhs 
117:     LD  5,1(3)	size of rhs 
118:     LD  6,1(4)	size of lhs 
119:    ORD  5,6,6	pick smallest size 
120:   MOVB  4,3,5	array op = 
* Init global array symbol  c-main
121:    LDC  3,4(6)	load size of array c
122:     ST  3,-14(0)	save size of array c
* END INIT GLOBALS AND STATICS 
123:    LDA  3,1(7)	Return address in ac 
124:    JMP  7,-46(7)	Jump to main 
125:   HALT  0,0,0	DONE! 
* END INIT 
