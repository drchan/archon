$env:OLLAMA_API_KEY = "ollama"
$env:OLLAMA_BASE_URL = "http://127.0.0.1:11434"
$env:OLLAMA_KEEP_ALIVE = "24h"
$env:OLLAMA_NUM_GPU = "99"
Start-Process "ollama" -ArgumentList "serve" -WindowStyle Hidden
Start-Sleep -Seconds 5
openclaw gateway --force --port 18789
