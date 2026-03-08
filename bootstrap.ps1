# Archon Bootstrap Script
# Run on a fresh Windows 11 machine to deploy the Archon stack
# Prerequisites: Git, Node.js, Python, Ollama, CUDA Toolkit

param(
    [string]$GithubUser = "drchan",
    [string]$RepoName = "archon",
    [string]$OllamaModel = "qwen2.5:14b"
)

Write-Host "=== Archon Bootstrap ===" -ForegroundColor Cyan

# 1 - Clone repo
Write-Host "Cloning Archon repo..." -ForegroundColor Yellow
git clone "https://github.com/$GithubUser/$RepoName.git" "C:\Archon"
cd "C:\Archon"

# 2 - Install OpenClaw
Write-Host "Installing OpenClaw..." -ForegroundColor Yellow
npm install -g openclaw

# 3 - Pull Ollama model
Write-Host "Pulling $OllamaModel..." -ForegroundColor Yellow
ollama pull $OllamaModel

# 4 - Set Ollama environment
Write-Host "Configuring Ollama..." -ForegroundColor Yellow
[System.Environment]::SetEnvironmentVariable("OLLAMA_KEEP_ALIVE", "24h", "Machine")
[System.Environment]::SetEnvironmentVariable("OLLAMA_NUM_GPU", "99", "Machine")

# 5 - Copy config files to OpenClaw
Write-Host "Deploying Archon config..." -ForegroundColor Yellow
$agentDir = "$env:USERPROFILE\.openclaw\agents\main\agent"
New-Item -ItemType Directory -Path $agentDir -Force | Out-Null
Copy-Item "C:\Archon\AGENT.md" "$agentDir\AGENT.md" -Force
Copy-Item "C:\Archon\models.json" "$agentDir\models.json" -Force

# 6 - Install OpenClaw node service
Write-Host "Installing OpenClaw service..." -ForegroundColor Yellow
openclaw node install

# 7 - Set up log watcher task
Write-Host "Setting up log watcher..." -ForegroundColor Yellow
New-Item -ItemType Directory -Path "C:\Archon\logs" -Force | Out-Null
schtasks /Create /TN "Archon Log Watcher" /TR "powershell -ExecutionPolicy Bypass -WindowStyle Hidden -File C:\Archon\watch-logs.ps1" /SC ONLOGON /RU $env:USERNAME /F

Write-Host "=== Bootstrap complete ===" -ForegroundColor Green
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Run: openclaw configure (set up Telegram + auth)" -ForegroundColor White
Write-Host "2. Run: ollama serve" -ForegroundColor White
Write-Host "3. Run: openclaw gateway --force --port 18789" -ForegroundColor White