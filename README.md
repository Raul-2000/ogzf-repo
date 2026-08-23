# OGZF (Organize Files)

`ogzf` is a powerful Bash utility for Linux that recursively scans directories, extracts files from nested folders, and automatically organizes them into categorized folders based on their file extensions. It is designed to safely organize large collections of files while preventing accidental data loss through built-in safety mechanisms.

## ✨ Features

* 📂 Recursive directory scanning
* 🗂️ Automatic file categorization by extension
* 🛡️ Safe duplicate file handling
* 🚫 Exclude specific directories or paths
* 🎯 Inclusive target mode
* ⚡ Fast and lightweight Bash implementation
* 🐧 Works on most Linux distributions

---

# 🚀 Installation

Clone the repository and install the script as a system-wide command.

## 1. Clone the Repository

```bash
git clone https://github.com/raul-2000/ogzf-repo.git
cd ogzf-repo
```

## 2. Make the Script Executable

```bash
chmod +x ogzf
```

## 3. Install System-Wide

```bash
sudo cp ogzf /usr/local/bin/
```

or

```bash
sudo install -m 755 ogzf /usr/local/bin/ogzf
```

## 4. Verify Installation

```bash
ogzf --help
```

If everything is installed correctly, you can now run `ogzf` from **any directory**.

---

# 📖 Basic Usage

Organize the current directory:

```bash
ogzf
```

Organize a specific directory:

```bash
ogzf /path/to/folder
```

---

# 📜 Help

Display all available options:

```bash
ogzf --help
```

---

# 🛠 Requirements

* Linux
* Bash
* Standard GNU utilities

No additional dependencies are required.

---

# 📄 License

This project is licensed under the MIT License.

---

# 🤝 Contributing

Contributions, bug reports, and feature requests are welcome.

1. Fork the repository.
2. Create a new branch.
3. Commit your changes.
4. Open a Pull Request.

---

# ⭐ Support

If you find this project useful, consider giving it a ⭐ on GitHub!
