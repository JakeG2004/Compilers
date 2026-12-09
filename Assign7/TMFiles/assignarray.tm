* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  assignarray.c-
* Date compiled:  Tue Dec  8 20:25:43 2026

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
* TOFF set begin temp space: -25
* Init local symbol  a
 40:    LDC  3,3(6)	init size of array a
 41:     ST  3,-2(1)	save size of array a
* Init local symbol  b
 42:    LDC  3,3(6)	init size of array b
 43:     ST  3,-6(1)	save size of array b
* Init local symbol  c
 44:    LDC  3,4(6)	init size of array c
 45:     ST  3,-10(1)	save size of array c
* Init local array content c
 16:    LIT  "dogs"
 46:    LDA  3,-16(0)	Load address of char array 
 47:    LDA  4,-11(1)	address of lhs 
 48:     LD  5,1(3)	size of rhs 
 49:     LD  6,1(4)	size of lhs 
 50:    ORD  5,6,6	pick smallest size 
 51:   MOVB  4,3,5	array op = 
* Init local symbol  d
 52:    LDC  3,4(6)	init size of array d
 53:     ST  3,-15(1)	save size of array d
* Init local array content d
 21:    LIT  "cats"
 54:    LDA  3,-21(0)	Load address of char array 
 55:    LDA  4,-16(1)	address of lhs 
 56:     LD  5,1(3)	size of rhs 
 57:     LD  6,1(4)	size of lhs 
 58:    ORD  5,6,6	pick smallest size 
 59:   MOVB  4,3,5	array op = 
* Init local symbol  f
 60:    LDC  3,4(6)	init size of array f
 61:     ST  3,-20(1)	save size of array f
* Compound Body 
* EXPRESSION 
 62:    LDA  3,-7(1)	Load address of base of array b
 63:    LDA  4,-3(1)	address of lhs a
 64:     LD  5,1(3)	size of rhs 
 65:     LD  6,1(4)	size of lhs 
 66:    ORD  5,6,6	pick smallest size 
 67:   MOVB  4,3,5	array op = 
* EXPRESSION 
 68:    LDA  3,-16(1)	Load address of base of array d
 69:    LDA  4,-11(1)	address of lhs c
 70:     LD  5,1(3)	size of rhs 
 71:     LD  6,1(4)	size of lhs 
 72:    ORD  5,6,6	pick smallest size 
 73:   MOVB  4,3,5	array op = 
* EXPRESSION 
 74:    LDA  3,-31(0)	Load address of base of array e
 75:    LDA  4,-11(1)	address of lhs c
 76:     LD  5,1(3)	size of rhs 
 77:     LD  6,1(4)	size of lhs 
 78:    ORD  5,6,6	pick smallest size 
 79:   MOVB  4,3,5	array op = 
* EXPRESSION 
 80:    LDA  3,-21(1)	Load address of base of array f
 81:    LDA  4,-11(0)	address of lhs g
 82:     LD  5,1(3)	size of rhs 
 83:     LD  6,1(4)	size of lhs 
 84:    ORD  5,6,6	pick smallest size 
 85:   MOVB  4,3,5	array op = 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 86:    LDC  2,0(6)	Set return value to 0 
 87:     LD  3,-1(1)	Load return address 
 88:     LD  1,0(1)	Adjust fp 
 89:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,89(7)	Jump to init [backpatch] 
* INIT 
 90:    LDA  1,-35(0)	set first frame at end of globals 
 91:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  e
 92:    LDC  3,4(6)	load size of array e
 93:     ST  3,-5(0)	save size of array e
* Init global array content e
  1:    LIT  "hogs"
 94:    LDA  3,-1(0)	Load address of char array 
 95:    LDA  4,-6(0)	address of lhs 
 96:     LD  5,1(3)	size of rhs 
 97:     LD  6,1(4)	size of lhs 
 98:    ORD  5,6,6	pick smallest size 
 99:   MOVB  4,3,5	array op = 
* Init global array symbol  e-main
100:    LDC  3,4(6)	load size of array e
101:     ST  3,-30(0)	save size of array e
* Init global array content e
 26:    LIT  "ibex"
102:    LDA  3,-26(0)	Load address of char array 
103:    LDA  4,-31(0)	address of lhs 
104:     LD  5,1(3)	size of rhs 
105:     LD  6,1(4)	size of lhs 
106:    ORD  5,6,6	pick smallest size 
107:   MOVB  4,3,5	array op = 
* Init global array symbol  g
108:    LDC  3,4(6)	load size of array g
109:     ST  3,-10(0)	save size of array g
* END INIT GLOBALS AND STATICS 
110:    LDA  3,1(7)	Return address in ac 
111:    JMP  7,-73(7)	Jump to main 
112:   HALT  0,0,0	DONE! 
* END INIT 
