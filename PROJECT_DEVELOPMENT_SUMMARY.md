# LeetCode 笔记同步工具开发过程总结

## 📅 项目发展历程

### 🏗️ 初始版本 (v1.0.0)

#### 核心功能实现
- ✅ 自动同步 LeetCode 笔记到 Obsidian
- ✅ 增量更新机制
- ✅ 分页获取所有笔记
- ✅ Markdown 格式输出
- ✅ 支持多种定时任务方案（launchd/cron/schedule）

#### 技术架构
```
LeetCodeUpdate/
├── leetcode_notes_crawler.py    # 主同步程序
├── scheduler.py                 # Python 定时调度
├── verify_user.py              # 用户验证工具
├── debug_notes.py              # 调试工具
├── api_detector.py             # API 探测工具
├── .env                        # 环境变量配置
├── requirements.txt            # 依赖管理
└── README.md                   # 项目说明文档
```

#### 主要技术挑战
1. **API 接口变更**：LeetCode 更改了 GraphQL 查询字段
2. **分页逻辑错误**：skip 值计算不正确导致数据遗漏
3. **Cookie 认证**：缺少 LEETCODE_SESSION 导致未登录状态
4. **定时任务实现**：需要支持多种操作系统

#### 解决方案
- 通过浏览器抓包获取正确的 GraphQL 查询
- 修复分页逻辑，使用实际获取数量作为 skip 值
- 完善 Cookie 配置，包含所有必需字段
- 实现三种定时任务方案以适应不同平台

---

### 🔧 功能增强版本 (v1.1.0)

#### 核心改进：Cookie 自动检测系统

##### 新增模块
- [`cookie_validator.py`](file:///Users/bob.li/Code/LeetCodeUpdate/cookie_validator.py) - Cookie 有效性验证器
- [`notifier.py`](file:///Users/bob.li/Code/LeetCodeUpdate/notifier.py) - 多平台通知模块

##### 功能特性
1. **自动验证 Cookie 有效性**
   - 检查是否已登录
   - 验证笔记访问权限
   - 显示用户详细信息

2. **智能提醒机制**
   - 系统通知（macOS/Linux/Windows）
   - 桌面提醒文件
   - 详细的错误提示和更新指引

3. **集成到主流程**
   - 同步前自动检测 Cookie
   - 定时任务中验证有效性
   - 失败时立即中止并提醒

#### 项目结构优化

##### 目录重构
```
LeetCodeUpdate/
├── 📄 run.py                       # 统一入口脚本 ⭐
├── 📄 pyproject.toml              # 现代化项目配置
├── 📁 src/                        # 核心源代码
│   ├── leetcode_notes_crawler.py   # 主同步程序
│   ├── scheduler.py                # 定时调度器
│   ├── cookie_validator.py         # Cookie 验证器 ⭐
│   └── notifier.py                # 通知模块 ⭐
├── 📁 utils/                      # 工具脚本
│   ├── verify_user.py              # 用户验证
│   ├── api_detector.py             # API 探测
│   ├── debug_notes.py              # 笔记调试
│   └── test_pagination.py          # 分页测试
├── 📁 scripts/                    # 部署脚本
│   ├── setup_launchd.sh            # macOS 定时任务
│   ├── setup_cron.sh               # Linux 定时任务
│   └── setup_schedule.sh           # 通用定时任务
└── 📁 docs/                       # 文档目录
    ├── Cookie自动检测说明.md        # 新功能指南 ⭐
    ├── Cookie过期提醒配置.md        # 提醒配置 ⭐
    ├── 定时任务设置指南.md
    ├── 抓包指南.md
    └── CHANGELOG.md               # 更新日志 ⭐
```

##### 统一入口脚本
```python
# run.py - 简化使用方式
python run.py              # 运行同步
python run.py --validate   # 验证 Cookie
python run.py --schedule   # 启动定时任务
```

##### 现代化构建配置
```toml
# pyproject.toml - 标准化构建配置
[project.scripts]
leetcode-sync = "src.leetcode_notes_crawler:crawl_leetcode_notes"
leetcode-validate = "src.cookie_validator:main"
leetcode-schedule = "src.scheduler:main"
```

#### 用户体验提升

1. **命令行界面优化**
   ```bash
   # 旧方式 - 多个独立脚本
   python leetcode_notes_crawler.py
   python cookie_validator.py
   
   # 新方式 - 统一入口
   python run.py
   python run.py --validate
   ```

2. **错误处理改进**
   - 详细的错误信息提示
   - 自动化的修复建议
   - 多渠道提醒机制

3. **文档完善**
   - 新增 Cookie 自动检测说明
   - 更新定时任务设置指南
   - 添加版本更新日志

---

## 🛠️ 技术实现细节

### GraphQL API 适配

#### 核心查询
```graphql
query noteAggregateNote($aggregateType: AggregateNoteEnum!, $keyword: String, $orderBy: AggregateNoteSortingOrderEnum, $limit: Int = 100, $skip: Int = 0) {
  noteAggregateNote(aggregateType: $aggregateType, keyword: $keyword, orderBy: $orderBy, limit: $limit, skip: $skip) {
    count
    userNotes {
      config
      content
      id
      noteType
      status
      summary
      targetId
      updatedAt
      ... on NoteAggregateQuestionNoteNode {
        noteQuestion {
          linkTemplate
          questionFrontendId
          questionId
          title
          translatedTitle
          __typename
        }
        __typename
      }
      __typename
    }
    __typename
  }
}
```

#### 分页逻辑修复
```python
# 修复前 - 错误的分页逻辑
skip += limit  # limit=100，导致第二次请求从第100条开始

# 修复后 - 正确的分页逻辑
skip = len(type_notes)  # 使用实际已获取的数量
```

### 定时任务实现

#### 三种方案对比

| 方案 | 适用系统 | 稳定性 | 配置难度 | 推荐指数 |
|------|---------|--------|----------|----------|
| **launchd** | macOS | ⭐⭐⭐⭐⭐ | 简单 | ⭐⭐⭐⭐⭐ |
| **cron** | macOS/Linux | ⭐⭐⭐⭐ | 简单 | ⭐⭐⭐⭐ |
| **schedule库** | 跨平台 | ⭐⭐⭐ | 中等 | ⭐⭐⭐ |

#### launchd 配置示例
```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.leetcode.notesync</string>
    <key>ProgramArguments</key>
    <array>
        <string>/usr/bin/python3</string>
        <string>/path/to/leetcode_notes_crawler.py</string>
    </array>
    <key>StartCalendarInterval</key>
    <dict>
        <key>Hour</key>
        <integer>9</integer>
        <key>Minute</key>
        <integer>0</integer>
    </dict>
</dict>
</plist>
```

### Cookie 管理

#### 完整 Cookie 配置
```env
# 必需的三个 Cookie 字段
LEETCODE_CSRFTOKEN="xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
LEETCODE_SLSSESSION="yyyyyyyyyyyyyyyyyyyyyyyy=="
LEETCODE_SESSION="zzzzzz.zzzzzzzzzzzzzzzzzzzzzz.zzzzzz"

# Obsidian 笔记保存路径
OBSIDIAN_PATH="/Users/username/Documents/Obsidian Vault/Leetcode Notes/MyNotebook"
```

#### 自动检测流程
```mermaid
graph TD
    A[开始同步] --> B[Cookie 验证]
    B --> C{Cookie 有效?}
    C -->|是| D[检查笔记访问]
    C -->|否| E[发送过期提醒]
    D --> F{能访问笔记?}
    F -->|是| G[开始同步]
    F -->|否| H[发送权限提醒]
    E --> I[中止程序]
    H --> I
```

---

## 📈 项目成果

### 功能完整性
- ✅ 核心同步功能
- ✅ 定时任务支持
- ✅ Cookie 自动检测
- ✅ 多平台通知提醒
- ✅ 增量更新机制
- ✅ 完善的文档体系

### 用户体验
- ✅ 简化的使用方式
- ✅ 智能的错误处理
- ✅ 详细的使用指南
- ✅ 及时的状态提醒

### 技术质量
- ✅ 现代化的项目结构
- ✅ 标准化的构建配置
- ✅ 完善的错误处理
- ✅ 跨平台兼容性

---

## 🎯 未来发展方向

### 1.2.0 版本计划
- [ ] Selenium 自动登录（需手动扫码）
- [ ] Cookie 有效期预警
- [ ] 失效通知（邮件/Webhook）
- [ ] 多账号支持

### 1.3.0 版本计划
- [ ] 笔记内容搜索
- [ ] 标签管理
- [ ] 笔记统计分析
- [ ] Web 管理界面

---

## 📊 项目统计

### 代码量统计
- **核心模块**: 5个（crawler, scheduler, validator, notifier, utils）
- **工具脚本**: 4个（verify, debug, api_detector, test_pagination）
- **部署脚本**: 3个（setup_launchd, setup_cron, setup_schedule）
- **文档文件**: 8个（README, 指南文档, CHANGELOG等）

### 依赖管理
```txt
requests>=2.31.0
python-dotenv>=1.0.0
schedule>=1.2.0
```

### 支持平台
- **macOS**: 完全支持（launchd + cron + schedule）
- **Linux**: 完全支持（cron + schedule）
- **Windows**: 部分支持（schedule）

---

## 🎉 项目价值

### 对用户的价值
1. **时间节省**: 自动化同步，无需手动复制
2. **知识管理**: 集中管理 LeetCode 学习笔记
3. **持续学习**: 定时任务确保笔记及时更新
4. **风险控制**: Cookie 过期及时提醒，避免数据丢失

### 对开发的价值
1. **技术实践**: GraphQL API 调用、定时任务实现
2. **工程能力**: 项目结构设计、错误处理机制
3. **用户体验**: 交互设计、文档编写
4. **跨平台支持**: 多操作系统适配

---

## 🙏 致谢

感谢所有参与项目开发、测试和反馈的用户，是你们的支持让这个项目不断完善！

**项目地址**: https://github.com/LiHaoze-Bob/LeetCodeUpdate
