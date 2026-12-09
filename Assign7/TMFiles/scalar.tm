* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  scalar.c-
* Date compiled:  Tue Dec  8 20:25:48 2026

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
* TOFF set begin temp space: -448
* Init local symbol  l
 40:    LDC  3,222(6)	Load integer constant 
 41:     ST  3,-2(1)	Store variable l
* Init local symbol  x
 42:    LDC  3,444(6)	init size of array x
 43:     ST  3,-3(1)	save size of array x
* Compound Body 
* EXPRESSION 
* CALL output
 44:     ST  1,-448(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -449
* TOFF dec room for return ptr: -450
* Param 1
 45:     LD  3,0(0)	Load variable g
 46:     ST  3,-450(1)	Push parameter 
* TOFF parm dec: -451
* Param end output
 47:    LDA  1,-448(1)	Ghost frame becomes new active frame 
 48:    LDA  3,1(7)	Return address in ac 
 49:    JMP  7,-44(7)	CALL output
 50:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -448
* EXPRESSION 
* CALL output
 51:     ST  1,-448(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -449
* TOFF dec room for return ptr: -450
* Param 1
 52:     LD  3,-2(1)	Load variable l
 53:     ST  3,-450(1)	Push parameter 
* TOFF parm dec: -451
* Param end output
 54:    LDA  1,-448(1)	Ghost frame becomes new active frame 
 55:    LDA  3,1(7)	Return address in ac 
 56:    JMP  7,-51(7)	CALL output
 57:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -448
* EXPRESSION 
* CALL output
 58:     ST  1,-448(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -449
* TOFF dec room for return ptr: -450
* Param 1
 59:     LD  3,-1(0)	Load variable s
 60:     ST  3,-450(1)	Push parameter 
* TOFF parm dec: -451
* Param end output
 61:    LDA  1,-448(1)	Ghost frame becomes new active frame 
 62:    LDA  3,1(7)	Return address in ac 
 63:    JMP  7,-58(7)	CALL output
 64:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -448
* EXPRESSION 
* CALL output
 65:     ST  1,-448(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -449
* TOFF dec room for return ptr: -450
* Param 1
 66:    LDA  3,-4(1)	Load address of base of array x
 67:     LD  3,1(3)	Load array size 
 68:     ST  3,-450(1)	Push parameter 
* TOFF parm dec: -451
* Param end output
 69:    LDA  1,-448(1)	Ghost frame becomes new active frame 
 70:    LDA  3,1(7)	Return address in ac 
 71:    JMP  7,-66(7)	CALL output
 72:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -448
* EXPRESSION 
* CALL outnl
 73:     ST  1,-448(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -449
* TOFF dec room for return ptr: -450
* Param end outnl
 74:    LDA  1,-448(1)	Ghost frame becomes new active frame 
 75:    LDA  3,1(7)	Return address in ac 
 76:    JMP  7,-43(7)	CALL outnl
 77:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -448
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 78:    LDC  2,0(6)	Set return value to 0 
 79:     LD  3,-1(1)	Load return address 
 80:     LD  1,0(1)	Adjust fp 
 81:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,81(7)	Jump to init [backpatch] 
* INIT 
 82:    LDA  1,-2(0)	set first frame at end of globals 
 83:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global symbol  g
 84:    LDC  3,111(6)	Load integer constant 
 85:     ST  3,0(0)	Store variable g
* Init global symbol  s
 86:    LDC  3,333(6)	Load integer constant 
 87:     ST  3,-1(0)	Store variable s
* END INIT GLOBALS AND STATICS 
 88:    LDA  3,1(7)	Return address in ac 
 89:    JMP  7,-51(7)	Jump to main 
 90:   HALT  0,0,0	DONE! 
* END INIT 
