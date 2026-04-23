# Project 01: Secure Home Lab Environment & Network Segmentation
**Roadmap Reference:** Item #1

## Overview
This repository documents the architecture and implementation of a dedicated cybersecurity laboratory. The primary goal is to provide a controlled, enterprise-grade environment for malware analysis, penetration testing, and network monitoring, ensuring total isolation between the host machine and the virtualized segments.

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
The logical state of the interfaces and system information is captured in the following console output:
![Final Network Topology](./Architecture/FinalNetworkTopology.PNG)

## How to Replicate
1. **Configurations:** Import the XML files located in the `/configs/` directory (Exported from pfSense).
2. **Topology:** Reference the Mermaid diagrams in `/Architecture/` to match VirtualBox Internal Network names.

For a detailed step-by-step breakdown of the installation process, including console screenshots and hypervisor mapping, please refer to the Architecture Documentation.