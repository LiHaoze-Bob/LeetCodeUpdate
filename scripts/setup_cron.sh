#!/bin/bash
# LeetCode 笔记同步 - Cron 定时任务设置脚本

echo "🔧 设置 LeetCode 笔记每天9点自动同步..."
echo ""

# 获取当前脚本所在目录的绝对路径（脚本在 scripts 目录，项目根目录在上一层）
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && cd .. && pwd )"
PYTHON_SCRIPT="$SCRIPT_DIR/src/leetcode_notes_crawler.py"
LOG_FILE="$SCRIPT_DIR/sync.log"

# 找到 python3 的完整路径
PYTHON_PATH=$(which python3)

echo "📁 项目路径: $SCRIPT_DIR"
echo "🐍 Python 路径: $PYTHON_PATH"
echo "📝 日志文件: $LOG_FILE"
echo ""

# 创建 cron 任务（每天早上9点执行）
CRON_JOB="0 9 * * * cd $SCRIPT_DIR && $PYTHON_PATH $PYTHON_SCRIPT >> $LOG_FILE 2>&1"

# 检查是否已存在相同的任务
if crontab -l 2>/dev/null | grep -q "$PYTHON_SCRIPT"; then
    echo "⚠️  检测到已存在的定时任务"
    echo ""
    echo "当前的 cron 任务："
    crontab -l | grep "$PYTHON_SCRIPT"
    echo ""
    read -p "是否要删除旧任务并重新创建？(y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        # 删除旧任务
        crontab -l | grep -v "$PYTHON_SCRIPT" | crontab -
        echo "✅ 已删除旧任务"
    else
        echo "❌ 取消操作"
        exit 0
    fi
fi

# 添加新的 cron 任务
(crontab -l 2>/dev/null; echo "$CRON_JOB") | crontab -

echo ""
echo "✅ 定时任务设置成功！"
echo ""
echo "📋 任务详情："
echo "   - 执行时间: 每天早上 9:00"
echo "   - 执行脚本: $PYTHON_SCRIPT"
echo "   - 日志文件: $LOG_FILE"
echo ""
echo "🔍 查看所有 cron 任务:"
echo "   crontab -l"
echo ""
echo "📝 查看同步日志:"
echo "   tail -f $LOG_FILE"
echo ""
echo "🗑️  删除定时任务:"
echo "   crontab -e  # 然后删除对应行"
echo ""
echo "⚠️  注意事项："
echo "   1. 确保电脑在每天9点是开机状态"
echo "   2. 如果 Cookie 过期，需要手动更新 .env 文件"
echo "   3. 可以通过日志文件检查同步是否成功"
echo ""
