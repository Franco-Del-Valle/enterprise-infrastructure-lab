# Secure Home Lab Environment & Network Segmentation 🚀

## Overview
This repository documents the architecture and implementation of a dedicated cybersecurity laboratory. The primary goal is to provide a controlled, enterprise-grade environment for malware analysis, penetration testing, and network monitoring, ensuring total isolation between the host machine and the virtualized segments.

## Technical Specifications
* **Hypervisor:** Oracle VirtualBox
* **Firewall/Router:** pfSense 2.8.1-RELEASE
* **Management OS:** Windows Tiny10 (Optimized for low resource overhead)
* **Security Tools:** Kali Linux (Rolling Edition)
* **Network Switching:** Virtualized Internal Networks (VLANs) for hardware-level isolation.

## Network Architecture
The laboratory is logically segmented into three distinct zones managed by the pfSense gateway:

| Segment | Interface | Subnet | Purpose |
| :--- | :--- | :--- | :--- |
| **WAN** | `vtnet0` | DHCP (Bridged) | Upstream Connectivity |
| **Management (VLAN 10)** | `vtnet1` | 192.168.10.0/24 | Secure administration via Windows Tiny10 |
| **Lab/Attack (VLAN 20)** | `vtnet2` | 192.168.20.0/24 | Active testing zone (Kali Linux & Target Machines) |



## Firewall Implementation (Project #11)
The core of this lab is a hardened **pfSense** instance. The following security policies have been implemented during Phase 1:

1.  **Implicit Deny Policy:** All new interfaces (OPT1) are blocked by default.
2.  **Granular Access Control:** Provisioned stateful "Pass" rules for the Lab Zone to allow outbound traffic (Internet) while maintaining isolation from the Management Zone.
3.  **DNS & Routing:** Configured specialized DNS resolution and tuned WAN interface for virtualized NAT environments (RFC1918 suppression).

## How to Replicate
1.  **Configurations:** Import the XML files located in the `/configs/` directory.
2.  **Topology:** Reference the diagrams in `/diagrams/` to match VirtualBox Internal Network names (`vlan-mgmt`, `vlan-lab`).
3.  **Security:** Ensure "Promiscuous Mode" is set to "Allow All" on the VirtualBox adapters for packet sniffing exercises.

## Future Enhancements & In-Progress
* [ ] **Active Directory Integration:** Deployment of a Windows Server Domain Controller (Project: Automated User Provisioning via PowerShell).
* [ ] **SIEM Deployment:** Implementation of ELK Stack for centralized log management.
* [x] **Network Segmentation:** Successful isolation of Management and Lab zones via stateful rules.
