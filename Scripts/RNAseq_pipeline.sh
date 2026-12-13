
# 1.Data
SRR5907623_1.fastq
SRR5907623_2.fastq

SRR5907624_1.fastq
SRR5907624_2.fastq

SRR5907625_1.fastq
SRR5907625_2.fastq

SRR5907626_1.fastq
SRR5907626_2.fastq

SRR5907627_1.fastq
SRR5907627_2.fastq

SRR5907628_1.fastq
SRR5907628_2.fastq

SRR5907629_1.fastq
SRR5907629_2.fastq

SRR5907630_1.fastq
SRR5907630_2.fastq

SRR5907631_1.fastq
SRR5907631_2.fastq

SRR5907632_1.fastq
SRR5907632_2.fastq

SRR5907633_1.fastq
SRR5907633_2.fastq

SRR5907634_1.fastq
SRR5907634_2.fastq

SRR5907635_1.fastq
SRR5907635_2.fastq

SRR5907636_1.fastq
SRR5907636_2.fastq

SRR5907637_1.fastq
SRR5907637_2.fastq

SRR5907638_1.fastq
SRR5907638_2.fastq

SRR5907639_1.fastq
SRR5907639_2.fastq

SRR5907640_1.fastq
SRR5907640_2.fastq

SRR5907641_1.fastq
SRR5907641_2.fastq

SRR5907642_1.fastq
SRR5907642_2.fastq

SRR5907643_1.fastq
SRR5907643_2.fastq

SRR5907644_1.fastq
SRR5907644_2.fastq

SRR5907645_1.fastq
SRR5907645_2.fastq

SRR5907646_1.fastq
SRR5907646_2.fastq

SRR5907647_1.fastq
SRR5907647_2.fastq

SRR5907648_1.fastq
SRR5907648_2.fastq

SRR5907649_1.fastq
SRR5907649_2.fastq

# 2.Merge Reads for every sample
cat SRR5907623_1.fastq SRR5907624_1.fastq SRR5907625_1.fastq SRR5907626_1.fastq > GSM2735046_1.fastq
cat SRR5907623_2.fastq SRR5907624_2.fastq SRR5907625_2.fastq SRR5907626_2.fastq > GSM2735046_2.fastq

cat SRR5907630_1.fastq SRR5907631_1.fastq SRR5907632_1.fastq SRR5907633_1.fastq > GSM2735050_1.fastq
cat SRR5907630_2.fastq SRR5907631_2.fastq SRR5907632_2.fastq SRR5907633_2.fastq > GSM2735050_2.fastq

cat SRR5907634_1.fastq SRR5907635_1.fastq SRR5907636_1.fastq SRR5907637_1.fastq > GSM2735051_1.fastq
cat SRR5907634_2.fastq SRR5907635_2.fastq SRR5907636_2.fastq SRR5907637_2.fastq > GSM2735051_2.fastq

cat SRR5907640_1.fastq SRR5907641_1.fastq SRR5907642_1.fastq SRR5907643_1.fastq > GSM2735054_1.fastq
cat SRR5907640_2.fastq SRR5907641_2.fastq SRR5907642_2.fastq SRR5907643_2.fastq > GSM2735054_2.fastq

cat SRR5907644_1.fastq SRR5907645_1.fastq SRR5907646_1.fastq SRR5907647_1.fastq > GSM2735055_1.fastq
cat SRR5907644_2.fastq SRR5907645_2.fastq SRR5907646_2.fastq SRR5907647_2.fastq > GSM2735055_2.fastq

# 3.Quality Control
fastqc GSM2735046_1.fastq GSM2735046_2.fastq
fastqc SRR5907627_1.fastq SRR5907627_2.fastq
fastqc SRR5907628_1.fastq SRR5907628_2.fastq
fastqc SRR5907629_1.fastq SRR5907629_2.fastq
fastqc GSM2735050_1.fastq GSM2735050_2.fastq
fastqc GSM2735051_1.fastq GSM2735051_2.fastq
fastqc SRR5907638_1.fastq SRR5907638_2.fastq
fastqc SRR5907639_1.fastq SRR5907639_2.fastq
fastqc GSM2735054_1.fastq GSM2735054_2.fastq
fastqc GSM2735055_1.fastq GSM2735055_2.fastq
fastqc SRR5907648_1.fastq SRR5907648_2.fastq
fastqc SRR5907649_1.fastq SRR5907649_2.fastq

# 4.Read Trimming
java -jar Trimmomatic-0.39/trimmomatic-0.39.jar PE GSM2735046_1.fastq GSM2735046_2.fastq GSM2735046_1_paired.fastq GSM2735046_1_unpaired.fastq GSM2735046_2_paired.fastq GSM2735046_2_unpaired.fastq LEADING:15 TRAILING:15 SLIDINGWINDOW:4:20 MINLEN:50
java -jar Trimmomatic-0.39/trimmomatic-0.39.jar PE SRR5907627_1.fastq SRR5907627_2.fastq SRR5907627_1_paired.fastq SRR5907627_1_unpaired.fastq SRR5907627_2_paired.fastq SRR5907627_2_unpaired.fastq LEADING:15 TRAILING:15 SLIDINGWINDOW:4:20 MINLEN:50
java -jar Trimmomatic-0.39/trimmomatic-0.39.jar PE SRR5907628_1.fastq SRR5907628_2.fastq SRR5907628_1_paired.fastq SRR5907628_1_unpaired.fastq SRR5907628_2_paired.fastq SRR5907628_2_unpaired.fastq LEADING:15 TRAILING:15 SLIDINGWINDOW:4:20 MINLEN:50
java -jar Trimmomatic-0.39/trimmomatic-0.39.jar PE SRR5907629_1.fastq SRR5907629_2.fastq SRR5907629_1_paired.fastq SRR5907629_1_unpaired.fastq SRR5907629_2_paired.fastq SRR5907629_2_unpaired.fastq LEADING:15 TRAILING:15 SLIDINGWINDOW:4:20 MINLEN:50
java -jar Trimmomatic-0.39/trimmomatic-0.39.jar PE GSM2735050_1.fastq GSM2735050_2.fastq GSM2735050_1_paired.fastq GSM2735050_1_unpaired.fastq GSM2735050_2_paired.fastq GSM2735050_2_unpaired.fastq LEADING:15 TRAILING:15 SLIDINGWINDOW:4:20 MINLEN:50
java -jar Trimmomatic-0.39/trimmomatic-0.39.jar PE GSM2735051_1.fastq GSM2735051_2.fastq GSM2735051_1_paired.fastq GSM2735051_1_unpaired.fastq GSM2735051_2_paired.fastq GSM2735051_2_unpaired.fastq LEADING:15 TRAILING:15 SLIDINGWINDOW:4:20 MINLEN:50
java -jar Trimmomatic-0.39/trimmomatic-0.39.jar PE SRR5907638_1.fastq SRR5907638_2.fastq SRR5907638_1_paired.fastq SRR5907638_1_unpaired.fastq SRR5907638_2_paired.fastq SRR5907638_2_unpaired.fastq LEADING:15 TRAILING:15 SLIDINGWINDOW:4:20 MINLEN:50
java -jar Trimmomatic-0.39/trimmomatic-0.39.jar PE SRR5907639_1.fastq SRR5907639_2.fastq SRR5907639_1_paired.fastq SRR5907639_1_unpaired.fastq SRR5907639_2_paired.fastq SRR5907639_2_unpaired.fastq LEADING:15 TRAILING:15 SLIDINGWINDOW:4:20 MINLEN:50
java -jar Trimmomatic-0.39/trimmomatic-0.39.jar PE GSM2735054_1.fastq GSM2735054_2.fastq GSM2735054_1_paired.fastq GSM2735054_1_unpaired.fastq GSM2735054_2_paired.fastq GSM2735054_2_unpaired.fastq LEADING:15 TRAILING:15 SLIDINGWINDOW:4:20 MINLEN:50
java -jar Trimmomatic-0.39/trimmomatic-0.39.jar PE GSM2735055_1.fastq GSM2735055_2.fastq GSM2735055_1_paired.fastq GSM2735055_1_unpaired.fastq GSM2735055_2_paired.fastq GSM2735055_2_unpaired.fastq LEADING:15 TRAILING:15 SLIDINGWINDOW:4:20 MINLEN:50
java -jar Trimmomatic-0.39/trimmomatic-0.39.jar PE SRR5907648_1.fastq SRR5907648_2.fastq SRR5907648_1_paired.fastq SRR5907648_1_unpaired.fastq SRR5907648_2_paired.fastq SRR5907648_2_unpaired.fastq LEADING:15 TRAILING:15 SLIDINGWINDOW:4:20 MINLEN:50
java -jar Trimmomatic-0.39/trimmomatic-0.39.jar PE SRR5907649_1.fastq SRR5907649_2.fastq SRR5907649_1_paired.fastq SRR5907649_1_unpaired.fastq SRR5907649_2_paired.fastq SRR5907649_2_unpaired.fastq LEADING:15 TRAILING:15 SLIDINGWINDOW:4:20 MINLEN:50

# 5. Allignment 
hisat2 -x genome_index -1 GSM2735046_1_paired.fastq -2 GSM2735046_2_paired.fastq -S control_0.sam
hisat2 -x genome_index -1 SRR5907627_1_paired.fastq -2 SRR5907627_2_paired.fastq -S control_1.sam
hisat2 -x genome_index -1 SRR5907628_1_paired.fastq -2 SRR5907628_2_paired.fastq -S control_2.sam
hisat2 -x genome_index -1 SRR5907629_1_paired.fastq -2 SRR5907629_2_paired.fastq -S control_3.sam
hisat2 -x genome_index -1 GSM2735050_1_paired.fastq -2 GSM2735050_2_paired.fastq -S AOM_DSS_0.sam
hisat2 -x genome_index -1 GSM2735051_1_paired.fastq -2 GSM2735051_2_paired.fastq -S AOM_DSS_1.sam
hisat2 -x genome_index -1 SRR5907638_1_paired.fastq -2 SRR5907638_2_paired.fastq -S AOM_DSS_2.sam
hisat2 -x genome_index -1 SRR5907639_1_paired.fastq -2 SRR5907639_2_paired.fastq -S AOM_DSS_3.sam
hisat2 -x genome_index -1 GSM2735054_1_paired.fastq -2 GSM2735054_2_paired.fastq -S AOM_DSS_CUR_0.sam
hisat2 -x genome_index -1 GSM2735055_1_paired.fastq -2 GSM2735055_2_paired.fastq -S AOM_DSS_CUR_1.sam
hisat2 -x genome_index -1 SRR5907648_1_paired.fastq -2 SRR5907648_2_paired.fastq -S AOM_DSS_CUR_2.sam
hisat2 -x genome_index -1 SRR5907649_1_paired.fastq -2 SRR5907649_2_paired.fastq -S AOM_DSS_CUR_3.sam

# 6.Convert Sam into Bam
samtools view -h -o control_0.bam control_0.sam
samtools view -h -o control_1.bam control_1.sam
samtools view -h -o control_2.bam control_2.sam
samtools view -h -o control_3.bam control_3.sam
samtools view -h -o AOM_DSS_0.bam AOM_DSS_0.sam
samtools view -h -o AOM_DSS_1.bam AOM_DSS_1.sam
samtools view -h -o AOM_DSS_2.bam AOM_DSS_2.sam
samtools view -h -o AOM_DSS_3.bam AOM_DSS_3.sam
samtools view -h -o AOM_DSS_CUR_0.bam AOM_DSS_CUR_0.sam
samtools view -h -o AOM_DSS_CUR_1.bam AOM_DSS_CUR_1.sam
samtools view -h -o AOM_DSS_CUR_2.bam AOM_DSS_CUR_2.sam
samtools view -h -o AOM_DSS_CUR_3.bam AOM_DSS_CUR_3.sam

# 7.sort of Bam files
samtools sort control_0.bam > control_0_sorted.bam
samtools sort control_1.bam > control_1_sorted.bam
samtools sort control_2.bam > control_2_sorted.bam
samtools sort control_3.bam > control_3_sorted.bam
samtools sort AOM_DSS_0.bam > AOM_DSS_0_sorted.bam
samtools sort AOM_DSS_1.bam > AOM_DSS_1_sorted.bam
samtools sort AOM_DSS_2.bam > AOM_DSS_2_sorted.bam
samtools sort AOM_DSS_3.bam > AOM_DSS_3_sorted.bam
samtools sort AOM_DSS_CUR_0.bam > AOM_DSS_CUR_0_sorted.bam
samtools sort AOM_DSS_CUR_1.bam > AOM_DSS_CUR_1_sorted.bam
samtools sort AOM_DSS_CUR_2.bam > AOM_DSS_CUR_2_sorted.bam
samtools sort AOM_DSS_CUR_3.bam > AOM_DSS_CUR_3_sorted.bam

# 8. index of Bam files
samtools index control_0_sorted.bam
samtools index control_1_sorted.bam
samtools index control_2_sorted.bam
samtools index control_3_sorted.bam
samtools index AOM_DSS_0_sorted.bam
samtools index AOM_DSS_1_sorted.bam
samtools index AOM_DSS_2_sorted.bam
samtools index AOM_DSS_3_sorted.bam
samtools index AOM_DSS_CUR_0_sorted.bam
samtools index AOM_DSS_CUR_1_sorted.bam
samtools index AOM_DSS_CUR_2_sorted.bam
samtools index AOM_DSS_CUR_3_sorted.bam

# 9.Transcript Quantification
stringtie control_0_sorted.bam -G Mus_musculus.GRCm39.115.gtf -e -B -o control_0.gtf -p 8
stringtie control_1_sorted.bam -G Mus_musculus.GRCm39.115.gtf -e -B -o control_1.gtf -p 8
stringtie control_2_sorted.bam -G Mus_musculus.GRCm39.115.gtf -B -e -o control_2.gtf -p 8
stringtie control_3_sorted.bam -G Mus_musculus.GRCm39.115.gtf -e -B -o control_3.gtf -p 8
stringtie AOM_DSS_0_sorted.bam -G Mus_musculus.GRCm39.115.gtf -e -B -o AOM_DSS_0.gtf -p 8
stringtie AOM_DSS_1_sorted.bam -G Mus_musculus.GRCm39.115.gtf -e -B -o AOM_DSS_1.gtf -p 8
stringtie AOM_DSS_2_sorted.bam -G Mus_musculus.GRCm39.115.gtf -e -B -o AOM_DSS_2.gtf -p 8
stringtie AOM_DSS_3_sorted.bam -G Mus_musculus.GRCm39.115.gtf -e -B -o AOM_DSS_3.gtf -p 8
stringtie AOM_DSS_CUR_0_sorted.bam -G Mus_musculus.GRCm39.115.gtf -e -B -o AOM_DSS_CUR_0.gtf -p 8
stringtie AOM_DSS_CUR_1_sorted.bam -G Mus_musculus.GRCm39.115.gtf -e -B -o AOM_DSS_CUR_1.gtf -p 8
stringtie AOM_DSS_CUR_2_sorted.bam -G Mus_musculus.GRCm39.115.gtf -e -B -o AOM_DSS_CUR_2.gtf -p 8
stringtie AOM_DSS_CUR_3_sorted.bam -G Mus_musculus.GRCm39.115.gtf -e -B -o AOM_DSS_CUR_3.gtf -p 8

# 10.Transcript List Generation
printf "%s\n" control_0.gtf control_1.gtf control_2.gtf control_3.gtf AOM_DSS_0.gtf AOM_DSS_1.gtf AOM_DSS_2.gtf AOM_DSS_3.gtf AOM_DSS_CUR_0.gtf AOM_DSS_CUR_1.gtf AOM_DSS_CUR_2.gtf AOM_DSS_CUR_3.gtf > mergelist.txt


# 11.Transcript Merging and comparison
./gffcompare -r Mus_musculus.GRCm39.115.gtf -i mergelist.txt -o merge-comp


# 12.Transcript Re-quantification
stringtie control_0_sorted.bam -G merge-comp.combined.gtf -e -B -o control_0_quant.gtf -A control_0_gene_abund.tab -p 8
stringtie control_1_sorted.bam -G merge-comp.combined.gtf -e -B -o control_1_quant.gtf -A control_1_gene_abund.tab -p 8
stringtie control_2_sorted.bam -G merge-comp.combined.gtf -e -B -o control_2_quant.gtf -A control_2_gene_abund.tab -p 8
stringtie control_3_sorted.bam -G merge-comp.combined.gtf -e -B -o control_3_quant.gtf -A control_3_gene_abund.tab -p 8
stringtie AOM_DSS_0_sorted.bam -G merge-comp.combined.gtf -e -B -o AOM_DSS_0_quant.gtf -A AOM_DSS_0_gene_abund.tab -p 8
stringtie AOM_DSS_1_sorted.bam -G merge-comp.combined.gtf -e -B -o AOM_DSS_1_quant.gtf -A AOM_DSS_1_gene_abund.tab -p 8
stringtie AOM_DSS_2_sorted.bam -G merge-comp.combined.gtf -e -B -o AOM_DSS_2_quant.gtf -A AOM_DSS_2_gene_abund.tab -p 8
stringtie AOM_DSS_3_sorted.bam -G merge-comp.combined.gtf -e -B -o AOM_DSS_3_quant.gtf -A AOM_DSS_3_gene_abund.tab -p 8
stringtie AOM_DSS_CUR_0_sorted.bam -G merge-comp.combined.gtf -e -B -o AOM_DSS_CUR_0_quant.gtf -A AOM_DSS_CUR_0_gene_abund.tab -p 8
stringtie AOM_DSS_CUR_1_sorted.bam -G merge-comp.combined.gtf -e -B -o AOM_DSS_CUR_1_quant.gtf -A AOM_DSS_CUR_1_gene_abund.tab -p 8
stringtie AOM_DSS_CUR_2_sorted.bam -G merge-comp.combined.gtf -e -B -o AOM_DSS_CUR_2_quant.gtf -A AOM_DSS_CUR_2_gene_abund.tab -p 8
stringtie AOM_DSS_CUR_3_sorted.bam -G merge-comp.combined.gtf -e -B -o AOM_DSS_CUR_3_quant.gtf -A AOM_DSS_CUR_3_gene_abund.tab -p 8

# 13.Sample List Generation
cat > samplelist.txt << EOF
> ctrl1                  /home/ali-nawar/Mus-transcriptomics/control_0_quant.gtf
> ctrl2                  /home/ali-nawar/Mus-transcriptomics/control_1_quant.gtf
> ctrl3                  /home/ali-nawar/Mus-transcriptomics/control_2_quant.gtf
> ctrl4                  /home/ali-nawar/Mus-transcriptomics/control_3_quant.gtf
> AOM_DSS1               /home/ali-nawar/Mus-transcriptomics/AOM_DSS_0_quant.gtf
> AOM_DSS2               /home/ali-nawar/Mus-transcriptomics/AOM_DSS_1_quant.gtf
> AOM_DSS3               /home/ali-nawar/Mus-transcriptomics/AOM_DSS_2_quant.gtf
> AOM_DSS4               /home/ali-nawar/Mus-transcriptomics/AOM_DSS_3_quant.gtf
> AOM_DSS_CUR1           /home/ali-nawar/Mus-transcriptomics/AOM_DSS_CUR_0_quant.gtf
> AOM_DSS_CUR2           /home/ali-nawar/Mus-transcriptomics/AOM_DSS_CUR_1_quant.gtf
> AOM_DSS_CUR3           /home/ali-nawar/Mus-transcriptomics/AOM_DSS_CUR_2_quant.gtf
> AOM_DSS_CUR4           /home/ali-nawar/Mus-transcriptomics/AOM_DSS_CUR_3_quant.gtf
> EOF


# 14.Gene and Transcript Count Matrix Generation
prepDE.py -i samplelist.txt -g gene_count_matrix.csv -t transcript_count_matrix.csv

