# PRJNA753518: Pre-selected responder vs non-responder thymic carcinomas treated with pembrolizumab (FFPE RNA-seq + WES)

- **GEO / SRA / BioProject**: GSE181815 / SRP331940 / PRJNA753518. GEO platform GPL20301 (Illumina HiSeq 4000). Public since 31 Aug 2021 (GEO).
- **Publication**: He Y, Ramesh A, Gusev Y, Bhuvaneshwar K, Giaccone G. Molecular predictors of response to pembrolizumab in thymic carcinoma. *Cell Rep Med* 2021;2(9):100392. PMID 34622229; DOI [10.1016/j.xcrm.2021.100392](https://doi.org/10.1016/j.xcrm.2021.100392); PMCID PMC8484507.
  - Parent trial: Giaccone G et al. Pembrolizumab in patients with thymic carcinoma: a single-arm, single-centre, phase 2 study. *Lancet Oncol* 2018;19(3):347-355. PMID 29395863; DOI [10.1016/S1470-2045(18)30062-7](https://doi.org/10.1016/S1470-2045(18)30062-7).
- **Disease**: Recurrent/advanced thymic carcinoma that had progressed after at least one line of chemotherapy. Histology is squamous or poorly differentiated (paper Table 1).
- **Treatment / agent**: Pembrolizumab (anti-PD-1) monotherapy, 200 mg IV every 3 weeks for up to 2 years (paper, STAR Methods "Patient cohort").
- **Trial**: NCT02364076. Single-arm, single-centre phase II trial (40 evaluable patients; ORR 22.5%: 1 CR, 8 PR).
- **Institution(s)**: Lombardi Comprehensive Cancer Center, Georgetown University, Washington DC (GEO contact; Lancet Oncol 2018). Sequencing was done by Tempus. The lead contact is now at Weill Cornell.

## Study design

- **Cohort**: 10 patients picked from the 40-patient trial: 5 responders (4 PR, 1 CR) and 5 non-responders (4 PD, 1 short SD). Patients were chosen because enough tissue was available for both WES and RNA-seq. Non-responders were chosen as patients whose best response was PD or short SD (paper, STAR Methods "Patient cohort"). This is a case selection from the extremes of response, not a consecutive series.
- **Treatment schedule**: Pembrolizumab 200 mg q3w for up to 2 years (paper).
- **Biopsy timing**: **Not reported.** Tumour DNA and RNA came from FFPE tissue blocks (paper, STAR Methods; GEO extract protocol). The paper never says whether the blocks were collected before treatment or are archival. "Pre-treatment" is a reasonable inference (there is one block per patient and no on-treatment arm), but it is not documented. Germline DNA for WES came from peripheral blood.
- **Endpoints**: No formal endpoint for this exploratory sub-study. Analyses were NR vs R comparisons of TMB, somatic and germline variants, CNVs, DEGs (edgeR), gProfiler/GSEA pathways, CIBERSORT, and mIF/IHC validation. The parent trial's primary endpoint was objective response by RECIST v1.1 (Lancet Oncol 2018 abstract).

## Response definition

- **Criteria**: This paper does not restate the criteria. The parent trial assessed response with RECIST v1.1 (Lancet Oncol 2018 abstract). The timepoint is **best overall response** (paper Table 1, "Response to pembrolizumab"; Results text "as best response").
- **R / NR split**: Responders are CR + PR. Non-responders are PD + one "stable disease of short duration (82 days)" (PD1-019). That patient was counted as a non-responder (paper Results; Table 2 "Responder category"). No minimum SD duration rule is given beyond this case.
- **Survival**: All non-responders were deceased and all responders were alive at publication (Table 1).
- **Field values in GEO/SRA**:
  - The SRA run table has **no response column**. Its only biological fields are `tissue = thymus`, `source_name = Thymus tissue` and `patient_diagnosis = thymic carcinoma`, which are the same for all runs.
  - Response is only in the GEO supplementary file `GSE181815_ClinicalData.xlsx`, column `characteristics: Response to pembrolizumab`, with values `Progressive Disease` (4), `Stable Disease` (1), `Partial Response` (4) and `Complete Response` (1). It is keyed by patient (`PD1-xxx`), not by GSM.
  - The same file gives `PD-L1 expression` as a fraction (0.80 = 80% in paper Table 1).
- **In this repo**: `01_analysis.qmd` hard-codes R = GSM5512449/452/455/458 (PD1-004, -005, -011, -017). Every other sample defaults to NR. This matches paper Table 1.

## Samples and sequencing

| Level | n | Notes |
|---|---|---|
| GEO GSMs | 30 | 10 patients x {exome_normal, exome_tumor, RNA}. GSM5512432-GSM5512461 (GEO SOFT). |
| SRA runs (local run table) | 26 | 18 WES (`assay_type = OTHER`, GENOMIC) + 8 RNA-Seq (TRANSCRIPTOMIC, cDNA). One run per GSM. |
| GSMs with no SRA run | 4 | GSM5512440 (PD1-019 RNA), GSM5512461 (PD1-032 RNA), GSM5512444/445 (PD1-027 exome normal/tumor). GEO SOFT has no SRA relation for these four. |
| Local `samples.csv` / `se.rds` | 8 | RNA-seq only: GSM5512434, 437, 443, 446, 449, 452, 455, 458. 4 R / 4 NR. |
| Paper final RNA-seq set | 8 | PD1-019 and PD1-032 were "removed from the final analysis due to poor quality" (paper Results). This is the same 8 as local. |
| GEO processed count matrix | 9 | `GSE181815_20180514_ThymusCa_countMatrix_anno.csv.gz` (RSEM gene counts, 60,466 genes) has PD1-001, 003, 004, 005, 011, 017, **019**, 020 and 027. It does not have PD1-032. |

- **Tissue**: FFPE tumour, macrodissected using matched H&E slides. Extracted with the Qiagen AllPrep DNA/RNA kit (GEO extract protocol; paper STAR Methods). `!Sample_molecule = total RNA` (GEO).
- **Library prep**: Tempus RNA-seq using the KAPA HiFi Library Amplification kit, citing Beaubier et al. 2019 (GEO; paper). Capture vs poly-A vs rRNA depletion is **not reported** in GEO or the paper.
- **Strandedness**: **Not reported** in GEO or the paper. Empirically the library is **stranded, reverse (ISR)**: salmon `lib_format_counts.json` gives ISR with compatible ratio 1.0 for all 8 samples (local `data/PRJNA753518/02_salmon`).
- **Layout / length / platform**: Paired-end, Illumina HiSeq 4000 (run table). AvgSpotLen is 147-150, i.e. 2 x 76 bp. Local FASTQ reads are mostly 76 nt, with some 74-75.
- **Depth** (run-table Bases/AvgSpotLen = read pairs): PD1-001 18.4M, PD1-005 27.6M, PD1-004 40.1M, PD1-003 47.7M, PD1-027 48.3M, PD1-020 53.1M, PD1-017 54.2M, PD1-011 79.1M. Salmon mapping rate is 82-89% (local `meta_info.json`).
- **WES** (not used here): Tempus xE hybrid capture (~20,000 genes, IDT xGen probes). 126 bp PE reads, at least 150x tumour / 50x germline (GEO; paper).
- **Batches**: None visible. All runs share one instrument, centre field (`GEO`), library selection and release date. No batch information is reported.

## Metadata available

Columns from `doc/PRJNA753518_SraRunTable.csv` after `janitor::clean_names()`, across 26 runs. Only columns with more than one level, or with biological meaning, are shown.

| Column | Levels (counts) |
|---|---|
| `assay_type` | RNA-Seq (8), OTHER (18; WES) |
| `library_source` | TRANSCRIPTOMIC (8), GENOMIC (18) |
| `library_selection` | cDNA (8), other (18) |
| `library_layout` | PAIRED (26) |
| `instrument` | Illumina HiSeq 4000 (26) |
| `avg_spot_len` | 147-150 (RNA), 240-249 (WES) |
| `tissue` | thymus (26). This is also applied to the blood-derived exome_normal samples. |
| `source_name` | Thymus tissue (26) |
| `patient_diagnosis` | thymic carcinoma (26) |
| `geo_accession_exp` | GSM id. Use this to join. |
| `sample_name` | Equal to the GSM. There is no patient ID or title column. |

The GEO SOFT `!Sample_characteristics_ch1` fields are only `tissue: thymus` and `patient diagnosis: thymic carcinoma`. The GSM-to-patient mapping comes **only** from `!Sample_title` (e.g. `PD1-001-KH_RNA`). Clinical covariates come only from `GSE181815_ClinicalData.xlsx`, keyed by patient: ECOG, Gender, Race, Histology, PD-L1 expression, Response to pembrolizumab, Autoimmune disorder, Survival status.

## Sample table

The GSM-to-patient mapping was confirmed from GEO `!Sample_title`. Clinical fields are from paper Table 1, which agrees with GEO ClinicalData.xlsx. TMB is from paper Table 2. "Autoimmune" means a serious immune-related disorder **after** pembrolizumab (paper Results; trial patients with a prior autoimmune history were excluded).

| GSM | SRR | Patient (GEO title) | Best response | R/NR | Sex | Race | Histology | ECOG | PD-L1 IHC (%) | TMB (mut/Mb) | Autoimmune AE | Survival |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| GSM5512434 | SRR15409683 | PD1-001 (PD1-001-KH_RNA) | PD | NR | F | Caucasian | Poorly diff. | 1 | 0 | 1.05 | No | Deceased |
| GSM5512437 | SRR15409686 | PD1-003 (PD1-003-TF2_RNA) | PD | NR | F | Caucasian | Poorly diff. | 0 | 10 | 1.03 | Polymyositis, myocarditis, hepatitis | Deceased |
| GSM5512443 | SRR15409691 | PD1-020 (PD1-020-JS_RNA) | PD | NR | M | Caucasian | Squamous | 0 | 0 | 1.77 | No | Deceased |
| GSM5512446 | SRR15409692 | PD1-027 (PD1-027-SD_RNA) | PD | NR | F | Caucasian | Poorly diff. | 1 | 0 | n/a (WES failed QC) | No | Deceased |
| GSM5512449 | SRR15409695 | PD1-004 (PD1-004-SS_RNA) | PR | R | F | Caucasian | Squamous | 1 | 80 | 0.74 | Hepatitis | Alive |
| GSM5512452 | SRR15409698 | PD1-005 (PD1-005-ET_RNA) | CR | R | M | Black | Squamous | 0 | 80 | 0.64 | No | Alive |
| GSM5512455 | SRR15409701 | PD1-011 (PD1-011-MD_RNA) | PR | R | M | Caucasian | Squamous | 0 | 80 | 0.44 | No | Alive |
| GSM5512458 | SRR15409704 | PD1-017 (PD1-017-JH_RNA) | PR | R | M | Caucasian | Poorly diff. | 0 | 10 | 3.95 | No | Alive |

The following two RNA samples are in GEO but not in SRA or the local data: GSM5512440 = PD1-019 (SD, NR, F, PD-L1 5%) and GSM5512461 = PD1-032 (PR, R, M, PD-L1 15%).

## Known caveats

- **Very small n (4 vs 4)**, and the patients come from the response extremes. Effect sizes will be inflated, and the dataset adds little weight to a meta-analysis.
- **Missing RNA samples**: PD1-019 and PD1-032 RNA failed QC in the paper and have no SRA FASTQs, so the local 8 match the paper exactly. However, the GEO RSEM count matrix **does include PD1-019** (paper-excluded) while omitting PD1-032. If anyone uses the GEO matrix instead of re-quantifying, they must drop PD1-019 to match the paper.
- **PD1-027**: WES failed QC in the paper ("removed from the analyses"), and its exome GSMs (GSM5512444/445) have no SRA runs. Its RNA (GSM5512446) *was* used in the paper's RNA-seq 4 vs 4 and is kept here. PD1-027 has no TMB.
- **No outcome or patient field in the SRA run table**. Response is hard-coded by GSM in `01_analysis.qmd`, using an `ifelse` that defaults to NR, which would silently label any unexpected sample as NR. The GSM-to-patient mapping in the qmd comment matches GEO `!Sample_title` exactly (checked for all 10 RNA GSMs).
- **Confounding**:
  - Sex: NR 3F/1M vs R 1F/3M. Sex-chromosome genes (XIST, chrY) will appear as DE.
  - PD-L1 IHC almost separates the groups (NR 0/10/0/0 vs R 80/80/80/10). PD-L1 is on the response pathway and should not be adjusted for.
  - Histology: NR 1 squamous/3 poorly differentiated vs R 3 squamous/1 poorly differentiated.
- **Depth**: PD1-001 has the lowest depth (about 18.4M pairs, 81.9% salmon mapping). This is adequate and not a reason to exclude.
- **FFPE** RNA, KAPA-amplified libraries, stranded (ISR) by inference only. Expect FFPE-related 3' bias and degradation. Intronic and intergenic TE signal may partly reflect pre-mRNA and DNA contamination.
- **DE direction**: The paper reports NR vs R. This repo's contrast is R vs NR (`coef = groupR`), so flip the sign when comparing to paper Table S3.
- **GEO labelling**: Every GSM, including the blood-derived `exome_normal` WES samples, is labelled `tissue: thymus` / `Thymus tissue`. This is a GEO annotation error and does not affect the RNA-seq.
- **Biopsy timing is not reported**, as noted under Study design.

## Key findings of the original study

- All four RNA-seq responders had significantly higher **PD-L1 (CD274) mRNA**, as well as higher CTLA4, than non-responders. IDO1 was higher in responders. CD276 (B7-H3) was slightly higher in non-responders (paper Results, Figure 3F).
- The NR vs R comparison found 2,801 DEGs (edgeR; FDR at most 0.1%, |logFC| at least 2). Downregulated-in-NR genes were enriched for immune pathways: cytokine-receptor interaction, NK cytotoxicity, and antigen processing and presentation. GSEA hallmark analysis showed **IFN-gamma**, IFN-alpha, inflammatory, TNFA/NF-kB, IL6-JAK-STAT3 and IL2-STAT5 signatures depleted in NR (Figure 3, Tables S3-S7).
- In WES, **CYLD** truncating mutations were found only in responders (PD1-004, PD1-011; both PD-L1 high). **BAP1** mutations were found only in non-responders (3 of 4 with WES) (Figure 2A, Table 3).
- TMB was low (0.44-3.95 mut/Mb) and did not differ between R and NR (p = 0.42). Two responders (PD1-017, PD1-032) had higher TMB (Table 2).
- CIBERSORT showed more M2 macrophages in NR and more resting memory CD4 T cells and activated DCs in R. Only the M2 (CD163+) increase was confirmed by mIF (Figure 4).

## Excluded from the analysis set (2026-12-04)

This cohort is exome-capture RNA-seq, not whole-transcriptome RNA-seq, and is excluded under the
project's library rule (see `doc/candidate-datasets.md` and `doc/design-audit.md`). Its processed
outputs (`data/PRJNA753518/{01_fastp,02_salmon,03_rmskProfiler}` and `results/PRJNA753518`) were deleted on
2026-12-04. The scripts are kept for reference. The raw fastq remain in the shared archive
`/mnt/data/immuno-datasets/`, which `data/00_fastq/PRJNA753518` links to.
