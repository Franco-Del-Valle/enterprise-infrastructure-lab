🌐 **Language:** [English](./README.md) | [Español](./LEEME.md)

# Windows Server 2022 Core — Automation & Security Scripts

This directory contains the PowerShell scripts used to automate Active Directory provisioning, OS hardening, and encrypted storage deployment in the **Windows Server 2022 Core** lab environment.

## 📂 Script Inventory

| Script | Project | Description |
| :--- | :--- | :--- |
| [`bulk-users.ps1`](./bulk-users.ps1) | AD DS Lab | Creates the `LinkNet_Users` OU, provisions 100 test users (`user001`–`user100`), and validates the first 15 objects. |
| [`Set-Server-Hardening-P03.ps1`](./Set-Server-Hardening-P03.ps1) | Project 03 | Applies a comprehensive OS hardening baseline (account policies, firewall, services, auditing, legacy protocols, and TLS 1.2+). |
| [`Setup-SecureStorage-P04.ps1`](./Setup-SecureStorage-P04.ps1) | Project 04 | Initializes a raw disk (GPT), formats an NTFS volume (`E:`), enables BitLocker (`XtsAes256`), and verifies encryption status. |

---

## 🛠️ Script Details

### 1. `bulk-users.ps1`
Automates bulk user creation for the `ghost.local` domain:
* Creates the `LinkNet_Users` Organizational Unit under `DC=ghost,DC=local`.
* Loops through `1..100` to create `user001` through `user100` with `-Enabled $true` and `-ChangePasswordAtLogon $true`.
* Queries and displays the first 15 created objects for quick verification[cite: 14].

### 2. `Set-Server-Hardening-P03.ps1`
Implements a security baseline tailored for Windows Server Core:
1. **Account & Password Policy:** Forces `Administrator` password expiration and sets account lockout (5 failed attempts, 30-minute duration/window).
2. **Firewall (Default Deny):** Sets inbound traffic to `Block` across Domain, Public, and Private profiles while enabling ICMPv4 (ping).
3. **Services Optimization:** Stops and disables `Spooler`, `RemoteRegistry`, and `WSearch`.
4. **Logging & Auditing:** Enables success/failure auditing for the `Logon` subcategory (Event IDs 4624/4625).
5. **Legacy Protocol Defense:** Disables `SMBv1` and `LLMNR` (`EnableMulticast = 0`).
6. **Cryptography Hardening:** Disables `SSL 2.0`, `SSL 3.0`, `TLS 1.0`, and `TLS 1.1` in SCHANNEL, and enforces `SchUseStrongCrypto` (TLS 1.2+) for .NET Framework[cite: 16].

### 3. `Setup-SecureStorage-P04.ps1`
Automates Full Disk Encryption (FDE) provisioning for secondary storage:
1. Brings offline raw disks online and initializes Disk 1 as **GPT**.
2. Creates a max-size partition on drive letter **`E:`** and formats it as **NTFS** (`BitLocker_Lab`).
3. Enables **BitLocker** using `XtsAes256`, `-UsedSpaceOnly`, and a password protector.
4. Outputs volume status and encryption percentage for validation[cite: 15].

## ⚠️ Usage Requirements
* Run all scripts from an elevated **PowerShell** session (Run as Administrator).
* Lab credentials and targets are hardcoded for isolated testing only—adjust variables before running in any other environment.
* A server restart is recommended after executing `Set-Server-Hardening-P03.ps1`[cite: 16].
