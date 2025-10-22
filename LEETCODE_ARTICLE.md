# 🚀 自动同步 LeetCode 笔记到本地 Obsidian - 打造你的刷题知识库

## 前言

作为一名长期在 LeetCode 刷题的程序员，你是否遇到过这些问题：

- 📝 在 LeetCode 上记录了很多解题思路和笔记，但担心数据丢失？
- 💡 想要在本地 Obsidian/Notion 中统一管理刷题笔记？
- 🔄 手动复制粘贴笔记太麻烦，希望能自动同步？
- 📚 想要建立自己的刷题知识库，方便复习和分享？

如果你也有这些困扰，那么这个开源工具就是为你准备的！

---

## ✨ 项目介绍

**leetcode-obsidian-sync** 是一个自动化工具，可以将你在 LeetCode 中国版的所有题目笔记自动同步到本地 Markdown 文件，完美适配 Obsidian、Logseq 等知识管理工具。

### 核心特性

- 🚀 **全自动同步** - 一键获取所有题目笔记
- 📦 **增量更新** - 仅同步有变化的笔记，节省时间
- 🔄 **分页获取** - 支持大量笔记，不漏掉任何一条
- 🎯 **标准格式** - 输出标准 Markdown，带 Front Matter 元数据
- 🛡️ **安全可靠** - 使用 Cookie 认证，不存储账号密码
- ⏰ **定时任务** - 支持 macOS launchd、Linux cron、Python schedule
- 🔔 **智能提醒** - Cookie 过期自动提醒，支持系统通知

---

## 📦 快速开始

### 安装

```bash
pip install leetcode-obsidian-sync
```

### 配置

1. **获取 Cookie**（必需）

在浏览器中登录 LeetCode 中国版，按 `F12` 打开开发者工具，切换到 Network 标签，刷新页面，找到任意 `graphql` 请求，复制 Cookie 中的以下字段：

- `csrftoken`
- `sl-session`
- `LEETCODE_SESSION`

2. **创建配置文件**

在项目根目录创建 `.env` 文件：

```env
LEETCODE_CSRFTOKEN=你的csrftoken
LEETCODE_SLSSESSION=你的slsession
LEETCODE_SESSION=你的LEETCODE_SESSION
OBSIDIAN_PATH=/Users/你的用户名/Documents/Obsidian/LeetCode
```

### 运行

```bash
# 方式 1：直接运行
python -m src.leetcode_notes_crawler

# 方式 2：使用统一入口
python run.py

# 方式 3：验证 Cookie
python run.py --validate

# 方式 4：启动定时任务
python run.py --schedule
```

---

## 📁 同步效果

同步后，每道题的笔记会生成一个 Markdown 文件，格式如下：

```markdown
---
id: 1
title: 两数之和
source: https://leetcode.cn/problems/two-sum/
tags: [LeetCode, 算法]
---

# 1. 两数之和

## 题目链接
[两数之和](https://leetcode.cn/problems/two-sum/)

## 解题笔记
这道题可以用哈希表来解决...

### 思路分析
1. 遍历数组
2. 对于每个元素，查找 target - nums[i]
3. 使用哈希表优化查找时间

### 代码实现
\```python
def twoSum(nums, target):
    hashmap = {}
    for i, num in enumerate(nums):
        if target - num in hashmap:
            return [hashmap[target - num], i]
        hashmap[num] = i
\```

### 复杂度分析
- 时间复杂度：O(n)
- 空间复杂度：O(n)
```

---

## 🔧 高级功能

### 1. Cookie 自动检测

程序会在每次同步前自动检测 Cookie 是否过期：

```bash
$ python run.py --validate

============================================================
🔐 LeetCode Cookie 完整性检查
============================================================
✅ Cookie 验证通过！
   用户名: your-username
   会员状态: 否
   今日打卡: 是

✅ 笔记访问正常，共有 125 条笔记
============================================================
```

### 2. 过期提醒

Cookie 过期时，会通过以下方式提醒你：

- 🔔 **系统通知** - macOS/Linux/Windows 原生通知
- 📄 **桌面文件** - 自动创建提醒文档
- 💬 **终端输出** - 详细的更新指引
- 📝 **日志记录** - 记录到 `scheduler.log`

### 3. 定时同步

#### macOS（推荐 launchd）

```bash
bash scripts/setup_launchd.sh
```

#### Linux（使用 cron）

```bash
bash scripts/setup_cron.sh
```

#### 跨平台（Python schedule）

```bash
python run.py --schedule
```

---

## 🎯 使用场景

### 场景 1：建立刷题知识库

将所有 LeetCode 笔记同步到 Obsidian，利用双链和标签功能，建立你的刷题知识图谱：

```
LeetCode/
├── 1. 两数之和.md
├── 2. 两数相加.md
├── 3. 无重复字符的最长子串.md
└── ...
```

在 Obsidian 中可以：
- 按标签分类（数组、链表、动态规划等）
- 建立题目之间的关联
- 使用插件生成刷题统计

### 场景 2：备份重要笔记

定期自动同步，确保笔记安全：

- 每天自动同步一次
- 配合 Git 版本控制
- 永久保存解题思路

### 场景 3：分享学习笔记

将同步的 Markdown 文件：
- 发布到个人博客
- 上传到 GitHub Pages
- 分享给学习小组

---

## 💡 技术实现

### 核心技术栈

- **Python 3.9+** - 开发语言
- **Requests** - HTTP 请求
- **GraphQL** - LeetCode API 交互
- **python-dotenv** - 环境变量管理
- **schedule** - 定时任务

### 架构设计

```mermaid
graph LR
    A[用户] --> B[配置 Cookie]
    B --> C[运行程序]
    C --> D[验证 Cookie]
    D --> E{Cookie 有效?}
    E -->|是| F[GraphQL 请求]
    E -->|否| G[发送提醒]
    F --> H[分页获取笔记]
    H --> I[生成 Markdown]
    I --> J[保存到本地]
    J --> K[完成同步]
```

### 关键功能

#### 1. 分页获取（支持大量笔记）

```python
def get_note_problems(session):
    """通过 GraphQL 接口获取笔记列表"""
    skip = 0
    limit = 100
    all_notes = []
    
    while True:
        # 分页请求
        response = session.post(
            GRAPHQL_API,
            json={
                "query": NOTES_LIST_QUERY,
                "variables": {
                    "aggregateType": "QUESTION_NOTE",
                    "limit": limit,
                    "skip": skip
                }
            }
        )
        
        notes = response.json()["data"]["noteAggregateNote"]["userNotes"]
        if not notes:
            break
            
        all_notes.extend(notes)
        skip += len(notes)
    
    return all_notes
```

#### 2. 增量更新（仅处理变更）

```python
def crawl_leetcode_notes():
    """同步笔记"""
    for problem in problems:
        filepath = os.path.join(OBSIDIAN_NOTES_PATH, filename)
        
        if os.path.exists(filepath):
            # 检查内容是否变化
            with open(filepath, "r") as f:
                old_content = f.read()
            
            if clean_content(new_content) == clean_content(old_content):
                print("✅ 无更新，跳过")
                continue
        
        # 保存新内容
        with open(filepath, "w") as f:
            f.write(new_content)
```

#### 3. Cookie 验证

```python
class CookieValidator:
    """Cookie 验证器"""
    
    def validate(self):
        """验证 Cookie 是否有效"""
        response = requests.post(
            self.graphql_url,
            json={"query": USER_STATUS_QUERY},
            headers=self.headers
        )
        
        user_status = response.json()["data"]["userStatus"]
        
        if not user_status.get("isSignedIn"):
            # 发送过期通知
            self.notifier.notify_cookie_expired()
            return False
        
        return True
```

---

## 📊 项目统计

截至目前，该项目已经：

- ⭐ GitHub Stars: 持续增长中
- 📦 PyPI 下载量: 活跃用户
- 🐛 问题修复: 及时响应
- 📝 文档完善: 详细指南

---

## 🔗 相关链接

- **GitHub 仓库**: https://github.com/LiHaoze-Bob/LeetCodeUpdate
- **PyPI 包**: https://pypi.org/project/leetcode-obsidian-sync/
- **问题反馈**: https://github.com/LiHaoze-Bob/LeetCodeUpdate/issues

---

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

如果你有任何想法或建议：
1. Fork 项目
2. 创建特性分支
3. 提交改动
4. 发起 Pull Request

---

## 📄 开源协议

本项目采用 MIT 协议开源，可自由使用和修改。

---

## 🎓 总结

这个工具解决了 LeetCode 刷题者的一个痛点：**如何优雅地管理和备份自己的解题笔记**。

通过自动化同步，你可以：
- ✅ 在本地建立完整的刷题知识库
- ✅ 永久保存解题思路和代码
- ✅ 方便复习和回顾
- ✅ 分享给他人学习

如果你也在 LeetCode 刷题，不妨试试这个工具，让刷题更高效！

---

## 💬 常见问题

### Q1: 为什么需要 Cookie？

**A**: LeetCode 的笔记功能需要登录才能访问，Cookie 相当于你的"通行证"。本工具不会上传或分享你的 Cookie，仅在本地使用。

### Q2: Cookie 会过期吗？

**A**: 会的。通常几周到几个月，取决于 LeetCode 的设置。工具会自动检测并提醒你更新。

### Q3: 支持 LeetCode 国际版吗？

**A**: 目前仅支持中国版（leetcode.cn）。国际版（leetcode.com）的 API 略有不同，未来可能支持。

### Q4: 会同步题目内容吗？

**A**: 不会，仅同步你的**个人笔记**。题目内容属于 LeetCode 版权，请勿滥用。

### Q5: 可以同步到其他笔记软件吗？

**A**: 可以！输出的是标准 Markdown 文件，可用于任何支持 Markdown 的软件。

---

**如果觉得有用，欢迎 Star ⭐ 支持一下！**

Happy Coding! 🎉
