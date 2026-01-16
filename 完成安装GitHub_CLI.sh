#!/bin/bash

echo "=========================================="
echo "   完成 GitHub CLI 安装"
echo "=========================================="
echo ""

# 检查是否已安装
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI 已安装！"
    gh --version
    exit 0
fi

# 查找下载的文件
GH_BIN=""
if [[ -f ~/Downloads/gh_2.85-1.0_macOS_amd64/bin/gh ]]; then
    GH_BIN=~/Downloads/gh_2.85-1.0_macOS_amd64/bin/gh
elif [[ -f ~/Downloads/gh_2.85.0_macOS_amd64/bin/gh ]]; then
    GH_BIN=~/Downloads/gh_2.85.0_macOS_amd64/bin/gh
else
    GH_BIN=$(find ~/Downloads/gh_* -name "gh" -type f 2>/dev/null | head -1)
fi

if [[ -z "$GH_BIN" ]]; then
    echo "❌ 未找到 gh 可执行文件"
    echo "请确保已下载并解压 GitHub CLI"
    exit 1
fi

echo "找到 gh 文件：$GH_BIN"
echo ""

# 测试文件
echo "测试文件..."
"$GH_BIN" --version

if [[ $? -ne 0 ]]; then
    echo "❌ 文件无法运行"
    exit 1
fi

echo ""
echo "✅ 文件可以正常运行"
echo ""

# 安装到系统目录
INSTALL_DIR="/usr/local/bin"

echo "安装到：$INSTALL_DIR"
echo "⚠️  需要管理员权限（需要输入密码）"
echo ""

sudo cp "$GH_BIN" "$INSTALL_DIR/gh"
sudo chmod +x "$INSTALL_DIR/gh"

if [[ $? -eq 0 ]]; then
    echo ""
    echo "✅ 安装成功！"
    echo ""
    
    # 验证
    if command -v gh &> /dev/null; then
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
        echo "⚠️  安装完成，但可能需要重启终端"
        echo "请运行："
        echo "  export PATH=\"$INSTALL_DIR:\$PATH\""
        echo "  gh --version"
    fi
else
    echo "❌ 安装失败"
    exit 1
fi
