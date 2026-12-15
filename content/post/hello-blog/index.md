---
title: "开篇：欢迎来到栖原月的博客（附写作模板速查）"
description: "博客正式上线！本文同时作为日后写文章的 Markdown、数学公式与流程图排版速查模板。"
slug: "hello-blog"
date: 2026-12-15T17:00:00+08:00
image: cover.jpg
categories:
    - guides
tags:
    - 博客搭建
    - Hugo
    - Markdown
---

欢迎来到 **栖原月的博客**！站点基于 [Hugo](https://gohugo.io/) 与 [Stack](https://github.com/CaiJimmy/hugo-theme-stack) 主题构建，并通过 GitHub Actions 自动部署上线。

这篇文章既是第一篇开篇记录，也是一份**写作排版速查模板**——以后写新文章时，直接在 `content/post/` 下新建一个文件夹并放上 `index.md`（需要配图就放同目录下直接引用文件名），提交推送后即可自动发布。

## 1. 常用分类代号

在文章顶部 Frontmatter 的 `categories` 中可以直接填以下预设分类代号：

- `guides`：技术指南（绿标）
- `notes`：学习笔记（蓝标）
- `essays`：随笔（橙标）

## 2. 代码高亮示例

```python
def greet(name: str) -> str:
    return f"你好，欢迎来到{name}！"

if __name__ == "__main__":
    print(greet("栖原月的博客"))
```

## 3. KaTeX 数学公式示例

全站已默认开启 LaTeX 数学公式渲染：

- **行内公式**：例如黄金分割比 $\varphi = \dfrac{1+\sqrt{5}}{2} \approx 1.618$，以及质能方程 $E = mc^2$。
- **独立公式块**：

$$
f(x) = \int_{-\infty}^{\infty} \hat{f}(\xi)\, e^{2 \pi i \xi x}\, d\xi
$$

## 4. Mermaid 流程图示例

直接使用 `mermaid` 代码块即可自动渲染图表，并随深浅色主题自动切换配色：

```mermaid
flowchart LR
    A["本地编写 Markdown"] --> B["Git 提交并推送到 GitHub"]
    B --> C["GitHub Actions 云端编译"]
    C --> D["自动发布至 ardenyue.github.io"]
```
