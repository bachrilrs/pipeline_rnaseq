#!/usr/bin/env bash




export _JAVA_OPTIONS="-Djava.awt.headless=true"

set -euo pipefail

bash scripts/download_data.sh
bash scripts/01_fastqc_raw.sh
bash scripts/02_trim_adapters.sh
bash scripts/03_fastqc_trimmed.sh
bash scripts/04_index_genome.sh
bash scripts/05_align_reads.sh
bash scripts/06_sam_to_sorted_bam.sh
bash scripts/07_feature_counts.sh

echo "Pipeline RNA-seq terminé."
