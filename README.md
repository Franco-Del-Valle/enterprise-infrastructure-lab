🌐 **Idioma:** [English](./README.md) | [Español](./LEEME.md)

# Windows Server 2022 Core & AD Automation 🏗️
This repository focuses on the automated deployment and administration of Windows Server environments, specifically tailored for Active Directory Domain Services (AD DS).

## 📁 Repository Structure
- **`vm-environments/`**
  - `P01-Home-Lab-Setup/`: Base virtualization setup and network segmentation.
  - `diagrams/`: Architectural and topology diagrams.
  - `windows-server-2022-core-ad-automation/`: Active Directory automation and hardening scripts.
- **`custom-cyber-ranges/`** *(Planned)*
  - Reserved for Project #46 (Evolution from Home Lab Setup).

## 📂 Project Structure & Security Integration
The automation workflows and infrastructure setups documented here are strictly aligned with the security roadmap found in the [Network Defense Automation](https://github.com/Franco-Del-Valle/network-defense-automation) repository.

### 🛠️ Core Infrastructure & Security Scripts
- **Home Lab Foundation (Project 01):**
  - *The physical-to-virtual mapping and network segmentation (pfSense) that support this automation environment.*
  - *Full architectural details and topology diagrams are hosted in the Network Defense repo.*

- **Security Baseline (Project 03):** `./scripts/Set-ServerHardening.ps1`
  - *Implements OS hardening, protocol decommissioning, and service optimization.*

- **Data Protection (Project 04):** `./scripts/Enable-BitLocker-P04.ps1`
  - *Automates Full Disk Encryption (FDE) for Server Core volumes.*

## 🚀 Roadmap Synchronization
For detailed security analysis, compliance notes, and execution evidence, please refer to the main portfolio:
1. **P01 - Home Lab Setup:** https://github.com/Franco-Del-Valle/enterprise-infrastructure-lab/tree/main/vm-environments/P01-Home-Lab-Setup
2. **P03 - Server Hardening Baseline:** https://github.com/Franco-Del-Valle/enterprise-infrastructure-lab/blob/main/vm-environments/windows-server-2022-core-ad-automation/scripts/Set-Server-Hardening-P03.ps1
3. **P04 - Full Disk Encryption:** https://github.com/Franco-Del-Valle/enterprise-infrastructure-lab/blob/main/vm-environments/windows-server-2022-core-ad-automation/scripts/Setup-SecureStorage-P04.ps1
