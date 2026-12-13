* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  Tests/while.c-
* Date compiled:  Sun Dec 13 14:32:22 2026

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
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 40:    LDC  3,10(6)	Load integer constant 
 41:     ST  3,-2(1)	Store variable i
* WHILE 
 42:     LD  3,-2(1)	Load variable i
 43:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 44:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -3
 45:     LD  4,-3(1)	Pop left into ac1 
 46:    TGT  3,4,3	Op > 
 47:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL output
 49:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 50:     LD  3,-2(1)	Load variable i
 51:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
 52:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 53:    LDA  3,1(7)	Return address in ac 
 54:    JMP  7,-49(7)	CALL output
 55:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
 56:     LD  3,-2(1)	load lhs variable i
 57:    LDA  3,-1(3)	decrement value of i
 58:     ST  3,-2(1)	Store variable i
* TOFF set recover: -3
* END COMPOUND 
 59:    JMP  7,-18(7)	go to beginning of loop 
 48:    JMP  7,11(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL outnl
 60:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
 61:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 62:    LDA  3,1(7)	Return address in ac 
 63:    JMP  7,-30(7)	CALL outnl
 64:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* WHILE 
 65:     LD  3,-2(1)	Load variable i
 66:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 67:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -3
 68:     LD  4,-3(1)	Pop left into ac1 
 69:    TLT  3,4,3	Op < 
 70:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
 72:     LD  3,-2(1)	Load variable i
 73:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 74:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -3
 75:     LD  4,-3(1)	Pop left into ac1 
 76:    ADD  3,4,3	Op + 
 77:     ST  3,-2(1)	Store variable i
* EXPRESSION 
* CALL output
 78:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 79:     LD  3,-2(1)	Load variable i
 80:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
 81:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-78(7)	CALL output
 84:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* TOFF set recover: -3
* END COMPOUND 
 85:    JMP  7,-21(7)	go to beginning of loop 
 71:    JMP  7,14(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL outnl
 86:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
 87:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 88:    LDA  3,1(7)	Return address in ac 
 89:    JMP  7,-56(7)	CALL outnl
 90:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* WHILE 
 91:     LD  3,-2(1)	Load variable i
 92:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 93:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -3
 94:     LD  4,-3(1)	Pop left into ac1 
 95:    TLT  3,4,3	Op < 
 96:    JNZ  3,1(7)	Jump to while part 
* DO 
* EXPRESSION 
* CALL output
 98:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 99:    LDC  3,666(6)	Load integer constant 
100:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
101:    LDA  1,-3(1)	Ghost frame becomes new active frame 
102:    LDA  3,1(7)	Return address in ac 
103:    JMP  7,-98(7)	CALL output
104:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
105:    JMP  7,-15(7)	go to beginning of loop 
 97:    JMP  7,8(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL output
106:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
107:     LD  3,-2(1)	Load variable i
108:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
109:    LDA  1,-3(1)	Ghost frame becomes new active frame 
110:    LDA  3,1(7)	Return address in ac 
111:    JMP  7,-106(7)	CALL output
112:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
113:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
114:    LDA  1,-3(1)	Ghost frame becomes new active frame 
115:    LDA  3,1(7)	Return address in ac 
116:    JMP  7,-83(7)	CALL outnl
117:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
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
125:    JMP  7,-87(7)	Jump to main 
126:   HALT  0,0,0	DONE! 
* END INIT 
