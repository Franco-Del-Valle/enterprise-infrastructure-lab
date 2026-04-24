# Project 04: Data Drive Provisioning & Encryption
# Purpose: Initialize a new raw disk and enable BitLocker security.

Write-Host "--- Starting Storage Provisioning for P04 ---" -ForegroundColor Cyan

# 1. Initialize Disk (Set Online & GPT)
Write-Host "[1/4] Detecting and Initializing Raw Disk..." -ForegroundColor Yellow
Get-Disk | Where-Object IsOffline -Eq $True | Set-Disk -IsOffline $False
Initialize-Disk -Number 1 -PartitionStyle GPT -ErrorAction SilentlyContinue

# 2. Create Partition & Format NTFS
Write-Host "[2/4] Creating Partition and Formatting E:..." -ForegroundColor Yellow
New-Partition -DiskNumber 1 -UseMaximumSize -DriveLetter E | Format-Volume -FileSystem NTFS -NewFileSystemLabel "BitLocker_Lab" -Confirm:$false

# 3. Enable BitLocker
Write-Host "[3/4] Securing volume E: with BitLocker..." -ForegroundColor Yellow
Enable-BitLocker -MountPoint "E:" -EncryptionMethod XtsAes256 -UsedSpaceOnly -PasswordProtector

# 4. Final Status
Write-Host "[4/4] Verification:" -ForegroundColor Yellow
Get-BitLockerVolume -MountPoint "E:" | Select-Object MountPoint, VolumeStatus, EncryptionPercentage