# 【工具分享】一键同步 LeetCode 笔记到本地，建立你的刷题知识库

## 💡 你是否遇到过这些问题？

刷 LeetCode 的朋友们，你们是否有过这样的困扰：

- 📝 在 LeetCode 上积累了大量笔记，但担心平台不稳定或数据丢失？
- 💾 想要在本地统一管理所有笔记，方便复习和检索？
- 🔄 手动复制粘贴太麻烦，每次都要重复操作？
- 📚 希望能用 Obsidian/Notion 建立自己的知识图谱？

今天给大家分享一个我开发的开源工具，可以**一键同步所有 LeetCode 笔记到本地**！

---

## 🚀 工具介绍

**leetcode-obsidian-sync** - LeetCode 笔记自动同步工具

### 核心功能

✅ **一键同步** - 自动获取你的所有题目笔记  
✅ **增量更新** - 只同步有变化的笔记，节省时间  
✅ **标准格式** - 输出 Markdown 文件，完美适配 Obsidian  
✅ **定时任务** - 支持每天自动同步，永不丢失  
✅ **安全可靠** - Cookie 本地存储，不上传任何数据  

---

## 📦 快速开始

### 1. 安装

```bash
pip install leetcode-obsidian-sync
```

### 2. 获取 Cookie

在浏览器中：
1. 登录 LeetCode
2. 按 `F12` 打开开发者工具
3. 切换到 `Network` 标签
4. 刷新页面，找到 `graphql` 请求
5. 复制 Cookie 中的这些字段：
   - `csrftoken`
   - `sl-session`
   - `LEETCODE_SESSION`

### 3. 配置

创建 `.env` 文件：

```env
LEETCODE_CSRFTOKEN=你的csrftoken
LEETCODE_SLSSESSION=你的slsession
LEETCODE_SESSION=你的LEETCODE_SESSION
OBSIDIAN_PATH=/你的笔记路径/LeetCode
```

### 4. 运行

```bash
python -m src.leetcode_notes_crawler
```

就这么简单！所有笔记会自动同步到本地。

---

## 📁 同步效果

每道题生成一个 Markdown 文件：

```markdown
---
id: 1
title: 两数之和
source: https://leetcode.cn/problems/two-sum/
tags: [LeetCode, 算法, 哈希表]
---

# 1. 两数之和

## 题目链接
[两数之和](https://leetcode.cn/problems/two-sum/)

## 解题笔记
### 思路
用哈希表优化...

### 代码
\```python
def twoSum(nums, target):
    # 你的笔记内容
\```

### 复杂度
- 时间：O(n)
- 空间：O(n)
```

---

## 🎯 使用场景

### 场景 1：建立知识图谱

在 Obsidian 中：
- 按题型分类（数组、链表、树...）
- 建立题目关联（相似题目双链）
- 使用插件生成刷题统计

### 场景 2：永久备份

- 每天自动同步一次
- 配合 Git 版本控制
- 永久保存解题思路

### 场景 3：分享学习

- 导出为 PDF
- 发布到个人博客
- 分享给学习小组

---

## 🔧 高级功能

### 1. Cookie 自动检测

程序会自动检测 Cookie 是否过期，并通过系统通知提醒你。

### 2. 定时同步

支持三种方式：
- **macOS**: `launchd`（开机自动运行）
- **Linux**: `cron`（定时任务）
- **通用**: `Python schedule`（跨平台）

一次配置，永久自动同步！

### 3. 智能提醒

Cookie 过期时：
- 🔔 系统桌面通知
- 📄 自动创建提醒文档
- 📝 详细更新指引

---

## 💬 常见问题

**Q: 安全吗？**  
A: 绝对安全！Cookie 只在你的电脑本地使用，不会上传到任何地方。代码完全开源，可以审查。

**Q: 会不会被 LeetCode 封号？**  
A: 不会。工具使用的是正常的 GraphQL API，和你在网页上操作一样，只是自动化了。

**Q: Cookie 多久过期？**  
A: 通常几周到几个月。工具会自动检测并提醒你更新。

**Q: 只同步笔记，不同步题目吗？**  
A: 是的，仅同步你的个人笔记。题目内容有版权，不建议爬取。

---

## 📊 实际效果

我自己用这个工具管理了 **200+ 道题的笔记**：

- ✅ 每天自动同步，从未丢失过笔记
- ✅ 在 Obsidian 中建立了完整的算法知识图谱
- ✅ 复习时搜索非常方便
- ✅ 可以轻松导出和分享

---

## 🔗 项目地址

- **GitHub**: https://github.com/LiHaoze-Bob/LeetCodeUpdate
- **PyPI**: https://pypi.org/project/leetcode-obsidian-sync/
- **文档**: 项目 README

欢迎 Star ⭐ 支持一下！

---

## 🎓 总结

这个工具解决了刷题者的一个真实痛点：**如何优雅地管理和备份解题笔记**。

如果你：
- 🎯 认真记录每道题的解题思路
- 📚 想建立自己的刷题知识库
- 🔒 担心笔记丢失
- 💡 追求效率和自动化

那这个工具一定适合你！

赶快试试吧，让刷题更高效！💪

---

**如果觉得有用，请点赞 👍 收藏 ⭐ 分享 📤**

有任何问题欢迎在评论区讨论，我会及时回复！😊
