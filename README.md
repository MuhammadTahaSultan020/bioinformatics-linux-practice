# Bioinformatics Linux Practice

**Author:** Muhammad Taha Sultan — BS Bioinformatics, Quaid-i-Azam University, Islamabad  
[Website](https://muhammadtahasultan020.github.io) · [GitHub profile](https://github.com/MuhammadTahaSultan020)


Hands-on practice covering the Linux/HPC skills needed for bioinformatics and computational biology work. This is a learning log: the scripts and notes here evidence the Bash/grep/awk/SLURM basics; Conda, SSH and Docker were practised in the same environment but their artifacts live in my other project repositories.

## What's here

- `count_seqs.sh` — counts sequences in a FASTA file, takes a filename argument
- `sample.fasta` / `variants.txt` — small test data files
- `chr1_positions.txt` — output of a grep/awk pipeline filtering variant data
- `notes.md` — command notes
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

## How to run

```bash
# Count sequences in the sample FASTA file
bash count_seqs.sh sample.fasta
# Expected output: Counting sequences in: sample.fasta, then 4

# SLURM job scripts (on a SLURM cluster)
sbatch my_first_job.sh
sbatch long_job.sh
```

## Environment

Practice was done on WSL2/Ubuntu with Conda/Bioconda environments (Python 3.11, samtools), Docker (BioContainers images), and a local single-node SLURM setup.

---

Part of the bioinformatics portfolio of **Muhammad Taha Sultan** (BS Bioinformatics, Quaid-i-Azam University, Islamabad). More projects: [https://muhammadtahasultan020.github.io](https://muhammadtahasultan020.github.io) · [github.com/MuhammadTahaSultan020](https://github.com/MuhammadTahaSultan020)
