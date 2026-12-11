# PowerShell Cheatsheet & Notes

A comprehensive reference for **PowerShell**, covering command-line operations, Windows administration, scripting, automation, networking, and cybersecurity workflows.

> **Purpose:** A practical Windows command-line and scripting reference for system administration, automation, and authorized security testing.

---

## Table of Contents

1. [Introduction to PowerShell](#1-introduction-to-powershell)
2. [Understanding PowerShell](#2-understanding-powershell)
3. [PowerShell Syntax and Command Structure](#3-powershell-syntax-and-command-structure)
4. [Navigation and Directories](#4-navigation-and-directories)
5. [File and Directory Operations](#5-file-and-directory-operations)
6. [Viewing and Reading Files](#6-viewing-and-reading-files)
7. [Pipelines and Object Processing](#7-pipelines-and-object-processing)
8. [Searching and Filtering](#8-searching-and-filtering)
9. [Variables and Data Types](#9-variables-and-data-types)
10. [Strings and Formatting](#10-strings-and-formatting)
11. [Arrays and Collections](#11-arrays-and-collections)
12. [Hash Tables](#12-hash-tables)
13. [Conditional Statements](#13-conditional-statements)
14. [Loops](#14-loops)
15. [Functions](#15-functions)
16. [Input and Output](#16-input-and-output)
17. [Error Handling](#17-error-handling)
18. [Processes and Services](#18-processes-and-services)
19. [Users, Groups, and Permissions](#19-users-groups-and-permissions)
20. [Windows System Administration](#20-windows-system-administration)
21. [Networking Commands](#21-networking-commands)
22. [Registry Management](#22-registry-management)
23. [PowerShell Scripting](#23-powershell-scripting)
24. [Modules and Execution Policy](#24-modules-and-execution-policy)
25. [Remote Administration](#25-remote-administration)
26. [Active Directory](#26-active-directory)
27. [Cybersecurity and Pentesting Applications](#27-cybersecurity-and-pentesting-applications)
28. [Useful PowerShell Shortcuts](#28-useful-powershell-shortcuts)
29. [Debugging and Script Safety](#29-debugging-and-script-safety)
30. [Practical Script Examples](#30-practical-script-examples)
31. [Quick Reference](#31-quick-reference)
32. [Useful Resources](#32-useful-resources)

---

# 1. Introduction to PowerShell

## What is PowerShell?

PowerShell is a command-line shell and scripting language developed by Microsoft.

It is designed for:

- Windows system administration.
- Automation.
- Configuration management.
- Process and service management.
- Network administration.
- File and registry management.
- Remote system administration.
- Security analysis and enumeration.

PowerShell is built on .NET and can interact with Windows APIs, .NET classes, and many system-management interfaces.

## PowerShell versions

There are two major PowerShell generations.

| Version                | Description                                                |
| ---------------------- | ---------------------------------------------------------- |
| Windows PowerShell 5.1 | Windows-only implementation based on .NET Framework        |
| PowerShell 7+          | Modern, cross-platform implementation based on modern .NET |

PowerShell 7 is available on Windows, Linux, and macOS.

### Launch PowerShell

Windows PowerShell:

```powershell
powershell.exe
```

PowerShell 7:

```powershell
pwsh
```

Check version:

```powershell
$PSVersionTable
```

Display only the version:

```powershell
$PSVersionTable.PSVersion
```

Check the current edition:

```powershell
$PSVersionTable.PSEdition
```

Common editions:

- `Desktop`: Windows PowerShell based on .NET Framework.
- `Core`: Modern PowerShell based on .NET.

## PowerShell vs CMD vs Bash

| Feature                | PowerShell                 | CMD               | Bash                   |
| ---------------------- | -------------------------- | ----------------- | ---------------------- |
| Primary environment    | Windows and cross-platform | Windows           | Unix-like systems      |
| Scripting              | PowerShell language        | Batch language    | Bash language          |
| Pipeline               | Objects                    | Text              | Text                   |
| .NET integration       | Native                     | Limited           | External tooling       |
| Windows administration | Extensive                  | Basic to moderate | Depends on environment |
| Linux support          | Yes, PowerShell 7+         | No native support | Native                 |

---

# 2. Understanding PowerShell

## The PowerShell prompt

A typical PowerShell prompt:

```text
PS C:\Users\User>
```

Components:

| Component       | Meaning                   |
| --------------- | ------------------------- |
| `PS`            | PowerShell session        |
| `C:\Users\User` | Current working directory |
| `>`             | Input prompt              |

## Cmdlets

PowerShell commands are commonly called **cmdlets**.

They follow a standardized naming convention:

```powershell
Verb-Noun
```

Examples:

```powershell
Get-Process
Get-Service
Get-ChildItem
Set-Location
New-Item
Remove-Item
```

Common verbs:

| Verb      | Purpose              |
| --------- | -------------------- |
| `Get`     | Retrieve information |
| `Set`     | Modify something     |
| `New`     | Create something     |
| `Remove`  | Delete something     |
| `Start`   | Start an operation   |
| `Stop`    | Stop an operation    |
| `Restart` | Restart something    |
| `Enable`  | Enable a feature     |
| `Disable` | Disable a feature    |
| `Test`    | Test a condition     |
| `Find`    | Search for something |

## Discover commands

List available commands:

```powershell
Get-Command
```

Find commands containing a keyword:

```powershell
Get-Command *process*
```

Find commands with a specific verb:

```powershell
Get-Command -Verb Get
```

Find commands with a specific noun:

```powershell
Get-Command -Noun Service
```

Check whether a command exists:

```powershell
Get-Command Get-Process
```

## Get help

Display command help:

```powershell
Get-Help Get-Process
```

Detailed help:

```powershell
Get-Help Get-Process -Detailed
```

Full help:

```powershell
Get-Help Get-Process -Full
```

Examples:

```powershell
Get-Help Get-Process -Examples
```

Online documentation:

```powershell
Get-Help Get-Process -Online
```

Update local help:

```powershell
Update-Help
```

Some systems require elevated permissions to update help.

## Aliases

PowerShell provides aliases for many commands.

Examples:

| Alias  | Cmdlet          |
| ------ | --------------- |
| `ls`   | `Get-ChildItem` |
| `dir`  | `Get-ChildItem` |
| `cd`   | `Set-Location`  |
| `pwd`  | `Get-Location`  |
| `cat`  | `Get-Content`   |
| `type` | `Get-Content`   |
| `cp`   | `Copy-Item`     |
| `mv`   | `Move-Item`     |
| `rm`   | `Remove-Item`   |
| `ps`   | `Get-Process`   |
| `kill` | `Stop-Process`  |
| `echo` | `Write-Output`  |

Display aliases:

```powershell
Get-Alias
```

Find the command behind an alias:

```powershell
Get-Alias ls
```

Create an alias:

```powershell
Set-Alias ll Get-ChildItem
```

Remove an alias:

```powershell
Remove-Item Alias:ll
```

**Note:** Aliases are convenient interactively, but use full cmdlet names in scripts for readability and maintainability.

---

# 3. PowerShell Syntax and Command Structure

## Basic syntax

```powershell
Verb-Noun [-Parameter] [Value]
```

Example:

```powershell
Get-ChildItem -Path C:\Users
```

Components:

| Component       | Meaning         |
| --------------- | --------------- |
| `Get-ChildItem` | Cmdlet          |
| `-Path`         | Parameter       |
| `C:\Users`      | Parameter value |

## Parameters

Named parameter:

```powershell
Get-Process -Name notepad
```

Multiple parameters:

```powershell
Get-ChildItem -Path C:\Users -Force
```

Parameter names can often be abbreviated when unambiguous:

```powershell
Get-ChildItem -Path C:\Users
```

For scripts, prefer full parameter names.

## Multiple commands

Use a semicolon:

```powershell
Get-Date; Get-Location; Get-Process
```

## Command chaining

PowerShell 7+ supports `&&` and `||`:

```powershell
Get-Process notepad && Write-Output "Command succeeded"
```

```powershell
Get-Process nonexistent || Write-Output "Command failed"
```

These operators use the previous command's success status.

For Windows PowerShell 5.1, use conditional statements instead.

---

# 4. Navigation and Directories

## Current directory

```powershell
Get-Location
```

Alias:

```powershell
pwd
```

## Change directory

```powershell
Set-Location C:\Windows
```

Alias:

```powershell
cd C:\Windows
```

Go to the home directory:

```powershell
Set-Location $HOME
```

Go one directory up:

```powershell
Set-Location ..
```

Go to the root of the current drive:

```powershell
Set-Location \
```

Return to the previous location:

```powershell
Pop-Location
```

## Push and pop locations

Save the current directory:

```powershell
Push-Location
```

Change directory:

```powershell
Set-Location C:\Windows
```

Return to the saved location:

```powershell
Pop-Location
```

## List directory contents

```powershell
Get-ChildItem
```

Show hidden and system items:

```powershell
Get-ChildItem -Force
```

List files recursively:

```powershell
Get-ChildItem -Recurse
```

List directories only:

```powershell
Get-ChildItem -Directory
```

List files only:

```powershell
Get-ChildItem -File
```

Filter by extension:

```powershell
Get-ChildItem -Filter *.txt
```

List files recursively:

```powershell
Get-ChildItem -Path C:\Users -File -Recurse
```

---

# 5. File and Directory Operations

PowerShell provides cmdlets for creating, copying, moving, and deleting filesystem objects.

## Create files

Create an empty file:

```powershell
New-Item -Path file.txt -ItemType File
```

Create a directory:

```powershell
New-Item -Path project -ItemType Directory
```

Create nested directories:

```powershell
New-Item -Path project\src\include -ItemType Directory -Force
```

## Copy files

```powershell
Copy-Item file.txt backup.txt
```

Copy into a directory:

```powershell
Copy-Item file.txt C:\Backup\
```

Copy directories recursively:

```powershell
Copy-Item project C:\Backup\ -Recurse
```

## Move files

```powershell
Move-Item file.txt C:\Backup\
```

Rename files:

```powershell
Rename-Item old.txt new.txt
```

## Delete files

```powershell
Remove-Item file.txt
```

Delete directories recursively:

```powershell
Remove-Item directory -Recurse
```

Force deletion:

```powershell
Remove-Item file.txt -Force
```

Recursive forced deletion:

```powershell
Remove-Item directory -Recurse -Force
```

> **Warning:** `Remove-Item -Recurse -Force` can delete large amounts of data. Always inspect the path before executing destructive commands.

## Test whether a path exists

```powershell
Test-Path C:\Windows
```

Check whether a file exists:

```powershell
Test-Path file.txt -PathType Leaf
```

Check whether a directory exists:

```powershell
Test-Path project -PathType Container
```

## Find files

Find a file by name:

```powershell
Get-ChildItem -Path C:\Users -Filter secret.txt -Recurse -ErrorAction SilentlyContinue
```

Find files by extension:

```powershell
Get-ChildItem -Path C:\Users -Filter *.conf -File -Recurse -ErrorAction SilentlyContinue
```

Find directories:

```powershell
Get-ChildItem -Path C:\ -Directory -Recurse -ErrorAction SilentlyContinue
```

Find files larger than 100 MB:

```powershell
Get-ChildItem C:\ -File -Recurse -ErrorAction SilentlyContinue |
    Where-Object { $_.Length -gt 100MB }
```

Find files modified within the last day:

```powershell
Get-ChildItem C:\Users -File -Recurse -ErrorAction SilentlyContinue |
    Where-Object { $_.LastWriteTime -gt (Get-Date).AddDays(-1) }
```

---

# 6. Viewing and Reading Files

## Get-Content

Display file contents:

```powershell
Get-Content file.txt
```

Display the first 10 lines:

```powershell
Get-Content file.txt -TotalCount 10
```

Read the last 10 lines:

```powershell
Get-Content file.txt -Tail 10
```

Monitor a file:

```powershell
Get-Content log.txt -Wait
```

Read a file as one string:

```powershell
Get-Content file.txt -Raw
```

## Select-Object

Display the first 10 objects:

```powershell
Get-Content file.txt | Select-Object -First 10
```

Display the last 10:

```powershell
Get-Content file.txt | Select-Object -Last 10
```

Skip the first five:

```powershell
Get-Content file.txt | Select-Object -Skip 5
```

## Measure-Object

Count lines:

```powershell
(Get-Content file.txt).Count
```

Count characters:

```powershell
(Get-Content file.txt -Raw).Length
```

Measure numeric values:

```powershell
1, 2, 3, 4, 5 | Measure-Object -Sum -Average -Maximum -Minimum
```

---

# 7. Pipelines and Object Processing

This is one of the most important concepts in PowerShell.

## Understanding the pipeline

PowerShell uses the pipeline operator:

```powershell
|
```

Unlike traditional Unix shells, which generally pass text through pipelines, PowerShell passes objects.

For example:

```powershell
Get-Process
```

Returns process objects containing properties such as:

- `Name`
- `Id`
- `CPU`
- `WorkingSet`
- `StartTime`

You can pass those objects to another cmdlet:

```powershell
Get-Process | Where-Object { $_.CPU -gt 10 }
```

Here, `$_` represents the current pipeline object.

## Get-Member

Inspect an object's available properties and methods:

```powershell
Get-Process | Get-Member
```

Display process names:

```powershell
Get-Process | Select-Object Name
```

Display multiple properties:

```powershell
Get-Process | Select-Object Name, Id, CPU
```

## Where-Object

Filter objects based on conditions.

Find processes named notepad:

```powershell
Get-Process | Where-Object { $_.Name -eq "notepad" }
```

Find processes using more than 100 MB of memory:

```powershell
Get-Process |
    Where-Object { $_.WorkingSet64 -gt 100MB }
```

## Select-Object

Select specific properties:

```powershell
Get-Process | Select-Object Name, Id
```

Select first five results:

```powershell
Get-Process | Select-Object -First 5
```

## Sort-Object

Sort alphabetically:

```powershell
Get-Process | Sort-Object Name
```

Sort by memory usage:

```powershell
Get-Process | Sort-Object WorkingSet64 -Descending
```

## Group-Object

Group processes by name:

```powershell
Get-Process | Group-Object Name
```

## Measure-Object

Count processes:

```powershell
Get-Process | Measure-Object
```

Calculate total memory:

```powershell
Get-Process |
    Measure-Object WorkingSet64 -Sum
```

## Format-Table

Display tabular output:

```powershell
Get-Process | Format-Table Name, Id, CPU
```

Automatic column sizing:

```powershell
Get-Process | Format-Table Name, Id, CPU -AutoSize
```

## Format-List

Display detailed properties:

```powershell
Get-Process | Format-List *
```

**Important:** `Format-Table` and `Format-List` are presentation commands. Avoid using them before other data-processing cmdlets or exporting structured data.

---

# 8. Searching and Filtering

## Select-String

Search for text inside files.

```powershell
Select-String -Path file.txt -Pattern "admin"
```

Case-insensitive search is the default.

Case-sensitive search:

```powershell
Select-String -Path file.txt -Pattern "Admin" -CaseSensitive
```

Search recursively:

```powershell
Get-ChildItem -Path C:\Users -File -Recurse |
    Select-String -Pattern "password" -ErrorAction SilentlyContinue
```

Show line numbers:

```powershell
Select-String -Path file.txt -Pattern "error" |
    Select-Object Filename, LineNumber, Line
```

Search using regular expressions:

```powershell
Select-String -Path file.txt -Pattern "\d{3}-\d{2}-\d{4}"
```

## Find commands

Search installed commands:

```powershell
Get-Command *network*
```

## Find processes

```powershell
Get-Process | Where-Object { $_.Name -like "*chrome*" }
```

## Wildcards

| Pattern | Meaning                    |
| ------- | -------------------------- |
| `*`     | Zero or more characters    |
| `?`     | One character              |
| `[abc]` | One character from the set |

Examples:

```powershell
Get-ChildItem *.txt
```

```powershell
Get-Process | Where-Object { $_.Name -like "svchost*" }
```

## Comparison operators

| Operator    | Meaning                     |
| ----------- | --------------------------- |
| `-eq`       | Equal                       |
| `-ne`       | Not equal                   |
| `-gt`       | Greater than                |
| `-ge`       | Greater than or equal       |
| `-lt`       | Less than                   |
| `-le`       | Less than or equal          |
| `-like`     | Wildcard matching           |
| `-notlike`  | Negative wildcard matching  |
| `-match`    | Regular expression matching |
| `-notmatch` | Negative regex matching     |
| `-contains` | Collection contains value   |
| `-in`       | Value exists in collection  |
| `-is`       | Type comparison             |
| `-isnot`    | Negative type comparison    |

Example:

```powershell
10 -gt 5
```

String comparison:

```powershell
"admin" -eq "admin"
```

Case-sensitive comparison:

```powershell
"Admin" -ceq "admin"
```

PowerShell comparisons are generally case-insensitive by default.

---

# 9. Variables and Data Types

## Create variables

```powershell
$name = "PowerShell"
$age = 25
$active = $true
```

Display:

```powershell
$name
```

Or:

```powershell
Write-Output $name
```

Variables begin with `$`.

## Variable types

Common types:

| Type          | Description           |
| ------------- | --------------------- |
| `[string]`    | Text                  |
| `[int]`       | Integer               |
| `[long]`      | Larger integer        |
| `[double]`    | Floating-point number |
| `[decimal]`   | Decimal number        |
| `[bool]`      | Boolean               |
| `[datetime]`  | Date and time         |
| `[array]`     | Collection            |
| `[hashtable]` | Key-value collection  |

Explicit typing:

```powershell
[string]$name = "Linux"
[int]$port = 443
[bool]$enabled = $true
```

Check variable type:

```powershell
$name.GetType()
```

## Environment variables

Read an environment variable:

```powershell
$env:USERNAME
```

Other common variables:

| Variable                      | Description            |
| ----------------------------- | ---------------------- |
| `$env:USERNAME`               | Current username       |
| `$env:USERPROFILE`            | User profile directory |
| `$env:COMPUTERNAME`           | Computer name          |
| `$env:PATH`                   | Executable search path |
| `$env:TEMP`                   | Temporary directory    |
| `$env:WINDIR`                 | Windows directory      |
| `$env:PROCESSOR_ARCHITECTURE` | Processor architecture |

List environment variables:

```powershell
Get-ChildItem Env:
```

Set an environment variable for the current process:

```powershell
$env:LAB = "HTB"
```

Remove it:

```powershell
Remove-Item Env:LAB
```

Environment variables set this way are generally inherited by child processes but do not persist across new sessions.

## Automatic variables

| Variable          | Description                       |
| ----------------- | --------------------------------- |
| `$PSVersionTable` | PowerShell version information    |
| `$PSHOME`         | PowerShell installation directory |
| `$PWD`            | Current location                  |
| `$HOME`           | User home directory               |
| `$PID`            | Current PowerShell process ID     |
| `$LASTEXITCODE`   | Exit code of last native program  |
| `$?`              | Success status of last operation  |
| `$_`              | Current pipeline object           |
| `$args`           | Unnamed function/script arguments |
| `$Error`          | Recent error records              |

---

# 10. Strings and Formatting

## Single-quoted strings

```powershell
$name = 'Linux'
```

Single-quoted strings are literal. Variable expansion does not occur.

```powershell
$name = 'Linux'
'Hello $name'
```

Output:

```text
Hello $name
```

## Double-quoted strings

Double-quoted strings support variable expansion.

```powershell
$name = "Linux"
"Hello $name"
```

Output:

```text
Hello Linux
```

## String interpolation

```powershell
$name = "Admin"
"Current user: $name"
```

For expressions, use a subexpression:

```powershell
"Today is $(Get-Date)"
```

## String concatenation

```powershell
$first = "Hello"
$second = "World"

$result = $first + " " + $second
```

## String methods

Convert to uppercase:

```powershell
"hello".ToUpper()
```

Convert to lowercase:

```powershell
"HELLO".ToLower()
```

Replace text:

```powershell
"Hello World".Replace("World", "PowerShell")
```

Split a string:

```powershell
"a,b,c".Split(",")
```

Trim whitespace:

```powershell
"  Hello  ".Trim()
```

Check whether a string contains text:

```powershell
"PowerShell".Contains("Shell")
```

## Formatting

Using `-f`:

```powershell
$name = "Alice"
$age = 25

"Name: {0}, Age: {1}" -f $name, $age
```

Using formatted output:

```powershell
Get-Process | Format-Table Name, Id -AutoSize
```

---

# 11. Arrays and Collections

## Create an array

```powershell
$tools = @("nmap", "gobuster", "curl", "netcat")
```

Access an element:

```powershell
$tools[0]
```

Output:

```text
nmap
```

Access multiple elements:

```powershell
$tools[0,2]
```

Get array length:

```powershell
$tools.Count
```

Get the last element:

```powershell
$tools[-1]
```

## Add elements

```powershell
$tools += "searchsploit"
```

## Remove elements

Arrays are fixed-size collections in .NET, so repeated `+=` operations can be inefficient for large collections.

Use a generic list when frequent modification is needed:

```powershell
$tools = [System.Collections.Generic.List[string]]::new()

$tools.Add("nmap")
$tools.Add("curl")
$tools.Remove("nmap")
```

## Iterate over an array

```powershell
foreach ($tool in $tools) {
    Write-Output $tool
}
```

## Array filtering

```powershell
$numbers = 1..10

$numbers | Where-Object { $_ -gt 5 }
```

## Range operator

```powershell
1..10
```

Reverse:

```powershell
10..1
```

---

# 12. Hash Tables

Hash tables store key-value pairs.

## Create a hash table

```powershell
$ports = @{
    SSH   = 22
    HTTP  = 80
    HTTPS = 443
}
```

Access values:

```powershell
$ports["SSH"]
```

Or:

```powershell
$ports.SSH
```

Add an entry:

```powershell
$ports["DNS"] = 53
```

Remove an entry:

```powershell
$ports.Remove("DNS")
```

Display all keys:

```powershell
$ports.Keys
```

Display all values:

```powershell
$ports.Values
```

Iterate:

```powershell
foreach ($service in $ports.Keys) {
    "$service : $($ports[$service])"
}
```

## Ordered hash tables

```powershell
$ports = [ordered]@{
    SSH   = 22
    HTTP  = 80
    HTTPS = 443
}
```

An ordered hash table preserves insertion order.

---

# 13. Conditional Statements

## if statement

```powershell
$age = 20

if ($age -ge 18) {
    Write-Output "Adult"
}
```

## if / else

```powershell
if (Test-Path file.txt) {
    Write-Output "File exists"
}
else {
    Write-Output "File does not exist"
}
```

## if / elseif / else

```powershell
$score = 85

if ($score -ge 90) {
    Write-Output "Excellent"
}
elseif ($score -ge 75) {
    Write-Output "Good"
}
else {
    Write-Output "Needs improvement"
}
```

## Logical operators

| Operator | Meaning     |
| -------- | ----------- |
| `-and`   | Logical AND |
| `-or`    | Logical OR  |
| `-not`   | Logical NOT |
| `!`      | Logical NOT |

Example:

```powershell
if ($age -ge 18 -and $active) {
    Write-Output "Condition satisfied"
}
```

## switch statement

```powershell
$choice = "start"

switch ($choice) {
    "start" {
        Write-Output "Starting"
    }

    "stop" {
        Write-Output "Stopping"
    }

    "restart" {
        Write-Output "Restarting"
    }

    default {
        Write-Output "Unknown option"
    }
}
```

---

# 14. Loops

## foreach loop

```powershell
$tools = @("nmap", "curl", "netcat")

foreach ($tool in $tools) {
    Write-Output $tool
}
```

## for loop

```powershell
for ($i = 0; $i -lt 5; $i++) {
    Write-Output $i
}
```

## while loop

```powershell
$count = 1

while ($count -le 5) {
    Write-Output $count
    $count++
}
```

## do / while

Executes at least once:

```powershell
$count = 1

do {
    Write-Output $count
    $count++
}
while ($count -le 5)
```

## do / until

```powershell
$count = 1

do {
    Write-Output $count
    $count++
}
until ($count -gt 5)
```

## break

Exit a loop:

```powershell
for ($i = 1; $i -le 10; $i++) {
    if ($i -eq 5) {
        break
    }

    Write-Output $i
}
```

## continue

Skip an iteration:

```powershell
for ($i = 1; $i -le 5; $i++) {
    if ($i -eq 3) {
        continue
    }

    Write-Output $i
}
```

---

# 15. Functions

Functions allow reusable blocks of PowerShell code.

## Define a function

```powershell
function Say-Hello {
    Write-Output "Hello"
}
```

Call:

```powershell
Say-Hello
```

## Function parameters

```powershell
function Greet-User {
    param(
        [string]$Name
    )

    Write-Output "Hello, $Name"
}
```

Call:

```powershell
Greet-User -Name "Alice"
```

## Multiple parameters

```powershell
function Get-PortInfo {
    param(
        [string]$Service,
        [int]$Port
    )

    Write-Output "$Service uses port $Port"
}

Get-PortInfo -Service "HTTPS" -Port 443
```

## Default parameters

```powershell
function Greet-User {
    param(
        [string]$Name = "Guest"
    )

    Write-Output "Hello, $Name"
}
```

## Return values

PowerShell outputs objects from functions.

```powershell
function Add-Numbers {
    param(
        [int]$A,
        [int]$B
    )

    return ($A + $B)
}

$result = Add-Numbers -A 10 -B 20
```

Unlike many programming languages, PowerShell functions can emit output from multiple statements, not just an explicit `return`.

Be careful not to accidentally output intermediate values.

## Advanced function

```powershell
function Get-LabInfo {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$ComputerName
    )

    Write-Output "Computer: $ComputerName"
}
```

The `[CmdletBinding()]` attribute provides common cmdlet-style functionality, including support for common parameters.

---

# 16. Input and Output

## Read-Host

Get user input:

```powershell
$name = Read-Host "Enter your name"
```

Display:

```powershell
Write-Output "Hello $name"
```

Secure password input:

```powershell
$password = Read-Host "Enter password" -AsSecureString
```

## Write-Output

Send objects to the success output stream:

```powershell
Write-Output "Hello World"
```

## Write-Host

Display information directly to the console:

```powershell
Write-Host "System Information"
```

With color:

```powershell
Write-Host "Success" -ForegroundColor Green
```

`Write-Host` is mainly for user-facing console output, not pipeline data.

## Write-Warning

```powershell
Write-Warning "This is a warning"
```

## Write-Error

```powershell
Write-Error "Something went wrong"
```

## Write-Verbose

```powershell
Write-Verbose "Processing started"
```

Enable verbose output:

```powershell
.\script.ps1 -Verbose
```

## Write-Debug

```powershell
Write-Debug "Debugging information"
```

## Out-File

Write output to a file:

```powershell
Get-Process | Out-File processes.txt
```

Append output:

```powershell
Get-Process | Out-File processes.txt -Append
```

## Export-Csv

Export objects:

```powershell
Get-Process |
    Select-Object Name, Id, CPU |
    Export-Csv processes.csv -NoTypeInformation
```

Import CSV:

```powershell
Import-Csv processes.csv
```

## ConvertTo-Json

```powershell
Get-Process |
    Select-Object Name, Id |
    ConvertTo-Json
```

Save JSON:

```powershell
Get-Process |
    Select-Object Name, Id |
    ConvertTo-Json |
    Set-Content processes.json
```

## ConvertFrom-Json

```powershell
$data = Get-Content data.json -Raw | ConvertFrom-Json
```

Access a property:

```powershell
$data.name
```

---

# 17. Error Handling

PowerShell has structured error handling.

## Try / Catch

```powershell
try {
    Get-Content missing.txt -ErrorAction Stop
}
catch {
    Write-Output "An error occurred"
}
```

## Finally

The `finally` block runs after the try/catch sequence, including when an error occurs.

```powershell
try {
    Get-Content file.txt -ErrorAction Stop
}
catch {
    Write-Output "File could not be read"
}
finally {
    Write-Output "Operation completed"
}
```

## Throw

Generate a terminating error:

```powershell
throw "Invalid input"
```

## ErrorAction

Common values:

| Value              | Meaning                                    |
| ------------------ | ------------------------------------------ |
| `Continue`         | Display error and continue                 |
| `Stop`             | Treat the error as terminating             |
| `SilentlyContinue` | Suppress error display and continue        |
| `Ignore`           | Ignore error without adding it to `$Error` |

Example:

```powershell
Get-ChildItem C:\Restricted -ErrorAction SilentlyContinue
```

## Error variable

Display recent errors:

```powershell
$Error
```

Display the latest error:

```powershell
$Error[0]
```

## Native executable exit codes

For external programs, check:

```powershell
$LASTEXITCODE
```

Example:

```powershell
ping.exe 127.0.0.1

if ($LASTEXITCODE -eq 0) {
    Write-Output "Ping command succeeded"
}
else {
    Write-Output "Ping command failed"
}
```

PowerShell cmdlets and native executables do not always use identical error-reporting mechanisms.

---

# 18. Processes and Services

## List processes

```powershell
Get-Process
```

Find a process:

```powershell
Get-Process -Name notepad
```

Display selected properties:

```powershell
Get-Process | Select-Object Name, Id, CPU
```

Sort by CPU:

```powershell
Get-Process | Sort-Object CPU -Descending
```

Filter processes:

```powershell
Get-Process | Where-Object { $_.CPU -gt 10 }
```

## Start a process

```powershell
Start-Process notepad.exe
```

Open a file:

```powershell
Start-Process notepad.exe file.txt
```

Start with elevated permissions:

```powershell
Start-Process powershell.exe -Verb RunAs
```

## Stop a process

```powershell
Stop-Process -Name notepad
```

Using PID:

```powershell
Stop-Process -Id 1234
```

Force termination:

```powershell
Stop-Process -Name notepad -Force
```

## Services

List services:

```powershell
Get-Service
```

Find a service:

```powershell
Get-Service -Name WinRM
```

Find running services:

```powershell
Get-Service | Where-Object { $_.Status -eq "Running" }
```

Start a service:

```powershell
Start-Service -Name Spooler
```

Stop a service:

```powershell
Stop-Service -Name Spooler
```

Restart:

```powershell
Restart-Service -Name Spooler
```

Set startup configuration:

```powershell
Set-Service -Name Spooler -StartupType Manual
```

Some service operations require administrative privileges.

---

# 19. Users, Groups, and Permissions

## Current user

```powershell
whoami
```

Display identity information:

```powershell
whoami /all
```

Get the current Windows identity:

```powershell
[System.Security.Principal.WindowsIdentity]::GetCurrent()
```

## Local users

Using the LocalAccounts module where available:

```powershell
Get-LocalUser
```

Display a specific user:

```powershell
Get-LocalUser -Name Administrator
```

## Local groups

```powershell
Get-LocalGroup
```

Display group members:

```powershell
Get-LocalGroupMember -Group Administrators
```

## Create a local user

```powershell
$password = Read-Host "Enter password" -AsSecureString

New-LocalUser -Name "LabUser" -Password $password
```

## Add a user to a group

```powershell
Add-LocalGroupMember -Group Users -Member LabUser
```

> Only perform account and group modifications when authorized.

## File permissions

Display file security information:

```powershell
Get-Acl file.txt
```

Display access rules:

```powershell
(Get-Acl file.txt).Access
```

Display owner:

```powershell
(Get-Acl file.txt).Owner
```

PowerShell can also use .NET classes for more advanced ACL management.

---

# 20. Windows System Administration

## System information

```powershell
Get-ComputerInfo
```

Display operating system information:

```powershell
Get-CimInstance Win32_OperatingSystem
```

Display computer system information:

```powershell
Get-CimInstance Win32_ComputerSystem
```

Display BIOS information:

```powershell
Get-CimInstance Win32_BIOS
```

Display CPU information:

```powershell
Get-CimInstance Win32_Processor
```

Display disk information:

```powershell
Get-CimInstance Win32_LogicalDisk
```

## Hostname

```powershell
$env:COMPUTERNAME
```

Or:

```powershell
hostname
```

## Operating system

```powershell
Get-CimInstance Win32_OperatingSystem |
    Select-Object Caption, Version, BuildNumber
```

## Installed software

Read common uninstall registry entries:

```powershell
Get-ItemProperty `
    "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*" |
    Select-Object DisplayName, DisplayVersion, Publisher
```

Also inspect 32-bit application entries where relevant:

```powershell
Get-ItemProperty `
    "HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*" |
    Select-Object DisplayName, DisplayVersion, Publisher
```

These queries do not necessarily enumerate every installed application.

## Scheduled tasks

List scheduled tasks:

```powershell
Get-ScheduledTask
```

Find running tasks:

```powershell
Get-ScheduledTask |
    Where-Object { $_.State -eq "Running" }
```

## Event logs

List available logs:

```powershell
Get-WinEvent -ListLog *
```

Get recent system events:

```powershell
Get-WinEvent -LogName System -MaxEvents 20
```

Get recent application events:

```powershell
Get-WinEvent -LogName Application -MaxEvents 20
```

Filter by event ID:

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = "System"
    Id      = 7036
} -MaxEvents 20
```

---

# 21. Networking Commands

PowerShell provides several native networking cmdlets.

## Network configuration

Display IP configuration:

```powershell
Get-NetIPConfiguration
```

Display IP addresses:

```powershell
Get-NetIPAddress
```

Display network adapters:

```powershell
Get-NetAdapter
```

Display routing table:

```powershell
Get-NetRoute
```

## DNS

Resolve a hostname:

```powershell
Resolve-DnsName example.com
```

Query a specific record:

```powershell
Resolve-DnsName example.com -Type A
```

Query MX records:

```powershell
Resolve-DnsName example.com -Type MX
```

Query TXT records:

```powershell
Resolve-DnsName example.com -Type TXT
```

## Connectivity

Test connectivity:

```powershell
Test-Connection 192.168.1.1
```

Limit attempts:

```powershell
Test-Connection 192.168.1.1 -Count 4
```

## Port connectivity

Test whether a TCP port is reachable:

```powershell
Test-NetConnection 192.168.1.100 -Port 443
```

Display additional information:

```powershell
Test-NetConnection example.com -Port 443 -InformationLevel Detailed
```

## TCP connections

Display TCP connections:

```powershell
Get-NetTCPConnection
```

Display listening ports:

```powershell
Get-NetTCPConnection -State Listen
```

Display established connections:

```powershell
Get-NetTCPConnection -State Established
```

## Find processes associated with connections

```powershell
Get-NetTCPConnection |
    Select-Object LocalAddress, LocalPort, RemoteAddress, RemotePort, State, OwningProcess
```

Map a connection to a process:

```powershell
Get-NetTCPConnection -State Established |
    ForEach-Object {
        $process = Get-Process -Id $_.OwningProcess -ErrorAction SilentlyContinue

        [PSCustomObject]@{
            Process       = $process.ProcessName
            PID           = $_.OwningProcess
            RemoteAddress = $_.RemoteAddress
            RemotePort    = $_.RemotePort
            State         = $_.State
        }
    }
```

## HTTP requests

Using Invoke-WebRequest:

```powershell
Invoke-WebRequest -Uri https://example.com
```

Retrieve only response information:

```powershell
$response = Invoke-WebRequest -Uri https://example.com

$response.StatusCode
$response.Headers
```

Using Invoke-RestMethod:

```powershell
Invoke-RestMethod -Uri https://api.github.com
```

`Invoke-RestMethod` is especially useful for APIs because it can automatically convert JSON responses into PowerShell objects.

## Download a file

```powershell
Invoke-WebRequest `
    -Uri "https://example.com/file.txt" `
    -OutFile "file.txt"
```

Only download files from trusted sources and verify their integrity before use.

---

# 22. Registry Management

Windows Registry paths can be accessed through PowerShell providers.

## Common registry locations

| Path    | Description         |
| ------- | ------------------- |
| `HKLM:` | HKEY_LOCAL_MACHINE  |
| `HKCU:` | HKEY_CURRENT_USER   |
| `HKCR:` | HKEY_CLASSES_ROOT   |
| `HKU:`  | HKEY_USERS          |
| `HKCC:` | HKEY_CURRENT_CONFIG |

## List registry keys

```powershell
Get-ChildItem HKLM:\Software
```

## Read registry values

```powershell
Get-ItemProperty "HKLM:\Software\Microsoft\Windows\CurrentVersion"
```

Read a specific property:

```powershell
(Get-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer").ShellState
```

## Create a registry key

```powershell
New-Item -Path HKCU:\Software\Lab
```

## Set a registry value

```powershell
New-ItemProperty `
    -Path HKCU:\Software\Lab `
    -Name "TestValue" `
    -Value "Hello" `
    -PropertyType String
```

## Remove a registry key

```powershell
Remove-Item HKCU:\Software\Lab -Recurse
```

> Registry modifications can affect system behavior. Back up important keys and verify the target before changing or deleting them.

---

# 23. PowerShell Scripting

PowerShell scripts commonly use the `.ps1` extension.

## Create a script

```powershell
New-Item script.ps1 -ItemType File
```

Edit:

```powershell
notepad script.ps1
```

Or use your preferred editor.

## Basic script

```powershell
Write-Output "Hello from PowerShell"

Write-Output "User: $env:USERNAME"

Write-Output "Computer: $env:COMPUTERNAME"
```

## Run a script

```powershell
.\script.ps1
```

The `.\` indicates the current directory.

## Script parameters

```powershell
param(
    [string]$Name,
    [int]$Age
)

Write-Output "Name: $Name"
Write-Output "Age: $Age"
```

Run:

```powershell
.\script.ps1 -Name "Alice" -Age 25
```

## Mandatory parameters

```powershell
param(
    [Parameter(Mandatory = $true)]
    [string]$ComputerName
)

Write-Output "Target: $ComputerName"
```

## Parameter validation

```powershell
param(
    [ValidateRange(1, 65535)]
    [int]$Port
)
```

Other useful validation attributes:

```powershell
[ValidateNotNullOrEmpty()]
[ValidateSet("Start", "Stop", "Restart")]
[ValidateLength(3, 20)]
```

## Default parameters

```powershell
param(
    [string]$Name = "Guest"
)
```

---

# 24. Modules and Execution Policy

## Modules

Modules extend PowerShell with additional commands and functionality.

List loaded modules:

```powershell
Get-Module
```

List available modules:

```powershell
Get-Module -ListAvailable
```

Find a module:

```powershell
Find-Module ActiveDirectory
```

Install a module:

```powershell
Install-Module ActiveDirectory
```

Import a module:

```powershell
Import-Module ActiveDirectory
```

Display commands from a module:

```powershell
Get-Command -Module ActiveDirectory
```

**Note:** The ActiveDirectory module is commonly installed through RSAT on supported Windows systems, rather than simply installing it from the PowerShell Gallery.

## PowerShell Gallery

Find modules:

```powershell
Find-Module
```

Search for a specific module:

```powershell
Find-Module -Name Pester
```

Install:

```powershell
Install-Module -Name Pester -Scope CurrentUser
```

## Execution policy

Check execution policy:

```powershell
Get-ExecutionPolicy
```

List all scopes:

```powershell
Get-ExecutionPolicy -List
```

Common policies:

| Policy         | Description                                   |
| -------------- | --------------------------------------------- |
| `Restricted`   | Scripts are not allowed                       |
| `AllSigned`    | Scripts must be signed                        |
| `RemoteSigned` | Downloaded scripts must be signed             |
| `Unrestricted` | Allows scripts with warnings                  |
| `Bypass`       | No blocking or warnings from execution policy |

Execution policy is a safety feature, not a complete security boundary.

Do not blindly change it to run unknown scripts.

For an authorized lab, a temporary process-scoped change may be appropriate when necessary and permitted:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

This affects the current PowerShell process rather than permanently changing the machine-wide setting.

---

# 25. Remote Administration

PowerShell Remoting allows administrators to execute commands on remote Windows systems.

It commonly uses WinRM.

## Check WinRM

```powershell
Get-Service WinRM
```

## Enable PowerShell Remoting

On an authorized Windows system:

```powershell
Enable-PSRemoting -Force
```

This configures the system for PowerShell remoting and may modify firewall settings.

## Test connectivity

```powershell
Test-WSMan COMPUTERNAME
```

## Enter a remote session

```powershell
Enter-PSSession -ComputerName SERVER01
```

## Execute a remote command

```powershell
Invoke-Command -ComputerName SERVER01 -ScriptBlock {
    Get-Process
}
```

## Create a persistent session

```powershell
$session = New-PSSession -ComputerName SERVER01
```

Use it:

```powershell
Invoke-Command -Session $session -ScriptBlock {
    Get-Service
}
```

Remove it:

```powershell
Remove-PSSession $session
```

Remote authentication and connectivity depend on domain membership, credentials, firewall rules, WinRM configuration, and security policy.

---

# 26. Active Directory

Active Directory (AD) is Microsoft's directory service used for managing users, computers, groups, and resources in Windows domain environments.

PowerShell is particularly useful for AD administration and authorized domain enumeration.

The following commands generally require the ActiveDirectory module and appropriate permissions.

## Import the module

```powershell
Import-Module ActiveDirectory
```

## Domain information

```powershell
Get-ADDomain
```

Get forest information:

```powershell
Get-ADForest
```

Get domain controllers:

```powershell
Get-ADDomainController -Filter *
```

## Users

List domain users:

```powershell
Get-ADUser -Filter *
```

Find a specific user:

```powershell
Get-ADUser -Identity administrator
```

Display additional properties:

```powershell
Get-ADUser administrator -Properties *
```

Find enabled accounts:

```powershell
Get-ADUser -Filter 'Enabled -eq $true'
```

Find users with selected attributes:

```powershell
Get-ADUser -Filter * -Properties Department, EmailAddress |
    Select-Object Name, SamAccountName, Department, EmailAddress
```

## Groups

List groups:

```powershell
Get-ADGroup -Filter *
```

Display group members:

```powershell
Get-ADGroupMember -Identity "Domain Admins"
```

Recursive group membership:

```powershell
Get-ADGroupMember -Identity "Domain Admins" -Recursive
```

## Computers

List domain computers:

```powershell
Get-ADComputer -Filter *
```

Display operating system information:

```powershell
Get-ADComputer -Filter * -Properties OperatingSystem |
    Select-Object Name, OperatingSystem
```

## Organizational Units

```powershell
Get-ADOrganizationalUnit -Filter *
```

## Search using LDAP filters

Example:

```powershell
Get-ADUser -LDAPFilter "(objectCategory=person)"
```

Search for users with descriptions:

```powershell
Get-ADUser -LDAPFilter "(description=*)"
```

LDAP filters are useful when you need more specific directory queries.

---

# 27. Cybersecurity and Pentesting Applications

PowerShell is widely used for Windows enumeration, incident response, and authorized penetration testing.

## Identify current user

```powershell
whoami
```

Display group memberships and privileges:

```powershell
whoami /all
```

## Identify system information

```powershell
systeminfo
```

Or:

```powershell
Get-ComputerInfo
```

## Identify hostname and domain

```powershell
hostname
```

```powershell
$env:USERDOMAIN
```

```powershell
$env:USERDNSDOMAIN
```

## Identify running processes

```powershell
Get-Process
```

## Identify running services

```powershell
Get-Service | Where-Object { $_.Status -eq "Running" }
```

## Identify listening ports

```powershell
Get-NetTCPConnection -State Listen
```

## Identify network configuration

```powershell
ipconfig /all
```

Or:

```powershell
Get-NetIPConfiguration
```

## Identify logged-on sessions

```powershell
query user
```

## Identify local administrators

```powershell
Get-LocalGroupMember -Group Administrators
```

## Identify installed software

Use the uninstall registry entries described in Section 20.

## Identify scheduled tasks

```powershell
Get-ScheduledTask
```

## Identify startup applications

```powershell
Get-CimInstance Win32_StartupCommand
```

## Inspect security event logs

Example: retrieve recent failed logon events (Event ID 4625):

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = "Security"
    Id      = 4625
} -MaxEvents 20
```

Access to the Security log may require elevated privileges.

## Inspect firewall configuration

```powershell
Get-NetFirewallProfile
```

List firewall rules:

```powershell
Get-NetFirewallRule
```

## Inspect Windows Defender status

On systems where the Defender module is available:

```powershell
Get-MpComputerStatus
```

## Identify interesting files

Find configuration files:

```powershell
Get-ChildItem C:\Users -Filter *.config -File -Recurse -ErrorAction SilentlyContinue
```

Find scripts:

```powershell
Get-ChildItem C:\Users -Include *.ps1,*.bat,*.cmd -File -Recurse -ErrorAction SilentlyContinue
```

Search text in a directory:

```powershell
Get-ChildItem C:\Users -File -Recurse -ErrorAction SilentlyContinue |
    Select-String -Pattern "password|credential|secret"
```

Treat discovered credentials as sensitive. Do not copy or expose them unnecessarily.

All enumeration should be performed on systems you own or are authorized to assess.

---

# 28. Useful PowerShell Shortcuts

## Command-line editing

| Shortcut     | Action                                             |
| ------------ | -------------------------------------------------- |
| `Ctrl+C`     | Interrupt current command                          |
| `Ctrl+L`     | Clear screen in supported hosts                    |
| `Ctrl+R`     | Search command history in PSReadLine               |
| `Up Arrow`   | Previous command                                   |
| `Down Arrow` | Next command                                       |
| `Home`       | Beginning of line                                  |
| `End`        | End of line                                        |
| `Ctrl+A`     | Select all in supported editing contexts           |
| `Tab`        | Autocomplete                                       |
| `Shift+Tab`  | Reverse autocomplete                               |
| `F7`         | Display command history in supported console hosts |
| `F8`         | Search command history in supported hosts          |

Key behavior can vary depending on the terminal and PSReadLine configuration.

## History

Display command history:

```powershell
Get-History
```

Display recent commands:

```powershell
Get-History -Count 20
```

Search history:

```powershell
Get-History | Where-Object { $_.CommandLine -like "*nmap*" }
```

Repeat a command:

```powershell
Invoke-History -Id 5
```

## Clear terminal

```powershell
Clear-Host
```

Alias:

```powershell
cls
```

## Profile configuration

Display the current profile path:

```powershell
$PROFILE
```

Open the profile:

```powershell
notepad $PROFILE
```

Create the profile if it does not exist:

```powershell
New-Item -Path $PROFILE -ItemType File -Force
```

Reload:

```powershell
. $PROFILE
```

---

# 29. Debugging and Script Safety

## Set breakpoints

Inside PowerShell ISE or a compatible debugging environment:

```powershell
Set-PSBreakpoint -Script .\script.ps1 -Line 10
```

List breakpoints:

```powershell
Get-PSBreakpoint
```

Remove breakpoints:

```powershell
Remove-PSBreakpoint -Id 0
```

## Trace commands

```powershell
Trace-Command -Name ParameterBinding -Expression {
    Get-Process -Name notepad
} -PSHost
```

This helps inspect how PowerShell binds command parameters.

## PSScriptAnalyzer

PSScriptAnalyzer checks PowerShell scripts for common issues and style problems.

Install:

```powershell
Install-Module PSScriptAnalyzer -Scope CurrentUser
```

Analyze:

```powershell
Invoke-ScriptAnalyzer -Path .\script.ps1
```

## Safe scripting practices

- Use full cmdlet names in scripts.
- Validate input.
- Quote paths containing spaces.
- Use `-WhatIf` when supported by a cmdlet.
- Handle errors with `try/catch`.
- Avoid unnecessary administrator privileges.
- Avoid executing unknown downloaded scripts.
- Review commands that modify the registry or filesystem.
- Do not store credentials in plaintext.
- Use approved secure credential-handling mechanisms.

Example:

```powershell
Remove-Item C:\Temp\Test -Recurse -WhatIf
```

`-WhatIf` previews the operation without performing it, where the cmdlet supports that parameter.

---

# 30. Practical Script Examples

## Example 1: System information

```powershell
Write-Output "===== SYSTEM INFORMATION ====="

$computer = Get-CimInstance Win32_ComputerSystem
$os = Get-CimInstance Win32_OperatingSystem

[PSCustomObject]@{
    Hostname     = $computer.Name
    Username     = $env:USERNAME
    Domain       = $computer.Domain
    Manufacturer = $computer.Manufacturer
    Model        = $computer.Model
    OS           = $os.Caption
    Version      = $os.Version
    Architecture = $os.OSArchitecture
}
```

## Example 2: File checker

```powershell
$path = Read-Host "Enter file path"

if (Test-Path $path -PathType Leaf) {
    $file = Get-Item $path

    Write-Output "File exists"
    Write-Output "Name: $($file.Name)"
    Write-Output "Size: $($file.Length) bytes"
}
else {
    Write-Output "File does not exist"
}
```

## Example 3: Directory organizer

```powershell
param(
    [string]$Path = "."
)

if (-not (Test-Path $Path -PathType Container)) {
    Write-Error "Directory does not exist"
    exit 1
}

$directories = @(
    "images",
    "documents",
    "archives"
)

foreach ($directory in $directories) {
    $destination = Join-Path $Path $directory

    New-Item -Path $destination -ItemType Directory -Force |
        Out-Null
}

Write-Output "Directory structure created"
```

## Example 4: Process report

```powershell
Get-Process |
    Sort-Object WorkingSet64 -Descending |
    Select-Object -First 10 Name, Id,
        @{Name = "MemoryMB"; Expression = {
            [math]::Round($_.WorkingSet64 / 1MB, 2)
        }} |
    Format-Table -AutoSize
```

## Example 5: Log analyzer

```powershell
param(
    [Parameter(Mandatory)]
    [string]$LogFile
)

if (-not (Test-Path $LogFile -PathType Leaf)) {
    Write-Error "Log file does not exist"
    exit 1
}

$content = Get-Content $LogFile

$errors = $content | Select-String -Pattern "error"
$warnings = $content | Select-String -Pattern "warning"

[PSCustomObject]@{
    TotalLines = $content.Count
    Errors     = $errors.Count
    Warnings   = $warnings.Count
}

Write-Output "`nRecent entries:"
Get-Content $LogFile -Tail 10
```

## Example 6: Network connectivity report

This script tests connectivity to a list of explicitly supplied hosts and ports.

```powershell
$targets = @(
    @{ Host = "127.0.0.1"; Port = 80 },
    @{ Host = "127.0.0.1"; Port = 443 }
)

foreach ($target in $targets) {
    $result = Test-NetConnection `
        -ComputerName $target.Host `
        -Port $target.Port `
        -WarningAction SilentlyContinue

    [PSCustomObject]@{
        Host        = $target.Host
        Port        = $target.Port
        Reachable   = $result.TcpTestSucceeded
    }
}
```

Use only against systems you are authorized to test.

---

# 31. Quick Reference

## Navigation

| Command                | Description              |
| ---------------------- | ------------------------ |
| `Get-Location`         | Current directory        |
| `Set-Location path`    | Change directory         |
| `Get-ChildItem`        | List contents            |
| `Get-ChildItem -Force` | Include hidden items     |
| `Push-Location`        | Save current location    |
| `Pop-Location`         | Return to saved location |

## Files

| Command       | Description              |
| ------------- | ------------------------ |
| `New-Item`    | Create file or directory |
| `Copy-Item`   | Copy files               |
| `Move-Item`   | Move files               |
| `Rename-Item` | Rename                   |
| `Remove-Item` | Delete                   |
| `Test-Path`   | Check existence          |
| `Get-Content` | Read files               |
| `Set-Content` | Replace file contents    |
| `Add-Content` | Append file contents     |

## Pipeline

| Command          | Description                |
| ---------------- | -------------------------- |
| `Where-Object`   | Filter objects             |
| `Select-Object`  | Select properties or items |
| `Sort-Object`    | Sort objects               |
| `Group-Object`   | Group objects              |
| `Measure-Object` | Calculate statistics       |
| `ForEach-Object` | Process pipeline objects   |
| `Get-Member`     | Inspect object members     |
| `Format-Table`   | Format as table            |
| `Format-List`    | Format as list             |

## System administration

| Command                | Description        |
| ---------------------- | ------------------ |
| `Get-ComputerInfo`     | System information |
| `Get-Process`          | List processes     |
| `Get-Service`          | List services      |
| `Get-LocalUser`        | Local users        |
| `Get-LocalGroup`       | Local groups       |
| `Get-ScheduledTask`    | Scheduled tasks    |
| `Get-WinEvent`         | Windows event logs |
| `Get-NetAdapter`       | Network adapters   |
| `Get-NetIPAddress`     | IP addresses       |
| `Get-NetTCPConnection` | TCP connections    |

## Scripting

| Syntax      | Description                |
| ----------- | -------------------------- |
| `$variable` | Variable                   |
| `$env:NAME` | Environment variable       |
| `$_`        | Current pipeline object    |
| `$args`     | Unnamed arguments          |
| `param()`   | Script/function parameters |
| `if`        | Conditional                |
| `switch`    | Multiple conditions        |
| `foreach`   | Iterate over collection    |
| `for`       | Counter-based loop         |
| `while`     | Conditional loop           |
| `function`  | Define function            |
| `try/catch` | Error handling             |
| `throw`     | Generate terminating error |

## Networking

| Command                  | Description          |
| ------------------------ | -------------------- |
| `Get-NetIPConfiguration` | IP configuration     |
| `Get-NetAdapter`         | Network interfaces   |
| `Get-NetRoute`           | Routing table        |
| `Resolve-DnsName`        | DNS lookup           |
| `Test-Connection`        | ICMP connectivity    |
| `Test-NetConnection`     | Network connectivity |
| `Get-NetTCPConnection`   | TCP connections      |
| `Invoke-WebRequest`      | HTTP requests        |
| `Invoke-RestMethod`      | API requests         |

---

# 32. Useful Resources

## Official documentation

- [PowerShell Documentation](https://learn.microsoft.com/en-us/powershell/)
- [PowerShell Reference](https://learn.microsoft.com/en-us/powershell/scripting/overview)
- [PowerShell Cmdlet Reference](https://learn.microsoft.com/en-us/powershell/module/)
- [PowerShell Gallery](https://www.powershellgallery.com/)
- [PowerShell GitHub Repository](https://github.com/PowerShell/PowerShell)

## Learning resources

- [Microsoft Learn: PowerShell](https://learn.microsoft.com/en-us/training/modules/introduction-to-powershell/)
- [PowerShell Tutorial](https://learn.microsoft.com/en-us/powershell/scripting/learn/ps101/00-introduction)
- [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer)

## Cybersecurity resources

- [Hack The Box](https://www.hackthebox.com/)
- [Microsoft Windows Security Documentation](https://learn.microsoft.com/en-us/windows/security/)
- [MITRE ATT&CK](https://attack.mitre.org/)
- [PowerShell Security Best Practices](https://learn.microsoft.com/en-us/powershell/scripting/security/overview)

---

## Final Notes

PowerShell is an important skill for Windows administration and cybersecurity.

Focus on mastering these fundamentals:

1. Cmdlets and command discovery.
2. Objects and pipelines.
3. Variables and data types.
4. Filtering and selecting objects.
5. Arrays and hash tables.
6. Conditional statements and loops.
7. Functions and parameters.
8. Error handling.
9. Windows system administration.
10. Networking and Active Directory enumeration.

**The most important concept to remember is that PowerShell pipelines pass objects, not merely strings of text.** Once you understand how objects, properties, and methods work, PowerShell becomes significantly more powerful and easier to use.
