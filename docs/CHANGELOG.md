# 更新日志

## [1.1.0] - 2025-10-22

### ✨ 新增功能

#### 🔐 Cookie 自动检测系统

- **新增模块**：[`cookie_validator.py`](file:///Users/bob.li/Code/LeetCodeUpdate/cookie_validator.py)
  - ✅ 自动验证 Cookie 有效性
  - ✅ 检查笔记访问权限
  - ✅ 显示用户信息和笔记数量
  - ✅ 详细的错误提示和更新指引

- **主程序集成**：[`leetcode_notes_crawler.py`](file:///Users/bob.li/Code/LeetCodeUpdate/leetcode_notes_crawler.py)
  - ✅ 同步前自动检测 Cookie
  - ✅ Cookie 失效时立即中止并提示
  - ✅ 显示当前登录用户信息

- **定时任务集成**：[`scheduler.py`](file:///Users/bob.li/Code/LeetCodeUpdate/scheduler.py)
  - ✅ 定时同步前验证 Cookie
  - ✅ 失败时记录日志并跳过本次同步
  - ✅ 避免无效请求浪费资源

### 📚 文档更新

- 新增 [`Cookie自动检测说明.md`](file:///Users/bob.li/Code/LeetCodeUpdate/Cookie自动检测说明.md) - 详细使用指南
- 新增 `CHANGELOG.md` - 版本更新记录

### 🔧 项目配置

- 更新 [`pyproject.toml`](file:///Users/bob.li/Code/LeetCodeUpdate/pyproject.toml)
  - ✅ 修复构建配置（从 setup.py 迁移到 pyproject.toml）
  - ✅ 添加 `cookie_validator` 模块
  - ✅ 修复 license 格式警告

### 🐛 问题修复

- 修复 `setup.py` 语法错误（TOML 格式错误）
- 修复笔记枚举类型错误（`ALL` → `QUESTION_NOTE`）
- 优化错误信息显示

---

## [1.0.0] - 初始版本

### 核心功能

- ✅ 自动同步 LeetCode 笔记到 Obsidian
- ✅ 增量更新机制
- ✅ 分页获取所有笔记
- ✅ Markdown 格式输出
- ✅ 支持定时任务（launchd/cron/schedule）

### 工具脚本

- [`leetcode_notes_crawler.py`](file:///Users/bob.li/Code/LeetCodeUpdate/leetcode_notes_crawler.py) - 主同步程序
- [`scheduler.py`](file:///Users/bob.li/Code/LeetCodeUpdate/scheduler.py) - Python 定时调度
- [`verify_user.py`](file:///Users/bob.li/Code/LeetCodeUpdate/verify_user.py) - 用户验证
- [`debug_notes.py`](file:///Users/bob.li/Code/LeetCodeUpdate/debug_notes.py) - 调试工具
- [`api_detector.py`](file:///Users/bob.li/Code/LeetCodeUpdate/api_detector.py) - API 探测

### 文档

- `README.md` - 项目说明
- `抓包指南.md` - Cookie 获取指南
- `定时任务设置指南.md` - 定时任务配置

---

## 升级指南

### 从 1.0.0 升级到 1.1.0

1. 拉取最新代码：
   ```bash
   git pull
   ```

2. 无需安装额外依赖（使用现有依赖）

3. 测试 Cookie 检测功能：
   ```bash
   python cookie_validator.py
   ```

4. 正常使用主程序即可，会自动进行 Cookie 检测

### 注意事项

- ⚠️ 如果你的 Cookie 已经失效，运行时会立即提示
- 💡 建议定期运行 [`cookie_validator.py`](file:///Users/bob.li/Code/LeetCodeUpdate/cookie_validator.py) 主动检查
- 📖 Cookie 更新方法请参考《[Cookie自动检测说明.md](file:///Users/bob.li/Code/LeetCodeUpdate/Cookie自动检测说明.md)》

---

## 未来计划

### 1.2.0（计划中）

- [ ] Selenium 自动登录（需手动扫码）
- [ ] Cookie 有效期预警
- [ ] 失效通知（邮件/Webhook）
- [ ] 多账号支持

### 1.3.0（计划中）

- [ ] 笔记内容搜索
- [ ] 标签管理
- [ ] 笔记统计分析
- [ ] Web 管理界面

---

**感谢使用 LeetCode 笔记同步工具！** 🎉
