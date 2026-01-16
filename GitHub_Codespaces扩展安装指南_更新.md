# GitHub Codespaces 扩展安装指南（更新版）

## ⚠️ 重要发现

根据最新信息，**"GitHub Codespaces" 扩展可能已经集成到其他扩展中**，或者扩展名称有所不同。

---

## 🔍 正确的扩展名称

### 方法 1：GitHub Repositories 扩展（推荐）

GitHub Codespaces 功能通常通过 **"GitHub Repositories"** 扩展提供。

**扩展信息：**
- **扩展 ID**: `GitHub.remotehub`
- **扩展名称**: GitHub Repositories
- **发布者**: GitHub

**安装步骤：**
1. 在 Cursor 中按 `Cmd+Shift+X` 打开扩展面板
2. 搜索：`GitHub Repositories` 或 `remotehub`
3. 找到 GitHub 官方的扩展并安装

**或者直接访问：**
https://marketplace.visualstudio.com/items?itemName=GitHub.remotehub

---

### 方法 2：GitHub Pull Requests 扩展

GitHub Pull Requests 扩展也提供 Codespaces 相关功能。

**扩展信息：**
- **扩展 ID**: `GitHub.vscode-pull-request-github`
- **扩展名称**: GitHub Pull Requests and Issues
- **发布者**: GitHub

---

## 🚀 使用 Codespaces 的替代方法

### 方法 1：通过 GitHub 网页直接创建

1. 打开你的 GitHub 仓库
2. 点击绿色的 "Code" 按钮
3. 选择 "Codespaces" 标签
4. 点击 "Create codespace on main"
5. 在浏览器中打开，或选择 "Open in VS Code"

### 方法 2：使用 GitHub CLI

如果你安装了 GitHub CLI，可以通过命令行创建 Codespace：

```bash
# 安装 GitHub CLI（如果还没有）
brew install gh

# 登录 GitHub
gh auth login

# 创建 Codespace
gh codespace create --repo your-username/your-repo

# 连接到 Codespace
gh codespace ssh
```

### 方法 3：通过命令面板

在 Cursor 中：
1. 按 `Cmd+Shift+P` 打开命令面板
2. 输入：`Remote: Connect to Host`
3. 选择 `GitHub Codespaces`（如果已安装相关扩展）

---

## 📦 推荐的扩展组合

为了完整使用 GitHub 和 Codespaces 功能，建议安装：

1. **GitHub Repositories** (`GitHub.remotehub`)
   - 浏览和编辑 GitHub 仓库
   - 支持 Codespaces

2. **GitHub Pull Requests** (`GitHub.vscode-pull-request-github`)
   - Pull Request 和 Issue 管理
   - 代码审查功能

3. **GitHub Authentication** (`GitHub.vscode-authenticator`)
   - GitHub 认证
   - 必需的依赖

---

## 🔧 手动安装扩展

如果通过扩展市场无法安装，可以尝试：

### 通过命令行安装

```bash
# 尝试安装 GitHub Repositories 扩展
cursor --install-extension GitHub.remotehub

# 或者 GitHub Pull Requests 扩展
cursor --install-extension GitHub.vscode-pull-request-github
```

### 下载 .vsix 文件安装

1. 访问扩展市场页面下载 `.vsix` 文件
2. 在 Cursor 中：
   - 按 `Cmd+Shift+P`
   - 输入：`Extensions: Install from VSIX...`
   - 选择下载的 `.vsix` 文件

---

## ✅ 验证安装

安装后，运行以下命令检查：

```bash
cursor --list-extensions | grep -i github
```

应该会看到类似：
```
GitHub.remotehub
GitHub.vscode-pull-request-github
```

---

## 💡 使用 Codespaces 的步骤

1. **确保已安装相关扩展**
   - GitHub Repositories 或 GitHub Pull Requests

2. **登录 GitHub**
   - 扩展会提示你登录 GitHub
   - 或使用命令面板：`GitHub: Sign in`

3. **创建或连接 Codespace**
   - 通过 GitHub 网页创建
   - 或使用命令面板：`Remote: Connect to Host` → `GitHub Codespaces`

---

## 🔗 相关链接

- [GitHub Repositories 扩展](https://marketplace.visualstudio.com/items?itemName=GitHub.remotehub)
- [GitHub Pull Requests 扩展](https://marketplace.visualstudio.com/items?itemName=GitHub.vscode-pull-request-github)
- [GitHub Codespaces 文档](https://docs.github.com/en/codespaces)
- [GitHub CLI 文档](https://cli.github.com/)

---

## 📝 总结

**关键点：**
- "GitHub Codespaces" 作为独立扩展可能不存在
- 功能集成在 "GitHub Repositories" 扩展中
- 也可以通过 GitHub 网页直接使用 Codespaces
- 推荐安装 "GitHub Repositories" 扩展

**下一步：**
1. 尝试搜索并安装 "GitHub Repositories" 扩展
2. 或直接通过 GitHub 网页使用 Codespaces
3. 安装 GitHub CLI 作为命令行替代方案
