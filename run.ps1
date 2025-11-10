
$Port = 8000

# Try to find Python and start server
if (Get-Command python -ErrorAction SilentlyContinue) {
    Write-Host " Starting local server on http://localhost:$Port" -ForegroundColor Green
    Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Cyan
    python -m http.server $Port
} elseif (Get-Command python3 -ErrorAction SilentlyContinue) {
    Write-Host " Starting local server on http://localhost:$Port" -ForegroundColor Green
    Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Cyan
    python3 -m http.server $Port
} else {
    Write-Host " Python not found. Opening index.html directly..." -ForegroundColor Yellow
    Start-Process "index.html"
}
