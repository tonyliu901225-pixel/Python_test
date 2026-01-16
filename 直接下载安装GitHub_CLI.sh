#!/bin/bash

echo "=========================================="
echo "   直接下载安装 GitHub CLI（无需编译）"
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
    PKG_ARCH="arm64"
    TAR_ARCH="arm64"
    echo "检测到 Apple Silicon (M1/M2/M3)"
else
    PKG_ARCH="amd64"
    TAR_ARCH="amd64"
    echo "检测到 Intel Mac"
fi

echo ""
echo "📥 正在获取最新版本信息..."

# 获取最新版本
VERSION=$(curl -s https://api.github.com/repos/cli/cli/releases/latest | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/')

if [[ -z "$VERSION" ]]; then
    echo "❌ 无法获取版本信息"
    echo "请手动访问：https://github.com/cli/cli/releases/latest"
    exit 1
fi

echo "最新版本：$VERSION"
echo ""

# 构建下载 URL
TAR_FILENAME="gh_${VERSION}_macOS_${TAR_ARCH}.tar.gz"
TAR_URL="https://github.com/cli/cli/releases/download/${VERSION}/${TAR_FILENAME}"

echo "下载文件：$TAR_FILENAME"
echo "下载地址：$TAR_URL"
echo ""

# 创建临时目录
TMP_DIR=$(mktemp -d)
cd "$TMP_DIR"

echo "📥 正在下载..."
curl -L -o "$TAR_FILENAME" "$TAR_URL"

if [[ $? -ne 0 ]]; then
    echo ""
    echo "❌ 下载失败"
    echo ""
    echo "可能的原因："
    echo "1. 网络连接问题"
    echo "2. 需要 VPN 或代理"
    echo ""
    echo "请手动下载："
    echo "  $TAR_URL"
    echo ""
    echo "或访问：https://github.com/cli/cli/releases/latest"
    exit 1
fi

echo "✅ 下载完成"
echo ""

# 解压
echo "📦 正在解压..."
tar -xzf "$TAR_FILENAME"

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

echo "安装目录：$INSTALL_DIR"
echo ""

# 检查权限并安装
if [[ ! -w "$INSTALL_DIR" ]]; then
    echo "⚠️  需要管理员权限安装到 $INSTALL_DIR"
    echo ""
    echo "正在安装（需要输入密码）..."
    sudo cp "$GH_BIN" "$INSTALL_DIR/gh"
    sudo chmod +x "$INSTALL_DIR/gh"
else
    cp "$GH_BIN" "$INSTALL_DIR/gh"
    chmod +x "$INSTALL_DIR/gh"
fi

# 验证安装
if command -v gh &> /dev/null; then
    echo ""
    echo "✅ GitHub CLI 安装成功！"
    echo ""
    gh --version
    echo ""
    echo "=========================================="
    echo "下一步：登录 GitHub"
    echo "=========================================="
    echo ""
    echo "运行以下命令登录："
    echo "  gh auth login"
    echo ""
    echo "然后重启 Cursor，错误提示就会消失！"
else
    echo ""
    echo "⚠️  安装完成，但可能需要重启终端"
    echo "请运行："
    echo "  export PATH=\"$INSTALL_DIR:\$PATH\""
    echo "  gh --version"
fi

# 清理临时文件
cd - > /dev/null
rm -rf "$TMP_DIR"

echo ""
echo "=========================================="
echo "完成！"
echo "=========================================="
