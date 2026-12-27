#!/bin/bash
#SBATCH --job-name=count_seqs
#SBATCH --output=count_seqs_%j.out
#SBATCH --error=count_seqs_%j.err
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=00:05:00
# Submit with: sbatch examples/slurm_count_seqs.sbatch
set -euo pipefail
echo "Job $SLURM_JOB_ID on $(hostname) at $(date)"
./count_seqs.sh data/sample.fasta
./scripts/fasta_stats.sh data/sample.fasta
