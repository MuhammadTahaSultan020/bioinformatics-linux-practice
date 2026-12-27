# Bioinformatics Linux Practice

**Author:** Muhammad Taha Sultan — BS Bioinformatics, Quaid-i-Azam University, Islamabad
[Website](https://muhammadtahasultan020.github.io) · [GitHub profile](https://github.com/MuhammadTahaSultan020)

[![CI](https://github.com/MuhammadTahaSultan020/bioinformatics-linux-practice/actions/workflows/ci.yml/badge.svg)](https://github.com/MuhammadTahaSultan020/bioinformatics-linux-practice/actions/workflows/ci.yml)

A learning log of the Linux/HPC skills used in bioinformatics work, done on
WSL2/Ubuntu. Every skill claimed below has a runnable artifact in this
repository, sample input data, and a checked expected output
(`expected/`, verified by `tests/run_tests.sh` and CI). This is practice
material, not a production tool.

## What's here

| Skill | Artifact | What it does |
|---|---|---|
| Bash scripting | `count_seqs.sh` | Count FASTA sequences (plain or `.gz`), argument + error handling |
| FASTA handling (awk) | `scripts/fasta_stats.sh` | Per-sequence length and GC% |
| FASTQ handling (awk) | `scripts/fastq_qc.sh` | Read count, mean length, mean Phred quality |
| grep / awk / sed / sort | `scripts/filter_variants.sh` | Extract sorted positions for one chromosome |
| File permissions | `scripts/permissions_demo.sh` | `chmod 600`/`755`, `ls -l`, `stat`, running an executable |
| Processes | `scripts/process_demo.sh` | Background job, PID, `kill -0`, `wait` |
| SLURM | `my_first_job.sh`, `long_job.sh`, `examples/slurm_count_seqs.sbatch`, `examples/slurm_array.sbatch` | Basic job, longer job, and a job-array example (all executable) |
| Conda | `environment.yml` | Pinned practice environment (Python 3.11, samtools, seqtk) |
| Docker | `examples/Dockerfile` | Builds an image with the scripts; volume-mount example (built and run in CI) |
| SSH / rsync / tmux | `examples/ssh_rsync_tmux.md` | Command notes (no keys or hostnames stored) |
| Command notes | `notes.md` | grep/awk/SLURM commands used here |

Sample data lives in `data/` (`sample.fasta`, `sample.fastq`,
`variants.txt`); the originals at the repo root (`sample.fasta`,
`variants.txt`, `chr1_positions.txt`) are kept from the first practice
sessions. `chr1_positions.txt` is the output of
`grep '^chr1' variants.txt | awk '{print $2}'`.

## Run it

```bash
./count_seqs.sh data/sample.fasta
# Counting sequences in: data/sample.fasta
# 4

./scripts/fasta_stats.sh data/sample.fasta
# seq1_mitochondrial	12	50.0
# seq2_nuclear	12	66.7
# seq3_mitochondrial	12	50.0
# seq4_chloroplast	12	50.0

./scripts/fastq_qc.sh data/sample.fastq
# reads	3
# mean_length	10.0
# mean_phred	40.0

./scripts/filter_variants.sh chr1 data/variants.txt
# pos:12345
# pos:67890

./tests/run_tests.sh   # every script vs its expected output
```

Conda and Docker examples:

```bash
conda env create -f environment.yml && conda activate linux-practice

docker build -t linux-practice -f examples/Dockerfile .
docker run --rm linux-practice
docker run --rm -v "$PWD/data:/data" linux-practice ./count_seqs.sh /data/sample.fasta
```

SLURM examples (on a cluster, or a local single-node SLURM setup):

```bash
sbatch my_first_job.sh
sbatch examples/slurm_count_seqs.sbatch
sbatch examples/slurm_array.sbatch
squeue -u "$USER"
```

## Scope, honestly

The scripts are deliberately small teaching examples on toy data. The
same skills are used at real scale in my other repositories (conda
environments, SLURM-style job scripts, Docker/BioContainers images);
this repo is where the basics were practised and checked.

---

Part of the bioinformatics portfolio of **Muhammad Taha Sultan** (BS Bioinformatics, Quaid-i-Azam University, Islamabad). More projects: [https://muhammadtahasultan020.github.io](https://muhammadtahasultan020.github.io) · [github.com/MuhammadTahaSultan020](https://github.com/MuhammadTahaSultan020)
