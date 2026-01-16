# Docker 安装指南

## 问题描述
错误信息显示：`Failed to reopen folder in container`，原因是 Docker 未安装或未运行。

## 解决方案

### 方法一：使用 Homebrew 安装（推荐）

如果您已经安装了 Homebrew，这是最简单的方法：

```bash
brew install --cask docker
```

安装完成后：
1. 打开"应用程序"文件夹
2. 双击 Docker 图标启动 Docker Desktop
3. 等待 Docker 启动完成（菜单栏会显示 Docker 图标）

### 方法二：手动下载安装

1. 访问 Docker Desktop for Mac 官网：
   https://www.docker.com/products/docker-desktop/

2. 下载适用于 Apple Silicon (M1/M2) 或 Intel 芯片的版本

3. 双击下载的 `.dmg` 文件

4. 将 Docker 图标拖拽到"应用程序"文件夹

5. 从"应用程序"启动 Docker Desktop

6. 首次启动需要授权，输入系统密码

### 验证安装

安装完成后，在终端运行：

```bash
docker --version
docker info
```

如果命令成功执行，说明 Docker 已正确安装并运行。

### 常见问题

1. **Docker Desktop 启动慢**
   - 首次启动需要一些时间，请耐心等待
   - 确保系统有足够的内存和磁盘空间

2. **权限问题**
   - 确保 Docker Desktop 有必要的系统权限
   - 在"系统偏好设置" > "安全性与隐私"中检查

3. **网络问题**
   - 如果下载速度慢，可以考虑使用国内镜像源

## 安装后操作

安装并启动 Docker Desktop 后，重新尝试在容器中打开文件夹的操作。
