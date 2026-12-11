# Bash Cheatsheet & Notes

A comprehensive reference for **Bash (Bourne Again Shell)**, covering command-line operations, shell fundamentals, scripting, automation, system administration, and cybersecurity workflows.

> **Purpose:** A practical Linux command-line and scripting reference for everyday terminal use, system administration, and authorized security testing.

---

## Table of Contents

1. [Introduction to Bash](#1-introduction-to-bash)
2. [Understanding the Shell](#2-understanding-the-shell)
3. [Bash Syntax and Command Structure](#3-bash-syntax-and-command-structure)
4. [Navigation and Directories](#4-navigation-and-directories)
5. [File and Directory Operations](#5-file-and-directory-operations)
6. [Viewing and Reading Files](#6-viewing-and-reading-files)
7. [Redirection and Pipes](#7-redirection-and-pipes)
8. [Searching and Filtering Text](#8-searching-and-filtering-text)
9. [Variables and Environment Variables](#9-variables-and-environment-variables)
10. [Quoting and Expansion](#10-quoting-and-expansion)
11. [Command Substitution](#11-command-substitution)
12. [Arithmetic Operations](#12-arithmetic-operations)
13. [Conditional Statements](#13-conditional-statements)
14. [Loops](#14-loops)
15. [Functions](#15-functions)
16. [Arrays](#16-arrays)
17. [Input and Output](#17-input-and-output)
18. [Exit Codes and Error Handling](#18-exit-codes-and-error-handling)
19. [Process Management](#19-process-management)
20. [Permissions and Ownership](#20-permissions-and-ownership)
21. [Networking Commands](#21-networking-commands)
22. [Compression and Archives](#22-compression-and-archives)
23. [Bash Scripting](#23-bash-scripting)
24. [Debugging and Script Safety](#24-debugging-and-script-safety)
25. [Useful Bash Shortcuts](#25-useful-bash-shortcuts)
26. [Cybersecurity and Pentesting Applications](#26-cybersecurity-and-pentesting-applications)
27. [Practical Script Examples](#27-practical-script-examples)
28. [Quick Reference](#28-quick-reference)
29. [Useful Resources](#29-useful-resources)

---

# 1. Introduction to Bash

## What is Bash?

**Bash (Bourne Again Shell)** is a Unix shell and command language.

It provides an interface between the user and the operating system.

With Bash, you can:

- Execute programs and commands.
- Navigate the filesystem.
- Manage files and directories.
- Control processes.
- Configure environment variables.
- Automate repetitive tasks.
- Write scripts.
- Combine multiple utilities into workflows.

Bash is commonly available on Linux distributions and macOS (although macOS may ship an older Bash version).

## What is a shell?

A shell is a program that interprets commands and executes them.

For example:

```bash
ls -la
```

When you enter this command:

1. Bash reads your input.
2. Bash interprets the command and its arguments.
3. Bash locates the executable.
4. Bash starts the program.
5. The program performs its operation.
6. Bash displays the result.

## Bash vs Terminal vs Shell

These terms are related but different.

| Term     | Description                                      |
| -------- | ------------------------------------------------ |
| Terminal | Application that provides a text-based interface |
| Shell    | Program that interprets commands                 |
| Bash     | A particular Unix shell                          |
| Zsh      | Another Unix shell                               |
| Fish     | Another Unix shell                               |
| CLI      | Command-line interface                           |

For example, you can run Bash inside a terminal emulator such as Kitty, Alacritty, GNOME Terminal, or Konsole.

## Check your Bash version

```bash
bash --version
```

Check your current shell:

```bash
echo "$SHELL"
```

Check the shell process currently running:

```bash
ps -p "$$" -o comm=
```

Start a Bash session:

```bash
bash
```

Exit the current shell:

```bash
exit
```

---

# 2. Understanding the Shell

## The command prompt

A typical Bash prompt might look like:

```text
user@hostname:~/projects$
```

Common components:

| Component  | Meaning                          |
| ---------- | -------------------------------- |
| `user`     | Current username                 |
| `hostname` | Machine hostname                 |
| `~`        | Current user's home directory    |
| `projects` | Current directory                |
| `$`        | Ordinary user prompt             |
| `#`        | Commonly indicates a root prompt |

The prompt is customizable through the `PS1` variable.

## Built-in commands vs external commands

Bash commands can be built into the shell or provided by separate executable programs.

### Built-in commands

Examples:

```bash
cd
echo
export
alias
read
source
```

Check whether a command is built-in:

```bash
type cd
```

### External commands

Examples:

```bash
ls
grep
find
curl
nmap
```

Find an executable:

```bash
which nmap
```

A more Bash-oriented lookup:

```bash
command -v nmap
```

Inspect how Bash resolves a command:

```bash
type -a ls
```

## Command help

Manual pages:

```bash
man ls
```

Help for Bash built-ins:

```bash
help cd
```

Help for external commands:

```bash
ls --help
```

---

# 3. Bash Syntax and Command Structure

## Basic command structure

```bash
command [options] [arguments]
```

Example:

```bash
ls -la /home/user
```

| Component    | Meaning              |
| ------------ | -------------------- |
| `ls`         | Command              |
| `-l`         | Long listing option  |
| `-a`         | Include hidden files |
| `/home/user` | Argument             |

## Multiple commands

Execute commands sequentially:

```bash
pwd
ls
whoami
```

Execute multiple commands on one line:

```bash
pwd; ls; whoami
```

The semicolon executes the next command regardless of whether the previous command succeeded.

## Conditional command execution

Execute the second command only if the first succeeds:

```bash
mkdir project && cd project
```

Execute the second command only if the first fails:

```bash
command || echo "Command failed"
```

Combine both:

```bash
mkdir project && cd project || echo "Could not enter directory"
```

Be careful with complex combinations because `&&` and `||` are evaluated according to shell operator precedence.

---

# 4. Navigation and Directories

## Print current directory

```bash
pwd
```

## Change directory

```bash
cd /etc
```

Go to your home directory:

```bash
cd
```

Or:

```bash
cd ~
```

Go one directory up:

```bash
cd ..
```

Go two directories up:

```bash
cd ../..
```

Return to the previous directory:

```bash
cd -
```

Go to the root directory:

```bash
cd /
```

## List directory contents

```bash
ls
```

Detailed listing:

```bash
ls -l
```

Include hidden files:

```bash
ls -a
```

Combine options:

```bash
ls -la
```

Human-readable file sizes:

```bash
ls -lh
```

Sort by modification time:

```bash
ls -lt
```

Reverse sorting:

```bash
ls -ltr
```

List directories only:

```bash
ls -d */
```

## Directory structure

Display directory hierarchy:

```bash
tree
```

Limit depth:

```bash
tree -L 2
```

If `tree` is unavailable, use:

```bash
find . -maxdepth 2 -type d
```

---

# 5. File and Directory Operations

## Create files

Create an empty file:

```bash
touch file.txt
```

Create multiple files:

```bash
touch file1.txt file2.txt file3.txt
```

Create a file with content:

```bash
echo "Hello World" > file.txt
```

## Create directories

```bash
mkdir project
```

Create nested directories:

```bash
mkdir -p project/src/include
```

The `-p` option creates missing parent directories.

## Copy files

```bash
cp file.txt backup.txt
```

Copy into a directory:

```bash
cp file.txt backup/
```

Copy directories recursively:

```bash
cp -r project backup/
```

Preserve permissions and timestamps:

```bash
cp -p file.txt backup.txt
```

Preserve more metadata where supported:

```bash
cp -a project backup/
```

## Move and rename files

Move:

```bash
mv file.txt /tmp/
```

Rename:

```bash
mv old.txt new.txt
```

Move and rename:

```bash
mv file.txt /tmp/new-name.txt
```

## Delete files

```bash
rm file.txt
```

Delete multiple files:

```bash
rm file1.txt file2.txt
```

Delete directories recursively:

```bash
rm -r directory/
```

Force deletion:

```bash
rm -f file.txt
```

Force recursive deletion:

```bash
rm -rf directory/
```

> **Warning:** `rm -rf` can permanently delete large portions of your filesystem. Always inspect the target path before executing it.

## Find files and directories

Find a file by name:

```bash
find /home -name "file.txt"
```

Case-insensitive search:

```bash
find /home -iname "file.txt"
```

Find directories:

```bash
find . -type d
```

Find files:

```bash
find . -type f
```

Find files with a particular extension:

```bash
find . -type f -name "*.conf"
```

Find files larger than 100 MB:

```bash
find / -type f -size +100M 2>/dev/null
```

Find files modified within the last day:

```bash
find . -type f -mtime -1
```

Find executable files:

```bash
find . -type f -executable
```

Find files owned by a user:

```bash
find /home -user username
```

---

# 6. Viewing and Reading Files

## cat

Display file contents:

```bash
cat file.txt
```

Display multiple files:

```bash
cat file1.txt file2.txt
```

Number lines:

```bash
cat -n file.txt
```

Create a file using standard input:

```bash
cat > file.txt
```

Press `Ctrl+D` to finish input.

## less

Read large files interactively:

```bash
less file.txt
```

Useful keys:

| Key     | Action          |
| ------- | --------------- |
| `Space` | Next page       |
| `b`     | Previous page   |
| `/text` | Search forward  |
| `?text` | Search backward |
| `n`     | Next match      |
| `N`     | Previous match  |
| `g`     | Beginning       |
| `G`     | End             |
| `q`     | Quit            |

## head

Display the first 10 lines:

```bash
head file.txt
```

Display the first 20 lines:

```bash
head -n 20 file.txt
```

## tail

Display the last 10 lines:

```bash
tail file.txt
```

Display the last 20 lines:

```bash
tail -n 20 file.txt
```

Monitor a file continuously:

```bash
tail -f /var/log/syslog
```

Follow a file even if it is replaced:

```bash
tail -F /var/log/syslog
```

Useful for monitoring application and system logs.

## wc

Count lines:

```bash
wc -l file.txt
```

Count words:

```bash
wc -w file.txt
```

Count bytes:

```bash
wc -c file.txt
```

Count characters:

```bash
wc -m file.txt
```

---

# 7. Redirection and Pipes

Redirection and pipes are fundamental Bash concepts.

They allow you to control where command input and output go.

## Standard streams

Every normal process has three standard streams.

| Stream | File descriptor | Purpose         |
| ------ | --------------: | --------------- |
| stdin  |               0 | Standard input  |
| stdout |               1 | Standard output |
| stderr |               2 | Standard error  |

## Output redirection

Write output to a file:

```bash
echo "Hello" > output.txt
```

The `>` operator overwrites the destination file.

Append output:

```bash
echo "Another line" >> output.txt
```

The `>>` operator appends instead of overwriting.

## Error redirection

Redirect standard error:

```bash
command 2> errors.txt
```

Append errors:

```bash
command 2>> errors.txt
```

Redirect standard output and standard error:

```bash
command > output.txt 2>&1
```

Modern Bash also supports:

```bash
command &> output.txt
```

Discard standard output:

```bash
command > /dev/null
```

Discard standard error:

```bash
command 2>/dev/null
```

Discard both:

```bash
command &>/dev/null
```

## Input redirection

Read input from a file:

```bash
sort < names.txt
```

## Pipes

A pipe (`|`) passes one command's standard output into another command's standard input.

Example:

```bash
cat file.txt | grep "admin"
```

A more efficient version:

```bash
grep "admin" file.txt
```

List processes and filter for SSH:

```bash
ps aux | grep ssh
```

Count files:

```bash
ls | wc -l
```

Search command output:

```bash
find /etc -type f | grep ssh
```

## Tee

Display output and save it simultaneously:

```bash
ls -la | tee output.txt
```

Append instead of overwrite:

```bash
ls -la | tee -a output.txt
```

Useful when you want to see command output while keeping a record.

## Here documents

Pass multiple lines of input to a command:

```bash
cat <<EOF
Hello
This is Bash
EOF
```

Write content directly into a file:

```bash
cat <<EOF > config.txt
HOST=127.0.0.1
PORT=8080
EOF
```

Quoted delimiter prevents parameter expansion:

```bash
cat <<'EOF'
This will display $HOME literally.
EOF
```

## Here strings

Pass a single string as standard input:

```bash
grep "admin" <<< "admin user"
```

---

# 8. Searching and Filtering Text

## grep

Search for text:

```bash
grep "admin" file.txt
```

Case-insensitive:

```bash
grep -i "admin" file.txt
```

Show line numbers:

```bash
grep -n "admin" file.txt
```

Search recursively:

```bash
grep -r "password" /etc/
```

Search while ignoring case recursively:

```bash
grep -ri "password" /etc/
```

Invert matching:

```bash
grep -v "error" file.txt
```

Show only matching filenames:

```bash
grep -rl "admin" .
```

Count matching lines:

```bash
grep -c "admin" file.txt
```

Use extended regular expressions:

```bash
grep -E "error|warning|failed" log.txt
```

Match complete words:

```bash
grep -w "root" file.txt
```

Show context around matches:

```bash
grep -C 3 "error" log.txt
```

Show lines before a match:

```bash
grep -B 3 "error" log.txt
```

Show lines after a match:

```bash
grep -A 3 "error" log.txt
```

## cut

Extract specific columns or character positions.

Extract the first field:

```bash
cut -d ":" -f 1 /etc/passwd
```

Extract the first and third fields:

```bash
cut -d ":" -f 1,3 /etc/passwd
```

Extract characters:

```bash
cut -c 1-5 file.txt
```

## sort

Sort lines alphabetically:

```bash
sort file.txt
```

Reverse sorting:

```bash
sort -r file.txt
```

Numeric sorting:

```bash
sort -n numbers.txt
```

Sort and remove duplicates:

```bash
sort -u file.txt
```

## uniq

Remove adjacent duplicate lines:

```bash
uniq file.txt
```

Count repeated lines:

```bash
uniq -c file.txt
```

Remember that `uniq` only detects adjacent duplicates. Usually combine it with `sort`:

```bash
sort file.txt | uniq -c
```

## tr

Translate or delete characters.

Convert lowercase to uppercase:

```bash
echo "hello" | tr 'a-z' 'A-Z'
```

Convert uppercase to lowercase:

```bash
echo "HELLO" | tr 'A-Z' 'a-z'
```

Replace spaces with underscores:

```bash
echo "hello world" | tr ' ' '_'
```

Delete numbers:

```bash
echo "abc123" | tr -d '0-9'
```

## sed

Stream editor for modifying text.

Replace the first occurrence on each line:

```bash
sed 's/old/new/' file.txt
```

Replace all occurrences on each line:

```bash
sed 's/old/new/g' file.txt
```

Edit a file in place:

```bash
sed -i 's/old/new/g' file.txt
```

Print a specific line:

```bash
sed -n '5p' file.txt
```

Print a range:

```bash
sed -n '5,10p' file.txt
```

Delete a line:

```bash
sed '5d' file.txt
```

## awk

A powerful text-processing language.

Print the first field:

```bash
awk '{print $1}' file.txt
```

Print the second field:

```bash
awk '{print $2}' file.txt
```

Use a custom delimiter:

```bash
awk -F: '{print $1}' /etc/passwd
```

Print multiple fields:

```bash
awk '{print $1, $3}' file.txt
```

Print lines matching a condition:

```bash
awk '$3 > 1000 {print $1}' /etc/passwd
```

Print line numbers:

```bash
awk '{print NR, $0}' file.txt
```

Calculate the sum of a numeric column:

```bash
awk '{sum += $1} END {print sum}' numbers.txt
```

---

# 9. Variables and Environment Variables

Variables store values that can be reused.

## Creating variables

```bash
name="Bash"
```

Display a variable:

```bash
echo "$name"
```

Important: Do not put spaces around the assignment operator.

Correct:

```bash
name="Bash"
```

Incorrect:

```bash
name = "Bash"
```

## Variable expansion

```bash
name="Linux"

echo "I use $name"
```

Output:

```text
I use Linux
```

Use braces when needed:

```bash
name="Linux"

echo "${name}System"
```

Output:

```text
LinuxSystem
```

## Read-only variables

```bash
readonly PI=3.14159
```

A readonly variable cannot be reassigned during the shell session.

## Unset variables

```bash
unset name
```

## Environment variables

Environment variables are variables exported to child processes.

Example:

```bash
export NAME="Bash"
```

Display environment variables:

```bash
printenv
```

Display a specific variable:

```bash
echo "$PATH"
```

Common environment variables:

| Variable   | Description                |
| ---------- | -------------------------- |
| `HOME`     | User's home directory      |
| `USER`     | Current username           |
| `SHELL`    | Configured login shell     |
| `PATH`     | Executable search paths    |
| `PWD`      | Current working directory  |
| `OLDPWD`   | Previous working directory |
| `HOSTNAME` | System hostname            |
| `LANG`     | Locale configuration       |
| `EDITOR`   | Preferred text editor      |
| `TERM`     | Terminal type              |

## PATH

`PATH` tells the shell where to search for executables.

Display:

```bash
echo "$PATH"
```

Add a directory temporarily:

```bash
export PATH="$PATH:$HOME/bin"
```

Add a directory at the beginning:

```bash
export PATH="$HOME/bin:$PATH"
```

This changes the PATH for the current shell and its child processes.

---

# 10. Quoting and Expansion

Understanding quoting is essential for writing correct Bash commands.

## Single quotes

Single quotes preserve literal characters.

```bash
name="Linux"

echo '$name'
```

Output:

```text
$name
```

Variable expansion does not happen inside single quotes.

## Double quotes

Double quotes allow variable expansion and command substitution.

```bash
name="Linux"

echo "I use $name"
```

Output:

```text
I use Linux
```

Double quotes also preserve spaces in expanded variables.

```bash
file="my document.txt"

cat "$file"
```

Without quotes, the shell may interpret the filename as multiple arguments.

## Backslash escaping

A backslash escapes special characters.

```bash
echo "Hello \$USER"
```

Output:

```text
Hello $USER
```

## Wildcards

| Pattern | Meaning                         |
| ------- | ------------------------------- |
| `*`     | Any number of characters        |
| `?`     | Exactly one character           |
| `[abc]` | One of the specified characters |
| `[0-9]` | One character in the range      |

Examples:

```bash
ls *.txt
```

```bash
ls file?.txt
```

```bash
ls [abc]*
```

Wildcards are expanded by the shell before the command receives its arguments.

## Brace expansion

Generate multiple strings:

```bash
echo file{1,2,3}.txt
```

Output:

```text
file1.txt file2.txt file3.txt
```

Generate a sequence:

```bash
echo {1..10}
```

Generate a range with a step:

```bash
echo {0..20..2}
```

Create directories:

```bash
mkdir -p project/{src,include,tests,docs}
```

## Tilde expansion

```bash
echo ~
```

Expands to the current user's home directory.

---

# 11. Command Substitution

Command substitution allows you to use the output of a command as a value.

Preferred syntax:

```bash
current_date=$(date)
```

Display:

```bash
echo "$current_date"
```

Another example:

```bash
files=$(ls)
```

```bash
echo "$files"
```

Use command substitution in strings:

```bash
echo "Today is $(date +%Y-%m-%d)"
```

Avoid the older backtick syntax:

```bash
date=`date`
```

The modern `$()` syntax is easier to read and supports nesting more naturally.

## Process substitution

Process substitution provides command output as a temporary file-like input.

Example:

```bash
diff <(sort file1.txt) <(sort file2.txt)
```

This compares the sorted contents of two files without creating separate sorted files.

---

# 12. Arithmetic Operations

Bash supports integer arithmetic.

## Arithmetic expansion

```bash
a=10
b=5

echo $((a + b))
```

Operations:

| Operator | Meaning          |
| -------- | ---------------- |
| `+`      | Addition         |
| `-`      | Subtraction      |
| `*`      | Multiplication   |
| `/`      | Integer division |
| `%`      | Modulo           |
| `**`     | Exponentiation   |

Examples:

```bash
echo $((10 + 5))
echo $((10 - 5))
echo $((10 * 5))
echo $((10 / 5))
echo $((10 % 3))
echo $((2 ** 3))
```

## Increment and decrement

```bash
count=0

((count++))
((count--))
```

Alternative:

```bash
count=$((count + 1))
```

## Assigning arithmetic results

```bash
a=10
b=20

result=$((a + b))

echo "$result"
```

**Note:** Bash arithmetic uses integers by default. It does not provide ordinary floating-point arithmetic.

For decimal calculations, use tools such as `bc` or another appropriate language.

---

# 13. Conditional Statements

Conditional statements allow scripts to make decisions.

## if statement

```bash
if [ "$USER" = "root" ]; then
    echo "Running as root"
fi
```

## if / else

```bash
if [ -f file.txt ]; then
    echo "File exists"
else
    echo "File does not exist"
fi
```

## if / elif / else

```bash
if [ "$USER" = "root" ]; then
    echo "Root user"
elif [ "$USER" = "admin" ]; then
    echo "Admin user"
else
    echo "Regular user"
fi
```

## Test operators

### File tests

| Operator | Meaning                      |
| -------- | ---------------------------- |
| `-e`     | Path exists                  |
| `-f`     | Regular file                 |
| `-d`     | Directory                    |
| `-r`     | Readable                     |
| `-w`     | Writable                     |
| `-x`     | Executable                   |
| `-s`     | File exists and is not empty |
| `-L`     | Symbolic link                |

Examples:

```bash
[ -f file.txt ]
```

```bash
[ -d /etc ]
```

```bash
[ -x script.sh ]
```

### String tests

| Operator | Meaning               |
| -------- | --------------------- |
| `=`      | Strings are equal     |
| `!=`     | Strings are different |
| `-z`     | String is empty       |
| `-n`     | String is not empty   |

Examples:

```bash
if [ -z "$name" ]; then
    echo "Name is empty"
fi
```

```bash
if [ "$name" = "Linux" ]; then
    echo "Match"
fi
```

### Numeric comparisons

| Operator | Meaning               |
| -------- | --------------------- |
| `-eq`    | Equal                 |
| `-ne`    | Not equal             |
| `-gt`    | Greater than          |
| `-ge`    | Greater than or equal |
| `-lt`    | Less than             |
| `-le`    | Less than or equal    |

Example:

```bash
if [ "$age" -ge 18 ]; then
    echo "Adult"
fi
```

## Double brackets

Bash supports `[[ ... ]]`, which provides more advanced conditional testing.

```bash
if [[ "$name" == "Linux" ]]; then
    echo "Match"
fi
```

Pattern matching:

```bash
if [[ "$file" == *.txt ]]; then
    echo "Text file"
fi
```

Regular expression matching:

```bash
if [[ "$email" =~ ^[^@]+@[^@]+\.[^@]+$ ]]; then
    echo "Valid-looking email format"
fi
```

`[[ ... ]]` is a Bash keyword, not a portable POSIX shell construct.

## Logical operators

Using `[[ ... ]]`:

```bash
if [[ "$age" -ge 18 && "$active" == "yes" ]]; then
    echo "Condition satisfied"
fi
```

Logical OR:

```bash
if [[ "$user" == "root" || "$user" == "admin" ]]; then
    echo "Privileged account name"
fi
```

Negation:

```bash
if [[ ! -f file.txt ]]; then
    echo "File missing"
fi
```

## case statement

Useful when comparing a variable against multiple possible values.

```bash
case "$choice" in
    start)
        echo "Starting"
        ;;
    stop)
        echo "Stopping"
        ;;
    restart)
        echo "Restarting"
        ;;
    *)
        echo "Unknown option"
        ;;
esac
```

---

# 14. Loops

Loops repeat commands.

## for loop

```bash
for name in Alice Bob Charlie; do
    echo "$name"
done
```

Loop through files:

```bash
for file in *.txt; do
    echo "$file"
done
```

Numeric range:

```bash
for i in {1..5}; do
    echo "$i"
done
```

C-style loop:

```bash
for ((i = 0; i < 5; i++)); do
    echo "$i"
done
```

## while loop

```bash
count=1

while [[ "$count" -le 5 ]]; do
    echo "$count"
    ((count++))
done
```

A loop that reads a file:

```bash
while IFS= read -r line; do
    echo "$line"
done < file.txt
```

`IFS=` prevents leading and trailing whitespace from being removed.

`read -r` prevents backslashes from being interpreted as escape characters.

## until loop

Runs until the condition becomes true.

```bash
count=1

until [[ "$count" -gt 5 ]]; do
    echo "$count"
    ((count++))
done
```

## break

Exit a loop:

```bash
for i in {1..10}; do
    if [[ "$i" -eq 5 ]]; then
        break
    fi

    echo "$i"
done
```

## continue

Skip the current iteration:

```bash
for i in {1..5}; do
    if [[ "$i" -eq 3 ]]; then
        continue
    fi

    echo "$i"
done
```

---

# 15. Functions

Functions allow you to group reusable commands.

## Define a function

```bash
greet() {
    echo "Hello"
}
```

Call it:

```bash
greet
```

## Function parameters

```bash
greet() {
    echo "Hello, $1"
}

greet "Alice"
```

Output:

```text
Hello, Alice
```

## Multiple parameters

```bash
show_info() {
    echo "Name: $1"
    echo "Age: $2"
}

show_info "Alice" 25
```

## Return values

Bash functions return an exit status, not an ordinary string value.

```bash
check_file() {
    [[ -f "$1" ]]
}

if check_file "file.txt"; then
    echo "File exists"
fi
```

## Return a string through stdout

```bash
get_date() {
    date +%Y-%m-%d
}

today=$(get_date)

echo "$today"
```

---

# 16. Arrays

Arrays allow you to store multiple values in one variable.

## Indexed arrays

```bash
tools=("nmap" "gobuster" "curl" "netcat")
```

Access an element:

```bash
echo "${tools[0]}"
```

Output:

```text
nmap
```

Access all elements:

```bash
echo "${tools[@]}"
```

Get the number of elements:

```bash
echo "${#tools[@]}"
```

Get array indexes:

```bash
echo "${!tools[@]}"
```

## Iterate over an array

```bash
for tool in "${tools[@]}"; do
    echo "$tool"
done
```

## Add elements

```bash
tools+=("searchsploit")
```

## Associative arrays

Associative arrays use string keys.

```bash
declare -A ports

ports[ssh]=22
ports[http]=80
ports[https]=443
```

Access values:

```bash
echo "${ports[ssh]}"
```

Iterate over keys:

```bash
for service in "${!ports[@]}"; do
    echo "$service: ${ports[$service]}"
done
```

---

# 17. Input and Output

## read

Get user input:

```bash
read -r name

echo "Hello, $name"
```

Display a prompt:

```bash
read -r -p "Enter your name: " name
```

Silent input:

```bash
read -r -s -p "Enter password: " password
echo
```

`-s` prevents the input from being displayed.

Avoid storing real passwords in shell history, command arguments, or logs.

## printf

Formatted output:

```bash
printf "Hello %s\n" "Linux"
```

Integer:

```bash
printf "Port: %d\n" 443
```

Decimal formatting:

```bash
printf "Value: %.2f\n" 3.14159
```

Display variables in a table-like format:

```bash
printf "%-15s %s\n" "Service" "Port"
printf "%-15s %s\n" "SSH" "22"
printf "%-15s %s\n" "HTTP" "80"
```

`printf` is generally more predictable than `echo` for formatted output.

---

# 18. Exit Codes and Error Handling

Every process returns an exit status when it finishes.

By convention:

| Exit code | Meaning                   |
| --------- | ------------------------- |
| `0`       | Success                   |
| Nonzero   | Failure or another status |

## Check the last exit code

```bash
ls
echo $?
```

## Use exit codes in conditions

```bash
if grep -q "admin" file.txt; then
    echo "Found"
else
    echo "Not found"
fi
```

The `-q` option suppresses normal output while still returning a status.

## Exit a script

```bash
exit 0
```

Failure:

```bash
exit 1
```

## set -e

```bash
set -e
```

Causes Bash to exit when certain commands fail.

However, `set -e` has exceptions involving conditionals, pipelines, functions, and other contexts. Do not treat it as complete error handling.

## set -u

```bash
set -u
```

Treats expansion of unset variables as an error.

## set -o pipefail

```bash
set -o pipefail
```

Makes a pipeline return a failure status if a command in the pipeline fails, rather than reporting only the last command's status.

Common script setting:

```bash
set -euo pipefail
```

Use this carefully. Understand the behavior of each option and explicitly handle expected failures.

## Error handling with a conditional

```bash
if mkdir project; then
    echo "Directory created"
else
    echo "Could not create directory"
    exit 1
fi
```

---

# 19. Process Management

## List processes

```bash
ps
```

Detailed process list:

```bash
ps aux
```

Show processes in tree form:

```bash
ps -ef --forest
```

## Monitor processes

```bash
top
```

Alternative:

```bash
htop
```

## Find a process

```bash
pgrep ssh
```

Display process details:

```bash
pgrep -a ssh
```

Search with:

```bash
ps aux | grep ssh
```

## Kill a process

Terminate using PID:

```bash
kill 1234
```

Force termination:

```bash
kill -9 1234
```

Use `SIGKILL` only when normal termination is insufficient.

List signals:

```bash
kill -l
```

## Background processes

Run a command in the background:

```bash
sleep 60 &
```

Display jobs:

```bash
jobs
```

Bring a job to the foreground:

```bash
fg
```

Send a job to the background:

```bash
bg
```

Suspend a foreground job:

```text
Ctrl+Z
```

Terminate a foreground command:

```text
Ctrl+C
```

## nohup

Keep a command running after the terminal closes:

```bash
nohup ./script.sh &
```

## Process substitution and job control

Display background jobs with their identifiers:

```bash
jobs -l
```

Wait for background jobs:

```bash
wait
```

Wait for a specific PID:

```bash
wait 1234
```

---

# 20. Permissions and Ownership

## Understand file permissions

Example:

```text
-rwxr-xr--
```

Breakdown:

| Part  | Meaning                  |
| ----- | ------------------------ |
| `-`   | Regular file             |
| `rwx` | Owner permissions        |
| `r-x` | Group permissions        |
| `r--` | Other users' permissions |

Permission values:

| Permission    | Numeric value |
| ------------- | ------------: |
| Read (`r`)    |             4 |
| Write (`w`)   |             2 |
| Execute (`x`) |             1 |

## chmod

Give the owner read, write, and execute permissions:

```bash
chmod 700 script.sh
```

Give everyone read and execute permissions:

```bash
chmod 755 script.sh
```

Give everyone read permission:

```bash
chmod 644 file.txt
```

Symbolic permissions:

```bash
chmod u+x script.sh
```

Remove write permission for others:

```bash
chmod o-w file.txt
```

## chown

Change file owner:

```bash
sudo chown user file.txt
```

Change owner and group:

```bash
sudo chown user:group file.txt
```

Recursive ownership change:

```bash
sudo chown -R user:group directory/
```

## umask

Display current umask:

```bash
umask
```

Set a temporary umask:

```bash
umask 027
```

The umask controls which permission bits are removed from newly created files and directories.

---

# 21. Networking Commands

These commands are useful for Linux administration and authorized penetration testing.

## Network interfaces

```bash
ip addr
```

Short form:

```bash
ip a
```

Display interfaces:

```bash
ip link
```

Display routes:

```bash
ip route
```

## Connectivity

Ping a host:

```bash
ping 192.168.1.1
```

Limit the number of packets:

```bash
ping -c 4 192.168.1.1
```

Trace network route:

```bash
traceroute example.com
```

Alternative:

```bash
tracepath example.com
```

## DNS

Resolve a domain:

```bash
getent hosts example.com
```

Using `dig`:

```bash
dig example.com
```

Query a specific record:

```bash
dig example.com A
```

Query MX records:

```bash
dig example.com MX
```

Query TXT records:

```bash
dig example.com TXT
```

## Connections and listening ports

Display listening sockets:

```bash
ss -tuln
```

Include process information:

```bash
sudo ss -tulpn
```

Options:

| Option | Meaning                     |
| ------ | --------------------------- |
| `-t`   | TCP                         |
| `-u`   | UDP                         |
| `-l`   | Listening                   |
| `-n`   | Numeric addresses and ports |
| `-p`   | Process information         |

## cURL

Make an HTTP request:

```bash
curl https://example.com
```

Display response headers:

```bash
curl -I https://example.com
```

Verbose request:

```bash
curl -v https://example.com
```

Save output:

```bash
curl -o page.html https://example.com
```

Follow redirects:

```bash
curl -L https://example.com
```

## Netcat

Connect to a TCP service:

```bash
nc 192.168.1.100 80
```

Check a port:

```bash
nc -zv 192.168.1.100 22
```

Listen on a port:

```bash
nc -lv 4444
```

Use Netcat only within authorized environments.

## Nmap

Basic scan:

```bash
nmap 192.168.1.100
```

Service detection:

```bash
nmap -sV 192.168.1.100
```

Save output:

```bash
nmap -oN scan.txt 192.168.1.100
```

---

# 22. Compression and Archives

## tar

Create a tar archive:

```bash
tar -cf archive.tar directory/
```

Create a gzip-compressed archive:

```bash
tar -czf archive.tar.gz directory/
```

Extract:

```bash
tar -xf archive.tar
```

Extract gzip archive:

```bash
tar -xzf archive.tar.gz
```

List archive contents:

```bash
tar -tf archive.tar
```

Extract into a specific directory:

```bash
tar -xzf archive.tar.gz -C /tmp/
```

## gzip

Compress:

```bash
gzip file.txt
```

Decompress:

```bash
gunzip file.txt.gz
```

## zip

Create ZIP archive:

```bash
zip archive.zip file1.txt file2.txt
```

Compress a directory:

```bash
zip -r archive.zip directory/
```

Extract:

```bash
unzip archive.zip
```

List archive contents:

```bash
unzip -l archive.zip
```

---

# 23. Bash Scripting

Bash scripting allows you to automate command-line tasks.

## Create a script

Create a file:

```bash
touch script.sh
```

Open it in an editor:

```bash
nvim script.sh
```

## Shebang

A shebang specifies the interpreter used to execute a script.

```bash
#!/usr/bin/env bash
```

This asks the environment to locate Bash through PATH.

## Basic script

```bash
#!/usr/bin/env bash

echo "Hello from Bash"
echo "Current user: $USER"
echo "Current directory: $PWD"
```

## Make the script executable

```bash
chmod +x script.sh
```

Run it:

```bash
./script.sh
```

Alternatively:

```bash
bash script.sh
```

The second approach explicitly invokes Bash and does not require the executable bit.

## Script arguments

Example:

```bash
#!/usr/bin/env bash

echo "First argument: $1"
echo "Second argument: $2"
```

Run:

```bash
./script.sh hello world
```

Output:

```text
First argument: hello
Second argument: world
```

## Special parameters

| Parameter | Meaning                                      |
| --------- | -------------------------------------------- |
| `$0`      | Script name                                  |
| `$1`      | First argument                               |
| `$2`      | Second argument                              |
| `$#`      | Number of arguments                          |
| `$@`      | All arguments as separate words              |
| `$*`      | All arguments as a combined word when quoted |
| `$?`      | Exit status of previous command              |
| `$$`      | Current shell PID                            |
| `$!`      | PID of most recently backgrounded process    |

Prefer:

```bash
for arg in "$@"; do
    echo "$arg"
done
```

This preserves argument boundaries.

## Validate arguments

```bash
#!/usr/bin/env bash

if [[ $# -lt 1 ]]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

file="$1"

if [[ ! -f "$file" ]]; then
    echo "File does not exist"
    exit 1
fi

echo "Processing: $file"
```

## getopts

Parse command-line options.

```bash
#!/usr/bin/env bash

while getopts ":u:p:" opt; do
    case "$opt" in
        u)
            user="$OPTARG"
            ;;
        p)
            port="$OPTARG"
            ;;
        :)
            echo "Option -$OPTARG requires an argument"
            exit 1
            ;;
        \?)
            echo "Invalid option: -$OPTARG"
            exit 1
            ;;
    esac
done

echo "User: ${user:-not provided}"
echo "Port: ${port:-not provided}"
```

Run:

```bash
./script.sh -u admin -p 443
```

---

# 24. Debugging and Script Safety

## Bash syntax checking

Check syntax without executing:

```bash
bash -n script.sh
```

## Debug mode

Execute with tracing:

```bash
bash -x script.sh
```

Enable tracing inside a script:

```bash
set -x
```

Disable tracing:

```bash
set +x
```

## Print commands before execution

```bash
set -v
```

Disable:

```bash
set +v
```

## ShellCheck

ShellCheck is a static analysis tool for shell scripts.

It identifies common mistakes, unsafe patterns, and portability issues.

Run:

```bash
shellcheck script.sh
```

Website:

https://www.shellcheck.net/

## Safer scripting habits

Use:

```bash
#!/usr/bin/env bash
set -euo pipefail
```

But remember that these options are not a substitute for proper error handling.

Additional recommendations:

- Quote variable expansions.
- Validate user input.
- Avoid unnecessary use of `eval`.
- Avoid running scripts as root unless required.
- Use absolute paths where appropriate.
- Check command exit statuses.
- Handle missing files and directories.
- Avoid storing credentials in scripts.
- Review destructive commands before execution.
- Use ShellCheck.

### Quoting variables

Risky:

```bash
rm -rf $directory
```

Safer:

```bash
rm -rf -- "$directory"
```

The `--` ends option parsing, but it does not make an incorrect or untrusted path safe. Validate the path before deleting anything.

---

# 25. Useful Bash Shortcuts

## Command-line editing

| Shortcut | Action                            |
| -------- | --------------------------------- |
| `Ctrl+A` | Beginning of line                 |
| `Ctrl+E` | End of line                       |
| `Ctrl+U` | Delete before cursor              |
| `Ctrl+K` | Delete after cursor               |
| `Ctrl+W` | Delete previous word              |
| `Alt+B`  | Move backward one word            |
| `Alt+F`  | Move forward one word             |
| `Ctrl+L` | Clear terminal                    |
| `Ctrl+C` | Interrupt current command         |
| `Ctrl+Z` | Suspend current process           |
| `Ctrl+D` | End input / exit shell            |
| `Ctrl+R` | Search command history            |
| `!!`     | Repeat previous command           |
| `!$`     | Last argument of previous command |

## History

Display history:

```bash
history
```

Display the last 20 commands:

```bash
history 20
```

Search history:

```bash
history | grep nmap
```

Execute a previous command by history number:

```bash
!123
```

Clear history:

```bash
history -c
```

## Aliases

Create an alias:

```bash
alias ll='ls -lah'
```

List aliases:

```bash
alias
```

Remove an alias:

```bash
unalias ll
```

Persist aliases by placing them in your Bash configuration file, commonly:

```text
~/.bashrc
```

Reload:

```bash
source ~/.bashrc
```

## Useful aliases

```bash
alias ll='ls -lah'
alias la='ls -A'
alias grep='grep --color=auto'
alias c='clear'
alias ..='cd ..'
alias ...='cd ../..'
```

---

# 26. Cybersecurity and Pentesting Applications

Bash is particularly useful during authorized security assessments because it allows you to combine Linux utilities into repeatable workflows.

## Identify the current user

```bash
whoami
id
```

## Identify system information

```bash
uname -a
```

```bash
cat /etc/os-release
```

## Identify listening services

```bash
ss -tulpn
```

## Search for interesting files

```bash
find /home -type f -name "*.conf" 2>/dev/null
```

## Search configuration files

```bash
grep -ri "server_name" /etc/nginx/ 2>/dev/null
```

## Identify SUID files

```bash
find / -type f -perm -4000 2>/dev/null
```

## Identify SGID files

```bash
find / -type f -perm -2000 2>/dev/null
```

## Identify files writable by the current user

```bash
find / -type f -writable 2>/dev/null
```

## Identify scheduled tasks

```bash
crontab -l
```

Inspect system cron directories:

```bash
ls -la /etc/cron*
```

## Inspect running processes

```bash
ps aux
```

## Inspect environment variables

```bash
env
```

Be careful when sharing environment output: it may contain credentials or tokens.

## Inspect user accounts

```bash
cat /etc/passwd
```

Display usernames:

```bash
cut -d: -f1 /etc/passwd
```

## Inspect network configuration

```bash
ip a
ip route
ss -tulpn
```

## Filter scan output

For an authorized Nmap scan:

```bash
grep -E "open|filtered" scan.txt
```

Extract IP addresses from a text file containing one target per line:

```bash
while IFS= read -r ip; do
    printf 'Target: %s\n' "$ip"
done < targets.txt
```

These examples are for local system administration and authorized lab analysis. Do not use enumeration or scanning commands against systems without permission.

---

# 27. Practical Script Examples

## Example 1: System information script

```bash
#!/usr/bin/env bash

echo "===== SYSTEM INFORMATION ====="

echo "Hostname: $(hostname)"
echo "User: $(whoami)"
echo "Kernel: $(uname -r)"
echo "Architecture: $(uname -m)"
echo "Date: $(date)"
echo "Current directory: $PWD"
```

## Example 2: File checker

```bash
#!/usr/bin/env bash

read -r -p "Enter filename: " file

if [[ -f "$file" ]]; then
    echo "File exists"
    echo "Size: $(stat -c%s "$file") bytes"
else
    echo "File does not exist"
fi
```

## Example 3: Directory organizer

```bash
#!/usr/bin/env bash

set -euo pipefail

directory="${1:-.}"

if [[ ! -d "$directory" ]]; then
    echo "Directory not found: $directory"
    exit 1
fi

mkdir -p "$directory"/{images,documents,archives}

echo "Created directory structure inside: $directory"
```

Run:

```bash
./organizer.sh ~/Downloads
```

## Example 4: Port list processor

This example processes a local list of port numbers. It does not scan any network.

```bash
#!/usr/bin/env bash

ports=(22 80 443 8080 3306)

for port in "${ports[@]}"; do
    echo "Port: $port"
done
```

## Example 5: Log analyzer

```bash
#!/usr/bin/env bash

set -euo pipefail

logfile="${1:-}"

if [[ -z "$logfile" || ! -f "$logfile" ]]; then
    echo "Usage: $0 <logfile>"
    exit 1
fi

echo "===== LOG SUMMARY ====="

echo "Total lines:"
wc -l < "$logfile"

echo "Error occurrences:"
grep -ci "error" "$logfile" || true

echo "Warning occurrences:"
grep -ci "warning" "$logfile" || true

echo "Recent entries:"
tail -n 10 "$logfile"
```

## Example 6: Simple backup script

```bash
#!/usr/bin/env bash

set -euo pipefail

source_dir="${1:-}"
backup_dir="${2:-}"

if [[ -z "$source_dir" || -z "$backup_dir" ]]; then
    echo "Usage: $0 <source_directory> <backup_directory>"
    exit 1
fi

if [[ ! -d "$source_dir" ]]; then
    echo "Source directory does not exist"
    exit 1
fi

mkdir -p "$backup_dir"

timestamp=$(date +%Y%m%d_%H%M%S)
archive="$backup_dir/backup_$timestamp.tar.gz"

tar -czf "$archive" -C "$(dirname "$source_dir")" "$(basename "$source_dir")"

echo "Backup created: $archive"
```

---

# 28. Quick Reference

## Navigation

| Command     | Description            |
| ----------- | ---------------------- |
| `pwd`       | Current directory      |
| `ls -la`    | List all files         |
| `cd /path`  | Change directory       |
| `cd ..`     | Parent directory       |
| `cd -`      | Previous directory     |
| `tree -L 2` | Display directory tree |

## Files

| Command                | Description        |
| ---------------------- | ------------------ |
| `touch file`           | Create file        |
| `mkdir -p dir`         | Create directories |
| `cp file dest`         | Copy file          |
| `mv file dest`         | Move or rename     |
| `rm file`              | Delete file        |
| `find . -name "*.txt"` | Find files         |

## Text processing

| Command                 | Description                |
| ----------------------- | -------------------------- |
| `cat file`              | Display file               |
| `less file`             | Read interactively         |
| `head file`             | First lines                |
| `tail file`             | Last lines                 |
| `grep pattern file`     | Search text                |
| `cut -d: -f1 file`      | Extract fields             |
| `sort file`             | Sort lines                 |
| `uniq file`             | Remove adjacent duplicates |
| `sed 's/a/b/g' file`    | Replace text               |
| `awk '{print $1}' file` | Extract first field        |

## Shell scripting

| Syntax            | Description                  |
| ----------------- | ---------------------------- |
| `$variable`       | Variable expansion           |
| `$(command)`      | Command substitution         |
| `$((expression))` | Arithmetic expansion         |
| `"$@"`            | All arguments separately     |
| `$#`              | Argument count               |
| `$?`              | Last exit status             |
| `&&`              | Execute if previous succeeds |
| `                 |                              | `   | Execute if previous fails |
| `>`               | Redirect output              |
| `>>`              | Append output                |
| `2>`              | Redirect errors              |
| `\|`              | Pipe output                  |
| `if`              | Conditional                  |
| `for`             | Iteration                    |
| `while`           | Conditional loop             |
| `case`            | Pattern matching             |
| `function`        | Reusable function            |

## Process management

| Command           | Description                   |
| ----------------- | ----------------------------- |
| `ps aux`          | List processes                |
| `top`             | Monitor processes             |
| `pgrep name`      | Find process                  |
| `kill PID`        | Send termination signal       |
| `jobs`            | List shell jobs               |
| `fg`              | Foreground job                |
| `bg`              | Background job                |
| `nohup command &` | Run independently of terminal |

## Networking

| Command          | Description        |
| ---------------- | ------------------ |
| `ip a`           | Network interfaces |
| `ip route`       | Routing table      |
| `ping -c 4 host` | Connectivity test  |
| `ss -tuln`       | Listening sockets  |
| `dig domain`     | DNS lookup         |
| `curl URL`       | HTTP request       |
| `nc host port`   | Netcat connection  |
| `nmap host`      | Network scan       |

---

# 29. Useful Resources

### Official documentation

- [GNU Bash Manual](https://www.gnu.org/software/bash/manual/bash.html)
- [GNU Bash Reference Manual](https://www.gnu.org/software/bash/manual/)
- [GNU Coreutils Manual](https://www.gnu.org/software/coreutils/manual/)
- [GNU Findutils Manual](https://www.gnu.org/software/findutils/manual/)
- [GNU Grep Manual](https://www.gnu.org/software/grep/manual/)

### Learning resources

- [Bash Guide](https://mywiki.wooledge.org/BashGuide)
- [Bash FAQ](https://mywiki.wooledge.org/BashFAQ)
- [ShellCheck](https://www.shellcheck.net/)
- [ExplainShell](https://explainshell.com/)
- [Linux Journey](https://linuxjourney.com/)

### Security and scripting

- [GTFOBins](https://gtfobins.github.io/)
- [Hack The Box](https://www.hackthebox.com/)
- [OverTheWire: Bandit](https://overthewire.org/wargames/bandit/)

---

## Final Notes

Bash is more than a command interpreter. It is a way to combine small programs into powerful workflows.

For Linux administration and cybersecurity, focus on mastering these fundamentals:

1. Filesystem navigation and manipulation.
2. Redirection and pipelines.
3. Text processing with `grep`, `sed`, and `awk`.
4. Variables, quoting, and expansion.
5. Conditional statements and loops.
6. Functions and script arguments.
7. Exit codes and error handling.
8. Process and network management.

**A good Bash user understands not only which command to execute, but also how input, output, processes, and the shell interact behind the scenes.**
