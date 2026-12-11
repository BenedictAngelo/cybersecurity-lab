# Linux / Unix Filesystem Structure

A practical reference to the Linux and Unix filesystem hierarchy, directory purposes, configuration locations, system files, user data, logs, and important paths for system administration and cybersecurity.

> **Important:** This guide primarily follows the Linux Filesystem Hierarchy Standard (FHS). Linux distributions may organize certain files differently. Unix-like operating systems such as FreeBSD and macOS also have differences.

---

## Table of Contents

- [1. Understanding the Linux Filesystem](#1-understanding-the-linux-filesystem)
- [2. Root Directory `/`](#2-root-directory-)
- [3. Essential Root Directories](#3-essential-root-directories)
- [4. User Directories](#4-user-directories)
- [5. System Configuration `/etc`](#5-system-configuration-etc)
- [6. Variable Data `/var`](#6-variable-data-var)
- [7. Temporary Files `/tmp` and `/var/tmp`](#7-temporary-files-tmp-and-vartmp)
- [8. System Binaries `/bin`, `/sbin`, `/usr/bin`, `/usr/sbin`](#8-system-binaries-bin-sbin-usrbin-usrsbin)
- [9. Libraries `/lib` and `/usr/lib`](#9-libraries-lib-and-usrlib)
- [10. Virtual Filesystems `/proc` and `/sys`](#10-virtual-filesystems-proc-and-sys)
- [11. Device Files `/dev`](#11-device-files-dev)
- [12. Mount Points `/mnt` and `/media`](#12-mount-points-mnt-and-media)
- [13. Boot Files `/boot`](#13-boot-files-boot)
- [14. Optional Software `/opt`](#14-optional-software-opt)
- [15. Runtime Data `/run`](#15-runtime-data-run)
- [16. Important Security-Related Files](#16-important-security-related-files)
- [17. File Types and Permissions](#17-file-types-and-permissions)
- [18. Filesystem Navigation and Inspection](#18-filesystem-navigation-and-inspection)
- [19. Linux Filesystem Enumeration for Security Assessments](#19-linux-filesystem-enumeration-for-security-assessments)
- [20. Quick Reference](#20-quick-reference)
- [21. References](#21-references)

---

# 1. Understanding the Linux Filesystem

Linux uses a hierarchical filesystem structure that begins at a single root directory:

```text
/
```

Unlike Windows, which commonly uses drive letters such as `C:\` and `D:\`, Linux organizes files and directories under one unified directory tree.

Different storage devices, partitions, network shares, and virtual filesystems can be attached to this tree through **mount points**.

### Example Filesystem Tree

```text
/
├── bin
├── boot
├── dev
├── etc
├── home
│   ├── alice
│   └── bob
├── lib
├── media
├── mnt
├── opt
├── proc
├── root
├── run
├── sbin
├── srv
├── sys
├── tmp
├── usr
│   ├── bin
│   ├── lib
│   ├── local
│   └── share
└── var
    ├── cache
    ├── lib
    ├── log
    ├── spool
    └── tmp
```

This is a simplified representation. Some directories may be symbolic links, merged directories, or distribution-specific locations.

### Important Concepts

| Concept       | Description                                        |
| ------------- | -------------------------------------------------- |
| `/`           | Root of the entire filesystem hierarchy            |
| `/root`       | Home directory of the root user                    |
| `/home`       | Contains regular users' home directories           |
| Absolute path | Path beginning with `/`                            |
| Relative path | Path interpreted from the current directory        |
| Mount point   | Directory where another filesystem is attached     |
| Filesystem    | Method of organizing and storing files             |
| Inode         | Filesystem structure containing file metadata      |
| Symbolic link | A reference pointing to another filesystem path    |
| Hard link     | Another directory entry referencing the same inode |

### Absolute vs Relative Paths

Absolute path:

```bash
/etc/passwd
/home/alice/Documents
/usr/bin/python3
```

Relative path:

```bash
Documents
../Downloads
./script.sh
```

Special path references:

| Symbol | Meaning                                   |
| ------ | ----------------------------------------- |
| `/`    | Filesystem root                           |
| `.`    | Current directory                         |
| `..`   | Parent directory                          |
| `~`    | Current user's home directory             |
| `-`    | Previous working directory in many shells |

---

# 2. Root Directory `/`

The root directory is the starting point of the entire Linux filesystem.

Every file, directory, device, and mounted filesystem exists somewhere beneath `/`.

```bash
ls /
ls -la /
```

The root directory is not the same as the root user's home directory.

| Path    | Meaning                         |
| ------- | ------------------------------- |
| `/`     | Filesystem root                 |
| `/root` | Root user's home directory      |
| `/home` | Regular users' home directories |

### Why It Matters

Understanding `/` is essential because:

- System-wide configuration is stored beneath it.
- Executables and libraries are distributed throughout it.
- User files and application data are organized beneath it.
- Mounted filesystems appear within its directory tree.
- Security investigations frequently involve inspecting multiple locations beneath it.

---

# 3. Essential Root Directories

The following directories are commonly found directly beneath `/`.

| Directory | Purpose                                                    |
| --------- | ---------------------------------------------------------- |
| `/bin`    | Essential user command binaries                            |
| `/boot`   | Bootloader and kernel-related files                        |
| `/dev`    | Device files                                               |
| `/etc`    | System-wide configuration                                  |
| `/home`   | Regular users' home directories                            |
| `/lib`    | Essential shared libraries and kernel modules              |
| `/media`  | Mount points for removable media                           |
| `/mnt`    | Temporary mount points                                     |
| `/opt`    | Optional third-party software                              |
| `/proc`   | Virtual filesystem exposing process and kernel information |
| `/root`   | Root user's home directory                                 |
| `/run`    | Volatile runtime information                               |
| `/sbin`   | Essential system administration binaries                   |
| `/srv`    | Data served by system services                             |
| `/sys`    | Virtual filesystem exposing kernel and device information  |
| `/tmp`    | Temporary files                                            |
| `/usr`    | User-space applications, libraries, and shared data        |
| `/var`    | Variable data such as logs, caches, and databases          |

> Some modern Linux distributions merge `/bin`, `/sbin`, and `/lib` into corresponding directories under `/usr` using symbolic links.

---

# 4. User Directories

## `/home`

Contains home directories belonging to regular users.

Example:

```text
/home/
├── alice/
│   ├── Desktop/
│   ├── Documents/
│   ├── Downloads/
│   ├── Pictures/
│   ├── Videos/
│   └── .config/
└── bob/
    ├── Documents/
    └── .ssh/
```

Each user generally has ownership of their own home directory.

Inspect:

```bash
ls -la /home
ls -la /home/alice
```

### Important User Files

| Path              | Purpose                                      |
| ----------------- | -------------------------------------------- |
| `~/.bashrc`       | Bash interactive shell configuration         |
| `~/.bash_profile` | Bash login configuration                     |
| `~/.profile`      | General shell login configuration            |
| `~/.zshrc`        | Zsh interactive shell configuration          |
| `~/.ssh/`         | SSH configuration and keys                   |
| `~/.config/`      | User-specific application configuration      |
| `~/.local/`       | User-specific application data               |
| `~/.cache/`       | User-specific cached data                    |
| `~/.bash_history` | Bash command history, when enabled and saved |

The `.` prefix indicates a hidden file or directory in normal Linux directory listings.

Display hidden files:

```bash
ls -la ~
```

## `/root`

The home directory of the root account.

```bash
ls -la /root
```

It may contain:

- Root's shell configuration.
- Root's SSH configuration.
- Administrative scripts.
- Command history.
- Root-owned application configuration.

Access is normally restricted to root and appropriately privileged users.

---

# 5. System Configuration `/etc`

The `/etc` directory contains system-wide configuration files and directories.

It is one of the most important locations to understand when administering or investigating Linux systems.

```bash
ls -la /etc
```

### Important Files

| File               | Purpose                                      |
| ------------------ | -------------------------------------------- |
| `/etc/passwd`      | User account information                     |
| `/etc/shadow`      | Password hash and password-aging information |
| `/etc/group`       | Group information                            |
| `/etc/gshadow`     | Secure group information                     |
| `/etc/hostname`    | System hostname                              |
| `/etc/hosts`       | Static hostname-to-IP mappings               |
| `/etc/resolv.conf` | DNS resolver configuration                   |
| `/etc/fstab`       | Filesystem mount configuration               |
| `/etc/os-release`  | Operating system identification              |
| `/etc/sudoers`     | Sudo authorization configuration             |
| `/etc/sudoers.d/`  | Additional sudo configuration                |
| `/etc/ssh/`        | SSH server and client configuration          |
| `/etc/crontab`     | System-wide cron configuration               |
| `/etc/environment` | System-wide environment variables            |
| `/etc/profile`     | System-wide login shell configuration        |
| `/etc/shells`      | List of valid login shells                   |
| `/etc/services`    | Network service name-to-port mappings        |
| `/etc/protocols`   | Protocol name-to-number mappings             |
| `/etc/issue`       | Pre-login identification message             |
| `/etc/motd`        | Message of the day                           |

### `/etc/passwd`

Contains account records.

```bash
cat /etc/passwd
```

Example:

```text
alice:x:1000:1000:Alice:/home/alice:/bin/bash
```

The fields are separated by colons:

```text
username:password:UID:GID:GECOS:home_directory:login_shell
```

| Field    | Meaning                                                          |
| -------- | ---------------------------------------------------------------- |
| Username | Account name                                                     |
| Password | Usually `x`, indicating password data is stored in `/etc/shadow` |
| UID      | User ID                                                          |
| GID      | Primary group ID                                                 |
| GECOS    | Descriptive user information                                     |
| Home     | User's home directory                                            |
| Shell    | Login shell                                                      |

### `/etc/shadow`

Stores password hashes and password-aging information.

```bash
sudo cat /etc/shadow
```

Access is normally restricted because this file contains sensitive authentication data.

### `/etc/group`

Contains group information.

```bash
cat /etc/group
```

Example:

```text
developers:x:1001:alice,bob
```

Format:

```text
group_name:password:GID:member_list
```

### `/etc/hosts`

Defines local hostname-to-IP mappings.

```bash
cat /etc/hosts
```

Example:

```text
127.0.0.1 localhost
192.168.1.10 server.local
```

### `/etc/fstab`

Defines filesystems that should be mounted automatically.

```bash
cat /etc/fstab
```

Typical fields:

```text
device  mount_point  filesystem_type  options  dump  fsck_order
```

### `/etc/sudoers`

Defines which users and groups can execute commands with elevated privileges.

Inspect safely:

```bash
sudo visudo -c
sudo visudo
```

Avoid directly editing this file with a regular text editor. `visudo` performs syntax validation before saving.

---

# 6. Variable Data `/var`

The `/var` directory stores data that changes during normal system operation.

Unlike `/etc`, which primarily contains configuration, `/var` contains changing application and system data.

```bash
ls -la /var
```

### Important Subdirectories

| Directory      | Purpose                                               |
| -------------- | ----------------------------------------------------- |
| `/var/log`     | System and application logs                           |
| `/var/cache`   | Cached application data                               |
| `/var/lib`     | Persistent application state                          |
| `/var/spool`   | Queued or pending data                                |
| `/var/tmp`     | Temporary files retained longer than `/tmp`           |
| `/var/mail`    | User mailbox files on systems using this location     |
| `/var/backups` | Local backup files on some distributions              |
| `/var/www`     | Common web server document root on some distributions |

### `/var/log`

Contains system and application logs.

```bash
ls -lah /var/log
```

Common log files:

| File                | Purpose                                                     |
| ------------------- | ----------------------------------------------------------- |
| `/var/log/syslog`   | General system messages on Debian-based systems             |
| `/var/log/messages` | General system messages on some distributions               |
| `/var/log/auth.log` | Authentication-related events on Debian-based systems       |
| `/var/log/secure`   | Authentication-related events on some Red Hat-based systems |
| `/var/log/kern.log` | Kernel messages on some distributions                       |
| `/var/log/dmesg`    | Boot and kernel-related messages on some systems            |
| `/var/log/boot.log` | Boot-related messages                                       |
| `/var/log/cron`     | Cron activity on some distributions                         |
| `/var/log/apache2/` | Apache logs on Debian-based systems                         |
| `/var/log/nginx/`   | Nginx logs                                                  |

Not every distribution uses all these files. Many modern systems use `systemd-journald`.

Inspect journal logs:

```bash
journalctl
journalctl -b
journalctl -u ssh
journalctl -p warning
```

### `/var/lib`

Stores persistent application state.

Examples:

```text
/var/lib/
├── dpkg/
├── apt/
├── systemd/
└── mysql/
```

The exact directories depend on installed software.

### `/var/spool`

Contains queued data waiting for processing.

Examples include:

- Print queues.
- Mail queues.
- Scheduled job data.

---

# 7. Temporary Files `/tmp` and `/var/tmp`

## `/tmp`

Used for temporary files created by applications and users.

```bash
ls -lah /tmp
```

Typical characteristics:

- Usually writable by multiple users.
- Commonly has the sticky bit set.
- Files may be deleted during reboot or by cleanup services.
- Often used by installers and applications.

The sticky bit helps prevent users from deleting or renaming files belonging to other users in shared directories.

Inspect permissions:

```bash
ls -ld /tmp
```

Typical output:

```text
drwxrwxrwt
```

The final `t` represents the sticky bit.

## `/var/tmp`

Stores temporary files that are generally expected to survive system reboots longer than files in `/tmp`.

```bash
ls -lah /var/tmp
```

### Comparison

| Directory  | Purpose                     | Persistence               |
| ---------- | --------------------------- | ------------------------- |
| `/tmp`     | Short-lived temporary data  | May be cleared on reboot  |
| `/var/tmp` | Longer-lived temporary data | Generally survives reboot |

Actual cleanup behavior depends on the distribution and system configuration.

---

# 8. System Binaries `/bin`, `/sbin`, `/usr/bin`, `/usr/sbin`

These directories contain executable programs.

## `/bin`

Traditionally contains essential user commands.

Examples:

```text
/bin/
├── ls
├── cp
├── mv
├── cat
├── mkdir
├── rm
└── sh
```

## `/sbin`

Traditionally contains essential system administration commands.

Examples:

```text
/sbin/
├── ip
├── fsck
├── reboot
└── shutdown
```

The exact contents vary by distribution.

## `/usr/bin`

Contains most user-space executable programs.

Examples:

```text
/usr/bin/
├── bash
├── python3
├── gcc
├── curl
├── wget
├── git
└── vim
```

## `/usr/sbin`

Contains additional system administration utilities.

Examples may include:

- Service management utilities.
- Network administration tools.
- System maintenance commands.

### Important Distinction

| Directory   | Traditional Purpose                   |
| ----------- | ------------------------------------- |
| `/bin`      | Essential user commands               |
| `/sbin`     | Essential system commands             |
| `/usr/bin`  | Most user-space executables           |
| `/usr/sbin` | Additional administration executables |

Modern distributions frequently merge `/bin` into `/usr/bin` and `/sbin` into `/usr/sbin`.

Check whether directories are symbolic links:

```bash
ls -ld /bin /sbin /lib
```

---

# 9. Libraries `/lib` and `/usr/lib`

Libraries contain reusable code required by executable programs.

Linux programs commonly depend on shared libraries.

## `/lib`

Traditionally contains essential shared libraries and kernel modules needed by programs in `/bin` and `/sbin`.

## `/usr/lib`

Contains libraries associated with applications and programs under `/usr`.

## `/lib/modules`

Contains kernel modules organized by kernel version.

```bash
ls /lib/modules
```

## Inspect Binary Dependencies

```bash
ldd /usr/bin/ls
```

Displays shared-library dependencies for a dynamically linked executable.

> Only use `ldd` on trusted executables. For untrusted binaries, prefer inspecting ELF metadata using tools such as `readelf` instead.

Example:

```bash
readelf -d /usr/bin/ls
```

### Important Concepts

| Term            | Description                                               |
| --------------- | --------------------------------------------------------- |
| Shared library  | Reusable code loaded by multiple programs                 |
| Static library  | Library code linked into an executable during compilation |
| Dynamic linking | Resolves shared libraries at runtime                      |
| Kernel module   | Code that can be loaded into the Linux kernel             |
| ELF             | Executable and Linkable Format used by Linux binaries     |

---

# 10. Virtual Filesystems `/proc` and `/sys`

Unlike ordinary directories, `/proc` and `/sys` expose information about the running kernel and system.

Their contents are primarily generated dynamically rather than stored as ordinary files on disk.

## `/proc`

The proc filesystem provides information about processes and kernel state.

```bash
ls /proc
```

### Important Locations

| Path               | Purpose                              |
| ------------------ | ------------------------------------ |
| `/proc/cpuinfo`    | CPU information                      |
| `/proc/meminfo`    | Memory information                   |
| `/proc/version`    | Kernel version information           |
| `/proc/uptime`     | System uptime                        |
| `/proc/mounts`     | Mounted filesystem information       |
| `/proc/partitions` | Partition information                |
| `/proc/cmdline`    | Kernel boot parameters               |
| `/proc/modules`    | Loaded kernel modules                |
| `/proc/net/`       | Network-related information          |
| `/proc/<PID>/`     | Information about a specific process |

Examples:

```bash
cat /proc/cpuinfo
cat /proc/meminfo
cat /proc/version
cat /proc/uptime
cat /proc/cmdline
```

### Process Information

Each running process generally has a directory named after its PID.

Example:

```text
/proc/
├── 1/
├── 2/
├── 1000/
└── 1234/
```

Useful process files:

| Path                  | Purpose                                    |
| --------------------- | ------------------------------------------ |
| `/proc/<PID>/cmdline` | Process command-line arguments             |
| `/proc/<PID>/status`  | Process status and identity information    |
| `/proc/<PID>/environ` | Process environment variables              |
| `/proc/<PID>/cwd`     | Symbolic link to process working directory |
| `/proc/<PID>/exe`     | Symbolic link to executable                |
| `/proc/<PID>/fd/`     | Open file descriptors                      |

Inspect a process:

```bash
cat /proc/1/status
ls -l /proc/1/fd
readlink /proc/1/exe
```

Access to some process information may be restricted by permissions or kernel security settings.

## `/sys`

The sysfs filesystem exposes information about devices, drivers, kernel subsystems, and hardware.

```bash
ls /sys
```

Common directories:

| Path             | Purpose                      |
| ---------------- | ---------------------------- |
| `/sys/class/`    | Device classes               |
| `/sys/block/`    | Block devices                |
| `/sys/devices/`  | Device hierarchy             |
| `/sys/bus/`      | Device buses                 |
| `/sys/module/`   | Kernel modules               |
| `/sys/firmware/` | Firmware-related information |

Inspect block devices:

```bash
ls /sys/block
```

### `/proc` vs `/sys`

| Filesystem | Main Purpose                                    |
| ---------- | ----------------------------------------------- |
| `/proc`    | Process and kernel information                  |
| `/sys`     | Devices, drivers, and kernel object information |

---

# 11. Device Files `/dev`

Linux represents many hardware devices and virtual devices through special files under `/dev`.

```bash
ls -la /dev
```

Unlike ordinary files, device files provide interfaces for interacting with kernel-managed devices.

### Common Device Files

| Path           | Purpose                            |
| -------------- | ---------------------------------- |
| `/dev/null`    | Discards all written data          |
| `/dev/zero`    | Produces null bytes                |
| `/dev/random`  | Random-number interface            |
| `/dev/urandom` | Pseudorandom-number interface      |
| `/dev/tty`     | Controlling terminal               |
| `/dev/pts/`    | Pseudo-terminal devices            |
| `/dev/sda`     | Common example of a SATA/SCSI disk |
| `/dev/nvme0n1` | Common example of an NVMe disk     |
| `/dev/loop0`   | Loop device                        |
| `/dev/mapper/` | Device-mapper devices              |

Device names vary depending on hardware and configuration.

### Special Device Types

| Type             | Description                                       |
| ---------------- | ------------------------------------------------- |
| Character device | Handles data as a stream of characters or bytes   |
| Block device     | Handles data in addressable blocks                |
| FIFO             | Named pipe for interprocess communication         |
| Socket           | Filesystem representation of a Unix-domain socket |

Identify file types:

```bash
ls -l /dev
file /dev/null
stat /dev/null
```

---

# 12. Mount Points `/mnt` and `/media`

Linux attaches filesystems to directories through mounting.

## `/mnt`

Traditionally used for temporary manual mount points.

Example:

```bash
sudo mount /dev/sdb1 /mnt
```

Unmount:

```bash
sudo umount /mnt
```

## `/media`

Commonly used for removable media such as:

- USB drives.
- External storage.
- Optical media.

### Inspect Mounted Filesystems

```bash
mount
findmnt
findmnt /
df -h
lsblk
```

| Command   | Purpose                                 |
| --------- | --------------------------------------- |
| `mount`   | Displays or manages mounted filesystems |
| `findmnt` | Displays mounted filesystem information |
| `df -h`   | Displays filesystem space usage         |
| `lsblk`   | Lists block devices                     |
| `blkid`   | Displays block-device attributes        |

---

# 13. Boot Files `/boot`

Contains files required during system startup.

```bash
ls -lah /boot
```

Common contents:

| File or Directory | Purpose                                 |
| ----------------- | --------------------------------------- |
| `vmlinuz-*`       | Linux kernel image                      |
| `initramfs-*`     | Initial RAM filesystem image            |
| `initrd-*`        | Initial RAM disk image                  |
| `grub/`           | GRUB bootloader configuration and files |

Actual boot arrangements depend on the distribution and whether the system uses BIOS or UEFI.

### GRUB Configuration

Common configuration location:

```text
/boot/grub/grub.cfg
```

On some systems, the EFI system partition is mounted at:

```text
/boot/efi
```

Inspect kernel version:

```bash
uname -r
uname -a
```

---

# 14. Optional Software `/opt`

Used for optional or third-party application software.

```bash
ls -lah /opt
```

Example:

```text
/opt/
├── application1/
├── application2/
└── vendor/
```

Software installed under `/opt` is often self-contained and separate from distribution-managed packages.

---

# 15. Runtime Data `/run`

Contains volatile runtime information created since the system booted.

```bash
ls -lah /run
```

Common contents include:

| Path            | Purpose                                                      |
| --------------- | ------------------------------------------------------------ |
| `/run/lock`     | Runtime lock files                                           |
| `/run/user/`    | Per-user runtime directories                                 |
| `/run/systemd/` | systemd runtime information                                  |
| `/run/sshd/`    | SSH daemon runtime files on some systems                     |
| `/run/utmp`     | Information about current login sessions on systems using it |

`/run` is generally stored in memory and does not persist across reboots.

---

# 16. Important Security-Related Files

Understanding where Linux stores authentication information, configuration, logs, and scheduled tasks is particularly useful during authorized security assessments.

## Authentication and Accounts

| Path              | Purpose                               |
| ----------------- | ------------------------------------- |
| `/etc/passwd`     | User account records                  |
| `/etc/shadow`     | Password hashes and aging information |
| `/etc/group`      | Group records                         |
| `/etc/gshadow`    | Protected group information           |
| `/etc/sudoers`    | Sudo permissions                      |
| `/etc/sudoers.d/` | Additional sudo rules                 |
| `/etc/pam.d/`     | PAM authentication configuration      |
| `/etc/security/`  | Security-related configuration        |

## SSH

| Path                     | Purpose                                |
| ------------------------ | -------------------------------------- |
| `/etc/ssh/sshd_config`   | SSH server configuration               |
| `/etc/ssh/ssh_config`    | System-wide SSH client configuration   |
| `~/.ssh/authorized_keys` | Public keys authorized for login       |
| `~/.ssh/known_hosts`     | Previously encountered SSH host keys   |
| `~/.ssh/config`          | User-specific SSH client configuration |
| `~/.ssh/id_rsa`          | Common private-key filename            |
| `~/.ssh/id_ed25519`      | Common Ed25519 private-key filename    |

Private keys should be protected and never disclosed.

## Scheduled Tasks

| Path                 | Purpose                                       |
| -------------------- | --------------------------------------------- |
| `/etc/crontab`       | System-wide cron configuration                |
| `/etc/cron.d/`       | Additional cron configuration                 |
| `/etc/cron.hourly/`  | Hourly scheduled scripts                      |
| `/etc/cron.daily/`   | Daily scheduled scripts                       |
| `/etc/cron.weekly/`  | Weekly scheduled scripts                      |
| `/etc/cron.monthly/` | Monthly scheduled scripts                     |
| `/var/spool/cron/`   | User-specific cron jobs on some distributions |

Inspect scheduled tasks:

```bash
crontab -l
ls -la /etc/cron.d/
cat /etc/crontab
```

## Services

| Path                       | Purpose                                                      |
| -------------------------- | ------------------------------------------------------------ |
| `/etc/systemd/system/`     | System-level systemd unit configuration                      |
| `/usr/lib/systemd/system/` | Distribution or package-provided units on many distributions |
| `/lib/systemd/system/`     | Unit files on some distributions                             |
| `/run/systemd/system/`     | Runtime systemd units                                        |

Inspect services:

```bash
systemctl list-units --type=service
systemctl list-unit-files --type=service
```

## Logs and History

| Path                | Purpose                                           |
| ------------------- | ------------------------------------------------- |
| `/var/log/auth.log` | Authentication logs on Debian-based systems       |
| `/var/log/secure`   | Authentication logs on some Red Hat-based systems |
| `/var/log/syslog`   | General system logs on Debian-based systems       |
| `/var/log/messages` | General system logs on some distributions         |
| `~/.bash_history`   | Bash command history                              |
| `~/.zsh_history`    | Zsh command history                               |

History files may be disabled, incomplete, or modified. They should not be treated as a complete audit record.

## Web Server Locations

Common web server directories:

| Path                | Purpose                                                   |
| ------------------- | --------------------------------------------------------- |
| `/var/www/html/`    | Common Apache/Nginx document root on Debian-based systems |
| `/etc/apache2/`     | Apache configuration on Debian-based systems              |
| `/etc/nginx/`       | Nginx configuration                                       |
| `/var/log/apache2/` | Apache logs on Debian-based systems                       |
| `/var/log/nginx/`   | Nginx logs                                                |

These are common conventions, not universal locations.

---

# 17. File Types and Permissions

Linux represents different filesystem objects using different file types.

## File Types

Run:

```bash
ls -l
```

The first character indicates the file type.

| Symbol | Type             | Description                |
| ------ | ---------------- | -------------------------- |
| `-`    | Regular file     | Normal file                |
| `d`    | Directory        | Contains directory entries |
| `l`    | Symbolic link    | Reference to another path  |
| `c`    | Character device | Character-oriented device  |
| `b`    | Block device     | Block-oriented device      |
| `p`    | FIFO             | Named pipe                 |
| `s`    | Socket           | Socket file                |

## Understanding Permissions

Example:

```text
-rwxr-xr--
```

Breakdown:

```text
-   rwx   r-x   r--
│    │     │     │
│    │     │     └── Others
│    │     └──────── Group
│    └────────────── Owner
└─────────────────── File type
```

| Permission    | Numeric Value | Meaning                                |
| ------------- | ------------: | -------------------------------------- |
| Read (`r`)    |             4 | Read file contents                     |
| Write (`w`)   |             2 | Modify file contents                   |
| Execute (`x`) |             1 | Execute a file or traverse a directory |

Example:

```text
-rwxr-xr--
```

Permissions:

- Owner: `rwx` = 7
- Group: `r-x` = 5
- Others: `r--` = 4

Numeric representation:

```bash
chmod 754 script.sh
```

### Special Permissions

| Permission | Description                                                                                                      |
| ---------- | ---------------------------------------------------------------------------------------------------------------- |
| SUID       | Executable runs with the file owner's effective UID                                                              |
| SGID       | Executable runs with the file's group identity; on directories, new entries commonly inherit the directory group |
| Sticky bit | Restricts deletion or renaming of entries in shared directories                                                  |

Inspect special permissions:

```bash
find / -type f -perm -4000 2>/dev/null
find / -type f -perm -2000 2>/dev/null
```

These commands search for SUID and SGID files, respectively. Such files are not automatically vulnerable; their behavior and permissions must be understood.

---

# 18. Filesystem Navigation and Inspection

These commands are useful for exploring the Linux directory hierarchy.

## List Files

```bash
ls
ls -l
ls -la
ls -lh
ls -lah
```

## Display Current Directory

```bash
pwd
```

## Find Files and Directories

```bash
find / -name "filename"
find /home -type f
find /etc -type d
find /var/log -type f -name "*.log"
```

Common options:

| Option    | Description                        |
| --------- | ---------------------------------- |
| `-name`   | Match filename                     |
| `-iname`  | Case-insensitive filename matching |
| `-type f` | Regular files                      |
| `-type d` | Directories                        |
| `-type l` | Symbolic links                     |
| `-perm`   | Match permission bits              |
| `-user`   | Match file owner                   |
| `-group`  | Match file group                   |
| `-size`   | Match file size                    |
| `-mtime`  | Match modification time in days    |

## Identify File Types

```bash
file filename
file /bin/bash
```

## Display Filesystem Usage

```bash
df -h
du -sh /home/*
du -sh /var/log
```

| Command  | Description                             |
| -------- | --------------------------------------- |
| `df -h`  | Filesystem free and used space          |
| `du -sh` | Total size of a directory               |
| `du -ah` | Displays sizes of files and directories |

## Inspect File Metadata

```bash
stat filename
```

Displays metadata such as:

- File type.
- Permissions.
- Owner and group.
- File size.
- Inode number.
- Access, modification, and change timestamps.

## Inspect Symbolic Links

```bash
ls -l
readlink filename
readlink -f filename
```

## Display Directory Tree

```bash
tree /
tree -L 2 /
tree -a /home
```

The `tree` utility may need to be installed separately.

---

# 19. Linux Filesystem Enumeration for Security Assessments

When performing authorized Linux assessments, understanding the filesystem helps identify system configuration, user accounts, running services, and potential security weaknesses.

The following is a practical inspection checklist.

## 1. Identify the System

```bash
cat /etc/os-release
uname -a
hostname
id
whoami
```

## 2. Inspect User Accounts

```bash
cat /etc/passwd
getent passwd
getent group
```

Look for:

- Usernames.
- User IDs.
- Home directories.
- Login shells.
- System accounts.
- Group memberships.

## 3. Inspect Permissions

```bash
ls -la /home
ls -la /root
find / -type f -perm -4000 2>/dev/null
```

Look for unexpected ownership, overly permissive files, and special permission bits.

## 4. Inspect Configuration

```bash
ls -la /etc
cat /etc/hostname
cat /etc/hosts
cat /etc/fstab
```

Configuration files may reveal system roles, network settings, mounted storage, and installed services.

## 5. Inspect Logs

```bash
ls -lah /var/log
journalctl -b
```

Look for authentication events, service failures, and unusual system activity.

## 6. Inspect Running Processes and Services

```bash
ps aux
systemctl list-units --type=service
```

## 7. Inspect Network Configuration

```bash
ip addr
ip route
ss -tulpn
```

## 8. Inspect Scheduled Tasks

```bash
crontab -l
ls -la /etc/cron.d/
cat /etc/crontab
```

## 9. Inspect Mounts and Storage

```bash
findmnt
lsblk
df -h
```

### Important Reminder

Enumeration findings are not automatically vulnerabilities. Always understand the intended behavior, ownership, permissions, service configuration, and system context before drawing conclusions.

---

# 20. Quick Reference

| Path        | Purpose                              |
| ----------- | ------------------------------------ |
| `/`         | Filesystem root                      |
| `/root`     | Root user's home                     |
| `/home`     | Regular user directories             |
| `/etc`      | System configuration                 |
| `/var`      | Variable application and system data |
| `/var/log`  | Logs                                 |
| `/tmp`      | Temporary files                      |
| `/var/tmp`  | Longer-lived temporary files         |
| `/bin`      | Essential user commands              |
| `/sbin`     | Essential system commands            |
| `/usr/bin`  | User-space executables               |
| `/usr/sbin` | Administration executables           |
| `/lib`      | Essential libraries and modules      |
| `/usr/lib`  | Application libraries                |
| `/proc`     | Process and kernel information       |
| `/sys`      | Device and kernel information        |
| `/dev`      | Device files                         |
| `/boot`     | Bootloader and kernel files          |
| `/mnt`      | Temporary mount point                |
| `/media`    | Removable media mount points         |
| `/opt`      | Optional third-party software        |
| `/run`      | Runtime information                  |
| `/srv`      | Service data                         |

### Most Important Locations for Linux Administration and Security

```text
/etc/passwd
/etc/shadow
/etc/group
/etc/sudoers
/etc/ssh/
/etc/hosts
/etc/fstab
/var/log/
/home/
/root/
/tmp/
/var/tmp/
/proc/
/sys/
/dev/
/etc/cron.d/
/etc/systemd/system/
```

---

# 21. References

- [Filesystem Hierarchy Standard (FHS)](https://refspecs.linuxfoundation.org/FHS_3.0/fhs/index.html)
- [Linux man-pages Project](https://www.kernel.org/doc/man-pages/)
- [Linux Documentation — Kernel](https://docs.kernel.org/)
- [GNU Coreutils Manual](https://www.gnu.org/software/coreutils/manual/)
- [systemd Documentation](https://www.freedesktop.org/wiki/Software/systemd/)
- [Linux Filesystem Hierarchy — Debian Wiki](https://wiki.debian.org/FilesystemHierarchyStandard)

---

**Final note:** The Linux filesystem is more than a collection of folders. It is an organized interface between users, applications, the kernel, devices, and system services. Understanding this hierarchy makes Linux administration, troubleshooting, and security enumeration significantly easier.
