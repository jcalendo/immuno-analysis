# Design audit: immunotherapy RNA-seq datasets

Each experiment's design was checked against its SRA run table (`doc/*_SraRunTable.csv`), its GEO
records and the original publication. Every flagged issue was re-checked by an independent
reviewer, and corrections from the per-project READMEs (`scripts/<PRJ>/README.md`) are included.
"Resolution" says how `02_analysis.qmd` handles each issue; 01 is the original locus-level
analysis.

Severity: **critical** = invalidates the 01 inference; **major** = biases results or the sample
set; **minor** = small effect or labelling only.

## Pipeline and data fixes (all projects)

| Issue | Resolution |
|---|---|
| `collectSamples.R` matched only `*_1.fastq.gz`, so single-end files without a `_1` suffix were silently dropped. This lost **GSM5033975** (PRJNA694637, patient 21 baseline, responder). | Fixed. Unsuffixed fastqs are picked up unless they are fasterq-dump orphan-read files next to `_1`/`_2` (PRJNA476140 batch 1). Projects without a `scripts/` folder are skipped. `PRJNA694637/samples.csv` now has 377 runs; every other sheet is unchanged. |
| PRJNA356761: 9 of 109 runs were never downloaded (SRR5088813–SRR5088821 / GSM2420259–67). | Not fixed. Re-download them, add them to `samples.csv` and re-run. |
| PRJNA753518: 18 of 26 runs are WES. | Correctly excluded (the RNA-seq filter is kept). |
| PRJNA564119 (NSCLC, GSE136961) and PRJNA578152 (breast, GSE139050) were downloaded but never analysed. | **Excluded.** PRJNA564119 is a targeted Oncomine amplicon panel on Ion Torrent (about 395 genes, so no TE signal). PRJNA578152 is FFPE QuantSeq 3′ with only 3 vs 3 samples. |

## Bugs fixed in the 01 scripts

| Project | Bug | Fix |
|---|---|---|
| PRJNA312948 | The `removeBatchEffect` design was built from `colData(se)` after `y` had been reordered by group, so its rows were misaligned with `lcpm` and the saved `logcounts` were wrong. | Design built from `y$samples`, with an alignment check. **Re-render 01**: `results/PRJNA312948/rds-files/01/processed-se.rds` is stale. |
| PRJNA762343 | The reference level was `"1"` (event), so `relapse_vs_norelapse` actually had the opposite sign. | Reference set to `"0"`, the MDS legend swapped to match, and the "Replapse" typo fixed. |
| PRJNA693857 | Plots were titled "Pre vs Post" for a post − pre coefficient. | Retitled "Post vs Pre". |
| PRJNA498500 | MDS titled "By Response" (there is no response variable), and a TE block was commented "# Transcripts". | Fixed. |
| PRJNA753518 | The response-coding chunk sat under a "Filter for expression" header. | Renamed. |

## Per-project findings

### PRJNA312948: melanoma, anti-PD-1 (Hugo 2016, GSE78220)

| Sev. | Finding | Resolution in 02 |
|---|---|---|
| major | 01's `removeBatchEffect` design was misaligned (see above). | Built from `y$samples`, with a check. |
| minor | Pt27 has two pre-treatment CR biopsies (GSM2069842/43). The paper kept both on purpose. | One kept (GSM2069842), stated as a choice. |
| minor | 01's "duplicated sample" step actually drops the on-treatment Pt16 (GSM2069836); the paper kept Pt16. | Pt16 dropped as before, with a corrected label. n = 26 (PD 12 / PR 10 / CR 4). |
| minor | The stranded/unstranded batch is nested with site (all VIC samples plus Pt27 are stranded), so it is partly confounded with CR. | Batch covariate only; CR contrasts interpreted with caution. |
| minor | The paper groups responders as CR+PR(+SD) vs PD; 01 only had PR−PD and CR−PD. | Added a pooled 2-level R vs NR fit. |
| info | GEO says pembrolizumab for every sample, but the paper says pembrolizumab or nivolumab. Prior MAPKi exposure is uneven (0/4 CR). | Annotated only. |

### PRJNA356761: melanoma, nivolumab (Riaz 2017, GSE91061)

| Sev. | Finding | Resolution in 02 |
|---|---|---|
| **critical** | 01 pooled pre- and on-treatment biopsies in one response comparison, counting 40 patients twice. | One model `~0 + visit_response + prior_ipi` with patient blocking; contrasts within each visit plus on−pre changes. |
| major | 9 runs were never downloaded, so the local pre-treatment set (n = 44) is not the paper's n = 45. | Documented; re-download pending. |
| major | Prior-ipilimumab cohort (Ipi-N / Ipi-P) is not in GEO but strongly affects baseline biology, and most SD samples are Ipi-P. | Taken from the authors' repository (`doc/PRJNA356761_cohort.csv`) and **added as a covariate**. |
| major | Pt3 was removed as an outlier per the paper's Methods, **but the authors' GitHub code keeps Pt3** and drops Pt27/48/52/67 Pre instead. | Pt3 dropped (Methods text followed); the discrepancy is recorded. |
| major | The two Pt109 on-treatment libraries come from one specimen (technical replicates). | Collapsed with `sumTechReps`. Final n = 95. |
| info | The Instrument field is a placeholder. Reads are 2×51 bp, stranded reverse. GSM2420305 (Pt68_On) was not in the authors' analyses. | Noted. |

### PRJNA476140: melanoma, anti-PD-1 / anti-CTLA-4 (Auslander 2018, GSE115821)

| Sev. | Finding | Resolution in 02 |
|---|---|---|
| major | All 25 retained anti-PD-1 samples are non-responders (3 patients), so no response contrast is possible. 01's result name `pd1_response` was misleading. | Primary result is `pd1_on_vs_pre` (paired by patient); the spline over time is secondary. |
| major | Sequencing batch equals platform (NextSeq vs HiSeq) and varies within patients; 01 didn't model it. | `batch` added to the model. |
| major | Batches 1 and 3 re-sequence the same biopsy events, and patient 39 day 21 has 5 libraries (pseudo-replication; effective n = 3). | Documented; p-values are anti-conservative. |
| minor | GEO biopsy dates show patient 208's "pre-PD-1" samples come after its anti-CTLA-4 course (ICB-exposed), and patient 39's "d-1" is 147 days before "d21". Patient 62's "d3" is about 8 months after "d-2" (possible mislabel; patient 62 is excluded anyway). | Noted; the patient term absorbs patient-level effects. |
| minor | GSM3190478 is labelled d74, dated one day after patient 42's d73 samples. | Recoded to d73 (same biopsy event), stated as an assumption. |
| info | The audit's n = 27 was wrong; the run table gives 25. The deposit does match the paper's specimen counts. | Script checks n = 25. |

### PRJNA498500: glioblastoma, neoadjuvant vs adjuvant pembrolizumab (Cloughesy 2019, GSE121810)

| Sev. | Finding | Resolution in 02 |
|---|---|---|
| major | **RNA was extracted without DNase.** Salmon mapping is low and variable (24.6–66.7%). Leftover genomic DNA would inflate intronic and intergenic TE counts unevenly. | voom sample weights. Treat TE results with caution; strand-specific (antisense) TE signal could be used to check. |
| minor | 01 dropped GSM3447011 and GSM3447019 by eye; the paper analysed all 14 vs 15, and mapping rates don't single these two out. | Kept by default (`drop_outliers <- FALSE`). |
| info | The comparison is treatment exposure (on-treatment vs naive), not response. GEO has 14 neoadjuvant vs the paper's 15, with no reason given. MGMT methylation differs by arm (38% vs 69%). | Documented. |

### PRJNA693857: melanoma, ipilimumab (Zappasodi 2021, GSE165278)

| Sev. | Finding | Resolution in 02 |
|---|---|---|
| major | Pre and post samples come from **different patients** (unpaired), so `post_vs_pre` is between patients and confounded with response mix. | Stated in the script; no blocking possible. |
| minor | In 01, blank `biosite` values (GEO says "unknown") became a hidden reference level present only in post samples. | Recoded to "unknown". Primary model is `~group`; biosite and gender only in sensitivity models. |
| minor | SD6336.1 and SD6336.2 are two lesions from one patient. | One dropped (GSM5029356, n = 21). The earlier source dataset may have used `.2`, so the choice is noted. |
| minor | The CR/NR/SD title prefix is **not** the clinical benefit label (CR7623 = no benefit; SD splits 3/4). | `benefit` joined from Nathanson 2017 (`doc/PRJNA693857_hammerlab_cohort.csv`) for annotation and MDS. |
| info | Same MSKCC cohort and RNA as Chiappinelli 2015 (ERV viral-defence signature), so not independent. GEO lacks 3 samples from the original 24. | Documented. |

### PRJNA694637: esophageal adenocarcinoma, CRT + atezolizumab, PERFECT (van den Ende 2021, GSE165252)

| Sev. | Finding | Resolution in 02 |
|---|---|---|
| **critical** | 01 pooled baseline, on-treatment and resection samples in one R vs NR comparison (24 patients sampled twice). | `~0 + timepoint_response` with patient blocking: R−NR at baseline (primary) and on-treatment, on−baseline within each group, and the interaction. |
| major | Resections were sequenced only when a poor response was suspected (mostly non-responders), and tissue source is identical to timepoint. | Resections excluded from response contrasts. |
| major | GSM5033975 was lost to the samples.csv bug. | Added; it appears after the PRJNA694637 re-run. |
| major | Four samples map below 15%; three of them (GSM5033993, GSM5034010, GSM5034012) are not on 01's outlier list, and two of those are baseline responders. | voom sample weights; the 01 outlier list is behind a toggle (default keep). |
| minor | Patient 3's resection has no response label although the patient is a non-responder; patients 24, 29 and 44 have no label at all. | Response filled per patient; 24/29/44 excluded. |
| info | SRA says paired, but read 2 is a 7 bp index read; the data are stranded single-end 51 bp. Responder = TRG 1–2 is not verified against the full text. | Processed as single-end. |

### PRJNA753518: thymic carcinoma, pembrolizumab (He 2021, GSE181815)

| Sev. | Finding | Resolution in 02 |
|---|---|---|
| minor | n = 4 vs 4; sex, PD-L1 and histology are unevenly split between groups. | Primary `~group`; `~sex + group` as a sensitivity model. |
| minor | 01 assigned response with an `ifelse` that defaults to NR. | An explicit GSM → patient → response table with checks (mapping confirmed against GEO titles). |
| info | Whether biopsies were taken before treatment is not reported. The paper reports NR vs R (sign flipped relative to ours). GEO's count matrix contains a sample the paper excluded. | Documented. |

### PRJNA762343: esophageal/GEJ adenocarcinoma, adjuvant durvalumab (Mamdani 2021, GSE183924)

| Sev. | Finding | Resolution in 02 |
|---|---|---|
| major | 01's contrast sign was reversed. | `event_vs_noevent` with no event as the reference (01 fixed too). |
| major | `rfs_censor = 1` is an **RFS event (relapse or death)**: 16 relapses plus 4 deaths without relapse. | Labelled `rfs_event`; a secondary contrast compares events within 12 months vs the rest (10 vs 27). |
| major | All 5 samples 01 dropped as outliers are RFS events (20/37 → 15/32), and none failed technically. | Kept by default (toggle). |
| major | Sample timing relative to chemoradiation is not reported (all samples are before durvalumab). The library is **TruSeq RNA Exome capture** on FFPE, which biases TE signal toward exonic TEs. | Documented; matters when comparing TE results across datasets. |
| info | Library-ID prefixes (SL446/SL462/SL463) may be batches. The paper's follow-up figures don't match the clinical spreadsheet. | Check on MDS; optional batch term. |

## Before rendering the 02 scripts

1. Finish the Snakemake re-runs (new `se.rds` with the `orig`/`length` assays and overdispersion
   metadata). For PRJNA694637, run once more without `--forcerun` to add GSM5033975.
2. `quarto render scripts/<PRJ>/02_analysis.qmd`, then check the voom sample-weight plots and the
   MDS/RLE plots (drawn on all samples before the outlier toggle).
3. Re-render the 01 scripts that had bugs fixed (above all PRJNA312948 and PRJNA762343).
