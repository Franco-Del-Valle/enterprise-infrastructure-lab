🌐 **Language:** [English](./README.md) | [Español](./LEEME.md)

# Network Topology & Firewall Policy Evidence

This directory contains visual evidence documenting the logical state of the **pfSense** gateway and the validation of stateful firewall policies between the isolated segments of the laboratory.

## 1. Logical Topology & Interface Status
Dashboard view of `pfSense.home.arpa` (`2.8.1-RELEASE` on VirtualBox) confirming all virtual interfaces are active and properly addressed:
* **WAN:** `192.168.1.39` (Bridged / Upstream Connectivity)
* **LAN (Management):** `192.168.10.1`
* **OPT1 (Lab/Attack):** `192.168.20.1`

![Logical Topology and pfSense Dashboard](./logical-topology.PNG)

## 2. Firewall Policy Validation (OPT1 / Lab Segment)
By default, pfSense applies an *implicit deny* policy on newly created optional interfaces (`OPT1`). The following sequence validates the isolation and controlled outbound access for the **Kali Linux** lab node.

### A. Pre-Rule State (Blocked by Default)
Connectivity test (`ping -c4 8.8.8.8`) from Kali Linux before adding outbound rules, resulting in **100% packet loss**:

![Kali Linux Pre-Rule Blocked](./kali-pre-rule-blocked.PNG)

### B. Firewall Rule Implementation
Pass rule applied on the **`OPT1`** interface allowing IPv4 traffic from `OPT1 subnets` to reach external destinations (`Permitir internet a red de laboratorio Kali`):

![pfSense OPT1 Firewall Policy](./firewall-lab-policy.PNG)

### C. Post-Rule State (Access Granted)
Verification ping (`ping -c4 8.8.8.8`) after applying the firewall rule, confirming **0% packet loss** and stable latency (~5.15 ms avg):

![Kali Linux Post-Rule Success](./kali-post-rule-success.PNG)
