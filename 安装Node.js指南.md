# Node.js 安装指南

## 当前状态
- ✅ 已请求安装 Xcode 命令行工具（请等待安装完成，会弹出对话框）

## 安装方法

### 方法 1：使用官方安装包（推荐，最简单）
1. 浏览器已打开 Node.js 官网：https://nodejs.org/
2. 下载 LTS（长期支持）版本的 macOS 安装包（.pkg 文件）
3. 双击下载的 .pkg 文件，按照安装向导完成安装
4. 安装完成后，重启终端或运行：`source ~/.zshrc`

### 方法 2：使用 Homebrew（需要管理员权限）
```bash
# 安装 Homebrew（如果还没有安装）
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 使用 Homebrew 安装 Node.js
brew install node
```

### 方法 3：使用 nvm（Node Version Manager，推荐开发者使用）
```bash
# 1. 先确保 Xcode 命令行工具已安装完成
# 2. 安装 nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash

# 3. 重新加载 shell 配置
source ~/.zshrc

# 4. 安装最新 LTS 版本的 Node.js
nvm install --lts

# 5. 使用安装的版本
nvm use --lts
```

## 验证安装
安装完成后，运行以下命令验证：
```bash
node --version
npm --version
```

## 注意事项
- 如果使用方法 1，安装完成后需要重启终端
- 如果使用方法 3（nvm），每次新开终端可能需要运行 `nvm use --lts`，或者设置默认版本：`nvm alias default node`
