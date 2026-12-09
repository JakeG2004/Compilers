#ifndef CODEGEN_H
#define CODEGEN_H

#include "treenode.h"

class CodeGenerator
{
    public:
        static void GenerateCode(TreeNode* node, std::string filename);

    private:
        static void GenerateCodeImpl(TreeNode* node);
        static void GenerateHeader(std::string filename);
        static void GenerateIOFunctions();

        static void GenerateFunctionHeader(std::string funcName);
        static void GenerateFunctionFooter(std::string funcName);
};

#endif