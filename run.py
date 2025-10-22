#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
LeetCode 笔记同步 - 主入口

使用方法:
    python run.py              # 运行同步
    python run.py --validate   # 验证 Cookie
    python run.py --schedule   # 启动定时任务
"""

import sys
import os

# 添加项目根目录到路径
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from src.leetcode_notes_crawler import crawl_leetcode_notes
from src.cookie_validator import CookieValidator
from src.scheduler import main as scheduler_main


def main():
    """主入口函数"""
    import argparse
    
    parser = argparse.ArgumentParser(description='LeetCode 笔记同步工具')
    parser.add_argument(
        '--validate', 
        action='store_true', 
        help='验证 Cookie 有效性'
    )
    parser.add_argument(
        '--schedule', 
        action='store_true', 
        help='启动定时任务'
    )
    
    args = parser.parse_args()
    
    if args.validate:
        # 验证 Cookie
        validator = CookieValidator()
        validator.full_check()
    elif args.schedule:
        # 启动定时任务
        scheduler_main()
    else:
        # 运行同步
        crawl_leetcode_notes()


if __name__ == "__main__":
    main()
