#!/bin/bash
#it is backed.sh
APP_NAME="backed"
VERSION="1.0.0"
DRY_RUN=0
case "${1:-}" in
    --version|-v)
        echo "$APP_NAME $VERSION"
        exit 0
        ;;
    --help|-h)
        echo "Backed - CLI File Organizer"
        echo
        echo "Usage:"
        echo "  backed                 Organize files"
        echo "  backed --help          Show help"
        echo "  backed --version       Show version"
        echo "  backed --uninstall     Uninstall Backed"
        exit 0
        ;;
    --uninstall)
        echo "Uninstalling Backed Using:"
        echo "curl -fsSL https://raw.githubusercontent.com/buildwithutkarsh-cpu/backed/master/uninstall.sh | bash"
        exit 0
        ;;
    --dry-run)
        DRY_RUN=1
        ;;
    "")
        ;;
    *)
        echo "Unknown option: $1"
        echo "Run 'backed --help' for usage."
        exit 1
        ;;
esac

echo "Starting Backed v$VERSION ..."
echo

mkdir -p uploadable/images/{png,jpg,jpeg,gif,svg,webp}
mkdir -p uploadable/docs/{md,doc,docx,txt,pdf}
mkdir -p uploadable/videos/{mp4,mkv,webm,mov}
mkdir -p uploadable/spreadsheets/{xlsx,xls,csv}
mkdir -p uploadable/code/{shell,python,web,other}
mkdir -p uploadable/other

echo "Folders created"
echo

copied=0

while IFS= read -r -d '' file; do

    filename=$(basename "$file")
    if [[ "$filename" == *.* && "$filename" != .* || "$filename" == *.*.* ]]; then
        ext="${filename##*.}"
        ext=$(echo "$ext" | tr '[:upper:]' '[:lower:]')
    else
        ext=""
    fi
        case "$ext" in 
            png|jpg|jpeg|gif|svg|webp)
                dest="uploadable/images/$ext"
                ;;
            md|doc|docx|pdf|txt)
                dest="uploadable/docs/$ext"
                ;;
            mp4|mov|webm|mkv)
                dest="uploadable/videos/$ext"
                ;;
            xlsx|xls|csv)
                dest="uploadable/spreadsheets/$ext"
                ;;
            sh|bash)
                dest="uploadable/code/shell"
                ;;
            py|ipynb)
                dest="uploadable/code/python"
                ;;
            html|css|js|jsx|ts|tsx|json)
                dest="uploadable/code/web"
                ;;
            *)
                dest="uploadable/other"
        esac
    
    mkdir -p "$dest"
    if [[ $DRY_RUN -eq 1 ]]; then
        echo "DRY-RUN: Would copy $filename -> $dest/"
        copied=$((copied + 1))
    elif cp --update=none "$file" "$dest/"; then
        echo "Copied $filename -> $dest/"
        copied=$((copied + 1))
    else
        echo "Skipped $filename (already exists or copy failed)"
    fi

done < <(
    find . \
        -type d \( \
            -name ".git" -o \
            -name "node_modules" -o \
            -name "__pycache__" -o \
            -name ".venv" -o \
            -name "uploadable" \
        \) -prune -o \
        -type f ! -name "backed.sh" -print0
)        
echo
echo "Done ! Copied $copied  files into uploadable/ "
