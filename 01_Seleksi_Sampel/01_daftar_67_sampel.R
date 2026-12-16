 LAMPIRAN 1: SELEKSI 67 SAMPEL PENELITIAN
# Dataset: GSE98564
# ==========================================

# 1. Mengambil metadata dari ExpressionSet
metadata <- as.data.frame(
  Biobase::pData(eset)
)

# 2. Menambahkan identitas sampel
metadata$sample_id <- rownames(metadata)

# 3. Memilih sampel pada fase experimental
meta_exp <- metadata[
  metadata[["study phase:ch1"]] == "experimental",
]

# 4. Membentuk variabel kelompok, subjek, dan timepoint
meta_exp$group <- factor(
  meta_exp[["subject group:ch1"]],
  levels = c("Control", "Sleep Deprived")
)

meta_exp$subject <- meta_exp[["subject id:ch1"]]

meta_exp$timepoint <- factor(
  meta_exp[["timepoint:ch1"]],
  levels = c("t05", "t06", "t07", "t08")
)

# 5. Memilih timepoint t05 sampai t08
metadata_selected <- subset(
  meta_exp,
  timepoint %in% c("t05", "t06", "t07", "t08")
)

# 6. Membuat tabel daftar sampel
tabel_67_sampel <- data.frame(
  No = seq_len(nrow(metadata_selected)),
  GEO_Accession = metadata_selected$geo_accession,
  Subject_ID = metadata_selected$subject,
  Kelompok = metadata_selected$group,
  Timepoint = metadata_selected$timepoint,
  Fatigue_Category =
    metadata_selected[["fatigue_category:ch1"]]
)

# 7. Memeriksa jumlah sampel
cat("Jumlah sampel:", nrow(tabel_67_sampel), "\n")

cat("\nJumlah sampel berdasarkan kelompok:\n")
print(table(tabel_67_sampel$Kelompok))

cat("\nJumlah sampel berdasarkan kelompok dan timepoint:\n")
print(table(
  tabel_67_sampel$Kelompok,
  tabel_67_sampel$Timepoint
))

cat("\nJumlah subjek unik:\n")
print(length(unique(tabel_67_sampel$Subject_ID)))

# 8. Memeriksa kategori fatigue
cat("\nKategori fatigue:\n")
print(table(
  tabel_67_sampel$Fatigue_Category,
  useNA = "ifany"
))

# 9. Memeriksa tabel
head(tabel_67_sampel)
View(tabel_67_sampel)

# 10. Menyimpan tabel sebagai CSV
write.csv(
  tabel_67_sampel,
  "Lampiran_1_Daftar_67_Sampel.csv",
  row.names = FALSE
)
