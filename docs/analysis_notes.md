# Analysis notes
Student ID: 2026102604

## Workflow summary
1. Read 10X scRNA-seq count matrix and construct a Seurat object.
2. Quality control: filter low-quality cells, remove cells with high mitochondrial reads.
3. Standard analysis: normalization, variable feature selection, scaling, PCA, clustering and UMAP.
4. Identify cluster-specific marker genes for immune cell annotation.

## Output
- Seurat objects saved in results/objects/
- Marker gene table saved in results/tables/