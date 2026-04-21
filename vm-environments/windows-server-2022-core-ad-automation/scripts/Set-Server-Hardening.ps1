# ==============================================================================
# Project: Project 02 - Windows Server Core Hardening Baseline
# Repository: network-defense-automation
# Folder: /security-hardening
# Author: Franco Del Valle (GhostDemon2020)
# Description: Automated security baseline for Windows Server Core.
# ==============================================================================

Clear-Host
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "   WINDOWS SERVER HARDENING BASELINE - PROJECT 02" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

# 1. ACCOUNT & PASSWORD POLICY
# ------------------------------------------------------------------------------
Write-Host "[+] Configuring Account & Password Policies..." -ForegroundColor Yellow
# Force Administrator password expiration to promote rotation
Set-LocalUser -Name "Administrator" -PasswordNeverExpires $false
# Account lockout: 5 failed attempts, 30 min duration
net accounts /lockoutthreshold:5 /lockoutduration:30 /lockoutwindow:30
Write-Host "    - Account lockout and password expiration set." -ForegroundColor Gray


# 2. NETWORK SECURITY (FIREWALL)
# ------------------------------------------------------------------------------
Write-Host "[+] Hardening Windows Firewall (Default Deny)..." -ForegroundColor Yellow

# Block all inbound traffic by default on all profiles
Set-NetFirewallProfile -Profile Domain,Public,Private -DefaultInboundAction Block

# Enable ICMPv4 (Ping) using universal matching (Language independent)
Get-NetFirewallRule | Where-Object { $_.DisplayName -like "*ICMPv4*" } | Enable-NetFirewallRule

Write-Host "    - Firewall configured to Block Inbound by default." -ForegroundColor Gray


# 3. SERVICES OPTIMIZATION
# ------------------------------------------------------------------------------
Write-Host "[+] Disabling Unnecessary/Dangerous Services..." -ForegroundColor Yellow
$ServicesToStop = @("Spooler", "RemoteRegistry", "WSearch")

foreach ($Service in $ServicesToStop) {
    if (Get-Service -Name $Service -ErrorAction SilentlyContinue) {
        Stop-Service -Name $Service -Force
        Set-Service -Name $Service -StartupType Disabled
        Write-Host "    - Service '$Service' has been disabled." -ForegroundColor Gray
    }
}


# 4. LOGGING & AUDITING
# ------------------------------------------------------------------------------
Write-Host "[+] Enabling Security Event Auditing..." -ForegroundColor Yellow
# Register Logon/Logoff successes and failures
auditpol /set /subcategory:"Logon" /success:enable /failure:enable
Write-Host "    - Logon auditing enabled (check Event Viewer for IDs 4624/4625)." -ForegroundColor Gray


# 5. LEGACY PROTOCOL DEFENSE
# ------------------------------------------------------------------------------
Write-Host "[+] Disabling Obsolete Protocols (SMBv1 & LLMNR)..." -ForegroundColor Yellow
# Disable SMBv1 (Mitigation for legacy exploits like EternalBlue)
Disable-WindowsOptionalFeature -Online -FeatureName SMB1Protocol -NoRestart -ErrorAction SilentlyContinue

# Disable LLMNR (DNS Multicast) to prevent Responder attacks
$networkPath = "HKLM:\Software\Policies\Microsoft\Windows NT\DNSClient"
if (!(Test-Path $networkPath)) { New-Item -Path $networkPath -Force }
New-ItemProperty -Path $networkPath -Name "EnableMulticast" -Value 0 -PropertyType DWORD -Force | Out-Null
Write-Host "    - SMBv1 and LLMNR disabled." -ForegroundColor Gray


# 6. CRYPTOGRAPHY HARDENING (TLS & CIPHERS)
# ------------------------------------------------------------------------------
Write-Host "[+] Hardening Cryptography (Disabling Weak Protocols)..." -ForegroundColor Yellow

$CryptoPath = "HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols"

# Disable insecure protocols (SSL 2.0, SSL 3.0, TLS 1.0, TLS 1.1)
$Protocols = @("SSL 2.0", "SSL 3.0", "TLS 1.0", "TLS 1.1")
foreach ($Proto in $Protocols) {
    $ServerPath = "$CryptoPath\$Proto\Server"
    if (!(Test-Path $ServerPath)) { New-Item -Path $ServerPath -Force }
    New-ItemProperty -Path $ServerPath -Name "Enabled" -Value 0 -PropertyType DWORD -Force | Out-Null
    New-ItemProperty -Path $ServerPath -Name "DisabledByDefault" -Value 1 -PropertyType DWORD -Force | Out-Null
}

# Enforce TLS 1.2+ for .NET and the System
Write-Host "    - Enforcing TLS 1.2+ for .NET and System..." -ForegroundColor Gray
$DotNetPaths = @(
    "HKLM:\SOFTWARE\Microsoft\.NETFramework\v4.0.30319",
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\.NETFramework\v4.0.30319"
)
foreach ($Path in $DotNetPaths) {
    if (Test-Path $Path) {
        New-ItemProperty -Path $Path -Name "SchUseStrongCrypto" -Value 1 -PropertyType DWORD -Force | Out-Null
    }
}
Write-Host "    - Weak protocols disabled. TLS 1.2 enforced." -ForegroundColor Gray


# EXIT
# ------------------------------------------------------------------------------
Write-Host ""
Write-Host "==========================================================" -ForegroundColor Green
Write-Host "   HARDENING COMPLETED SUCCESSFULLY" -ForegroundColor Green
Write-Host "   Recommended: Restart the server to apply all changes." -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Green