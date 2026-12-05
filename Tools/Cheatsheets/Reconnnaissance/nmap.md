# Nmap Cheatsheet

> A practical reference for network discovery, port scanning, service enumeration, OS detection, and scan optimization.
>
> **Tool:** Nmap (Network Mapper)  
> **Category:** Network Reconnaissance & Enumeration  
> **Documentation:** https://nmap.org/book/man.html
>
> **Usage notice:** Only scan systems and networks you own or have explicit authorization to assess.

---

## Table of Contents

1. [Basic Syntax](#1-basic-syntax)
2. [Target Specification](#2-target-specification)
3. [Host Discovery](#3-host-discovery)
4. [Port Scanning](#4-port-scanning)
5. [Port Specification](#5-port-specification)
6. [Service & Version Detection](#6-service--version-detection)
7. [OS Detection](#7-os-detection)
8. [Nmap Scripts (NSE)](#8-nmap-scripts-nse)
9. [Scan Timing & Performance](#9-scan-timing--performance)
10. [Firewall & IDS Considerations](#10-firewall--ids-considerations)
11. [Output & Reporting](#11-output--reporting)
12. [Useful Combinations](#12-useful-combinations)
13. [Common Ports Reference](#13-common-ports-reference)
14. [Understanding Scan Results](#14-understanding-scan-results)
15. [Quick Reference](#15-quick-reference)

---

# 1. Basic Syntax

General Nmap syntax:

```bash
nmap [Scan Type] [Options] [Target]
```

Examples:

```bash
# Basic scan
nmap 192.168.1.10

# Scan multiple targets
nmap 192.168.1.10 192.168.1.20

# Scan a subnet
nmap 192.168.1.0/24

# Scan a hostname
nmap example.local

# Scan a domain
nmap example.com
```

---

# 2. Target Specification

| Option                      | Description                     |
| --------------------------- | ------------------------------- |
| `192.168.1.10`              | Single IP address               |
| `192.168.1.1-50`            | IP range                        |
| `192.168.1.0/24`            | CIDR subnet                     |
| `192.168.1.10,20,30`        | Multiple IPs in the same subnet |
| `target.com`                | Hostname                        |
| `-iL targets.txt`           | Read targets from a file        |
| `--exclude 192.168.1.5`     | Exclude a target                |
| `--excludefile exclude.txt` | Exclude targets from a file     |

Examples:

```bash
# Scan an IP range
nmap 192.168.1.1-100

# Scan targets from a file
nmap -iL targets.txt

# Scan a subnet excluding a specific host
nmap 192.168.1.0/24 --exclude 192.168.1.50
```

---

# 3. Host Discovery

Host discovery determines which targets are online.

| Option | Description                                |
| ------ | ------------------------------------------ |
| `-sn`  | Host discovery only; no port scan          |
| `-Pn`  | Skip host discovery; treat hosts as online |
| `-PE`  | ICMP Echo Request discovery                |
| `-PP`  | ICMP Timestamp discovery                   |
| `-PM`  | ICMP Netmask discovery                     |
| `-PS`  | TCP SYN discovery probe                    |
| `-PA`  | TCP ACK discovery probe                    |
| `-PU`  | UDP discovery probe                        |
| `-PR`  | ARP discovery on local Ethernet networks   |
| `-n`   | Disable DNS resolution                     |
| `-R`   | Always perform DNS resolution              |

Examples:

```bash
# Discover active hosts on a subnet
nmap -sn 192.168.1.0/24

# Discover hosts using TCP SYN probes
nmap -PS22,80,443 192.168.1.0/24

# Skip host discovery
nmap -Pn 192.168.1.10

# Disable DNS resolution for faster scanning
nmap -n 192.168.1.0/24
```

**Important:**

`-Pn` does not mean the target is actually online. It simply tells Nmap to skip its normal host discovery process and proceed with scanning.

---

# 4. Port Scanning

Nmap supports several scanning techniques.

## TCP SYN Scan

```bash
sudo nmap -sS 192.168.1.10
```

- Also called a half-open scan.
- Sends SYN packets to target ports.
- Does not complete the normal TCP handshake when a port is open.
- Requires raw packet privileges on most systems.

## TCP Connect Scan

```bash
nmap -sT 192.168.1.10
```

- Uses the operating system's `connect()` system call.
- Completes the TCP handshake.
- Useful when raw packet privileges are unavailable.

## UDP Scan

```bash
sudo nmap -sU 192.168.1.10
```

- Scans UDP ports.
- Often slower than TCP scanning.
- Open UDP services may not respond to probes.

## TCP ACK Scan

```bash
sudo nmap -sA 192.168.1.10
```

- Primarily used to analyze firewall filtering behavior.
- Does not determine whether a port is open or closed.

## TCP NULL Scan

```bash
sudo nmap -sN 192.168.1.10
```

Sends TCP packets without setting any flags.

## TCP FIN Scan

```bash
sudo nmap -sF 192.168.1.10
```

Sends TCP packets with only the FIN flag set.

## TCP Xmas Scan

```bash
sudo nmap -sX 192.168.1.10
```

Sends TCP packets with FIN, PSH, and URG flags set.

---

# 5. Port Specification

By default, Nmap scans the most common 1,000 TCP ports.

| Option             | Description                      |
| ------------------ | -------------------------------- |
| `-p 80`            | Scan a specific port             |
| `-p 22,80,443`     | Scan multiple ports              |
| `-p 1-1000`        | Scan a port range                |
| `-p-`              | Scan all 65,535 TCP ports        |
| `-p 1-65535`       | Explicitly scan all TCP ports    |
| `-p U:53`          | Scan UDP port 53                 |
| `-p T:80`          | Scan TCP port 80                 |
| `-p U:53,T:80`     | Scan UDP and TCP ports           |
| `--top-ports 100`  | Scan the 100 most common ports   |
| `--top-ports 1000` | Scan the 1,000 most common ports |
| `-F`               | Fast scan (fewer ports)          |

Examples:

```bash
# Scan SSH
nmap -p 22 192.168.1.10

# Scan common web ports
nmap -p 80,443,8080,8443 192.168.1.10

# Scan all TCP ports
nmap -p- 192.168.1.10

# Scan the 100 most common ports
nmap --top-ports 100 192.168.1.10

# Scan both TCP and UDP ports
sudo nmap -p T:22,80,U:53,161 192.168.1.10
```

---

# 6. Service & Version Detection

Service detection attempts to identify which applications are running on open ports.

| Option                    | Description                      |
| ------------------------- | -------------------------------- |
| `-sV`                     | Detect service versions          |
| `--version-intensity 0-9` | Set version detection intensity  |
| `--version-light`         | Use lighter version detection    |
| `--version-all`           | Try all available version probes |

Examples:

```bash
# Detect service versions
nmap -sV 192.168.1.10

# Use more intensive version detection
nmap -sV --version-intensity 9 192.168.1.10

# Use lighter version detection
nmap -sV --version-light 192.168.1.10
```

Example output:

```text
PORT     STATE SERVICE VERSION
22/tcp   open  ssh     OpenSSH 9.2
80/tcp   open  http    Apache httpd 2.4.57
443/tcp  open  ssl/http
```

**Why this matters:**

Knowing that port 22 is open is useful. Knowing that it runs a particular SSH implementation and version gives you more information for further investigation.

---

# 7. OS Detection

Nmap can attempt to identify the target operating system using TCP/IP stack fingerprinting.

| Option              | Description                                              |
| ------------------- | -------------------------------------------------------- |
| `-O`                | Enable OS detection                                      |
| `-O --osscan-limit` | Limit OS detection to promising targets                  |
| `--osscan-guess`    | Guess more aggressively when identification is uncertain |

Examples:

```bash
# Detect operating system
sudo nmap -O 192.168.1.10

# Combine OS and service detection
sudo nmap -O -sV 192.168.1.10

# More aggressive OS guessing
sudo nmap -O --osscan-guess 192.168.1.10
```

Note: OS detection is not guaranteed to be accurate. Firewalls, virtualization, and network configurations can affect results.

---

# 8. Nmap Scripts (NSE)

Nmap Scripting Engine (NSE) extends Nmap's functionality using Lua scripts.

Scripts can help with:

- Service enumeration
- Network discovery
- Protocol information gathering
- Configuration auditing
- Vulnerability detection

## Script Categories

| Category    | Description                     |
| ----------- | ------------------------------- |
| `auth`      | Authentication-related checks   |
| `broadcast` | Broadcast-based discovery       |
| `brute`     | Credential brute-force testing  |
| `default`   | Default scripts                 |
| `discovery` | Additional discovery            |
| `dos`       | Denial-of-service testing       |
| `exploit`   | Exploitation checks             |
| `external`  | External service interaction    |
| `fuzzer`    | Protocol fuzzing                |
| `intrusive` | Potentially disruptive scripts  |
| `malware`   | Malware-related detection       |
| `safe`      | Generally non-intrusive scripts |
| `version`   | Service version detection       |
| `vuln`      | Vulnerability checks            |

## Common NSE Options

| Option                 | Description                         |
| ---------------------- | ----------------------------------- |
| `-sC`                  | Run default scripts                 |
| `--script=default`     | Run default scripts                 |
| `--script=discovery`   | Run discovery scripts               |
| `--script=safe`        | Run scripts categorized as safe     |
| `--script=vuln`        | Run vulnerability detection scripts |
| `--script=SCRIPT`      | Run a specific script               |
| `--script-help=SCRIPT` | Display script help                 |

Examples:

```bash
# Run default scripts
nmap -sC 192.168.1.10

# Run a specific script
nmap --script=http-title -p 80 192.168.1.10

# Enumerate SMB shares
nmap --script=smb-enum-shares -p 445 192.168.1.10

# Retrieve HTTP headers
nmap --script=http-headers -p 80 192.168.1.10

# Run safe scripts
nmap --script=safe 192.168.1.10
```

**Warning:** Script categories are not guarantees of safety. Review individual scripts before running them, particularly brute-force, exploit, intrusive, and dos scripts.

---

# 9. Scan Timing & Performance

Nmap provides timing templates to control scan speed and behavior.

| Option | Timing     | Description                  |
| ------ | ---------- | ---------------------------- |
| `-T0`  | Paranoid   | Extremely slow               |
| `-T1`  | Sneaky     | Very slow                    |
| `-T2`  | Polite     | Slower, reduced network load |
| `-T3`  | Normal     | Default timing               |
| `-T4`  | Aggressive | Faster scanning              |
| `-T5`  | Insane     | Very aggressive timing       |

Examples:

```bash
# Default timing
nmap -T3 192.168.1.10

# Faster scanning
nmap -T4 192.168.1.10

# Very aggressive timing
nmap -T5 192.168.1.10
```

## Additional Performance Options

| Option                  | Description                                   |
| ----------------------- | --------------------------------------------- |
| `--min-rate 1000`       | Try to send at least 1,000 packets per second |
| `--max-rate 500`        | Limit sending rate to 500 packets per second  |
| `--min-parallelism 10`  | Minimum probe parallelism                     |
| `--max-parallelism 100` | Maximum probe parallelism                     |
| `--host-timeout 30m`    | Give up on a host after 30 minutes            |
| `--scan-delay 1s`       | Wait at least one second between probes       |
| `--max-retries 2`       | Limit retransmissions                         |

Examples:

```bash
# Set a minimum packet rate
nmap --min-rate 1000 192.168.1.10

# Limit packet rate
nmap --max-rate 500 192.168.1.10

# Limit retries
nmap --max-retries 2 192.168.1.10
```

### Understanding -T4, -T5, and --min-rate

These options are not interchangeable.

- `-T4`: Adjusts several timing parameters to scan more aggressively.
- `-T5`: Uses even more aggressive timing, potentially sacrificing accuracy.
- `--min-rate`: Sets a target minimum packet transmission rate.

**Important:** A faster scan is not necessarily a better scan.

Aggressive timing can cause packet loss, missed services, and inaccurate results, especially on unstable networks.

---

# 10. Firewall & IDS Considerations

Useful options for understanding how network filtering affects scan results:

| Option          | Description                            |
| --------------- | -------------------------------------- |
| `-sA`           | TCP ACK scan for firewall rule mapping |
| `-sS`           | TCP SYN scan                           |
| `-Pn`           | Skip host discovery                    |
| `-f`            | Fragment packets                       |
| `-D`            | Use decoy addresses                    |
| `--source-port` | Specify source port                    |
| `--reason`      | Display why a port received its state  |

Examples:

```bash
# Display reasons for port states
nmap --reason 192.168.1.10

# TCP ACK scan
sudo nmap -sA 192.168.1.10

# Specify a source port
sudo nmap --source-port 53 192.168.1.10
```

These techniques should only be used in authorized testing environments. Some may trigger security alerts or affect network monitoring.

---

# 11. Output & Reporting

Saving scan results is important for documentation and comparison.

| Option            | Description                     |
| ----------------- | ------------------------------- |
| `-oN file.txt`    | Normal output                   |
| `-oX file.xml`    | XML output                      |
| `-oG file.gnmap`  | Grepable output                 |
| `-oA filename`    | Save in all major formats       |
| `-v`              | Increase verbosity              |
| `-vv`             | More verbose output             |
| `-d`              | Enable debugging                |
| `--open`          | Show only open ports            |
| `--reason`        | Show reasons for port states    |
| `--append-output` | Append output to existing files |

Examples:

```bash
# Save normal output
nmap -oN scan.txt 192.168.1.10

# Save XML output
nmap -oX scan.xml 192.168.1.10

# Save all major output formats
nmap -oA initial-scan 192.168.1.10

# Display only open ports
nmap --open 192.168.1.10

# Verbose scan with reasons
nmap -vv --reason 192.168.1.10
```

---

# 12. Useful Combinations

These are practical command combinations for authorized lab environments.

## Initial Reconnaissance

```bash
nmap -sC -sV -oA initial-scan TARGET
```

- `-sC`: Default NSE scripts.
- `-sV`: Service version detection.
- `-oA`: Save output in multiple formats.

## Full TCP Port Scan

```bash
nmap -p- -T4 --min-rate 1000 -oA full-port-scan TARGET
```

Scans all TCP ports with aggressive timing.

Adjust the rate according to network stability.

## Detailed Service Enumeration

```bash
nmap -sC -sV -p PORTS -oA detailed-scan TARGET
```

Run this after identifying open ports.

## UDP Enumeration

```bash
sudo nmap -sU --top-ports 100 -sV TARGET
```

Scans the 100 most common UDP ports with service detection.

## Combined OS and Service Detection

```bash
sudo nmap -A TARGET
```

`-A` enables:

- OS detection
- Version detection
- Default NSE scripts
- Traceroute

Use it carefully because it generates more traffic and runs additional probes.

## Scan Without DNS Resolution

```bash
nmap -n -sC -sV TARGET
```

Useful when DNS resolution adds unnecessary delay.

---

# 13. Common Ports Reference

|  Port | Protocol | Common Service       |
| ----: | -------- | -------------------- |
|    20 | TCP      | FTP Data             |
|    21 | TCP      | FTP Control          |
|    22 | TCP      | SSH                  |
|    23 | TCP      | Telnet               |
|    25 | TCP      | SMTP                 |
|    53 | TCP/UDP  | DNS                  |
|    67 | UDP      | DHCP Server          |
|    68 | UDP      | DHCP Client          |
|    69 | UDP      | TFTP                 |
|    80 | TCP      | HTTP                 |
|    88 | TCP/UDP  | Kerberos             |
|   110 | TCP      | POP3                 |
|   111 | TCP/UDP  | RPCbind              |
|   123 | UDP      | NTP                  |
|   135 | TCP      | MSRPC                |
|   137 | UDP      | NetBIOS Name         |
|   138 | UDP      | NetBIOS Datagram     |
|   139 | TCP      | NetBIOS Session      |
|   143 | TCP      | IMAP                 |
|   161 | UDP      | SNMP                 |
|   389 | TCP/UDP  | LDAP                 |
|   443 | TCP      | HTTPS                |
|   445 | TCP      | SMB                  |
|   465 | TCP      | SMTPS                |
|   587 | TCP      | SMTP Submission      |
|   636 | TCP      | LDAPS                |
|   993 | TCP      | IMAPS                |
|   995 | TCP      | POP3S                |
|  1433 | TCP      | Microsoft SQL Server |
|  1521 | TCP      | Oracle Database      |
|  2049 | TCP/UDP  | NFS                  |
|  3306 | TCP      | MySQL                |
|  3389 | TCP      | RDP                  |
|  5432 | TCP      | PostgreSQL           |
|  5900 | TCP      | VNC                  |
|  5985 | TCP      | WinRM HTTP           |
|  5986 | TCP      | WinRM HTTPS          |
|  6379 | TCP      | Redis                |
|  8080 | TCP      | HTTP Alternate       |
|  8443 | TCP      | HTTPS Alternate      |
| 27017 | TCP      | MongoDB              |

Note: These are common service associations, not guarantees. Services can run on non-standard ports.

---

# 14. Understanding Scan Results

Example:

```text
PORT     STATE     SERVICE     VERSION
22/tcp   open      ssh         OpenSSH 9.2
80/tcp   open      http        Apache httpd 2.4.57
443/tcp  filtered  https
3306/tcp closed    mysql
```

## Port States

| State              | Meaning                                                                   |
| ------------------ | ------------------------------------------------------------------------- |
| `open`             | An application is accepting connections                                   |
| `closed`           | Port is reachable, but no application is listening                        |
| `filtered`         | Nmap cannot determine whether the port is open or closed due to filtering |
| `unfiltered`       | Port is reachable, but its open/closed state is unknown                   |
| `open\|filtered`   | Nmap cannot distinguish between open and filtered                         |
| `closed\|filtered` | Nmap cannot distinguish between closed and filtered                       |

### Important distinctions

**Open does not mean vulnerable.**

An open port simply indicates that a service is accepting connections.

**Filtered does not mean closed.**

A firewall may be blocking or filtering probes.

**A service name does not guarantee the actual service.**

Nmap initially associates ports with commonly known services. Use version detection and further enumeration to verify.

---

# 15. Quick Reference

| Task              | Command                       |
| ----------------- | ----------------------------- |
| Basic scan        | `nmap TARGET`                 |
| Host discovery    | `nmap -sn TARGET`             |
| Skip discovery    | `nmap -Pn TARGET`             |
| SYN scan          | `sudo nmap -sS TARGET`        |
| TCP connect scan  | `nmap -sT TARGET`             |
| UDP scan          | `sudo nmap -sU TARGET`        |
| All TCP ports     | `nmap -p- TARGET`             |
| Specific ports    | `nmap -p 22,80,443 TARGET`    |
| Top 100 ports     | `nmap --top-ports 100 TARGET` |
| Service detection | `nmap -sV TARGET`             |
| OS detection      | `sudo nmap -O TARGET`         |
| Default scripts   | `nmap -sC TARGET`             |
| Aggressive scan   | `sudo nmap -A TARGET`         |
| Show open ports   | `nmap --open TARGET`          |
| Faster timing     | `nmap -T4 TARGET`             |
| Minimum rate      | `nmap --min-rate 1000 TARGET` |
| Save all formats  | `nmap -oA output TARGET`      |
| Show scan reasons | `nmap --reason TARGET`        |
| Disable DNS       | `nmap -n TARGET`              |

---

## Additional Learning Resources

- [Official Nmap Documentation](https://nmap.org/book/man.html)
- [Nmap Reference Guide](https://nmap.org/book/)
- [Nmap NSE Documentation](https://nmap.org/book/nse.html)
- [Nmap Script Database](https://nmap.org/nsedoc/)
- [Nmap Port Scanning Techniques](https://nmap.org/book/man-port-scanning-techniques.html)

---

_Last updated: 2026-12-05_

_This cheatsheet is intended for educational purposes and authorized security testing._
