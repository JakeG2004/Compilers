* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  s02.c-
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
* FUNCTION toad
* TOFF set beginning of frame: -2
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 40:    LDC  2,0(6)	Set return value to 0 
 41:     LD  3,-1(1)	Load return address 
 42:     LD  1,0(1)	Adjust fp 
 43:    JMP  7,0(3)	Return 
* END FUNCTION toad
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION load
* TOFF set beginning of frame: -2
 44:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 45:    LDC  2,0(6)	Set return value to 0 
 46:     LD  3,-1(1)	Load return address 
 47:     LD  1,0(1)	Adjust fp 
 48:    JMP  7,0(3)	Return 
* END FUNCTION load
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION sum
* TOFF set beginning of frame: -4
 49:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* IF 
 50:     LD  3,-2(1)	Load variable init
* THEN 
* EXPRESSION 
 52:    LDC  3,0(6)	Load integer constant 
 53:     ST  3,-104(0)	Store variable runningSum
 51:    JZR  3,2(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
 54:     LD  3,-3(1)	Load variable x
 55:     LD  4,-104(0)	load lhs variable runningSum
 56:    ADD  3,4,3	op += 
 57:     ST  3,-104(0)	Store variable runningSum
* RETURN 
 58:     LD  3,-104(0)	Load variable runningSum
 59:    LDA  2,0(3)	Copy result to return register 
 60:     LD  3,-1(1)	Load return address 
 61:     LD  1,0(1)	Adjust fp 
 62:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 63:    LDC  2,0(6)	Set return value to 0 
 64:     LD  3,-1(1)	Load return address 
 65:     LD  1,0(1)	Adjust fp 
 66:    JMP  7,0(3)	Return 
* END FUNCTION sum
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 67:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
 68:    LDC  3,7000(6)	Load integer constant 
 69:     ST  3,-2(0)	Store variable runningSum
* EXPRESSION 
* CALL output
 70:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 71:     LD  3,-2(0)	Load variable runningSum
 72:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
 73:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 74:    LDA  3,1(7)	Return address in ac 
 75:    JMP  7,-70(7)	CALL output
 76:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL sum
 77:     ST  1,-2(1)	Store fp in ghost frame for sum
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 78:    LDC  3,1(6)	Load Boolean constant 
 79:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param 2
 80:    LDC  3,666(6)	Load integer constant 
 81:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end sum
 82:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 83:    LDA  3,1(7)	Return address in ac 
 84:    JMP  7,-36(7)	CALL sum
 85:    LDA  3,0(2)	Save the result in ac 
* Call end sum
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL sum
 86:     ST  1,-2(1)	Store fp in ghost frame for sum
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 87:    LDC  3,0(6)	Load Boolean constant 
 88:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param 2
 89:    LDC  3,3(6)	Load integer constant 
 90:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end sum
 91:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 92:    LDA  3,1(7)	Return address in ac 
 93:    JMP  7,-45(7)	CALL sum
 94:    LDA  3,0(2)	Save the result in ac 
* Call end sum
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
 95:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
* CALL sum
 96:     ST  1,-4(1)	Store fp in ghost frame for sum
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 97:    LDC  3,0(6)	Load Boolean constant 
 98:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param 2
 99:    LDC  3,0(6)	Load integer constant 
100:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end sum
101:    LDA  1,-4(1)	Ghost frame becomes new active frame 
102:    LDA  3,1(7)	Return address in ac 
103:    JMP  7,-55(7)	CALL sum
104:    LDA  3,0(2)	Save the result in ac 
* Call end sum
* TOFF set before ghost frame: -4
105:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
106:    LDA  1,-2(1)	Ghost frame becomes new active frame 
107:    LDA  3,1(7)	Return address in ac 
108:    JMP  7,-103(7)	CALL output
109:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL output
110:     ST  1,-2(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
111:     LD  3,-2(0)	Load variable runningSum
112:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end output
113:    LDA  1,-2(1)	Ghost frame becomes new active frame 
114:    LDA  3,1(7)	Return address in ac 
115:    JMP  7,-110(7)	CALL output
116:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
117:    LDC  2,0(6)	Set return value to 0 
118:     LD  3,-1(1)	Load return address 
119:     LD  1,0(1)	Adjust fp 
120:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,120(7)	Jump to init [backpatch] 
* INIT 
121:    LDA  1,-105(0)	set first frame at end of globals 
122:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  x
123:    LDC  3,100(6)	load size of array x
124:     ST  3,-3(0)	save size of array x
* END INIT GLOBALS AND STATICS 
125:    LDA  3,1(7)	Return address in ac 
126:    JMP  7,-60(7)	Jump to main 
127:   HALT  0,0,0	DONE! 
* END INIT 
