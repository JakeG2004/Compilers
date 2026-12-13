* C- compiler version C-F26 
* Built: Dec 13, 2026 
* Author: Jake Gendreau 
* File compiled:  h06.c-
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
* FUNCTION cat
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* IF 
 40:     LD  3,-3(1)	Load variable y
 41:     ST  3,-4(1)	Push left side 
* TOFF dec: -5
 42:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -4
 43:     LD  4,-4(1)	Pop left into ac1 
* THEN 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* EXPRESSION 
 45:     LD  3,-3(1)	Load variable y
 46:     ST  3,-4(1)	Push index 
* TOFF dec: -5
 47:     LD  3,-3(1)	Load variable y
* TOFF inc: -4
 48:     LD  4,-4(1)	Pop index 
 49:     LD  5,-2(1)	Load address of base of array x
 50:    SUB  5,5,4	Compute offset of value 
 51:     ST  3,0(5)	Store variable x
* EXPRESSION 
* CALL cat
 52:     ST  1,-4(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -5
* TOFF dec room for return ptr: -6
* Param 1
 53:     LD  3,-2(1)	Load address of base of array x
 54:     ST  3,-6(1)	Push parameter 
* TOFF parm dec: -7
* Param 2
 55:     LD  3,-3(1)	Load variable y
 56:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 57:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -7
 58:     LD  4,-7(1)	Pop left into ac1 
 59:    SUB  3,4,3	Op - 
 60:     ST  3,-7(1)	Push parameter 
* TOFF parm dec: -8
* Param end cat
 61:    LDA  1,-4(1)	Ghost frame becomes new active frame 
 62:    LDA  3,1(7)	Return address in ac 
 63:    JMP  7,-25(7)	CALL cat
 64:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -4
* TOFF set recover: -4
* END COMPOUND 
 44:    JZR  3,20(7)	Jump around the THEN if false [backpatch] 
* END IF 
* RETURN 
 65:     LD  3,-1(1)	Load return address 
 66:     LD  1,0(1)	Adjust fp 
 67:    JMP  7,0(3)	Return 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 68:    LDC  2,0(6)	Set return value to 0 
 69:     LD  3,-1(1)	Load return address 
 70:     LD  1,0(1)	Adjust fp 
 71:    JMP  7,0(3)	Return 
* END FUNCTION cat
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 72:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -22
* Init local symbol  x
 73:    LDC  3,18(6)	init size of array x
 74:     ST  3,-2(1)	save size of array x
* Compound Body 
* EXPRESSION 
 75:    LDC  3,12(6)	Load integer constant 
 76:     ST  3,-21(1)	Store variable y
* EXPRESSION 
* CALL cat
 77:     ST  1,-22(1)	Store fp in ghost frame for cat
* TOFF dec room for fp: -23
* TOFF dec room for return ptr: -24
* Param 1
 78:    LDA  3,-3(1)	Load address of base of array x
 79:     ST  3,-24(1)	Push parameter 
* TOFF parm dec: -25
* Param 2
 80:     LD  3,-21(1)	Load variable y
 81:     ST  3,-25(1)	Push parameter 
* TOFF parm dec: -26
* Param end cat
 82:    LDA  1,-22(1)	Ghost frame becomes new active frame 
 83:    LDA  3,1(7)	Return address in ac 
 84:    JMP  7,-46(7)	CALL cat
 85:    LDA  3,0(2)	Save the result in ac 
* Call end cat
* TOFF set before ghost frame: -22
* WHILE 
 86:     LD  3,-21(1)	Load variable y
 87:     ST  3,-22(1)	Push left side 
* TOFF dec: -23
 88:    LDC  3,0(6)	Load integer constant 
* TOFF inc: -22
 89:     LD  4,-22(1)	Pop left into ac1 
 90:    JNZ  3,1(7)	Jump to while part 
* DO 
* COMPOUND 
* TOFF set begin temp space: -22
* Compound Body 
* EXPRESSION 
* CALL output
 92:     ST  1,-22(1)	Store fp in ghost frame for output
* TOFF dec room for fp: -23
* TOFF dec room for return ptr: -24
* Param 1
 93:     LD  3,-21(1)	Load variable y
 94:     ST  3,-24(1)	Push parameter 
* TOFF parm dec: -25
* Param end output
 95:    LDA  1,-22(1)	Ghost frame becomes new active frame 
 96:    LDA  3,1(7)	Return address in ac 
 97:    JMP  7,-92(7)	CALL output
 98:    LDA  3,0(2)	Save the result in ac 
* Call end output
* TOFF set before ghost frame: -22
* EXPRESSION 
* CALL outnl
 99:     ST  1,-22(1)	Store fp in ghost frame for outnl
* TOFF dec room for fp: -23
* TOFF dec room for return ptr: -24
* Param end outnl
100:    LDA  1,-22(1)	Ghost frame becomes new active frame 
101:    LDA  3,1(7)	Return address in ac 
102:    JMP  7,-69(7)	CALL outnl
103:    LDA  3,0(2)	Save the result in ac 
* Call end outnl
* TOFF set before ghost frame: -22
* EXPRESSION 
104:     LD  3,-21(1)	Load variable y
105:     ST  3,-22(1)	Push left side 
* TOFF dec: -23
106:    LDC  3,1(6)	Load integer constant 
* TOFF inc: -22
107:     LD  4,-22(1)	Pop left into ac1 
108:    SUB  3,4,3	Op - 
109:     ST  3,-21(1)	Store variable y
* TOFF set recover: -22
* END COMPOUND 
110:    JMP  7,-25(7)	go to beginning of loop 
 91:    JMP  7,19(7)	Jump past loop [backpatch] 
* END WHILE 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
111:    LDC  2,0(6)	Set return value to 0 
112:     LD  3,-1(1)	Load return address 
113:     LD  1,0(1)	Adjust fp 
114:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,114(7)	Jump to init [backpatch] 
* INIT 
115:    LDA  1,0(0)	set first frame at end of globals 
116:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
117:    LDA  3,1(7)	Return address in ac 
118:    JMP  7,-47(7)	Jump to main 
119:   HALT  0,0,0	DONE! 
* END INIT 
