#!/bin/bash

# 快速创建并连接到 GitHub Codespace 的脚本
# 适用于云端开发，不需要本地 Docker

echo "=========================================="
echo "GitHub Codespace 快速创建脚本"
echo "=========================================="
echo ""

# 检查 GitHub CLI 是否安装
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI 未安装"
    echo "请先安装: brew install gh"
    exit 1
fi

echo "✓ GitHub CLI 已安装"
echo ""

# 检查登录状态
echo "检查 GitHub 登录状态..."
if ! gh auth status &> /dev/null; then
    echo "⚠️  未登录 GitHub"
    echo "正在启动登录流程..."
    gh auth login
else
    echo "✓ 已登录 GitHub"
    gh auth status
fi

echo ""
echo "=========================================="
echo "可用的 Codespaces:"
echo "=========================================="
gh codespace list

echo ""
echo "=========================================="
echo "创建选项:"
echo "=========================================="
echo "1. 为当前仓库创建 Codespace（如果已推送到 GitHub）"
echo "2. 为指定仓库创建 Codespace"
echo "3. 连接到现有的 Codespace"
echo "4. 在浏览器中打开现有的 Codespace"
echo ""

read -p "请选择操作 (1-4): " choice

case $choice in
    1)
        echo "正在为当前仓库创建 Codespace..."
        gh codespace create
        CODESPACE_NAME=$(gh codespace list --json name --jq '.[0].name')
        if [ -n "$CODESPACE_NAME" ]; then
            echo "✓ Codespace 创建成功: $CODESPACE_NAME"
            echo ""
            read -p "是否在浏览器中打开? (y/n): " -n 1 -r
            echo ""
            if [[ $REPLY =~ ^[Yy]$ ]]; then
                gh codespace view -c "$CODESPACE_NAME" -w
            fi
        fi
        ;;
    2)
        read -p "请输入仓库名称 (格式: owner/repo): " repo
        if [ -n "$repo" ]; then
            echo "正在创建 Codespace for $repo..."
            gh codespace create --repo "$repo"
            CODESPACE_NAME=$(gh codespace list --json name --jq '.[0].name')
            if [ -n "$CODESPACE_NAME" ]; then
                echo "✓ Codespace 创建成功: $CODESPACE_NAME"
                echo ""
                read -p "是否在浏览器中打开? (y/n): " -n 1 -r
                echo ""
                if [[ $REPLY =~ ^[Yy]$ ]]; then
                    gh codespace view -c "$CODESPACE_NAME" -w
                fi
            fi
        else
            echo "❌ 仓库名称不能为空"
        fi
        ;;
    3)
        echo "可用的 Codespaces:"
        gh codespace list
        echo ""
        read -p "请输入 Codespace 名称: " codespace_name
        if [ -n "$codespace_name" ]; then
            echo "正在连接到 $codespace_name..."
            echo ""
            echo "SSH 连接命令:"
            gh codespace ssh -c "$codespace_name" --show-command
            echo ""
            echo "提示: 在 Cursor 中按 Cmd+Shift+P，输入 'Remote-SSH: Connect to Host'，然后粘贴上面的命令"
        else
            echo "❌ Codespace 名称不能为空"
        fi
        ;;
    4)
        echo "可用的 Codespaces:"
        gh codespace list
        echo ""
        read -p "请输入 Codespace 名称（留空打开最新的）: " codespace_name
        if [ -z "$codespace_name" ]; then
            echo "正在在浏览器中打开最新的 Codespace..."
            gh codespace view -w
        else
            echo "正在在浏览器中打开 $codespace_name..."
            gh codespace view -c "$codespace_name" -w
        fi
        ;;
    *)
        echo "❌ 无效的选择"
        exit 1
        ;;
esac

echo ""
echo "=========================================="
echo "完成！"
echo "=========================================="
echo ""
echo "💡 提示:"
echo "- Codespace 在云端运行，不需要本地 Docker"
echo "- 您的 .devcontainer/devcontainer.json 配置会自动生效"
echo "- 使用 'gh codespace list' 查看所有 Codespaces"
echo "- 使用 'gh codespace stop -c name' 停止 Codespace（节省费用）"
