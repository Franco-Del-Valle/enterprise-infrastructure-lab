# Network Topology Diagram (VirtualBox)

### Physical-to-Virtual Map (Type 2 Hypervisor)
*This diagram is currently a schematic representation of the logical connections.*

```mermaid
graph TD
    %% Physical Network
    Router[Home Router / Internet]
    HostPC[Host PC (Physical)]

    %% Hypervisor Layer
    subgraph VirtualBox_Hypervisor
        VM1[pfSense Firewall/Router]
        VM2[Windows Server Core]
        VM3[Kali Linux]
        VM4[Tiny10 (Client)]
    end

    %% Network Connections
    Router --"Bridged Adapter"--> VM1
    VM1 --"Internal Net: Management"--> VM2
    VM1 --"Internal Net: Offensive"--> VM3
    VM1 --"Internal Net: LAN"--> VM4
    HostPC -.-> VirtualBox_Hypervisor

    %% Services
    VM2 -.->|"AD DS / DNS"| VM4
    VM1 -.->|"DHCP"| VM4

    %% Styling
    classDef physical fill:#f9f,stroke:#333,stroke-width:2px;
    classDef vm fill:#ccf,stroke:#333,stroke-width:1px;
    classDef net fill:#ffc,stroke:#333,stroke-width:1px;

    class Router physical;
    class VM1,VM2,VM3,VM4 vm;
    class VirtualBox_Hypervisor net;