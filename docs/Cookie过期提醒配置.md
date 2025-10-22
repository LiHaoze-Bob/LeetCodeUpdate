# 🔔 Cookie 过期提醒配置指南

## ✨ 功能概述

当 Cookie 过期时，系统会通过多种方式提醒你：

1. ✅ **系统通知** - macOS/Linux/Windows 原生通知
2. ✅ **桌面提醒文件** - 自动在桌面创建提醒文档
3. ✅ **终端输出** - 详细的更新指引
4. ✅ **日志记录** - 记录到 `scheduler.log`

---

## 📢 提醒方式详解

### 1. 系统通知（推荐）

**macOS 系统**：
- 右上角弹出通知
- 显示标题："⚠️ LeetCode Cookie 已过期"
- 显示内容："请打开浏览器更新 Cookie 配置，详见终端提示"
- 带有系统声音提示

**Linux 系统**：
- 使用 `notify-send` 发送桌面通知
- 需要安装：`sudo apt-get install libnotify-bin`

**Windows 系统**：
- 使用 PowerShell 发送 Toast 通知
- Windows 10+ 自动支持

### 2. 桌面提醒文件

**自动创建文件**：
- 位置：`~/Desktop/LeetCode_Cookie_过期提醒_YYYYMMDD_HHMMSS.txt`
- 内容：完整的 Cookie 更新步骤
- 自动打开：创建后会自动用默认编辑器打开

**文件内容示例**：
```
============================================================
⚠️ LeetCode Cookie 过期提醒
============================================================

提醒时间: 2025-10-22 21:55:14

Cookie 已过期，请及时更新以继续同步笔记

如何更新 Cookie：
1. 打开浏览器无痕模式
2. 访问 https://leetcode.cn/notes/my-notes/
3. 登录你的账号
... (详细步骤)
```

### 3. 终端输出

运行 [`cookie_validator.py`](file:///Users/bob.li/Code/LeetCodeUpdate/cookie_validator.py) 或 [`leetcode_notes_crawler.py`](file:///Users/bob.li/Code/LeetCodeUpdate/leetcode_notes_crawler.py) 时：

```
============================================================
❌ Cookie 已失效，用户未登录
============================================================

🔧 请执行以下步骤更新 Cookie:
   1. 打开浏览器无痕模式
   2. 访问 https://leetcode.cn/notes/my-notes/
   ... (详细步骤)

📢 系统通知和桌面提醒文件已发送
```

### 4. 日志记录

定时任务运行时，错误会记录到 `scheduler.log`：

```
2025-10-22 09:00:00 - ERROR - ❌ Cookie 验证失败: Cookie 已失效，用户未登录
2025-10-22 09:00:00 - ERROR - 🔧 请更新 .env 文件中的 Cookie 配置
2025-10-22 09:00:00 - ERROR - 📖 详细步骤请参考《抓包指南.md》
```

---

## 🚀 使用方法

### 方法 1：独立测试通知

测试所有通知功能：

```bash
python notifier.py
```

输出：
```
📢 测试系统通知...
✅ 系统通知已发送: 测试通知

📢 测试 Cookie 过期通知...
✅ 系统通知已发送: ⚠️ LeetCode Cookie 已过期

📄 测试桌面提醒文件...
📄 提醒文件已创建: ~/Desktop/LeetCode_Cookie_过期提醒_xxx.txt
```

### 方法 2：检测 Cookie 时自动提醒

运行 Cookie 验证器：

```bash
python cookie_validator.py
```

如果 Cookie 过期，会：
1. ✅ 发送系统通知
2. ✅ 创建桌面提醒文件
3. ✅ 显示终端详细提示

### 方法 3：同步时自动提醒

运行主程序：

```bash
python leetcode_notes_crawler.py
```

同步前会自动检测，过期时触发所有提醒。

### 方法 4：定时任务自动提醒

使用定时调度器：

```bash
python scheduler.py
```

每次定时同步前都会检测，失败时：
- ✅ 发送系统通知
- ✅ 创建桌面提醒文件
- ✅ 记录到日志文件

---

## ⚙️ 配置选项

### 禁用系统通知

如果你不想收到通知，可以在代码中禁用：

```python
from cookie_validator import CookieValidator

# 禁用通知
validator = CookieValidator(enable_notification=False)
```

或者在 [`.env`](file:///Users/bob.li/Code/LeetCodeUpdate/.env) 中添加：

```env
ENABLE_NOTIFICATION=false
```

### 自定义通知方式

编辑 [`notifier.py`](file:///Users/bob.li/Code/LeetCodeUpdate/notifier.py)，可以添加：

- 📧 邮件提醒
- 💬 企业微信 Webhook
- 📱 钉钉机器人
- 🤖 Telegram Bot
- 📲 短信通知

---

## 🛠️ 高级配置

### 添加邮件提醒

如果你想接收邮件提醒，我可以为你添加邮件发送功能。需要配置：

```env
EMAIL_ENABLED=true
EMAIL_SMTP_SERVER=smtp.gmail.com
EMAIL_SMTP_PORT=587
EMAIL_FROM=your-email@gmail.com
EMAIL_PASSWORD=your-app-password
EMAIL_TO=your-email@gmail.com
```

**需要吗？我可以立即实现！**

### 添加企业微信/钉钉 Webhook

配置 Webhook URL 后可发送群消息：

```env
WEBHOOK_ENABLED=true
WEBHOOK_URL=https://qyapi.weixin.qq.com/cgi-bin/webhook/send?key=xxx
```

**需要吗？我可以立即实现！**

---

## 📱 各平台通知效果

### macOS
- **位置**：右上角通知中心
- **样式**：系统原生通知
- **声音**：系统默认提示音
- **持续时间**：5-10 秒后自动消失
- **历史记录**：可在通知中心查看

### Linux (Ubuntu/Debian)
- **位置**：右上角或右下角
- **样式**：libnotify 样式
- **依赖**：需安装 `libnotify-bin`
- **命令**：`sudo apt-get install libnotify-bin`

### Windows 10+
- **位置**：右下角操作中心
- **样式**：Windows Toast 通知
- **持续时间**：约 10 秒
- **历史记录**：可在操作中心查看

---

## 🔍 故障排除

### Q1: macOS 没收到通知？

**解决方法**：
1. 检查系统偏好设置 → 通知
2. 确保允许终端/Python 发送通知
3. 测试命令：
   ```bash
   osascript -e 'display notification "测试" with title "测试通知"'
   ```

### Q2: Linux 提示 notify-send 未找到？

**解决方法**：
```bash
# Ubuntu/Debian
sudo apt-get install libnotify-bin

# Fedora/CentOS
sudo yum install libnotify

# Arch Linux
sudo pacman -S libnotify
```

### Q3: Windows 通知不工作？

**解决方法**：
1. 确保 Windows 10 或更高版本
2. 检查系统设置 → 通知和操作
3. 允许来自应用的通知

### Q4: 桌面文件没有自动打开？

**原因**：
- 文件已创建，但系统没有默认编辑器关联
- 手动打开：`~/Desktop/LeetCode_Cookie_过期提醒_*.txt`

---

## 📝 提醒频率

### 当前策略

- **运行时检测**：每次运行主程序都会检测
- **定时任务**：每次定时同步前检测（如每天 9:00）
- **不会重复提醒**：同一次失败只提醒一次

### 建议配置

1. **手动检查**：每周运行一次 [`cookie_validator.py`](file:///Users/bob.li/Code/LeetCodeUpdate/cookie_validator.py)
2. **定时任务**：设置每天自动同步，失败时自动提醒
3. **主动更新**：收到提醒后及时更新 Cookie

---

## 📊 通知优先级

| 通知方式 | 优先级 | 是否阻塞 | 推荐场景 |
|---------|--------|---------|---------|
| 系统通知 | 高 | 否 | 日常使用 |
| 桌面文件 | 中 | 否 | 详细步骤参考 |
| 终端输出 | 高 | 是 | 调试和排错 |
| 日志记录 | 低 | 否 | 历史追溯 |

---

## 🎯 最佳实践

1. **保持通知开启** - 及时发现问题
2. **定期检查桌面** - 查看提醒文件
3. **关注日志文件** - 追踪历史问题
4. **及时更新 Cookie** - 收到提醒立即处理
5. **测试通知功能** - 确保系统配置正确

---

## 🔮 未来功能

计划添加的提醒方式：

- [ ] 📧 邮件提醒
- [ ] 💬 企业微信群消息
- [ ] 📱 钉钉机器人
- [ ] 🤖 Telegram Bot
- [ ] 📲 短信通知（需付费服务）
- [ ] 🔔 Slack Webhook
- [ ] 📞 语音电话提醒

**需要哪种？告诉我，我可以立即实现！**

---

## 📚 相关文档

- [`Cookie自动检测说明.md`](file:///Users/bob.li/Code/LeetCodeUpdate/Cookie自动检测说明.md) - Cookie 检测功能
- [`抓包指南.md`](file:///Users/bob.li/Code/LeetCodeUpdate/抓包指南.md) - 如何获取 Cookie
- [`定时任务设置指南.md`](file:///Users/bob.li/Code/LeetCodeUpdate/定时任务设置指南.md) - 定时任务配置
- [`CHANGELOG.md`](file:///Users/bob.li/Code/LeetCodeUpdate/CHANGELOG.md) - 更新日志

---

**🎉 享受智能提醒，再也不会错过 Cookie 更新！**
