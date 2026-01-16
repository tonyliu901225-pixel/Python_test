#!/bin/bash

echo "=========================================="
echo "   GitHub CLI (gh) 安装脚本"
echo "=========================================="
echo ""

# 检查是否已安装
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI 已安装"
    gh --version
    exit 0
fi

echo "📦 检测到 GitHub CLI 未安装"
echo ""

# 检查操作系统
OS="$(uname -s)"
ARCH="$(uname -m)"

echo "系统信息："
echo "  操作系统: $OS"
echo "  架构: $ARCH"
echo ""

# macOS 安装方法
if [[ "$OS" == "Darwin" ]]; then
    echo "🍎 检测到 macOS 系统"
    echo ""
    
    # 方法 1: 使用 Homebrew (推荐)
    if command -v brew &> /dev/null; then
        echo "✅ 检测到 Homebrew"
        echo ""
        echo "方法 1：使用 Homebrew 安装（推荐）"
        echo "----------------------------------------"
        echo "正在安装 GitHub CLI..."
        brew install gh
        
        if [ $? -eq 0 ]; then
            echo ""
            echo "✅ GitHub CLI 安装成功！"
            gh --version
            exit 0
        else
            echo "⚠️  Homebrew 安装失败，尝试其他方法..."
            echo ""
        fi
    else
        echo "⚠️  未检测到 Homebrew"
        echo ""
        echo "可以选择："
        echo "  A. 先安装 Homebrew，然后安装 GitHub CLI"
        echo "  B. 使用官方安装脚本直接安装 GitHub CLI"
        echo ""
        read -p "请选择 (A/B，默认 B): " choice
        choice=${choice:-B}
        
        if [[ "$choice" == "A" || "$choice" == "a" ]]; then
            echo ""
            echo "正在安装 Homebrew..."
            /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
            
            if [ $? -eq 0 ]; then
                echo ""
                echo "✅ Homebrew 安装成功"
                echo "正在安装 GitHub CLI..."
                brew install gh
                
                if [ $? -eq 0 ]; then
                    echo ""
                    echo "✅ GitHub CLI 安装成功！"
                    gh --version
                    exit 0
                fi
            fi
        fi
    fi
    
    # 方法 2: 使用官方安装脚本
    echo ""
    echo "方法 2：使用官方安装脚本"
    echo "----------------------------------------"
    echo "正在下载并安装 GitHub CLI..."
    
    # 对于 Apple Silicon (M1/M2) 或 Intel
    if [[ "$ARCH" == "arm64" ]]; then
        echo "检测到 Apple Silicon (ARM64) 架构"
    else
        echo "检测到 Intel 架构"
    fi
    
    # 使用官方安装脚本
    curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg 2>/dev/null
    sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg 2>/dev/null
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null 2>&1
    
    # macOS 使用 Homebrew 或直接下载二进制文件
    echo ""
    echo "对于 macOS，推荐使用以下命令："
    echo ""
    echo "方式 A - 使用 Homebrew（如果已安装）："
    echo "  brew install gh"
    echo ""
    echo "方式 B - 手动下载安装："
    echo "  1. 访问: https://github.com/cli/cli/releases/latest"
    echo "  2. 下载 macOS 版本 (.pkg 文件)"
    echo "  3. 双击安装"
    echo ""
    echo "方式 C - 使用官方安装脚本："
    echo "  curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg"
    echo ""
    
    # 尝试使用 curl 直接安装
    echo "正在尝试使用官方方法安装..."
    if command -v curl &> /dev/null; then
        # macOS 可以直接下载并安装
        echo "请手动执行以下命令，或访问 https://cli.github.com/ 查看安装说明"
    fi
    
else
    echo "⚠️  未检测到 macOS 系统"
    echo "请访问 https://cli.github.com/ 查看对应系统的安装方法"
fi

echo ""
echo "=========================================="
echo "📝 手动安装指南"
echo "=========================================="
echo ""
echo "如果自动安装失败，请按照以下步骤手动安装："
echo ""
echo "1. 访问 GitHub CLI 官网："
echo "   https://cli.github.com/"
echo ""
echo "2. 选择你的操作系统，按照说明安装"
echo ""
echo "3. macOS 用户也可以："
echo "   - 访问: https://github.com/cli/cli/releases/latest"
echo "   - 下载 .pkg 文件并安装"
echo ""
echo "4. 安装完成后，运行以下命令验证："
echo "   gh --version"
echo ""
echo "5. 登录 GitHub："
echo "   gh auth login"
echo ""
