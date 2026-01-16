# 🚀 GitHub CLI (gh) 快速安装指南

## ⚠️ 问题说明

Cursor Codespaces 扩展需要 GitHub CLI (gh) 才能正常工作。

**错误提示：** "GitHub CLI (gh) is not installed. Please install it from https://cli.github.com/"

---

## 🎯 推荐安装方法（macOS）

### 方法 1：使用 Homebrew 安装（最简单，推荐）

#### 步骤 1：安装 Homebrew（如果还没有）

在终端中运行：

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

按照提示完成安装（可能需要输入密码）。

#### 步骤 2：安装 GitHub CLI

```bash
brew install gh
```

#### 步骤 3：验证安装

```bash
gh --version
```

应该会显示类似：
```
gh version 2.x.x (xxxx-xx-xx)
```

---

### 方法 2：直接下载安装包（无需 Homebrew）

#### 步骤 1：下载安装包

1. 访问 GitHub CLI 发布页面：
   - https://github.com/cli/cli/releases/latest

2. 下载 macOS 版本：
   - 对于 Intel Mac：下载 `gh_x.x.x_macOS_amd64.pkg`
   - 对于 Apple Silicon (M1/M2/M3)：下载 `gh_x.x.x_macOS_arm64.pkg`

#### 步骤 2：安装

1. 双击下载的 `.pkg` 文件
2. 按照安装向导完成安装
3. 可能需要输入管理员密码

#### 步骤 3：验证安装

打开新的终端窗口，运行：

```bash
gh --version
```

---

### 方法 3：使用官方安装脚本

```bash
# 下载并运行官方安装脚本
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
sudo apt update
sudo apt install gh
```

**注意：** 这个方法主要适用于 Linux，macOS 用户建议使用方法 1 或 2。

---

## ✅ 安装后配置

### 1. 登录 GitHub

安装完成后，需要登录你的 GitHub 账户：

```bash
gh auth login
```

按照提示：
1. 选择 GitHub.com
2. 选择认证方式（推荐 HTTPS）
3. 选择是否使用 Git 凭证助手
4. 在浏览器中完成认证

### 2. 验证登录状态

```bash
gh auth status
```

### 3. 测试 Codespaces 功能

```bash
# 列出你的 Codespaces
gh codespace list

# 创建新的 Codespace
gh codespace create --repo owner/repo-name

# 连接到 Codespace
gh codespace ssh
```

---

## 🔧 故障排除

### 问题 1：命令未找到

**症状：** 运行 `gh` 命令时提示 "command not found"

**解决方案：**
1. 确保安装成功：检查安装过程中是否有错误
2. 重启终端：关闭并重新打开终端窗口
3. 检查 PATH：确保 `/usr/local/bin` 或 `/opt/homebrew/bin` 在 PATH 中

```bash
# 检查 PATH
echo $PATH

# 如果使用 Homebrew，可能需要添加到 PATH
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zshrc
source ~/.zshrc
```

### 问题 2：权限问题

**症状：** 安装时提示权限不足

**解决方案：**
- 使用 `sudo`（如果提示需要管理员权限）
- 确保你的用户账户有管理员权限

### 问题 3：网络问题

**症状：** 下载或安装失败

**解决方案：**
1. 检查网络连接
2. 如果在中国大陆，可能需要使用代理或镜像源
3. 尝试使用下载安装包的方式（方法 2）

---

## 📝 快速命令参考

```bash
# 检查是否已安装
gh --version

# 登录 GitHub
gh auth login

# 查看登录状态
gh auth status

# 列出 Codespaces
gh codespace list

# 创建 Codespace
gh codespace create --repo username/repo-name

# 连接到 Codespace
gh codespace ssh

# 查看帮助
gh --help
gh codespace --help
```

---

## 🔗 相关链接

- **GitHub CLI 官网：** https://cli.github.com/
- **GitHub CLI 文档：** https://cli.github.com/manual/
- **GitHub CLI GitHub：** https://github.com/cli/cli
- **最新发布版本：** https://github.com/cli/cli/releases/latest

---

## ✅ 安装检查清单

安装完成后，请确认：

- [ ] `gh --version` 可以正常显示版本号
- [ ] `gh auth login` 可以成功登录
- [ ] `gh auth status` 显示已登录状态
- [ ] Cursor Codespaces 扩展不再显示错误提示
- [ ] 可以在 Cursor 中使用 Codespaces 功能

---

**安装完成后，重启 Cursor，错误提示应该就会消失了！** 🎉