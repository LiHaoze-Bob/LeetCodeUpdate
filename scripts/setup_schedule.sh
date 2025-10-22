#!/bin/bash
# LeetCode 笔记定时同步 - 交互式设置向导

echo "╔════════════════════════════════════════════════════════╗"
echo "║   LeetCode 笔记定时同步 - 设置向导                    ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""
echo "请选择定时任务方案："
echo ""
echo "  1️⃣  launchd  - macOS 推荐（最稳定，系统自动管理）"
echo "  2️⃣  cron     - macOS/Linux（简单易用）"
echo "  3️⃣  schedule - 跨平台（需要 Python 进程常驻）"
echo "  0️⃣  取消设置"
echo ""
read -p "请输入选项 (0-3): " choice

case $choice in
    1)
        echo ""
        echo "✅ 你选择了: launchd"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
        if [ -f "./setup_launchd.sh" ]; then
            chmod +x setup_launchd.sh
            ./setup_launchd.sh
        else
            echo "❌ 找不到 setup_launchd.sh 文件"
        fi
        ;;
    2)
        echo ""
        echo "✅ 你选择了: cron"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
        if [ -f "./setup_cron.sh" ]; then
            chmod +x setup_cron.sh
            ./setup_cron.sh
        else
            echo "❌ 找不到 setup_cron.sh 文件"
        fi
        ;;
    3)
        echo ""
        echo "✅ 你选择了: Python schedule"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
        echo "📦 检查依赖..."
        if python3 -c "import schedule" 2>/dev/null; then
            echo "✅ schedule 库已安装"
        else
            echo "⚠️  schedule 库未安装，正在安装..."
            pip3 install schedule
        fi
        echo ""
        echo "🚀 启动调度器..."
        echo "💡 提示: 按 Ctrl+C 停止"
        echo ""
        
        # 获取项目根目录（向上一层）
        PROJECT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && cd .. && pwd )"
        cd "$PROJECT_DIR"
        python3 src/scheduler.py
        ;;
    0)
        echo ""
        echo "👋 已取消设置"
        echo ""
        exit 0
        ;;
    *)
        echo ""
        echo "❌ 无效的选项，请输入 0-3"
        echo ""
        exit 1
        ;;
esac

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✨ 设置完成！"
echo ""
echo "📚 更多信息请查看: 定时任务设置指南.md"
echo ""
