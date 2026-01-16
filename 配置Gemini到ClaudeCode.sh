#!/bin/bash

echo "=== 配置 Gemini API 到 Claude Code ==="
echo ""
echo "⚠️  注意：Claude Code 可能不支持 Gemini API，这是实验性配置"
echo ""

read -p "请输入您的 Gemini API 密钥: " GEMINI_KEY

if [ -z "$GEMINI_KEY" ]; then
    echo "❌ API 密钥不能为空"
    exit 1
fi

# 创建配置目录
mkdir -p ~/.claude

# 方法1：环境变量配置
echo ""
echo "方法1：配置环境变量..."
if ! grep -q "GEMINI_API_KEY" ~/.zshrc; then
    echo '' >> ~/.zshrc
    echo '# Gemini API for Claude Code (实验性)' >> ~/.zshrc
    echo "export ANTHROPIC_BASE_URL=\"https://generativelanguage.googleapis.com/v1beta\"" >> ~/.zshrc
    echo "export ANTHROPIC_AUTH_TOKEN=\"$GEMINI_KEY\"" >> ~/.zshrc
    echo "export ANTHROPIC_MODEL=\"gemini-2.5-pro\"" >> ~/.zshrc
    echo "✅ 环境变量已添加到 ~/.zshrc"
else
    echo "⚠️  环境变量已存在，请手动检查 ~/.zshrc"
fi

# 方法2：配置文件
echo ""
echo "方法2：创建配置文件..."
cat > ~/.claude/config.json << EOF
{
  "primaryApiKey": "$GEMINI_KEY",
  "baseUrl": "https://generativelanguage.googleapis.com/v1beta",
  "model": "gemini-2.5-pro"
}
EOF
echo "✅ 配置文件已创建: ~/.claude/config.json"

echo ""
echo "=== 配置完成 ==="
echo "请运行以下命令使配置生效："
echo "  source ~/.zshrc"
echo ""
echo "然后测试："
echo "  claude -p 'Hello'"
echo ""
echo "⚠️  如果无法使用，建议使用专门的 Gemini CLI 工具"
