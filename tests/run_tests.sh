#!/usr/bin/env bash
# Smoke tests: every script runs and matches its expected output.
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0
check() { # name expected_file command...
  local name="$1" expected="$2"; shift 2
  if diff -u "$expected" <("$@") > /dev/null; then echo "PASS $name"
  else echo "FAIL $name"; diff -u "$expected" <("$@") || true; fail=1; fi
}
check count_seqs        expected/count_seqs.out            ./count_seqs.sh data/sample.fasta
check fasta_stats       expected/fasta_stats.out           ./scripts/fasta_stats.sh data/sample.fasta
check fastq_qc          expected/fastq_qc.out              ./scripts/fastq_qc.sh data/sample.fastq
check filter_variants   expected/filter_variants_chr1.out  ./scripts/filter_variants.sh chr1 data/variants.txt
check permissions_demo  expected/permissions_demo.out      ./scripts/permissions_demo.sh
# gzip inputs
gzip -c data/sample.fasta > /tmp/sample.fasta.gz
if [ "$(./count_seqs.sh /tmp/sample.fasta.gz | tail -1)" = "4" ]; then echo "PASS count_seqs_gzip"; else echo "FAIL count_seqs_gzip"; fail=1; fi
# process demo
out="$(./scripts/process_demo.sh)"
if grep -q "finished with exit code 0" <<< "$out"; then echo "PASS process_demo"; else echo "FAIL process_demo"; fail=1; fi
# error handling: missing file must exit non-zero
if ./count_seqs.sh no_such_file.fasta 2>/dev/null; then echo "FAIL error_handling"; fail=1; else echo "PASS error_handling"; fi
# SLURM scripts: syntax + executable bit
for f in my_first_job.sh long_job.sh examples/slurm_count_seqs.sbatch examples/slurm_array.sbatch; do
  if bash -n "$f" && [ -x "$f" ]; then echo "PASS slurm $f"; else echo "FAIL slurm $f"; fail=1; fi
done
exit $fail
