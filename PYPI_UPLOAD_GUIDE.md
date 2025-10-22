# 📦 PyPI 上传指南

本文档详细说明如何将 `leetcode-obsidian-sync` 项目上传到 PyPI，让全世界的开发者都能通过 `pip install` 安装。

---

## 🎯 目标

上传后，用户可以通过以下命令安装：

```bash
pip install leetcode-obsidian-sync
```

---

## 📋 准备工作

### 1. 注册 PyPI 账号

访问以下网站注册账号：

- **正式环境（PyPI）**: https://pypi.org/account/register/
- **测试环境（TestPyPI）**: https://test.pypi.org/account/register/

**推荐流程**：
1. 先在 TestPyPI 测试
2. 验证无误后上传到正式 PyPI

### 2. 创建 API Token（推荐）

#### PyPI（正式环境）
1. 登录 https://pypi.org
2. 进入 Account Settings → API tokens
3. 点击 "Add API token"
4. 名称：`leetcode-obsidian-sync`
5. 范围：选择 "Entire account" 或特定项目
6. 点击 "Add token"
7. **立即复制并保存 token**（只显示一次！）

#### TestPyPI（测试环境）
1. 登录 https://test.pypi.org
2. 同样步骤创建 API token

### 3. 配置 `.pypirc` 文件

创建或编辑 `~/.pypirc` 文件：

```bash
nano ~/.pypirc
```

添加以下内容：

```ini
[distutils]
index-servers =
    pypi
    testpypi

[pypi]
username = __token__
password = pypi-你的正式环境Token

[testpypi]
repository = https://test.pypi.org/legacy/
username = __token__
password = pypi-你的测试环境Token
```

**设置权限**：
```bash
chmod 600 ~/.pypirc
```

---

## 🔧 安装必要工具

```bash
# 安装构建和上传工具
pip install --upgrade build twine

# 验证安装
python -m build --version
twine --version
```

---

## 📦 构建分发包

### 1. 清理旧的构建产物

```bash
cd /Users/bob.li/Code/LeetCodeUpdate

# 删除旧的构建文件
rm -rf build/ dist/ *.egg-info src/*.egg-info
```

### 2. 执行构建

```bash
# 构建源代码分发包和 wheel 包
python -m build
```

**输出示例**：
```
* Creating isolated environment: venv+pip...
* Installing packages in isolated environment:
  - setuptools>=61.0
  - wheel
* Getting build dependencies for sdist...
* Building sdist...
* Building wheel from sdist...
Successfully built leetcode_obsidian_sync-1.1.0.tar.gz and leetcode_obsidian_sync-1.1.0-py3-none-any.whl
```

### 3. 检查构建产物

```bash
ls -lh dist/
```

应该看到两个文件：
- `leetcode_obsidian_sync-1.1.0-py3-none-any.whl` - Wheel 包
- `leetcode_obsidian_sync-1.1.0.tar.gz` - 源代码包

---

## ✅ 验证分发包

在上传前，务必检查包的质量：

```bash
# 检查包的元数据和内容
twine check dist/*
```

**期望输出**：
```
Checking dist/leetcode_obsidian_sync-1.1.0-py3-none-any.whl: PASSED
Checking dist/leetcode_obsidian_sync-1.1.0.tar.gz: PASSED
```

如果有警告或错误，请先修复再继续。

---

## 🧪 上传到 TestPyPI（强烈推荐）

先在测试环境验证，避免污染正式 PyPI：

```bash
# 上传到 TestPyPI
twine upload --repository testpypi dist/*
```

**或者使用完整 URL**：
```bash
twine upload --repository-url https://test.pypi.org/legacy/ dist/*
```

### 验证测试上传

1. 访问 https://test.pypi.org/project/leetcode-obsidian-sync/
2. 检查项目页面是否正常显示
3. 尝试安装：

```bash
# 从 TestPyPI 安装
pip install --index-url https://test.pypi.org/simple/ --extra-index-url https://pypi.org/simple/ leetcode-obsidian-sync
```

**注意**：`--extra-index-url` 用于从正式 PyPI 获取依赖包（如 `requests`）。

### 测试安装的包

```bash
# 验证命令是否可用
leetcode-sync --help
leetcode-validate
```

### 测试通过后卸载

```bash
pip uninstall leetcode-obsidian-sync
```

---

## 🚀 上传到正式 PyPI

**⚠️ 注意**：上传到正式 PyPI 后，**无法删除**该版本号，只能标记为 "yanked"。请确保测试通过再上传！

```bash
# 上传到正式 PyPI
twine upload dist/*
```

### 上传过程

```
Uploading distributions to https://upload.pypi.org/legacy/
Uploading leetcode_obsidian_sync-1.1.0-py3-none-any.whl
100% ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 25.0/25.0 kB • 00:00 • ?
Uploading leetcode_obsidian_sync-1.1.0.tar.gz
100% ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 28.0/28.0 kB • 00:00 • ?

View at:
https://pypi.org/project/leetcode-obsidian-sync/1.1.0/
```

---

## ✨ 验证正式发布

### 1. 查看项目页面

访问：https://pypi.org/project/leetcode-obsidian-sync/

检查：
- ✅ README 是否正确显示
- ✅ 项目描述是否完整
- ✅ 链接是否可用
- ✅ 分类标签是否正确

### 2. 安装验证

```bash
# 创建虚拟环境测试
python -m venv test_env
source test_env/bin/activate  # Windows: test_env\Scripts\activate

# 从 PyPI 安装
pip install leetcode-obsidian-sync

# 验证安装
leetcode-sync --version
leetcode-validate

# 退出并删除测试环境
deactivate
rm -rf test_env
```

---

## 🔄 发布新版本

当你修复 bug 或添加新功能后：

### 1. 更新版本号

编辑 [`pyproject.toml`](file:///Users/bob.li/Code/LeetCodeUpdate/pyproject.toml)：

```toml
[project]
version = "1.2.0"  # 更新版本号
```

版本号规范（Semantic Versioning）：
- **主版本号**：不兼容的 API 修改
- **次版本号**：向下兼容的功能新增
- **修订号**：向下兼容的问题修正

示例：
- `1.0.0` → `1.0.1`：修复 bug
- `1.0.0` → `1.1.0`：新增功能
- `1.0.0` → `2.0.0`：重大变更

### 2. 更新 CHANGELOG

编辑 [`docs/CHANGELOG.md`](file:///Users/bob.li/Code/LeetCodeUpdate/docs/CHANGELOG.md)，记录变更内容。

### 3. 重新构建和上传

```bash
# 清理旧构建
rm -rf build/ dist/ *.egg-info src/*.egg-info

# 重新构建
python -m build

# 检查
twine check dist/*

# 上传（可选先上传到 TestPyPI）
twine upload dist/*
```

---

## 📝 注意事项

### ⚠️ 版本号无法重复

- 一旦上传某个版本号，**无法再次使用**
- 即使删除包，版本号也被永久占用
- 发布前务必在 TestPyPI 验证

### 📄 README 格式

- PyPI 支持 Markdown 格式
- 确保 README.md 中：
  - 没有相对路径图片（使用绝对 URL）
  - 没有本地链接
  - 格式正确（标题、列表、代码块等）

### 🔐 安全性

- **不要将 `.pypirc` 提交到 Git**
- **不要在公开代码中硬编码 token**
- **定期轮换 API token**

### 📦 包大小

- 避免包含不必要的文件
- 使用 `.gitignore` 和 `MANIFEST.in` 控制
- 推荐大小：< 100MB

---

## 🛠️ 常见问题

### Q1: 上传失败，提示 "Package already exists"

**原因**：该版本号已存在。

**解决**：
1. 检查是否之前上传过
2. 更新版本号
3. 重新构建和上传

### Q2: README 在 PyPI 上显示不正确

**原因**：Markdown 格式问题或使用了本地资源。

**解决**：
1. 使用在线图片 URL
2. 检查 Markdown 语法
3. 本地预览：`python -m readme_renderer README.md`

### Q3: 依赖包安装失败

**原因**：`pyproject.toml` 中的依赖配置有误。

**解决**：
1. 检查 `dependencies` 列表
2. 使用正确的版本号格式
3. 测试：`pip install -e .`

### Q4: 命令行工具无法使用

**原因**：`[project.scripts]` 配置错误。

**解决**：
1. 检查入口点路径
2. 确保函数存在且可调用
3. 验证：`pip install -e .` 后测试命令

---

## 📚 参考资源

- [PyPI 官方文档](https://packaging.python.org/)
- [Twine 使用指南](https://twine.readthedocs.io/)
- [Setuptools 文档](https://setuptools.pypa.io/)
- [语义化版本规范](https://semver.org/lang/zh-CN/)

---

## 🎉 快速命令汇总

```bash
# 1. 清理
rm -rf build/ dist/ *.egg-info src/*.egg-info

# 2. 构建
python -m build

# 3. 检查
twine check dist/*

# 4. 上传到 TestPyPI（测试）
twine upload --repository testpypi dist/*

# 5. 测试安装
pip install --index-url https://test.pypi.org/simple/ --extra-index-url https://pypi.org/simple/ leetcode-obsidian-sync

# 6. 上传到正式 PyPI
twine upload dist/*

# 7. 验证安装
pip install leetcode-obsidian-sync
```

---

**✨ 祝你发布成功！让更多人使用你的工具！**
