# OGZF (Organize Files)

`ogzf` is a robust, lightweight, and recursive Bash utility designed to deeply crawl a target directory, extract files, and neatly sort them by type into categorized folders. It features built-in safety controls, duplicate file collision handling, flexible exclusion rules, and an inclusive target mode.

---

## Features

- **Recursive Scanning:** Deeply crawls nested directories to extract all files.
- **Automatic Categorization:** Sorts files by extension into dedicated folders:
  - 🖼️ **Images:** `jpg`, `jpeg`, `png`, `gif`, `bmp`, `webp`, `svg`
  - 🎬 **Videos:** `mp4`, `mkv`, `avi`, `mov`, `wmv`, `flv`, `webm`
  - 📄 **Documents:** `pdf`, `doc`, `docx`, `txt`, `rtf`, `odt`
  - 📊 **Spreadsheets:** `xls`, `xlsx`, `csv`, `ods`
  - 🎵 **Audio:** `mp3`, `wav`, `flac`, `aac`, `ogg`
  - 📦 **Archives:** `zip`, `tar`, `gz`, `rar`, `7z`
  - 📁 **Others:** Any unmatched extensions
- **Safe Copy by Default:** Copies files over while leaving your original directory structure completely untouched.
- **Optional Move Mode (`--move`):** Relocates files directly if you prefer destructive organization.
- **Collision Prevention:** Automatically appends incremental counters (e.g., `file_1.pdf`) if files share identical names.
- **Granular Filtering:** Supports both comma-separated exclusions and an inclusive `exclude-all` mode for targeting exact relative paths.
- **Whitespace Friendly:** Safely handles folder names containing spaces using comma delimiters.

---

## Installation

1. Clone or download this repository:
   ```bash
   git clone [https://github.com/raul-2000/ogzf-repo.git](https://github.com/raul-2000/ogzf-repo.git)
   cd ogzf-repo
