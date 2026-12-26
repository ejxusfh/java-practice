$ErrorActionPreference = 'Stop'
$repo = 'E:\deepseek\Java练习'
Set-Location $repo
try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch {}

Write-Host '============================================' -ForegroundColor Cyan
Write-Host '  上传 Java 练习到 Gitee + GitHub' -ForegroundColor Cyan
Write-Host '============================================' -ForegroundColor Cyan
Write-Host ''

git add -A
$changes = git status --porcelain
if ($changes) {
    $msg = Read-Host '请输入这次修改说明（直接回车 = 更新 Java 练习）'
    if ([string]::IsNullOrWhiteSpace($msg)) { $msg = '更新 Java 练习' }
    git commit -m $msg
    if ($LASTEXITCODE -ne 0) {
        Write-Host ''
        Write-Host '提交失败，请把上面的错误截图发给老师/同学。' -ForegroundColor Red
        Read-Host '按回车关闭'
        exit 1
    }
} else {
    Write-Host '没有新的修改，直接同步到 Gitee 和 GitHub。'
}

Write-Host ''
Write-Host '正在上传到 Gitee...'
git push origin main
$okGitee = ($LASTEXITCODE -eq 0)

Write-Host ''
Write-Host '正在上传到 GitHub...'
git push github main
$okGitHub = ($LASTEXITCODE -eq 0)

Write-Host ''
if ($okGitee -and $okGitHub) {
    Write-Host '上传成功！两个仓库都已更新。' -ForegroundColor Green
} elseif ($okGitee) {
    Write-Host 'Gitee 上传成功；GitHub 上传失败（请检查网络后重试）。' -ForegroundColor Yellow
} elseif ($okGitHub) {
    Write-Host 'GitHub 上传成功；Gitee 上传失败（请检查网络后重试）。' -ForegroundColor Yellow
} else {
    Write-Host '两个仓库都上传失败：请检查网络，或把上面的错误截图发给老师/同学。' -ForegroundColor Red
}
Write-Host 'Gitee ：https://gitee.com/ding-guobing/java-practice'
Write-Host 'GitHub：https://github.com/ejxusfh/java-practice'
Write-Host ''
Read-Host '按回车关闭'
if (-not ($okGitee -and $okGitHub)) { exit 1 }
