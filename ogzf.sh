!/bin/bash

# Function to display professional terminal manual
show_help() {
    echo -e "\033[1;36m========================================================\033[0m"
    echo -e "\033[1;32m                 OGZF - File Organizer                  \033[0m"
    echo -e "\033[1;36m========================================================\033[0m"
    echo -e "\033[1mDESCRIPTION:\033[0m"
    echo "  A recursive Bash utility that deeply crawls a target directory,"
    echo "  copies/organizes files by type into categorized folders,"
    echo "  and handles name collisions automatically."
    echo ""
    echo -e "\033[1mSYNOPSIS:\033[0m"
    echo "  ogzf <main_folder> [--move] [exclusions_list]"
    echo "  ogzf <main_folder> [--move] exclude-all <include_list>"
    echo ""
    echo -e "\033[1mOPTIONS & MODIFIERS:\033[0m"
    echo "  --move, -m                  Move files instead of copying them (preserves originals by default)"
    echo "  exclude-all                 Switch to inclusive mode (organizes ONLY specified paths)"
    echo ""
    echo -e "\033[1mCATEGORIES:\033[0m"
    echo "  • Images       (jpg, jpeg, png, gif, bmp, webp, svg)"
    echo "  • Videos       (mp4, mkv, avi, mov, wmv, flv, webm)"
    echo "  • Documents    (pdf, doc, docx, txt, rtf, odt)"
    echo "  • Spreadsheets (xls, xlsx, csv, ods)"
    echo "  • Audio        (mp3, wav, flac, aac, ogg)"
    echo "  • Archives     (zip, tar, gz, rar, 7z)"
    echo "  • Others       (Any unmatched extensions)"
    echo ""
    echo -e "\033[1mEXAMPLES:\033[0m"
    echo "  1. Standard safe copy (organize all):"
    echo "     ogzf \"MyMainFolder\""
    echo ""
    echo "  2. Exclude specific comma-separated folders with move enabled:"
    echo "     ogzf \"MyMainFolder\" --move \"excluded/folder,file1/333\""
    echo ""
    echo "  3. Inclusive mode (organize only specific paths via copy):"
    echo "     ogzf \"MyMainFolder\" exclude-all \"included/files,files/1,files/2/2\""
    echo ""
    echo "  4. Inclusive mode with move enabled:"
    echo "     ogzf \"MyMainFolder\" --move exclude-all \"included/files,files/1,files/2/2\""
    echo -e "\033[1;36m========================================================\033[0m"
}

# Check if no arguments are provided or if help flag is requested
if [ -z "$1" ] || [ "$1" == "--help" ] || [ "$1" == "-h" ]; then
    show_help
    exit 0
fi

TARGET_DIR="$1"
shift # Shift past the main directory name

# Check if the target directory exists
if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: Directory '$TARGET_DIR' does not exist."
    exit 1
fi

ACTION="cp"
ACTION_NAME="Copied"
INCLUDE_MODE=0
EXCLUDED_PATHS=()
INCLUDED_PATHS=()

# Parse arguments flexibly in any order
while [[ $# -gt 0 ]]; do
    case "$1" in
        --move|-m)
            ACTION="mv"
            ACTION_NAME="Moved"
            shift
            ;;
        exclude-all|--include-only)
            INCLUDE_MODE=1
            shift
            raw_paths="$1"
            IFS=',' read -ra SPLIT_PATHS <<< "$raw_paths"
            for p in "${SPLIT_PATHS[@]}"; do
                clean_path=$(echo "$p" | xargs)
                clean_path="${clean_path#./}"
                clean_path="${clean_path#/}"
                [ -n "$clean_path" ] && INCLUDED_PATHS+=("$clean_path")
            done
            shift
            ;;
        *)
            IFS=',' read -ra SPLIT_EXCLUDES <<< "$1"
            for e in "${SPLIT_EXCLUDES[@]}"; do
                clean_exc=$(echo "$e" | xargs)
                [ -n "$clean_exc" ] && EXCLUDED_PATHS+=("$clean_exc")
            done
            shift
            ;;
    esac
done

# Define the output directory name
OUTPUT_DIR="${TARGET_DIR}_Organized"

# Create category subfolders inside the output directory
mkdir -p "$OUTPUT_DIR/Images"
mkdir -p "$OUTPUT_DIR/Videos"
mkdir -p "$OUTPUT_DIR/Documents"
mkdir -p "$OUTPUT_DIR/Spreadsheets"
mkdir -p "$OUTPUT_DIR/Audio"
mkdir -p "$OUTPUT_DIR/Archives"
mkdir -p "$OUTPUT_DIR/Others"

# Base find command: find files, exclude the output directory itself
FIND_ARGS=(-type f ! -path "./$OUTPUT_DIR/*")

if [ $INCLUDE_MODE -eq 0 ]; then
    for exclude in "${EXCLUDED_PATHS[@]}"; do
        echo "Excluding folder pattern: */$exclude/*"
        FIND_ARGS+=(! -path "*/$exclude/*")
    done
    echo "Scanning '$TARGET_DIR' and organizing (mode: $ACTION_NAME) into '$OUTPUT_DIR'..."
else
    echo "Scanning '$TARGET_DIR' in inclusive mode (mode: $ACTION_NAME)..."
fi

# Run find and process files
find "$TARGET_DIR" "${FIND_ARGS[@]}" | while read -r file; do
    [ -z "$file" ] && continue

    if [ $INCLUDE_MODE -eq 1 ]; then
        allowed=0
        for inc in "${INCLUDED_PATHS[@]}"; do
            exact_target="./$TARGET_DIR/$inc"
            if [[ "$file" == "$exact_target"/* ]] || [[ "$file" == "$exact_target" ]]; then
                allowed=1
                break
            fi
        done
        [ $allowed -eq 0 ] && continue
    fi

    filename=$(basename "$file")
    extension="${filename##*.}"
    extension=$(echo "$extension" | tr '[:upper:]' '[:lower:]')

    dest_subfolder="Others"

    case "$extension" in
        jpg|jpeg|png|gif|bmp|webp|svg)
            dest_subfolder="Images"
            ;;
        mp4|mkv|avi|mov|wmv|flv|webm)
            dest_subfolder="Videos"
            ;;
        pdf|doc|docx|txt|rtf|odt)
            dest_subfolder="Documents"
            ;;
        xls|xlsx|csv|ods)
            dest_subfolder="Spreadsheets"
            ;;
        mp3|wav|flac|aac|ogg)
            dest_subfolder="Audio"
            ;;
        zip|tar|gz|rar|7z)
            dest_subfolder="Archives"
            ;;
    esac

    dest_path="$OUTPUT_DIR/$dest_subfolder/$filename"

    if [ -e "$dest_path" ]; then
        base="${filename%.*}"
        ext="${filename##*.}"
        counter=1
        while [ -e "$OUTPUT_DIR/$dest_subfolder/${base}_${counter}.${ext}" ]; do
            ((counter++))
        done
        dest_path="$OUTPUT_DIR/$dest_subfolder/${base}_${counter}.${ext}"
    fi

    # Copy or Move based on flag
    $ACTION "$file" "$dest_path"
    echo "$ACTION_NAME: $filename -> $dest_subfolder/"
done

echo "Process complete! Files have been safely processed into: $OUTPUT_DIR"
