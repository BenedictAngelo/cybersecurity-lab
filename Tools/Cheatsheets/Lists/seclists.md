# SecLists Cheatsheet

A practical reference for **SecLists**, a collection of wordlists commonly used in penetration testing, security assessments, fuzzing, and digital forensics.

SecLists provides collections of usernames, passwords, directories, files, subdomains, parameters, payloads, and other useful strings for security testing.

> **Use responsibly:** Only use SecLists against systems you own or have explicit permission to test, such as authorized HTB labs.

## Table of Contents

- [1. Introduction](#1-introduction)
- [2. Installation](#2-installation)
- [3. Directory Structure](#3-directory-structure)
- [4. Discovery](#4-discovery)
- [5. Passwords](#5-passwords)
- [6. Usernames](#6-usernames)
- [7. Fuzzing](#7-fuzzing)
- [8. Web Shells](#8-web-shells)
- [9. Payloads](#9-payloads)
- [10. Pattern Matching and File Searching](#10-pattern-matching-and-file-searching)
- [11. Using SecLists with Common Tools](#11-using-seclists-with-common-tools)
- [12. Choosing the Right Wordlist](#12-choosing-the-right-wordlist)
- [13. Working with Wordlists](#13-working-with-wordlists)
- [14. Creating Custom Wordlists](#14-creating-custom-wordlists)
- [15. Performance and Practical Considerations](#15-performance-and-practical-considerations)
- [16. Common Problems](#16-common-problems)
- [17. Quick Reference](#17-quick-reference)
- [18. References](#18-references)

---

## 1. Introduction

SecLists is an open-source collection of wordlists maintained in the [SecLists GitHub repository](https://github.com/danielmiessler/SecLists).

Wordlists are text files containing candidate values that tools use during enumeration and testing.

For example, a directory wordlist might contain:

```text
admin
login
dashboard
uploads
backup
config
```

A directory enumeration tool such as Gobuster reads each entry and tests whether the corresponding resource exists.

Similarly, a DNS wordlist might contain:

```text
www
mail
dev
admin
staging
vpn
```

A DNS enumeration tool combines these entries with a domain:

```text
www.example.com
mail.example.com
dev.example.com
admin.example.com
```

### What is SecLists used for?

| Category      | Purpose                                             |
| ------------- | --------------------------------------------------- |
| Discovery     | Discover directories, files, and subdomains         |
| Passwords     | Password auditing and authorized password testing   |
| Usernames     | Username enumeration and account auditing           |
| Fuzzing       | Test application inputs and parameters              |
| Web Shells    | Reference names and resources related to web shells |
| Payloads      | Security testing inputs for different technologies  |
| Miscellaneous | Additional specialized wordlists                    |

### SecLists is not a security tool

SecLists does not perform scanning, exploitation, or authentication by itself.

It supplies the candidate data used by tools such as:

- Gobuster
- ffuf
- Dirsearch
- Feroxbuster
- Hydra
- Burp Suite
- Nmap
- wfuzz

Think of SecLists as the collection of ingredients and the enumeration tool as the machine that uses them.

---

## 2. Installation

### Debian / Ubuntu / Kali

On distributions that provide the package:

```bash
sudo apt update
sudo apt install seclists
```

The common installation location is:

```text
/usr/share/seclists/
```

Inspect the installed package:

```bash
dpkg -L seclists | head -n 30
```

List the main directories:

```bash
ls -lah /usr/share/seclists/
```

### Nix

You can add SecLists to your Nix package configuration:

```nix
environment.systemPackages = with pkgs; [
  seclists
];
```

Or open a temporary shell:

```bash
nix shell nixpkgs#seclists
```

To inspect the package output:

```bash
nix build nixpkgs#seclists --no-link --print-out-paths
```

The returned Nix store path contains the package files. Depending on the package layout, inspect its `share/seclists` directory.

### Clone directly from GitHub

If you prefer keeping a local Git checkout:

```bash
git clone --depth 1 https://github.com/danielmiessler/SecLists.git
```

This creates:

```text
SecLists/
```

Update it later:

```bash
cd SecLists
git pull
```

**Note:** SecLists is a large collection. Cloning the repository can consume considerable disk space.

### Verify installation

```bash
find /usr/share/seclists -type f | head
```

For a custom installation:

```bash
find ~/SecLists -type f | head
```

---

## 3. Directory Structure

The main SecLists directory is organized into categories.

```text
SecLists/
├── Discovery/
│   ├── DNS/
│   ├── Web-Content/
│   ├── Infrastructure/
│   └── ...
├── Fuzzing/
├── Passwords/
├── Usernames/
├── Web-Shells/
├── Pattern-Matching/
└── Miscellaneous/
```

The exact directory names and contents may change between repository versions.

### Main categories

| Directory           | Purpose                                                                |
| ------------------- | ---------------------------------------------------------------------- |
| `Discovery/`        | Wordlists for discovering web resources, DNS names, and infrastructure |
| `Fuzzing/`          | Inputs for fuzzing applications and protocols                          |
| `Passwords/`        | Password collections for authorized auditing                           |
| `Usernames/`        | Username collections                                                   |
| `Web-Shells/`       | Web shell-related reference files                                      |
| `Pattern-Matching/` | Patterns useful for identifying technologies and content               |
| `Miscellaneous/`    | Other specialized collections                                          |

Explore the installed collection:

```bash
ls /usr/share/seclists/
```

Find all directories:

```bash
find /usr/share/seclists -type d
```

Find all text files:

```bash
find /usr/share/seclists -type f -name "*.txt"
```

---

## 4. Discovery

The `Discovery/` directory is one of the most useful categories for web and network reconnaissance.

It contains wordlists designed to discover resources that may not be directly linked from a website.

### 4.1 Web-Content

Location:

```text
Discovery/Web-Content/
```

Contains candidate names for:

- Web directories.
- Hidden files.
- Backup files.
- Configuration files.
- Administrative endpoints.
- Application-specific paths.
- CMS resources.

Useful wordlists include:

| Wordlist                        | General purpose               |
| ------------------------------- | ----------------------------- |
| `common.txt`                    | Common web paths              |
| `directory-list-2.3-small.txt`  | Smaller directory enumeration |
| `directory-list-2.3-medium.txt` | Broader directory enumeration |
| `directory-list-2.3-big.txt`    | Larger directory enumeration  |
| `raft-small-directories.txt`    | Directory discovery           |
| `raft-medium-directories.txt`   | Larger directory discovery    |
| `raft-large-directories.txt`    | Extensive directory discovery |
| `raft-small-files.txt`          | File discovery                |
| `raft-medium-files.txt`         | Broader file discovery        |
| `raft-large-files.txt`          | Extensive file discovery      |

Exact availability can vary by SecLists version.

#### Gobuster example

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w /usr/share/seclists/Discovery/Web-Content/common.txt
```

#### ffuf example

```bash
ffuf \
  -u http://10.10.10.10/FUZZ \
  -w /usr/share/seclists/Discovery/Web-Content/common.txt
```

#### Search for backup files

A wordlist containing backup-related filenames can help identify exposed resources:

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w /usr/share/seclists/Discovery/Web-Content/common.txt \
  -x bak,old,backup,zip,txt
```

The wordlist and extensions serve different purposes: the wordlist provides candidate base names, while `-x` adds extensions to those names.

### 4.2 DNS

Location:

```text
Discovery/DNS/
```

Contains candidate subdomain names.

Examples:

```text
www
mail
dev
admin
vpn
staging
test
```

Useful wordlists include:

- `subdomains-top1million-5000.txt`
- `subdomains-top1million-20000.txt`
- `subdomains-top1million-110000.txt`
- `fierce-hostlist.txt`

#### Gobuster DNS example

```bash
gobuster dns \
  -d example.com \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt
```

#### ffuf DNS-style virtual host testing

For HTTP virtual host discovery, you can use:

```bash
ffuf \
  -u http://10.10.10.10/ \
  -H "Host: FUZZ.example.com" \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt
```

Remember that DNS enumeration and virtual host enumeration are different:

- DNS enumeration tests whether names resolve through DNS.
- Virtual host enumeration tests how a web server responds to different HTTP Host headers.

### 4.3 Web-Content subdirectories

The Web-Content collection contains specialized wordlists.

Explore them:

```bash
find /usr/share/seclists/Discovery/Web-Content \
  -maxdepth 2 -type d
```

Some useful areas include:

| Directory or collection | Purpose                                          |
| ----------------------- | ------------------------------------------------ |
| `CMS/`                  | CMS-specific discovery                           |
| `Apache.fuzz.txt`       | Apache-related fuzzing candidates                |
| `Common-DB-Backups.txt` | Database backup filename candidates              |
| `RobotsDisallowed/`     | Paths commonly found in robots.txt files         |
| `api/`                  | API-related endpoint candidates, where available |

Use specialized lists when reconnaissance suggests a particular technology or application.

---

## 5. Passwords

Location:

```text
Passwords/
```

This directory contains password-related wordlists used in password auditing and authorized authentication testing.

Common collections include:

- Common passwords.
- Frequently used passwords.
- Default credentials.
- Passwords grouped by source or format.
- Specialized password lists.

### Common password collections

Depending on the SecLists version, you may find files such as:

```text
Passwords/Common-Credentials/
Passwords/Default-Credentials/
Passwords/Common/
```

Explore the available directories:

```bash
find /usr/share/seclists/Passwords -maxdepth 2 -type d
```

### Common password list

One well-known file is:

```text
Passwords/Common-Credentials/10-million-password-list-top-1000000.txt
```

Use it only in a controlled, authorized password-auditing exercise.

### Hydra example

The following illustrates a controlled lab workflow:

```bash
hydra -l testuser \
  -P /usr/share/seclists/Passwords/Common-Credentials/10-million-password-list-top-1000.txt \
  10.10.10.10 ssh
```

The exact filename should be verified on your installation. Hydra syntax and service-specific options also vary.

**Important:** Password auditing can generate significant traffic and trigger account lockouts. Follow the rules and rate limits of your lab or assessment.

### Default credentials

Default credential lists can be useful when auditing devices and applications that may have been deployed without changing their initial credentials.

Never assume that a listed username/password pair is valid for a particular system.

---

## 6. Usernames

Location:

```text
Usernames/
```

Username lists are used to test or audit account naming conventions.

They may contain:

- Common usernames.
- Administrator account names.
- Names based on first and last names.
- Role-based account names.
- Service account names.
- Usernames collected from public sources.

### Explore username wordlists

```bash
find /usr/share/seclists/Usernames -type f
```

### Example username list

```text
admin
administrator
root
user
guest
test
support
developer
```

### Hydra example

For an authorized lab, a username list can be supplied using `-L`:

```bash
hydra -L usernames.txt \
  -p 'LabPassword123!' \
  10.10.10.10 ssh
```

Difference between Hydra options:

| Option | Meaning           |
| ------ | ----------------- |
| `-l`   | One username      |
| `-L`   | Username wordlist |
| `-p`   | One password      |
| `-P`   | Password wordlist |

Username enumeration is useful during security assessments, but avoid testing real accounts without explicit authorization.

---

## 7. Fuzzing

Location:

```text
Fuzzing/
```

Fuzzing wordlists contain candidate inputs used to test how an application handles different values.

Unlike directory enumeration, fuzzing can target many different parts of an application:

- URL paths.
- Query parameters.
- HTTP headers.
- Input fields.
- File extensions.
- Application identifiers.
- Different data formats.

### 7.1 Parameter fuzzing

Suppose an application uses:

```text
http://10.10.10.10/index.php?FUZZ=value
```

You can test possible parameter names with ffuf:

```bash
ffuf \
  -u "http://10.10.10.10/index.php?FUZZ=test" \
  -w /usr/share/seclists/Discovery/Web-Content/burp-parameter-names.txt
```

This tests possible parameter names such as:

```text
id
page
file
user
search
debug
```

The actual filename should be checked against your installed SecLists version.

### 7.2 HTTP header fuzzing

An application may behave differently depending on the request headers it receives.

Example:

```bash
ffuf \
  -u http://10.10.10.10/ \
  -H "FUZZ: test" \
  -w header-names.txt
```

### 7.3 File extension fuzzing

```bash
ffuf \
  -u http://10.10.10.10/index.FUZZ \
  -w extensions.txt
```

This tests candidate extensions against a known path.

### 7.4 Specialized fuzzing wordlists

Explore:

```bash
find /usr/share/seclists/Fuzzing -type f
```

The contents are organized by use case and may include inputs for different protocols, file formats, and application behaviors.

---

## 8. Web Shells

Location:

```text
Web-Shells/
```

This collection contains web shell-related resources and examples.

Web shells are scripts that provide remote interaction with a server through a web-accessible interface. They are commonly associated with compromised web servers.

In authorized security training, this category may be useful for:

- Recognizing suspicious web-accessible files.
- Understanding web shell indicators.
- Studying server-side scripting.
- Investigating compromised web directories.
- Building defensive detection knowledge.

**Security note:** Treat these files as potentially dangerous. Do not upload or execute them on systems outside a controlled lab. For defensive work, focus on identifying, analyzing, and safely handling suspicious scripts.

---

## 9. Payloads

Some SecLists collections contain payloads for testing how applications handle potentially unsafe input.

These are useful for authorized application security testing.

Depending on the repository version, specialized payload collections may cover areas such as:

- SQL injection.
- Cross-site scripting (XSS).
- Local file inclusion (LFI).
- Remote file inclusion (RFI).
- Server-side template injection.
- XML and input parsing.
- Command injection.
- Path traversal.

### Explore payload collections

```bash
find /usr/share/seclists -type f | grep -Ei 'payload|injection|traversal|xss'
```

### Example: inspect a wordlist

```bash
head -n 20 /usr/share/seclists/Fuzzing/special-chars.txt
```

The exact file path may differ by version.

### Important distinction

A payload is an input used to test an application. It is not automatically an exploit.

The result depends on:

- How the application processes the input.
- Server-side validation.
- Framework behavior.
- Database behavior.
- Security controls.
- Context in which the input is used.

Use payload collections as testing material, not as proof that a vulnerability exists.

---

## 10. Pattern Matching and File Searching

Location:

```text
Pattern-Matching/
```

Pattern-matching resources can help identify interesting content or recognize known patterns in files and application responses.

Explore the collection:

```bash
find /usr/share/seclists/Pattern-Matching -type f
```

### Search for a specific term in SecLists

```bash
grep -Rni "admin" /usr/share/seclists/
```

Options:

| Option | Meaning                          |
| ------ | -------------------------------- |
| `-R`   | Search recursively               |
| `-n`   | Display line numbers             |
| `-i`   | Ignore case                      |
| `-l`   | Display filenames only           |
| `-E`   | Use extended regular expressions |

Example:

```bash
grep -Ril "password" /usr/share/seclists/
```

This searches filenames' contents recursively and prints matching filenames.

---

## 11. Using SecLists with Common Tools

SecLists becomes especially useful when paired with enumeration and testing tools.

### 11.1 Gobuster

Directory enumeration:

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w /usr/share/seclists/Discovery/Web-Content/common.txt
```

DNS enumeration:

```bash
gobuster dns \
  -d example.com \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt
```

Virtual host enumeration:

```bash
gobuster vhost \
  -u http://10.10.10.10 \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt \
  --domain example.com
```

### 11.2 ffuf

Directory discovery:

```bash
ffuf \
  -u http://10.10.10.10/FUZZ \
  -w /usr/share/seclists/Discovery/Web-Content/common.txt
```

Parameter discovery:

```bash
ffuf \
  -u "http://10.10.10.10/index.php?FUZZ=test" \
  -w /usr/share/seclists/Discovery/Web-Content/burp-parameter-names.txt
```

Virtual host discovery:

```bash
ffuf \
  -u http://10.10.10.10/ \
  -H "Host: FUZZ.example.com" \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt
```

### 11.3 Feroxbuster

```bash
feroxbuster \
  -u http://10.10.10.10 \
  -w /usr/share/seclists/Discovery/Web-Content/common.txt
```

### 11.4 Hydra

Username and password auditing in an authorized lab:

```bash
hydra -L usernames.txt -P passwords.txt 10.10.10.10 ssh
```

### 11.5 Burp Suite

SecLists can be imported into Burp Suite Intruder as a payload list.

General process:

1. Capture a request in Burp Proxy.
2. Send it to Intruder.
3. Mark the input position.
4. Select a suitable attack type.
5. Load a wordlist from SecLists.
6. Review response differences.

For example, a directory or parameter list may be used to test an application endpoint.

---

## 12. Choosing the Right Wordlist

The largest wordlist is not always the best choice.

A smaller, relevant list often produces better results faster.

### Recommended selection

| Objective                        | Suggested category                        |
| -------------------------------- | ----------------------------------------- |
| Find website directories         | `Discovery/Web-Content/`                  |
| Find website files               | `Discovery/Web-Content/`                  |
| Discover subdomains              | `Discovery/DNS/`                          |
| Discover virtual hosts           | `Discovery/DNS/`                          |
| Find API parameters              | Web-Content parameter lists or `Fuzzing/` |
| Audit usernames                  | `Usernames/`                              |
| Audit passwords                  | `Passwords/`                              |
| Test input handling              | `Fuzzing/`                                |
| Investigate web shell indicators | `Web-Shells/`                             |
| Search for content patterns      | `Pattern-Matching/`                       |

### Small vs medium vs large lists

| Size   | Advantages                            | Disadvantages                           |
| ------ | ------------------------------------- | --------------------------------------- |
| Small  | Fast, less network traffic            | May miss uncommon resources             |
| Medium | Good balance                          | Takes longer                            |
| Large  | More comprehensive candidate coverage | More traffic, time, and false positives |

### A practical approach

For web enumeration:

1. Start with a small common wordlist.
2. Inspect the discovered resources.
3. Identify the technology or framework.
4. Select a more specialized wordlist.
5. Expand to a larger list if necessary.
6. Investigate interesting results manually.

This is generally more efficient than immediately running the largest available list.

---

## 13. Working with Wordlists

Linux command-line utilities make it easy to inspect, filter, and manipulate wordlists.

### Display the first entries

```bash
head wordlist.txt
```

### Display the last entries

```bash
tail wordlist.txt
```

### Display a specific number of lines

```bash
head -n 50 wordlist.txt
```

### Count lines

```bash
wc -l wordlist.txt
```

### Count words and bytes

```bash
wc wordlist.txt
```

### Search for a specific entry

```bash
grep "admin" wordlist.txt
```

Case-insensitive search:

```bash
grep -i "admin" wordlist.txt
```

### Remove duplicate entries

```bash
sort -u wordlist.txt
```

Save the result:

```bash
sort -u wordlist.txt -o cleaned.txt
```

### Sort alphabetically

```bash
sort wordlist.txt
```

### Display unique entries

```bash
sort -u wordlist.txt
```

### Count unique entries

```bash
sort -u wordlist.txt | wc -l
```

### Filter entries by length

Using `awk`:

```bash
awk 'length($0) >= 4 && length($0) <= 12' wordlist.txt
```

This displays entries between 4 and 12 characters long.

### Search for file extensions

```bash
grep -Ei '\.(php|html|txt|bak)$' wordlist.txt
```

### Check file type

```bash
file wordlist.txt
```

### Check encoding

```bash
file -i wordlist.txt
```

### View large wordlists safely

```bash
less wordlist.txt
```

Press `q` to exit.

---

## 14. Creating Custom Wordlists

Sometimes a generic wordlist is insufficient.

A custom wordlist can be created using information gathered during an authorized assessment.

For example, suppose a lab application contains references to:

```text
Project: Atlas
Department: Finance
Application: Portal
Environment: Development
```

These observations may help construct a targeted list of candidate resource names.

### Create a wordlist manually

```bash
cat > custom.txt << 'EOF'
atlas
finance
portal
development
backup
admin
EOF
```

### Add entries

```bash
echo "staging" >> custom.txt
```

### Combine multiple wordlists

```bash
cat list1.txt list2.txt > combined.txt
```

### Remove duplicates

```bash
sort -u combined.txt -o combined.txt
```

### Count entries

```bash
wc -l combined.txt
```

### Generate combinations

The `crunch` tool can generate combinations based on specified character sets and lengths.

Example:

```bash
crunch 3 4 abc123
```

This generates combinations between 3 and 4 characters using the specified character set.

Be aware that the number of possible combinations grows rapidly with length and character-set size.

Use generated lists carefully to avoid unnecessary resource consumption.

---

## 15. Performance and Practical Considerations

Wordlist selection directly affects enumeration performance.

### Factors that influence scan duration

- Number of entries.
- Number of concurrent threads.
- Network latency.
- Server response time.
- Rate limiting.
- DNS resolution speed.
- Application behavior.

### Estimate wordlist size

```bash
wc -l wordlist.txt
```

For example:

```text
10000 wordlist.txt
```

This indicates 10,000 lines to process, although blank lines and duplicate entries may affect the actual number of useful candidates.

### Avoid unnecessary large wordlists

A large wordlist can:

- Generate excessive HTTP requests.
- Trigger rate limiting.
- Cause account lockouts during authentication testing.
- Increase false positives.
- Make results harder to analyze.
- Consume time and network resources.

### Preserve useful results

Save enumeration output:

```bash
gobuster dir \
  -u http://10.10.10.10/ \
  -w wordlist.txt \
  -o gobuster-results.txt
```

Keep track of:

- Which wordlist was used.
- Which target was tested.
- Which tool and options were used.
- When the test was performed.
- Which results were manually verified.

This makes your findings reproducible.

---

## 16. Common Problems

### File not found

Example:

```text
Error: open wordlist.txt: no such file or directory
```

Possible causes:

- Incorrect path.
- Typographical error.
- SecLists is not installed.
- The wordlist filename differs between versions.

Locate the file:

```bash
find /usr/share/seclists -type f -name "common.txt"
```

### Permission denied

Example:

```text
Permission denied
```

Check permissions:

```bash
ls -l wordlist.txt
```

Check whether the file is readable:

```bash
test -r wordlist.txt && echo "Readable" || echo "Not readable"
```

### Incorrect wordlist format

Some tools expect one candidate per line.

Inspect the file:

```bash
head -n 20 wordlist.txt
```

Check line endings and file type:

```bash
file wordlist.txt
```

### Too many results

Possible causes:

- Generic fallback responses.
- Wildcard DNS.
- Incorrect status-code filtering.
- A wordlist that is too broad.
- Duplicate entries.

Try a smaller list and compare response sizes and content.

### Wordlist is too large

Inspect its size:

```bash
du -h wordlist.txt
```

Count entries:

```bash
wc -l wordlist.txt
```

Consider using a smaller, more relevant collection.

---

## 17. Quick Reference

### Installation

```bash
sudo apt install seclists
```

### Main installation directory

```text
/usr/share/seclists/
```

### List main categories

```bash
ls /usr/share/seclists/
```

### Find all text files

```bash
find /usr/share/seclists -type f -name "*.txt"
```

### Find a specific wordlist

```bash
find /usr/share/seclists -type f -name "common.txt"
```

### Search inside SecLists

```bash
grep -Rni "admin" /usr/share/seclists/
```

### Count wordlist entries

```bash
wc -l wordlist.txt
```

### View the first entries

```bash
head -n 20 wordlist.txt
```

### Remove duplicates

```bash
sort -u wordlist.txt -o cleaned.txt
```

### Directory enumeration

```bash
gobuster dir -u http://TARGET/ -w /usr/share/seclists/Discovery/Web-Content/common.txt
```

### DNS enumeration

```bash
gobuster dns -d DOMAIN -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt
```

### URL fuzzing

```bash
ffuf -u http://TARGET/FUZZ -w /usr/share/seclists/Discovery/Web-Content/common.txt
```

---

## 18. References

- [SecLists GitHub Repository](https://github.com/danielmiessler/SecLists)
- [SecLists README](https://github.com/danielmiessler/SecLists#readme)
- [Gobuster GitHub Repository](https://github.com/OJ/gobuster)
- [ffuf GitHub Repository](https://github.com/ffuf/ffuf)
- [Feroxbuster GitHub Repository](https://github.com/epi052/feroxbuster)
- [Hydra GitHub Repository](https://github.com/vanhauser-thc/thc-hydra)
- [GNU Coreutils Documentation](https://www.gnu.org/software/coreutils/manual/coreutils.html)

---

**Remember:** SecLists is only as useful as your ability to choose the right wordlist. Effective enumeration is not about throwing millions of words at a target. It is about using reconnaissance, application behavior, and technical clues to narrow down what is worth testing.
