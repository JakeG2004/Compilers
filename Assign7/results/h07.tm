* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  h07.c-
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
* FUNCTION fib
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL output
 40:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 41:     LD  3,-2(1)	Load variable x
 42:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
 43:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 44:    LDA  3,1(7)	Return address in ac 
 45:    JMP  7,-40(7)	CALL output
 46:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
 47:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
 48:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 49:    LDA  3,1(7)	Return address in ac 
 50:    JMP  7,-17(7)	CALL outnl
 51:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* RETURN 
* CALL fib
 52:     ST  1,-3(1)	Store fp in ghost frame for fib
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 53:     LD  3,-2(1)	Load variable x
 54:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 55:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -5
 56:     LD  4,-5(1)	Pop left into ac1 
 57:    SUB  3,4,3	Op - 
 58:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end fib
 59:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 60:    LDA  3,1(7)	Return address in ac 
 61:    JMP  7,-23(7)	CALL fib
 62:    LDA  3,0(2)	Save the result in ac 
* Call end fib
* TOFF set before ghost frame: -3
 63:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
* CALL fib
 64:     ST  1,-4(1)	Store fp in ghost frame for fib
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 65:     LD  3,-2(1)	Load variable x
 66:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 67:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -6
 68:     LD  4,-6(1)	Pop left into ac1 
 69:    SUB  3,4,3	Op - 
 70:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end fib
 71:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 72:    LDA  3,1(7)	Return address in ac 
 73:    JMP  7,-35(7)	CALL fib
 74:    LDA  3,0(2)	Save the result in ac 
* Call end fib
* TOFF set before ghost frame: -4
* TOFF inc: -3
 75:     LD  4,-3(1)	Pop left into ac1 
 76:    ADD  3,4,3	Op + 
 77:    LDA  2,0(3)	Copy result to return register 
 78:     LD  3,-1(1)	Load return address 
 79:     LD  1,0(1)	Adjust fp 
 80:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 81:    LDC  2,0(6)	Set return value to 0 
 82:     LD  3,-1(1)	Load return address 
 83:     LD  1,0(1)	Adjust fp 
 84:    JMP  7,0(3)	Return 
* END FUNCTION fib
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 85:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
* CALL output
 86:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
* CALL fib
 87:     ST  1,-4(1)	Store fp in ghost frame for fib
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 88:    LDC  3,6(6)	Load integer constant 
 89:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end fib
 90:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 91:    LDA  3,1(7)	Return address in ac 
 92:    JMP  7,-54(7)	CALL fib
 93:    LDA  3,0(2)	Save the result in ac 
* Call end fib
* TOFF set before ghost frame: -4
 94:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
 95:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 96:    LDA  3,1(7)	Return address in ac 
 97:    JMP  7,-92(7)	CALL output
 98:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
 99:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
100:    LDA  1,-2(1)	Ghost frame becomes new active frame 
101:    LDA  3,1(7)	Return address in ac 
102:    JMP  7,-69(7)	CALL outnl
103:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
104:    LDC  2,0(6)	Set return value to 0 
105:     LD  3,-1(1)	Load return address 
106:     LD  1,0(1)	Adjust fp 
107:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,107(7)	Jump to init [backpatch] 
* INIT 
108:    LDA  1,0(0)	set first frame at end of globals 
109:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
110:    LDA  3,1(7)	Return address in ac 
111:    JMP  7,-27(7)	Jump to main 
112:   HALT  0,0,0	DONE! 
* END INIT 
