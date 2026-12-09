* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  lhs.c-
* Date compiled:  Tue Dec  8 20:25:47 2026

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
* TOFF set begin temp space: -74
* Init local symbol  aa
 40:    LDC  3,10(6)	init size of array aa
 41:     ST  3,-8(1)	save size of array aa
* Init local symbol  bb
 42:    LDC  3,10(6)	init size of array bb
 43:     ST  3,-19(1)	save size of array bb
* Init local symbol  cc
 44:    LDC  3,10(6)	init size of array cc
 45:     ST  3,-30(1)	save size of array cc
* Init local symbol  dd
 46:    LDC  3,10(6)	init size of array dd
 47:     ST  3,-41(1)	save size of array dd
* Init local symbol  ee
 48:    LDC  3,10(6)	init size of array ee
 49:     ST  3,-52(1)	save size of array ee
* Init local symbol  ff
 50:    LDC  3,10(6)	init size of array ff
 51:     ST  3,-63(1)	save size of array ff
* Compound Body 
* EXPRESSION 
 52:     LD  3,-2(1)	Load variable a
 53:     ST  3,-74(1)	Push index 
* TOFF dec: -75
 54:     LD  3,-3(1)	Load variable b
* TOFF inc: -74
 55:     LD  4,-74(1)	Pop index 
 56:    LDA  5,-9(1)	Load address of base of array aa
 57:    SUB  5,5,4	Compute offset of value 
 58:     ST  3,0(5)	Store variable aa
* EXPRESSION 
 59:     LD  3,-4(1)	Load variable c
 60:    LDA  5,-20(1)	Load address of base of array bb
 61:    SUB  5,5,3	Compute offset of value 
 62:     LD  3,0(5)	load lhs variable bb
 63:    LDA  3,1(3)	increment value of bb
 64:     ST  3,0(5)	Store variable bb
* EXPRESSION 
 65:    LDA  3,-9(1)	Load address of base of array aa
 66:     ST  3,-74(1)	Push left side 
* TOFF dec: -75
 67:     LD  3,-5(1)	Load variable d
* TOFF inc: -74
 68:     LD  4,-74(1)	Pop left into ac1 
 69:    SUB  3,4,3	compute location from index 
 70:     LD  3,0(3)	Load array element 
 71:     ST  3,-74(1)	Push index 
* TOFF dec: -75
 72:    LDC  3,666(6)	Load integer constant 
* TOFF inc: -74
 73:     LD  4,-74(1)	Pop index 
 74:    LDA  5,-31(1)	Load address of base of array cc
 75:    SUB  5,5,4	Compute offset of value 
 76:     ST  3,0(5)	Store variable cc
* EXPRESSION 
 77:    LDA  3,-64(1)	Load address of base of array ff
 78:     ST  3,-74(1)	Push left side 
* TOFF dec: -75
 79:    LDC  3,3(6)	Load integer constant 
* TOFF inc: -74
 80:     LD  4,-74(1)	Pop left into ac1 
 81:    SUB  3,4,3	compute location from index 
 82:     LD  3,0(3)	Load array element 
 83:     ST  3,-74(1)	Push index 
* TOFF dec: -75
 84:    LDC  3,777(6)	Load integer constant 
* TOFF inc: -74
 85:     LD  4,-74(1)	Pop index 
 86:    LDA  5,-53(1)	Load address of base of array ee
 87:    SUB  5,5,4	Compute offset of value 
 88:     ST  3,0(5)	Store variable ee
* EXPRESSION 
 89:     LD  3,-7(1)	Load variable f
 90:     ST  3,-6(1)	Store variable e
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 91:    LDC  2,0(6)	Set return value to 0 
 92:     LD  3,-1(1)	Load return address 
 93:     LD  1,0(1)	Adjust fp 
 94:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,94(7)	Jump to init [backpatch] 
* INIT 
 95:    LDA  1,0(0)	set first frame at end of globals 
 96:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 97:    LDA  3,1(7)	Return address in ac 
 98:    JMP  7,-60(7)	Jump to main 
 99:   HALT  0,0,0	DONE! 
* END INIT 
