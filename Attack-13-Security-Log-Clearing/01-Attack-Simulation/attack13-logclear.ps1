
# ============================================================
# ATTACK 13 - WINDOWS SECURITY LOG CLEARING ATTEMPT
# MITRE ATT&CK: T1070.001
# Controlled SOC Analyst Lab
# ============================================================

$Marker = "SOC-LAB-T1070.001-LOGCLEAR"

$EvidencePath = Join-Path $env:USERPROFILE `
    "Documents\Attack13-Evidence"

New-Item -ItemType Directory -Path $EvidencePath -Force |
    Out-Null

$OutputFile = Join-Path $EvidencePath `
    "attack13-execution-evidence.txt"

Start-Transcript -Path $OutputFile -Force

Write-Host "=========================================="
Write-Host " ATTACK 13 - SECURITY LOG CLEARING ATTEMPT"
Write-Host "=========================================="

Write-Host "`n[1] Lab identification"

Write-Host "Marker: $Marker"
Write-Host "Hostname: $env:COMPUTERNAME"
Write-Host "User: $env:USERDOMAIN\$env:USERNAME"
Write-Host "Time: $(Get-Date -Format o)"

Write-Host "`n[2] Checking execution privileges"

$Identity = [Security.Principal.WindowsIdentity]::GetCurrent()

$Principal = New-Object Security.Principal.WindowsPrincipal($Identity)

$IsAdmin = $Principal.IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator
)

Write-Host "Administrative token: $IsAdmin"

if ($IsAdmin) {
    Write-Warning "This script has an administrative token."
    Write-Warning "Aborting to protect the Security event log."
    Stop-Transcript
    exit 1
}

Write-Host "`n[3] Attempting Security log clearing"

Write-Host "Command: wevtutil.exe cl Security"

$Result = & "$env:SystemRoot\System32\wevtutil.exe" cl Security 2>&1

$ExitCode = $LASTEXITCODE

Write-Host "`n[4] Command output"

$Result | ForEach-Object {
    Write-Host $_
}

Write-Host "`n[5] Execution result"

Write-Host "Exit Code: $ExitCode"

if ($ExitCode -ne 0) {
    Write-Host "Result: Security log clearing attempt was denied or failed."
}
else {
    Write-Warning "Unexpected success. Stop further activity and investigate."
}

Write-Host "`nLab Marker: $Marker"

Write-Host "`n=========================================="
Write-Host " ATTACK 13 SIMULATION FINISHED"
Write-Host "=========================================="

Stop-Transcript
