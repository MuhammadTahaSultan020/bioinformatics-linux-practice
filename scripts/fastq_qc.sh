#!/usr/bin/env bash
# Basic FASTQ summary: read count, mean length, mean Phred quality.
# Usage: scripts/fastq_qc.sh <file.fastq[.gz]>
# Assumes standard 4-line records, Phred+33 encoding.
set -euo pipefail
[ $# -eq 1 ] && [ -f "$1" ] || { echo "Usage: $0 <file.fastq[.gz]>" >&2; exit 1; }
case "$1" in *.gz) READ=(gzip -dc) ;; *) READ=(cat) ;; esac
"${READ[@]}" "$1" | awk '
  NR % 4 == 2 { reads++; bases += length($0) }
  NR % 4 == 0 { for (i = 1; i <= length($0); i++)
                  qsum += index("!\"#$%&'\''()*+,-./0123456789:;<=>?@ABCDEFGHIJ", substr($0, i, 1)) - 1
                qbases += length($0) }
  END { if (reads == 0) { print "reads\t0"; exit }
        printf "reads\t%d\nmean_length\t%.1f\nmean_phred\t%.1f\n", reads, bases/reads, qsum/qbases }'
