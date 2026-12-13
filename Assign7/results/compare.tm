* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  compare.c-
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
 52:    LDC  3,2(6)	Load integer constant 
 53:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 54:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
 55:     LD  4,-4(1)	Pop left into ac1 
 56:    TLT  3,4,3	Op < 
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
 63:    LDC  3,3(6)	Load integer constant 
 64:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 65:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
 66:     LD  4,-4(1)	Pop left into ac1 
 67:    TLT  3,4,3	Op < 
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
 78:    TEQ  3,4,3	Op == 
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
* CALL outputb
 84:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 85:    LDC  3,2(6)	Load integer constant 
 86:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 87:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
 88:     LD  4,-4(1)	Pop left into ac1 
 89:    TEQ  3,4,3	Op == 
 90:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
 91:    LDA  1,-2(1)	Ghost frame becomes new active frame 
 92:    LDA  3,1(7)	Return address in ac 
 93:    JMP  7,-77(7)	CALL outputb
 94:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
 95:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
 96:    LDC  3,3(6)	Load integer constant 
 97:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 98:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
 99:     LD  4,-4(1)	Pop left into ac1 
100:    TEQ  3,4,3	Op == 
101:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
102:    LDA  1,-2(1)	Ghost frame becomes new active frame 
103:    LDA  3,1(7)	Return address in ac 
104:    JMP  7,-88(7)	CALL outputb
105:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
106:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
107:    LDC  3,1(6)	Load integer constant 
108:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
109:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
110:     LD  4,-4(1)	Pop left into ac1 
111:    TGT  3,4,3	Op > 
112:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
113:    LDA  1,-2(1)	Ghost frame becomes new active frame 
114:    LDA  3,1(7)	Return address in ac 
115:    JMP  7,-99(7)	CALL outputb
116:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
117:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
118:    LDC  3,2(6)	Load integer constant 
119:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
120:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
121:     LD  4,-4(1)	Pop left into ac1 
122:    TGT  3,4,3	Op > 
123:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
124:    LDA  1,-2(1)	Ghost frame becomes new active frame 
125:    LDA  3,1(7)	Return address in ac 
126:    JMP  7,-110(7)	CALL outputb
127:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
128:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
129:    LDC  3,3(6)	Load integer constant 
130:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
131:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
132:     LD  4,-4(1)	Pop left into ac1 
133:    TGT  3,4,3	Op > 
134:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
135:    LDA  1,-2(1)	Ghost frame becomes new active frame 
136:    LDA  3,1(7)	Return address in ac 
137:    JMP  7,-121(7)	CALL outputb
138:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
139:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
140:    LDC  3,1(6)	Load integer constant 
141:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
142:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
143:     LD  4,-4(1)	Pop left into ac1 
144:    TLE  3,4,3	Op <= 
145:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
146:    LDA  1,-2(1)	Ghost frame becomes new active frame 
147:    LDA  3,1(7)	Return address in ac 
148:    JMP  7,-132(7)	CALL outputb
149:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
150:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
151:    LDC  3,2(6)	Load integer constant 
152:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
153:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
154:     LD  4,-4(1)	Pop left into ac1 
155:    TLE  3,4,3	Op <= 
156:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
157:    LDA  1,-2(1)	Ghost frame becomes new active frame 
158:    LDA  3,1(7)	Return address in ac 
159:    JMP  7,-143(7)	CALL outputb
160:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
161:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
162:    LDC  3,3(6)	Load integer constant 
163:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
164:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
165:     LD  4,-4(1)	Pop left into ac1 
166:    TLE  3,4,3	Op <= 
167:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
168:    LDA  1,-2(1)	Ghost frame becomes new active frame 
169:    LDA  3,1(7)	Return address in ac 
170:    JMP  7,-154(7)	CALL outputb
171:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
172:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
173:    LDC  3,1(6)	Load integer constant 
174:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
175:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
176:     LD  4,-4(1)	Pop left into ac1 
177:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
178:    LDA  1,-2(1)	Ghost frame becomes new active frame 
179:    LDA  3,1(7)	Return address in ac 
180:    JMP  7,-164(7)	CALL outputb
181:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
182:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
183:    LDC  3,2(6)	Load integer constant 
184:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
185:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
186:     LD  4,-4(1)	Pop left into ac1 
187:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
188:    LDA  1,-2(1)	Ghost frame becomes new active frame 
189:    LDA  3,1(7)	Return address in ac 
190:    JMP  7,-174(7)	CALL outputb
191:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
192:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
193:    LDC  3,3(6)	Load integer constant 
194:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
195:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
196:     LD  4,-4(1)	Pop left into ac1 
197:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
198:    LDA  1,-2(1)	Ghost frame becomes new active frame 
199:    LDA  3,1(7)	Return address in ac 
200:    JMP  7,-184(7)	CALL outputb
201:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
202:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
203:    LDC  3,1(6)	Load integer constant 
204:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
205:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
206:     LD  4,-4(1)	Pop left into ac1 
207:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
208:    LDA  1,-2(1)	Ghost frame becomes new active frame 
209:    LDA  3,1(7)	Return address in ac 
210:    JMP  7,-194(7)	CALL outputb
211:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
212:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
213:    LDC  3,2(6)	Load integer constant 
214:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
215:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
216:     LD  4,-4(1)	Pop left into ac1 
217:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
218:    LDA  1,-2(1)	Ghost frame becomes new active frame 
219:    LDA  3,1(7)	Return address in ac 
220:    JMP  7,-204(7)	CALL outputb
221:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* EXPRESSION 
* CALL outputb
222:     ST  1,-2(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -3
* TOFF dec room for return ptr: -4
* Param 1
223:    LDC  3,3(6)	Load integer constant 
224:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
225:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
226:     LD  4,-4(1)	Pop left into ac1 
227:     ST  3,-4(1)	Push parameter 
* TOFF parm dec: -5
* Param end outputb
228:    LDA  1,-2(1)	Ghost frame becomes new active frame 
229:    LDA  3,1(7)	Return address in ac 
230:    JMP  7,-214(7)	CALL outputb
231:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -2
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
232:    LDC  2,0(6)	Set return value to 0 
233:     LD  3,-1(1)	Load return address 
234:     LD  1,0(1)	Adjust fp 
235:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,235(7)	Jump to init [backpatch] 
* INIT 
236:    LDA  1,0(0)	set first frame at end of globals 
237:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
238:    LDA  3,1(7)	Return address in ac 
239:    JMP  7,-201(7)	Jump to main 
240:   HALT  0,0,0	DONE! 
* END INIT 
