#!/bin/bash

# Docker 安装脚本
# 适用于 macOS 系统

echo "=========================================="
echo "Docker 安装脚本"
echo "=========================================="
echo ""

# 检查是否已安装 Docker
if command -v docker &> /dev/null; then
    echo "✓ Docker 已安装"
    docker --version
    echo ""
    echo "检查 Docker 是否运行..."
    if docker info &> /dev/null; then
        echo "✓ Docker 正在运行"
        exit 0
    else
        echo "⚠ Docker 已安装但未运行"
        echo "请启动 Docker Desktop 应用程序"
        exit 1
    fi
fi

# 检查是否安装了 Homebrew
if command -v brew &> /dev/null; then
    echo "检测到 Homebrew，使用 Homebrew 安装 Docker..."
    echo ""
    
    # 询问用户是否继续
    read -p "是否使用 Homebrew 安装 Docker Desktop? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "正在安装 Docker Desktop..."
        brew install --cask docker
        
        if [ $? -eq 0 ]; then
            echo ""
            echo "✓ Docker Desktop 安装成功！"
            echo ""
            echo "下一步："
            echo "1. 打开'应用程序'文件夹"
            echo "2. 双击 Docker 图标启动 Docker Desktop"
            echo "3. 等待 Docker 启动完成（菜单栏会显示 Docker 图标）"
            echo "4. 然后运行 'docker --version' 验证安装"
        else
            echo "✗ 安装失败，请检查错误信息"
            exit 1
        fi
    else
        echo "已取消安装"
        exit 0
    fi
else
    echo "未检测到 Homebrew"
    echo ""
    echo "请选择安装方式："
    echo "1. 手动下载安装（推荐）"
    echo "   访问: https://www.docker.com/products/docker-desktop/"
    echo "   下载适用于您的 Mac 的版本（Apple Silicon 或 Intel）"
    echo ""
    echo "2. 先安装 Homebrew，然后使用此脚本"
    echo "   安装 Homebrew: /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
    echo ""
    exit 0
fi
