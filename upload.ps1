$ErrorActionPreference = 'Stop'
$repo = 'E:\deepseek\Java练习'
Set-Location $repo
try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch {}

Write-Host '============================================' -ForegroundColor Cyan
Write-Host '  上传 Java 练习到 Gitee' -ForegroundColor Cyan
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
    Write-Host '没有新的修改，直接同步到 Gitee。'
}

Write-Host ''
Write-Host '正在上传...'
git push
if ($LASTEXITCODE -ne 0) {
    Write-Host ''
    Write-Host '上传失败：请检查网络，或把上面的错误截图发给老师/同学。' -ForegroundColor Red
    Read-Host '按回车关闭'
    exit 1
}

Write-Host ''
Write-Host '上传成功！' -ForegroundColor Green
Write-Host '仓库地址：https://gitee.com/ding-guobing/java-practice'
Write-Host ''
Read-Host '按回车关闭'
