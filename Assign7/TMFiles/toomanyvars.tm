* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  toomanyvars.c-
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
* FUNCTION eyesea
* TOFF set beginning of frame: -4
 39:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* COMPOUND 
* TOFF set begin temp space: -4
* Compound Body 
* TOFF set recover: -4
* END COMPOUND 
* TOFF set recover: -4
* END COMPOUND 
* Add standard closing in case there is no return statement 
 40:    LDC  2,0(6)	Set return value to 0 
 41:     LD  3,-1(1)	Load return address 
 42:     LD  1,0(1)	Adjust fp 
 43:    JMP  7,0(3)	Return 
* END FUNCTION eyesea
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION looey
* TOFF set beginning of frame: -2
 44:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 45:    LDC  2,0(6)	Set return value to 0 
 46:     LD  3,-1(1)	Load return address 
 47:     LD  1,0(1)	Adjust fp 
 48:    JMP  7,0(3)	Return 
* END FUNCTION looey
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION main
* TOFF set beginning of frame: -2
 49:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -22
* Init local symbol  i
 50:    LDC  3,888(6)	Load integer constant 
 51:     ST  3,-2(1)	Store variable i
* Init local symbol  c
 52:    LDC  3,8(6)	init size of array c
 53:     ST  3,-3(1)	save size of array c
* Init local array content c
 42:    LIT  "ashley"
 54:    LDA  3,-42(0)	Load address of char array 
 55:    LDA  4,-4(1)	address of lhs 
 56:     LD  5,1(3)	size of rhs 
 57:     LD  6,1(4)	size of lhs 
 58:    ORD  5,6,6	pick smallest size 
 59:   MOVB  4,3,5	array op = 
* Init local symbol  b
 60:    LDC  3,9(6)	init size of array b
 61:     ST  3,-12(1)	save size of array b
* Compound Body 
* EXPRESSION 
* CALL eyesea
 62:     ST  1,-22(1)	Store fp in ghost frame for eyesea
* TOFF dec room for fp: -23
* TOFF dec room for return ptr: -24
* Param 1
 63:     LD  3,-2(1)	Load variable i
 64:     ST  3,-24(1)	Push parameter 
* TOFF parm dec: -25
* Param 2
 65:    LDA  3,-4(1)	Load address of base of array c
 66:     ST  3,-25(1)	Push parameter 
* TOFF parm dec: -26
* Param end eyesea
 67:    LDA  1,-22(1)	Ghost frame becomes new active frame 
 68:    LDA  3,1(7)	Return address in ac 
 69:    JMP  7,-31(7)	CALL eyesea
 70:    LDA  3,0(2)	Save the result in ac 
* Call end eyesea
* TOFF set before ghost frame: -22
* EXPRESSION 
* CALL looey
 71:     ST  1,-22(1)	Store fp in ghost frame for looey
* TOFF dec room for fp: -23
* TOFF dec room for return ptr: -24
* Param end looey
 72:    LDA  1,-22(1)	Ghost frame becomes new active frame 
 73:    LDA  3,1(7)	Return address in ac 
 74:    JMP  7,-31(7)	CALL looey
 75:    LDA  3,0(2)	Save the result in ac 
* Call end looey
* TOFF set before ghost frame: -22
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 76:    LDC  2,0(6)	Set return value to 0 
 77:     LD  3,-1(1)	Load return address 
 78:     LD  1,0(1)	Adjust fp 
 79:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,79(7)	Jump to init [backpatch] 
* INIT 
 80:    LDA  1,-52(0)	set first frame at end of globals 
 81:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  b
 82:    LDC  3,3(6)	load size of array b
 83:     ST  3,-48(0)	save size of array b
* Init global array symbol  c
 84:    LDC  3,10(6)	load size of array c
 85:     ST  3,-7(0)	save size of array c
* Init global array content c
  2:    LIT  "tracy"
 86:    LDA  3,-2(0)	Load address of char array 
 87:    LDA  4,-8(0)	address of lhs 
 88:     LD  5,1(3)	size of rhs 
 89:     LD  6,1(4)	size of lhs 
 90:    ORD  5,6,6	pick smallest size 
 91:   MOVB  4,3,5	array op = 
* Init global array symbol  c-eyesea
 92:    LDC  3,4(6)	load size of array c
 93:     ST  3,-23(0)	save size of array c
* Init global array content c
 20:    LIT  "ava"
 94:    LDA  3,-20(0)	Load address of char array 
 95:    LDA  4,-24(0)	address of lhs 
 96:     LD  5,1(3)	size of rhs 
 97:     LD  6,1(4)	size of lhs 
 98:    ORD  5,6,6	pick smallest size 
 99:   MOVB  4,3,5	array op = 
* Init global array symbol  c-looey
100:    LDC  3,5(6)	load size of array c
101:     ST  3,-35(0)	save size of array c
* Init global array content c
 30:    LIT  "aslan"
102:    LDA  3,-30(0)	Load address of char array 
103:    LDA  4,-36(0)	address of lhs 
104:     LD  5,1(3)	size of rhs 
105:     LD  6,1(4)	size of lhs 
106:    ORD  5,6,6	pick smallest size 
107:   MOVB  4,3,5	array op = 
* Init global symbol  i
108:    LDC  3,666(6)	Load integer constant 
109:     ST  3,0(0)	Store variable i
* Init global symbol  i
110:    LDC  3,777(6)	Load integer constant 
111:     ST  3,-18(0)	Store variable i
* Init global symbol  i
112:    LDC  3,999(6)	Load integer constant 
113:     ST  3,-28(0)	Store variable i
* END INIT GLOBALS AND STATICS 
114:    LDA  3,1(7)	Return address in ac 
115:    JMP  7,-67(7)	Jump to main 
116:   HALT  0,0,0	DONE! 
* END INIT 
