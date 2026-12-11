# Netcat (nc) Cheatsheet

> A practical reference for TCP/UDP connections, network troubleshooting, port listening, banner grabbing, file transfers, and basic network interaction.
>
> **Tool:** Netcat (`nc`)  
> **Category:** Network Utility / Network Debugging  
> **Common implementations:** OpenBSD Netcat, GNU Netcat, Ncat (Nmap)
>
> **Documentation:**
>
> - https://man.openbsd.org/nc
> - https://nmap.org/ncat/

**Usage notice:** Only establish connections, transfer files, or test services on systems and networks you own or have explicit authorization to assess.

---

## Table of Contents

1. [Basic Syntax](#1-basic-syntax)
2. [Understanding TCP and UDP](#2-understanding-tcp-and-udp)
3. [Connecting to Services](#3-connecting-to-services)
4. [Listening for Connections](#4-listening-for-connections)
5. [Port Scanning](#5-port-scanning)
6. [Banner Grabbing & Service Enumeration](#6-banner-grabbing--service-enumeration)
7. [File Transfers](#7-file-transfers)
8. [Sending and Receiving Data](#8-sending-and-receiving-data)
9. [Reverse and Bind Shell Concepts](#9-reverse-and-bind-shell-concepts)
10. [Useful Options](#10-useful-options)
11. [Common Troubleshooting](#11-common-troubleshooting)
12. [Common Use Cases](#12-common-use-cases)
13. [Understanding Netcat Output](#13-understanding-netcat-output)
14. [Quick Reference](#14-quick-reference)
15. [Additional Resources](#15-additional-resources)

---

# 1. Basic Syntax

General Netcat syntax:

```bash
nc [OPTIONS] [HOST] [PORT]
```

Examples:

```bash
# Connect to a remote host
nc 192.168.1.10 80

# Connect to a hostname
nc example.com 80

# Listen on a local port
nc -lv 4444

# Connect using UDP
nc -u 192.168.1.10 53
```

Netcat can operate in two primary modes:

- **Client mode:** Connect to a remote service.
- **Listener mode:** Wait for an incoming connection.

Netcat does not require a dedicated server application for simple TCP communication. One Netcat instance can listen while another connects to it.

---

# 2. Understanding TCP and UDP

Netcat supports both TCP and UDP communication.

## TCP

TCP is connection-oriented.

- Establishes a connection before data transfer.
- Uses a three-way handshake.
- Provides reliable, ordered data delivery.
- Commonly used by HTTP, SSH, FTP, and other services.

Example:

```bash
nc 192.168.1.10 80
```

## UDP

UDP is connectionless.

- Does not establish a TCP-style handshake.
- Does not guarantee delivery.
- Does not guarantee packet ordering.
- Commonly used by DNS, DHCP, NTP, and other services.

Example:

```bash
nc -u 192.168.1.10 53
```

**Important:** Netcat's UDP mode does not guarantee that a remote service exists or that a message was successfully processed.

---

# 3. Connecting to Services

Netcat can connect directly to TCP or UDP services.

## Basic TCP Connection

```bash
nc TARGET PORT
```

Example:

```bash
nc 192.168.1.10 80
```

You can manually interact with services that accept text-based communication.

## HTTP Interaction

```bash
nc example.com 80
```

After connecting, manually enter:

```http
GET / HTTP/1.1
Host: example.com
Connection: close
```

Press Enter twice after the final header to terminate the HTTP header section.

The server may return an HTTP response containing:

- Status code
- Response headers
- HTML content

## HTTPS Consideration

Netcat does not perform TLS encryption or HTTPS negotiation by itself.

For TLS-enabled services, use tools such as:

```bash
openssl s_client -connect example.com:443
```

---

# 4. Listening for Connections

Netcat can open a local listening port and wait for incoming connections.

## Basic Listener

```bash
nc -lv 4444
```

Options:

- `-l`: Listen for incoming connections.
- `-v`: Verbose output.

## Listen on a Specific Address

```bash
nc -lv 127.0.0.1 4444
```

This binds the listener to the loopback interface, making it accessible only from the local machine.

## Listen on a Specific Port

```bash
nc -l 4444
```

Syntax and behavior can vary between Netcat implementations.

## Test a Listener

Terminal 1:

```bash
nc -lv 4444
```

Terminal 2:

```bash
nc 127.0.0.1 4444
```

Now type a message in either terminal.

The text should appear in the other terminal.

**What is happening?**

1. One Netcat process creates a listening socket.
2. The other process initiates a TCP connection.
3. The operating system establishes the TCP connection.
4. Both processes can exchange data through their sockets.

This is a simple demonstration of client-server communication.

---

# 5. Port Scanning

Netcat can test whether TCP ports accept connections.

## Check a Single Port

```bash
nc -zv TARGET PORT
```

Example:

```bash
nc -zv 192.168.1.10 22
```

Options:

- `-z`: Zero-I/O mode; checks connectivity without sending application data.
- `-v`: Verbose output.

## Scan a Port Range

```bash
nc -zv 192.168.1.10 1-1000
```

## Scan Multiple Specific Ports

```bash
nc -zv 192.168.1.10 22 80 443
```

## Set a Connection Timeout

```bash
nc -zv -w 3 192.168.1.10 80
```

`-w 3` sets a timeout of three seconds for connection operations.

**Limitations:**

- Netcat is not a replacement for Nmap.
- It does not provide comprehensive service detection.
- UDP scanning is less reliable because UDP services may not respond.
- Large port ranges can take time.

For comprehensive enumeration, use Nmap.

---

# 6. Banner Grabbing & Service Enumeration

Banner grabbing involves connecting to a service and examining information it reveals.

This can help identify:

- Application names
- Service versions
- Protocol information
- Server software

## SSH Banner

```bash
nc -nv TARGET 22
```

Example output:

```text
SSH-2.0-OpenSSH_9.2
```

## FTP Banner

```bash
nc -nv TARGET 21
```

An FTP server may respond with:

```text
220 FTP Server Ready
```

## SMTP Banner

```bash
nc -nv TARGET 25
```

An SMTP server may return:

```text
220 mail.example.local ESMTP
```

## HTTP Headers

```bash
nc example.com 80
```

Enter:

```http
HEAD / HTTP/1.1
Host: example.com
Connection: close
```

Press Enter twice.

**Important:** Not all services automatically provide banners. Some require a specific protocol request before returning useful information.

---

# 7. File Transfers

Netcat can transfer files between two machines using a TCP connection.

This is useful in controlled lab environments.

## Receiving a File

On the receiving machine:

```bash
nc -lv 4444 > received.txt
```

This creates a listener and redirects incoming data into `received.txt`.

## Sending a File

On the sending machine:

```bash
nc RECEIVER_IP 4444 < file.txt
```

## Transfer a Binary File

The same approach works for binary files:

Receiver:

```bash
nc -lv 4444 > received.bin
```

Sender:

```bash
nc RECEIVER_IP 4444 < file.bin
```

**Important considerations:**

- Netcat does not provide encryption.
- Netcat does not provide authentication.
- File integrity is not automatically verified.
- Ensure the receiving process terminates after the transfer.
- Some implementations support options such as `-N` or `-q` to control connection shutdown.

For important files, verify integrity using SHA-256:

```bash
sha256sum file.bin
sha256sum received.bin
```

The hashes should match.

---

# 8. Sending and Receiving Data

Netcat can send arbitrary text through TCP or UDP connections.

## Send a Message

Listener:

```bash
nc -lv 4444
```

Client:

```bash
nc 127.0.0.1 4444
```

Type:

```text
Hello from the client!
```

The listener receives the message.

## Send Data Through UDP

Listener:

```bash
nc -ul 4444
```

Client:

```bash
nc -u 127.0.0.1 4444
```

Type:

```text
Hello through UDP!
```

UDP does not guarantee delivery, so a missing response does not necessarily mean the listener is unavailable.

## Send Command Output

You can redirect command output into Netcat:

```bash
echo "Network testing" | nc 127.0.0.1 4444
```

The listener receives the text.

---

# 9. Reverse and Bind Shell Concepts

These are common concepts encountered in penetration testing and security labs.

**Only practice these techniques in isolated environments or systems where you have explicit authorization.**

## Reverse Shell

A reverse shell is a connection initiated by the target system toward a listener controlled by the testing machine.

Conceptually:

1. The tester starts a listener.
2. The target initiates an outbound connection.
3. A shell is associated with the connection.
4. The tester interacts with the remote shell.

## Bind Shell

A bind shell works in the opposite direction.

Conceptually:

1. The target opens a listening port.
2. The tester connects to that port.
3. A shell is associated with the connection.

## Key Differences

| Feature                 | Reverse Shell          | Bind Shell             |
| ----------------------- | ---------------------- | ---------------------- |
| Listener                | Testing machine        | Target machine         |
| Connection initiated by | Target                 | Tester                 |
| Direction               | Outbound from target   | Inbound to target      |
| Firewall considerations | Outbound filtering     | Inbound filtering      |
| Common use              | Authorized lab testing | Authorized lab testing |

**Security note:** Unrestricted shell access through network listeners is dangerous. Never expose an unauthenticated shell listener to an untrusted network.

---

# 10. Useful Options

Netcat implementations differ, so not every option is available everywhere.

| Option | Description                                                      |
| ------ | ---------------------------------------------------------------- |
| `-l`   | Listen for incoming connections                                  |
| `-v`   | Verbose output                                                   |
| `-vv`  | More verbose output                                              |
| `-n`   | Disable DNS resolution                                           |
| `-u`   | Use UDP instead of TCP                                           |
| `-p`   | Specify local source/listening port, depending on implementation |
| `-s`   | Specify source address                                           |
| `-w`   | Set connection timeout                                           |
| `-z`   | Zero-I/O mode for connection testing                             |
| `-k`   | Keep listening for additional connections, where supported       |
| `-4`   | Use IPv4                                                         |
| `-6`   | Use IPv6                                                         |
| `-N`   | Shutdown network socket after EOF, where supported               |
| `-q`   | Quit after EOF and optional delay, where supported               |
| `-h`   | Display help                                                     |

Check your installed implementation:

```bash
nc -h
```

Check the binary location:

```bash
which nc
```

Check its version or implementation:

```bash
nc -h 2>&1 | head
```

### Common Implementations

| Implementation | Description                           |
| -------------- | ------------------------------------- |
| OpenBSD Netcat | Common on Linux distributions         |
| GNU Netcat     | Traditional GNU implementation        |
| Ncat           | Netcat alternative included with Nmap |

Ncat provides additional features such as SSL/TLS support, connection brokering, and proxying.

---

# 11. Common Troubleshooting

## Connection Refused

Example:

```text
nc: connect to 192.168.1.10 port 4444 failed: Connection refused
```

Possible causes:

- No service is listening on the destination port.
- The service is bound to a different interface.
- A firewall is actively rejecting the connection.

## Connection Timed Out

Example:

```text
nc: connect to 192.168.1.10 port 4444 timed out
```

Possible causes:

- Firewall silently dropping packets.
- Destination host is unreachable.
- Routing problems.
- Incorrect destination address.

## Address Already in Use

Example:

```text
nc: Address already in use
```

Possible cause:

Another process is already listening on the requested port.

Investigate using:

```bash
sudo ss -tulpn
```

## No Response

Possible causes:

- The service expects a specific protocol request.
- The connection was established but the service is waiting for input.
- The service does not provide an automatic banner.
- UDP packets or responses are being dropped.

---

# 12. Common Use Cases

| Task                   | Command                        |
| ---------------------- | ------------------------------ |
| Connect to TCP service | `nc HOST PORT`                 |
| Connect using UDP      | `nc -u HOST PORT`              |
| Start TCP listener     | `nc -lv PORT`                  |
| Start UDP listener     | `nc -ul PORT`                  |
| Check a TCP port       | `nc -zv HOST PORT`             |
| Scan a TCP range       | `nc -zv HOST 1-1000`           |
| Grab SSH banner        | `nc -nv HOST 22`               |
| Grab FTP banner        | `nc -nv HOST 21`               |
| Send a message         | `echo "Hello" \| nc HOST PORT` |
| Receive a file         | `nc -lv PORT > file.txt`       |
| Send a file            | `nc HOST PORT < file.txt`      |
| Set timeout            | `nc -w 3 HOST PORT`            |
| Disable DNS            | `nc -nv HOST PORT`             |

---

# 13. Understanding Netcat Output

Example:

```text
Connection to 192.168.1.10 22 port [tcp/ssh] succeeded!
```

This indicates that Netcat successfully established a TCP connection.

It does not necessarily mean:

- Authentication succeeded.
- The service is vulnerable.
- The service is configured securely.
- You have access to the remote system.

### Common Network Errors

| Error                       | Meaning                                     |
| --------------------------- | ------------------------------------------- |
| `Connection refused`        | Connection was actively rejected            |
| `Connection timed out`      | No successful connection within the timeout |
| `No route to host`          | Network path unavailable or unreachable     |
| `Address already in use`    | Local address/port conflict                 |
| `Name or service not known` | Hostname resolution failed                  |
| `Network is unreachable`    | No usable route to destination              |

---

# 14. Quick Reference

| Task                 | Command                        |
| -------------------- | ------------------------------ |
| Basic TCP connection | `nc HOST PORT`                 |
| UDP connection       | `nc -u HOST PORT`              |
| Listen on port       | `nc -lv 4444`                  |
| Check port           | `nc -zv HOST PORT`             |
| Scan port range      | `nc -zv HOST 1-1000`           |
| Grab banner          | `nc -nv HOST PORT`             |
| HTTP interaction     | `nc HOST 80`                   |
| Send message         | `echo "Hello" \| nc HOST PORT` |
| Receive file         | `nc -lv 4444 > file.txt`       |
| Send file            | `nc HOST 4444 < file.txt`      |
| Set timeout          | `nc -w 3 HOST PORT`            |
| IPv4 only            | `nc -4 HOST PORT`              |
| IPv6 only            | `nc -6 HOST PORT`              |
| Display help         | `nc -h`                        |

---

# 15. Additional Resources

- [OpenBSD Netcat Manual](https://man.openbsd.org/nc)
- [Nmap Ncat Documentation](https://nmap.org/ncat/)
- [Ncat User Guide](https://nmap.org/ncat/guide/)
- [Linux ss Manual](https://man7.org/linux/man-pages/man8/ss.8.html)
- [TCP RFC 9293](https://www.rfc-editor.org/rfc/rfc9293)
- [UDP RFC 768](https://www.rfc-editor.org/rfc/rfc768)

---

_Last updated: 2026-12-05_

_For educational purposes and authorized network testing._
