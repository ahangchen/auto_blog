#!/bin/bash

# 占位符图片生成脚本
# 使用 ImageMagick 生成简单的占位符图片

# 检查 ImageMagick 是否安装
if ! command -v convert &> /dev/null; then
    echo "Error: ImageMagick 未安装"
    echo "请先安装 ImageMagick："
    echo "  Ubuntu: sudo apt-get install imagemagick"
    echo "  macOS: brew install imagemagick"
    exit 1
fi

# 颜色定义
BLUE="#3498db"
QQ_BLUE="#12B7F5"
GREEN="#2ecc71"

# 创建图片的函数
create_placeholder() {
    local name=$1
    local text=$2
    local color=$3
    local width=${4:-800}
    local height=${5:-450}

    convert -size ${width}x${height} xc:$color \
            -gravity center \
            -pointsize 24 \
            -fill white \
            -annotate 0 "$text" \
            -pointsize 12 \
            -fill "rgba(255,255,255,0.7)" \
            -annotate +0+40 "${width}x${height}" \
            "images/${name}"

    echo "✓ 创建: images/${name}"
}

echo "开始生成占位符图片..."
echo

# QQ 开放平台相关（关键截图）
create_placeholder "qq-open-platform.png" "QQ 开放平台界面" $QQ_BLUE 1000 600
create_placeholder "create-qq-bot.png" "创建 QQ Bot 页面" $QQ_BLUE
create_placeholder "get-appid-secret.png" "获取 AppID 和 AppSecret" $QQ_BLUE

# 测试截图
create_placeholder "qqbot-test.png" "QQ Bot 测试成功截图" $GREEN

echo
echo "完成！关键占位符图片已生成到 images/ 目录"
echo "请将这些占位图替换为真实的截图"
