* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  e0d.c-
* Date compiled:  Tue Dec  8 20:25:45 2026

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
 41:     ST  3,-2(1)	Store variable x
* WHILE 
 42:     LD  3,-2(1)	Load variable x
 43:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 44:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -4
 45:     LD  4,-4(1)	Pop left into ac1 
 46:    TLT  3,4,3	Op < 
 47:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
 49:    LDC  3,0(6)	Load integer constant 
 50:     ST  3,-3(1)	Store variable y
* WHILE 
 51:     LD  3,-3(1)	Load variable y
 52:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 53:    LDC  3,6(6)	Load integer constant 
* TOFF inc: -4
 54:     LD  4,-4(1)	Pop left into ac1 
 55:    TLT  3,4,3	Op < 
 56:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
* CALL output
 58:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 59:     LD  3,-3(1)	Load variable y
 60:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 61:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 62:    LDA  3,1(7)	Return address in ac 
 63:    JMP  7,-58(7)	CALL output
 64:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
* EXPRESSION 
* CALL outnl
 65:     ST  1,-4(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end outnl
 66:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 67:    LDA  3,1(7)	Return address in ac 
 68:    JMP  7,-35(7)	CALL outnl
 69:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -4
* IF 
 70:     LD  3,-3(1)	Load variable y
 71:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 72:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -4
 73:     LD  4,-4(1)	Pop left into ac1 
 74:    TEQ  3,4,3	Op == 
* THEN 
* BREAK 
 76:    JMP  7,-20(7)	break 
 75:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
 77:     LD  3,-3(1)	Load variable y
 78:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 79:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -4
 80:     LD  4,-4(1)	Pop left into ac1 
 81:    ADD  3,4,3	Op + 
 82:     ST  3,-3(1)	Store variable y
* TOFF set recover: -4
* END COMPOUND 
 83:    JMP  7,-33(7)	go to beginning of loop 
 57:    JMP  7,26(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL output
 84:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 85:     LD  3,-2(1)	Load variable x
 86:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 87:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 88:    LDA  3,1(7)	Return address in ac 
 89:    JMP  7,-84(7)	CALL output
 90:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
* IF 
 91:     LD  3,-2(1)	Load variable x
 92:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 93:    LDC  3,4(6)	Load integer constant 
* TOFF inc: -4
 94:     LD  4,-4(1)	Pop left into ac1 
 95:    TEQ  3,4,3	Op == 
* THEN 
* BREAK 
 97:    JMP  7,-50(7)	break 
 96:    JZR  3,1(7)	Jump around the THEN if false [backpatch] 
* END IF 
* EXPRESSION 
 98:     LD  3,-2(1)	Load variable x
 99:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
100:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -4
101:     LD  4,-4(1)	Pop left into ac1 
102:    ADD  3,4,3	Op + 
103:     ST  3,-2(1)	Store variable x
* TOFF set recover: -4
* END COMPOUND 
104:    JMP  7,-63(7)	go to beginning of loop 
 48:    JMP  7,56(7)	Jump past loop [backpatch] 
* END WHILE 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
105:    LDC  2,0(6)	Set return value to 0 
106:     LD  3,-1(1)	Load return address 
107:     LD  1,0(1)	Adjust fp 
108:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,108(7)	Jump to init [backpatch] 
* INIT 
109:    LDA  1,0(0)	set first frame at end of globals 
110:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
111:    LDA  3,1(7)	Return address in ac 
112:    JMP  7,-74(7)	Jump to main 
113:   HALT  0,0,0	DONE! 
* END INIT 
