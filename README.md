# Bioinformatics Linux Practice

Hands-on practice covering the Linux/HPC skills needed for bioinformatics and computational biology work.

## What's here

- `count_seqs.sh` — counts sequences in a FASTA file, takes a filename argument
- `sample.fasta` / `variants.txt` — small test data files
- `chr1_positions.txt` — output of a grep/awk pipeline filtering variant data
- `my_first_job.sh` / `long_job.sh` — SLURM job scripts (submitted and run on a local single-node SLURM setup)

## Skills practiced

- WSL2/Ubuntu setup, filesystem navigation, shell error diagnosis
- Bash scripting: variables, quoting, loops, conditionals
- Text processing: grep, sed, awk, pipes, redirection
- File permissions
- Conda/Bioconda environment management (reproducible environments)
- SSH key-based authentication, remote connections, rsync, tmux
- SLURM job scheduling (local single-node practice cluster)
- Docker: pulling and running BioContainers images, volume mounting

## Environment

See `environment_clean.yml` for the Conda environment used (Python 3.11, samtools 1.23).

