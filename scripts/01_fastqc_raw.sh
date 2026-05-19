#!/usr/bin/env bash
set -euo pipefail

mkdir -p data/qc data/raw_uncompressed

for file in data/raw/*.fastq.xz 
do
  sample=$(basename "$file" .fastq.xz)

  xz -dc "$file" > "data/raw_uncompressed/${sample}.fastq" # decompresse le fichier .fastq.xz et le place dans data/raw_uncompressed

  fastqc \
    --nogroup \
    --threads 4 \
    --outdir data/qc \
    "data/raw_uncompressed/${sample}.fastq" # 
done

echo "FastQC raw terminé."
