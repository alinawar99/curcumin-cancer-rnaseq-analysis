# Curcumin in Colitis-Associated Colon Cancer: RNA-seq Analysis

Re-analysis of public RNA-seq data (GEO: GSE102342) from colon
epithelial cells in the AOM/DSS mouse model, to study the effect
of curcumin on gene expression.

## Samples
*Mus musculus*, paired-end reads, 4 replicates per group:
- Control
- AOM/DSS (cancer)
- AOM/DSS + Curcumin

## Upstream pipeline (Linux)
1. Merging FASTQ files from multiple runs
2. Quality control (FastQC)
3. Trimming (Trimmomatic)
4. Alignment (HISAT2)
5. BAM conversion, sorting and indexing (samtools)
6. Quantification (StringTie, Ensembl GRCm39.115)
7. Annotation comparison (gffcompare) and re-quantification
8. Count matrices (prepDE.py)

## Downstream analysis (R)
1. Gene-level count summarization and low-count filtering
2. VST transformation and PCA
3. Differential expression with DESeq2:
   - AOM/DSS vs Control
   - AOM/DSS + Curcumin vs AOM/DSS
4. Heatmaps (top 50 genes) and volcano plots
   (padj < 0.05, |log2FC| > 1)
5. GO classification (Biological Process)
6. GO enrichment (Molecular Function)
7. cnetplot and heatplot visualizations

## Repository structure
| Folder | Content |
|---|---|
| `Data/` | Input data for the analysis |
| `Scripts/` | Linux pipeline and R scripts |
| `Figures/` | Plots |
| `Results/` | DESeq2 and GO result tables |

## Author
**Ali Nawar**, MSc student in Marine Biotechnology
