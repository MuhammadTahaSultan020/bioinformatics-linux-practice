#!/usr/bin/env bash
# Per-sequence length and GC% for a FASTA file (plain or .gz).
# Usage: scripts/fasta_stats.sh <file.fasta[.gz]>
# Output (TSV): id  length  gc_percent
set -euo pipefail
[ $# -eq 1 ] && [ -f "$1" ] || { echo "Usage: $0 <file.fasta[.gz]>" >&2; exit 1; }
case "$1" in *.gz) READ=(gzip -dc) ;; *) READ=(cat) ;; esac
"${READ[@]}" "$1" | awk '
  /^>/ { if (id != "") printf "%s\t%d\t%.1f\n", id, len, (len ? 100*gc/len : 0)
         id = substr($1, 2); len = 0; gc = 0; next }
       { seq = toupper($0); len += length(seq)
         gc += gsub(/[GC]/, "x", seq) }
  END  { if (id != "") printf "%s\t%d\t%.1f\n", id, len, (len ? 100*gc/len : 0) }'
