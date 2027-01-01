🌐 **Idioma:** [English](./README.md) | [Español](./LEEME.md)

# Windows Server 2022 Core: Automatización de AD DS y Laboratorio de Infraestructura

Este proyecto documenta el despliegue integral de un entorno **Windows Server 2022 Core** y la automatización de la gestión de identidades utilizando **PowerShell CLI**.

## 📁 Estructura de Carpetas
- **`./assets/`** — Evidencia visual de la configuración de IP estática, instalación del rol AD DS, promoción del bosque y verificación de usuarios masivos.
- **`./scripts/`** — Scripts de automatización en PowerShell:
  - [`bulk-users.ps1`](./scripts/bulk-users.ps1) — Aprovisionamiento automatizado de 100 usuarios de AD (`user001`–`user100`).
  - [`Set-Server-Hardening-P03.ps1`](./scripts/Set-Server-Hardening-P03.ps1) — Línea base de hardening del SO (Proyecto 03).
  - [`Setup-SecureStorage-P04.ps1`](./scripts/Setup-SecureStorage-P04.ps1) — Automatización de cifrado de disco / BitLocker (Proyecto 04).

## 🛠️ Implementación Técnica

### 1. Identidad de Red y Línea Base
El servidor fue configurado por línea de comandos para asegurar persistencia de red y visibilidad dentro del entorno de laboratorio:
* **Hostname:** `GHOST-WINSERV`
* **Red:** Direccionamiento IPv4 estático.
* **Plataforma:** Oracle VirtualBox (Hipervisor Tipo 2).

### 2. Rol AD DS y Promoción de Dominio
Aprovisionamiento del servidor como **Controlador de Dominio** para el bosque `ghost.local`:
* Instalación del rol mediante `Install-WindowsFeature`.
* Despliegue del bosque utilizando `Install-ADDSForest`, aplicando requisitos de complejidad para la contraseña DSRM.

### 3. Automatización Escalable de Usuarios (PowerShell)
Para simular un entorno empresarial de producción, desarrollé y ejecuté un bucle en PowerShell (ver [`./scripts/bulk-users.ps1`](./scripts/bulk-users.ps1)) para automatizar el aprovisionamiento de 100 usuarios dentro de una Unidad Organizativa (OU) dedicada.

**Lógica de Automatización:**
```powershell
$pw = ConvertTo-SecureString "LinkNet.2026*" -AsPlainText -Force
$path = "OU=LinkNet_Users,DC=ghost,DC=local"

for ($i=1; $i -le 100; $i++) {
    $n = "user" + $i.ToString("000")
    New-ADUser -Name $n -SamAccountName $n -Path $path -AccountPassword $pw -Enabled $true -ChangePasswordAtLogon $true
}
```

## 💼 Evidencia Técnica

### Configuración Exitosa de IP Estática
Esta captura confirma la configuración de red persistente requerida para un Controlador de Dominio estable:

![Configuración Exitosa de IP Estática](./assets/succesfully-enabled-static-adressing.PNG)

### Despliegue del Rol AD DS
Validación del proceso de instalación de binarios previo a la promoción del bosque:

![Progreso de Instalación AD DS](./assets/ad-ds-installation-progress.PNG)
![Instalación Exitosa del Rol AD DS](./assets/ad-ds-role-success.PNG)

### Promoción del Bosque (`ghost.local`)
Despliegue y confirmación del nuevo bosque de Active Directory:

![Promoción del Bosque AD DS](./assets/ad-ds-forest-promotion.jpeg)
![Promoción Exitosa de AD DS](./assets/ad-ds-promotion-success.PNG)

## 📊 Automatización Masiva y Validación de Base de Datos
Esta captura demuestra la ejecución del script y la consulta posterior confirmando la creación exitosa de los objetos en Active Directory:

![Automatización AD y Verificación](./assets/ad-automation-and-verification.PNG)

## 🛡️ Perspectiva de Hardening y Seguridad
Al utilizar la edición Server Core, la superficie de ataque del SO se minimiza significativamente (menor consumo de recursos). Esta configuración sirve como una base segura para futuras pruebas de Objetos de Política de Grupo (GPO), defensa contra movimiento lateral y control de acceso centralizado. La eliminación de la GUI y binarios innecesarios se alinea con el principio de Menor Funcionalidad (*Least Functionality*).
