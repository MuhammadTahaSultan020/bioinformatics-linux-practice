#!/bin/bash
#SBATCH --job-name=long_test
#SBATCH --output=long_output.txt
#SBATCH --time=00:05:00

echo "Starting long job at $(date)"
sleep 30
echo "Finished long job at $(date)"
