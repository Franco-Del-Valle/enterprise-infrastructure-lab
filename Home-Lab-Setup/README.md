Diagrama de red (puedes usar herramientas como Excalidraw o Draw.io).

Hardware utilizado (especificando si usás routers específicos o máquinas virtuales).

Configuración de segmentación (VLANs, Firewalls).

# Secure Home Lab Environment & Network Segmentation

## Overview
This project documents the architecture and implementation of a dedicated cybersecurity laboratory. The primary goal was to create a controlled environment for malware analysis, penetration testing, and network monitoring while ensuring the security of the host machine and the local network (LAN).

## Technical Specifications
* **Hypervisor:** [e.g., Proxmox VE / VMware]
* **Firewall/Router:** pfSense 2.7.x
* **IDS/IPS:** Snort (Integrated into pfSense)
* **Switching:** Virtualized VLANs for network isolation.

## Network Architecture
The lab is segmented into three distinct zones to ensure maximum control:

1.  **Management Zone (VLAN 10):** Reserved for the host machine and secure administration interfaces.
2.  **Attack Zone (VLAN 20):** Dedicated to Kali Linux and offensive security tools.
3.  **Victim Zone (VLAN 30):** An isolated "sandbox" containing vulnerable instances (Metasploitable, Windows 10 unpatched).

## Firewall Implementation (Project #11)
The core of this lab is a **pfSense** instance. The following security policies have been implemented:

* **Isolation Policy:** The Victim Zone is strictly prohibited from initiating connections to the Management Zone or the WAN (Internet).
* **Access Control:** Only specific ports (SSH, RDP, HTTP) are allowed from the Attack Zone to the Victim Zone for controlled exploitation.
* **Logging:** All dropped packets and inter-VLAN traffic are logged for forensic analysis.

## How to Replicate
1.  Import the pfSense configuration located in `/configs/pfsense-config.xml`.
2.  Set up virtual network adapters according to the `diagrams/network-topology.png`.
3.  Ensure "Promiscuous Mode" is enabled on the virtual switch for packet sniffing exercises.

## Future Enhancements
* Integration of a SIEM (ELK Stack) for centralized log management.
* Implementation of a Domain Controller to simulate Enterprise environments.
