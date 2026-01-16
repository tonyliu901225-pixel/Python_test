#!/bin/bash

echo "=== GitHub Codespaces 扩展安装指南 ==="
echo ""

echo "由于 Cursor 的扩展市场可能与 VS Code 略有不同，"
echo "建议通过 Cursor 的图形界面安装："
echo ""
echo "方法 1：通过 Cursor 扩展市场（推荐）"
echo "----------------------------------------"
echo "1. 打开 Cursor"
echo "2. 按 Cmd+Shift+X (Mac) 或 Ctrl+Shift+X (Windows/Linux)"
echo "3. 搜索：GitHub Codespaces"
echo "4. 找到 GitHub 官方扩展并点击 Install"
echo ""

echo "方法 2：通过命令面板"
echo "----------------------------------------"
echo "1. 在 Cursor 中按 Cmd+Shift+P (Mac) 或 Ctrl+Shift+P"
echo "2. 输入：Extensions: Install Extensions"
echo "3. 搜索：GitHub Codespaces"
echo "4. 点击 Install"
echo ""

echo "方法 3：直接打开扩展页面"
echo "----------------------------------------"
echo "在浏览器中打开以下链接，然后点击 'Install'："
echo "https://marketplace.visualstudio.com/items?itemName=GitHub.codespaces"
echo ""

echo "扩展 ID 信息："
echo "- Publisher: GitHub"
echo "- Extension ID: codespaces"
echo "- Full ID: GitHub.codespaces"
echo ""

echo "安装后验证："
echo "运行以下命令检查是否安装成功："
echo "  cursor --list-extensions | grep -i codespace"
echo ""

echo "如果已安装，应该会显示："
echo "  GitHub.codespaces"
echo ""
