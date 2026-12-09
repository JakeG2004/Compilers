* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  arrayIncDec.c-
* Date compiled:  Tue Dec  8 20:25:43 2026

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
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
 40:    LDC  3,6(6)	Load integer constant 
 41:     ST  3,-2(1)	Push index 
* TOFF dec: -3
 42:    LDC  3,999(6)	Load integer constant 
* TOFF inc: -2
 43:     LD  4,-2(1)	Pop index 
 44:    LDA  5,-2(0)	Load address of base of array gy
 45:    SUB  5,5,4	Compute offset of value 
 46:     ST  3,0(5)	Store variable gy
* EXPRESSION 
 47:    LDC  3,6(6)	Load integer constant 
 48:    LDA  5,-2(0)	Load address of base of array gy
 49:    SUB  5,5,3	Compute offset of value 
 50:     LD  3,0(5)	load lhs variable gy
 51:    LDA  3,1(3)	increment value of gy
 52:     ST  3,0(5)	Store variable gy
* EXPRESSION 
* CALL output
 53:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 54:    LDA  3,-2(0)	Load address of base of array gy
 55:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 56:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -4
 57:     LD  4,-4(1)	Pop left into ac1 
 58:    SUB  3,4,3	compute location from index 
 59:     LD  3,0(3)	Load array element 
 60:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
 61:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 62:    LDA  3,1(7)	Return address in ac 
 63:    JMP  7,-58(7)	CALL output
 64:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
 65:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
 66:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 67:    LDA  3,1(7)	Return address in ac 
 68:    JMP  7,-35(7)	CALL outnl
 69:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
 70:    LDC  3,7(6)	Load integer constant 
 71:     ST  3,-2(1)	Push index 
* TOFF dec: -3
 72:    LDC  3,1000(6)	Load integer constant 
* TOFF inc: -2
 73:     LD  4,-2(1)	Pop index 
 74:    LDA  5,-2(0)	Load address of base of array gy
 75:    SUB  5,5,4	Compute offset of value 
 76:     ST  3,0(5)	Store variable gy
* EXPRESSION 
 77:    LDC  3,7(6)	Load integer constant 
 78:    LDA  5,-2(0)	Load address of base of array gy
 79:    SUB  5,5,3	Compute offset of value 
 80:     LD  3,0(5)	load lhs variable gy
 81:    LDA  3,-1(3)	decrement value of gy
 82:     ST  3,0(5)	Store variable gy
* EXPRESSION 
* CALL output
 83:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 84:    LDA  3,-2(0)	Load address of base of array gy
 85:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 86:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -4
 87:     LD  4,-4(1)	Pop left into ac1 
 88:    SUB  3,4,3	compute location from index 
 89:     LD  3,0(3)	Load array element 
 90:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
 91:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 92:    LDA  3,1(7)	Return address in ac 
 93:    JMP  7,-88(7)	CALL output
 94:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
 95:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
 96:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 97:    LDA  3,1(7)	Return address in ac 
 98:    JMP  7,-65(7)	CALL outnl
 99:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
100:    LDC  2,0(6)	Set return value to 0 
101:     LD  3,-1(1)	Load return address 
102:     LD  1,0(1)	Adjust fp 
103:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,103(7)	Jump to init [backpatch] 
* INIT 
104:    LDA  1,-12(0)	set first frame at end of globals 
105:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  gy
106:    LDC  3,10(6)	load size of array gy
107:     ST  3,-1(0)	save size of array gy
* END INIT GLOBALS AND STATICS 
108:    LDA  3,1(7)	Return address in ac 
109:    JMP  7,-71(7)	Jump to main 
110:   HALT  0,0,0	DONE! 
* END INIT 
