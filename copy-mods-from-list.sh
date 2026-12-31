#!/bin/bash
DOWNLOAD_DIR=$(xdg-user-dir DOWNLOAD)

for mod in $(cat ./modlist.txt); do
    echo "$mod";
    if [ ! -d "$DOWNLOAD_DIR/FilteredMods" ]; then
        mkdir -p "$DOWNLOAD_DIR/FilteredMods"
    fi
    cp "$mod" "$DOWNLOAD_DIR/FilteredMods/$mod"
    done

## Beware, this script has the Issue SC2013 -> https://www.shellcheck.net/wiki/SC2013
## I will fix this soon
