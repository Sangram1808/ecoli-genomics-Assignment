#! /bin/bash

# Align trimmed reads to E coli and call variants

# Download reference genome
# mkdir data
 #mkdir data/ref_genome
 #curl -L -o data/ref_genome/ecoli_rel606.fasta.gz ftp://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/000/017/985/GCA_000017985.1_ASM1798v1/GCA_000017985.1_ASM1798v1_genomic.fna.gz
#gunzip data/ref_genome/ecoli_rel606.fasta.gz

# Index the reference genome
 #module load BWA/0.7.18-GCCcore-13.3.0
 #bwa index data/ref_genome/ecoli_rel606.fasta

# Make output directories
#mkdir results/sam results/bam results/bcf results/vcf
#gunzip /scratch/ss11394/ecoli_variation/Project/trimmed_fastq/*_1.trim.fastq.gz
#gunzip /scratch/ss11394/ecoli_variation/Project/trimmed_fastq/*_2.trim.fastq.gz
  #module load BWA/0.7.18-GCCcore-13.3.0
 # ml load SAMtools/1.23.1-GCC-13.3.0
  #ml load BCFtools/1.23.1-GCC-13.3.0
 #for fwd in trimmed_fastq/*_1.trim.fastq
 #do 
  #sample=$(basename $fwd _1.trim.fastq)
 #echo "Forward read file is $fwd"
 #echo "Processing sample $sample"
 #done
 # Align 
# bwa mem data/ref_genome/ecoli_rel606.fasta \
  # $fwd trimmed_fastq/${sample}_2.trim.fastq \
  # > results/sam/${sample}.sam
 # Convert to bam format
 #samtools view -S -b results/sam/${sample}.sam \
 #> results/bam/${sample}.bam

# Sort & index the bam file 
#samtools sort -o results/bam/${sample}.sorted.bam results/bam/${sample}.bam
#samtools index results/bam/${sample}.sorted.bam
#done
# Variant calling
module load BCFtools/1.23.1-GCC-13.3.0
#bcftools mpileup -O b -o results/bcf/variants.bcf -f data/ref_genome/ecoli_rel606.fasta results/bam/*.sorted.bam
#bcftools call --ploidy 1 -m -v  -o results/vcf/variants.vcf results/bcf/variants.bcf

#done
vcfutils.pl varFilter results/vcf/variants.vcf > results/vcf/variants_filtered.vcf
  