# PRJNA762343: Adjuvant durvalumab after chemoradiation and esophagectomy in esophageal/GEJ adenocarcinoma (BTCRC ESO14-012)

Source tags used below: **[GEO]** = GSE183924 SOFT text (series and GSM records); **[SRA]** = `doc/PRJNA762343_SraRunTable.csv`; **[xlsx]** = `doc/GSE183924_Clinical_Data_with_CIBERSORT_analysis_for_GEO.xlsx` (GEO supplementary file); **[paper]** = Mamdani et al. 2021 (section named); **[local]** = `samples.csv`, `01_analysis.qmd`, `se.rds`; **[audit]** = earlier verified audit of this project.

- **GEO / SRA / BioProject**: GSE183924 / SRP336566 / PRJNA762343. Platform GPL24676 (NovaSeq 6000, human). Public 2021-09-12. Contact: Milan Radovich, Indiana University [GEO]. GEO also provides `GSE183924_FPKM.txt.gz`, which is not stored locally.
- **Publication**: Mamdani H, Schneider B, Perkins SM, Burney HN, Kasi PM, Abushahin LI, Birdas T, Kesler K, Watkins TM, Badve SS, Radovich M, Jalal SI. A Phase II Trial of Adjuvant Durvalumab Following Trimodality Therapy for Locally Advanced Esophageal and Gastroesophageal Junction Adenocarcinoma: A Big Ten Cancer Research Consortium Study. *Front Oncol* 2021;11:736620. PMID 34604072; DOI [10.3389/fonc.2021.736620](https://doi.org/10.3389/fonc.2021.736620); PMCID PMC8484871 (retrieved through PubMed). GEO lists the same PMID [GEO].
- **Disease**: locally advanced (cTanyN1-3M0, AJCC 7th edition) adenocarcinoma of the esophagus or gastroesophageal junction. 18 GEJ, 19 distal esophagus [paper, Methods "Patients"; Table 1].
- **Treatment / agent**: durvalumab (anti-PD-L1), 1500 mg IV every 4 weeks for up to 12 months (13 doses). It was given as adjuvant therapy after neoadjuvant chemoradiation (31 carboplatin/paclitaxel, 6 cisplatin/5-FU) and R0 esophagectomy [paper, "Study Design and Treatment"; Table 1].
- **Trial**: NCT02639065, Big Ten Cancer Research Consortium study BTCRC-ESO14-012. Single arm, open label, multicentre, phase II, funded by AstraZeneca [paper]. Patient IDs carry the prefix `B012-` [GEO/xlsx].
- **Institution(s)**: enrolling sites were Indiana University (n=25), University of Michigan (7) and University of Iowa (5) [paper, Table 1]. RNA-seq was done at HudsonAlpha [paper, "Immune Deconvolution Analysis"]. The GEO submitter is Indiana University [GEO].

## Study design

- **Cohort**: 37 patients enrolled between April 2016 and September 2019. Every patient had persistent residual disease (primary, nodes, or both) in the surgical specimen after neoadjuvant CRT and R0 resection, so none had a pCR. 36 were male, median age 61 (43-73), and 24 (64.9%) were ypN+ [paper, Results "Patients and Treatment"]. Surgery dates in the xlsx run from 2016-03-07 to 2019-07-23 [xlsx].
- **Schedule**: durvalumab started 1-3 months after surgery (median 2.4 months). The median number of doses was 12 (range 1-13). 17 patients (45.9%) completed 1 year. The other 20 stopped because of relapse (11), adverse events (8) or withdrawn consent (1) [paper].
- **Timing of the tumour sample**: GEO says "RNA was extracted from FFPE tumor blocks", with no timepoint [GEO]. The paper says RNA-seq was run on "formalin-fixed paraffin embedded tissue blocks" but also does not say whether these were the surgical resection or the diagnostic biopsy. Its other statements disagree with each other. "Tissue samples from the time of initial diagnosis were collected and banked for correlative analysis" (Assessments). PD-L1/HER-2 were assessed "on the tissue samples obtained at the time of surgery" but "on formalin-fixed tumor samples obtained by core-needle biopsy at the time of diagnosis" (PD-L1 section). **Either way, every sample was taken before durvalumab.** Whether it was also taken after CRT (residual disease at resection) or before CRT (diagnostic biopsy) is **not reported**. The earlier audit assumed the surgical specimen. Treat that as unconfirmed.
- **Endpoints**: the primary endpoint is 1-year RFS. The secondary endpoint is safety and tolerability. Exploratory endpoints link RFS to PD-L1 (22C3 CPS), HER-2 and CIBERSORTx immune fractions. OS was a post-hoc analysis [paper, Methods].

## Response definition

- **RFS** runs from the date of surgery to disease relapse (RECIST v1.1 criteria, confirmed by histology if solitary) or death from any cause. Patients alive and relapse-free are censored at their last disease evaluation. **1-year RFS** is the percentage alive and relapse-free 1 year after surgery [paper, "Assessments"]. There is no RECIST response or responder/non-responder grouping. This is an adjuvant study with no measurable disease.
- **xlsx columns**: `relapse` (Yes/No), `date_of_relapse_or_censoring`, `date_of_death`, `rfs_censor`, `rfs_months` [xlsx].
  - **`rfs_censor = 1` is an RFS event** (relapse or death), and 0 is censored. The column name is misleading.
  - Cross-tab relapse x rfs_censor: No/0 = 17, No/1 = 4, Yes/1 = 16, Yes/0 = 0 [xlsx]. That gives 20 events vs 17 censored.
  - **4 deaths without relapse** are counted as events: B012-0011 (GSM5574441), B012-0012 (GSM5574442), B012-0040 (GSM5574465) and B012-0042 (GSM5574467). For each, `date_of_relapse_or_censoring` equals `date_of_death` [xlsx; audit, verifier-confirmed]. Another 6 relapsed patients died after relapse (10 deaths in total).
- **1-year RFS from the xlsx**: 10 events have `rfs_months < 12`, so 27/37 = 73%. This matches the paper's 73% (95% CI 56-84%) [xlsx; paper]. Those 10 events are 9 relapses and 1 death without relapse (B012-0040, 11.6 mo). B012-0031 (event at 12.1 mo) falls just outside.
- **Follow-up**: event times are 3.16-40.36 months and censored times are 13.85-26.71 months. Every censored patient has at least 12 months of follow-up, so a 1-year dichotomy is well defined [xlsx].
- `01_analysis.qmd` models `group = factor(rfs_censor, levels = c("0","1"))` and calls level 1 "relapse". It is really "RFS event" [local]. `02_analysis.qmd` uses `rfs_event` (no_event/event) and a secondary `rfs_early` (event within 12 months) [local].

## Samples and sequencing

| Source | n |
|---|---|
| GEO GSMs (GSM5574433-GSM5574469) | 37 [GEO] |
| SRA runs (SRR15844700-SRR15844736), 1 run per GSM | 37 [SRA] |
| xlsx rows, 1 per patient | 37 [xlsx] |
| local `samples.csv` | 37 [local] |
| local `se.rds` columns | 37 (identical to the GSM set) [local; audit] |
| `01_analysis.qmd` after outlier removal | 32 [local] |
| Enrolled in trial | 37 [paper] |

- **Tissue**: FFPE tumour (`tissue = tumor`, `source_name = tumor`) [GEO; SRA; paper]. Molecule: total RNA [GEO].
- **Library**: Illumina TruSeq RNA Exome kit [GEO; paper]. This is exome capture of the coding transcriptome, not poly-A or total-RNA ribodepletion, so intronic and intergenic TE signal is expected to be depleted compared with a whole-transcriptome library. SRA lists `cDNA` / `TRANSCRIPTOMIC`.
- **Strandedness**: not stated in GEO or the paper. Salmon infers ISR (stranded, read 1 antisense) for all 37 [audit, verifier].
- **Layout / length / platform**: paired-end, AvgSpotLen 202 (about 2 x 101 bp), Illumina NovaSeq 6000, all 37 runs [SRA; GEO].
- **Depth**: 54-295 M read pairs per run (median 124 M; 11.0-59.5 Gb) [SRA, bases/202]. Salmon processed 51.6-288 M fragments with mapping rates of 82-88.7% (rates given for the 5 outliers) [audit].
- **Original processing**: STAR to hg38, featureCounts, FPKM with edgeR, then CIBERSORTx (22 cell types) [GEO; paper].
- **Possible batches**: the RNA-seq ID (`rna_seq_id`, also in the GSM titles) splits into SL446xxx (n=17), SL462xxx (n=18) and SL463xxx (n=2: B012-0002 and B012-0026, the two deepest runs at 295 and 269 M pairs). Neither GEO nor the paper describes them as batches. The link to outcome is weak: RFS events are 10/17 in SL446, 10/18 in SL462 and 0/2 in SL463 [xlsx; SRA].

## Metadata available

Columns are named as they are after `janitor::clean_names()`. SRA columns that hold the same value for all 37 runs: `assay_type` RNA-Seq; `avg_spot_len` 202; `instrument` Illumina NovaSeq 6000; `library_layout` PAIRED; `library_selection` cDNA; `library_source` TRANSCRIPTOMIC; `organism` Homo sapiens; `tissue`/`source_name` tumor; `disease_state` "esophageal and gastroesophageal junction adenocarcinoma"; `center_name` GEO [SRA].

| Column | Source | Levels / range (n) |
|---|---|---|
| `geo_accession_exp` | SRA | 37 unique GSMs (join key to `colnames(se)`) |
| `run` | SRA | 37 unique SRRs |
| `patient_id` | SRA, xlsx | 37 unique, B012-0001 to B012-0044 (merge key) |
| `bases` | SRA | 1.10e10 to 5.95e10 |
| `rna_seq_id` | xlsx | 37 unique; prefix SL446 (17) / SL462 (18) / SL463 (2) |
| `date_of_esophageal_surgery` | xlsx | 2016-03-07 to 2019-07-23 |
| `relapse` | xlsx | No 21 / Yes 16 |
| `date_of_relapse_or_censoring` | xlsx | date |
| `date_of_death` | xlsx | present for 10 (4 without relapse), NA for 27 |
| `rfs_censor` | xlsx | 0 (censored) 17 / 1 (RFS event) 20 |
| `rfs_months` | xlsx | 3.16 to 40.36; events < 12 mo: 10 |
| 22 CIBERSORTx fractions (`b_cells_naive` ... `neutrophils`, incl. `macrophages_m1`, `macrophages_m2`, `t_cells_cd4_memory_activated`, `dendritic_cells_resting`) | xlsx | relative proportions 0 to 0.49 |

Not in GEO/xlsx but reported in the paper: tumour site (GEJ vs esophagus), PD-L1 CPS, HER-2, ypT/ypN stage, CRT regimen, enrolling site, age and sex. These are given only in aggregate, not per patient [paper].

## Sample table

relapse / rfs_censor / rfs_months from [xlsx]; GSM, patient and RNA-seq ID from [SRA]/[GEO]. Asterisk (*) = removed as an outlier in `01_analysis.qmd`. Dagger (†) = death without relapse.

| GSM | Patient | RNA-seq ID | relapse | rfs_censor | rfs_months |
|---|---|---|---|---|---|
| GSM5574433 | B012-0001 | SL462108 | No | 0 | 26.12 |
| GSM5574434 | B012-0002 | SL463401 | No | 0 | 25.23 |
| GSM5574435 | B012-0003 | SL446517 | Yes | 1 | 13.65 |
| GSM5574436 | B012-0004 | SL462135 | No | 0 | 24.57 |
| GSM5574437 | B012-0005 | SL446533 | Yes | 1 | 8.26 |
| GSM5574438* | B012-0006 | SL446518 | Yes | 1 | 7.89 |
| GSM5574439 | B012-0007 | SL446519 | Yes | 1 | 14.05 |
| GSM5574440 | B012-0008 | SL462109 | No | 0 | 17.14 |
| GSM5574441† | B012-0011 | SL446521 | No | 1 | 24.97 |
| GSM5574442† | B012-0012 | SL462146 | No | 1 | 40.36 |
| GSM5574443 | B012-0013 | SL446522 | Yes | 1 | 3.16 |
| GSM5574444 | B012-0015 | SL446523 | No | 0 | 19.21 |
| GSM5574445 | B012-0017 | SL446534 | Yes | 1 | 25.30 |
| GSM5574446* | B012-0018 | SL462114 | Yes | 1 | 8.09 |
| GSM5574447 | B012-0019 | SL446524 | No | 0 | 24.38 |
| GSM5574448* | B012-0020 | SL462136 | Yes | 1 | 5.03 |
| GSM5574449 | B012-0021 | SL446525 | No | 0 | 26.71 |
| GSM5574450 | B012-0022 | SL446526 | Yes | 1 | 20.95 |
| GSM5574451 | B012-0023 | SL446527 | Yes | 1 | 16.38 |
| GSM5574452 | B012-0025 | SL462137 | No | 0 | 26.64 |
| GSM5574453 | B012-0026 | SL463402 | No | 0 | 24.34 |
| GSM5574454 | B012-0028 | SL446528 | No | 0 | 16.61 |
| GSM5574455* | B012-0029 | SL462138 | Yes | 1 | 19.38 |
| GSM5574456 | B012-0030 | SL462139 | No | 0 | 20.79 |
| GSM5574457* | B012-0031 | SL462140 | Yes | 1 | 12.11 |
| GSM5574458 | B012-0032 | SL462111 | Yes | 1 | 10.69 |
| GSM5574459 | B012-0033 | SL462112 | Yes | 1 | 8.65 |
| GSM5574460 | B012-0035 | SL462141 | No | 0 | 19.61 |
| GSM5574461 | B012-0036 | SL446529 | No | 0 | 19.51 |
| GSM5574462 | B012-0037 | SL462142 | No | 0 | 16.55 |
| GSM5574463 | B012-0038 | SL446530 | No | 0 | 16.78 |
| GSM5574464 | B012-0039 | SL446531 | No | 0 | 15.39 |
| GSM5574465† | B012-0040 | SL462113 | No | 1 | 11.64 |
| GSM5574466 | B012-0041 | SL446532 | Yes | 1 | 4.74 |
| GSM5574467† | B012-0042 | SL462143 | No | 1 | 16.84 |
| GSM5574468 | B012-0043 | SL462144 | Yes | 1 | 4.70 |
| GSM5574469 | B012-0044 | SL462145 | No | 0 | 13.85 |

## Known caveats

- **Outliers dropped in 01 are all RFS events.** `01_analysis.qmd` removes GSM5574438, 46, 48, 55 and 57 (from RLE/density plots). All 5 are relapse = Yes / rfs_censor = 1. Removing them takes events from 20/37 to 15/32, relapses from 16 to 11, and 1-year events from 10 to 7. Salmon shows no technical failure (normal mapping, ISR library type). Several of them are among the lower-depth libraries (51.6-122 M fragments), but similarly shallow GSM5574458/459 were kept [local; audit, verifier]. `02_analysis.qmd` keeps all 37 by default (`drop_outliers <- FALSE`) [local].
- **"Relapse" vs RFS event.** `rfs_censor` is the RFS event indicator (relapse or death), not relapse. 4 events are deaths without relapse. Pick `rfs_censor` (paper endpoint, 20 vs 17) or `relapse` (16 vs 21) on purpose and label it correctly [xlsx; audit].
- **Sign history in 01.** An earlier version of 01 set `levels = c("1","0")`, so its `relapse_vs_norelapse` logFC meant no-event minus event [audit, verifier-confirmed]. The current 01 uses `levels = c("0","1")`, so coef 2 is event minus no event. Make sure any saved `processed-se.rds` comes from the current code [local].
- **Sample timepoint not stated** (see Study design). The sample is pre-durvalumab either way, but whether it is post-CRT is not reported.
- **Exome-capture FFPE library**: TE quantification from TruSeq RNA Exome data is biased toward exonic/UTR-embedded TEs and will not compare directly with total-RNA or poly-A cohorts in the meta-analysis [GEO; paper].
- **Binary outcome discards time.** Censored follow-up is as short as 13.85 months while events reach 40.4 months. The paper used Kaplan-Meier and Cox models [xlsx; paper].
- **Small, undocumented SL batches**: SL463 (n=2, both censored, about 2x depth) [xlsx; SRA].
- **No duplicates or missing samples**: 37 GSM = 37 SRR = 37 patients = 37 xlsx rows. Patient numbers B012-0009, -0010, -0014, -0016, -0024, -0027 and -0034 do not appear. The reason is not reported (probably not enrolled, since the paper reports 37 enrolled) [SRA; xlsx; paper].
- **GEO vs paper mismatches**:
  - The paper says "20 patients experienced disease relapse", but the xlsx has 16 relapses plus 4 deaths without relapse. The paper's 20 equals RFS events, not relapses.
  - The paper says "10 relapses occurred within the first year". In the xlsx the 10 events under 12 months include 1 death without relapse (B012-0040).
  - The paper reports a median follow-up of 17.7 months (range 1.7-24.3). That conflicts with xlsx `rfs_months` up to 40.4 and with the paper's own median-RFS CI upper bound of 40.4.
  - GEO data processing says "FPLM" (typo for FPKM).
  - Paper Table 1 lists only 13 patients under T stage (T3 8, T2 2, T1 2, T0 1), so per-patient ypT is incomplete or garbled.
  - No PD-L1, HER-2 or site data per patient in GEO.

## Key findings of the original study

All from [paper], Results and abstract:

- 1-year RFS was 73% (95% CI 56-84%) and 2-year RFS 50%. Median RFS was 21 months (14-40.4), above the historical 50% 1-year RFS. In the originally planned 23 patients, 1-year RFS was 78%, so the primary endpoint was met.
- GEJ tumours trended toward better 1-year RFS than esophageal tumours (83% vs 63%, p=0.15). PD-L1 CPS >=10 trended toward better 1-year RFS (100% vs 66.7%, p=0.16). CPS >=1 was associated with longer OS (median 40.4 vs 25.0 months, p=0.013).
- CIBERSORTx (optimal-cutpoint Cox models, Table 3): higher M2 macrophages (HR 0.16, p=0.005) and activated memory CD4 T cells (HR 0.37, p=0.035) went with better RFS. Higher M1 macrophages (HR 2.79, p=0.045) and resting dendritic cells (HR 2.61, p=0.040) went with worse RFS.
- Safety: 3 patients (8.1%) had grade 3 immune-related AEs (pneumonitis, hepatitis, colitis). There were no treatment-related deaths. Only 46% completed 12 months of durvalumab.
- All 10 first-year relapses were systemic. Median OS was 30.7 months (post hoc).

## Excluded from the analysis set (2026-12-04)

This cohort is exome-capture RNA-seq, not whole-transcriptome RNA-seq, and is excluded under the
project's library rule (see `doc/candidate-datasets.md` and `doc/design-audit.md`). Its processed
outputs (`data/PRJNA762343/{01_fastp,02_salmon,03_rmskProfiler}` and `results/PRJNA762343`) were deleted on
2026-12-04. The scripts are kept for reference. The raw fastq remain in the shared archive
`/mnt/data/immuno-datasets/`, which `data/00_fastq/PRJNA762343` links to.
