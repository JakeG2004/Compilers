* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  assigna.c-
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
* FUNCTION cat
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 40:     LD  3,-2(1)	Load address of base of array z
 41:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 42:    LDC  3,7(6)	Load integer constant 
* TOFF inc: -3
 43:     LD  4,-3(1)	Pop left into ac1 
 44:    SUB  3,4,3	compute location from index 
 45:     LD  3,0(3)	Load array element 
* EXPRESSION 
 46:     LD  3,-2(1)	Load address of base of array z
 47:     LD  3,1(3)	Load array size 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 48:    LDC  2,0(6)	Set return value to 0 
 49:     LD  3,-1(1)	Load return address 
 50:     LD  1,0(1)	Adjust fp 
 51:    JMP  7,0(3)	Return 
* END FUNCTION cat
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION dog
* TOFF set beginning of frame: -4
 52:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -17
* Init local symbol  y
 53:    LDC  3,11(6)	init size of array y
 54:     ST  3,-5(1)	save size of array y
* Compound Body 
* EXPRESSION 
 55:     LD  3,0(0)	Load variable gnu
 56:     ST  3,0(0)	Store variable gnu
* EXPRESSION 
 57:    LDC  3,9(6)	Load integer constant 
 58:     ST  3,-17(1)	Push index 
* TOFF dec: -18
 59:    LDA  3,-2(0)	Load address of base of array goat
 60:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
 61:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -18
 62:     LD  4,-18(1)	Pop left into ac1 
 63:    SUB  3,4,3	compute location from index 
 64:     LD  3,0(3)	Load array element 
* TOFF inc: -17
 65:     LD  4,-17(1)	Pop index 
 66:    LDA  5,-2(0)	Load address of base of array goat
 67:    SUB  5,5,4	Compute offset of value 
 68:     ST  3,0(5)	Store variable goat
* EXPRESSION 
 69:    LDA  3,-2(0)	Load address of base of array goat
 70:     LD  3,1(3)	Load array size 
* EXPRESSION 
 71:     LD  3,-4(1)	Load variable a
 72:     ST  3,-4(1)	Store variable a
* EXPRESSION 
 73:    LDC  3,3(6)	Load integer constant 
 74:     ST  3,-17(1)	Push index 
* TOFF dec: -18
 75:    LDA  3,-6(1)	Load address of base of array y
 76:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
 77:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -18
 78:     LD  4,-18(1)	Pop left into ac1 
 79:    SUB  3,4,3	compute location from index 
 80:     LD  3,0(3)	Load array element 
* TOFF inc: -17
 81:     LD  4,-17(1)	Pop index 
 82:    LDA  5,-6(1)	Load address of base of array y
 83:    SUB  5,5,4	Compute offset of value 
 84:     ST  3,0(5)	Store variable y
* EXPRESSION 
 85:    LDA  3,-6(1)	Load address of base of array y
 86:     LD  3,1(3)	Load array size 
* EXPRESSION 
 87:     LD  3,-3(1)	Load variable p
 88:     ST  3,-3(1)	Store variable p
* EXPRESSION 
 89:    LDC  3,3(6)	Load integer constant 
 90:     ST  3,-17(1)	Push index 
* TOFF dec: -18
 91:     LD  3,-2(1)	Load address of base of array x
 92:     ST  3,-18(1)	Push left side 
* TOFF dec: -19
 93:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -18
 94:     LD  4,-18(1)	Pop left into ac1 
 95:    SUB  3,4,3	compute location from index 
 96:     LD  3,0(3)	Load array element 
* TOFF inc: -17
 97:     LD  4,-17(1)	Pop index 
 98:     LD  5,-2(1)	Load address of base of array x
 99:    SUB  5,5,4	Compute offset of value 
100:     ST  3,0(5)	Store variable x
* EXPRESSION 
101:     LD  3,-2(1)	Load address of base of array x
102:     LD  3,1(3)	Load array size 
* EXPRESSION 
* CALL cat
103:     ST  1,-17(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -18
* TOFF dec room for return ptr: -19
* Param 1
104:     LD  3,-2(1)	Load address of base of array x
105:     ST  3,-19(1)	Push parameter 
* TOFF parm dec: -20
* Param end cat
106:    LDA  1,-17(1)	Ghost frame becomes new active frame 
107:    LDA  3,1(7)	Return address in ac 
108:    JMP  7,-70(7)	CALL cat
109:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -17
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
110:    LDC  2,0(6)	Set return value to 0 
111:     LD  3,-1(1)	Load return address 
112:     LD  1,0(1)	Adjust fp 
113:    JMP  7,0(3)	Return 
* END FUNCTION dog
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
114:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -26
* Init local symbol  ma
115:    LDC  3,22(6)	init size of array ma
116:     ST  3,-3(1)	save size of array ma
* Compound Body 
* EXPRESSION 
* CALL dog
117:     ST  1,-26(1)	Store fp in ghost frame for dog
* TOFF dec room for fp: -27
* TOFF dec room for return ptr: -28
* Param 1
118:    LDA  3,-4(1)	Load address of base of array ma
119:     ST  3,-28(1)	Push parameter 
* TOFF parm dec: -29
* Param 2
120:     LD  3,-2(1)	Load variable m
121:     ST  3,-29(1)	Push parameter 
* TOFF parm dec: -30
* Param end dog
122:    LDA  1,-26(1)	Ghost frame becomes new active frame 
123:    LDA  3,1(7)	Return address in ac 
124:    JMP  7,-73(7)	CALL dog
125:    LDA  3,0(2)	Save the result in ac 
* Call end dog
* TOFF set before ghost frame: -26
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
126:    LDC  2,0(6)	Set return value to 0 
127:     LD  3,-1(1)	Load return address 
128:     LD  1,0(1)	Adjust fp 
129:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,129(7)	Jump to init [backpatch] 
* INIT 
130:    LDA  1,-18(0)	set first frame at end of globals 
131:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  goat
132:    LDC  3,16(6)	load size of array goat
133:     ST  3,-1(0)	save size of array goat
* END INIT GLOBALS AND STATICS 
134:    LDA  3,1(7)	Return address in ac 
135:    JMP  7,-22(7)	Jump to main 
136:   HALT  0,0,0	DONE! 
* END INIT 
