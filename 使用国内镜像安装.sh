#!/bin/bash

echo "=========================================="
echo "   GitHub CLI 安装 - 使用国内镜像"
echo "=========================================="
echo ""

# 检查是否已安装 GitHub CLI
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI 已安装！"
    gh --version
    exit 0
fi

# 检测系统
ARCH=$(uname -m)
OS=$(uname -s)

echo "系统信息：$OS ($ARCH)"
echo ""

if [[ "$OS" != "Darwin" ]]; then
    echo "⚠️  此脚本仅适用于 macOS"
    exit 1
fi

echo "检测到网络连接问题，使用国内镜像源安装..."
echo ""

# 方法 1: 使用清华大学镜像安装 Homebrew
echo "=========================================="
echo "方法 1：使用清华大学镜像安装 Homebrew"
echo "=========================================="
echo ""

if ! command -v brew &> /dev/null; then
    echo "正在使用清华大学镜像安装 Homebrew..."
    echo ""
    echo "⚠️  注意：需要输入管理员密码"
    echo ""
    
    # 使用清华镜像
    export HOMEBREW_BREW_GIT_REMOTE="https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/brew.git"
    export HOMEBREW_CORE_GIT_REMOTE="https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/homebrew-core.git"
    
    /bin/bash -c "$(curl -fsSL https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/install.sh)"
    
    if [[ $? -eq 0 ]]; then
        echo ""
        echo "✅ Homebrew 安装成功！"
        
        # 配置 Homebrew 使用镜像
        if [[ "$ARCH" == "arm64" ]]; then
            echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
            eval "$(/opt/homebrew/bin/brew shellenv)"
            BREW_PREFIX="/opt/homebrew"
        else
            echo 'eval "$(/usr/local/bin/brew shellenv)"' >> ~/.zprofile
            eval "$(/usr/local/bin/brew shellenv)"
            BREW_PREFIX="/usr/local"
        fi
        
        # 配置 Homebrew 使用国内镜像
        echo ""
        echo "配置 Homebrew 使用国内镜像源..."
        brew tap --custom-remote --force-auto-update homebrew/core https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/homebrew-core.git
        brew tap --custom-remote --force-auto-update homebrew/cask https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/homebrew-cask.git
        
    else
        echo ""
        echo "❌ 使用镜像安装失败，尝试其他方法..."
        echo ""
    fi
else
    echo "✅ Homebrew 已安装"
    if [[ "$ARCH" == "arm64" ]]; then
        BREW_PREFIX="/opt/homebrew"
        eval "$(/opt/homebrew/bin/brew shellenv)" 2>/dev/null
    else
        BREW_PREFIX="/usr/local"
        eval "$(/usr/local/bin/brew shellenv)" 2>/dev/null
    fi
fi

# 如果 Homebrew 安装成功，继续安装 GitHub CLI
if command -v brew &> /dev/null; then
    echo ""
    echo "=========================================="
    echo "安装 GitHub CLI"
    echo "=========================================="
    echo ""
    
    echo "正在使用 Homebrew 安装 GitHub CLI..."
    brew install gh
    
    if command -v gh &> /dev/null; then
        echo ""
        echo "✅ GitHub CLI 安装成功！"
        gh --version
        echo ""
        echo "下一步：运行 'gh auth login' 登录 GitHub"
    else
        echo ""
        echo "❌ 安装失败"
    fi
else
    echo ""
    echo "=========================================="
    echo "Homebrew 安装失败，尝试方法 2"
    echo "=========================================="
    echo ""
    echo "方法 2：直接下载 GitHub CLI（不使用 Homebrew）"
    echo ""
    echo "由于网络问题，建议："
    echo "1. 使用 VPN 或代理连接"
    echo "2. 或等待网络状况改善后重试"
    echo "3. 或使用其他网络环境"
    echo ""
    echo "如果可以使用代理，请："
    echo "1. 配置代理后重新运行原始安装脚本"
    echo "2. 或手动访问 https://cli.github.com/ 下载"
fi

echo ""
echo "=========================================="
echo "完成"
echo "=========================================="
