# Docker practice example: a small image with the practice scripts.
# Build: docker build -t linux-practice -f examples/Dockerfile .
# Run:   docker run --rm linux-practice ./count_seqs.sh data/sample.fasta
# Mount data from the host instead:
#   docker run --rm -v "$PWD/data:/data" linux-practice ./count_seqs.sh /data/sample.fasta
FROM ubuntu:24.04
WORKDIR /practice
COPY count_seqs.sh ./
COPY scripts/ ./scripts/
COPY data/ ./data/
RUN chmod +x count_seqs.sh scripts/*.sh
CMD ["./count_seqs.sh", "data/sample.fasta"]
