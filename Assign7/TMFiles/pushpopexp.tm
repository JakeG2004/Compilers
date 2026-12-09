* C- compiler version C-F26 
* Built: Dec 4, 2026 
* Author: Robert B. Heckendorn 
* File compiled:  pushpopexp.c-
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
 52:    TGT  3,4,3	Op > 
* COMPOUND 
* TOFF set begin temp space: -9
* Compound Body 
* EXPRESSION 
 53:     LD  3,-5(1)	Load variable d
 54:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
 55:     LD  3,-6(1)	Load variable a
 56:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
 57:     LD  3,-7(1)	Load variable b
 58:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
 59:     LD  3,-8(1)	Load variable c
* TOFF inc: -11
 60:     LD  4,-11(1)	Pop left into ac1 
 61:    MUL  3,4,3	Op * 
* TOFF inc: -10
 62:     LD  4,-10(1)	Pop left into ac1 
 63:    SUB  3,4,3	Op - 
* TOFF inc: -9
 64:     LD  4,-9(1)	Pop left into ac1 
 65:    TLT  3,4,3	Op < 
* TOFF set recover: -6
* END COMPOUND 
* COMPOUND 
* TOFF set begin temp space: -10
* Compound Body 
* EXPRESSION 
 66:     LD  3,-9(1)	Load variable z
 67:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
 68:     LD  3,-6(1)	Load variable w
 69:     ST  3,-11(1)	Push left side 
* TOFF dec: -12
 70:     LD  3,-7(1)	Load variable x
 71:     ST  3,-12(1)	Push left side 
* TOFF dec: -13
 72:     LD  3,-8(1)	Load variable y
* TOFF inc: -12
 73:     LD  4,-12(1)	Pop left into ac1 
 74:    MUL  3,4,3	Op * 
* TOFF inc: -11
 75:     LD  4,-11(1)	Pop left into ac1 
 76:    SUB  3,4,3	Op - 
* TOFF inc: -10
 77:     LD  4,-10(1)	Pop left into ac1 
 78:    TLT  3,4,3	Op < 
* TOFF set recover: -6
* END COMPOUND 
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
 79:    LDC  2,0(6)	Set return value to 0 
 80:     LD  3,-1(1)	Load return address 
 81:     LD  1,0(1)	Adjust fp 
 82:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,82(7)	Jump to init [backpatch] 
* INIT 
 83:    LDA  1,-2(0)	set first frame at end of globals 
 84:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
 85:    LDA  3,1(7)	Return address in ac 
 86:    JMP  7,-48(7)	Jump to main 
 87:   HALT  0,0,0	DONE! 
* END INIT 
