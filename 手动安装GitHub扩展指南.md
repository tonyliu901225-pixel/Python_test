# 🔧 GitHub Codespaces 扩展手动安装指南

## 📋 当前状态

通过命令行尝试安装 GitHub 扩展失败，因为 Cursor 的扩展市场可能与 VS Code 不完全兼容。

**建议：通过 Cursor 图形界面手动安装**

---

## 🎯 方法 1：在 Cursor 中通过扩展面板安装（最推荐）

### 步骤：

1. **打开扩展面板**
   - 按 `Cmd+Shift+X` (Mac) 或 `Ctrl+Shift+X` (Windows/Linux)
   - 或点击左侧活动栏的扩展图标（📦）

2. **搜索扩展**
   - 在搜索框中尝试以下关键词：
     - `GitHub`
     - `GitHub Repositories`
     - `GitHub Pull Requests`
     - `Codespaces`
     - `remotehub`

3. **查找并安装**
   - 查找由 **GitHub** 官方发布的扩展
   - 注意扩展的发布者必须是 "GitHub"
   - 点击 "Install" 按钮

4. **推荐的扩展组合**
   - ✅ **GitHub Repositories** - 提供 Codespaces 和仓库浏览功能
   - ✅ **GitHub Pull Requests** - 提供 PR 和 Issue 管理功能
   - ✅ **GitHub Copilot** (可选) - AI 编程助手

---

## 🌐 方法 2：通过浏览器访问扩展市场

### 步骤：

1. **打开 VS Code 扩展市场网页**
   - 访问：https://marketplace.visualstudio.com/
   
2. **搜索扩展**
   - 在搜索框输入：`GitHub Repositories`
   - 或直接访问：
     - https://marketplace.visualstudio.com/items?itemName=GitHub.remotehub
     - https://marketplace.visualstudio.com/items?itemName=GitHub.vscode-pull-request-github

3. **安装到 Cursor**
   - 点击绿色的 "Install" 按钮
   - 如果浏览器提示，选择 "Open in Cursor" 或 "Open in VS Code"
   - 如果无法直接安装，可能需要下载 `.vsix` 文件手动安装

---

## 📦 方法 3：下载 .vsix 文件手动安装

### 步骤：

1. **下载 .vsix 文件**
   - 访问扩展页面
   - 点击 "Download Extension" 或右键点击 "Install" 按钮
   - 保存 `.vsix` 文件到本地

2. **在 Cursor 中安装**
   - 打开命令面板：`Cmd+Shift+P` (Mac) 或 `Ctrl+Shift+P` (Windows/Linux)
   - 输入：`Extensions: Install from VSIX...`
   - 选择下载的 `.vsix` 文件
   - 等待安装完成

---

## 🚀 方法 4：使用 Codespaces（无需扩展）

**最简单的方法 - 不需要安装任何扩展！**

### 步骤：

1. **在 GitHub 网页创建 Codespace**
   - 打开你的 GitHub 仓库
   - 点击绿色的 "Code" 按钮
   - 选择 "Codespaces" 标签
   - 点击 "Create codespace on main"
   - 等待创建完成（通常需要 1-2 分钟）

2. **连接到 Cursor**
   - 创建完成后，点击 "Open in VS Code" 或 "Open in ..."
   - 选择 "Open in Cursor"（如果可用）
   - 或使用命令：`gh codespace ssh`（需要 GitHub CLI）

3. **在浏览器中使用**
   - 直接在浏览器中打开和使用 Codespace
   - 无需本地安装任何扩展

---

## 💻 方法 5：使用 GitHub CLI（命令行方式）

### 安装 GitHub CLI：

```bash
# macOS
brew install gh

# 或通过官方安装脚本
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
```

### 使用 GitHub CLI 创建和管理 Codespaces：

```bash
# 登录 GitHub
gh auth login

# 创建 Codespace
gh codespace create --repo owner/repo-name

# 列出所有 Codespaces
gh codespace list

# 连接到 Codespace
gh codespace ssh

# 打开 Codespace 在浏览器中
gh codespace view --web
```

---

## ✅ 验证安装

安装完成后，验证扩展是否成功安装：

### 在 Cursor 中检查：

1. 打开扩展面板 (`Cmd+Shift+X`)
2. 在 "已安装" 标签中搜索 `GitHub`
3. 确认扩展已安装并启用

### 通过命令行检查：

```bash
cursor --list-extensions | grep -i github
```

应该会显示类似：
```
GitHub.remotehub
GitHub.vscode-pull-request-github
```

---

## 🎯 使用 Codespaces 的步骤

### 安装扩展后：

1. **登录 GitHub**
   - 打开命令面板：`Cmd+Shift+P`
   - 输入：`GitHub: Sign in`
   - 按照提示登录你的 GitHub 账户

2. **创建 Codespace**
   - 方法 A：通过命令面板
     - `Cmd+Shift+P` → 输入 `Codespaces: Create New Codespace`
     - 选择仓库和分支
   
   - 方法 B：通过 GitHub 网页
     - 打开仓库 → Code 按钮 → Codespaces 标签 → Create codespace

3. **连接到 Codespace**
   - 命令面板 → `Remote: Connect to Host` → `GitHub Codespaces`
   - 选择要连接的 Codespace

---

## 🔗 有用的链接

- [GitHub Codespaces 官方文档](https://docs.github.com/en/codespaces)
- [VS Code 扩展市场](https://marketplace.visualstudio.com/)
- [GitHub CLI 文档](https://cli.github.com/)
- [GitHub Repositories 扩展](https://marketplace.visualstudio.com/items?itemName=GitHub.remotehub)

---

## ⚠️ 常见问题

### Q: Cursor 不支持某些 VS Code 扩展怎么办？
A: 这是正常的。Cursor 有自己的扩展生态系统，可能不完全兼容所有 VS Code 扩展。尝试：
- 在 Cursor 扩展市场中搜索替代扩展
- 使用浏览器直接使用 Codespaces（无需扩展）
- 使用 GitHub CLI 管理 Codespaces

### Q: 无法找到 GitHub 扩展？
A: 尝试：
1. 确保 Cursor 是最新版本
2. 重启 Cursor
3. 检查网络连接
4. 尝试搜索不同的关键词

### Q: 安装扩展后仍然无法使用 Codespaces？
A: 检查：
1. 扩展是否已启用
2. 是否已登录 GitHub 账户
3. 账户是否有 Codespaces 权限（可能需要付费计划或教育优惠）

---

## 📝 快速参考

| 方法 | 难度 | 推荐度 | 说明 |
|------|------|--------|------|
| 扩展面板安装 | ⭐ 简单 | ⭐⭐⭐⭐⭐ | 最直接的方法 |
| 浏览器访问 | ⭐⭐ 中等 | ⭐⭐⭐⭐ | 适合精确查找扩展 |
| .vsix 手动安装 | ⭐⭐⭐ 较难 | ⭐⭐⭐ | 适用于无法直接安装的情况 |
| 网页使用 Codespaces | ⭐ 简单 | ⭐⭐⭐⭐⭐ | 无需扩展，最快速 |
| GitHub CLI | ⭐⭐ 中等 | ⭐⭐⭐⭐ | 命令行用户首选 |

---

**建议：首先尝试方法 1（扩展面板），如果不行，使用方法 4（网页 Codespaces）是最快的解决方案！** 🚀