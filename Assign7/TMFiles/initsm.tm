* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  initsm.c-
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
* TOFF set begin temp space: -3
* Init local symbol  y
 40:    LDC  3,222(6)	Load integer constant 
 41:     ST  3,-2(1)	Store variable y
* Compound Body 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 42:    LDC  2,0(6)	Set return value to 0 
 43:     LD  3,-1(1)	Load return address 
 44:     LD  1,0(1)	Adjust fp 
 45:    JMP  7,0(3)	Return 
* END FUNCTION main
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION fred
* TOFF set beginning of frame: -2
 46:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 47:    LDC  2,0(6)	Set return value to 0 
 48:     LD  3,-1(1)	Load return address 
 49:     LD  1,0(1)	Adjust fp 
 50:    JMP  7,0(3)	Return 
* END FUNCTION fred
  0:    JMP  7,50(7)	Jump to init [backpatch] 
* INIT 
 51:    LDA  1,-5(0)	set first frame at end of globals 
 52:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global symbol  b
 53:    LDC  3,1(6)	Load Boolean constant 
 54:     ST  3,-2(0)	Store variable b
* Init global symbol  c
 55:    LDC  3,90(6)	Load char constant 
 56:     ST  3,-3(0)	Store variable c
* Init global symbol  x
 57:    LDC  3,111(6)	Load integer constant 
 58:     ST  3,0(0)	Store variable x
* Init global symbol  z
 59:    LDC  3,999(6)	Load integer constant 
 60:     ST  3,-4(0)	Store variable z
* Init global symbol  z
 61:    LDC  3,333(6)	Load integer constant 
 62:     ST  3,-1(0)	Store variable z
* END INIT GLOBALS AND STATICS 
 63:    LDA  3,1(7)	Return address in ac 
 64:    JMP  7,-26(7)	Jump to main 
 65:   HALT  0,0,0	DONE! 
* END INIT 
