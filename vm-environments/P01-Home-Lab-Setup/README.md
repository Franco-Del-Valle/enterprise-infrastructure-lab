🌐 **Language:** [English](./README.md) | [Español](./LEEME.md)

# Project 01: Secure Home Lab Environment & Network Segmentation
**Roadmap Reference:** Item #1

## Overview
This repository documents the architecture and implementation of a dedicated cybersecurity laboratory. The primary goal is to provide a controlled, enterprise-grade environment for malware analysis, penetration testing, and network monitoring, ensuring total isolation between the host machine and the virtualized segments.

## Folder Structure
- **`./Architecture/`** — Step-by-step installation screenshots, VirtualBox VLAN mapping, and hypervisor documentation ([View README](./Architecture/README.md)).
- **`./configs/`** — Exported pfSense XML configuration files and gateway documentation ([View README](./configs/README.md)).
- **`./diagrams/`** — Logical topology and firewall policy evidence (`logical-topology.PNG`, `firewall-lab-policy.PNG`, `kali-pre-rule-blocked.PNG`, `kali-post-rule-success.PNG`).
- **`./pki-auth/`** *(Planned)* — Reserved for upcoming projects: **#20 TLS Mutual Authentication** and **#35 PKI Infrastructure**.

## Technical Specifications
* **Hypervisor:** Oracle VirtualBox.
* **Firewall/Router:** pfSense 2.8.1-RELEASE.
* **Management OS:** Windows Tiny10 (Optimized for low resource overhead).
* **Security Tools:** Kali Linux (Rolling Edition).
* **Network Switching:** Virtualized Internal Networks (VLANs) for hardware-level isolation.

## Network Architecture
The laboratory is logically segmented into three distinct zones managed by the pfSense gateway:

| Segment | Interface | Subnet | Purpose |
| :--- | :--- | :--- | :--- |
| **WAN** | `vtnet0` | DHCP (Bridged) | Upstream Connectivity |
| **Management** | `vtnet1` | 192.168.10.0/24 | Secure administration via Windows Tiny10 |
| **Lab/Attack** | `vtnet2` | 192.168.20.0/24 | Active testing zone (Kali Linux & Targets) |

## Evidence & Topology
The logical state of the segmented network topology is captured below:
![Final Network Topology](./diagrams/logical-topology.PNG)

## How to Replicate
1. **Configurations:** Import the XML files located in the [`./configs/`](./configs/) directory (Exported from pfSense).
2. **Topology:** Reference the diagrams in [`./diagrams/`](./diagrams/) and screenshots in [`./Architecture/`](./Architecture/) to match VirtualBox Internal Network names.

For a detailed step-by-step breakdown of the installation process, including console screenshots and hypervisor mapping, please refer to the [Architecture Documentation](./Architecture/README.md).
