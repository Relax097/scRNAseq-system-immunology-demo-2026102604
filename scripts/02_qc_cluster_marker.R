library(Seurat)

# load raw object
seu <- readRDS("results/objects/seu_raw.rds")

# QC
seu[["percent.mt"]] <- PercentageFeatureSet(seu, pattern = "^MT-")

seu <- subset(seu,
              nFeature_RNA > 200 &
                nFeature_RNA < 5000 &
                percent.mt < 10)

# standard workflow
seu <- NormalizeData(seu)
seu <- FindVariableFeatures(seu)
seu <- ScaleData(seu)
seu <- RunPCA(seu)
seu <- FindNeighbors(seu, dims = 1:10)
seu <- FindClusters(seu, resolution = 0.5)
seu <- RunUMAP(seu, dims = 1:10)

# find markers
markers <- FindAllMarkers(seu, only.pos = TRUE)
write.csv(markers, file = "results/tables/markers.csv")

# save final object
saveRDS(seu, file = "results/objects/seu_final.rds")