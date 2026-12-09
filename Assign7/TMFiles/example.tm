* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  example.c-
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
* FUNCTION dog
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
 40:     LD  3,-2(1)	Load variable x
 41:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 42:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -5
 43:     LD  4,-5(1)	Pop left into ac1 
 44:    MUL  3,4,3	Op * 
 45:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 46:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
 47:     LD  4,-5(1)	Pop left into ac1 
 48:    ADD  3,4,3	Op + 
 49:     ST  3,-3(1)	Store variable y
* EXPRESSION 
 50:     LD  3,-3(1)	Load variable y
 51:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 52:    LDC  3,333(6)	Load integer constant 
 53:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 54:    LDC  3,444(6)	Load integer constant 
 55:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 56:    LDC  3,555(6)	Load integer constant 
* TOFF inc: -7
 57:     LD  4,-7(1)	Pop left into ac1 
 58:    ADD  3,4,3	Op + 
* TOFF inc: -6
 59:     LD  4,-6(1)	Pop left into ac1 
 60:    MUL  3,4,3	Op * 
* TOFF inc: -5
 61:     LD  4,-5(1)	Pop left into ac1 
 62:    ADD  3,4,3	Op + 
 63:     ST  3,-4(1)	Store variable z
* EXPRESSION 
 64:    LDC  3,111(6)	Load integer constant 
 65:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 66:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -5
 67:     LD  4,-5(1)	Pop left into ac1 
 68:    ADD  3,4,3	Op + 
 69:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 70:    LDC  3,333(6)	Load integer constant 
 71:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 72:    LDC  3,444(6)	Load integer constant 
* TOFF inc: -6
 73:     LD  4,-6(1)	Pop left into ac1 
 74:    ADD  3,4,3	Op + 
* TOFF inc: -5
 75:     LD  4,-5(1)	Pop left into ac1 
 76:    MUL  3,4,3	Op * 
 77:     ST  3,0(0)	Store variable w
* EXPRESSION 
* CALL dog
 78:     ST  1,-5(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 79:    LDC  3,3(6)	Load integer constant 
 80:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end dog
 81:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-45(7)	CALL dog
 84:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -5
 85:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
* CALL dog
 86:     ST  1,-6(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 87:    LDC  3,3(6)	Load integer constant 
 88:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end dog
 89:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 90:    LDA  3,1(7)	Return address in ac 
 91:    JMP  7,-53(7)	CALL dog
 92:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -6
* TOFF inc: -5
 93:     LD  4,-5(1)	Pop left into ac1 
 94:    MUL  3,4,3	Op * 
 95:     ST  3,0(0)	Store variable w
* RETURN 
 96:     LD  3,-4(1)	Load variable z
 97:    LDA  2,0(3)	Copy result to return register 
 98:     LD  3,-1(1)	Load return address 
 99:     LD  1,0(1)	Adjust fp 
100:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
101:    LDC  2,0(6)	Set return value to 0 
102:     LD  3,-1(1)	Load return address 
103:     LD  1,0(1)	Adjust fp 
104:    JMP  7,0(3)	Return 
* END FUNCTION dog
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
105:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
* CALL dog
106:     ST  1,-2(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
107:    LDC  3,666(6)	Load integer constant 
108:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end dog
109:    LDA  1,-2(1)	Ghost frame becomes new active frame 
110:    LDA  3,1(7)	Return address in ac 
111:    JMP  7,-73(7)	CALL dog
112:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
113:    LDC  2,0(6)	Set return value to 0 
114:     LD  3,-1(1)	Load return address 
115:     LD  1,0(1)	Adjust fp 
116:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,116(7)	Jump to init [backpatch] 
* INIT 
117:    LDA  1,-1(0)	set first frame at end of globals 
118:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
119:    LDA  3,1(7)	Return address in ac 
120:    JMP  7,-16(7)	Jump to main 
121:   HALT  0,0,0	DONE! 
* END INIT 
