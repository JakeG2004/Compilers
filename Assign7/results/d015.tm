* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  d015.c-
* Date compiled:  Sun Dec 13 15:38:27 2026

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
 41:    LDC  3,88(6)	Load char constant 
 42:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 43:    LDC  3,89(6)	Load char constant 
* TOFF inc: -4
 44:     LD  4,-4(1)	Pop left into ac1 
 45:    TLT  3,4,3	Op < 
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
 52:    LDC  3,88(6)	Load char constant 
 53:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 54:    LDC  3,89(6)	Load char constant 
* TOFF inc: -4
 55:     LD  4,-4(1)	Pop left into ac1 
 56:    TGT  3,4,3	Op > 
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
 63:    LDC  3,88(6)	Load char constant 
 64:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 65:    LDC  3,89(6)	Load char constant 
* TOFF inc: -4
 66:     LD  4,-4(1)	Pop left into ac1 
 67:    TEQ  3,4,3	Op == 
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
 74:    LDC  3,88(6)	Load char constant 
 75:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 76:    LDC  3,89(6)	Load char constant 
* TOFF inc: -4
 77:     LD  4,-4(1)	Pop left into ac1 
 78:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 79:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 80:    LDA  3,1(7)	Return address in ac 
 81:    JMP  7,-65(7)	CALL outputb
 82:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 83:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 84:    LDC  3,88(6)	Load char constant 
 85:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 86:    LDC  3,89(6)	Load char constant 
* TOFF inc: -4
 87:     LD  4,-4(1)	Pop left into ac1 
 88:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 89:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 90:    LDA  3,1(7)	Return address in ac 
 91:    JMP  7,-75(7)	CALL outputb
 92:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 93:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 94:    LDC  3,88(6)	Load char constant 
 95:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 96:    LDC  3,89(6)	Load char constant 
* TOFF inc: -4
 97:     LD  4,-4(1)	Pop left into ac1 
 98:    TLE  3,4,3	Op <= 
 99:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
100:    LDA  1,-2(1)	Ghost frame becomes new active frame 
101:    LDA  3,1(7)	Return address in ac 
102:    JMP  7,-86(7)	CALL outputb
103:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
104:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
105:    LDC  3,89(6)	Load char constant 
106:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
107:    LDC  3,89(6)	Load char constant 
* TOFF inc: -4
108:     LD  4,-4(1)	Pop left into ac1 
109:    TEQ  3,4,3	Op == 
110:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
111:    LDA  1,-2(1)	Ghost frame becomes new active frame 
112:    LDA  3,1(7)	Return address in ac 
113:    JMP  7,-97(7)	CALL outputb
114:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
115:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
116:    LDC  3,89(6)	Load char constant 
117:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
118:    LDC  3,89(6)	Load char constant 
* TOFF inc: -4
119:     LD  4,-4(1)	Pop left into ac1 
120:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
121:    LDA  1,-2(1)	Ghost frame becomes new active frame 
122:    LDA  3,1(7)	Return address in ac 
123:    JMP  7,-107(7)	CALL outputb
124:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
125:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
126:    LDC  3,89(6)	Load char constant 
127:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
128:    LDC  3,89(6)	Load char constant 
* TOFF inc: -4
129:     LD  4,-4(1)	Pop left into ac1 
130:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
131:    LDA  1,-2(1)	Ghost frame becomes new active frame 
132:    LDA  3,1(7)	Return address in ac 
133:    JMP  7,-117(7)	CALL outputb
134:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
135:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
136:    LDC  3,89(6)	Load char constant 
137:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
138:    LDC  3,89(6)	Load char constant 
* TOFF inc: -4
139:     LD  4,-4(1)	Pop left into ac1 
140:    TLE  3,4,3	Op <= 
141:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
142:    LDA  1,-2(1)	Ghost frame becomes new active frame 
143:    LDA  3,1(7)	Return address in ac 
144:    JMP  7,-128(7)	CALL outputb
145:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
146:    LDC  2,0(6)	Set return value to 0 
147:     LD  3,-1(1)	Load return address 
148:     LD  1,0(1)	Adjust fp 
149:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,149(7)	Jump to init [backpatch] 
* INIT 
150:    LDA  1,0(0)	set first frame at end of globals 
151:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
152:    LDA  3,1(7)	Return address in ac 
153:    JMP  7,-115(7)	Jump to main 
154:   HALT  0,0,0	DONE! 
* END INIT 
