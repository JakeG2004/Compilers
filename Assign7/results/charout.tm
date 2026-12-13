* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  charout.c-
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
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
 40:    LDC  3,1(6)	Load integer constant 
 41:     ST  3,-4(1)	Store variable k
* WHILE 
 42:     LD  3,-4(1)	Load variable k
 43:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 44:     LD  3,-5(1)	Load variable max
* TOFF inc: -6
 45:     LD  4,-6(1)	Pop left into ac1 
 46:    TLT  3,4,3	Op < 
 47:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* EXPRESSION 
 49:    LDC  3,0(6)	Load integer constant 
 50:     ST  3,-3(1)	Store variable i
* WHILE 
 51:     LD  3,-3(1)	Load variable i
 52:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 53:     LD  3,-5(1)	Load variable max
* TOFF inc: -6
 54:     LD  4,-6(1)	Pop left into ac1 
 55:    TLT  3,4,3	Op < 
 56:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -6
* Compound Body 
* IF 
 58:     LD  3,-3(1)	Load variable i
 59:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 60:     LD  3,-4(1)	Load variable k
* TOFF inc: -6
 61:     LD  4,-6(1)	Pop left into ac1 
 62:    MOD  3,4,3	Op % 
 63:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 64:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -6
 65:     LD  4,-6(1)	Pop left into ac1 
 66:    TEQ  3,4,3	Op == 
* THEN 
* EXPRESSION 
* CALL outputc
 68:     ST  1,-6(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 69:    LDC  3,88(6)	Load char constant 
 70:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputc
 71:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 72:    LDA  3,1(7)	Return address in ac 
 73:    JMP  7,-46(7)	CALL outputc
 74:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -6
 67:    JZR  3,8(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* EXPRESSION 
* CALL outputc
 76:     ST  1,-6(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 77:    LDC  3,32(6)	Load char constant 
 78:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputc
 79:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 80:    LDA  3,1(7)	Return address in ac 
 81:    JMP  7,-54(7)	CALL outputc
 82:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -6
 75:    JMP  7,7(7)	Jump around the ELSE [backpatch] 
* END IF 
* EXPRESSION 
 83:     LD  3,-3(1)	load lhs variable i
 84:    LDA  3,1(3)	increment value of i
 85:     ST  3,-3(1)	Store variable i
* TOFF set recover: -6
* END COMPOUND 
 86:    JMP  7,-36(7)	go to beginning of loop 
 57:    JMP  7,29(7)	Jump past loop [backpatch] 
* END WHILE 
* EXPRESSION 
* CALL outputc
 87:     ST  1,-6(1)	Store fp in ghost frame for outputc
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 88:    LDC  3,10(6)	Load char constant 
 89:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param end outputc
 90:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 91:    LDA  3,1(7)	Return address in ac 
 92:    JMP  7,-65(7)	CALL outputc
 93:    LDA  3,0(2)	Save the result in ac 
* Call end outputc
* TOFF set before ghost frame: -6
* EXPRESSION 
 94:     LD  3,-4(1)	load lhs variable k
 95:    LDA  3,1(3)	increment value of k
 96:     ST  3,-4(1)	Store variable k
* TOFF set recover: -6
* END COMPOUND 
 97:    JMP  7,-56(7)	go to beginning of loop 
 48:    JMP  7,49(7)	Jump past loop [backpatch] 
* END WHILE 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 98:    LDC  2,0(6)	Set return value to 0 
 99:     LD  3,-1(1)	Load return address 
100:     LD  1,0(1)	Adjust fp 
101:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,101(7)	Jump to init [backpatch] 
* INIT 
102:    LDA  1,0(0)	set first frame at end of globals 
103:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
104:    LDA  3,1(7)	Return address in ac 
105:    JMP  7,-67(7)	Jump to main 
106:   HALT  0,0,0	DONE! 
* END INIT 
