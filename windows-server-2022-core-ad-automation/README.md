# Windows Server 2022 Core: AD DS Automation & Infrastructure Lab

This project documents the end-to-end deployment of a **Windows Server 2022 Core** environment and the automation of identity management using **PowerShell CLI**.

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
To simulate a production-grade enterprise environment, I developed and executed a loop directly in the PowerShell console to automate the provisioning of 100 users within a dedicated Organizational Unit (OU).

**Automation Logic:**
```powershell
$pw = ConvertTo-SecureString "LinkNet.2026*" -AsPlainText -Force
$path = "OU=LinkNet_Users,DC=ghost,DC=local"

for ($i=1; $i -le 100; $i++) {
    $n = "user" + $i.ToString("000")
    New-ADUser -Name $n -SamAccountName $n -Path $path -AccountPassword $pw -Enabled $true -ChangePasswordAtLogon $true
}
