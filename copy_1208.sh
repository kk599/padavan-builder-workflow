
#!/bin/sh

# 源目录
SRC="config/PSG1208"

# 目标目录
DEST="padavan-ng/trunk/configs/boards/PHICOMM"

# 检查源目录
if [ ! -d "$SRC" ]; then
    echo "错误：源目录 $SRC 不存在！"
    exit 1
fi

# 创建目标目录
mkdir -p "$DEST" || exit 1

# 复制整个目录
if cp -a "$SRC" "$DEST/"; then
    echo "================================"
    echo "复制成功！"
    echo "目标目录：$DEST/PSG1208"
    echo "================================"

    echo "目录文件列表："
    find "$DEST/PSG1208" -type f | sort
else
    echo "错误：复制失败！"
    exit 1
fi
