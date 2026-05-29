#!/bin/bash
#SBATCH --partition=SP2
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH -J samtools
#SBATCH --mem-per-cpu=24042
#SBATCH --time=172:00:00


INPUT_DIR="."
OUTPUT_DIR="./nonhost_fastq"

mkdir -p ${OUTPUT_DIR}

echo "JOB ID: $SLURM_JOB_ID"
echo "DIR: $SLURM_SUBMIT_DIR"
echo "NODE: $SLURM_JOB_NODELIST"

for SAM in ${INPUT_DIR}/*.sam
do
    SAMPLE=$(basename ${SAM} .sam)

    echo "=============================="
    echo "Processando: ${SAMPLE}"

    samtools view -b -f 4 -F 256 ${SAM} \
    | samtools fastq \
        -0 ${OUTPUT_DIR}/${SAMPLE}_nonhost.fastq \
        -n

    echo "Finalizado: ${SAMPLE}"
done

echo "TODAS AS AMOSTRAS FINALIZADAS"
