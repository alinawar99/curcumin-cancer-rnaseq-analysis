# 1.Libray required Packages
library(DESeq2)
library(dplyr)
library(org.Mm.eg.db)
library(clusterProfiler)
library(enrichplot)
library(ggrepel)
library(pheatmap)


# 2.Create Metadata
metadata = data.frame(sample = c("AOM_DSS1", "AOM_DSS2", "AOM_DSS3", "AOM_DSS4",
                                 "AOM_DSS_CUR1", "AOM_DSS_CUR2", "AOM_DSS_CUR3",
                                 "AOM_DSS_CUR4", "ctrl1", "ctrl2", "ctrl3", "ctrl4"),
                      condition = c("cancer", "cancer", "cancer", "cancer",
                                    "cancer+curcumin", "cancer+curcumin", "cancer+curcumin", 
                                    "cancer+curcumin", "control", "control", "control", "control"))
write.csv(metadata, "C:/shared_vm/metadata.csv", row.names = F)

# 3.Read Files
counts1 = read.csv("C:/shared_vm/gene_count_matrix.csv", row.names = 1, check.names = F)
meta = read.csv("C:/shared_vm/metadata.csv", row.names = 1)

# 4.Gene ID Cleaning and Sum Duplicates 
counts1$gene = sub(".*\\|", "", row.names(counts1))
count_gene = counts1 %>% group_by(gene) %>% summarise(across(where(is.numeric), sum))
count_gene = as.data.frame(count_gene)
row.names(count_gene) = count_gene$gene
count_gene$gene = NULL
all(colnames(count_gene) %in% rownames(meta))

# 5.Low-Count Gene Filtering
keep = rowSums(count_gene >= 10) >= 2
count_filt = count_gene[keep,]

# 6.DESeqDataSet Construction
dds = DESeqDataSetFromMatrix(countData = count_filt, colData = meta, design = ~condition)

# 7.Normalization & PCA
vsd = vst(dds, blind = TRUE)
plotPCA(vsd, intgroup = "condition")

# 8.Differential Expression Analysis
dds = DESeq(dds)
res_cancer_control = results(dds, contrast = c("condition", "cancer", "control"))
df_res_cancer_control = as.data.frame(res_cancer_control)
write.csv(df_res_cancer_control, "C:/shared_vm/df_res_cancer_control.csv")

res_curcumin_cancer = results(dds, contrast = c("condition", "cancer+curcumin", "cancer"))
df_res_curcumin_cancer = as.data.frame(res_curcumin_cancer)
write.csv(df_res_curcumin_cancer, "C:/shared_vm/df_res_curcumin_cancer.csv")


# 9. Heatmap of top 50 DEGs: Curcumin vs Cancer
top50_curcumin_cancer = head(order(res_curcumin_cancer$padj), 50) 
samples = colData(dds)$condition %in% c("cancer+curcumin","cancer")

L = pheatmap(assay(vsd)[top50_curcumin_cancer, samples], scale = "row",
             cutree_rows = 2, cutree_cols = 2, fontsize_row = 6.5,
             annotation_col = meta, main = "curcumin and cancer")
ggsave("Pheatmap_curcumin+cancer and cancer.png", L, width = 12, height = 7,
       dpi = 600, bg = "white")

# 10. Heatmap of top 50 DEGs: Cancer vs control
top50_cancer_control = head(order(res_cancer_control$padj), 50) 
samples2 = colData(dds)$condition %in% c("cancer", "control")

S =  pheatmap(assay(vsd)[top50_cancer_control, samples2], scale = "row",
              cutree_rows = 2, cutree_cols = 2, fontsize_row = 6.5,
              annotation_col = meta,
              main = "pheatmap cancer and control")
ggsave("Pheatmap_cancer and control.png", S, width = 12, height = 7, 
       dpi = 600, bg = "white")


# 11. Classification of DEGs and volcanoplot: Curcumin vs Cancer
df_res_curcumin_cancer$significance = "Not significant"

df_res_curcumin_cancer$significance[
  df_res_curcumin_cancer$padj < 0.05 & df_res_curcumin_cancer$log2FoldChange > 1] = "Upregulated" 

df_res_curcumin_cancer$significance[
  df_res_curcumin_cancer$padj < 0.05 & df_res_curcumin_cancer$log2FoldChange < -1] = "Downregulated" 

df_res_curcumin_cancer$gene_name = rownames(df_res_curcumin_cancer)


T = ggplot(df_res_curcumin_cancer, aes(x = log2FoldChange,
                                       y = -log10(padj),
                                       colour = significance)) +
  geom_point(alpha = 0.7, size = 1.5) + 
  
  geom_text_repel(aes = (label = rownames(df_res_curcumin_cancer)),
                  size = 3, max.overlaps = 20) +
  
  scale_color_manual(values = c("Upregulated" = "red",
                                "Downregulated" = "blue",
                                "Not significant" = "grey")) +
  geom_vline(xintercept = c(-1, 1), linetype = "dashed") + 
  geom_hline(yintercept = -log10(0.05), 
             linetype = "dashed") + 
  labs(title = "Curcumin vs Cancer", 
       x = "Log2 Fold Change", y = "-Log10 Adjusted P-value", 
       color = "Expression") + theme_classic()
ggsave("Volcanoplot Curcumin vs Cancer.png", T, width = 5, height = 5, dpi = 600)


# 12. Classification of DEGs and volcanoplot: Cancer vs Control
  df_res_cancer_control$significance = "Not significant"
df_res_cancer_control$significance[
  df_res_cancer_control$padj < 0.05 & df_res_cancer_control$log2FoldChange > 1] = "Upregulated" 

df_res_cancer_control$significance[
  df_res_cancer_control$padj < 0.05 & df_res_cancer_control$log2FoldChange < -1] = "Downregulated" 

Z = ggplot(df_res_cancer_control, aes(x = log2FoldChange,
                                      y = -log10(padj),
                                      colour = significance)) +
  geom_point(alpha = 0.7, size = 1.5) +
  scale_color_manual(values = c("Upregulated" = "red",
                                "Downregulated" = "blue",
                                "Not significant" = "grey)) +
  geom_vline(xintercept = c(-1, 1),
             linetype = "dashed") +
  geom_hline(yintercept = -log10(0.05),
             linetype = "dashed") +
  labs(title = "Cancer vs Control",
       x = "Log2 Fold Change",
       y = "-Log10 Adjusted P-value",
       color = "Expression") + 
  theme_classic()   

ggsave("Volcanoplot Cancer vs Control.png", Z, width = 8, height = 4, dpi = 600)

# 13. Extraction of up and downregulated genes
Upregulated_curcumin_cancer = subset(df_res_curcumin_cancer, significance == "Upregulated")

Downregulated_curcumin_cancer = subset(df_res_curcumin_cancer, significance == "Downregulated")

Upregulated_cancer_control = subset(df_res_cancer_control, significance == "Upregulated")

Downregulated_cancer_control = subset(df_res_cancer_control, significance == "Downregulated")


# 14. Gene ID conversion (SYMBOL to ENTREZID)
Up_curcumin_annots =AnnotationDbi::select(org.Mm.eg.db, keys = rownames(Upregulated_curcumin_cancer),
                                          columns = "ENTREZID",
                                          keytype = "SYMBOL")


Down_curcumin_annots =AnnotationDbi::select(org.Mm.eg.db, keys = rownames(Downregulated_curcumin_cancer),
                                            columns = "ENTREZID",
                                            keytype = "SYMBOL")

Up_cancer_annots =AnnotationDbi::select(org.Mm.eg.db, keys = rownames(Upregulated_cancer_control),
                                        columns = "ENTREZID",
                                        keytype = "SYMBOL")

Down_cancer_annots =AnnotationDbi::select(org.Mm.eg.db, keys = rownames(Downregulated_cancer_control),
                                          columns = "ENTREZID",
                                          keytype = "SYMBOL")


# 15. GO classification of DEGs
Up_curcumin_final = groupGO(gene = Up_curcumin_annots$ENTREZID,
                            OrgDb = org.Mm.eg.db,
                            ont = "BP",
                            level = 3,
                            readable = TRUE)

Down_curcumin_final = groupGO(gene = Down_curcumin_annots$ENTREZID,
                              OrgDb = org.Mm.eg.db,
                              ont = "BP",
                              level = 3,
                              readable = TRUE)

Up_cancer_final = groupGO(gene = Up_cancer_annots$ENTREZID,
                          OrgDb = org.Mm.eg.db,
                          ont = "BP",
                          level = 3,
                          readable = TRUE)

Down_cancer_final = groupGO(gene = Down_cancer_annots$ENTREZID,
                            OrgDb = org.Mm.eg.db,
                            ont = "BP",
                            level = 3,
                            readable = TRUE)


# 16. Exporting GO classification results to CSV files
Up_curcumin_final.df = as.data.frame(Up_curcumin_final)
Down_curcumin_final.df = as.data.frame(Down_curcumin_final)
Up_cancer_final.df = as.data.frame(Up_cancer_final)
Down_cancer_final.df = as.data.frame(Down_cancer_final)

write.csv(Up_curcumin_final.df, "C:/shared_vm/Up_curcumin_Gene_Ontology.csv")
write.csv(Down_curcumin_final.df, "C:/shared_vm/Down_curcumin_Gene_Ontology.csv")
write.csv(Up_cancer_final.df, "C:/shared_vm/Up_cancer_Gene_Ontology.csv")
write.csv(Down_cancer_final.df, "C:/shared_vm/Down_cancer_Gene_Ontology.csv")



# 17. Preparing named Log2 fold change vectors for both comparisons
Curcumin_fc = setNames(res_curcumin_cancer$log2FoldChange, rownames(res_curcumin_cancer))
Cancer_fc = setNames(res_cancer_control$log2FoldChange, rownames(res_cancer_control))



# 18. Cnetplot of DEGs and GO terms
P1 = cnetplot(Up_curcumin_final,showCategory = 4, foldChange = Curcumin_fc ,node_label = "all") +
  scale_color_gradient(name = "log2FC", low = "salmon", high = "darkred") +
  ggtitle("Upregulated genes: curcumin vs cancer")
ggsave("Up_curcumin.png", P1, width = 16, height = 10, dpi = 600, bg = "white" )


P2 = cnetplot(Down_curcumin_final, showCategory = 4, foldChange = Curcumin_fc ,node_label = "all") +
  scale_color_gradient(name = "log2FC", low = "darkblue", high = "skyblue") +
  ggtitle("Downregulated genes: curcumin vs cancer")
ggsave("down_curcumin.png", P2, width = 16, height = 10, dpi = 600, bg = "white" )

P3 = cnetplot(Up_cancer_final,showCategory = 4, foldChange = Cancer_fc ,node_label = "all") +
  scale_color_gradient(name = "log2FC", low = "salmon", high = "darkred") +
  ggtitle(" Upregulated genes: cancer vs control")
ggsave("Up_cancer.png", P3, width = 16, height = 10, dpi = 600, bg = "white" )


P4 = cnetplot(Down_cancer_final, showCategory = 10, foldChange = Cancer_fc ,node_label = "all") +
  scale_color_gradient(name = "log2FC", low = "darkblue", high = "skyblue") +
  ggtitle(" Downregulated genes: cancer vs control")
ggsave("Down_cancer.png", P4, width = 16, height = 10, dpi = 600, bg = "white" )




# 19. Heatplot of DEGs and GO terms
S1 = heatplot(Up_curcumin_final, showCategory = 15, foldChange = Curcumin_fc) +
  scale_color_gradient(name = "log2FC",low = "white", high = "red") +
  theme_bw(base_size = 12) +
  theme(axis.text.x = element_text(size = 10,
                                   color = "black", angle = 45, hjust = 1),
        axis.text.y = element_text(size = 10, color = "black"),
        axis.title = element_blank(),
        panel.grid = element_blank(),
        legend.position = "right",
        plot.title = element_text(face = "bold",
                                  size = 14,
                                  hjust = 0.5)) +
  ggtitle("Gene Ontology Enrichment Heatplot Upregulated genes: curcumin vs cancer ")
ggsave("Heatplot_Up_curcumin.png", S1 , width = 12, height = 8, bg = "white", dpi = 600)



S2 = heatplot(Down_curcumin_final, showCategory = 15, foldChange = Curcumin_fc) +
  scale_color_gradient(name = "log2FC",low = "darkblue", high = "skyblue") +
  theme_bw(base_size = 12) +
  theme(axis.text.x = element_text(size = 4,
                                   color = "black", angle = 45, hjust = 1),
        axis.text.y = element_text(size = 10, color = "black"),
        axis.title = element_blank(),
        panel.grid = element_blank(),
        legend.position = "right",
        plot.title = element_text(face = "bold",
                                  size = 14,
                                  hjust = 0.5)) +
  ggtitle("Gene Ontology Enrichment Heatplot Downregulated genes: curcumin vs cancer ")
ggsave("Heatplot_Down_curcumin.png", S2 ,width = 12, height = 8, bg = "white", dpi = 600)


S3 = heatplot(Up_cancer_final, showCategory = 15, foldChange = Cancer_fc) +
  scale_color_gradient(name = "log2FC",low = "white", high = "red") +
  theme_bw(base_size = 12) +
  theme(axis.text.x = element_text(size = 10,
                                   color = "black", angle = 45, hjust = 1),
        axis.text.y = element_text(size = 10, color = "black"),
        axis.title = element_blank(),
        panel.grid = element_blank(),
        legend.position = "right",
        plot.title = element_text(face = "bold",
                                  size = 14,
                                  hjust = 0.5)) +
  ggtitle("Gene Ontology Enrichment Heatplot Upregulated genes: cancer vs control ")
ggsave("Heatplot_Up_cancer.png", S3 , width = 12, height = 8, bg = "white", dpi = 600)


S4 = heatplot(Down_cancer_final, showCategory = 15, foldChange = Cancer_fc) +
  scale_color_gradient(name = "log2FC",low = "darkblue", high = "skyblue") +
  theme_bw(base_size = 12) +
  theme(axis.text.x = element_text(size = 10,
                                   color = "black", angle = 45, hjust = 1),
        axis.text.y = element_text(size = 10, color = "black"),
        axis.title = element_blank(),
        panel.grid = element_blank(),
        legend.position = "right",
        plot.title = element_text(face = "bold",
                                  size = 14,
                                  hjust = 0.5)) +
  ggtitle("Gene Ontology Enrichment Heatplot Downregulated genes: cancer vs control ")
ggsave("Heatplot_Down_cancer.png", S4 ,width = 12, height = 8, bg = "white", dpi = 600)



# 20. GO enrichment analysis of up and downregulated genes
Up_curcumin_ego = enrichGO(gene = Up_curcumin_annots$ENTREZID,
                           OrgDb = org.Mm.eg.db,
                           ont = "MF",
                           pAdjustMethod = "BH",
                           pvalueCutoff = 0.01,
                           qvalueCutoff = 0.05,
                           readable = TRUE)

Down_curcumin_ego = enrichGO(gene = Down_curcumin_annots$ENTREZID,
                             OrgDb = org.Mm.eg.db,
                             ont = "MF",
                             pAdjustMethod = "BH",
                             pvalueCutoff = 0.01,
                             qvalueCutoff = 0.05,
                             readable = TRUE)

Up_cancer_ego = enrichGO(gene = Up_cancer_annots$ENTREZID,
                         OrgDb = org.Mm.eg.db,
                         ont = "MF",
                         pAdjustMethod = "BH",
                         pvalueCutoff = 0.01,
                         qvalueCutoff = 0.05,
                         readable = TRUE)

Down_cancer_ego = enrichGO(gene = Down_cancer_annots$ENTREZID,
                           OrgDb = org.Mm.eg.db,
                           ont = "MF",
                           pAdjustMethod = "BH",
                           pvalueCutoff = 0.01,
                           qvalueCutoff = 0.05,
                           readable = TRUE)


# 21. Exporting GO enrichment results to CSV files
Up_curcumin_ego.df = as.data.frame(Up_curcumin_ego)
Down_curcumin_ego.df = as.data.frame(Down_curcumin_ego)
Up_cancer_ego.df = as.data.frame(Up_cancer_ego)
Down_cancer_ego.df = as.data.frame(Down_cancer_ego)

write.csv(Up_curcumin_ego.df, "C:/shared_vm/Up_curcumin_ego.csv")
write.csv(Down_curcumin_ego.df, "C:/shared_vm/Down_curcumin_ego.csv")
write.csv(Up_cancer_ego.df, "C:/shared_vm/Up_cancer_ego.csv")
write.csv(Down_cancer_ego.df, "C:/shared_vm/Down_cancer_ego.csv")


# 22. Heatplots of enriched Molecular Function terms and their genes
T1 = heatplot(Up_curcumin_ego, showCategory = 15, foldChange = Curcumin_fc) +
  scale_color_gradient(name = "log2FC",low = "white", high = "red") +
  theme_bw(base_size = 12) +
  theme(axis.text.x = element_text(size = 10,
                                   color = "black", angle = 45, hjust = 1),
        axis.text.y = element_text(size = 4, color = "black"),
        axis.title = element_blank(),
        panel.grid = element_blank(),
        legend.position = "right",
        plot.title = element_text(face = "bold",
                                  size = 14,
                                  hjust = 0.5)) +
  ggtitle("Molecular Function Enrichment Heatplot Upregulated genes: curcumin vs cancer ")
ggsave("Molecular Function Enrichment Heatplot Up_curcumin.png", T1 , width = 12, height = 8, bg = "white", dpi = 600)


T2 = heatplot(Down_curcumin_ego, showCategory = 15, foldChange = Curcumin_fc) +
  scale_color_gradient(name = "log2FC",low = "darkblue", high = "skyblue") +
  theme_bw(base_size = 12) +
  theme(axis.text.x = element_text(size = 10,
                                   color = "black", angle = 45, hjust = 1),
        axis.text.y = element_text(size = 9, color = "black"),
        axis.title = element_blank(),
        panel.grid = element_blank(),
        legend.position = "right",
        plot.title = element_text(face = "bold",
                                  size = 14,
                                  hjust = 0.5)) +
  ggtitle("Molecular Function Enrichment Heatplot Downregulated genes: curcumin vs cancer ")
ggsave("Molecular Function Enrichment Heatplot Down_curcumin.png", T2 , width = 12, height = 8, bg = "white", dpi = 600)


T3 = heatplot(Up_cancer_ego, showCategory = 15, foldChange = Cancer_fc) +
  scale_color_gradient(name = "log2FC",low = "white", high = "red") +
  theme_bw(base_size = 12) +
  theme(axis.text.x = element_text(size = 10,
                                   color = "black", angle = 45, hjust = 1),
        axis.text.y = element_text(size = 6, color = "black"),
        axis.title = element_blank(),
        panel.grid = element_blank(),
        legend.position = "right",
        plot.title = element_text(face = "bold",
                                  size = 14,
                                  hjust = 0.5)) +
  ggtitle("Molecular Function Enrichment Heatplot Upregulated genes: cancer vs control ")
ggsave("Molecular Function Enrichment Heatplot Up_cancer.png", T3 , width = 12, height = 8, bg = "white", dpi = 600)


T4 = heatplot(Down_cancer_ego, showCategory = 15, foldChange = Cancer_fc) +
  scale_color_gradient(name = "log2FC",low = "darkblue", high = "skyblue") +
  theme_bw(base_size = 12) +
  theme(axis.text.x = element_text(size = 10,
                                   color = "black", angle = 45, hjust = 1),
        axis.text.y = element_text(size = 6, color = "black"),
        axis.title = element_blank(),
        panel.grid = element_blank(),
        legend.position = "right",
        plot.title = element_text(face = "bold",
                                  size = 14,
                                  hjust = 0.5)) +
  ggtitle("Molecular Function Enrichment Heatplot Downregulated genes: cancer vs control ")
ggsave("Molecular Function Enrichment Heatplot Up_cancer.png Down_cancer.png", T4 , width = 12, height = 8, bg = "white", dpi = 600)

















