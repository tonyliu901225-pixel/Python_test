# 🔧 没有 pkg 文件时的 GitHub CLI 安装方案

## 📋 问题说明

在 GitHub 发布页面找不到 `.pkg` 安装包文件。

## ✅ 解决方案（3 种方法）

---

## 🎯 方法 1：使用 Homebrew 安装（最推荐）

这是最可靠的方法，即使没有 pkg 文件也能正常工作。

### 步骤：

#### 1. 安装 Homebrew（如果还没有）

在终端中运行：

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

**注意：**
- 需要输入管理员密码
- 安装可能需要 5-10 分钟
- 如果网络较慢，可能需要更长时间

#### 2. 配置 Homebrew（安装后根据提示）

**如果是 Apple Silicon (M1/M2/M3)：**
```bash
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

**如果是 Intel Mac：**
```bash
echo 'eval "$(/usr/local/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/usr/local/bin/brew shellenv)"
```

#### 3. 安装 GitHub CLI

```bash
brew install gh
```

#### 4. 验证安装

```bash
gh --version
```

#### 5. 登录 GitHub

```bash
gh auth login
```

---

## 📦 方法 2：下载 tar.gz 文件手动安装

如果无法使用 Homebrew，可以下载压缩包手动安装。

### 步骤：

#### 1. 访问下载页面

- **GitHub CLI 官网：** https://cli.github.com/
- **或直接访问：** https://github.com/cli/cli/releases/latest

#### 2. 下载 tar.gz 文件

根据你的 Mac 类型下载：
- **Intel Mac：** `gh_*_macOS_amd64.tar.gz`
- **Apple Silicon：** `gh_*_macOS_arm64.tar.gz`

#### 3. 解压和安装

在终端中运行：

```bash
# 进入下载文件夹
cd ~/Downloads

# 解压文件（替换为实际文件名）
tar -xzf gh_*.tar.gz

# 进入解压后的文件夹
cd gh_*/

# 复制到系统目录（需要管理员权限）
sudo cp bin/gh /usr/local/bin/gh
sudo chmod +x /usr/local/bin/gh
```

#### 4. 验证安装

```bash
gh --version
```

---

## 🌐 方法 3：使用 GitHub CLI 官网的安装按钮

### 步骤：

1. **访问官网：** https://cli.github.com/
2. **点击 "Download for macOS" 按钮**
3. **如果按钮可用，会自动下载安装包**
4. **双击下载的文件完成安装**

---

## 🔍 如果所有方法都失败

### 检查网络连接

如果在中国大陆，可能需要：
1. 使用 VPN 或代理
2. 使用国内镜像源（如果有）

### 使用国内镜像（如果可用）

```bash
# 使用清华大学镜像安装 Homebrew（如果可用）
/bin/bash -c "$(curl -fsSL https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/install.sh)"
```

---

## ✅ 安装后验证

安装完成后，运行以下命令验证：

```bash
# 检查版本
gh --version

# 检查是否在 PATH 中
which gh

# 登录 GitHub
gh auth login

# 检查登录状态
gh auth status
```

---

## 🚀 完成后的操作

1. **重启 Cursor**
   - 完全关闭 Cursor
   - 重新打开
   - 错误提示应该消失了

2. **测试 Codespaces 功能**
   - 在 Cursor 中按 `Cmd+Shift+P`
   - 输入 `Codespaces`
   - 应该可以看到相关命令了

---

## 📝 推荐顺序

1. **首选：** 方法 1（Homebrew）- 最可靠，一次安装，以后更新方便
2. **备选：** 方法 2（tar.gz）- 如果无法使用 Homebrew
3. **最后：** 方法 3（官网按钮）- 如果按钮可用

---

## 💡 提示

- **Homebrew 的优势：** 安装后可以轻松更新：`brew upgrade gh`
- **手动安装的优势：** 不需要安装额外的工具
- **如果网络有问题：** 考虑使用代理或等待网络状况改善后再试

---

**建议：优先尝试方法 1（Homebrew），这是最可靠的方法！** 🎯