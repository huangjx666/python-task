#!/bin/bash

set -euo pipefail

input_text=mobydick.txt
rows_file=rows.txt
output_file=post_processing_file.txt

: > "$output_file"
processed_count=0

while IFS= read -r row || [[ -n "$row" ]]; do
    if ! [[ "$row" =~ ^[0-9]+$ ]]; then
        printf 'Invalid line number: %s\n' "$row" >&2
        exit 1
    fi

    sed -n "${row}p" "$input_text" | tee -a "$output_file"
    processed_count=$((processed_count + 1))
done < "$rows_file"

printf 'Processed lines: %d\n' "$processed_count"
