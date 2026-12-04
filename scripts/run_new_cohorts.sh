#!/usr/bin/env bash
#
# Download, quantify and QC one or more new cohorts. Meant to be launched by the user in tmux:
#
#   tmux new -s immuno
#   bash scripts/run_new_cohorts.sh PRJNA557841                 # one cohort
#   CORES=72 JOBS=8 bash scripts/run_new_cohorts.sh PRJNA557841 PRJEB25780
#   STEPS=snakemake bash scripts/run_new_cohorts.sh PRJNA557841 # only some steps
#
# Steps (STEPS, comma-separated; default all): download,snakemake,multiqc
#   download   data/00_fastq/<PRJ>/download.sh (resumable; verifies md5)
#   snakemake  dry run, then fastp -> salmon -> importQuants.R in scripts/<PRJ>
#   multiqc    data/<PRJ>/04_multiqc (input to scripts/<PRJ>/00_qc.qmd)
# Every step is idempotent, so re-running after a failure resumes where it stopped.
#
# Prerequisite per cohort: `Rscript scripts/prepareCohort.R <PRJ>` (already done for Tier 1).
set -euo pipefail

ROOT=/mnt/data/data_gc/20250713_immuno-analysis
CORES=${CORES:-48}
JOBS=${JOBS:-4}
STEPS=${STEPS:-download,snakemake,multiqc}

SNAKEMAKE=$(command -v snakemake || echo /opt/miniforge3/envs/snakemake/bin/snakemake)
MULTIQC=$(command -v multiqc || echo /opt/miniforge3/envs/multiqc/bin/multiqc)

if [[ $# -eq 0 ]]; then
  sed -n '2,18p' "$0"
  exit 1
fi

has_step() { [[ ",$STEPS," == *",$1,"* ]]; }
log() { echo "[$(date '+%F %T')] $*"; }

for PRJ in "$@"; do
  [[ -f "$ROOT/scripts/$PRJ/samples.csv" ]] || { echo "No scripts/$PRJ/samples.csv; run prepareCohort.R first" >&2; exit 1; }
  mkdir -p "$ROOT/data/$PRJ/logs"
  LOG="$ROOT/data/$PRJ/logs/run_$(date +%Y%m%d_%H%M%S).log"
  log "=== $PRJ (log: $LOG)"

  {
    if has_step download; then
      log "$PRJ: download"
      JOBS=$JOBS bash "$ROOT/data/00_fastq/$PRJ/download.sh"
    fi

    if has_step snakemake; then
      log "$PRJ: snakemake dry run"
      cd "$ROOT/scripts/$PRJ"
      "$SNAKEMAKE" -n --quiet rules
      log "$PRJ: snakemake (cores=$CORES)"
      "$SNAKEMAKE" --cores "$CORES" --rerun-incomplete --keep-going
      cd "$ROOT"
    fi

    if has_step multiqc; then
      log "$PRJ: multiqc"
      "$MULTIQC" "$ROOT/data/$PRJ/01_fastp" "$ROOT/data/$PRJ/02_salmon" \
        -o "$ROOT/data/$PRJ/04_multiqc" -n multiqc --force --data-format json
    fi

    log "$PRJ: finished. Render when ready:"
    for q in 00_qc 02_analysis 01_analysis; do
      [[ -f "$ROOT/scripts/$PRJ/$q.qmd" ]] && echo "  quarto render scripts/$PRJ/$q.qmd"
    done
  } 2>&1 | tee -a "$LOG"
done
