# Peek at Cursor Plugin Anatomy hook logs (Windows PowerShell)
# Run from project root: .\.cursor\hooks\peek-hooks.ps1
$LogDir = ".cursor/hooks/logs"
if (-not (Test-Path $LogDir)) {
    Write-Host "No logs yet. Open Cursor, start an Agent Chat, edit a file, or run the auto-fix skill." -ForegroundColor Yellow
    exit 0
}

Get-ChildItem (Join-Path $LogDir "*.log") -ErrorAction SilentlyContinue | ForEach-Object {
    Write-Host ""
    Write-Host "=== $($_.Name) ===" -ForegroundColor Cyan
    Get-Content $_.FullName -Tail 12 -ErrorAction SilentlyContinue
}
