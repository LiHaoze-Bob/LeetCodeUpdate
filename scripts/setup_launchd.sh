#!/bin/bash
# LeetCode 笔记同步 - launchd 定时任务设置脚本

echo "🔧 使用 launchd 设置 LeetCode 笔记每天9点自动同步..."
echo ""

# 获取当前用户
CURRENT_USER=$(whoami)

# 获取项目路径（脚本在 scripts 目录，项目根目录在上一层）
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && cd .. && pwd )"
PYTHON_SCRIPT="$SCRIPT_DIR/src/leetcode_notes_crawler.py"
LOG_FILE="$SCRIPT_DIR/sync.log"
ERROR_LOG="$SCRIPT_DIR/sync_error.log"

# 找到 python3 的完整路径
PYTHON_PATH=$(which python3)

# launchd plist 文件路径
PLIST_NAME="com.leetcode.notesync"
PLIST_FILE="$HOME/Library/LaunchAgents/${PLIST_NAME}.plist"

echo "👤 当前用户: $CURRENT_USER"
echo "📁 项目路径: $SCRIPT_DIR"
echo "🐍 Python 路径: $PYTHON_PATH"
echo "📝 配置文件: $PLIST_FILE"
echo "📋 日志文件: $LOG_FILE"
echo ""

# 创建 LaunchAgents 目录（如果不存在）
mkdir -p "$HOME/Library/LaunchAgents"

# 检查是否已存在
if [ -f "$PLIST_FILE" ]; then
    echo "⚠️  检测到已存在的配置文件"
    echo ""
    read -p "是否要覆盖现有配置？(y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "❌ 取消操作"
        exit 0
    fi
    # 卸载旧任务
    launchctl unload "$PLIST_FILE" 2>/dev/null
    echo "✅ 已卸载旧任务"
fi

# 创建 plist 文件
cat > "$PLIST_FILE" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>${PLIST_NAME}</string>
    
    <key>ProgramArguments</key>
    <array>
        <string>${PYTHON_PATH}</string>
        <string>${PYTHON_SCRIPT}</string>
    </array>
    
    <key>WorkingDirectory</key>
    <string>${SCRIPT_DIR}</string>
    
    <key>StandardOutPath</key>
    <string>${LOG_FILE}</string>
    
    <key>StandardErrorPath</key>
    <string>${ERROR_LOG}</string>
    
    <key>StartCalendarInterval</key>
    <dict>
        <key>Hour</key>
        <integer>9</integer>
        <key>Minute</key>
        <integer>0</integer>
    </dict>
    
    <key>RunAtLoad</key>
    <false/>
</dict>
</plist>
EOF

echo "✅ 配置文件创建成功"
echo ""

# 加载任务
launchctl load "$PLIST_FILE"

if [ $? -eq 0 ]; then
    echo "✅ 定时任务设置成功！"
    echo ""
    echo "📋 任务详情："
    echo "   - 任务名称: ${PLIST_NAME}"
    echo "   - 执行时间: 每天早上 9:00"
    echo "   - 执行脚本: $PYTHON_SCRIPT"
    echo "   - 标准日志: $LOG_FILE"
    echo "   - 错误日志: $ERROR_LOG"
    echo ""
    echo "🔍 管理命令："
    echo "   # 查看任务状态"
    echo "   launchctl list | grep ${PLIST_NAME}"
    echo ""
    echo "   # 查看日志"
    echo "   tail -f $LOG_FILE"
    echo ""
    echo "   # 立即测试运行（不等到9点）"
    echo "   launchctl start ${PLIST_NAME}"
    echo ""
    echo "   # 停止任务"
    echo "   launchctl unload $PLIST_FILE"
    echo ""
    echo "   # 重新启动任务"
    echo "   launchctl unload $PLIST_FILE && launchctl load $PLIST_FILE"
    echo ""
    echo "   # 删除任务"
    echo "   launchctl unload $PLIST_FILE && rm $PLIST_FILE"
    echo ""
    echo "⚠️  注意事项："
    echo "   1. launchd 任务会在系统启动后自动运行"
    echo "   2. 即使电脑休眠，唤醒后也会执行错过的任务"
    echo "   3. 如果 Cookie 过期，需要手动更新 .env 文件"
    echo ""
else
    echo "❌ 任务加载失败，请检查配置"
    exit 1
fi
