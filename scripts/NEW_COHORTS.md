# Adding new cohorts

This runbook covers the Tier 1 cohorts added in December 2026. `doc/candidate-datasets.md` lists
every candidate cohort (Tier 1, Tier 2 backlog, excluded).

## Tier 1 cohorts

| BioProject | Study | Tumor / ICI | RNA runs | Response labels |
|---|---|---|---|---|
| PRJNA557841 | Jung 2019 (GSE135222) | NSCLC, anti-PD-(L)1 | 27 | GEO (PFS) |
| PRJEB25780 | Kim 2018 | Gastric, pembrolizumab | 78 | Paper supplement |
| PRJNA706446 | Du 2021 (GSE168204) | Melanoma, PD-1 / PD-L1 / combo | 27 | GEO |
| PRJNA1224435 | Nature 2025 (GSE289743) | Cutaneous SCC, anti-PD-1 | 83 | GEO |
| PRJNA482620 | Zhao 2019 | GBM, anti-PD-1 | 34 | Paper supplement |
| PRJNA923698 | Campbell 2023 | Melanoma, CheckMate 064 (poly-A; 067 capture runs dropped) | 55 | BioSample |

All 8 cohorts are paired-end. Suggested order: start with PRJNA557841, the smallest cohort, as a
pilot. Then run PRJEB25780, which tests the ENA naming path. Run the rest after those two.

## What has already been generated (no data downloaded)

For each cohort:

- `doc/<PRJ>_filereport.tsv`: ENA run report (URLs, md5 sums, library strategy and layout).
- `doc/<PRJ>_biosample.csv`: BioSample attributes.
- `doc/<PRJ>_geo_characteristics.csv`: GEO characteristics (GEO cohorts only).
- `data/00_fastq/<PRJ>/{download.sh, manifest.tsv, md5.txt, metadata.txt}`: RNA-Seq runs only.
  The WXS runs in PRJNA923698, PRJEB25780 and PRJNA482620 are excluded.
- `scripts/<PRJ>/samples.csv` and `scripts/<PRJ>/Snakefile -> ../Snakefile`.
- `scripts/<PRJ>/{README.md, 00_qc.qmd, 01_analysis.qmd, 02_analysis.qmd}`.

These were produced by:

```bash
python3 scripts/fetchMetadata.py <PRJ> [--gse GSExxxxxx]   # doc/ metadata
Rscript scripts/prepareCohort.R <PRJ>                      # download.sh + samples.csv
```

`prepareCohort.R` builds `samples.csv` from the ENA filereport, not from files on disk, so
`collectSamples.R` is not needed for these cohorts. Do not re-run `collectSamples.R` with no
arguments expecting it to pick them up: it only recognises `PRJNA`, `SRR` and `GSM` names.

## Running (in tmux)

```bash
tmux new -s immuno
cd /mnt/data/data_gc/20250713_immuno-analysis

# One cohort, all steps: download -> snakemake -> multiqc
bash scripts/run_new_cohorts.sh PRJNA557841

# Several cohorts, more cores and parallel downloads
CORES=72 JOBS=8 bash scripts/run_new_cohorts.sh PRJEB25780 PRJNA706446 PRJNA1224435

# Individual steps
STEPS=download bash scripts/run_new_cohorts.sh PRJNA923698 PRJNA482620
STEPS=snakemake,multiqc bash scripts/run_new_cohorts.sh PRJNA923698
```

- Logs go to `data/<PRJ>/logs/run_<timestamp>.log`.
- Every step can be re-run safely:
  - `download.sh` skips finished files, resumes `*.part` files and then checks every md5 sum.
  - Snakemake resumes where it stopped.
- `CORES` defaults to 48. The Snakefile rules use 12 threads each, so 48 cores runs 4 samples at
  a time.
- When the script cannot find `snakemake` and `multiqc` on your PATH, it uses the copies in
  `/opt/miniforge3/envs/{snakemake,multiqc}`.

Then render the reports, after checking the QC verdict:

```bash
quarto render scripts/<PRJ>/00_qc.qmd
quarto render scripts/<PRJ>/02_analysis.qmd
quarto render scripts/<PRJ>/01_analysis.qmd
```

## When ENA will not serve a file

Some ENA files accept the connection and then never send any data. This happened during checks on
2026-12-04 for Zhao's SRR8281219 and SRR8281233. `download.sh` handles this as follows:

- It aborts any transfer that runs below 1 KB/s for 5 minutes and resumes it, up to 10 retries.
- A file that still fails is reported as `FAILED`, and the other downloads carry on.
- At the end the script lists the missing files and exits with status 1, so
  `run_new_cohorts.sh` stops before Snakemake.

Re-running `download.sh` later often works. If a file keeps failing, fetch the run from NCBI
instead (`prefetch` and `fasterq-dump` are installed):

```bash
cd data/00_fastq/<PRJ>
prefetch SRR8281219 && fasterq-dump --split-files --outdir tmp SRR8281219
gzip tmp/SRR8281219_1.fastq tmp/SRR8281219_2.fastq
# Rename to the `dest` names that manifest.tsv lists for this run
grep SRR8281219 manifest.tsv | cut -f2
mv tmp/SRR8281219_1.fastq.gz fastq/<dest _1>; mv tmp/SRR8281219_2.fastq.gz fastq/<dest _2>
# fasterq-dump output has different md5 sums from ENA, so record the files as fallbacks
grep SRR8281219 manifest.tsv | cut -f2 >> fallback.txt
rm -rf tmp SRR8281219
bash download.sh   # re-check: fallback files are skipped in the md5 check
```

If `md5sum` reports a corrupt file, delete it and run `download.sh` again, because the script
skips any file that already exists.

## Response tables you may need to supply

Each cohort's `README.md` says where its response labels come from. The labels for Kim 2018 (PRJEB25780) and Zhao 2019 (PRJNA482620) come from paper supplements that
are not open access. Where the table could not be fetched automatically, the README gives the
expected file name (`doc/<PRJ>_*_clinical.csv`) and its columns. The 01/02 scripts stop with a
message naming the missing file.

## Disk

- About 90 TB is free on `/mnt/data`.
- The existing cohorts use about 100 GB in `data/<PRJ>` per 100 samples. The Gibbs replicates and
  `--dumpEq` take most of that space.
- Raw fastq comes on top of that. Expect roughly 3-10 GB per paired-end sample.
- Once a cohort's `data/<PRJ>/03_rmskProfiler/se.rds` exists and `00_qc.qmd` passes, the raw
  fastq can be removed, as was done for the existing cohorts:
  `rm data/00_fastq/<PRJ>/fastq/*.fastq.gz`. Keep `manifest.tsv` and `md5.txt` so the data can be
  re-downloaded.

## Adding further cohorts (Tier 2)

1. Pick a cohort from `doc/candidate-datasets.md`, then check that its runs are open access and
   that it is **whole-transcriptome RNA-seq (poly-A or total RNA)**. ENA `library_selection` is
   unreliable: capture kits often show up as `cDNA`. So read the GEO and paper protocols for
   TruSeq RNA Exome/Access, SureSelect, IDT xGen/Tempus or targeted panels.
   `prepareCohort.R` drops runs labelled `Hybrid Selection` automatically.
2. Fetch its metadata and generate the download script and samples sheet:
   ```bash
   python3 scripts/fetchMetadata.py <PRJ> [--gse GSE...]
   Rscript scripts/prepareCohort.R <PRJ>
   ```
3. Write `scripts/<PRJ>/{README.md, 00_qc.qmd, 01_analysis.qmd, 02_analysis.qmd}` using the
   existing cohorts as templates. Add the cohort to the top-level `README.md`,
   `doc/design-audit.md` and `doc/candidate-datasets.md` (status `added`).
4. Run `bash scripts/run_new_cohorts.sh <PRJ>`.
