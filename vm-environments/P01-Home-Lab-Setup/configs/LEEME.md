🌐 **Idioma:** [English](./README.md) | [Español](./LEEME.md)

# Archivos de Configuración de Red
Este directorio contiene las configuraciones serializadas necesarias para replicar el entorno del laboratorio.

## Configuración de pfSense (`pfsense-lab-config.xml`)
Este archivo es un respaldo XML completo del gateway de seguridad pfSense. Incluye:
* **Asignación de Interfaces:** Mapeo para WAN, Management (VLAN 10) y Lab/Attack (VLAN 20).
* **Tabla de Enrutamiento:** Rutas estáticas y definiciones de gateway para NAT virtualizado.
* **Servicios:** Concesiones del servidor DHCP y configuraciones del DNS Resolver (Unbound).
* **Ajustes del Sistema (System Tunables):** Optimizaciones para ejecutar pfSense como huésped en un hipervisor Tipo 2.

## Cómo Importar
1. Desplegá una nueva instancia de pfSense en VirtualBox con 3 adaptadores de red.
2. Accedé a la WebGUI (`https://<pfsense-ip>`).
3. Navegá a **Diagnostics > Backup & Restore**.
4. En **Restore configuration**, subí este archivo y hacé clic en **Restore Configuration**.

> **Nota:** Asegurate de que los nombres de las Redes Internas en VirtualBox coincidan con los definidos en los diagramas de [Architecture](../Architecture/) para mantener la conectividad.
