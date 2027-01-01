🌐 **Idioma:** [English](./README.md) | [Español](./LEEME.md)

# Proyecto 01: Entorno Home Lab Seguro y Segmentación de Red
**Referencia del Roadmap:** Ítem #1

## Descripción General
Este repositorio documenta la arquitectura e implementación de un laboratorio dedicado de ciberseguridad. El objetivo principal es proporcionar un entorno controlado de nivel empresarial para análisis de malware, pruebas de penetración y monitoreo de red, garantizando el aislamiento total entre la máquina host y los segmentos virtualizados.

## Estructura de Carpetas
- **`./Architecture/`** — Capturas paso a paso de la instalación, mapeo de VLANs en VirtualBox y documentación del hipervisor ([Ver README](./Architecture/README.md)).
- **`./configs/`** — Archivos de configuración XML exportados de pfSense y documentación del gateway ([Ver README](./configs/README.md)).
- **`./diagrams/`** — Topología lógica y evidencia de políticas de firewall (`logical-topology.PNG`, `firewall-lab-policy.PNG`, `kali-pre-rule-blocked.PNG`, `kali-post-rule-success.PNG`).
- **`./pki-auth/`** *(Planificado)* — Reservado para próximos proyectos: **#20 TLS Mutual Authentication** y **#35 PKI Infrastructure**.

## Especificaciones Técnicas
* **Hipervisor:** Oracle VirtualBox.
* **Firewall/Router:** pfSense 2.8.1-RELEASE.
* **SO de Gestión:** Windows Tiny10 (Optimizado para bajo consumo de recursos).
* **Herramientas de Seguridad:** Kali Linux (Rolling Edition).
* **Conmutación de Red:** Redes Internas virtualizadas (VLANs) para aislamiento a nivel de hardware.

## Arquitectura de Red
El laboratorio está segmentado lógicamente en tres zonas distintas gestionadas por el gateway pfSense:

| Segmento | Interfaz | Subred | Propósito |
| :--- | :--- | :--- | :--- |
| **WAN** | `vtnet0` | DHCP (Bridged) | Conectividad externa |
| **Management** | `vtnet1` | 192.168.10.0/24 | Administración segura vía Windows Tiny10 |
| **Lab/Attack** | `vtnet2` | 192.168.20.0/24 | Zona de pruebas activas (Kali Linux y Objetivos) |

## Evidencia y Topología
El estado lógico de la topología de red segmentada se muestra a continuación:
![Topología de Red Final](./diagrams/logical-topology.PNG)

## Cómo Replicar
1. **Configuraciones:** Importar los archivos XML ubicados en el directorio [`./configs/`](./configs/) (exportados desde pfSense).
2. **Topología:** Tomar como referencia los diagramas en [`./diagrams/`](./diagrams/) y las capturas en [`./Architecture/`](./Architecture/) para coincidir con los nombres de Red Interna en VirtualBox.

Para un desglose detallado paso a paso del proceso de instalación, incluyendo capturas de consola y mapeo del hipervisor, consultá la [Documentación de Arquitectura](./Architecture/README.md).
