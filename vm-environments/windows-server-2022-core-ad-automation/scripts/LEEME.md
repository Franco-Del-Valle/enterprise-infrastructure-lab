🌐 **Idioma:** [English](./README.md) | [Español](./LEEME.md)

# Windows Server 2022 Core — Scripts de Automatización y Seguridad

Este directorio contiene los scripts de PowerShell utilizados para automatizar el aprovisionamiento en Active Directory, el hardening del sistema operativo y el despliegue de almacenamiento cifrado en el entorno de laboratorio **Windows Server 2022 Core**.

## 📂 Inventario de Scripts

| Script | Proyecto | Descripción |
| :--- | :--- | :--- |
| [`bulk-users.ps1`](./bulk-users.ps1) | AD DS Lab | Crea la Unidad Organizativa `LinkNet_Users`, aprovisiona 100 usuarios de prueba (`user001`–`user100`) y valida los primeros 15 objetos. |
| [`Set-Server-Hardening-P03.ps1`](./Set-Server-Hardening-P03.ps1) | Proyecto 03 | Aplica una línea base de hardening integral (políticas de cuenta, firewall, servicios, auditoría, protocolos heredados y TLS 1.2+). |
| [`Setup-SecureStorage-P04.ps1`](./Setup-SecureStorage-P04.ps1) | Proyecto 04 | Inicializa un disco en bruto (GPT), formatea un volumen NTFS (`E:`), habilita BitLocker (`XtsAes256`) y verifica el estado de cifrado. |

---

## 🛠️ Detalles de los Scripts

### 1. `bulk-users.ps1`
Automatiza la creación masiva de usuarios para el dominio `ghost.local`:
* Crea la Unidad Organizativa `LinkNet_Users` bajo `DC=ghost,DC=local`.
* Ejecuta un bucle de `1..100` para crear desde `user001` hasta `user100` con `-Enabled $true` y `-ChangePasswordAtLogon $true`.
* Consulta y muestra los primeros 15 objetos creados para una verificación rápida[cite: 14].

### 2. `Set-Server-Hardening-P03.ps1`
Implementa una línea base de seguridad orientada a Windows Server Core:
1. **Política de Cuentas y Contraseñas:** Fuerza la expiración de contraseña del usuario `Administrator` y configura el bloqueo de cuenta (5 intentos fallidos, duración/ventana de 30 minutos).
2. **Firewall (Default Deny):** Establece el tráfico entrante en `Block` para los perfiles Domain, Public y Private, manteniendo habilitado ICMPv4 (ping).
3. **Optimización de Servicios:** Detiene y deshabilita `Spooler`, `RemoteRegistry` y `WSearch`.
4. **Registro y Auditoría:** Habilita la auditoría de éxitos y fallos para la subcategoría `Logon` (Event IDs 4624/4625).
5. **Defensa contra Protocolos Heredados:** Deshabilita `SMBv1` y `LLMNR` (`EnableMulticast = 0`).
6. **Hardening Criptográfico:** Deshabilita `SSL 2.0`, `SSL 3.0`, `TLS 1.0` y `TLS 1.1` en SCHANNEL, y fuerza `SchUseStrongCrypto` (TLS 1.2+) para .NET Framework[cite: 16].

### 3. `Setup-SecureStorage-P04.ps1`
Automatiza el aprovisionamiento de cifrado completo de disco (FDE) para almacenamiento secundario:
1. Pone en línea los discos sin conexión e inicializa el Disco 1 como **GPT**.
2. Crea una partición de tamaño máximo en la letra **`E:`** y la formatea en **NTFS** (`BitLocker_Lab`).
3. Habilita **BitLocker** usando `XtsAes256`, `-UsedSpaceOnly` y protector por contraseña.
4. Muestra el estado del volumen y el porcentaje de cifrado para su validación[cite: 15].

## ⚠️ Requisitos de Uso
* Ejecutar todos los scripts desde una sesión elevada de **PowerShell** (Ejecutar como Administrador).
* Las credenciales y rutas están definidas para pruebas en laboratorio aislado; ajustar las variables antes de usarlos en cualquier otro entorno.
* Se recomienda reiniciar el servidor luego de ejecutar `Set-Server-Hardening-P03.ps1`[cite: 16].
