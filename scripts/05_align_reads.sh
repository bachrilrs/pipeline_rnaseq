#!/usr/bin/env bash
set -euo pipefail

mkdir -p data/aligned results/logs

INDEX="data/ref/Arabidopsis_thaliana.TAIR10.dna.toplevel"
for file in data/trimmed/*_trim.fastq.gz
do
  sample=$(basename "$file" _trim.fastq.gz)

  bowtie \
    --best \
    --strata \
    -M 1 \
    -S \
    -p 4 \
    "$INDEX" \
    "$file" \
    "data/aligned/${sample}.sam" \
    2> "results/logs/${sample}_bowtie.log"
done

echo "Alignement terminé."
