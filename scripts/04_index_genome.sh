#!/usr/bin/env bash
set -euo pipefail

REF_GZ="data/ref/Arabidopsis_thaliana.TAIR10.dna.toplevel.fa.gz"
REF="data/ref/Arabidopsis_thaliana.TAIR10.dna.toplevel.fa"
INDEX="data/ref/Arabidopsis_thaliana.TAIR10.dna.toplevel"

gzip -dkf "$REF_GZ"

ls -lh "$REF"

bowtie-build --threads 4 "$REF" "$INDEX"

samtools index "$REF" # index le fichier fasta pour permettre un accès rapide aux séquences

echo "Index génome terminé."
