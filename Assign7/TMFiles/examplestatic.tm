* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  examplestatic.c-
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
* TOFF set begin temp space: -37
* Init local symbol  l
 40:    LDC  3,888(6)	Load integer constant 
 41:     ST  3,-37(1)	Push left side 
* TOFF dec: -38
 42:    LDC  3,999(6)	Load integer constant 
* TOFF inc: -37
 43:     LD  4,-37(1)	Pop left into ac1 
 44:    MUL  3,4,3	Op * 
 45:     ST  3,-2(1)	Store variable l
* Init local symbol  la
 46:    LDC  3,33(6)	init size of array la
 47:     ST  3,-3(1)	save size of array la
* Compound Body 
* EXPRESSION 
 48:     LD  3,0(0)	Load variable g
* EXPRESSION 
 49:    LDA  3,-2(0)	Load address of base of array ga
 50:     ST  3,-37(1)	Push left side 
* TOFF dec: -38
 51:    LDC  3,11(6)	Load integer constant 
* TOFF inc: -37
 52:     LD  4,-37(1)	Pop left into ac1 
 53:    SUB  3,4,3	compute location from index 
 54:     LD  3,0(3)	Load array element 
* EXPRESSION 
 55:     LD  3,-13(0)	Load variable s
* EXPRESSION 
 56:    LDA  3,-15(0)	Load address of base of array sa
 57:     ST  3,-37(1)	Push left side 
* TOFF dec: -38
 58:    LDC  3,12(6)	Load integer constant 
* TOFF inc: -37
 59:     LD  4,-37(1)	Pop left into ac1 
 60:    SUB  3,4,3	compute location from index 
 61:     LD  3,0(3)	Load array element 
* EXPRESSION 
 62:     LD  3,-2(1)	Load variable l
* EXPRESSION 
 63:    LDA  3,-4(1)	Load address of base of array la
 64:     ST  3,-37(1)	Push left side 
* TOFF dec: -38
 65:    LDC  3,13(6)	Load integer constant 
* TOFF inc: -37
 66:     LD  4,-37(1)	Pop left into ac1 
 67:    SUB  3,4,3	compute location from index 
 68:     LD  3,0(3)	Load array element 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 69:    LDC  2,0(6)	Set return value to 0 
 70:     LD  3,-1(1)	Load return address 
 71:     LD  1,0(1)	Adjust fp 
 72:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,72(7)	Jump to init [backpatch] 
* INIT 
 73:    LDA  1,-37(0)	set first frame at end of globals 
 74:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global symbol  g
 75:    LDC  3,444(6)	Load integer constant 
 76:     ST  3,-2(1)	Push left side 
* TOFF dec: -3
 77:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -2
 78:     LD  4,-2(1)	Pop left into ac1 
 79:    ADD  3,4,3	Op + 
 80:     ST  3,0(0)	Store variable g
* Init global array symbol  ga
 81:    LDC  3,11(6)	load size of array ga
 82:     ST  3,-1(0)	save size of array ga
* Init global symbol  s
 83:    LDC  3,666(6)	Load integer constant 
 84:     ST  3,-2(1)	Push left side 
* TOFF dec: -3
 85:    LDC  3,777(6)	Load integer constant 
* TOFF inc: -2
 86:     LD  4,-2(1)	Pop left into ac1 
 87:    MUL  3,4,3	Op * 
 88:     ST  3,-13(0)	Store variable s
* Init global array symbol  sa-main
 89:    LDC  3,22(6)	load size of array sa
 90:     ST  3,-14(0)	save size of array sa
* END INIT GLOBALS AND STATICS 
 91:    LDA  3,1(7)	Return address in ac 
 92:    JMP  7,-54(7)	Jump to main 
 93:   HALT  0,0,0	DONE! 
* END INIT 
