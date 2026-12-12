* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  control2.c-
* Date compiled:  Fri Dec 11 19:44:59 2026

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
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
 40:    LDC  3,10(6)	Load integer constant 
 41:     ST  3,-2(1)	Store variable x
* EXPRESSION 
 42:    LDC  3,7(6)	Load integer constant 
 43:     ST  3,-3(1)	Store variable y
* EXPRESSION 
* CALL output
 44:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 45:     LD  3,-3(1)	Load variable y
 46:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 47:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 48:    LDA  3,1(7)	Return address in ac 
 49:    JMP  7,-44(7)	CALL output
 50:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
* EXPRESSION 
* CALL outnl
 51:     ST  1,-4(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end outnl
 52:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 53:    LDA  3,1(7)	Return address in ac 
 54:    JMP  7,-21(7)	CALL outnl
 55:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -4
* EXPRESSION 
 56:    LDC  3,1(6)	Load integer constant 
 57:     ST  3,-2(1)	Store variable x
* EXPRESSION 
 58:    LDC  3,1(6)	Load integer constant 
 59:     ST  3,-3(1)	Store variable y
* EXPRESSION 
* CALL output
 60:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 61:     LD  3,-2(1)	Load variable x
 62:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 63:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 64:    LDA  3,1(7)	Return address in ac 
 65:    JMP  7,-60(7)	CALL output
 66:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
* RETURN 
 67:     LD  3,-1(1)	Load return address 
 68:     LD  1,0(1)	Adjust fp 
 69:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 70:    LDC  2,0(6)	Set return value to 0 
 71:     LD  3,-1(1)	Load return address 
 72:     LD  1,0(1)	Adjust fp 
 73:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,73(7)	Jump to init [backpatch] 
* INIT 
 74:    LDA  1,0(0)	set first frame at end of globals 
 75:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 76:    LDA  3,1(7)	Return address in ac 
 77:    JMP  7,-39(7)	Jump to main 
 78:   HALT  0,0,0	DONE! 
* END INIT 
