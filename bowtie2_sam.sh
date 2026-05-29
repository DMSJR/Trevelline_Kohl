#!/bin/bash
#SBATCH --partition=SP2
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH -J bt2
#SBATCH --mem-per-cpu=24042
#SBATCH --time=172:00:00

export OMP_NUM_THREADS=1
export MKL_NUM_THREADS=1
export OMP_PLACES=threads
export OMP_PROC_BIND=spread

echo "JOB ID: $SLURM_JOB_ID"
echo "DIR: $SLURM_SUBMIT_DIR"
echo "NODE: $SLURM_JOB_NODELIST"

INPUT_DIR="../fastp"
INDEX="/temporario2/dmarques/GRCm39_mm39/mouse_mm39"
OUTPUT_DIR="."
for READ in ${INPUT_DIR}/*.trimmed.fastq.gz
do

    SAMPLE=$(basename ${READ} .trimmed.fastq.gz)

    echo "=============================="
    echo "Processando: ${SAMPLE}"
    echo "=============================="

    bowtie2 \
        -D 20 \
        -R 3 \
        -N 0 \
        -L 20 \
        -x ${INDEX} \
        -U ${READ} \
        --very-sensitive-local \
        --threads 8 \
        -S ${OUTPUT_DIR}/${SAMPLE}.sam \
        2> ${OUTPUT_DIR}/${SAMPLE}_bowtie2.log

    echo "Finalizado: ${SAMPLE}"

done
