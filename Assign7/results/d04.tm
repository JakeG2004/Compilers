* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  d04.c-
* Date compiled:  Fri Dec 11 19:44:59 2026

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
* TOFF set begin temp space: -5
* Compound Body 
* EXPRESSION 
 40:    LDC  3,1(6)	Load Boolean constant 
 41:     ST  3,-2(1)	Store variable x
* EXPRESSION 
 42:    LDC  3,0(6)	Load Boolean constant 
 43:     ST  3,-3(1)	Store variable y
* EXPRESSION 
 44:    LDC  3,1(6)	Load Boolean constant 
 45:     ST  3,-4(1)	Store variable z
* EXPRESSION 
* CALL outputb
 46:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 47:     LD  3,-2(1)	Load variable x
 48:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 49:     LD  3,-3(1)	Load variable y
 50:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 51:     LD  3,-4(1)	Load variable z
* TOFF inc: -8
 52:     LD  4,-8(1)	Pop left into ac1 
 53:    AND  3,4,3	Op AND 
* TOFF inc: -7
 54:     LD  4,-7(1)	Pop left into ac1 
 55:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
 56:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 57:    LDA  3,1(7)	Return address in ac 
 58:    JMP  7,-42(7)	CALL outputb
 59:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
 60:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 61:     LD  3,-2(1)	Load variable x
 62:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 63:     LD  3,-3(1)	Load variable y
* TOFF inc: -7
 64:     LD  4,-7(1)	Pop left into ac1 
 65:    AND  3,4,3	Op AND 
 66:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 67:     LD  3,-4(1)	Load variable z
* TOFF inc: -7
 68:     LD  4,-7(1)	Pop left into ac1 
 69:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
 70:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 71:    LDA  3,1(7)	Return address in ac 
 72:    JMP  7,-56(7)	CALL outputb
 73:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
 74:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 75:     LD  3,-2(1)	Load variable x
 76:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 77:     LD  3,-3(1)	Load variable y
* TOFF inc: -7
 78:     LD  4,-7(1)	Pop left into ac1 
 79:    AND  3,4,3	Op AND 
 80:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 81:     LD  3,-4(1)	Load variable z
 82:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 83:     LD  3,-4(1)	Load variable z
* TOFF inc: -8
 84:     LD  4,-8(1)	Pop left into ac1 
 85:    AND  3,4,3	Op AND 
* TOFF inc: -7
 86:     LD  4,-7(1)	Pop left into ac1 
 87:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
 88:    LDA  1,-5(1)	Ghost frame becomes new active frame 
 89:    LDA  3,1(7)	Return address in ac 
 90:    JMP  7,-74(7)	CALL outputb
 91:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
 92:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
 93:     LD  3,-2(1)	Load variable x
 94:    LDC  4,1(6)	Load 1 
 95:    XOR  3,3,4	Op XOR to get logical not 
 96:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 97:     LD  3,-3(1)	Load variable y
 98:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 99:     LD  3,-4(1)	Load variable z
* TOFF inc: -8
100:     LD  4,-8(1)	Pop left into ac1 
101:    AND  3,4,3	Op AND 
* TOFF inc: -7
102:     LD  4,-7(1)	Pop left into ac1 
103:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
104:    LDA  1,-5(1)	Ghost frame becomes new active frame 
105:    LDA  3,1(7)	Return address in ac 
106:    JMP  7,-90(7)	CALL outputb
107:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
108:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
109:     LD  3,-2(1)	Load variable x
110:    LDC  4,1(6)	Load 1 
111:    XOR  3,3,4	Op XOR to get logical not 
112:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
113:     LD  3,-3(1)	Load variable y
* TOFF inc: -7
114:     LD  4,-7(1)	Pop left into ac1 
115:    AND  3,4,3	Op AND 
116:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
117:     LD  3,-4(1)	Load variable z
* TOFF inc: -7
118:     LD  4,-7(1)	Pop left into ac1 
119:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
120:    LDA  1,-5(1)	Ghost frame becomes new active frame 
121:    LDA  3,1(7)	Return address in ac 
122:    JMP  7,-106(7)	CALL outputb
123:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
124:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
125:    LDA  1,-5(1)	Ghost frame becomes new active frame 
126:    LDA  3,1(7)	Return address in ac 
127:    JMP  7,-94(7)	CALL outnl
128:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* EXPRESSION 
129:    LDC  3,1(6)	Load Boolean constant 
130:     ST  3,-2(1)	Store variable x
* EXPRESSION 
131:    LDC  3,1(6)	Load Boolean constant 
132:     ST  3,-3(1)	Store variable y
* EXPRESSION 
133:    LDC  3,0(6)	Load Boolean constant 
134:     ST  3,-4(1)	Store variable z
* EXPRESSION 
* CALL outputb
135:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
136:     LD  3,-2(1)	Load variable x
137:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
138:     LD  3,-3(1)	Load variable y
139:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
140:     LD  3,-4(1)	Load variable z
* TOFF inc: -8
141:     LD  4,-8(1)	Pop left into ac1 
142:    AND  3,4,3	Op AND 
* TOFF inc: -7
143:     LD  4,-7(1)	Pop left into ac1 
144:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
145:    LDA  1,-5(1)	Ghost frame becomes new active frame 
146:    LDA  3,1(7)	Return address in ac 
147:    JMP  7,-131(7)	CALL outputb
148:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
149:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
150:     LD  3,-2(1)	Load variable x
151:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
152:     LD  3,-3(1)	Load variable y
* TOFF inc: -7
153:     LD  4,-7(1)	Pop left into ac1 
154:    AND  3,4,3	Op AND 
155:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
156:     LD  3,-4(1)	Load variable z
* TOFF inc: -7
157:     LD  4,-7(1)	Pop left into ac1 
158:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
159:    LDA  1,-5(1)	Ghost frame becomes new active frame 
160:    LDA  3,1(7)	Return address in ac 
161:    JMP  7,-145(7)	CALL outputb
162:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
163:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
164:     LD  3,-2(1)	Load variable x
165:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
166:     LD  3,-3(1)	Load variable y
* TOFF inc: -7
167:     LD  4,-7(1)	Pop left into ac1 
168:    AND  3,4,3	Op AND 
169:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
170:     LD  3,-4(1)	Load variable z
171:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
172:     LD  3,-4(1)	Load variable z
* TOFF inc: -8
173:     LD  4,-8(1)	Pop left into ac1 
174:    AND  3,4,3	Op AND 
* TOFF inc: -7
175:     LD  4,-7(1)	Pop left into ac1 
176:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
177:    LDA  1,-5(1)	Ghost frame becomes new active frame 
178:    LDA  3,1(7)	Return address in ac 
179:    JMP  7,-163(7)	CALL outputb
180:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
181:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
182:     LD  3,-2(1)	Load variable x
183:    LDC  4,1(6)	Load 1 
184:    XOR  3,3,4	Op XOR to get logical not 
185:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
186:     LD  3,-3(1)	Load variable y
187:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
188:     LD  3,-4(1)	Load variable z
* TOFF inc: -8
189:     LD  4,-8(1)	Pop left into ac1 
190:    AND  3,4,3	Op AND 
* TOFF inc: -7
191:     LD  4,-7(1)	Pop left into ac1 
192:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
193:    LDA  1,-5(1)	Ghost frame becomes new active frame 
194:    LDA  3,1(7)	Return address in ac 
195:    JMP  7,-179(7)	CALL outputb
196:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outputb
197:     ST  1,-5(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param 1
198:     LD  3,-2(1)	Load variable x
199:    LDC  4,1(6)	Load 1 
200:    XOR  3,3,4	Op XOR to get logical not 
201:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
202:     LD  3,-3(1)	Load variable y
* TOFF inc: -7
203:     LD  4,-7(1)	Pop left into ac1 
204:    AND  3,4,3	Op AND 
205:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
206:     LD  3,-4(1)	Load variable z
* TOFF inc: -7
207:     LD  4,-7(1)	Pop left into ac1 
208:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end outputb
209:    LDA  1,-5(1)	Ghost frame becomes new active frame 
210:    LDA  3,1(7)	Return address in ac 
211:    JMP  7,-195(7)	CALL outputb
212:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -5
* EXPRESSION 
* CALL outnl
213:     ST  1,-5(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -6
* TOFF dec room for return ptr: -7
* Param end outnl
214:    LDA  1,-5(1)	Ghost frame becomes new active frame 
215:    LDA  3,1(7)	Return address in ac 
216:    JMP  7,-183(7)	CALL outnl
217:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -5
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
218:    LDC  2,0(6)	Set return value to 0 
219:     LD  3,-1(1)	Load return address 
220:     LD  1,0(1)	Adjust fp 
221:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,221(7)	Jump to init [backpatch] 
* INIT 
222:    LDA  1,0(0)	set first frame at end of globals 
223:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
224:    LDA  3,1(7)	Return address in ac 
225:    JMP  7,-187(7)	Jump to main 
226:   HALT  0,0,0	DONE! 
* END INIT 
