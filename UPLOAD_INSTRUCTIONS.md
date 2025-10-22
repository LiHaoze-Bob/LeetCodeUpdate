# 🚀 立即上传到 PyPI

构建已完成！以下是上传步骤：

## ✅ 构建状态

- ✅ 包已构建：`dist/leetcode_obsidian_sync-1.1.0-py3-none-any.whl`
- ✅ 源码包已构建：`dist/leetcode_obsidian_sync-1.1.0.tar.gz`
- ✅ 包检查通过

---

## 📋 上传前准备

### 1. 注册 PyPI 账号（如果还没有）

- **正式环境**: https://pypi.org/account/register/
- **测试环境**: https://test.pypi.org/account/register/

### 2. 创建 API Token

#### TestPyPI（推荐先测试）
1. 登录 https://test.pypi.org
2. 进入 Account Settings → API tokens
3. 点击 "Add API token"
4. 名称：`leetcode-obsidian-sync-test`
5. 范围：选择 "Entire account"
6. 复制 token（只显示一次！）

#### PyPI（正式环境）
1. 登录 https://pypi.org
2. 同样步骤创建 API token
3. 名称：`leetcode-obsidian-sync`

### 3. 配置认证（二选一）

#### 方法 A：环境变量（推荐，更安全）

```bash
# TestPyPI
export TWINE_USERNAME=__token__
export TWINE_PASSWORD=pypi-你的TestPyPI_Token

# PyPI
export TWINE_USERNAME=__token__
export TWINE_PASSWORD=pypi-你的PyPI_Token
```

#### 方法 B：配置文件

编辑 `~/.pypirc`：

```ini
[distutils]
index-servers =
    pypi
    testpypi

[pypi]
username = __token__
password = pypi-你的PyPI_Token

[testpypi]
repository = https://test.pypi.org/legacy/
username = __token__
password = pypi-你的TestPyPI_Token
```

设置权限：
```bash
chmod 600 ~/.pypirc
```

---

## 🧪 步骤 1：上传到 TestPyPI（强烈推荐）

```bash
cd /Users/bob.li/Code/LeetCodeUpdate

# 上传到 TestPyPI
twine upload --repository testpypi dist/leetcode_obsidian_sync-1.1.0*
```

### 验证测试上传

1. 访问：https://test.pypi.org/project/leetcode-obsidian-sync/
2. 检查页面显示是否正常
3. 测试安装：

```bash
pip install --index-url https://test.pypi.org/simple/ --extra-index-url https://pypi.org/simple/ leetcode-obsidian-sync
```

4. 测试功能：

```bash
leetcode-validate
leetcode-sync --help
```

5. 测试通过后卸载：

```bash
pip uninstall leetcode-obsidian-sync
```

---

## 🚀 步骤 2：上传到正式 PyPI

**⚠️ 重要提醒**：
- 上传后无法删除，只能标记为 "yanked"
- 版本号永久占用
- 确保 TestPyPI 测试通过再上传

```bash
cd /Users/bob.li/Code/LeetCodeUpdate

# 上传到 PyPI
twine upload dist/leetcode_obsidian_sync-1.1.0*
```

**期望输出**：
```
Uploading distributions to https://upload.pypi.org/legacy/
Uploading leetcode_obsidian_sync-1.1.0-py3-none-any.whl
100% ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ XX.X/XX.X kB
Uploading leetcode_obsidian_sync-1.1.0.tar.gz
100% ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ XX.X/XX.X kB

View at:
https://pypi.org/project/leetcode-obsidian-sync/1.1.0/
```

---

## ✨ 步骤 3：验证发布

### 1. 查看项目页面

访问：https://pypi.org/project/leetcode-obsidian-sync/

检查：
- README 显示是否正确
- 项目信息是否完整
- 链接是否可用

### 2. 测试安装

```bash
# 从 PyPI 安装
pip install leetcode-obsidian-sync

# 验证命令
leetcode-sync --help
leetcode-validate
leetcode-schedule --help

# 检查版本
pip show leetcode-obsidian-sync
```

### 3. 分享给用户

用户现在可以通过以下命令安装：

```bash
pip install leetcode-obsidian-sync
```

---

## 📢 发布后宣传

### GitHub Release

创建 GitHub Release：

1. 访问 https://github.com/LiHaoze-Bob/LeetCodeUpdate/releases/new
2. 标签：`v1.1.0`
3. 标题：`v1.1.0 - Cookie 自动检测与多种提醒方式`
4. 描述：复制 `docs/CHANGELOG.md` 中的内容
5. 附件：上传 `dist/` 下的文件

### README 徽章

在 README.md 顶部添加：

```markdown
[![PyPI version](https://badge.fury.io/py/leetcode-obsidian-sync.svg)](https://badge.fury.io/py/leetcode-obsidian-sync)
[![Python Version](https://img.shields.io/pypi/pyversions/leetcode-obsidian-sync.svg)](https://pypi.org/project/leetcode-obsidian-sync/)
[![Downloads](https://pepy.tech/badge/leetcode-obsidian-sync)](https://pepy.tech/project/leetcode-obsidian-sync)
```

---

## 🔄 发布新版本

当有更新时：

1. **更新版本号**：编辑 `pyproject.toml` 中的 `version`
2. **更新日志**：在 `docs/CHANGELOG.md` 中记录变更
3. **清理旧构建**：
   ```bash
   rm -rf build/ dist/ *.egg-info
   ```
4. **重新构建**：
   ```bash
   python -m build
   ```
5. **检查包**：
   ```bash
   twine check dist/*
   ```
6. **上传**：
   ```bash
   twine upload dist/*
   ```

---

## ❓ 常见问题

### Q: 上传失败怎么办？

**检查项**：
1. Token 是否正确配置
2. 网络连接是否正常
3. 版本号是否已存在
4. 包名是否已被占用

### Q: 如何撤回已发布的版本？

无法删除，但可以标记为 "yanked"：

```bash
# 使用 PyPI 网页界面操作
# 或使用 API（需要额外工具）
```

### Q: 如何更新包信息？

修改 `pyproject.toml` 后：
1. 增加版本号
2. 重新构建和上传

---

## 📚 相关资源

- [PyPI 项目页面](https://pypi.org/project/leetcode-obsidian-sync/)
- [GitHub 仓库](https://github.com/LiHaoze-Bob/LeetCodeUpdate)
- [完整上传指南](PYPI_UPLOAD_GUIDE.md)

---

**🎉 祝你发布顺利！**
