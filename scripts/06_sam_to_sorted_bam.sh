#!/usr/bin/env bash
set -euo pipefail

for sam in data/aligned/*.sam
do
  sample=$(basename "$sam" .sam)

  samtools view \
    -b \
    -@ 4 \
    -o "data/aligned/${sample}.bam" \
    "$sam" # convertit le fichier SAM en BAM, un format binaire plus leger rapide à traiter

  samtools sort \
    -@ 4 \
    -o "data/aligned/${sample}_sort.bam" \
    "data/aligned/${sample}.bam" # trie le fichier BAM par position génomique

  samtools index "data/aligned/${sample}_sort.bam" # index le fichier BAM trié

  rm "$sam" "data/aligned/${sample}.bam" 
done

echo "BAM triés et indexés."
