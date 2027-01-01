🌐 **Language:** [English](./README.md) | [Español](./LEEME.md)

# Virtual Environment & Home Lab Architecture

This folder contains the technical documentation and configuration details of my primary virtualization environment. This lab is designed to simulate a corporate network for testing administration, automation, and security hardening.

## 🏗️ Network Topology & Architecture
The environment is built on **Oracle VirtualBox**, utilizing a multi-segmented network approach to isolate services and simulate real-world traffic flow. The core of the network is managed by **pfSense**, which handles inter-VLAN routing, firewall rules, and NAT for the entire lab.

### Subnets & Instances:
* **Management Segment:** Hosts the **Windows Server Core 2022 Domain Controller**.
* **Offensive Node:** A customized **Kali Linux** instance for security auditing and network testing.
* **Workstation Node:** A debloated **Tiny10 (Windows 10)** instance, optimized for endpoint testing.

---

## 🚀 Key Projects & Implementations

### 1. [Windows Server Core AD DS Automation](./windows-server-2022-core-ad-automation)
Deployment of a GUI-less Domain Controller with automated user provisioning.
* **Status:** Implemented.
* **Details:** Forest `ghost.local`, bulk user creation (user001-user100) via PowerShell.

### 2. pfSense & Network Segmentation
Implementation of the core security gateway.
* **Status:** Implemented.
* **Details:** Configured static DHCP leases for infrastructure servers and implemented basic firewall rules between segments.

### 3. Kali & Tiny10 Node Optimization
Operating system deployment and initial hardening.
* **Status:** Implemented.
* **Details:** Updated Kali Linux tools; Tiny10 debloating for resource management.

---

## 📊 Lab Documentation

### Network Diagrams
Detailed diagrams of the laboratory's network topology.
* **[View Network Diagram (Internal Network & Bridged Adapters)](./diagrams/network_topology_diagram.md)**
* **[View Windows AD Domain Structure](./diagrams/ad_domain_structure.md)**
* **[View Hardware Allocation Table](./diagrams/hardware_allocation.md)**

---

## 🛡️ Infrastructure Hardening
The lab follows the **Least Functionality** principle. By using Windows Server Core and specialized lightweight distributions, the attack surface is reduced, and resource allocation is maximized for better performance during high-stress network simulations.
