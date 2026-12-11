# Windows Filesystem Structure

A practical reference to the Windows directory hierarchy, system folders, user profiles, application data, configuration files, logs, permissions, and security-related locations.

> **Note:** This guide primarily covers modern Windows 10 and Windows 11 systems, with references to Windows Server where relevant. Directory layouts may differ depending on Windows versions, editions, installed applications, and system configuration.

---

## Table of Contents

- [1. Understanding the Windows Filesystem](#1-understanding-the-windows-filesystem)
- [2. Drive Letters and Root Directories](#2-drive-letters-and-root-directories)
- [3. The Windows Directory](#3-the-windows-directory)
- [4. System32 and SysWOW64](#4-system32-and-syswow64)
- [5. Program Files](#5-program-files)
- [6. Users and User Profiles](#6-users-and-user-profiles)
- [7. AppData and Application Data](#7-appdata-and-application-data)
- [8. ProgramData](#8-programdata)
- [9. Windows Configuration and Registry](#9-windows-configuration-and-registry)
- [10. Temporary Directories](#10-temporary-directories)
- [11. Windows Logs and Event Logs](#11-windows-logs-and-event-logs)
- [12. Boot and Recovery Directories](#12-boot-and-recovery-directories)
- [13. Drivers and Hardware](#13-drivers-and-hardware)
- [14. Network and Shared Directories](#14-network-and-shared-directories)
- [15. Important Security-Related Locations](#15-important-security-related-locations)
- [16. NTFS Permissions and File Attributes](#16-ntfs-permissions-and-file-attributes)
- [17. Windows Filesystem Navigation and Inspection](#17-windows-filesystem-navigation-and-inspection)
- [18. Windows Filesystem Enumeration for Security Assessments](#18-windows-filesystem-enumeration-for-security-assessments)
- [19. Quick Reference](#19-quick-reference)
- [20. References](#20-references)

---

# 1. Understanding the Windows Filesystem

Windows organizes files and directories using a hierarchical structure.

Unlike Linux, which uses a single root directory `/`, Windows commonly uses separate drive letters to identify storage volumes.

Examples:

```text
C:\
D:\
E:\
```

A typical Windows installation uses `C:\` as its primary system drive.

### Example Windows Directory Tree

```text
C:\
├── $Recycle.Bin
├── PerfLogs
├── Program Files
├── Program Files (x86)
├── ProgramData
├── Recovery
├── System Volume Information
├── Users
│   ├── Administrator
│   ├── Public
│   └── Alice
│       ├── Desktop
│       ├── Documents
│       ├── Downloads
│       ├── AppData
│       └── Pictures
└── Windows
    ├── System32
    ├── SysWOW64
    ├── Temp
    ├── Logs
    ├── System
    └── WinSxS
```

This is a simplified representation. Actual installations contain many additional directories.

### Important Concepts

| Concept                     | Description                                                      |
| --------------------------- | ---------------------------------------------------------------- |
| Drive letter                | Identifies a volume, such as `C:`                                |
| Root directory              | Top-level directory of a drive, such as `C:\`                    |
| Absolute path               | Complete path beginning with a drive or network root             |
| Relative path               | Path interpreted from the current directory                      |
| Volume                      | Logical storage unit, commonly backed by a partition             |
| NTFS                        | Common Windows filesystem supporting permissions and metadata    |
| Reparse point               | Filesystem object that redirects or changes normal path handling |
| Junction                    | Directory reparse point referencing another location             |
| Symbolic link               | Filesystem reference to another path                             |
| Hard link                   | Another directory entry referencing the same file data           |
| Alternate Data Stream (ADS) | Additional named data stream associated with an NTFS file        |

### Absolute vs Relative Paths

Absolute paths:

```cmd
C:\Windows\System32
C:\Users\Alice\Documents
D:\Projects\Cybersecurity
```

Relative paths:

```cmd
Documents
..\Downloads
.\script.bat
```

Special path references:

| Symbol          | Meaning                            |
| --------------- | ---------------------------------- |
| `C:\`           | Root of the C: drive               |
| `.`             | Current directory                  |
| `..`            | Parent directory                   |
| `%USERPROFILE%` | Current user's profile directory   |
| `%WINDIR%`      | Windows installation directory     |
| `%TEMP%`        | Current user's temporary directory |

---

# 2. Drive Letters and Root Directories

Windows commonly identifies storage volumes using drive letters.

| Drive | Common Usage                                   |
| ----- | ---------------------------------------------- |
| `C:`  | Primary Windows installation                   |
| `D:`  | Secondary partition, storage, or optical drive |
| `E:`  | Additional storage or removable media          |
| `Z:`  | Sometimes used for mapped network drives       |

These are conventions, not fixed rules. A Windows system can use other drive letters or have its operating system installed on a different volume.

### Inspect Available Drives

CMD:

```cmd
wmic logicaldisk get caption,description,filesystem,size,freespace
```

PowerShell:

```powershell
Get-Volume
Get-PSDrive -PSProvider FileSystem
```

### Display Current Drive

CMD:

```cmd
echo %CD%
```

PowerShell:

```powershell
Get-Location
```

### Switch Drives in CMD

```cmd
C:
D:
E:
```

To switch drive and directory simultaneously:

```cmd
cd /d D:\Projects
```

---

# 3. The Windows Directory

## `C:\Windows`

The Windows directory contains core operating system files, system libraries, drivers, services, configuration data, and administrative utilities.

```text
C:\Windows\
├── System32\
├── SysWOW64\
├── WinSxS\
├── Fonts\
├── Logs\
├── Temp\
├── INF\
├── SoftwareDistribution\
├── System\
└── servicing\
```

### Important Subdirectories

| Directory              | Purpose                                           |
| ---------------------- | ------------------------------------------------- |
| `System32`             | Core Windows system binaries and libraries        |
| `SysWOW64`             | 32-bit system binaries on 64-bit Windows          |
| `WinSxS`               | Windows component store                           |
| `Fonts`                | Installed system fonts                            |
| `Logs`                 | Windows component and system logs                 |
| `Temp`                 | System temporary files                            |
| `INF`                  | Device installation information files             |
| `SoftwareDistribution` | Windows Update working data                       |
| `System`               | Additional Windows system files                   |
| `servicing`            | Windows servicing and component maintenance files |

### Inspect the Directory

```cmd
dir C:\Windows
dir C:\Windows /a
```

PowerShell:

```powershell
Get-ChildItem C:\Windows -Force
```

> Many files and directories under `C:\Windows` are protected. Avoid modifying or deleting system files manually.

---

# 4. System32 and SysWOW64

These are two important Windows directories, particularly when understanding application architecture.

## `C:\Windows\System32`

Contains core Windows executables, DLLs, and system utilities.

Examples:

| File                                    | Purpose                            |
| --------------------------------------- | ---------------------------------- |
| `cmd.exe`                               | Command Prompt                     |
| `WindowsPowerShell\v1.0\powershell.exe` | Windows PowerShell                 |
| `taskmgr.exe`                           | Task Manager                       |
| `regedit.exe`                           | Registry Editor                    |
| `services.exe`                          | Service Control Manager process    |
| `lsass.exe`                             | Local Security Authority Subsystem |
| `svchost.exe`                           | Service Host                       |
| `notepad.exe`                           | Notepad                            |
| `ipconfig.exe`                          | Network configuration utility      |
| `netstat.exe`                           | Network statistics utility         |

## `C:\Windows\SysWOW64`

On 64-bit Windows, this directory primarily contains 32-bit Windows system binaries and libraries.

### Why the Names Are Confusing

On 64-bit Windows:

| Directory  | Architecture           |
| ---------- | ---------------------- |
| `System32` | 64-bit system binaries |
| `SysWOW64` | 32-bit system binaries |

WOW64 stands for Windows 32-bit on Windows 64-bit.

It allows 32-bit applications to run on 64-bit Windows.

### Windows Filesystem Redirection

A 32-bit application accessing certain system paths may be redirected from `System32` to `SysWOW64`.

This is part of Windows compatibility behavior.

A 32-bit process can access the native 64-bit system directory through the special `Sysnative` alias in supported contexts:

```text
C:\Windows\Sysnative
```

`Sysnative` is not an ordinary directory and is generally exposed to 32-bit processes.

---

# 5. Program Files

Windows separates installed application directories into different locations depending on application architecture and installation scope.

## `C:\Program Files`

Commonly contains installed 64-bit applications on 64-bit Windows.

Example:

```text
C:\Program Files\
├── Common Files\
├── Google\
├── Microsoft Office\
├── Windows Defender\
└── Mozilla Firefox\
```

## `C:\Program Files (x86)`

Commonly contains installed 32-bit applications on 64-bit Windows.

Example:

```text
C:\Program Files (x86)\
├── Common Files\
├── Internet Explorer\
└── ApplicationName\
```

## `C:\Program Files\Common Files`

Contains shared application components used by multiple programs.

### Important Notes

- Installed applications may have their own directories.
- Applications can also be installed in custom locations.
- Portable applications may run without a traditional installation.
- Application-specific permissions vary.

Inspect:

```cmd
dir "C:\Program Files"
dir "C:\Program Files (x86)"
```

---

# 6. Users and User Profiles

## `C:\Users`

Contains user profile directories.

Example:

```text
C:\Users\
├── Administrator\
├── Public\
├── Default\
└── Alice\
    ├── Desktop\
    ├── Documents\
    ├── Downloads\
    ├── Favorites\
    ├── Music\
    ├── Pictures\
    ├── Videos\
    ├── AppData\
    └── NTUSER.DAT
```

### Common User Directories

| Directory     | Purpose                                          |
| ------------- | ------------------------------------------------ |
| `Desktop`     | User desktop files                               |
| `Documents`   | Personal documents                               |
| `Downloads`   | Downloaded files                                 |
| `Pictures`    | Images                                           |
| `Music`       | Audio files                                      |
| `Videos`      | Video files                                      |
| `Favorites`   | Browser favorites on systems using this location |
| `AppData`     | User-specific application data                   |
| `Contacts`    | Contact information                              |
| `Saved Games` | Saved game data                                  |

### Special User Directories

| Directory                | Purpose                                                        |
| ------------------------ | -------------------------------------------------------------- |
| `C:\Users\Public`        | Files intended to be accessible to multiple users              |
| `C:\Users\Default`       | Template profile used when creating new user profiles          |
| `C:\Users\Administrator` | Common profile location for the built-in Administrator account |

The actual Administrator profile may be named or located differently if the account configuration has been changed.

### User Profile Environment Variable

```cmd
echo %USERPROFILE%
```

Example:

```text
C:\Users\Alice
```

PowerShell:

```powershell
$env:USERPROFILE
```

### Important User Files

| File                | Purpose                                           |
| ------------------- | ------------------------------------------------- |
| `NTUSER.DAT`        | User-specific registry hive                       |
| `NTUSER.DAT.LOG1`   | Transaction log associated with the registry hive |
| `NTUSER.DAT.LOG2`   | Additional transaction log                        |
| `UsrClass.dat`      | User-specific class and shell configuration data  |
| `UsrClass.dat.LOG1` | Associated transaction log                        |
| `UsrClass.dat.LOG2` | Associated transaction log                        |

`NTUSER.DAT` is particularly important because it stores user-specific Windows Registry information.

---

# 7. AppData and Application Data

## `C:\Users\<username>\AppData`

Stores application-specific data belonging to an individual user.

It is normally hidden in File Explorer.

Example:

```text
C:\Users\Alice\AppData\
├── Local\
├── LocalLow\
└── Roaming\
```

### AppData Directories

| Directory          | Purpose                                                                      |
| ------------------ | ---------------------------------------------------------------------------- |
| `AppData\Local`    | User-specific data that generally stays on the local computer                |
| `AppData\LocalLow` | User-specific data for applications operating with lower integrity levels    |
| `AppData\Roaming`  | User-specific data designed to roam with a profile in supported environments |

### 1. Local

Example:

```text
C:\Users\Alice\AppData\Local\
```

Commonly contains:

- Application caches.
- Local application databases.
- Temporary application data.
- Browser profiles and data.
- Application settings that are not intended to roam.

### 2. LocalLow

Example:

```text
C:\Users\Alice\AppData\LocalLow\
```

Used by certain applications with lower integrity requirements.

It may contain application-specific data and browser-related information.

### 3. Roaming

Example:

```text
C:\Users\Alice\AppData\Roaming\
```

Commonly contains:

- Application settings.
- User-specific configuration.
- Application profiles.
- Data designed for profile roaming.

### Environment Variables

```cmd
echo %APPDATA%
echo %LOCALAPPDATA%
```

PowerShell:

```powershell
$env:APPDATA
$env:LOCALAPPDATA
```

---

# 8. ProgramData

## `C:\ProgramData`

Stores application data shared across users.

Unlike AppData, which belongs to individual user profiles, ProgramData is intended for machine-wide application data.

Example:

```text
C:\ProgramData\
├── Microsoft\
├── Package Cache\
└── ApplicationName\
```

Common contents:

- Shared application configuration.
- Application databases.
- Software update data.
- Shared caches.
- Application logs.
- Licensing and service-related data.

### AppData vs ProgramData

| Location         | Scope                                   |
| ---------------- | --------------------------------------- |
| `%APPDATA%`      | Current user's roaming application data |
| `%LOCALAPPDATA%` | Current user's local application data   |
| `%PROGRAMDATA%`  | Machine-wide application data           |
| `%USERPROFILE%`  | Current user's profile                  |

Inspect:

```cmd
dir C:\ProgramData /a
echo %PROGRAMDATA%
```

Some directories under ProgramData have restricted permissions.

---

# 9. Windows Configuration and Registry

Windows uses the Registry as a centralized hierarchical database for system-wide and user-specific configuration.

Unlike Linux, where many application and system settings are stored in text files under `/etc`, Windows commonly stores configuration in the Registry.

## Registry Structure

The Registry is organized into root keys called hives.

| Root Key                     | Purpose                                           |
| ---------------------------- | ------------------------------------------------- |
| `HKEY_LOCAL_MACHINE` (HKLM)  | Machine-wide configuration                        |
| `HKEY_CURRENT_USER` (HKCU)   | Current user's configuration                      |
| `HKEY_CLASSES_ROOT` (HKCR)   | File associations and COM class registration view |
| `HKEY_USERS` (HKU)           | Loaded user registry profiles                     |
| `HKEY_CURRENT_CONFIG` (HKCC) | Current hardware profile information              |

### Important Registry Locations

| Registry Path                                        | Purpose                                                   |
| ---------------------------------------------------- | --------------------------------------------------------- |
| `HKLM\SOFTWARE`                                      | Installed software and system-wide application settings   |
| `HKLM\SYSTEM`                                        | System configuration, services, drivers, and control sets |
| `HKLM\SAM`                                           | Local account database registry hive                      |
| `HKLM\SECURITY`                                      | Local security policy and related data                    |
| `HKLM\HARDWARE`                                      | Hardware configuration information                        |
| `HKCU\Software`                                      | Current user's application settings                       |
| `HKCU\Environment`                                   | Current user's environment variables                      |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Run` | Current-user startup programs                             |
| `HKLM\Software\Microsoft\Windows\CurrentVersion\Run` | Machine-wide startup programs                             |

### Registry Hive Files

The Registry's persistent hive files are stored on disk.

| File                                                               | Purpose                                          |
| ------------------------------------------------------------------ | ------------------------------------------------ |
| `C:\Windows\System32\Config\SAM`                                   | Local Security Accounts Manager hive             |
| `C:\Windows\System32\Config\SYSTEM`                                | System configuration hive                        |
| `C:\Windows\System32\Config\SOFTWARE`                              | Software configuration hive                      |
| `C:\Windows\System32\Config\SECURITY`                              | Security configuration hive                      |
| `C:\Windows\System32\Config\DEFAULT`                               | Default user-related configuration hive          |
| `C:\Users\<username>\NTUSER.DAT`                                   | User-specific registry hive                      |
| `C:\Users\<username>\AppData\Local\Microsoft\Windows\UsrClass.dat` | User-specific class and shell configuration hive |

Access to several of these files is highly restricted.

### Inspect the Registry

Open Registry Editor:

```cmd
regedit
```

Query a registry key:

```cmd
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion"
```

Query startup entries:

```cmd
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run"
reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Run"
```

Export a registry key:

```cmd
reg export "HKCU\Software" software-backup.reg
```

> **Important:** The Registry is critical to Windows operation. Incorrect modifications can break applications, services, or the operating system. Export relevant keys before making changes.

---

# 10. Temporary Directories

Windows uses temporary directories for files created during application execution, installation, updates, and other operations.

## User Temporary Directory

Common location:

```text
C:\Users\<username>\AppData\Local\Temp
```

Environment variable:

```cmd
echo %TEMP%
echo %TMP%
```

## System Temporary Directory

Common location:

```text
C:\Windows\Temp
```

### Comparison

| Location          | Purpose                                         |
| ----------------- | ----------------------------------------------- |
| `%TEMP%`          | Current user's temporary directory              |
| `%TMP%`           | Common alternative temporary directory variable |
| `C:\Windows\Temp` | System-wide temporary directory                 |

Inspect:

```cmd
dir "%TEMP%" /a
dir C:\Windows\Temp /a
```

Temporary files may contain application artifacts, installer data, diagnostic files, or incomplete operations.

Do not assume all temporary files are safe to delete while applications or services are using them.

---

# 11. Windows Logs and Event Logs

Windows records system, application, security, and service activity through Event Logging.

## Event Viewer

Open Event Viewer:

```cmd
eventvwr.msc
```

Important event log categories:

| Log              | Purpose                                       |
| ---------------- | --------------------------------------------- |
| Application      | Application-related events                    |
| Security         | Authentication, auditing, and security events |
| System           | Windows system and service events             |
| Setup            | Windows installation and servicing events     |
| Forwarded Events | Events forwarded from other systems           |

### Event Log Storage

Common location:

```text
C:\Windows\System32\winevt\Logs\
```

Files generally use the `.evtx` extension.

Examples:

```text
Application.evtx
Security.evtx
System.evtx
Setup.evtx
```

### Query Events Using CMD

```cmd
wevtutil el
wevtutil qe System /c:10 /rd:true /f:text
wevtutil qe Security /c:10 /rd:true /f:text
```

| Command       | Purpose                                        |
| ------------- | ---------------------------------------------- |
| `wevtutil el` | Lists event logs                               |
| `wevtutil qe` | Queries events                                 |
| `/c:10`       | Limits output to 10 events                     |
| `/rd:true`    | Displays events in reverse chronological order |
| `/f:text`     | Uses text output format                        |

### Query Events Using PowerShell

```powershell
Get-WinEvent -LogName System -MaxEvents 10
Get-WinEvent -LogName Security -MaxEvents 10
```

Access to the Security log is restricted according to user privileges and system policy.

### Windows Error Reporting

Common location:

```text
C:\ProgramData\Microsoft\Windows\WER\
```

Stores Windows Error Reporting data, including diagnostic reports and crash-related information.

---

# 12. Boot and Recovery Directories

Windows uses several files and partitions to start and recover the operating system.

## `C:\Boot`

On some Windows installations, boot-related files and configuration may be stored under this directory.

## EFI System Partition

On UEFI-based systems, boot files are commonly stored in a separate EFI System Partition.

A typical location when mounted:

```text
S:\EFI\Microsoft\Boot\
```

The drive letter `S:` is only an example; the EFI partition is not necessarily assigned a drive letter during normal Windows operation.

## Boot Configuration Data (BCD)

Windows stores boot configuration in the Boot Configuration Data store.

Inspect:

```cmd
bcdedit
bcdedit /enum
bcdedit /enum all
```

BCD configuration is particularly important for understanding Windows boot behavior.

## Recovery

Windows Recovery Environment (WinRE) provides recovery and troubleshooting capabilities.

Recovery-related files may be located on a separate recovery partition.

Common system utility:

```cmd
reagentc /info
```

Displays Windows Recovery Environment configuration.

---

# 13. Drivers and Hardware

Windows drivers allow the operating system to communicate with hardware and certain virtual devices.

## Driver Store

Common location:

```text
C:\Windows\System32\DriverStore\FileRepository\
```

Contains driver packages staged in the Windows Driver Store.

## Drivers Directory

Common location:

```text
C:\Windows\System32\drivers\
```

Contains kernel-mode driver files, commonly using the `.sys` extension.

Examples:

```text
ntfs.sys
tcpip.sys
ndis.sys
```

### Inspect Installed Drivers

CMD:

```cmd
driverquery
driverquery /v
driverquery /fo table
```

PowerShell:

```powershell
Get-CimInstance Win32_SystemDriver
```

### Inspect Hardware

```cmd
devmgmt.msc
```

Opens Device Manager.

### Driver File Extensions

| Extension | Purpose                                                             |
| --------- | ------------------------------------------------------------------- |
| `.sys`    | System and driver files                                             |
| `.inf`    | Driver installation information                                     |
| `.cat`    | Catalog files used for package integrity and signature verification |
| `.dll`    | Dynamic-link libraries                                              |
| `.exe`    | Executable programs                                                 |

---

# 14. Network and Shared Directories

Windows supports local and network-based shared directories.

## Network Shares

Network shares commonly use UNC paths.

Example:

```text
\\SERVER\Share
```

Format:

```text
\\hostname\share_name
```

### Access Network Shares

```cmd
net view \\SERVER
net use
net use Z: \\SERVER\Share
```

Disconnect:

```cmd
net use Z: /delete
```

## Public User Directory

Common location:

```text
C:\Users\Public
```

Intended for files that may be shared among local users, depending on permissions.

## Administrative Shares

Windows commonly exposes administrative shares on systems where the relevant services and policies allow them.

| Share    | Purpose                                          |
| -------- | ------------------------------------------------ |
| `C$`     | Administrative share for the C: drive            |
| `ADMIN$` | Windows directory                                |
| `IPC$`   | Interprocess communication and named-pipe access |

Examples:

```cmd
net view \\SERVER
net use \\SERVER\C$
```

Access normally requires appropriate credentials and permissions.

---

# 15. Important Security-Related Locations

Understanding these paths is particularly useful when performing authorized Windows security assessments, incident investigations, and host enumeration.

## Authentication and Account Data

| Location                              | Purpose                     |
| ------------------------------------- | --------------------------- |
| `C:\Windows\System32\Config\SAM`      | Local account database hive |
| `C:\Windows\System32\Config\SYSTEM`   | System configuration hive   |
| `C:\Windows\System32\Config\SECURITY` | Security configuration hive |
| `C:\Windows\System32\config\`         | Registry hive storage       |
| `C:\Users\<username>\NTUSER.DAT`      | User-specific Registry hive |

These files contain sensitive security information and are protected by Windows.

## Credential and Authentication-Related Components

| Location                                     | Purpose                                     |
| -------------------------------------------- | ------------------------------------------- |
| `C:\Windows\System32\lsass.exe`              | Local Security Authority process executable |
| `C:\Windows\System32\LogonUI.exe`            | Windows sign-in interface                   |
| `C:\Windows\System32\CredentialUIBroker.exe` | Credential user-interface broker            |
| `C:\Windows\System32\drivers\etc\hosts`      | Local hostname mappings                     |

## Startup Locations

Windows supports several startup mechanisms.

Common Registry keys:

```text
HKCU\Software\Microsoft\Windows\CurrentVersion\Run
HKLM\Software\Microsoft\Windows\CurrentVersion\Run
```

Common Startup directories:

```text
%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup
%PROGRAMDATA%\Microsoft\Windows\Start Menu\Programs\Startup
```

Inspect:

```cmd
dir "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
dir "%PROGRAMDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
```

## Scheduled Tasks

Scheduled task configuration and task definitions are stored in locations including:

```text
C:\Windows\System32\Tasks\
C:\Windows\System32\Tasks\Microsoft\
```

Inspect scheduled tasks:

```cmd
schtasks /query
schtasks /query /fo LIST /v
```

## Services

Service configuration is stored in the Registry:

```text
HKLM\SYSTEM\CurrentControlSet\Services\
```

Inspect services:

```cmd
sc query
sc qc Spooler
```

## PowerShell History

PowerShell's default per-user command history location is commonly:

```text
%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt
```

Inspect:

```cmd
type "%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt"
```

The history file may not exist or may have been configured differently.

## IIS Web Server

Common IIS locations:

| Location                              | Purpose                     |
| ------------------------------------- | --------------------------- |
| `C:\inetpub\wwwroot\`                 | Common default website root |
| `C:\inetpub\logs\LogFiles\`           | IIS request logs            |
| `C:\Windows\System32\inetsrv\config\` | IIS configuration           |

Actual site roots and log paths may be customized.

## Windows Defender

Common locations include:

```text
C:\ProgramData\Microsoft\Windows Defender\
C:\Program Files\Windows Defender\
```

These directories contain security product files, configuration, and other related data.

---

# 16. NTFS Permissions and File Attributes

Windows commonly uses NTFS, which supports detailed Access Control Lists (ACLs).

Unlike traditional Unix permissions, Windows ACLs can specify permissions for individual users and groups.

## Understanding NTFS Permissions

Common permissions include:

| Permission           | Description                                                   |
| -------------------- | ------------------------------------------------------------- |
| Full Control         | Complete access, including changing permissions and ownership |
| Modify               | Read, write, execute, and delete                              |
| Read & Execute       | Read contents and execute files                               |
| List Folder Contents | List directory contents                                       |
| Read                 | Read file contents and metadata                               |
| Write                | Create or modify data                                         |
| Special Permissions  | Custom combinations of permissions                            |

## Inspect Permissions

CMD:

```cmd
icacls C:\Users
icacls C:\Windows\System32
```

PowerShell:

```powershell
Get-Acl C:\Users
```

## Modify Permissions

```cmd
icacls file.txt /grant username:R
icacls file.txt /grant username:M
icacls file.txt /grant username:F
```

Common permission abbreviations:

| Abbreviation | Permission       |
| ------------ | ---------------- |
| `F`          | Full Control     |
| `M`          | Modify           |
| `RX`         | Read and Execute |
| `R`          | Read             |
| `W`          | Write            |

## File Ownership

Inspect ownership:

```cmd
dir /q
```

Change ownership:

```cmd
takeown /f file.txt
```

> Be careful when changing ownership or ACLs on system files. Incorrect permissions can affect system security and application behavior.

## NTFS File Attributes

Windows files can have attributes such as:

| Attribute | Meaning       |
| --------- | ------------- |
| `R`       | Read-only     |
| `H`       | Hidden        |
| `S`       | System        |
| `A`       | Archive       |
| `D`       | Directory     |
| `L`       | Reparse point |

Inspect:

```cmd
attrib
attrib file.txt
```

Modify:

```cmd
attrib +h file.txt
attrib -h file.txt
attrib +r file.txt
attrib -r file.txt
```

## Alternate Data Streams (ADS)

NTFS supports named data streams associated with files.

A file may contain additional streams beyond its primary unnamed data stream.

Inspect streams using PowerShell:

```powershell
Get-Item file.txt -Stream *
```

Or Sysinternals Streams:

```cmd
streams.exe file.txt
```

ADS can be used by legitimate Windows features, but they are also relevant during forensic investigations because additional data may not appear in ordinary directory listings.

---

# 17. Windows Filesystem Navigation and Inspection

## List Files and Directories

CMD:

```cmd
dir
dir /a
dir /s
dir /b
```

PowerShell:

```powershell
Get-ChildItem
Get-ChildItem -Force
Get-ChildItem -Recurse
```

## Change Directory

CMD:

```cmd
cd C:\Windows
cd ..
cd \
```

PowerShell:

```powershell
Set-Location C:\Windows
```

## Find Files

CMD:

```cmd
where notepad
where /r C:\Windows notepad.exe
```

PowerShell:

```powershell
Get-ChildItem C:\Windows -Filter notepad.exe -Recurse
```

## Search File Contents

CMD:

```cmd
findstr /S /I "password" C:\Logs\*.txt
```

PowerShell:

```powershell
Select-String -Path C:\Logs\*.txt -Pattern "password"
```

## Display File Contents

CMD:

```cmd
type file.txt
more file.txt
```

PowerShell:

```powershell
Get-Content file.txt
```

## Inspect File Metadata

PowerShell:

```powershell
Get-Item file.txt | Format-List *
```

## Display Directory Structure

CMD:

```cmd
tree C:\
tree C:\Users
tree /F C:\Users\Alice
```

PowerShell:

```powershell
Get-ChildItem C:\Users -Directory
```

## Inspect Disk Usage

CMD:

```cmd
fsutil volume diskfree C:
```

PowerShell:

```powershell
Get-Volume
Get-ChildItem C:\Users -Directory
```

---

# 18. Windows Filesystem Enumeration for Security Assessments

When assessing a Windows machine in an authorized lab, filesystem knowledge helps identify user accounts, installed software, services, configuration, and security-relevant artifacts.

The following is a practical inspection checklist.

## 1. Identify the System

```cmd
hostname
whoami
systeminfo
echo %PROCESSOR_ARCHITECTURE%
```

## 2. Identify User Profiles

```cmd
dir C:\Users
echo %USERPROFILE%
echo %APPDATA%
echo %LOCALAPPDATA%
```

## 3. Inspect Installed Applications

```cmd
dir "C:\Program Files"
dir "C:\Program Files (x86)"
dir C:\ProgramData
```

## 4. Inspect Local Users and Groups

```cmd
net user
net localgroup
whoami /all
```

## 5. Inspect Startup Mechanisms

```cmd
schtasks /query /fo LIST /v
dir "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
```

Inspect Registry startup entries:

```cmd
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run"
reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Run"
```

## 6. Inspect Services

```cmd
sc query
sc qc Spooler
```

## 7. Inspect Permissions

```cmd
icacls C:\Users
icacls C:\ProgramData
```

## 8. Inspect Logs

```cmd
wevtutil el
wevtutil qe System /c:10 /rd:true /f:text
```

## 9. Inspect Network Configuration

```cmd
ipconfig /all
netstat -ano
arp -a
route print
```

## 10. Inspect Important System Locations

```cmd
dir C:\Windows\System32
dir C:\Windows\System32\drivers
dir C:\Windows\System32\Tasks
dir C:\Windows\System32\Config
```

Some directories and files require elevated privileges.

### Important Reminder

Not every unusual directory, file, service, or permission is a vulnerability. Investigate its purpose, ownership, access controls, execution context, and system role before drawing conclusions.

---

# 19. Quick Reference

## Major Windows Directories

| Path                              | Purpose                                  |
| --------------------------------- | ---------------------------------------- |
| `C:\`                             | Root of the system drive                 |
| `C:\Windows`                      | Windows operating system files           |
| `C:\Windows\System32`             | Core system binaries and libraries       |
| `C:\Windows\SysWOW64`             | 32-bit system binaries on 64-bit Windows |
| `C:\Windows\WinSxS`               | Windows component store                  |
| `C:\Windows\System32\drivers`     | Driver files                             |
| `C:\Windows\System32\Tasks`       | Scheduled task definitions               |
| `C:\Windows\System32\Config`      | Registry hive files                      |
| `C:\Program Files`                | Common 64-bit application directory      |
| `C:\Program Files (x86)`          | Common 32-bit application directory      |
| `C:\ProgramData`                  | Machine-wide application data            |
| `C:\Users`                        | User profiles                            |
| `C:\Users\Public`                 | Shared user profile directory            |
| `%APPDATA%`                       | User roaming application data            |
| `%LOCALAPPDATA%`                  | User local application data              |
| `%TEMP%`                          | User temporary directory                 |
| `C:\Windows\Temp`                 | System temporary directory               |
| `C:\Windows\System32\winevt\Logs` | Windows event logs                       |
| `C:\inetpub\wwwroot`              | Common IIS website root                  |
| `C:\$Recycle.Bin`                 | Recycle Bin data                         |

## Security-Relevant Locations

```text
C:\Windows\System32\Config\SAM
C:\Windows\System32\Config\SYSTEM
C:\Windows\System32\Config\SECURITY
C:\Users\<username>\NTUSER.DAT
C:\Windows\System32\winevt\Logs\
C:\Windows\System32\Tasks\
C:\Windows\System32\drivers\
C:\Windows\System32\config\
C:\ProgramData\
%APPDATA%\
%LOCALAPPDATA%\
%TEMP%\
%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt
HKLM\SYSTEM\CurrentControlSet\Services\
HKCU\Software\Microsoft\Windows\CurrentVersion\Run
HKLM\Software\Microsoft\Windows\CurrentVersion\Run
```

---

# 20. References

- [Microsoft Learn — Windows File Systems](https://learn.microsoft.com/en-us/windows/win32/fileio/file-systems)
- [Microsoft Learn — File and Directory Names](https://learn.microsoft.com/en-us/windows/win32/fileio/naming-a-file)
- [Microsoft Learn — Windows Registry](https://learn.microsoft.com/en-us/windows/win32/sysinfo/registry)
- [Microsoft Learn — Registry Hives](https://learn.microsoft.com/en-us/windows/win32/sysinfo/registry-hives)
- [Microsoft Learn — Access Control](https://learn.microsoft.com/en-us/windows/win32/secauthz/access-control)
- [Microsoft Learn — File Security and Access Rights](https://learn.microsoft.com/en-us/windows/win32/fileio/file-security-and-access-rights)
- [Microsoft Learn — Windows Event Log](https://learn.microsoft.com/en-us/windows/win32/wes/windows-event-log)
- [Microsoft Learn — NTFS Overview](https://learn.microsoft.com/en-us/windows-server/storage/file-server/ntfs-overview)

---

**Final note:** Windows filesystem organization is closely tied to the Registry, user profiles, NTFS permissions, services, and the operating system's security architecture. Understanding how these components relate to one another is essential for Windows administration, troubleshooting, digital forensics, and penetration testing.
