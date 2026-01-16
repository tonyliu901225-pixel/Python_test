#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
小红书发现页笔记标题抓取 Streamlit Web 应用
"""

import streamlit as st
import requests
from bs4 import BeautifulSoup
import pandas as pd
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.common.by import By
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from selenium.webdriver.common.keys import Keys
from webdriver_manager.chrome import ChromeDriverManager
import time
import json
import re
import os
from urllib.parse import urlencode, quote
import zipfile
from io import BytesIO
import pickle

# ==================== 配置区域 ====================
# 小红书相关 URL
BASE_URL = "https://www.xiaohongshu.com"
DISCOVER_URL = "https://www.xiaohongshu.com/explore"
SEARCH_URL = "https://www.xiaohongshu.com/search_result"

# User-Agent: 模拟真实浏览器访问
USER_AGENT = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

# ==================== Cookie 管理函数 ====================

COOKIE_FILE = "xiaohongshu_cookie.pkl"

def save_cookie(cookie):
    """保存 Cookie 到文件"""
    try:
        with open(COOKIE_FILE, 'wb') as f:
            pickle.dump(cookie, f)
        return True
    except Exception as e:
        st.error(f"保存 Cookie 失败：{str(e)}")
        return False

def load_cookie():
    """从文件加载 Cookie"""
    try:
        if os.path.exists(COOKIE_FILE):
            with open(COOKIE_FILE, 'rb') as f:
                return pickle.load(f)
    except:
        pass
    return None

def delete_cookie():
    """删除保存的 Cookie 文件"""
    try:
        if os.path.exists(COOKIE_FILE):
            os.remove(COOKIE_FILE)
            return True
    except:
        pass
    return False

def get_cookie_automatically():
    """
    使用 Selenium 自动打开浏览器并获取 Cookie
    
    返回:
        tuple: (cookie字符串, 错误信息)
    """
    try:
        # 配置 Chrome 选项
        chrome_options = Options()
        chrome_options.add_argument('--no-sandbox')
        chrome_options.add_argument('--disable-dev-shm-usage')
        chrome_options.add_argument('--disable-blink-features=AutomationControlled')
        chrome_options.add_experimental_option("excludeSwitches", ["enable-automation"])
        chrome_options.add_experimental_option('useAutomationExtension', False)
        chrome_options.add_argument(f'user-agent={USER_AGENT}')
        
        # 创建 WebDriver（使用 webdriver-manager 自动管理 ChromeDriver）
        try:
            service = Service(ChromeDriverManager().install())
            driver = webdriver.Chrome(service=service, options=chrome_options)
        except Exception as e:
            return None, f"❌ 无法启动 Chrome 浏览器：{str(e)}\n\n💡 请确保：\n1. 已安装 Chrome 浏览器\n2. 网络连接正常（需要下载 ChromeDriver）"
        
        try:
            # 访问小红书登录页
            driver.get("https://www.xiaohongshu.com")
            time.sleep(3)
            
            # 等待用户登录（检测是否跳转到发现页或主页）
            max_wait_time = 300  # 5分钟
            start_time = time.time()
            check_interval = 3  # 每3秒检查一次
            
            while time.time() - start_time < max_wait_time:
                cookies = driver.get_cookies()
                current_url = driver.current_url
                
                # 检查是否已经登录（有足够的 cookies）
                if cookies and len(cookies) >= 5:
                    # 尝试访问发现页验证登录状态
                    try:
                        driver.get(DISCOVER_URL)
                        time.sleep(2)
                        
                        # 再次检查 cookies
                        cookies = driver.get_cookies()
                        if cookies and len(cookies) >= 5:
                            # 将 cookies 转换为字符串格式
                            cookie_str = "; ".join([f"{c['name']}={c['value']}" for c in cookies])
                            # 保存 Cookie 到文件
                            save_cookie(cookie_str)
                            driver.quit()
                            return cookie_str, None
                    except:
                        pass
                
                time.sleep(check_interval)
            
            driver.quit()
            return None, "⏱️ 超时：请在5分钟内完成登录，或检查网络连接"
            
        except Exception as e:
            try:
                driver.quit()
            except:
                pass
            return None, f"❌ 获取 Cookie 时出错：{str(e)}"
            
    except Exception as e:
        return None, f"❌ 发生错误：{str(e)}\n\n💡 提示：如果遇到 ChromeDriver 相关问题，可以运行：\npip install webdriver-manager"

# ==================== 抓取函数 ====================

def create_driver(cookie):
    """
    创建配置好的 WebDriver
    
    参数:
        cookie: Cookie 字符串
    
    返回:
        WebDriver 实例
    """
    chrome_options = Options()
    chrome_options.add_argument('--no-sandbox')
    chrome_options.add_argument('--disable-dev-shm-usage')
    chrome_options.add_argument('--disable-blink-features=AutomationControlled')
    chrome_options.add_experimental_option("excludeSwitches", ["enable-automation"])
    chrome_options.add_experimental_option('useAutomationExtension', False)
    chrome_options.add_argument(f'user-agent={USER_AGENT}')
    
    service = Service(ChromeDriverManager().install())
    driver = webdriver.Chrome(service=service, options=chrome_options)
    
    # 设置 Cookie
    if cookie:
        driver.get(BASE_URL)
        time.sleep(2)
        # 解析 Cookie 字符串并添加到浏览器
        cookie_dict = {}
        for item in cookie.split(';'):
            if '=' in item:
                key, value = item.strip().split('=', 1)
                cookie_dict[key] = value
        
        for name, value in cookie_dict.items():
            try:
                driver.add_cookie({'name': name, 'value': value, 'domain': '.xiaohongshu.com'})
            except:
                pass
    
    return driver

def fetch_xiaohongshu_data(cookie, keyword=None, sort_type="general", note_type="all", page_size=20):
    """
    抓取小红书笔记数据（支持搜索和筛选）- 使用 Selenium 直接提取元素
    
    参数:
        cookie: Cookie 字符串
        keyword: 搜索关键词（None 则抓取发现页）
        sort_type: 排序方式 ("general"=综合, "time_descending"=最新, "popularity_descending"=最热)
        note_type: 笔记类型 ("all"=全部, "normal"=图文, "video"=视频)
        page_size: 抓取数量
    
    返回:
        tuple: (数据列表, 错误信息字符串, 状态信息字典)
    """
    if not cookie or not cookie.strip():
        return None, "❌ 错误：请先获取 Cookie！", None
    
    driver = None
    try:
        driver = create_driver(cookie)
        
        # 构建搜索 URL
        if keyword:
            # 搜索页面 - 使用正确的搜索 URL
            url = f"{BASE_URL}/search_result?keyword={quote(keyword)}"
        else:
            # 发现页
            url = DISCOVER_URL
        
        driver.get(url)
        time.sleep(8)  # 等待页面加载
        
        # 如果是搜索页面，等待搜索结果加载
        if keyword:
            try:
                WebDriverWait(driver, 10).until(
                    EC.presence_of_element_located((By.TAG_NAME, "body"))
                )
            except:
                pass
        
        # 滚动页面加载更多内容
        for i in range(5):
            driver.execute_script("window.scrollTo(0, document.body.scrollHeight);")
            time.sleep(3)
        
        # 使用 Selenium 直接提取元素（先拿到 note_url，再可选“深度抓取”详情页）
        notes_data = []
        
        # 方法1: 尝试从页面中查找笔记卡片元素
        try:
            # 等待笔记卡片出现
            time.sleep(3)
            
            # 查找所有可能的笔记容器
            note_elements = driver.find_elements(By.CSS_SELECTOR, 
                "div[class*='note-item'], div[class*='feed-item'], div[class*='note-card'], article, div[class*='card']")
            
            if not note_elements:
                # 尝试其他选择器
                note_elements = driver.find_elements(By.XPATH, 
                    "//div[contains(@class, 'note') or contains(@class, 'card') or contains(@class, 'item')]")
            
            for idx, element in enumerate(note_elements[:page_size * 2]):
                try:
                    note_info = extract_note_from_selenium_element(driver, element, idx)
                    if note_info and note_info.get('title') and note_info['title'] != '温馨提示':
                        notes_data.append(note_info)
                except Exception as e:
                    continue
        except Exception as e:
            pass
        
        # 方法2: 尝试从页面源码中提取 JSON 数据
        if not notes_data or len(notes_data) < 2:
            try:
                page_source = driver.page_source
                soup = BeautifulSoup(page_source, 'html.parser')
                
                # 查找包含数据的 script 标签
                scripts = soup.find_all('script')
                for script in scripts:
                    if script.string and ('note' in script.string.lower() or 'items' in script.string.lower()):
                        try:
                            # 尝试提取 window.__INITIAL_STATE__ 或类似的数据
                            if '__INITIAL_STATE__' in script.string or 'window.__webpack' in script.string:
                                # 查找 JSON 数据
                                json_patterns = [
                                    r'window\.__INITIAL_STATE__\s*=\s*({.*?});',
                                    r'"items"\s*:\s*\[(.*?)\]',
                                    r'"notes"\s*:\s*\[(.*?)\]'
                                ]
                                
                                for pattern in json_patterns:
                                    matches = re.finditer(pattern, script.string, re.DOTALL)
                                    for match in matches:
                                        try:
                                            data_str = match.group(1) if match.groups() else match.group(0)
                                            # 尝试解析 JSON
                                            if data_str.startswith('{'):
                                                data = json.loads(data_str)
                                                notes = extract_notes_from_json(data)
                                                if notes:
                                                    notes_data.extend(notes[:page_size])
                                                    break
                                        except:
                                            continue
                        except:
                            continue
            except:
                pass
        
        # 方法3: 使用更通用的方法提取可见元素
        if not notes_data or len(notes_data) < 2:
            try:
                # 查找所有包含文本的 div
                all_divs = driver.find_elements(By.TAG_NAME, "div")
                seen_titles = set()
                
                for div in all_divs:
                    try:
                        text = div.text.strip()
                        # 查找可能是标题的文本（长度合理，不是导航文本）
                        if text and 5 < len(text) < 100 and text not in seen_titles:
                            # 检查是否包含数字（可能是互动数据）
                            has_numbers = bool(re.search(r'\d+', text))
                            if has_numbers or len(text) > 10:
                                # 尝试提取互动数据
                                likes = extract_number_from_text(text)
                                
                                # 查找附近的图片
                                cover_url = ""
                                try:
                                    img = div.find_element(By.TAG_NAME, "img")
                                    cover_url = img.get_attribute("src") or img.get_attribute("data-src") or ""
                                except:
                                    pass
                                
                                if text and text != '温馨提示':
                                    note_info = {
                                        'title': text[:50] if len(text) > 50 else text,
                                        'desc': '',
                                        'likes': likes,
                                        'collects': 0,
                                        'comments': 0,
                                        'cover_url': cover_url,
                                        'note_id': f'note_{len(notes_data)}',
                                        'user': ''
                                    }
                                    if note_info['title'] not in seen_titles:
                                        notes_data.append(note_info)
                                        seen_titles.add(note_info['title'])
                                        
                                        if len(notes_data) >= page_size:
                                            break
                    except:
                        continue
            except:
                pass
        
        driver.quit()
        
        # 去重（优先用 note_url，其次 title）
        unique_notes = []
        seen = set()
        for note in notes_data:
            title = note.get('title', '')
            note_url = note.get('note_url', '') or ''
            key = note_url if note_url else title
            if title and key and key not in seen and title != '温馨提示':
                unique_notes.append(note)
                seen.add(key)
        
        status_info = {
            "notes_count": len(unique_notes),
            "keyword": keyword or "发现页"
        }

        return unique_notes[:page_size], None, status_info
        
    except Exception as e:
        if driver:
            try:
                driver.quit()
            except:
                pass
        import traceback
        return None, f"❌ 发生错误：{type(e).__name__}: {str(e)}\n{traceback.format_exc()}", None

def extract_note_from_selenium_element(driver, element, idx):
    """从 Selenium 元素中提取笔记信息"""
    try:
        title = ""
        desc = ""
        likes = 0
        collects = 0
        comments = 0
        cover_url = ""
        user = ""
        
        # 提取标题
        try:
            title_elem = element.find_element(By.CSS_SELECTOR, 
                "h1, h2, h3, div[class*='title'], span[class*='title'], a[class*='title']")
            title = title_elem.text.strip()
        except:
            # 如果没有找到标题元素，尝试从元素文本中提取
            text = element.text.strip()
            lines = text.split('\n')
            if lines:
                title = lines[0][:100]
        
        # 提取描述
        try:
            desc_elem = element.find_element(By.CSS_SELECTOR, 
                "p[class*='desc'], div[class*='desc'], span[class*='desc']")
            desc = desc_elem.text.strip()
        except:
            pass
        
        # 提取笔记链接（用于后续详情页抓取）
        note_url = ""
        try:
            a = element.find_element(By.CSS_SELECTOR, "a[href]")
            href = a.get_attribute("href") or ""
            if href:
                if href.startswith("/"):
                    href = BASE_URL + href
                if href.startswith("http"):
                    note_url = href
        except:
            pass

        # 提取互动数据（卡片上的数字经常包含年份/无关数字，这里仅做弱兜底）
        text = element.text or ""
        likes = extract_number_from_text(text)
        
        # 提取封面（优先找 cover 图片，避免抓到头像 sns-avatar）
        try:
            img = None
            try:
                img = element.find_element(By.CSS_SELECTOR, "img[class*='cover'], img[class*='img'], img")
            except:
                img = element.find_element(By.TAG_NAME, "img")
            cover_url = (img.get_attribute("src") or img.get_attribute("data-src") or "").strip()
            if cover_url and not cover_url.startswith('http'):
                cover_url = BASE_URL + cover_url if cover_url.startswith('/') else ""
            # 过滤头像域名/路径
            if "sns-avatar" in cover_url or "/avatar/" in cover_url:
                cover_url = ""
        except:
            pass
        
        if title and title != '温馨提示':
            return {
                'title': title,
                'desc': desc,
                'likes': likes,
                'collects': collects,
                'comments': comments,
                'cover_url': cover_url,
                'note_id': f'note_{idx}',
                'user': user,
                'note_url': note_url
            }
    except:
        pass
    return None

def extract_number_from_text(text):
    """从文本中提取数字（点赞数等）"""
    if not text:
        return 0
    # 过滤明显的年份，避免把“2025”之类当点赞
    if re.search(r'\b(19\d{2}|20\d{2})\b', text):
        # 如果文本里只有年份，直接返回 0；否则继续尝试抓“赞/收藏/评论”这类更明确的数字
        pass
    # 查找数字模式（优先带语义的）
    patterns = [
        r'(\d+)\s*赞',
        r'(\d+)\s*收藏',
        r'(\d+)\s*评论'
    ]
    for pattern in patterns:
        match = re.search(pattern, text)
        if match:
            num = float(match.group(1))
            if '万' in text or 'w' in text.lower():
                num *= 10000
            elif 'k' in text.lower() or '千' in text:
                num *= 1000
            return int(num)
    # 兜底：抓一个“像数量”的数字，但排除年份区间
    match = re.search(r'(\d+\.?\d*)\s*([万千wk])?', text, re.I)
    if match:
        num = float(match.group(1))
        if 1900 <= num <= 2100:
            return 0
        unit = (match.group(2) or "").lower()
        if unit in ("万", "w"):
            num *= 10000
        elif unit in ("千", "k"):
            num *= 1000
        return int(num)
    return 0

def fetch_note_detail(note_url: str, cookie: str):
    """
    通过 requests 打开笔记详情页，尽量从页面内的 JSON/脚本里提取结构化字段：
    标题、文案、互动数据、封面
    """
    if not note_url:
        return None
    headers = {
        "User-Agent": USER_AGENT,
        "Cookie": cookie,
        "Referer": BASE_URL,
        "Accept": "text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,*/*;q=0.8",
        "Accept-Language": "zh-CN,zh;q=0.9",
    }
    try:
        resp = requests.get(note_url, headers=headers, timeout=15)
        if resp.status_code != 200:
            return None
        html = resp.text

        # 常见：window.__INITIAL_STATE__ = {...};
        m = re.search(r'window\.__INITIAL_STATE__\s*=\s*({.*?})\s*;\s*</script>', html, re.DOTALL)
        data = None
        if m:
            try:
                data = json.loads(m.group(1))
            except:
                data = None

        if data:
            notes = extract_notes_from_json(data)
            if notes:
                n = notes[0]
                # 补一个更稳的 cover：如果 cover 是 dict，尝试多层字段
                cover = n.get("cover_url", "")
                if isinstance(cover, dict):
                    cover = cover.get("url", "") or ""
                return {
                    "title": n.get("title", ""),
                    "desc": n.get("desc", ""),
                    "likes": n.get("likes", 0),
                    "collects": n.get("collects", 0),
                    "comments": n.get("comments", 0),
                    "cover_url": cover or "",
                    "user": n.get("user", ""),
                }

        # 兜底：用 soup 抓 meta/标题
        soup = BeautifulSoup(html, "html.parser")
        title = (soup.title.get_text(strip=True) if soup.title else "")[:100]
        return {"title": title, "desc": "", "likes": 0, "collects": 0, "comments": 0, "cover_url": "", "user": ""}
    except:
        return None

def extract_notes_from_json(data):
    """从 JSON 数据中提取笔记列表"""
    notes = []
    try:
        # 递归查找 notes 或 items
        def find_notes(obj, path=[]):
            if isinstance(obj, dict):
                if 'notes' in obj:
                    return obj['notes']
                if 'items' in obj:
                    items = obj['items']
                    if isinstance(items, list):
                        return [item.get('note', item.get('note_card', item)) for item in items if 'note' in item or 'note_card' in item]
                for key, value in obj.items():
                    result = find_notes(value, path + [key])
                    if result:
                        return result
            elif isinstance(obj, list):
                for item in obj:
                    result = find_notes(item, path)
                    if result:
                        return result
            return None
        
        notes_data = find_notes(data)
        if notes_data:
            for note in notes_data:
                if isinstance(note, dict):
                    note_info = extract_note_info(note)
                    if note_info.get('title'):
                        notes.append(note_info)
    except:
        pass
    return notes

def extract_note_info(note):
    """
    从笔记 JSON 数据中提取信息
    """
    try:
        return {
            'title': note.get('title', '') or note.get('display_title', ''),
            'desc': note.get('desc', '') or note.get('description', ''),
            'likes': note.get('liked_count', 0) or note.get('likes', 0),
            'collects': note.get('collected_count', 0) or note.get('collects', 0),
            'comments': note.get('comments_count', 0) or note.get('comments', 0),
            'cover_url': note.get('cover', {}).get('url', '') if isinstance(note.get('cover'), dict) else note.get('cover', ''),
            'note_id': note.get('note_id', '') or note.get('id', ''),
            'user': note.get('user', {}).get('nickname', '') if isinstance(note.get('user'), dict) else ''
        }
    except:
        return {
            'title': '',
            'desc': '',
            'likes': 0,
            'collects': 0,
            'comments': 0,
            'cover_url': '',
            'note_id': '',
            'user': ''
        }

def extract_note_from_element(element, idx):
    """
    从 HTML 元素中提取笔记信息（备用方案）
    """
    try:
        title = ''
        desc = ''
        likes = 0
        collects = 0
        comments = 0
        cover_url = ''
        
        # 提取标题
        title_elem = element.find(['h1', 'h2', 'h3', 'div'], class_=re.compile(r'title', re.I))
        if title_elem:
            title = title_elem.get_text(strip=True)
        
        # 提取描述
        desc_elem = element.find(['p', 'div', 'span'], class_=re.compile(r'desc|content', re.I))
        if desc_elem:
            desc = desc_elem.get_text(strip=True)
        
        # 提取互动数据
        like_elem = element.find(string=re.compile(r'赞|like', re.I))
        if like_elem:
            like_text = like_elem.parent.get_text() if like_elem.parent else ''
            likes = extract_number(like_text)
        
        # 提取封面
        img_elem = element.find('img')
        if img_elem:
            cover_url = img_elem.get('src', '') or img_elem.get('data-src', '')
        
        if title:
            return {
                'title': title,
                'desc': desc,
                'likes': likes,
                'collects': collects,
                'comments': comments,
                'cover_url': cover_url,
                'note_id': f'note_{idx}',
                'user': ''
            }
    except:
        pass
    return None

def extract_number(text):
    """
    从文本中提取数字（支持万、k等单位）
    """
    if not text:
        return 0
    text = text.replace(',', '').replace('，', '')
    match = re.search(r'(\d+\.?\d*)[万千wk]?', text)
    if match:
        num = float(match.group(1))
        if '万' in text or 'w' in text.lower():
            num *= 10000
        elif 'k' in text.lower() or '千' in text:
            num *= 1000
        return int(num)
    match = re.search(r'(\d+)', text)
    return int(match.group(1)) if match else 0

def download_covers(notes_data, cookie):
    """
    下载封面图片
    
    参数:
        notes_data: 笔记数据列表
        cookie: Cookie 字符串
    
    返回:
        zip 文件的字节数据
    """
    if not notes_data:
        return None
    
    zip_buffer = BytesIO()
    headers = {
        "User-Agent": USER_AGENT,
        "Cookie": cookie,
        "Referer": BASE_URL
    }
    
    with zipfile.ZipFile(zip_buffer, 'w', zipfile.ZIP_DEFLATED) as zip_file:
        for idx, note in enumerate(notes_data):
            cover_url = note.get('cover_url', '')
            if cover_url:
                try:
                    # 处理相对 URL
                    if cover_url.startswith('//'):
                        cover_url = 'https:' + cover_url
                    elif cover_url.startswith('/'):
                        cover_url = BASE_URL + cover_url
                    
                    response = requests.get(cover_url, headers=headers, timeout=10)
                    if response.status_code == 200:
                        # 获取文件扩展名
                        ext = '.jpg'
                        if '.png' in cover_url:
                            ext = '.png'
                        elif '.webp' in cover_url:
                            ext = '.webp'
                        
                        filename = f"{idx+1}_{note.get('title', 'note')[:20]}{ext}"
                        # 清理文件名中的非法字符
                        filename = re.sub(r'[<>:"/\\|?*]', '_', filename)
                        zip_file.writestr(filename, response.content)
                except:
                    continue
    
    zip_buffer.seek(0)
    return zip_buffer.getvalue()

# ==================== Streamlit UI ====================

def main():
    # 设置页面标题和配置
    st.set_page_config(
        page_title="小红书标题抓取器",
        page_icon="📝",
        layout="wide"
    )
    
    # 大标题
    st.title("📝 小红书标题抓取器")
    st.markdown("---")
    
    # 初始化 session_state 并加载保存的 Cookie
    if 'cookie' not in st.session_state:
        saved_cookie = load_cookie()
        st.session_state.cookie = saved_cookie
        if saved_cookie:
            st.success("✅ 已自动加载保存的 Cookie，可以直接开始抓取！")
    
    # 显示当前 Cookie 状态
    if st.session_state.cookie:
        st.success("✅ Cookie 已获取，可以直接开始抓取")
        with st.expander("🔍 查看当前 Cookie（前100字符）", expanded=False):
            st.code(st.session_state.cookie[:100] + "...", language=None)
        col1, col2 = st.columns(2)
        with col1:
            if st.button("🗑️ 清除 Cookie（仅清除内存）", use_container_width=True):
                st.session_state.cookie = None
                st.rerun()
        with col2:
            if st.button("🗑️ 清除 Cookie（包括文件）", use_container_width=True):
                st.session_state.cookie = None
                delete_cookie()
                st.success("✅ Cookie 已清除")
                st.rerun()
    else:
        st.info("💡 点击下方按钮，程序会自动打开浏览器并获取 Cookie（只需登录一次，Cookie 会自动保存）")
    
    st.markdown("---")
    
    # Cookie 获取按钮
    if st.button("🔑 自动获取 Cookie", type="primary", use_container_width=True):
        with st.spinner("🔄 正在打开浏览器，请稍候..."):
            cookie, error_msg = get_cookie_automatically()
            if error_msg:
                st.error(error_msg)
            elif cookie:
                st.session_state.cookie = cookie
                st.success("✅ Cookie 获取成功并已保存！下次启动会自动加载，无需重复登录")
                st.rerun()
    
    st.markdown("---")
    
    # 搜索和筛选区域
    st.subheader("🔍 搜索与筛选")
    
    # 关键词搜索
    keyword = st.text_input("🔎 搜索关键词（留空则抓取发现页）", placeholder="输入要搜索的关键词，例如：美食、旅游等")
    
    # 筛选条件
    col1, col2, col3 = st.columns(3)
    
    with col1:
        sort_type = st.selectbox(
            "📊 排序方式",
            ["general", "time_descending", "popularity_descending"],
            format_func=lambda x: {"general": "综合排序", "time_descending": "最新发布", "popularity_descending": "最热"}.get(x, x)
        )
    
    with col2:
        note_type = st.selectbox(
            "📝 笔记类型",
            ["all", "normal", "video"],
            format_func=lambda x: {"all": "全部", "normal": "图文", "video": "视频"}.get(x, x)
        )
    
    with col3:
        page_size = st.number_input("📄 抓取数量", min_value=5, max_value=100, value=20, step=5)

    # 深度抓取（详情页）
    deep_fetch = st.checkbox(
        "🔎 深度抓取：打开每条笔记详情页提取【文案/互动数据/封面】（更准确但更慢）",
        value=True,
        help="如果你发现表格里点赞/封面不准，建议开启。数量建议 ≤ 30。"
    )
    
    st.markdown("---")
    
    # 开始抓取按钮
    if st.button("🚀 开始抓取", type="primary", use_container_width=True):
        if not st.session_state.cookie:
            st.error("❌ 请先获取 Cookie！")
        else:
            # 显示加载状态
            with st.spinner("🔄 正在抓取数据，请稍候（这可能需要一些时间）..."):
                notes_data, error_msg, status_info = fetch_xiaohongshu_data(
                    st.session_state.cookie,
                    keyword=keyword if keyword else None,
                    sort_type=sort_type,
                    note_type=note_type,
                    page_size=page_size
                )

                # 深度抓取：用详情页数据补全/纠正字段
                if notes_data and deep_fetch:
                    enriched = []
                    for n in notes_data:
                        note_url = n.get("note_url", "")
                        detail = fetch_note_detail(note_url, st.session_state.cookie) if note_url else None
                        if detail:
                            merged = {**n, **detail}
                            merged["note_url"] = note_url
                            enriched.append(merged)
                        else:
                            enriched.append(n)
                    notes_data = enriched
            
            # 保存到 session_state
            if notes_data:
                st.session_state.notes_data = notes_data
            
            # 显示结果
            if error_msg:
                st.error(error_msg)
            else:
                if notes_data and len(notes_data) > 0:
                    # 显示成功信息和统计
                    st.success(f"✅ 抓取成功！找到 {len(notes_data)} 条笔记")
                    
                    if status_info:
                        col1, col2 = st.columns(2)
                        with col1:
                            st.metric("笔记数量", status_info["notes_count"])
                        with col2:
                            st.metric("搜索关键词", status_info["keyword"])
                    
                    st.markdown("---")
                    
                    # 创建 DataFrame 并显示表格
                    df_data = []
                    for idx, note in enumerate(notes_data, 1):
                        df_data.append({
                            "序号": idx,
                            "标题": note.get('title', ''),
                            "文案": note.get('desc', '')[:100] + ('...' if len(note.get('desc', '')) > 100 else ''),
                            "点赞数": note.get('likes', 0),
                            "收藏数": note.get('collects', 0),
                            "评论数": note.get('comments', 0),
                            "作者": note.get('user', ''),
                            "封面URL": note.get('cover_url', ''),
                            "笔记链接": note.get('note_url', '')
                        })
                    
                    df = pd.DataFrame(df_data)
                    
                    st.subheader("📊 抓取到的笔记列表")
                    st.dataframe(
                        df,
                        use_container_width=True,
                        hide_index=True,
                        height=400
                    )
                    
                    # 下载按钮区域
                    col1, col2 = st.columns(2)
                    
                    with col1:
                        # CSV 下载
                        csv = df.to_csv(index=False, encoding='utf-8-sig')
                        st.download_button(
                            label="📥 下载 CSV 文件",
                            data=csv,
                            file_name=f"xiaohongshu_{keyword or 'discover'}.csv",
                            mime="text/csv",
                            use_container_width=True
                        )
                    
                    with col2:
                        # 封面图片下载
                        if st.button("🖼️ 下载封面图片", use_container_width=True):
                            with st.spinner("🔄 正在下载封面图片，请稍候..."):
                                zip_data = download_covers(notes_data, st.session_state.cookie)
                                if zip_data:
                                    st.download_button(
                                        label="📦 下载封面压缩包",
                                        data=zip_data,
                                        file_name=f"xiaohongshu_covers_{keyword or 'discover'}.zip",
                                        mime="application/zip",
                                        use_container_width=True,
                                        key="download_covers"
                                    )
                                else:
                                    st.warning("⚠️ 未找到可下载的封面图片")
                else:
                    st.warning("⚠️  未找到笔记数据，可能的原因：")
                    st.markdown("""
                    - 页面结构已变化，需要更新选择器
                    - 内容是通过 JavaScript 动态加载的，需要更多等待时间
                    - Cookie 已过期，需要重新获取
                    - 搜索关键词无结果
                    """)
                    
                    if status_info:
                        st.info(f"搜索关键词: {status_info.get('keyword', 'N/A')}")
    
    # 显示历史数据（如果存在）
    if 'notes_data' in st.session_state and st.session_state.notes_data:
        st.markdown("---")
        st.subheader("📋 历史数据")
        if st.button("🔄 刷新显示历史数据"):
            df_data = []
            for idx, note in enumerate(st.session_state.notes_data, 1):
                df_data.append({
                    "序号": idx,
                    "标题": note.get('title', ''),
                    "文案": note.get('desc', '')[:100] + ('...' if len(note.get('desc', '')) > 100 else ''),
                    "点赞数": note.get('likes', 0),
                    "收藏数": note.get('collects', 0),
                    "评论数": note.get('comments', 0),
                    "作者": note.get('user', ''),
                    "封面URL": note.get('cover_url', '')
                })
            
            df = pd.DataFrame(df_data)
            st.dataframe(df, use_container_width=True, hide_index=True, height=400)

if __name__ == "__main__":
    main()
