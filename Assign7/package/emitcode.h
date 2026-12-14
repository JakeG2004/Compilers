#ifndef EMIT_CODE_H__
#define EMIT_CODE_H__

//
//  REGISTER DEFINES for optional use in calling the 
//  routines below.
//
#define GP   (long long int)0  //  The global pointer
#define FP   (long long int)1  //  The local frame pointer
#define RT   (long long int)2  //  Return value
#define AC   (long long int)3  //  Primary accumulator
#define AC1  (long long int)4  //  Accumulator
#define AC2  (long long int)5  //  Accumulator
#define AC3  (long long int)6  //  Accumulator
#define PC   (long long int)7  //  The program counter

void Initialize(std::string filename);

void emitComment(const char *c, const char *cc=(char *)"");
void emitComment(const char *c, int n);

void emitRO(const char *op, long long int r, long long int s, long long int t, const char *c, const char *cc=(char *)"");
void emitRM(const char *op, long long int r, long long int d, long long int s, const char *c, const char *cc=(char *)"");

int emitWhereAmI();           // gives where the next instruction will be placed
int emitSkip(int howMany);    // emitSkip(0) tells you where the next instruction will be placed
void emitNewLoc(int loc);     // set the instruction counter back to loc

void emitGoto(int d, long long int s, const char *c, const char *cc=(char *)"");

void emitGotoAbs(int a, const char *c, const char *cc=(char *)"");

void backPatchAJumpToHere(int addr, const char *comment);
void backPatchAJumpToHere(const char *cmd, int reg, int addr, const char *comment);

int emitStrLit(int goffset, const char *s); // for char arrays

#endif
