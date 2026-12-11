# Windows Command Prompt (CMD) Cheat Sheet

A practical reference for using **Windows Command Prompt (`cmd.exe`)** for system administration, file management, networking, troubleshooting, and cybersecurity lab work.

> **Note:** CMD is different from PowerShell. CMD primarily uses traditional Windows commands and batch scripting (`.bat` / `.cmd`), while PowerShell provides a more powerful object-oriented scripting environment.

---

## Table of Contents

- [1. Getting Started](#1-getting-started)
- [2. Command Syntax and Help](#2-command-syntax-and-help)
- [3. Navigation](#3-navigation)
- [4. File and Directory Management](#4-file-and-directory-management)
- [5. Reading and Searching Files](#5-reading-and-searching-files)
- [6. System Information](#6-system-information)
- [7. User and Account Management](#7-user-and-account-management)
- [8. Process Management](#8-process-management)
- [9. Networking](#9-networking)
- [10. DNS and Name Resolution](#10-dns-and-name-resolution)
- [11. File Permissions and Ownership](#11-file-permissions-and-ownership)
- [12. Disk and Storage Management](#12-disk-and-storage-management)
- [13. Environment Variables](#13-environment-variables)
- [14. Redirection and Pipes](#14-redirection-and-pipes)
- [15. Searching and Filtering](#15-searching-and-filtering)
- [16. Batch Scripting](#16-batch-scripting)
- [17. Troubleshooting](#17-troubleshooting)
- [18. Useful Cybersecurity Commands](#18-useful-cybersecurity-commands)
- [19. Quick Reference](#19-quick-reference)
- [20. References](#20-references)

---

# 1. Getting Started

## What is CMD?

Command Prompt (`cmd.exe`) is the Windows command-line interpreter. It allows users to execute commands, manage files, inspect system information, configure networking, and automate repetitive tasks.

### Opening CMD

| Method        | Instructions                       |
| ------------- | ---------------------------------- |
| Run dialog    | `Win + R`, type `cmd`, press Enter |
| Start menu    | Search for `Command Prompt`        |
| File Explorer | Type `cmd` in the address bar      |
| Task Manager  | Run new task → `cmd`               |
| Administrator | Search CMD → Run as administrator  |

### Basic Commands

```cmd
cmd
cls
exit
ver
echo Hello, World!
```

| Command  | Description                                |
| -------- | ------------------------------------------ |
| `cmd`    | Starts a new Command Prompt session        |
| `cls`    | Clears the terminal                        |
| `exit`   | Exits the current CMD session              |
| `ver`    | Displays the Windows version               |
| `echo`   | Displays text or controls command echoing  |
| `date`   | Displays or changes the system date        |
| `time`   | Displays or changes the system time        |
| `title`  | Changes the terminal window title          |
| `color`  | Changes console text and background colors |
| `prompt` | Changes the command prompt appearance      |

---

# 2. Command Syntax and Help

Most CMD commands support built-in help.

```cmd
help
help ipconfig
ipconfig /?
dir /?
```

| Command           | Description                                      |
| ----------------- | ------------------------------------------------ |
| `help`            | Lists available commands                         |
| `help <command>`  | Displays help for a command                      |
| `<command> /?`    | Displays command-specific help                   |
| `where <command>` | Locates an executable or command file            |
| `doskey /history` | Displays commands entered in the current session |

### Command History

```cmd
doskey /history
```

Useful keyboard shortcuts:

| Shortcut   | Description                             |
| ---------- | --------------------------------------- |
| `↑` / `↓`  | Navigate command history                |
| `F7`       | Display command history                 |
| `F8`       | Search command history                  |
| `F9`       | Select a command by history number      |
| `Tab`      | Autocomplete file and directory names   |
| `Ctrl + C` | Interrupt the current command           |
| `Ctrl + L` | Clear the screen in supported terminals |

---

# 3. Navigation

## Display Current Directory

```cmd
cd
```

## Change Directory

```cmd
cd C:\Users
cd C:\Windows\System32
cd ..
cd \
cd .
```

| Command        | Description                            |
| -------------- | -------------------------------------- |
| `cd`           | Displays the current directory         |
| `cd <path>`    | Changes the current directory          |
| `cd ..`        | Moves one directory up                 |
| `cd \`         | Moves to the root of the current drive |
| `cd .`         | References the current directory       |
| `cd /d <path>` | Changes both drive and directory       |

### Switching Drives

```cmd
C:
D:
E:
```

To switch drives and directories together:

```cmd
cd /d D:\Projects
```

### Display Directory Contents

```cmd
dir
dir /a
dir /b
dir /s
dir /o
dir /w
```

| Option | Description                         |
| ------ | ----------------------------------- |
| `/a`   | Displays files with all attributes  |
| `/b`   | Uses bare format (names only)       |
| `/s`   | Includes subdirectories recursively |
| `/o`   | Sorts output                        |
| `/w`   | Uses wide listing format            |
| `/p`   | Pauses after each screen            |
| `/q`   | Displays file ownership information |
| `/t`   | Selects which timestamp to display  |

Examples:

```cmd
dir /a
dir /s *.txt
dir /b
dir /o:n
dir /a:d
```

---

# 4. File and Directory Management

## Create Directories

```cmd
mkdir Projects
md Documents
mkdir C:\Temp\Test
```

`mkdir` and `md` are equivalent.

## Remove Directories

```cmd
rmdir EmptyFolder
rd EmptyFolder
rmdir /s Folder
rmdir /s /q Folder
```

| Option | Description                                 |
| ------ | ------------------------------------------- |
| `/s`   | Removes the directory and its contents      |
| `/q`   | Quiet mode; suppresses confirmation prompts |

> **Warning:** Recursive deletion can permanently remove files. Double-check the target path before using `/s /q`.

## Create Files

```cmd
type nul > file.txt
echo Hello World > file.txt
copy nul empty.txt
```

## Copy Files

```cmd
copy file.txt backup.txt
copy file.txt C:\Backup\
copy *.txt C:\Backup\
```

## Move Files

```cmd
move file.txt C:\Backup\
move *.log C:\Logs\
```

## Rename Files

```cmd
ren old.txt new.txt
rename old.txt new.txt
```

## Delete Files

```cmd
del file.txt
erase file.txt
del *.tmp
del /q *.log
```

| Command    | Description                       |
| ---------- | --------------------------------- |
| `copy`     | Copies files                      |
| `xcopy`    | Copies files and directory trees  |
| `robocopy` | Robust file and directory copying |
| `move`     | Moves files                       |
| `ren`      | Renames files                     |
| `del`      | Deletes files                     |
| `erase`    | Alternative to `del`              |
| `mkdir`    | Creates directories               |
| `rmdir`    | Removes directories               |

### Using ROBOCOPY

```cmd
robocopy C:\Source D:\Backup /E
```

Common options:

| Option      | Description                                 |
| ----------- | ------------------------------------------- |
| `/E`        | Copies subdirectories, including empty ones |
| `/S`        | Copies subdirectories, excluding empty ones |
| `/MIR`      | Mirrors source to destination               |
| `/COPY:DAT` | Copies data, attributes, and timestamps     |
| `/Z`        | Uses restartable mode                       |
| `/R:n`      | Specifies retry count                       |
| `/W:n`      | Specifies wait time between retries         |
| `/L`        | Lists actions without executing them        |

> **Warning:** `/MIR` can delete files in the destination that do not exist in the source. Review the operation carefully.

---

# 5. Reading and Searching Files

## Display File Contents

```cmd
type file.txt
more file.txt
```

| Command | Description                           |
| ------- | ------------------------------------- |
| `type`  | Displays file contents                |
| `more`  | Displays output one screen at a time  |
| `clip`  | Sends command output to the clipboard |

Examples:

```cmd
type notes.txt
type notes.txt | more
dir | more
```

## Search Text Inside Files

```cmd
find "password" notes.txt
findstr "admin" users.txt
```

### FINDSTR Options

| Option      | Description                                |
| ----------- | ------------------------------------------ |
| `/I`        | Case-insensitive search                    |
| `/N`        | Displays line numbers                      |
| `/S`        | Searches matching files in subdirectories  |
| `/C:"text"` | Searches for an exact string               |
| `/R`        | Uses regular expressions                   |
| `/M`        | Displays only filenames containing matches |
| `/V`        | Displays lines that do not contain a match |

Examples:

```cmd
findstr /I "admin" users.txt
findstr /N "error" application.log
findstr /S /I "password" *.txt
findstr /R "^admin" users.txt
```

> `findstr` supports a limited regular-expression syntax. It is not equivalent to modern PCRE-compatible regex engines.

---

# 6. System Information

## General Information

```cmd
systeminfo
hostname
ver
whoami
whoami /all
```

| Command       | Description                                                    |
| ------------- | -------------------------------------------------------------- |
| `systeminfo`  | Displays detailed system information                           |
| `hostname`    | Displays the computer name                                     |
| `ver`         | Displays Windows version                                       |
| `whoami`      | Displays the current user                                      |
| `whoami /all` | Displays user, group, and privilege information                |
| `wmic`        | Legacy Windows Management Instrumentation command-line utility |

## Operating System Information

```cmd
systeminfo
systeminfo | findstr /B /C:"OS Name" /C:"OS Version"
```

## Computer and Domain Information

```cmd
hostname
echo %COMPUTERNAME%
echo %USERDOMAIN%
echo %USERNAME%
```

## Installed Updates

```cmd
wmic qfe list brief
```

> WMIC is deprecated and may be unavailable on newer Windows installations. Use PowerShell's `Get-HotFix` when available.

## System Configuration

```cmd
msinfo32
dxdiag
```

| Command        | Description                   |
| -------------- | ----------------------------- |
| `msinfo32`     | Opens System Information      |
| `dxdiag`       | Opens DirectX Diagnostic Tool |
| `taskmgr`      | Opens Task Manager            |
| `control`      | Opens Control Panel           |
| `eventvwr`     | Opens Event Viewer            |
| `services.msc` | Opens Services management     |
| `compmgmt.msc` | Opens Computer Management     |

---

# 7. User and Account Management

## Display Current User

```cmd
whoami
whoami /user
whoami /groups
whoami /priv
whoami /all
```

## List Local Users

```cmd
net user
```

## Display User Information

```cmd
net user username
```

## List Local Groups

```cmd
net localgroup
```

## Display Group Members

```cmd
net localgroup Administrators
```

## User Management

```cmd
net user username /add
net user username /delete
net user username *
```

The `*` option prompts for a password rather than requiring it in the command line.

## Group Management

```cmd
net localgroup "Remote Desktop Users" username /add
net localgroup "Remote Desktop Users" username /delete
```

These commands generally require administrative privileges for account and group modifications.

## Domain Information

```cmd
echo %USERDOMAIN%
net accounts
net accounts /domain
```

Additional commands:

```cmd
nltest /dsgetdc:domain.local
nltest /domain_trusts
```

`nltest` is useful for examining domain controller discovery and domain trust information in Windows environments.

---

# 8. Process Management

## List Running Processes

```cmd
tasklist
tasklist /v
tasklist /svc
tasklist /fi "imagename eq notepad.exe"
```

| Option | Description                              |
| ------ | ---------------------------------------- |
| `/v`   | Displays verbose process information     |
| `/svc` | Displays services hosted by each process |
| `/fi`  | Filters process output                   |
| `/fo`  | Selects output format                    |
| `/m`   | Displays loaded modules                  |

## Terminate Processes

```cmd
taskkill /PID 1234
taskkill /PID 1234 /F
taskkill /IM notepad.exe
taskkill /IM notepad.exe /F
```

| Option | Description                                          |
| ------ | ---------------------------------------------------- |
| `/PID` | Specifies process ID                                 |
| `/IM`  | Specifies process image name                         |
| `/F`   | Forcefully terminates the process                    |
| `/T`   | Terminates the specified process and child processes |

## Start Programs

```cmd
start notepad
start calc
start explorer
start "" "C:\Program Files\App\app.exe"
```

---

# 9. Networking

Networking commands are particularly useful for troubleshooting, host discovery, connectivity checks, and understanding Windows network configuration.

## IP Configuration

```cmd
ipconfig
ipconfig /all
ipconfig /release
ipconfig /renew
ipconfig /flushdns
ipconfig /displaydns
```

| Command                | Description                                   |
| ---------------------- | --------------------------------------------- |
| `ipconfig`             | Displays IP configuration                     |
| `ipconfig /all`        | Displays detailed network adapter information |
| `ipconfig /release`    | Releases DHCP-assigned IPv4 configuration     |
| `ipconfig /renew`      | Requests a new DHCP configuration             |
| `ipconfig /flushdns`   | Clears the DNS resolver cache                 |
| `ipconfig /displaydns` | Displays cached DNS records                   |

## Connectivity Testing

```cmd
ping 8.8.8.8
ping google.com
ping -n 5 192.168.1.1
ping -t 192.168.1.1
```

| Option | Description                          |
| ------ | ------------------------------------ |
| `-n`   | Specifies number of echo requests    |
| `-t`   | Pings continuously until interrupted |
| `-l`   | Specifies packet size                |
| `-w`   | Specifies timeout in milliseconds    |
| `-4`   | Forces IPv4                          |
| `-6`   | Forces IPv6                          |

## Trace Network Route

```cmd
tracert google.com
tracert -d 8.8.8.8
```

| Option | Description                             |
| ------ | --------------------------------------- |
| `-d`   | Does not resolve addresses to hostnames |
| `-h`   | Specifies maximum number of hops        |
| `-w`   | Specifies timeout in milliseconds       |

## Path and Connectivity Analysis

```cmd
pathping google.com
```

Combines aspects of `ping` and `tracert` to analyze packet loss and latency along a route.

## Display Network Connections

```cmd
netstat
netstat -ano
netstat -an
netstat -r
netstat -b
```

| Option | Description                                     |
| ------ | ----------------------------------------------- |
| `-a`   | Displays all connections and listening ports    |
| `-n`   | Displays numerical addresses and ports          |
| `-o`   | Displays associated process IDs                 |
| `-b`   | Displays executable involved in each connection |
| `-r`   | Displays routing table                          |

Example:

```cmd
netstat -ano | findstr LISTENING
```

This displays listening TCP and UDP endpoints alongside their process IDs.

To identify a process:

```cmd
tasklist /fi "PID eq 1234"
```

## Network Interface Information

```cmd
getmac
getmac /v
```

Displays MAC addresses associated with network adapters.

## Network Routes

```cmd
route print
route print -4
route print -6
```

## ARP Table

```cmd
arp -a
arp -d *
```

| Command       | Description                  |
| ------------- | ---------------------------- |
| `arp -a`      | Displays the ARP cache       |
| `arp -d <IP>` | Deletes a specific ARP entry |
| `arp -d *`    | Clears dynamic ARP entries   |

## Network Shares

```cmd
net share
net use
net view
```

| Command     | Description                                     |
| ----------- | ----------------------------------------------- |
| `net share` | Displays locally shared resources               |
| `net use`   | Displays or manages network connections         |
| `net view`  | Displays network computers and shared resources |

---

# 10. DNS and Name Resolution

## DNS Lookup

```cmd
nslookup google.com
nslookup google.com 8.8.8.8
```

The second command explicitly queries Google's public DNS resolver.

## Reverse DNS Lookup

```cmd
nslookup 8.8.8.8
```

## DNS Cache

```cmd
ipconfig /displaydns
ipconfig /flushdns
```

## Hosts File

Windows hostname resolution can also involve the local hosts file:

```cmd
type C:\Windows\System32\drivers\etc\hosts
```

The hosts file allows local hostname-to-IP mappings.

Example entry:

```text
192.168.1.100    internal.example.local
```

---

# 11. File Permissions and Ownership

Windows uses Access Control Lists (ACLs) to manage file and directory permissions.

## Display Permissions

```cmd
icacls file.txt
icacls C:\Users
```

## Modify Permissions

```cmd
icacls file.txt /grant username:R
icacls file.txt /grant username:W
icacls file.txt /grant username:F
```

Common permission levels:

| Permission | Description      |
| ---------- | ---------------- |
| `F`        | Full control     |
| `M`        | Modify           |
| `RX`       | Read and execute |
| `R`        | Read             |
| `W`        | Write            |

## Remove Permissions

```cmd
icacls file.txt /remove username
```

## Inspect Ownership

```cmd
dir /q
```

## Change Ownership

```cmd
takeown /f file.txt
takeown /f C:\Folder /r /d y
```

`takeown` changes ownership to the current user or administrators, depending on the execution context.

> **Security note:** Permission changes can weaken system security. Inspect existing ACLs before modifying them, especially on system directories.

---

# 12. Disk and Storage Management

## Display Disks and Volumes

```cmd
diskpart
```

Useful DiskPart commands:

```text
list disk
list volume
select disk 0
detail disk
exit
```

> DiskPart can modify partition tables and erase data. Avoid running destructive commands unless you understand their consequences.

## Check Disk

```cmd
chkdsk
chkdsk C:
chkdsk C: /f
chkdsk C: /r
```

| Option | Description                               |
| ------ | ----------------------------------------- |
| `/f`   | Fixes detected filesystem errors          |
| `/r`   | Locates bad sectors and attempts recovery |
| `/x`   | Forces volume dismount when necessary     |

## Display Disk Usage

```cmd
wmic logicaldisk get caption,freespace,size
```

WMIC availability varies by Windows version.

## Storage Management Tools

```cmd
diskmgmt.msc
cleanmgr
```

| Command        | Description           |
| -------------- | --------------------- |
| `diskmgmt.msc` | Opens Disk Management |
| `cleanmgr`     | Opens Disk Cleanup    |

---

# 13. Environment Variables

Environment variables store information about the operating system and current user session.

## Display Variables

```cmd
set
```

## Display a Specific Variable

```cmd
echo %USERNAME%
echo %USERPROFILE%
echo %COMPUTERNAME%
echo %TEMP%
echo %PATH%
```

Common variables:

| Variable         | Description                      |
| ---------------- | -------------------------------- |
| `%USERNAME%`     | Current username                 |
| `%USERPROFILE%`  | Current user's profile directory |
| `%COMPUTERNAME%` | Computer hostname                |
| `%USERDOMAIN%`   | User's domain                    |
| `%WINDIR%`       | Windows directory                |
| `%SYSTEMROOT%`   | Windows system root              |
| `%TEMP%`         | Temporary directory              |
| `%APPDATA%`      | Roaming application data         |
| `%LOCALAPPDATA%` | Local application data           |
| `%PATH%`         | Executable search paths          |

## Set Variables

```cmd
set NAME=John
echo %NAME%
```

Variables created with `set` exist only in the current CMD session.

## Set Persistent Variables

```cmd
setx NAME "John"
```

`setx` stores a variable for future command sessions. It does not update the current session's environment.

> Be careful when modifying `PATH` using `setx`; older Windows versions can truncate long values.

---

# 14. Redirection and Pipes

CMD supports input/output redirection and command pipelines.

## Output Redirection

```cmd
command > output.txt
```

Overwrites the destination file.

```cmd
command >> output.txt
```

Appends output to the destination file.

## Error Redirection

```cmd
command 2> errors.txt
```

Redirects standard error.

```cmd
command > output.txt 2>&1
```

Redirects standard output and standard error to the same file.

## Input Redirection

```cmd
command < input.txt
```

Uses a file as standard input.

## Pipes

```cmd
command1 | command2
```

Passes the output of the first command into the second command.

Examples:

```cmd
ipconfig | findstr IPv4
tasklist | findstr notepad
netstat -ano | findstr LISTENING
dir /s | more
```

## Command Chaining

```cmd
command1 & command2
```

Executes both commands sequentially.

```cmd
command1 && command2
```

Executes the second command only if the first succeeds.

```cmd
command1 || command2
```

Executes the second command only if the first fails.

---

# 15. Searching and Filtering

## Find Files

```cmd
where notepad
where *.exe
where /r C:\Windows notepad.exe
```

## Search Directory Contents

```cmd
dir /s /b *.txt
dir /s /b *.log
dir /s /b *password*
```

## Search File Contents

```cmd
find "admin" users.txt
findstr /S /I "password" C:\Logs\*.txt
```

## Filter Command Output

```cmd
ipconfig | findstr IPv4
tasklist | findstr chrome
netstat -ano | findstr ESTABLISHED
```

---

# 16. Batch Scripting

CMD supports batch scripting through `.bat` and `.cmd` files.

Batch files automate sequences of Windows commands.

## Basic Batch File

Create `hello.bat`:

```bat
@echo off
echo Hello, World!
pause
```

Run it:

```cmd
hello.bat
```

## Variables

```bat
@echo off
set NAME=John
echo Hello, %NAME%!
```

## User Input

```bat
@echo off
set /p NAME=Enter your name:
echo Hello, %NAME%!
```

## Conditional Statements

```bat
@echo off

if exist file.txt (
    echo File exists.
) else (
    echo File does not exist.
)
```

String comparison:

```bat
@echo off
set NAME=admin

if "%NAME%"=="admin" (
    echo Administrator account detected.
)
```

## FOR Loops

```bat
@echo off

for %%F in (*.txt) do (
    echo %%F
)
```

In an interactive CMD prompt, use `%F` instead of `%%F`.

## FOR /L Numeric Loop

```bat
@echo off

for /L %%N in (1,1,5) do (
    echo %%N
)
```

Syntax:

```text
for /L %%variable in (start,step,end) do command
```

## Arguments

Create `args.bat`:

```bat
@echo off

echo First argument: %1
echo Second argument: %2
echo All arguments: %*
```

Run:

```cmd
args.bat hello world
```

## Functions and Labels

```bat
@echo off
call :greet
exit /b

:greet
echo Hello!
exit /b
```

## Error Handling

```bat
@echo off

mkdir TestFolder

if errorlevel 1 (
    echo Command failed.
) else (
    echo Command succeeded.
)
```

`errorlevel` is commonly used to inspect the exit status of a command. In an `if errorlevel N` test, the condition is true when the exit code is greater than or equal to `N`.

## Useful Batch Variables

| Variable       | Description              |
| -------------- | ------------------------ |
| `%0`           | Batch file name          |
| `%1` - `%9`    | Positional arguments     |
| `%*`           | All arguments            |
| `%CD%`         | Current directory        |
| `%ERRORLEVEL%` | Last command's exit code |
| `%RANDOM%`     | Random number            |
| `%DATE%`       | Current date             |
| `%TIME%`       | Current time             |

---

# 17. Troubleshooting

## Network Troubleshooting

```cmd
ipconfig /all
ping 127.0.0.1
ping <gateway-ip>
ping 8.8.8.8
nslookup google.com
tracert google.com
netstat -ano
```

A basic diagnostic sequence:

1. Check the local network configuration.
2. Test the loopback address.
3. Test the default gateway.
4. Test an external IP address.
5. Test DNS resolution.
6. Trace the route if connectivity problems persist.

## System File Checker

```cmd
sfc /scannow
```

Scans and repairs protected Windows system files.

## DISM

```cmd
DISM /Online /Cleanup-Image /CheckHealth
DISM /Online /Cleanup-Image /ScanHealth
DISM /Online /Cleanup-Image /RestoreHealth
```

DISM can inspect and repair the Windows component store.

## Check Services

```cmd
sc query
sc query Spooler
```

## Event Viewer

```cmd
eventvwr.msc
```

Useful for inspecting application, system, and security events.

---

# 18. Useful Cybersecurity Commands

These commands are useful when inspecting Windows hosts during authorized security assessments and lab exercises.

## Host Enumeration

```cmd
hostname
whoami
whoami /all
systeminfo
ipconfig /all
net user
net localgroup
```

## Network Enumeration

```cmd
ipconfig /all
arp -a
route print
netstat -ano
netstat -ano | findstr LISTENING
```

## Process Enumeration

```cmd
tasklist
tasklist /v
tasklist /svc
```

## Service Enumeration

```cmd
sc query
sc query state= all
```

## Share Enumeration

```cmd
net share
net use
net view
```

## Domain Enumeration

```cmd
echo %USERDOMAIN%
echo %LOGONSERVER%
nltest /dsgetdc:%USERDOMAIN%
net accounts /domain
```

## Permission Inspection

```cmd
whoami /priv
whoami /groups
icacls C:\SomeFolder
```

## Installed Software and Updates

```cmd
wmic product get name,version
wmic qfe list brief
```

> `wmic product` may trigger Windows Installer consistency checks and does not reliably enumerate every installed application. Prefer dedicated inventory tools or PowerShell when available.

## Useful System Locations

| Location                                | Description                              |
| --------------------------------------- | ---------------------------------------- |
| `C:\Windows\System32`                   | Windows system executables and libraries |
| `C:\Windows\Temp`                       | System temporary files                   |
| `%TEMP%`                                | Current user's temporary directory       |
| `%APPDATA%`                             | Roaming application data                 |
| `%LOCALAPPDATA%`                        | Local application data                   |
| `C:\ProgramData`                        | Application data shared across users     |
| `C:\Users`                              | User profile directories                 |
| `C:\Windows\System32\drivers\etc\hosts` | Local hosts file                         |

> Use these commands for systems you own or are explicitly authorized to assess. Treat discovered credentials, tokens, and other sensitive information as confidential.

---

# 19. Quick Reference

## Navigation and Files

| Command | Purpose                 |
| ------- | ----------------------- |
| `dir`   | List files              |
| `cd`    | Change directory        |
| `cd ..` | Go up one directory     |
| `mkdir` | Create directory        |
| `rmdir` | Remove directory        |
| `copy`  | Copy files              |
| `move`  | Move files              |
| `ren`   | Rename files            |
| `del`   | Delete files            |
| `type`  | Display file contents   |
| `where` | Locate executable files |

## System Information

| Command          | Purpose             |
| ---------------- | ------------------- |
| `hostname`       | Hostname            |
| `whoami`         | Current user        |
| `systeminfo`     | System details      |
| `ver`            | Windows version     |
| `tasklist`       | Running processes   |
| `sc query`       | Service information |
| `net user`       | Local user accounts |
| `net localgroup` | Local groups        |

## Networking

| Command         | Purpose                               |
| --------------- | ------------------------------------- |
| `ipconfig /all` | Network configuration                 |
| `ping`          | Connectivity test                     |
| `tracert`       | Route tracing                         |
| `pathping`      | Route and packet-loss analysis        |
| `nslookup`      | DNS queries                           |
| `netstat -ano`  | Network connections and PIDs          |
| `arp -a`        | ARP cache                             |
| `route print`   | Routing table                         |
| `getmac`        | MAC addresses                         |
| `netsh`         | Network configuration and diagnostics |

## Permissions and Administration

| Command          | Purpose                       |
| ---------------- | ----------------------------- |
| `icacls`         | Inspect and modify ACLs       |
| `takeown`        | Change file ownership         |
| `runas`          | Run a program as another user |
| `net user`       | Manage local accounts         |
| `net localgroup` | Manage local groups           |
| `shutdown`       | Shut down or restart Windows  |
| `sfc`            | System file verification      |
| `DISM`           | Windows image servicing       |

---

# 20. References

- [Microsoft Learn — Windows Commands](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/windows-commands)
- [Microsoft Learn — Command Prompt](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/cmd)
- [Microsoft Learn — Windows Networking Commands](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/windows-server-networking-commands)
- [Microsoft Learn — Windows Batch Files](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/windows-commands)
- [Microsoft Learn — ICACLS](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/icacls)

---

**Remember:** CMD is still useful for understanding traditional Windows administration and legacy scripts. For more advanced automation, structured data handling, and Windows administration, PowerShell is generally the better choice.
