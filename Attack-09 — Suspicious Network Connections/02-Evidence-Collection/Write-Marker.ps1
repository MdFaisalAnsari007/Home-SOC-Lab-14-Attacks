$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"; Add-Content -Path "C:\SOC-Lab\scheduled-task-marker.txt" -Value "SOC-LAB-T1053.005 executed at $timestamp"
