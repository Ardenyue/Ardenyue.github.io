$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $repoRoot

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "   栖原月的博客 · 一键同步发布助手" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

function Invoke-GitWithRetry {
    param(
        [string[]]$GitArgs,
        [string]$ActionName,
        [int]$MaxAttempts = 3
    )
    for ($i = 1; $i -le $MaxAttempts; $i++) {
        Write-Host "-> 正在执行 $ActionName (第 $i/$MaxAttempts 次尝试)..." -ForegroundColor Gray
        & git @GitArgs
        if ($LASTEXITCODE -eq 0) {
            return $true
        }
        if ($i -lt $MaxAttempts) {
            Write-Host "   网络波动或连接被重置，3 秒后自动重试..." -ForegroundColor Yellow
            Start-Sleep -Seconds 3
        }
    }
    return $false
}

$statusLines = & git status --porcelain
if ($statusLines) {
    Write-Host "检测到以下文件有改动：" -ForegroundColor Green
    & git status -s
    Write-Host ""

    $defaultMsg = "更新博客内容 " + (Get-Date -Format "yyyy-MM-dd HH:mm")
    $inputMsg = Read-Host "请输入本次更新备注（直接按回车默认使用：$defaultMsg）"
    if ([string]::IsNullOrWhiteSpace($inputMsg)) {
        $commitMsg = $defaultMsg
    } else {
        $commitMsg = $inputMsg.Trim()
    }

    & git add -A
    & git commit -m $commitMsg
    if ($LASTEXITCODE -ne 0) {
        Write-Host "提交失败，请检查上方提示信息。" -ForegroundColor Red
        Read-Host "按回车键退出"
        exit 1
    }
} else {
    Write-Host "本地没有未提交的新改动，继续检查是否需要与云端同步..." -ForegroundColor Gray
}

Write-Host ""
if (-not (Invoke-GitWithRetry -GitArgs @("pull", "--rebase") -ActionName "拉取云端最新记录")) {
    Write-Host ""
    Write-Host "拉取云端记录失败（可能是当前网络无法访问 GitHub 或存在文件冲突）。" -ForegroundColor Red
    Read-Host "按回车键退出"
    exit 1
}

Write-Host ""
if (-not (Invoke-GitWithRetry -GitArgs @("push") -ActionName "推送至 GitHub 上线")) {
    Write-Host ""
    Write-Host "推送失败，请稍后重新双击「一键发布.bat」再试（你的本地提交已安全保存，不会丢失）。" -ForegroundColor Red
    Read-Host "按回车键退出"
    exit 1
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Host "  发布成功！云端正在自动编译网页" -ForegroundColor Green
Write-Host "  约 1~2 分钟后刷新 https://ardenyue.github.io/ 即可查看" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Read-Host "按回车键关闭窗口"