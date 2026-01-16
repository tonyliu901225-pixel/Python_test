# 📚 GitHub CLI 和 Codespaces 使用指南

## 📋 目录

1. [GitHub CLI 基础使用](#github-cli-基础使用)
2. [在 Cursor 中使用 Codespaces](#在-cursor-中使用-codespaces)
3. [创建和管理 Codespaces](#创建和管理-codespaces)
4. [常用命令速查](#常用命令速查)
5. [实际使用场景](#实际使用场景)

---

## 🚀 GitHub CLI 基础使用

### 1. 基本命令

#### 检查状态
```bash
# 检查版本
gh --version

# 检查登录状态
gh auth status

# 查看帮助
gh --help
```

#### 认证管理
```bash
# 登录 GitHub
gh auth login

# 登出
gh auth logout

# 刷新 Token
gh auth refresh
```

---

## 💻 在 Cursor 中使用 Codespaces

### 方法 1：通过命令面板（推荐）

1. **打开命令面板**
   - 按 `Cmd+Shift+P` (Mac) 或 `Ctrl+Shift+P` (Windows/Linux)

2. **搜索 Codespaces 命令**
   - 输入：`Codespaces`
   - 会显示以下选项：
     - `Codespaces: Connect to Codespace` - 连接到现有 Codespace
     - `Codespaces: Create New Codespace` - 创建新 Codespace
     - `Codespaces: List Codespaces` - 列出所有 Codespaces
     - `Codespaces: Stop Current Codespace` - 停止当前 Codespace
     - `Codespaces: Delete Codespace` - 删除 Codespace

3. **选择操作**
   - 选择要执行的操作
   - 按照提示完成

### 方法 2：通过 GitHub 网页创建

1. **打开 GitHub 仓库**
   - 访问你的 GitHub 仓库页面

2. **创建 Codespace**
   - 点击绿色的 "Code" 按钮
   - 选择 "Codespaces" 标签
   - 点击 "Create codespace on main"（或选择其他分支）

3. **在 Cursor 中连接**
   - 创建完成后，在 Cursor 中：
     - `Cmd+Shift+P` → `Codespaces: Connect to Codespace`
     - 选择刚创建的 Codespace

---

## 🛠️ 创建和管理 Codespaces

### 使用 GitHub CLI 创建 Codespace

#### 基本创建
```bash
# 为当前仓库创建 Codespace
gh codespace create

# 为指定仓库创建
gh codespace create --repo owner/repo-name

# 指定分支创建
gh codespace create --repo owner/repo-name --branch branch-name
```

#### 高级选项
```bash
# 指定机器类型
gh codespace create --repo owner/repo-name --machine basicLinux32gb

# 指定显示名称
gh codespace create --repo owner/repo-name --display-name "我的开发环境"

# 指定地理位置
gh codespace create --repo owner/repo-name --region EastUS
```

### 列出 Codespaces

```bash
# 列出所有 Codespaces
gh codespace list

# 列出特定仓库的 Codespaces
gh codespace list --repo owner/repo-name

# 以 JSON 格式输出
gh codespace list --json name,state,gitStatus
```

### 连接到 Codespace

#### 方法 1：SSH 连接
```bash
# 连接到 Codespace（通过 SSH）
gh codespace ssh

# 连接到特定的 Codespace
gh codespace ssh -c codespace-name
```

#### 方法 2：在 Cursor 中连接
1. `Cmd+Shift+P`
2. `Codespaces: Connect to Codespace`
3. 选择要连接的 Codespace

### 启动和停止 Codespace

```bash
# 启动 Codespace
gh codespace start -c codespace-name

# 停止 Codespace
gh codespace stop -c codespace-name

# 重启 Codespace
gh codespace restart -c codespace-name
```

### 删除 Codespace

```bash
# 删除 Codespace
gh codespace delete -c codespace-name

# 删除所有停止的 Codespaces
gh codespace delete --all --state Shutdown
```

---

## 📝 常用命令速查

### GitHub CLI 常用命令

```bash
# ========== 认证 ==========
gh auth login              # 登录
gh auth status             # 查看登录状态
gh auth logout             # 登出

# ========== Codespaces ==========
gh codespace list          # 列出所有 Codespaces
gh codespace create        # 创建 Codespace
gh codespace ssh           # SSH 连接到 Codespace
gh codespace start         # 启动 Codespace
gh codespace stop          # 停止 Codespace
gh codespace delete        # 删除 Codespace

# ========== 仓库操作 ==========
gh repo list               # 列出仓库
gh repo clone owner/repo    # 克隆仓库
gh repo view owner/repo     # 查看仓库信息
gh repo create name         # 创建新仓库

# ========== Issues ==========
gh issue list              # 列出 Issues
gh issue create            # 创建 Issue
gh issue view number       # 查看 Issue

# ========== Pull Requests ==========
gh pr list                 # 列出 PRs
gh pr create               # 创建 PR
gh pr view number          # 查看 PR
gh pr checkout number      # 检出 PR

# ========== Gists ==========
gh gist list              # 列出 Gists
gh gist create file.txt   # 创建 Gist
```

### Cursor 中的快捷键

| 操作 | 快捷键 (Mac) | 快捷键 (Windows/Linux) |
|------|-------------|----------------------|
| 打开命令面板 | `Cmd+Shift+P` | `Ctrl+Shift+P` |
| 打开扩展面板 | `Cmd+Shift+X` | `Ctrl+Shift+X` |
| 打开终端 | `Ctrl+`` | `Ctrl+`` |

---

## 🎯 实际使用场景

### 场景 1：快速开始新项目

```bash
# 1. 创建新仓库
gh repo create my-project --public

# 2. 克隆到本地
gh repo clone your-username/my-project

# 3. 进入项目目录
cd my-project

# 4. 创建 Codespace
gh codespace create

# 5. 在 Cursor 中连接
# Cmd+Shift+P → Codespaces: Connect to Codespace
```

### 场景 2：在 Codespace 中开发

1. **连接到 Codespace**
   - 在 Cursor 中：`Cmd+Shift+P` → `Codespaces: Connect to Codespace`

2. **在 Codespace 中工作**
   - 编辑文件
   - 运行命令
   - 安装依赖
   - 测试代码

3. **提交更改**
   ```bash
   git add .
   git commit -m "更新代码"
   git push
   ```

4. **停止 Codespace**（节省资源）
   - `Cmd+Shift+P` → `Codespaces: Stop Current Codespace`
   - 或使用命令：`gh codespace stop -c codespace-name`

### 场景 3：团队协作

```bash
# 1. 查看团队的 Codespaces
gh codespace list --repo team/repo-name

# 2. 连接到团队的 Codespace（如果有权限）
gh codespace ssh -c codespace-name

# 3. 在 Cursor 中协作开发
# 所有更改会自动同步
```

### 场景 4：调试和测试

```bash
# 1. 创建测试环境
gh codespace create --repo owner/repo --branch feature-branch

# 2. 在 Codespace 中运行测试
# 连接到 Codespace 后：
npm test
# 或
python -m pytest

# 3. 测试完成后删除
gh codespace delete -c codespace-name
```

---

## 🔧 高级功能

### 端口转发

在 Codespace 中运行的服务会自动转发端口：

```bash
# 在 Codespace 中运行服务
python -m http.server 8000

# 在本地浏览器访问
# Cursor 会自动显示端口转发通知
# 点击即可在浏览器中打开
```

### 同步文件

- **自动同步**：在 Codespace 中的文件更改会自动保存
- **手动同步**：使用 Git 命令同步

```bash
# 在 Codespace 中
git add .
git commit -m "更改"
git push
```

### 使用配置文件

创建 `.devcontainer/devcontainer.json` 来自定义 Codespace 环境：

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

## 💡 实用技巧

### 1. 快速切换 Codespaces

```bash
# 列出所有 Codespaces
gh codespace list

# 快速连接到最近的 Codespace
gh codespace ssh
```

### 2. 管理多个 Codespaces

```bash
# 查看所有 Codespaces 的状态
gh codespace list --json name,state,gitStatus

# 停止所有 Codespaces（节省费用）
gh codespace list --json name | jq -r '.[].name' | xargs -I {} gh codespace stop -c {}
```

### 3. 在 Codespace 中使用终端

- 在 Cursor 中按 `` Ctrl+` `` 打开终端
- 终端会自动连接到 Codespace
- 可以直接运行命令

### 4. 安装扩展

在 Codespace 中，可以安装 Cursor/VS Code 扩展：
- `Cmd+Shift+X` 打开扩展面板
- 搜索并安装需要的扩展
- 扩展会在 Codespace 中可用

---

## ⚠️ 注意事项

### 费用管理

- **免费额度**：每月 60 小时（2 核机器）
- **超出后**：按使用量计费
- **建议**：不使用时停止 Codespaces

```bash
# 停止不使用的 Codespaces
gh codespace stop -c codespace-name
```

### 数据持久化

- **代码**：保存在 GitHub 仓库中
- **配置文件**：保存在 Codespace 中
- **建议**：重要配置提交到仓库

### 网络和性能

- **网络**：Codespace 在云端，网络可能影响速度
- **性能**：取决于选择的机器类型
- **建议**：根据需求选择合适的机器类型

---

## 🆘 常见问题

### Q1: 无法连接到 Codespace？

**解决方案：**
1. 检查网络连接
2. 确认 Codespace 状态：`gh codespace list`
3. 尝试重启 Codespace：`gh codespace restart -c codespace-name`

### Q2: Codespace 运行缓慢？

**解决方案：**
1. 检查机器类型：可能需要更大的机器
2. 停止其他 Codespaces
3. 重启 Codespace

### Q3: 如何备份 Codespace 中的数据？

**解决方案：**
1. 使用 Git 提交重要文件
2. 导出配置文件
3. 使用 `.devcontainer` 配置环境

### Q4: 忘记 Codespace 名称？

**解决方案：**
```bash
# 列出所有 Codespaces
gh codespace list
```

---

## 📚 相关资源

- **GitHub CLI 文档：** https://cli.github.com/manual/
- **Codespaces 文档：** https://docs.github.com/en/codespaces
- **Cursor 文档：** https://cursor.sh/docs
- **Dev Containers：** https://containers.dev/

---

## ✅ 快速开始检查清单

- [ ] GitHub CLI 已安装：`gh --version`
- [ ] 已登录 GitHub：`gh auth status`
- [ ] Cursor Codespaces 扩展已安装
- [ ] 知道如何创建 Codespace
- [ ] 知道如何在 Cursor 中连接
- [ ] 了解基本命令

---

**现在就开始使用 GitHub CLI 和 Codespaces 吧！** 🚀