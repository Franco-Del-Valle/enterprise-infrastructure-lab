🌐 **Idioma:** [English](./README.md) | [Español](./LEEME.md)

# Documentación de Arquitectura de Red y Despliegue

Este directorio contiene la evidencia visual y las especificaciones técnicas de la capa base del laboratorio. El despliegue siguió un enfoque estructurado, desde la instalación limpia del sistema operativo hasta la configuración avanzada vía web.

## 🛠️ Fase 1: Instalación del SO y Configuración por Consola
La fase inicial se centró en el aprovisionamiento del gateway de seguridad pfSense en el hipervisor VirtualBox.

* **Instalación Base:** Particionado estándar basado en FreeBSD y despliegue del sistema central.
  ![Instalación](./pfsense-01-install-start.PNG)
  ![Limpieza](./pfsense-03-vbox-cleanup.png)
* **Mapeo de Hardware:** Asignación manual de interfaces de red virtuales (`vtnet`) para coincidir con la topología lógica.
  ![Asignaciones](./pfsense-04-console-assign.PNG)
* **Identidad y Direccionamiento:** Definición de la IP del Gateway de Gestión (`192.168.10.1`).
  ![Configuración IP](./pfsense-05-console-ip.PNG)
  ![Menú Principal](./pfsense-06-console.menu.PNG)

## 🌐 Fase 2: Aprovisionamiento Vía Web (desde Tiny10)
Una vez establecida la línea base en consola, la parametrización final se realizó a través del segmento seguro de Gestión (Management).

* **Acceso Administrativo:** Inicio de sesión seguro en la WebGUI desde el nodo Windows Tiny10.
  ![Inicio de Sesión Web](./pfsense-07-webgui-login.PNG)
* **Asistente de Hardening del Sistema:**
  * **DNS/NTP:** Configurado para el registro sincronizado de eventos de seguridad.
    ![NTP](./pfsense-09-wizard-ntp.PNG)
  * **Ajuste de WAN:** Supresión de tráfico RFC1918 para evitar fugas de subredes locales.
    ![WAN](./pfsense-10-wizard-wan.PNG)

## 🔌 Fase 3: Mapeo en el Hipervisor y Conectividad
Validación de la traducción físico-a-virtual (P2V) en todos los nodos del laboratorio.

* **Aislamiento de Segmentos:** Evidencia de Redes Internas dedicadas para VLAN 10 y VLAN 20.
  ![Mapeo VLAN 10](./pfsense-vlan10-config.PNG)
  ![Mapeo VLAN 20](./pfsense-vlan20-config.PNG)
* **Integración de Endpoints:** Vinculación exitosa de Windows Server y Kali Linux al segmento Lab.
  ![Mapeo WinServer](./winserver-vlan-mapping.PNG)
  ![Mapeo Kali](./kali-vlan-mapping.PNG)

## 📊 Topología Lógica Final
El panel principal finalizado mostrando todas las interfaces activas, aseguradas y enrutando el tráfico correctamente.

![Dashboard Final](./pfsense-13-final-dashboard.PNG)
