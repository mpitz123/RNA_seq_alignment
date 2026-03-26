#!/usr/bin/env bash

set -euo pipefail

# Directory containing FASTQ files (default = current directory)
FASTQ_DIR="${1:-.}"

echo -e "sample\tr1\tr2" > config/samples.tsv

for r1 in "$FASTQ_DIR"/*_R1*.f*q.gz "$FASTQ_DIR"/*_1.f*q.gz; do
    [[ -e "$r1" ]] || continue

    # Extract sample name
    sample=$(basename "$r1" | sed -E 's/(_R?1.*\.f.*q\.gz)//')

    # Determine matching R2 file
    if [[ "$r1" == *"_R1"* ]]; then
        r2="${r1/_R1/_R2}"
    elif [[ "$r1" == *"_1"* ]]; then
        r2="${r1/_1/_2}"
    else
        echo "Warning: Could not determine pair for $r1" >&2
        continue
    fi

    # Check if R2 exists
    if [[ -f "$r2" ]]; then
        # Convert to relative paths from current working directory
        r1_rel=$(realpath --relative-to="$(pwd)" "$r1")
        r2_rel=$(realpath --relative-to="$(pwd)" "$r2")

        echo -e "${sample}\t${r1_rel}\t${r2_rel}" >> config/samples.tsv
    else
        echo "Warning: Missing pair for $r1" >&2
    fi
done