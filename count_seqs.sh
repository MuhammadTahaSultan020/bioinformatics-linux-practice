#!/bin/bash
echo "Counting sequences in: $1"
grep -c "^>" "$1"

# This script counts FASTA sequences using grep -c
