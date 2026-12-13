#ifndef CODEGEN_H
#define CODEGEN_H

#include "treenode.h"

#include <unordered_map>
#include <stack>

class CodeGenerator
{
    public:
        static void GenerateCode(TreeNode* node, std::string filename, int globalEnd);

    private:
        // GenerateList walks a node and all of its siblings; GenerateNode
        // generates exactly one node (never its siblings).
        static void GenerateList(TreeNode* node);
        static void GenerateNode(TreeNode* node, bool isExp = false);
        static void GenerateHeader(std::string filename);
        static void GenerateIOFunctions();

        static void GenerateInitCode();
        static void GenerateInitGlobalsAndStatics();
        static void GenerateInitLocals(TreeNode* declNode);

        // ===================
        // FUNCTION GENERATION
        // ===================
        static void GenerateFunction(TreeNode* funcNode);
        static void GenerateFunctionHeader(std::string funcName, bool isIOFunc = false);
        static void GenerateFunctionFooter(std::string funcName, bool isIOFunc = false);

        // ==========
        // STATEMENTS
        // ==========
        static void GenerateCompound(TreeNode* compNode);
        static void GenerateReturn(TreeNode* retNode);
        static void GenerateFor(TreeNode* forNode);
        static void GenerateWhile(TreeNode* whileNode);
        static void GenerateIf(TreeNode* ifNode);
        static void GenerateBreak(TreeNode* breakNode);


        // ===========
        // EXPRESSIONS
        // ===========
        static void GenerateCall(TreeNode* callNode);
        static void GenerateCallParams(TreeNode* paramNode, int paramNum);
        static void GenerateAssign(TreeNode* assignNode);
        static void GenerateConst(TreeNode* constNode);
        static void GenerateOp(TreeNode* opNode);
        static void GenerateID(TreeNode* idNode);


        static void GenerateArrInitVal(TreeNode* decl, std::string kind);
        static void GenerateArrayCopy(TreeNode* lhs, std::string name);
        static void GenerateIncDec(TreeNode* lhs, int delta);
        static void GenerateArrayStore(TreeNode* lhs, TreeNode* rhs, int assignOp);

    private:
        static int BaseReg(TreeNode* varNode);
        static void GenerateStore(TreeNode* storeNode);
        static void GenerateLoad(TreeNode* loadNode);
        static void GenerateArrayBaseLoad(TreeNode* arrNode, int reg);

    public:
        static std::unordered_map<std::string, int> jumpTable;
        static std::stack<int> breakStack;
        static int tOffset;
        static int gOffset;
        static TreeNode* root;
};

#endif