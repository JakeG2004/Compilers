#ifndef EMITTER_H
#define EMITTER_H

#include <fstream>

#define GP  (long long int)0    // Global Pointer
#define FP  (long long int)1    // Frame Pointer
#define RT  (long long int)2    // Return Value
#define AC  (long long int)3    // Primary Accumulator
#define AC1 (long long int)4    // Accumulator
#define AC2 (long long int)5    // Accumulator
#define AC3 (long long int)6    // Accumulator
#define PC  (long long int)7    // Program Counter

class Emitter
{
    public:
        static void Initialize(std::string filename);
        static void Close();

        static void EmitComment(std::string comment);
        static void EmitComment(std::string comment, int num);

        static void EmitRO(std::string op, long long int target, long long int source1, long long int source2, std::string comment);
        static void EmitRM(std::string op, long long int target, long long int offset, long long int base, std::string comment);

        static int WhereAmI();              // tells where the next instruction will be placed
        static int EmitSkip(int howMany);   // skip a certain number of lines and return the next instruction will be placed
        static void EmitNewLoc(int loc);     // set IC back to loc

        static void EmitGoto(int offset, long long int reg, std::string comment);
        static void EmitGotoAbs(int absLoc, std::string comment);

        static void BackPatchAJumpToHere(int addr, std::string comment);
        static void BackPatchAJumpToHere(std::string cmd, int reg, int addr, std::string comment);

        static int EmitStrLit(int goffset, std::string str); // for character arrays
        static void EmitEmptyLine();

    private:
        static void EmitRMAbs(std::string op, long long int target, long long int absLoc, std::string comment);

    private:
        static std::ofstream code;
        static int emitLoc;
};

#endif