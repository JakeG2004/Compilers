* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  examplearray2.c-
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
* FUNCTION dog
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 40:    LDC  3,10(6)	Load integer constant 
 41:     ST  3,-3(1)	Push index 
* TOFF dec: -4
 42:    LDC  3,333(6)	Load integer constant 
* TOFF inc: -3
 43:     LD  4,-3(1)	Pop index 
 44:     LD  5,-2(1)	Load address of base of array x
 45:    SUB  5,5,4	Compute offset of value 
 46:     ST  3,0(5)	Store variable x
* EXPRESSION 
 47:    LDC  3,11(6)	Load integer constant 
 48:     ST  3,-3(1)	Push index 
* TOFF dec: -4
 49:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -3
 50:     LD  4,-3(1)	Pop index 
 51:    LDA  5,-1(0)	Load address of base of array w
 52:    SUB  5,5,4	Compute offset of value 
 53:     ST  3,0(5)	Store variable w
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 54:    LDC  2,0(6)	Set return value to 0 
 55:     LD  3,-1(1)	Load return address 
 56:     LD  1,0(1)	Adjust fp 
 57:    JMP  7,0(3)	Return 
* END FUNCTION dog
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 58:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -23
* Init local symbol  y
 59:    LDC  3,20(6)	init size of array y
 60:     ST  3,-2(1)	save size of array y
* Compound Body 
* EXPRESSION 
* CALL dog
 61:     ST  1,-23(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -24
* TOFF dec room for return ptr: -25
* Param 1
 62:    LDA  3,-3(1)	Load address of base of array y
 63:     ST  3,-25(1)	Push parameter 
* TOFF parm dec: -26
* Param end dog
 64:    LDA  1,-23(1)	Ghost frame becomes new active frame 
 65:    LDA  3,1(7)	Return address in ac 
 66:    JMP  7,-28(7)	CALL dog
 67:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -23
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 68:    LDC  2,0(6)	Set return value to 0 
 69:     LD  3,-1(1)	Load return address 
 70:     LD  1,0(1)	Adjust fp 
 71:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,71(7)	Jump to init [backpatch] 
* INIT 
 72:    LDA  1,-34(0)	set first frame at end of globals 
 73:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  w
 74:    LDC  3,33(6)	load size of array w
 75:     ST  3,0(0)	save size of array w
* END INIT GLOBALS AND STATICS 
 76:    LDA  3,1(7)	Return address in ac 
 77:    JMP  7,-20(7)	Jump to main 
 78:   HALT  0,0,0	DONE! 
* END INIT 
