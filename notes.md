# Linux practice notes

Commands practised in this repository:

- `grep -c "^>" sample.fasta` — count FASTA sequences (see `count_seqs.sh`)
- `grep '^chr1' variants.txt | awk '{print $2}' > chr1_positions.txt` — extract chr1 positions
- `sbatch my_first_job.sh` — submit a SLURM job
- `squeue -u $USER` — check queued jobs
- `./scripts/fasta_stats.sh data/sample.fasta` — length + GC% per sequence (awk)
- `./scripts/fastq_qc.sh data/sample.fastq` — read count, mean length/quality (awk)
- `./scripts/filter_variants.sh chr1 data/variants.txt` — grep + awk + sort + sed
- `chmod 600 private.txt` / `chmod 755 hello.sh` — see `scripts/permissions_demo.sh`
- `sleep 1 & pid=$!; wait "$pid"` — background processes, see `scripts/process_demo.sh`
- `conda env create -f environment.yml` — pinned practice environment
- `docker build -t linux-practice -f examples/Dockerfile .` — Docker example
