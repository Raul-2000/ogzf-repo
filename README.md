# OGZF – Organize Files

**OGZF** (Organize Files) is a powerful recursive Bash utility for Linux that deeply scans a target directory and automatically organizes files into categorized folders based on their extensions.

Unlike simple file organizers, OGZF recursively traverses nested directories, safely copies (or moves) files, automatically handles duplicate filenames, and provides flexible inclusion/exclusion modes for precise control over what gets organized.

---

## ✨ Features

* 📂 Recursive directory scanning
* 🗃️ Automatic file categorization by extension
* 📄 Organizes files into dedicated folders
* 🔁 Automatic duplicate filename handling
* 🛡️ Safe copy mode by default (original files remain untouched)
* 🚚 Optional move mode
* 🚫 Exclude specific files or directories
* 🎯 Inclusive mode to organize only selected paths
* ⚡ Lightweight and dependency-free
* 🐧 Works on most Linux distributions

---

# Installation

## Clone the repository

```bash
git clone https://github.com/raul-2000/ogzf-repo.git
cd ogzf-repo
```

## Make the script executable

```bash
chmod +x ogzf
```

## Install system-wide

```bash
sudo install -m 755 ogzf /usr/local/bin/ogzf
```

Verify the installation:

```bash
ogzf --help
```

You can now run `ogzf` from anywhere on your system.

---

# Usage

```text
ogzf <main_folder> [--move] [exclude_paths]

ogzf <main_folder> [--move] exclude-all <include_paths>
```

---

# Command Options

| Option         | Description                                                                      |
| -------------- | -------------------------------------------------------------------------------- |
| `--move`, `-m` | Move files instead of copying them.                                              |
| `exclude-all`  | Switch to inclusive mode. Only the specified files or folders will be organized. |

---

# File Categories

OGZF automatically organizes files into the following categories.

| Category         | Extensions                          |
| ---------------- | ----------------------------------- |
| **Images**       | jpg, jpeg, png, gif, bmp, webp, svg |
| **Videos**       | mp4, mkv, avi, mov, wmv, flv, webm  |
| **Documents**    | pdf, doc, docx, txt, rtf, odt       |
| **Spreadsheets** | xls, xlsx, csv, ods                 |
| **Audio**        | mp3, wav, flac, aac, ogg            |
| **Archives**     | zip, tar, gz, rar, 7z               |
| **Others**       | Any unmatched extension             |

---

# Examples

## 1. Organize an entire directory (Copy Mode)

Copies every supported file while leaving the originals untouched.

```bash
ogzf "MyMainFolder"
```

---

## 2. Move files while excluding specific paths

Exclude directories or files by providing a comma-separated list.

```bash
ogzf "MyMainFolder" --move "excluded/folder,file1/333"
```

---

## 3. Organize only selected files or folders

Inclusive mode ignores everything except the listed paths.

```bash
ogzf "MyMainFolder" exclude-all "included/files,files/1,files/2/2"
```

---

## 4. Inclusive Mode with Move

Move only the specified files or directories.

```bash
ogzf "MyMainFolder" --move exclude-all "included/files,files/1,files/2/2"
```

---

# Copy vs Move

### Copy Mode (Default)

* Original files remain in place.
* Organized copies are created.
* Recommended for first-time usage.

```bash
ogzf "Downloads"
```

---

### Move Mode

* Files are moved into the organized folders.
* Original locations become empty.

```bash
ogzf "Downloads" --move
```

---

# Excluding Files or Folders

You can prevent specific files or directories from being processed by passing a comma-separated list.

Example:

```bash
ogzf "Projects" "node_modules,.git,archive"
```

---

# Inclusive Mode (`exclude-all`)

Instead of excluding paths, you can choose to organize **only** specific files or directories.

Example:

```bash
ogzf "Projects" exclude-all "Photos,Documents/Invoices"
```

Everything else inside the target directory will be ignored.

---

# Duplicate File Handling

If multiple files share the same filename, OGZF automatically renames the new file to avoid overwriting existing ones.

For example:

```
photo.jpg
photo (1).jpg
photo (2).jpg
```

No files are lost during organization.

---

# Safety

OGZF is designed with safety in mind.

* Uses **copy mode** by default.
* Never overwrites existing files.
* Automatically resolves filename collisions.
* Processes directories recursively.
* Requires explicit `--move` to remove originals.

---

# Requirements

* Linux
* Bash
* Standard GNU utilities

No additional packages or dependencies are required.

---

# License

This project is licensed under the MIT License.

---

# Contributing

Contributions are welcome.

1. Fork the repository.
2. Create a feature branch.
3. Commit your changes.
4. Push the branch.
5. Open a Pull Request.

---

# Author

Created by **Raúl Pathania**

If you find this project useful, consider giving the repository a ⭐ on GitHub.
