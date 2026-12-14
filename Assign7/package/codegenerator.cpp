#include "codegenerator.h"
#include "emitter.h"
#include "parser.tab.h"

#include <algorithm>
#include <cstdio>
#include <ctime>
#include <string>
#include <vector>

std::unordered_map<std::string, int> CodeGenerator::jumpTable;
std::stack<int> CodeGenerator::breakStack;
int CodeGenerator::tOffset = -2;
int CodeGenerator::gOffset = 0;
TreeNode* CodeGenerator::root = nullptr;

// globalEnd is the offset of the end of global space (as computed by the semantic analyzer)
void CodeGenerator::GenerateCode(TreeNode* node, std::string filename, int globalEnd)
{
    root = node;
    gOffset = globalEnd;

    Emitter::Initialize(filename);
    GenerateHeader(filename);
    GenerateIOFunctions();

    GenerateList(node);

    GenerateInitCode();
    Emitter::Close();
}

// generates a node and every sibling that follows it
void CodeGenerator::GenerateList(TreeNode* node)
{
    for(; node != nullptr; node = node->sibling)
        GenerateNode(node);
}

// generates exactly one node. isExp is true when the node is a sub-expression
// (an operand, a call argument, a return value...) rather than a whole statement
void CodeGenerator::GenerateNode(TreeNode* node, bool isExp)
{
    if(node == nullptr)
        return;

    // skip over IO functions because those are already implemented
    if(node->tokenData != nullptr && node->tokenData->lineNum == -1)
        return;

    if(node->nodeType == TreeNode::NodeType::DECLNODE) {
        switch(node->subType.decl) {
            case TreeNode::DeclType::FUNCTYPE:
                GenerateFunction(node);
                break;
            default:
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

            case TreeNode::StmtType::FORTYPE:
                GenerateFor(node);
                break;

            case TreeNode::StmtType::WHILETYPE:
                GenerateWhile(node);
                break;

            case TreeNode::StmtType::IFTYPE:
                GenerateIf(node);
                break;

            case TreeNode::StmtType::BREAKTYPE:
                GenerateBreak(node);
                break;

            default:
                break;
        }
    }

    if(node->nodeType == TreeNode::NodeType::EXPNODE)
    {
        if(!isExp)
            Emitter::EmitComment("EXPRESSION");
        switch(node->subType.exp) {
            case TreeNode::ExpType::CALLTYPE:
                GenerateCall(node);
                break;
            case TreeNode::ExpType::ASSIGNTYPE:
                GenerateAssign(node);
                break;
            case TreeNode::ExpType::CONSTTYPE:
                GenerateConst(node);
                break;
            case TreeNode::ExpType::OPTYPE:
                GenerateOp(node);
                break;
            case TreeNode::ExpType::IDTYPE:
                GenerateID(node);
                break;
            default:
                break;
        }
    }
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
    Emitter::EmitComment("File compiled: ", filename);
    Emitter::EmitComment("Date compiled: ", now);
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
    Emitter::EmitRM("LDA", 1, gOffset, 0, "set first frame at end of globals");
    Emitter::EmitRM("ST", 1, 0, 1, "store old fp (point to self)");

    GenerateInitGlobalsAndStatics();

    Emitter::EmitRM("LDA", 3, 1, 7, "Return address in ac");
    Emitter::EmitRM("JMP", 7, (jumpTable.at("main") - 1) - Emitter::emitLoc, 7, "Jump to main");
    Emitter::EmitRO("HALT", 0, 0, 0, "DONE!");
    Emitter::EmitComment("END INIT");
}

// Collect every static array declared anywhere inside a function (they live in global space).
// funcName is remembered because the reference labels them "name-function".
static void CollectStaticArrays(TreeNode* node, std::string funcName, std::vector<std::pair<TreeNode*, std::string>>& out)
{
    for(; node != nullptr; node = node->sibling) {
        if(node->nodeType == TreeNode::NodeType::DECLNODE) {
            if(node->subType.decl == TreeNode::DeclType::FUNCTYPE)
                funcName = node->tokenData->tokenStr;
            else if(node->subType.decl == TreeNode::DeclType::VARTYPE &&
                    node->isArray && node->scopeType == TreeNode::ScopeType::LOCALSTATIC)
                out.push_back({node, funcName});
        }
        CollectStaticArrays(node->leftChild, funcName, out);
        CollectStaticArrays(node->middleChild, funcName, out);
        CollectStaticArrays(node->rightChild, funcName, out);
    }
}

// Collect every static variable declared anywhere inside a function (they live in global space).
// funcName is remembered because the reference labels static arrays "name-function".
static void CollectStatics(TreeNode* node, std::string funcName, std::vector<std::pair<TreeNode*, std::string>>& out)
{
    for(; node != nullptr; node = node->sibling) {
        if(node->nodeType == TreeNode::NodeType::DECLNODE) {
            if(node->subType.decl == TreeNode::DeclType::FUNCTYPE)
                funcName = node->tokenData->tokenStr;
            else if(node->subType.decl == TreeNode::DeclType::VARTYPE &&
                    node->scopeType == TreeNode::ScopeType::LOCALSTATIC &&
                    (node->isArray || node->leftChild != nullptr))
                out.push_back({node, funcName});
        }
        CollectStatics(node->leftChild, funcName, out);
        CollectStatics(node->middleChild, funcName, out);
        CollectStatics(node->rightChild, funcName, out);
    }
}

// Every global/static array needs its size stored in the slot just before its first element (plus its
// contents if it was given a string), and every initialized global/static scalar needs its value stored.
// The reference compiler emits all of these in order of variable name (it walks its symbol table), not in
// the order they were declared.
void CodeGenerator::GenerateInitGlobalsAndStatics()
{
    Emitter::EmitComment("INIT GLOBALS AND STATICS");

    // (declaration, label suffix) -- globals are added first so they come before a static of the same name
    std::vector<std::pair<TreeNode*, std::string>> entries;
    for(TreeNode* decl = root; decl != nullptr; decl = decl->sibling) {
        if(decl->nodeType == TreeNode::NodeType::DECLNODE &&
           decl->subType.decl == TreeNode::DeclType::VARTYPE &&
           (decl->isArray || decl->leftChild != nullptr))
            entries.push_back({decl, ""});
    }
    CollectStatics(root, "", entries);

    // The reference walks a symbol table keyed by "name" for globals and "name-function" for statics.
    auto keyOf = [](const std::pair<TreeNode*, std::string>& e) {
        std::string name = e.first->tokenData->tokenStr;
        return e.second.empty() ? name : name + "-" + e.second;
    };
    std::stable_sort(entries.begin(), entries.end(), [&](const std::pair<TreeNode*, std::string>& a, const std::pair<TreeNode*, std::string>& b) {
        return keyOf(a) < keyOf(b);
    });
    // Two statics with the same name in one function (e.g. in different blocks) collide in that table;
    // only the first one is initialized.
    entries.erase(std::unique(entries.begin(), entries.end(), [&](const std::pair<TreeNode*, std::string>& a, const std::pair<TreeNode*, std::string>& b) {
        return !a.second.empty() && keyOf(a) == keyOf(b);
    }), entries.end());

    for(auto& entry : entries) {
        TreeNode* decl = entry.first;
        std::string name = decl->tokenData->tokenStr;

        if(!decl->isArray) {
            Emitter::EmitComment("Init global symbol ", name);
            GenerateNode(decl->leftChild, true);      // evaluates the initializer into R3
            Emitter::EmitRM("ST", 3, decl->offset, 0, "Store variable", name);
            continue;
        }

        std::string label = entry.second.empty() ? name : name + "-" + entry.second;
        Emitter::EmitComment("Init global array symbol ", label);
        Emitter::EmitRM("LDC", 3, decl->indexOrSize - 1, 6, "load size of array", name);
        Emitter::EmitRM("ST", 3, decl->offset + 1, 0, "save size of array", name);
        if(decl->leftChild != nullptr)
            GenerateArrInitVal(decl, "global");
    }

    Emitter::EmitComment("END INIT GLOBALS AND STATICS");
}

// local arrays need their size stored in the slot just before their first element
// todo: initialized scalars and array contents
void CodeGenerator::GenerateInitLocals(TreeNode* declNode)
{
    for(TreeNode* decl = declNode; decl != nullptr; decl = decl->sibling) {
        if(decl->nodeType != TreeNode::NodeType::DECLNODE ||
           decl->subType.decl != TreeNode::DeclType::VARTYPE)
            continue;

        if(decl->isArray && decl->scopeType == TreeNode::ScopeType::LOCAL) {
            Emitter::EmitComment("Init local symbol ", decl->tokenData->tokenStr);
            Emitter::EmitRM("LDC", 3, decl->indexOrSize - 1, 6, "init size of array", decl->tokenData->tokenStr);
            Emitter::EmitRM("ST", 3, decl->offset + 1, 1, "save size of array", decl->tokenData->tokenStr);
            if(decl->leftChild != nullptr)
                GenerateArrInitVal(decl, "local");
        }
        else if(!decl->isArray && decl->scopeType == TreeNode::ScopeType::LOCAL && decl->leftChild != nullptr) {
            Emitter::EmitComment("Init local symbol ", decl->tokenData->tokenStr);
            GenerateNode(decl->leftChild, true);      // evaluates the initializer into R3
            Emitter::EmitRM("ST", 3, decl->offset, 1, "Store variable", decl->tokenData->tokenStr);
        }
    }
}

// generates an entire function
void CodeGenerator::GenerateFunction(TreeNode* funcNode)
{
    if(funcNode == nullptr)
        return;

    std::string funcName = funcNode->tokenData->tokenStr;

    tOffset = funcNode->indexOrSize;

    GenerateFunctionHeader(funcName);

    GenerateList(funcNode->middleChild);

    GenerateFunctionFooter(funcName);
}

void CodeGenerator::GenerateFunctionHeader(std::string funcName, bool isIOFunc)
{
    jumpTable.insert({funcName, Emitter::emitLoc});

    Emitter::EmitComment("");
    Emitter::EmitComment("** ** ** ** ** ** ** ** ** ** ** **");
    Emitter::EmitComment("FUNCTION", funcName);

    if(!isIOFunc) {
        Emitter::EmitComment("TOFF set beginning of frame:", tOffset);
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
    Emitter::EmitComment("END FUNCTION", funcName);
}

void CodeGenerator::GenerateCompound(TreeNode* compNode)
{
    if(compNode == nullptr)
        return;

    // the analyzer left the offset just past this compound's locals in indexOrSize
    int tOffRecover = tOffset;
    tOffset = compNode->indexOrSize;

    Emitter::EmitComment("COMPOUND");
    Emitter::EmitComment("TOFF set begin temp space:", tOffset);

    GenerateInitLocals(compNode->leftChild);

    Emitter::EmitComment("Compound Body");

    GenerateList(compNode->middleChild);

    tOffset = tOffRecover;
    Emitter::EmitComment("TOFF set recover:", tOffset);
    Emitter::EmitComment("END COMPOUND");
}

void CodeGenerator::GenerateCall(TreeNode* callNode)
{
    if(callNode == nullptr)
        return;

    std::string callName = callNode->tokenData->tokenStr;
    int tOffBeforeGhostFrame = tOffset;

    Emitter::EmitComment("CALL", callName);
    Emitter::EmitRM("ST", 1, tOffset, 1, "Store fp in ghost frame for", callName);
    tOffset--;
    Emitter::EmitComment("TOFF dec room for fp:", tOffset);
    tOffset--;
    Emitter::EmitComment("TOFF dec room for return ptr:", tOffset);

    GenerateCallParams(callNode->leftChild, 1);
    Emitter::EmitComment("Param end", callName);

    Emitter::EmitRM("LDA", 1, tOffBeforeGhostFrame, 1, "Ghost frame becomes new active frame");
    Emitter::EmitRM("LDA", 3, 1, 7, "Return address in ac");
    Emitter::EmitRM("JMP", 7, (jumpTable.at(callName) - 1) - Emitter::emitLoc, 7, "CALL", callName);
    Emitter::EmitRM("LDA", 3, 0, 2, "Save the result in ac");

    Emitter::EmitComment("Call end", callName);
    tOffset = tOffBeforeGhostFrame;
    Emitter::EmitComment("TOFF set before ghost frame:", tOffset);
}

void CodeGenerator::GenerateCallParams(TreeNode* paramNode, int paramNum)
{
    for(; paramNode != nullptr; paramNode = paramNode->sibling, paramNum++) {
        Emitter::EmitComment("Param", paramNum);

        // load in the param (an array param loads the address of its base)
        GenerateNode(paramNode, true);

        Emitter::EmitRM("ST", 3, tOffset, 1, "Push parameter");

        tOffset--;
        Emitter::EmitComment("TOFF parm dec:", tOffset);
    }
}

void CodeGenerator::GenerateReturn(TreeNode* retNode)
{
    Emitter::EmitComment("RETURN");

    if(retNode->leftChild != nullptr) {
        GenerateNode(retNode->leftChild, true);
        Emitter::EmitRM("LDA", 2, 0, 3, "Copy result to return register");
    }

    Emitter::EmitRM("LD", 3, -1, 1, "Load return address");
    Emitter::EmitRM("LD", 1, 0, 1, "Adjust fp");
    Emitter::EmitRM("JMP", 7, 0, 3, "Return");
}

// for i = start to stop [by step] body
//   The index variable sits at idx, with the stop value and step value in the two slots below it.
//   The analyzer put the first free temp slot (below those) in the for node's indexOrSize.
void CodeGenerator::GenerateFor(TreeNode* forNode)
{
    TreeNode* rangeNode = forNode->middleChild;
    int idxVarPos = forNode->leftChild->offset;

    Emitter::EmitComment("FOR");

    // (like the reference, tOffset is left at this value after the loop rather than the value on entry)
    tOffset = forNode->indexOrSize;
    Emitter::EmitComment("TOFF set:", tOffset);
    tOffset--;
    Emitter::EmitComment("TOFF dec:", tOffset);
    tOffset--;
    Emitter::EmitComment("TOFF dec:", tOffset);

    GenerateNode(rangeNode->leftChild, true);
    Emitter::EmitRM("ST", 3, idxVarPos, 1, "save starting value in index variable");

    GenerateNode(rangeNode->middleChild, true);
    Emitter::EmitRM("ST", 3, idxVarPos - 1, 1, "save stop value");

    if(rangeNode->rightChild == nullptr)
        Emitter::EmitRM("LDC", 3, 1, 6, "default increment by 1");
    else
        GenerateNode(rangeNode->rightChild, true);
    Emitter::EmitRM("ST", 3, idxVarPos - 2, 1, "save step value");

    Emitter::EmitComment("Test (index var, stop, step) and jump");
    int testLoc = Emitter::emitLoc;     // the bottom of the loop jumps back here
    Emitter::EmitRM("LD", 4, idxVarPos, 1, "loop index");
    Emitter::EmitRM("LD", 5, idxVarPos - 1, 1, "stop value");
    Emitter::EmitRM("LD", 3, idxVarPos - 2, 1, "step value");
    Emitter::EmitRO("SLT", 3, 4, 5, "for loop test: Op <");
    Emitter::EmitRM("JNZ", 3, 1, 7, "Jump to loop body");

    Emitter::EmitComment("Jump to end of loop for break statements");
    int skipLoc = Emitter::EmitSkip(1);  // reserved; backpatched to jump past the loop
    breakStack.push(skipLoc);

    Emitter::EmitComment("Body of for loop");
    GenerateNode(forNode->rightChild);

    Emitter::EmitComment("Bottom of loop increment and jump");
    Emitter::EmitRM("LD", 3, idxVarPos, 1, "Load index");
    Emitter::EmitRM("LD", 5, idxVarPos - 2, 1, "Load step");
    Emitter::EmitRO("ADD", 3, 3, 5, "increment");
    Emitter::EmitRM("ST", 3, idxVarPos, 1, "store back to index");
    Emitter::EmitGotoAbs(testLoc, "Go to beginning of loop");

    Emitter::BackPatchAJumpToHere(skipLoc, "Jump past loop [backpatch]");

    tOffset++;
    Emitter::EmitComment("TOFF inc:", tOffset);
    tOffset++;
    Emitter::EmitComment("TOFF inc:", tOffset);

    Emitter::EmitComment("END LOOP");

    breakStack.pop();
}

void CodeGenerator::GenerateWhile(TreeNode* whileNode)
{
    int whileLoc = Emitter::emitLoc - 1;

    Emitter::EmitComment("WHILE");

    GenerateNode(whileNode->leftChild, true);

    Emitter::EmitRM("JNZ", 3, 1, 7, "Jump to while part");
    Emitter::EmitComment("DO");

    int backpatchTo = Emitter::EmitSkip(1);
    breakStack.push(backpatchTo);

    GenerateNode(whileNode->middleChild);

    Emitter::EmitRM("JMP", 7, whileLoc - Emitter::emitLoc, 7, "go to beginning of loop");
    Emitter::BackPatchAJumpToHere(backpatchTo, "Jump past loop [backpatch]");

    Emitter::EmitComment("END WHILE");

    breakStack.pop();
}

void CodeGenerator::GenerateIf(TreeNode* ifNode)
{
    Emitter::EmitComment("IF");
    GenerateNode(ifNode->leftChild, true);

    int backpatchTo = Emitter::EmitSkip(1);

    Emitter::EmitComment("THEN");
    GenerateNode(ifNode->middleChild);

    int oldLoc = Emitter::emitLoc;
    Emitter::emitLoc = backpatchTo;
    int jzrOffset = oldLoc - backpatchTo - (ifNode->rightChild == nullptr ? 1 : 0);
    Emitter::EmitRM("JZR", 3, jzrOffset, 7, "Jump around the THEN if false [backpatch]");
    Emitter::emitLoc = oldLoc;

    if(ifNode->rightChild != nullptr) {
        backpatchTo = Emitter::EmitSkip(1);
        Emitter::EmitComment("ELSE");
        GenerateNode(ifNode->rightChild);
        Emitter::BackPatchAJumpToHere(backpatchTo, "Jump around the ELSE [backpatch]");
    }

    Emitter::EmitComment("END IF");
}

void CodeGenerator::GenerateBreak(TreeNode* breakNode)
{
    Emitter::EmitComment("BREAK");
    Emitter::EmitRM("JMP", 7, -1 * (Emitter::emitLoc + 1 - breakStack.top()), 7, "break");
}

static bool IsCompoundAssign(int tokenClass)
{
    return tokenClass == ADDASS || tokenClass == SUBASS || tokenClass == MULASS || tokenClass == DIVASS;
}

// ac = ac1 <op> ac for a compound assignment (+=, -=, *=, /=)
static void EmitCompoundOp(int tokenClass)
{
    switch(tokenClass) {
        case ADDASS: Emitter::EmitRO("ADD", 3, 4, 3, "op +="); break;
        case SUBASS: Emitter::EmitRO("SUB", 3, 4, 3, "op -="); break;
        case MULASS: Emitter::EmitRO("MUL", 3, 4, 3, "op *="); break;
        case DIVASS: Emitter::EmitRO("DIV", 3, 4, 3, "op /="); break;
    }
}

void CodeGenerator::GenerateAssign(TreeNode* assignNode)
{
    int op = assignNode->tokenData->tokenClass;
    TreeNode* lhs = assignNode->leftChild;
    TreeNode* rhs = assignNode->middleChild;

    // x++ / x-- / a[i]++ / a[i]-- have no right hand side
    if(op == INC || op == DEC) {
        GenerateIncDec(lhs, op == INC ? 1 : -1);
        return;
    }

    // a[i] = rhs, a[i] += rhs ... : the index is computed first, then the right hand side
    if(lhs->nodeType == TreeNode::NodeType::EXPNODE &&
       lhs->subType.exp == TreeNode::ExpType::OPTYPE &&
       lhs->tokenData->tokenClass == LBRACKET) {
        GenerateArrayStore(lhs, rhs, op);
        return;
    }

    // a = b : whole array assignment (the rhs leaves the address of its first element in ac)
    if(op != INC && !IsCompoundAssign(op) && lhs->isArray) {
        GenerateNode(rhs, true);
        GenerateArrayCopy(lhs, lhs->tokenData->tokenStr);
        return;
    }

    GenerateNode(rhs, true);

    // x += rhs : the old value of x is loaded into ac1 and combined with the right hand side in ac
    if(IsCompoundAssign(op)) {
        Emitter::EmitRM("LD", 4, lhs->offset, BaseReg(lhs), "load lhs variable", lhs->tokenData->tokenStr);
        EmitCompoundOp(op);
    }

    GenerateStore(lhs);
}

// char x[n]:"str" -- copy the string literal into the array that was just declared.
// kind is "local" or "global" (statics live in global space)
void CodeGenerator::GenerateArrInitVal(TreeNode* decl, std::string kind)
{
    Emitter::EmitComment("Init " + kind + " array content", decl->tokenData->tokenStr);
    GenerateConst(decl->leftChild);
    GenerateArrayCopy(decl, "");
}

// Copy the array whose address is in ac into lhs. The smaller of the two sizes is how much gets moved.
void CodeGenerator::GenerateArrayCopy(TreeNode* lhs, std::string name)
{
    if(lhs->scopeType == TreeNode::ScopeType::PARAMETER)
        Emitter::EmitRM("LD", 4, lhs->offset, BaseReg(lhs), "address of lhs", name);
    else
        Emitter::EmitRM("LDA", 4, lhs->offset, BaseReg(lhs), "address of lhs", name);
    Emitter::EmitRM("LD", 5, 1, 3, "size of rhs");
    Emitter::EmitRM("LD", 6, 1, 4, "size of lhs");
    Emitter::EmitRO("ORD", 5, 6, 6, "pick smallest size");
    Emitter::EmitRO("MOVB", 4, 3, 5, "array op =");
}

// x++, x--, a[i]++, a[i]--: load the old value, add delta (+1/-1) with LDA, store it back.
// For an element the index is already in ac, so no push/pop is needed to find its address.
void CodeGenerator::GenerateIncDec(TreeNode* lhs, int delta)
{
    const char* what = delta > 0 ? "increment value of" : "decrement value of";

    if(lhs->nodeType == TreeNode::NodeType::EXPNODE &&
       lhs->subType.exp == TreeNode::ExpType::OPTYPE &&
       lhs->tokenData->tokenClass == LBRACKET) {
        TreeNode* arr = lhs->leftChild;
        std::string name = arr->tokenData->tokenStr;

        GenerateNode(lhs->middleChild, true);
        GenerateArrayBaseLoad(arr, 5);
        Emitter::EmitRO("SUB", 5, 5, 3, "Compute offset of value");
        Emitter::EmitRM("LD", 3, 0, 5, "load lhs variable", name);
        Emitter::EmitRM("LDA", 3, delta, 3, what, name);
        Emitter::EmitRM("ST", 3, 0, 5, "Store variable", name);
        return;
    }

    std::string name = lhs->tokenData->tokenStr;
    Emitter::EmitRM("LD", 3, lhs->offset, BaseReg(lhs), "load lhs variable", name);
    Emitter::EmitRM("LDA", 3, delta, 3, what, name);
    GenerateStore(lhs);
}

// a[index] = rhs
//   index -> ac, push it, rhs -> ac, pop the index into ac1,
//   then compute the address of the element in ac2 and store through it.
//   A compound assignment (+= ...) first loads the old element through that address.
void CodeGenerator::GenerateArrayStore(TreeNode* lhs, TreeNode* rhs, int assignOp)
{
    TreeNode* arr = lhs->leftChild;
    TreeNode* index = lhs->middleChild;

    GenerateNode(index, true);
    Emitter::EmitRM("ST", 3, tOffset, 1, "Push index");
    tOffset--;
    Emitter::EmitComment("TOFF dec:", tOffset);

    GenerateNode(rhs, true);

    tOffset++;
    Emitter::EmitComment("TOFF inc:", tOffset);
    Emitter::EmitRM("LD", 4, tOffset, 1, "Pop index");

    GenerateArrayBaseLoad(arr, 5);
    Emitter::EmitRO("SUB", 5, 5, 4, "Compute offset of value");

    if(IsCompoundAssign(assignOp)) {
        Emitter::EmitRM("LD", 4, 0, 5, "load lhs variable", arr->tokenData->tokenStr);
        EmitCompoundOp(assignOp);
    }

    Emitter::EmitRM("ST", 3, 0, 5, "Store variable", arr->tokenData->tokenStr);
}

void CodeGenerator::GenerateConst(TreeNode* constNode)
{
    // a string literal lives in global memory; put it there and load its address
    if(constNode->isArray) {
        Emitter::EmitStrLit(constNode->offset, constNode->tokenData->GetNakedString());
        Emitter::EmitRM("LDA", 3, constNode->offset, 0, "Load address of char array");
        return;
    }

    switch(constNode->varType) {
        case TreeNode::VarType::BOOLEAN:
            Emitter::EmitRM("LDC", 3, constNode->tokenData->numVal, 6, "Load Boolean constant");
            break;
        case TreeNode::VarType::CHARACTER:
            Emitter::EmitRM("LDC", 3, constNode->tokenData->numVal, 6, "Load char constant");
            break;
        default:
            Emitter::EmitRM("LDC", 3, constNode->tokenData->numVal, 6, "Load integer constant");
            break;
    }
}

void CodeGenerator::GenerateOp(TreeNode* opNode)
{
    // unary operators have only a left child
    if(opNode->middleChild == nullptr) {
        if(opNode->leftChild != nullptr && opNode->tokenData->tokenClass == STAR) {
            // sizeof: the array's size is stored just past the first element's address
            GenerateNode(opNode->leftChild, true);
            Emitter::EmitRM("LD", 3, 1, 3, "Load array size");
        }
        else if(opNode->leftChild != nullptr && opNode->tokenData->tokenClass == MINUS) {
            GenerateNode(opNode->leftChild, true);
            Emitter::EmitRO("NEG", 3, 3, 3, "Op unary -");
        }
        else if(opNode->leftChild != nullptr && opNode->tokenData->tokenClass == NOT) {
            GenerateNode(opNode->leftChild, true);
            Emitter::EmitRM("LDC", 4, 1, 6, "Load 1");
            Emitter::EmitRO("XOR", 3, 3, 4, "Op XOR to get logical not");
        }
        else if(opNode->leftChild != nullptr && opNode->tokenData->tokenClass == QUESTION) {
            GenerateNode(opNode->leftChild, true);
            Emitter::EmitRO("RND", 3, 3, 6, "Op ?");
        }
        // todo: other unary operators (not, ?)
        return;
    }
    if(opNode->leftChild == nullptr)
        return;

    GenerateNode(opNode->leftChild, true);

    Emitter::EmitRM("ST", 3, tOffset, 1, "Push left side");

    tOffset--;
    Emitter::EmitComment("TOFF dec:", tOffset);

    GenerateNode(opNode->middleChild, true);

    tOffset++;
    Emitter::EmitComment("TOFF inc:", tOffset);

    Emitter::EmitRM("LD", 4, tOffset, 1, "Pop left into ac1");

    switch(opNode->tokenData->tokenClass) {
        case PLUS:
            Emitter::EmitRO("ADD", 3, 4, 3, "Op +");
            break;
        case MINUS:
            Emitter::EmitRO("SUB", 3, 4, 3, "Op -");
            break;
        case STAR:
            Emitter::EmitRO("MUL", 3, 4, 3, "Op *");
            break;
        case DIVIDE:
            Emitter::EmitRO("DIV", 3, 4, 3, "Op /");
            break;
        case MOD:
            Emitter::EmitRO("MOD", 3, 4, 3, "Op %");
            break;
        case LBRACKET:
            Emitter::EmitRO("SUB", 3, 4, 3, "compute location from index");
            Emitter::EmitRM("LD", 3, 0, 3, "Load array element");
            break;
        case AND:
            Emitter::EmitRO("AND", 3, 4, 3, "Op AND");
            break;
        case OR:
            Emitter::EmitRO("OR", 3, 4, 3, "Op OR");
            break;
        case GT:
            Emitter::EmitRO("TGT", 3, 4, 3, "Op >");
            break;
        case LT:
            Emitter::EmitRO("TLT", 3, 4, 3, "Op <");
            break;
        case EQ:
            Emitter::EmitRO("TEQ", 3, 4, 3, "Op ==");
            break;
        case LEQ:
            Emitter::EmitRO("TLE", 3, 4, 3, "Op <=");
            break;
        case GEQ:
            Emitter::EmitRO("TGE", 3, 4, 3, "Op >=");
            break;
        case NEQ:
            Emitter::EmitRO("TNE", 3, 4, 3, "Op !=");
        default:
            break;
    }
}

void CodeGenerator::GenerateID(TreeNode* idNode)
{
    GenerateLoad(idNode);
}

// register that a variable's offset is relative to: globals and statics live off r0, everything else off the frame pointer
int CodeGenerator::BaseReg(TreeNode* varNode)
{
    switch(varNode->scopeType) {
        case TreeNode::ScopeType::GLOBAL:
        case TreeNode::ScopeType::LOCALSTATIC:
            return 0;
        default:
            return 1;
    }
}

// put the address of the first element of an array into reg.
// An array parameter already holds that address, so it is loaded; any other array is
// storage in the frame/globals, so its address is computed.
void CodeGenerator::GenerateArrayBaseLoad(TreeNode* arrNode, int reg)
{
    std::string name = arrNode->tokenData->tokenStr;

    if(arrNode->scopeType == TreeNode::ScopeType::PARAMETER)
        Emitter::EmitRM("LD", reg, arrNode->offset, BaseReg(arrNode), "Load address of base of array", name);
    else
        Emitter::EmitRM("LDA", reg, arrNode->offset, BaseReg(arrNode), "Load address of base of array", name);
}

void CodeGenerator::GenerateStore(TreeNode* storeNode)
{
    switch(storeNode->scopeType) {
        case TreeNode::ScopeType::LOCAL:
        case TreeNode::ScopeType::PARAMETER:
        case TreeNode::ScopeType::GLOBAL:
        case TreeNode::ScopeType::LOCALSTATIC:
            Emitter::EmitRM("ST", 3, storeNode->offset, BaseReg(storeNode), "Store variable", storeNode->tokenData->tokenStr);
            break;
        default:
            break;
    }
}

void CodeGenerator::GenerateLoad(TreeNode* loadNode)
{
    switch(loadNode->scopeType) {
        case TreeNode::ScopeType::LOCAL:
        case TreeNode::ScopeType::PARAMETER:
        case TreeNode::ScopeType::GLOBAL:
        case TreeNode::ScopeType::LOCALSTATIC:
            if(loadNode->isArray)
                GenerateArrayBaseLoad(loadNode, 3);
            else
                Emitter::EmitRM("LD", 3, loadNode->offset, BaseReg(loadNode), "Load variable", loadNode->tokenData->tokenStr);
            break;
        default:
            break;
    }
}