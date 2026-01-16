# Docker 安装指南（适用于 macOS 12 及更早版本）

## 问题说明
您的系统是 macOS 12 (Monterey)，最新版本的 Docker Desktop 需要 macOS 13 (Sonoma) 或更高版本。

## 解决方案

### 方法一：下载兼容版本的 Docker Desktop（推荐）

1. **访问 Docker 历史版本页面**
   - 访问：https://docs.docker.com/desktop/release-notes/
   - 或者直接下载兼容 macOS 12 的版本

2. **下载 Docker Desktop 4.25.x 或更早版本**
   - 这些版本支持 macOS 12 Monterey
   - 推荐下载：Docker Desktop 4.25.2 或 4.24.x

3. **安装步骤**
   ```bash
   # 下载后，双击 .dmg 文件
   # 将 Docker 拖拽到"应用程序"文件夹
   # 从"应用程序"启动 Docker Desktop
   ```

### 方法二：使用 Docker 官方下载页面

1. 访问：https://www.docker.com/products/docker-desktop/
2. 点击"Download for Mac"
3. 如果自动下载的版本不兼容，可以：
   - 查看系统要求
   - 联系 Docker 支持获取旧版本链接

### 方法三：使用命令行下载特定版本

```bash
# 下载 Docker Desktop 4.25.2（兼容 macOS 12）
curl -L -o ~/Downloads/Docker.dmg \
  "https://desktop.docker.com/mac/main/arm64/Docker.dmg" \
  # 或 Intel 版本：
  # "https://desktop.docker.com/mac/main/amd64/Docker.dmg"
```

### 验证安装

安装并启动 Docker Desktop 后：

```bash
docker --version
docker info
```

### 注意事项

1. **系统兼容性**
   - macOS 12 需要 Docker Desktop 4.25.x 或更早版本
   - 确保下载的版本与您的系统架构匹配（Apple Silicon 或 Intel）

2. **功能限制**
   - 旧版本可能缺少一些新功能
   - 但基本功能完全可用

3. **安全性**
   - 建议定期检查 Docker 的安全更新
   - 如果可能，考虑升级 macOS 系统

## 快速安装命令

如果您想尝试自动下载，可以运行：

```bash
# 检查系统架构
arch

# 如果是 Apple Silicon (arm64)
curl -L -o ~/Downloads/Docker.dmg \
  "https://desktop.docker.com/mac/main/arm64/Docker.dmg"

# 如果是 Intel (amd64)
curl -L -o ~/Downloads/Docker.dmg \
  "https://desktop.docker.com/mac/main/amd64/Docker.dmg"

# 然后打开下载的文件
open ~/Downloads/Docker.dmg
```
