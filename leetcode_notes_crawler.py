import os
import re
import time
import requests
import warnings
from bs4 import BeautifulSoup
from dotenv import load_dotenv

warnings.filterwarnings("ignore", category=requests.packages.urllib3.exceptions.NotOpenSSLWarning)

# -------------------------- 配置参数 --------------------------
OBSIDIAN_NOTES_PATH = "/Users/bob.li/Documents/Obsidian Vault/Leetcode Notes/MyNotebook"
NOTES_LIST_URL = "https://leetcode.cn/notes/my-notes/"
REQUEST_DELAY = 2

MANUAL_COOKIES = {
    "csrftoken": "yW7xzWXpFToYoyCByY4abhwOmD9xjdON",  # 必须填写（从Cookie中复制）
    "slsession": "8kFQNi3U+WjaasRQ8jbt1Q=="   # 核心登录态标识（替换原sessionid，从Cookie中复制）
}
# ------------------------------------------------------------------------------

def clean_content(content):
    return "".join(content.split())

def get_note_problems(session):
    print("\n📋 正在爬取笔记题目列表...")
    try:
        session.headers["User-Agent"] = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.1 Safari/605.1.15"
        response = session.get(NOTES_LIST_URL, timeout=15)
        response.raise_for_status()
    except Exception as e:
        print(f"❌ 笔记列表请求失败：{e}")
        return []

    if "登录" in response.text or "验证" in response.text:
        print("❌ 被反爬拦截，请更新Cookie")
        return []

    soup = BeautifulSoup(response.text, "html.parser")
    problems = []

    # 动态定位笔记列表项（多种策略）
    note_items = []
    
    # 策略1：查找包含题目链接的父元素（最可靠）
    problem_links = soup.find_all("a", href=re.compile(r"/problems/"))
    for link in problem_links:
        # 向上查找3级父元素，避免过于底层的标签
        parent = link.find_parent()
        if parent:
            parent = parent.find_parent()
        if parent and parent not in note_items:
            note_items.append(parent)
    
    # 策略2：如果策略1失败，尝试常见的class匹配
    if not note_items:
        note_items = soup.find_all("div", class_=re.compile(r"note|notebook", re.I))  # 模糊匹配含note的class
        note_items += soup.find_all("li", class_=re.compile(r"item|list", re.I))     # 模糊匹配含item的class
        note_items = list(set(note_items))  # 去重
    
    # 最终检查
    if not note_items:
        print("❌ 未找到笔记列表项，请按以下步骤修复：")
        print("1. 打开我的笔记页 → F12 → 找到任意笔记条目")
        print("2. 右键条目 → 检查，记录其标签和class")
        print("3. 在代码中更新note_items的选择器")
        return []

    # 提取题目信息
    for item in note_items:
        link_tag = item.find("a", href=re.compile(r"/problems/"))
        if not link_tag:
            continue  # 过滤非题目链接的项
        href = link_tag["href"].strip()
        slug = href.strip("/").split("/")[-1]

        title_text = link_tag.get_text().strip()
        match = re.match(r"(\d+)\. (.*)", title_text)
        if not match:
            print(f"⚠️ 跳过异常标题：{title_text}")
            continue
        problem_id = match.group(1)
        problem_title = match.group(2)

        problems.append({
            "id": problem_id,
            "title": problem_title,
            "slug": slug
        })
        print(f"已识别：{problem_id}. {problem_title}")

    print(f"✅ 共爬取到 {len(problems)} 个笔记题目")
    return problems

def crawl_leetcode_notes():
    if not os.path.exists(OBSIDIAN_NOTES_PATH):
        os.makedirs(OBSIDIAN_NOTES_PATH)
        print(f"✅ 创建笔记文件夹：{OBSIDIAN_NOTES_PATH}")

    session = requests.Session()
    session.headers.update({
        "Accept": "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8",
        "Accept-Encoding": "gzip, deflate, br",
        "Accept-Language": "zh-CN,zh-Hans;q=0.9",
        "Connection": "keep-alive",
        "Host": "leetcode.cn",
        "Upgrade-Insecure-Requests": "1",
        "Referer": "https://leetcode.cn/"
    })

    # 加载手动Cookie
    has_necessary_cookies = MANUAL_COOKIES["csrftoken"] and MANUAL_COOKIES["slsession"]
    if has_necessary_cookies:
        for key, value in MANUAL_COOKIES.items():
            if value:
                session.cookies.set(key, value)
        print("✅ 已加载手动Cookie")
    else:
        print("❌ 请填写完整的csrftoken和slsession")
        return

    # 爬取笔记
    problems = get_note_problems(session)
    if not problems:
        print("❌ 未找到笔记，程序退出")
        return

    # 同步笔记到Obsidian（后续代码不变）
    for i, problem in enumerate(problems):
        problem_id = problem["id"]
        problem_title = problem["title"]
        problem_slug = problem["slug"]
        note_url = f"https://leetcode.cn/problems/{problem_slug}/note/"
        print(f"\n🔍 处理第 {i+1}/{len(problems)} 个：{problem_id}. {problem_title}")

        time.sleep(REQUEST_DELAY + (i % 2) * 0.5)

        try:
            session.headers["User-Agent"] = [
                "Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/119.0.0.0 Safari/537.36",
                "Mozilla/5.0 (Macintosh; Intel Mac OS X 14_1) Firefox/118.0"
            ][i % 2]
            note_response = session.get(note_url, timeout=15)
            note_response.raise_for_status()
        except Exception as e:
            print(f"❌ 笔记请求失败：{e}（跳过）")
            continue

        if "登录" in note_response.text or "验证" in note_response.text:
            print(f"❌ 访问笔记被拦截，Cookie可能已过期（跳过）")
            continue

        soup = BeautifulSoup(note_response.text, "html.parser")
        note_content = soup.find("div", class_="note-content") or soup.find("div", id="note-content")
        if not note_content:
            print(f"❌ 未找到笔记内容（选择器可能需更新，跳过）")
            continue
        markdown_text = note_content.get_text().strip()

        metadata = f"""---
id: {problem_id}
title: {problem_title}
source: https://leetcode.cn/problems/{problem_slug}/
tags: [LeetCode, 算法]
---

"""
        new_content = metadata
        new_content += f"# {problem_id}. {problem_title}\n\n"
        new_content += f"## 题目链接\n[{problem_title}](https://leetcode.cn/problems/{problem_slug}/)\n\n"
        new_content += f"## 解题笔记\n{markdown_text}\n"

        filename = f"{problem_id}. {problem_title}.md"
        filepath = os.path.join(OBSIDIAN_NOTES_PATH, filename)

        if os.path.exists(filepath):
            with open(filepath, "r", encoding="utf-8") as f:
                old_content = f.read()
            if clean_content(new_content) == clean_content(old_content):
                print(f"✅ 无更新，跳过")
                continue
            with open(filepath, "w", encoding="utf-8") as f:
                f.write(new_content)
            print(f"✅ 已更新")
        else:
            with open(filepath, "w", encoding="utf-8") as f:
                f.write(new_content)
            print(f"✅ 已创建")

    print("\n🎉 所有笔记同步完成！")

if __name__ == "__main__":
    crawl_leetcode_notes()