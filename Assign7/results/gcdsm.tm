* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  gcdsm.c-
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
* FUNCTION gcd
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* Add standard closing in case there is no return statement 
 40:    LDC  2,0(6)	Set return value to 0 
 41:     LD  3,-1(1)	Load return address 
 42:     LD  1,0(1)	Adjust fp 
 43:    JMP  7,0(3)	Return 
* END FUNCTION gcd
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 44:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
* CALL input
 45:     ST  1,-4(1)	Store fp in ghost frame for input
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end input
 46:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 47:    LDA  3,1(7)	Return address in ac 
 48:    JMP  7,-48(7)	CALL input
 49:    LDA  3,0(2)	Save the result in ac 
* Call end input
* TOFF set before ghost frame: -4
 50:     ST  3,-2(1)	Store variable x
* EXPRESSION 
* CALL input
 51:     ST  1,-4(1)	Store fp in ghost frame for input
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end input
 52:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 53:    LDA  3,1(7)	Return address in ac 
 54:    JMP  7,-54(7)	CALL input
 55:    LDA  3,0(2)	Save the result in ac 
* Call end input
* TOFF set before ghost frame: -4
 56:     ST  3,-3(1)	Store variable y
* EXPRESSION 
* CALL output
 57:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
* CALL gcd
 58:     ST  1,-6(1)	Store fp in ghost frame for gcd
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 59:     LD  3,-2(1)	Load variable x
 60:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param 2
 61:     LD  3,-3(1)	Load variable y
 62:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end gcd
 63:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 64:    LDA  3,1(7)	Return address in ac 
 65:    JMP  7,-27(7)	CALL gcd
 66:    LDA  3,0(2)	Save the result in ac 
* Call end gcd
* TOFF set before ghost frame: -6
 67:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 68:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 69:    LDA  3,1(7)	Return address in ac 
 70:    JMP  7,-65(7)	CALL output
 71:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 72:    LDC  2,0(6)	Set return value to 0 
 73:     LD  3,-1(1)	Load return address 
 74:     LD  1,0(1)	Adjust fp 
 75:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,75(7)	Jump to init [backpatch] 
* INIT 
 76:    LDA  1,0(0)	set first frame at end of globals 
 77:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 78:    LDA  3,1(7)	Return address in ac 
 79:    JMP  7,-36(7)	Jump to main 
 80:   HALT  0,0,0	DONE! 
* END INIT 
