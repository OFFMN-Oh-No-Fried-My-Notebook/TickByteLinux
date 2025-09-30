#!/bin/bash

# Debian Live 构建脚本
# 需要预先安装 live-build 包: sudo apt install live-build

set -e  # 出现任何错误时退出脚本

# 检查是否以 root 权限运行
if [ "$(id -u)" -ne 0 ]; then
    echo "此脚本需要 root 权限，请使用 sudo 运行"
    exit 1
fi

# 清理之前的构建
echo "正在清理之前的构建..."
lb clean --purge

# 配置 Live 系统
echo "正在配置 Live 系统..."
lb config \
    --architecture amd64 \
    --distribution bookworm \
    --archive-areas "main contrib non-free non-free-firmware" \
    --debian-installer live \
    --debian-installer-distribution bookworm \
    --debian-installer-gui true \
    --bootappend-live "boot=live components persistence" \
    --iso-volume "Debian_Live" \
    --security true \
    --updates true

# 构建 Live 系统镜像
echo "开始构建 Live 系统镜像 (这可能需要一些时间)..."
lb build

# 检查构建是否成功
if [ $? -eq 0 ] && [ -f "live-image-amd64.hybrid.iso" ]; then
    echo "构建成功完成!"
    echo "生成的镜像: $(pwd)/live-image-amd64.hybrid.iso"
    echo "文件大小: $(du -h live-image-amd64.hybrid.iso | cut -f1)"
else
    echo "构建失败!"
    exit 1
fi
