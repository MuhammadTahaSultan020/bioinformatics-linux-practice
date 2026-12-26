# Linux practice notes

Commands practised in this repository:

- `grep -c "^>" sample.fasta` — count FASTA sequences (see `count_seqs.sh`)
- `grep '^chr1' variants.txt | awk '{print $2}' > chr1_positions.txt` — extract chr1 positions
- `sbatch my_first_job.sh` — submit a SLURM job
- `squeue -u $USER` — check queued jobs
