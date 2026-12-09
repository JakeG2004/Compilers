* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  factr.c-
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
* FUNCTION fact
* TOFF set beginning of frame: -3
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* IF 
 40:     LD  3,-2(1)	Load variable n
 41:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 42:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -3
 43:     LD  4,-3(1)	Pop left into ac1 
 44:    TLE  3,4,3	Op <= 
* THEN 
* RETURN 
 46:    LDC  3,1(6)	Load integer constant 
 47:    LDA  2,0(3)	Copy result to return register 
 48:     LD  3,-1(1)	Load return address 
 49:     LD  1,0(1)	Adjust fp 
 50:    JMP  7,0(3)	Return 
 45:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* RETURN 
* CALL fact
 52:     ST  1,-3(1)	Store fp in ghost frame for fact
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 53:     LD  3,-2(1)	Load variable n
 54:     ST  3,-5(1)	Push left side 
* TOFF dec: -6
 55:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -5
 56:     LD  4,-5(1)	Pop left into ac1 
 57:    SUB  3,4,3	Op - 
 58:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end fact
 59:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 60:    LDA  3,1(7)	Return address in ac 
 61:    JMP  7,-23(7)	CALL fact
 62:    LDA  3,0(2)	Save the result in ac 
* Call end fact
* TOFF set before ghost frame: -3
 63:     ST  3,-3(1)	Push left side 
* TOFF dec: -4
 64:     LD  3,-2(1)	Load variable n
* TOFF inc: -3
 65:     LD  4,-3(1)	Pop left into ac1 
 66:    MUL  3,4,3	Op * 
 67:    LDA  2,0(3)	Copy result to return register 
 68:     LD  3,-1(1)	Load return address 
 69:     LD  1,0(1)	Adjust fp 
 70:    JMP  7,0(3)	Return 
 51:    JMP  7,19(7)	Jump around the ELSE [backpatch] 
* END IF 
* TOFF set recover: -3
* END COMPOUND 
* Add standard closing in case there is no return statement 
 71:    LDC  2,0(6)	Set return value to 0 
 72:     LD  3,-1(1)	Load return address 
 73:     LD  1,0(1)	Adjust fp 
 74:    JMP  7,0(3)	Return 
* END FUNCTION fact
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 75:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -3
* Compound Body 
* EXPRESSION 
* CALL fact
 76:     ST  1,-3(1)	Store fp in ghost frame for fact
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 77:    LDC  3,10(6)	Load integer constant 
 78:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end fact
 79:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 80:    LDA  3,1(7)	Return address in ac 
 81:    JMP  7,-43(7)	CALL fact
 82:    LDA  3,0(2)	Save the result in ac 
* Call end fact
* TOFF set before ghost frame: -3
 83:     ST  3,-2(1)	Store variable n
* EXPRESSION 
* CALL output
 84:     ST  1,-3(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param 1
 85:     LD  3,-2(1)	Load variable n
 86:     ST  3,-5(1)	Push parameter 
* TOFF parm dec: -6
* Param end output
 87:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 88:    LDA  3,1(7)	Return address in ac 
 89:    JMP  7,-84(7)	CALL output
 90:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -3
* EXPRESSION 
* CALL outnl
 91:     ST  1,-3(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -4
* TOFF dec room for return ptr: -5
* Param end outnl
 92:    LDA  1,-3(1)	Ghost frame becomes new active frame 
 93:    LDA  3,1(7)	Return address in ac 
 94:    JMP  7,-61(7)	CALL outnl
 95:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -3
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 96:    LDC  2,0(6)	Set return value to 0 
 97:     LD  3,-1(1)	Load return address 
 98:     LD  1,0(1)	Adjust fp 
 99:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,99(7)	Jump to init [backpatch] 
* INIT 
100:    LDA  1,0(0)	set first frame at end of globals 
101:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
102:    LDA  3,1(7)	Return address in ac 
103:    JMP  7,-29(7)	Jump to main 
104:   HALT  0,0,0	DONE! 
* END INIT 
