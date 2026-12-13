* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  d01.c-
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
 41:    LDC  3,1(6)	Load integer constant 
 42:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 43:    LDC  3,2(6)	Load integer constant 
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
 52:    LDC  3,1(6)	Load integer constant 
 53:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 54:    LDC  3,2(6)	Load integer constant 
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
 63:    LDC  3,1(6)	Load integer constant 
 64:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 65:    LDC  3,2(6)	Load integer constant 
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
 74:    LDC  3,1(6)	Load integer constant 
 75:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 76:    LDC  3,2(6)	Load integer constant 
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
 84:    LDC  3,1(6)	Load integer constant 
 85:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 86:    LDC  3,2(6)	Load integer constant 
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
 94:    LDC  3,1(6)	Load integer constant 
 95:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 96:    LDC  3,2(6)	Load integer constant 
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
105:    LDC  3,2(6)	Load integer constant 
106:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
107:    LDC  3,2(6)	Load integer constant 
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
116:    LDC  3,2(6)	Load integer constant 
117:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
118:    LDC  3,2(6)	Load integer constant 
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
126:    LDC  3,2(6)	Load integer constant 
127:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
128:    LDC  3,2(6)	Load integer constant 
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
136:    LDC  3,2(6)	Load integer constant 
137:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
138:    LDC  3,2(6)	Load integer constant 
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
* EXPRESSION 
* CALL outputb
146:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
147:    LDC  3,1(6)	Load Boolean constant 
148:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
149:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
150:     LD  4,-4(1)	Pop left into ac1 
151:    TEQ  3,4,3	Op == 
152:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
153:    LDA  1,-2(1)	Ghost frame becomes new active frame 
154:    LDA  3,1(7)	Return address in ac 
155:    JMP  7,-139(7)	CALL outputb
156:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
157:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
158:    LDC  3,1(6)	Load Boolean constant 
159:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
160:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
161:     LD  4,-4(1)	Pop left into ac1 
162:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
163:    LDA  1,-2(1)	Ghost frame becomes new active frame 
164:    LDA  3,1(7)	Return address in ac 
165:    JMP  7,-149(7)	CALL outputb
166:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
167:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
168:    LDC  3,0(6)	Load Boolean constant 
169:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
170:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
171:     LD  4,-4(1)	Pop left into ac1 
172:    TEQ  3,4,3	Op == 
173:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
174:    LDA  1,-2(1)	Ghost frame becomes new active frame 
175:    LDA  3,1(7)	Return address in ac 
176:    JMP  7,-160(7)	CALL outputb
177:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
178:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
179:    LDC  3,0(6)	Load Boolean constant 
180:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
181:    LDC  3,1(6)	Load Boolean constant 
* TOFF inc: -4
182:     LD  4,-4(1)	Pop left into ac1 
183:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
184:    LDA  1,-2(1)	Ghost frame becomes new active frame 
185:    LDA  3,1(7)	Return address in ac 
186:    JMP  7,-170(7)	CALL outputb
187:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
188:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
189:    LDC  3,0(6)	Load Boolean constant 
190:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
191:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
192:     LD  4,-4(1)	Pop left into ac1 
193:    TEQ  3,4,3	Op == 
194:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
195:    LDA  1,-2(1)	Ghost frame becomes new active frame 
196:    LDA  3,1(7)	Return address in ac 
197:    JMP  7,-181(7)	CALL outputb
198:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
199:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
200:    LDC  3,0(6)	Load Boolean constant 
201:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
202:    LDC  3,0(6)	Load Boolean constant 
* TOFF inc: -4
203:     LD  4,-4(1)	Pop left into ac1 
204:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
205:    LDA  1,-2(1)	Ghost frame becomes new active frame 
206:    LDA  3,1(7)	Return address in ac 
207:    JMP  7,-191(7)	CALL outputb
208:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
209:    LDC  2,0(6)	Set return value to 0 
210:     LD  3,-1(1)	Load return address 
211:     LD  1,0(1)	Adjust fp 
212:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,212(7)	Jump to init [backpatch] 
* INIT 
213:    LDA  1,0(0)	set first frame at end of globals 
214:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
215:    LDA  3,1(7)	Return address in ac 
216:    JMP  7,-178(7)	Jump to main 
217:   HALT  0,0,0	DONE! 
* END INIT 
