#!/bin/bash
echo "Starting Backed ..."
echo

mkdir -p uploadable/images/{png,jpg,jpeg,gif,svg,webp}
mkdir -p uploadable/docs/{md,doc,docx,txt,pdf}
mkdir -p uploadable/videos/{mp4,mkv,webm,mov}
mkdir -p uploadable/code/{shell,python,web,other}
mkdir -p uploadable/other

echo "Folders created"
echo

copied=0

for file in $(find . -typef ! -path "./.git" ! -path "./node_modules/*" ! -path "./__pycache__/*" ! -path ".uploadable/*" ! -path "./.venv/*" ! -name "backed.sh");do

    filename = $(basename "$file")
    ext = $(echo "$(filename##*.)") | tr '[:upper:]' '[:lower:]'

    if ["$filename" = "$ext "]; then
        dest = "uploadable/other"
    else
        case "$ext" in 
            (png|jpg|jpeg|gif|svg|webp)
                dest = "uploadable/images/$ext"
                ;;
            (md|doc|docx|pdf|txt)
                dest = "uploadable/docs/$ext"
                ;;
            (mp4|mov|webm|mkv)
                dest = "uploadable/videos/$ext"
                ;;
            (xlsx|xls|csv)
                dest = "uploadable/spreasheets/$ext"
                ;;
            (sh|bash)
                dest = "uploadable/code/shell"
                ;;
            (py|ipynb)
                dest = "uploadable/code/python"
                ;;
            (html|css|js|jsx|ts|tsx|json)
                dest = "uploadable/code/web"
                ;;
            (*)
                dest = "uploadable/other"
        esac
    fi

    cp "$file" "$dest/"
    echo "Copied $filname -> $dest/" 
    copied = $((copied + 1))

done           
echo
echo "Done ! Copied $copied  files into uploadable dir/ "
