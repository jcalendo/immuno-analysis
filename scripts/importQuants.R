#!/usr/bin/env Rscript
#
# Import Salmon quants with rmskProfiler and save locus-level and aggregated objects
#
# Usage:
# importQuants.R /path/to/quants /path/to/outdir /path/to/rmskProfiler/cache species te_level
#
# Outputs (in outdir):
#   se.rds            - transcript + TE locus-level SummarizedExperiment. The 'counts' assay is
#                       scaled by overdispersion; 'orig', 'tpms', and 'length' are also stored.
#   se-aggregated.rds - genes + TEs aggregated to `te_level` via rmskProfiler::aggregateCounts().
#                       NOTE: its 'counts' assay holds raw summed counts, NOT divided by
#                       overdispersion. The per-feature 'Overdispersion' is in rowData; use
#                       edgeR::DGEListFromTximeta() or divide counts by Overdispersion before DE.
# ------------------------------------------------------------------------------------------------
suppressPackageStartupMessages(library(SummarizedExperiment))

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 5L) {
  stop(
    "Usage: importQuants.R <quant_dir> <out_dir> <cache_dir> <species> <te_level>",
    call. = FALSE
  )
}

quant_dir <- args[[1]]
out_dir <- args[[2]]
cache_dir <- args[[3]]
species <- args[[4]]
te_level <- args[[5]]

dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

se <- rmskProfiler::importQuants(
  quant_dir = quant_dir,
  species = species,
  cache = cache_dir
)
saveRDS(se, file.path(out_dir, "se.rds"))

# Aggregation needs rowData(se)$Ranges, so it must run on the unmodified object
agg <- rmskProfiler::aggregateCounts(
  se,
  species = species,
  te_level = te_level,
  cache = cache_dir
)
saveRDS(agg, file.path(out_dir, "se-aggregated.rds"))
