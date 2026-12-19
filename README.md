# OGZF – Organize Files

**OGZF (Organize Files)** is a lightweight, recursive Bash utility for Linux that scans a target directory and automatically organizes files into categorized folders based on their extensions.

Unlike basic file organizers, OGZF recursively traverses nested directories, safely copies or moves files, handles duplicate filenames automatically, and provides flexible inclusion and exclusion modes for precise control over file organization.

## ✨ Features

- 📂 Recursive directory scanning
- 🗃️ Automatic file categorization by extension
- 📄 Dedicated folders for different file types
- 🔁 Automatic duplicate filename handling
- 🛡️ Safe copy mode by default
- 🚚 Optional move mode
- 🚫 Exclude specific files or directories
- 🎯 Inclusive mode for selected paths only
- ⚡ Lightweight and dependency-free
- 🐧 Designed for Linux distributions

---

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/raul-2000/ogzf-repo.git
cd ogzf-repo
```

### 2. Make the script executable

```bash
chmod +x ogzf.sh
```

### 3. Install system-wide

```bash
sudo install -m 755 ogzf.sh /usr/local/bin/ogzf
```

### 4. Verify installation

```bash
ogzf --help
```

OGZF is now available system-wide. You can run it from any directory without specifying the `.sh` extension.

---

## Usage

```bash
ogzf <main_folder> [--move] [exclude_paths]

ogzf <main_folder> [--move] exclude-all <include_paths>
```

## Command Options

| Option | Description |
|---|---|
| `--move`, `-m` | Move files instead of copying them. |
| `exclude-all` | Switch to inclusive mode. Only specified paths are organized. |

## File Categories

OGZF automatically organizes files into the following categories:

| Category | Extensions |
|---|---|
| **Images** | jpg, jpeg, png, gif, bmp, webp, svg |
| **Videos** | mp4, mkv, avi, mov, wmv, flv, webm |
| **Documents** | pdf, doc, docx, txt, rtf, odt |
| **Spreadsheets** | xls, xlsx, csv, ods |
| **Audio** | mp3, wav, flac, aac, ogg |
| **Archives** | zip, tar, gz, rar, 7z |
| **Others** | Any unmatched extensions |

---

## Examples

### 1. Organize an entire directory (Copy Mode)

Copies files into their respective categorized folders while leaving the originals untouched.

```bash
ogzf "MyMainFolder"
```

### 2. Move files while excluding specific paths

Exclude directories or files using a comma-separated list.

```bash
ogzf "MyMainFolder" --move "excluded/folder,file1/333"
```

### 3. Organize only selected files or folders

Inclusive mode ignores everything except the specified paths.

```bash
ogzf "MyMainFolder" exclude-all "included/files,files/1,files/2/2"
```

### 4. Inclusive Mode with Move

Moves only the specified files or directories.

```bash
ogzf "MyMainFolder" --move exclude-all "included/files,files/1,files/2/2"
```

---

## Copy vs Move

### Copy Mode (Default)

- Original files remain untouched.
- Organized copies are created.
- Recommended for first-time usage.

```bash
ogzf "Downloads"
```

### Move Mode

- Files are moved into categorized folders.
- Original locations no longer contain the moved files.
- Requires explicit use of `--move` or `-m`.

```bash
ogzf "Downloads" --move
```

---

## Excluding Files or Folders

You can exclude specific files or directories by providing a comma-separated list.

Example:

```bash
ogzf "Projects" "node_modules,.git,archive"
```

The specified paths will be excluded from processing.

## Inclusive Mode (`exclude-all`)

Instead of excluding paths, you can choose to organize only specific files or directories.

Example:

```bash
ogzf "Projects" exclude-all "Photos,Documents/Invoices"
```

Everything outside the specified paths will be ignored.

---

## Duplicate File Handling

OGZF automatically handles filename collisions to prevent existing files from being overwritten.

For example:

```text
photo.jpg
photo (1).jpg
photo (2).jpg
```

This helps prevent accidental overwriting when multiple files share the same name.

---

## Safety

OGZF is designed with safety in mind:

- Copy mode is enabled by default.
- Existing destination files are not intentionally overwritten.
- Filename collisions are handled automatically.
- Directories are processed recursively.
- Moving files requires explicit use of `--move`.

---

## Requirements

- Linux
- Bash
- Standard GNU utilities

No additional packages or external dependencies are required.

---

## License

This project is licensed under the **MIT License**. See the `LICENSE` file for details.

## Contributing

Contributions are welcome!

1. Fork the repository.
2. Create a feature branch.
3. Commit your changes.
4. Push your branch.
5. Open a Pull Request.

---

## Author

**Raúl Pathania**

If you find OGZF useful, consider giving the repository a ⭐ on GitHub!
