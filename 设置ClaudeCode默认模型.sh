#!/bin/bash

echo "=== 设置 Claude Code 默认模型 ==="
echo ""
echo "请选择默认模型："
echo "1. Sonnet (推荐 - 平衡性能和成本)"
echo "2. Opus (最强大 - 复杂任务)"
echo "3. Haiku (最快 - 简单任务)"
echo ""
read -p "请输入选项 (1-3): " choice

case $choice in
    1)
        MODEL="sonnet"
        echo "✅ 已选择 Sonnet 作为默认模型"
        ;;
    2)
        MODEL="opus"
        echo "✅ 已选择 Opus 作为默认模型"
        ;;
    3)
        MODEL="haiku"
        echo "✅ 已选择 Haiku 作为默认模型"
        ;;
    *)
        MODEL="sonnet"
        echo "⚠️  无效选项，默认使用 Sonnet"
        ;;
esac

# 创建配置文件
mkdir -p ~/.claude

# 方法1：使用环境变量（推荐）
if ! grep -q "CLAUDE_MODEL" ~/.zshrc; then
    echo '' >> ~/.zshrc
    echo '# Claude Code 默认模型' >> ~/.zshrc
    echo "export CLAUDE_MODEL=\"$MODEL\"" >> ~/.zshrc
    echo "✅ 已添加到 ~/.zshrc"
else
    # 更新现有配置
    sed -i '' "s/export CLAUDE_MODEL=.*/export CLAUDE_MODEL=\"$MODEL\"/" ~/.zshrc
    echo "✅ 已更新 ~/.zshrc 中的模型配置"
fi

# 方法2：创建别名（更方便）
if ! grep -q "alias claude-sonnet" ~/.zshrc; then
    echo '' >> ~/.zshrc
    echo '# Claude Code 模型快捷命令' >> ~/.zshrc
    echo 'alias claude-sonnet="claude --model sonnet"' >> ~/.zshrc
    echo 'alias claude-opus="claude --model opus"' >> ~/.zshrc
    echo 'alias claude-haiku="claude --model haiku"' >> ~/.zshrc
    echo "✅ 已创建快捷命令别名"
fi

echo ""
echo "=== 配置完成 ==="
echo "运行以下命令使配置生效："
echo "  source ~/.zshrc"
echo ""
echo "使用方式："
echo "  claude                    # 使用默认模型 ($MODEL)"
echo "  claude-sonnet             # 使用 Sonnet"
echo "  claude-opus               # 使用 Opus"
echo "  claude-haiku              # 使用 Haiku"
echo "  claude --model sonnet     # 临时指定模型"
