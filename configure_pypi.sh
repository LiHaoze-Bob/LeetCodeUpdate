#!/bin/bash
# PyPI Token 配置脚本
# 用于安全地配置 PyPI 上传凭证

echo "╔════════════════════════════════════════════════════════╗"
echo "║         PyPI Token 配置向导                            ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""

# 配置文件路径
PYPIRC_FILE="$HOME/.pypirc"

# 检查是否已存在配置
if [ -f "$PYPIRC_FILE" ]; then
    echo "⚠️  检测到已存在的 .pypirc 配置文件"
    echo "   路径: $PYPIRC_FILE"
    echo ""
    read -p "是否要备份现有配置并创建新的？(y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        # 备份旧配置
        BACKUP_FILE="$HOME/.pypirc.backup.$(date +%Y%m%d_%H%M%S)"
        cp "$PYPIRC_FILE" "$BACKUP_FILE"
        echo "✅ 已备份到: $BACKUP_FILE"
    else
        echo "❌ 取消操作"
        exit 0
    fi
fi

echo ""
echo "📋 请选择配置类型："
echo "   1️⃣  只配置 PyPI（正式环境）"
echo "   2️⃣  只配置 TestPyPI（测试环境）"
echo "   3️⃣  同时配置 PyPI 和 TestPyPI（推荐）"
echo ""
read -p "请输入选项 (1-3): " choice

case $choice in
    1)
        CONFIG_TYPE="pypi"
        ;;
    2)
        CONFIG_TYPE="testpypi"
        ;;
    3)
        CONFIG_TYPE="both"
        ;;
    *)
        echo "❌ 无效的选项"
        exit 1
        ;;
esac

echo ""
echo "🔐 Token 输入说明："
echo "   - Token 格式：pypi-xxxxxx..."
echo "   - 输入时不会显示字符（这是正常的）"
echo "   - 请确保完整复制整个 Token"
echo ""

# 创建配置文件
cat > "$PYPIRC_FILE" << 'EOF'
[distutils]
index-servers =
EOF

if [ "$CONFIG_TYPE" = "both" ]; then
    echo "    pypi" >> "$PYPIRC_FILE"
    echo "    testpypi" >> "$PYPIRC_FILE"
elif [ "$CONFIG_TYPE" = "pypi" ]; then
    echo "    pypi" >> "$PYPIRC_FILE"
elif [ "$CONFIG_TYPE" = "testpypi" ]; then
    echo "    testpypi" >> "$PYPIRC_FILE"
fi

echo "" >> "$PYPIRC_FILE"

# 配置 PyPI
if [ "$CONFIG_TYPE" = "both" ] || [ "$CONFIG_TYPE" = "pypi" ]; then
    echo "📝 配置 PyPI（正式环境）"
    echo ""
    read -sp "请输入 PyPI Token: " PYPI_TOKEN
    echo ""
    
    if [ -z "$PYPI_TOKEN" ]; then
        echo "❌ Token 不能为空"
        rm "$PYPIRC_FILE"
        exit 1
    fi
    
    cat >> "$PYPIRC_FILE" << EOF
[pypi]
username = __token__
password = $PYPI_TOKEN

EOF
    echo "✅ PyPI Token 已配置"
fi

# 配置 TestPyPI
if [ "$CONFIG_TYPE" = "both" ] || [ "$CONFIG_TYPE" = "testpypi" ]; then
    echo ""
    echo "📝 配置 TestPyPI（测试环境）"
    echo ""
    read -sp "请输入 TestPyPI Token: " TESTPYPI_TOKEN
    echo ""
    
    if [ -z "$TESTPYPI_TOKEN" ]; then
        echo "❌ Token 不能为空"
        rm "$PYPIRC_FILE"
        exit 1
    fi
    
    cat >> "$PYPIRC_FILE" << EOF
[testpypi]
repository = https://test.pypi.org/legacy/
username = __token__
password = $TESTPYPI_TOKEN

EOF
    echo "✅ TestPyPI Token 已配置"
fi

# 设置文件权限
chmod 600 "$PYPIRC_FILE"

echo ""
echo "╔════════════════════════════════════════════════════════╗"
echo "║         配置完成！                                      ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""
echo "📄 配置文件: $PYPIRC_FILE"
echo "🔒 文件权限: 600 (仅当前用户可读写)"
echo ""
echo "🧪 测试配置："
echo "   # 检查包"
echo "   twine check dist/*"
echo ""
echo "   # 上传到 TestPyPI"
echo "   twine upload --repository testpypi dist/*"
echo ""
echo "   # 上传到 PyPI"
echo "   twine upload dist/*"
echo ""
echo "⚠️  安全提醒："
echo "   - 不要将 .pypirc 文件提交到 Git"
echo "   - 不要分享 Token 给任何人"
echo "   - 定期轮换 Token"
echo ""
