#!/bin/bash

echo "=========================================="
echo "   GitHub CLI (gh) - tar.gz 安装方法"
echo "=========================================="
echo ""

# 检查是否已安装
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI 已安装！"
    gh --version
    exit 0
fi

# 检测系统架构
ARCH=$(uname -m)
OS=$(uname -s)

echo "系统信息：$OS ($ARCH)"
echo ""

if [[ "$OS" != "Darwin" ]]; then
    echo "⚠️  此脚本仅适用于 macOS"
    exit 1
fi

# 确定架构
if [[ "$ARCH" == "arm64" ]]; then
    ARCH_NAME="arm64"
    echo "检测到 Apple Silicon (M1/M2/M3)"
else
    ARCH_NAME="amd64"
    echo "检测到 Intel Mac"
fi

echo ""
echo "📥 正在下载 GitHub CLI..."
echo ""

# 获取最新版本
VERSION=$(curl -s https://api.github.com/repos/cli/cli/releases/latest | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/')

if [[ -z "$VERSION" ]]; then
    echo "❌ 无法获取最新版本号"
    echo "请手动访问：https://github.com/cli/cli/releases/latest"
    exit 1
fi

echo "最新版本：$VERSION"
echo ""

# 构建下载 URL
FILENAME="gh_${VERSION}_macOS_${ARCH_NAME}.tar.gz"
DOWNLOAD_URL="https://github.com/cli/cli/releases/download/${VERSION}/${FILENAME}"

echo "下载文件：$FILENAME"
echo "下载地址：$DOWNLOAD_URL"
echo ""

# 创建临时目录
TMP_DIR=$(mktemp -d)
cd "$TMP_DIR"

echo "📥 正在下载..."
curl -L -o "$FILENAME" "$DOWNLOAD_URL"

if [[ $? -ne 0 ]]; then
    echo "❌ 下载失败"
    echo ""
    echo "请手动下载："
    echo "  $DOWNLOAD_URL"
    exit 1
fi

echo "✅ 下载完成"
echo ""

# 解压
echo "📦 正在解压..."
tar -xzf "$FILENAME"

if [[ $? -ne 0 ]]; then
    echo "❌ 解压失败"
    exit 1
fi

echo "✅ 解压完成"
echo ""

# 查找 gh 二进制文件
GH_BIN=$(find . -name "gh" -type f | head -1)

if [[ -z "$GH_BIN" ]]; then
    echo "❌ 未找到 gh 二进制文件"
    exit 1
fi

echo "找到二进制文件：$GH_BIN"
echo ""

# 检查目标目录
INSTALL_DIR="/usr/local/bin"
if [[ "$ARCH" == "arm64" ]]; then
    INSTALL_DIR="/opt/homebrew/bin"
    # 如果目录不存在，使用 /usr/local/bin
    if [[ ! -d "$INSTALL_DIR" ]]; then
        INSTALL_DIR="/usr/local/bin"
    fi
fi

echo "安装目录：$INSTALL_DIR"
echo ""

# 检查权限
if [[ ! -w "$INSTALL_DIR" ]]; then
    echo "⚠️  需要管理员权限安装到 $INSTALL_DIR"
    echo ""
    echo "请运行以下命令（需要输入密码）："
    echo "  sudo cp $GH_BIN $INSTALL_DIR/gh"
    echo "  sudo chmod +x $INSTALL_DIR/gh"
    echo ""
    read -p "是否现在安装？(y/n): " install_now
    
    if [[ "$install_now" == "y" || "$install_now" == "Y" ]]; then
        sudo cp "$GH_BIN" "$INSTALL_DIR/gh"
        sudo chmod +x "$INSTALL_DIR/gh"
        
        if command -v gh &> /dev/null; then
            echo ""
            echo "✅ GitHub CLI 安装成功！"
            gh --version
            echo ""
            echo "下一步：运行 'gh auth login' 登录 GitHub"
        else
            echo "⚠️  安装完成，但可能需要重启终端或添加 PATH"
            echo "请运行：export PATH=\"$INSTALL_DIR:\$PATH\""
        fi
    else
        echo ""
        echo "你可以手动安装："
        echo "  sudo cp $GH_BIN $INSTALL_DIR/gh"
        echo "  sudo chmod +x $INSTALL_DIR/gh"
    fi
else
    # 有写入权限，直接安装
    cp "$GH_BIN" "$INSTALL_DIR/gh"
    chmod +x "$INSTALL_DIR/gh"
    
    if command -v gh &> /dev/null; then
        echo "✅ GitHub CLI 安装成功！"
        gh --version
        echo ""
        echo "下一步：运行 'gh auth login' 登录 GitHub"
    else
        echo "⚠️  安装完成，但可能需要重启终端"
        echo "请运行：export PATH=\"$INSTALL_DIR:\$PATH\""
    fi
fi

# 清理临时文件
cd - > /dev/null
rm -rf "$TMP_DIR"

echo ""
echo "=========================================="
echo "安装完成后，请重启 Cursor"
echo "=========================================="
