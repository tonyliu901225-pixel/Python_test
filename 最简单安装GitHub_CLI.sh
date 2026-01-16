#!/bin/bash

echo "=========================================="
echo "   GitHub CLI (gh) - 最简单安装方法"
echo "=========================================="
echo ""

# 检查是否已安装
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI 已安装！"
    gh --version
    exit 0
fi

echo "由于网络问题无法直接下载，推荐以下方法："
echo ""

# 方法 1: 安装 Homebrew 然后安装 GitHub CLI
echo "【推荐】方法 1：安装 Homebrew 然后安装 GitHub CLI"
echo "=========================================="
echo ""
echo "步骤 1：安装 Homebrew"
echo "----------------------------------------"
echo "在终端中运行以下命令（需要输入管理员密码）："
echo ""
echo "  /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
echo ""
echo "安装完成后，根据提示可能需要运行："
echo "  eval \"\$(/opt/homebrew/bin/brew shellenv)\"  # Apple Silicon"
echo "  或"
echo "  eval \"\$(/usr/local/bin/brew shellenv)\"    # Intel"
echo ""
echo "步骤 2：安装 GitHub CLI"
echo "----------------------------------------"
echo "  brew install gh"
echo ""
echo "步骤 3：验证安装"
echo "----------------------------------------"
echo "  gh --version"
echo "  gh auth login"
echo ""

# 方法 2: 手动下载
echo ""
echo "方法 2：手动下载安装（如果无法使用 Homebrew）"
echo "=========================================="
echo ""
echo "1. 访问 GitHub CLI 官网："
echo "   https://cli.github.com/"
echo ""
echo "2. 点击 'Download for macOS' 按钮"
echo "   或访问：https://github.com/cli/cli/releases/latest"
echo ""
echo "3. 查找并下载："
ARCH=$(uname -m)
if [[ "$ARCH" == "arm64" ]]; then
    echo "   - gh_*_macOS_arm64.pkg (Apple Silicon)"
else
    echo "   - gh_*_macOS_amd64.pkg (Intel)"
fi
echo ""
echo "4. 如果找不到 .pkg 文件，可以下载："
echo "   - gh_*_macOS_*.tar.gz 文件"
echo "   - 解压后，将 bin/gh 复制到 /usr/local/bin/"
echo ""

# 方法 3: 使用官方安装脚本（适用于 Linux，但可以尝试）
echo ""
echo "方法 3：尝试使用官方方法（可能需要网络代理）"
echo "=========================================="
echo ""
echo "如果在中国大陆，可能需要使用代理或镜像源"
echo ""

# 提供交互式选择
echo ""
read -p "是否现在尝试安装 Homebrew？(y/n，默认 n): " install_brew
install_brew=${install_brew:-n}

if [[ "$install_brew" == "y" || "$install_brew" == "Y" ]]; then
    echo ""
    echo "⚠️  注意：安装 Homebrew 需要："
    echo "  1. 管理员权限（需要输入密码）"
    echo "  2. 网络连接（可能需要较长时间）"
    echo ""
    read -p "继续安装？(y/n): " confirm
    
    if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
        echo ""
        echo "正在安装 Homebrew..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        
        if [[ $? -eq 0 ]]; then
            # 添加 Homebrew 到 PATH
            ARCH=$(uname -m)
            if [[ "$ARCH" == "arm64" ]]; then
                echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
                eval "$(/opt/homebrew/bin/brew shellenv)"
            else
                echo 'eval "$(/usr/local/bin/brew shellenv)"' >> ~/.zprofile
                eval "$(/usr/local/bin/brew shellenv)"
            fi
            
            echo ""
            echo "✅ Homebrew 安装成功！"
            echo "正在安装 GitHub CLI..."
            brew install gh
            
            if command -v gh &> /dev/null; then
                echo ""
                echo "✅ GitHub CLI 安装成功！"
                gh --version
                echo ""
                echo "下一步：运行 'gh auth login' 登录 GitHub"
            fi
        fi
    fi
else
    echo ""
    echo "请按照上面的方法 1 或方法 2 手动安装"
fi

echo ""
echo "=========================================="
echo "安装完成后，请重启 Cursor"
echo "=========================================="
