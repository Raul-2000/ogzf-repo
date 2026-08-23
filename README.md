========================================================
                  OGZF - File Organizer
========================================================

DESCRIPTION
    OGZF is a recursive Bash utility that scans a target directory,
    organizes files into categorized folders based on file type,
    and automatically resolves duplicate filenames.

USAGE
    ogzf <main_folder> [--move] [exclude_paths]
    ogzf <main_folder> [--move] exclude-all <include_paths>

OPTIONS
    --move, -m
        Move files instead of copying them.

    exclude-all
        Inclusive mode. Only the specified files/directories
        will be organized.

CATEGORIES
    Images         jpg, jpeg, png, gif, bmp, webp, svg
    Videos         mp4, mkv, avi, mov, wmv, flv, webm
    Documents      pdf, doc, docx, txt, rtf, odt
    Spreadsheets   xls, xlsx, csv, ods
    Audio          mp3, wav, flac, aac, ogg
    Archives       zip, tar, gz, rar, 7z
    Others         Any unsupported or unknown extension

EXAMPLES

1. Organize everything (copy mode)

    ogzf "MyMainFolder"

2. Move files while excluding specific paths

    ogzf "MyMainFolder" --move \
        "excluded/folder,file1/333"

3. Organize only selected paths (copy mode)

    ogzf "MyMainFolder" exclude-all \
        "included/files,files/1,files/2/2"

4. Organize only selected paths (move mode)

    ogzf "MyMainFolder" --move exclude-all \
        "included/files,files/1,files/2/2"

NOTES
    • Files are copied by default.
    • Duplicate filenames are handled automatically.
    • Paths are comma-separated.
    • The target output folders are created automatically.
