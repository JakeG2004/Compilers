* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  massign.c-
* Date compiled:  Tue Dec  8 20:25:47 2026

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
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -17
* Init local symbol  y
 40:    LDC  3,11(6)	init size of array y
 41:     ST  3,-5(1)	save size of array y
* Compound Body 
* EXPRESSION 
 42:     LD  3,-4(1)	Load variable a
 43:     ST  3,-17(1)	Push left side 
* TOFF dec: -18
 44:    LDC  3,777(6)	Load integer constant 
* TOFF inc: -17
 45:     LD  4,-17(1)	Pop left into ac1 
 46:    ADD  3,4,3	Op + 
 47:     ST  3,-4(1)	Store variable a
* EXPRESSION 
 48:    LDC  3,777(6)	Load integer constant 
 49:     LD  4,-4(1)	load lhs variable a
 50:    ADD  3,4,3	op += 
 51:     ST  3,-4(1)	Store variable a
* EXPRESSION 
 52:    LDC  3,7(6)	Load integer constant 
 53:     ST  3,-17(1)	Push index 
* TOFF dec: -18
 54:    LDA  3,-6(1)	Load address of base of array y
 55:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
 56:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -18
 57:     LD  4,-18(1)	Pop left into ac1 
 58:    SUB  3,4,3	compute location from index 
 59:     LD  3,0(3)	Load array element 
 60:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
 61:    LDC  3,888(6)	Load integer constant 
* TOFF inc: -18
 62:     LD  4,-18(1)	Pop left into ac1 
 63:    ADD  3,4,3	Op + 
* TOFF inc: -17
 64:     LD  4,-17(1)	Pop index 
 65:    LDA  5,-6(1)	Load address of base of array y
 66:    SUB  5,5,4	Compute offset of value 
 67:     ST  3,0(5)	Store variable y
* EXPRESSION 
 68:    LDC  3,7(6)	Load integer constant 
 69:     ST  3,-17(1)	Push index 
* TOFF dec: -18
 70:    LDC  3,888(6)	Load integer constant 
* TOFF inc: -17
 71:     LD  4,-17(1)	Pop index 
 72:    LDA  5,-6(1)	Load address of base of array y
 73:    SUB  5,5,4	Compute offset of value 
 74:     LD  4,0(5)	load lhs variable y
 75:    ADD  3,4,3	op += 
 76:     ST  3,0(5)	Store variable y
* EXPRESSION 
 77:    LDC  3,7(6)	Load integer constant 
 78:     ST  3,-17(1)	Push index 
* TOFF dec: -18
 79:     LD  3,-2(1)	Load address of base of array x
 80:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
 81:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -18
 82:     LD  4,-18(1)	Pop left into ac1 
 83:    SUB  3,4,3	compute location from index 
 84:     LD  3,0(3)	Load array element 
 85:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
 86:    LDC  3,888(6)	Load integer constant 
* TOFF inc: -18
 87:     LD  4,-18(1)	Pop left into ac1 
 88:    ADD  3,4,3	Op + 
* TOFF inc: -17
 89:     LD  4,-17(1)	Pop index 
 90:     LD  5,-2(1)	Load address of base of array x
 91:    SUB  5,5,4	Compute offset of value 
 92:     ST  3,0(5)	Store variable x
* EXPRESSION 
 93:    LDC  3,7(6)	Load integer constant 
 94:     ST  3,-17(1)	Push index 
* TOFF dec: -18
 95:    LDC  3,888(6)	Load integer constant 
* TOFF inc: -17
 96:     LD  4,-17(1)	Pop index 
 97:     LD  5,-2(1)	Load address of base of array x
 98:    SUB  5,5,4	Compute offset of value 
 99:     LD  4,0(5)	load lhs variable x
100:    ADD  3,4,3	op += 
101:     ST  3,0(5)	Store variable x
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
102:    LDC  2,0(6)	Set return value to 0 
103:     LD  3,-1(1)	Load return address 
104:     LD  1,0(1)	Adjust fp 
105:    JMP  7,0(3)	Return 
* END FUNCTION dog
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
106:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -26
* Init local symbol  ma
107:    LDC  3,22(6)	init size of array ma
108:     ST  3,-3(1)	save size of array ma
* Compound Body 
* EXPRESSION 
* CALL dog
109:     ST  1,-26(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
110:    LDA  3,-4(1)	Load address of base of array ma
111:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param 2
112:     LD  3,-2(1)	Load variable m
113:     ST  3,-29(1)	Push parameter 
* TOFF parm dec: -30
* Param end dog
114:    LDA  1,-26(1)	Ghost frame becomes new active frame 
115:    LDA  3,1(7)	Return address in ac 
116:    JMP  7,-78(7)	CALL dog
117:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -26
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
118:    LDC  2,0(6)	Set return value to 0 
119:     LD  3,-1(1)	Load return address 
120:     LD  1,0(1)	Adjust fp 
121:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,121(7)	Jump to init [backpatch] 
* INIT 
122:    LDA  1,0(0)	set first frame at end of globals 
123:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
124:    LDA  3,1(7)	Return address in ac 
125:    JMP  7,-20(7)	Jump to main 
126:   HALT  0,0,0	DONE! 
* END INIT 
