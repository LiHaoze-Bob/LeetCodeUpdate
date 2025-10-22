# 📁 项目目录结构说明

## 🗂️ 目录结构

```
LeetCodeUpdate/
│
├── 📄 README.md                    # 项目主说明文档
├── 📄 run.py                       # 统一入口脚本 ⭐
├── 📄 pyproject.toml              # 项目配置文件
├── 📄 requirements.txt            # Python 依赖
├── 📄 .gitignore                  # Git 忽略配置
├── 📄 .env                        # 环境变量（需自行创建）
│
├── 📁 src/                        # 核心源代码
│   ├── __init__.py                 # 包初始化
│   ├── leetcode_notes_crawler.py   # 主同步程序
│   ├── scheduler.py                # 定时调度器
│   ├── cookie_validator.py         # Cookie 验证器
│   └── notifier.py                 # 通知模块
│
├── 📁 utils/                      # 工具脚本
│   ├── __init__.py
│   ├── verify_user.py              # 用户验证工具
│   ├── api_detector.py             # API 端点探测
│   ├── debug_notes.py              # 笔记调试工具
│   └── test_pagination.py          # 分页功能测试
│
├── 📁 scripts/                    # 部署脚本
│   ├── setup_launchd.sh            # macOS 定时任务配置
│   ├── setup_cron.sh               # Linux 定时任务配置
│   └── setup_schedule.sh           # 通用定时任务配置
│
├── 📁 docs/                       # 文档目录
│   ├── Cookie自动检测说明.md
│   ├── Cookie过期提醒配置.md
│   ├── 定时任务设置指南.md
│   ├── 抓包指南.md
│   └── CHANGELOG.md                # 更新日志
│
└── 📁 build/                      # 构建产物（自动生成，已忽略）
    └── dist/
```

---

## 🚀 快速使用

### 方法 1：使用统一入口脚本（推荐）

```bash
# 同步笔记
python run.py

# 验证 Cookie
python run.py --validate

# 启动定时任务
python run.py --schedule
```

### 方法 2：直接运行模块

```bash
# 同步笔记
python -m src.leetcode_notes_crawler

# 验证 Cookie
python -m src.cookie_validator

# 启动定时任务
python -m src.scheduler

# 验证用户
python -m utils.verify_user

# 调试笔记
python -m utils.debug_notes
```

### 方法 3：使用 Shell 脚本（旧方法，仍可用）

```bash
# 配置 macOS 定时任务
bash scripts/setup_launchd.sh

# 配置 Linux 定时任务
bash scripts/setup_cron.sh
```

---

## 📂 目录说明

### `src/` - 核心源代码

| 文件 | 说明 | 用途 |
|------|------|------|
| `leetcode_notes_crawler.py` | 主同步程序 | 从 LeetCode 抓取并同步笔记到本地 |
| `scheduler.py` | 定时调度器 | 基于 schedule 库的跨平台定时任务 |
| `cookie_validator.py` | Cookie 验证器 | 自动检测 Cookie 有效性 |
| `notifier.py` | 通知模块 | 系统通知、桌面提醒等 |

### `utils/` - 工具脚本

| 文件 | 说明 | 用途 |
|------|------|------|
| `verify_user.py` | 用户验证 | 验证当前 Cookie 对应的用户 |
| `api_detector.py` | API 探测 | 探测可用的 GraphQL 端点 |
| `debug_notes.py` | 调试工具 | 调试笔记数据获取过程 |
| `test_pagination.py` | 分页测试 | 测试分页功能 |

### `scripts/` - 部署脚本

| 文件 | 说明 | 适用系统 |
|------|------|----------|
| `setup_launchd.sh` | macOS 定时任务配置 | macOS |
| `setup_cron.sh` | cron 定时任务配置 | Linux/macOS |
| `setup_schedule.sh` | Python 定时任务配置 | 跨平台 |

### `docs/` - 文档目录

| 文件 | 说明 |
|------|------|
| `Cookie自动检测说明.md` | Cookie 检测功能使用指南 |
| `Cookie过期提醒配置.md` | 过期提醒配置说明 |
| `定时任务设置指南.md` | 定时任务详细配置 |
| `抓包指南.md` | 如何获取 Cookie |
| `CHANGELOG.md` | 版本更新记录 |

---

## 🔄 从旧结构迁移

如果你之前直接运行的是：

```bash
# 旧方式
python leetcode_notes_crawler.py
python cookie_validator.py
```

现在改为：

```bash
# 新方式 1（推荐）
python run.py
python run.py --validate

# 新方式 2
python -m src.leetcode_notes_crawler
python -m src.cookie_validator
```

**配置文件无需修改**，`.env` 文件位置和内容保持不变！

---

## 📦 构建和安装

### 本地安装

```bash
# 开发模式安装
pip install -e .

# 之后可以直接使用命令
leetcode-sync        # 同步笔记
leetcode-validate    # 验证 Cookie
leetcode-schedule    # 定时任务
```

### 打包分发

```bash
# 构建
python -m build

# 产物位于
build/dist/leetcode_obsidian_sync-1.1.0-py3-none-any.whl
build/dist/leetcode_obsidian_sync-1.1.0.tar.gz
```

---

## 🎯 最佳实践

### 日常使用

1. **同步笔记**
   ```bash
   python run.py
   ```

2. **检查 Cookie**
   ```bash
   python run.py --validate
   ```

3. **定时任务**
   ```bash
   # 方法 1：使用 Python 调度器（需常驻）
   python run.py --schedule
   
   # 方法 2：使用系统定时任务（推荐）
   bash scripts/setup_launchd.sh  # macOS
   ```

### 调试问题

```bash
# 查看用户信息
python -m utils.verify_user

# 调试笔记数据
python -m utils.debug_notes

# 测试 API 端点
python -m utils.api_detector
```

---

## 📝 注意事项

1. **`.env` 文件位置**：仍然在项目根目录，无需移动
2. **日志文件**：`scheduler.log` 会在运行目录生成
3. **导入路径**：所有模块已更新导入路径，自动适配新结构
4. **Shell 脚本**：`scripts/` 中的脚本路径已更新

---

## 🔗 相关文档

- [Cookie自动检测说明](docs/Cookie自动检测说明.md)
- [Cookie过期提醒配置](docs/Cookie过期提醒配置.md)
- [定时任务设置指南](docs/定时任务设置指南.md)
- [抓包指南](docs/抓包指南.md)
- [更新日志](docs/CHANGELOG.md)

---

**✨ 新结构更清晰、更专业、更易维护！**
