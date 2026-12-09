* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  gcdsm.c-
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
* FUNCTION gcd
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* IF 
 40:     LD  3,-3(1)	Load variable v
 41:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 42:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -4
 43:     LD  4,-4(1)	Pop left into ac1 
 44:    TEQ  3,4,3	Op == 
* THEN 
* RETURN 
 46:     LD  3,-2(1)	Load variable u
 47:    LDA  2,0(3)	Copy result to return register 
 48:     LD  3,-1(1)	Load return address 
 49:     LD  1,0(1)	Adjust fp 
 50:    JMP  7,0(3)	Return 
 45:    JZR  3,6(7)	Jump around the THEN if false [backpatch] 
* ELSE 
* RETURN 
* CALL gcd
 52:     ST  1,-4(1)	Store fp in ghost frame for gcd
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 53:     LD  3,-3(1)	Load variable v
 54:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param 2
 55:     LD  3,-2(1)	Load variable u
 56:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 57:     LD  3,-3(1)	Load variable v
* TOFF inc: -7
 58:     LD  4,-7(1)	Pop left into ac1 
 59:    MOD  3,4,3	Op % 
 60:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end gcd
 61:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 62:    LDA  3,1(7)	Return address in ac 
 63:    JMP  7,-25(7)	CALL gcd
 64:    LDA  3,0(2)	Save the result in ac 
* Call end gcd
* TOFF set before ghost frame: -4
 65:    LDA  2,0(3)	Copy result to return register 
 66:     LD  3,-1(1)	Load return address 
 67:     LD  1,0(1)	Adjust fp 
 68:    JMP  7,0(3)	Return 
 51:    JMP  7,17(7)	Jump around the ELSE [backpatch] 
* END IF 
* Add standard closing in case there is no return statement 
 69:    LDC  2,0(6)	Set return value to 0 
 70:     LD  3,-1(1)	Load return address 
 71:     LD  1,0(1)	Adjust fp 
 72:    JMP  7,0(3)	Return 
* END FUNCTION gcd
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 73:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
* CALL input
 74:     ST  1,-4(1)	Store fp in ghost frame for input
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end input
 75:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 76:    LDA  3,1(7)	Return address in ac 
 77:    JMP  7,-77(7)	CALL input
 78:    LDA  3,0(2)	Save the result in ac 
* Call end input
* TOFF set before ghost frame: -4
 79:     ST  3,-2(1)	Store variable x
* EXPRESSION 
* CALL input
 80:     ST  1,-4(1)	Store fp in ghost frame for input
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param end input
 81:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-83(7)	CALL input
 84:    LDA  3,0(2)	Save the result in ac 
* Call end input
* TOFF set before ghost frame: -4
 85:     ST  3,-3(1)	Store variable y
* EXPRESSION 
* CALL output
 86:     ST  1,-4(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
* CALL gcd
 87:     ST  1,-6(1)	Store fp in ghost frame for gcd
* TOFF dec room for fp: -7
* TOFF dec room for return ptr: -8
* Param 1
 88:     LD  3,-2(1)	Load variable x
 89:     ST  3,-8(1)	Push parameter 
* TOFF parm dec: -9
* Param 2
 90:     LD  3,-3(1)	Load variable y
 91:     ST  3,-9(1)	Push parameter 
* TOFF parm dec: -10
* Param end gcd
 92:    LDA  1,-6(1)	Ghost frame becomes new active frame 
 93:    LDA  3,1(7)	Return address in ac 
 94:    JMP  7,-56(7)	CALL gcd
 95:    LDA  3,0(2)	Save the result in ac 
* Call end gcd
* TOFF set before ghost frame: -6
 96:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param end output
 97:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 98:    LDA  3,1(7)	Return address in ac 
 99:    JMP  7,-94(7)	CALL output
100:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -4
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
101:    LDC  2,0(6)	Set return value to 0 
102:     LD  3,-1(1)	Load return address 
103:     LD  1,0(1)	Adjust fp 
104:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,104(7)	Jump to init [backpatch] 
* INIT 
105:    LDA  1,0(0)	set first frame at end of globals 
106:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
107:    LDA  3,1(7)	Return address in ac 
108:    JMP  7,-36(7)	Jump to main 
109:   HALT  0,0,0	DONE! 
* END INIT 
