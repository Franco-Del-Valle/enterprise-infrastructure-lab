🌐 **Language:** [English](./README.md) | [Español](./LEEME.md)

# Network Configuration Files
This directory contains the serialized configurations required to replicate the laboratory environment.

## pfSense Configuration (`pfsense-lab-config.xml`)
This file is a full XML backup of the pfSense security gateway. It includes:
* **Interface Assignments:** Mapping for WAN, Management (VLAN 10), and Lab/Attack (VLAN 20).
* **Routing Table:** Static routes and gateway definitions for virtualized NAT.
* **Services:** DHCP server leases and DNS Resolver (Unbound) configurations.
* **System Tunables:** Optimizations for running pfSense as a Type-2 Hypervisor guest.

## How to Import
1. Deploy a new pfSense instance in VirtualBox with 3 network adapters.
2. Access the WebGUI (`https://<pfsense-ip>`).
3. Navigate to **Diagnostics > Backup & Restore**.
4. Under **Restore configuration**, upload this file and click **Restore Configuration**.

> **Note:** Ensure your VirtualBox Internal Network names match those defined in the [Architecture](../Architecture/) diagrams to maintain connectivity.
