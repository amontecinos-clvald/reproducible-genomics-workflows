#!/usr/bin/env bash
#SBATCH --job-name=genomics-demo
#SBATCH --cpus-per-task=4
#SBATCH --mem=2G
#SBATCH --time=00:15:00
set -euo pipefail
cd "${SLURM_SUBMIT_DIR:?Submit from repository root}"
snakemake --cores "${SLURM_CPUS_PER_TASK:-4}" --snakefile Snakefile
