# PRJNA498500: Neoadjuvant vs adjuvant pembrolizumab in recurrent glioblastoma (Cloughesy 2019)

- **GEO / SRA / BioProject**: GSE121810 / SRP166889 (SRR8112646-SRR8112674) / PRJNA498500. GEO platform GPL21290 (Illumina HiSeq 3000). Public 2018-12-05.
- **Publication**: Cloughesy TF, Mochizuki AY, Orpilla JR, Hugo W, Lee AH, Davidson TB, Wang AC, Ellingson BM, Rytlewski JA, Sanders CM, Kawaguchi ES, Du L, Li G, Yong WH, Gaffey SC, Cohen AL, Mellinghoff IK, Lee EQ, Reardon DA, O'Brien BJ, Butowski NA, Nghiemphu PL, Clarke JL, Arrillaga-Romany IC, Colman H, Kaley TJ, de Groot JF, Liau LM, Wen PY, Prins RM. Neoadjuvant anti-PD-1 immunotherapy promotes a survival benefit with intratumoral and systemic immune responses in recurrent glioblastoma. *Nat Med* 2019;25(3):477-486. PMID 30742122; DOI [10.1038/s41591-018-0337-7](https://doi.org/10.1038/s41591-018-0337-7); PMCID PMC6408961.
- **Disease**: Recurrent, surgically resectable glioblastoma (first or second relapse, after at least radiotherapy; no prior anti-VEGF) (paper, Methods "Study design and patients").
- **Treatment / agent**: Pembrolizumab (anti-PD-1), 200 mg IV. Neoadjuvant arm: one dose 14 +/- 5 days before resection, then adjuvant every 3 weeks. Adjuvant arm: every 3 weeks after surgery only (paper, Methods; Fig. 1 legend).
- **Trial**: NCT02852655. Ivy Foundation Early Phase Clinical Trials Consortium; randomized, open-label, multi-institution pilot (GEO summary; paper, Introduction).
- **Institution(s)**: Seven sites: Dana-Farber, Huntsman, MD Anderson, MGH, MSKCC, UCLA, UCSF (paper, Methods). GEO submitter: W. Hugo, UCLA.

## Study design

- 35 patients randomized Oct 2016 to Sep 2017: 16 neoadjuvant, 19 adjuvant-only (intention-to-treat). Three adjuvant patients withdrew before surgery. Two patients (one per arm) had too little histological evidence of GBM and were replaced. These five were excluded from tissue studies, which leaves 15 evaluable tumors per arm (paper, Results "Trial patient characteristics"; Methods "Statistics").
- Tissue: **one surgical resection per patient**. In the neoadjuvant arm, this was about 2 weeks after one pembrolizumab dose, i.e. on-treatment. In the adjuvant arm, the tumor was PD-1-naive at resection. There are **no pre/post pairs**. The adjuvant arm served as a concurrent control because repeat resection was not feasible (paper, Methods "Statistics").
- Primary objective: tumor-infiltrating T-lymphocyte density (immunoSEQ), neoadjuvant vs adjuvant. The study was powered at 15 per arm for this. OS and PFS were also analyzed: PFS per iRANO, both measured from registration (paper, Methods "Statistics").
- Other assays (not in GEO): NanoString PanCancer Immune panel (n = 28), TCRb sequencing of tumor and PBMC, CyTOF of PBMC, multiplex IF of FFPE tissue (paper, Results/Methods).
- Arms were balanced on age, sex, KPS, IDH, MGMT, tumor volume, and steroid dose at registration (no significant differences). The protocol excluded dexamethasone > 4 mg/day (paper, Results; Table 1).

## Response definition

- **There is no objective response (RECIST/RANO) per sample.** The paper's clinical endpoints are OS and PFS by arm (neoadjuvant median OS 417 d vs adjuvant 228.5 d; HR 0.39, P = 0.04). It also notes that pseudoprogression complicates PFS (paper, Results; Fig. 1).
- The transcriptomic "immune response" phenotype was defined from GSVA scores. A tumor counted as having "high T-cell infiltration, IFN activation and decreased cell cycle" if it scored >= 0.2 on both `T_generic` and `Ayers_et_al_IFN_genes`, and <= 0.2 on `FARMER_BREAST_CANCER_CLUSTER_2`. Cell-cycle "positive enrichment" was GSVA >= 0.2 (paper, Methods "RNA sequencing and gene set enrichment"). These per-sample calls are shown only in Fig. 2b. They are not in GEO.
- SD/PR/CR handling: not applicable (not reported).
- GEO/run-table field: `therapy` = `neoadjuvant pembrolizumab` (tumor exposed to 1 dose before resection) or `adjuvant pembrolizumab` (tumor untreated at resection; the patient received pembrolizumab only after surgery). **This is a treatment-exposure contrast, not responder vs non-responder.** The GEO supplementary count matrix labels samples `PtN_A` (neoadjuvant) and `PtN_B` (adjuvant). This matches the "A"/"B" notation in the paper's Fig. 2a.

## Samples and sequencing

| | n | Source |
|---|---|---|
| Patients randomized | 35 (16 neo / 19 adj) | paper |
| Evaluable tumors | 30 (15 / 15) | paper |
| RNA-seq tumors analyzed in paper | 29 (14 / 15) | paper, Methods (GSVA comparison) |
| GEO GSMs | 29 (GSM3447008-GSM3447036) | GEO |
| SRA runs | 29 (one run per GSM) | run table |
| Local `samples.csv` / `se.rds` | 29 / 29 columns, same order | local; prior audit |
| Used in `01_analysis.qmd` | 29 (14 neo / 15 adj); earlier versions dropped GSM3447011 and GSM3447019 | local |
| Used in `02_analysis.qmd` | 29 by default (`drop_outliers <- FALSE`) | local |

- **Tissue**: GEO says "mRNA from fresh surgical samples". The paper says RNA came from tumor sections stored in AllProtect (Qiagen) at surgery (Methods "RNA isolation", stated for the NanoString work). Not FFPE. FFPE was used only for immunoSEQ and IF.
- **Extraction / library**: QIAGEN RNeasy Mini **without DNase**. NuGEN mRNA PLUS kit, labeled "stranded" (GEO extract_protocol). GEO lists molecule as "total RNA".
- **Strandedness**: stranded. Salmon auto-detected library type **ISF** (read 1 = sense strand) for all 29 samples (`02_salmon/*/lib_format_counts.json`).
- **Layout / length**: paired-end 2x150 bp (paper, Methods). SRA AvgSpotLen is 279-291, and fastp mean read length is about 142/143. This suggests the reads were trimmed before submission (local).
- **Platform**: Illumina HiSeq 3000 (GEO/SRA).
- **Depth**: 17.2-26.7 Gb per run, which is 60-93 M read pairs (median 72 M) (run table Bases/AvgSpotLen).
- **Salmon mapping rate**: low and variable, 24.6% (GSM3447036) to 66.7% (GSM3447031), median 52.4% (`aux_info/meta_info.json`). Possible contributors are the lack of DNase and intronic/unspliced reads. The paper does not report mapping rates.
- **Original processing**: HISAT2 to GRCh38, then htseq-count, log2 CPM, then GSVA (GEO data_processing; paper Methods). GEO supplementary file: `GSE121810_Prins.PD1NeoAdjv.Jul2018.HUGO.PtID.xlsx` (gene-symbol raw counts, 37,035 genes x 29 patients).
- **Batches**: none recorded. All runs share the same center, instrument, layout and library type. The sequencing center and processing site are not reported.

## Metadata available

The run table (`doc/PRJNA498500_SraRunTable.csv`, after `janitor::clean_names`) has only one biological variable:

| Column | Levels (count) |
|---|---|
| `therapy` | `adjuvant pembrolizumab` (15), `neoadjuvant pembrolizumab` (14) |
| `source_name` | `Recurrent glioblastoma` (29) |
| `geo_accession_exp` | GSM3447008-GSM3447036 (unique; the key used to align with `colnames(se)`) |
| `run` | SRR8112646-SRR8112674 (unique) |
| `bio_sample` | 29 unique SAMN IDs |
| `instrument` / `library_layout` / `library_selection` / `library_source` | `Illumina HiSeq 3000` / `PAIRED` / `cDNA` / `TRANSCRIPTOMIC` (all 29) |
| `avg_spot_len`, `bases`, `bytes` | numeric, per run |

- The patient ID is not a column. It appears only in the GEO sample title ("Patient N tumor"), the fastq file names, and the supplementary xlsx headers (`PtN_A/B`).
- Per-sample age, sex, IDH, MGMT, steroids, OS/PFS and GSVA calls: **not available**. The paper gives only arm-level aggregates (Table 1). OS/PFS appear only as a heatmap in Fig. 2b.
- `doc/GSE183924_Clinical_Data_with_CIBERSORT_analysis_for_GEO.xlsx` belongs to PRJNA762343, not to this project.

## Sample table

Patient number from the GEO title. Mapping rate from local Salmon output. "01 status" is the status in `01_analysis.qmd`.

| GSM | SRR | Patient | Timepoint (tissue) | therapy (arm) | Response | Read pairs (M) | Salmon % mapped | 01 status |
|---|---|---|---|---|---|---|---|---|
| GSM3447008 | SRR8112646 | 3 | resection, on-treatment | neoadjuvant | not reported | 62.6 | 58.8 | kept |
| GSM3447009 | SRR8112647 | 4 | resection, on-treatment | neoadjuvant | not reported | 68.5 | 54.8 | kept |
| GSM3447010 | SRR8112648 | 5 | resection, on-treatment | neoadjuvant | not reported | 60.2 | 50.0 | kept |
| GSM3447011 | SRR8112649 | 6 | resection, on-treatment | neoadjuvant | not reported | 87.4 | 42.5 | kept (dropped in earlier 01) |
| GSM3447012 | SRR8112650 | 8 | resection, on-treatment | neoadjuvant | not reported | 93.1 | 57.1 | kept |
| GSM3447013 | SRR8112651 | 12 | resection, on-treatment | neoadjuvant | not reported | 77.9 | 57.7 | kept |
| GSM3447014 | SRR8112652 | 16 | resection, on-treatment | neoadjuvant | not reported | 74.1 | 53.7 | kept |
| GSM3447015 | SRR8112653 | 19 | resection, on-treatment | neoadjuvant | not reported | 72.1 | 52.3 | kept |
| GSM3447016 | SRR8112654 | 23 | resection, on-treatment | neoadjuvant | not reported | 74.7 | 57.4 | kept |
| GSM3447017 | SRR8112655 | 25 | resection, on-treatment | neoadjuvant | not reported | 78.4 | 63.4 | kept |
| GSM3447018 | SRR8112656 | 26 | resection, on-treatment | neoadjuvant | not reported | 74.2 | 52.4 | kept |
| GSM3447019 | SRR8112657 | 27 | resection, on-treatment | neoadjuvant | not reported | 66.2 | 47.8 | kept (dropped in earlier 01) |
| GSM3447020 | SRR8112658 | 28 | resection, on-treatment | neoadjuvant | not reported | 63.9 | 33.3 | kept |
| GSM3447021 | SRR8112659 | 33 | resection, on-treatment | neoadjuvant | not reported | 93.2 | 30.8 | kept |
| GSM3447022 | SRR8112660 | 2 | resection, PD-1-naive | adjuvant | not reported | 60.8 | 41.9 | kept |
| GSM3447023 | SRR8112661 | 10 | resection, PD-1-naive | adjuvant | not reported | 74.2 | 65.4 | kept |
| GSM3447024 | SRR8112662 | 11 | resection, PD-1-naive | adjuvant | not reported | 84.8 | 41.7 | kept |
| GSM3447025 | SRR8112663 | 14 | resection, PD-1-naive | adjuvant | not reported | 71.6 | 56.3 | kept |
| GSM3447026 | SRR8112664 | 15 | resection, PD-1-naive | adjuvant | not reported | 69.5 | 55.0 | kept |
| GSM3447027 | SRR8112665 | 17 | resection, PD-1-naive | adjuvant | not reported | 61.4 | 48.7 | kept |
| GSM3447028 | SRR8112666 | 20 | resection, PD-1-naive | adjuvant | not reported | 70.1 | 55.3 | kept |
| GSM3447029 | SRR8112667 | 21 | resection, PD-1-naive | adjuvant | not reported | 79.1 | 49.2 | kept |
| GSM3447030 | SRR8112668 | 22 | resection, PD-1-naive | adjuvant | not reported | 68.7 | 56.0 | kept |
| GSM3447031 | SRR8112669 | 24 | resection, PD-1-naive | adjuvant | not reported | 62.7 | 66.7 | kept |
| GSM3447032 | SRR8112670 | 29 | resection, PD-1-naive | adjuvant | not reported | 66.6 | 48.8 | kept |
| GSM3447033 | SRR8112671 | 31 | resection, PD-1-naive | adjuvant | not reported | 64.3 | 58.0 | kept |
| GSM3447034 | SRR8112672 | 35 | resection, PD-1-naive | adjuvant | not reported | 76.4 | 38.9 | kept |
| GSM3447035 | SRR8112673 | 30 | resection, PD-1-naive | adjuvant | not reported | 72.8 | 36.9 | kept |
| GSM3447036 | SRR8112674 | 34 | resection, PD-1-naive | adjuvant | not reported | 87.4 | 24.6 | kept |

Read pairs = run table Bases / AvgSpotLen. GSM order is not monotonic in patient number at the end (GSM3447034 = Pt35, GSM3447035 = Pt30). This matches the column order of the GEO xlsx.

## Known caveats

- **No response variable.** The only usable contrast is neoadjuvant (on-treatment) vs adjuvant (naive). It confounds drug exposure with arm and cannot be pooled as R vs NR in a meta-analysis (prior audit, confirmed by verifier).
- **Ad hoc exclusions in earlier 01 (resolved).** GSM3447011 (Pt6) and GSM3447019 (Pt27), both neoadjuvant, were dropped "by library density and boxplots". The paper does not exclude them (it analyzes 14 vs 15). Salmon QC does not single them out either: 42.5% and 47.8% mapped, while five retained samples map worse (24.6-38.9%). The old 01 QC figures were made after the drop, so they cannot show the reason (verifier). 02 keeps all 29 by default, and 01 now keeps all 29 too (`~group`, low-mapping samples flagged in `colData`).
- **One evaluable neoadjuvant tumor is missing from RNA-seq**: 15 evaluable vs 14 sequenced. The reason is not reported. GEO patient IDs skip 1, 7, 9, 13, 18 and 32. Six missing IDs are consistent with the 5 tissue-excluded patients plus this 1.
- **Low, variable mapping rates** (24.6-66.7%). These are relevant for TE quantification, where intronic/intergenic background varies by sample. Consider quality weights or a sensitivity analysis.
- **Confounders not available per sample.** MGMT methylation was notably higher in the adjuvant arm (69% vs 38%; Table 1), though reported as not significant. Steroid use and IDH status are also not per sample. Table 1 sex counts do not sum consistently (Female 9 + 11 = 20, but the total says 19) (paper, Table 1).
- **GEO vs paper wording**: GEO says "fresh surgical samples" and molecule "total RNA" with an "mRNA PLUS" kit. The paper says AllProtect-stored sections. Neither is FFPE.
- **Unequal pembrolizumab exposure** between arms is acknowledged by the authors as a possible influence on immune readouts (paper, Discussion).

## Key findings of the original study

- Neoadjuvant + adjuvant pembrolizumab improved OS vs adjuvant only: median 417 vs 228.5 days, HR 0.39 (95% CI 0.17-0.94), P = 0.04. It also improved PFS: 99.5 vs 72.5 days, HR 0.43, P = 0.03 (paper, Results; Fig. 1).
- RNA-seq GSVA: IFN/T-cell pathway induction in 9/14 neoadjuvant vs 5/15 adjuvant tumors. Cell-cycle signature enrichment in 3/14 vs 11/15 (Fisher P = 0.01) (paper, Results; Fig. 2b).
- The NanoString IFN-gamma signature was higher in the neoadjuvant arm (Mann-Whitney P = 0.03, n = 28) (paper, Results; Fig. 2a / ED Fig. 3).
- Focal PD-L1 with high CD8 infiltrate was seen in 7 neoadjuvant vs 3 adjuvant tumors. CD8 density did not differ between arms (paper, Results; Fig. 3).
- In the neoadjuvant arm only, expansion of T-cell clones correlated with tumor-blood TCR overlap. PBMC showed decreased intermediate monocytes and decreased PD-1 / increased CTLA-4 on CD4 T cells (paper, Results; Fig. 4).
- The cell-cycle GSVA score (FARMER_BREAST_CANCER_CLUSTER_2) explained about 57% of OS variance (R^2 = 0.57) (paper, Results).
