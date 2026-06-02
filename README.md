# E Coli Genomics Analysis
Download and extracted FASTQ files from European Nucleotide Archive

# Fastqc
Run FastQC on all files.
Run MultiQC to untrimmed files.
Initialized get repo
# Trimmomatic
Module load for Trimmomatic and run trimmomatic command to improve the quality.
- sliding window: width 4, score20
- illumina adapter removal
- Minimum length 25
# Again Fastqc
Run FastQC on Trimmed Files.

Run Multiqc to all trimmed files.
-> Conclusion: Successfully removed low-quality reads.

# Download reference genome
Download reference genome with curl command from ncbi
Index the reference genome

# Load the modules
module load BWA/0.7.18-GCCcore-13.3.0
ml load SAMtools/1.23.1-GCC-13.3.0
ml load BCFtools/1.23.1-GCC-13.3.0

# Align trimmeed reads to reference genome
Sort and index the bam file with samtools

# Variant Calling 
Make the vcf fioe and then filtered it out
