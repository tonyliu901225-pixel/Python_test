#!/bin/bash

echo "=========================================="
echo "   GitHub CLI 和 Codespaces 快速示例"
echo "=========================================="
echo ""

echo "1. 检查 GitHub CLI 状态"
echo "----------------------------------------"
gh --version
echo ""
gh auth status
echo ""

echo "2. 列出所有 Codespaces"
echo "----------------------------------------"
gh codespace list
echo ""

echo "3. 创建新 Codespace 示例"
echo "----------------------------------------"
echo "命令：gh codespace create --repo owner/repo-name"
echo "示例：gh codespace create --repo tonyliu901225-pixel/my-repo"
echo ""

echo "4. 连接到 Codespace"
echo "----------------------------------------"
echo "方法 1：在 Cursor 中"
echo "  Cmd+Shift+P → Codespaces: Connect to Codespace"
echo ""
echo "方法 2：使用命令行"
echo "  gh codespace ssh"
echo ""

echo "5. 管理 Codespace"
echo "----------------------------------------"
echo "启动：  gh codespace start -c codespace-name"
echo "停止：  gh codespace stop -c codespace-name"
echo "删除：  gh codespace delete -c codespace-name"
echo ""

echo "6. 其他常用命令"
echo "----------------------------------------"
echo "列出仓库：    gh repo list"
echo "克隆仓库：    gh repo clone owner/repo"
echo "创建仓库：    gh repo create name"
echo "列出 Issues：  gh issue list"
echo "创建 PR：     gh pr create"
echo ""

echo "=========================================="
echo "详细说明请查看：GitHub_CLI和Codespaces使用指南.md"
echo "=========================================="
