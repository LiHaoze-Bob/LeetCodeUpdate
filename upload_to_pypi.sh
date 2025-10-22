#!/bin/bash
# PyPI 上传测试脚本

echo "🔍 开始验证 PyPI 配置..."
echo ""

# 检查配置文件
if [ ! -f ~/.pypirc ]; then
    echo "❌ 未找到 ~/.pypirc 配置文件"
    echo "   请先运行: nano ~/.pypirc"
    exit 1
fi

# 检查文件权限
PERMS=$(stat -f "%OLp" ~/.pypirc 2>/dev/null || stat -c "%a" ~/.pypirc 2>/dev/null)
if [ "$PERMS" != "600" ]; then
    echo "⚠️  文件权限不安全，正在修复..."
    chmod 600 ~/.pypirc
    echo "✅ 已设置权限为 600"
fi

echo "✅ 配置文件: ~/.pypirc"
echo "✅ 文件权限: 600"
echo ""

# 检查构建产物
if [ ! -d "dist" ] || [ -z "$(ls -A dist/*.whl 2>/dev/null)" ]; then
    echo "❌ 未找到构建产物"
    echo "   请先运行: python -m build"
    exit 1
fi

echo "✅ 构建产物:"
ls -lh dist/*.whl dist/*.tar.gz 2>/dev/null | awk '{print "   " $9 " (" $5 ")"}'
echo ""

# 检查包质量
echo "🔍 检查包质量..."
twine check dist/* 2>&1 | grep -E "(PASSED|WARNING|ERROR)" | sed 's/^/   /'
echo ""

# 提示上传选项
echo "╔════════════════════════════════════════════════════════╗"
echo "║         准备上传                                        ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""
echo "📋 请选择上传目标："
echo "   1️⃣  TestPyPI（测试环境，推荐先测试）"
echo "   2️⃣  PyPI（正式环境，上传后无法删除）"
echo "   3️⃣  取消"
echo ""
read -p "请输入选项 (1-3): " choice

case $choice in
    1)
        echo ""
        echo "🧪 上传到 TestPyPI..."
        echo ""
        twine upload --repository testpypi dist/*
        
        if [ $? -eq 0 ]; then
            echo ""
            echo "✅ 上传成功！"
            echo ""
            echo "📦 测试安装："
            echo "   pip install --index-url https://test.pypi.org/simple/ \\"
            echo "               --extra-index-url https://pypi.org/simple/ \\"
            echo "               leetcode-obsidian-sync"
            echo ""
            echo "🌐 查看项目:"
            echo "   https://test.pypi.org/project/leetcode-obsidian-sync/"
        fi
        ;;
    2)
        echo ""
        echo "⚠️  你即将上传到正式 PyPI"
        echo "   - 上传后无法删除"
        echo "   - 版本号永久占用"
        echo ""
        read -p "确认上传到正式 PyPI？(yes/no) " confirm
        
        if [ "$confirm" = "yes" ]; then
            echo ""
            echo "🚀 上传到 PyPI..."
            echo ""
            twine upload dist/*
            
            if [ $? -eq 0 ]; then
                echo ""
                echo "✅ 上传成功！"
                echo ""
                echo "📦 用户现在可以安装："
                echo "   pip install leetcode-obsidian-sync"
                echo ""
                echo "🌐 查看项目:"
                echo "   https://pypi.org/project/leetcode-obsidian-sync/"
            fi
        else
            echo "❌ 已取消上传"
        fi
        ;;
    3)
        echo ""
        echo "👋 已取消"
        exit 0
        ;;
    *)
        echo "❌ 无效的选项"
        exit 1
        ;;
esac

echo ""
