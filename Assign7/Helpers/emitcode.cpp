//  TM Code emitting utilities
//  implementation for the TINY compiler
//  Compiler Construction: Principles and Practice
//  Kenneth C. Louden
//  Modified slightly by Jorge L. Williams
//  Modified Nov 13, 2020 Robert Heckendorn
//
//  The two comment string forms of the calls allow you to easily
//  compose a comment from text and a symbol name for example. 
//

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "emitcode.h"

extern FILE *code;   // user must define code

// Address for current instruction emission
static int emitLoc = 0;   // next empty slot in instruction memory (Imem) growing to lower memory

// // // // // // // // // // // // // // 
// emitComment prints a comment line 
// with a comment that is the concatenation of c and d
// 
void emitComment(const char *c, const char *cc)
{
    fprintf(code, "* %s %s\n", c, cc);
}

void emitComment(const char *c, int n)
{
    fprintf(code, "* %s %d\n", c, n);
}



// // // // // // // // // // // // // // 
// emitRO emits a REGISTER-ONLY TM instruction
// op = the opcode
// r = target register
// s = 1st source register
// t = 2nd source register
// c = a comment
// 
void emitRO(const char *op, long long int r, long long int s, long long int t, const char *c, const char *cc)
{
    fprintf(code, "%3d:  %5s  %lld,%lld,%lld\t%s %s\n", emitLoc, op, r, s, t, c, cc);
    fflush(code);
    emitLoc++;
}


// // // // // // // // // // // // // // 
// emitRM emits a REGISTER-TO-MEMORY TM instruction
// op = the opcode
// r = target register
// d = the offset
// s = the base register
// c = a comment
// 
void emitRM(const char *op, long long int r, long long int d, long long int s, const char *c, const char *cc)
{
    fprintf(code, "%3d:  %5s  %lld,%lld(%lld)\t%s %s\n", emitLoc, op, r, d, s, c, cc);
    fflush(code);
    emitLoc++;
}



// // // // // // // // // // // // // // 
// emitGoto: will unconditionally jump to the address computed : d + Reg(S)
// Ironically the first register in the command is not used but is set to PC
// for no particular reason.
void emitGoto(int d,long long int s, const char *c, const char *cc)
{
    emitRM((char *)"JMP", PC, d, s, c, cc);
}



// // // // // // // // // // // // // // 
// emitGotoAbs: emit unconditional jump to an address relative to the current PC
//
// emitRMAbs: local helper function converts an absolute reference 
// to a pc-relative reference when emitting a
// register-to-memory TM instruction
// op = the opcode
// r = target register
// a = the absolute location in memory
// c = a comment
// 
static void emitRMAbs(const char *op, long long int r, long long int a, const char *c, const char *cc)
{
    fprintf(code, "%3d:  %5s  %lld,%lld(%lld)\t%s %s\n", emitLoc, op, r, a - (long long int)(emitLoc + 1), PC, c, cc);
    fflush(code);
    emitLoc++;
}


void emitGotoAbs(int a, const char *c, const char *cc)
{
    emitRMAbs((char *)"JMP", PC, a, c, cc);
}




// // // // // // // // // // // // // // 
// emitWhereAmI: asks where the next instruction will go.   Same as emitSkip(0).
int emitWhereAmI()
{
    return emitLoc;
}


// // // // // // // // // // // // // //
// emitSkip: skips "howMany" code locations for later backpatch. It
// also returns the current code position. emitSkip(0) tells you where
// you are and reserves no space!
// 
int emitSkip(int howMany)
{
    int i = emitLoc;
    emitLoc += howMany;

    return i;
}


// // // // // // // // // // // // // //
// emitNewLoc sets the emitLoc to a new location
// often loc = a previously skipped location
// 
void emitNewLoc(int loc)
{
    emitLoc = loc;
}


// // // // // // // // // // // // // //
// 
// backPatchAJumpToHere: this back patches a JMP at the instruction
// address addr that jumps to the current instruction location now
// that it is known. This is essentially a backpatched "goto"!!!
void backPatchAJumpToHere(int addr, const char *comment)
{
    int currloc;

    currloc = emitWhereAmI();       // remember where we are
    emitNewLoc(addr);               // go to addr
    emitGotoAbs(currloc, comment);  // the JMP to here
    emitNewLoc(currloc);            // restore addr
}


// backPatchAJumpToHere: this back patches a JZR or JNZ at the
// instruction address addr that jumps to the current instruction
// location now that it is known.
void backPatchAJumpToHere(const char *cmd, int reg, int addr, const char *comment)
{
    int currloc;

    currloc = emitWhereAmI();       // remember where we are
    emitNewLoc(addr);               // go to addr
    emitRMAbs(cmd, reg, currloc, comment, (char *)"");  // cmd = JZR, JNZ
    emitNewLoc(currloc);            // restore addr
}





// // // // // // // // // // // // // // 
// emitStrLit: emit a string literal instruction
// 
// IMPORTANT: assumes literals are stored in the global space at an
// address which is an offset from the beginning of global space
// (saved in register 0).
//
// The address is a NEGATIVE offset from R0 and the output LIT
// instruction takes a POSITIVE distance from R0.  So 666: Lit "blah" will
// load the string blah at (R0 - 666).  See example.
//
// When loaded in the TM the LIT instruction will put the string in
// the global space before execution. Itis stored from higher order
// address to lower order address!! An example assuming R0=0:
// 
// 2: LIT "horse"
// 
// DMem: 
// 9  blah
// 8  5
// 7  h  <-- location of string
// 6  o
// 5  r
// 4  s 
// 3  e
// 2  blah
// 1  blah
// 0  blah

int emitStrLit(int goffset, const char *s)
{
    fprintf(code, "%3d:  %5s  \"%s\"\n", -goffset, (char *)"LIT", s);
    return goffset;
}


