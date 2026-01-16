#!/bin/bash

echo "=== 清理系统空间 ==="
echo ""

# 1. 清理用户缓存（安全，可以随时重新生成）
echo "1. 清理用户缓存..."
CACHE_SIZE=$(du -sh ~/Library/Caches 2>/dev/null | cut -f1)
echo "   当前缓存大小: $CACHE_SIZE"
read -p "   是否清理缓存？(y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    rm -rf ~/Library/Caches/*
    echo "   ✅ 缓存已清理"
else
    echo "   ⏭️  跳过缓存清理"
fi

echo ""

# 2. 清空废纸篓
echo "2. 清空废纸篓..."
TRASH_SIZE=$(du -sh ~/.Trash 2>/dev/null | cut -f1 || echo "0B")
echo "   当前废纸篓大小: $TRASH_SIZE"
read -p "   是否清空废纸篓？(y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    rm -rf ~/.Trash/*
    echo "   ✅ 废纸篓已清空"
else
    echo "   ⏭️  跳过废纸篓清理"
fi

echo ""

# 3. 清理下载文件夹中的旧文件（可选）
echo "3. 下载文件夹大小: $(du -sh ~/Downloads 2>/dev/null | cut -f1)"
echo "   请手动检查 ~/Downloads 文件夹，删除不需要的文件"

echo ""
echo "=== 清理完成 ==="
echo "运行 'df -h /' 查看当前可用空间"
