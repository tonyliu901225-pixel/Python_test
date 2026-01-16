#!/bin/bash

echo "=== 轻量级安装 Node.js（无需 Xcode 工具）==="
echo ""

# 检测系统架构
ARCH=$(uname -m)
if [ "$ARCH" = "arm64" ]; then
    NODE_ARCH="arm64"
    echo "检测到 Apple Silicon (M1/M2/M3)"
else
    NODE_ARCH="x64"
    echo "检测到 Intel 芯片"
fi

# 下载 Node.js 预编译二进制文件（LTS 版本）
NODE_VERSION="v20.11.0"
NODE_URL="https://nodejs.org/dist/${NODE_VERSION}/node-${NODE_VERSION}-darwin-${NODE_ARCH}.tar.gz"

echo "下载 Node.js ${NODE_VERSION}..."
cd ~
curl -O "$NODE_URL"

if [ $? -eq 0 ]; then
    echo "✅ 下载完成"
    echo "解压安装包..."
    tar -xzf "node-${NODE_VERSION}-darwin-${NODE_ARCH}.tar.gz"
    
    # 创建安装目录
    mkdir -p ~/.local
    
    # 复制文件
    echo "安装 Node.js..."
    cp -R "node-${NODE_VERSION}-darwin-${NODE_ARCH}"/* ~/.local/
    
    # 清理下载的压缩包
    rm -f "node-${NODE_VERSION}-darwin-${NODE_ARCH}.tar.gz"
    rm -rf "node-${NODE_VERSION}-darwin-${NODE_ARCH}"
    
    # 添加到 PATH
    if ! grep -q 'export PATH="$HOME/.local/bin:$PATH"' ~/.zshrc; then
        echo '' >> ~/.zshrc
        echo '# Node.js' >> ~/.zshrc
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
        echo "✅ 已添加到 PATH"
    fi
    
    echo ""
    echo "=== 安装完成 ==="
    echo "请运行以下命令使配置生效："
    echo "  source ~/.zshrc"
    echo ""
    echo "然后验证安装："
    echo "  node --version"
    echo "  npm --version"
else
    echo "❌ 下载失败，请检查网络连接"
    exit 1
fi
