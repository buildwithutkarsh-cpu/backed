#!/bin/bash
#it is backed.sh
echo "Starting Backed ..."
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
if cp -n "$file" "$dest/"; then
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
