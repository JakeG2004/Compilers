* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  examplearray.c-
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
* TOFF set begin temp space: -27
* Init local symbol  y
 40:    LDC  3,22(6)	init size of array y
 41:     ST  3,-3(1)	save size of array y
* Compound Body 
* EXPRESSION 
 42:    LDC  3,11(6)	Load integer constant 
 43:     ST  3,-27(1)	Push index 
* TOFF dec: -28
 44:     LD  3,-2(1)	Load variable x
 45:     ST  3,-28(1)	Push left side 
* TOFF dec: -29
 46:    LDC  3,111(6)	Load integer constant 
* TOFF inc: -28
 47:     LD  4,-28(1)	Pop left into ac1 
 48:    MUL  3,4,3	Op * 
 49:     ST  3,-28(1)	Push left side 
* TOFF dec: -29
 50:    LDC  3,222(6)	Load integer constant 
* TOFF inc: -28
 51:     LD  4,-28(1)	Pop left into ac1 
 52:    ADD  3,4,3	Op + 
* TOFF inc: -27
 53:     LD  4,-27(1)	Pop index 
 54:    LDA  5,-4(1)	Load address of base of array y
 55:    SUB  5,5,4	Compute offset of value 
 56:     ST  3,0(5)	Store variable y
* EXPRESSION 
 57:    LDA  3,-4(1)	Load address of base of array y
 58:     ST  3,-27(1)	Push left side 
* TOFF dec: -28
 59:    LDC  3,11(6)	Load integer constant 
* TOFF inc: -27
 60:     LD  4,-27(1)	Pop left into ac1 
 61:    SUB  3,4,3	compute location from index 
 62:     LD  3,0(3)	Load array element 
 63:     ST  3,-26(1)	Store variable z
* EXPRESSION 
 64:    LDC  3,13(6)	Load integer constant 
 65:     ST  3,-27(1)	Push index 
* TOFF dec: -28
 66:    LDA  3,-1(0)	Load address of base of array w
 67:     ST  3,-28(1)	Push left side 
* TOFF dec: -29
 68:    LDC  3,15(6)	Load integer constant 
* TOFF inc: -28
 69:     LD  4,-28(1)	Pop left into ac1 
 70:    SUB  3,4,3	compute location from index 
 71:     LD  3,0(3)	Load array element 
 72:    NEG  3,3,3	Op unary - 
 73:     ST  3,-28(1)	Push left side 
* TOFF dec: -29
 74:     LD  3,-2(1)	Load variable x
* TOFF inc: -28
 75:     LD  4,-28(1)	Pop left into ac1 
 76:    MUL  3,4,3	Op * 
 77:     ST  3,-28(1)	Push left side 
* TOFF dec: -29
 78:    LDA  3,-4(1)	Load address of base of array y
 79:     ST  3,-29(1)	Push left side 
* TOFF dec: -30
 80:    LDC  3,17(6)	Load integer constant 
* TOFF inc: -29
 81:     LD  4,-29(1)	Pop left into ac1 
 82:    SUB  3,4,3	compute location from index 
 83:     LD  3,0(3)	Load array element 
* TOFF inc: -28
 84:     LD  4,-28(1)	Pop left into ac1 
 85:    MUL  3,4,3	Op * 
 86:     ST  3,-28(1)	Push left side 
* TOFF dec: -29
 87:     LD  3,-26(1)	Load variable z
* TOFF inc: -28
 88:     LD  4,-28(1)	Pop left into ac1 
 89:    MUL  3,4,3	Op * 
* TOFF inc: -27
 90:     LD  4,-27(1)	Pop index 
 91:    LDA  5,-1(0)	Load address of base of array w
 92:    SUB  5,5,4	Compute offset of value 
 93:     ST  3,0(5)	Store variable w
* RETURN 
 94:     LD  3,-26(1)	Load variable z
 95:    LDA  2,0(3)	Copy result to return register 
 96:     LD  3,-1(1)	Load return address 
 97:     LD  1,0(1)	Adjust fp 
 98:    JMP  7,0(3)	Return 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 99:    LDC  2,0(6)	Set return value to 0 
100:     LD  3,-1(1)	Load return address 
101:     LD  1,0(1)	Adjust fp 
102:    JMP  7,0(3)	Return 
* END FUNCTION dog
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
103:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
* CALL dog
104:     ST  1,-2(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
105:    LDC  3,666(6)	Load integer constant 
106:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end dog
107:    LDA  1,-2(1)	Ghost frame becomes new active frame 
108:    LDA  3,1(7)	Return address in ac 
109:    JMP  7,-71(7)	CALL dog
110:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
111:    LDC  2,0(6)	Set return value to 0 
112:     LD  3,-1(1)	Load return address 
113:     LD  1,0(1)	Adjust fp 
114:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,114(7)	Jump to init [backpatch] 
* INIT 
115:    LDA  1,-34(0)	set first frame at end of globals 
116:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  w
117:    LDC  3,33(6)	load size of array w
118:     ST  3,0(0)	save size of array w
* END INIT GLOBALS AND STATICS 
119:    LDA  3,1(7)	Return address in ac 
120:    JMP  7,-18(7)	Jump to main 
121:   HALT  0,0,0	DONE! 
* END INIT 
