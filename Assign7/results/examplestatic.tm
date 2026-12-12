* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  examplestatic.c-
* Date compiled:  Fri Dec 11 19:45:00 2026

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
* TOFF set begin temp space: -37
* Init local symbol  la
 40:    LDC  3,33(6)	init size of array la
 41:     ST  3,-3(1)	save size of array la
* Compound Body 
* EXPRESSION 
 42:     LD  3,0(0)	Load variable g
* EXPRESSION 
 43:    LDA  3,-2(0)	Load address of base of array ga
 44:     ST  3,-37(1)	Push left side 
* TOFF dec: -38
 45:    LDC  3,11(6)	Load integer constant 
* TOFF inc: -37
 46:     LD  4,-37(1)	Pop left into ac1 
 47:    SUB  3,4,3	compute location from index 
 48:     LD  3,0(3)	Load array element 
* EXPRESSION 
 49:     LD  3,-13(0)	Load variable s
* EXPRESSION 
 50:    LDA  3,-15(0)	Load address of base of array sa
 51:     ST  3,-37(1)	Push left side 
* TOFF dec: -38
 52:    LDC  3,12(6)	Load integer constant 
* TOFF inc: -37
 53:     LD  4,-37(1)	Pop left into ac1 
 54:    SUB  3,4,3	compute location from index 
 55:     LD  3,0(3)	Load array element 
* EXPRESSION 
 56:     LD  3,-2(1)	Load variable l
* EXPRESSION 
 57:    LDA  3,-4(1)	Load address of base of array la
 58:     ST  3,-37(1)	Push left side 
* TOFF dec: -38
 59:    LDC  3,13(6)	Load integer constant 
* TOFF inc: -37
 60:     LD  4,-37(1)	Pop left into ac1 
 61:    SUB  3,4,3	compute location from index 
 62:     LD  3,0(3)	Load array element 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 63:    LDC  2,0(6)	Set return value to 0 
 64:     LD  3,-1(1)	Load return address 
 65:     LD  1,0(1)	Adjust fp 
 66:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,66(7)	Jump to init [backpatch] 
* INIT 
 67:    LDA  1,-37(0)	set first frame at end of globals 
 68:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  ga
 69:    LDC  3,11(6)	load size of array ga
 70:     ST  3,-1(0)	save size of array ga
* Init global array symbol  sa-main
 71:    LDC  3,22(6)	load size of array sa
 72:     ST  3,-14(0)	save size of array sa
* END INIT GLOBALS AND STATICS 
 73:    LDA  3,1(7)	Return address in ac 
 74:    JMP  7,-36(7)	Jump to main 
 75:   HALT  0,0,0	DONE! 
* END INIT 
