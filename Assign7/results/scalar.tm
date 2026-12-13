* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  scalar.c-
* Date compiled:  Sun Dec 13 15:38:30 2026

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
* Init local symbol  x
 40:    LDC  3,444(6)	init size of array x
 41:     ST  3,-3(1)	save size of array x
* Compound Body 
* EXPRESSION 
* CALL output
 42:     ST  1,-448(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -449
* TOFF dec room for return ptr: -450
* Param 1
 43:     LD  3,0(0)	Load variable g
 44:     ST  3,-450(1)	Push parameter 
* TOFF parm dec: -451
* Param end output
 45:    LDA  1,-448(1)	Ghost frame becomes new active frame 
 46:    LDA  3,1(7)	Return address in ac 
 47:    JMP  7,-42(7)	CALL output
 48:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -448
* EXPRESSION 
* CALL output
 49:     ST  1,-448(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -449
* TOFF dec room for return ptr: -450
* Param 1
 50:     LD  3,-2(1)	Load variable l
 51:     ST  3,-450(1)	Push parameter 
* TOFF parm dec: -451
* Param end output
 52:    LDA  1,-448(1)	Ghost frame becomes new active frame 
 53:    LDA  3,1(7)	Return address in ac 
 54:    JMP  7,-49(7)	CALL output
 55:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -448
* EXPRESSION 
* CALL output
 56:     ST  1,-448(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -449
* TOFF dec room for return ptr: -450
* Param 1
 57:     LD  3,-1(0)	Load variable s
 58:     ST  3,-450(1)	Push parameter 
* TOFF parm dec: -451
* Param end output
 59:    LDA  1,-448(1)	Ghost frame becomes new active frame 
 60:    LDA  3,1(7)	Return address in ac 
 61:    JMP  7,-56(7)	CALL output
 62:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -448
* EXPRESSION 
* CALL output
 63:     ST  1,-448(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -449
* TOFF dec room for return ptr: -450
* Param 1
 64:    LDA  3,-4(1)	Load address of base of array x
 65:     LD  3,1(3)	Load array size 
 66:     ST  3,-450(1)	Push parameter 
* TOFF parm dec: -451
* Param end output
 67:    LDA  1,-448(1)	Ghost frame becomes new active frame 
 68:    LDA  3,1(7)	Return address in ac 
 69:    JMP  7,-64(7)	CALL output
 70:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -448
* EXPRESSION 
* CALL outnl
 71:     ST  1,-448(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -449
* TOFF dec room for return ptr: -450
* Param end outnl
 72:    LDA  1,-448(1)	Ghost frame becomes new active frame 
 73:    LDA  3,1(7)	Return address in ac 
 74:    JMP  7,-41(7)	CALL outnl
 75:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -448
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 76:    LDC  2,0(6)	Set return value to 0 
 77:     LD  3,-1(1)	Load return address 
 78:     LD  1,0(1)	Adjust fp 
 79:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,79(7)	Jump to init [backpatch] 
* INIT 
 80:    LDA  1,-2(0)	set first frame at end of globals 
 81:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-45(7)	Jump to main 
 84:   HALT  0,0,0	DONE! 
* END INIT 
