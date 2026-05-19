#!/usr/bin/env bash
set -euo pipefail

GTF="data/ref/Arabidopsis_thaliana.TAIR10.50.gtf.gz"

featureCounts \
  -a "$GTF" \
  -o data/counts/counts.tsv \
  --fracOverlap 0.5 \
  --largestOverlap \
  -T 4 \
  data/aligned/*_sort.bam \
  -M \
  --primary

sed 1d data/counts/counts.tsv \
  | cut -f 1,7- \
  | sed 's#data/aligned/##g' \
  | sed 's/_sort.bam//g' \
  > data/counts/counts_edgeR.tsv

echo "Matrice de comptage générée."
