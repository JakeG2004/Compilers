* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  pushpopexp.c-
* Date compiled:  Fri Dec 11 19:45:03 2026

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
 40:     LD  3,-5(1)	Load variable d
 41:     ST  3,-6(1)	Push left side 
* TOFF dec: -7
 42:     LD  3,-2(1)	Load variable a
 43:     ST  3,-7(1)	Push left side 
* TOFF dec: -8
 44:     LD  3,-3(1)	Load variable b
 45:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 46:     LD  3,-4(1)	Load variable c
* TOFF inc: -8
 47:     LD  4,-8(1)	Pop left into ac1 
 48:    MUL  3,4,3	Op * 
* TOFF inc: -7
 49:     LD  4,-7(1)	Pop left into ac1 
 50:    ADD  3,4,3	Op + 
* TOFF inc: -6
 51:     LD  4,-6(1)	Pop left into ac1 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* EXPRESSION 
 52:     LD  3,-5(1)	Load variable d
 53:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
 54:     LD  3,-6(1)	Load variable a
 55:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
 56:     LD  3,-7(1)	Load variable b
 57:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
 58:     LD  3,-8(1)	Load variable c
* TOFF inc: -11
 59:     LD  4,-11(1)	Pop left into ac1 
 60:    MUL  3,4,3	Op * 
* TOFF inc: -10
 61:     LD  4,-10(1)	Pop left into ac1 
 62:    SUB  3,4,3	Op - 
* TOFF inc: -9
 63:     LD  4,-9(1)	Pop left into ac1 
* TOFF set recover: -6
* END COMPOUND 
* COMPOUND 
* TOFF set begin temp space: -10
* Compound Body 
* EXPRESSION 
 64:     LD  3,-9(1)	Load variable z
 65:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
 66:     LD  3,-6(1)	Load variable w
 67:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
 68:     LD  3,-7(1)	Load variable x
 69:     ST  3,-12(1)	Push left side 
* TOFF dec: -13
 70:     LD  3,-8(1)	Load variable y
* TOFF inc: -12
 71:     LD  4,-12(1)	Pop left into ac1 
 72:    MUL  3,4,3	Op * 
* TOFF inc: -11
 73:     LD  4,-11(1)	Pop left into ac1 
 74:    SUB  3,4,3	Op - 
* TOFF inc: -10
 75:     LD  4,-10(1)	Pop left into ac1 
* TOFF set recover: -6
* END COMPOUND 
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
 80:    LDA  1,-2(0)	set first frame at end of globals 
 81:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 82:    LDA  3,1(7)	Return address in ac 
 83:    JMP  7,-45(7)	Jump to main 
 84:   HALT  0,0,0	DONE! 
* END INIT 
