#include <cstdio>
#include <iostream>
#include <fstream>
#include "emitter.h"

int Emitter::emitLoc = 0;
std::ofstream Emitter::code;

void Emitter::Initialize(std::string filename)
{
    size_t slash = filename.find_last_of("/\\");
    if (slash != std::string::npos)
        filename = filename.substr(slash + 1);

    size_t dot = filename.find_last_of('.');
    if (dot != std::string::npos && dot != 0)
        filename = filename.substr(0, dot);

    filename += ".tm";

    code.open(filename);
    if (!code.is_open())
    {
        std::cerr << "Could not open output file: " << filename << std::endl;
    }
}

void Emitter::Close()
{
    code.flush();
    code.close();
}

void Emitter::EmitComment(std::string comment, std::string comment2)
{
    code << "* " << comment << " " << comment2 << std::endl;
}

void Emitter::EmitComment(std::string comment, int num)
{
    code << "* " << comment << " " << num << std::endl;
}

// EmitRO emits a REGISTER ONLY TM instruction
void Emitter::EmitRO(std::string op, long long int target, long long int source1, long long int source2, std::string comment, std::string comment2)
{
    char buf[512];
    snprintf(buf, sizeof(buf), "%3d:  %5s  %lld,%lld,%lld\t%s %s", emitLoc, op.c_str(), target, source1, source2, comment.c_str(), comment2.c_str());
    code << buf << std::endl;
    emitLoc++;
}

// EmitRM emits a REGISTER TO MEMORY TM instruction
void Emitter::EmitRM(std::string op, long long int target, long long int offset, long long int base, std::string comment, std::string comment2)
{
    char buf[512];
    snprintf(buf, sizeof(buf), "%3d:  %5s  %lld,%lld(%lld)\t%s %s", emitLoc, op.c_str(), target, offset, base, comment.c_str(), comment2.c_str());
    code << buf << std::endl;
    emitLoc++;
}

// EmitGoto will unconditionally jump to the address at offset + Reg(reg)
void Emitter::EmitGoto(int offset, long long int reg, std::string comment, std::string comment2)
{
    EmitRM("JMP", PC, offset, reg, comment, comment2);
}

// EmitRMAbs local helper converts an absolute reference to pc relative reference
void Emitter::EmitRMAbs(std::string op, long long int target, long long int absLoc, std::string comment, std::string comment2)
{
    EmitRM(op, target, absLoc - (long long int)(emitLoc + 1), PC, comment, comment2);
}

// EmitGotoAbs emits unconditional jump to an address relataive to the current PC
void Emitter::EmitGotoAbs(int absLoc, std::string comment, std::string comment2)
{
    EmitRMAbs("JMP", PC, absLoc, comment, comment2);
}

int Emitter::WhereAmI()
{
    return emitLoc;
}

int Emitter::EmitSkip(int howMany)
{
    int i = emitLoc;
    emitLoc += howMany;

    return i;
}

void Emitter::EmitNewLoc(int loc)
{
    emitLoc = loc;
}

// backpatches a jump at the instruction address that jumps to the current instruction location
void Emitter::BackPatchAJumpToHere(int addr, std::string comment, std::string comment2)
{
    int curLoc;

    curLoc = WhereAmI();
    EmitNewLoc(addr);
    EmitGotoAbs(curLoc, comment, comment2);
    EmitNewLoc(curLoc);
}

void Emitter::BackPatchAJumpToHere(std::string cmd, int reg, int addr, std::string comment, std::string comment2)
{
    int curLoc;

    curLoc = WhereAmI();
    EmitNewLoc(addr);
    EmitRMAbs(cmd, reg, curLoc, comment, comment2);
    EmitNewLoc(curLoc);
}

int Emitter::EmitStrLit(int goffset, std::string str)
{
    char buf[512];
    snprintf(buf, sizeof(buf), "%3d:  %5s  \"%s\"", -goffset, "LIT", str.c_str());
    code << buf << std::endl;
    return goffset;
}

void Emitter::EmitEmptyLine()
{
    code << std::endl;
}