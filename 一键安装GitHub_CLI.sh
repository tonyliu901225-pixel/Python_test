#!/bin/bash

echo "=========================================="
echo "   GitHub CLI (gh) 一键安装脚本"
echo "=========================================="
echo ""

# 检查是否已安装
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI 已安装"
    gh --version
    exit 0
fi

echo "📦 开始安装 GitHub CLI..."
echo ""

# 检测系统架构
ARCH="$(uname -m)"
OS="$(uname -s)"

echo "系统信息：$OS ($ARCH)"
echo ""

# macOS 安装
if [[ "$OS" == "Darwin" ]]; then
    echo "🍎 检测到 macOS 系统"
    echo ""
    
    # 方法 1: 尝试使用 Homebrew
    if command -v brew &> /dev/null; then
        echo "✅ 检测到 Homebrew，使用 Homebrew 安装..."
        brew install gh
        
        if command -v gh &> /dev/null; then
            echo ""
            echo "✅ GitHub CLI 安装成功！"
            gh --version
            echo ""
            echo "下一步：运行 'gh auth login' 登录 GitHub"
            exit 0
        fi
    fi
    
    # 方法 2: 提供手动安装说明
    echo "⚠️  未检测到 Homebrew 或安装失败"
    echo ""
    echo "请选择安装方式："
    echo ""
    echo "【推荐】方式 1：安装 Homebrew 然后安装 GitHub CLI"
    echo "----------------------------------------"
    echo "1. 运行以下命令安装 Homebrew："
    echo "   /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
    echo ""
    echo "2. 然后运行："
    echo "   brew install gh"
    echo ""
    echo "方式 2：直接下载安装包（无需 Homebrew）"
    echo "----------------------------------------"
    echo "1. 访问：https://github.com/cli/cli/releases/latest"
    echo ""
    if [[ "$ARCH" == "arm64" ]]; then
        echo "2. 下载：gh_*_macOS_arm64.pkg (Apple Silicon)"
    else
        echo "2. 下载：gh_*_macOS_amd64.pkg (Intel)"
    fi
    echo ""
    echo "3. 双击 .pkg 文件安装"
    echo ""
    echo "4. 打开新终端，运行：gh --version 验证"
    echo ""
    
    # 尝试直接下载最新版本
    echo "正在尝试直接下载安装包..."
    LATEST_URL="https://github.com/cli/cli/releases/latest"
    
    if [[ "$ARCH" == "arm64" ]]; then
        PKG_PATTERN="gh_.*_macOS_arm64.pkg"
    else
        PKG_PATTERN="gh_.*_macOS_amd64.pkg"
    fi
    
    echo ""
    echo "📥 请手动访问以下链接下载："
    echo "   $LATEST_URL"
    echo ""
    echo "或使用浏览器打开："
    echo "   open $LATEST_URL"
    echo ""
    
    # 尝试打开浏览器
    if command -v open &> /dev/null; then
        read -p "是否现在打开浏览器下载页面？(y/n，默认 y): " open_browser
        open_browser=${open_browser:-y}
        if [[ "$open_browser" == "y" || "$open_browser" == "Y" ]]; then
            open "$LATEST_URL"
            echo "✅ 已在浏览器中打开下载页面"
        fi
    fi
    
else
    echo "⚠️  非 macOS 系统，请访问 https://cli.github.com/ 查看安装说明"
fi

echo ""
echo "=========================================="
echo "安装完成后，请运行以下命令验证："
echo "  gh --version"
echo ""
echo "然后登录 GitHub："
echo "  gh auth login"
echo "=========================================="
