#ifndef CODEGEN_H
#define CODEGEN_H

#include "treenode.h"

#include <unordered_map>

class CodeGenerator
{
    public:
        static void GenerateCode(TreeNode* node, std::string filename);

    private:
        static void GenerateCodeImpl(TreeNode* node);
        static void GenerateHeader(std::string filename);
        static void GenerateIOFunctions();

        static void GenerateInitCode();
        static void GenerateInitGlobalsAndStatics();

        static void GenerateFunction(TreeNode* funcNode);
        static void GenerateFunctionHeader(std::string funcName, bool isIOFunc = false);
        static void GenerateFunctionFooter(std::string funcName, bool isIOFunc = false);

        static void GenerateCompound(TreeNode* compNode);

        static void GenerateCall(TreeNode* callNode);
        static void GenerateCallParams(TreeNode* paramNode, int paramNum);

        static void GenerateAssign(TreeNode* assignNode);

        static void GenerateReturn(TreeNode* retNode);

    public:
        static std::unordered_map<std::string, int> jumpTable;
        static int tOffset;
};

#endif