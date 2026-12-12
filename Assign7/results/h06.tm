* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  h06.c-
* Date compiled:  Fri Dec 11 19:45:01 2026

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
* FUNCTION cat
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* RETURN 
 40:     LD  3,-1(1)	Load return address 
 41:     LD  1,0(1)	Adjust fp 
 42:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 43:    LDC  2,0(6)	Set return value to 0 
 44:     LD  3,-1(1)	Load return address 
 45:     LD  1,0(1)	Adjust fp 
 46:    JMP  7,0(3)	Return 
* END FUNCTION cat
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 47:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -22
* Init local symbol  x
 48:    LDC  3,18(6)	init size of array x
 49:     ST  3,-2(1)	save size of array x
* Compound Body 
* EXPRESSION 
 50:    LDC  3,12(6)	Load integer constant 
 51:     ST  3,-21(1)	Store variable y
* EXPRESSION 
* CALL cat
 52:     ST  1,-22(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -23
* TOFF dec room for return ptr: -24
* Param 1
 53:    LDA  3,-3(1)	Load address of base of array x
 54:     ST  3,-24(1)	Push parameter 
* TOFF parm dec: -25
* Param 2
 55:     LD  3,-21(1)	Load variable y
 56:     ST  3,-25(1)	Push parameter 
* TOFF parm dec: -26
* Param end cat
 57:    LDA  1,-22(1)	Ghost frame becomes new active frame 
 58:    LDA  3,1(7)	Return address in ac 
 59:    JMP  7,-21(7)	CALL cat
 60:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -22
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 61:    LDC  2,0(6)	Set return value to 0 
 62:     LD  3,-1(1)	Load return address 
 63:     LD  1,0(1)	Adjust fp 
 64:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,64(7)	Jump to init [backpatch] 
* INIT 
 65:    LDA  1,0(0)	set first frame at end of globals 
 66:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 67:    LDA  3,1(7)	Return address in ac 
 68:    JMP  7,-22(7)	Jump to main 
 69:   HALT  0,0,0	DONE! 
* END INIT 
