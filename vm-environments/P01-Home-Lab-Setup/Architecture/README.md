🌐 **Language:** [English](./README.md) | [Español](./LEEME.md)

# Network Architecture & Deployment Documentation

This directory contains the visual evidence and technical specifications of the laboratory's foundational layer. The deployment followed a structured approach, from raw OS installation to advanced web-based configuration.

## 🛠️ Phase 1: OS Installation & Console Setup
The initial phase focused on provisioning the pfSense security gateway on the VirtualBox hypervisor.

* **Base Installation:** Standardized FreeBSD-based partitioning and core system deployment.
  ![Install](./pfsense-01-install-start.PNG)
  ![Cleanup](./pfsense-03-vbox-cleanup.png)
* **Hardware Mapping:** Manual assignment of virtual network interfaces (`vtnet`) to match the logical topology.
  ![Assignments](./pfsense-04-console-assign.PNG)
* **Identity & Addressing:** Establishing the Management Gateway IP (`192.168.10.1`).
  ![IP Setup](./pfsense-05-console-ip.PNG)
  ![Main Menu](./pfsense-06-console.menu.PNG)

## 🌐 Phase 2: Web-Based Provisioning (via Tiny10)
Once the console baseline was established, the final parameterization was conducted through the secure Management segment.

* **Administrative Access:** Secure WebGUI login from the Windows Tiny10 node.
  ![Web Login](./pfsense-07-webgui-login.PNG)
* **System Hardening Wizard:**
  * **DNS/NTP:** Configured for synchronized security logging.
    ![NTP](./pfsense-09-wizard-ntp.PNG)
  * **WAN Tuning:** Suppressing RFC1918 traffic to prevent local subnet leakage.
    ![WAN](./pfsense-10-wizard-wan.PNG)

## 🔌 Phase 3: Hypervisor Mapping & Connectivity
Validation of the physical-to-virtual (P2V) translation across all lab nodes.

* **Segment Isolation:** Evidence of dedicated Internal Networks for VLAN 10 and VLAN 20.
  ![VLAN 10 Mapping](./pfsense-vlan10-config.PNG)
  ![VLAN 20 Mapping](./pfsense-vlan20-config.PNG)
* **Endpoint Integration:** Successful binding of Windows Server and Kali Linux to the Lab segment.
  ![WinServer Mapping](./winserver-vlan-mapping.PNG)
  ![Kali Mapping](./kali-vlan-mapping.PNG)

## 📊 Final Logical Topology
The completed dashboard showing all interfaces active, secured, and routing traffic correctly.

![Final Dashboard](./pfsense-13-final-dashboard.PNG)
