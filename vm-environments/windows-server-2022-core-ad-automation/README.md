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
```
## 💼 Technical Evidence

### Static IP Configuration Success
This screenshot confirms the persistent network configuration required for a stable Domain Controller. (See: assets/succesfully-enabled-static-adressing.PNG)

### AD DS Role Deployment
Validation of the binary installation process before the forest promotion. (See: assets/image_26da8a.png)

## 📊 Bulk Automation & Database Validation
This capture demonstrates the manual script execution and the subsequent query confirming the successful creation of the Active Directory objects. (See: assets/image_954d3e.png)

## 🛡️ Hardening & Security Perspective
By utilizing the Server Core edition, the OS attack surface is significantly minimized (Reduced Resource Footprint). This setup serves as a secure foundation for further testing of Group Policy Objects (GPOs), lateral movement defense, and centralized access control. The removal of the GUI and unnecessary binaries aligns with the principle of Least Functionality.
