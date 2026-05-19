#!/usr/bin/env bash
set -euo pipefail

ENV_NAME="RNASeq+Assemblage"

echo "========================================="
echo "Création environnement : $ENV_NAME"
echo "========================================="

mamba create -y \
  -n "$ENV_NAME" \
  -c conda-forge \
  -c bioconda \
  python=3.11 \
  r-base=4.4 \
  igv \
  viennarna \
  infernal \
  trnascan-se \
  sra-tools \
  cutadapt \
  fastqc \
  multiqc \
  bowtie \
  samtools \
  subread \
  bedtools \
  mirdeep2 \
  wget \
  curl \
  xz \
  pigz \
  pandas \
  matplotlib \
  seaborn \
  jupyterlab \
  r-biocmanager \
  bioconductor-deseq2 \
  bioconductor-edger \
  bioconductor-limma \
  bioconductor-rtracklayer \
  bioconductor-chippeakanno \
  bioconductor-genomicranges \
  bioconductor-genomicfeatures \
  bioconductor-rsamtools \
  r-tidyverse \
  r-pheatmap \
  r-gplots \
  r-ggplot2

echo ""
echo "Activation :"
echo "conda activate $ENV_NAME"
