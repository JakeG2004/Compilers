* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  init.c-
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
* TOFF set begin temp space: -9
* Init local symbol  y
 40:    LDC  3,222(6)	Load integer constant 
 41:     ST  3,-2(1)	Store variable y
* Init local symbol  lstr
 42:    LDC  3,5(6)	init size of array lstr
 43:     ST  3,-3(1)	save size of array lstr
* Init local array content lstr
 17:    LIT  "glade"
 44:    LDA  3,-17(0)	Load address of char array 
 45:    LDA  4,-4(1)	address of lhs 
 46:     LD  5,1(3)	size of rhs 
 47:     LD  6,1(4)	size of lhs 
 48:    ORD  5,6,6	pick smallest size 
 49:   MOVB  4,3,5	array op = 
* Compound Body 
* EXPRESSION 
 50:     LD  3,0(0)	Load variable x
* EXPRESSION 
 51:    LDA  3,-8(0)	Load address of base of array gstr
* EXPRESSION 
 52:     LD  3,-2(1)	Load variable y
* EXPRESSION 
 53:     LD  3,-13(0)	Load variable z
* EXPRESSION 
 54:     LD  3,-14(0)	Load variable b
* EXPRESSION 
 55:     LD  3,-15(0)	Load variable c
* EXPRESSION 
 56:    LDA  3,-4(1)	Load address of base of array lstr
* EXPRESSION 
 57:    LDA  3,-29(0)	Load address of base of array sstr
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 58:    LDC  2,0(6)	Set return value to 0 
 59:     LD  3,-1(1)	Load return address 
 60:     LD  1,0(1)	Adjust fp 
 61:    JMP  7,0(3)	Return 
* END FUNCTION main
*  
* ** ** ** ** ** ** ** ** ** ** ** ** 
* FUNCTION dog
* TOFF set beginning of frame: -2
 62:     ST  3,-1(1)	Store return address 
* COMPOUND 
* TOFF set begin temp space: -2
* Compound Body 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 63:    LDC  2,0(6)	Set return value to 0 
 64:     LD  3,-1(1)	Load return address 
 65:     LD  1,0(1)	Adjust fp 
 66:    JMP  7,0(3)	Return 
* END FUNCTION dog
  0:    JMP  7,66(7)	Jump to init [backpatch] 
* INIT 
 67:    LDA  1,-35(0)	set first frame at end of globals 
 68:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* Init global symbol  b
 69:    LDC  3,1(6)	Load Boolean constant 
 70:     ST  3,-14(0)	Store variable b
* Init global symbol  c
 71:    LDC  3,90(6)	Load char constant 
 72:     ST  3,-15(0)	Store variable c
* Init global array symbol  gstr
 73:    LDC  3,5(6)	load size of array gstr
 74:     ST  3,-7(0)	save size of array gstr
* Init global array content gstr
  2:    LIT  "yeast"
 75:    LDA  3,-2(0)	Load address of char array 
 76:    LDA  4,-8(0)	address of lhs 
 77:     LD  5,1(3)	size of rhs 
 78:     LD  6,1(4)	size of lhs 
 79:    ORD  5,6,6	pick smallest size 
 80:   MOVB  4,3,5	array op = 
* Init global array symbol  sstr-main
 81:    LDC  3,5(6)	load size of array sstr
 82:     ST  3,-28(0)	save size of array sstr
* Init global array content sstr
 23:    LIT  "aloha"
 83:    LDA  3,-23(0)	Load address of char array 
 84:    LDA  4,-29(0)	address of lhs 
 85:     LD  5,1(3)	size of rhs 
 86:     LD  6,1(4)	size of lhs 
 87:    ORD  5,6,6	pick smallest size 
 88:   MOVB  4,3,5	array op = 
* Init global symbol  x
 89:    LDC  3,111(6)	Load integer constant 
 90:     ST  3,0(0)	Store variable x
* Init global symbol  y
 91:    LDC  3,777(6)	Load integer constant 
 92:     ST  3,-34(0)	Store variable y
* Init global symbol  z
 93:    LDC  3,333(6)	Load integer constant 
 94:     ST  3,-13(0)	Store variable z
* END INIT GLOBALS AND STATICS 
 95:    LDA  3,1(7)	Return address in ac 
 96:    JMP  7,-58(7)	Jump to main 
 97:   HALT  0,0,0	DONE! 
* END INIT 
