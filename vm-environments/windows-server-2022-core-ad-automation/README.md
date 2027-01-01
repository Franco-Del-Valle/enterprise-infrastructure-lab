🌐 **Language:** [English](./README.md) | [Español](./LEEME.md)

# Windows Server 2022 Core: AD DS Automation & Infrastructure Lab

This project documents the end-to-end deployment of a **Windows Server 2022 Core** environment and the automation of identity management using **PowerShell CLI**.

## 📁 Folder Structure
- **`./assets/`** — Visual evidence of static IP setup, AD DS role installation, forest promotion, and bulk user verification.
- **`./scripts/`** — PowerShell automation scripts:
  - [`bulk-users.ps1`](./scripts/bulk-users.ps1) — Automated provisioning of 100 AD users (`user001`–`user100`).
  - [`Set-Server-Hardening-P03.ps1`](./scripts/Set-Server-Hardening-P03.ps1) — OS hardening baseline (Project 03).
  - [`Setup-SecureStorage-P04.ps1`](./scripts/Setup-SecureStorage-P04.ps1) — Full Disk Encryption / BitLocker automation (Project 04).

## 🛠️ Technical Implementation

### 1. Network Identity & Baseline
The server was configured via command line to ensure network persistence and visibility within the lab environment:
* **Hostname:** `GHOST-WINSERV`
* **Network:** Static IPv4 addressing.
* **Platform:** Oracle VirtualBox (Type 2 Hypervisor).

### 2. AD DS Role & Domain Promotion
Provisioned the server as a **Domain Controller** for the `ghost.local` forest:
* Role installation via `Install-WindowsFeature`.
* Forest deployment using `Install-ADDSForest`, enforcing DSRM password complexity requirements.

### 3. Scalable User Automation (PowerShell)
To simulate a production-grade enterprise environment, I developed and executed a loop in PowerShell (see [`./scripts/bulk-users.ps1`](./scripts/bulk-users.ps1)) to automate the provisioning of 100 users within a dedicated Organizational Unit (OU).

**Automation Logic:**
```powershell
$pw = ConvertTo-SecureString "LinkNet.2026*" -AsPlainText -Force
$path = "OU=LinkNet_Users,DC=ghost,DC=local"

for ($i=1; $i -le 100; $i++) {
    $n = "user" + $i.ToString("000")
    New-ADUser -Name $n -SamAccountName$n -Path $path -AccountPassword$pw -Enabled $true -ChangePasswordAtLogon$true
}
```

## 💼 Technical Evidence

### Static IP Configuration Success
This screenshot confirms the persistent network configuration required for a stable Domain Controller:

![Static IP Configuration Success](./assets/succesfully-enabled-static-adressing.PNG)

### AD DS Role Deployment
Validation of the binary installation process before the forest promotion:

![AD DS Installation Progress](./assets/ad-ds-installation-progress.PNG)
![AD DS Role Success](./assets/ad-ds-role-success.PNG)

### Forest Promotion (`ghost.local`)
Deployment and confirmation of the new Active Directory forest:

![AD DS Forest Promotion](./assets/ad-ds-forest-promotion.jpeg)
![AD DS Promotion Success](./assets/ad-ds-promotion-success.PNG)

## 📊 Bulk Automation & Database Validation
This capture demonstrates the script execution and the subsequent query confirming the successful creation of the Active Directory objects:

![AD Automation and Verification](./assets/ad-automation-and-verification.PNG)

## 🛡️ Hardening & Security Perspective
By utilizing the Server Core edition, the OS attack surface is significantly minimized (Reduced Resource Footprint). This setup serves as a secure foundation for further testing of Group Policy Objects (GPOs), lateral movement defense, and centralized access control. The removal of the GUI and unnecessary binaries aligns with the principle of Least Functionality.
