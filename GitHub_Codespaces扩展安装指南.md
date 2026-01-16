# GitHub Codespaces 扩展安装指南

## 📦 什么是 GitHub Codespaces？

GitHub Codespaces 是 GitHub 提供的云端集成开发环境（IDE），允许你：
- 在浏览器或编辑器中直接创建和管理开发环境
- 与 GitHub 仓库深度集成
- 无需本地配置，即可获得完整的开发环境

---

## 🔧 在 Cursor 中安装扩展

### ⚠️ 重要提示

**"GitHub Codespaces" 作为独立扩展可能不存在**。Codespaces 功能通常集成在以下扩展中：

### 方法 1：安装 GitHub Repositories 扩展（推荐）

这是提供 Codespaces 功能的主要扩展。

1. **打开扩展面板**
   - 按 `Cmd+Shift+X` (Mac) 或 `Ctrl+Shift+X` (Windows/Linux)
   - 或点击左侧活动栏的扩展图标

2. **搜索扩展**
   - 在搜索框中输入：`GitHub Repositories` 或 `remotehub`
   - 找到由 **GitHub** 官方发布的扩展
   - **扩展 ID**: `GitHub.remotehub`

3. **安装扩展**
   - 点击 "Install" 按钮
   - 等待下载和安装完成

**或者直接访问扩展页面：**
https://marketplace.visualstudio.com/items?itemName=GitHub.remotehub

### 方法 2：通过命令行安装

如果你有 `code` 命令（VS Code CLI），可以运行：

```bash
code --install-extension GitHub.codespaces
```

---

## 🚀 使用方法

### 1. 从 GitHub 仓库创建 Codespace

**在 GitHub 网页端：**
1. 打开你的 GitHub 仓库
2. 点击绿色的 "Code" 按钮
3. 选择 "Codespaces" 标签
4. 点击 "Create codespace on main"
5. 等待容器初始化完成
6. 在浏览器中打开，或点击 "Open in VS Code"

**在 Cursor 中连接：**
1. 按 `Cmd+Shift+P` (Mac) 或 `Ctrl+Shift+P` (Windows/Linux)
2. 输入：`Codespaces: Connect to Codespace`
3. 选择你要连接的 Codespace

### 2. 在 Cursor 中直接创建 Codespace

1. 打开命令面板 (`Cmd+Shift+P`)
2. 输入：`Codespaces: Create New Codespace`
3. 选择仓库和分支
4. 等待创建完成

### 3. 管理 Codespaces

**查看所有 Codespaces：**
- 命令面板 → `Codespaces: List Codespaces`

**停止 Codespace：**
- 命令面板 → `Codespaces: Stop Current Codespace`

**删除 Codespace：**
- 命令面板 → `Codespaces: Delete Codespace`

---

## ⚙️ 扩展功能

GitHub Codespaces 扩展提供以下功能：

1. **远程容器配置**
   - 自动配置开发环境
   - 支持 Docker 容器

2. **终端桥接**
   - 在本地终端中访问 Codespace 终端
   - 无缝的命令行体验

3. **资源状态同步**
   - 实时同步文件更改
   - 自动保存和同步

4. **端口转发**
   - 自动转发应用端口
   - 方便本地访问远程服务

---

## 📝 配置文件

### `.devcontainer/devcontainer.json`

你可以在仓库中创建 `.devcontainer/devcontainer.json` 来自定义 Codespace 环境：

```json
{
  "image": "mcr.microsoft.com/devcontainers/python:3.11",
  "features": {
    "ghcr.io/devcontainers/features/node:1": {
      "version": "20"
    }
  },
  "customizations": {
    "vscode": {
      "extensions": [
        "ms-python.python",
        "ms-python.vscode-pylance"
      ]
    }
  },
  "postCreateCommand": "pip install -r requirements.txt"
}
```

---

## 💡 使用场景

### 适合使用 Codespaces 的情况：

1. **快速开始新项目**
   - 无需本地环境配置
   - 立即开始编码

2. **团队协作**
   - 统一开发环境
   - 避免"在我机器上能跑"的问题

3. **演示和教学**
   - 快速分享开发环境
   - 学生可以直接使用

4. **资源密集型项目**
   - 使用云端资源
   - 不占用本地资源

---

## 🔐 认证设置

首次使用时，需要：

1. **登录 GitHub**
   - 扩展会自动提示登录
   - 或使用命令面板：`Codespaces: Sign in`

2. **授权访问**
   - 允许 Cursor 访问 GitHub
   - 授予 Codespaces 权限

---

## 📊 费用说明

GitHub Codespaces 提供：
- **免费额度**：每月 60 小时（2 核机器）
- **付费计划**：按使用量计费
- **学生包**：可能有额外优惠

---

## 🛠️ 故障排除

### 无法连接到 Codespace

1. 检查网络连接
2. 确认 GitHub 认证状态
3. 尝试重新登录：`Codespaces: Sign in`

### 扩展未显示

1. 重启 Cursor
2. 检查扩展是否已启用
3. 更新 Cursor 到最新版本

### 性能问题

1. 选择更小的机器类型
2. 关闭不需要的扩展
3. 检查 Codespace 资源使用情况

---

## 🔗 相关资源

- [GitHub Codespaces 文档](https://docs.github.com/en/codespaces)
- [Codespaces 定价](https://github.com/pricing)
- [Dev Containers 规范](https://containers.dev/)

---

## ✅ 快速检查清单

- [ ] 已安装 GitHub Codespaces 扩展
- [ ] 已登录 GitHub 账户
- [ ] 已授权 Codespaces 权限
- [ ] 了解如何创建和连接 Codespace
- [ ] 知道如何管理 Codespaces

---

**安装完成后，你就可以开始使用 GitHub Codespaces 了！** 🎉
