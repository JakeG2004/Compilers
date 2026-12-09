* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  loop.c-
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
 40:    LDC  3,111(6)	Load integer constant 
 41:     ST  3,-2(1)	save starting value in index variable 
 42:    LDC  3,222(6)	Load integer constant 
 43:     ST  3,-3(1)	save stop value 
 44:    LDC  3,3(6)	Load integer constant 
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
 53:     LD  3,-2(1)	Load variable i
 54:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end output
 55:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 56:    LDA  3,1(7)	Return address in ac 
 57:    JMP  7,-52(7)	CALL output
 58:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -5
* BREAK 
 59:    JMP  7,-9(7)	break 
* EXPRESSION 
 60:    LDC  3,555(6)	Load integer constant 
* TOFF set recover: -7
* END COMPOUND 
* Bottom of loop increment and jump 
 61:     LD  3,-2(1)	Load index 
 62:     LD  5,-4(1)	Load step 
 63:    ADD  3,3,5	increment 
 64:     ST  3,-2(1)	store back to index 
 65:    JMP  7,-20(7)	Go to beginning of loop 
 51:    JMP  7,14(7)	Jump past loop [backpatch] 
* TOFF inc: -6
* TOFF inc: -5
* END LOOP 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 66:    LDC  2,0(6)	Set return value to 0 
 67:     LD  3,-1(1)	Load return address 
 68:     LD  1,0(1)	Adjust fp 
 69:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,69(7)	Jump to init [backpatch] 
* INIT 
 70:    LDA  1,0(0)	set first frame at end of globals 
 71:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 72:    LDA  3,1(7)	Return address in ac 
 73:    JMP  7,-35(7)	Jump to main 
 74:   HALT  0,0,0	DONE! 
* END INIT 
