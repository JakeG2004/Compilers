* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  ptriangle.c-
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
* FUNCTION comb
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* RETURN 
* CALL comb
 40:     ST  1,-4(1)	Store fp in ghost frame for comb
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 41:     LD  3,-2(1)	Load variable a
 42:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 43:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -6
 44:     LD  4,-6(1)	Pop left into ac1 
 45:    SUB  3,4,3	Op - 
 46:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param 2
 47:     LD  3,-3(1)	Load variable b
 48:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 49:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -7
 50:     LD  4,-7(1)	Pop left into ac1 
 51:    SUB  3,4,3	Op - 
 52:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end comb
 53:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 54:    LDA  3,1(7)	Return address in ac 
 55:    JMP  7,-17(7)	CALL comb
 56:    LDA  3,0(2)	Save the result in ac 
* Call end comb
* TOFF set before ghost frame: -4
 57:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
* CALL comb
 58:     ST  1,-5(1)	Store fp in ghost frame for comb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 59:     LD  3,-2(1)	Load variable a
 60:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 61:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -7
 62:     LD  4,-7(1)	Pop left into ac1 
 63:    SUB  3,4,3	Op - 
 64:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param 2
 65:     LD  3,-3(1)	Load variable b
 66:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end comb
 67:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 68:    LDA  3,1(7)	Return address in ac 
 69:    JMP  7,-31(7)	CALL comb
 70:    LDA  3,0(2)	Save the result in ac 
* Call end comb
* TOFF set before ghost frame: -5
* TOFF inc: -4
 71:     LD  4,-4(1)	Pop left into ac1 
 72:    ADD  3,4,3	Op + 
 73:    LDA  2,0(3)	Copy result to return register 
 74:     LD  3,-1(1)	Load return address 
 75:     LD  1,0(1)	Adjust fp 
 76:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 77:    LDC  2,0(6)	Set return value to 0 
 78:     LD  3,-1(1)	Load return address 
 79:     LD  1,0(1)	Adjust fp 
 80:    JMP  7,0(3)	Return 
* END FUNCTION comb
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 81:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 82:    LDC  2,0(6)	Set return value to 0 
 83:     LD  3,-1(1)	Load return address 
 84:     LD  1,0(1)	Adjust fp 
 85:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,85(7)	Jump to init [backpatch] 
* INIT 
 86:    LDA  1,0(0)	set first frame at end of globals 
 87:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 88:    LDA  3,1(7)	Return address in ac 
 89:    JMP  7,-9(7)	Jump to main 
 90:   HALT  0,0,0	DONE! 
* END INIT 
