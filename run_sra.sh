#!/bin/bash
#SBATCH --partition=SP2
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH -J sra
#SBATCH --mem-per-cpu=24042
#SBATCH --time=72:00:00
#OpenMP settings:
export OMP_NUM_THREADS=1
export MKL_NUM_THREADS=1
export OMP_PLACES=threads
export OMP_PROC_BIND=spread
echo $SLURM_JOB_ID
echo $SLURM_SUBMIT_DIR
echo $SLURM_JOB_NODELIST
# ==========================================
# Script para baixar múltiplos SRR do NCBI
# usando fasterq-dump (SRA Toolkit)
# ==========================================

# Arquivo contendo um SRR por linha
LISTA="SraAccList.csv"

# Pasta de saída
OUTDIR="."

# Número de threads
THREADS=4



# Loop pelos SRR
while read SRR
do
    # Ignora linhas vazias
    [[ -z "$SRR" ]] && continue

    echo "===================================="
    echo "Baixando: ${SRR}"
    echo "===================================="

    fasterq-dump \
        ${SRR} \
        --split-files \
        --threads ${THREADS} \
        --outdir ${OUTDIR}

    # Compactar FASTQ
    gzip ${OUTDIR}/${SRR}*.fastq

done < ${LISTA}

echo "Download concluído."
