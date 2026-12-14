# read clinical data
clin_dat <- read.csv("/students/2026-2027/Thema06/humane_kanker/output_data/PanCan/PanCan_samples_RNA.csv", header = TRUE)

de_dat <- read.csv("/students/2026-2027/Thema06/humane_kanker/output_data/PanCan/PanCan_filtered_DE_RNA.csv", header = TRUE)

hpa <- read.table("/students/2026-2027/Thema06/humane_kanker/kanker_data/hpa/cancer_prognostic_data.tsv", sep = "\t", header = TRUE)

# remove items not applicable for km analysis
clin_dat <- clin_dat[!("Not Reported" == clin_dat$Vital.Status),]

# verwijder bs columns
de_dat <- de_dat[,-(1:2), drop = FALSE]
de_dat <- de_dat[,-(2:8), drop = FALSE]

# verwijder bs rows
de_dat <- de_dat[-(1:4),, drop =FALSE]

#clin_dat <- clin_dat[!grepl("Normal", clin_dat$Sample), ] # verwijder normaal samples

# example patient selection:
pat <- "C3N.01946 C3N.01946_Tumor_RNA_HeadandNeckSquamousCellCarcinoma_910baa78.f397.4251.86c3.be925f4dc26e"

# subset hpa genes for de & clin


# calc kaplan meier over geheel

#https://chatgpt.com/c/6b1fc054-f0b0-83eb-b7cb-6dabf41ab4fd