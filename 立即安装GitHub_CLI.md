# 🚀 立即安装 GitHub CLI - 快速指南

## 📋 当前状态

✅ **已为你打开下载页面**

浏览器应该已经打开了 GitHub CLI 的下载页面。

---

## 🎯 快速安装步骤（3 步完成）

### 步骤 1：下载安装包

在浏览器中：
1. 找到 **macOS amd64** 版本的 `.pkg` 文件
2. 文件名类似：`gh_x.x.x_macOS_amd64.pkg`
3. 点击下载

### 步骤 2：安装

1. 打开下载文件夹（通常在 `~/Downloads`）
2. 双击下载的 `.pkg` 文件
3. 按照安装向导完成安装
   - 可能需要输入管理员密码
   - 点击"继续"、"安装"等按钮

### 步骤 3：验证和配置

打开**新的终端窗口**，运行：

```bash
# 验证安装
gh --version

# 登录 GitHub
gh auth login
```

按照提示完成 GitHub 登录。

---

## ✅ 完成后的操作

1. **重启 Cursor**
   - 完全关闭 Cursor
   - 重新打开
   - 错误提示应该消失了！

2. **测试 Codespaces 功能**
   - 在 Cursor 中按 `Cmd+Shift+P`
   - 输入 `Codespaces`
   - 应该可以看到相关命令了

---

## 🔍 如果遇到问题

### 问题：下载页面没有打开

手动访问：
- https://github.com/cli/cli/releases/latest
- 下载 `gh_*_macOS_amd64.pkg` 文件

### 问题：安装后仍然提示未安装

1. **重启终端**：关闭并重新打开终端窗口
2. **检查 PATH**：运行 `echo $PATH`，确保包含 `/usr/local/bin`
3. **验证安装**：运行 `which gh` 查看安装路径

### 问题：无法登录 GitHub

```bash
# 检查登录状态
gh auth status

# 重新登录
gh auth login

# 如果还有问题，尝试登出后重新登录
gh auth logout
gh auth login
```

---

## 📝 安装后验证清单

- [ ] `gh --version` 可以显示版本号
- [ ] `gh auth login` 可以成功登录
- [ ] `gh auth status` 显示已登录
- [ ] 重启 Cursor 后错误提示消失
- [ ] 可以在 Cursor 中使用 Codespaces 功能

---

## 🎉 完成！

安装完成后，你就可以：
- ✅ 在 Cursor 中使用 Codespaces
- ✅ 通过命令行管理 GitHub
- ✅ 创建和管理 Codespaces

**现在就去下载并安装吧！** 🚀