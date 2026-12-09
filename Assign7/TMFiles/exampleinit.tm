* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  exampleinit.c-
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
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 48:    LDC  2,0(6)	Set return value to 0 
 49:     LD  3,-1(1)	Load return address 
 50:     LD  1,0(1)	Adjust fp 
 51:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,51(7)	Jump to init [backpatch] 
* INIT 
 52:    LDA  1,-61(0)	set first frame at end of globals 
 53:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global symbol  g
 54:    LDC  3,444(6)	Load integer constant 
 55:     ST  3,-2(1)	Push left side 
* TOFF dec: -3
 56:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -2
 57:     LD  4,-2(1)	Pop left into ac1 
 58:    ADD  3,4,3	Op + 
 59:     ST  3,0(0)	Store variable g
* Init global array symbol  ga
 60:    LDC  3,11(6)	load size of array ga
 61:     ST  3,-1(0)	save size of array ga
* Init global symbol  s
 62:    LDC  3,666(6)	Load integer constant 
 63:     ST  3,-2(1)	Push left side 
* TOFF dec: -3
 64:    LDC  3,777(6)	Load integer constant 
* TOFF inc: -2
 65:     LD  4,-2(1)	Pop left into ac1 
 66:    MUL  3,4,3	Op * 
 67:     ST  3,-37(0)	Store variable s
* Init global symbol  s1
 68:    LDC  3,666(6)	Load integer constant 
 69:     ST  3,-2(1)	Push left side 
* TOFF dec: -3
 70:    LDC  3,777(6)	Load integer constant 
* TOFF inc: -2
 71:     LD  4,-2(1)	Pop left into ac1 
 72:    MUL  3,4,3	Op * 
 73:     ST  3,-13(0)	Store variable s1
* Init global array symbol  sa-main
 74:    LDC  3,22(6)	load size of array sa
 75:     ST  3,-38(0)	save size of array sa
* Init global array symbol  sa2
 76:    LDC  3,22(6)	load size of array sa2
 77:     ST  3,-14(0)	save size of array sa2
* END INIT GLOBALS AND STATICS 
 78:    LDA  3,1(7)	Return address in ac 
 79:    JMP  7,-41(7)	Jump to main 
 80:   HALT  0,0,0	DONE! 
* END INIT 
