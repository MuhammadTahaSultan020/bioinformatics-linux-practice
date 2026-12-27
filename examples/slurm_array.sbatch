#!/bin/bash
#SBATCH --job-name=fastq_qc_array
#SBATCH --output=fastq_qc_%A_%a.out
#SBATCH --array=1-3
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=00:10:00
# Job-array practice: one task per sample file listed in samples.txt.
# Submit with: sbatch examples/slurm_array.sbatch
set -euo pipefail
sample="$(sed -n "${SLURM_ARRAY_TASK_ID}p" examples/samples.txt)"
echo "Task $SLURM_ARRAY_TASK_ID processing $sample"
./scripts/fastq_qc.sh "$sample"
