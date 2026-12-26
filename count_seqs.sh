#!/bin/bash
# Count FASTA sequences (header lines starting with '>').
# Usage: ./count_seqs.sh <file.fasta[.gz]>
set -euo pipefail
if [ $# -ne 1 ] || [ ! -f "$1" ]; then
    echo "Usage: $0 <file.fasta[.gz]>" >&2
    exit 1
fi
echo "Counting sequences in: $1"
case "$1" in
    *.gz) zgrep -c "^>" "$1" || true ;;
    *)    grep -c "^>" "$1" || true ;;
esac
