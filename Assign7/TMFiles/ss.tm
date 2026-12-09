* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  ss.c-
* Date compiled:  Tue Dec  8 20:25:48 2026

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
* FUNCTION outputs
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
* EXPRESSION 
* CALL outputc
 53:     ST  1,-8(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -9
* TOFF dec room for return ptr: -10
* Param 1
 54:     LD  3,-2(1)	Load address of base of array c
 55:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
 56:     LD  3,-3(1)	Load variable i
* TOFF inc: -10
 57:     LD  4,-10(1)	Pop left into ac1 
 58:    SUB  3,4,3	compute location from index 
 59:     LD  3,0(3)	Load array element 
 60:     ST  3,-10(1)	Push parameter 
* TOFF parm dec: -11
* Param end outputc
 61:    LDA  1,-8(1)	Ghost frame becomes new active frame 
 62:    LDA  3,1(7)	Return address in ac 
 63:    JMP  7,-36(7)	CALL outputc
 64:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -8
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
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 70:    LDC  2,0(6)	Set return value to 0 
 71:     LD  3,-1(1)	Load return address 
 72:     LD  1,0(1)	Adjust fp 
 73:    JMP  7,0(3)	Return 
* END FUNCTION outputs
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 74:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
* CALL outputs
 75:     ST  1,-2(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
  2:    LIT  "el condor"
 76:    LDA  3,-2(0)	Load address of char array 
 77:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputs
 78:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 79:    LDA  3,1(7)	Return address in ac 
 80:    JMP  7,-42(7)	CALL outputs
 81:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
 82:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
 83:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 84:    LDA  3,1(7)	Return address in ac 
 85:    JMP  7,-52(7)	CALL outnl
 86:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputs
 87:     ST  1,-2(1)	Store fp in ghost frame for outputs
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 12:    LIT  "la campana"
 88:    LDA  3,-12(0)	Load address of char array 
 89:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputs
 90:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 91:    LDA  3,1(7)	Return address in ac 
 92:    JMP  7,-54(7)	CALL outputs
 93:    LDA  3,0(2)	Save the result in ac 
* Call end outputs
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
 94:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
 95:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 96:    LDA  3,1(7)	Return address in ac 
 97:    JMP  7,-64(7)	CALL outnl
 98:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 99:    LDC  2,0(6)	Set return value to 0 
100:     LD  3,-1(1)	Load return address 
101:     LD  1,0(1)	Adjust fp 
102:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,102(7)	Jump to init [backpatch] 
* INIT 
103:    LDA  1,-22(0)	set first frame at end of globals 
104:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
105:    LDA  3,1(7)	Return address in ac 
106:    JMP  7,-33(7)	Jump to main 
107:   HALT  0,0,0	DONE! 
* END INIT 
