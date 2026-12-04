# PRJNA476140: MGH metastatic melanoma, pre/on anti-PD-1 and anti-CTLA-4 bulk RNA-seq (IMPRES validation cohort)

- **GEO / SRA / BioProject**: GSE115821 / SRP150548 (SRR7344544-SRR7344580) / PRJNA476140. GEO platforms GPL11154 (HiSeq 2000) and GPL18573 (NextSeq 500). Public 2018-08-20. [GEO]
- **Publication**: Auslander N, Zhang G, Lee JS, Frederick DT, Miao B, Moll T, Tian T, Wei Z, Madan S, Sullivan RJ, Boland G, Flaherty K, Herlyn M, Ruppin E. Robust prediction of response to immune checkpoint blockade therapy in metastatic melanoma. *Nat Med* 2018;24(10):1545-1549. PMID 30127394, doi:[10.1038/s41591-018-0157-9](https://doi.org/10.1038/s41591-018-0157-9), PMCID PMC6693632. A Publisher Correction (PMID 30333558, doi:[10.1038/s41591-018-0247-8](https://doi.org/10.1038/s41591-018-0247-8)) fixed the GEO link in the Data availability section: it originally pointed to GSE100351 and now points to GSE115821. [PubMed]
- **Disease**: Metastatic cutaneous melanoma (GEO `tumor type` / `source_name` = "metastatic melanoma" for all 37 samples). [GEO]
- **Treatment / agent**: Immune checkpoint blockade. GEO `antibody` field: anti-PD-1, anti-CTLA-4, or anti-PD-1+anti-CTLA-4. Specific drugs (e.g. nivolumab, pembrolizumab, ipilimumab) and doses are not reported in GEO or the main text. They may be in Supp. Table 9, which we have not seen. [GEO; paper Methods "RNA-seq"]
- **Trial**: The paper says patients "were enrolled in clinical trials at Massachusetts General Hospital" and lists NCT01714739, NCT02083484, NCT01543698, NCT01072175, NCT00949702, NCT01783938 and NCT01006980. Which patient was on which trial is not reported. [paper Methods "RNA-seq"]
- **Institution(s)**: Samples and clinical data come from Massachusetts General Hospital (MGH IRB-approved). The analysis was done at Univ. of Maryland and NCI CDSL (Ruppin lab), with Wistar Institute (Herlyn lab) and NJIT. The GEO submitter/contact is Tian Tian, Center of Applied Genomics, Children's Hospital of Philadelphia. [paper affiliations and Ethics statement; GEO]

## Study design

- **Cohort**: GEO describes a retrospective set of tumour biopsies from MGH metastatic melanoma patients treated with ICB, for some of which "samples were taken at multiple time points or different biopsies from the same time point". The GEO deposit contains 37 samples from 8 patients (the prior verifier said 9 because it counted patients 208 and 62 twice, once per regimen). [GEO overall design]
- **Paper's description**: "RNA-sequencing of 31 anti-PD-1 pre- and on-treatment tumor specimens, and 10 anti-CTLA-4 pre- and on-treatment metastatic tumor specimens (for which the response is known) ... (up to 90 days from treatment start)". Sequencing is described only as "conducted as previously described in Jenkins et al." (ref. 28). [paper Methods "RNA-seq"]
  - The abstract and the Fig. 2B legend instead say "31 patients treated with anti-PD-1 and 10 with anti-CTLA-4". This is inconsistent with the Methods ("specimens") and with GEO (8 patients). [paper]
- **Treatment schedule**: Not reported (no doses or cycles in GEO or the main text).
- **Biopsy timing**: In GEO, `timepoint` is days relative to the start of the regimen named in `antibody`. Pre-treatment samples are at days -6 to 0. On-treatment samples are at days 3 to 88, consistent with the paper's "up to 90 days". [GEO; paper Methods]
- **Endpoints**: The paper's only use of this cohort is as an external validation set for IMPRES. It reports ROC AUCs for classifying response (Fig. 2B), and its supplementary tables include per-feature AUCs (Supp. Table 7). The paper reports no survival or differential-expression endpoints for the MGH cohort. [paper main text, Fig. 2B]

## Response definition

- **Paper (Table 1, MGH column)**: "response" = RECIST CR or PR; "non-response" = PD. Protocol: RECIST. The paper does not state the assessment timepoint (best overall response or otherwise), and it does not say how stable disease (SD) was handled for MGH. SD is listed in the non-response row for TCGA and Riaz, but not for MGH. [paper Table 1]
  - The paper repeated its predictor comparison "while excluding patients annotated with 'stable disease'" (Supp. Table 6). For MGH it is not reported whether any SD patients existed or how they were labelled. [paper main text]
- **GEO / run table `response`**: `R` (n = 3 samples) and `NR` (n = 34). The values are given per sample, but they are constant within each patient. `R` presumably maps to CR/PR and `NR` to PD under Table 1, but GEO does not define the codes. [GEO]
- **Patients with R**: MGH Patient 148 (anti-PD-1; 1 sample) and MGH Patient 422 (anti-PD-1+anti-CTLA-4; 2 samples). All other patients (115, 208, 272, 39, 42, 62) are NR.

## Samples and sequencing

| Count | n | Source |
|---|---|---|
| GEO GSMs (GSM3190464-GSM3190500) | 37 | GEO SOFT |
| SRA runs (1 run per GSM, all PAIRED) | 37 | `doc/PRJNA476140_SraRunTable.csv` |
| Local `samples.csv` rows | 37 | `scripts/PRJNA476140/samples.csv` |
| `se.rds` columns (`data/PRJNA476140/03_rmskProfiler/se.rds`) | 37 | audit (1:1 with run table) |
| Patients | 8 (115, 148, 208, 272, 39, 42, 422, 62) | run table |
| Retained in `02_analysis.qmd` (anti-PD-1, excluding pts 148 and 62) | 25 (pt 208 = 5, 39 = 10, 42 = 10) | 02 qmd |

- **How GEO maps to the paper's numbers**: The GEO `antibody` counts are anti-PD-1 = 27, anti-CTLA-4 = 6 and combination = 4. GEO says "some of these are treated with both antibodies". Counting the 4 combination samples in both arms gives 27 + 4 = **31** anti-PD-1 specimens and 6 + 4 = **10** anti-CTLA-4 specimens. This matches the paper's Methods exactly, so the deposit appears to be the full MGH specimen set, not a subset. Supp. Table 9 is needed to confirm this. [derived from GEO + paper Methods]
- **Tissue**: "frozen or formalin-fixed tumor specimens". Which samples are fresh-frozen and which are FFPE is **not reported**. [GEO]
- **RNA / library prep**: Total RNA was extracted with TRIzol. Libraries used the Illumina TruSeq RNA Sample Prep Kit (FC-122-1001) with 250 ng of input. This is the non-stranded poly-A kit. Strandedness is not explicitly stated in GEO, but the kit is unstranded. [GEO extract protocol]
- **Read layout, length and platform**: All paired-end. [run table]
  - Batch 1: NextSeq 500, AvgSpotLen 125-139 (about 2 x 62-70 bp), about 20-24 M read pairs.
  - Batches 2, 3 and 4: HiSeq 2000, AvgSpotLen 152 (2 x 76 bp), about 37-88 M read pairs.
  - The HiSeq sample titles end in `.bam`, so the reads were submitted as BAMs.
- **GEO processed data**: `GSE115821_MGH_counts.csv.gz`, a featureCounts v1.5.1 matrix on hg19. We do not use it; local counts come from rmskProfiler. [GEO]
- **Batches**: GEO `batch` takes values 1-4 (n = 14 / 6 / 13 / 4). Batch is fully aligned with instrument: 1 = NextSeq, 2-4 = HiSeq. Batch 2 contains only patients 115, 272 and 422. Batch 1 and batch 3 contain largely the **same patient x timepoint events** (patients 39, 42 and 208), with matching dates in the sample titles. See Known caveats. [run table; audit, verifier-confirmed]

## Metadata available

Columns after `janitor::clean_names()` on `doc/PRJNA476140_SraRunTable.csv`. The same fields appear in GEO `characteristics_ch1`.

| Column | Levels (count) |
|---|---|
| `geo_accession_exp` | GSM3190464-GSM3190500, unique. **Used as the key to `colnames(se)`.** |
| `patient_id` | MGH Patient 39 (10), MGH Patient 42 (10), MGH Patient 208 (7), MGH Patient 62 (3), MGH Patient 115 (2), MGH Patient 272 (2), MGH Patient 422 (2), MGH Patient 148 (1) |
| `antibody` | anti-PD-1 (27), anti-CTLA-4 (6), anti-PD-1+anti-CTLA-4 (4) |
| `treatment_state` | On Immune Checkpoint Blockade Therapy (23); PRE Immune Checkpoint Blockade Therapy (11); PRE Immune Checkpoint Blockade Therapy (On dabrafenib+trametinib) (3) |
| `timepoint` | integer days relative to the start of the listed regimen. Values: -6, -3, -2, -1 (x2), 0 (x9), 3, 21 (x6), 22, 35, 38 (x3), 42, 45, 47, 63 (x2), 73 (x3), 74, 88 (x2) |
| `response` | NR (34), R (3) |
| `age_at_the_baseline` | 28-84. Constant within patient except patient 62 (76, then 77) |
| `batch` | 1 (14), 2 (6), 3 (13), 4 (4) |
| `instrument` | NextSeq 500 (14), Illumina HiSeq 2000 (23) |
| `avg_spot_len` | 152 (23), 125-139 (14) |
| `sample_name` | equals the GSM |
| Constant columns | `tumor_type` / `source_name` = metastatic melanoma; `library_layout` = PAIRED; `library_selection` = cDNA; `library_source` = TRANSCRIPTOMIC; `assay_type` = RNA-Seq |

There is no sex, stage, prior-therapy, lesion/biopsy-site, tissue-preservation (FFPE vs frozen), purity or survival column. GEO sample titles encode patient and biopsy date (e.g. `39-3-31-14_S15`, `MGH39_033114.bam` = 2014-03-31). Titles are not in the run table; the local FASTQ filenames contain them.

## Sample table

Read pairs = Bases / AvgSpotLen (run table). Dates are parsed from the GEO sample title (M/D/YY or MMDDYY). "02" = retained in `02_analysis.qmd`.

| GSM | SRR | GEO title (date) | Patient | Antibody | Day | State | Resp | Age | Batch / instrument | Pairs (M) | 02 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| GSM3190464 | SRR7344544 | 115-031814 (2014-03-18) | 115 | anti-CTLA-4 | -6 | PRE | NR | 67 | 2 / HiSeq | 53.4 | no |
| GSM3190465 | SRR7344545 | 115-041514 (2014-04-15) | 115 | anti-CTLA-4 | 22 | On | NR | 67 | 2 / HiSeq | 65.5 | no |
| GSM3190466 | SRR7344546 | 148-6-5-14_S9 (2014-06-05) | 148 | anti-PD-1 | 0 | PRE | **R** | 81 | 1 / NextSeq | 22.1 | no |
| GSM3190470 | SRR7344550 | 208-9-10-14_S11 (2014-09-10) | 208 | anti-CTLA-4 | 0 | PRE | NR | 84 | 1 / NextSeq | 21.8 | no |
| GSM3190467 | SRR7344547 | 208-10-22-14_S12 (2014-10-22) | 208 | anti-CTLA-4 | 42 | On | NR | 84 | 1 / NextSeq | 20.2 | no |
| GSM3190468 | SRR7344548 | 208-3-11-15_S13 (2015-03-11) | 208 | anti-PD-1 | 0 | PRE | NR | 84 | 1 / NextSeq | 21.1 | yes |
| GSM3190484 | SRR7344564 | MGH208_031115-1.bam (2015-03-11) | 208 | anti-PD-1 | 0 | PRE | NR | 84 | 3 / HiSeq | 43.4 | yes |
| GSM3190485 | SRR7344565 | MGH208_031115-2.bam (2015-03-11) | 208 | anti-PD-1 | 0 | PRE | NR | 84 | 3 / HiSeq | 49.1 | yes |
| GSM3190469 | SRR7344549 | 208-5-13-15_S14 (2015-05-13) | 208 | anti-PD-1 | 63 | On | NR | 84 | 1 / NextSeq | 19.9 | yes |
| GSM3190486 | SRR7344566 | MGH208_051315.bam (2015-05-13) | 208 | anti-PD-1 | 63 | On | NR | 84 | 3 / HiSeq | 46.3 | yes |
| GSM3190472 | SRR7344552 | MGH272-121914.bam (2014-12-19) | 272 | anti-CTLA-4 | 0 | PRE | NR | 48 | 2 / HiSeq | 71.8 | no |
| GSM3190471 | SRR7344551 | MGH272-020415.bam (2015-02-04) | 272 | anti-CTLA-4 | 47 | On | NR | 48 | 2 / HiSeq | 67.1 | no |
| GSM3190474 | SRR7344554 | 39-3-31-14_S15 (2014-03-31) | 39 | anti-PD-1 | -1 | PRE | NR | 46 | 1 / NextSeq | 23.7 | yes |
| GSM3190487 | SRR7344567 | MGH39_033114.bam (2014-03-31) | 39 | anti-PD-1 | -1 | PRE | NR | 46 | 3 / HiSeq | 47.5 | yes |
| GSM3190475 | SRR7344555 | 39-8-25-14_S16 (2014-08-25) | 39 | anti-PD-1 | 21 | On | NR | 46 | 1 / NextSeq | 23.2 | yes |
| GSM3190488 | SRR7344568 | MGH39_082514-1.bam (2014-08-25) | 39 | anti-PD-1 | 21 | On | NR | 46 | 3 / HiSeq | 49.2 | yes |
| GSM3190489 | SRR7344569 | MGH39_082514-2.bam (2014-08-25) | 39 | anti-PD-1 | 21 | On | NR | 46 | 3 / HiSeq | 43.0 | yes |
| GSM3190490 | SRR7344570 | MGH39_082514-3.bam (2014-08-25) | 39 | anti-PD-1 | 21 | On | NR | 46 | 3 / HiSeq | 46.7 | yes |
| GSM3190491 | SRR7344571 | MGH39_082514-4.bam (2014-08-25) | 39 | anti-PD-1 | 21 | On | NR | 46 | 3 / HiSeq | 54.7 | yes |
| GSM3190492 | SRR7344572 | MGH39_082514-5.bam (2014-08-25) | 39 | anti-PD-1 | 21 | On | NR | 46 | 3 / HiSeq | 42.7 | yes |
| GSM3190473 | SRR7344553 | 39-10-31-14_S17 (2014-10-31) | 39 | anti-PD-1 | 88 | On | NR | 46 | 1 / NextSeq | 22.9 | yes |
| GSM3190493 | SRR7344573 | MGH39_103114.bam (2014-10-31) | 39 | anti-PD-1 | 88 | On | NR | 46 | 3 / HiSeq | 51.2 | yes |
| GSM3190476 | SRR7344556 | 42-10-17-14_S3 (2014-10-17) | 42 | anti-PD-1 | 0 | PRE (on dab+tram) | NR | 72 | 1 / NextSeq | 23.3 | yes |
| GSM3190494 | SRR7344574 | MGH42_101714.bam (2014-10-17) | 42 | anti-PD-1 | 0 | PRE (on dab+tram) | NR | 72 | 3 / HiSeq | 47.0 | yes |
| GSM3190495 | SRR7344575 | MGH42_101714_1.bam (2014-10-17) | 42 | anti-PD-1 | 0 | PRE (on dab+tram) | NR | 72 | 4 / HiSeq | 50.4 | yes |
| GSM3190477 | SRR7344557 | 42-11-24-14_S4 (2014-11-24) | 42 | anti-PD-1 | 38 | On | NR | 72 | 1 / NextSeq | 20.4 | yes |
| GSM3190496 | SRR7344576 | MGH42_112414.bam (2014-11-24) | 42 | anti-PD-1 | 38 | On | NR | 72 | 3 / HiSeq | 45.9 | yes |
| GSM3190497 | SRR7344577 | MGH42_112414_1.bam (2014-11-24) | 42 | anti-PD-1 | 38 | On | NR | 72 | 4 / HiSeq | 88.0 | yes |
| GSM3190498 | SRR7344578 | MGH42_122914-1.bam (2014-12-29) | 42 | anti-PD-1 | 73 | On | NR | 72 | 3 / HiSeq | 52.1 | yes |
| GSM3190499 | SRR7344579 | MGH42_122914-2_1.bam (2014-12-29) | 42 | anti-PD-1 | 73 | On | NR | 72 | 4 / HiSeq | 72.7 | yes |
| GSM3190500 | SRR7344580 | MGH42_122914_1.bam (2014-12-29) | 42 | anti-PD-1 | 73 | On | NR | 72 | 4 / HiSeq | 72.5 | yes |
| GSM3190478 | SRR7344558 | 42-12-30-14_S5 (2014-12-30) | 42 | anti-PD-1 | 74 | On | NR | 72 | 1 / NextSeq | 21.7 | yes (recoded to d73) |
| GSM3190479 | SRR7344559 | MGH422-092815.bam (2015-09-28) | 422 | anti-PD-1+anti-CTLA-4 | -3 | PRE | **R** | 28 | 2 / HiSeq | 36.9 | no |
| GSM3190480 | SRR7344560 | MGH422-110515.bam (2015-11-05) | 422 | anti-PD-1+anti-CTLA-4 | 35 | On | **R** | 28 | 2 / HiSeq | 52.2 | no |
| GSM3190481 | SRR7344561 | 62-10-2-13_S6 (2013-10-02) | 62 | anti-PD-1+anti-CTLA-4 | -2 | PRE | NR | 76 | 1 / NextSeq | 20.1 | no |
| GSM3190482 | SRR7344562 | 62-5-27-14_S7 (2014-05-27) | 62 | anti-PD-1+anti-CTLA-4 | 3 | On | NR | 77 | 1 / NextSeq | 23.1 | no |
| GSM3190483 | SRR7344563 | 62-7-8-14_S8 (2014-07-08) | 62 | anti-PD-1 | 45 | On | NR | 77 | 1 / NextSeq | 22.9 | no |

## Known caveats

1. **Response contrast is essentially impossible.** Only 3 of 37 samples are R, from 2 patients: 148 (a single pre-treatment anti-PD-1 sample) and 422 (combination). All 25 anti-PD-1 samples retained in 02 are NR, from 3 patients. This project can only contribute a within-patient on- vs pre-treatment effect in non-responders, with an effective n of 3 patients. [run table; audit, verifier-confirmed]
2. **Pseudo-replication and cross-platform duplicates.** GEO states that some patients have "different biopsies from the same time point", but it gives no lesion ID. Batch 1 (NextSeq) has exactly one sample per patient x timepoint for patients 39, 42 and 208. Batch 3 (HiSeq) has another sample for the same events, with identical biopsy dates in the titles. Within batch 3/4 there are further replicates, e.g. patient 39 d21 has 5 libraries (`-1` to `-5`) and patient 42 has `_1` suffixes in batch 4. We cannot tell from GEO whether these are separate lesions, separate cores, or re-sequencing of the same RNA. The 25 retained samples cover about 8 biopsy events. [GEO overall design; run table; audit, verifier-confirmed]
3. **Batch = instrument = read length.** Batch 1 is NextSeq (about 2 x 65 bp, about 22 M pairs); batches 2-4 are HiSeq (2 x 76 bp, 37-88 M pairs). This matters for multimapping TE quantification. Batch crosses timepoints within patients 39, 42 and 208, so it is estimable there. Batch 2 holds only patients 115, 272 and 422, so in those patients batch is confounded with patient. [run table; audit]
4. **Sequential regimens and timepoint origins (from the dates in the GEO titles).**
   - **Patient 208**: anti-CTLA-4 samples are dated 2014-09-10 (d0) and 2014-10-22 (d42). Anti-PD-1 samples are dated 2015-03-11 (d0) and 2015-05-13 (d63). So the PD-1 "PRE" samples were taken about 4.5 months *after* the anti-CTLA-4 on-treatment biopsy and are ICB-exposed. (The verifier called the ordering unprovable from the run table alone; the GEO titles resolve it.)
   - **Patient 62**: The combination "d-2" sample is dated 2013-10-02. The "d3" sample (also labelled combination) is dated 2014-05-27, about 8 months later. The anti-PD-1 "d45" sample is dated 2014-07-08, 42 days after d3. So d3 and d45 share a treatment start around 2014-05-24, which is a different regimen start from the d-2 sample. The `antibody` label of GSM3190482 may therefore be wrong. The age change from 76 to 77 fits the 8-month gap. The patient is excluded in 01/02 either way.
   - **Patient 39**: The "d-1" PRE sample is dated 2014-03-31. The d21 sample is dated 2014-08-25, 147 days later, not 22. The d21-to-d88 gap (67 days) is internally consistent. So the PRE sample is referenced to a different start date than the on-treatment samples, about 4.5 months earlier. The reason is not reported.
   - **Patient 42**: The PRE samples were taken while the patient was on dabrafenib+trametinib (from `treatment_state`).
   - The day offsets for patients 115, 272, 422, 42 and 208 match the title dates exactly.
5. **GSM3190478 (patient 42, "d74")**: 02 recodes it to d73 as "the same biopsy event". However, its title date (2014-12-30) is one day after the d73 HiSeq samples (2014-12-29), so it may be a separate procedure. The impact is minor.
6. **Patients 148 and 62** are excluded in 01/02: 148 because it has a single sample, 62 because it received combination therapy.
7. **Count discrepancies in the prior audit and the 02 notes.**
   - The audit stated the anti-PD-1 subset has n = 27 (patients 39 and 42 with 11 each). The run table gives 25 after excluding patients 148 and 62 (208 = 5, 39 = 10, 42 = 10), which matches the `stopifnot(ncol(se) == 25)` in 02.
   - The 02 notes and the audit also say GEO has "29 anti-PD-1". The run table has **27** anti-PD-1, 6 anti-CTLA-4 and 4 combination samples.
   - As shown under Samples and sequencing, 27+4 and 6+4 reproduce the paper's 31/10 specimen counts. The audit and verifier's claim that the deposit is a "small, non-representative subset" and "does not match the paper" is therefore probably wrong at the specimen level. It does hold at the patient level (8 patients vs "31 + 10 patients" in the abstract).
8. **Paper-internal inconsistency**: The abstract and Fig. 2B legend say 31/10 *patients*, but the Methods say 31/10 *specimens*. The per-sample clinical data (Supp. Table 9) were not reviewed. Response labels, drugs and SD handling cannot be cross-checked.
9. **Tissue preservation (FFPE vs frozen) is unrecorded per sample.** This is a potential hidden covariate.
10. The paper does not describe excluded samples, QC failures or outliers for the MGH cohort.

## Key findings of the original study

- IMPRES is a 15-feature score. Each feature is a binary pairwise comparison (A > B) between immune checkpoint genes, trained only on neuroblastoma spontaneous regression (108 tumours; AUC 0.9 in NB). [paper main text, Methods]
- Applied without retraining to 9 published melanoma ICB datasets (256 samples), IMPRES gave AUCs of 0.77-0.96. [Fig. 2A]
- In this MGH cohort it gave AUC = 0.81 for anti-PD-1 and 0.97 for anti-CTLA-4. Across all 297 samples the overall AUC was 0.83. At threshold 8 it captured almost all responders while misclassifying fewer than half of non-responders. [Fig. 2B-D, abstract]
- IMPRES outperformed published transcriptomic predictors, including cytolytic activity, PD-L1 expression, cohort-specific signatures and CIBERSORT CD8/CD4 abundance. The advantage held when SD patients were excluded. [Fig. 3A-B, Supp. Table 6]
- Higher IMPRES was associated with better OS and PFS in ICB-treated published cohorts. This was not tested in MGH. [Fig. 2E-H]
- Biologically, higher expression of stimulatory genes (HVEM, CD27, CD40) relative to inhibitory genes (CD276, TIM-3, CD200, VISTA) favoured response. Some features were specifically predictive pre- vs on-anti-PD-1 (Supp. Table 7C). [Fig. 3C-D]

## Note added December 2026: overlap with PRJNA706446 (Du 2021, GSE168204)

GSE115821 and GSE168204 are two halves of the same MGH cohort in Du et al. 2021 (Nat Commun,
PMID 34654806). The two series share one patient, MGH 148, but no library or biopsy is deposited
twice. **The response labels disagree:** GSE115821 labels patient 148 R, while GSE168204 and Du
et al.'s Supplementary Data 1d give PD / NR. Du's Supplementary Data 1d also lists patients 62 and
272 as pembrolizumab-treated. Resolve both points before any meta-analysis that pools the two
series. See `scripts/PRJNA706446/README.md`.
