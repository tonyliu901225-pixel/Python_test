#!/bin/bash

echo "=========================================="
echo "   GitHub Codespaces 扩展安装助手"
echo "=========================================="
echo ""

# 检查 cursor 命令是否可用
if ! command -v cursor &> /dev/null; then
    echo "❌ 未找到 cursor 命令"
    echo "请确保 Cursor 已正确安装"
    exit 1
fi

echo "✅ 找到 Cursor 命令"
echo ""

# 显示当前已安装的 GitHub 相关扩展
echo "📋 当前已安装的扩展："
cursor --list-extensions | grep -i -E "(github|codespace)" || echo "   (未找到 GitHub 相关扩展)"
echo ""

# 尝试安装的扩展列表
EXTENSIONS=(
    "GitHub.remotehub"
    "GitHub.vscode-pull-request-github"
    "GitHub.copilot"
    "GitHub.copilot-chat"
)

echo "🔍 尝试安装 GitHub 相关扩展..."
echo ""

INSTALLED=0
FAILED=0

for ext in "${EXTENSIONS[@]}"; do
    echo "正在尝试安装: $ext"
    if cursor --install-extension "$ext" 2>&1 | grep -q "Successfully installed"; then
        echo "  ✅ $ext 安装成功"
        ((INSTALLED++))
    else
        echo "  ⚠️  $ext 未在扩展市场找到或安装失败"
        ((FAILED++))
    fi
    echo ""
done

echo "=========================================="
echo "安装摘要："
echo "  ✅ 成功: $INSTALLED"
echo "  ⚠️  失败: $FAILED"
echo "=========================================="
echo ""

if [ $INSTALLED -eq 0 ]; then
    echo "📌 手动安装指南："
    echo ""
    echo "由于扩展市场可能不支持直接命令行安装，"
    echo "请按照以下步骤手动安装："
    echo ""
    echo "方法 1：通过 Cursor 扩展面板（推荐）"
    echo "----------------------------------------"
    echo "1. 在 Cursor 中按 Cmd+Shift+X (Mac) 或 Ctrl+Shift+X (Windows/Linux)"
    echo "2. 搜索以下扩展之一："
    echo "   - 'GitHub Repositories'"
    echo "   - 'GitHub Pull Requests'"
    echo "   - 'GitHub Copilot'"
    echo "3. 找到 GitHub 官方发布的扩展并点击 'Install'"
    echo ""
    echo "方法 2：通过扩展市场网页"
    echo "----------------------------------------"
    echo "访问以下链接，然后点击 'Install' 按钮："
    echo "  - GitHub Repositories:"
    echo "    https://marketplace.visualstudio.com/items?itemName=GitHub.remotehub"
    echo ""
    echo "  - GitHub Pull Requests:"
    echo "    https://marketplace.visualstudio.com/items?itemName=GitHub.vscode-pull-request-github"
    echo ""
    echo "方法 3：使用 Codespaces（无需扩展）"
    echo "----------------------------------------"
    echo "1. 打开 GitHub 仓库网页"
    echo "2. 点击绿色的 'Code' 按钮"
    echo "3. 选择 'Codespaces' 标签"
    echo "4. 点击 'Create codespace on main'"
    echo "5. 在浏览器中打开，或选择 'Open in VS Code'"
    echo ""
fi

echo "✅ 安装脚本执行完成！"