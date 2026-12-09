#include "codegenerator.h"
#include "emitter.h"

#include <cstdio>
#include <ctime>

void CodeGenerator::GenerateCode(TreeNode* node, std::string filename)
{
    Emitter::Initialize(filename);
    GenerateHeader(filename);
    GenerateIOFunctions();
    Emitter::Close();
}

void CodeGenerator::GenerateHeader(std::string filename)
{
    char month[4];
    int day, year;
    sscanf(__DATE__, "%3s %d %d", month, &day, &year);
    char built[32];
    snprintf(built, sizeof(built), "%s %d, %d", month, day, year);

    char now[64];
    time_t t = time(nullptr);
    strftime(now, sizeof(now), "%a %b %e %H:%M:%S %Y", localtime(&t));

    Emitter::EmitComment("C- compiler version C-F26");
    Emitter::EmitComment("Built: " + std::string(built));
    Emitter::EmitComment("Author: Jake Gendreau");
    Emitter::EmitComment("File compiled:  " + filename);
    Emitter::EmitComment("Date compiled:  " + std::string(now));
    Emitter::EmitEmptyLine();
}

void CodeGenerator::GenerateIOFunctions()
{
    Emitter::EmitSkip(1);

    // input
    GenerateFunctionHeader("input");
    Emitter::EmitRO("IN", 2, 2, 2, "Grab int input");
    GenerateFunctionFooter("input");

    // output
    GenerateFunctionHeader("output");
    Emitter::EmitRM("LD", 3, -2, 1, "Load parameter");
    Emitter::EmitRO("OUT", 3, 3, 3, "Output integer");
    GenerateFunctionFooter("output");

    // inputb
    GenerateFunctionHeader("inputb");
    Emitter::EmitRO("INB", 2, 2, 2, "Grab bool input");
    GenerateFunctionFooter("inputb");

    // outputb
    GenerateFunctionHeader("outputb");
    Emitter::EmitRM("LD", 3, -2, 1, "Load parameter");
    Emitter::EmitRO("OUTB", 3, 3, 3, "Output bool");
    GenerateFunctionFooter("outputb");

    // inputc
    GenerateFunctionHeader("inputc");
    Emitter::EmitRO("INC", 2, 2, 2, "Grab char input");
    GenerateFunctionFooter("inputc");

    // outputc
    GenerateFunctionHeader("outputc");
    Emitter::EmitRM("LD", 3, -2, 1, "Load parameter");
    Emitter::EmitRO("OUTC", 3, 3, 3, "Output char");
    GenerateFunctionFooter("outputc");

    // outnl
    GenerateFunctionHeader("outnl");
    Emitter::EmitRO("OUTNL", 3, 3, 3, "Output a newline");
    GenerateFunctionFooter("outnl");
}

void CodeGenerator::GenerateFunctionHeader(std::string funcName)
{
    Emitter::EmitComment("");
    Emitter::EmitComment("** ** ** ** ** ** ** ** ** ** ** **");
    Emitter::EmitComment("FUNCTION " + funcName);
    Emitter::EmitRM("ST", 3, -1, 1, "Store return address");
}

void CodeGenerator::GenerateFunctionFooter(std::string funcName)
{
    Emitter::EmitRM("LD", 3, -1, 1, "Load return address");
    Emitter::EmitRM("LD", 1, 0, 1, "Adjust fp");
    Emitter::EmitRM("JMP", 7, 0, 3, "Return");
    Emitter::EmitComment("END FUNCTION " + funcName);
}