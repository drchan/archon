$alertTerms = @("pairing","auth","ERROR","unauthorized","failed","access")

while ($true) {
    $date = Get-Date -Format "yyyy-MM-dd"
    $logPath = "C:\Users\scott\AppData\Local\Temp\openclaw\openclaw-$date.log"
    
    if (Test-Path $logPath) {
        Get-Content $logPath -Tail 10 | ForEach-Object {
            foreach ($term in $alertTerms) {
                if ($_ -match $term) {
                    $timestamp = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
                    "$timestamp ALERT: $_" | Tee-Object -FilePath "C:\Archon\logs\security.log" -Append
                }
            }
        }
    }
    Start-Sleep -Seconds 30
}