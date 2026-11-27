#!/usr/bin/env Rscript
#
# Collect file paths for sample.csv input
#
# -------------------------------------------------------------------------------------------------
library(data.table)


fq <- list.files(
  path="/mnt/data/data_gc/20250713_immuno-analysis/data/00_fastq",
  pattern="\\.fastq\\.gz$",
  recursive=TRUE,
  full.names=TRUE
)

# Keep only RNA-seq
fq <- fq[fq %like% "RNA"]

# Paired-end runs have _1/_2 files. Single-end runs may have a single file with no _1 suffix
# (e.g. SRR13521240 in PRJNA694637). An unsuffixed file next to _1/_2 files for the same run
# holds fasterq-dump orphan reads (e.g. PRJNA476140 batch 1) and is skipped
is_r1 <- grepl("_1\\.fastq\\.gz$", fq)
is_r2 <- grepl("_2\\.fastq\\.gz$", fq)
run_id <- regmatches(basename(fq), regexpr("^[SE]RR[0-9]+", basename(fq)))
is_se <- !is_r1 & !is_r2 & !run_id %in% run_id[is_r1]
r1 <- fq[is_r1 | is_se]
r2 <- sub("_1\\.fastq\\.gz$", "_2.fastq.gz", r1)
r2[!grepl("_1\\.fastq\\.gz$", r1) | !file.exists(r2)] <- NA

samples <- data.table(read1=r1, read2=r2)

samples[, bioproject := regmatches(read1, regexpr("PRJNA[0-9]+", read1))]
samples[, run := regmatches(basename(read1), regexpr("SRR[0-9]+", basename(read1)))]
samples[, sample := regmatches(basename(read1), regexpr("GSM[0-9]+", basename(read1)))]

setcolorder(samples, c("bioproject", "sample", "run", "read1", "read2"))

# PRJNA694637 was mislabeled as paired-end data, remove read2 for this project
samples[bioproject == "PRJNA694637", read2 := NA]

# Create a separate samples sheet for each project
by_project <- split(samples, by="bioproject")

for (prj in names(by_project)) {
  if (!dir.exists(file.path("scripts", prj))) {
    message("Skipping ", prj, ": no scripts/", prj, " directory")
    next
  }
  fwrite(by_project[[prj]], paste0("scripts/", prj, "/samples.csv"))
}
