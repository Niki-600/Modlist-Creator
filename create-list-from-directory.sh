#!/bin/bash

if [ $# -eq 0 ]; then
    for mod in *.jar; do
    echo "$mod";
    echo "$mod" >> modlist.txt
    done
else
    DIRECTORY_TO_LIST="$1"
    if [ ! -d "$DIRECTORY_TO_LIST" ]; then
        echo "ERROR: Directory $DIRECTORY_TO_LIST not found. Exiting..."
        exit 1
    fi
    for mod in "$DIRECTORY_TO_LIST"/*.jar; do
    echo "${mod##*/}"
    echo "${mod##*/}" >> ./modlist.txt
    done
fi


