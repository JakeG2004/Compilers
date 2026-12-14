#include <iostream>

#include "semanticanalyzer.h"
#include "errorhandler.h"
#include "symboltable.h"
#include "parser.tab.h"
#include "tokenclass.h"

SemanticAnalyzer* SemanticAnalyzer::instance = nullptr;

SemanticAnalyzer::SemanticAnalyzer(bool stDebug)
{
    symbolTable = new SymbolTable();
    symbolTable->debug(stDebug);
}

void SemanticAnalyzer::Analyze(TreeNode* node, bool isScopeBody)
{
    if(node == nullptr)
        return;

    auto argIt = callArgs.find(node);
    if(argIt != callArgs.end()) {
        int nParm = 0;
        for(TreeNode* a = argIt->second.func->leftChild; a != nullptr; a = a->sibling) nParm++;
        if(argIt->second.idx == nParm)
            ErrorHandler::AddTooManyParmsInCallError(argIt->second.call, argIt->second.func->tokenData->tokenStr, argIt->second.func->tokenData->lineNum);
    }

    bool deferInsert = node->nodeType == TreeNode::NodeType::DECLNODE
                    && node->subType.decl == TreeNode::DeclType::VARTYPE
                    && node->leftChild != nullptr;
    if(!deferInsert)
        InsertNodeIfReqd(node);

    if(node->nodeType == TreeNode::NodeType::EXPNODE &&
    node->subType.exp == TreeNode::ExpType::CONSTTYPE && node->isArray) {
        node->scopeType = TreeNode::ScopeType::GLOBAL;
        node->offset = globalOffset - 1;
        globalOffset -= node->indexOrSize;
    }

    // initialized declarations and parameters never trigger uninitialized warnings
    if(node->nodeType == TreeNode::NodeType::DECLNODE &&
       (node->subType.decl == TreeNode::DeclType::PARMTYPE || (node->subType.decl == TreeNode::DeclType::VARTYPE && node->leftChild != nullptr)))
        node->initializedAt = node;

    bool openedScope = EnterScopeIfReqd(node, isScopeBody);
    int savedLocal = localOffset;
    bool isFor = node->nodeType == TreeNode::NodeType::STMTNODE &&
                node->subType.stmt == TreeNode::StmtType::FORTYPE;

    if(node->nodeType == TreeNode::NodeType::STMTNODE && node->subType.stmt == TreeNode::StmtType::FORTYPE && node->leftChild)
        node->leftChild->initializedAt = node->leftChild;

    if(node->leftChild != nullptr && IsAssignmentOp(node))
        ResolveWithoutWarn(node->leftChild);

    if(IsFunction(node))
        currentFunc = node;
    if(IsLoop(node))
        loopStack.push(node);

    CheckForSymbolErrors(node);
    CheckForBreakErrors(node);

    // identifiers in a for-range are never resolved: no undeclared errors, no uninit warnings, and they don't count as uses
    bool isRange = node->nodeType == TreeNode::NodeType::STMTNODE && node->subType.stmt == TreeNode::StmtType::RANGETYPE;

    if(!isRange) {
        if(IsFunction(node))
            localOffset = -2;
        Analyze(node->leftChild);
        // a for loop keeps two hidden slots (stop value, step value) right after its index variable
        if(isFor)
            localOffset -= 2;
        if(IsFunction(node) || isFor) 
            node->indexOrSize = localOffset;   // -2 - param sizes
        CheckTestConditionErrors(node);
        Analyze(node->middleChild, IsFunction(node));
        // a while keeps its body in middleChild, a for in rightChild
        TreeNode* loopBody = (node->nodeType == TreeNode::NodeType::STMTNODE &&
                            node->subType.stmt == TreeNode::StmtType::WHILETYPE)
                        ? node->middleChild : node->rightChild;
        if(IsLoop(node) && loopBody == nullptr)
            loopBodyAllowancePending = true;
        Analyze(node->rightChild, IsLoop(node));
    }

    // compound assignment (+=, ...) also leaves its target initialized
    if(node->leftChild != nullptr && IsAssignmentOp(node) && GetSymbolToken(node) != ASSIGN && GetSymbolToken(node) != COLON) {
        TreeNode* target = IsInArray(node->leftChild) ? LookupNode(node->leftChild->leftChild, false) : LookupNode(node->leftChild, false);
        if(target != nullptr)
            target->initializedAt = node;
    }

    if(node->nodeType == TreeNode::NodeType::EXPNODE && node->subType.exp == TreeNode::ExpType::CALLTYPE)
        CheckCallArgErrors(node);

    // operator checks run after the operands so errors come out operands first
    CheckForOperatorErrors(node);
    CheckInitErrors(node);
    if(deferInsert)
        InsertNodeIfReqd(node);
    CheckForReturnErrors(node);
    CheckForRangeErrors(node);

    if(IsCompound(node)) {
        node->indexOrSize = localOffset;
    }

    if(openedScope)
        localOffset = savedLocal;

    ExitScopeIfReqd(node, openedScope);

    if(IsFunction(node))
        currentFunc = nullptr;

    if(IsLoop(node) && !loopStack.empty())
        loopStack.pop();

    if(callArgs.find(node) != callArgs.end())
        CheckSingleCallArg(node);

    Analyze(node->sibling);
}

void SemanticAnalyzer::StartAnalysis(TreeNode* node)
{
    instance = this;

    AddIOFunctions();
    Analyze(node, true);
    symbolTable->applyToAll(CheckUsageOnScopeExit);
    CheckForMain();
}

void SemanticAnalyzer::AddIOFunctions()
{
    TokenClass* inputNodeToken = new TokenClass(ID, -1, const_cast<char*>("input"), '\0', 0);
    TreeNode* inputNode = TreeNode::CreateFuncDecl(TreeNode::VarType::INTEGER, nullptr, nullptr, inputNodeToken);

    TokenClass* inputbNodeToken = new TokenClass(ID, -1, const_cast<char*>("inputb"), '\0', 0);
    TreeNode* inputbNode = TreeNode::CreateFuncDecl(TreeNode::VarType::BOOLEAN, nullptr, nullptr, inputbNodeToken);

    TokenClass* inputcNodeToken = new TokenClass(ID, -1, const_cast<char*>("inputc"), '\0', 0);
    TreeNode* inputcNode = TreeNode::CreateFuncDecl(TreeNode::VarType::CHARACTER, nullptr, nullptr, inputcNodeToken);

    TokenClass* outnlNodeToken = new TokenClass(ID, -1, const_cast<char*>("outnl"), '\0', 0);
    TreeNode* outnlNode = TreeNode::CreateFuncDecl(TreeNode::VarType::VOID, nullptr, nullptr, outnlNodeToken);

    TokenClass* outputToken = new TokenClass(ID, -1, const_cast<char*>("output"), '\0', 0);
    TokenClass* outputParms = new TokenClass(ID, -1, const_cast<char*>("*dummy*"), '\0', 0);
    TreeNode* outputParmNode = TreeNode::CreateParmDecl(outputParms);
    outputParmNode->varType = TreeNode::VarType::INTEGER;
    TreeNode* outputNode = TreeNode::CreateFuncDecl(TreeNode::VarType::VOID, outputParmNode, nullptr, outputToken);

    TokenClass* outputbToken = new TokenClass(ID, -1, const_cast<char*>("outputb"), '\0', 0);
    TokenClass* outputbParms = new TokenClass(ID, -1, const_cast<char*>("*dummy*"), '\0', 0);
    TreeNode* outputbParmNode = TreeNode::CreateParmDecl(outputbParms);
    outputbParmNode->varType = TreeNode::VarType::BOOLEAN;
    TreeNode* outputbNode = TreeNode::CreateFuncDecl(TreeNode::VarType::VOID, outputbParmNode, nullptr, outputbToken);

    TokenClass* outputcToken = new TokenClass(ID, -1, const_cast<char*>("outputc"), '\0', 0);
    TokenClass* outputcParms = new TokenClass(ID, -1, const_cast<char*>("*dummy*"), '\0', 0);
    TreeNode* outputcParmNode = TreeNode::CreateParmDecl(outputcParms);
    outputcParmNode->varType = TreeNode::VarType::CHARACTER;
    TreeNode* outputcNode = TreeNode::CreateFuncDecl(TreeNode::VarType::VOID, outputcParmNode, nullptr, outputcToken);

    inputNode->SetSibling(inputbNode);
    inputbNode->SetSibling(inputcNode);
    inputcNode->SetSibling(outputNode);
    outputNode->SetSibling(outputbNode);
    outputbNode->SetSibling(outputcNode);
    outputcNode->SetSibling(outnlNode);

    Analyze(inputNode, true);
}

// ============================
// === BULK CHECK FUNCTIONS ===
// ============================

void SemanticAnalyzer::CheckForOperatorErrors(TreeNode* node) 
{
    int symToken = GetSymbolToken(node);

    switch(symToken) {
        case LBRACKET:
            CheckLBracketErrors(node);
            break;

        case ASSIGN:
            CheckAssignErrors(node);
            break;

        case ADDASS:
        case SUBASS:
        case MULASS:
        case DIVASS:
        case MIN:
        case MAX:
        case PLUS:
        case DIVIDE:
        case MOD:
            CheckLHSRHSErrors(node, TreeNode::VarType::INTEGER);
            break;

        case LEQ:
        case LT:
        case GT:
        case GEQ:
        case EQ:
        case NEQ:
            CheckComparisonErrors(node);
            break;

        case INC:
        case DEC:
        case QUESTION:
        case NOT:
            CheckUnaryOpErrors(node);
            break;

        case MINUS:
            CheckMinusErrors(node);
            break;

        case STAR:
            CheckStarErrors(node);
            break;

        case AND:
        case OR:
            CheckLHSRHSErrors(node, TreeNode::VarType::BOOLEAN);
            break;
    }
}

void SemanticAnalyzer::CheckForSymbolErrors(TreeNode* node)
{
    if(node->nodeType == TreeNode::NodeType::EXPNODE) {
        switch(node->subType.exp) {
            case TreeNode::ExpType::IDTYPE:
                CheckUninitIDErrors(node);
                if(node->isStmtExp && IsFunction(LookupNode(node, false)))
                    ErrorHandler::AddFunVarError(node);
                break;

            case TreeNode::ExpType::CALLTYPE:
                CheckCallErrors(node);
                break;
        }
    }
}

void SemanticAnalyzer::CheckForReturnErrors(TreeNode* node)
{
    if(IsFunction(node)) {
        if(node->returnAt == nullptr && node->varType != TreeNode::VarType::VOID) {
            ErrorHandler::AddMissingRetWarn(node, node->tokenData->tokenStr, GetTypeStringOf(node));
        }
        return;
    }

    if(!(node->nodeType == TreeNode::NodeType::STMTNODE && node->subType.stmt == TreeNode::StmtType::RETURNTYPE))
        return;

    // the array error is reported after any return type error, so remember it for now
    bool returnsArray = node->leftChild != nullptr && IsArray(ResolveOperand(node->leftChild));

    CheckReturnTypeErrors(node);

    if(returnsArray)
        ErrorHandler::AddRetArrError(node);
}

void SemanticAnalyzer::CheckReturnTypeErrors(TreeNode* node)
{
    if(currentFunc == nullptr)
        return;

    TreeNode* lookedUpFunc = currentFunc;

    lookedUpFunc->returnAt = node;

    TreeNode::VarType expectedRetType = lookedUpFunc->varType;
    TreeNode::VarType actualRetType = TreeNode::VarType::VOID;
    if(node->leftChild != nullptr && !IsConst(node->leftChild)) {
        TreeNode* lookedUp = ResolveOperand(node->leftChild);
        if(lookedUp == nullptr) {
            return;
        } else {
            actualRetType = lookedUp->varType;
        }
    } else if(node->leftChild != nullptr){
        actualRetType = node->leftChild->varType;
    }

    if(expectedRetType != actualRetType && expectedRetType != TreeNode::VarType::VOID && node->leftChild != nullptr && IsFunction(ResolveOperand(node->leftChild))) {
        std::string actualTypeStr = GetTypeStringOf(actualRetType);
        ErrorHandler::AddRetValTypeError(node, lookedUpFunc->tokenData->tokenStr, GetTypeStringOf(lookedUpFunc), actualTypeStr, lookedUpFunc->tokenData->lineNum);
        return;
    }

    // any return expression counts, even a call to another void function
    if(expectedRetType == TreeNode::VarType::VOID && node->leftChild != nullptr) {
        ErrorHandler::AddUnexpectedRetValError(node, lookedUpFunc->tokenData->tokenStr, lookedUpFunc->tokenData->lineNum);
        return;
    }

    if(expectedRetType != TreeNode::VarType::VOID && actualRetType == TreeNode::VarType::VOID) {
        ErrorHandler::AddExpectedRetValError(node, lookedUpFunc->tokenData->tokenStr, GetTypeStringOf(lookedUpFunc), lookedUpFunc->tokenData->lineNum);
        return;
    }

    if(expectedRetType != actualRetType && expectedRetType != TreeNode::VarType::VOID) {
        std::string actualTypeStr = GetTypeStringOf(actualRetType);
        ErrorHandler::AddRetValTypeError(node, lookedUpFunc->tokenData->tokenStr, GetTypeStringOf(lookedUpFunc), actualTypeStr, lookedUpFunc->tokenData->lineNum);
        return;
    }
}

static void ClearRangeTypes(TreeNode* node)
{
    if(node == nullptr)
        return;

    if(!(node->nodeType == TreeNode::NodeType::EXPNODE && node->subType.exp == TreeNode::ExpType::CONSTTYPE))
        node->varType = TreeNode::VarType::INTEGER;

    ClearRangeTypes(node->leftChild);
    ClearRangeTypes(node->middleChild);
    ClearRangeTypes(node->rightChild);
}

void SemanticAnalyzer::CheckForRangeErrors(TreeNode* node)
{
    if(!(node->nodeType == TreeNode::NodeType::STMTNODE && node->subType.stmt == TreeNode::StmtType::RANGETYPE)) {
        return;
    }

    ClearRangeTypes(node->leftChild);
    ClearRangeTypes(node->middleChild);
    ClearRangeTypes(node->rightChild);

    TreeNode* children[3] = {node->leftChild, node->middleChild, node->rightChild};

    for(int i = 0; i < 3; i++) {
        TreeNode* curChild = children[i];
        if(i == 2 && curChild == nullptr)
            break;
        MarkRangeIdUses(children[i]);
        TreeNode* lookedUp = ResolveOperand(children[i]);
        if(IsFuncUse(children[i], lookedUp)) {
            ErrorHandler::AddFunVarError(children[i]);
            continue;
        }

        if(lookedUp != nullptr)
            curChild = lookedUp;
        if(GetTypeOf(curChild) != TreeNode::VarType::INTEGER) {
            ErrorHandler::AddWrongTypeInRangeError(node, GetTypeStringOf(TreeNode::VarType::INTEGER), GetTypeStringOf(curChild), i);
        }
        if(IsArray(curChild)) {
            ErrorHandler::AddArrInRangeError(node, i);
        }
    }
}

void SemanticAnalyzer::CheckForBreakErrors(TreeNode* node)
{
    if(!(node->nodeType == TreeNode::NodeType::STMTNODE && node->subType.stmt == TreeNode::StmtType::BREAKTYPE))
        return;

    if(loopStack.empty())
        ErrorHandler::AddBreakOutsideLoopError(node);
}

void SemanticAnalyzer::CheckTestConditionErrors(TreeNode* node)
{
    if(!(node->nodeType == TreeNode::NodeType::STMTNODE && (node->subType.stmt == TreeNode::StmtType::IFTYPE || node->subType.stmt == TreeNode::StmtType::WHILETYPE)))
        return;

    std::string stmtType = (node->subType.stmt == TreeNode::StmtType::IFTYPE ? "if" : "while");

    TreeNode* lhs = ResolveOperand(node->leftChild);
    if(lhs == nullptr)
        return;

    if(GetTypeOf(lhs) != TreeNode::VarType::BOOLEAN) {
        ErrorHandler::AddNonBoolTestConditionError(node, stmtType, GetTypeStringOf(lhs));
    }

    if(IsArray(lhs)) {
        ErrorHandler::AddArrAsTestConditionError(node, stmtType);
    }
}

void SemanticAnalyzer::ResolveWithoutWarn(TreeNode* node)
{
    if(node == nullptr)
        return;

    if(node->nodeType == TreeNode::NodeType::EXPNODE && node->subType.exp == TreeNode::ExpType::IDTYPE)
        node->declaredAt = LookupNode(node, false);

    ResolveWithoutWarn(node->leftChild);
    ResolveWithoutWarn(node->middleChild);
    ResolveWithoutWarn(node->rightChild);
}

// Operator nodes are their own result; everything else is looked up in the symbol table
TreeNode* SemanticAnalyzer::ResolveOperand(TreeNode* node)
{
    return IsOperator(node) ? node : LookupNode(node);
}

void SemanticAnalyzer::CheckUsageOnScopeExit(std::string sym, void* node)
{
    TreeNode* treeNode = (TreeNode*)node;
    bool isVar = (treeNode->subType.decl == TreeNode::DeclType::VARTYPE);
    bool isParm = (treeNode->subType.decl == TreeNode::DeclType::PARMTYPE);
    bool isFunc = (treeNode->subType.decl == TreeNode::DeclType::FUNCTYPE);

    if ((treeNode->declaredAt == nullptr || treeNode->declaredAt == treeNode) && !treeNode->isUsed && (isVar || isParm || isFunc) && !(isFunc && sym == "main")) {
        bool isGlobal = instance->symbolTable->depth() == 1 && treeNode->scopeType != TreeNode::ScopeType::LOCALSTATIC;
        ErrorHandler::AddUnusedVarWarn(treeNode, isGlobal, sym);
    }
}

// ========================
// === OPERATOR CHECKS ===
// =======================

void SemanticAnalyzer::CheckLBracketErrors(TreeNode* node)
{
    if(node->inspectedAt == node)
        return;
    node->inspectedAt = node;

    TreeNode* baseArr = LookupNode(node->leftChild);
    TreeNode* idx = IsOperator(node->middleChild) ? node->middleChild : LookupNode(node->middleChild);

    node->varType = GetTypeOf(baseArr);

    if(IsFuncUse(node->leftChild, baseArr)) {
        ErrorHandler::AddFunVarError(node->leftChild);
    }
    if(IsFuncUse(node->middleChild, idx)) {
        ErrorHandler::AddFunVarError(node->middleChild);
        return;
    }

    if(!IsArray(baseArr))
        ErrorHandler::AddIdxNonArrError(node->leftChild);

    if(idx == nullptr)
        return;

    if(GetTypeOf(idx) != TreeNode::VarType::INTEGER)
        ErrorHandler::AddArrIdxTypeError(node, GetTypeStringOf(idx));

    if(IsArray(idx))
        ErrorHandler::AddIdxWithArrError(node, idx->tokenData->tokenStr);
}

void SemanticAnalyzer::CheckAssignErrors(TreeNode* node)
{
    TreeNode* lhs = IsInArray(node->leftChild) ? node->leftChild : LookupNode(node->leftChild, false);
    TreeNode* rhs = IsOperator(node->middleChild) ? node->middleChild : LookupNode(node->middleChild);
    
    // an assignment initializes its target even when the right side can't be resolved (undeclared function, ...)
    if(lhs != nullptr) {
        TreeNode* initBy = rhs != nullptr ? rhs : lhs;
        lhs->initializedAt = initBy;

        // assigning to an element counts as initializing the array
        if(IsInArray(node->leftChild)) {
            TreeNode* arrDecl = LookupNode(node->leftChild->leftChild, false);
            if(arrDecl != nullptr)
                arrDecl->initializedAt = initBy;
        }
    }

    if(!rhs || !lhs)
        return;

    bool leftIsArr = IsArray(lhs);
    bool rightIsArr = IsArray(rhs);

    TreeNode::VarType leftType = GetTypeOf(lhs);
    TreeNode::VarType rightType = GetTypeOf(rhs);

    node->varType = rightType;
    node->isArray = rightIsArr;

    if(leftType == TreeNode::VarType::UNDEFINED || rightType == TreeNode::VarType::UNDEFINED)
        return;

    if(IsFunction(lhs)) {
        ErrorHandler::AddFunVarError(node->leftChild);
        return;
    }

    bool leftIsFunc = IsFuncUse(node->leftChild, lhs);
    bool rightIsFunc = IsFuncUse(node->middleChild, rhs);
    if(leftIsFunc)
        ErrorHandler::AddFunVarError(node->leftChild);
    if(rightIsFunc)
        ErrorHandler::AddFunVarError(node->middleChild);
    if(leftIsFunc || rightIsFunc)
        return;

    if(leftType != rightType) {
        ErrorHandler::AddBothOpTypeError(node, GetTypeStringOf(leftType), GetTypeStringOf(rightType));
    }

    if((leftIsArr && !rightIsArr) || (!leftIsArr && rightIsArr))
        ErrorHandler::AddBothOpArrError(node, leftIsArr, rightIsArr);
}

void SemanticAnalyzer::CheckInitErrors(TreeNode* node)
{
    if(!(node->nodeType == TreeNode::NodeType::DECLNODE && node->subType.decl == TreeNode::DeclType::VARTYPE && node->leftChild != nullptr))
       return;

    TreeNode* init = node->leftChild;
    TreeNode* rhs = IsOperator(init) ? init : LookupNode(init);
    if(rhs == nullptr) {
        ErrorHandler::AddNonConstInitError(node);
        return;
    }

    if(!IsConst(rhs)) {
        ErrorHandler::AddNonConstInitError(node);
    }

    if(GetTypeOf(node) != GetTypeOf(rhs)) {
        ErrorHandler::AddInitTypeError(node, GetTypeStringOf(node), GetTypeStringOf(rhs));
    }

    if(IsArray(node) != IsArray(rhs)) {
        ErrorHandler::AddInitArrError(node, IsArray(node) ? " " : " not ", IsArray(rhs) ? " " : " not ");
    }
}

void SemanticAnalyzer::CheckLHSRHSErrors(TreeNode* node, TreeNode::VarType type)
{
    node->varType = type;

    TreeNode* lhs = IsOperator(node->leftChild) ? node->leftChild : LookupNode(node->leftChild);
    TreeNode* rhs = IsOperator(node->middleChild) ? node->middleChild : LookupNode(node->middleChild);

    TreeNode::VarType leftType = GetTypeOf(lhs);
    TreeNode::VarType rightType = GetTypeOf(rhs);

    bool leftIsFunc = IsFuncUse(node->leftChild, lhs);
    bool rightIsFunc = IsFuncUse(node->middleChild, rhs);
    if(leftIsFunc)
        ErrorHandler::AddFunVarError(node->leftChild);
    if(rightIsFunc)
        ErrorHandler::AddFunVarError(node->middleChild);
    if(leftIsFunc || rightIsFunc)
        return;

    if(leftType != type && leftType != TreeNode::VarType::UNDEFINED)
        ErrorHandler::AddLHSOpError(node, GetTypeStringOf(type), GetTypeStringOf(leftType));

    if(rightType != type && rightType != TreeNode::VarType::UNDEFINED)
        ErrorHandler::AddRHSOpError(node, GetTypeStringOf(type), GetTypeStringOf(rightType));

    if(leftType == TreeNode::VarType::UNDEFINED || rightType == TreeNode::VarType::UNDEFINED) {
        if(IsArray(lhs) || IsArray(rhs))
            ErrorHandler::AddNonArrOpError(node);
        return;
    }

    if(rhs == nullptr || lhs == nullptr)
        return;

    lhs->inspectedAt = node;
    rhs->inspectedAt = node;

    if(IsArray(lhs) || IsArray(rhs))
        ErrorHandler::AddNonArrOpError(node);
}

void SemanticAnalyzer::CheckUnaryOpErrors(TreeNode* node) 
{
    TreeNode* lhs = ResolveOperand(node->leftChild);
    if(lhs == nullptr)
        return;

    if(IsFuncUse(node->leftChild, lhs)) {
        ErrorHandler::AddFunVarError(node->leftChild);
        return;
    }

    TreeNode::VarType checkType = TreeNode::VarType::INTEGER;

    if(node->tokenData->tokenClass == NOT) {
        checkType = TreeNode::VarType::BOOLEAN;
    }

    if(GetTypeOf(lhs) != checkType)
        ErrorHandler::AddUnaryOpError(node, GetTypeStringOf(checkType), GetTypeStringOf(lhs));

    if(lhs->isArray)
        ErrorHandler::AddNonArrOpError(node);
}

void SemanticAnalyzer::CheckMinusErrors(TreeNode* node)
{
    if(node->isUnary)
        CheckUnaryOpErrors(node);
    else
        CheckLHSRHSErrors(node, TreeNode::VarType::INTEGER);
}

void SemanticAnalyzer::CheckStarErrors(TreeNode* node)
{
    if(!(node->isUnary)) {
        CheckLHSRHSErrors(node, TreeNode::VarType::INTEGER);
        return;
    }

    TreeNode* lhs = ResolveOperand(node->leftChild);
    if(lhs == nullptr)
        return;

    if(IsFuncUse(node->leftChild, lhs)) {
        ErrorHandler::AddFunVarError(node->leftChild);
        return;
    }

    if(!(lhs->isArray) && GetTypeOf(lhs) != TreeNode::VarType::UNDEFINED)
        ErrorHandler::AddOnlyArrOpError(node);
}

void SemanticAnalyzer::CheckComparisonErrors(TreeNode* node)
{
    TreeNode* lhs = ResolveOperand(node->leftChild);
    TreeNode* rhs = ResolveOperand(node->middleChild);

    bool leftIsFunc = IsFuncUse(node->leftChild, lhs);
    bool rightIsFunc = IsFuncUse(node->middleChild, rhs);
    if(leftIsFunc)
        ErrorHandler::AddFunVarError(node->leftChild);
    if(rightIsFunc)
        ErrorHandler::AddFunVarError(node->middleChild);
    if(leftIsFunc || rightIsFunc)
        return;

    if(GetTypeOf(lhs) == TreeNode::VarType::UNDEFINED || GetTypeOf(rhs) == TreeNode::VarType::UNDEFINED)
        return;

    if(GetTypeOf(lhs) != GetTypeOf(rhs))
        ErrorHandler::AddBothOpTypeError(node, GetTypeStringOf(lhs), GetTypeStringOf(rhs));

    bool leftIsArr = IsArray(lhs);
    bool rightIsArr = IsArray(rhs);
    if(leftIsArr != rightIsArr)
        ErrorHandler::AddBothOpArrError(node, leftIsArr, rightIsArr);
}

// =====================
// === SYMBOL CHECKS ===
// =====================

void SemanticAnalyzer::CheckUninitIDErrors(TreeNode* node)
{
    LookupNode(node);
}

void SemanticAnalyzer::CheckCallErrors(TreeNode* node)
{
    // pre-order part: only the problems with the callee itself
    TreeNode* result = LookupNode(node, false);

    if(result && result->nodeType == TreeNode::NodeType::DECLNODE && result->subType.decl != TreeNode::DeclType::FUNCTYPE)
        ErrorHandler::AddVarCallError(node);
    else if(result) {
        // remember which call and parameter slot each argument belongs to so it can be checked as soon as it is analyzed
        int idx = 0;
        for(TreeNode* arg = node->leftChild; arg != nullptr; arg = arg->sibling, idx++)
            callArgs[arg] = CallArgInfo{node, result, idx};
    }
}

void SemanticAnalyzer::CheckCallArgErrors(TreeNode* node)
{
    // post-order part: runs after the arguments have been analyzed
    TreeNode* result = LookupNode(node, false);

    if(result && !(result->nodeType == TreeNode::NodeType::DECLNODE && result->subType.decl != TreeNode::DeclType::FUNCTYPE)) {
        int nCall = 0, nParm = 0;
        for(TreeNode* a = node->leftChild; a != nullptr; a = a->sibling) nCall++;
        for(TreeNode* a = result->leftChild; a != nullptr; a = a->sibling) nParm++;
        if(nCall < nParm)
            ErrorHandler::AddTooFewParmsInCallError(node, result->tokenData->tokenStr, result->tokenData->lineNum);
    }

    // function names passed as arguments are reported after the call's own parameter errors
    for(TreeNode* arg = node->leftChild; arg != nullptr; arg = arg->sibling) {
        if(arg->nodeType == TreeNode::NodeType::EXPNODE && arg->subType.exp == TreeNode::ExpType::IDTYPE && IsFunction(LookupNode(arg, false)))
            ErrorHandler::AddFunVarError(arg);
    }
}

void SemanticAnalyzer::CheckSingleCallArg(TreeNode* callParm)
{
    CallArgInfo info = callArgs[callParm];
    TreeNode* node = info.call;
    TreeNode* funcNode = info.func;

    TreeNode* funcParm = funcNode->leftChild;
    for(int i = 0; i < info.idx && funcParm != nullptr; i++)
        funcParm = funcParm->sibling;

    if(funcParm == nullptr)
        return;

    TreeNode* curCallParm = callParm;
    if(!IsConst(curCallParm))
        if(IsOperator(curCallParm))
            curCallParm = ResolveOperand(curCallParm);
        else
            curCallParm = LookupNode(curCallParm);
    if(curCallParm == nullptr)
        return;

    if(GetTypeOf(curCallParm) == TreeNode::VarType::UNDEFINED)
        return;

    TreeNode::VarType callType = GetTypeOf(curCallParm);
    TreeNode::VarType parmType = GetTypeOf(funcParm);

    if(callType != parmType) {
        ErrorHandler::AddWrongTypeInCallError(node, GetTypeStringOf(parmType), GetTypeStringOf(callType), funcNode->tokenData->tokenStr, info.idx, funcNode->tokenData->lineNum);
    }

    if(IsArray(curCallParm) && !IsArray(funcParm)) {
        ErrorHandler::AddNotExpectArrInCallError(node, funcNode->tokenData->tokenStr, funcNode->tokenData->lineNum, info.idx);
    } else if(!IsArray(curCallParm) && IsArray(funcParm)) {
        ErrorHandler::AddExpectArrInCallError(node, funcNode->tokenData->tokenStr, funcNode->tokenData->lineNum, info.idx);
    }
}

void SemanticAnalyzer::CheckCallParmErrors(TreeNode* node, TreeNode* funcNode)
{
    TreeNode* callParm = node->leftChild;
    TreeNode* funcParm = funcNode->leftChild;

    int callIdx = 0;

    while(callParm != nullptr && funcParm != nullptr) {
        TreeNode* curCallParm = callParm;
        if(!IsConst(curCallParm))
            if(IsOperator(curCallParm))
                curCallParm = ResolveOperand(curCallParm);
            else
                curCallParm = LookupNode(curCallParm);
        if(curCallParm == nullptr) {
            callParm = callParm->sibling;
            funcParm = funcParm->sibling;
            callIdx++;
            continue;
        }

        if(GetTypeOf(curCallParm) == TreeNode::VarType::UNDEFINED) {
            callParm = callParm->sibling;
            funcParm = funcParm->sibling;
            callIdx++;
            continue;
        }

        TreeNode::VarType callType = GetTypeOf(curCallParm);
        TreeNode::VarType parmType = GetTypeOf(funcParm);

        if(callType != parmType) {
            ErrorHandler::AddWrongTypeInCallError(node, GetTypeStringOf(parmType), GetTypeStringOf(callType), funcNode->tokenData->tokenStr, callIdx, funcNode->tokenData->lineNum);
        }

        if(IsArray(curCallParm) && !IsArray(funcParm)) {
            ErrorHandler::AddNotExpectArrInCallError(node, funcNode->tokenData->tokenStr, funcNode->tokenData->lineNum, callIdx);
        } else if(!IsArray(curCallParm) && IsArray(funcParm)) {
            ErrorHandler::AddExpectArrInCallError(node, funcNode->tokenData->tokenStr, funcNode->tokenData->lineNum, callIdx);
        }

        callParm = callParm->sibling;
        funcParm = funcParm->sibling;
        callIdx++;
    }

    if(callParm == nullptr && funcParm == nullptr)
        return;

    if(callParm == nullptr)
        ErrorHandler::AddTooFewParmsInCallError(node, funcNode->tokenData->tokenStr, funcNode->tokenData->lineNum);
    else if(funcParm == nullptr)
        ErrorHandler::AddTooManyParmsInCallError(node, funcNode->tokenData->tokenStr, funcNode->tokenData->lineNum);
}

// ==========================
// === ST NODE MANAGEMENT ===
// ==========================

void SemanticAnalyzer::InsertNodeIfReqd(TreeNode* node, bool force)
{
    if(node->nodeType != TreeNode::NodeType::DECLNODE && !force)
        return;

    bool cleanInsert = true;
    bool isParm = node->nodeType == TreeNode::NodeType::DECLNODE &&
              node->subType.decl == TreeNode::DeclType::PARMTYPE;

    if(symbolTable->depth() == 1) {
        cleanInsert = symbolTable->insertGlobal(node->tokenData->tokenStr, (void*)node);
        node->scopeType = TreeNode::ScopeType::GLOBAL;
    }
    else {
        cleanInsert = symbolTable->insert(node->tokenData->tokenStr, (void*)node);
        if(node->isStatic) {
            node->scopeType = TreeNode::ScopeType::LOCALSTATIC;
            // the reference compiler also keeps every function static in the global table as "name-function".
            // A second static of the same name in the same function just fails to insert there (no error).
            if(currentFunc != nullptr)
                symbolTable->insertGlobal(node->tokenData->tokenStr + "-" + currentFunc->tokenData->tokenStr, (void*)node);
        }
        else if(isParm)
            node->scopeType = TreeNode::ScopeType::PARAMETER;
        else
            node->scopeType = TreeNode::ScopeType::LOCAL;
    }

    if(!cleanInsert) {
        TreeNode::VarType ownType = node->varType;
        LookupNode(node);
        node->varType = ownType;
        ErrorHandler::AddReDeclError(node);
    }

    if(isParm) {
        node->indexOrSize = 1;                 // arrays too: a reference, not storage
        node->offset = localOffset;            // no -1
        localOffset -= 1;
        return;
    }

    if(IsFunction(node)) {
        node->offset = 0;          // functions take no space
        node->indexOrSize = -2;    // overwritten below once params are counted
        return;
    }

    if(node->isArray)
        node->indexOrSize += 1;
    else
        node->indexOrSize = 1;

    int adj = node->isArray ? 1 : 0;   // arrays: loc = offset - 1
    if(node->scopeType == TreeNode::ScopeType::GLOBAL || node->scopeType == TreeNode::ScopeType::LOCALSTATIC) {
        node->offset = globalOffset - adj;
        globalOffset -= node->indexOrSize;
    } else {
        node->offset = localOffset - adj;
        localOffset -= node->indexOrSize;
    }
}

TreeNode* SemanticAnalyzer::LookupNode(TreeNode* node, bool issueUninitWarn)
{
    if(node->declaredAt != nullptr) {
        node->varType = node->declaredAt->varType;
        return node->declaredAt;
    }

    if(node->nodeType == TreeNode::NodeType::EXPNODE && node->subType.exp == TreeNode::ExpType::CONSTTYPE)
        return node;

    TreeNode* treeResult = LookupNode(node->tokenData->tokenStr, issueUninitWarn);

    if(treeResult == nullptr) {
        if(node->inspectedAt == nullptr) {
            ErrorHandler::AddUnDeclError(node);
            node->inspectedAt = node;
        }
        return treeResult;
    }

    node->varType = treeResult->varType;
    node->scopeType = treeResult->scopeType;
    node->indexOrSize = treeResult->indexOrSize;
    node->offset = treeResult->offset;
    node->isArray = treeResult->isArray;
    node->isStatic = treeResult->isStatic;

    bool isDeclNode = (node->nodeType == TreeNode::NodeType::DECLNODE);
    if(!isDeclNode)
        treeResult->isUsed = true;

    bool isGlobalSym = (symbolTable->lookupGlobal(node->tokenData->tokenStr) == (void*)treeResult);

    if(treeResult->initializedAt == nullptr && !isDeclNode && issueUninitWarn && !(node->nodeType == TreeNode::NodeType::EXPNODE && node->subType.exp == TreeNode::ExpType::CALLTYPE) && !IsFunction(treeResult) && !isGlobalSym && !treeResult->isStatic) {
        ErrorHandler::AddUninitVarWarn(node);
        treeResult->initializedAt = treeResult;
    }

    // Don't cache a silent lookup of a still-uninitialized variable, or the warning is lost later
    if(issueUninitWarn || treeResult->initializedAt != nullptr || isDeclNode || isGlobalSym || IsFunction(treeResult))
        node->declaredAt = treeResult;
    return treeResult;
}

TreeNode* SemanticAnalyzer::LookupNode(std::string node, bool issueUninitWarn)
{
    void* lookupResult = nullptr;
    if(symbolTable->depth() == 1)
        lookupResult = symbolTable->lookupGlobal(node);
    else
        lookupResult = symbolTable->lookup(node);

    return (TreeNode*)lookupResult;
}

// =====================
// === BASIC HELPERS ===
// =====================

bool SemanticAnalyzer::IsArray(TreeNode* node)
{
    if(node == nullptr)
        return false;

    return node->isArray;
}

bool SemanticAnalyzer::IsFunction(TreeNode* node)
{
    if(node == nullptr)
        return false;

    if(node->nodeType == TreeNode::NodeType::DECLNODE && node->subType.decl == TreeNode::DeclType::FUNCTYPE)
        return true;

    return false;
}

bool SemanticAnalyzer::IsLoop(TreeNode* node)
{
    if(node == nullptr)
        return false;

    if(node->nodeType == TreeNode::NodeType::STMTNODE && node->subType.stmt == TreeNode::StmtType::WHILETYPE)
        return true;

    if(node->nodeType == TreeNode::NodeType::STMTNODE && node->subType.stmt == TreeNode::StmtType::FORTYPE)
        return true;

    return false;
}

bool SemanticAnalyzer::IsCompound(TreeNode* node)
{
    if(node == nullptr)
        return false;

    if(node->nodeType == TreeNode::NodeType::STMTNODE && node->subType.stmt == TreeNode::StmtType::COMPOUNDTYPE)
        return true;

    return false;
}

bool SemanticAnalyzer::IsOperator(TreeNode* node)
{
    int symToken = GetSymbolToken(node);

    switch(symToken) {
        case LBRACKET:
        case ASSIGN:
        case COLON:
        case ADDASS:
        case SUBASS:
        case MULASS:
        case DIVASS:
        case MIN:
        case MAX:
        case PLUS:
        case DIVIDE:
        case MOD:
        case LEQ:
        case LT:
        case GT:
        case GEQ:
        case EQ:
        case NEQ:
        case INC:
        case DEC:
        case QUESTION:
        case MINUS:
        case STAR:
        case AND:
        case OR:
        case NOT:
            return true;

        default:
            return false;
    }
}

bool SemanticAnalyzer::IsInArray(TreeNode* node)
{
    int symToken = GetSymbolToken(node);
    if(symToken != LBRACKET)
        return false;

    return true;
}

bool SemanticAnalyzer::IsAssignmentOp(TreeNode* node)
{
    switch(node->tokenData->tokenClass) {
        case ASSIGN:
        case COLON:
        case ADDASS:
        case SUBASS:
        case MULASS:
        case DIVASS:
            return true;
        default:
            return false;
    }
}

bool SemanticAnalyzer::IsFuncUse(TreeNode* operand, TreeNode* resolved)
{
    return operand != nullptr && resolved != nullptr &&
           operand->nodeType == TreeNode::NodeType::EXPNODE && operand->subType.exp == TreeNode::ExpType::IDTYPE &&
           resolved->nodeType == TreeNode::NodeType::DECLNODE && resolved->subType.decl == TreeNode::DeclType::FUNCTYPE;
}

int SemanticAnalyzer::GetSymbolToken(TreeNode* node)
{
    return node->tokenData->tokenClass;
}

TreeNode::VarType SemanticAnalyzer::GetTypeOf(TreeNode* node)
{
    if(node == nullptr)
        return TreeNode::VarType::UNDEFINED;

    if(IsInArray(node))
        return GetTypeOf(LookupNode(node->leftChild, false));

    if(node->varType == TreeNode::VarType::UNDEFINED && IsOperator(node)) {
        int symToken = GetSymbolToken(node);
        switch(symToken) {
            case PLUS:
            case MINUS:
            case STAR:
            case DIVIDE:
            case MOD:
            case ADDASS:
            case SUBASS:
            case MULASS:
            case DIVASS:
            case MIN:
            case MAX:
            case INC:
            case DEC:
                return TreeNode::VarType::INTEGER;

            case LEQ:
            case LT:
            case GT:
            case GEQ:
            case EQ:
            case NEQ:
            case AND:
            case OR:
            case NOT:
                return TreeNode::VarType::BOOLEAN;

            case COLON:
                return GetTypeOf(LookupNode(node->middleChild, false));

            case ASSIGN:
                break;

            case LBRACKET:
                return GetTypeOf(LookupNode(node->leftChild, false));

            default:
                break;
        }
    }

    return node->varType;
}

std::string SemanticAnalyzer::GetTypeStringOf(TreeNode* node)
{
    return GetTypeStringOf(GetTypeOf(node));
}

std::string SemanticAnalyzer::GetTypeStringOf(TreeNode::VarType type)
{
    switch(type) {
        case TreeNode::VarType::VOID:
            return std::string("void");
            break;

        case TreeNode::VarType::INTEGER:
            return std::string("int");
            break;

        case TreeNode::VarType::BOOLEAN:
            return std::string("bool");
            break;

        case TreeNode::VarType::CHARACTER:
            return std::string("char");
            break;

        case TreeNode::VarType::STRING:
            return std::string("string");
            break;

        case TreeNode::VarType::UNDEFINED:
            return std::string("undef");
            break;

        default:
            return std::string("unknown");
            break;
    }
}

// ========================
// === SCOPE MANAGEMENT ===
// ========================

bool SemanticAnalyzer::EnterScopeIfReqd(TreeNode* node, bool isScopeBody)
{
    bool addScope = IsFunction(node) || IsLoop(node) || (IsCompound(node) && !isScopeBody);

    // a loop with an empty body leaves its "this is the scope body" allowance unused,
    // and the next compound statement picks it up and does not open a scope of its own
    if(IsCompound(node) && loopBodyAllowancePending) {
        loopBodyAllowancePending = false;
        addScope = false;
    }
    if(addScope) symbolTable->enter(node->tokenData->tokenStr);
    return addScope;
}

bool SemanticAnalyzer::ExitScopeIfReqd(TreeNode* node, bool openedScope)
{
    instance = this;

    if(openedScope && symbolTable->depth() > 1) {
        symbolTable->applyToAll(CheckUsageOnScopeExit);
        symbolTable->leave();
        return true;
    }
    return false;
}

void SemanticAnalyzer::CheckForMain()
{
    TreeNode* mainNode = LookupNode("main");
    
    if(mainNode == nullptr) {
        ErrorHandler::AddNoMainError();
        return;
    }

    if(!IsFunction(mainNode)) {
        ErrorHandler::AddNoMainError();
        return;
    }

    if(mainNode->leftChild != nullptr) {
        ErrorHandler::AddNoMainError();
        return;
    }
}

bool SemanticAnalyzer::IsConst(TreeNode* node)
{
    if(node == nullptr)
        return false;

    return node->isConst;
}

void SemanticAnalyzer::MarkRangeIdUses(TreeNode* node)
{
    if(node == nullptr)
        return;

    // a variable used in a for-range can be uninitialized just like anywhere else
    if(node->nodeType == TreeNode::NodeType::EXPNODE && node->subType.exp == TreeNode::ExpType::IDTYPE)
        LookupNode(node);

    MarkRangeIdUses(node->leftChild);
    MarkRangeIdUses(node->middleChild);
    MarkRangeIdUses(node->rightChild);

    MarkRangeIdUses(node->sibling);
}
