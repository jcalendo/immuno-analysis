# PRJNA557841: Pre-treatment advanced NSCLC RNA-seq, anti-PD-1/PD-L1 (Jung 2019)

- **GEO / SRA / BioProject**: GSE135222 / PRJNA557841. GEO platform GPL16791 (Illumina HiSeq 2500). Public since 2019-08-02. GEO series title: "DNA methylation loss coupled with mitotic cell division promotes immune evasion of tumours with high mutation load [RNA-seq]". The GEO supplementary file is `GSE135222_GEO_RNA-seq_omicslab_exp.tsv.gz` (RSEM TPM). [GEO SOFT]
- **Publication**: Jung H, Kim HS, Kim JY, Sun JM, Ahn JS, Ahn MJ, Park K, Esteller M, Lee SH, Choi JK. *DNA methylation loss promotes immune evasion of tumours with high mutation and copy number load.* Nat Commun 2019;10(1):4278. PMID 31537801; DOI [10.1038/s41467-019-12159-9](https://doi.org/10.1038/s41467-019-12159-9); PMCID PMC6753140. [PubMed]
- **Disease**: advanced non-small cell lung carcinoma (NSCLC). Histology (adenocarcinoma vs squamous), stage and line of therapy are not in GEO or in the paper's main text. [GEO; paper]
- **Treatment / agent**: anti-PD-1/PD-L1 ("treated with anti-PD-1/PD-L1 from 2014 to 2017"). The individual drug per patient is not reported. [paper, Methods "Clinical data of the SMC cohort"; GEO `subject status`]
- **Trial**: none; a retrospective institutional cohort (IRB 2018-03-130 and 2013-10-112). [paper, Methods]
- **Institution(s)**: Samsung Medical Center, Sungkyunkwan University School of Medicine, Seoul (patients, clinical data, sequencing) and KAIST, Daejeon (analysis; GEO contact institute). [PubMed affiliations; GEO]

## Study design

- **Cohort.** The SMC cohort is 60 advanced NSCLC patients treated with anti-PD-1/PD-L1 at Samsung Medical Center, with EPIC methylome and exome data (paper Supplementary Table 3). **RNA-seq was deposited for 27 of them** (GEO overall design: "RNA-seq for a total of 27 advanced non-small cell lung carcinoma patients"). The paper uses the RNA-seq only to compare tumours with low (n = 14) and high (n = 13) global methylation by GSEA. [paper, Methods; GEO]
- **Biopsy timing.** "Tumour samples were obtained before anti-PD1/PD-L1 treatment." All 27 are pre-treatment, one per patient. The interval between biopsy and first dose is not reported. [paper, Methods "Whole-exome, transcriptome, and methylome data"]
- **Endpoints.** Durable clinical benefit (DCB vs NDB) and progression-free survival (PFS). The main predictor is the global LINE-1 methylation level (mean beta of EPIC probes mapping to young L1HS/L1PA elements). [paper, Results; Fig. 5]
- **Follow-up.** Clinical response by RECIST 1.1 "with a minimum 6-month follow-up". PFS is from the start of therapy to progression or death; patients alive without progression were censored at last follow-up. [paper, Methods]

## Response definition

- **Paper definition.** "Partial response (PR) or stable disease (SD) that lasted more than 6 months was considered as DCB/responder. Progressive disease (PD) or SD that lasted less than 6 months was considered as NDB/non-responder." This follows Rizvi et al. 2015. [paper, Methods "Clinical data of the SMC cohort"]
- **GEO fields.** GEO has only PFS: `progression-free survival (pfs)` = 1 (progression or death, 21) / 0 (censored, 6), and `pfs.time` = **days** (3-618). Best overall response and the DCB label are not in GEO. [GEO]
- **Authors' labels (used here).** Supplementary Table 3 (Supplementary Information PDF, page "Patient cohort for checkpoint blockade in lung cancer") gives per-patient mutation burden, global methylation, aneuploidy, PFS (months), event flag and `Clinical benefit` (DCB / NDB / na) for all 60 SMC patients. It was transcribed to `doc/PRJNA557841_clinical.csv` and joined on the patient number in the GEO title (`NSCLC 990` -> `990`). **Verified:** all 27 GEO patients are in the table; table PFS = GEO `pfs.time` / 30 and the table event flag = GEO event for all 27. [Supplementary Table 3; checked in R]
- **Evaluability.** The 6 censored patients were censored at 205-618 days, all beyond 6 months, so **all 27 are evaluable**: **DCB 8 / NDB 19**. (Two of the 60 SMC patients are `na` in the table, but neither has RNA-seq.)
- **Label inconsistent with the stated rule.** NSCLC 1708 (GSM3995409) progressed at 168 days (5.6 months) but is DCB, whereas NSCLC 1079 (GSM3995426) progressed at 174 days and is NDB. One more SMC patient without RNA-seq (1883, 4.4 months) is also DCB. Best overall response is not published; these may be PRs that progressed before 6 months and were counted as benefit. A strict rule (DCB = PFS >= 183 days) gives DCB 7 / NDB 20 and is run as a sensitivity analysis.

## Samples and sequencing

| Source | n | Notes |
|---|---|---|
| GEO GSE135222 | 27 GSM (GSM3995402-GSM3995428) | 27 patients, all pre-treatment |
| ENA file report (`doc/PRJNA557841_filereport.tsv`) | 27 runs (SRR9879265-SRR9879291) | 1 run per GSM, all PAIRED |
| `samples.csv` | 27 rows | 1:1 GSM to SRR; every run is listed |
| 01 / 02 after filtering | 27 | DCB 8 / NDB 19 (strict PFS rule: DCB 7 / NDB 20) |

- **Tissue.** GEO: "tumor tissue"; RNA "extracted from same tumour tissue using Allprep DNA/RNA Mini Kit (Qiagen)", i.e. the fresh-tissue kit. The paper used the RNeasy FFPE kit for FFPE samples, but no GEO sample lists it. [GEO extract protocol; paper, Methods]
- **Library prep.** Paper: fresh tissue -> **TruSeq RNA library prep kit v2** (poly-A selection, unstranded); FFPE -> TruSeq RNA Access (exome capture). From the GEO extraction protocol all 27 should be TruSeq RNA v2. **Not verified per sample**; Salmon `lib_format_counts.json` (expected IU) and the mapping rate will confirm it. RIN >= 5. [paper, Methods; GEO]
- **Read layout and length.** Paired-end **2 x 100 bp** (paper; `base_count / read_count` = 200 for every run). [paper; ENA file report]
- **Platform.** Illumina HiSeq 2500 (all runs). [ENA file report; GEO]
- **Depth.** 8.9-59.4 M read pairs (median 32.9 M; 1.8-11.9 Gb). **GSM3995405 (NSCLC 573) is shallow at 8.9 M pairs**; the next lowest is 20.1 M. [ENA file report]
- **Batches.** No batch field. The GEO `description` (e.g. `R_17_00348_RT_WTS`) looks like an internal library ID with a year prefix: 2017 = 16, 2018 = 11 samples; DCB 6 / 2, NDB 10 / 9. One sample has `RP` instead of `RT` (GSM3995427, NDB); its meaning is not documented. [GEO]
- **Original processing.** STAR 2.5.3 to hg19, RSEM 1.3.1 (TPM). [GEO data processing]

## Metadata available

Columns of `doc/PRJNA557841_geo_characteristics.csv` after `janitor::clean_names()`, plus Supplementary Table 3. Constant columns are omitted (`source_name_ch1` NSCLC, `ch_subject_status`, `ch_tissue` tumor tissue, `molecule_ch1` total RNA, platform).

| Column | Source | Levels (n of 27) | Notes |
|---|---|---|---|
| `gsm` | GEO | GSM3995402-GSM3995428 | join key with `samples.csv$sample` and `colnames(se)` |
| `title` | GEO | `NSCLC <id>` | patient number, join key to Supplementary Table 3 |
| `ch_gender` | GEO | male 22, female 5 | DCB 1/8 female, NDB 4/19 female |
| `ch_age` | GEO | 38-81 (median 62) | |
| `ch_progression_free_survival_pfs` | GEO | 1 = 21, 0 = 6 | PFS event (progression or death) |
| `ch_pfs_time` | GEO | 3-618 days | censored patients 205-618 days |
| `description` | GEO | `R_17_*_RT_WTS` 15, `R_18_*_RT_WTS` 11, `R_17_*_RP_WTS` 1 | library ID; year prefix used as `library_year` |
| `clinical_benefit` | Supp. Table 3 | DCB 8, NDB 19 | authors' label (primary) |
| `global_l1_methylation` | Supp. Table 3 | 0.221-0.455 (median 0.378) | mean beta of young L1 probes (EPIC) |
| `mutation_burden` | Supp. Table 3 | 13-1391 | somatic SNVs + indels (WES) |
| `aneuploidy_level` | Supp. Table 3 | 0-8.96e8 | length-weighted CNV load |
| `pfs_months`, `pfs_event` | Supp. Table 3 | | identical to GEO (`pfs_months` = days / 30) |

## Sample table

Sources: GEO characteristics, Supplementary Table 3 (`DCB`, `L1 meth`, `TMB`), ENA file report (read pairs). "Strict" is DCB if PFS >= 183 days. "Lib" is the year and code from the GEO `description`.

| GSM | SRR | Patient | Sex | Age | PFS (d) | Event | DCB (authors) | Strict | L1 meth | TMB | Lib | M pairs | Notes |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| GSM3995402 | SRR9879265 | NSCLC 990 | M | 68 | 95 | 1 | NDB | NDB | 0.326 | 43 | 2017 RT | 34.8 | |
| GSM3995403 | SRR9879266 | NSCLC 947 | M | 81 | 618 | 0 | DCB | DCB | 0.387 | 401 | 2017 RT | 51.2 | |
| GSM3995404 | SRR9879267 | NSCLC 825 | F | 57 | 43 | 1 | NDB | NDB | 0.252 | 194 | 2017 RT | 59.4 | |
| GSM3995405 | SRR9879268 | NSCLC 573 | M | 64 | 45 | 1 | NDB | NDB | 0.411 | 366 | 2017 RT | 8.9 | low depth |
| GSM3995406 | SRR9879269 | NSCLC 378 | F | 54 | 412 | 0 | DCB | DCB | 0.414 | 117 | 2017 RT | 23.8 | |
| GSM3995407 | SRR9879270 | NSCLC 1873 | M | 66 | 37 | 1 | NDB | NDB | 0.308 | 388 | 2018 RT | 37.9 | |
| GSM3995408 | SRR9879271 | NSCLC 1809 | M | 68 | 44 | 1 | NDB | NDB | 0.325 | 156 | 2018 RT | 32.9 | |
| GSM3995409 | SRR9879272 | NSCLC 1708 | M | 69 | 168 | 1 | DCB | **NDB** | 0.451 | 266 | 2017 RT | 31.2 | DCB despite PFS < 6 months |
| GSM3995410 | SRR9879273 | NSCLC 1619 | M | 73 | 82 | 1 | NDB | NDB | 0.455 | 13 | 2018 RT | 32.8 | |
| GSM3995411 | SRR9879274 | NSCLC 1554 | M | 56 | 37 | 1 | NDB | NDB | 0.400 | 38 | 2018 RT | 30.5 | |
| GSM3995412 | SRR9879275 | NSCLC 1528 | M | 68 | 279 | 0 | DCB | DCB | 0.365 | 146 | 2017 RT | 28.9 | |
| GSM3995413 | SRR9879276 | NSCLC 1510 | M | 51 | 324 | 0 | DCB | DCB | 0.377 | 273 | 2018 RT | 39.2 | |
| GSM3995414 | SRR9879277 | NSCLC 1508 | M | 56 | 65 | 1 | NDB | NDB | 0.415 | 18 | 2017 RT | 40.7 | |
| GSM3995415 | SRR9879278 | NSCLC 1425 | M | 61 | 59 | 1 | NDB | NDB | 0.304 | 260 | 2018 RT | 52.5 | |
| GSM3995416 | SRR9879279 | NSCLC 1412 | M | 59 | 3 | 1 | NDB | NDB | 0.264 | 202 | 2018 RT | 41.8 | |
| GSM3995417 | SRR9879280 | NSCLC 1401 | F | 65 | 28 | 1 | NDB | NDB | 0.437 | 42 | 2017 RT | 31.1 | |
| GSM3995418 | SRR9879281 | NSCLC 1358 | M | 65 | 257 | 1 | DCB | DCB | 0.378 | 328 | 2018 RT | 42.1 | progressed after 6 months |
| GSM3995419 | SRR9879282 | NSCLC 1352 | M | 44 | 250 | 0 | DCB | DCB | 0.221 | 1391 | 2017 RT | 34.3 | |
| GSM3995420 | SRR9879283 | NSCLC 1327 | M | 59 | 205 | 0 | DCB | DCB | 0.427 | 441 | 2017 RT | 25.1 | |
| GSM3995421 | SRR9879284 | NSCLC 1203 | M | 66 | 25 | 1 | NDB | NDB | 0.360 | 137 | 2017 RT | 20.1 | |
| GSM3995422 | SRR9879285 | NSCLC 1164 | M | 62 | 11 | 1 | NDB | NDB | 0.294 | 175 | 2018 RT | 43.4 | |
| GSM3995423 | SRR9879286 | NSCLC 1155 | M | 61 | 34 | 1 | NDB | NDB | 0.335 | 273 | 2017 RT | 36.7 | |
| GSM3995424 | SRR9879287 | NSCLC 1145 | M | 60 | 73 | 1 | NDB | NDB | 0.421 | 178 | 2018 RT | 36.9 | |
| GSM3995425 | SRR9879288 | NSCLC 1104 | M | 73 | 29 | 1 | NDB | NDB | 0.293 | 1100 | 2017 RT | 32.5 | |
| GSM3995426 | SRR9879289 | NSCLC 1079 | F | 62 | 174 | 1 | NDB | NDB | 0.393 | 101 | 2018 RT | 23.5 | NDB at 5.8 months |
| GSM3995427 | SRR9879290 | NSCLC 1066 | F | 70 | 23 | 1 | NDB | NDB | 0.396 | 42 | 2017 RP | 28.9 | only `RP` library code |
| GSM3995428 | SRR9879291 | NSCLC 1017 | M | 38 | 38 | 1 | NDB | NDB | 0.418 | 82 | 2017 RT | 29.4 | |

## Known caveats

- **Response labels are not in GEO.** DCB / NDB comes from the paper's Supplementary Table 3 (transcribed into `doc/PRJNA557841_clinical.csv` from the Supplementary Information PDF). GEO PFS agrees with it exactly, which confirms the join.
- **Small, unbalanced groups.** DCB has 8 patients (7 under the strict rule), 6 of them censored. Power for any single feature is low.
- **One DCB label contradicts the written rule** (NSCLC 1708, PFS 168 days). It is kept as the authors coded it; the strict-rule fit shows how much it matters.
- **Sex imbalance.** 22 M / 5 F, with 1 female DCB. Sex is in the model (`~0 + benefit + sex`).
- **Histology, PD-L1, smoking status, line of therapy and the specific drug are unavailable**, so they cannot be checked for confounding. NSCLC histology (adenocarcinoma vs squamous) has a large transcriptional effect and is likely to appear on the MDS.
- **Possible library batch.** The year prefix of the GEO library ID (2017 / 2018) is unevenly split by benefit (DCB 6 / 2, NDB 10 / 9). It is not modelled; check the MDS.
- **Library type not confirmed per sample.** All samples should be TruSeq RNA v2 (fresh tissue). If any are TruSeq RNA Access (capture), their intronic/intergenic TE counts will be much lower. Check Salmon mapping rates and library format in `00_qc.qmd`.
- **Low-depth sample.** GSM3995405 has 8.9 M read pairs.
- **TE relevance.** The paper measured L1/ERV expression in TCGA RNA-seq and found that ERV/L1 expression did *not* correlate positively with cytotoxic immune signatures; it argues that IFN-alpha/beta pathway silencing in late-replicating / PMD regions overrides any viral-mimicry effect of demethylation (Results "Repression of immune genes in late-replicating regions"; Supplementary Fig. 5). That analysis was on TCGA, not on these 27 samples. Global L1 methylation for these 27 patients is available and is tested as an exploratory continuous predictor in 01/02.

## Key findings of the original study

- Global DNA methylation loss (measured on L1HS/L1PA probes) correlates with proliferation, mutation burden and chromosome-arm aneuploidy across 21 TCGA tumour types, and with lower immune-cell and immunomodulatory-pathway signatures independently of mutation burden and aneuploidy. [paper, Figs. 1-2]
- Immune genes (antigen presentation, MHC, cytokine-cytokine receptor, IFN-alpha/beta and RIG-I/MDA5 signalling, HLA class II genes) are concentrated in late-replicating regions and short partially methylated domains (PMDs), and are repressed with CpG-island promoter hypermethylation in demethylated tumours. [paper, Figs. 3-4]
- In the SMC (n = 60), IDIBELL (n = 81) and combined lung cohorts, low global methylation predicted shorter PFS (combined HR = 0.56, log-rank P = 0.007) despite higher mutation burden. In multivariable models global methylation, not TMB, predicted PFS and DCB. Aneuploidy was not predictive in the SMC cohort. Replicated in 40 TCGA melanoma patients given immunotherapy. [paper, Fig. 5; Supplementary Fig. 7]
- In the 27 SMC RNA-seq samples, MHC and cytokine-cytokine receptor genes were significantly repressed in the 14 low- vs 13 high-methylation tumours. [paper, Results; Supplementary Fig. 6, Supplementary Data 3]
- In TCGA, ERV and L1 expression correlated negatively, not positively, with cytotoxic immune activity, suggesting that intrinsic demethylation-induced dsRNA does not trigger an effective antiviral response when IFN signalling is silenced. [paper, Results; Discussion]
