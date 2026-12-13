
# SOC LAB - ATTACK 03
# Suspicious PowerShell Execution
# MITRE ATT&CK: T1059.001

$LabMarker = "SOC-LAB-T1059-20261120-A"

Write-Host "========================================"
Write-Host "SOC LAB - Suspicious PowerShell Execution"
Write-Host "========================================"

Write-Host "Lab Marker: $LabMarker"

# Collect basic system information
$ComputerName = $env:COMPUTERNAME
$CurrentUser = "$env:USERDOMAIN\$env:USERNAME"
$ExecutionTime = Get-Date

Write-Host "Computer: $ComputerName"
Write-Host "User: $CurrentUser"
Write-Host "Execution Time: $ExecutionTime"

# Create harmless local evidence
$EvidencePath = "$env:TEMP\SOC-LAB-T1059-Evidence.txt"

$Evidence = @"
SOC LAB EXECUTION EVIDENCE
Marker: $LabMarker
Computer: $ComputerName
User: $CurrentUser
Execution Time: $ExecutionTime
Script: C:\SOC-Lab\Attack03\Suspicious-PowerShell.ps1
"@

$Evidence | Out-File -FilePath $EvidencePath -Encoding UTF8

Write-Host ""
Write-Host "Lab script completed successfully."
Write-Host "Evidence file: $EvidencePath"
