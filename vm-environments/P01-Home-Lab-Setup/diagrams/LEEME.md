🌐 **Idioma:** [English](./README.md) | [Español](./LEEME.md)

# Evidencia de Topología de Red y Políticas de Firewall

Este directorio contiene la evidencia visual que documenta el estado lógico del gateway **pfSense** y la validación de las políticas de firewall con estado (*stateful*) entre los segmentos aislados del laboratorio.

## 1. Topología Lógica y Estado de Interfaces
Vista del panel principal de `pfSense.home.arpa` (`2.8.1-RELEASE` en VirtualBox) confirmando que todas las interfaces virtuales se encuentran activas y correctamente direccionadas:
* **WAN:** `192.168.1.39` (Puente / Conectividad externa)
* **LAN (Management):** `192.168.10.1`
* **OPT1 (Lab/Attack):** `192.168.20.1`

![Topología Lógica y Dashboard de pfSense](./logical-topology.PNG)

## 2. Validación de Políticas de Firewall (OPT1 / Segmento Lab)
Por defecto, pfSense aplica una política de *denegación implícita* en las interfaces opcionales recién creadas (`OPT1`). La siguiente secuencia valida el aislamiento y el acceso controlado hacia el exterior para el nodo de laboratorio **Kali Linux**.

### A. Estado Pre-Regla (Bloqueado por Defecto)
Prueba de conectividad (`ping -c4 8.8.8.8`) desde Kali Linux antes de agregar reglas de salida, resultando en **100% de pérdida de paquetes**:

![Kali Linux Bloqueado Pre-Regla](./kali-pre-rule-blocked.PNG)

### B. Implementación de la Regla de Firewall
Regla de paso (*Pass*) aplicada en la interfaz **`OPT1`** permitiendo tráfico IPv4 desde `OPT1 subnets` hacia destinos externos (`Permitir internet a red de laboratorio Kali`):

![Política de Firewall OPT1 en pfSense](./firewall-lab-policy.PNG)

### C. Estado Post-Regla (Acceso Habilitado)
Ping de verificación (`ping -c4 8.8.8.8`) luego de aplicar la regla de firewall, confirmando **0% de pérdida de paquetes** y latencia estable (~5.15 ms promedio):

![Kali Linux Conectividad Exitosa Post-Regla](./kali-post-rule-success.PNG)
