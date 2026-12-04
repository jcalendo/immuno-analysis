# PRJNA356761: Riaz 2017, melanoma pre/on-nivolumab biopsies (CheckMate 038)

- **GEO / SRA / BioProject**: GSE91061 / SRP094781 / PRJNA356761. GEO platform GPL9052. Public since 2018-01-23. GEO series title: "Molecular portraits of tumor mutational and micro-environmental sculpting by immune checkpoint blockade therapy".
- **Publication**: Riaz N, Havel JJ, Makarov V, Desrichard A, Urba WJ, Sims JS, Hodi FS, Martín-Algarra S, Mandal R, Sharfman WH, Bhatia S, Hwu WJ, Gajewski TF, Slingluff CL, Chowell D, Kendall SM, Chang H, Shah R, Kuo F, Morris LGT, Sidhom JW, Schneck JP, Horak CE, Weinhold N, Chan TA. *Tumor and Microenvironment Evolution during Immunotherapy with Nivolumab.* Cell 2017;171(4):934-949.e16. PMID 29033130; DOI [10.1016/j.cell.2017.09.028](https://doi.org/10.1016/j.cell.2017.09.028); PMCID PMC5685550. Code and processed data: https://github.com/riazn/bms038_analysis.
- **Disease**: advanced melanoma (abstract). Stage at entry for the 68 patients with genomic data: 1 M0, 13 M1a, 10 M1b, 36 M1c, 8 unknown. Median age 55 (range 22-89) (paper, STAR Methods "Experimental Model and Subject Details").
- **Treatment / agent**: nivolumab (anti-PD-1) monotherapy, 3 mg/kg every 2 weeks, until progression or for at most 2 years. Two cohorts: ipilimumab-naive (Ipi-N) and progressed on prior ipilimumab (Ipi-P) (paper, STAR Methods).
- **Trial**: CA209-038 (CheckMate 038), NCT01621490. Multi-arm, multi-institution, prospective pharmacodynamic study (paper, STAR Methods).
- **Institution(s)**: analysis was led by Memorial Sloan Kettering Cancer Center (lead contact T. A. Chan). Patients were accrued at several US and European centres, including Dana-Farber, Johns Hopkins, Fred Hutchinson, MD Anderson, U. Chicago, U. Virginia, Providence Portland and Clínica Universidad de Navarra. Sponsor: Bristol-Myers Squibb (PubMed author affiliations). The GEO submitter is V. Makarov, listed at Cleveland Clinic (GEO contact).

## Study design

- **Cohort**: 85 patients were accrued to CA209-038, and 68 had enough tissue for genomic analysis (35 Ipi-P, 33 Ipi-N). Different subsets had WES, RNA-seq and TCR-seq (paper, STAR Methods; Table S4). RNA-seq exists for 65 patients: 51 have a Pre sample, 57 have an On sample, and 43 have both (Table S4 = GitHub `data/genomic_data_per_case.csv`, which agrees exactly with the GEO sample titles). GEO overall design: "109 RNASeq samples (58 On-treatment and 51 Pre-treatment) from 65 patients".
- **Biopsy timing**: the pre-treatment biopsy was taken 1-7 days before the first dose. The on-treatment biopsy was taken from the same site on cycle 1 day 29 (days 23-29), i.e. about 4 weeks after starting nivolumab (paper, STAR Methods).
- **Imaging**: about every 8 weeks until progression. Progression was confirmed by repeat CT typically 4 weeks later (paper, STAR Methods).
- **Endpoints used in the paper**: best overall response (BOR) by RECIST v1.1, OS and PFS. The trial's stated purpose was the pharmacodynamic activity of nivolumab (paper, STAR Methods).
- **RNA-seq analyses in the paper** (STAR Methods "RNA Sequencing"; GitHub `rnaseq/`; all done with DESeq2 1.12.4 Wald tests at q < 0.20):
  - **Table S6A (baseline)**: Pre samples only, n = 45, `~Response` (PD/SD/PRCR) "without adjusting for any other parameters".
  - **Table S6B**: genomic contraction vs persistence (n = 26, Pre samples with WES).
  - **Table S6C (on vs pre)**: `~PatientID + PreOn` over all samples with a response.
  - **Table S6D (paired change)**: benefit (CR/PR/SD) vs no benefit (PD). The script for S6D is listed in the GitHub README but is not in the repository (HTTP 404).

## Response definition

- **Criteria**: RECIST v1.1. "Response to therapy indicates best overall response unless otherwise indicated" (paper, STAR Methods). No fixed landmark timepoint is reported for BOR.
- **Grouping**: responders = CR/PR, compared against PD or SD. **SD was kept as its own group** for the baseline DE (S6A). For the TCR-seq and paired on/pre analyses, SD was **merged with CR/PR as "benefit"** against PD as "no benefit" (paper, Results "T-Cell Repertoire Analysis" and STAR Methods).
- **GEO / run-table `response` values** (GEO characteristic `response`, identical to run-table column `response` for all 109 samples):
  - `PRCR`: BOR complete or partial response.
  - `SD`: stable disease.
  - `PD`: progressive disease.
  - `UNK`: not evaluable. In the authors' GitHub tables, BOR = `NE` and `Response` = NA for these samples. Pt23 and Pt76 are recorded as "DEATH PRIOR TO DISEASE ASSESSMENT" (`bms038_clinical_data.csv`). Pt16 is NE and has no clinical row. That clinical file also has a `myBOR` column that recodes Pt23 and Pt76 as PD, but the sample table the DE scripts use keeps them as NA and drops them.
- **GEO `visit (pre or on treatment)`**: `Pre` is the baseline biopsy and `On` is the cycle 1 day 29 biopsy.
- **Prior-ipilimumab cohort**: not in GEO. The authors' sample table gives it as `Cohort` = `NIV3-NAIVE` (Ipi-N) or `NIV3-PROG` (Ipi-P). That table also has a second `Response` column with values `LB`/`NB`. These map exactly to PRCR+SD vs PD, i.e. the benefit grouping; the abbreviation is not defined in the paper.

## Samples and sequencing

| Level | Samples | Patients | Pre / On | Response (PD/SD/PRCR/UNK) |
|---|---|---|---|---|
| GEO GSE91061 | 109 GSM | 65 | 51 / 58 | 48 / 34 / 23 / 4 |
| SRA run table (`doc/PRJNA356761_SraRunTable.csv`) | 109 runs (1 run per GSM) | 65 | 51 / 58 (from GEO) | 48 / 34 / 23 / 4 |
| Local `samples.csv` (since 2026-12-04; `se.rds` after the re-run) | 109 | 65 | 51 / 58 | 48 / 34 / 23 / 4 |
| Local before 2026-12-04 (9 runs missing) | 100 | 59 | 46 / 54 | 45 / 30 / 23 / 2 |
| After the UNK and Pt3 filters in `01`/`02_analysis.qmd` | 103 | 61 | 48 / 55 | 48 / 34 / 21 / 0 |

GEO by visit: Pre = PD 23, SD 16, PRCR 10, UNK 2; On = PD 25, SD 18, PRCR 13, UNK 2.
Local before 2026-12-04 (n = 100) by visit: Pre = PD 21, SD 14, PRCR 10, UNK 1; On = PD 24, SD 16, PRCR 13, UNK 1.
Local patients: 40 have both Pre and On, 6 Pre only, 12 On only. Pt109 has two On libraries (prior audit, verified).

- **Tissue**: fresh tumour biopsies. Each biopsy was split into FFPE and RNAlater. **RNA came from the RNAlater portion, not FFPE** (paper, STAR Methods; GEO extract protocol "RNA Later"). GEO `molecule` = total RNA, `source_name` = tumor, `tissue` = melanoma.
- **Library prep**: not reported in the paper or GEO. Poly-A vs ribo-depletion is not stated, and GEO lists only `library_selection` = cDNA.
- **Strandedness**: not reported. Salmon `lib_type A` inferred **ISR (reverse-stranded, dUTP-like) for all 100 local samples** (`data/PRJNA356761/02_salmon/*/lib_format_counts.json`). Salmon mapping rate was 80.6-94.9%, median 91.0%, against the rmskProfiler GRCh38 index.
- **Read layout and length**: paired-end, **2 × 51 bp**. This was checked in the fastq for GSM2420268. The run table's `AvgSpotLen` = 101 is the length of both mates combined, not 101 bp per mate.
- **Platform**: GEO/SRA list "Illumina Genome Analyzer" (GPL9052) for all samples, an implausible placeholder for this study. The paper does not report the RNA-seq instrument; WES was run on HiSeq 2000 V3/2500. Treat the instrument field as unreliable.
- **Depth**: 4.96-8.98 × 10^9 bases per run (local median 5.33 × 10^9), i.e. about 49-89 M read pairs (median about 53 M). No low-depth outliers.
- **Batches**: no batch, sequencing-run or site variable is deposited.
- **Processing**: GEO processed data are STAR 2.4.0d on hg19, TxDb knownGene counts, and DESeq2 rlog/FPKM, in `GSE91061_BMS038109Sample.hg19KnownGene.{raw,rld,fpkm}.csv.gz`. The GEO processing text still refers to "BMS038_118Sample". The authors' GitHub `CountData.BMS038.txt` has 118 columns, including extra `.2` libraries for Pt3, Pt5, Pt37, Pt78_Pre, Pt92 and Pt109_On that are not separate GSMs in GEO.
- **Data access**: the paper says sequencing data are controlled-access through BMS, but the RNA-seq fastqs in SRA are public (`Consent` = public).

## Metadata available

Run-table columns after `janitor::clean_names()` that carry useful information. All other columns (`assay_type` RNA-Seq, `organism`, `platform` ILLUMINA, `library_layout` PAIRED, `library_selection` cDNA, `library_source` TRANSCRIPTOMIC, `center_name` GEO, `consent`, `datastore_*`, `release_date`, `version`, `sra_study`, `bio_project`) are constant.

| Column | Source | Levels (n of 109) | Notes |
|---|---|---|---|
| `run` | SRA | SRR5088813-SRR5088930 | 1 run per sample |
| `geo_accession_exp` / `sample_name` | SRA | GSM2420259-GSM2420376 | join key with `samples.csv$sample` and `colnames(se)` |
| `response` | SRA = GEO | PD 48, SD 34, PRCR 23, UNK 4 | BOR (RECIST 1.1) |
| `tissue` | SRA = GEO | melanoma 109 | constant |
| `source_name` | SRA = GEO | tumor 109 | constant |
| `instrument` | SRA | Illumina Genome Analyzer 109 | unreliable (see above) |
| `avg_spot_len` | SRA | 101 | both mates combined (2 × 51) |
| `bases` | SRA | 4.96e9-8.98e9 | depth |
| *visit (pre or on treatment)* | **GEO only** | Pre 51, On 58 | **not in the SRA run table.** Get it from GEO SOFT or the GEO title in the fastq names (`PtNN_Pre/On_<specimen>`) |
| *patient* | GEO title only | 65 patients | from the title, e.g. `Pt82_Pre_AD823914-8` |
| *Cohort* | GitHub only | NIV3-PROG 61, NIV3-NAIVE 48 | Ipi-P / Ipi-N; `SampleTableCorrected.9.19.16.csv` plus `bms038_clinical_data.csv` |
| *SubtypeEZ* | GitHub clinical (patient level) | TripleWt / BRAF / RAS / NF1 / NA | TCGA mutational subtype; missing for patients without WES |
| *OS, PFS (days/weeks), event flags* | GitHub clinical | | `OS`, `OSWK`, `PFS`, `PFSWK`, `OS_SOR`, `PFS_SOR`; 73 patients |

Cohort × response in the local 98 (UNK excluded): Ipi-N PD 23, SD 9, PRCR 12 (n = 44); Ipi-P PD 22, SD 21, PRCR 11 (n = 54). Local patients: 32 Ipi-P, 27 Ipi-N.

## Sample table

The 100 local samples (`samples.csv` / `se.rds`), ordered by patient then visit. Sources for each column:
- `response`: GEO.
- `BOR`: GitHub `SampleTableCorrected` (`PR` and `CR` are both coded `PRCR` in GEO).
- `cohort`: GitHub (Ipi-N = NIV3-NAIVE, Ipi-P = NIV3-PROG).
- `subtype`: GitHub clinical `SubtypeEZ`; n/a means the patient has no row in the clinical file.
- `Gbases`: run table `bases` / 1e9.

| GSM | SRR | patient | visit | response | BOR | cohort | subtype | Gbases | notes |
|---|---|---|---|---|---|---|---|---|---|
| GSM2420324 | SRR5088878 | Pt3 | Pre | PRCR | PR | Ipi-N | RAS | 5.38 | authors' outlier (Methods) |
| GSM2420323 | SRR5088877 | Pt3 | On | PRCR | PR | Ipi-N | RAS | 5.13 | authors' outlier (Methods) |
| GSM2420326 | SRR5088880 | Pt4 | Pre | SD | SD | Ipi-N | RAS | 6.18 |  |
| GSM2420325 | SRR5088879 | Pt4 | On | SD | SD | Ipi-N | RAS | 5.43 |  |
| GSM2420329 | SRR5088883 | Pt5 | Pre | PD | PD | Ipi-N | TripleWt | 5.94 |  |
| GSM2420328 | SRR5088882 | Pt5 | On | PD | PD | Ipi-N | TripleWt | 5.14 |  |
| GSM2420360 | SRR5088914 | Pt8 | Pre | PD | PD | Ipi-N | TripleWt | 5.34 |  |
| GSM2420361 | SRR5088915 | Pt8 | On | PD | PD | Ipi-N | TripleWt | 5.35 |  |
| GSM2420331 | SRR5088885 | Pt9 | Pre | PD | PD | Ipi-N | BRAF | 5.03 |  |
| GSM2420332 | SRR5088886 | Pt9 | On | PD | PD | Ipi-N | BRAF | 5.46 |  |
| GSM2420333 | SRR5088887 | Pt10 | Pre | SD | SD | Ipi-N | NF1 | 8.98 |  |
| GSM2420334 | SRR5088888 | Pt10 | On | SD | SD | Ipi-N | NF1 | 5.44 |  |
| GSM2420362 | SRR5088916 | Pt11 | Pre | PD | PD | Ipi-N | BRAF | 5.54 |  |
| GSM2420363 | SRR5088917 | Pt11 | On | PD | PD | Ipi-N | BRAF | 5.33 |  |
| GSM2420364 | SRR5088918 | Pt13 | On | PD | PD | Ipi-N | BRAF | 5.22 |  |
| GSM2420365 | SRR5088919 | Pt16 | On | UNK | NE | Ipi-P | n/a | 5.54 | BOR = NE |
| GSM2420336 | SRR5088890 | Pt17 | Pre | PD | PD | Ipi-P | TripleWt | 5.6 |  |
| GSM2420335 | SRR5088889 | Pt17 | On | PD | PD | Ipi-P | TripleWt | 5.6 |  |
| GSM2420337 | SRR5088891 | Pt18 | Pre | PRCR | PR | Ipi-N | BRAF | 5.28 |  |
| GSM2420338 | SRR5088892 | Pt18 | On | PRCR | PR | Ipi-N | BRAF | 5.11 |  |
| GSM2420352 | SRR5088906 | Pt24 | Pre | PD | PD | Ipi-N | TripleWt | 5.19 |  |
| GSM2420366 | SRR5088920 | Pt26 | Pre | SD | SD | Ipi-P | RAS | 5.64 |  |
| GSM2420367 | SRR5088921 | Pt26 | On | SD | SD | Ipi-P | RAS | 5.42 |  |
| GSM2420354 | SRR5088908 | Pt27 | Pre | PD | PD | Ipi-N | BRAF | 5.24 | excluded from S6A (GitHub) |
| GSM2420353 | SRR5088907 | Pt27 | On | PD | PD | Ipi-N | BRAF | 5.36 |  |
| GSM2420368 | SRR5088922 | Pt28 | Pre | PD | PD | Ipi-N | TripleWt | 5.24 |  |
| GSM2420369 | SRR5088923 | Pt28 | On | PD | PD | Ipi-N | TripleWt | 5.31 |  |
| GSM2420355 | SRR5088909 | Pt29 | Pre | PD | PD | Ipi-N | RAS | 5.15 |  |
| GSM2420357 | SRR5088911 | Pt30 | Pre | PRCR | CR | Ipi-N | TripleWt | 5.16 |  |
| GSM2420356 | SRR5088910 | Pt30 | On | PRCR | CR | Ipi-N | TripleWt | 5.12 |  |
| GSM2420359 | SRR5088913 | Pt31 | Pre | PD | PD | Ipi-N | TripleWt | 5.11 |  |
| GSM2420358 | SRR5088912 | Pt31 | On | PD | PD | Ipi-N | TripleWt | 5.37 |  |
| GSM2420339 | SRR5088893 | Pt32 | On | PD | PD | Ipi-P | BRAF | 5.35 |  |
| GSM2420375 | SRR5088929 | Pt34 | Pre | PRCR | PR | Ipi-P | BRAF | 5.04 |  |
| GSM2420374 | SRR5088928 | Pt34 | On | PRCR | PR | Ipi-P | BRAF | 5.09 |  |
| GSM2420376 | SRR5088930 | Pt35 | On | PRCR | PR | Ipi-N | n/a | 5.58 |  |
| GSM2420344 | SRR5088898 | Pt36 | Pre | SD | SD | Ipi-P | TripleWt | 5.13 |  |
| GSM2420345 | SRR5088899 | Pt36 | On | SD | SD | Ipi-P | TripleWt | 5.71 |  |
| GSM2420346 | SRR5088900 | Pt37 | Pre | SD | SD | Ipi-P | RAS | 5.95 |  |
| GSM2420349 | SRR5088903 | Pt37 | On | SD | SD | Ipi-P | RAS | 5.75 |  |
| GSM2420341 | SRR5088895 | Pt38 | Pre | SD | SD | Ipi-P | TripleWt | 5.69 |  |
| GSM2420340 | SRR5088894 | Pt38 | On | SD | SD | Ipi-P | TripleWt | 6.96 |  |
| GSM2420370 | SRR5088924 | Pt44 | Pre | PRCR | PR | Ipi-N | BRAF | 5.32 |  |
| GSM2420371 | SRR5088925 | Pt44 | On | PRCR | PR | Ipi-N | BRAF | 5.14 |  |
| GSM2420350 | SRR5088904 | Pt46 | Pre | PD | PD | Ipi-P | BRAF | 5.67 |  |
| GSM2420351 | SRR5088905 | Pt46 | On | PD | PD | Ipi-P | BRAF | 5.49 |  |
| GSM2420282 | SRR5088836 | Pt47 | Pre | PD | PD | Ipi-P | BRAF | 5.48 |  |
| GSM2420283 | SRR5088837 | Pt47 | On | PD | PD | Ipi-P | BRAF | 5.29 |  |
| GSM2420343 | SRR5088897 | Pt48 | Pre | PRCR | CR | Ipi-P | TripleWt | 5.32 | excluded from S6A (GitHub) |
| GSM2420342 | SRR5088896 | Pt48 | On | PRCR | CR | Ipi-P | TripleWt | 6.43 |  |
| GSM2420270 | SRR5088824 | Pt49 | Pre | PRCR | PR | Ipi-P | RAS | 5.46 |  |
| GSM2420271 | SRR5088825 | Pt49 | On | PRCR | PR | Ipi-P | RAS | 5.15 |  |
| GSM2420285 | SRR5088839 | Pt52 | Pre | PD | PD | Ipi-P | TripleWt | 4.96 | excluded from S6A (GitHub) |
| GSM2420284 | SRR5088838 | Pt52 | On | PD | PD | Ipi-P | TripleWt | 5.14 |  |
| GSM2420302 | SRR5088856 | Pt62 | Pre | PD | PD | Ipi-N | NA | 5.93 |  |
| GSM2420301 | SRR5088855 | Pt62 | On | PD | PD | Ipi-N | NA | 5.13 |  |
| GSM2420303 | SRR5088857 | Pt65 | Pre | SD | SD | Ipi-P | TripleWt | 6.04 |  |
| GSM2420304 | SRR5088858 | Pt65 | On | SD | SD | Ipi-P | TripleWt | 5.3 |  |
| GSM2420272 | SRR5088826 | Pt66 | Pre | PD | PD | Ipi-N | BRAF | 5.15 |  |
| GSM2420286 | SRR5088840 | Pt67 | Pre | SD | SD | Ipi-P | TripleWt | 5.11 | excluded from S6A (GitHub) |
| GSM2420287 | SRR5088841 | Pt67 | On | SD | SD | Ipi-P | TripleWt | 6.14 |  |
| GSM2420305 | SRR5088859 | Pt68 | On | PRCR | n/a | Ipi-P | TripleWt | 5.32 | not in GitHub sample table |
| GSM2420306 | SRR5088860 | Pt69 | On | PRCR | CR | Ipi-P | n/a | 5.26 |  |
| GSM2420307 | SRR5088861 | Pt72 | Pre | PRCR | PR | Ipi-N | BRAF | 5.17 |  |
| GSM2420273 | SRR5088827 | Pt76 | Pre | UNK | NE | Ipi-N | RAS | 5.26 | BOR = NE |
| GSM2420292 | SRR5088846 | Pt77 | Pre | SD | SD | Ipi-N | BRAF | 5.14 |  |
| GSM2420293 | SRR5088847 | Pt77 | On | SD | SD | Ipi-N | BRAF | 5.49 |  |
| GSM2420310 | SRR5088864 | Pt78 | Pre | PD | PD | Ipi-P | NA | 5.37 |  |
| GSM2420308 | SRR5088862 | Pt78 | On | PD | PD | Ipi-P | NA | 5.89 |  |
| GSM2420295 | SRR5088849 | Pt79 | Pre | SD | SD | Ipi-P | NF1 | 5.26 |  |
| GSM2420294 | SRR5088848 | Pt79 | On | SD | SD | Ipi-P | NF1 | 5.77 |  |
| GSM2420311 | SRR5088865 | Pt80 | On | PD | PD | Ipi-P | n/a | 6.39 |  |
| GSM2420274 | SRR5088828 | Pt81 | On | PD | PD | Ipi-N | n/a | 5.88 |  |
| GSM2420268 | SRR5088822 | Pt82 | Pre | SD | SD | Ipi-P | TripleWt | 5.14 |  |
| GSM2420269 | SRR5088823 | Pt82 | On | SD | SD | Ipi-P | TripleWt | 5.25 |  |
| GSM2420296 | SRR5088850 | Pt84 | Pre | PD | PD | Ipi-N | TripleWt | 5.04 |  |
| GSM2420297 | SRR5088851 | Pt84 | On | PD | PD | Ipi-N | TripleWt | 5.33 |  |
| GSM2420275 | SRR5088829 | Pt85 | Pre | PD | PD | Ipi-P | RAS | 5.41 |  |
| GSM2420276 | SRR5088830 | Pt85 | On | PD | PD | Ipi-P | RAS | 5.1 |  |
| GSM2420298 | SRR5088852 | Pt87 | On | SD | SD | Ipi-N | RAS | 5.27 |  |
| GSM2420277 | SRR5088831 | Pt89 | Pre | SD | SD | Ipi-N | TripleWt | 6.45 |  |
| GSM2420278 | SRR5088832 | Pt89 | On | SD | SD | Ipi-N | TripleWt | 5.25 |  |
| GSM2420312 | SRR5088866 | Pt90 | Pre | PD | PD | Ipi-P | TripleWt | 6.39 |  |
| GSM2420313 | SRR5088867 | Pt92 | Pre | SD | SD | Ipi-P | RAS | 5.13 |  |
| GSM2420316 | SRR5088870 | Pt92 | On | SD | SD | Ipi-P | RAS | 4.99 |  |
| GSM2420279 | SRR5088833 | Pt93 | On | PD | PD | Ipi-P | TripleWt | 6.31 |  |
| GSM2420289 | SRR5088843 | Pt94 | Pre | PRCR | CR | Ipi-N | BRAF | 5.2 |  |
| GSM2420288 | SRR5088842 | Pt94 | On | PRCR | CR | Ipi-N | BRAF | 5.26 |  |
| GSM2420299 | SRR5088853 | Pt98 | Pre | SD | SD | Ipi-P | TripleWt | 5.24 |  |
| GSM2420300 | SRR5088854 | Pt98 | On | SD | SD | Ipi-P | TripleWt | 5.23 |  |
| GSM2420280 | SRR5088834 | Pt101 | Pre | PRCR | PR | Ipi-P | TripleWt | 5.43 |  |
| GSM2420281 | SRR5088835 | Pt101 | On | PRCR | PR | Ipi-P | TripleWt | 6.32 |  |
| GSM2420318 | SRR5088872 | Pt103 | Pre | PD | PD | Ipi-P | TripleWt | 6.3 |  |
| GSM2420317 | SRR5088871 | Pt103 | On | PD | PD | Ipi-P | TripleWt | 5.15 |  |
| GSM2420290 | SRR5088844 | Pt105 | On | PRCR | PR | Ipi-P | n/a | 6.23 |  |
| GSM2420372 | SRR5088926 | Pt106 | Pre | PD | PD | Ipi-P | BRAF | 6.22 |  |
| GSM2420373 | SRR5088927 | Pt106 | On | PD | PD | Ipi-P | BRAF | 4.99 |  |
| GSM2420291 | SRR5088845 | Pt108 | On | SD | SD | Ipi-P | TripleWt | 5.36 |  |
| GSM2420319 | SRR5088873 | Pt109 | On | PD | PD | Ipi-P | n/a | 5.43 | same specimen AE527955 |
| GSM2420320 | SRR5088874 | Pt109 | On | PD | PD | Ipi-P | n/a | 5.0 | same specimen AE527955 |

Added on 2026-12-04. These 9 runs failed to download over `ftp://` earlier. They are now in `samples.csv`, with fastq in `data/00_fastq/PRJNA356761_extra/` (the main `data/00_fastq/PRJNA356761` archive is read-only). Run `bash data/00_fastq/PRJNA356761_extra/download.sh`, then Snakemake, to add them to `se.rds`:

| GSM | SRR | title | response | cohort |
|---|---|---|---|---|
| GSM2420259 | SRR5088813 | Pt1_Pre_AD101148-6 | PD | Ipi-P |
| GSM2420260 | SRR5088814 | Pt1_On_AD174047-6 | PD | Ipi-P |
| GSM2420261 | SRR5088815 | Pt2_Pre_AD101150-6 | SD | Ipi-P |
| GSM2420262 | SRR5088816 | Pt2_On_AD174046-6 | SD | Ipi-P |
| GSM2420263 | SRR5088817 | Pt23_On_AD486568-8 | UNK | Ipi-N |
| GSM2420264 | SRR5088818 | Pt23_Pre_AD313075-5 | UNK | Ipi-N |
| GSM2420265 | SRR5088819 | Pt39_Pre_AD485899-5 | PD | Ipi-P |
| GSM2420266 | SRR5088820 | Pt58_On_AE045812-10 | SD | Ipi-P |
| GSM2420267 | SRR5088821 | Pt59_Pre_AD823915-5 | SD | Ipi-N |

## Known caveats

- **9 GEO samples were missing until 2026-12-04** (SRR5088813-SRR5088821, table above). They are now in `samples.csv`, which gives the full 109 once they are downloaded and quantified. They add 7 evaluable samples, including the complete Pre/On pairs of Pt1 and Pt2. After the UNK and Pt3 filters, the Pre set is n = 48 (PD 23, SD 16, PRCR 9) and the On set is n = 54 after collapsing Pt109 (PD 24, SD 18, PRCR 12).
- **Pre and On biopsies are pooled** in `01_analysis.qmd` (`~0 + group`, group = response, n = 98) and patient pairing is ignored. 40 patients contribute two samples each. The paper ran baseline response DE on Pre samples only and handled on-treatment change with patient-blocked or paired designs. On-treatment biopsies (about week 4) already reflect response-associated immune infiltration, so On-sample response contrasts are descriptive, not predictive (prior audit, verified).
- **Pt109 has two On libraries from the same specimen**: GSM2420319 (AE527955-6) and GSM2420320 (AE527955-5), both PD. It is unclear whether these are technical replicates or separate aliquots. Collapse them or keep one; they are not independent. The authors' sample table contains only the `AE527955-5` library (= GSM2420320) (prior audit; GitHub).
- **Pt3 outlier: the paper and the authors' code disagree.** STAR Methods says "Patient 3 was considered an outlier ... and thus removed from subsequent transcriptome analysis". However, in the GitHub `TableS6.A.R`:
  - Pt3_Pre is **kept**, and **Pt27_Pre, Pt48_Pre, Pt52_Pre and Pt67_Pre are excluded** instead, with no reason given. That gives exactly the published n = 45 (PD 21, SD 15, PRCR 9 out of 49 evaluable Pre samples).
  - `TableS6.C.R` uses all samples with a response, Pt3 included.

  Pt3 (GSM2420323/GSM2420324, PRCR) is in the local data. Consider sensitivity analyses with and without Pt3 and with and without the four S6A exclusions. The prior audit verifier recommended dropping Pt3 based on the Methods text alone, without checking the code.
- **The local Pre set does not reproduce the paper's n = 45**. Local Pre after the UNK filter is also 45 (PD 21, SD 14, PRCR 10), but it is a different set: it includes Pt3, Pt27, Pt48, Pt52 and Pt67, and it lacks the undownloaded Pt1, Pt2, Pt39 and Pt59 Pre samples.
- **Prior-ipilimumab cohort is a likely confounder that is not in GEO.** Ipi-P tumours differ immunologically ("hot" vs "cold"), and the paper reports cohort-specific associations. SD is concentrated in Ipi-P locally (21 of 30 SD samples). Add `Cohort` from the GitHub tables as a covariate or stratum.
- **Visit is in GEO but not in the SRA run table.** Merge it from GEO SOFT or parse it from the GEO title in the fastq names. Patient ID is only available from the title.
- **GSM2420305 (Pt68_On, PRCR) is missing from the authors' `SampleTableCorrected`**, so it was not in their DE analyses, although it is in `CountData`. Pt7_Pre is in their sample table but not in GEO.
- **UNK samples** (GSM2420273 Pt76_Pre, GSM2420365 Pt16_On locally; plus the undownloaded Pt23 Pre/On) are NE: two patients died before assessment, and Pt16 has no clinical record. Exclude them, as the authors did.
- **Instrument metadata is a placeholder** ("Illumina Genome Analyzer"). Library prep chemistry is unreported. There is no batch or site variable.
- **GSE183924 clinical xlsx in `doc/`** belongs to a different series. Do not use it for this project.

## Key findings of the original study

- Before treatment, the CR/PR vs PD comparison gave 189 DEGs, mainly immune-related (Pre samples, n = 45; q < 0.20). These genes were only marginally predictive. The IPRES signature was not associated with response (Results, Figure 3A, Table S6A).
- On nivolumab, 475 genes changed regardless of response, including upregulation of PDCD1, CD274, CTLA4, LAG3, ICOS and TNFRSF9. The on/pre change separating benefit from no benefit involved 2670 DEGs: immune, checkpoint and cytolytic genes went up in responders, while cell-cycle, neural and melanin programmes went down (Figure 4, Tables S6C-D).
- The immune context of response depended on prior therapy. Every Ipi-P responder had a pre-existing "hot" tumour, whereas Ipi-N responders were variable. Cytolytic score increases were associated with benefit in both cohorts (Figures 3B, 5A).
- Mutation and neoantigen load fell at week 4 in responders (clonal contraction), whereas PD and SD tumours gained new subclones. Tumour mutation load and clonal mutation load were associated with OS only in Ipi-N patients (Figures 1-2).
- On deconvolution, CD8+ T and NK cell increases and M1 macrophage decreases were associated with response (Figure 4D). T-cell clones expanded in proportion to the neoantigens lost in CR/PR patients (Figure 6B).
