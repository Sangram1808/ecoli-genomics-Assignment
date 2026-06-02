#!/bin/bash

module load SAMtools/1.23.1-GCC-13.3.0
module load BCFtools/1.23.1-GCC-13.3.0

echo -e "Sample\tRaw_reads\tTrimmed_reads\tAligned_reads\tVariants" \
> summary_stats.tsv

for R1 in /scratch/ss11394/ecoli_variation/Project/untrimmed_fastq/*_1.fastq.gz
do 
SAMPLE=$(basename "$R1" _1.fastq.gz)
echo "Processing $SAMPLE"
# Raw Reads (R1 + R2)
RAW1=$(zcat "$R1" | wc -l)
 RAW2=$(zcat /scratch/ss11394/ecoli_variation/Project/untrimmed_fastq/${SAMPLE}_2.fastq.gz | wc -l)
RAW_READS=$(((RAW1 + RAW2) / 4))

# Trimmed Reads

TRIM1=$(cat /scratch/ss11394/ecoli_variation/Project/trimmed_fastq/${SAMPLE}_1.trim.fastq | wc -l)
TRIM2=$(cat /scratch/ss11394/ecoli_variation/Project/trimmed_fastq/${SAMPLE}_2.trim.fastq | wc -l)
TRIM_READS=$(((TRIM1 + TRIM2) / 4))



# Aligned Reads
ALIGNED_READS=$(samtools view -c -F 0x4 \
/scratch/ss11394/ecoli_variation/Project/results/bam/${SAMPLE}.bam)

# Variants
VARIANTS=$(grep -v "^#" \
/scratch/ss11394/ecoli_variation/Project/results/vcf/variants_filtered.vcf | wc -l)

echo -e "${SAMPLE}\t${RAW_READS}\t${TRIM_READS}\t${ALIGNED_READS}\t${VARIANTS}" >> summary_stats.tsv
done