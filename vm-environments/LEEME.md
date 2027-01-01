🌐 **Idioma:** [English](./README.md) | [Español](./LEEME.md)

# Arquitectura de Entorno Virtual y Home Lab

Esta carpeta contiene la documentación técnica y los detalles de configuración de mi entorno principal de virtualización. Este laboratorio está diseñado para simular una red corporativa y realizar pruebas de administración, automatización y hardening de seguridad.

## 🏗️ Topología de Red y Arquitectura
El entorno está construido sobre **Oracle VirtualBox**, utilizando un enfoque de red multisegmentada para aislar servicios y simular el flujo de tráfico del mundo real. El núcleo de la red está gestionado por **pfSense**, que se encarga del enrutamiento inter-VLAN, las reglas de firewall y NAT para todo el laboratorio.

### Subredes e Instancias:
* **Segmento de Gestión (Management):** Aloja el **Controlador de Dominio Windows Server Core 2022**.
* **Nodo Ofensivo:** Una instancia personalizada de **Kali Linux** para auditorías de seguridad y pruebas de red.
* **Nodo Estación de Trabajo (Workstation):** Una instancia optimizada (debloated) de **Tiny10 (Windows 10)** para pruebas en endpoints.

---

## 🚀 Proyectos Clave e Implementaciones

### 1. [Automatización de AD DS en Windows Server Core](./windows-server-2022-core-ad-automation)
Despliegue de un Controlador de Dominio sin interfaz gráfica (GUI) con aprovisionamiento automatizado de usuarios.
* **Estado:** Implementado.
* **Detalles:** Bosque `ghost.local`, creación masiva de usuarios (user001-user100) mediante PowerShell.

### 2. pfSense y Segmentación de Red
Implementación del gateway de seguridad principal.
* **Estado:** Implementado.
* **Detalles:** Configuración de concesiones DHCP estáticas para servidores de infraestructura e implementación de reglas básicas de firewall entre segmentos.

### 3. Optimización de Nodos Kali y Tiny10
Despliegue del sistema operativo y hardening inicial.
* **Estado:** Implementado.
* **Detalles:** Actualización de herramientas en Kali Linux; optimización (debloating) de Tiny10 para la gestión de recursos.

---

## 📊 Documentación del Laboratorio

### Diagramas de Red
Diagramas detallados de la topología de red del laboratorio.
* **[Ver Diagrama de Red (Red Interna y Adaptadores Puente)](./diagrams/network_topology_diagram.md)**
* **[Ver Estructura de Dominio Windows AD](./diagrams/ad_domain_structure.md)**
* **[Ver Tabla de Asignación de Hardware](./diagrams/hardware_allocation.md)**

---

## 🛡️ Hardening de Infraestructura
El laboratorio sigue el principio de **Menor Funcionalidad** (*Least Functionality*). Al utilizar Windows Server Core y distribuciones livianas especializadas, se reduce la superficie de ataque y se maximiza la asignación de recursos para un mejor rendimiento durante simulaciones de red de alto estrés.
