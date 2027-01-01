🌐 **Language:** [English](./network_topology_diagram.md) | [Español](./diagrama_topologia_red.md)

# Network Topology Diagram (VirtualBox)

### Physical-to-Virtual Map (Type 2 Hypervisor)
*Schematic representation of the segmented laboratory running on Oracle VirtualBox.*

```mermaid
graph TD
    %% Physical Network
    Router[Home Router / Internet]
    HostPC[Host PC - Physical]

    %% Hypervisor Layer
    subgraph VirtualBox_Hypervisor [Oracle VirtualBox]
        VM1[pfSense Firewall/Router<br/>2.8.1-RELEASE]
        
        subgraph VLAN10 [LAN / Management - 192.168.10.0/24]
            VM4[Windows Tiny10<br/>Admin Workstation]
        end

        subgraph VLAN20 [OPT1 / Lab - 192.168.20.0/24]
            VM2[Windows Server 2022 Core<br/>AD DS / DNS]
            VM3[Kali Linux<br/>Security Auditing]
        end
    end

    %% Network Connections
    Router -- "WAN (vtnet0)<br/>Bridged Adapter" --> VM1
    VM1 -- "Internal Net (vtnet1)<br/>192.168.10.1" --> VLAN10
    VM1 -- "Internal Net (vtnet2)<br/>192.168.20.1" --> VLAN20
    HostPC -.-> VirtualBox_Hypervisor

    %% Services
    VM1 -.->|"DHCP / Gateway"| VLAN10
    VM1 -.->|"DHCP / Gateway / Firewall"| VLAN20
    VM2 -.->|"AD DS / DNS"| VM3

    %% Styling
    classDef physical fill:#f9f,stroke:#333,stroke-width:2px;
    classDef vm fill:#ccf,stroke:#333,stroke-width:1px;
    classDef net fill:#ffc,stroke:#333,stroke-width:1px;

    class Router,HostPC physical;
    class VM1,VM2,VM3,VM4 vm;
    class VirtualBox_Hypervisor,VLAN10,VLAN20 net;
```
