#!/bin/bash
#SBATCH --partition=SP2
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH -J fastp_tre
#SBATCH --mem-per-cpu=24042
#SBATCH --time=172:00:00

# OpenMP settings:
export OMP_NUM_THREADS=1
export MKL_NUM_THREADS=1
export OMP_PLACES=threads
export OMP_PROC_BIND=spread

echo $SLURM_JOB_ID
echo $SLURM_SUBMIT_DIR
echo $SLURM_JOB_NODELIST

module load fastp

# pasta com os fastq
INPUT_DIR="../sra"

# pasta de saída
OUTPUT_DIR="."


# loop para todas as amostras
for R1 in ${INPUT_DIR}/*_1.fastq.gz  
do

    # extrai nome da amostra
    SAMPLE=$(basename $R1 _1.fastq.gz)

    

    echo "Processando amostra: $SAMPLE"

fastp \
    --cut_front \
    --cut_tail \
    --cut_window_size 4 \
    --cut_mean_quality 20 \
    --trim_poly_g \
    --length_required 50 \
    -i $R1 \
    -q 20 \
    -u 30 \
    -n 5 \
    -o ${OUTPUT_DIR}/${SAMPLE}.trimmed.fastq.gz \
    -h ${OUTPUT_DIR}/${SAMPLE}.html \
    -j ${OUTPUT_DIR}/${SAMPLE}.json \
    -w $SLURM_CPUS_PER_TASK

done
