$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$repoRoot = Split-Path -Parent $PSScriptRoot
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "   栖原月的博客 · 一键新建文章向导" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

$title = Read-Host "1. 请输入文章标题（例如：Git 常用排错笔记）"
if ([string]::IsNullOrWhiteSpace($title)) {
    $title = "未命名文章"
}

$defaultSlug = "post-" + (Get-Date -Format "yyyyMMdd-HHmm")
$slugInput = Read-Host "2. 请输入英文目录/网址短名（直接回车默认使用 $defaultSlug）"
if ([string]::IsNullOrWhiteSpace($slugInput)) {
    $slug = $defaultSlug
} else {
    $slug = ($slugInput.Trim().ToLower() -replace '[^a-z0-9\-]', '-') -replace '-+', '-'
    $slug = $slug.Trim('-')
    if ([string]::IsNullOrWhiteSpace($slug)) { $slug = $defaultSlug }
}

Write-Host "3. 请选择文章分类："
Write-Host "   [1] 技术指南 (guides) - 默认"
Write-Host "   [2] 学习笔记 (notes)"
Write-Host "   [3] 随笔     (essays)"
$catChoice = Read-Host "请输入编号 (1/2/3，直接回车选 1)"
switch ($catChoice.Trim()) {
    "2" { $category = "notes" }
    "3" { $category = "essays" }
    default { $category = "guides" }
}

$postDir = Join-Path $repoRoot "content\post\$slug"
if (Test-Path $postDir) {
    Write-Host ""
    Write-Host "提示：目录 content\post\$slug 已存在，为避免覆盖已停止创建。" -ForegroundColor Yellow
    Read-Host "按回车键退出"
    exit 1
}

New-Item -ItemType Directory -Force -Path $postDir | Out-Null
$dateStr = Get-Date -Format "yyyy-MM-ddTHH:mm:ss+08:00"
$safeTitle = $title.Replace('"', '\"')

$mdTemplate = @"
---
title: "$safeTitle"
description: ""
slug: "$slug"
date: $dateStr
categories:
    - $category
tags:
    - 
draft: false
---

在这里开始写正文……
"@

$indexPath = Join-Path $postDir "index.md"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($indexPath, $mdTemplate, $utf8NoBom)

Write-Host ""
Write-Host "已成功创建文章：$indexPath" -ForegroundColor Green
Write-Host "提示：如需添加封面图或正文配图，直接把图片拖进该文件夹即可（封面图在顶部加一行 image: 文件名.jpg）。" -ForegroundColor Gray
Start-Process explorer.exe -ArgumentList "/select,`"$indexPath`""
Start-Sleep -Seconds 1