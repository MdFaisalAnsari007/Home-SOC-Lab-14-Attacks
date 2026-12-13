
# ============================================================
# ATTACK 06 - REGISTRY MODIFICATION
# MITRE ATT&CK: T1112
# Controlled SOC Analyst Home Lab
# ============================================================

$Marker = "SOC-LAB-T1112-FRESH-20261210"

$P = "$env:USERPROFILE\Documents\SOC-Analyst-Portfolio\Attack-06-Registry-Modification"

$RegPath = "HKCU:\Software\SOC-Lab\Attack06"

$EvidencePath = "$P\02-Evidence-Collection"

$TranscriptPath = "$P\01-Attack-Simulation\registry-execution-transcript.txt"

Start-Transcript -Path $TranscriptPath -Force

Write-Host "============================================"
Write-Host " ATTACK 06 - REGISTRY MODIFICATION"
Write-Host " MITRE ATT&CK T1112"
Write-Host "============================================"

Write-Host "Marker: $Marker"
Write-Host "Hostname: $env:COMPUTERNAME"
Write-Host "User: $env:USERDOMAIN\$env:USERNAME"
Write-Host "Time: $(Get-Date -Format o)"

Write-Host "`n[1] Creating controlled test registry key"

New-Item -Path $RegPath -Force | Out-Null

Write-Host "Registry path: $RegPath"

Write-Host "`n[2] Creating initial registry values"

New-ItemProperty `
    -Path $RegPath `
    -Name "LabMarker" `
    -Value $Marker `
    -PropertyType String `
    -Force | Out-Null

New-ItemProperty `
    -Path $RegPath `
    -Name "InvestigationStatus" `
    -Value "INITIAL" `
    -PropertyType String `
    -Force | Out-Null

New-ItemProperty `
    -Path $RegPath `
    -Name "TestSetting" `
    -Value 0 `
    -PropertyType DWord `
    -Force | Out-Null

Write-Host "Initial registry values created."

Write-Host "`n[3] Modifying registry values"

Set-ItemProperty `
    -Path $RegPath `
    -Name "InvestigationStatus" `
    -Value "SOC-INVESTIGATION-TEST"

Set-ItemProperty `
    -Path $RegPath `
    -Name "TestSetting" `
    -Value 1

Write-Host "Registry values modified."

Write-Host "`n[4] Reading final registry contents"

Get-ItemProperty -Path $RegPath |
Format-List *

Write-Host "`n[5] Exporting registry evidence"

$RegExport = "$EvidencePath\Registry-Export.reg"

reg.exe export "HKCU\Software\SOC-Lab\Attack06" $RegExport /y

Write-Host "`n[6] Recording final execution details"

Write-Host "Marker: $Marker"
Write-Host "Registry path: $RegPath"
Write-Host "User: $env:USERDOMAIN\$env:USERNAME"
Write-Host "Hostname: $env:COMPUTERNAME"
Write-Host "Completion time: $(Get-Date -Format o)"

Write-Host "`nRegistry modification simulation completed."

Write-Host "============================================"

Stop-Transcript
