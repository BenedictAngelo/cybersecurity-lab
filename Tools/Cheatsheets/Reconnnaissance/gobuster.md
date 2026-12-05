# Gobuster Cheatsheet

A practical reference for **Gobuster**, a command-line tool written in Go for brute-force enumeration of directories, files, DNS subdomains, virtual hosts, and other resources.

> **Use responsibly:** Only scan systems you own or have explicit permission to test, such as authorized HTB labs.

## Table of Contents

- [1. Introduction](#1-introduction)
- [2. Installation](#2-installation)
- [3. Basic Syntax](#3-basic-syntax)
- [4. Directory and File Enumeration](#4-directory-and-file-enumeration)
- [5. DNS Subdomain Enumeration](#5-dns-subdomain-enumeration)
- [6. Virtual Host Enumeration](#6-virtual-host-enumeration)
- [7. Fuzzing Mode](#7-fuzzing-mode)
- [8. Cloud Storage Enumeration](#8-cloud-storage-enumeration)
- [9. TFTP Enumeration](#9-tftp-enumeration)
- [10. Important Options](#10-important-options)
- [11. HTTP Status Codes](#11-http-status-codes)
- [12. Wordlists](#12-wordlists)
- [13. Practical Workflows](#13-practical-workflows)
- [14. Troubleshooting](#14-troubleshooting)
- [15. Quick Reference](#15-quick-reference)
- [16. References](#16-references)

---

## 1. Introduction

Gobuster is an enumeration tool that discovers resources by testing words from a supplied wordlist against a target.

For example, when enumerating a website, Gobuster takes each word from a wordlist and attempts to access it:

```text
http://10.10.10.10/admin
http://10.10.10.10/login
http://10.10.10.10/uploads
http://10.10.10.10/config
```

It then analyzes the HTTP responses to identify potentially interesting resources.

### Gobuster modes

| Mode    | Purpose                                                |
| ------- | ------------------------------------------------------ |
| `dir`   | Enumerate directories and files on a web server        |
| `dns`   | Discover DNS subdomains                                |
| `vhost` | Discover virtual hosts on a web server                 |
| `fuzz`  | Fuzz a specified position in a URL, header, or request |
| `s3`    | Enumerate Amazon S3 buckets                            |
| `gcs`   | Enumerate Google Cloud Storage buckets                 |
| `tftp`  | Enumerate files on a TFTP server                       |

Check your installed version for the available modes:

```bash
gobuster help
gobuster version
```

---

## 2. Installation

### Debian / Ubuntu / Kali

```bash
sudo apt update
sudo apt install gobuster
```

### Nix

You can add Gobuster to your Nix package configuration:

```nix
environment.systemPackages = with pkgs; [
  gobuster
];
```

Or use a temporary shell:

```bash
nix shell nixpkgs#gobuster
```

### Verify installation

```bash
gobuster version
```

---

## 3. Basic Syntax

General command structure:

```bash
gobuster MODE -u TARGET -w WORDLIST [OPTIONS]
```

| Argument | Description                                    |
| -------- | ---------------------------------------------- |
| `MODE`   | Enumeration mode (`dir`, `dns`, `vhost`, etc.) |
| `-u`     | Target URL or address                          |
| `-w`     | Wordlist to use                                |
| `-t`     | Number of concurrent threads                   |
| `-o`     | Output file                                    |
| `-q`     | Quiet output                                   |
| `-h`     | Display help                                   |

Example:

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w /usr/share/seclists/Discovery/Web-Content/common.txt
```

The command uses the `dir` mode to test words from `common.txt` against the web server.

---

## 4. Directory and File Enumeration

The `dir` mode is one of the most commonly used Gobuster modes during web reconnaissance.

It attempts to discover hidden directories and files by appending words from a wordlist to the target URL.

### Basic directory enumeration

```bash
gobuster dir -u http://10.10.10.10/ -w wordlist.txt
```

### Search for specific file extensions

Use `-x` to specify file extensions.

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w wordlist.txt \
  -x php,html,txt
```

This tests paths such as:

```text
/admin
/admin.php
/admin.html
/admin.txt
```

Other potentially useful extensions:

```text
php,asp,aspx,jsp,html,htm,txt,bak,zip,conf
```

Choose extensions based on the technologies and behavior you have observed. Testing every extension can produce unnecessary noise.

### Enumerate a specific directory

```bash
gobuster dir \
  -u http://10.10.10.10/uploads/ \
  -w wordlist.txt
```

### Specify HTTP status codes

Use `-s` to include specific status codes:

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w wordlist.txt \
  -s 200,204,301,302,307,401,403
```

Use `-b` to exclude status codes:

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w wordlist.txt \
  -b 404
```

**Note:** Defaults and flag behavior can vary between Gobuster versions. Check `gobuster dir --help` for your installed version.

### Follow redirects

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w wordlist.txt \
  -r
```

### Useful directory enumeration options

| Option | Description                        |
| ------ | ---------------------------------- |
| `-u`   | Target URL                         |
| `-w`   | Wordlist                           |
| `-x`   | File extensions                    |
| `-s`   | Status codes to include            |
| `-b`   | Status codes to exclude            |
| `-t`   | Number of threads                  |
| `-r`   | Follow redirects                   |
| `-k`   | Skip TLS certificate verification  |
| `-o`   | Save results to a file             |
| `-a`   | Set a custom User-Agent            |
| `-H`   | Add a custom HTTP header           |
| `-c`   | Add cookies                        |
| `-U`   | HTTP basic authentication username |
| `-P`   | HTTP basic authentication password |
| `-p`   | HTTP proxy                         |
| `-e`   | Print full URLs                    |
| `-n`   | Do not print status codes          |
| `-q`   | Quiet mode                         |
| `-z`   | Do not display progress            |

---

## 5. DNS Subdomain Enumeration

The `dns` mode attempts to discover subdomains by combining words from a wordlist with a domain name.

For example, given:

```text
example.com
```

Gobuster may test:

```text
www.example.com
mail.example.com
dev.example.com
admin.example.com
test.example.com
```

### Basic DNS enumeration

```bash
gobuster dns \
  -d example.com \
  -w wordlist.txt
```

### Specify DNS resolvers

```bash
gobuster dns \
  -d example.com \
  -w wordlist.txt \
  -r 8.8.8.8
```

### Show IP addresses

```bash
gobuster dns \
  -d example.com \
  -w wordlist.txt \
  -i
```

### Enable wildcard DNS detection

```bash
gobuster dns \
  -d example.com \
  -w wordlist.txt \
  --wildcard
```

Wildcard DNS can cause false positives: a DNS server may return an answer for virtually any subdomain, even if that subdomain does not actually exist as a distinct service.

### Useful DNS options

| Option       | Description                             |
| ------------ | --------------------------------------- |
| `-d`         | Target domain                           |
| `-w`         | Wordlist                                |
| `-r`         | DNS resolver                            |
| `-i`         | Show IP addresses                       |
| `--wildcard` | Continue despite wildcard DNS detection |
| `-t`         | Number of threads                       |
| `-o`         | Save output                             |

---

## 6. Virtual Host Enumeration

The `vhost` mode discovers virtual hosts configured on a web server.

A single IP address can host multiple websites. The server determines which website to serve based on the HTTP `Host` header.

For example:

```text
10.10.10.10
    |
    +-- example.com
    +-- dev.example.com
    +-- admin.example.com
    +-- staging.example.com
```

All these names may point to the same IP address while serving different websites.

### Basic virtual host enumeration

```bash
gobuster vhost \
  -u http://example.com \
  -w wordlist.txt
```

### Enumerate using an IP address

```bash
gobuster vhost \
  -u http://10.10.10.10 \
  -w wordlist.txt
```

### Specify a domain suffix

```bash
gobuster vhost \
  -u http://10.10.10.10 \
  -w wordlist.txt \
  --domain example.com
```

### Important distinction: DNS vs VHost

| DNS Enumeration                   | VHost Enumeration                            |
| --------------------------------- | -------------------------------------------- |
| Tests DNS records                 | Tests HTTP Host headers                      |
| Discovers subdomains that resolve | Discovers names recognized by the web server |
| Uses DNS queries                  | Uses HTTP requests                           |
| `gobuster dns`                    | `gobuster vhost`                             |

A subdomain may be configured as a virtual host without having a publicly resolvable DNS record.

In a lab, you may need to add a discovered hostname to `/etc/hosts`:

```text
10.10.10.10 dev.example.com
```

Then access it through the browser:

```text
http://dev.example.com
```

---

## 7. Fuzzing Mode

The `fuzz` mode replaces a specified placeholder with words from a wordlist.

This is useful when you need to test a specific part of a request rather than simply enumerate directories.

Gobuster uses the `FUZZ` keyword as the replacement position.

### URL fuzzing

```bash
gobuster fuzz \
  -u http://10.10.10.10/FUZZ \
  -w wordlist.txt
```

This tests:

```text
http://10.10.10.10/admin
http://10.10.10.10/login
http://10.10.10.10/config
```

### Query parameter fuzzing

```bash
gobuster fuzz \
  -u "http://10.10.10.10/page.php?id=FUZZ" \
  -w wordlist.txt
```

### Header fuzzing

```bash
gobuster fuzz \
  -u http://10.10.10.10/ \
  -w wordlist.txt \
  -H "X-Forwarded-For: FUZZ"
```

Fuzzing can be useful for investigating how an application responds to different input values.

---

## 8. Cloud Storage Enumeration

Gobuster also includes modes for cloud storage bucket enumeration.

### Amazon S3

```bash
gobuster s3 \
  -w wordlist.txt
```

### Google Cloud Storage

```bash
gobuster gcs \
  -w wordlist.txt
```

These modes test candidate bucket names. A bucket's existence does not automatically mean its contents are publicly accessible.

---

## 9. TFTP Enumeration

TFTP is a simple file transfer protocol that commonly operates over UDP port 69.

Gobuster's `tftp` mode can test candidate filenames against a TFTP server.

```bash
gobuster tftp \
  -s 10.10.10.10 \
  -w wordlist.txt
```

Check the installed version's help for the exact supported options:

```bash
gobuster tftp --help
```

---

## 10. Important Options

These options are useful across multiple Gobuster modes, although not every mode supports every flag.

| Option | Description              | Example                 |
| ------ | ------------------------ | ----------------------- |
| `-u`   | Target URL               | `-u http://10.10.10.10` |
| `-w`   | Wordlist                 | `-w common.txt`         |
| `-t`   | Concurrent threads       | `-t 50`                 |
| `-o`   | Output file              | `-o results.txt`        |
| `-q`   | Quiet output             | `-q`                    |
| `-z`   | Disable progress display | `-z`                    |
| `-k`   | Skip TLS verification    | `-k`                    |
| `-r`   | Follow redirects         | `-r`                    |
| `-v`   | Verbose output           | `-v`                    |
| `-h`   | Help                     | `-h`                    |

### Threads

The `-t` option controls how many concurrent workers Gobuster uses.

```bash
gobuster dir \
  -u http://10.10.10.10 \
  -w wordlist.txt \
  -t 50
```

More threads can improve speed, but they also increase network traffic and server load.

Start with a moderate value and increase it only when appropriate.

### Output

Save results to a file:

```bash
gobuster dir \
  -u http://10.10.10.10 \
  -w wordlist.txt \
  -o gobuster-results.txt
```

This is useful for documenting findings and comparing results later.

### TLS certificate verification

```bash
gobuster dir \
  -u https://10.10.10.10 \
  -w wordlist.txt \
  -k
```

Use `-k` when testing a lab service with a self-signed or otherwise untrusted certificate. It disables certificate verification; it does not make the connection encrypted or secure by itself.

---

## 11. HTTP Status Codes

Gobuster uses HTTP response codes to help identify interesting resources.

| Status | Meaning               | Possible Interpretation                       |
| ------ | --------------------- | --------------------------------------------- |
| `200`  | OK                    | Resource exists and was successfully returned |
| `201`  | Created               | Resource was created                          |
| `204`  | No Content            | Request succeeded without a response body     |
| `301`  | Moved Permanently     | Resource redirects to another location        |
| `302`  | Found                 | Temporary redirect                            |
| `307`  | Temporary Redirect    | Redirect preserving the HTTP method           |
| `401`  | Unauthorized          | Authentication is required                    |
| `403`  | Forbidden             | Access is denied                              |
| `404`  | Not Found             | Resource was not found                        |
| `405`  | Method Not Allowed    | HTTP method is not supported                  |
| `500`  | Internal Server Error | Server encountered an error                   |

### Important: 403 does not mean the resource is useless

A response such as:

```text
/admin  (Status: 403)
```

may indicate that the resource exists but access is restricted.

It is worth investigating manually, especially if the application exposes other related paths.

### False positives

Some web servers return the same status code for nonexistent and existing paths.

For example:

```text
/random123  (Status: 200)
/admin      (Status: 200)
/login      (Status: 200)
```

This can happen when a web application returns a custom fallback page for unknown routes.

In such cases, compare:

- Response size
- Page content
- Redirect destination
- Response headers
- Behavior in a browser

Do not assume every successful response represents a real resource.

---

## 12. Wordlists

Wordlists are collections of candidate names used during enumeration.

SecLists is one of the most commonly used wordlist collections in penetration testing.

Repository:

https://github.com/danielmiessler/SecLists

### Common SecLists locations

On Debian, Ubuntu, and Kali installations using the package:

```text
/usr/share/seclists/
```

Useful directories:

| Directory                    | Contents                       |
| ---------------------------- | ------------------------------ |
| `Discovery/Web-Content/`     | Web directories and file names |
| `Discovery/DNS/`             | DNS subdomain names            |
| `Discovery/Web-Content/CMS/` | CMS-specific paths             |
| `Fuzzing/`                   | Fuzzing payloads               |
| `Passwords/`                 | Password lists                 |
| `Usernames/`                 | Username lists                 |

### Useful wordlists

| Wordlist                          | Purpose                      |
| --------------------------------- | ---------------------------- |
| `common.txt`                      | Common web paths             |
| `directory-list-2.3-small.txt`    | Smaller directory list       |
| `directory-list-2.3-medium.txt`   | Medium-sized directory list  |
| `raft-small-directories.txt`      | Directory enumeration        |
| `raft-medium-directories.txt`     | Larger directory enumeration |
| `subdomains-top1million-5000.txt` | DNS subdomain discovery      |

Actual filenames and paths can vary by SecLists version.

### Example using SecLists

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w /usr/share/seclists/Discovery/Web-Content/common.txt
```

On Nix, the package's files may live in the Nix store rather than `/usr/share`. Inspect the package output to find its actual wordlist location.

---

## 13. Practical Workflows

### Workflow 1: Basic web enumeration

Start with a small wordlist:

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w /usr/share/seclists/Discovery/Web-Content/common.txt \
  -t 30
```

Review interesting results manually.

### Workflow 2: Search for files

If the application appears to use PHP:

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w /usr/share/seclists/Discovery/Web-Content/common.txt \
  -x php,txt,html
```

### Workflow 3: Search for subdomains

```bash
gobuster dns \
  -d example.com \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt
```

### Workflow 4: Search for virtual hosts

```bash
gobuster vhost \
  -u http://10.10.10.10 \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt \
  --domain example.com
```

### Workflow 5: Save results

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w wordlist.txt \
  -o gobuster-output.txt
```

---

## 14. Troubleshooting

### Error: Connection refused

Possible causes:

- The target service is not running.
- The port is closed.
- The target IP or port is incorrect.
- A firewall is rejecting the connection.

Check the service first:

```bash
nmap -sV -p 80,443 10.10.10.10
```

### Error: Connection timeout

Possible causes:

- The target is unreachable.
- A firewall is dropping traffic.
- The service is responding slowly.
- The target is rate-limiting requests.

Verify connectivity and reduce concurrency if necessary.

### Error: TLS certificate problem

For an authorized lab using an untrusted certificate, try:

```bash
-k
```

### Too many results

Try:

- A smaller, more targeted wordlist.
- Filtering status codes.
- Checking response lengths.
- Comparing responses manually.
- Investigating whether the server uses a wildcard or fallback response.

### Gobuster is too slow

Possible improvements:

- Start with a smaller wordlist.
- Increase `-t` moderately.
- Verify that the target is responsive.
- Avoid unnecessary extensions.
- Avoid running multiple heavy scans simultaneously.

Increasing threads too much can cause timeouts, rate limiting, or inaccurate results.

---

## 15. Quick Reference

### Directory enumeration

```bash
gobuster dir -u http://TARGET/ -w WORDLIST
```

### Directory enumeration with extensions

```bash
gobuster dir -u http://TARGET/ -w WORDLIST -x php,txt,html
```

### Directory enumeration with selected status codes

```bash
gobuster dir -u http://TARGET/ -w WORDLIST -s 200,301,302,401,403
```

### DNS subdomain enumeration

```bash
gobuster dns -d DOMAIN -w WORDLIST
```

### Virtual host enumeration

```bash
gobuster vhost -u http://TARGET -w WORDLIST --domain DOMAIN
```

### URL fuzzing

```bash
gobuster fuzz -u http://TARGET/FUZZ -w WORDLIST
```

### Save output

```bash
gobuster dir -u http://TARGET/ -w WORDLIST -o results.txt
```

### Show help for a specific mode

```bash
gobuster dir --help
gobuster dns --help
gobuster vhost --help
gobuster fuzz --help
```

---

## 16. References

- [Gobuster GitHub Repository](https://github.com/OJ/gobuster)
- [Gobuster Documentation and Usage](https://github.com/OJ/gobuster#readme)
- [SecLists GitHub Repository](https://github.com/danielmiessler/SecLists)
- [HTTP Status Codes — MDN](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status)

---

**Remember:** Gobuster is an enumeration tool, not a vulnerability scanner. Finding a directory, file, subdomain, or virtual host is only the beginning. The next step is to investigate what the discovered resource actually does.
