# Personal CyberSecurity HomeLab 🚀

## Overview
This repository documents the architecture and deployment of a virtualized laboratory environment designed for network security testing, automation, and infrastructure management. The lab is built on a **Type-2 Hypervisor (VirtualBox)** and utilizes **pfSense** as the core security gateway.

## Network Architecture
The environment is logically segmented to enforce isolation between management assets and laboratory targets:

| Segment | Interface | Subnet | Purpose |
| :--- | :--- | :--- | :--- |
| **WAN** | `vtnet0` | DHCP (Bridged) | Upstream Internet Gateway |
| **LAN (Management)** | `vtnet1` | 192.168.10.0/24 | Secure zone for administration (Windows Tiny10) |
| **OPT1 (Lab/Attack)** | `vtnet2` | 192.168.20.0/24 | Isolated environment for Kali Linux & Windows Server |

## Deployment Highlights
* **pfSense Gateway:** Configured with specialized DNS (8.8.8.8) and RFC1918 tuning for virtualized NAT environments.
* **Management Station:** Deployed a lightweight Windows Tiny10 instance to minimize resource overhead while maintaining full GUI administrative capabilities.
* **Security Posture:** Implemented a "Default Deny" policy across all internal segments except for explicitly provisioned management traffic.

---
*Status: Phase 1 (Infrastructure & Routing) - Complete.*
