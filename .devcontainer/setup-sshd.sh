#!/bin/bash
# 不立即退出，允许错误处理
set +e

echo "开始配置 SSHD..."

# 安装 openssh-server（带错误处理）
echo "更新软件包列表..."
sudo apt-get update || {
    echo "警告: apt-get update 失败，继续尝试安装..."
}

echo "安装 openssh-server..."
sudo apt-get install -y openssh-server || {
    echo "错误: 无法安装 openssh-server"
    exit 1
}

# 创建必要的目录
echo "创建 SSHD 运行目录..."
sudo mkdir -p /var/run/sshd || {
    echo "警告: 无法创建 /var/run/sshd，继续..."
}

# 配置 SSH（如果需要）
if [ ! -f /etc/ssh/sshd_config.d/codespace.conf ]; then
    echo "配置 SSH 设置..."
    echo "PermitRootLogin no" | sudo tee /etc/ssh/sshd_config.d/codespace.conf > /dev/null 2>&1
    echo "PasswordAuthentication yes" | sudo tee -a /etc/ssh/sshd_config.d/codespace.conf > /dev/null 2>&1
fi

# 启动 SSH 服务（多种方式尝试）
echo "启动 SSH 服务..."
if command -v systemctl > /dev/null 2>&1; then
    sudo systemctl enable ssh > /dev/null 2>&1
    sudo systemctl start ssh > /dev/null 2>&1 || {
        echo "systemctl 启动失败，尝试其他方式..."
        sudo /usr/sbin/sshd -D &
    }
elif command -v service > /dev/null 2>&1; then
    sudo service ssh start > /dev/null 2>&1 || {
        echo "service 启动失败，尝试直接运行..."
        sudo /usr/sbin/sshd -D &
    }
else
    echo "使用直接方式启动 SSHD..."
    sudo /usr/sbin/sshd -D &
fi

# 验证 SSHD 是否运行
sleep 2
if pgrep -x sshd > /dev/null; then
    echo "✅ SSHD 配置完成并已启动"
else
    echo "⚠️  警告: SSHD 可能未成功启动，但继续容器初始化..."
fi

exit 0
