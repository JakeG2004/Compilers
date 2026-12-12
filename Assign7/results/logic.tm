* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  logic.c-
* Date compiled:  Fri Dec 11 19:45:02 2026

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
* CALL outputb
 40:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 41:    LDC  3,0(6)	Load Boolean constant 
 42:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 43:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
 44:     LD  4,-4(1)	Pop left into ac1 
 45:    AND  3,4,3	Op AND 
 46:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 47:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 48:    LDA  3,1(7)	Return address in ac 
 49:    JMP  7,-33(7)	CALL outputb
 50:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 51:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 52:    LDC  3,0(6)	Load Boolean constant 
 53:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 54:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
 55:     LD  4,-4(1)	Pop left into ac1 
 56:    AND  3,4,3	Op AND 
 57:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 58:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 59:    LDA  3,1(7)	Return address in ac 
 60:    JMP  7,-44(7)	CALL outputb
 61:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 62:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 63:    LDC  3,1(6)	Load Boolean constant 
 64:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 65:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
 66:     LD  4,-4(1)	Pop left into ac1 
 67:    AND  3,4,3	Op AND 
 68:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 69:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 70:    LDA  3,1(7)	Return address in ac 
 71:    JMP  7,-55(7)	CALL outputb
 72:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 73:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 74:    LDC  3,1(6)	Load Boolean constant 
 75:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 76:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
 77:     LD  4,-4(1)	Pop left into ac1 
 78:    AND  3,4,3	Op AND 
 79:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 80:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 81:    LDA  3,1(7)	Return address in ac 
 82:    JMP  7,-66(7)	CALL outputb
 83:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
 84:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
 85:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 86:    LDA  3,1(7)	Return address in ac 
 87:    JMP  7,-54(7)	CALL outnl
 88:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 89:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 90:    LDC  3,0(6)	Load Boolean constant 
 91:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 92:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
 93:     LD  4,-4(1)	Pop left into ac1 
 94:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 95:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 96:    LDA  3,1(7)	Return address in ac 
 97:    JMP  7,-81(7)	CALL outputb
 98:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 99:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
100:    LDC  3,0(6)	Load Boolean constant 
101:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
102:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
103:     LD  4,-4(1)	Pop left into ac1 
104:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
105:    LDA  1,-2(1)	Ghost frame becomes new active frame 
106:    LDA  3,1(7)	Return address in ac 
107:    JMP  7,-91(7)	CALL outputb
108:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
109:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
110:    LDC  3,1(6)	Load Boolean constant 
111:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
112:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
113:     LD  4,-4(1)	Pop left into ac1 
114:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
115:    LDA  1,-2(1)	Ghost frame becomes new active frame 
116:    LDA  3,1(7)	Return address in ac 
117:    JMP  7,-101(7)	CALL outputb
118:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
119:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
120:    LDC  3,1(6)	Load Boolean constant 
121:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
122:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
123:     LD  4,-4(1)	Pop left into ac1 
124:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
125:    LDA  1,-2(1)	Ghost frame becomes new active frame 
126:    LDA  3,1(7)	Return address in ac 
127:    JMP  7,-111(7)	CALL outputb
128:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outnl
129:     ST  1,-2(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param end outnl
130:    LDA  1,-2(1)	Ghost frame becomes new active frame 
131:    LDA  3,1(7)	Return address in ac 
132:    JMP  7,-99(7)	CALL outnl
133:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
134:    LDC  2,0(6)	Set return value to 0 
135:     LD  3,-1(1)	Load return address 
136:     LD  1,0(1)	Adjust fp 
137:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,137(7)	Jump to init [backpatch] 
* INIT 
138:    LDA  1,0(0)	set first frame at end of globals 
139:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
140:    LDA  3,1(7)	Return address in ac 
141:    JMP  7,-103(7)	Jump to main 
142:   HALT  0,0,0	DONE! 
* END INIT 
