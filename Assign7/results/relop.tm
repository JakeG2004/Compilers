* C- compiler version C-F26 
* Built: Dec 11, 2026 
* Author: Jake Gendreau 
* File compiled:  relop.c-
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
* TOFF set begin temp space: -8
* Compound Body 
* EXPRESSION 
 40:     LD  3,-2(1)	Load variable x
 41:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 42:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
 43:     LD  4,-8(1)	Pop left into ac1 
 44:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 45:     LD  3,-3(1)	Load variable y
 46:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
 47:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
 48:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
 49:     LD  4,-8(1)	Pop left into ac1 
 50:    AND  3,4,3	Op AND 
 51:     ST  3,-7(1)	Store variable c
* EXPRESSION 
 52:     LD  3,-2(1)	Load variable x
 53:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 54:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
 55:     LD  4,-8(1)	Pop left into ac1 
 56:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 57:     LD  3,-3(1)	Load variable y
 58:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
 59:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
 60:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
 61:     LD  4,-8(1)	Pop left into ac1 
 62:     ST  3,-7(1)	Store variable c
* EXPRESSION 
 63:     LD  3,-2(1)	Load variable x
 64:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 65:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
 66:     LD  4,-8(1)	Pop left into ac1 
 67:    LDC  4,1(6)	Load 1 
 68:    XOR  3,3,4	Op XOR to get logical not 
 69:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 70:     LD  3,-3(1)	Load variable y
 71:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
 72:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
 73:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
 74:     LD  4,-8(1)	Pop left into ac1 
 75:    AND  3,4,3	Op AND 
 76:     ST  3,-7(1)	Store variable c
* EXPRESSION 
 77:     LD  3,-2(1)	Load variable x
 78:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 79:     LD  3,-3(1)	Load variable y
* TOFF inc: -8
 80:     LD  4,-8(1)	Pop left into ac1 
 81:    LDC  4,1(6)	Load 1 
 82:    XOR  3,3,4	Op XOR to get logical not 
 83:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 84:     LD  3,-3(1)	Load variable y
 85:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
 86:     LD  3,-4(1)	Load variable z
* TOFF inc: -9
 87:     LD  4,-9(1)	Pop left into ac1 
* TOFF inc: -8
 88:     LD  4,-8(1)	Pop left into ac1 
 89:     ST  3,-7(1)	Store variable c
* EXPRESSION 
 90:     LD  3,-3(1)	Load variable y
 91:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 92:     LD  3,-2(1)	Load variable x
* TOFF inc: -8
 93:     LD  4,-8(1)	Pop left into ac1 
 94:     ST  3,-8(1)	Push left side 
* TOFF dec: -9
 95:     LD  3,-2(1)	Load variable x
 96:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
 97:     LD  3,-3(1)	Load variable y
* TOFF inc: -9
 98:     LD  4,-9(1)	Pop left into ac1 
 99:     ST  3,-9(1)	Push left side 
* TOFF dec: -10
100:     LD  3,-3(1)	Load variable y
101:     ST  3,-10(1)	Push left side 
* TOFF dec: -11
102:     LD  3,-4(1)	Load variable z
* TOFF inc: -10
103:     LD  4,-10(1)	Pop left into ac1 
* TOFF inc: -9
104:     LD  4,-9(1)	Pop left into ac1 
105:    AND  3,4,3	Op AND 
* TOFF inc: -8
106:     LD  4,-8(1)	Pop left into ac1 
107:     ST  3,-7(1)	Store variable c
* TOFF set recover: -2
* END COMPOUND 
* Add standard closing in case there is no return statement 
108:    LDC  2,0(6)	Set return value to 0 
109:     LD  3,-1(1)	Load return address 
110:     LD  1,0(1)	Adjust fp 
111:    JMP  7,0(3)	Return 
* END FUNCTION main
  0:    JMP  7,111(7)	Jump to init [backpatch] 
* INIT 
112:    LDA  1,0(0)	set first frame at end of globals 
113:     ST  1,0(1)	store old fp (point to self) 
* INIT GLOBALS AND STATICS 
* END INIT GLOBALS AND STATICS 
114:    LDA  3,1(7)	Return address in ac 
115:    JMP  7,-77(7)	Jump to main 
116:   HALT  0,0,0	DONE! 
* END INIT 
