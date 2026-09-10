#!/usr/bin/env bash

for dir in CONTRIB-TCPA*/; do
    [ -d "$dir" ] || continue

    meta_file=$(find "$dir" -maxdepth 1 -type f -name "*META*.tsv" | head -n 1)

    if [ -f "$meta_file" ]; then
        echo "===== $meta_file ====="
        cat "$meta_file"
        echo ""
    else
        echo "No meta file found in $dir" >&2
    fi
done
