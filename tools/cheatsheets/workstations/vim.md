# vi / Vim / Neovim Cheatsheet

> A practical reference for modal text editing, navigation, file management, editing operations, registers, macros, configuration, and modern Neovim workflows.

## Table of Contents

1. [Introduction](#1-introduction)
2. [Understanding vi, Vim, and Neovim](#2-understanding-vi-vim-and-neovim)
3. [Installation](#3-installation)
4. [Understanding Vim Modes](#4-understanding-vim-modes)
5. [Basic Usage](#5-basic-usage)
6. [Navigation](#6-navigation)
7. [Editing Text](#7-editing-text)
8. [Operators and Text Objects](#8-operators-and-text-objects)
9. [Visual Mode](#9-visual-mode)
10. [Searching](#10-searching)
11. [Replacing Text](#11-replacing-text)
12. [Working with Files](#12-working-with-files)
13. [Buffers, Windows, and Tabs](#13-buffers-windows-and-tabs)
14. [Registers and the Clipboard](#14-registers-and-the-clipboard)
15. [Undo, Redo, and Recovery](#15-undo-redo-and-recovery)
16. [Marks and Jumps](#16-marks-and-jumps)
17. [Macros](#17-macros)
18. [Folding](#18-folding)
19. [Command-Line Mode](#19-command-line-mode)
20. [Useful Ex Commands](#20-useful-ex-commands)
21. [Configuration](#21-configuration)
22. [Vimscript and Neovim Lua](#22-vimscript-and-neovim-lua)
23. [Plugins and Modern Features](#23-plugins-and-modern-features)
24. [Terminal Integration](#24-terminal-integration)
25. [Diff Mode](#25-diff-mode)
26. [Practical Workflows](#26-practical-workflows)
27. [Troubleshooting](#27-troubleshooting)
28. [Quick Reference](#28-quick-reference)
29. [References](#29-references)

---

## 1. Introduction

### What are vi, Vim, and Neovim?

They are terminal-oriented text editors built around the concept of **modal editing**.

Unlike conventional text editors, where most keyboard input inserts characters, vi-family editors use different modes for different tasks.

For example:

- Navigate through a file without touching the mouse.
- Edit text using keyboard commands.
- Select and manipulate blocks of text.
- Search and replace using regular expressions.
- Execute shell commands without leaving the editor.
- Manage multiple files and editing windows.

### Why learn modal editing?

Modal editing can be particularly useful for:

- Linux system administration.
- Editing configuration files over SSH.
- Programming and software development.
- Editing scripts and documentation.
- Working in minimal terminal environments.
- Editing files on remote servers without a graphical interface.

You will also encounter Vim-compatible editors in many Linux environments, including recovery shells and remote machines.

### The basic philosophy

Instead of repeatedly moving your hands between the keyboard and mouse, you use keyboard commands to describe what you want to do.

For example:

```vim
dd
```

Deletes an entire line.

```vim
yy
```

Copies an entire line.

```vim
p
```

Pastes the copied or deleted text.

```vim
ciw
```

Changes the word under the cursor.

The goal is not to memorize hundreds of shortcuts. It is to understand how the editing commands fit together.

---

## 2. Understanding vi, Vim, and Neovim

### vi

`vi` is the traditional Unix text editor.

It is the original editor in this family and is still found on many Unix-like systems.

However, a command named `vi` does not necessarily mean you are running the original vi implementation. It may be an alias or symlink to Vim, Neovim, BusyBox vi, or another implementation.

### Vim

Vim stands for **Vi IMproved**.

It extends the original vi editing model with features such as:

- Syntax highlighting.
- Multiple buffers.
- Split windows.
- Advanced search and substitution.
- Extensive customization.
- Scripting through Vimscript.
- Plugin support.
- Code folding.

### Neovim

Neovim is a modern fork of Vim designed to improve extensibility, maintainability, and integration with modern development tools.

It retains much of Vim's editing model and command compatibility while introducing additional capabilities.

Notable features include:

- Lua configuration and scripting.
- Built-in LSP client.
- Built-in terminal emulator.
- Tree-sitter integration.
- Improved extensibility.
- Modern asynchronous functionality.

### Comparison

| Feature             | vi                       | Vim                           | Neovim     |
| ------------------- | ------------------------ | ----------------------------- | ---------- |
| Modal editing       | Yes                      | Yes                           | Yes        |
| Basic navigation    | Yes                      | Yes                           | Yes        |
| Visual mode         | Implementation-dependent | Yes                           | Yes        |
| Syntax highlighting | Usually limited          | Yes                           | Yes        |
| Split windows       | Implementation-dependent | Yes                           | Yes        |
| Plugin support      | Limited                  | Yes                           | Yes        |
| Vimscript           | Implementation-dependent | Yes                           | Compatible |
| Lua configuration   | No                       | No native Lua API equivalent  | Yes        |
| Built-in LSP client | No                       | No equivalent built-in client | Yes        |
| Built-in terminal   | No                       | Yes, in modern Vim            | Yes        |

**Important:** The original vi specification and minimal implementations do not provide every feature listed in this document. Most commands here target modern Vim and Neovim.

### Check which editor you are using

```bash
vi --version
vim --version
nvim --version
```

Find executable locations:

```bash
command -v vi
command -v vim
command -v nvim
```

Check whether an executable is a symlink:

```bash
readlink -f "$(command -v vi)"
```

---

## 3. Installation

### Debian / Ubuntu

```bash
sudo apt update
sudo apt install vim neovim
```

### Fedora

```bash
sudo dnf install vim-enhanced neovim
```

### Arch Linux

```bash
sudo pacman -S vim neovim
```

### openSUSE

```bash
sudo zypper install vim neovim
```

### NixOS / Nix

Temporarily run Neovim:

```bash
nix shell nixpkgs#neovim
```

Install through a NixOS configuration:

```nix
environment.systemPackages = with pkgs; [
  vim
  neovim
];
```

Or through Home Manager:

```nix
programs.neovim = {
  enable = true;
  defaultEditor = true;
  viAlias = true;
  vimAlias = true;
};
```

The aliases allow you to invoke Neovim using:

```bash
vi
vim
nvim
```

Depending on your configuration, these commands may all resolve to the same Neovim installation.

### Verify installation

```bash
nvim --version
```

Display available command-line options:

```bash
nvim --help
```

---

## 4. Understanding Vim Modes

Modal editing is the most important concept to understand.

Vim and Neovim use different modes to determine how keyboard input is interpreted.

### Normal Mode

<badge color="success">Default mode</badge>

Normal mode is used for navigation and editing operations.

Examples:

```vim
h
j
k
l
```

Move the cursor.

```vim
dd
```

Delete a line.

```vim
yy
```

Copy a line.

```vim
u
```

Undo.

### Insert Mode

Insert mode is used to enter text.

Enter insert mode with:

| Command | Description                 |
| ------- | --------------------------- |
| `i`     | Insert before cursor        |
| `I`     | Insert at beginning of line |
| `a`     | Append after cursor         |
| `A`     | Append at end of line       |
| `o`     | Open a new line below       |
| `O`     | Open a new line above       |

Return to Normal mode:

```text
Esc
```

### Visual Mode

Visual mode selects text.

Enter using:

| Command  | Description              |
| -------- | ------------------------ |
| `v`      | Character-wise selection |
| `V`      | Line-wise selection      |
| `Ctrl+v` | Block-wise selection     |

### Command-Line Mode

Used to execute commands, save files, search, substitute text, and configure the editor.

Enter using:

```vim
:
```

Examples:

```vim
:w
:q
:wq
:set number
```

### Replace Mode

Replace existing characters as you type.

```vim
R
```

Press `Esc` to return to Normal mode.

### Mode transition overview

```text
             Normal Mode
             /    |    \
            /     |     \
           i      v      :
          /       |       \
         v        v        v
      Insert   Visual   Command-Line
        |        |         |
        Esc      Esc       Enter/Esc
         \        |        /
          \       |       /
             Normal Mode
```

### Check the current mode

In Vim or Neovim, the status line or mode indicator may show the current mode.

You can also execute:

```vim
:set showmode
```

---

## 5. Basic Usage

### Open a file

```bash
vim file.txt
nvim file.txt
vi file.txt
```

Open multiple files:

```bash
nvim file1.txt file2.txt file3.txt
```

Open a file at a specific line:

```bash
nvim +25 file.txt
```

Open at the first occurrence of a search pattern:

```bash
nvim +/main file.c
```

Open without loading a user configuration:

```bash
nvim --clean
```

### Create a new file

```bash
nvim newfile.txt
```

The file is not written to disk until you save it.

### Exit the editor

From Normal mode:

```vim
:q
```

Quit only if there are no unsaved changes.

Force quit:

```vim
:q!
```

Save and quit:

```vim
:wq
```

Alternative:

```vim
:x
```

Write only if changes were made, then quit.

Save without quitting:

```vim
:w
```

Save under a different filename:

```vim
:w newfile.txt
```

### Essential commands

| Command        | Description                     |
| -------------- | ------------------------------- |
| `:q`           | Quit                            |
| `:q!`          | Force quit without saving       |
| `:w`           | Save                            |
| `:wq`          | Save and quit                   |
| `:x`           | Save if changed and quit        |
| `ZZ`           | Save and quit                   |
| `ZQ`           | Quit without saving             |
| `:e file`      | Open another file               |
| `:e!`          | Reload file, discarding changes |
| `:saveas file` | Save under another name         |

---

## 6. Navigation

Navigation commands are executed in Normal mode.

### Basic movement

| Key | Description |
| --- | ----------- |
| `h` | Move left   |
| `j` | Move down   |
| `k` | Move up     |
| `l` | Move right  |

The familiar keyboard arrangement:

```text
    k
  h   l
    j
```

### Word navigation

| Command | Description              |
| ------- | ------------------------ |
| `w`     | Next word beginning      |
| `W`     | Next WORD beginning      |
| `e`     | End of current/next word |
| `E`     | End of current/next WORD |
| `b`     | Previous word beginning  |
| `B`     | Previous WORD beginning  |
| `ge`    | Previous word end        |
| `gE`    | Previous WORD end        |

**Word vs WORD:**

- A lowercase `w` treats punctuation as word separators.
- An uppercase `W` treats a sequence of non-whitespace characters as one WORD.

For example:

```text
network-admin.service
```

With `w`, Vim may treat punctuation-separated parts as separate words.

With `W`, the entire non-whitespace sequence is one WORD.

### Line navigation

| Command | Description                                     |
| ------- | ----------------------------------------------- |
| `0`     | Beginning of line                               |
| `^`     | First non-whitespace character                  |
| `$`     | End of line                                     |
| `g_`    | Last non-whitespace character                   |
| `+`     | First non-whitespace character of next line     |
| `-`     | First non-whitespace character of previous line |

### File navigation

| Command | Description              |
| ------- | ------------------------ |
| `gg`    | First line               |
| `G`     | Last line                |
| `:10`   | Go to line 10            |
| `10G`   | Go to line 10            |
| `10gg`  | Go to line 10            |
| `H`     | Top of visible screen    |
| `M`     | Middle of visible screen |
| `L`     | Bottom of visible screen |
| `%`     | Jump to matching bracket |

### Screen movement

| Command  | Description                 |
| -------- | --------------------------- |
| `Ctrl+f` | Forward one page            |
| `Ctrl+b` | Backward one page           |
| `Ctrl+d` | Down half a page            |
| `Ctrl+u` | Up half a page              |
| `Ctrl+e` | Scroll down one line        |
| `Ctrl+y` | Scroll up one line          |
| `zz`     | Center cursor line          |
| `zt`     | Place cursor line at top    |
| `zb`     | Place cursor line at bottom |

### Search-based movement

| Command   | Description                     |
| --------- | ------------------------------- |
| `f{char}` | Find character forward on line  |
| `F{char}` | Find character backward on line |
| `t{char}` | Move until character forward    |
| `T{char}` | Move until character backward   |
| `;`       | Repeat last character search    |
| `,`       | Repeat in opposite direction    |

Example:

```vim
f;
```

Move to the next semicolon on the current line.

```vim
t)
```

Move just before the next closing parenthesis.

### Movement with counts

Most movement commands accept a numeric count.

```vim
5j
```

Move down five lines.

```vim
3w
```

Move forward three words.

```vim
10G
```

Go to line ten.

```vim
2dd
```

Delete two lines.

---

## 7. Editing Text

### Insert text

| Command | Description              |
| ------- | ------------------------ |
| `i`     | Insert before cursor     |
| `I`     | Insert at line beginning |
| `a`     | Append after cursor      |
| `A`     | Append at line end       |
| `o`     | Insert line below        |
| `O`     | Insert line above        |

### Delete text

| Command | Description                       |
| ------- | --------------------------------- |
| `x`     | Delete character under cursor     |
| `X`     | Delete character before cursor    |
| `dd`    | Delete current line               |
| `D`     | Delete from cursor to line end    |
| `dw`    | Delete to next word beginning     |
| `de`    | Delete to word end                |
| `db`    | Delete backward to word beginning |
| `d$`    | Delete to end of line             |
| `d0`    | Delete to beginning of line       |

### Change text

Change means delete the selected text and enter Insert mode.

| Command | Description                                    |
| ------- | ---------------------------------------------- |
| `cc`    | Change entire line                             |
| `C`     | Change from cursor to line end                 |
| `cw`    | Change to next word beginning                  |
| `ce`    | Change to word end                             |
| `ciw`   | Change inner word                              |
| `caw`   | Change a word including surrounding whitespace |
| `s`     | Substitute character and enter Insert mode     |
| `S`     | Substitute entire line                         |

### Copy and paste

| Command | Description                 |
| ------- | --------------------------- |
| `yy`    | Copy current line           |
| `Y`     | Copy current line           |
| `yw`    | Copy to next word beginning |
| `yiw`   | Copy inner word             |
| `y$`    | Copy to end of line         |
| `p`     | Paste after cursor          |
| `P`     | Paste before cursor         |

### Replace characters

| Command   | Description                    |
| --------- | ------------------------------ |
| `r{char}` | Replace character under cursor |
| `R`       | Enter Replace mode             |
| `~`       | Toggle character case          |
| `g~iw`    | Toggle word case               |
| `guu`     | Convert line to lowercase      |
| `gUU`     | Convert line to uppercase      |

### Indentation

| Command | Description              |
| ------- | ------------------------ |
| `>>`    | Indent current line      |
| `<<`    | Unindent current line    |
| `==`    | Auto-indent current line |
| `5>>`   | Indent five lines        |
| `5<<`   | Unindent five lines      |
| `gg=G`  | Reindent entire file     |

### Join lines

```vim
J
```

Join the current line with the next line.

```vim
gJ
```

Join without inserting or adjusting whitespace.

### Repeat last change

```vim
.
```

Repeats the last change.

Example:

1. Delete a word using `dw`.
2. Move to another word.
3. Press `.` to repeat the deletion.

This is one of the most useful Normal mode commands.

---

## 8. Operators and Text Objects

One of Vim's most powerful concepts is the combination of operators and motions.

### Operators

Operators describe what to do.

| Operator | Description |
| -------- | ----------- |
| `d`      | Delete      |
| `c`      | Change      |
| `y`      | Yank (copy) |
| `>`      | Indent      |
| `<`      | Unindent    |
| `=`      | Auto-indent |
| `g~`     | Toggle case |
| `gu`     | Lowercase   |
| `gU`     | Uppercase   |

### Motions

Motions describe the range of text to operate on.

Examples:

| Motion | Description        |
| ------ | ------------------ |
| `w`    | Word movement      |
| `e`    | Word end           |
| `$`    | End of line        |
| `0`    | Beginning of line  |
| `G`    | Last line          |
| `gg`   | First line         |
| `}`    | Next paragraph     |
| `{`    | Previous paragraph |
| `%`    | Matching bracket   |

### Combining operators and motions

The general structure is:

```text
operator + motion
```

Examples:

```vim
dw
```

Delete to the next word beginning.

```vim
d$
```

Delete to the end of the line.

```vim
yG
```

Copy from the cursor to the end of the file.

```vim
c}
```

Change text until the next paragraph.

### Repeating an operator

Using an operator twice generally applies it to the current line.

```vim
dd
cc
yy
>>
<<
==
```

### Text objects

Text objects describe structured pieces of text.

They are especially useful for programming.

| Text object | Description                             |
| ----------- | --------------------------------------- |
| `iw`        | Inner word                              |
| `aw`        | A word including surrounding whitespace |
| `iW`        | Inner WORD                              |
| `aW`        | A WORD including surrounding whitespace |
| `i"`        | Inside double quotes                    |
| `a"`        | Double quotes and contents              |
| `i'`        | Inside single quotes                    |
| `a'`        | Single quotes and contents              |
| `i(`        | Inside parentheses                      |
| `a(`        | Parentheses and contents                |
| `i[`        | Inside brackets                         |
| `a[`        | Brackets and contents                   |
| `i{`        | Inside braces                           |
| `a{`        | Braces and contents                     |
| `it`        | Inside an HTML/XML tag block            |
| `at`        | HTML/XML tag block and tags             |

### Practical examples

Given:

```c
printf("Hello, world!");
```

Place the cursor inside the string.

```vim
ci"
```

Deletes the contents of the quotation marks and enters Insert mode.

```vim
di"
```

Deletes the contents without entering Insert mode.

```vim
yi"
```

Copies the contents.

Given:

```c
int main(void) {
    return 0;
}
```

Place the cursor inside the function block.

```vim
ci{
```

Changes the contents inside the braces.

```vim
da{
```

Deletes the entire brace block, including the braces.

**Remember:** The combination of operators, motions, and text objects is what makes Vim's editing language so powerful.

---

## 9. Visual Mode

Visual mode lets you select text before performing an operation.

### Enter Visual mode

| Command  | Description              |
| -------- | ------------------------ |
| `v`      | Character-wise selection |
| `V`      | Line-wise selection      |
| `Ctrl+v` | Block-wise selection     |

### Character-wise selection

```vim
v
```

Move the cursor to extend the selection.

Then:

```vim
d
```

Delete selected text.

```vim
y
```

Copy selected text.

```vim
c
```

Change selected text.

### Line-wise selection

```vim
V
```

Select the current line.

Move up or down to select additional lines.

Useful operations:

```vim
d
y
>
<
```

### Block-wise selection

```vim
Ctrl+v
```

Select a rectangular region of text.

Useful for editing multiple lines simultaneously.

Example:

```text
server1
server2
server3
```

Select the first column across all three lines, then press:

```vim
I
```

Enter text:

```text
host-
```

Press `Esc` to apply the insertion to each selected line.

Result:

```text
host-server1
host-server2
host-server3
```

### Visual selection commands

| Command | Description                                 |
| ------- | ------------------------------------------- |
| `o`     | Move to the opposite end of selection       |
| `O`     | Move to the other corner of block selection |
| `gv`    | Reselect previous visual selection          |
| `d`     | Delete selection                            |
| `y`     | Copy selection                              |
| `c`     | Change selection                            |
| `>`     | Indent selection                            |
| `<`     | Unindent selection                          |
| `~`     | Toggle case                                 |
| `u`     | Lowercase selection                         |
| `U`     | Uppercase selection                         |

---

## 10. Searching

Vim supports forward and backward searching.

### Search forward

```vim
/pattern
```

Press `Enter` to search.

### Search backward

```vim
?pattern
```

### Navigate search results

| Command | Description                           |
| ------- | ------------------------------------- |
| `n`     | Next match                            |
| `N`     | Previous match                        |
| `*`     | Search forward for word under cursor  |
| `#`     | Search backward for word under cursor |
| `g*`    | Search forward for partial word       |
| `g#`    | Search backward for partial word      |

### Search options

Enable case-insensitive searching:

```vim
:set ignorecase
```

Enable smart case:

```vim
:set smartcase
```

With both enabled:

- Searches are case-insensitive when the pattern is lowercase.
- Searches become case-sensitive when the pattern contains uppercase characters.

Make search matches highlight:

```vim
:set hlsearch
```

Enable incremental search:

```vim
:set incsearch
```

Disable search highlighting:

```vim
:nohlsearch
```

### Search current word

Place the cursor on a word:

```vim
*
```

Searches for the next occurrence.

```vim
#
```

Searches backward.

### Search within a range

Search only lines 1 through 20:

```vim
:1,20/pattern
```

Search the entire file:

```vim
:%s/pattern/replacement/g
```

---

## 11. Replacing Text

Substitution uses the following general syntax:

```vim
:[range]s/pattern/replacement/[flags]
```

### Replace first match on current line

```vim
:s/old/new/
```

### Replace all matches on current line

```vim
:s/old/new/g
```

### Replace first match on every line

```vim
:%s/old/new/
```

### Replace all matches in the file

```vim
:%s/old/new/g
```

### Replace with confirmation

```vim
:%s/old/new/gc
```

Prompts you before replacing each occurrence.

### Replace only within selected lines

```vim
:10,20s/old/new/g
```

### Replace the whole word

```vim
:%s/\<old\>/new/g
```

### Case-insensitive replacement

```vim
:%s/old/new/gi
```

### Common substitution flags

| Flag | Description                                |
| ---- | ------------------------------------------ |
| `g`  | Replace all matches on each line           |
| `c`  | Confirm each replacement                   |
| `i`  | Case-insensitive                           |
| `I`  | Case-sensitive                             |
| `n`  | Report number of matches without replacing |

### Useful examples

Replace tabs with four spaces:

```vim
:%s/\t/    /g
```

Remove trailing whitespace:

```vim
:%s/\s\+$//e
```

Remove blank lines:

```vim
:g/^$/d
```

Replace every occurrence of a word under the cursor:

```vim
:%s/\<<C-r><C-w>\>/replacement/g
```

The last example inserts the word under the cursor into the substitution pattern.

---

## 12. Working with Files

### Open a file

```vim
:e filename
```

### Open a file in the current directory

```vim
:e ./filename
```

### Reload the current file

```vim
:e!
```

This discards unsaved changes.

### Save a file

```vim
:w
```

### Save under another filename

```vim
:w filename
```

### Save a selected range

```vim
:10,20w selected-lines.txt
```

### Save the entire buffer to another file

```vim
:w backup.txt
```

### Read another file into the current buffer

```vim
:r filename
```

The contents of the specified file are inserted below the cursor line.

### Insert command output

```vim
:r !date
```

Runs the shell command and inserts its output into the current buffer.

### Change the current working directory

```vim
:cd ~/Projects
```

Display the current directory:

```vim
:pwd
```

Change directory only for the current window:

```vim
:lcd ~/Projects
```

### Display file information

```vim
:file
```

### Display the current filename

```vim
:echo expand('%:p')
```

### File path modifiers

| Expression | Description                |
| ---------- | -------------------------- |
| `%`        | Current filename           |
| `%:p`      | Full file path             |
| `%:t`      | Filename only              |
| `%:h`      | Directory containing file  |
| `%:r`      | Filename without extension |
| `%:e`      | File extension             |

Example:

```vim
:echo expand('%:p')
```

Displays the absolute path of the current file.

---

## 13. Buffers, Windows, and Tabs

Vim uses three related concepts to organize editing work.

### Buffers

A buffer is an in-memory representation of a file or editing area.

Opening multiple files creates multiple buffers.

List buffers:

```vim
:ls
```

Alternative:

```vim
:buffers
```

Switch buffers:

```vim
:bnext
:bprevious
```

Shortcuts:

```vim
:bn
:bp
```

Switch to a buffer by number:

```vim
:buffer 2
```

Switch by filename:

```vim
:buffer main.c
```

Delete a buffer:

```vim
:bdelete
```

Force delete:

```vim
:bdelete!
```

### Windows

A window is a viewport into a buffer.

One buffer can be displayed in multiple windows.

Split horizontally:

```vim
:split
```

Split vertically:

```vim
:vsplit
```

Open a specific file in a horizontal split:

```vim
:split file.c
```

Open a specific file in a vertical split:

```vim
:vsplit file.c
```

Navigate windows:

| Command     | Description           |
| ----------- | --------------------- |
| `Ctrl+w h`  | Move left             |
| `Ctrl+w j`  | Move down             |
| `Ctrl+w k`  | Move up               |
| `Ctrl+w l`  | Move right            |
| `Ctrl+w w`  | Cycle windows         |
| `Ctrl+w p`  | Previous window       |
| `Ctrl+w q`  | Close current window  |
| `Ctrl+w o`  | Close other windows   |
| `Ctrl+w =`  | Equalize window sizes |
| `Ctrl+w _`  | Maximize height       |
| `Ctrl+w \|` | Maximize width        |
| `Ctrl+w r`  | Rotate windows        |
| `Ctrl+w x`  | Exchange windows      |

Resize windows:

```vim
:resize 20
```

Set height to 20 lines.

```vim
:vertical resize 80
```

Set width to 80 columns.

### Tabs

A tab page is a collection of windows.

It is not the same thing as a buffer or a terminal tab.

Create a new tab:

```vim
:tabnew
```

Open a file in a new tab:

```vim
:tabnew file.c
```

Navigate tabs:

| Command     | Description          |
| ----------- | -------------------- |
| `gt`        | Next tab             |
| `gT`        | Previous tab         |
| `1gt`       | Go to tab 1          |
| `2gt`       | Go to tab 2          |
| `:tabfirst` | First tab            |
| `:tablast`  | Last tab             |
| `:tabclose` | Close current tab    |
| `:tabonly`  | Close all other tabs |

### Understanding the difference

| Concept  | Purpose                           |
| -------- | --------------------------------- |
| Buffer   | File or editing content in memory |
| Window   | Viewport into a buffer            |
| Tab page | Collection of windows             |

For example, one buffer can be displayed in two different windows, and those windows can belong to different tab pages.

---

## 14. Registers and the Clipboard

Registers are storage locations used by Vim for copied, deleted, and manually stored text.

They are more flexible than a conventional clipboard.

### The unnamed register

Most delete, change, and yank operations update the unnamed register.

```vim
yy
```

Copy a line.

```vim
p
```

Paste it.

### Named registers

Vim provides registers identified by letters.

Use:

```vim
"ayy
```

Copy the current line into register `a`.

Paste from register `a`:

```vim
"ap
```

Append to a named register using an uppercase letter:

```vim
"Ayy
```

This appends the copied line to register `a`.

### Important registers

| Register | Description                                   |
| -------- | --------------------------------------------- |
| `"`      | Unnamed register                              |
| `0`      | Most recent yank                              |
| `1`      | Most recent deletion/change of a line or more |
| `2-9`    | Older numbered deletion registers             |
| `a-z`    | Named registers                               |
| `A-Z`    | Append to named registers                     |
| `+`      | System clipboard, if supported                |
| `*`      | Primary selection, where supported            |
| `_`      | Black-hole register                           |
| `%`      | Current filename                              |
| `#`      | Alternate filename                            |
| `.`      | Last inserted text                            |
| `:`      | Last command-line command                     |
| `/`      | Last search pattern                           |

### View registers

```vim
:registers
```

Or:

```vim
:reg
```

View a specific register:

```vim
:reg a
```

### Use the system clipboard

Copy to the system clipboard:

```vim
"+yy
```

Paste from the system clipboard:

```vim
"+p
```

Copy a selection:

```vim
"+y
```

Whether this works depends on clipboard support in your editor build and environment.

Check clipboard support:

```vim
:version
```

Look for `+clipboard` or `-clipboard`.

In Neovim, inspect:

```vim
:checkhealth
```

### Delete without overwriting the unnamed register

```vim
"_dd
```

Deletes a line without storing it in the usual delete register.

This is useful when you want to preserve text you previously copied.

---

## 15. Undo, Redo, and Recovery

### Undo

```vim
u
```

Undo the last change.

Repeat:

```vim
3u
```

Undo three changes.

### Redo

```vim
Ctrl+r
```

Redo the last undone change.

### Undo all changes on the current line

```vim
U
```

Restores the current line to its state before the most recent change to that line, subject to Vim's undo behavior.

### Undo history

```vim
:undolist
```

Displays the undo history tree.

### Undo to a specific point

```vim
:earlier 5m
```

Go to the state from five minutes earlier, if available in the undo history.

```vim
:later 2m
```

Move forward two minutes in the undo history.

Other time units include:

- `s` — seconds
- `m` — minutes
- `h` — hours
- `d` — days

### Persistent undo

Enable persistent undo in Vim or Neovim:

```vim
set undofile
```

Specify an undo directory:

```vim
set undodir=~/.vim/undodir
```

Create the directory first:

```bash
mkdir -p ~/.vim/undodir
```

For Neovim, a common directory is:

```text
~/.local/state/nvim/undo/
```

### Swap files

Vim and Neovim can create swap files to help protect unsaved changes.

Typical files:

```text
.file.txt.swp
```

If an editor crashes, reopening the file may present recovery options.

Recover:

```bash
vim -r file.txt
```

Or:

```bash
nvim -r file.txt
```

Open without recovery:

```bash
nvim -n file.txt
```

The `-n` option disables swap-file creation for that invocation.

**Important:** Do not delete a swap file blindly. It may contain the only recoverable copy of unsaved work.

---

## 16. Marks and Jumps

Marks let you save positions in a file and return to them later.

### Set a local mark

```vim
ma
```

Sets mark `a` at the current cursor position.

Return to mark:

```vim
'a
```

Jumps to the line containing mark `a`.

```vim
`a
```

Jumps to the exact cursor position.

### Global marks

Uppercase marks can be used to navigate between files.

```vim
mA
```

Set global mark `A`.

Return:

```vim
'A
```

### Special marks

| Mark | Description                              |
| ---- | ---------------------------------------- |
| `''` | Previous position before the latest jump |
| `'.` | Last change position                     |
| `'^` | Last insertion position                  |
| `'"` | Position when the file was last exited   |
| `'<` | Start of last visual selection           |
| `'>` | End of last visual selection             |

### Jump list

Navigate backward:

```vim
Ctrl+o
```

Navigate forward:

```vim
Ctrl+i
```

Display jump history:

```vim
:jumps
```

### Change list

Navigate between previous changes:

```vim
g;
```

Navigate forward through changes:

```vim
g,
```

Display change history:

```vim
:changes
```

---

## 17. Macros

Macros allow you to record a sequence of keyboard commands and replay them.

They are useful for repetitive editing tasks.

### Record a macro

Start recording into register `a`:

```vim
qa
```

Perform the desired operations.

Stop recording:

```vim
q
```

### Replay a macro

```vim
@a
```

Replay macro `a`.

Repeat the previous macro:

```vim
@@
```

Run a macro multiple times:

```vim
10@a
```

Execute macro `a` ten times.

### Example: Add text to multiple lines

Suppose you have:

```text
server1
server2
server3
server4
```

You want to add a prefix to each line.

Record:

```vim
qa
```

Then perform:

```vim
Ihost-
Esc
j
q
```

This records the insertion and movement.

Replay:

```vim
3@a
```

The remaining lines receive the prefix.

### View macro contents

```vim
:reg a
```

### Practical uses

- Reformat repetitive configuration entries.
- Add prefixes or suffixes to multiple lines.
- Convert lists into structured formats.
- Apply repetitive editing operations.
- Automate small text transformations.

---

## 18. Folding

Folding allows you to collapse sections of text.

This is useful for source code, configuration files, and long documents.

### Enable manual folding

```vim
:set foldmethod=manual
```

Create a fold:

```vim
zf
```

Select a range in Visual mode, then press `zf`.

### Fold commands

| Command | Description      |
| ------- | ---------------- |
| `zf`    | Create fold      |
| `zo`    | Open fold        |
| `zc`    | Close fold       |
| `za`    | Toggle fold      |
| `zR`    | Open all folds   |
| `zM`    | Close all folds  |
| `zd`    | Delete fold      |
| `zE`    | Delete all folds |

### Fold methods

| Method   | Description                      |
| -------- | -------------------------------- |
| `manual` | Create folds manually            |
| `indent` | Fold based on indentation        |
| `syntax` | Fold based on syntax             |
| `expr`   | Use an expression                |
| `marker` | Use markers in the file          |
| `diff`   | Fold unchanged text in diff mode |

Example:

```vim
:set foldmethod=indent
:set foldlevel=99
```

---

## 19. Command-Line Mode

Command-line mode provides access to editor commands and Ex commands.

Enter it with:

```vim
:
```

### Command-line editing

| Key              | Description              |
| ---------------- | ------------------------ |
| `Left` / `Right` | Move within command      |
| `Home` / `End`   | Move to beginning/end    |
| `Ctrl+w`         | Delete previous word     |
| `Ctrl+u`         | Clear command line       |
| `Up` / `Down`    | Browse command history   |
| `Tab`            | Complete command or path |
| `Esc`            | Cancel command           |

### Execute shell commands

Run a shell command:

```vim
:!ls -la
```

Run another command:

```vim
:!pwd
```

### Execute a shell command and insert its output

```vim
:r !date
```

### Filter text through a shell command

Sort the current line range:

```vim
:1,10!sort
```

Sort the entire file:

```vim
:%!sort
```

Remove duplicate adjacent lines after sorting:

```vim
:%!sort -u
```

**Warning:** Shell filters replace the selected text with the command's output. Review the result before saving.

---

## 20. Useful Ex Commands

Ex commands provide powerful file, buffer, and text manipulation features.

### Display line numbers

```vim
:set number
```

Relative line numbers:

```vim
:set relativenumber
```

Disable:

```vim
:set nonumber
:set norelativenumber
```

### Show invisible characters

```vim
:set list
```

Hide them:

```vim
:set nolist
```

### Change indentation

Set tab width:

```vim
:set tabstop=4
```

Set indentation width:

```vim
:set shiftwidth=4
```

Use spaces instead of tabs:

```vim
:set expandtab
```

Use actual tab characters:

```vim
:set noexpandtab
```

### Enable automatic indentation

```vim
:set autoindent
```

Enable smart indentation:

```vim
:set smartindent
```

### Configure wrapping

```vim
:set wrap
```

Disable wrapping:

```vim
:set nowrap
```

### Display matching brackets

```vim
:set showmatch
```

### Display current settings

```vim
:set all
```

Display a specific option:

```vim
:set number?
```

### Toggle an option

```vim
:set invnumber
```

Toggles the `number` setting.

### Clear search highlighting

```vim
:nohlsearch
```

### Execute multiple commands

Separate commands with `|`:

```vim
:set number | set relativenumber | set cursorline
```

---

## 21. Configuration

Vim and Neovim use different configuration locations and support different configuration approaches.

### Vim configuration

Common location:

```text
~/.vimrc
```

Create it:

```bash
touch ~/.vimrc
```

Edit:

```bash
vim ~/.vimrc
```

### Neovim configuration

Main configuration file:

```text
~/.config/nvim/init.lua
```

Create the directory and file:

```bash
mkdir -p ~/.config/nvim
touch ~/.config/nvim/init.lua
```

Edit:

```bash
nvim ~/.config/nvim/init.lua
```

Neovim also supports Vimscript configuration through:

```text
~/.config/nvim/init.vim
```

Use either `init.lua` or `init.vim` as your primary entry point.

### Recommended basic Vim configuration

Add to `~/.vimrc`:

```vim
" ==========================================
" GENERAL SETTINGS
" ==========================================

set nocompatible
set encoding=utf-8
set fileencoding=utf-8

" ==========================================
" INTERFACE
" ==========================================

set number
set relativenumber
set cursorline
set signcolumn=yes
set scrolloff=8
set sidescrolloff=8
set showmatch

" ==========================================
" SEARCH
" ==========================================

set ignorecase
set smartcase
set incsearch
set hlsearch

" ==========================================
" INDENTATION
" ==========================================

set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set autoindent
set smartindent

" ==========================================
" EDITING
" ==========================================

set backspace=indent,eol,start
set clipboard=unnamedplus
set hidden

" ==========================================
" DISPLAY
" ==========================================

set wrap
set linebreak
set showcmd
set showmode
set termguicolors

" ==========================================
" SPLITS
" ==========================================

set splitbelow
set splitright

" ==========================================
" UNDO
" ==========================================

set undofile

" ==========================================
" MOUSE
" ==========================================

set mouse=a
```

Some settings depend on the editor build and terminal environment. For example, `clipboard=unnamedplus` requires suitable clipboard support.

### Recommended basic Neovim configuration

Add to `~/.config/nvim/init.lua`:

```lua
-- ==========================================
-- GENERAL SETTINGS
-- ==========================================

vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

-- ==========================================
-- INTERFACE
-- ==========================================

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.showmatch = true

-- ==========================================
-- SEARCH
-- ==========================================

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true

-- ==========================================
-- INDENTATION
-- ==========================================

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true

-- ==========================================
-- EDITING
-- ==========================================

vim.opt.backspace = { "indent", "eol", "start" }
vim.opt.clipboard = "unnamedplus"
vim.opt.hidden = true

-- ==========================================
-- DISPLAY
-- ==========================================

vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.showcmd = true
vim.opt.showmode = true
vim.opt.termguicolors = true

-- ==========================================
-- SPLITS
-- ==========================================

vim.opt.splitbelow = true
vim.opt.splitright = true

-- ==========================================
-- UNDO
-- ==========================================

vim.opt.undofile = true

-- ==========================================
-- MOUSE
-- ==========================================

vim.opt.mouse = "a"
```

### Reload configuration

Vim:

```vim
:source ~/.vimrc
```

Neovim:

```vim
:source ~/.config/nvim/init.lua
```

Or restart the editor.

### Inspect configuration

Display all options:

```vim
:set all
```

Display runtime path:

```vim
:set runtimepath?
```

Display the current configuration file location from Neovim:

```vim
:echo stdpath('config')
```

Display Neovim data directory:

```vim
:echo stdpath('data')
```

Display Neovim state directory:

```vim
:echo stdpath('state')
```

---

## 22. Vimscript and Neovim Lua

Vimscript is the traditional scripting language used by Vim.

Neovim supports Vimscript for compatibility but also provides a native Lua API.

### Vimscript example

```vim
set number
set relativenumber

nnoremap <leader>w :write<CR>
nnoremap <leader>q :quit<CR>
```

### Neovim Lua example

```lua
vim.opt.number = true
vim.opt.relativenumber = true

vim.keymap.set("n", "<leader>w", "<cmd>write<CR>")
vim.keymap.set("n", "<leader>q", "<cmd>quit<CR>")
```

### Understanding key mappings

General syntax:

```vim
:map {key} {command}
```

In Lua:

```lua
vim.keymap.set(mode, key, command)
```

Common mapping modes:

| Mode | Description      |
| ---- | ---------------- |
| `n`  | Normal           |
| `i`  | Insert           |
| `v`  | Visual           |
| `x`  | Visual selection |
| `s`  | Select           |
| `o`  | Operator-pending |
| `t`  | Terminal         |
| `c`  | Command-line     |

### Mapping examples

Save using Space + w:

```lua
vim.keymap.set("n", "<leader>w", "<cmd>write<CR>")
```

Quit using Space + q:

```lua
vim.keymap.set("n", "<leader>q", "<cmd>quit<CR>")
```

Clear search highlighting:

```lua
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
```

Move selected lines:

```lua
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
```

### Leader key

The leader key is a customizable prefix for personal mappings.

In Vimscript:

```vim
let mapleader = " "
```

In Neovim Lua:

```lua
vim.g.mapleader = " "
vim.g.maplocalleader = " "
```

With Space as the leader:

```lua
vim.keymap.set("n", "<leader>w", "<cmd>write<CR>")
```

The mapping is triggered by pressing Space, then `w`.

### Inspect mappings

```vim
:map
```

Show Normal mode mappings:

```vim
:nmap
```

Show Insert mode mappings:

```vim
:imap
```

Show mappings for a particular key:

```vim
:nmap <leader>w
```

---

## 23. Plugins and Modern Features

Vim and Neovim support plugins that extend their functionality.

### Common plugin categories

| Category        | Purpose                       |
| --------------- | ----------------------------- |
| File explorer   | Browse directories            |
| Fuzzy finder    | Search files and text         |
| LSP             | Language intelligence         |
| Completion      | Code and text completion      |
| Syntax parsing  | Advanced syntax understanding |
| Git integration | Work with Git repositories    |
| Status line     | Display editor information    |
| Themes          | Customize appearance          |
| Debugging       | Debug programs                |
| Formatting      | Format source code            |

### Plugin managers

Common plugin managers include:

- Vim-Plug
- Vundle
- Packer.nvim (now unmaintained)
- lazy.nvim

Neovim also supports its built-in runtime and package mechanisms without requiring a plugin manager.

### Neovim built-in LSP

Neovim provides a built-in Language Server Protocol client.

LSP enables features such as:

- Go to definition.
- Find references.
- Hover documentation.
- Diagnostics.
- Code actions.
- Rename symbols.
- Completion integration.

The client is built in, but language servers and additional completion integrations generally need to be installed and configured separately.

### Common LSP commands

```vim
:LspInfo
```

With suitable configuration, inspect active language servers.

Typical Lua mappings:

```lua
vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "gr", vim.lsp.buf.references)
vim.keymap.set("n", "K", vim.lsp.buf.hover)
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename)
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action)
```

These mappings require an active LSP client and appropriate server configuration.

### Diagnostics

Navigate diagnostics:

```vim
]d
[d
```

Display diagnostics:

```vim
:lua vim.diagnostic.open_float()
```

Show the location list:

```vim
:lua vim.diagnostic.setloclist()
```

### Tree-sitter

Tree-sitter provides structured syntax parsing.

It can support:

- More accurate syntax highlighting.
- Incremental parsing.
- Syntax-aware text objects.
- Structural editing through compatible plugins.

Neovim's Tree-sitter integration and plugin ecosystem depend on your Neovim version and installed parsers.

### LazyVim

LazyVim is a Neovim configuration distribution built around `lazy.nvim`.

It provides a preconfigured environment with features such as:

- Plugin management.
- LSP integration.
- Completion.
- File navigation.
- Fuzzy finding.
- Formatting.
- Git integration.
- Useful default keymaps.

**Important:** LazyVim is not a separate text editor. It is a configuration built on top of Neovim.

---

## 24. Terminal Integration

Neovim provides a built-in terminal emulator.

### Open a terminal

```vim
:terminal
```

Open a terminal in a horizontal split:

```vim
:split | terminal
```

Open a terminal in a vertical split:

```vim
:vsplit | terminal
```

### Terminal mode

When the terminal is active, input is sent to the shell.

Return to Normal mode:

```text
Ctrl+\ Ctrl+n
```

This is the default terminal-mode escape sequence.

Return to terminal input mode:

```vim
i
```

### Close terminal

Exit the shell:

```bash
exit
```

Or close the terminal buffer/window:

```vim
:q
```

### Execute a shell command

```vim
:!ls -la
```

### Insert command output

```vim
:r !date
```

### Neovim terminal vs tmux

| Feature                         | Neovim terminal             | tmux                    |
| ------------------------------- | --------------------------- | ----------------------- |
| Terminal inside editor          | Yes                         | No                      |
| Independent persistent sessions | No, not its primary purpose | Yes                     |
| Multiple terminal panes         | Through editor splits       | Yes                     |
| Detach and reconnect            | No equivalent               | Yes                     |
| Remote session persistence      | No                          | Yes                     |
| Editing integration             | Excellent                   | Separate editor process |

A practical arrangement is to use tmux for workstation-level session management and Neovim for editing. Neovim's terminal is useful when you want a command shell directly beside your code.

---

## 25. Diff Mode

Vim and Neovim can compare files.

### Compare two files

```bash
vimdiff file1.txt file2.txt
```

Or:

```bash
nvim -d file1.txt file2.txt
```

### Enable diff mode manually

```vim
:diffthis
```

Disable:

```vim
:diffoff
```

### Diff navigation

```vim
]c
```

Jump to the next difference.

```vim
[c
```

Jump to the previous difference.

### Copy changes between files

```vim
:diffget
```

Get a change from another diff window.

```vim
:diffput
```

Put the current change into another diff window.

### Update diff

```vim
:diffupdate
```

Useful for reviewing configuration changes, source-code modifications, and Git comparisons.

---

## 26. Practical Workflows

### Workflow 1: Edit a system configuration file

Open a file:

```bash
sudoedit /etc/ssh/sshd_config
```

Alternatively, use your preferred editor through `sudoedit`:

```bash
EDITOR=nvim sudoedit /etc/ssh/sshd_config
```

Useful commands:

```vim
:set number
/PermitRootLogin
```

Find the setting, edit it, and save.

For system configuration, prefer `sudoedit` where practical rather than launching the entire editor as root.

### Workflow 2: Edit a C source file

```bash
nvim main.c
```

Useful commands:

```vim
:set number
:set relativenumber
```

Navigate:

```vim
gg
G
```

Search:

```vim
/main
```

Edit a function:

```vim
ci{
```

Reindent the file:

```vim
gg=G
```

Save:

```vim
:w
```

### Workflow 3: Edit multiple files

```bash
nvim main.c allocator.c allocator.h
```

List buffers:

```vim
:ls
```

Switch:

```vim
:bnext
:bprevious
```

Split:

```vim
:vsplit allocator.h
```

### Workflow 4: Edit remote configuration over SSH

```bash
ssh user@server
nvim /etc/example.conf
```

For privileged editing, consider:

```bash
sudoedit /etc/example.conf
```

Use the editor to make changes and save them, then validate the configuration with the appropriate system tool.

### Workflow 5: Search and replace configuration values

Open:

```bash
nvim config.conf
```

Search:

```vim
/old_value
```

Replace all occurrences:

```vim
:%s/old_value/new_value/gc
```

Review each replacement before saving.

### Workflow 6: Compare two versions of a file

```bash
nvim -d config.old config.new
```

Navigate changes:

```vim
]c
[c
```

Inspect and merge changes as necessary.

---

## 27. Troubleshooting

### Problem: Cannot exit Vim or Neovim

Press:

```text
Esc
```

Then:

```vim
:q
```

If there are unsaved changes:

```vim
:q!
```

### Problem: Cannot save a protected file

Prefer reopening it with `sudoedit`:

```bash
sudoedit /etc/example.conf
```

Avoid blindly using shell-based write workarounds.

### Problem: Clipboard does not work

Check:

```vim
:version
```

Look for clipboard support.

For Neovim:

```vim
:checkhealth
```

Ensure the appropriate system clipboard utility is installed, such as `wl-clipboard` for Wayland.

### Problem: Configuration is not loading

Check the configuration path:

```vim
:echo stdpath('config')
```

Check the file:

```bash
ls -la ~/.config/nvim/
```

Start Neovim without user configuration:

```bash
nvim --clean
```

If the clean instance works, the problem may be in your configuration or plugins.

### Problem: A plugin is not loading

Check the plugin manager's status and logs.

For LazyVim:

```vim
:Lazy
```

Check Neovim's health:

```vim
:checkhealth
```

### Problem: Terminal colors look incorrect

Check:

```bash
echo "$TERM"
```

Check terminal color support and your Neovim settings:

```vim
:set termguicolors?
```

### Problem: Indentation is inconsistent

Inspect:

```vim
:set tabstop?
:set shiftwidth?
:set softtabstop?
:set expandtab?
```

Apply a consistent configuration appropriate to the project.

### Problem: Accidentally deleted text

Undo immediately:

```vim
u
```

If the editor crashed, check for a swap file and attempt recovery:

```bash
nvim -r filename
```

---

## 28. Quick Reference

### Modes

| Key      | Mode / Action        |
| -------- | -------------------- |
| `Esc`    | Normal mode          |
| `i`      | Insert before cursor |
| `a`      | Append after cursor  |
| `o`      | Open line below      |
| `O`      | Open line above      |
| `v`      | Visual mode          |
| `V`      | Visual line mode     |
| `Ctrl+v` | Visual block mode    |
| `:`      | Command-line mode    |
| `R`      | Replace mode         |

### Navigation

| Key       | Action                         |
| --------- | ------------------------------ |
| `h j k l` | Left, down, up, right          |
| `w`       | Next word                      |
| `b`       | Previous word                  |
| `e`       | Word end                       |
| `0`       | Line beginning                 |
| `^`       | First non-whitespace character |
| `$`       | Line end                       |
| `gg`      | First line                     |
| `G`       | Last line                      |
| `H M L`   | Top, middle, bottom of screen  |
| `Ctrl+f`  | Page down                      |
| `Ctrl+b`  | Page up                        |
| `zz`      | Center cursor line             |
| `%`       | Matching bracket               |

### Editing

| Key      | Action             |
| -------- | ------------------ |
| `x`      | Delete character   |
| `dd`     | Delete line        |
| `dw`     | Delete word range  |
| `D`      | Delete to line end |
| `yy`     | Copy line          |
| `yw`     | Copy word range    |
| `p`      | Paste after        |
| `P`      | Paste before       |
| `cc`     | Change line        |
| `cw`     | Change word range  |
| `ciw`    | Change inner word  |
| `r`      | Replace character  |
| `J`      | Join lines         |
| `.`      | Repeat last change |
| `u`      | Undo               |
| `Ctrl+r` | Redo               |

### Searching and replacing

| Command          | Action                    |
| ---------------- | ------------------------- |
| `/pattern`       | Search forward            |
| `?pattern`       | Search backward           |
| `n`              | Next match                |
| `N`              | Previous match            |
| `*`              | Search word under cursor  |
| `:%s/old/new/g`  | Replace all               |
| `:%s/old/new/gc` | Replace with confirmation |
| `:nohlsearch`    | Clear search highlighting |

### Files and buffers

| Command   | Action          |
| --------- | --------------- |
| `:w`      | Save            |
| `:q`      | Quit            |
| `:q!`     | Force quit      |
| `:wq`     | Save and quit   |
| `:e file` | Open file       |
| `:e!`     | Reload file     |
| `:ls`     | List buffers    |
| `:bn`     | Next buffer     |
| `:bp`     | Previous buffer |
| `:bd`     | Delete buffer   |

### Windows and tabs

| Command          | Action           |
| ---------------- | ---------------- |
| `:split`         | Horizontal split |
| `:vsplit`        | Vertical split   |
| `Ctrl+w h/j/k/l` | Navigate windows |
| `Ctrl+w q`       | Close window     |
| `Ctrl+w =`       | Equalize windows |
| `:tabnew`        | New tab          |
| `gt`             | Next tab         |
| `gT`             | Previous tab     |
| `:tabclose`      | Close tab        |

### Registers and macros

| Command | Action                                      |
| ------- | ------------------------------------------- |
| `"ayy`  | Copy line into register a                   |
| `"ap`   | Paste register a                            |
| `"+y`   | Copy to system clipboard                    |
| `"+p`   | Paste from system clipboard                 |
| `"_dd`  | Delete without overwriting normal registers |
| `qa`    | Record macro a                              |
| `q`     | Stop recording                              |
| `@a`    | Execute macro a                             |
| `@@`    | Repeat previous macro                       |

### Useful Neovim commands

| Command        | Action                                  |
| -------------- | --------------------------------------- |
| `:checkhealth` | Check editor environment                |
| `:terminal`    | Open terminal                           |
| `:LspInfo`     | Inspect LSP status when available       |
| `:Lazy`        | Open Lazy.nvim interface when installed |
| `:Mason`       | Open Mason interface when installed     |
| `:Tutor`       | Interactive Vim tutorial, if available  |
| `:help`        | Open documentation                      |

---

## 29. References

Official documentation:

- [Vim Official Website](https://www.vim.org/)
- [Vim Documentation](https://www.vim.org/docs.php)
- [Vim User Manual](https://vimhelp.org/usr_toc.txt.html)
- [Vim Reference Manual](https://vimhelp.org/)
- [Neovim Official Website](https://neovim.io/)
- [Neovim Documentation](https://neovim.io/doc/)
- [Neovim GitHub Repository](https://github.com/neovim/neovim)
- [Neovim Lua Guide](https://neovim.io/doc/user/lua-guide.html)
- [LazyVim Documentation](https://www.lazyvim.org/)

Interactive learning:

- Run `vimtutor` from your terminal to learn the fundamentals through guided exercises.
- Run `nvim +Tutor` to access the tutorial in Neovim when the tutorial files are installed.
- Run `:help {topic}` inside Vim or Neovim to explore documentation.

Examples:

```vim
:help motion.txt
:help text-objects
:help registers
:help windows
:help lua-guide
```

---

**Final note:** Learn the common vi editing language first: modes, motions, operators, text objects, search, and buffers. Those fundamentals transfer between vi-compatible editors and remain useful even when working with a heavily customized Neovim distribution.
