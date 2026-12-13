
# ============================================================
# ATTACK 12 - DATA COLLECTION AND ARCHIVING
# MITRE ATT&CK: T1560.001
# Archive Collected Data: Archive via Utility
#
# Controlled SOC Lab Simulation
# Fresh Run: 2026-12-06
# ============================================================

$RunPath = "C:\SOC-Lab\Attack12\Fresh-Run-20261206"
$DataPath = "$RunPath\CollectedData"
$ArchivePath = "$RunPath\Archive"
$ZipPath = "$ArchivePath\CollectedData-FRESH01.zip"

$Marker = "SOC-LAB-T1560.001-FRESH01"

Write-Host "=========================================="
Write-Host " ATTACK 12 - DATA COLLECTION AND ARCHIVING"
Write-Host "=========================================="

Write-Host "`n[1] Starting simulation..."
Write-Host "Marker: $Marker"

# Verify source directory
if (!(Test-Path $DataPath)) {
    Write-Error "CollectedData directory not found."
    exit 1
}

# Verify dummy files
$Files = Get-ChildItem $DataPath -File

if ($Files.Count -lt 3) {
    Write-Error "Expected dummy files are missing."
    exit 1
}

Write-Host "`n[2] Collected files:"
$Files | Select-Object Name, Length

# Create archive directory
New-Item -ItemType Directory -Path $ArchivePath -Force |
    Out-Null

Write-Host "`n[3] Compressing collected data..."

# Archive via PowerShell utility
Compress-Archive `
    -Path "$DataPath\*" `
    -DestinationPath $ZipPath `
    -Force

# Verify archive
Write-Host "`n[4] Verifying archive..."

if (!(Test-Path $ZipPath)) {
    Write-Error "Archive creation failed."
    exit 1
}

$Archive = Get-Item $ZipPath

Write-Host "Archive created successfully."
Write-Host "Path: $($Archive.FullName)"
Write-Host "Size: $($Archive.Length) bytes"

# Calculate SHA256
Write-Host "`n[5] Calculating SHA256..."

$Hash = Get-FileHash -Path $ZipPath -Algorithm SHA256

$Hash | Format-List Algorithm, Hash, Path

# Generate execution summary
$Summary = @"
SOC LAB - ATTACK 12
Technique: T1560.001
Technique Name: Archive Collected Data
Execution Time: $(Get-Date)
User: $env:USERDOMAIN\$env:USERNAME
Hostname: $env:COMPUTERNAME
Marker: $Marker
Source Directory: $DataPath
Archive Path: $ZipPath
Archive Size: $($Archive.Length)
SHA256: $($Hash.Hash)
Status: Completed
"@

$Summary | Set-Content "$ArchivePath\execution-summary.txt"

Write-Host "`n[6] Simulation completed."
Write-Host "Archive: $ZipPath"
Write-Host "SHA256: $($Hash.Hash)"
Write-Host "Marker: $Marker"

Write-Host "`n=========================================="
Write-Host " ATTACK SIMULATION FINISHED"
Write-Host "=========================================="
