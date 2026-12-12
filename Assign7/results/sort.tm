* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  sort.c-
* Date compiled:  Fri Dec 11 19:45:03 2026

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
* FUNCTION minloc
* TOFF set beginning of frame: -5
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -8
* Compound Body 
* EXPRESSION 
 40:     LD  3,-3(1)	Load variable low
 41:     ST  3,-7(1)	Store variable k
* EXPRESSION 
 42:     LD  3,-2(1)	Load address of base of array a
 43:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 44:     LD  3,-3(1)	Load variable low
* TOFF inc: -8
 45:     LD  4,-8(1)	Pop left into ac1 
 46:    SUB  3,4,3	compute location from index 
 47:     LD  3,0(3)	Load array element 
 48:     ST  3,-6(1)	Store variable x
* EXPRESSION 
 49:     LD  3,-3(1)	Load variable low
 50:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 51:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -8
 52:     LD  4,-8(1)	Pop left into ac1 
 53:    ADD  3,4,3	Op + 
 54:     ST  3,-5(1)	Store variable i
* RETURN 
 55:     LD  3,-7(1)	Load variable k
 56:    LDA  2,0(3)	Copy result to return register 
 57:     LD  3,-1(1)	Load return address 
 58:     LD  1,0(1)	Adjust fp 
 59:    JMP  7,0(3)	Return 
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
 60:    LDC  2,0(6)	Set return value to 0 
 61:     LD  3,-1(1)	Load return address 
 62:     LD  1,0(1)	Adjust fp 
 63:    JMP  7,0(3)	Return 
* END FUNCTION minloc
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION sort
* TOFF set beginning of frame: -5
 64:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -7
* Compound Body 
* EXPRESSION 
 65:     LD  3,-3(1)	Load variable low
 66:     ST  3,-5(1)	Store variable i
* TOFF set recover: -5
* END COMPOUND 
* Add standard closing in case there is no return statement 
 67:    LDC  2,0(6)	Set return value to 0 
 68:     LD  3,-1(1)	Load return address 
 69:     LD  1,0(1)	Adjust fp 
 70:    JMP  7,0(3)	Return 
* END FUNCTION sort
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 71:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 72:    LDC  3,0(6)	Load integer constant 
 73:     ST  3,-2(1)	Store variable i
* EXPRESSION 
* CALL sort
 74:     ST  1,-3(1)	Store fp in ghost frame for sort
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 75:    LDA  3,-1(0)	Load address of base of array x
 76:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param 2
 77:    LDC  3,0(6)	Load integer constant 
 78:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param 3
 79:    LDC  3,10(6)	Load integer constant 
 80:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end sort
 81:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-20(7)	CALL sort
 84:    LDA  3,0(2)	Save the result in ac 
* Call end sort
* TOFF set before ghost frame: -3
* EXPRESSION 
 85:    LDC  3,0(6)	Load integer constant 
 86:     ST  3,-2(1)	Store variable i
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 87:    LDC  2,0(6)	Set return value to 0 
 88:     LD  3,-1(1)	Load return address 
 89:     LD  1,0(1)	Adjust fp 
 90:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,90(7)	Jump to init [backpatch] 
* INIT 
 91:    LDA  1,-11(0)	set first frame at end of globals 
 92:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  x
 93:    LDC  3,10(6)	load size of array x
 94:     ST  3,0(0)	save size of array x
* END INIT GLOBALS AND STATICS 
 95:    LDA  3,1(7)	Return address in ac 
 96:    JMP  7,-26(7)	Jump to main 
 97:   HALT  0,0,0	DONE! 
* END INIT 
