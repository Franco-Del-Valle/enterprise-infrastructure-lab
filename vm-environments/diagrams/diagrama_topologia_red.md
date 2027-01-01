🌐 **Idioma:** [English](./network_topology_diagram.md) | [Español](./diagrama_topologia_red.md)

# Diagrama de Topología de Red (VirtualBox)

### Mapa Físico-a-Virtual (Hipervisor Tipo 2)
*Representación esquemática del laboratorio segmentado ejecutándose sobre Oracle VirtualBox.*

```mermaid
graph TD
    %% Red Física
    Router[Router Doméstico / Internet]
    HostPC[PC Host - Física]

    %% Capa de Hipervisor
    subgraph VirtualBox_Hypervisor [Oracle VirtualBox]
        VM1[pfSense Firewall/Router<br/>2.8.1-RELEASE]
        
        subgraph VLAN10 [LAN / Management - 192.168.10.0/24]
            VM4[Windows Tiny10<br/>Estación de Administración]
        end

        subgraph VLAN20 [OPT1 / Lab - 192.168.20.0/24]
            VM2[Windows Server 2022 Core<br/>AD DS / DNS]
            VM3[Kali Linux<br/>Auditoría de Seguridad]
        end
    end

    %% Conexiones de Red
    Router -- "WAN (vtnet0)<br/>Adaptador Puente" --> VM1
    VM1 -- "Red Interna (vtnet1)<br/>192.168.10.1" --> VLAN10
    VM1 -- "Red Interna (vtnet2)<br/>192.168.20.1" --> VLAN20
    HostPC -.-> VirtualBox_Hypervisor

    %% Servicios
    VM1 -.->|"DHCP / Gateway"| VLAN10
    VM1 -.->|"DHCP / Gateway / Firewall"| VLAN20
    VM2 -.->|"AD DS / DNS"| VM3

    %% Estilos
    classDef physical fill:#f9f,stroke:#333,stroke-width:2px;
    classDef vm fill:#ccf,stroke:#333,stroke-width:1px;
    classDef net fill:#ffc,stroke:#333,stroke-width:1px;

    class Router,HostPC physical;
    class VM1,VM2,VM3,VM4 vm;
    class VirtualBox_Hypervisor,VLAN10,VLAN20 net;
```
