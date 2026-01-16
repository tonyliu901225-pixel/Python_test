#!/bin/bash

# 下载兼容 macOS 12 的 Docker Desktop 版本

echo "=========================================="
echo "Docker Desktop 下载脚本（兼容 macOS 12）"
echo "=========================================="
echo ""

# 检测系统架构
ARCH=$(uname -m)
if [ "$ARCH" = "arm64" ]; then
    echo "检测到 Apple Silicon (M1/M2) 芯片"
    DOWNLOAD_URL="https://desktop.docker.com/mac/main/arm64/Docker.dmg"
    FILENAME="Docker_arm64.dmg"
elif [ "$ARCH" = "x86_64" ]; then
    echo "检测到 Intel 芯片"
    DOWNLOAD_URL="https://desktop.docker.com/mac/main/amd64/Docker.dmg"
    FILENAME="Docker_intel.dmg"
else
    echo "未知架构: $ARCH"
    echo "请手动访问 https://www.docker.com/products/docker-desktop/ 下载"
    exit 1
fi

echo ""
echo "⚠️  重要提示："
echo "您的系统是 macOS 12 (Monterey)"
echo "最新版本的 Docker Desktop 需要 macOS 13+"
echo "直接下载可能不兼容，建议手动下载兼容版本"
echo ""
echo "准备下载 Docker Desktop（最新版本）..."
echo "下载地址: $DOWNLOAD_URL"
echo ""
echo "如果下载的版本不兼容，请访问："
echo "https://docs.docker.com/desktop/release-notes/"
echo "查找支持 macOS 12 的版本（如 4.25.x）"
echo ""

# 检查下载目录
DOWNLOAD_DIR="$HOME/Downloads"
if [ ! -d "$DOWNLOAD_DIR" ]; then
    mkdir -p "$DOWNLOAD_DIR"
fi

FILE_PATH="$DOWNLOAD_DIR/$FILENAME"

# 询问用户是否继续
read -p "是否开始下载? (y/n): " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "已取消下载"
    exit 0
fi

echo "正在下载..."
curl -L -o "$FILE_PATH" "$DOWNLOAD_URL"

if [ $? -eq 0 ]; then
    echo ""
    echo "✓ 下载完成！"
    echo "文件位置: $FILE_PATH"
    echo ""
    echo "下一步操作："
    echo "1. 打开下载的文件: open $FILE_PATH"
    echo "2. 将 Docker 拖拽到'应用程序'文件夹"
    echo "3. 从'应用程序'启动 Docker Desktop"
    echo ""
    
    read -p "是否现在打开下载的文件? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        open "$FILE_PATH"
        echo "已打开下载的文件"
    fi
else
    echo ""
    echo "✗ 下载失败"
    echo "请手动访问以下地址下载："
    echo "https://www.docker.com/products/docker-desktop/"
    echo ""
    echo "或者尝试访问 Docker 历史版本页面："
    echo "https://docs.docker.com/desktop/release-notes/"
    exit 1
fi
