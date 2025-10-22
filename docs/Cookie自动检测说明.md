# 🔐 Cookie 自动检测功能

## ✨ 功能特性

项目已集成 **Cookie 有效性自动检测**功能，可在每次同步前自动验证 Cookie 是否有效，避免无效请求浪费时间。

### 主要功能

1. ✅ **自动验证 Cookie 有效性** - 在同步前检查登录状态
2. ✅ **检查笔记访问权限** - 确认能否正常访问笔记数据
3. ✅ **详细错误提示** - Cookie 失效时给出明确更新指引
4. ✅ **用户信息显示** - 显示当前登录用户和笔记数量
5. ✅ **集成到定时任务** - 定时同步时也会自动检查

---

## 🚀 使用方法

### 1. 独立运行检测工具

```bash
python cookie_validator.py
```

**输出示例**：
```
============================================================
🔐 LeetCode Cookie 完整性检查
============================================================
🔍 正在验证 Cookie 有效性...

✅ Cookie 验证通过！
   用户名: your-username
   真实姓名: Your Name
   会员状态: 否
   今日打卡: 是
   验证时间: 2025-10-22 21:49:00

📝 检查笔记访问权限...
✅ 笔记访问正常，共有 12 条笔记

============================================================
✅ 所有检查通过，可以开始同步笔记！
============================================================
```

### 2. 自动集成（主程序）

运行 [`leetcode_notes_crawler.py`](file:///Users/bob.li/Code/LeetCodeUpdate/leetcode_notes_crawler.py) 时会**自动执行检测**：

```bash
python leetcode_notes_crawler.py
```

如果 Cookie 有效，会继续执行同步：
```
🔐 开始验证 Cookie 有效性...
✅ Cookie 验证通过！当前用户: your-username
✅ 笔记访问正常，检测到 12 条笔记

✅ 隐私配置加载完成，开始爬取...
📋 正在通过GraphQL API爬取笔记题目列表...
```

如果 Cookie 失效，会提示更新：
```
============================================================
❌ Cookie 已失效，用户未登录
============================================================

🔧 如何更新 Cookie：
   1. 打开浏览器无痕模式
   2. 访问 https://leetcode.cn/notes/my-notes/
   3. 登录你的账号
   4. 按 F12 打开开发者工具，切换到 Network 标签
   5. 刷新页面，找到 graphql 请求
   6. 复制 Request Headers 中的 Cookie 字段
   7. 更新 .env 文件中的对应值

📖 详细步骤请参考《抓包指南.md》
```

### 3. 定时任务自动检测

使用 [`scheduler.py`](file:///Users/bob.li/Code/LeetCodeUpdate/scheduler.py) 时也会自动检测：

```bash
python scheduler.py
```

日志中会显示检测结果：
```
2025-10-22 09:00:00 - INFO - 🚀 开始执行 LeetCode 笔记同步任务...
2025-10-22 09:00:00 - INFO - 🔐 验证 Cookie 有效性...
2025-10-22 09:00:01 - INFO - ✅ Cookie 有效，当前用户: your-username
```

如果 Cookie 失效，会记录错误并跳过本次同步：
```
2025-10-22 09:00:00 - ERROR - ❌ Cookie 验证失败: Cookie 已失效，用户未登录
2025-10-22 09:00:00 - ERROR - 🔧 请更新 .env 文件中的 Cookie 配置
```

---

## 📋 检测内容

### 第一步：验证登录状态

通过 GraphQL 查询用户信息，检查：
- ✅ Cookie 是否完整配置
- ✅ 是否处于登录状态
- ✅ 获取用户名、会员状态等信息

### 第二步：检查笔记访问

尝试获取笔记列表，确认：
- ✅ 能否访问笔记 API
- ✅ 笔记数量是否正常
- ✅ Cookie 权限是否足够

---

## 🛠️ Cookie 失效怎么办？

### 方法一：手动更新（推荐）

1. 打开浏览器**无痕模式**（避免旧 Cookie 干扰）
2. 访问 [https://leetcode.cn/notes/my-notes/](https://leetcode.cn/notes/my-notes/)
3. 登录你的 LeetCode 账号
4. 按 `F12` 打开开发者工具
5. 切换到 `Network` 标签
6. 刷新页面，找到 `graphql` 请求
7. 点击请求，查看 `Headers` → `Request Headers`
8. 复制 `Cookie` 字段中的值
9. 更新 `.env` 文件：

```env
LEETCODE_CSRFTOKEN=新的csrftoken值
LEETCODE_SLSSESSION=新的slsession值
LEETCODE_SESSION=新的LEETCODE_SESSION值
```

10. 重新运行 [`cookie_validator.py`](file:///Users/bob.li/Code/LeetCodeUpdate/cookie_validator.py) 验证

### 方法二：参考详细文档

查看《[抓包指南.md](file:///Users/bob.li/Code/LeetCodeUpdate/抓包指南.md)》，里面有截图和详细步骤。

---

## 💡 常见问题

### Q1: 为什么需要定期更新 Cookie？

**A**: LeetCode 的 Cookie 有过期时间（通常几周到几个月），过期后需要重新登录获取新的 Cookie。

### Q2: Cookie 多久会失效？

**A**: 取决于 LeetCode 的会话管理策略，一般：
- 长期不登录会失效
- 更换设备或清除浏览器数据会失效
- LeetCode 系统更新可能导致失效

### Q3: 能自动刷新 Cookie 吗？

**A**: 当前版本**不支持自动刷新**，因为：
- 需要浏览器自动化（Selenium），增加依赖
- LeetCode 可能有验证码，无法完全自动化
- 手动更新更安全可控

**未来可能支持的功能**：
- 🔄 Selenium 自动登录（需要手动扫码）
- 📧 Cookie 失效邮件/通知提醒
- ⏰ 定期检测 Cookie 有效期

### Q4: 检测失败但实际 Cookie 有效怎么办？

**A**: 可能是网络问题或 LeetCode API 临时故障，尝试：
1. 检查网络连接
2. 稍后重试
3. 访问 [https://leetcode.cn](https://leetcode.cn) 确认能否访问
4. 查看程序详细错误信息

---

## 🔧 技术实现

### 核心模块：[`cookie_validator.py`](file:///Users/bob.li/Code/LeetCodeUpdate/cookie_validator.py)

```python
from cookie_validator import CookieValidator

# 创建验证器
validator = CookieValidator()

# 验证 Cookie
result = validator.validate(verbose=True)
if result["valid"]:
    print(f"用户: {result['user_info']['username']}")

# 检查笔记访问
notes = validator.check_notes_access(verbose=True)
if notes["accessible"]:
    print(f"笔记数量: {notes['notes_count']}")

# 完整检查
if validator.full_check():
    print("所有检查通过！")
```

### 集成到主程序

[`leetcode_notes_crawler.py`](file:///Users/bob.li/Code/LeetCodeUpdate/leetcode_notes_crawler.py) 会在同步前自动调用：

```python
from cookie_validator import CookieValidator

validator = CookieValidator()
validation_result = validator.validate(verbose=False)

if not validation_result["valid"]:
    print("❌ Cookie 失效，请更新")
    return

# 继续同步...
```

---

## 📦 依赖说明

无需额外安装依赖，使用现有的：
- `requests` - HTTP 请求
- `python-dotenv` - 读取 `.env` 配置
- `json` - 解析响应数据

---

## 📝 日志记录

### 定时任务日志

运行 [`scheduler.py`](file:///Users/bob.li/Code/LeetCodeUpdate/scheduler.py) 时，检测结果会记录到 `scheduler.log`：

```
2025-10-22 09:00:00 - INFO - 🔐 验证 Cookie 有效性...
2025-10-22 09:00:01 - INFO - ✅ Cookie 有效，当前用户: your-username
```

---

## 🎯 最佳实践

1. **定期检查** - 建议每月运行一次 [`cookie_validator.py`](file:///Users/bob.li/Code/LeetCodeUpdate/cookie_validator.py) 主动检查
2. **及时更新** - 收到失效提示后立即更新 Cookie
3. **无痕模式** - 更新 Cookie 时使用无痕模式，避免旧 Cookie 干扰
4. **备份配置** - 保存一份 `.env` 备份，方便快速恢复
5. **查看日志** - 定时任务失败时检查 `scheduler.log`

---

## 🚀 未来计划

- [ ] Selenium 自动登录（需手动扫码）
- [ ] Cookie 有效期提醒
- [ ] 多账号支持
- [ ] 失效通知（邮件/Webhook）
- [ ] Cookie 加密存储

---

## 📚 相关文档

- [抓包指南.md](file:///Users/bob.li/Code/LeetCodeUpdate/抓包指南.md) - 如何获取 Cookie
- [定时任务设置指南.md](file:///Users/bob.li/Code/LeetCodeUpdate/定时任务设置指南.md) - 配置自动同步
- [README.md](file:///Users/bob.li/Code/LeetCodeUpdate/README.md) - 项目完整说明

---

**🎉 享受自动化同步笔记的便利！**
