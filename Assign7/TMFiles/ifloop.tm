* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  ifloop.c-
* Date compiled:  Tue Dec  8 20:25:46 2026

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
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
 40:    LDC  3,0(6)	Load integer constant 
 41:     ST  3,-2(1)	Store variable i
* WHILE 
 42:    LDC  3,1(6)	Load Boolean constant 
 43:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* IF 
 45:     LD  3,-2(1)	Load variable i
 46:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 47:    LDC  3,2(6)	Load integer constant 
* TOFF inc: -4
 48:     LD  4,-4(1)	Pop left into ac1 
 49:    TGT  3,4,3	Op > 
* THEN 
* IF 
 51:     LD  3,-2(1)	Load variable i
 52:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 53:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -4
 54:     LD  4,-4(1)	Pop left into ac1 
 55:    TLT  3,4,3	Op < 
* THEN 
* EXPRESSION 
* CALL output
 57:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 58:    LDC  3,3(6)	Load integer constant 
 59:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 60:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 61:    LDA  3,1(7)	Return address in ac 
 62:    JMP  7,-57(7)	CALL output
 63:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
 56:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
* CALL output
 65:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 66:    LDC  3,4(6)	Load integer constant 
 67:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 68:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 69:    LDA  3,1(7)	Return address in ac 
 70:    JMP  7,-65(7)	CALL output
 71:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
 64:    JMP  7,7(7)	Jump around the ELSE [backpatch] 
* END IF 
 50:    JZR  3,22(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* IF 
 73:     LD  3,-2(1)	Load variable i
 74:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 75:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -4
 76:     LD  4,-4(1)	Pop left into ac1 
 77:    TGT  3,4,3	Op > 
* THEN 
* EXPRESSION 
* CALL output
 79:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 80:    LDC  3,2(6)	Load integer constant 
 81:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 82:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 83:    LDA  3,1(7)	Return address in ac 
 84:    JMP  7,-79(7)	CALL output
 85:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
 78:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
* CALL output
 87:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 88:    LDC  3,1(6)	Load integer constant 
 89:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 90:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 91:    LDA  3,1(7)	Return address in ac 
 92:    JMP  7,-87(7)	CALL output
 93:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
 86:    JMP  7,7(7)	Jump around the ELSE [backpatch] 
* END IF 
 72:    JMP  7,21(7)	Jump around the ELSE [backpatch] 
* END IF 
* EXPRESSION 
 94:     LD  3,-2(1)	Load variable i
 95:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 96:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -4
 97:     LD  4,-4(1)	Pop left into ac1 
 98:    ADD  3,4,3	Op + 
 99:     ST  3,-2(1)	Store variable i
* IF 
100:     LD  3,-2(1)	Load variable i
101:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
102:    LDC  3,10(6)	Load integer constant 
* TOFF inc: -4
103:     LD  4,-4(1)	Pop left into ac1 
104:    TGT  3,4,3	Op > 
* THEN 
* BREAK 
106:    JMP  7,-63(7)	break 
105:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
* TOFF set recover: -4
* END COMPOUND 
107:    JMP  7,-66(7)	go to beginning of loop 
 44:    JMP  7,63(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL outnl
108:     ST  1,-4(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end outnl
109:    LDA  1,-4(1)	Ghost frame becomes new active frame 
110:    LDA  3,1(7)	Return address in ac 
111:    JMP  7,-78(7)	CALL outnl
112:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -4
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
113:    LDC  2,0(6)	Set return value to 0 
114:     LD  3,-1(1)	Load return address 
115:     LD  1,0(1)	Adjust fp 
116:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,116(7)	Jump to init [backpatch] 
* INIT 
117:    LDA  1,0(0)	set first frame at end of globals 
118:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
119:    LDA  3,1(7)	Return address in ac 
120:    JMP  7,-82(7)	Jump to main 
121:   HALT  0,0,0	DONE! 
* END INIT 
