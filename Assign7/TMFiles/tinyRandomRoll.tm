* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  tinyRandomRoll.c-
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
* FUNCTION main
* TOFF set beginning of frame: -2
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
 40:    LDC  3,0(6)	Load integer constant 
 41:     ST  3,-3(1)	Store variable sum
 42:     ST  3,-2(1)	Store variable i
* WHILE 
 43:     LD  3,-2(1)	Load variable i
 44:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 45:    LDC  3,1000(6)	Load integer constant 
* TOFF inc: -4
 46:     LD  4,-4(1)	Pop left into ac1 
 47:    TLT  3,4,3	Op < 
 48:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
 50:    LDC  3,6(6)	Load integer constant 
 51:    RND  3,3,6	Op ? 
 52:     LD  4,-3(1)	load lhs variable sum
 53:    ADD  3,4,3	op += 
 54:     ST  3,-3(1)	Store variable sum
* EXPRESSION 
 55:     LD  3,-2(1)	load lhs variable i
 56:    LDA  3,1(3)	increment value of i
 57:     ST  3,-2(1)	Store variable i
* TOFF set recover: -4
* END COMPOUND 
 58:    JMP  7,-16(7)	go to beginning of loop 
 49:    JMP  7,9(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL outputb
 59:     ST  1,-4(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 60:    LDC  3,1(6)	Load Boolean constant 
 61:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end outputb
 62:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 63:    LDA  3,1(7)	Return address in ac 
 64:    JMP  7,-48(7)	CALL outputb
 65:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -4
* EXPRESSION 
* CALL outputb
 66:     ST  1,-4(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 67:    LDC  3,2300(6)	Load integer constant 
 68:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 69:     LD  3,-3(1)	Load variable sum
* TOFF inc: -6
 70:     LD  4,-6(1)	Pop left into ac1 
 71:    TLT  3,4,3	Op < 
 72:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 73:     LD  3,-3(1)	Load variable sum
 74:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 75:    LDC  3,2700(6)	Load integer constant 
* TOFF inc: -7
 76:     LD  4,-7(1)	Pop left into ac1 
 77:    TLT  3,4,3	Op < 
* TOFF inc: -6
 78:     LD  4,-6(1)	Pop left into ac1 
 79:    AND  3,4,3	Op AND 
 80:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end outputb
 81:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-67(7)	CALL outputb
 84:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -4
* EXPRESSION 
* CALL outnl
 85:     ST  1,-4(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end outnl
 86:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 87:    LDA  3,1(7)	Return address in ac 
 88:    JMP  7,-55(7)	CALL outnl
 89:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -4
* EXPRESSION 
* CALL outputb
 90:     ST  1,-4(1)	Store fp in ghost frame for outputb
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 91:    LDC  3,3(6)	Load integer constant 
 92:    RND  3,3,6	Op ? 
 93:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 94:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -6
 95:     LD  4,-6(1)	Pop left into ac1 
 96:    TLT  3,4,3	Op < 
 97:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end outputb
 98:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 99:    LDA  3,1(7)	Return address in ac 
100:    JMP  7,-84(7)	CALL outputb
101:    LDA  3,0(2)	Save the result in ac 
* Call end outputb
* TOFF set before ghost frame: -4
* EXPRESSION 
* CALL outnl
102:     ST  1,-4(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end outnl
103:    LDA  1,-4(1)	Ghost frame becomes new active frame 
104:    LDA  3,1(7)	Return address in ac 
105:    JMP  7,-72(7)	CALL outnl
106:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -4
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
107:    LDC  2,0(6)	Set return value to 0 
108:     LD  3,-1(1)	Load return address 
109:     LD  1,0(1)	Adjust fp 
110:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,110(7)	Jump to init [backpatch] 
* INIT 
111:    LDA  1,0(0)	set first frame at end of globals 
112:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
113:    LDA  3,1(7)	Return address in ac 
114:    JMP  7,-76(7)	Jump to main 
115:   HALT  0,0,0	DONE! 
* END INIT 
