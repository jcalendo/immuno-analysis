# PRJNA706446: Du 2021, MGH metastatic melanoma pre/on anti-PD-1 / anti-PD-L1 bulk RNA-seq (new part of the "MGH cohort")

- **GEO / SRA / BioProject**: GSE168204 / SRR13853353-SRR13853379 / PRJNA706446. GEO platforms GPL18573 (NextSeq 500, 20 samples) and GPL11154 (HiSeq 2000, 7 samples). Submitted 2021-03-03, public 2021-08-15. GEO series title: "Pathway Signatures Derived from On-treatment Tumor Specimens Predict Response to Anti-PD1 Blockade in Metastatic Melanoma". [GEO]
- **Publication**: Du K, Wei S, Wei Z, Frederick DT, Miao B, Moll T, Tian T, Sugarman E, Gabrilovich DI, Sullivan RJ, Liu L, Flaherty KT, Boland GM, Herlyn M, Zhang G. *Pathway signatures derived from on-treatment tumor specimens predict response to anti-PD1 blockade in metastatic melanoma.* Nat Commun 2021;12:6023. PMID 34654806; DOI [10.1038/s41467-021-26299-4](https://doi.org/10.1038/s41467-021-26299-4); PMCID PMC8519947 (open access). [PubMed; Europe PMC full text]
- **Disease**: metastatic melanoma (GEO `tumor type`, all 27 samples). [GEO]
- **Treatment / agent**: GEO `antibody`: anti-PD1 (11 samples), anti-PDL1 (8), anti-PD1+anti-CTLA4 (8). Supplementary Data 1d gives the drugs per patient: nivolumab, pembrolizumab, atezolizumab, or ipilimumab + nivolumab. Doses and schedules are not reported. [GEO; paper Supplementary Data 1d]
- **Trial**: not reported for this deposit. Samples were collected under DFCI IRB protocol 11-181 and Wistar Institute protocol 2802240. [paper Methods "Melanoma datasets and patient selection"]
- **Institution(s)**: patients treated at Massachusetts General Hospital (MGH); analysis by NJIT (Z. Wei), the Wistar Institute (Herlyn lab), MGH (Boland, Flaherty, Sullivan) and Duke University (G. Zhang) (paper affiliations). Sequencing at the Broad Institute (HiSeq 2000) and the Wistar Institute (NextSeq 500). GEO contact: Tian Tian, Children's Hospital of Philadelphia, the same submitter as GSE115821. [paper; GEO]

## Study design

- **The paper's "MGH cohort" is GSE115821 + GSE168204.** Du et al. analysed "a published MGH cohort (GEO accession number GSE115821) and the newly generated MGH cohort (GEO accession number GSE168204)" (Methods). GSE115821 is PRJNA476140 (Auslander 2018, `scripts/PRJNA476140`). This BioProject is only the new part: "a total of 27 pre- and on-treatment tumor specimens derived from metastatic melanoma patients with anti-PD1/PD-L1 treatment". [paper Methods "RNA sequencing and data processing"]
- **Combined MGH cohort in the paper**: "42 paired pre- and on-treatment biopsies and 8 unpaired"; 19 pre-treatment samples (R 6, NR 13) and 31 on-treatment samples (R 5, NR 26). [paper Results "Cohort consolidation"; Fig. 1b]
- **Role of the cohort**: validation only. The pathway signatures (PASS-PRE, PASS-ON) were trained on Riaz et al. (GSE91061) and validated on Gide et al. (PRJEB23709), Lee et al. and the MGH cohort. [paper Fig. 1c]
- **This deposit**: 27 GSMs from 13 patients. 10 PRE, 17 ON. 7 patients have both PRE and ON; 3 are PRE only (35, 409, BI1); 3 are ON only (51, 99, 148). [GEO series matrix]
- **Biopsy timing**: GEO `timepoint (days)` is relative to treatment start. PRE biopsies are at days -433 to 21; ON biopsies at days 3 to 602 (median 153). There is no fixed protocol window, and several "ON" biopsies are many months into treatment. [GEO]
- **Endpoints in the paper**: response (ROC AUC of the signature scores), PFS and OS. No differential expression was reported for the MGH cohort; DEGs (DESeq2) were computed in the Riaz training set only. [paper]

## Response definition

- **Criteria**: RECIST. "Responders were defined as patients with complete response (CR), partial response (PR), or stable disease (SD) with progression-free survival (PFS) longer than 180 days; and nonresponders were defined as progressive disease (PD) or SD with PFS shorter than 180 days." [paper Methods]
- **GEO `response immune checkpoint blockade therapy`**: `R` (9 samples, 5 patients) / `NR` (18 samples, 8 patients). Constant within patient. [GEO]
- **Per-patient BOR** (Supplementary Data 1d, `doc/PRJNA706446_clinical.csv`): R = 98 PR, 200 PR, 530 PR, 35 PR, 409 CR. NR = BI1 PD, IPIPD1001 PD, 27 PD, 99 PD, 148 PD, 253 PD, PDL002 PD, **51 SD**.
  - **Patient 51 contradicts the stated rule**: BOR SD with PFS 415 days should be R, but GEO and Supplementary Data 1d both label it NR / No_Response. Kept as NR (as deposited). [paper Supplementary Data 1d]
  - **Patient 148 contradicts GSE115821**: Auslander's GEO labels patient 148 `R`; Du's GEO and Supplementary Data 1d label 148 PD / NR (both its Pre and On rows). See Known caveats.
- PFS in Supplementary Data 1d differs between the PRE and ON rows of some patients (e.g. 98: 77 vs 847 days; 27: 443 vs 55 days; 200: 27 vs 1282 days), so PFS seems to be counted from each biopsy or from different treatment lines. Not used here.

## Samples and sequencing

| Level | Samples | Patients | PRE / ON | R / NR (samples) |
|---|---|---|---|---|
| GEO GSE168204 | 27 GSM | 13 | 10 / 17 | 9 / 18 |
| ENA filereport (`doc/PRJNA706446_filereport.tsv`) | 27 runs (1 per GSM) | 13 | | |
| Local `samples.csv` | 27 | 13 | 10 / 17 | 9 / 18 |
| Retained in `01_analysis.qmd` / `02_analysis.qmd` (Pre + earliest On per patient) | 20 | 13 | 10 / 10 | Pre R 5 / NR 5; On R 3 / NR 7 |

- **Tissue**: GEO: "frozen or formalin-fixed tumor" (all samples). The 5 libraries with `_FFPE_` in the title (patients 200 and 530) are the only ones marked FFPE, and they are exactly GEO batch 1. The paper says RNA "was extracted from fresh frozen tumors by use of the Qiagen RNeasy Mini kit", which contradicts both the FFPE titles and GEO ("TRIzol protocol"). [GEO extract protocol; paper Methods]
- **Library prep**: Illumina TruSeq RNA Sample Prep Kit (FC-122-1001), 250 ng total RNA. This is the poly-A, **unstranded** kit. The GEO text is copied from GSE115821 and has the same find-and-replace artefact ("Sample PRE Immune Checkpoint Blockade Therapyp Kit" = "Sample Prep Kit"). Strandedness not verified (Salmon `lib_format_counts.json` will show it). [GEO]
- **Read layout and length**: all paired-end. `base_count / read_count` = 152 for 26 runs (2 x 76 bp). GSM5133944 (patient 148) has 136.2, i.e. variable-length reads of about 2 x 68 bp, the same profile as the GSE115821 NextSeq batch. [ENA filereport]
- **Platform**: batches 1-3 = NextSeq 500 (GPL18573), batches 4-5 = HiSeq 2000 (GPL11154). See Known caveats for doubts about the labels. [GEO; ENA]
- **Depth**: 22.4-234.0 M read pairs (median 49.9 M). Lowest: GSM5133922 (530 day 207, 22.4 M) and GSM5133944 (148, 23.7 M). Highest: GSM5133932 (27 ON, 234.0 M). [ENA filereport]
- **Batches**: GEO `batch` 1-5 (5 / 8 / 7 / 6 / 1 samples). Every patient is in exactly one batch.
  - Batch 1: FFPE, NextSeq; patients 200, 530; all R.
  - Batch 2: NextSeq; BI1, IPIPD1001; all NR.
  - Batch 3: NextSeq; 27, 35, 99, 253, 409; R 2 / NR 5 samples.
  - Batch 4: HiSeq; 51, 98, PDL002; R 2 / NR 4 samples.
  - Batch 5: HiSeq (label doubtful); 148; NR.
- **GEO processed data**: featureCounts v1.5.1 counts on hg19. Not used; local counts come from rmskProfiler.

## Metadata available

Columns of `doc/PRJNA706446_geo_characteristics.csv` after `janitor::clean_names()`. The BioSample table (`doc/PRJNA706446_biosample.csv`) has the same fields except `timepoint`.

| Column | Levels (n of 27) | Notes |
|---|---|---|
| `gsm` | GSM5133918-GSM5133944 | **join key with `samples.csv$sample` and `colnames(se)`** |
| `title` | e.g. `MGH530_FFPE_082916`, `MGHIPIPD1001_070215_1_bam` | patient, biopsy date (MMDDYY), FFPE flag, library suffix |
| `description` | "MGH Patient <id>", 13 patients | **patient ID used in 01/02** |
| `ch_treatment_state` | PRE 10, ON 17 | visit |
| `ch_timepoint_days` | -433 to 602 | days from treatment start |
| `ch_antibody` | anti-PD1 11, anti-PDL1 8, anti-PD1+anti-CTLA4 8 | patients: 7 / 4 / 2 |
| `ch_response_immune_checkpoint_blockade_therapy` | R 9, NR 18 | patients: 5 / 8 |
| `ch_age_at_the_baseline` | 21-81 | constant within patient |
| `ch_batch` | 1: 5, 2: 8, 3: 7, 4: 6, 5: 1 | see above |
| `platform_id` | GPL18573 20, GPL11154 7 | NextSeq / HiSeq |
| *preservation* | FFPE 5, other 22 | **title only** (`_FFPE_`) |
| *BOR, PFS, OS, drug* | | **Supplementary Data 1d only** (`doc/PRJNA706446_clinical.csv`; patient-level, see caveats) |

Constant: `source_name_ch1` = frozen or formalin-fixed tumor; `ch_tumor_type` = metastatic melanoma; `molecule_ch1` = total RNA. There is no sex, stage, prior-therapy, lesion-site or purity column.

## Sample table

Sorted by patient, then day. Read pairs = ENA `read_count`. "01/02" = retained in the analyses. `frozen?` means no FFPE flag in the title (preservation not stated).

| GSM | SRR | GEO title | Patient | Visit | Day | Antibody | Resp | BOR | Age | Batch / platform | Preservation | Pairs (M) | 01/02 | Notes |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| GSM5133944 | SRR13853379 | 148-12-13-14_S10 | 148 | ON | 209 | anti-PD1 | NR | PD | 81 | 5 / HiSeq 2000 | frozen? | 23.7 | yes | also in GSE115821 (R there); likely NextSeq |
| GSM5133918 | SRR13853353 | MGH200_FFPE_031116 | 200 | PRE | 21 | anti-PDL1 | R | PR | 56 | 1 / NextSeq 500 | FFPE | 47.6 | yes | day 21 inconsistent with title dates (about -7) |
| GSM5133919 | SRR13853354 | MGH200_FFPE_072716 | 200 | ON | 131 | anti-PDL1 | R | PR | 56 | 1 / NextSeq 500 | FFPE | 49.0 | yes | |
| GSM5133935 | SRR13853370 | MGH253_111214_bam | 253 | PRE | 0 | anti-PDL1 | NR | PD | 61 | 3 / NextSeq 500 | frozen? | 58.2 | yes | |
| GSM5133936 | SRR13853371 | MGH253_070616_bam | 253 | ON | 602 | anti-PDL1 | NR | PD | 61 | 3 / NextSeq 500 | frozen? | 51.5 | yes | very late "ON" |
| GSM5133931 | SRR13853366 | MGH27_032812_bam | 27 | PRE | -433 | anti-PD1 | NR | PD | 51 | 3 / NextSeq 500 | frozen? | 45.5 | yes | 14 months before treatment |
| GSM5133932 | SRR13853367 | MGH27_070213_bam | 27 | ON | 28 | anti-PD1 | NR | PD | 51 | 3 / NextSeq 500 | frozen? | 234.0 | yes | |
| GSM5133933 | SRR13853368 | MGH35_091015_bam | 35 | PRE | 0 | anti-PD1 | R | PR | 64 | 3 / NextSeq 500 | frozen? | 74.3 | yes | PRE only |
| GSM5133937 | SRR13853372 | MGH409_113015_bam | 409 | PRE | -8 | anti-PD1+anti-CTLA4 | R | CR | 49 | 3 / NextSeq 500 | frozen? | 50.5 | yes | PRE only |
| GSM5133938 | SRR13853373 | MGH51_081413 | 51 | ON | 342 | anti-PDL1 | NR | SD | 62 | 4 / HiSeq 2000 | frozen? | 61.7 | yes | SD, PFS 415 d labelled NR |
| GSM5133939 | SRR13853374 | MGH51_041814 | 51 | ON | 589 | anti-PDL1 | NR | SD | 62 | 4 / HiSeq 2000 | frozen? | 46.0 | no | later On |
| GSM5133920 | SRR13853355 | MGH530_FFPE_082916 | 530 | PRE | 0 | anti-PD1 | R | PR | 70 | 1 / NextSeq 500 | FFPE | 53.9 | yes | |
| GSM5133921 | SRR13853356 | MGH530_FFPE_091916 | 530 | ON | 21 | anti-PD1 | R | PR | 70 | 1 / NextSeq 500 | FFPE | 114.0 | yes | |
| GSM5133922 | SRR13853357 | MGH530_FFPE_032417 | 530 | ON | 207 | anti-PD1 | R | PR | 70 | 1 / NextSeq 500 | FFPE | 22.4 | no | later On |
| GSM5133940 | SRR13853375 | MGH98_030314 | 98 | PRE | -47 | anti-PD1 | R | PR | 71 | 4 / HiSeq 2000 | frozen? | 47.5 | yes | |
| GSM5133941 | SRR13853376 | MGH98_051514 | 98 | ON | 25 | anti-PD1 | R | PR | 71 | 4 / HiSeq 2000 | frozen? | 32.6 | yes | only frozen On R |
| GSM5133934 | SRR13853369 | MGH99_041914_bam | 99 | ON | 3 | anti-PD1 | NR | PD | 60 | 3 / NextSeq 500 | frozen? | 51.0 | yes | "ON" at day 3 |
| GSM5133923 | SRR13853358 | MGHBI1_101415_bam | BI1 | PRE | 0 | anti-PD1 | NR | PD | 58 | 2 / NextSeq 500 | frozen? | 48.5 | yes | PRE only |
| GSM5133924 | SRR13853359 | MGHIPIPD1001_041814_bam | IPIPD1001 | PRE | -6 | anti-PD1+anti-CTLA4 | NR | PD | 21 | 2 / NextSeq 500 | frozen? | 49.9 | yes | |
| GSM5133925 | SRR13853360 | MGHIPIPD1001_092414_bam | IPIPD1001 | ON | 153 | anti-PD1+anti-CTLA4 | NR | PD | 21 | 2 / NextSeq 500 | frozen? | 67.0 | yes | |
| GSM5133926 | SRR13853361 | MGHIPIPD1001_070215_1_bam | IPIPD1001 | ON | 434 | anti-PD1+anti-CTLA4 | NR | PD | 21 | 2 / NextSeq 500 | frozen? | 73.1 | no | same day as _2 |
| GSM5133927 | SRR13853362 | MGHIPIPD1001_070215_2_bam | IPIPD1001 | ON | 434 | anti-PD1+anti-CTLA4 | NR | PD | 21 | 2 / NextSeq 500 | frozen? | 48.0 | no | same day as _1 |
| GSM5133928 | SRR13853363 | MGHIPIPD1001_070715_1_bam | IPIPD1001 | ON | 439 | anti-PD1+anti-CTLA4 | NR | PD | 21 | 2 / NextSeq 500 | frozen? | 48.7 | no | 3 libraries same day |
| GSM5133929 | SRR13853364 | MGHIPIPD1001_070715_2_bam | IPIPD1001 | ON | 439 | anti-PD1+anti-CTLA4 | NR | PD | 21 | 2 / NextSeq 500 | frozen? | 46.1 | no | 3 libraries same day |
| GSM5133930 | SRR13853365 | MGHIPIPD1001_070715_3_bam | IPIPD1001 | ON | 439 | anti-PD1+anti-CTLA4 | NR | PD | 21 | 2 / NextSeq 500 | frozen? | 48.8 | no | 3 libraries same day |
| GSM5133942 | SRR13853377 | MGHPDL002_061812 | PDL002 | PRE | 0 | anti-PDL1 | NR | PD | 69 | 4 / HiSeq 2000 | frozen? | 61.6 | yes | |
| GSM5133943 | SRR13853378 | MGHPDL002_080112 | PDL002 | ON | 44 | anti-PDL1 | NR | PD | 69 | 4 / HiSeq 2000 | frozen? | 61.5 | yes | |

## Known caveats

1. **Overlap with PRJNA476140 (Auslander 2018, GSE115821).** Both deposits come from the same MGH/Wistar group and the same GEO submitter, and Du et al. analysed them together as one "MGH cohort". Checked by comparing GEO titles, patient IDs and biopsy dates (`doc/PRJNA476140_SraRunTable.csv`, PRJNA476140 `samples.csv` fastq names, Du Supplementary Data 1d):
   - **No library or biopsy is deposited twice.** No GEO title or patient + date matches between the two series.
   - **One patient is shared: MGH patient 148.** GSE115821 has its baseline biopsy (GSM3190466, `148-6-5-14_S9`, 2014-06-05, day 0, anti-PD-1, **R**). GSE168204 has an on-treatment biopsy (GSM5133944, `148-12-13-14_S10`, 2014-12-13, day 209, anti-PD1, **NR**). In Du's Supplementary Data 1d, patient 148 is nivolumab, BOR PD, No_Response, for both biopsies. **The two GEO series disagree on patient 148's response.** The later paper (PD) is probably the corrected label, but this is not verified. The day offsets also disagree: 2014-06-05 to 2014-12-13 is 191 days, not 209.
   - **GSM5133944 is probably a NextSeq library from the GSE115821 batch-1 run.** Its title uses the Wistar sample-sheet format (`<patient>-<M>-<D>-<YY>_S<n>`) and its index `S10` fills the only gap in the GSE115821 NextSeq series (`_S3`-`_S9`, `_S11`-`_S17`). Its read length (136 bp per pair on average) matches that batch (125-139) and not the other GSE168204 libraries (152). GEO lists it as HiSeq 2000 (GPL11154). Check the fastq read headers after download.
   - **Du's Supplementary Data 1d re-annotates GSE115821 patients**: 62 as pembrolizumab (GSE115821: anti-PD-1+anti-CTLA-4, then anti-PD-1) and 272 as pembrolizumab with two PRE biopsies (GSE115821: anti-CTLA-4, PRE and ON). Patients 39, 42 and 208 appear with their GSE115821 biopsies (one row per biopsy event, not per library).
   - **For any meta-analysis**: treat 148 as one patient across the two projects (keep one of its biopsies or model patient across cohorts), and resolve its response label first. Du et al.'s "MGH cohort" results are not independent of the PRJNA476140 analysis.
   - Not checkable: overlap with Riaz 2017 (PRJNA356761, CheckMate 038). Riaz patient IDs (`PtNN`) are not MGH IDs. Du et al. used Riaz as a separate training set, so they treat them as distinct.
2. **FFPE is entirely in responders.** The 5 FFPE libraries (patients 200 and 530, GEO batch 1) are all R: 2 of 5 Pre R and, after the earliest-On filter, 2 of 3 On R. FFPE strongly changes intronic, degraded and TE-derived signal. The only frozen On responder is patient 98. 02 and 01 add an FFPE-adjusted sensitivity fit (`_ffpeAdj`), but the On R vs NR contrast cannot be separated from preservation.
3. **Batch is patient-level and partly aligned with response.** Batch 1 is all R and batch 2 all NR, so the 5-level GEO batch cannot be modelled without losing most of the R vs NR contrast. Platform (batches 1-3 vs 4-5) is crossed with response and is the only batch term in the models.
4. **Platform labels may be unreliable.** In GSE115821, titles ending in `.bam` are HiSeq (Broad) and `_S<n>` titles are NextSeq (Wistar). In GSE168204 the `_bam` titles are labelled NextSeq and the `_S10` title HiSeq, the opposite pattern. The platform *partition* (batches 1-3 vs 4-5) does not depend on which label is right, except for GSM5133944 (batch 5). All other libraries have 152-bp read pairs, so read length does not help.
5. **Small and unbalanced.** After keeping Pre + the earliest On per patient: Pre R 5 / NR 5; On R 3 / NR 7; 7 paired patients (R 3, NR 4). Every contrast is underpowered.
6. **Multiple On biopsies.** IPIPD1001 has 6 On libraries (days 153, 434 x2, 439 x3); 530 has 2 (days 21, 207); 51 has 2 (days 342, 589). GEO does not say whether same-day libraries are different lesions or re-sequencing; the GEO summary mentions "biopsy sites at the same biopsy time point". Only the earliest On biopsy is kept.
7. **Irregular timepoints.** Patient 27's PRE biopsy is 433 days before treatment; patient 99's ON biopsy is at day 3 (effectively baseline); patients 51 and 253 have their first ON biopsy at days 342 and 602. Patient 200's PRE biopsy is listed at day 21, but its title date (2016-03-11) is 138 days before the ON biopsy (day 131), so it would be day -7. Title dates match the day offsets for 530, 27, 253, IPIPD1001, 51, 98 (within 1 day) and PDL002.
8. **Response label of patient 51** (SD, PFS 415 days, labelled NR) does not follow the paper's stated SD > 180 days = R rule.
9. **Agents are pooled.** anti-PD-1 (7 patients), anti-PD-L1 (4) and ipilimumab + nivolumab (2: IPIPD1001 NR, 409 R). Not modelled.
10. **Supplementary Data 1d does not reconcile exactly.** It has 53 rows; patient 98 appears twice (rows 1-2 and 46-47) and patient 148 has four rows. Only per-patient BOR and drug were taken from it.
11. **Library prep text conflicts.** GEO: TRIzol, TruSeq RNA (poly-A, unstranded). Paper: RNeasy Mini, "standard Illumina protocols", "fresh frozen tumors". GEO's text is the GSE115821 text reused.

## Key findings of the original study

- PASS-PRE, a pathway signature built from pre-treatment samples, did not generalise: AUC 0.69 (Gide), 0.45 (Lee) and 0.69 (MGH), and R vs NR scores were not significantly different in Lee or MGH (p = 0.72, 0.10). [Results, Fig. 3]
- PASS-ON, built from on-treatment samples of Riaz et al., separated R from NR in all validation sets: AUC 0.88 (Gide), 0.85 (Lee) and 0.89 (MGH); MGH p = 0.002. [Results, Fig. 5]
- High PASS-ON scores were associated with longer PFS in the MGH cohort (HR 5.5, 95% CI 1.2-26.0, p = 0.016) and longer OS (HR 5.6, p = 0.02). [Fig. 5k, Supplementary Fig. 2]
- A third signature built from the on- vs pre-treatment change in responders (TimeANLS) gave AUC 0.76 on MGH pre-treatment samples. [Fig. 6d]
- Across validation sets PASS-ON (mean AUC 0.86) and TimeANLS-ON (0.82) exceeded published signatures (AUC 0.65-0.80). [Fig. 7b]
- The authors conclude that on-treatment tumour profiles are more predictive of anti-PD-1 response than pre-treatment profiles.

Sources: paper full text (Europe PMC PMC8519947), Supplementary Data 1d (Springer `41467_2021_26299_MOESM3_ESM.xlsx`, saved as `doc/PRJNA706446_clinical.csv`), GEO GSE168204 SOFT and GSM records, ENA filereport. Verified directly: all GEO/ENA fields, sample counts, title/date arithmetic, the GSE115821 comparison. Not verified (requires the fastqs): strandedness, actual instrument of GSM5133944 and of the `_bam` libraries, and read-level QC.
