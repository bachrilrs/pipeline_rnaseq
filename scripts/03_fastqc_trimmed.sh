#!/usr/bin/env bash
set -euo pipefail

mkdir -p data/trimmed results/logs

ADAPTER="AGATCGGAAGAGCACACGTCTGAACTCCAGTCACCAGATCATCTCGTATG"

for file in data/raw_uncompressed/*.fastq
do
  sample=$(basename "$file" .fastq)

  cutadapt \
    -a "$ADAPTER" \
    -m 15 \
    -o "data/trimmed/${sample}_trim.fastq.gz" \
    "$file" \
    > "results/logs/${sample}_cutadapt.log"
done

echo "Trimming terminé."
