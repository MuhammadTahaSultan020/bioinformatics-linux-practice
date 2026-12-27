#!/bin/bash
#SBATCH --job-name=count_seqs
#SBATCH --output=job_output.txt
#SBATCH --cpus-per-task=1
#SBATCH --time=00:05:00

echo "Job started on $(hostname) at $(date)"
grep -c "^>" sample.fasta
echo "Job finished"
