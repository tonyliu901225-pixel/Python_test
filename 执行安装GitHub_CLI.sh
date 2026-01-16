#!/bin/bash

echo "=========================================="
echo "   GitHub CLI (gh) 安装助手"
echo "=========================================="
echo ""

# 检查是否已安装
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI 已安装！"
    gh --version
    echo ""
    echo "如果 Cursor 仍显示错误，请重启 Cursor。"
    exit 0
fi

echo "📦 GitHub CLI 未安装，开始安装流程..."
echo ""

# 检测系统
ARCH=$(uname -m)
OS=$(uname -s)

echo "系统信息：$OS ($ARCH)"
echo ""

if [[ "$OS" != "Darwin" ]]; then
    echo "⚠️  此脚本仅适用于 macOS"
    echo "请访问 https://cli.github.com/ 查看其他系统的安装方法"
    exit 1
fi

echo "请选择安装方式："
echo ""
echo "1. 使用 Homebrew 安装（推荐，需要先安装 Homebrew）"
echo "2. 直接下载安装包安装（最简单，无需 Homebrew）"
echo "3. 查看详细安装指南"
echo ""
read -p "请选择 (1/2/3，默认 2): " choice
choice=${choice:-2}

case $choice in
    1)
        echo ""
        echo "=== 方法 1：使用 Homebrew 安装 ==="
        echo ""
        
        if ! command -v brew &> /dev/null; then
            echo "⚠️  未检测到 Homebrew"
            echo ""
            echo "需要先安装 Homebrew。"
            echo "安装 Homebrew 需要管理员权限和交互式输入。"
            echo ""
            read -p "是否现在安装 Homebrew？(y/n): " install_brew
            
            if [[ "$install_brew" == "y" || "$install_brew" == "Y" ]]; then
                echo ""
                echo "正在安装 Homebrew..."
                echo "⚠️  注意：安装过程中需要输入管理员密码"
                echo ""
                /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
                
                # 添加 Homebrew 到 PATH（如果是 Apple Silicon）
                if [[ "$ARCH" == "arm64" ]]; then
                    echo ""
                    echo "检测到 Apple Silicon，添加 Homebrew 到 PATH..."
                    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
                    eval "$(/opt/homebrew/bin/brew shellenv)"
                fi
            else
                echo "已取消安装 Homebrew"
                exit 0
            fi
        fi
        
        if command -v brew &> /dev/null; then
            echo ""
            echo "✅ Homebrew 已就绪"
            echo "正在安装 GitHub CLI..."
            brew install gh
            
            if command -v gh &> /dev/null; then
                echo ""
                echo "✅ GitHub CLI 安装成功！"
                gh --version
                echo ""
                echo "下一步：运行 'gh auth login' 登录 GitHub"
            else
                echo "❌ 安装失败，请检查错误信息"
            fi
        fi
        ;;
        
    2)
        echo ""
        echo "=== 方法 2：直接下载安装包 ==="
        echo ""
        
        if [[ "$ARCH" == "arm64" ]]; then
            PKG_TYPE="arm64"
            echo "检测到 Apple Silicon (M1/M2/M3)"
        else
            PKG_TYPE="amd64"
            echo "检测到 Intel Mac"
        fi
        
        echo ""
        echo "📥 正在打开下载页面..."
        echo ""
        
        # 打开浏览器
        if command -v open &> /dev/null; then
            open "https://github.com/cli/cli/releases/latest"
            echo "✅ 已在浏览器中打开下载页面"
        else
            echo "请手动访问：https://github.com/cli/releases/latest"
        fi
        
        echo ""
        echo "安装步骤："
        echo "1. 在浏览器中找到并下载：gh_*_macOS_${PKG_TYPE}.pkg"
        echo "2. 双击下载的 .pkg 文件"
        echo "3. 按照安装向导完成安装（可能需要输入密码）"
        echo "4. 安装完成后，打开新的终端窗口"
        echo "5. 运行以下命令验证："
        echo "   gh --version"
        echo ""
        echo "6. 然后登录 GitHub："
        echo "   gh auth login"
        echo ""
        echo "7. 最后重启 Cursor"
        ;;
        
    3)
        echo ""
        echo "=== 详细安装指南 ==="
        echo ""
        if [[ -f "GitHub_CLI快速安装指南.md" ]]; then
            cat "GitHub_CLI快速安装指南.md"
        else
            echo "请查看 GitHub_CLI快速安装指南.md 文件"
        fi
        ;;
        
    *)
        echo "无效的选择"
        exit 1
        ;;
esac

echo ""
echo "=========================================="
echo "安装完成后，请重启 Cursor 以消除错误提示"
echo "=========================================="
