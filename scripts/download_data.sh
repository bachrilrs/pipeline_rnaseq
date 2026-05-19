#!/usr/bin/env bash
set -euo pipefail

mkdir -p data/raw data/ref

for srr in SRR2147186 SRR2147187 SRR2147188 SRR2147189 SRR2147190 SRR2147191
do
  wget -nc -P data/raw \
    "https://web-genobioinfo.toulouse.inrae.fr/~mzytnicki/Cours_sRNA-Seq/${srr}_1M.fastq.xz"
done

wget -nc -P data/ref \
  "https://ftp.ensemblgenomes.ebi.ac.uk/pub/plants/release-50/fasta/arabidopsis_thaliana/dna/Arabidopsis_thaliana.TAIR10.dna.toplevel.fa.gz"

wget -nc -P data/ref \
  "https://ftp.ensemblgenomes.ebi.ac.uk/pub/plants/release-50/gtf/arabidopsis_thaliana/Arabidopsis_thaliana.TAIR10.50.gtf.gz"

echo "Données téléchargées."
