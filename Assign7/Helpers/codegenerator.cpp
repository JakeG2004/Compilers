#include "codegenerator.h"
#include "emitter.h"

#include <cstdio>
#include <ctime>
#include <string>

std::unordered_map<std::string, int> CodeGenerator::jumpTable;
int CodeGenerator::tOffset = -2;

void CodeGenerator::GenerateCode(TreeNode* node, std::string filename)
{
    Emitter::Initialize(filename);
    GenerateHeader(filename);
    GenerateIOFunctions();

    GenerateCodeImpl(node);

    GenerateInitCode();
    Emitter::Close();
}

void CodeGenerator::GenerateCodeImpl(TreeNode* node)
{
    if(node == nullptr)
        return;

    // skip over IO functions because those are already implemented
    if(node->tokenData->lineNum == -1) {
        GenerateCodeImpl(node->sibling);
        return;
    }

    if(node->nodeType == TreeNode::NodeType::DECLNODE) {
        switch(node->subType.decl) {
            case TreeNode::DeclType::FUNCTYPE:
                GenerateFunction(node);
                break;
        }
    }

    if(node->nodeType == TreeNode::NodeType::STMTNODE) {
        switch(node->subType.stmt) {
            case TreeNode::StmtType::COMPOUNDTYPE:
                GenerateCompound(node);
                break;

            case TreeNode::StmtType::RETURNTYPE:
                GenerateReturn(node);
                break;
        }
    }

    if(node->nodeType == TreeNode::NodeType::EXPNODE)
    {
        Emitter::EmitComment("EXPRESSION");
        switch(node->subType.exp) {
            case TreeNode::ExpType::CALLTYPE:
                GenerateCall(node);
                break;
            case TreeNode::ExpType::ASSIGNTYPE:
                GenerateAssign(node);
                break;
        }
    }

    if(node->sibling != nullptr)
        GenerateCodeImpl(node->sibling);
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
    GenerateFunctionHeader("input", true);
    Emitter::EmitRO("IN", 2, 2, 2, "Grab int input");
    GenerateFunctionFooter("input", true);

    // output
    GenerateFunctionHeader("output", true);
    Emitter::EmitRM("LD", 3, -2, 1, "Load parameter");
    Emitter::EmitRO("OUT", 3, 3, 3, "Output integer");
    GenerateFunctionFooter("output", true);

    // inputb
    GenerateFunctionHeader("inputb", true);
    Emitter::EmitRO("INB", 2, 2, 2, "Grab bool input");
    GenerateFunctionFooter("inputb", true);

    // outputb
    GenerateFunctionHeader("outputb", true);
    Emitter::EmitRM("LD", 3, -2, 1, "Load parameter");
    Emitter::EmitRO("OUTB", 3, 3, 3, "Output bool");
    GenerateFunctionFooter("outputb", true);

    // inputc
    GenerateFunctionHeader("inputc", true);
    Emitter::EmitRO("INC", 2, 2, 2, "Grab char input");
    GenerateFunctionFooter("inputc", true);

    // outputc
    GenerateFunctionHeader("outputc", true);
    Emitter::EmitRM("LD", 3, -2, 1, "Load parameter");
    Emitter::EmitRO("OUTC", 3, 3, 3, "Output char");
    GenerateFunctionFooter("outputc", true);

    // outnl
    GenerateFunctionHeader("outnl", true);
    Emitter::EmitRO("OUTNL", 3, 3, 3, "Output a newline");
    GenerateFunctionFooter("outnl", true);
}

void CodeGenerator::GenerateInitCode()
{
    // Backpatch to instruction 0 to jump to init code
    Emitter::BackPatchAJumpToHere(0, "Jump to init [backpatch]");

    // The actual init
    Emitter::EmitComment("INIT");
    Emitter::EmitRM("LDA", 1, 0, 0, "Set first frame at end of globals");
    Emitter::EmitRM("ST", 1, 0, 1, "Store old fp (point to self)"); // maybe

    GenerateInitGlobalsAndStatics();

    Emitter::EmitRM("LDA", 3, 1, 7, "Return address in ac");
    Emitter::EmitRM("JMP", 7, (jumpTable.at("main") - 1) - Emitter::emitLoc, 7, "Jump to main"); // needs backpatching to know where main is
    Emitter::EmitRO("HALT", 0, 0, 0, "DONE!");
    Emitter::EmitComment("END INIT");
}

// todo: this
void CodeGenerator::GenerateInitGlobalsAndStatics()
{
    Emitter::EmitComment("INIT GLOBALS AND STATICS");
    Emitter::EmitComment("END INIT GLOBALS AND STATICS");
}

// generates an entire function
void CodeGenerator::GenerateFunction(TreeNode* funcNode)
{
    if(funcNode == nullptr)
        return;

    std::string funcName = funcNode->tokenData->tokenStr;

    GenerateFunctionHeader(funcName);

    GenerateCodeImpl(funcNode->middleChild);

    GenerateFunctionFooter(funcName);
}

void CodeGenerator::GenerateFunctionHeader(std::string funcName, bool isIOFunc)
{
    jumpTable.insert({funcName, Emitter::emitLoc});

    Emitter::EmitComment("");
    Emitter::EmitComment("** ** ** ** ** ** ** ** ** ** ** **");
    Emitter::EmitComment("FUNCTION " + funcName);

    if(!isIOFunc) {
        Emitter::EmitComment("TOFF set beginning of frame: " + std::to_string(tOffset));
    }

    Emitter::EmitRM("ST", 3, -1, 1, "Store return address");
}

void CodeGenerator::GenerateFunctionFooter(std::string funcName, bool isIOFunc)
{
    if(!isIOFunc) {
        Emitter::EmitComment("Add standard closing in case there is no return statement");
        Emitter::EmitRM("LDC", 2, 0, 6, "Set return value to 0");
    }

    Emitter::EmitRM("LD", 3, -1, 1, "Load return address");
    Emitter::EmitRM("LD", 1, 0, 1, "Adjust fp");
    Emitter::EmitRM("JMP", 7, 0, 3, "Return");
    Emitter::EmitComment("END FUNCTION " + funcName);
}

void CodeGenerator::GenerateCompound(TreeNode* compNode)
{
    if(compNode == nullptr)
        return;

    int tOffRecover = tOffset;
    Emitter::EmitComment("COMPOUND");
    Emitter::EmitComment("TOFF set begin temp space: " + std::to_string(tOffset));
    Emitter::EmitComment("Compound body");

    GenerateCodeImpl(compNode->middleChild);

    tOffset = tOffRecover;
    Emitter::EmitComment("TOFF set recover: " + std::to_string(tOffset));
    Emitter::EmitComment("END COMPOUND");
}

void CodeGenerator::GenerateCall(TreeNode* callNode)
{
    if(callNode == nullptr)
        return;

    std::string callName = callNode->tokenData->tokenStr;
    int tOffBeforeGhostFrame = tOffset;

    Emitter::EmitComment("CALL " + callName);
    Emitter::EmitRM("ST", 1, tOffset, 1, "Store fp in ghost frame for " + callName);
    tOffset--;
    Emitter::EmitComment("TOFF dec room for fp: " + std::to_string(tOffset));
    tOffset--;
    Emitter::EmitComment("TOFF dec room for return ptr: " + std::to_string(tOffset));

    GenerateCallParams(callNode->leftChild, 1);
    Emitter::EmitComment("Param end " + callName);

    Emitter::EmitRM("LDA", 1, -2, 1, "Ghost frame becomes new active frame");
    Emitter::EmitRM("LDA", 3, 1, 7, "Return address in ac");
    Emitter::EmitRM("JMP", 7, (jumpTable.at(callName) - 1) - Emitter::emitLoc, 7, "CALL " + callName);
    Emitter::EmitRM("LDA", 3, 0, 2, "Save the result in ac");

    Emitter::EmitComment("Call end " + callName);
    Emitter::EmitComment("TOFF set before ghost frame: " + std::to_string(tOffBeforeGhostFrame));
    tOffset = tOffBeforeGhostFrame;
}

void CodeGenerator::GenerateCallParams(TreeNode* paramNode, int paramNum)
{
    if(paramNode == nullptr)
        return;

    Emitter::EmitComment("Param " + std::to_string(paramNum));

    // load in the param
    if(paramNode->isConst) {
        Emitter::EmitRM("LDC", 3, paramNode->tokenData->numVal, 6, "Load constant");
    }
    else {
        Emitter::EmitRM("LD", 3, paramNode->offset, 1, "Load variable " + paramNode->tokenData->tokenStr);
    }

    Emitter::EmitRM("ST", 3, tOffset, 1, "Push parameter");

    tOffset--;
    Emitter::EmitComment("TOFF parm dec: " + std::to_string(tOffset));

    if(paramNode->sibling != nullptr) {
        GenerateCallParams(paramNode->sibling, paramNum + 1);
    }
}

void CodeGenerator::GenerateReturn(TreeNode* retNode)
{
    Emitter::EmitComment("RETURN");
    Emitter::EmitRM("LD", 3, -1, 1, "Load return address");
    Emitter::EmitRM("LD", 1, 0, 1, "Adjust fp");
    Emitter::EmitRM("JMP", 7, 0, 3, "Return");
}

void CodeGenerator::GenerateAssign(TreeNode* assignNode)
{
    Emitter::EmitRM("LDC", 3, assignNode->middleChild->tokenData->numVal, 6, "Load integer constant");
    Emitter::EmitRM("ST", 3, assignNode->leftChild->offset, 1, "Store variable " + assignNode->leftChild->tokenData->tokenStr);
    tOffset--;
}