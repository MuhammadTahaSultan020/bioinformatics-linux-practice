#!/usr/bin/env bash
# grep/awk/sed practice: extract positions for one chromosome from a
# TSV of chrom<TAB>position<TAB>id, sorted numerically.
# Usage: scripts/filter_variants.sh <chrom> <variants.tsv>
set -euo pipefail
[ $# -eq 2 ] && [ -f "$2" ] || { echo "Usage: $0 <chrom> <variants.tsv>" >&2; exit 1; }
grep -P "^$1\t" "$2" | awk '{print $2}' | sort -n | sed 's/^/pos:/'
