library(Seurat)

# load 10X data
count_matrix <- Read10X(data.dir = "data/raw/")

# create seurat object
seu <- CreateSeuratObject(counts = count_matrix,
                          project = "scRNA_immunology_demo")

# save raw object
saveRDS(seu, file = "results/objects/seu_raw.rds")