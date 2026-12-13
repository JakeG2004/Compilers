* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  polynum.c-
* Date compiled:  Sun Dec 13 15:38:29 2026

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
* TOFF set begin temp space: -11
* Compound Body 
* EXPRESSION 
 40:    LDC  3,1(6)	Load integer constant 
 41:     ST  3,-2(1)	Store variable i
* EXPRESSION 
 42:    LDC  3,1(6)	Load integer constant 
 43:     ST  3,-8(1)	Store variable min
* WHILE 
 44:     LD  3,-2(1)	Load variable i
 45:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
 46:    LDC  3,2000(6)	Load integer constant 
* TOFF inc: -11
 47:     LD  4,-11(1)	Pop left into ac1 
 48:    TLT  3,4,3	Op < 
 49:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -11
* Compound Body 
* EXPRESSION 
 51:    LDC  3,2(6)	Load integer constant 
 52:     ST  3,-3(1)	Store variable m
* EXPRESSION 
 53:     LD  3,-3(1)	Load variable m
 54:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
 55:     LD  3,-3(1)	Load variable m
 56:     ST  3,-12(1)	Push left side 
* TOFF dec: -13
 57:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -12
 58:     LD  4,-12(1)	Pop left into ac1 
 59:    ADD  3,4,3	Op + 
* TOFF inc: -11
 60:     LD  4,-11(1)	Pop left into ac1 
 61:    MUL  3,4,3	Op * 
 62:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
 63:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -11
 64:     LD  4,-11(1)	Pop left into ac1 
 65:    DIV  3,4,3	Op / 
 66:     ST  3,-6(1)	Store variable tm
* EXPRESSION 
 67:     LD  3,-2(1)	Load variable i
 68:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
 69:     LD  3,-3(1)	Load variable m
 70:     ST  3,-12(1)	Push left side 
* TOFF dec: -13
 71:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -12
 72:     LD  4,-12(1)	Pop left into ac1 
 73:    ADD  3,4,3	Op + 
* TOFF inc: -11
 74:     LD  4,-11(1)	Pop left into ac1 
 75:    SUB  3,4,3	Op - 
 76:     ST  3,-5(1)	Store variable x
* EXPRESSION 
 77:     LD  3,-5(1)	Load variable x
 78:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
 79:     LD  3,-6(1)	Load variable tm
* TOFF inc: -11
 80:     LD  4,-11(1)	Pop left into ac1 
 81:    DIV  3,4,3	Op / 
 82:     ST  3,-4(1)	Store variable t
* EXPRESSION 
 83:    LDC  3,0(6)	Load integer constant 
 84:     ST  3,-7(1)	Store variable num
* WHILE 
 85:     LD  3,-4(1)	Load variable t
 86:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
 87:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -11
 88:     LD  4,-11(1)	Pop left into ac1 
 89:    TGT  3,4,3	Op > 
 90:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -11
* Compound Body 
* IF 
 92:     LD  3,-4(1)	Load variable t
 93:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
 94:     LD  3,-6(1)	Load variable tm
* TOFF inc: -11
 95:     LD  4,-11(1)	Pop left into ac1 
 96:    MUL  3,4,3	Op * 
 97:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
 98:     LD  3,-5(1)	Load variable x
* TOFF inc: -11
 99:     LD  4,-11(1)	Pop left into ac1 
100:    TEQ  3,4,3	Op == 
* THEN 
* EXPRESSION 
102:     LD  3,-7(1)	Load variable num
103:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
104:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -11
105:     LD  4,-11(1)	Pop left into ac1 
106:    ADD  3,4,3	Op + 
107:     ST  3,-7(1)	Store variable num
101:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
108:     LD  3,-3(1)	Load variable m
109:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
110:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -11
111:     LD  4,-11(1)	Pop left into ac1 
112:    ADD  3,4,3	Op + 
113:     ST  3,-3(1)	Store variable m
* EXPRESSION 
114:     LD  3,-3(1)	Load variable m
115:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
116:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -11
117:     LD  4,-11(1)	Pop left into ac1 
118:    ADD  3,4,3	Op + 
119:     ST  3,-9(1)	Store variable a
* EXPRESSION 
120:     LD  3,-3(1)	Load variable m
121:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
122:     LD  3,-3(1)	Load variable m
123:     ST  3,-12(1)	Push left side 
* TOFF dec: -13
124:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -12
125:     LD  4,-12(1)	Pop left into ac1 
126:    ADD  3,4,3	Op + 
* TOFF inc: -11
127:     LD  4,-11(1)	Pop left into ac1 
128:    MUL  3,4,3	Op * 
129:     ST  3,-10(1)	Store variable b
* EXPRESSION 
130:     LD  3,-3(1)	Load variable m
131:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
132:     LD  3,-3(1)	Load variable m
133:     ST  3,-12(1)	Push left side 
* TOFF dec: -13
134:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -12
135:     LD  4,-12(1)	Pop left into ac1 
136:    ADD  3,4,3	Op + 
* TOFF inc: -11
137:     LD  4,-11(1)	Pop left into ac1 
138:    MUL  3,4,3	Op * 
139:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
140:    LDC  3,1(6)	Load integer constant 
141:     ST  3,-12(1)	Push left side 
* TOFF dec: -13
142:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -12
143:     LD  4,-12(1)	Pop left into ac1 
144:    ADD  3,4,3	Op + 
* TOFF inc: -11
145:     LD  4,-11(1)	Pop left into ac1 
146:    DIV  3,4,3	Op / 
147:     ST  3,-6(1)	Store variable tm
* EXPRESSION 
148:     LD  3,-2(1)	Load variable i
149:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
150:     LD  3,-3(1)	Load variable m
151:     ST  3,-12(1)	Push left side 
* TOFF dec: -13
152:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -12
153:     LD  4,-12(1)	Pop left into ac1 
154:    ADD  3,4,3	Op + 
* TOFF inc: -11
155:     LD  4,-11(1)	Pop left into ac1 
156:    SUB  3,4,3	Op - 
157:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
158:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -11
159:     LD  4,-11(1)	Pop left into ac1 
160:    ADD  3,4,3	Op + 
161:     ST  3,-5(1)	Store variable x
* EXPRESSION 
162:     LD  3,-5(1)	Load variable x
163:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
164:     LD  3,-6(1)	Load variable tm
* TOFF inc: -11
165:     LD  4,-11(1)	Pop left into ac1 
166:    DIV  3,4,3	Op / 
167:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
168:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -11
169:     LD  4,-11(1)	Pop left into ac1 
170:    MUL  3,4,3	Op * 
171:     ST  3,-4(1)	Store variable t
* TOFF set recover: -11
* END COMPOUND 
172:    JMP  7,-88(7)	go to beginning of loop 
 91:    JMP  7,81(7)	Jump past loop [backpatch] 
* END WHILE 
* IF 
173:     LD  3,-7(1)	Load variable num
174:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
175:     LD  3,-8(1)	Load variable min
* TOFF inc: -11
176:     LD  4,-11(1)	Pop left into ac1 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -11
* Compound Body 
* EXPRESSION 
* CALL output
178:     ST  1,-11(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -12
* TOFF dec room for return ptr: -13
* Param 1
179:     LD  3,-7(1)	Load variable num
180:     ST  3,-13(1)	Push parameter 
* TOFF parm dec: -14
* Param end output
181:    LDA  1,-11(1)	Ghost frame becomes new active frame 
182:    LDA  3,1(7)	Return address in ac 
183:    JMP  7,-178(7)	CALL output
184:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -11
* EXPRESSION 
* CALL output
185:     ST  1,-11(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -12
* TOFF dec room for return ptr: -13
* Param 1
186:     LD  3,-2(1)	Load variable i
187:     ST  3,-13(1)	Push parameter 
* TOFF parm dec: -14
* Param end output
188:    LDA  1,-11(1)	Ghost frame becomes new active frame 
189:    LDA  3,1(7)	Return address in ac 
190:    JMP  7,-185(7)	CALL output
191:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -11
* EXPRESSION 
* CALL output
192:     ST  1,-11(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -12
* TOFF dec room for return ptr: -13
* Param 1
193:    LDC  3,11111111(6)	Load integer constant 
194:     ST  3,-13(1)	Push parameter 
* TOFF parm dec: -14
* Param end output
195:    LDA  1,-11(1)	Ghost frame becomes new active frame 
196:    LDA  3,1(7)	Return address in ac 
197:    JMP  7,-192(7)	CALL output
198:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -11
* EXPRESSION 
199:     LD  3,-7(1)	Load variable num
200:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
201:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -11
202:     LD  4,-11(1)	Pop left into ac1 
203:    ADD  3,4,3	Op + 
204:     ST  3,-8(1)	Store variable min
* TOFF set recover: -11
* END COMPOUND 
177:    JZR  3,27(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
205:     LD  3,-2(1)	Load variable i
206:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
207:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -11
208:     LD  4,-11(1)	Pop left into ac1 
209:    ADD  3,4,3	Op + 
210:     ST  3,-2(1)	Store variable i
* TOFF set recover: -11
* END COMPOUND 
211:    JMP  7,-168(7)	go to beginning of loop 
 50:    JMP  7,161(7)	Jump past loop [backpatch] 
* END WHILE 
* RETURN 
212:    LDC  3,0(6)	Load integer constant 
213:    LDA  2,0(3)	Copy result to return register 
214:     LD  3,-1(1)	Load return address 
215:     LD  1,0(1)	Adjust fp 
216:    JMP  7,0(3)	Return 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
217:    LDC  2,0(6)	Set return value to 0 
218:     LD  3,-1(1)	Load return address 
219:     LD  1,0(1)	Adjust fp 
220:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,220(7)	Jump to init [backpatch] 
* INIT 
221:    LDA  1,0(0)	set first frame at end of globals 
222:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
223:    LDA  3,1(7)	Return address in ac 
224:    JMP  7,-186(7)	Jump to main 
225:   HALT  0,0,0	DONE! 
* END INIT 
