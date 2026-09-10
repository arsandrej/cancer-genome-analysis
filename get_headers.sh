#!/usr/bin/env bash

for dir in CONTRIB-TCPA*/; do
    [ -d "$dir" ] || continue

    csv_file=$(find "$dir" -maxdepth 1 -type f -name "*.csv" ! -name "*META*" | head -n 1)

    if [ -f "$csv_file" ]; then
        echo "===== $dir ====="
        head -n 1 "$csv_file"
        echo ""
    fi
done
