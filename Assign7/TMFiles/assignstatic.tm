* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  assignstatic.c-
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
* TOFF set begin temp space: -2
* Compound Body 
* EXPRESSION 
 40:    LDA  3,-10(0)	Load address of base of array b
 41:    LDA  4,-1(0)	address of lhs a
 42:     LD  5,1(3)	size of rhs 
 43:     LD  6,1(4)	size of lhs 
 44:    ORD  5,6,6	pick smallest size 
 45:   MOVB  4,3,5	array op = 
* EXPRESSION 
 46:    LDA  3,-10(0)	Load address of base of array b
 47:    LDA  4,-15(0)	address of lhs c
 48:     LD  5,1(3)	size of rhs 
 49:     LD  6,1(4)	size of lhs 
 50:    ORD  5,6,6	pick smallest size 
 51:   MOVB  4,3,5	array op = 
* EXPRESSION 
 20:    LIT  "cat"
 52:    LDA  3,-20(0)	Load address of char array 
 53:    LDA  4,-15(0)	address of lhs c
 54:     LD  5,1(3)	size of rhs 
 55:     LD  6,1(4)	size of lhs 
 56:    ORD  5,6,6	pick smallest size 
 57:   MOVB  4,3,5	array op = 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 58:    LDC  2,0(6)	Set return value to 0 
 59:     LD  3,-1(1)	Load return address 
 60:     LD  1,0(1)	Adjust fp 
 61:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,61(7)	Jump to init [backpatch] 
* INIT 
 62:    LDA  1,-23(0)	set first frame at end of globals 
 63:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global array symbol  a-main
 64:    LDC  3,3(6)	load size of array a
 65:     ST  3,0(0)	save size of array a
* Init global array symbol  b-main
 66:    LDC  3,4(6)	load size of array b
 67:     ST  3,-9(0)	save size of array b
* Init global array content b
  5:    LIT  "dogs"
 68:    LDA  3,-5(0)	Load address of char array 
 69:    LDA  4,-10(0)	address of lhs 
 70:     LD  5,1(3)	size of rhs 
 71:     LD  6,1(4)	size of lhs 
 72:    ORD  5,6,6	pick smallest size 
 73:   MOVB  4,3,5	array op = 
* Init global array symbol  c-main
 74:    LDC  3,4(6)	load size of array c
 75:     ST  3,-14(0)	save size of array c
* END INIT GLOBALS AND STATICS 
 76:    LDA  3,1(7)	Return address in ac 
 77:    JMP  7,-39(7)	Jump to main 
 78:   HALT  0,0,0	DONE! 
* END INIT 
