#!/bin/bash

echo "=========================================="
echo "   GitHub CLI 完整安装脚本"
echo "=========================================="
echo ""

# 检查是否已安装 GitHub CLI
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI 已安装！"
    gh --version
    echo ""
    echo "如果 Cursor 仍显示错误，请重启 Cursor。"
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

# 步骤 1: 检查并安装 Homebrew
echo "=========================================="
echo "步骤 1：检查 Homebrew"
echo "=========================================="
echo ""

if ! command -v brew &> /dev/null; then
    echo "⚠️  Homebrew 未安装"
    echo ""
    echo "需要安装 Homebrew 才能继续。"
    echo ""
    echo "⚠️  注意：安装 Homebrew 需要："
    echo "  1. 管理员权限（需要输入密码）"
    echo "  2. 网络连接（可能需要 5-10 分钟）"
    echo ""
    read -p "是否现在安装 Homebrew？(y/n): " install_brew
    
    if [[ "$install_brew" == "y" || "$install_brew" == "Y" ]]; then
        echo ""
        echo "正在安装 Homebrew..."
        echo "⚠️  请按照提示输入管理员密码"
        echo ""
        
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        
        if [[ $? -eq 0 ]]; then
            echo ""
            echo "✅ Homebrew 安装成功！"
            
            # 配置 Homebrew
            if [[ "$ARCH" == "arm64" ]]; then
                echo ""
                echo "配置 Homebrew 环境变量（Apple Silicon）..."
                echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
                eval "$(/opt/homebrew/bin/brew shellenv)"
            else
                echo ""
                echo "配置 Homebrew 环境变量（Intel）..."
                echo 'eval "$(/usr/local/bin/brew shellenv)"' >> ~/.zprofile
                eval "$(/usr/local/bin/brew shellenv)"
            fi
        else
            echo ""
            echo "❌ Homebrew 安装失败"
            echo "请检查网络连接或手动安装"
            exit 1
        fi
    else
        echo ""
        echo "已跳过 Homebrew 安装"
        echo "请手动安装 Homebrew 后重新运行此脚本"
        exit 0
    fi
else
    echo "✅ Homebrew 已安装"
    brew --version | head -1
fi

# 步骤 2: 安装 GitHub CLI
echo ""
echo "=========================================="
echo "步骤 2：安装 GitHub CLI"
echo "=========================================="
echo ""

if command -v brew &> /dev/null; then
    echo "正在使用 Homebrew 安装 GitHub CLI..."
    echo ""
    
    brew install gh
    
    if [[ $? -eq 0 ]]; then
        echo ""
        echo "✅ GitHub CLI 安装成功！"
    else
        echo ""
        echo "❌ 安装失败，请检查错误信息"
        exit 1
    fi
else
    echo "❌ Homebrew 不可用，无法继续"
    exit 1
fi

# 步骤 3: 验证安装
echo ""
echo "=========================================="
echo "步骤 3：验证安装"
echo "=========================================="
echo ""

if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI 已成功安装！"
    echo ""
    gh --version
    echo ""
    
    # 步骤 4: 提示登录
    echo "=========================================="
    echo "步骤 4：登录 GitHub"
    echo "=========================================="
    echo ""
    read -p "是否现在登录 GitHub？(y/n，默认 n): " login_now
    login_now=${login_now:-n}
    
    if [[ "$login_now" == "y" || "$login_now" == "Y" ]]; then
        echo ""
        echo "正在启动 GitHub 登录..."
        gh auth login
    else
        echo ""
        echo "稍后可以运行以下命令登录："
        echo "  gh auth login"
    fi
    
    echo ""
    echo "=========================================="
    echo "✅ 安装完成！"
    echo "=========================================="
    echo ""
    echo "下一步："
    echo "1. 如果还没有登录，运行：gh auth login"
    echo "2. 重启 Cursor"
    echo "3. 错误提示应该消失了！"
    echo ""
else
    echo "❌ 验证失败，GitHub CLI 可能未正确安装"
    echo "请检查安装过程中的错误信息"
    exit 1
fi
