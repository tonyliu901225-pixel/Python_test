#!/bin/bash

echo "=========================================="
echo "   解决网络问题 - 重新安装 GitHub CLI"
echo "=========================================="
echo ""

# 检查是否已安装
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI 已安装！"
    gh --version
    exit 0
fi

echo "检测到网络超时问题，配置 Go 使用国内镜像..."
echo ""

# 配置 Go 代理为国内镜像
export GOPROXY=https://goproxy.cn,direct
export GO111MODULE=on
export GOSUMDB=sum.golang.google.cn

echo "✅ 已设置 Go 代理："
echo "   GOPROXY=$GOPROXY"
echo "   GOSUMDB=$GOSUMDB"
echo ""

# 将这些设置添加到 shell 配置文件中
SHELL_CONFIG=""
if [[ -f "$HOME/.zshrc" ]]; then
    SHELL_CONFIG="$HOME/.zshrc"
elif [[ -f "$HOME/.bash_profile" ]]; then
    SHELL_CONFIG="$HOME/.bash_profile"
else
    SHELL_CONFIG="$HOME/.zprofile"
fi

# 检查是否已添加
if ! grep -q "GOPROXY=https://goproxy.cn" "$SHELL_CONFIG" 2>/dev/null; then
    echo "" >> "$SHELL_CONFIG"
    echo "# Go 代理配置（用于解决网络问题）" >> "$SHELL_CONFIG"
    echo "export GOPROXY=https://goproxy.cn,direct" >> "$SHELL_CONFIG"
    echo "export GO111MODULE=on" >> "$SHELL_CONFIG"
    echo "export GOSUMDB=sum.golang.google.cn" >> "$SHELL_CONFIG"
    echo "✅ 已添加到 $SHELL_CONFIG"
fi

echo ""
echo "=========================================="
echo "重新安装 GitHub CLI"
echo "=========================================="
echo ""

# 清理之前的安装
echo "清理之前的安装..."
brew uninstall --ignore-dependencies gh 2>/dev/null
rm -rf /usr/local/Cellar/gh 2>/dev/null
rm -rf /usr/local/var/homebrew/locks/gh* 2>/dev/null
echo "✅ 清理完成"
echo ""

# 重新安装
echo "正在重新安装 GitHub CLI（使用国内镜像）..."
echo ""

# 设置环境变量并安装
GOPROXY=https://goproxy.cn,direct GO111MODULE=on GOSUMDB=sum.golang.google.cn brew install gh

if command -v gh &> /dev/null; then
    echo ""
    echo "✅ GitHub CLI 安装成功！"
    gh --version
    echo ""
    echo "下一步：运行 'gh auth login' 登录 GitHub"
else
    echo ""
    echo "⚠️  安装可能仍然失败"
    echo ""
    echo "如果仍然遇到网络问题，可以尝试："
    echo "1. 使用 VPN 或代理"
    echo "2. 手动下载安装包：https://cli.github.com/"
    echo "3. 或等待网络状况改善后重试"
fi

echo ""
echo "=========================================="
echo "完成"
echo "=========================================="
