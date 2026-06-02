#! /bin/bash

module load Trimmomatic/0.39-Java-17
mkdir results/trimmed_fastq
 for fwd in untrimmed_fastq/*_1.fastq.gz
 do 
    sample=$(basename $fwd _1.fastq.gz)
    echo "Processing $sample"
  trimmomatic PE untrimmed_fastq/${sample}_1.fastq.gz untrimmed_fastq/${sample}_2.fastq.gz \
               trimmed_fastq/${sample}_1.trim.fastq.gz trimmed_fastq/${sample}_1un.trim.fastq.gz \
              trimmed_fastq/${sample}_2.trim.fastq.gz trimmed_fastq/${sample}_2un.trim.fastq.gz \
                 SLIDINGWINDOW:4:20 MINLEN:25 ILLUMINACLIP:data/NexteraPE-PE.fa:2:40:15
                 done 
# Run FASTQC on trimmed files
module load FastQC/0.12.1-Java-11
fastqc trimmed_fastq/*_1.trim.fastq.gz trimmed_fastq/*_2.trim.fastq.gz

# Move trimmed FASTQC results to appropriate folder
mkdir results/trimmed_fastqc
mv trimmed_fastq/*.zip results/trimmed_fastqc
mv trimmed_fastq/*.html results/trimmed_fastqc

# Combine trimmed FASTQC reports with multiQC
module load MultiQC/1.28-foss-2024a
multiqc results/trimmed_fastqc -o results/trimmed_multiqc
