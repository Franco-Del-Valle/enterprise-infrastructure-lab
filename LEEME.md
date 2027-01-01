🌐 **Idioma:** [English](./README.md) | [Español](./LEEME.md)

# Windows Server 2022 Core & AD Automation 🏗️
Este repositorio se enfoca en el despliegue automatizado y la administración de entornos Windows Server, específicamente orientado a Active Directory Domain Services (AD DS).

## 📁 Estructura del Repositorio
- **`vm-environments/`**
  - `P01-Home-Lab-Setup/`: Configuración base de virtualización y segmentación de red.
  - `diagrams/`: Diagramas de arquitectura y topología.
  - `windows-server-2022-core-ad-automation/`: Scripts de automatización y hardening de Active Directory.
- **`custom-cyber-ranges/`** *(Planificado)*
  - Reservado para el Proyecto #46 (Evolución desde Home Lab Setup).

## 📂 Estructura del Proyecto e Integración de Seguridad
Los flujos de automatización y configuraciones de infraestructura documentados aquí están estrictamente alineados con el roadmap de seguridad del repositorio [Network Defense Automation](https://github.com/Franco-Del-Valle/network-defense-automation).

### 🛠️ Infraestructura Core y Scripts de Seguridad
- **Base del Home Lab (Proyecto 01):**
  - *El mapeo físico-a-virtual y la segmentación de red (pfSense) que sustentan este entorno de automatización.*
  - *Los detalles arquitectónicos completos y diagramas de topología están alojados en el repo Network Defense.*

- **Línea Base de Seguridad (Proyecto 03):** `./scripts/Set-ServerHardening.ps1`
  - *Implementa hardening del SO, baja de protocolos obsoletos y optimización de servicios.*

- **Protección de Datos (Proyecto 04):** `./scripts/Enable-BitLocker-P04.ps1`
  - *Automatiza el cifrado completo de disco (FDE) para volúmenes de Server Core.*

## 🚀 Sincronización con el Roadmap
Para análisis de seguridad detallados, notas de cumplimiento y evidencia de ejecución, consultá el portfolio principal:
1. **P01 - Home Lab Setup:** https://github.com/Franco-Del-Valle/enterprise-infrastructure-lab/tree/main/vm-environments/P01-Home-Lab-Setup
2. **P03 - Server Hardening Baseline:** https://github.com/Franco-Del-Valle/enterprise-infrastructure-lab/blob/main/vm-environments/windows-server-2022-core-ad-automation/scripts/Set-Server-Hardening-P03.ps1
3. **P04 - Full Disk Encryption:** https://github.com/Franco-Del-Valle/enterprise-infrastructure-lab/blob/main/vm-environments/windows-server-2022-core-ad-automation/scripts/Setup-SecureStorage-P04.ps1
